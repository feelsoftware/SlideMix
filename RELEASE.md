# SlideMix: App Store Release Guide

This document describes how to release new versions of **SlideMix** to TestFlight and the App Store.

---

## 🛠️ Tooling Overview

We use [`asc-release`](https://github.com/vitoksmile/app-store-release-cli) to automate:
1. **Building release IPA** (`--build`, auto-detects Flutter).
2. **Uploading IPA to TestFlight** (`--upload`, auto-detects built `.ipa` and uploads via `xcrun altool`).
3. **Validating localized App Store metadata** against Apple character limits.
4. **Synchronizing store listings** (Name, Subtitle, What's New, Description, Keywords) across languages.
5. **Automatically attaching** the latest uploaded **TestFlight** build to the store version.
6. **Submitting for App Store Review** (`--submit`).

---

## 📋 Prerequisites

1. **Global CLI**: Ensure `asc-release` is installed:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/vitoksmile/app-store-release-cli/main/install.sh | bash
   ```
2. **API Key**: Private key `AuthKey_XXXXXXXXXX.p8` located in `~/.appstoreconnect/private_keys/`.
3. **Environment**: Verified in `.env`:
   ```ini
   ASC_KEY_ID="XXXXXXXXXX"
   ASC_ISSUER_ID="XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX"
   ASC_KEY_FILE="AuthKey_XXXXXXXXXX.p8"
   APP_BUNDLE_ID="com.feelsoftware.slidemix"
   APP_METADATA_CSV="ios/app_store_metadata.csv"
   ```

---

## 🚀 Release Steps

### 1. Update Version & Release Notes

1. Bump the version in `pubspec.yaml` (e.g. `2.1.0+20100`).
2. Update the `What's New` column in `ios/app_store_metadata.csv` for:
   - **English** (`en-US`)
   - **Ukrainian** (`uk`)

### 2. Dry-Run Verification (Safe Mode)

Validate metadata character counts and verify App Store Connect connectivity:
```bash
./scripts/release/release.sh --dry-run
# Or:
asc-release --dry-run
```

### 3. Build & Upload to TestFlight

Use `asc-release` to automatically build the release IPA and upload it to TestFlight:
```bash
./scripts/release/release.sh --build --upload --no-attach-build
# Or:
asc-release --build --upload --no-attach-build
```

> **Note**: Pass `--no-attach-build` so that the build is uploaded to TestFlight for testing first without immediately attaching the processing build to the App Store release version.

*(Optional manual build & upload)*:
```bash
flutter build ipa --release
asc-release --upload
```

### 4. Link Latest Build & Synchronize Metadata

Once Apple finishes processing the build in TestFlight and you verify it:
```bash
./scripts/release/release.sh
# Or:
asc-release
```

### 5. Submit for App Store Review

When ready to submit for App Store review:
```bash
./scripts/release/release.sh --submit
# Or:
asc-release --submit
```

*(If you need to create a new version in App Store Connect, use `--create-version <ver>`)*:
```bash
asc-release --create-version 2.1.1 --submit
```
