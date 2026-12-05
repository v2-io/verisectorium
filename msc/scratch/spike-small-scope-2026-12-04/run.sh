#!/bin/sh
# usage: ./run.sh <stem> [extra alloy exec options]
# Runs every command in specimens/<stem>.als with glucose. Whole output to runs/<stem>.log
# (with wall-clock seconds per file appended), solutions to runs/out-<stem>/.
cd "$(dirname "$0")"
stem="$1"; shift
start=$(date +%s)
alloy exec -f -s glucose -o "runs/out-$stem" -t text "$@" "specimens/$stem.als" > "runs/$stem.log" 2>&1
echo "exit=$? seconds=$(( $(date +%s) - start ))" >> "runs/$stem.log"
grep -v "^WARNING" "runs/$stem.log"
