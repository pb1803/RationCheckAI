#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
flutter create --project-name rationcheck_ai --org in.rationcheck --platforms="${1:-android,ios,web}" --no-pub .
python3 scripts/configure_platforms.py
flutter pub get
