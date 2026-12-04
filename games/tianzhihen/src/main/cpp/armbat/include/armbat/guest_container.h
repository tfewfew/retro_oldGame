// Adapted from Armbat for Tianzhihen's static ARM64 runtime.
#pragma once

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

namespace armbat {

class A32Machine;
class StaticLoader;
class GuestArena;
class GuestHeap;
class HleRegistry;
class DynamicLoader;
class JniBridge;

// One guest world for one application: the arena, the machine and the HLE
// subsystems that its libraries can reach while being mapped and initialized.
//
// The shell keeps one instance for the life of the process; the headless tool
// creates one per run. Nothing here is global, so both are honest users of the
// same class.
class GuestContainer {
public:
    GuestContainer();
    ~GuestContainer();

    GuestContainer(const GuestContainer&) = delete;
    GuestContainer& operator=(const GuestContainer&) = delete;

    // Reserves the arena and wires the heap, libc, stdio, pthreads, the kernel
    // and the dynamic loader. Idempotent.
    bool Start(std::string* error);
    bool Started() const;

    // Maps the compiled-in data, binds the imports and runs the initializers.
    // An initialization failure is returned in error.
    std::string LoadStatic(std::string* error);

    // The guest world, for the JNI bridge: it has to call into the mapped
    // libraries, resolve their exported JNI entry points and use the same HLE
    // table and heap the guest does.
    A32Machine& Machine();
    GuestArena& Arena();
    GuestHeap& Heap();
    HleRegistry& Imports();
    DynamicLoader& Modules();
    // Runs the JNI_OnLoad of the mapped library the archive's Java side is
    // loading, named as System.loadLibrary names it ("unity") or as the file
    // does ("libunity.so"). The platform calls the entry at that point, not at
    // map time: a library reads the Java state its own caller has set up by
    // then. Answers false when no entry is pending -- the library has none, or
    // it already ran -- and stores the version the entry returned otherwise.
    // It needs the archive's class loader, so it must follow RegisterExports.
    bool CallOnLoad(const std::string& library, std::uint32_t* version);

    StaticLoader& Loader();
    JniBridge& Jni();

    // The guest's own folders on the shared storage: the stand-ins for
    // /data/data/<package> and /sdcard/Android/obb/<package>, the package the
    // archive was built as, and the folder the guest sees as its /sdcard. Set
    // before LoadApk; both the kernel's path mapper and the native activity's
    // paths are built from them.
    void SetGuestStorage(const std::string& data_root, const std::string& obb_root,
                         const std::string& package_name, const std::string& shared_root);

    // "libminecraftpe.so+0x12345 in SomeSymbol", for crash reports.
    std::string DescribeAddress(std::uint32_t address) const;

    // The host path behind a guest path, by the same table the syscalls use.
    // Java code inside the guest constructs the paths a device uses
    // (/data/data/<package>, /data/app/<package>-<n>/lib/arm) and hands them to
    // the framework, which stats them on the host: without this they name
    // directories that do not exist and a guest sees an empty world there.
    std::string MapPath(const std::string& guest_path) const;

    // Runs a guest entry point that a platform thread reached, on a guest
    // context attached to that very thread, and returns its answer in `result`
    // (r0) and `result_high` (r1, the high half of a long). The thread is the
    // same one, so Java code the guest calls back into still runs on the thread
    // Android expects; what is lent to it is a guest stack and a guest TLS
    // block. False when no context is available, which leaves the call to the
    // caller.
    bool RunOnGuestThread(std::uint32_t entry, const std::vector<std::uint32_t>& args,
                          std::uint32_t* result, std::uint32_t* result_high);

private:
    struct Impl;
    std::unique_ptr<Impl> impl_;
};

}  // namespace armbat
