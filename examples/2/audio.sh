#!/usr/bin/env bash
set -euo pipefail

play_raw() {
    pacat --raw --channels=1 --format=s16le --rate=44100 --volume=20000
}

case "${1:-}" in
    raw)
        python3 music.py > music.raw
        ;;
    tone)
        python3 music.py | play_raw
        ;;
    record)
        parec --raw --channels=1 --format=s16le --rate=44100 > record.raw
        play_raw < record.raw
        ;;
    fast)
        python3 filter.py < record.raw | play_raw
        ;;
    *) echo "Use: bash audio.sh raw|tone|record|fast" ;;
esac
