
# iOS Deep Link Panic Workflow (Flutter + Siri Shortcut)

This document outlines how to enable a Siri-activated emergency workflow using deep linking in your Flutter app on iOS. It allows a user to speak a Siri phrase to trigger an emergency alert that activates a Firebase Cloud Function to notify their emergency contacts.

---

## ✅ Overview

The user experience:

1. User creates a Siri Shortcut that opens a custom deep link.
2. Siri opens your app using that deep link.
3. Your app handles the link and runs `triggerEmergencyWorkflow()`.
4. This writes to Firestore and notifies contacts via push notifications (or other channels like SMS or email).

---

## 📦 Required Flutter Packages

- [`uni_links`](https://pub.dev/packages/uni_links)
- `firebase_core`, `cloud_firestore`, `firebase_messaging` (for alert flow)

---

## 🔗 Step 1: Define a Deep Link

Custom scheme example:
```
right2stay://panic
```

This link will open your app and route to a panic flow screen or trigger logic directly.

---

## 🔧 Step 2: Configure Deep Linking for iOS

In your `ios/Runner/Info.plist`, add:

```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>right2stay</string>
    </array>
  </dict>
</array>
```

---

## 🎯 Step 3: Handle the Deep Link in Flutter

In `main.dart` or your navigation handler:

```dart
Future<void> initUniLinks() async {
  try {
    final initialLink = await getInitialLink();
    if (initialLink != null) handleDeepLink(initialLink);

    linkStream.listen((String? link) {
      if (link != null) handleDeepLink(link);
    });
  } catch (e) {
    print('Error: $e');
  }
}

void handleDeepLink(String link) {
  if (link == 'right2stay://panic') {
    triggerEmergencyWorkflow();
  }
}
```

---

## 🚨 Step 4: Create the Siri Shortcut (User Instructions)

1. Open the **Shortcuts** app on iOS.
2. Tap **+** to create a new shortcut.
3. Tap **Add Action** → **Apps** → **Safari** → **Open URL**.
4. Enter the URL:
   ```
   right2stay://panic
   ```
5. Name the shortcut (e.g., "Run Panic Alert").
6. Tap the settings icon → **Add to Siri**.
7. Record your voice phrase: “Run panic alert” or “Ayuda ahora”.

---

## ✅ Step 5: Define the Emergency Trigger in Flutter

```dart
void triggerEmergencyWorkflow() {
  FirebaseFirestore.instance.collection('alerts').add({
    'userId': FirebaseAuth.instance.currentUser!.uid,
    'timestamp': Timestamp.now(),
    'type': 'panic',
  });
}
```

This triggers a Firebase Cloud Function to:
- Read emergency contacts
- Send push notifications or messages

---

## ❌ What You Cannot Do Without Native Code

| Action                              | Supported? |
|-------------------------------------|------------|
| Trigger Siri from Flutter           | ❌          |
| Register Siri Shortcuts from Dart   | ❌          |
| Run logic inside app on Siri phrase | ✅ (via deep link) |
| Launch panic alert automatically    | ✅ with deep link |

---

## 🧠 Notes

- If the user opens the app **normally**, the deep link is NOT triggered.
- If they use the Siri Shortcut, the deep link is passed and handled.

---

## 🛡 Security Tips

- Restrict Firestore writes with Firebase Auth rules.
- Cloud Function should verify the request origin and user UID.

---

**Last Updated:** April 2025
