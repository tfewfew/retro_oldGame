cmake_minimum_required(VERSION 3.24)
project(retro_swd3e LANGUAGES C CXX)

file(GLOB lifted_sources CONFIGURE_DEPENDS lifted/*.c)
add_library(swd3e_lifted STATIC ${lifted_sources} lifted/swd_funcs_allocator.cpp)
target_compile_features(swd3e_lifted PRIVATE cxx_std_20)
target_include_directories(swd3e_lifted PUBLIC lifted/runtime)
target_compile_options(swd3e_lifted PRIVATE -O1 -fexceptions -fstack-protector-strong -ffp-contract=off -fno-math-errno
    -Wno-parentheses-equality -ffunction-sections -fdata-sections -fvisibility=hidden)
set_target_properties(swd3e_lifted PROPERTIES POSITION_INDEPENDENT_CODE ON)

add_library(tianzhihen_sdl2 SHARED IMPORTED)
set_target_properties(tianzhihen_sdl2 PROPERTIES
    IMPORTED_LOCATION "${CMAKE_CURRENT_SOURCE_DIR}/../jniLibs/arm64-v8a/libSDL2_tianzhihen.so"
    INTERFACE_INCLUDE_DIRECTORIES "${CMAKE_CURRENT_SOURCE_DIR}/third_party/sdl2/include")
target_include_directories(swd3e_lifted PRIVATE .)
target_link_libraries(swd3e_lifted PRIVATE tianzhihen_sdl2)

set(sdl_image_dir third_party/sdl_image)
file(GLOB sdl_image_sources CONFIGURE_DEPENDS
    "${sdl_image_dir}/IMG*.c" "${sdl_image_dir}/libpng/png*.c")
add_library(tianzhihen_image STATIC ${sdl_image_sources})
set_target_properties(tianzhihen_image PROPERTIES POSITION_INDEPENDENT_CODE ON)
target_include_directories(tianzhihen_image PUBLIC ${sdl_image_dir} PRIVATE ${sdl_image_dir}/libpng)
target_compile_definitions(tianzhihen_image PRIVATE LOAD_BMP LOAD_GIF LOAD_LBM LOAD_PCX
    LOAD_PNG LOAD_PNM LOAD_TGA LOAD_XCF LOAD_XPM LOAD_XV PNG_ARM_NEON_OPT=0)
target_compile_options(tianzhihen_image PRIVATE -ffunction-sections -fdata-sections -fvisibility=hidden)
target_link_libraries(tianzhihen_image PUBLIC tianzhihen_sdl2 PRIVATE z)

set(sdl_ttf_dir third_party/sdl_ttf)
set(freetype_dir ${sdl_ttf_dir}/freetype)
set(freetype_units
    autofit/autofit.c
    base/ftbase.c base/ftbbox.c base/ftbdf.c base/ftbitmap.c base/ftcid.c
    base/ftdebug.c base/ftfstype.c base/ftgasp.c base/ftglyph.c base/ftgxval.c
    base/ftinit.c base/ftlcdfil.c base/ftmm.c base/ftotval.c base/ftpatent.c
    base/ftpfr.c base/ftstroke.c base/ftsynth.c base/ftsystem.c base/fttype1.c
    base/ftwinfnt.c base/ftxf86.c
    bdf/bdf.c bzip2/ftbzip2.c cache/ftcache.c cff/cff.c cid/type1cid.c
    gzip/ftgzip.c lzw/ftlzw.c pcf/pcf.c pfr/pfr.c psaux/psaux.c
    pshinter/pshinter.c psnames/psmodule.c raster/raster.c sfnt/sfnt.c
    smooth/smooth.c truetype/truetype.c type1/type1.c type42/type42.c winfonts/winfnt.c)
list(TRANSFORM freetype_units PREPEND "${freetype_dir}/src/")
add_library(tianzhihen_ttf STATIC "${sdl_ttf_dir}/SDL_ttf.c" ${freetype_units})
set_target_properties(tianzhihen_ttf PROPERTIES POSITION_INDEPENDENT_CODE ON)
target_include_directories(tianzhihen_ttf PUBLIC ${sdl_ttf_dir} PRIVATE ${freetype_dir}/include)
target_compile_definitions(tianzhihen_ttf PRIVATE FT2_BUILD_LIBRARY)
target_compile_options(tianzhihen_ttf PRIVATE -ffunction-sections -fdata-sections -fvisibility=hidden)
target_link_libraries(tianzhihen_ttf PUBLIC tianzhihen_sdl2)

add_library(tianzhihen_media STATIC
    third_party/sdl_mixer/dynamic_mp3.c
    third_party/sdl_mixer/effect_position.c
    third_party/sdl_mixer/effect_stereoreverse.c
    third_party/sdl_mixer/effects_internal.c
    third_party/sdl_mixer/load_aiff.c
    third_party/sdl_mixer/load_voc.c
    third_party/sdl_mixer/mixer.c
    third_party/sdl_mixer/music.c
    third_party/sdl_mixer/wavestream.c
    third_party/smpeg/MPEG.cpp
    third_party/smpeg/MPEGlist.cpp
    third_party/smpeg/MPEGring.cpp
    third_party/smpeg/MPEGstream.cpp
    third_party/smpeg/MPEGsystem.cpp
    third_party/smpeg/smpeg.cpp
    third_party/smpeg/audio/MPEGaudio.cpp
    third_party/smpeg/audio/bitwindow.cpp
    third_party/smpeg/audio/filter.cpp
    third_party/smpeg/audio/filter_2.cpp
    third_party/smpeg/audio/hufftable.cpp
    third_party/smpeg/audio/mpeglayer1.cpp
    third_party/smpeg/audio/mpeglayer2.cpp
    third_party/smpeg/audio/mpeglayer3.cpp
    third_party/smpeg/audio/mpegtable.cpp
    third_party/smpeg/audio/mpegtoraw.cpp
    third_party/smpeg/video/MPEGvideo.cpp
    third_party/smpeg/video/decoders.cpp
    third_party/smpeg/video/floatdct.cpp
    third_party/smpeg/video/gdith.cpp
    third_party/smpeg/video/jrevdct.cpp
    third_party/smpeg/video/motionvec.cpp
    third_party/smpeg/video/parseblock.cpp
    third_party/smpeg/video/readfile.cpp
    third_party/smpeg/video/util.cpp
    third_party/smpeg/video/video.cpp
)
set_target_properties(tianzhihen_media PROPERTIES POSITION_INDEPENDENT_CODE ON)
target_include_directories(tianzhihen_media PUBLIC third_party/sdl_mixer third_party/smpeg PRIVATE .)
target_compile_definitions(tianzhihen_media PRIVATE WAV_MUSIC MP3_MUSIC NOCONTROLS THREADED_AUDIO
    STDC_HEADERS HAVE_STDIO_H HAVE_STDLIB_H HAVE_STDINT_H HAVE_STRING_H HAVE_SYS_TYPES_H
    HAVE_SYS_STAT_H HAVE_UNISTD_H)
target_compile_options(tianzhihen_media PRIVATE -Wno-register -Wno-narrowing
    -ffunction-sections -fdata-sections -fvisibility=hidden)
target_link_libraries(tianzhihen_media PUBLIC tianzhihen_sdl2)
target_link_libraries(swd3e_lifted PRIVATE tianzhihen_media)

add_library(swd3e_aot SHARED
    swd_jni.cpp
    swd_game.cpp
    swd_random.cpp
    swd_runtime.cpp
    swd_font.cpp
    swd_image.cpp
    swd_game_file.cpp
    swd_event.cpp
    swd_display.cpp
    swd_android.cpp
    swd_input.cpp
    swd_native_sdl.cpp
    swd_sdl_audio.cpp
    swd_video.cpp
    swd_sdl_rw.cpp
    swd_sdl_surface.cpp
    swd_aot.cpp
    static_images.cpp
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
target_link_options(swd3e_aot PRIVATE -Wl,--gc-sections -Wl,--no-undefined
    -Wl,--exclude-libs,libtianzhihen_media.a)
target_link_libraries(swd3e_aot PRIVATE swd3e_lifted tianzhihen_media tianzhihen_image
    tianzhihen_ttf tianzhihen_sdl2 z log OpenSLES android dl)
