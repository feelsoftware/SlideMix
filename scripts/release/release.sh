#!/usr/bin/env bash
# ==============================================================================
# SlideMix: App Store Release & Metadata Sync Runner
# Delegates to the global asc-release CLI or app-store-release-cli repository.
# ==============================================================================
set -eo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"

# 1. Resolve CLI executable: check PATH, ~/.local/bin, or local repo
CLI_BIN=""
if command -v asc-release &> /dev/null; then
    CLI_BIN="asc-release"
elif [ -x "$HOME/.local/bin/asc-release" ]; then
    CLI_BIN="$HOME/.local/bin/asc-release"
elif [ -x "/usr/local/bin/asc-release" ]; then
    CLI_BIN="/usr/local/bin/asc-release"
elif [ -x "/Users/viktor/StudioProjects/app-store-release-cli/release.sh" ]; then
    CLI_BIN="/Users/viktor/StudioProjects/app-store-release-cli/release.sh"
else
    echo "❌ Error: 'asc-release' CLI not found. Please install https://github.com/vitoksmile/app-store-release-cli"
    exit 1
fi

# 2. Defaults for SlideMix
export APP_BUNDLE_ID="${APP_BUNDLE_ID:-com.feelsoftware.slidemix}"
export APP_METADATA_CSV="${APP_METADATA_CSV:-$ROOT_DIR/ios/app_store_metadata.csv}"

# 3. Delegate execution
exec $CLI_BIN "$@"
