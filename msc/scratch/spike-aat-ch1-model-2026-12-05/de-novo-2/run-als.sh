#!/bin/sh
# usage: run-als.sh FILE.als [seconds-per-command] [first-command-index]
# Runs each command of FILE.als on its own with glucose under a time limit.
# One line per command to runs/<base>.txt, whole solver output to runs/<base>.log (everything kept).
cd "$(dirname "$0")"
f="$1"; limit="${2:-300}"; from="${3:-0}"; base=$(basename "$f" .als)
mkdir -p runs "runs/out-$base"
export JAVA_TOOL_OPTIONS="-XX:+UseSerialGC -XX:ActiveProcessorCount=2"
echo "# $base, $(date '+%Y-%m-%d %H:%M'), glucose, limit ${limit}s per command, load $(uptime | sed 's/.*averages: //')" > "runs/$base.txt"; : > "runs/$base.log"
alloy commands "$f" 2>/dev/null | sed -nE 's/^([0-9]+) ?\. /\1 /p' | while read -r idx kind cname rest; do
  [ "$idx" -lt "$from" ] && continue; start=$(date +%s)
  out=$(gtimeout "$limit" alloy exec -f -s glucose -c "$idx" -o "runs/out-$base/$cname" -t text "$f" 2>&1 </dev/null); code=$?
  printf '%s\n' "$out" >> "runs/$base.log"
  res=$(printf '%s\n' "$out" | grep -E '^[0-9]+\. (check|run)' | grep -oE 'UNSAT|SAT' | tail -1)
  [ "$code" = 124 ] && res=TIMEOUT
  [ -z "$res" ] && res="ERROR(exit $code)"
  printf '%-8s %4ss  %s %s %s\n' "$res" "$(( $(date +%s) - start ))" "$kind" "$cname" "$rest" >> "runs/$base.txt"
done
