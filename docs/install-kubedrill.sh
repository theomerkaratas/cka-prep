#!/usr/bin/env bash
# Installs and starts KubeDrill on macOS or Linux. The only requirement is Docker.
#
#   bash install-kubedrill.sh            download (or update) the lab and start it
#   bash install-kubedrill.sh update     get the latest version and restart
#   bash install-kubedrill.sh stop       stop the lab, keep the cluster for next time
#   bash install-kubedrill.sh status     show what is running
#   bash install-kubedrill.sh logs       follow the logs
#   bash install-kubedrill.sh destroy    remove the lab including its cluster
#
# The lab files (start.sh, stop.sh, update.sh, docker-compose.yml) are saved in ~/.kubedrill (change it with KUBEDRILL_DIR).
# Use another port with:  LAB_PORT=9000 bash install-kubedrill.sh
set -euo pipefail

SOURCE="${KUBEDRILL_SOURCE:-https://raw.githubusercontent.com/theomerkaratas/cka-prep/main/lab}"
DIR="${KUBEDRILL_DIR:-$HOME/.kubedrill}"

FILES="docker-compose.yml start.sh stop.sh update.sh"

say() { printf '==> %s\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

download() {
  if command -v curl >/dev/null 2>&1; then curl -fsSL "$1" -o "$2"
  elif command -v wget >/dev/null 2>&1; then wget -qO "$2" "$1"
  else die "curl or wget is required"
  fi
}

install_files() {
  command -v docker >/dev/null 2>&1 || die "Docker is not installed: https://docs.docker.com/get-docker/"
  say "Downloading KubeDrill into $DIR"
  mkdir -p "$DIR"
  local f
  for f in $FILES; do
    download "$SOURCE/$f" "$DIR/$f.new" || { rm -f "$DIR/$f.new"; die "could not download $SOURCE/$f"; }
  done
  for f in $FILES; do mv "$DIR/$f.new" "$DIR/$f"; done
  chmod +x "$DIR"/start.sh "$DIR"/stop.sh "$DIR"/update.sh
}

cmd="${1:-up}"
case "$cmd" in
  up|update)
    install_files
    cmd=up ;;
  stop|status|logs|destroy)
    [ -f "$DIR/start.sh" ] || die "KubeDrill is not installed in $DIR. Run this script without arguments first." ;;
  *)
    die "unknown command '$cmd'. Use: up, update, stop, status, logs, destroy" ;;
esac

bash "$DIR/start.sh" "$cmd"
