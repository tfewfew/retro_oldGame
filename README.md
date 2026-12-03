# retro_oldGame

《轩辕剑叁外传 天之痕》Android 3.1.0 的维护工程，包名为 `com.softstar.swd3e`，原 APK 的版本号为 116。

## 工程内容

- `app/src/main/java/com/softstar/swd3e` 是参与 Gradle 构建的应用 Java 源码。掌机输入和 SDL 桥接可从 `SDLSurface.java` 和 `SDLJoystickHandler_API12.java` 开始。
- `decompiled/java` 是 APK 中 DEX 的完整 JADX 导出。旧第三方库的 Java 用于阅读和比对，运行时由 `apktool/smali` 中的发行字节码重建。
- `apktool` 保存完整的解包副本，包括 Smali、清单、资源、原始包内附带的文件，以及 32 位 ARM 原生库。原生游戏引擎由 `libSWD3E.so` 提供。
- Gradle 先编译应用 Java，再用编译结果替换重建 DEX 中对应的类。最终 APK 沿用基线的资源编号和原生库，并完成对齐与签名。

## 构建和安装

用 Android Studio 打开仓库根目录，Gradle JDK 选用 JDK 21。SDK 需要 Android API 36 和 Build Tools 36.1.0。首次构建会获取并校验 Apktool、dex2jar 和 dexlib2。

```powershell
.\gradlew.bat :app:assembleDebug
```

签名 APK 位于 `app/build/outputs/apk/debug/app-debug.apk`。默认使用 Android 的 debug keystore。覆盖安装此前的本地开发版时，在未跟踪的 `local.properties` 中配置原证书。如果其口令和 Android 默认调试口令不同，在构建时通过环境变量 `RETRO_SIGNING_STORE_PASSWORD` 提供。

```properties
retro.signingStore=C:/path/to/swd3e-dev-signing.p12
retro.signingAlias=swd3e-dev
```

用 Android Studio 的 Run 或以下命令安装。运行还需要设备存储中的 `Android/obb/com.softstar.swd3e/main.56.com.softstar.swd3e.obb`。使用各自已经持有的 OBB，Git 会排除它和本地签名文件。

```powershell
.\gradlew.bat :app:installDebug
```
