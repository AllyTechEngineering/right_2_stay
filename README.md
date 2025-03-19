# MyRightToStay App

Undocumented Immigrant Educational App

## Getting Started

# Sending SMS in a Flutter App

This document provides details on how to send SMS messages from a Flutter app using the `url_launcher` package for both iOS and Android.

---

## **1. Using `url_launcher` to Open the Default SMS App**
The easiest way to send an SMS in Flutter is by opening the device's default SMS app with a pre-filled message.

### **Dependencies**
Add `url_launcher` to your `pubspec.yaml`:
```yaml
dependencies:
  flutter:
    sdk: flutter
  url_launcher: ^6.1.14 # Check for latest version
```

### **Implementation**
Import the package:
```dart
import 'package:url_launcher/url_launcher.dart';
```

Create a function to launch the SMS app:
```dart
Future<void> sendSMS(String phoneNumber, String message) async {
  final Uri smsUri = Uri.parse('sms:$phoneNumber?body=${Uri.encodeComponent(message)}');

  if (await canLaunchUrl(smsUri)) {
    await launchUrl(smsUri);
  } else {
    throw 'Could not launch SMS';
  }
}
```

### **Usage Example**
```dart
ElevatedButton(
  onPressed: () {
    sendSMS("+1234567890", "Hello, this is a test message from MyRightToStay.");
  },
  child: Text("Send SMS"),
)
```

---

## **2. Sending SMS to Multiple Recipients**
To send an SMS to multiple contacts, separate phone numbers with commas:

### **Function for Multiple Recipients**
```dart
Future<void> sendSMSToMultipleRecipients(List<String> phoneNumbers, String message) async {
  final String recipients = phoneNumbers.join(','); // Join numbers with a comma
  final Uri smsUri = Uri.parse('sms:$recipients?body=${Uri.encodeComponent(message)}');

  if (await canLaunchUrl(smsUri)) {
    await launchUrl(smsUri);
  } else {
    throw 'Could not launch SMS';
  }
}
```

### **Usage Example**
```dart
ElevatedButton(
  onPressed: () {
    List<String> emergencyContacts = [
      "+1234567890",
      "+0987654321",
      "+1122334455"
    ];

    sendSMSToMultipleRecipients(emergencyContacts,
      "This is an emergency message. I have been arrested. Please help!"
    );
  },
  child: Text("Send Emergency SMS"),
)
```

---

## **3. Required Permissions**
Since `url_launcher` only opens the default SMS app, **no special permissions** are required.

| Platform | Permissions Required? |
|----------|----------------------|
| **Android** | ❌ No permissions needed |
| **iOS** | ❌ No permissions needed |

---

## **4. Alternative: Direct SMS Sending (Android Only)**
If you need to send an SMS **directly without opening the messaging app**, use the `telephony` package (**Android only**).

### **Installation**
```yaml
dependencies:
  telephony: ^0.2.0
```

### **Android Manifest Permissions**
📍 Add these permissions to `AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.SEND_SMS"/>
<uses-permission android:name="android.permission.RECEIVE_SMS"/>
<uses-permission android:name="android.permission.READ_SMS"/>
```

### **Implementation for Direct SMS (Android Only)**
```dart
import 'package:telephony/telephony.dart';

final Telephony telephony = Telephony.instance;

Future<void> sendDirectSMS(String phoneNumber, String message) async {
  bool? permissionsGranted = await telephony.requestSmsPermissions;
  if (permissionsGranted ?? false) {
    telephony.sendSms(
      to: phoneNumber,
      message: message,
    );
  } else {
    print("SMS permission not granted");
  }
}
```

### **Usage Example**
```dart
ElevatedButton(
  onPressed: () {
    sendDirectSMS("+1234567890", "Hello, this is a test message from MyRightToStay.");
  },
  child: Text("Send SMS Directly"),
)
```

**⚠️ Important Notes:**
- `telephony` **only works on Android**.
- **iOS does NOT allow direct SMS sending** due to security restrictions.
- **For iOS, you must use `url_launcher` to open the Messages app.**

---

## **🚀 Summary**
| Feature | `url_launcher` (Android & iOS) | `telephony` (Android Only) |
|---------|-------------------------------|----------------------------|
| Opens default SMS app | ✅ Yes | ❌ No |
| Sends SMS automatically | ❌ No | ✅ Yes |
| Requires user action | ✅ Yes | ❌ No |
| Works on iOS | ✅ Yes | ❌ No |
| Requires SMS permissions | ❌ No | ✅ Yes |

### **Recommended Approach**
- ✅ **Use `url_launcher`** if you want to **open the default SMS app** with a prefilled message (Works on Android & iOS).
- ✅ **Use `telephony`** if you need to **send SMS directly** without user interaction (**Android only**).

Would you like to add Firebase Firestore support to store emergency contacts? 🚀😊

