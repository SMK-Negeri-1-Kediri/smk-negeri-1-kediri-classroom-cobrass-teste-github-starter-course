#!/bin/sh
# Cek hidup tautan eksternal di dokumen Markdown. Butuh jaringan, jadi
# TIDAK jadi gerbang CI: di Woodpecker langkah ini failure: ignore, dan
# pengelola menjalankannya berkala (lihat docs/peninjauan-ci.md).
# Jalankan dari root repo: sh scripts/check-links.sh
set -u
fail=0
urls=$(grep -rhoE 'https?://[^) >"]+' --include='*.md' . 2>/dev/null \
  | sed 's/[.,;:]$//; s/#.*$//' | sort -u)
for url in $urls; do
  if wget -q -T 20 -O /dev/null "$url"; then
    echo "OK   $url"
  else
    echo "GAGAL $url"
    fail=1
  fi
done
if [ "$fail" -eq 0 ]; then echo "check-links: OK"; else echo "check-links: ada tautan gagal" >&2; fi
exit "$fail"
