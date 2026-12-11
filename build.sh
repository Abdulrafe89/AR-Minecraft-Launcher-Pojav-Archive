#!/data/data/com.termux/files/usr/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$ROOT"

SDK=${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}
if [ -z "$SDK" ]; then
    for candidate in "$HOME/Android/Sdk" "$HOME/android-sdk" "$PREFIX/opt/android-sdk"; do
        if [ -d "$candidate" ]; then SDK=$candidate; break; fi
    done
fi
if [ -z "$SDK" ] || [ ! -d "$SDK/platforms/android-36" ] || [ ! -d "$SDK/ndk/29.0.14206865" ]; then
    echo "Android SDK platform 36 and NDK 29.0.14206865 are required." >&2
    echo "Set ANDROID_SDK_ROOT to an SDK containing both, or build with GitHub Actions." >&2
    exit 2
fi
export ANDROID_SDK_ROOT=$SDK
export ANDROID_HOME=$SDK
./gradlew --no-daemon :app_pojavlauncher:assembleFullDebug
APK=app_pojavlauncher/build/outputs/apk/full/debug/app_pojavlauncher-full-debug.apk
if [ ! -f "$APK" ]; then
    echo "Gradle completed but expected APK is missing: $APK" >&2
    exit 3
fi
cp "$APK" "$ROOT/AR_Minecraft_Launcher.apk"
echo "APK: $ROOT/AR_Minecraft_Launcher.apk"
if [ -d "$HOME/storage/downloads" ] && [ -w "$HOME/storage/downloads" ]; then
    cp "$APK" "$HOME/storage/downloads/AR_Minecraft_Launcher.apk"
    echo "Copied: $HOME/storage/downloads/AR_Minecraft_Launcher.apk"
fi
