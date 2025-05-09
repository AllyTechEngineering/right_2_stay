# 📦 Android Google Play Release Guide for MyRightToStay
**Version:** `1.0.0`  
**Build Code:** `2`  
**Track:** Closed Testing  
**Project Managed via:** `build.gradle.kts` only (no versioning in `pubspec.yaml`)

---

## ✅ Step 1: Confirm Android Versioning in `build.gradle.kts`

Your `android/app/build.gradle.kts` is already correctly set:

```kotlin
defaultConfig {
    applicationId = "com.allytechllc.right_2_stay"
    minSdk = 21
    targetSdk = 34
    versionCode = 2       // This is the build number
    versionName = "1.0.0" // This is the user-visible version
}
```

> 📌 You are **not** using `pubspec.yaml` for Android version control, which is valid and preferred in this setup.

---

## ✅ Step 2: Build the Release App Bundle

From your project root, run the following commands in your terminal:

```bash
flutter clean
flutter pub get
flutter build appbundle
```

This will output your `.aab` file to:

```
build/app/outputs/bundle/release/app-release.aab
```

---

## ✅ Step 3: Upload to Google Play Console

1. Visit: [https://play.google.com/console](https://play.google.com/console)
2. Select your app (MyRightToStay)
3. Go to **Testing > Closed Testing** (or whichever track you're using)
4. Click **"Create new release"**
5. Upload the `app-release.aab` file
6. Add **Release notes** (example: _Minor fixes and optimizations_)
7. Click **Save**
8. Click **Review release**
9. Click **Start rollout to Closed testing**

---

## 🔍 Confirm Version

After uploading:
- Google Play Console will show:
  - Version code: `2`
  - Version name: `1.0.0`

You're all set for closed testing rollout.
