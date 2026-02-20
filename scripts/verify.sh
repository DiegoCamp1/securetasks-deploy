#!/usr/bin/env bash
set -euo pipefail

echo "== Local checks (VM) =="

echo "- Front (Nginx):"
curl -sI http://127.0.0.1/ | head -n 5
echo

echo "- API via Nginx:"
curl -s http://127.0.0.1/api/v1/health
echo
curl -s http://127.0.0.1/api/v1/ready
echo
