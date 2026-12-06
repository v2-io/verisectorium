#!/bin/sh
# everything de-novo-2 ran through run-als.sh, in order (the first pass was stopped during Q3_live, 27 laws, and Q3 moved last)
cd "$(dirname "$0")"
./run-als.sh scope_probes.als 300
./run-als.sh gen/aat_loop_mut.step.als 150
./run-als.sh gen/aat_scope_mut.step.als 240 18
# reproduction of the spike's own modules, regenerated here (byte-identical to ../gen)
./run-als.sh gen/aat_loop.step.als 300
./run-als.sh gen/aat_scope.step.als 300
./run-als.sh gen/aat_loop.trace.als 300
./run-als.sh gen/aat_scope.trace.als 400
./run-als.sh scope_probes_q3.als 600
