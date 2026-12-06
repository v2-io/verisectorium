#!/bin/sh
# usage: ./probe.sh FILE.als [seconds]   -- each command on its own, as the spike's run.sh does
cd "$(dirname "$0")"
f="$1"; limit="${2:-240}"; b=$(basename "$f" .als)
export JAVA_TOOL_OPTIONS="-XX:+UseSerialGC -XX:ActiveProcessorCount=2"
echo "# $b, $(date '+%Y-%m-%d %H:%M'), glucose, limit ${limit}s" > "runs/$b.txt"; : > "runs/$b.log"
alloy commands "$f" 2>/dev/null | sed -nE 's/^([0-9]+) ?\. /\1 /p' | while read -r idx kind cname rest; do
  start=$(date +%s)
  out=$(gtimeout "$limit" alloy exec -f -s glucose -c "$idx" -o "runs/out-$b/$cname" -t text "$f" 2>&1 </dev/null); code=$?
  printf '%s\n' "$out" >> "runs/$b.log"
  res=$(printf '%s\n' "$out" | grep -E '^[0-9]+\. (check|run)' | grep -oE 'UNSAT|SAT' | tail -1)
  [ "$code" = 124 ] && res=TIMEOUT
  [ -z "$res" ] && res="ERROR(exit $code)"
  printf '%-8s %4ss  %s %s %s\n' "$res" "$(( $(date +%s) - start ))" "$kind" "$cname" "$rest" | tee -a "runs/$b.txt"
done
