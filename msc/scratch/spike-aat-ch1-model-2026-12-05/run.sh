#!/bin/sh
# usage: ./run.sh <model-stem> [trace|step] [seconds-per-command] [first-command-index]
# Lowers chikara/<stem>.model.kdl into gen/, then runs each command of the chosen generated
# module on its own with glucose, each under a time limit. One line per command goes to
# runs/<module>.txt (result, seconds, scope); whole solver output to runs/<module>.log;
# instances to runs/out-<module>/<command>/ (not committed). TIMEOUT means no answer, not "none found".
cd "$(dirname "$0")"
stem="$1"; which="${2:-trace}"; limit="${3:-300}"; from="${4:-0}"
name=$(ruby -r./chikara/model2 -e 'puts Model2.new(ARGV[0]).name' "chikara/$stem.model.kdl") || exit 1
ruby chikara/lower2_alloy.rb "chikara/$stem.model.kdl" gen > /dev/null || exit 1
mod="$name.$which"
export JAVA_TOOL_OPTIONS="-XX:+UseSerialGC -XX:ActiveProcessorCount=2"
if [ "$from" = 0 ]; then
  echo "# $mod, $(date '+%Y-%m-%d %H:%M'), glucose, limit ${limit}s per command, load $(uptime | sed 's/.*averages: //')" > "runs/$mod.txt"; : > "runs/$mod.log"
fi
mkdir -p "runs/out-$mod"
alloy commands "gen/$mod.als" 2>/dev/null | sed -nE 's/^([0-9]+) ?\. /\1 /p' | while read -r idx kind cname rest; do
  [ "$idx" -lt "$from" ] && continue
  start=$(date +%s)
  out=$(gtimeout "$limit" alloy exec -f -s glucose -c "$idx" -o "runs/out-$mod/$cname" -t text "gen/$mod.als" 2>&1 </dev/null); code=$?
  printf '%s\n' "$out" >> "runs/$mod.log"
  res=$(printf '%s\n' "$out" | grep -E '^[0-9]+\. (check|run)' | grep -oE 'UNSAT|SAT' | tail -1)
  [ "$code" = 124 ] && res=TIMEOUT
  [ -z "$res" ] && res="ERROR(exit $code)"
  printf '%-8s %4ss  %s %s %s\n' "$res" "$(( $(date +%s) - start ))" "$kind" "$cname" "$rest" | tee -a "runs/$mod.txt"
done
