#!/usr/bin/env bash
set -euo pipefail
. /etc/os-release
echo "PinjamLab | $(date -u +%FT%TZ)"
echo "Host: $(hostname)"
echo "OS: $PRETTY_NAME"
echo "vCPU: $(nproc)"
free -h
df -h /
