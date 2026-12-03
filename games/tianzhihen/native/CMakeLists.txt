cmake_minimum_required(VERSION 3.24)
project(retro_swd3e LANGUAGES C CXX ASM)

set(ARMBAT_GUEST_RUNTIME_BIONIC ON CACHE BOOL "" FORCE)
add_subdirectory("${SWD_ARMBAT}" armbat EXCLUDE_FROM_ALL)

set(lifted_dir "${CMAKE_CURRENT_SOURCE_DIR}/lifted")
file(GLOB lifted_sources CONFIGURE_DEPENDS "${lifted_dir}/*.c")
add_library(swd3e_lifted STATIC ${lifted_sources})
target_include_directories(swd3e_lifted PUBLIC "${lifted_dir}/runtime")
target_compile_options(swd3e_lifted PRIVATE -O1 -ffp-contract=off -fno-math-errno
    -Wno-parentheses-equality -ffunction-sections -fdata-sections -fvisibility=hidden)
set_target_properties(swd3e_lifted PROPERTIES POSITION_INDEPENDENT_CODE ON)

target_sources(armbat_core PRIVATE swd_aot.cpp)
target_compile_definitions(armbat_core PRIVATE SWD_AOT_TEST=1)
target_include_directories(armbat_core PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}" "${lifted_dir}")
target_include_directories(armbat_core SYSTEM PRIVATE "${SWD_ARMBAT}/third_party/boost")
target_link_libraries(armbat_core PRIVATE swd3e_lifted mcl fmt::fmt)

add_library(swd3e_aot SHARED swd_jni.cpp)
target_compile_features(swd3e_aot PRIVATE cxx_std_20)
target_include_directories(swd3e_aot PRIVATE "${lifted_dir}/runtime")
target_compile_options(swd3e_aot PRIVATE -ffunction-sections -fdata-sections -fvisibility=hidden)
target_link_options(swd3e_aot PRIVATE -Wl,--gc-sections -Wl,--no-undefined)
target_link_libraries(swd3e_aot PRIVATE armbat_core log)
