#!/usr/bin/env bash
# Start KubeDrill on macOS or Linux. The only requirement is Docker.
#
#   ./start.sh            download and start the lab, wait until it is ready
#   ./start.sh stop       stop the lab, keep the cluster for next time
#   ./start.sh status     show what is running
#   ./start.sh logs       follow the logs
#   ./start.sh destroy    remove the lab including its cluster
#
# Use another port with:  LAB_PORT=9000 ./start.sh
set -euo pipefail

# Works from any directory: everything is relative to this script.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -z "${LAB_PORT:-}" ] && [ -f "$DIR/.env" ]; then
  LAB_PORT="$(sed -n 's/^LAB_PORT=//p' "$DIR/.env" | tail -n 1)"
fi
export LAB_PORT="${LAB_PORT:-8080}"
WAIT_SECONDS=900

say() { printf '==> %s\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }
compose() { docker compose -f "$DIR/docker-compose.yml" "$@"; }

check_docker() {
  if ! command -v docker >/dev/null 2>&1; then
    case "$(uname -s)" in
      Darwin) die "Docker is not installed. Get Docker Desktop: https://docs.docker.com/desktop/setup/install/mac-install/" ;;
      *)      die "Docker is not installed. Install Docker Engine: https://docs.docker.com/engine/install/" ;;
    esac
  fi
  local out
  if ! out="$(docker info 2>&1)"; then
    case "$(uname -s):$out" in
      Darwin:*)                    die "Docker is not running. Start Docker Desktop and try again." ;;
      *[Pp]ermission\ denied*)     die "no permission to use Docker. Run this script with sudo, or add your user to the docker group:  sudo usermod -aG docker \$USER  (then log in again)" ;;
      *)                           die "Docker is not running. Start it with:  sudo systemctl start docker" ;;
    esac
  fi
  docker compose version >/dev/null 2>&1 ||
    die "Docker Compose v2 is missing: https://docs.docker.com/compose/install/"
}

# The database password is generated once and kept next to the compose file.
ensure_env() {
  grep -q '^POSTGRES_PASSWORD=' "$DIR/.env" 2>/dev/null && return 0
  local password
  password="$(od -An -N24 -tx1 /dev/urandom | tr -d ' \n')"
  (umask 077; printf '\nPOSTGRES_PASSWORD=%s\n' "$password" >> "$DIR/.env")
}

env_status() {
  compose exec -T env python3 -c '
import json, urllib.request
s = json.load(urllib.request.urlopen("http://localhost:8000/api/env/status", timeout=5))
print(s["state"], s.get("detail", ""))
' 2>/dev/null || echo "starting"
}

up() {
  ensure_env
  say "Downloading the images"
  compose pull || { sleep 3; compose pull; } || say "could not download the images, trying with the ones already on this machine"
  say "Starting the lab (the first run also downloads Kubernetes, about 1 GB)"
  compose up -d || die "could not start the containers. If port $LAB_PORT is taken, pick another one:  LAB_PORT=9000 $0"

  say "Waiting for the Kubernetes cluster"
  local waited=0 status last=""
  while :; do
    status="$(env_status)"
    case "$status" in
      # "stopped" is fine too: the cluster turns itself off when idle and starts with the next scenario.
      ready*|stopped*) break ;;
      error*) die "the cluster failed to start: ${status#error }
       See the logs with:  $0 logs" ;;
    esac
    if [ "$status" != "$last" ]; then
      echo "    ${status#starting }"
      last="$status"
    fi
    [ "$waited" -lt "$WAIT_SECONDS" ] || die "the cluster was not ready after $((WAIT_SECONDS / 60)) minutes. See the logs with:  $0 logs"
    sleep 5
    waited=$((waited + 5))
  done

  echo
  say "KubeDrill is ready:  http://localhost:$LAB_PORT/menu"
  echo "    stop it with:  $0 stop"
}

destroy() {
  local answer
  ensure_env
  read -r -p "This deletes the lab cluster, your accounts and everything in them. Continue? [y/N] " answer
  case "$answer" in
    y|Y|yes) compose down -v --rmi all ;;
    *) echo "Nothing was deleted." ;;
  esac
}

case "${1:-up}" in
  up)      check_docker; up ;;
  stop)    check_docker; ensure_env; compose stop ;;
  status)  check_docker; ensure_env; compose ps; echo "cluster: $(env_status)" ;;
  logs)    check_docker; ensure_env; compose logs -f --tail 100 ;;
  destroy) check_docker; destroy ;;
  -h|--help|help) sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//' ;;
  *) die "unknown command '$1'. Use: up, stop, status, logs, destroy" ;;
esac
