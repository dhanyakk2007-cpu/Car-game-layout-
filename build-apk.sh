#!/usr/bin/env bash
# Builds StreetRacer.apk (debug-signed, installable by sideloading).
# Needs: Node 18+, JDK 17, Android SDK (install Android Studio), internet.
set -e
cd "$(dirname "$0")"

# 1) bundle three.js locally so the game works offline
[ -f www/three.min.js ] || curl -L -o www/three.min.js https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js

# 2) Capacitor + Android project
npm install
[ -d android ] || npx cap add android

# 3) force landscape + fullscreen (hides status bar, uses notch area)
MAN=android/app/src/main/AndroidManifest.xml
grep -q screenOrientation "$MAN" || sed -i.bak 's|<activity|<activity android:screenOrientation="sensorLandscape"|' "$MAN"
STY=android/app/src/main/res/values/styles.xml
grep -q windowFullscreen "$STY" || sed -i.bak 's|<style name="AppTheme.NoActionBar"[^>]*>|&\
        <item name="android:windowFullscreen">true</item>\
        <item name="android:windowLayoutInDisplayCutoutMode">shortEdges</item>|' "$STY"

# 4) point Gradle at the Android SDK
if [ ! -f android/local.properties ]; then
  SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
  [ -z "$SDK" ] && [ -d "$HOME/Library/Android/sdk" ] && SDK="$HOME/Library/Android/sdk"
  [ -z "$SDK" ] && [ -d "$HOME/Android/Sdk" ] && SDK="$HOME/Android/Sdk"
  [ -z "$SDK" ] && { echo "Android SDK not found. Install Android Studio or set ANDROID_HOME."; exit 1; }
  echo "sdk.dir=$SDK" > android/local.properties
fi

# 5) build
npx cap sync android
(cd android && ./gradlew assembleDebug)
cp android/app/build/outputs/apk/debug/app-debug.apk ./StreetRacer.apk
echo "Done -> $(pwd)/StreetRacer.apk"
