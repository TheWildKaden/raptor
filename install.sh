#!/usr/bin/env bash
set -euo pipefail
RAPTOR_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
for module in validate packages artwork boot desktop appearance branding; do
  source "$RAPTOR_DIR/modules/$module.sh"
done
