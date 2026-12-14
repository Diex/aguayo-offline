#!/bin/sh
# Finder opens .command files in Terminal; resolve paths relative to this file.
set -eu
PROJECT_DIR=$(CDPATH= cd -P "$(dirname "$0")" && pwd)
EDITOR_FILE="$PROJECT_DIR/tools/panel_editor/index.html"

if [ ! -f "$EDITOR_FILE" ]; then
    printf 'Editor not found: %s\nKeep this launcher inside the cloned repository.\n' "$EDITOR_FILE" >&2
else
    # A broken default HTML association can make plain open fail (e.g. -10673).
    if open "$EDITOR_FILE" 2>/dev/null; then
        exit 0
    fi
    for browser in com.apple.Safari com.google.Chrome org.mozilla.firefox com.microsoft.edgemac; do
        if open -b "$browser" "$EDITOR_FILE" 2>/dev/null; then
            exit 0
        fi
    done
    printf 'macOS could not launch a browser automatically.\nOpen Safari or Chrome, choose File > Open File, and select:\n%s\n' "$EDITOR_FILE" >&2
fi

# Leave the explanation visible when launched by double-clicking in Finder.
if [ -t 0 ]; then
    printf '\nPress Return to close. '
    read -r reply || true
fi
exit 1
