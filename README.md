# My Right To Stay

A free, bilingual (English and Spanish) mobile app that helps immigrants know their rights, find legal help, and keep emergency contacts and documents ready, on iOS and Android.

## Features

- Know-your-rights information in English and Spanish
- Legal service provider directory, searchable by ZIP code and radius in miles
- Emergency contacts with one-tap call, text, and email
- Document capture: photograph documents and save them to the device gallery
- Community support, healthcare, and consulate resources
- International phone number entry with country dialing prefixes
- No account required; data stays on the device

## Tech stack

- Flutter / Dart
- State management: `flutter_bloc` (Cubit) for language selection
- Local data: `sqflite` with a bundled SQLite database (1,010 service providers, 42,735 ZIP codes with coordinates)
- Localization: `flutter_localizations`, `intl`, ARB files (English, Spanish)
- Persistence: `shared_preferences`
- Other: `url_launcher`, `share_plus`, `image_picker`, `vision_gallery_saver`, `permission_handler`, `flutter_libphonenumber`, `google_fonts`, `package_info_plus`, `uuid`

## Getting started

### Prerequisites

- Flutter SDK installed (`flutter doctor` passes)
- Xcode for iOS builds, Android Studio for Android builds

### Install and run

```bash
git clone https://github.com/AllyTechEngineering/right_2_stay.git
cd right_2_stay
flutter pub get
flutter gen-l10n
flutter run
```

### Build for release

```bash
flutter build ios --release
flutter build appbundle --release
```

## Usage

1. Choose English or Spanish with the language toggle.
2. Read your rights, or browse community, healthcare, and consulate resources.
3. Find legal help by entering a ZIP code and a search radius.
4. Add emergency contacts, then call, text, or email them in one tap.
5. Capture important documents and save them to your photo gallery.

## How provider search works

The app looks up the entered ZIP code's latitude and longitude, calculates the great-circle (haversine) distance to each legal provider, and returns providers within the selected radius. All data is stored on the device, so searches work without an account.

## Project structure

```
lib/
├── bloc/          # LanguageCubit (English/Spanish)
├── enums/         # App enumerations
├── l10n/          # ARB translation files (en, es)
├── models/        # Provider, contact, and content models
├── screens/       # Home, rights, providers, contacts, resources, settings
├── utilities/     # Database service, theme, launch helpers, phone prefixes
└── widgets/       # Reusable cards, dialogs, inputs, navigation
assets/
└── databases/     # Bundled SQLite database (providers and ZIP codes)
docs/              # Changelog, release strategy, store and localization guides
```

## Localization

Strings live in `lib/l10n/app_en.arb` and `lib/l10n/app_es.arb`. After editing, regenerate with:

```bash
flutter gen-l10n
```

## Versioning

The project follows Semantic Versioning (`MAJOR.MINOR.PATCH+BUILD`). See `docs/CHANGELOG.md`.

## Privacy

No accounts and no tracking. Emergency contacts, documents, and searches stay on the device. The camera and photo permissions are used only for document capture.

## License

Released under the [MIT License](LICENSE).

## Author

Bob Taylor · AllyTech Engineering
