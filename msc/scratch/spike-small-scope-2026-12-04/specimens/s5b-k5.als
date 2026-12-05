-- G5, second form. Nothing is forced to exist. Every number is reachable from zero by counting,
-- so the instances are the prefixes 0, 0..1, 0..2, ... and the model has instances at every size.
-- The claim "never full" then has its smallest counterexample at exactly 2^k numbers.
open util/ordering[Bit]
sig Bit {}
sig Num { bits: set Bit, nxt: lone Num }
pred succ[n, m: Num] {
  some b: Bit - n.bits {
    no (Bit - n.bits) & prevs[b]
    m.bits = (n.bits & nexts[b]) + b
  }
}
one sig Zero extends Num {}
fact { no Zero.bits }
fact Steps     { all n: Num | all m: n.nxt | succ[n, m] }
fact Reachable { Num in Zero.*nxt }
assert NeverFull { no n: Num | n.bits = Bit }
any3n1:  run {} for exactly 3 Bit, 1 Num
any3n5:  run { #Num = 5 } for exactly 3 Bit, 5 Num
k3n7:    check NeverFull for exactly 3 Bit, 7 Num
k3n8:    check NeverFull for exactly 3 Bit, 8 Num
k4n15:   check NeverFull for exactly 4 Bit, 15 Num
k4n16:   check NeverFull for exactly 4 Bit, 16 Num
k5n32:   check NeverFull for exactly 5 Bit, 32 Num
k5n31:   check NeverFull for exactly 5 Bit, 31 Num
