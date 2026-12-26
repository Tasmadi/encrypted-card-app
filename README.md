# Encrypted Card App

A Persian-language Flutter Android application exploring local card record management and encryption for a Mobile Programming course at Sharif University of Technology.

> **Educational demo only. Never enter real bank card numbers, CVVs, or other payment data.** This project is not a production wallet and has not undergone a security audit.

## Features

- Biometric or device-credential lock using `local_auth`.
- Add, edit, delete, and search fictional card records through a Model–View–Presenter architecture.
- Mask card numbers in the list and view/edit individual records.
- Local native Android SQLite database with encryption/decryption of selected fields using the Dart `encrypt` package.
- Native Flutter MethodChannels for database operations, per-install key generation, installed-app detection and launching, and NFC availability/status.
- Persian right-to-left UI and a custom logo.

The NFC screen is a status demonstration; it does not read confidential card data or perform payments. Encryption uses a fixed demonstration IV, a fallback key, and Android private SharedPreferences rather than hardware-backed key storage. These are deliberate limitations of the coursework implementation, not security guarantees. The bundled fixture is fictional and not a valid payment card.

## Screenshots

<p align="center">
  <img src="screenshots/q03_02_biometric_lock.png" width="230" alt="Biometric lock" />
  <img src="screenshots/q03_03_card_list.png" width="230" alt="Card management home" />
  <img src="screenshots/q03_08_nfc.png" width="230" alt="NFC availability screen" />
</p>

## Structure

| Directory | Purpose |
| --- | --- |
| `lib/models/` | Card model |
| `lib/views/` and `lib/widgets/` | Flutter screens and UI components |
| `lib/presenters/` | Presentation logic |
| `lib/services/` | Repository, encryption, biometrics, and native integrations |
| `android/` | Kotlin activity, SQLite helper, Gradle and Android configuration |
| `assets/` | Logos and Persian fonts |

## Run locally

Use Flutter with Dart 3.4 or newer (compatible with the SDK constraint in `pubspec.yaml`), Java 17, Android SDK 36, and an Android emulator or device. A device supporting biometrics or a device lock can be used to explore authentication.

```bash
flutter pub get
flutter run
```

This portfolio copy is sanitized: personal identifiers in the source, sample account details, and screenshots containing private information have been omitted or replaced with synthetic placeholders. Use a fresh installation for the demonstration. No backend or live payments are involved.
