#!/bin/bash
# Render a composition in N frame ranges at once and join them. Use it on machines without a GPU: software GL
# (GL=swangle) runs one frame at a time per browser, so --concurrency does not help, but separate render processes do.
# usage: [GL=swangle CHROME=...] scripts/render_parallel.sh <Comp> <outDir> [parts=4] [extra remotion render args]
#   e.g. GL=swangle CHROME=/opt/chromium_headless_shell scripts/render_parallel.sh GuanduShort out/final 4 --crf 17
# FRAMES=a-b renders only that range (a quick test, or one shot again).
# Output: <outDir>/video.mp4 (silent picture; mux the sound afterwards with -map 0:v:0 -map 1:a:0).
set -e
comp=$1; out=$2; parts=${3:-4}; shift; shift; [ $# -gt 0 ] && shift; extra="$@"
mkdir -p "$out"
npx remotion bundle src/index.ts --out-dir "$out/bundle" > "$out/bundle.log" 2>&1
total=$(npx remotion compositions "$out/bundle" 2>/dev/null | awk -v c="$comp" '$1==c {print $4}')
[ -z "$total" ] && { echo "composition $comp not found"; exit 1; }
first=0; last=$((total-1))
[ -n "$FRAMES" ] && { first=${FRAMES%-*}; last=${FRAMES#*-}; }
n=$((last-first+1))
echo "$comp: frames $first-$last in $parts parts"
: > "$out/parts.txt"; pids=""
for i in $(seq 0 $((parts-1))); do
  a=$(( first + n*i/parts )); b=$(( first + n*(i+1)/parts - 1 ))
  npx remotion render "$out/bundle" "$comp" "$out/part$i.mp4" --frames=$a-$b --concurrency 1 --codec h264 $extra > "$out/part$i.log" 2>&1 &
  pids="$pids $!"; echo "file 'part$i.mp4'" >> "$out/parts.txt"
done
fail=0; for p in $pids; do wait $p || fail=1; done
[ $fail = 1 ] && { echo "a part failed, see $out/part*.log"; exit 1; }
ffmpeg -loglevel error -y -f concat -safe 0 -i "$out/parts.txt" -c copy "$out/video.mp4"
echo "$out/video.mp4"
