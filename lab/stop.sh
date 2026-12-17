#!/usr/bin/env bash
# Stop KubeDrill. The cluster, your accounts and your work are kept.
# Start it again with ./start.sh
set -euo pipefail
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/start.sh" stop
