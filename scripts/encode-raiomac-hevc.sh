#!/usr/bin/env bash
# Batch-compresses raw OBS Studio .mkv/.mov captures using Apple Silicon hevc_videotoolbox
set -euo pipefail

IN_DIR="${1:-./raw_captures}"
OUT_DIR="${2:-./encoded_hevc}"
BITRATE="${3:-9M}"
mkdir -p "$OUT_DIR"

for src in "$IN_DIR"/*.{mkv,mov,mp4}; do
  [ -e "$src" ] || continue
  base="$(basename "${src%.*}")"
  out="$OUT_DIR/${base}_hevc.mp4"
  echo "[RaioMac HEVC] Transcoding $src -> $out ($BITRATE)..."
  ffmpeg -hide_banner -y -i "$src" \
    -c:v hevc_videotoolbox -b:v "$BITRATE" -tag:v hvc1 -pix_fmt yuv420p \
    -c:a aac -b:a 192k -movflags +faststart \
    "$out"
done
echo "[RaioMac HEVC] Batch complete."
