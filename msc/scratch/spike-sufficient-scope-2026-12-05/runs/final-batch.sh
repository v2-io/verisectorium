#!/bin/sh
# The runs made after the independent read. Run from the spike directory: sh runs/final-batch.sh
while pgrep -f "tools/prune_check.py" > /dev/null; do sleep 5; done
python3 tools/export_check.py 300 3 > runs/export-check-3.txt 2>&1
python3 tools/fuzz_claims.py light 1 200 51 > runs/fuzz-light-k1-51.txt 2>&1
python3 tools/fuzz_claims.py light 2 150 52 > runs/fuzz-light-k2-52.txt 2>&1
python3 tools/fuzz_claims.py light 3 60 53 > runs/fuzz-light-k3-53.txt 2>&1
{ date; echo "(random instances draw a non-root element's kind from none and three kinds; exhaustive from none and one)"
echo "== exhaustive 5, with holders (5k-1)"; python3 tools/prune_check.py exhaustive 5 | tail -2
echo "== exhaustive 5, without holders (4k-1)"; WITH_PARENTS=0 python3 tools/prune_check.py exhaustive 5 | tail -2
echo "== random 20000 seed 2, up to 40 nodes, with holders"; MAXN=40 python3 tools/prune_check.py random 20000 2 | tail -2
echo "== random 20000 seed 3, up to 40 nodes, without holders"; WITH_PARENTS=0 MAXN=40 python3 tools/prune_check.py random 20000 3 | tail -2
echo "== LIGHT exhaustive 5"; LIGHT=1 python3 tools/prune_check.py exhaustive 5 | tail -2
echo "== LIGHT random 20000 seed 4, up to 40 nodes"; LIGHT=1 MAXN=40 python3 tools/prune_check.py random 20000 4 | tail -2
echo "== sabotage LIGHT_ANY (expected to fail)"; LIGHT_ANY=1 MAXN=40 python3 tools/prune_check.py random 20000 4 2>&1 | tail -1
echo "== sabotage NO_STEP (expected to fail)"; NO_STEP=1 MAXN=40 python3 tools/prune_check.py random 20000 2 2>&1 | tail -1
echo "== sabotage NO_LCA (expected to fail)"; NO_LCA=1 MAXN=40 python3 tools/prune_check.py random 20000 2 2>&1 | tail -1; } > runs/prune-check.txt 2>&1
echo finished
