# AR Minecraft Launcher

AR Minecraft Launcher is an independently branded Android distribution built from the open-source [PojavLauncher](https://github.com/TeamPojavLauncher/PojavLauncher) Android project. The existing Pojav game launcher, authentication, runtime, rendering, controls, and install pipeline remain the engine; this repository keeps the upstream implementation and notices rather than replacing it with a mock launcher.

This project is not affiliated with Mojang or Microsoft. Minecraft and Microsoft account services require a valid Minecraft: Java Edition entitlement and the user's own account. No game files are bundled. The upstream project and third-party components retain their respective licenses; see [LICENSE](LICENSE), [DISCLAIMER.md](DISCLAIMER.md), and component notices in the source tree. PojavLauncher is LGPL-3.0.

## Source and status

This repository is a fork of `TeamPojavLauncher/PojavLauncher`, branch `v3_openjdk`. AR-owned product work includes a custom dashboard layout, quick-access cards wired to the existing controls, profile, install, file, and launch actions, plus an AR application ID, label, palette, and vector icon. The project inherits upstream engine capabilities and limitations; renderer and mod-loader support depends on the selected Minecraft version, device drivers, and upstream implementation. Consult the upstream [README](https://github.com/TeamPojavLauncher/PojavLauncher/blob/v3_openjdk/README.md) and [issue tracker](https://github.com/TeamPojavLauncher/PojavLauncher/issues) for current compatibility details.

## Build on GitHub

The `AR Android Build` workflow compiles the full debug variant with its native code and submodules. From the repository, open **Actions → AR Android Build → Run workflow**. The job publishes `AR_Minecraft_Launcher.apk` as a downloadable workflow artifact when the build succeeds. A push to the `ar-launcher` branch also starts the workflow.

## Build locally

Requirements: JDK 21, Android SDK platform 36, Android build tools, NDK `29.0.14206865`, CMake, and the repository's recursive Git submodules. The source declares the SDK/NDK versions in Gradle; use Android Studio's SDK Manager or `sdkmanager` to install them and accept Android SDK licenses.

```sh
git clone --recurse-submodules https://github.com/Abdulrafe89/AR-Minecraft-Launcher.git
cd AR-Minecraft-Launcher
./setup.sh
./build.sh
```

`build.sh` runs `:app_pojavlauncher:assembleFullDebug`, preserving the upstream full-runtime debug variant. It copies the APK to the project root as `AR_Minecraft_Launcher.apk` and, when Termux shared storage is mounted and writable, to `~/storage/downloads/AR_Minecraft_Launcher.apk`. The upstream aggregate task `./gradlew :app_pojavlauncher:assembleDebug` is also available.

### Termux

Termux can provide the JDK and Git, but this checkout does not assume that Termux's `ndk-sysroot` is a full Android SDK/NDK installation. `setup.sh` checks for the required SDK components and reports what is missing; `build.sh` stops with a clear message if they are unavailable. Use the GitHub Actions build above when the Android SDK/NDK are not configured on the device. The workflow installs the exact platform and NDK versions and performs native compilation; it does not skip JNI.

## Local APK installation

Download the `AR_Minecraft_Launcher.apk` artifact from a successful Actions run, then install it on an ARM64 Android device. The application ID is `com.abdulrafe89.arminecraftlauncher`, so it installs separately from the upstream PojavLauncher package. Android may require enabling installation from the browser or file manager used to open the APK.

## Upstream attribution

PojavLauncher source and its native submodules remain in this repository with their upstream notices and history. This fork's branding does not change the licenses of PojavLauncher, OpenJDK, LWJGL, GL4ES, SDL, GLFW, or other components. Source modifications are published here for review under the applicable project licenses.
