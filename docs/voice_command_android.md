
# Voice Commands in Android (Flutter App Support)

This guide summarizes how voice commands work on Android, especially for use in a Flutter app like Right to Stay. It focuses on making the app accessible using Android's built-in tools, including Google Assistant and Voice Access.

---

## ✅ What Android Supports with Voice Commands

| Feature                                      | Supported? | Notes |
|----------------------------------------------|------------|-------|
| Launch your Flutter app with voice           | ✅         | “Hey Google, open Right to Stay”  
| Navigate to specific screen via deep link    | ✅         | Use `uni_links` with intent filters  
| Trigger app actions (like emergency mode)    | ⚠️ Partial | Requires Voice Access or native integration  
| Voice control inside the app (tap/send)      | ✅         | With Android Voice Access accessibility feature  
| Automatic SMS sending                        | ❌         | Still requires user interaction due to OS security

---

## 🧠 Key Tools

### 1. Google Assistant

- Use for opening the app:  
  “Hey Google, open Right to Stay”

- Can trigger routines (if created by the user)

### 2. Voice Access (Android Accessibility)

- Lets users say:
  - “Tap 1”
  - “Scroll down”
  - “Tap Send”
- Works great with properly labeled buttons and UI elements

---

## ✅ Best Practices for Flutter Apps

### Use clear, visible buttons

Ensure all interactable widgets (buttons, icons) are visible on screen and not hidden behind gestures.

### Add tooltips or semantics

```dart
IconButton(
  icon: Icon(Icons.sms_outlined),
  tooltip: 'Enviar mensaje de emergencia a Juan',
  onPressed: () {},
)
```

This improves screen reader and Voice Access understanding.

### Ensure logical layout order

Voice Access navigates the app as it’s built — top-to-bottom, left-to-right. Use logical layout order in your widget tree.

---

## 🌐 Language Support

- If a user sets their device language to **Spanish**, all Voice Access and Assistant commands must be in Spanish.
  - “Tocar uno” (Tap 1)
  - “Desplazarse hacia abajo” (Scroll down)
  - “Enviar” (Send)

Your app’s ARB localization ensures labels match this flow.

---

## ✅ Summary

| Goal                              | Solution                       |
|-----------------------------------|--------------------------------|
| Launch app with voice             | Google Assistant               |
| Navigate hands-free               | Voice Access (UI labels help)  |
| Tap and scroll using voice        | Ensure accessible widgets      |
| Use emergency mode hands-free     | Design emergency flow with visible, tappable elements |
| Work in Spanish                   | Localize UI + user sets system language |

---

## ⏭ Coming Next?

- Android App Shortcuts
- Deep link + IntentFilter setup
- Optional: App Actions + native integration

---

**Last updated:** April 2025
