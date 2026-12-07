#!/bin/bash
# Contact sheet of stills, 4 per row: the quickest way to check a whole short shot by shot.
# usage: COMP=<Comp> scripts/sheet.sh <name> <frame,frame,...>   -> out/<name>.jpg
set -e
name=$1; frames=$2
node scripts/bridge-stills.mjs out/s_ "$frames" 0.5 | grep -E "^still|\[error\]" || true
ins=""; n=0; for f in ${frames//,/ }; do ins="$ins -i out/s_$f.jpg"; n=$((n+1)); done
rows=$(( (n+3)/4 ))
ffmpeg -loglevel error -y $ins -filter_complex "concat=n=$n:v=1,scale=432:768,tile=4x$rows" -frames:v 1 "out/$name.jpg"
echo "out/$name.jpg"
