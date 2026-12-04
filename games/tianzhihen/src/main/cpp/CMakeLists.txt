cmake_minimum_required(VERSION 3.24)
project(retro_swd3e LANGUAGES C CXX)

file(GLOB lifted_sources CONFIGURE_DEPENDS lifted/*.c)
add_library(swd3e_lifted STATIC ${lifted_sources})
target_include_directories(swd3e_lifted PUBLIC lifted/runtime)
target_compile_options(swd3e_lifted PRIVATE -O1 -ffp-contract=off -fno-math-errno
    -Wno-parentheses-equality -ffunction-sections -fdata-sections -fvisibility=hidden
    -include "${CMAKE_CURRENT_SOURCE_DIR}/swd_imports.h")
set_target_properties(swd3e_lifted PROPERTIES POSITION_INDEPENDENT_CODE ON)

add_library(tianzhihen_sdl2 SHARED IMPORTED)
set_target_properties(tianzhihen_sdl2 PROPERTIES
    IMPORTED_LOCATION "${CMAKE_CURRENT_SOURCE_DIR}/../jniLibs/arm64-v8a/libSDL2_tianzhihen.so"
    INTERFACE_INCLUDE_DIRECTORIES "${CMAKE_CURRENT_SOURCE_DIR}/third_party/sdl2/include")

add_library(swd3e_aot SHARED
    swd_jni.cpp
    swd_game.cpp
    swd_random.cpp
    swd_game_file.cpp
    swd_android.cpp
    swd_input.cpp
    swd_native_sdl.cpp
    swd_sdl_audio.cpp
    swd_sdl_rw.cpp
    swd_sdl_surface.cpp
    swd_aot.cpp
    swd_imports.cpp
    static_images.cpp
    android64_bridges.cpp
    armbat/src/armbat/version.cpp
    armbat/src/bionic/guest_properties.cpp
    armbat/src/bionic/kernel_helpers.cpp
    armbat/src/cpu/guest_arena.cpp
    armbat/src/cpu/a32_machine.cpp
    armbat/src/heap/guest_heap.cpp
    armbat/src/hle/hle.cpp
    armbat/src/hle/guest_stdio.cpp
    armbat/src/hle/guest_pthread.cpp
    armbat/src/hle/guest_libc.cpp
    armbat/src/hle/guest_extra.cpp
    armbat/src/hle/guest_android.cpp
    armbat/src/hle/guest_opensles.cpp
    armbat/src/hle/guest_input.cpp
    armbat/src/hle/guest_sensors.cpp
    armbat/src/hle/guest_gles.cpp
    armbat/src/kernel/guest_kernel.cpp
    armbat/src/kernel/read_window.cpp
    armbat/src/kernel/guest_signal.cpp
    armbat/src/kernel/guest_memory.cpp
    armbat/src/kernel/guest_modules.cpp
    armbat/src/loader/dynamic_loader.cpp
    armbat/src/loader/static_loader.cpp
    armbat/src/runtime/crash_handler.cpp
    armbat/src/runtime/handles.cpp
    armbat/src/runtime/log.cpp
    armbat/src/runtime/symbolizer.cpp
    armbat/src/runtime/guest_container.cpp
)
target_compile_features(swd3e_aot PRIVATE cxx_std_20)
target_include_directories(swd3e_aot PRIVATE . armbat/include lifted)
target_compile_options(swd3e_aot PRIVATE -ffunction-sections -fdata-sections -fvisibility=hidden)
target_link_options(swd3e_aot PRIVATE -Wl,--gc-sections -Wl,--no-undefined)
target_link_libraries(swd3e_aot PRIVATE swd3e_lifted tianzhihen_sdl2 z log OpenSLES android dl)
