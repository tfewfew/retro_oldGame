// Adapted from Armbat for Tianzhihen's static ARM64 runtime.
#include "armbat/guest_container.h"

#include <chrono>
#include <algorithm>
#include <atomic>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <initializer_list>

#include <android/log.h>

#include "armbat/log.h"
#include "armbat/kernel_helpers.h"
#include "armbat/swd_aot.h"
#include "static_images.h"
#include <unistd.h>
#include <array>
#include <memory>
#include <string>
#include <string_view>
#include <thread>
#include <utility>
#include <vector>

#include "armbat/a32_machine.h"
#include "armbat/dynamic_loader.h"
#include "armbat/static_loader.h"
#include "armbat/guest_arena.h"
#include "armbat/guest_heap.h"
#include "armbat/guest_kernel.h"
#include "armbat/guest_libc.h"
#include "armbat/guest_pthread.h"
#include "armbat/guest_signal.h"
#include "armbat/guest_stdio.h"
#include "armbat/crash_handler.h"
#include "armbat/hle.h"
#include "android64_bridges.h"
#include "armbat/jni_bridge.h"

namespace armbat {
namespace {

// The container's address space inside the guest arena. It is laid out once and
// never changes: a library loaded for one APK must not collide with the heap,
// the kernel's mmap region or a thread stack.
constexpr std::uint32_t kTrapAddr = 0x00f00000;
constexpr std::uint32_t kStubAddr = 0x00e00000;
constexpr std::uint32_t kDataAddr = 0x00500000;
constexpr std::uint32_t kMainStackAddr = 0x00800000;
constexpr std::uint32_t kMainStackSize = 0x00040000;
constexpr std::uint32_t kHeapBase = 0x02000000;
constexpr std::uint32_t kHeapSize = 0x04000000;      // 64 MiB
// A 32-bit guest is meant to have the whole 4 GiB to spend, and a modern game
// spends it: the linker maps each library's whole reservation, jemalloc keeps
// arenas of hundreds of megabytes, and every thread stack is two. A 256 MiB
// window ran out while the menu was still loading -- pthread_create began
// answering "Out of memory" -- so the window is most of the address space.
constexpr std::uint32_t kMmapBase = 0x20000000;
constexpr std::uint32_t kMmapEnd = 0xC0000000;
constexpr std::uint32_t kBrkBase = 0xC0000000;       // 256 MiB of brk
constexpr std::uint32_t kBrkEnd = 0xD0000000;
constexpr std::uint32_t kThreadStackBase = 0xD0000000;
constexpr std::uint32_t kThreadStackSize = 1u << 20;  // bionic's default
constexpr std::uint32_t kThreadStackCount = 64;

constexpr std::uint64_t kUnlimitedTicks = 1ull << 60;
// Initializers run with a budget: a library that spins in its constructor must
// return control instead of freezing the caller.
constexpr std::uint64_t kInitializerTicks = 4'000'000'000ull;

// A library whose JNI_OnLoad has not run yet. The file name is what
// System.loadLibrary asks for; the soname is what the image calls itself and
// the two differ (the archive's libunity.so names itself libunity_proxy.so).
struct PendingOnLoad {
    std::string file;
    std::string soname;
    std::uint32_t entry = 0;
};

}  // namespace

struct GuestContainer::Impl {
    bool Start(std::string* error) {
        if (ready) {
            return true;
        }
        if (!arena.Ok()) {
            *error = arena.Error() != nullptr ? arena.Error() : "cannot reserve the arena";
            return false;
        }
        if (!arena.Map(kTrapAddr, 0x1000) || !arena.Map(kMainStackAddr, kMainStackSize) ||
            !arena.Map(kDataAddr, 0x1000)) {
            *error = "cannot map the trap page, the stack or the data page";
            return false;
        }
        if (!InstallKernelHelpers(arena)) {
            *error = "cannot map the kernel helper page";
            return false;
        }

        // The crash handler is installed before the first Jit exists. dynarmic
        // puts its own SIGSEGV handler on top when a Jit is built -- fastmem
        // needs it to catch an access to a page the container never committed
        // and recompile that site for the callback path -- and it chains to
        // whatever was installed before it. Ours is therefore the report for
        // everything dynarmic does not claim, and it hands the fault on to the
        // platform (ART recovers from some of them) instead of ending the
        // process by itself.
        InstallCrashHandler();
        machine = std::make_unique<A32Machine>(arena);
        SetCrashMachine(machine.get());
        machine->SetSp(kMainStackAddr + kMainStackSize - 64);
        machine->SetReturnTrap(kTrapAddr);

        heap = std::make_unique<GuestHeap>(arena, kHeapBase, kHeapSize);
        std::string heap_error;
        if (!heap->Init(&heap_error)) {
            *error = "heap: " + heap_error;
            return false;
        }

        hle = std::make_unique<HleRegistry>(*machine, arena, kStubAddr);
        RegisterStandardFunctions(*hle);
        heap->RegisterFunctions(*hle);

        stdio = std::make_unique<GuestStdio>(*hle);
        std::string stdio_error;
        if (!stdio->Install(&stdio_error)) {
            *error = "stdio: " + stdio_error;
            return false;
        }

        threads = std::make_unique<GuestPthread>(*hle);
        std::uint32_t thread_pointer = 0;
        std::string pthread_error;
        GuestThreadConfig thread_config;
        thread_config.stack_base = kThreadStackBase;
        thread_config.stack_size = kThreadStackSize;
        thread_config.stack_count = kThreadStackCount;
        thread_config.main_machine = machine.get();
        if (!threads->Install(thread_config, &thread_pointer, &pthread_error)) {
            *error = "pthread: " + pthread_error;
            return false;
        }
        machine->SetTlsBase(thread_pointer);

        // Signal delivery has to exist before the first guest thread does: the
        // guest's collectors and runtimes stop threads with pthread_kill from
        // the moment they initialize, and the main thread is one of the threads
        // they stop.
        InitGuestSignals(arena);
        machine->SetSafePointHandler(&DeliverGuestSignals);
        RegisterLiveGuestThread(*machine);

        libc = std::make_unique<GuestLibc>(*hle, *heap);
        std::string libc_error;
        if (!libc->Install(&libc_error)) {
            *error = "libc: " + libc_error;
            return false;
        }

        loader = std::make_unique<StaticLoader>(arena);
        AddSystemLibraries(*loader);
        dynamic = std::make_unique<DynamicLoader>(*machine, arena, *loader);
        dynamic->RegisterFunctions(*hle);
        RegisterAndroid64Bridges(*hle);

        std::string hle_error;
        if (!hle->Prepare(&hle_error)) {
            *error = "hle: " + hle_error;
            return false;
        }

        kernel = std::make_unique<GuestKernel>(
            *machine, arena, KernelConfig{kMmapBase, kMmapEnd, kBrkBase, kBrkEnd});
        std::string kernel_error;
        if (!kernel->Prepare(&kernel_error)) {
            *error = "kernel: " + kernel_error;
            return false;
        }
        SetGuestHeap(heap.get());
        SetGuestMemory(&kernel->Memory());
        SetGuestKernel(kernel.get());
        jni = std::make_unique<JniBridge>(*owner);
        std::string jni_error;
        if (!jni->Prepare(&jni_error)) {
            *error = "jni: " + jni_error;
            return false;
        }

        ARMBAT_LOG_INFO("Armbat", "arena: base=%p size=0x%llx heap=0x%08x",
                            static_cast<void*>(arena.Base()),
                            static_cast<unsigned long long>(arena.Size()), kHeapBase);
        // A fault report names the platform calls that led to it; the registry
        // that records them is the one the guest world dispatches through.
        SetDiagnosticRegistry(hle.get());
        ready = true;

        // A guest call that never returns looks exactly like a healthy process
        // until the platform kills it, so say where it is every few seconds.
        std::thread([this] {
            int ticks = 0;
            unsigned long long last_dispatches = 0;
            for (;;) {
                std::this_thread::sleep_for(std::chrono::seconds(5));
                ++ticks;
                if (kernel != nullptr) {
                    kernel->DumpParkedFutexes();
                }
                std::string trail;
                const std::vector<std::string> calls = hle->RecentFunctions();
                const std::size_t begin = calls.size() > 40 ? calls.size() - 40 : 0;
                for (std::size_t i = begin; i < calls.size(); ++i) {
                    trail += calls[i];
                    trail += ' ';
                }
                // A process that is idle looks the same from here every five
                // seconds; only say so once a minute unless something happened.
                // The guest's own calls are what counts as something happening:
                // a guest that went quiet after init has stopped calling in,
                // while one still working keeps entering the kernel even when it
                // has nothing to say to the platform.
                const unsigned long long dispatches = kernel->Calls();
                const bool progressed = dispatches != last_dispatches;
                last_dispatches = dispatches;
                if (!progressed && ticks % 12 != 0) {
                    continue;
                }
                ARMBAT_LOG_INFO("Armbat", "guest: calls=%llu syscall=%llu imports: %s",
                                    dispatches,
                                    static_cast<unsigned long long>(kernel->LastNumber()),
                                    trail.c_str());
                // The first quiet tick carries the paths the guest asked for
                // last: an init that stopped usually stopped on a file.
                if (!progressed) {
                    const std::string paths = kernel->RecentPaths();
                    if (!paths.empty()) {
                        ARMBAT_LOG_INFO("Armbat", "guest paths:%s",
                                            paths.c_str());
                    }
                }
                const std::string graphics = GraphicsCallSummary();
                if (!graphics.empty()) {
                    ARMBAT_LOG_INFO("Armbat", "gfx counts: %s",
                                        graphics.c_str());
                }
                for (const std::string& tail : hle->ThreadTails(6)) {
                    ARMBAT_LOG_INFO("Armbat", "thread %s", tail.c_str());
                }
                const char* main_hle = machine->HleCallName();
                ARMBAT_LOG_INFO("Armbat",
                                    "guest pc=0x%08x hle=%s busy=%d halt=%s syscall=%u calls=%llu",
                                    machine->Reg(15), main_hle != nullptr ? main_hle : "-",
                                    machine->Busy() ? 1 : 0,
                                    machine->LastHaltReasonName().c_str(), machine->LastSyscall(),
                                    static_cast<unsigned long long>(machine->SyscallCount()));
                if (machine->Busy()) {
                    // Same rule as a fault report: only words that sit behind a
                    // call are frames, so the line names the chain instead of
                    // every pointer the stack happens to hold.
                    const std::uint32_t sp = machine->Reg(13);
                    std::string frames;
                    int named = 0;
                    for (std::uint32_t address : machine->GuestReturnAddresses(sp, 0x1000)) {
                        frames += " " + armbat::DescribeGuestAddress(address);
                        if (++named == 16) {
                            break;
                        }
                    }
                    ARMBAT_LOG_INFO("Armbat", "main frames:%s",
                                        frames.c_str());
                }
                for (const std::string& location : GuestThreadLocations()) {
                    ARMBAT_LOG_INFO("Armbat", "guest %s", location.c_str());
                }
                RequestGuestSample();
                machine->SampleNow();
            }
        }).detach();

        // The guest ended its own process: a native archive's _exit(), an
        // Application.Quit() that goes all the way down, or abort() after a
        // runtime decided it could not go on. The platform's answer to a process
        // that is gone is to end the session, and this container cannot outlive
        // its guest world anyway -- the next launch starts from a fresh process.
        // Until that happens the window keeps asking the guest to paint, and a
        // frame from a torn-down runtime looks exactly like a slow load, so the
        // check runs on its own short tick rather than the watchdog's five
        // seconds.
        std::thread([this] {
            for (;;) {
                std::this_thread::sleep_for(std::chrono::milliseconds(200));
                if (kernel == nullptr || !kernel->ProcessExited()) {
                    continue;
                }
                const int signal = kernel->ExitSignal();
                if (signal != 0) {
                    ARMBAT_LOG_WARN("Armbat", "guest process: ended by signal %d", signal);
                } else {
                    ARMBAT_LOG_INFO("Armbat", "guest process: exited with code %d",
                                        kernel->ExitCode());
                }
                armbat::LogFlush();
                ::_exit(signal != 0 ? 128 + signal : kernel->ExitCode());
            }
        }).detach();
        return true;
    }

