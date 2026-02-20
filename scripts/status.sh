#!/usr/bin/env bash
set -euo pipefail

echo "== Services =="
sudo systemctl status securetasks-api --no-pager || true
echo
sudo systemctl status nginx --no-pager || true
echo
sudo systemctl status cloudflared --no-pager || true
echo

echo "== Listening ports =="
sudo ss -lntp || true
