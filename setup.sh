#!/data/data/com.termux/files/usr/bin/sh
set -eu

if [ -n "${PREFIX:-}" ] && command -v pkg >/dev/null 2>&1; then
    pkg install -y git openjdk-21
fi
if ! command -v java >/dev/null 2>&1; then
    echo "JDK 21 is required. Install it with your platform package manager." >&2
    exit 1
fi
JAVA_MAJOR=$(java -version 2>&1 | sed -n '1s/.*version "\([0-9]*\).*/\1/p')
if [ "${JAVA_MAJOR:-0}" -lt 21 ]; then
    echo "JDK 21 or later is required; found Java ${JAVA_MAJOR:-unknown}." >&2
    exit 1
fi
if ! git submodule status >/dev/null 2>&1; then
    echo "Run this script inside the cloned repository." >&2
    exit 1
fi
git submodule update --init --recursive
SDK=${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}
if [ -z "$SDK" ] || [ ! -d "$SDK/platforms/android-36" ] || [ ! -d "$SDK/ndk/29.0.14206865" ]; then
    echo "JDK and submodules are ready. Android SDK platform 36 and NDK 29.0.14206865 are not configured."
    echo "Install those packages with Android SDK Manager, or run the AR Android Build workflow on GitHub."
else
    echo "JDK, Android SDK, NDK, and submodules are ready. Run ./build.sh."
fi
