
# 🔒 Security Checklist for Right to Stay App (Flutter + Firebase)

This checklist provides best practices and must-do steps to ensure your app is secure, especially when handling sensitive user data like emergency contacts and panic alerts.

---

## ✅ Firestore Security

- [ ] Use Firebase Auth (anonymous or real) to isolate user data
- [ ] Lock access per user with Firestore rules:
  ```js
  match /users/{userId}/emergency_contacts/{contactId} {
    allow read, write: if request.auth.uid == userId;
  }
  ```
- [ ] Test your rules with the Firestore Simulator
- [ ] Restrict panic alert triggers to authenticated users only

---

## ✅ Anonymous Authentication

- [ ] Use `signInAnonymously()` at app startup
- [ ] Warn users that data will not persist if app is deleted
- [ ] Optionally provide a backup/export feature for contact data

---

## ✅ Cloud Functions (Push Notification Triggers)

- [ ] Validate incoming requests by checking `request.auth.uid`
- [ ] Prevent alert spamming with rate limiting/throttling
- [ ] Log only non-sensitive metadata (timestamp, event type)

---

## ✅ Network Security

- [ ] Ensure all communication uses HTTPS (Firebase does by default)
- [ ] Avoid making HTTP requests to external non-secure endpoints
- [ ] Avoid printing sensitive data to debug logs or crash logs

---

## ✅ Local Device Security

- [ ] Store FCM tokens, contact data, or sensitive settings using `flutter_secure_storage`
- [ ] Offer optional app-level passcode/biometric lock
- [ ] Obscure contact info in the UI when appropriate

---

## ✅ Push Notifications

- [ ] Send notifications only after validating user identity
- [ ] Do not include personally identifiable info in notification payloads
- [ ] Use secure server-side logic to look up recipients

---

## ✅ Third-Party Packages

- [ ] Use only actively maintained, trusted Flutter packages
- [ ] Keep dependencies updated (use `flutter pub outdated`)
- [ ] Avoid deprecated packages or ones without proper licenses

---

## ✅ User Trust & Transparency

- [ ] Explain anonymous login clearly to the user
- [ ] Make your privacy policy and emergency workflow transparent
- [ ] Let users opt out or clear their contact list at any time

---

## Last Updated

**April 2025**
