# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application that implements encrypted internationalization (i18n) using XOR encryption. Translation strings are stored in encrypted binary files and decrypted at runtime using the GetX package for state management and translations.

## Common Commands

### Development
```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Run on specific device
flutter run -d <device-id>

# Hot reload is available during development (press 'r' in terminal)
```

### Testing
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart
```

### Build
```bash
# Build for Android
flutter build apk

# Build for iOS
flutter build ios

# Build for web
flutter build web
```

### Analysis
```bash
# Run static analysis
flutter analyze

# Check for outdated dependencies
flutter pub outdated
```

### i18n Encryption Workflow
```bash
# Encrypt all translation files (run from project root)
python3 test/encrypt_i18n.py

# This reads all JSON files in test/ directory and outputs encrypted .bin files
# to assets/i18n/ with matching names (e.g., en_US.json -> en_US.bin)
```

## Architecture

### i18n Encryption System

The app uses a custom encryption system for translation strings:

1. **Source Files**: Translation JSON files are stored in `test/` directory (e.g., `test/en_US.json`, `test/zh_CN.json`)

2. **Encryption**: Python script `test/encrypt_i18n.py` encrypts all JSON files in the test directory using XOR cipher with a hardcoded key and outputs base64-encoded binaries to `assets/i18n/<locale>.bin`

3. **Decryption**: `lib/i18n/cipher_util.dart` decrypts the binary files at runtime using the same XOR key

4. **Integration**: `lib/i18n/app_translations.dart` loads all locale files and provides translations to GetX, initialized in `main.dart` before app starts

**Key Points**:
- Encryption key must match between `test/encrypt_i18n.py` (SECRET_KEY) and `lib/i18n/cipher_util.dart` (_key)
- All JSON files in test/ directory are automatically encrypted
- Each locale gets its own .bin file (e.g., en_US.bin, zh_CN.bin)
- Translations must be encrypted before building the app
- The encryption is XOR-based, providing obfuscation rather than strong security
- To add a new language: create `test/<locale>.json` and add the locale to the list in `app_translations.dart`

### State Management

Uses GetX package (`get: ^4.7.3`) for:
- Translations via `GetMaterialApp` and `.tr` extension
- Locale management with fallback support
- Currently supports `en_US` and `zh_CN` locales

### Project Structure

- `lib/main.dart`: App entry point, initializes translations before running
- `lib/i18n/`: i18n encryption/decryption utilities
- `test/`: Contains both test files and source translation JSON files
- `assets/i18n/`: Encrypted translation binary files
