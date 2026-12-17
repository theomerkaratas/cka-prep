#!/usr/bin/env bash
# Update KubeDrill to the latest version and restart it.
# Downloads the newest docker-compose.yml (which contains the image tag) and scripts,
# then pulls the images. Your cluster and accounts are kept.
set -euo pipefail

SOURCE="${KUBEDRILL_SOURCE:-https://raw.githubusercontent.com/theomerkaratas/cka-prep/main/lab}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FILES="docker-compose.yml start.sh stop.sh update.sh"

say() { printf '==> %s\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

download() {
  if command -v curl >/dev/null 2>&1; then curl -fsSL "$1" -o "$2"
  elif command -v wget >/dev/null 2>&1; then wget -qO "$2" "$1"
  else die "curl or wget is required"
  fi
}

# In a function, so bash has read all of it before this file replaces itself.
main() {
  local f
  say "Checking for a new version"
  # Download everything first: a failed download must not leave a half updated lab.
  for f in $FILES; do
    if ! download "$SOURCE/$f" "$DIR/$f.new"; then
      for f in $FILES; do rm -f "$DIR/$f.new"; done
      die "could not download the update. Nothing was changed."
    fi
  done
  for f in $FILES; do mv "$DIR/$f.new" "$DIR/$f"; done
  chmod +x "$DIR"/start.sh "$DIR"/stop.sh "$DIR"/update.sh
  exec bash "$DIR/start.sh"
}

main "$@"
