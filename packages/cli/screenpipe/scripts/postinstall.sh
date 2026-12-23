#!/bin/sh
# Runs automatically after `npm install screenpipe` or `bunx screenpipe`

set -e

# Remove macOS quarantine from the binary
remove_quarantine() {
    if [ "$(uname)" = "Darwin" ]; then
        # Find the platform package binary
        SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
        PKG_DIR=$(dirname "$SCRIPT_DIR")
        NODE_MODULES=$(dirname "$PKG_DIR")
        for pkg in "@screenpipe/cli-darwin-arm64" "@screenpipe/cli-darwin-x64"; do
            BIN="$NODE_MODULES/$pkg/bin/screenpipe"
            if [ -f "$BIN" ]; then
                xattr -d com.apple.quarantine "$BIN" 2>/dev/null || true
            fi
        done
    fi
}

remove_quarantine

echo "screenpipe: ready! run: screenpipe status"
