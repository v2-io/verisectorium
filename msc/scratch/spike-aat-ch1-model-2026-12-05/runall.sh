#!/bin/sh
# Lower and run everything, in order. Each line of each runs/*.txt is one command.
cd "$(dirname "$0")"
./run.sh loop step 300; ./run.sh loop trace 300
./run.sh loop-sab1 step 120; ./run.sh loop-sab2 step 120; ./run.sh scope-sab1 step 120
./run.sh loop-adv step 120; ./run.sh loop-adv trace 120
./run.sh scope step 300; ./run.sh scope trace 400
./complete22.sh 600
