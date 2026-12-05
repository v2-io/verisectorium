-- G8, second form. The counter must count at every step and wraps from full to zero.
-- Its only behaviour is one cycle of 2^k states.
open util/ordering[Bit]
sig Bit {}
var sig On in Bit {}
pred inc  { some b: Bit - On { no (Bit - On) & prevs[b]   and   On' = (On & nexts[b]) + b } }
pred wrap { On = Bit and no On' }
fact { no On and always (inc or wrap) }
assert absurd { always some On }      -- false at the first state of every behaviour
any7:     run {} for exactly 3 Bit, 7 steps
any8:     run {} for exactly 3 Bit, 8 steps
absurd7:  check absurd for exactly 3 Bit, 7 steps     -- "passes"
absurd8:  check absurd for exactly 3 Bit, 8 steps
absurdD:  check absurd for exactly 4 Bit              -- default steps: "passes"
