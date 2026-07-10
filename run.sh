#!/usr/bin/env bash
# Particle Lenia (WebGPU) — local viewer
cd "$(dirname "$0")"
PORT="${1:-8230}"
echo "Particle Lenia → http://localhost:${PORT}/"
echo "WebGPU 対応ブラウザ (Chrome / Edge 最新版, または Safari 18+) で開いてください"
exec python3 -m http.server "$PORT"