    GuestArena arena{GuestArena::kDefaultSize};
    std::unique_ptr<A32Machine> machine;
    std::unique_ptr<GuestHeap> heap;
    std::unique_ptr<HleRegistry> hle;
    std::unique_ptr<GuestStdio> stdio;
    std::unique_ptr<GuestPthread> threads;
    std::unique_ptr<GuestLibc> libc;
    std::unique_ptr<StaticLoader> loader;
    std::unique_ptr<DynamicLoader> dynamic;
    GuestContainer* owner = nullptr;
    std::unique_ptr<GuestKernel> kernel;
    std::unique_ptr<JniBridge> jni;
    std::vector<PendingOnLoad> on_load;
    // Where /data/data/<package> lands on the host. Created once, before the
    // guest can write anything. Set from the shell when the guest's tree lives
    // on the shared storage, otherwise derived from the cache directory.
    std::string data_root;
    // Where /sdcard/Android/obb/<package> lands, and the package the archive
    // was built as: the two halves of the path mapping for expansion files.
    std::string obb_root;
    std::string package_name;
    // The folder the guest sees as the root of its shared storage, i.e. what
    // /sdcard names: the container's tree under the device's shared storage.
    std::string shared_root;
    bool ready = false;
};

GuestContainer::GuestContainer() : impl_(std::make_unique<Impl>()) {
    impl_->owner = this;
    // The audio engine calls back into the guest from a thread of its own, so
    // the container hands OpenSL ES a way to reach a guest context there.
    SetGuestCallRunner([this](std::uint32_t entry, const std::vector<std::uint32_t>& args) {
        std::uint32_t result = 0;
        std::uint32_t high = 0;
        return RunOnGuestThread(entry, args, &result, &high);
    });
}

GuestContainer::~GuestContainer() {
    // The guest call thread runs on the arena, so it has to be gone before the
    // arena is.
    StopGuestCallThread();
    SetGuestCallRunner(nullptr);
    // The sensor handles point into that same arena; stop the pump that feeds
    // them first.
    StopGuestSensors();
	SetGuestKernel(nullptr);
}

bool GuestContainer::Start(std::string* error) {
    return impl_->Start(error);
}

bool GuestContainer::Started() const {
    return impl_->ready;
}

void GuestContainer::SetGuestStorage(const std::string& data_root, const std::string& obb_root,
                                     const std::string& package_name,
                                     const std::string& shared_root) {
    impl_->data_root = data_root;
    impl_->obb_root = obb_root;
    impl_->package_name = package_name;
    impl_->shared_root = shared_root;
}

A32Machine& GuestContainer::Machine() { return *impl_->machine; }
GuestArena& GuestContainer::Arena() { return impl_->arena; }
GuestHeap& GuestContainer::Heap() { return *impl_->heap; }
HleRegistry& GuestContainer::Imports() { return *impl_->hle; }
DynamicLoader& GuestContainer::Modules() { return *impl_->dynamic; }
StaticLoader& GuestContainer::Loader() { return *impl_->loader; }
JniBridge& GuestContainer::Jni() { return *impl_->jni; }

bool GuestContainer::RunOnGuestThread(std::uint32_t entry, const std::vector<std::uint32_t>& args,
                                      std::uint32_t* result, std::uint32_t* result_high) {
    A32Machine* target = impl_->threads->AttachCurrent();
    if (target == nullptr) {
        return false;
    }
    target->ClearError();
    target->CallFunction(entry, args);
    *result = target->Reg(0);
    *result_high = target->Reg(1);
    return target->LastError().empty();
}
std::string GuestContainer::MapPath(const std::string& guest_path) const {
    if (!impl_->kernel) {
        return guest_path;
    }
    return impl_->kernel->MapPath(guest_path);
}

std::string GuestContainer::DescribeAddress(std::uint32_t address) const {
    for (const LoadedLibrary& library : impl_->dynamic->Libraries()) {
        if (address < library.base || address >= library.base + library.image_size) {
            continue;
        }
        std::uint32_t nearest = 0;
        std::string name = "?";
        for (const auto& [symbol, value] : impl_->loader->Exports(library)) {
            if (value <= address && value >= nearest) {
                nearest = value;
                name = symbol;
            }
        }
        char line[512];
        std::snprintf(line, sizeof(line), "%s+0x%x in %s", library.soname.c_str(),
                      address - library.base, name.c_str());
        return line;
    }
    return "outside the loaded images";
}

bool GuestContainer::CallOnLoad(const std::string& library, std::uint32_t* version) {
    // System.loadLibrary takes the name without prefix and suffix; the mapped
    // images are known by their file name. A native caller may hand over either
    // form, and the soname is a third.
    std::string file = library;
    const std::size_t slash = file.find_last_of('/');
    if (slash != std::string::npos) {
        file = file.substr(slash + 1);
    }
    if (file.compare(0, 3, "lib") != 0) {
        file = "lib" + file;
    }
    if (file.size() < 3 || file.compare(file.size() - 3, 3, ".so") != 0) {
        file += ".so";
    }
    // The entry is taken out of the list before it runs. It is guest code, and
    // an archive loads libraries from it: a protector's JNI_OnLoad calls
    // System.loadLibrary for the next stage, and a stub the archive unpacked
    // goes through System.load. Either appends to this very list, which
    // reallocates it; an iterator taken before the guest ran would then move
    // elements out of freed memory. Removing it first also means a nested load
    // of the same library cannot run the entry twice.
    PendingOnLoad pending;
    bool found = false;
    for (auto entry = impl_->on_load.begin(); entry != impl_->on_load.end(); ++entry) {
        if (entry->file != file && entry->soname != file && entry->soname != library) {
            continue;
        }
        pending = *entry;
        impl_->on_load.erase(entry);
        found = true;
        break;
    }
    if (!found) {
        return false;
    }
    // The entry runs on the thread that is loading the library, the way an
    // imported native does: JNI_OnLoad is guest code reached from Java, and a
    // platform thread has no ARM stack or TLS of its own. The boot machine
    // cannot stand in for it -- that thread may still be parked in the boot
    // program, and its registers and TLS belong to it alone.
    const std::uint32_t vm = impl_->jni->GuestVm();
    std::uint32_t value = 0;
    if (A32Machine* current = CurrentGuestMachine(); current != nullptr) {
        // A load issued by guest code that this call already runs: it nests
        // on that thread's machine, where the Java frame above it lives.
        if (current->Executing()) {
            current->CallNested(pending.entry, {vm, 0});
        } else {
            current->CallFunction(pending.entry, {vm, 0});
        }
        value = current->Reg(0);
    } else {
        std::uint32_t high = 0;
        if (!RunOnGuestThread(pending.entry, {vm, 0}, &value, &high)) {
            impl_->on_load.push_back(pending);
            return false;
        }
    }
    // A refusing entry leaves the library unloaded on the platform, and the
    // next load tries it again: a caller that has set up the state the entry
    // reads by then gets a different answer. A successful one never runs a
    // second time.
    if (value == 0) {
        impl_->on_load.push_back(pending);
    }
    if (version != nullptr) {
        *version = value;
    }
    return true;
}

std::string GuestContainer::LoadStatic(std::string* error) {
    std::string report = "Static ARM64 payload\n";
    impl_->machine->SetTickBudget(kInitializerTicks);
    for (const StaticImage& image : SwdStaticImages()) {
        const auto base = impl_->dynamic->OpenStatic(image, *impl_->hle, error);
        if (!base) {
            report += std::string(image.soname) + ": " + *error + "\n";
            return report;
        }
        const auto entry = image.Symbol("JNI_OnLoad");
        if (entry) {
            impl_->on_load.push_back(PendingOnLoad{image.soname, image.soname, entry});
        }
        char line[192];
        std::snprintf(line, sizeof(line), "  %-28s %08x, %u constructors%s\n",
                      image.soname, base, image.init_array_size / 4,
                      entry ? ", JNI_OnLoad" : "");
        report += line;
    }
    impl_->machine->SetTickBudget(kUnlimitedTicks);
    return report;
}

}  // namespace armbat
