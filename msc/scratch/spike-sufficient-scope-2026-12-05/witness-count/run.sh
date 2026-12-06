#!/bin/sh
# Counts for every row of spike 3's table. Three JVMs, with the flags spike 3 found necessary on a shared machine.
J=/opt/homebrew/opt/openjdk/bin; JAR=/opt/homebrew/Cellar/alloy-analyzer/6.2.0/libexec/org.alloytools.alloy.dist-6.2.0.jar
cd "$(dirname "$0")"
for i in 0 1 2; do $J/java -XX:+UseSerialGC -XX:ActiveProcessorCount=2 -cp "${JAR}:classes" WCount < req-$i.tsv > out${STRIP_WRAPPER:+-stripped}-$i.tsv 2> err-$i.txt & done
wait; date > done.txt
