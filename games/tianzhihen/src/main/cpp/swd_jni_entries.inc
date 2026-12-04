// Java class, method, lifted module and Thumb entry, JNI return and receiver, parameters, arguments.
SWD_JNI(SDLActivity, BackPressed, swd, 0x2c411, void, jclass, (), ())
SWD_JNI(SDLActivity, SetSoundVolume, swd, 0x2c3c9, void, jclass, (jint volume), (Word(volume)))
SWD_JNI(SDLActivity, SoundVolumeCtrlDown, swd, 0x2c375, jint, jclass, (), ())
SWD_JNI(SDLActivity, SoundVolumeCtrlUp, swd, 0x2c31d, jint, jclass, (), ())
SWD_JNI(SDLActivity, definit, swd, 0x2c421, void, jclass, (jobject context), (context))
SWD_JNI(SDLActivity, nativeInit, swd, 0x2b8b9, jint, jclass, (jobject arguments), (arguments))

SWD_JNI(SDLActivity, nativeAddJoystick, sdl, 0x2c6e1, jint, jclass,
        (jint device, jstring name, jint accelerator, jint buttons, jint axes, jint hats, jint balls),
        (Word(device), name, Word(accelerator), Word(buttons), Word(axes), Word(hats), Word(balls)))
SWD_JNI(SDLActivity, nativeFlipBuffers, sdl, 0x2c779, void, jclass, (), ())
SWD_JNI(SDLActivity, nativeGetHint, sdl, 0x2c941, jstring, jclass, (jstring name), (name))
SWD_JNI(SDLActivity, nativeLowMemory, sdl, 0x2c7d5, void, jclass, (), ())
SWD_JNI(SDLActivity, nativePause, sdl, 0x2c815, void, jclass, (), ())
SWD_JNI(SDLActivity, nativeQuit, sdl, 0x2c7dd, void, jclass, (), ())
SWD_JNI(SDLActivity, nativeRemoveJoystick, sdl, 0x2c735, jint, jclass, (jint device), (Word(device)))
SWD_JNI(SDLActivity, nativeResume, sdl, 0x2c881, void, jclass, (), ())
SWD_JNI(SDLActivity, onNativeAccel, sdl, 0x2c7b9, void, jclass,
        (jfloat x, jfloat y, jfloat z), (Word(x), Word(y), Word(z)))
SWD_JNI(SDLActivity, onNativeHat, sdl, 0x2c6d5, void, jclass,
        (jint device, jint hat, jint x, jint y), (Word(device), Word(hat), Word(x), Word(y)))
SWD_JNI(SDLActivity, onNativeJoy, sdl, 0x2c6c9, void, jclass,
        (jint device, jint axis, jfloat value), (Word(device), Word(axis), Word(value)))
SWD_JNI(SDLActivity, onNativeKeyDown, sdl, 0x2c789, void, jclass, (jint key), (Word(key)))
SWD_JNI(SDLActivity, onNativeKeyUp, sdl, 0x2c791, void, jclass, (jint key), (Word(key)))
SWD_JNI(SDLActivity, onNativeKeyboardFocusLost, sdl, 0x2c799, void, jclass, (), ())
SWD_JNI(SDLActivity, onNativePadDown, sdl, 0x2c6b9, jint, jclass,
        (jint device, jint key), (Word(device), Word(key)))
SWD_JNI(SDLActivity, onNativePadUp, sdl, 0x2c6c1, jint, jclass,
        (jint device, jint key), (Word(device), Word(key)))
SWD_JNI(SDLActivity, onNativeResize, sdl, 0x2c6ad, void, jclass,
        (jint width, jint height, jint format, jfloat rate), (Word(width), Word(height), Word(format), Word(rate)))
SWD_JNI(SDLActivity, onNativeSurfaceChanged, sdl, 0x2ca05, void, jclass, (), ())
SWD_JNI(SDLActivity, onNativeSurfaceDestroyed, sdl, 0x2c73d, void, jclass, (), ())
SWD_JNI(SDLActivity, onNativeTouch, sdl, 0x2c79d, void, jclass,
        (jint device, jint finger, jint action, jfloat x, jfloat y, jfloat pressure),
        (Word(device), Word(finger), Word(action), Word(x), Word(y), Word(pressure)))

SWD_JNI(SDLInputConnection, nativeCommitText, sdl, 0x2c8ed, void, jobject,
        (jstring text, jint cursor), (text, Word(cursor)))
SWD_JNI(SDLInputConnection, nativeSetComposingText, sdl, 0x2c915, void, jobject,
        (jstring text, jint cursor), (text, Word(cursor)))
