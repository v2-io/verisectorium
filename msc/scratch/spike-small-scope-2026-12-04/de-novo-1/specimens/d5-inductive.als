-- The s5c counter, stepping by two (never touches the lowest bit). Property: the lowest bit is never on
-- in anything reachable from zero. True at every size; the closure form can only ever report "none found".
-- The one-step form names two numbers and has nothing but universal facts beside it.
open util/ordering[Bit]
sig Bit {}
sig Num { bits: set Bit, step: set Num }
pred succ[n, m: Num] {
  some b: Bit - n.bits {
    no (Bit - n.bits) & prevs[b]
    m.bits = (n.bits & nexts[b]) + b
  }
}
pred succ2[n, m: Num] { some b: Bit - first - n.bits {
    no (Bit - first - n.bits) & prevs[b]
    m.bits = (n.bits & (nexts[b] + first)) + b } }
fact Steps { all n: Num | all m: n.step | succ2[n, m] }
assert closureForm { all z, f: Num | (no z.bits and f in z.^step) implies first not in f.bits }
assert initForm    { all z: Num | no z.bits implies first not in z.bits }
assert stepForm    { all n, m: Num | (first not in n.bits and m in n.step) implies first not in m.bits }
c4:   check closureForm for exactly 3 Bit, 4 Num
i1:   check initForm for exactly 3 Bit, 1 Num
s2:   check stepForm for exactly 3 Bit, 2 Num
s6:   check stepForm for exactly 3 Bit, 6 Num
live: run { some n: Num | some n.step.step } for exactly 3 Bit, 4 Num
-- guards added after the first run: the one-step check at 2 is not vacuous, and it can fail
g2:   run { some n: Num | first not in n.bits and some n.step } for exactly 3 Bit, 2 Num
assert stepFormWrong { all n, m: Num | (last not in n.bits and m in n.step) implies last not in m.bits }
w2:   check stepFormWrong for exactly 3 Bit, 2 Num
