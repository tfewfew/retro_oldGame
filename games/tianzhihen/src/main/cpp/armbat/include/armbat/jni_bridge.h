#pragma once

#include <jni.h>

#include <cstdint>
#include <initializer_list>
#include <memory>
#include <string>
#include <variant>

namespace armbat {

class GuestContainer;

// The two directions between the framework and the guest world.
//
// The game uses compiled ARM64 JNI methods for Java entry points. A lifted call
// back into the framework uses a JNIEnv table of guest stubs.
//
// The guest cannot hold a host pointer, and the tables make sure it never has to.
class JniBridge {
public:
    explicit JniBridge(GuestContainer& container);
    ~JniBridge();

    JniBridge(const JniBridge&) = delete;
    JniBridge& operator=(const JniBridge&) = delete;

    // Builds the guest-side JNIEnv table and hooks the trap handler.
    bool Prepare(std::string* error);

    bool SetClassLoader(JNIEnv* env, jobject loader);

    using NativeArgument = std::variant<std::uint32_t, jobject>;

    // Invokes a lifted entry from a method with a compiled Android JNI signature.
    std::uint32_t CallTranslated(JNIEnv* env, jobject receiver, std::uint32_t entry, const char* name,
                                 std::initializer_list<NativeArgument> arguments);

    // The JNIEnv handle a lifted native method sees.
    std::uint32_t GuestEnv() const;

    // The host environment, and the host reference behind a guest object handle.
    // Platform entry points that take a Java object receive one of these handles
    // -- ANativeWindow_fromSurface is the one every Java-based engine calls, and
    // without it the engine never gets a window to draw on -- so only the bridge
    // can turn it back into something the host can use.
    JNIEnv* HostEnvironment() const;
    jobject ResolveGuestObject(std::uint32_t handle) const;

    // A handle the guest keeps for the life of the process, handed over outside
    // any call: ANativeActivity.clazz is exactly one, because the platform
    // keeps a global reference to the activity and the archive calls back into
    // it from every thread long after the handover.
    std::uint32_t KeepObject(JNIEnv* env, jobject object);

    // Drops the local references this host thread made through the bridge. The
    // platform frees them when the thread detaches; a guest thread that runs its
    // own native loop never enters Java, so it has to ask.
    void ReleaseThreadReferences();

    // Drops a throwable the guest left pending before control goes back to the
    // Java half of the process. The guest's native entry points are called from
    // Java, so an exception it raises is still pending on this thread when the
    // entry point returns; CheckJNI ends the process at the first JNI call made
    // with one, and an entry point that has to answer with a value (a report
    // string, the result of a call) cannot make that call at all. `where` names
    // the entry point in the log.
    void DropGuestException(const char* where);

private:
    struct Impl;
    std::unique_ptr<Impl> impl_;
};

// A guest thread that reached the framework was attached to the Java runtime by
// the first JNI call it made. A host thread that exits while attached leaves the
// runtime waiting for it, so the thread's last act is to detach.
void DetachHostThread();

// The bridge of the running container. There is one guest world per process, and
// a platform import that is handed a Java object has no other way to reach the
// tables that give the object meaning.
JniBridge* CurrentJniBridge();

}  // namespace armbat
