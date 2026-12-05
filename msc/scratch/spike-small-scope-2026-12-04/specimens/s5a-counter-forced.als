-- G5, first form (the one run before the guesses were written). Every non-full number MUST have a successor.
-- Corrected reading: below 2^k the facts have no instance at all, so this is a floor under the whole model.
open util/ordering[Bit]
sig Bit {}
sig Num { bits: set Bit }
pred succ[n, m: Num] {
  some b: Bit - n.bits {
    no (Bit - n.bits) & prevs[b]
    m.bits = (n.bits & nexts[b]) + b
  }
}
fact Zero   { some n: Num | no n.bits }
fact Closed { all n: Num | n.bits != Bit implies some m: Num | succ[n, m] }
assert NeverFull { no n: Num | n.bits = Bit }
any3n7:  run {} for exactly 3 Bit, 7 Num
k3n7:    check NeverFull for exactly 3 Bit, 7 Num
k3n8:    check NeverFull for exactly 3 Bit, 8 Num
k4n15:   check NeverFull for exactly 4 Bit, 15 Num
k4n16:   check NeverFull for exactly 4 Bit, 16 Num
