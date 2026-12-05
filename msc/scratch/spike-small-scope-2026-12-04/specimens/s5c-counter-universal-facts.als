-- G5, third form. Facts are purely universal: a step relation may hold only between a number and its
-- successor. No atom is forced to exist by any fact. The existence comes from the closure in the claim:
-- "full is not reachable from zero".
open util/ordering[Bit]
sig Bit {}
sig Num { bits: set Bit, step: set Num }
pred succ[n, m: Num] {
  some b: Bit - n.bits {
    no (Bit - n.bits) & prevs[b]
    m.bits = (n.bits & nexts[b]) + b
  }
}
fact Steps { all n: Num | all m: n.step | succ[n, m] }
assert FullUnreachable { all z, f: Num | (no z.bits and f.bits = Bit) implies f not in z.^step }
any:     run {} for exactly 3 Bit, 2 Num
k3n7:    check FullUnreachable for exactly 3 Bit, 7 Num
k3n8:    check FullUnreachable for exactly 3 Bit, 8 Num
k4n15:   check FullUnreachable for exactly 4 Bit, 15 Num
k4n16:   check FullUnreachable for exactly 4 Bit, 16 Num
