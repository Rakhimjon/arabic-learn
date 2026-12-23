#!/usr/bin/env bash
# Builds the web app on Vercel, whose build machines have no Flutter.
# Keep FLUTTER_VERSION equal to the version used for development.
set -euo pipefail

FLUTTER_VERSION="3.50.2"
FLUTTER_DIR="${FLUTTER_DIR:-$HOME/flutter}"

if [ ! -x "$FLUTTER_DIR/bin/flutter" ]; then
  git clone --quiet --depth 1 --branch "$FLUTTER_VERSION" \
    https://github.com/flutter/flutter.git "$FLUTTER_DIR"
fi
export PATH="$FLUTTER_DIR/bin:$PATH"

flutter --version
flutter pub get --enforce-lockfile
flutter build web --release --no-wasm-dry-run \
  --dart-define-from-file=.env.prod.json
