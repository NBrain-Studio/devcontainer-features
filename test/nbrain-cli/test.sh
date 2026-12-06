#!/usr/bin/env bash
set -euo pipefail
nbrain-info | grep -q "NBrain"
echo "PASS: nbrain-cli devcontainer feature verified"
