-- G8, first form. A counter held in mutable state; it may count or stand still.
open util/ordering[Bit]
sig Bit {}
var sig On in Bit {}
pred inc { some b: Bit - On { no (Bit - On) & prevs[b]   and   On' = (On & nexts[b]) + b } }
pred stutter { On' = On }
fact { no On and always (inc or stutter) }
assert NeverFull { always On != Bit }
any:   run {} for exactly 3 Bit, 3 steps
s7:    check NeverFull for exactly 3 Bit, 7 steps
s8:    check NeverFull for exactly 3 Bit, 8 steps
dflt:  check NeverFull for exactly 4 Bit            -- default steps
s15:   check NeverFull for exactly 4 Bit, 15 steps
s16:   check NeverFull for exactly 4 Bit, 16 steps
