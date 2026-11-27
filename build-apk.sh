#!/usr/bin/env bash
set -euo pipefail

echo "Installing dependencies..."
npm install

if [ ! -d "android" ]; then
  echo "Creating Android project..."
  npx cap add android
fi

echo "Generating Android launcher icons..."
npx capacitor-assets generate --android || true

echo "Syncing web code into Android..."
npx cap sync android

echo "Building debug APK..."
cd android
./gradlew assembleDebug

echo ""
echo "APK built successfully:"
echo "  android/app/build/outputs/apk/debug/app-debug.apk"
