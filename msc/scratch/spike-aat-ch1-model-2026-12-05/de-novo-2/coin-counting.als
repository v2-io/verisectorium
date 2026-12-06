-- de-novo-2: a toy, to show one thing only. With chance written as a uniform draw (as the spike's LOOP model
-- already writes it: h takes a Noise), a kernel's weights are counts of draws, and "the same support,
-- different weights" is sayable with no probabilities. One state, one action, one step. Not a model of the scope.
sig Noise {}
sig Obs {}
sig Law { h : Noise -> one Obs }        -- an observation law as a function of a uniform draw
fun supp[l : Law] : set Obs { Noise.(l.h) }                                   -- the support reading (what scope.model.kdl keeps)
pred sameKernel[l, m : Law] { all o : Obs | #(l.h).o = #(m.h).o }               -- the counting reading
-- the coin of two biases: same support, different kernel. The support model calls this "nothing can be ruled out".
CoinSameSupportDifferentKernel : run { some disj l, m : Law | supp[l] = supp[m] and not sameKernel[l, m] } for exactly 3 Noise, exactly 2 Obs, exactly 2 Law
-- def-observation-function, fresh noise: two (h, noise) pairs that induce the same kernel cannot be told apart.
-- Here, one step: if m is l with the draws renamed, the counts agree.
RenamedDrawsSameKernel : check { all l, m : Law | (some p : Noise one -> one Noise | all n : Noise | l.h[n] = m.h[p[n]]) implies sameKernel[l, m] } for exactly 3 Noise, 2 Obs, 2 Law
-- (The converse, 'equal counts means some renaming exists', needs 'there is no renaming' in a search, which Alloy refuses as higher-order:
--  the spike's own lesson about 'there is no'. Not run.)
