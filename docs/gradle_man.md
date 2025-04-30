
# Android Project Structure in Flutter

✅ **Yes — this is correct!**  
In Flutter (and any Android app), you have **two levels** of Gradle files and Manifest files:

---

## 🛠 1. Project-Level Files (Global Settings)

These live at the **top** of your project (`android/` folder):

| File | Purpose |
|:---|:---|
| `android/build.gradle` | Configures settings for the **entire Android project**, like the Gradle plugin version, repositories (Maven, Google), etc. |
| `android/settings.gradle` | Lists included modules (usually just `:app`) and sets up the project structure. |
| `android/gradle.properties` | Sets global Gradle properties (e.g., JVM memory, enabling/disabling features). |

---

## 🛠 2. App-Level Files (Your App-Specific Settings)

These live inside the `android/app/` folder:

| File | Purpose |
|:---|:---|
| `android/app/build.gradle` | Configures **how your app is built**, including application ID, min/max SDK version, version code, signing config, dependencies like Firebase, etc. |
| `android/app/src/main/AndroidManifest.xml` | Declares **permissions**, app name, app theme, launcher activity, and intent filters. |

---

## 📦 Diagram: File Structure Overview

```
right_2_stay/
├── android/
│   ├── build.gradle           # Project-wide Gradle settings
│   ├── settings.gradle        # Project modules
│   ├── gradle.properties      # Global Gradle properties
│   └── app/
│       ├── build.gradle       # App-specific Gradle settings
│       └── src/main/
│           └── AndroidManifest.xml   # App-specific Android settings
```

---

## 🧠 In Simple Terms:

| You want to... | You edit... |
|:---|:---|
| Set app ID, version, min SDK, dependencies | `android/app/build.gradle` |
| Add permissions (like Internet, Location), declare app icon, main activity | `android/app/src/main/AndroidManifest.xml` |
| Change global Android/Gradle versions or repository sources | `android/build.gradle` |
| Add or configure project modules | `android/settings.gradle` |

---

## 🚀 Quick Example

**Add internet permission** → edit `AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

**Change min SDK version** → edit `app/build.gradle`:

```gradle
defaultConfig {
    applicationId "com.allytechllc.right_2_stay"
    minSdkVersion 21
    targetSdkVersion 34
    versionCode 1
    versionName "1.0.0"
}
```

---
