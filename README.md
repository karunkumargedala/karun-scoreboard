# Karun Scoreboard — Android APK Build Kit

Package ID: `com.karunkumar.scoreboard`
Version: `1.0.0` (code `1`)

Your complete offline HTML app is bundled in `www/index.html` along with app icons in `assets/`.

## Option 1: Build the APK in the Cloud (Free, No Android Studio Required)
1. Create a new repository on GitHub (public or private).
2. Upload all files from this folder (including `.github/workflows/build-apk.yml`).
3. Open the **Actions** tab on GitHub and click **Build Android APK** (or push to `main`).
4. Wait ~2 minutes, then download the **karun-scoreboard-v1.0.0-apk** zip from the workflow summary.
5. Transfer `app-debug.apk` to your Android phone and tap it to install.

## Option 2: Build Locally on Windows / Mac / Linux
Requires Node.js 18+ and Android Studio (or Java 17 + Android SDK):
```bash
npm install
npx cap add android
npx capacitor-assets generate --android
npx cap sync android
cd android
./gradlew assembleDebug
```
Your APK will be at `android/app/build/outputs/apk/debug/app-debug.apk`.

Or open in Android Studio to generate a signed release APK:
```bash
npx cap open android
```
Then choose **Build → Generate Signed Bundle / APK → APK**.
