
# 📦 Production Version Release Strategy for Flutter Apps

This guide provides a clean and practical **versioning strategy for production** Flutter apps, suitable for publishing to the App Store and Google Play.

---

## ✅ Version Format in `pubspec.yaml`

```yaml
version: MAJOR.MINOR.PATCH+BUILD
```

Example:
```yaml
version: 2.1.4+37
```

---

## 🔢 Versioning Breakdown

| Part       | Meaning                                                                 |
|------------|-------------------------------------------------------------------------|
| `MAJOR`    | Breaking changes / large new feature sets                               |
| `MINOR`    | New features that are backwards compatible                              |
| `PATCH`    | Bug fixes and small tweaks                                              |
| `+BUILD`   | Incremented with **every production or test upload**, even without code changes |

---

## 📈 Production Release Strategy

| Scenario                              | Example               | Action                                      |
|---------------------------------------|------------------------|---------------------------------------------|
| First public release                  | `1.0.0+1`              | Start with this                             |
| Bug fix only                          | `1.0.1+2`              | Increment patch, bump build                 |
| Minor feature added                   | `1.1.0+3`              | Increment minor, bump build                 |
| Breaking or major UI/API change       | `2.0.0+4`              | Increment major, bump build                 |
| Resubmit same code to App Store       | `2.0.0+5`              | Keep version, increment build only          |

---

## 🛠 Tips for Managing This

- Always **bump the build number** (`+N`) for each TestFlight or Play Console upload.
- **Never reuse build numbers** — both Apple and Google reject builds with the same `versionCode` or `build number`.
- Keep a **CHANGELOG.md** file to track changes per version.
- Use git tags or CI/CD tools to track version history if needed.

---

## 🧪 Optional: Use Semantic Versioning (SemVer)

If you follow [SemVer](https://semver.org/):

- **MAJOR** – incompatible API or UI changes
- **MINOR** – backward-compatible features
- **PATCH** – backward-compatible fixes

---

## Example `pubspec.yaml` Version Entry

```yaml
version: 1.3.2+18
```

- Users see: `1.3.2`
- Store uses: `+18` for internal tracking

---

Happy shipping! 🚀
