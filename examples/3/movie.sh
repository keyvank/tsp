#!/bin/sh
set -e
python3 movie.py
ffmpeg -framerate 10 -i out%d.ppm -frames:v 20 -c:v libx264 -crf 25 \
-vf "scale=500:500,format=yuv420p" -movflags +faststart output.mp4
