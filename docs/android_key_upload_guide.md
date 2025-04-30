
# Android Keystore & Upload Key Guide

This guide captures everything you need to know about handling your Android keystore and `.pem` file when uploading a signed Flutter app to the Google Play Console.

---

## 🔐 What Is the Upload Key?

Google Play uses a two-key system:

| Key Type | Who Uses It | Purpose |
|----------|-------------|---------|
| **App Signing Key** | 🔒 Google | Signs your app before it's delivered to users |
| **Upload Key** | ✋ You | Used to sign `.aab` files before uploading to the Play Console |

✅ You sign your `.aab` file with the **upload key**, and Google verifies it before re-signing the app with their **app signing key**.

---

## 📄 Step 1: Create Your Keystore

In Terminal, run:

```bash
keytool -genkeypair \
  -v \
  -keystore release.keystore \
  -alias my-key-alias \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000
```

You'll be prompted for:
- Keystore password
- Distinguished Name info (name, company, etc.)
- Key password (can be same as keystore password)

---

## 📦 Step 2: Move Your Keystore File

Move the file to:

```
android/app/keystore/release.keystore
```

If needed:

```bash
mkdir -p android/app/keystore
mv release.keystore android/app/keystore/
```

---

## 🔍 Step 3: Inspect Keystore Contents

This shows the alias name and key info:

```bash
keytool -list -v -keystore android/app/keystore/release.keystore
```

Output example:

```
Alias name: my-key-alias
Entry type: PrivateKeyEntry
Certificate fingerprints: ...
```

---

## 📄 Step 4: Generate the `.pem` File for Google Play

Create the upload certificate:

```bash
keytool -export -rfc -alias my-key-alias \
  -file upload_certificate.pem \
  -keystore android/app/keystore/release.keystore
```

This generates a public `.pem` file safe to upload to Google Play Console.

---

## 🔒 Step 5: Secure Your Passwords

Edit `android/gradle.properties`:

```properties
KEYSTORE_PASSWORD=your_keystore_password
KEY_ALIAS=my-key-alias
KEY_PASSWORD=your_key_password
```

---

## ⚙️ Step 6: Connect It in build.gradle.kts

In `android/app/build.gradle.kts`, inside the `signingConfigs` block:

```kotlin
signingConfigs {
    create("release") {
        storeFile = file("keystore/release.keystore")
        storePassword = System.getenv("KEYSTORE_PASSWORD") ?: project.property("KEYSTORE_PASSWORD") as String
        keyAlias = System.getenv("KEY_ALIAS") ?: project.property("KEY_ALIAS") as String
        keyPassword = System.getenv("KEY_PASSWORD") ?: project.property("KEY_PASSWORD") as String
    }
}
```

---

## 📤 Step 7: Upload the `.pem` to Google Play

When prompted in Google Play Console:

> "Upload the public certificate for your upload key"

Upload the `upload_certificate.pem` file. Google will register your upload key.

---

## 🧼 Best Practices

- ✅ Add to `.gitignore`:
  ```bash
  echo "upload_certificate.pem" >> .gitignore
  echo "android/app/keystore/" >> .gitignore
  ```

- ✅ Back up:
  - `release.keystore`
  - `upload_certificate.pem`
  - passwords (store securely)

---

## 🧠 Summary

| File | Purpose |
|------|---------|
| `release.keystore` | Your private key for signing `.aab` files |
| `upload_certificate.pem` | Public key for registering your upload key with Google |
| `gradle.properties` | Secures passwords for automated builds |
| `build.gradle.kts` | Tells Gradle how to use the keystore |

---

Store this guide in a safe place and you'll be ready any time you update your app. ✅
