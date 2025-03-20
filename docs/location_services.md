# Location Services in Flutter (iOS & Android)

## 📍 What Location Information Can You Access?
When properly configured, **Flutter’s `geolocator` package** (or similar APIs) can provide:

### **Basic Location Data (Standard GPS Info)**
- ✅ **Latitude & Longitude** → (e.g., `37.7749, -122.4194` for San Francisco, CA)
- ✅ **Altitude** → (e.g., `30.5` meters above sea level)
- ✅ **Accuracy** → (e.g., `±5 meters`, based on GPS, WiFi, or Cell Tower triangulation)
- ✅ **Speed** → (e.g., `5.2` m/s, useful if the user is moving)
- ✅ **Heading (Bearing)** → (e.g., `270°`, indicating direction of travel)

### **🌆 Address Data (Requires Reverse Geocoding)**
- 🚧 **Street Address** → Needs an API (Google Maps, Apple Maps, OpenStreetMap)
- 🚧 **City & State** → Needs reverse geocoding
- 🚧 **ZIP Code & Country** → Needs reverse geocoding

> **Reverse geocoding** converts **latitude/longitude** into a readable address via a third-party API.

---

## 📲 What Data Can Be Sent in a Text Message?

### **Option 1: Send GPS Coordinates**
```
URGENT: I need help! My location is:
Lat: 37.7749, Lng: -122.4194
```

### **Option 2: Send a Google Maps Link**
```
URGENT: I need help! Track my location:
https://www.google.com/maps?q=37.7749,-122.4194
```
➡️ Clicking this opens **Google Maps** with a pin at the user's location.

### **Option 3: Send a Reverse Geocoded Address (If Available)**
```
URGENT: I need help! My last known location:
123 Main St, San Francisco, CA 94103
https://www.google.com/maps?q=37.7749,-122.4194
```

---

## 🔒 Required Permissions for iOS & Android

### **iOS: Update `Info.plist`**
Modify your `ios/Runner/Info.plist` file:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs access to your location for emergency contacts.</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>This app uses your location to send help if needed.</string>
```

### **Android: Update `AndroidManifest.xml`**
Modify your `android/app/src/main/AndroidManifest.xml` file:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

---

## 🛠 Flutter Code to Get GPS Location

### **1️⃣ Install `geolocator` Package**
```yaml
dependencies:
  geolocator: ^10.0.0
```

### **2️⃣ Request Permission and Get Location**
```dart
import 'package:geolocator/geolocator.dart';

Future<Position?> _getLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) return null; // Location services are disabled

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) return null;
  }

  if (permission == LocationPermission.deniedForever) return null;

  return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high);
}
```

### **3️⃣ Generate a Google Maps Link**
```dart
Future<String> getLocationMessage() async {
  Position? position = await _getLocation();

  if (position != null) {
    return "URGENT: I need help! Track my location:
"
        "https://www.google.com/maps?q=${position.latitude},${position.longitude}";
  } else {
    return "Unable to retrieve location. Please check location permissions.";
  }
}
```

---

## **🔹 Summary**
- 📍 **Available Data**: Latitude, Longitude, Altitude, Speed, Accuracy, Heading.
- 🌆 **Street Address?** Needs reverse geocoding with an API.
- 📲 **How to Send Data in a Text?**
  - ✅ **Option 1:** GPS coordinates (`Lat, Lng`).
  - ✅ **Option 2:** Google Maps Link (`https://www.google.com/maps?q=LAT,LNG`).
  - ✅ **Option 3:** Reverse Geocoded Address + Map Link.
- 🔒 **Permissions Required**:
  - **iOS:** `NSLocationWhenInUseUsageDescription` in `Info.plist`.
  - **Android:** `ACCESS_FINE_LOCATION` in `AndroidManifest.xml`.
- 🛠 **Code to Fetch GPS Data:** Use **`geolocator`** package.

Would you like to add **reverse geocoding** to fetch a full address? 🚀
