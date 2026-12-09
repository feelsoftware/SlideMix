# Agent Instructions: SlideMix

Welcome to **SlideMix** (`com.feelsoftware.slidemix`). This Flutter app uses [`app-store-release-cli`](https://github.com/vitoksmile/app-store-release-cli) for automated App Store release management.

---

## 🤖 Release Instructions for AI Agents

When requested to prepare or publish an App Store release:

### 1. Store Copy & Character Limits
Metadata is maintained in `ios/app_store_metadata.csv`.
Always enforce Apple's strict limits:
- **Name**: Max 30 chars
- **Subtitle**: Max 30 chars
- **Promotional Text**: Max 170 chars
- **Keywords**: Max 100 chars (comma-separated, NO spaces after commas)
- **What's New**: Max 4,000 chars
- **Description**: Max 4,000 chars

Supported locales configured in App Store Connect:
- `English` (`en-US`)
- `Ukrainian` (`uk`)

### 2. Validation & Execution Workflow
1. **Always dry-run first**:
   ```bash
   ./scripts/release/release.sh --dry-run
   ```
2. **Build and upload to TestFlight** (without immediately attaching build):
   ```bash
   ./scripts/release/release.sh --build --upload --no-attach-build
   ```
3. **Sync copy & attach build** (after build finishes processing in TestFlight):
   ```bash
   ./scripts/release/release.sh
   ```
4. **Submit for review** (only when explicitly asked by user):
   ```bash
   ./scripts/release/release.sh --submit
   ```
5. **Targeting new versions**:
   ```bash
   ./scripts/release/release.sh --create-version <NEW_VERSION> --dry-run
   ```

### 3. Credential Rules
- Credentials are defined in `.env` (git-ignored) and private keys live in `~/.appstoreconnect/private_keys/`.
- Never commit `.env` or `*.p8` files to git.
