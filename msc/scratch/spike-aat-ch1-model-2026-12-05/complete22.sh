#!/bin/sh
# The scope model's claims of the form "… implies not In", rerun with every kernel a function
# (det as a fact) at sizes where the number of steps is enough to be complete: at most 2 states and
# 2 laws make at most 4 (law, state) pairs, and two pairs that some action sequence tells apart are
# told apart within 3 steps (the standard partition-refinement bound; argued in notes/40, not run).
# 5 steps leave 3 after the second. Output: runs/complete22.txt
cd "$(dirname "$0")"
ruby chikara/lower2_alloy.rb chikara/scope.model.kdl gen > /dev/null || exit 1
src=gen/aat_scope.trace.als; out=gen/aat_scope.complete22.als
sed -e '/^[A-Za-z0-9_]* : check /d' -e '/^[A-Za-z0-9_]* : run {/,/^} for /d' "$src" > "$out"
S="5 Tick, 2 Omega, 2 Law, 2 Act, 2 Obs, 1 Loop, 3 Run, 1 Probe, 1 Cert, 1 Region"
{ echo; echo "fact EveryKernelAFunction { det[] }"
  for a in NotBoth ResidualIsNeeded ChannelMustVary KnownAndReadIsOut CarriesNothingIsOut LeavingIsFinal UnreachableDoesNotCount ZeroCouplingHasNoContrast; do
    echo "${a}_c22 : check $a for $S"; done
  echo "Live_c22 : run { some r : Run, t : Tick | In[r, t] } for $S"; } >> "$out"
export JAVA_TOOL_OPTIONS="-XX:+UseSerialGC -XX:ActiveProcessorCount=2"
echo "# complete22, $(date '+%Y-%m-%d %H:%M'), glucose, limit ${1:-600}s per command" > runs/complete22.txt
alloy commands "$out" 2>/dev/null | sed -nE 's/^([0-9]+) ?\. /\1 /p' | while read -r idx kind cname rest; do
  start=$(date +%s)
  o=$(gtimeout "${1:-600}" alloy exec -f -s glucose -c "$idx" -o "runs/out-complete22/$cname" -t text "$out" 2>&1 </dev/null); code=$?
  res=$(printf '%s\n' "$o" | grep -E '^[0-9]+\. (check|run)' | grep -oE 'UNSAT|SAT' | tail -1)
  [ "$code" = 124 ] && res=TIMEOUT; [ -z "$res" ] && res="ERROR(exit $code)"
  printf '%-8s %4ss  %s %s %s\n' "$res" "$(( $(date +%s) - start ))" "$kind" "$cname" "$rest" | tee -a runs/complete22.txt
done
