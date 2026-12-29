#!/usr/bin/env bash
# Ubuntu 26.04 + XFCE di browser
set -euo pipefail
cd "$(dirname "$0")"

: "${DURATION:=2h}"
: "${PORT:=3001}"
name="webtop-ubuntu2604-xfce"
data="$HOME/$name"

mkdir -p "$data"
docker build --pull -t "$name" .
docker rm -f "$name" >/dev/null 2>&1 || true
trap 'docker stop -t 30 "$name" >/dev/null 2>&1; docker rm "$name" >/dev/null 2>&1 || true' EXIT

docker run -d --name "$name" --hostname webtop \
  -e PUID="$(id -u)" -e PGID="$(id -g)" -e TZ=Asia/Jakarta \
  -p "127.0.0.1:$PORT:3000" \
  -v "$data:/config" \
  --shm-size=1gb \
  "$name"

echo "Buka port $PORT. Berhenti otomatis setelah $DURATION (Ctrl+C untuk berhenti sekarang)."
sleep "$DURATION"
