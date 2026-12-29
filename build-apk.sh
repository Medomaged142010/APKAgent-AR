#!/usr/bin/env bash
# بناء APKAgent (نسخة عربية + مزوّد API مخصّص) — بدون Android Studio
# المتطلبات: JDK 17 · Android SDK (platforms;android-35, build-tools;35.0.0) · إنترنت أول مرة
set -euo pipefail
cd "$(dirname "$0")"

SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-$HOME/Android/Sdk}}"
[ -d "$SDK" ] || { echo "✖ لم أجد Android SDK — مرّر ANDROID_SDK_ROOT=/path/to/sdk"; exit 1; }
echo "sdk.dir=$SDK" > local.properties

JAVA_BIN="java"
if [ -n "${JAVA_HOME:-}" ] && [ -x "$JAVA_HOME/bin/java" ]; then JAVA_BIN="$JAVA_HOME/bin/java"; fi
"$JAVA_BIN" -version 2>&1 | head -2

chmod +x gradlew
./gradlew assembleDebug --stacktrace

APK="app/build/outputs/apk/debug/app-debug.apk"
[ -f "$APK" ] || { echo "✖ فشل البناء"; exit 1; }

mkdir -p dist
OUT="dist/APKAgent-4.6.1-ar.apk"
cp "$APK" "$OUT"
echo
echo "✔ جاهز: $OUT  ($(du -h "$OUT" | cut -f1))"
if command -v sha256sum >/dev/null; then sha256sum "$OUT"; else shasum -a 256 "$OUT"; fi
echo "التثبيت: adb install -r $OUT"
