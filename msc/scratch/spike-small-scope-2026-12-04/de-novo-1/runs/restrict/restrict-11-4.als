sig A { r, q: set A }
sig P in A {}
sig K in A {}
assert c0 { ((~(K->(P&K)) + ((K->(P&K)) - (K->(P&K)))) + (((P&K)->(P&K)) - (K->(P&K)))) = ((~(A->P) + ((A->P) - (A->P))) + ((P->P) - (A->P))) & K->K }
k0: check c0 for 4
assert c1 { ((^~(iden & K->K) + (iden & K->K)) & ((^(r & K->K) + (iden & K->K)) + (q & K->K))) in ((^~(iden & A->A) + (iden & A->A)) & ((^r + (iden & A->A)) + q)) }
k1: check c1 for 4
assert c2 { (^((q . (iden & A->A)) + ((A->P) & r)) in (q & ((A->P) + ((P->P) - r)))) implies (^(((q & K->K) . (iden & K->K)) + ((K->(P&K)) & (r & K->K))) in ((q & K->K) & ((K->(P&K)) + (((P&K)->(P&K)) - (r & K->K))))) }
k2: check c2 for 4
assert c3 { (no ^((q . (iden & A->A)) + ((A->P) & r)) & (q & ((A->P) + ((P->P) - r)))) implies (no ^(((q & K->K) . (iden & K->K)) + ((K->(P&K)) & (r & K->K))) & ((q & K->K) & ((K->(P&K)) + (((P&K)->(P&K)) - (r & K->K))))) }
k3: check c3 for 4
assert c4 { (all x: A | lone x.(r & (~(iden & A->A) . ((P->P) & (P->A))))) implies (all x: K | lone x.((r & K->K) & (~(iden & K->K) . (((P&K)->(P&K)) & ((P&K)->K))))) }
k4: check c4 for 4
assert c5 { (^(q & K->K) + (iden & K->K)) = (^q + (iden & A->A)) & K->K }
k5: check c5 for 4
assert c6 { (r in ((((A->P) . (P->P)) . ((P->A) . (P->A))) + q)) implies ((r & K->K) in ((((K->(P&K)) . ((P&K)->(P&K))) . (((P&K)->K) . ((P&K)->K))) + (q & K->K))) }
k6: check c6 for 4
assert c7 { (all x: A | some x.((((A->P) . (P->P)) . ((P->A) . (P->A))) + q)) implies (all x: K | some x.((((K->(P&K)) . ((P&K)->(P&K))) . (((P&K)->K) . ((P&K)->K))) + (q & K->K))) }
k7: check c7 for 4
assert c8 { ((q & K->K) - (iden & K->K)) = (q - (iden & A->A)) & K->K }
k8: check c8 for 4
assert c9 { ~~(((P&K)->K) - (r & K->K)) in ~~((P->A) - r) }
k9: check c9 for 4
assert c10 { (~(iden & A->A) in (P->A)) implies (~(iden & K->K) in ((P&K)->K)) }
k10: check c10 for 4
assert c11 { (no ~(iden & A->A) & (P->A)) implies (no ~(iden & K->K) & ((P&K)->K)) }
k11: check c11 for 4
assert c12 { (all x: A | lone x.(^(r . (iden & A->A)) & (^q & (q + (P->P))))) implies (all x: K | lone x.(^((r & K->K) . (iden & K->K)) & (^(q & K->K) & ((q & K->K) + ((P&K)->(P&K)))))) }
k12: check c12 for 4
assert c13 { ^~((P&K)->K) = ^~(P->A) & K->K }
k13: check c13 for 4
assert c14 { (~((P->P) + ~(iden & A->A)) in ~(^(^r + (iden & A->A)) + (iden & A->A))) implies (~(((P&K)->(P&K)) + ~(iden & K->K)) in ~(^(^(r & K->K) + (iden & K->K)) + (iden & K->K))) }
k14: check c14 for 4
assert c15 { (all x: A | some x.~(^(^r + (iden & A->A)) + (iden & A->A))) implies (all x: K | some x.~(^(^(r & K->K) + (iden & K->K)) + (iden & K->K))) }
k15: check c15 for 4
assert c16 { (r & K->K) = r & K->K }
k16: check c16 for 4
assert c17 { ((~(iden & K->K) . ~(q & K->K)) + (((r & K->K) - ((P&K)->K)) & ~(r & K->K))) in ((~(iden & A->A) . ~q) + ((r - (P->A)) & ~r)) }
k17: check c17 for 4
assert c18 { ((^(^(iden & A->A) . (P->A)) + (iden & A->A)) in ((iden & A->A) & (((A->P) + (A->P)) & (A->P)))) implies ((^(^(iden & K->K) . ((P&K)->K)) + (iden & K->K)) in ((iden & K->K) & (((K->(P&K)) + (K->(P&K))) & (K->(P&K))))) }
k18: check c18 for 4
assert c19 { (no (^(^(iden & A->A) . (P->A)) + (iden & A->A)) & ((iden & A->A) & (((A->P) + (A->P)) & (A->P)))) implies (no (^(^(iden & K->K) . ((P&K)->K)) + (iden & K->K)) & ((iden & K->K) & (((K->(P&K)) + (K->(P&K))) & (K->(P&K))))) }
k19: check c19 for 4
assert c20 { (all x: A | lone x.(iden & A->A)) implies (all x: K | lone x.(iden & K->K)) }
k20: check c20 for 4
assert c21 { ((^((P&K)->K) . ((r & K->K) . (q & K->K))) - ((P&K)->K)) = ((^(P->A) . (r . q)) - (P->A)) & K->K }
k21: check c21 for 4
assert c22 { ((r + (A->P)) in ((iden & A->A) . ^(^(A->P) + (iden & A->A)))) implies (((r & K->K) + (K->(P&K))) in ((iden & K->K) . ^(^(K->(P&K)) + (iden & K->K)))) }
k22: check c22 for 4
assert c23 { (all x: A | some x.((iden & A->A) . ^(^(A->P) + (iden & A->A)))) implies (all x: K | some x.((iden & K->K) . ^(^(K->(P&K)) + (iden & K->K)))) }
k23: check c23 for 4
assert c24 { (iden & K->K) = (iden & A->A) & K->K }
k24: check c24 for 4
assert c25 { (((^((P&K)->K) + (iden & K->K)) . ((q & K->K) . (iden & K->K))) . (K->(P&K))) in (((^(P->A) + (iden & A->A)) . (q . (iden & A->A))) . (A->P)) }
k25: check c25 for 4
assert c26 { ((^(~(P->A) & ((A->P) . (P->P))) + (iden & A->A)) in ((~q + (iden & A->A)) - ~(iden & A->A))) implies ((^(~((P&K)->K) & ((K->(P&K)) . ((P&K)->(P&K)))) + (iden & K->K)) in ((~(q & K->K) + (iden & K->K)) - ~(iden & K->K))) }
k26: check c26 for 4
assert c27 { (no (^(~(P->A) & ((A->P) . (P->P))) + (iden & A->A)) & ((~q + (iden & A->A)) - ~(iden & A->A))) implies (no (^(~((P&K)->K) & ((K->(P&K)) . ((P&K)->(P&K)))) + (iden & K->K)) & ((~(q & K->K) + (iden & K->K)) - ~(iden & K->K))) }
k27: check c27 for 4
assert c28 { (all x: A | lone x.((((A->P) - (A->P)) . ((iden & A->A) & (iden & A->A))) . ((P->A) - ~(A->P)))) implies (all x: K | lone x.((((K->(P&K)) - (K->(P&K))) . ((iden & K->K) & (iden & K->K))) . (((P&K)->K) - ~(K->(P&K))))) }
k28: check c28 for 4
assert c29 { ~(((K->(P&K)) . (K->(P&K))) - ((P&K)->(P&K))) = ~(((A->P) . (A->P)) - (P->P)) & K->K }
k29: check c29 for 4
assert c30 { ((~(r + (P->A)) & ((iden & A->A) + ((A->P) + (A->P)))) in ((r - (P->P)) . (^((iden & A->A) - (iden & A->A)) + (iden & A->A)))) implies ((~((r & K->K) + ((P&K)->K)) & ((iden & K->K) + ((K->(P&K)) + (K->(P&K))))) in (((r & K->K) - ((P&K)->(P&K))) . (^((iden & K->K) - (iden & K->K)) + (iden & K->K)))) }
k30: check c30 for 4
assert c31 { (all x: A | some x.((r - (P->P)) . (^((iden & A->A) - (iden & A->A)) + (iden & A->A)))) implies (all x: K | some x.(((r & K->K) - ((P&K)->(P&K))) . (^((iden & K->K) - (iden & K->K)) + (iden & K->K)))) }
k31: check c31 for 4
assert c32 { (iden & K->K) = (iden & A->A) & K->K }
k32: check c32 for 4
assert c33 { ((((K->(P&K)) - (K->(P&K))) & ((r & K->K) . (r & K->K))) . ^(((P&K)->K) . (K->(P&K)))) in ((((A->P) - (A->P)) & (r . r)) . ^((P->A) . (A->P))) }
k33: check c33 for 4
assert c34 { (((((P->A) & (P->A)) - ((P->A) + (P->P))) . (q - r)) in ((P->P) & (P->A))) implies ((((((P&K)->K) & ((P&K)->K)) - (((P&K)->K) + ((P&K)->(P&K)))) . ((q & K->K) - (r & K->K))) in (((P&K)->(P&K)) & ((P&K)->K))) }
k34: check c34 for 4
assert c35 { (no ((((P->A) & (P->A)) - ((P->A) + (P->P))) . (q - r)) & ((P->P) & (P->A))) implies (no (((((P&K)->K) & ((P&K)->K)) - (((P&K)->K) + ((P&K)->(P&K)))) . ((q & K->K) - (r & K->K))) & (((P&K)->(P&K)) & ((P&K)->K))) }
k35: check c35 for 4
assert c36 { (all x: A | lone x.((A->P) & (((P->A) & (iden & A->A)) & (A->P)))) implies (all x: K | lone x.((K->(P&K)) & ((((P&K)->K) & (iden & K->K)) & (K->(P&K))))) }
k36: check c36 for 4
assert c37 { ^^((q & K->K) - (K->(P&K))) = ^^(q - (A->P)) & K->K }
k37: check c37 for 4
assert c38 { ((q - (q - r)) in ^~(q & (P->P))) implies (((q & K->K) - ((q & K->K) - (r & K->K))) in ^~((q & K->K) & ((P&K)->(P&K)))) }
k38: check c38 for 4
assert c39 { (all x: A | some x.^~(q & (P->P))) implies (all x: K | some x.^~((q & K->K) & ((P&K)->(P&K)))) }
k39: check c39 for 4
assert c40 { (r & K->K) = r & K->K }
k40: check c40 for 4
assert c41 { (~^(iden & K->K) . (^(iden & K->K) + (iden & K->K))) in (~^(iden & A->A) . (^(iden & A->A) + (iden & A->A))) }
k41: check c41 for 4
assert c42 { (((((P->P) . q) & ((A->P) & (P->A))) . q) in q) implies ((((((P&K)->(P&K)) . (q & K->K)) & ((K->(P&K)) & ((P&K)->K))) . (q & K->K)) in (q & K->K)) }
k42: check c42 for 4
assert c43 { (no ((((P->P) . q) & ((A->P) & (P->A))) . q) & q) implies (no (((((P&K)->(P&K)) . (q & K->K)) & ((K->(P&K)) & ((P&K)->K))) . (q & K->K)) & (q & K->K)) }
k43: check c43 for 4
assert c44 { (all x: A | lone x.~((iden & A->A) - ((P->P) + (P->A)))) implies (all x: K | lone x.~((iden & K->K) - (((P&K)->(P&K)) + ((P&K)->K)))) }
k44: check c44 for 4
assert c45 { ^(^(q & K->K) . (((P&K)->K) + (K->(P&K)))) = ^(^q . ((P->A) + (A->P))) & K->K }
k45: check c45 for 4
assert c46 { (r in ((((A->P) & q) + ((P->P) . (P->P))) + ~((iden & A->A) - q))) implies ((r & K->K) in ((((K->(P&K)) & (q & K->K)) + (((P&K)->(P&K)) . ((P&K)->(P&K)))) + ~((iden & K->K) - (q & K->K)))) }
k46: check c46 for 4
assert c47 { (all x: A | some x.((((A->P) & q) + ((P->P) . (P->P))) + ~((iden & A->A) - q))) implies (all x: K | some x.((((K->(P&K)) & (q & K->K)) + (((P&K)->(P&K)) . ((P&K)->(P&K)))) + ~((iden & K->K) - (q & K->K)))) }
k47: check c47 for 4
assert c48 { (((((P&K)->K) + (iden & K->K)) + ((P&K)->K)) & ~(K->(P&K))) = ((((P->A) + (iden & A->A)) + (P->A)) & ~(A->P)) & K->K }
k48: check c48 for 4
assert c49 { ((P&K)->K) in (P->A) }
k49: check c49 for 4
assert c50 { (((P->A) . (P->P)) in ~(((A->P) + r) + (r & (iden & A->A)))) implies ((((P&K)->K) . ((P&K)->(P&K))) in ~(((K->(P&K)) + (r & K->K)) + ((r & K->K) & (iden & K->K)))) }
k50: check c50 for 4
assert c51 { (no ((P->A) . (P->P)) & ~(((A->P) + r) + (r & (iden & A->A)))) implies (no (((P&K)->K) . ((P&K)->(P&K))) & ~(((K->(P&K)) + (r & K->K)) + ((r & K->K) & (iden & K->K)))) }
k51: check c51 for 4
assert c52 { (all x: A | lone x.(~(P->A) + ~((P->A) & (A->P)))) implies (all x: K | lone x.(~((P&K)->K) + ~(((P&K)->K) & (K->(P&K))))) }
k52: check c52 for 4
assert c53 { ((^((P&K)->(P&K)) . (^(q & K->K) + (iden & K->K))) . ^(^(r & K->K) + (iden & K->K))) = ((^(P->P) . (^q + (iden & A->A))) . ^(^r + (iden & A->A))) & K->K }
k53: check c53 for 4
assert c54 { (~q in ^((r + q) & (P->A))) implies (~(q & K->K) in ^(((r & K->K) + (q & K->K)) & ((P&K)->K))) }
k54: check c54 for 4
assert c55 { (all x: A | some x.^((r + q) & (P->A))) implies (all x: K | some x.^(((r & K->K) + (q & K->K)) & ((P&K)->K))) }
k55: check c55 for 4
assert c56 { ((P&K)->K) = (P->A) & K->K }
k56: check c56 for 4
assert c57 { ((^(K->(P&K)) . ((q & K->K) & ((P&K)->(P&K)))) . ((^(iden & K->K) + (iden & K->K)) & (((P&K)->(P&K)) + (q & K->K)))) in ((^(A->P) . (q & (P->P))) . ((^(iden & A->A) + (iden & A->A)) & ((P->P) + q))) }
k57: check c57 for 4
assert c58 { (^(^(r & (P->A)) + (iden & A->A)) in r) implies (^(^((r & K->K) & ((P&K)->K)) + (iden & K->K)) in (r & K->K)) }
k58: check c58 for 4
assert c59 { (no ^(^(r & (P->A)) + (iden & A->A)) & r) implies (no ^(^((r & K->K) & ((P&K)->K)) + (iden & K->K)) & (r & K->K)) }
k59: check c59 for 4
assert c60 { (all x: A | lone x.(r + ~q)) implies (all x: K | lone x.((r & K->K) + ~(q & K->K))) }
k60: check c60 for 4
assert c61 { (^(((iden & K->K) . (r & K->K)) . ((q & K->K) . ((P&K)->K))) + (iden & K->K)) = (^(((iden & A->A) . r) . (q . (P->A))) + (iden & A->A)) & K->K }
k61: check c61 for 4
assert c62 { ((((r + q) - ~(iden & A->A)) + (iden & A->A)) in (((^(A->P) + (iden & A->A)) . ((iden & A->A) + (P->P))) & (A->P))) implies (((((r & K->K) + (q & K->K)) - ~(iden & K->K)) + (iden & K->K)) in (((^(K->(P&K)) + (iden & K->K)) . ((iden & K->K) + ((P&K)->(P&K)))) & (K->(P&K)))) }
k62: check c62 for 4
assert c63 { (all x: A | some x.(((^(A->P) + (iden & A->A)) . ((iden & A->A) + (P->P))) & (A->P))) implies (all x: K | some x.(((^(K->(P&K)) + (iden & K->K)) . ((iden & K->K) + ((P&K)->(P&K)))) & (K->(P&K)))) }
k63: check c63 for 4
assert c64 { ((q & K->K) - (iden & K->K)) = (q - (iden & A->A)) & K->K }
k64: check c64 for 4
assert c65 { ((((iden & K->K) & ((P&K)->K)) . ^(q & K->K)) + ((((P&K)->(P&K)) - (r & K->K)) . ((q & K->K) . ((P&K)->K)))) in ((((iden & A->A) & (P->A)) . ^q) + (((P->P) - r) . (q . (P->A)))) }
k65: check c65 for 4
assert c66 { (^(^(P->P) & (q & (iden & A->A))) in ((A->P) - ((r - r) + ((iden & A->A) - r)))) implies (^(^((P&K)->(P&K)) & ((q & K->K) & (iden & K->K))) in ((K->(P&K)) - (((r & K->K) - (r & K->K)) + ((iden & K->K) - (r & K->K))))) }
k66: check c66 for 4
assert c67 { (no ^(^(P->P) & (q & (iden & A->A))) & ((A->P) - ((r - r) + ((iden & A->A) - r)))) implies (no ^(^((P&K)->(P&K)) & ((q & K->K) & (iden & K->K))) & ((K->(P&K)) - (((r & K->K) - (r & K->K)) + ((iden & K->K) - (r & K->K))))) }
k67: check c67 for 4
assert c68 { (all x: A | lone x.((^(A->P) + (iden & A->A)) + (((P->P) . (A->P)) . (r & (iden & A->A))))) implies (all x: K | lone x.((^(K->(P&K)) + (iden & K->K)) + ((((P&K)->(P&K)) . (K->(P&K))) . ((r & K->K) & (iden & K->K))))) }
k68: check c68 for 4
assert c69 { ((r & K->K) . (~(iden & K->K) - (r & K->K))) = (r . (~(iden & A->A) - r)) & K->K }
k69: check c69 for 4
assert c70 { (q in ((((P->A) & (P->P)) . (P->P)) . (((P->P) - q) . ((P->A) - r)))) implies ((q & K->K) in (((((P&K)->K) & ((P&K)->(P&K))) . ((P&K)->(P&K))) . ((((P&K)->(P&K)) - (q & K->K)) . (((P&K)->K) - (r & K->K))))) }
k70: check c70 for 4
assert c71 { (all x: A | some x.((((P->A) & (P->P)) . (P->P)) . (((P->P) - q) . ((P->A) - r)))) implies (all x: K | some x.(((((P&K)->K) & ((P&K)->(P&K))) . ((P&K)->(P&K))) . ((((P&K)->(P&K)) - (q & K->K)) . (((P&K)->K) - (r & K->K))))) }
k71: check c71 for 4
assert c72 { (q & K->K) = q & K->K }
k72: check c72 for 4
assert c73 { ^^(((P&K)->(P&K)) . ((P&K)->(P&K))) in ^^((P->P) . (P->P)) }
k73: check c73 for 4
assert c74 { ((^~^(P->A) + (iden & A->A)) in ~(A->P)) implies ((^~^((P&K)->K) + (iden & K->K)) in ~(K->(P&K))) }
k74: check c74 for 4
assert c75 { (no (^~^(P->A) + (iden & A->A)) & ~(A->P)) implies (no (^~^((P&K)->K) + (iden & K->K)) & ~(K->(P&K))) }
k75: check c75 for 4
assert c76 { (all x: A | lone x.((q - ~(P->A)) + ~(r & r))) implies (all x: K | lone x.(((q & K->K) - ~((P&K)->K)) + ~((r & K->K) & (r & K->K)))) }
k76: check c76 for 4
assert c77 { ((((q & K->K) . (q & K->K)) - (K->(P&K))) - (iden & K->K)) = (((q . q) - (A->P)) - (iden & A->A)) & K->K }
k77: check c77 for 4
assert c78 { ((P->P) in ~(^r . ~q)) implies (((P&K)->(P&K)) in ~(^(r & K->K) . ~(q & K->K))) }
k78: check c78 for 4
assert c79 { (all x: A | some x.~(^r . ~q)) implies (all x: K | some x.~(^(r & K->K) . ~(q & K->K))) }
k79: check c79 for 4
assert c80 { ((((r & K->K) - (K->(P&K))) + ((r & K->K) + ((P&K)->K))) & (iden & K->K)) = (((r - (A->P)) + (r + (P->A))) & (iden & A->A)) & K->K }
k80: check c80 for 4
assert c81 { ((K->(P&K)) - ((P&K)->K)) in ((A->P) - (P->A)) }
k81: check c81 for 4
assert c82 { (((P->P) - (A->P)) in (P->A)) implies ((((P&K)->(P&K)) - (K->(P&K))) in ((P&K)->K)) }
k82: check c82 for 4
assert c83 { (no ((P->P) - (A->P)) & (P->A)) implies (no (((P&K)->(P&K)) - (K->(P&K))) & ((P&K)->K)) }
k83: check c83 for 4
assert c84 { (all x: A | lone x.(^q + (iden & A->A))) implies (all x: K | lone x.(^(q & K->K) + (iden & K->K))) }
k84: check c84 for 4
assert c85 { (^((P&K)->K) + (((iden & K->K) . ((P&K)->K)) + (r & K->K))) = (^(P->A) + (((iden & A->A) . (P->A)) + r)) & K->K }
k85: check c85 for 4
assert c86 { ((q + r) in (((q . (iden & A->A)) + (r . (P->P))) . ~(r & (P->P)))) implies (((q & K->K) + (r & K->K)) in ((((q & K->K) . (iden & K->K)) + ((r & K->K) . ((P&K)->(P&K)))) . ~((r & K->K) & ((P&K)->(P&K))))) }
k86: check c86 for 4
assert c87 { (all x: A | some x.(((q . (iden & A->A)) + (r . (P->P))) . ~(r & (P->P)))) implies (all x: K | some x.((((q & K->K) . (iden & K->K)) + ((r & K->K) . ((P&K)->(P&K)))) . ~((r & K->K) & ((P&K)->(P&K))))) }
k87: check c87 for 4
assert c88 { (((P&K)->K) & ((P&K)->(P&K))) = ((P->A) & (P->P)) & K->K }
k88: check c88 for 4
assert c89 { ((^((P&K)->(P&K)) & ^(q & K->K)) & ^~(iden & K->K)) in ((^(P->P) & ^q) & ^~(iden & A->A)) }
k89: check c89 for 4
assert c90 { ((~(r & (P->A)) & ^(^(P->P) + (iden & A->A))) in r) implies ((~((r & K->K) & ((P&K)->K)) & ^(^((P&K)->(P&K)) + (iden & K->K))) in (r & K->K)) }
k90: check c90 for 4
assert c91 { (no (~(r & (P->A)) & ^(^(P->P) + (iden & A->A))) & r) implies (no (~((r & K->K) & ((P&K)->K)) & ^(^((P&K)->(P&K)) + (iden & K->K))) & (r & K->K)) }
k91: check c91 for 4
assert c92 { (all x: A | lone x.(((r + (P->P)) + ((P->P) & r)) . (((A->P) & q) - (A->P)))) implies (all x: K | lone x.((((r & K->K) + ((P&K)->(P&K))) + (((P&K)->(P&K)) & (r & K->K))) . (((K->(P&K)) & (q & K->K)) - (K->(P&K))))) }
k92: check c92 for 4
assert c93 { ((((iden & K->K) . (iden & K->K)) . ((r & K->K) - ((P&K)->K))) & ((K->(P&K)) . ((q & K->K) . (iden & K->K)))) = ((((iden & A->A) . (iden & A->A)) . (r - (P->A))) & ((A->P) . (q . (iden & A->A)))) & K->K }
k93: check c93 for 4
assert c94 { (~(A->P) in (((r & (A->P)) + ((P->P) - (P->A))) & (((A->P) & (P->P)) & ^(P->P)))) implies (~(K->(P&K)) in ((((r & K->K) & (K->(P&K))) + (((P&K)->(P&K)) - ((P&K)->K))) & (((K->(P&K)) & ((P&K)->(P&K))) & ^((P&K)->(P&K))))) }
k94: check c94 for 4
assert c95 { (all x: A | some x.(((r & (A->P)) + ((P->P) - (P->A))) & (((A->P) & (P->P)) & ^(P->P)))) implies (all x: K | some x.((((r & K->K) & (K->(P&K))) + (((P&K)->(P&K)) - ((P&K)->K))) & (((K->(P&K)) & ((P&K)->(P&K))) & ^((P&K)->(P&K))))) }
k95: check c95 for 4
assert c96 { ~((((P&K)->(P&K)) + (r & K->K)) & ((P&K)->K)) = ~(((P->P) + r) & (P->A)) & K->K }
k96: check c96 for 4
assert c97 { (~((q & K->K) + (iden & K->K)) - (q & K->K)) in (~(q + (iden & A->A)) - q) }
k97: check c97 for 4
assert c98 { ((~((A->P) + q) - (r & ~q)) in (A->P)) implies ((~((K->(P&K)) + (q & K->K)) - ((r & K->K) & ~(q & K->K))) in (K->(P&K))) }
k98: check c98 for 4
assert c99 { (no (~((A->P) + q) - (r & ~q)) & (A->P)) implies (no (~((K->(P&K)) + (q & K->K)) - ((r & K->K) & ~(q & K->K))) & (K->(P&K))) }
k99: check c99 for 4
assert c100 { (all x: A | lone x.^((q . (A->P)) . (r . (P->P)))) implies (all x: K | lone x.^(((q & K->K) . (K->(P&K))) . ((r & K->K) . ((P&K)->(P&K))))) }
k100: check c100 for 4
assert c101 { ((((q & K->K) - (iden & K->K)) . (((P&K)->(P&K)) - (r & K->K))) . (~(iden & K->K) - (r & K->K))) = (((q - (iden & A->A)) . ((P->P) - r)) . (~(iden & A->A) - r)) & K->K }
k101: check c101 for 4
assert c102 { ((P->P) in (^(((P->A) & (iden & A->A)) . ~q) + (iden & A->A))) implies (((P&K)->(P&K)) in (^((((P&K)->K) & (iden & K->K)) . ~(q & K->K)) + (iden & K->K))) }
k102: check c102 for 4
assert c103 { (all x: A | some x.(^(((P->A) & (iden & A->A)) . ~q) + (iden & A->A))) implies (all x: K | some x.(^((((P&K)->K) & (iden & K->K)) . ~(q & K->K)) + (iden & K->K))) }
k103: check c103 for 4
assert c104 { (iden & K->K) = (iden & A->A) & K->K }
k104: check c104 for 4
assert c105 { (q & K->K) in q }
k105: check c105 for 4
assert c106 { (^((r . (P->P)) . (q - r)) in ((A->P) + r)) implies (^(((r & K->K) . ((P&K)->(P&K))) . ((q & K->K) - (r & K->K))) in ((K->(P&K)) + (r & K->K))) }
k106: check c106 for 4
assert c107 { (no ^((r . (P->P)) . (q - r)) & ((A->P) + r)) implies (no ^(((r & K->K) . ((P&K)->(P&K))) . ((q & K->K) - (r & K->K))) & ((K->(P&K)) + (r & K->K))) }
k107: check c107 for 4
assert c108 { (all x: A | lone x.(((A->P) + (P->P)) + ~q)) implies (all x: K | lone x.(((K->(P&K)) + ((P&K)->(P&K))) + ~(q & K->K))) }
k108: check c108 for 4
assert c109 { (^((r & K->K) - (K->(P&K))) . (((K->(P&K)) - ((P&K)->(P&K))) . (((P&K)->(P&K)) . (iden & K->K)))) = (^(r - (A->P)) . (((A->P) - (P->P)) . ((P->P) . (iden & A->A)))) & K->K }
k109: check c109 for 4
assert c110 { ((((P->A) - ((A->P) + r)) - (iden & A->A)) in ~(^r + ^(P->P))) implies (((((P&K)->K) - ((K->(P&K)) + (r & K->K))) - (iden & K->K)) in ~(^(r & K->K) + ^((P&K)->(P&K)))) }
k110: check c110 for 4
assert c111 { (all x: A | some x.~(^r + ^(P->P))) implies (all x: K | some x.~(^(r & K->K) + ^((P&K)->(P&K)))) }
k111: check c111 for 4
assert c112 { ((P&K)->K) = (P->A) & K->K }
k112: check c112 for 4
assert c113 { ((r & K->K) - (((iden & K->K) - (r & K->K)) & (q & K->K))) in (r - (((iden & A->A) - r) & q)) }
k113: check c113 for 4
assert c114 { (^^((P->P) & (A->P)) in ((((iden & A->A) - q) - q) & (iden & A->A))) implies (^^(((P&K)->(P&K)) & (K->(P&K))) in ((((iden & K->K) - (q & K->K)) - (q & K->K)) & (iden & K->K))) }
k114: check c114 for 4
assert c115 { (no ^^((P->P) & (A->P)) & ((((iden & A->A) - q) - q) & (iden & A->A))) implies (no ^^(((P&K)->(P&K)) & (K->(P&K))) & ((((iden & K->K) - (q & K->K)) - (q & K->K)) & (iden & K->K))) }
k115: check c115 for 4
assert c116 { (all x: A | lone x.(^^((iden & A->A) . r) + (iden & A->A))) implies (all x: K | lone x.(^^((iden & K->K) . (r & K->K)) + (iden & K->K))) }
k116: check c116 for 4
assert c117 { ((^(iden & K->K) + (iden & K->K)) . ((((P&K)->K) - (q & K->K)) - (r & K->K))) = ((^(iden & A->A) + (iden & A->A)) . (((P->A) - q) - r)) & K->K }
k117: check c117 for 4
assert c118 { (((((A->P) + (P->P)) - ((iden & A->A) + (P->A))) - (P->A)) in ((P->P) . (^^(A->P) + (iden & A->A)))) implies (((((K->(P&K)) + ((P&K)->(P&K))) - ((iden & K->K) + ((P&K)->K))) - ((P&K)->K)) in (((P&K)->(P&K)) . (^^(K->(P&K)) + (iden & K->K)))) }
k118: check c118 for 4
assert c119 { (all x: A | some x.((P->P) . (^^(A->P) + (iden & A->A)))) implies (all x: K | some x.(((P&K)->(P&K)) . (^^(K->(P&K)) + (iden & K->K)))) }
k119: check c119 for 4
assert c120 { ~(((P&K)->(P&K)) & (iden & K->K)) = ~((P->P) & (iden & A->A)) & K->K }
k120: check c120 for 4
assert c121 { ((((r & K->K) + ((P&K)->K)) . ((K->(P&K)) - ((P&K)->(P&K)))) - (q & K->K)) in (((r + (P->A)) . ((A->P) - (P->P))) - q) }
k121: check c121 for 4
assert c122 { (((q + (P->A)) . ((^(P->P) + (iden & A->A)) . (q + (P->A)))) in (P->A)) implies ((((q & K->K) + ((P&K)->K)) . ((^((P&K)->(P&K)) + (iden & K->K)) . ((q & K->K) + ((P&K)->K)))) in ((P&K)->K)) }
k122: check c122 for 4
assert c123 { (no ((q + (P->A)) . ((^(P->P) + (iden & A->A)) . (q + (P->A)))) & (P->A)) implies (no (((q & K->K) + ((P&K)->K)) . ((^((P&K)->(P&K)) + (iden & K->K)) . ((q & K->K) + ((P&K)->K)))) & ((P&K)->K)) }
k123: check c123 for 4
assert c124 { (all x: A | lone x.^((A->P) . r)) implies (all x: K | lone x.^((K->(P&K)) . (r & K->K))) }
k124: check c124 for 4
assert c125 { ((((iden & K->K) - (q & K->K)) . ^((P&K)->(P&K))) + (((P&K)->K) & ((P&K)->K))) = ((((iden & A->A) - q) . ^(P->P)) + ((P->A) & (P->A))) & K->K }
k125: check c125 for 4
assert c126 { ((iden & A->A) in ((P->A) . (((iden & A->A) . q) + ((P->P) . (P->A))))) implies ((iden & K->K) in (((P&K)->K) . (((iden & K->K) . (q & K->K)) + (((P&K)->(P&K)) . ((P&K)->K))))) }
k126: check c126 for 4
assert c127 { (all x: A | some x.((P->A) . (((iden & A->A) . q) + ((P->P) . (P->A))))) implies (all x: K | some x.(((P&K)->K) . (((iden & K->K) . (q & K->K)) + (((P&K)->(P&K)) . ((P&K)->K))))) }
k127: check c127 for 4
assert c128 { (r & K->K) = r & K->K }
k128: check c128 for 4
assert c129 { ((((iden & K->K) . (r & K->K)) . ((P&K)->(P&K))) - ((iden & K->K) + (((P&K)->K) - ((P&K)->(P&K))))) in ((((iden & A->A) . r) . (P->P)) - ((iden & A->A) + ((P->A) - (P->P)))) }
k129: check c129 for 4
assert c130 { ((r & (((P->A) & r) & ((P->A) - (P->A)))) in q) implies (((r & K->K) & ((((P&K)->K) & (r & K->K)) & (((P&K)->K) - ((P&K)->K)))) in (q & K->K)) }
k130: check c130 for 4
assert c131 { (no (r & (((P->A) & r) & ((P->A) - (P->A)))) & q) implies (no ((r & K->K) & ((((P&K)->K) & (r & K->K)) & (((P&K)->K) - ((P&K)->K)))) & (q & K->K)) }
k131: check c131 for 4
assert c132 { (all x: A | lone x.(^(((A->P) . (iden & A->A)) . ((P->A) + (A->P))) + (iden & A->A))) implies (all x: K | lone x.(^(((K->(P&K)) . (iden & K->K)) . (((P&K)->K) + (K->(P&K)))) + (iden & K->K))) }
k132: check c132 for 4
assert c133 { ((^^(iden & K->K) + (iden & K->K)) . ~(((P&K)->(P&K)) . ((P&K)->K))) = ((^^(iden & A->A) + (iden & A->A)) . ~((P->P) . (P->A))) & K->K }
k133: check c133 for 4
assert c134 { ((iden & A->A) in (^~((P->A) & (P->A)) + (iden & A->A))) implies ((iden & K->K) in (^~(((P&K)->K) & ((P&K)->K)) + (iden & K->K))) }
k134: check c134 for 4
assert c135 { (all x: A | some x.(^~((P->A) & (P->A)) + (iden & A->A))) implies (all x: K | some x.(^~(((P&K)->K) & ((P&K)->K)) + (iden & K->K))) }
k135: check c135 for 4
assert c136 { ((((iden & K->K) & (K->(P&K))) + ((r & K->K) & (iden & K->K))) & ((P&K)->K)) = ((((iden & A->A) & (A->P)) + (r & (iden & A->A))) & (P->A)) & K->K }
k136: check c136 for 4
assert c137 { ^(^(((P&K)->K) & ((P&K)->(P&K))) + (iden & K->K)) in ^(^((P->A) & (P->P)) + (iden & A->A)) }
k137: check c137 for 4
assert c138 { ((((^(P->P) + (iden & A->A)) + (q + (A->P))) . ~(^(P->P) + (iden & A->A))) in ((P->A) - ((iden & A->A) & r))) implies ((((^((P&K)->(P&K)) + (iden & K->K)) + ((q & K->K) + (K->(P&K)))) . ~(^((P&K)->(P&K)) + (iden & K->K))) in (((P&K)->K) - ((iden & K->K) & (r & K->K)))) }
k138: check c138 for 4
assert c139 { (no (((^(P->P) + (iden & A->A)) + (q + (A->P))) . ~(^(P->P) + (iden & A->A))) & ((P->A) - ((iden & A->A) & r))) implies (no (((^((P&K)->(P&K)) + (iden & K->K)) + ((q & K->K) + (K->(P&K)))) . ~(^((P&K)->(P&K)) + (iden & K->K))) & (((P&K)->K) - ((iden & K->K) & (r & K->K)))) }
k139: check c139 for 4
assert c140 { (all x: A | lone x.((^((P->P) & (P->A)) + (iden & A->A)) . ((^r + (iden & A->A)) . ((A->P) - r)))) implies (all x: K | lone x.((^(((P&K)->(P&K)) & ((P&K)->K)) + (iden & K->K)) . ((^(r & K->K) + (iden & K->K)) . ((K->(P&K)) - (r & K->K))))) }
k140: check c140 for 4
assert c141 { ((((r & K->K) & (iden & K->K)) - ((P&K)->K)) . (((iden & K->K) . (q & K->K)) + (((P&K)->(P&K)) . (q & K->K)))) = (((r & (iden & A->A)) - (P->A)) . (((iden & A->A) . q) + ((P->P) . q))) & K->K }
k141: check c141 for 4
assert c142 { (((P->P) & (~(P->A) + ((A->P) + r))) in (((iden & A->A) + (P->P)) . ((P->P) + (r + (P->P))))) implies ((((P&K)->(P&K)) & (~((P&K)->K) + ((K->(P&K)) + (r & K->K)))) in (((iden & K->K) + ((P&K)->(P&K))) . (((P&K)->(P&K)) + ((r & K->K) + ((P&K)->(P&K)))))) }
k142: check c142 for 4
assert c143 { (all x: A | some x.(((iden & A->A) + (P->P)) . ((P->P) + (r + (P->P))))) implies (all x: K | some x.(((iden & K->K) + ((P&K)->(P&K))) . (((P&K)->(P&K)) + ((r & K->K) + ((P&K)->(P&K)))))) }
k143: check c143 for 4
assert c144 { (K->(P&K)) = (A->P) & K->K }
k144: check c144 for 4
assert c145 { (^(^(((P&K)->K) . (r & K->K)) + (iden & K->K)) + (iden & K->K)) in (^(^((P->A) . r) + (iden & A->A)) + (iden & A->A)) }
k145: check c145 for 4
assert c146 { (q in ((r & ((A->P) - q)) + (P->P))) implies ((q & K->K) in (((r & K->K) & ((K->(P&K)) - (q & K->K))) + ((P&K)->(P&K)))) }
k146: check c146 for 4
assert c147 { (no q & ((r & ((A->P) - q)) + (P->P))) implies (no (q & K->K) & (((r & K->K) & ((K->(P&K)) - (q & K->K))) + ((P&K)->(P&K)))) }
k147: check c147 for 4
assert c148 { (all x: A | lone x.((((P->A) - (A->P)) - (r - (P->A))) + (iden & A->A))) implies (all x: K | lone x.(((((P&K)->K) - (K->(P&K))) - ((r & K->K) - ((P&K)->K))) + (iden & K->K))) }
k148: check c148 for 4
assert c149 { (((^((P&K)->(P&K)) + (iden & K->K)) - ((P&K)->(P&K))) . ^(((P&K)->K) . (iden & K->K))) = (((^(P->P) + (iden & A->A)) - (P->P)) . ^((P->A) . (iden & A->A))) & K->K }
k149: check c149 for 4
assert c150 { (((r & (P->P)) + (P->A)) in ((iden & A->A) . q)) implies ((((r & K->K) & ((P&K)->(P&K))) + ((P&K)->K)) in ((iden & K->K) . (q & K->K))) }
k150: check c150 for 4
assert c151 { (all x: A | some x.((iden & A->A) . q)) implies (all x: K | some x.((iden & K->K) . (q & K->K))) }
k151: check c151 for 4
assert c152 { ((P&K)->K) = (P->A) & K->K }
k152: check c152 for 4
assert c153 { ^(((q & K->K) . (r & K->K)) . (((P&K)->K) + ((P&K)->K))) in ^((q . r) . ((P->A) + (P->A))) }
k153: check c153 for 4
assert c154 { ((((iden & A->A) + ((P->P) . (iden & A->A))) . (^((A->P) . (iden & A->A)) + (iden & A->A))) in ((((iden & A->A) + (P->A)) + (P->A)) & (P->A))) implies ((((iden & K->K) + (((P&K)->(P&K)) . (iden & K->K))) . (^((K->(P&K)) . (iden & K->K)) + (iden & K->K))) in ((((iden & K->K) + ((P&K)->K)) + ((P&K)->K)) & ((P&K)->K))) }
k154: check c154 for 4
assert c155 { (no (((iden & A->A) + ((P->P) . (iden & A->A))) . (^((A->P) . (iden & A->A)) + (iden & A->A))) & ((((iden & A->A) + (P->A)) + (P->A)) & (P->A))) implies (no (((iden & K->K) + (((P&K)->(P&K)) . (iden & K->K))) . (^((K->(P&K)) . (iden & K->K)) + (iden & K->K))) & ((((iden & K->K) + ((P&K)->K)) + ((P&K)->K)) & ((P&K)->K))) }
k155: check c155 for 4
assert c156 { (all x: A | lone x.^(^(A->P) . (^(A->P) + (iden & A->A)))) implies (all x: K | lone x.^(^(K->(P&K)) . (^(K->(P&K)) + (iden & K->K)))) }
k156: check c156 for 4
assert c157 { (~((K->(P&K)) + (q & K->K)) . (((iden & K->K) - (q & K->K)) + (((P&K)->(P&K)) & (iden & K->K)))) = (~((A->P) + q) . (((iden & A->A) - q) + ((P->P) & (iden & A->A)))) & K->K }
k157: check c157 for 4
assert c158 { ((((P->A) + ((A->P) - r)) - ((P->P) - (P->P))) in (^((P->A) . (iden & A->A)) . (P->A))) implies (((((P&K)->K) + ((K->(P&K)) - (r & K->K))) - (((P&K)->(P&K)) - ((P&K)->(P&K)))) in (^(((P&K)->K) . (iden & K->K)) . ((P&K)->K))) }
k158: check c158 for 4
assert c159 { (all x: A | some x.(^((P->A) . (iden & A->A)) . (P->A))) implies (all x: K | some x.(^(((P&K)->K) . (iden & K->K)) . ((P&K)->K))) }
k159: check c159 for 4
assert c160 { ((P&K)->(P&K)) = (P->P) & K->K }
k160: check c160 for 4
assert c161 { ~((P&K)->K) in ~(P->A) }
k161: check c161 for 4
assert c162 { ((iden & A->A) in (~(iden & A->A) & (iden & A->A))) implies ((iden & K->K) in (~(iden & K->K) & (iden & K->K))) }
k162: check c162 for 4
assert c163 { (no (iden & A->A) & (~(iden & A->A) & (iden & A->A))) implies (no (iden & K->K) & (~(iden & K->K) & (iden & K->K))) }
k163: check c163 for 4
assert c164 { (all x: A | lone x.(~~(P->A) . (P->P))) implies (all x: K | lone x.(~~((P&K)->K) . ((P&K)->(P&K)))) }
k164: check c164 for 4
assert c165 { (~(^(q & K->K) + (iden & K->K)) & (((P&K)->(P&K)) + ((P&K)->(P&K)))) = (~(^q + (iden & A->A)) & ((P->P) + (P->P))) & K->K }
k165: check c165 for 4
assert c166 { ((A->P) in ^(~(iden & A->A) . (q + (P->A)))) implies ((K->(P&K)) in ^(~(iden & K->K) . ((q & K->K) + ((P&K)->K)))) }
k166: check c166 for 4
assert c167 { (all x: A | some x.^(~(iden & A->A) . (q + (P->A)))) implies (all x: K | some x.^(~(iden & K->K) . ((q & K->K) + ((P&K)->K)))) }
k167: check c167 for 4
assert c168 { ((P&K)->K) = (P->A) & K->K }
k168: check c168 for 4
assert c169 { (r & K->K) in r }
k169: check c169 for 4
assert c170 { (((((P->P) + r) + (^(P->A) + (iden & A->A))) . q) in r) implies ((((((P&K)->(P&K)) + (r & K->K)) + (^((P&K)->K) + (iden & K->K))) . (q & K->K)) in (r & K->K)) }
k170: check c170 for 4
assert c171 { (no ((((P->P) + r) + (^(P->A) + (iden & A->A))) . q) & r) implies (no (((((P&K)->(P&K)) + (r & K->K)) + (^((P&K)->K) + (iden & K->K))) . (q & K->K)) & (r & K->K)) }
k171: check c171 for 4
assert c172 { (all x: A | lone x.((^(iden & A->A) . (^(P->A) + (iden & A->A))) . (^(P->P) . ((A->P) . (P->A))))) implies (all x: K | lone x.((^(iden & K->K) . (^((P&K)->K) + (iden & K->K))) . (^((P&K)->(P&K)) . ((K->(P&K)) . ((P&K)->K))))) }
k172: check c172 for 4
assert c173 { (^(((iden & K->K) - (r & K->K)) . ((iden & K->K) . (q & K->K))) + (iden & K->K)) = (^(((iden & A->A) - r) . ((iden & A->A) . q)) + (iden & A->A)) & K->K }
k173: check c173 for 4
assert c174 { (((~(A->P) - (P->P)) & ((r + (iden & A->A)) - ((P->P) & (iden & A->A)))) in ~~((iden & A->A) . (P->A))) implies (((~(K->(P&K)) - ((P&K)->(P&K))) & (((r & K->K) + (iden & K->K)) - (((P&K)->(P&K)) & (iden & K->K)))) in ~~((iden & K->K) . ((P&K)->K))) }
k174: check c174 for 4
assert c175 { (all x: A | some x.~~((iden & A->A) . (P->A))) implies (all x: K | some x.~~((iden & K->K) . ((P&K)->K))) }
k175: check c175 for 4
assert c176 { (((q & K->K) - ((P&K)->(P&K))) + ~(((P&K)->(P&K)) - (K->(P&K)))) = ((q - (P->P)) + ~((P->P) - (A->P))) & K->K }
k176: check c176 for 4
assert c177 { ^((K->(P&K)) - ((q & K->K) + (r & K->K))) in ^((A->P) - (q + r)) }
k177: check c177 for 4
assert c178 { (^(((P->A) . (P->A)) . q) in ((A->P) - (A->P))) implies (^((((P&K)->K) . ((P&K)->K)) . (q & K->K)) in ((K->(P&K)) - (K->(P&K)))) }
k178: check c178 for 4
assert c179 { (no ^(((P->A) . (P->A)) . q) & ((A->P) - (A->P))) implies (no ^((((P&K)->K) . ((P&K)->K)) . (q & K->K)) & ((K->(P&K)) - (K->(P&K)))) }
k179: check c179 for 4
assert c180 { (all x: A | lone x.^(^(P->A) . (r & q))) implies (all x: K | lone x.^(^((P&K)->K) . ((r & K->K) & (q & K->K)))) }
k180: check c180 for 4
assert c181 { (^((K->(P&K)) . (r & K->K)) . (((iden & K->K) . ((P&K)->K)) . ~(q & K->K))) = (^((A->P) . r) . (((iden & A->A) . (P->A)) . ~q)) & K->K }
k181: check c181 for 4
assert c182 { ((P->A) in ^^((iden & A->A) - q)) implies (((P&K)->K) in ^^((iden & K->K) - (q & K->K))) }
k182: check c182 for 4
assert c183 { (all x: A | some x.^^((iden & A->A) - q)) implies (all x: K | some x.^^((iden & K->K) - (q & K->K))) }
k183: check c183 for 4
assert c184 { ((iden & K->K) - ((P&K)->K)) = ((iden & A->A) - (P->A)) & K->K }
k184: check c184 for 4
assert c185 { (K->(P&K)) in (A->P) }
k185: check c185 for 4
assert c186 { (((q + (r & (P->A))) + ~((iden & A->A) + (P->A))) in ((iden & A->A) + (~(A->P) + (q & (A->P))))) implies ((((q & K->K) + ((r & K->K) & ((P&K)->K))) + ~((iden & K->K) + ((P&K)->K))) in ((iden & K->K) + (~(K->(P&K)) + ((q & K->K) & (K->(P&K)))))) }
k186: check c186 for 4
assert c187 { (no ((q + (r & (P->A))) + ~((iden & A->A) + (P->A))) & ((iden & A->A) + (~(A->P) + (q & (A->P))))) implies (no (((q & K->K) + ((r & K->K) & ((P&K)->K))) + ~((iden & K->K) + ((P&K)->K))) & ((iden & K->K) + (~(K->(P&K)) + ((q & K->K) & (K->(P&K)))))) }
k187: check c187 for 4
assert c188 { (all x: A | lone x.r) implies (all x: K | lone x.(r & K->K)) }
k188: check c188 for 4
assert c189 { ^(((P&K)->(P&K)) + ^(iden & K->K)) = ^((P->P) + ^(iden & A->A)) & K->K }
k189: check c189 for 4
assert c190 { (q in (((q . (P->P)) . (P->P)) - ((P->A) & (A->P)))) implies ((q & K->K) in ((((q & K->K) . ((P&K)->(P&K))) . ((P&K)->(P&K))) - (((P&K)->K) & (K->(P&K))))) }
k190: check c190 for 4
assert c191 { (all x: A | some x.(((q . (P->P)) . (P->P)) - ((P->A) & (A->P)))) implies (all x: K | some x.((((q & K->K) . ((P&K)->(P&K))) . ((P&K)->(P&K))) - (((P&K)->K) & (K->(P&K))))) }
k191: check c191 for 4
assert c192 { ~((iden & K->K) & ((r & K->K) - ((P&K)->K))) = ~((iden & A->A) & (r - (P->A))) & K->K }
k192: check c192 for 4
assert c193 { ((^~(r & K->K) + (iden & K->K)) . ((((P&K)->K) + (iden & K->K)) . (((P&K)->(P&K)) + (r & K->K)))) in ((^~r + (iden & A->A)) . (((P->A) + (iden & A->A)) . ((P->P) + r))) }
k193: check c193 for 4
assert c194 { ((((^q + (iden & A->A)) . q) + ((r - (P->A)) & ((P->A) & (P->A)))) in ((((A->P) + r) + q) + ((A->P) & ((A->P) & (P->P))))) implies ((((^(q & K->K) + (iden & K->K)) . (q & K->K)) + (((r & K->K) - ((P&K)->K)) & (((P&K)->K) & ((P&K)->K)))) in ((((K->(P&K)) + (r & K->K)) + (q & K->K)) + ((K->(P&K)) & ((K->(P&K)) & ((P&K)->(P&K)))))) }
k194: check c194 for 4
assert c195 { (no (((^q + (iden & A->A)) . q) + ((r - (P->A)) & ((P->A) & (P->A)))) & ((((A->P) + r) + q) + ((A->P) & ((A->P) & (P->P))))) implies (no (((^(q & K->K) + (iden & K->K)) . (q & K->K)) + (((r & K->K) - ((P&K)->K)) & (((P&K)->K) & ((P&K)->K)))) & ((((K->(P&K)) + (r & K->K)) + (q & K->K)) + ((K->(P&K)) & ((K->(P&K)) & ((P&K)->(P&K)))))) }
k195: check c195 for 4
assert c196 { (all x: A | lone x.((r & ((P->P) & (P->A))) + ^((P->A) . (A->P)))) implies (all x: K | lone x.(((r & K->K) & (((P&K)->(P&K)) & ((P&K)->K))) + ^(((P&K)->K) . (K->(P&K))))) }
k196: check c196 for 4
assert c197 { ((((r & K->K) . (q & K->K)) . ((K->(P&K)) & ((P&K)->K))) - ((P&K)->(P&K))) = (((r . q) . ((A->P) & (P->A))) - (P->P)) & K->K }
k197: check c197 for 4
assert c198 { ((((r - r) & (P->P)) - ((A->P) & (P->A))) in ((q - ((P->P) - q)) & ^((P->P) - (iden & A->A)))) implies (((((r & K->K) - (r & K->K)) & ((P&K)->(P&K))) - ((K->(P&K)) & ((P&K)->K))) in (((q & K->K) - (((P&K)->(P&K)) - (q & K->K))) & ^(((P&K)->(P&K)) - (iden & K->K)))) }
k198: check c198 for 4
assert c199 { (all x: A | some x.((q - ((P->P) - q)) & ^((P->P) - (iden & A->A)))) implies (all x: K | some x.(((q & K->K) - (((P&K)->(P&K)) - (q & K->K))) & ^(((P&K)->(P&K)) - (iden & K->K)))) }
k199: check c199 for 4
assert c200 { (r & K->K) = r & K->K }
k200: check c200 for 4
assert c201 { ((^(K->(P&K)) . ((iden & K->K) & (iden & K->K))) . ((((P&K)->(P&K)) + ((P&K)->K)) - ((iden & K->K) + (iden & K->K)))) in ((^(A->P) . ((iden & A->A) & (iden & A->A))) . (((P->P) + (P->A)) - ((iden & A->A) + (iden & A->A)))) }
k201: check c201 for 4
assert c202 { (^^(r . (iden & A->A)) in r) implies (^^((r & K->K) . (iden & K->K)) in (r & K->K)) }
k202: check c202 for 4
assert c203 { (no ^^(r . (iden & A->A)) & r) implies (no ^^((r & K->K) . (iden & K->K)) & (r & K->K)) }
k203: check c203 for 4
assert c204 { (all x: A | lone x.((P->P) + q)) implies (all x: K | lone x.(((P&K)->(P&K)) + (q & K->K))) }
k204: check c204 for 4
assert c205 { ~(^((r & K->K) & (r & K->K)) + (iden & K->K)) = ~(^(r & r) + (iden & A->A)) & K->K }
k205: check c205 for 4
assert c206 { ((iden & A->A) in ^(((P->A) . (iden & A->A)) . ((A->P) . (P->P)))) implies ((iden & K->K) in ^((((P&K)->K) . (iden & K->K)) . ((K->(P&K)) . ((P&K)->(P&K))))) }
k206: check c206 for 4
assert c207 { (all x: A | some x.^(((P->A) . (iden & A->A)) . ((A->P) . (P->P)))) implies (all x: K | some x.^((((P&K)->K) . (iden & K->K)) . ((K->(P&K)) . ((P&K)->(P&K))))) }
k207: check c207 for 4
assert c208 { (q & K->K) = q & K->K }
k208: check c208 for 4
assert c209 { ~~((r & K->K) - (K->(P&K))) in ~~(r - (A->P)) }
k209: check c209 for 4
assert c210 { (~^((A->P) - r) in (P->P)) implies (~^((K->(P&K)) - (r & K->K)) in ((P&K)->(P&K))) }
k210: check c210 for 4
assert c211 { (no ~^((A->P) - r) & (P->P)) implies (no ~^((K->(P&K)) - (r & K->K)) & ((P&K)->(P&K))) }
k211: check c211 for 4
assert c212 { (all x: A | lone x.(~q - (((iden & A->A) + r) & q))) implies (all x: K | lone x.(~(q & K->K) - (((iden & K->K) + (r & K->K)) & (q & K->K)))) }
k212: check c212 for 4
assert c213 { ~(((r & K->K) . (r & K->K)) & ^(iden & K->K)) = ~((r . r) & ^(iden & A->A)) & K->K }
k213: check c213 for 4
assert c214 { (((A->P) & (((P->P) + (P->P)) + (q + q))) in ((^(q - (P->A)) + (iden & A->A)) . ~(iden & A->A))) implies (((K->(P&K)) & ((((P&K)->(P&K)) + ((P&K)->(P&K))) + ((q & K->K) + (q & K->K)))) in ((^((q & K->K) - ((P&K)->K)) + (iden & K->K)) . ~(iden & K->K))) }
k214: check c214 for 4
assert c215 { (all x: A | some x.((^(q - (P->A)) + (iden & A->A)) . ~(iden & A->A))) implies (all x: K | some x.((^((q & K->K) - ((P&K)->K)) + (iden & K->K)) . ~(iden & K->K))) }
k215: check c215 for 4
assert c216 { ((K->(P&K)) + (q & K->K)) = ((A->P) + q) & K->K }
k216: check c216 for 4
assert c217 { ((iden & K->K) + (r & K->K)) in ((iden & A->A) + r) }
k217: check c217 for 4
assert c218 { (~(((P->P) - q) . ((iden & A->A) . r)) in r) implies (~((((P&K)->(P&K)) - (q & K->K)) . ((iden & K->K) . (r & K->K))) in (r & K->K)) }
k218: check c218 for 4
assert c219 { (no ~(((P->P) - q) . ((iden & A->A) . r)) & r) implies (no ~((((P&K)->(P&K)) - (q & K->K)) . ((iden & K->K) . (r & K->K))) & (r & K->K)) }
k219: check c219 for 4
assert c220 { (all x: A | lone x.(~q . ((P->P) + q))) implies (all x: K | lone x.(~(q & K->K) . (((P&K)->(P&K)) + (q & K->K)))) }
k220: check c220 for 4
assert c221 { ~((^(iden & K->K) + (iden & K->K)) - ((K->(P&K)) + (K->(P&K)))) = ~((^(iden & A->A) + (iden & A->A)) - ((A->P) + (A->P))) & K->K }
k221: check c221 for 4
assert c222 { ((r + (iden & A->A)) in ~((P->A) . ~(P->A))) implies (((r & K->K) + (iden & K->K)) in ~(((P&K)->K) . ~((P&K)->K))) }
k222: check c222 for 4
assert c223 { (all x: A | some x.~((P->A) . ~(P->A))) implies (all x: K | some x.~(((P&K)->K) . ~((P&K)->K))) }
k223: check c223 for 4
assert c224 { (~((P&K)->K) - ((((P&K)->K) + ((P&K)->(P&K))) - ((P&K)->(P&K)))) = (~(P->A) - (((P->A) + (P->P)) - (P->P))) & K->K }
k224: check c224 for 4
assert c225 { ~((((P&K)->(P&K)) & ((P&K)->(P&K))) . (((P&K)->K) + ((P&K)->K))) in ~(((P->P) & (P->P)) . ((P->A) + (P->A))) }
k225: check c225 for 4
assert c226 { ((~((iden & A->A) . (P->P)) . (((P->A) - (P->P)) + ((P->P) . (iden & A->A)))) in ~(r + ((P->A) & (iden & A->A)))) implies ((~((iden & K->K) . ((P&K)->(P&K))) . ((((P&K)->K) - ((P&K)->(P&K))) + (((P&K)->(P&K)) . (iden & K->K)))) in ~((r & K->K) + (((P&K)->K) & (iden & K->K)))) }
k226: check c226 for 4
assert c227 { (no (~((iden & A->A) . (P->P)) . (((P->A) - (P->P)) + ((P->P) . (iden & A->A)))) & ~(r + ((P->A) & (iden & A->A)))) implies (no (~((iden & K->K) . ((P&K)->(P&K))) . ((((P&K)->K) - ((P&K)->(P&K))) + (((P&K)->(P&K)) . (iden & K->K)))) & ~((r & K->K) + (((P&K)->K) & (iden & K->K)))) }
k227: check c227 for 4
assert c228 { (all x: A | lone x.^(iden & A->A)) implies (all x: K | lone x.^(iden & K->K)) }
k228: check c228 for 4
assert c229 { ((^~(r & K->K) + (iden & K->K)) . (((r & K->K) + (iden & K->K)) . ^(r & K->K))) = ((^~r + (iden & A->A)) . ((r + (iden & A->A)) . ^r)) & K->K }
k229: check c229 for 4
assert c230 { ((~~r & ~(P->P)) in ((((P->P) . (iden & A->A)) . (q & (iden & A->A))) . (((P->A) . r) . ~(iden & A->A)))) implies ((~~(r & K->K) & ~((P&K)->(P&K))) in (((((P&K)->(P&K)) . (iden & K->K)) . ((q & K->K) & (iden & K->K))) . ((((P&K)->K) . (r & K->K)) . ~(iden & K->K)))) }
k230: check c230 for 4
assert c231 { (all x: A | some x.((((P->P) . (iden & A->A)) . (q & (iden & A->A))) . (((P->A) . r) . ~(iden & A->A)))) implies (all x: K | some x.(((((P&K)->(P&K)) . (iden & K->K)) . ((q & K->K) & (iden & K->K))) . ((((P&K)->K) . (r & K->K)) . ~(iden & K->K)))) }
k231: check c231 for 4
assert c232 { ~((q & K->K) - (((P&K)->(P&K)) & (K->(P&K)))) = ~(q - ((P->P) & (A->P))) & K->K }
k232: check c232 for 4
assert c233 { (^((^((P&K)->K) + (iden & K->K)) + (((P&K)->K) & ((P&K)->K))) + (iden & K->K)) in (^((^(P->A) + (iden & A->A)) + ((P->A) & (P->A))) + (iden & A->A)) }
k233: check c233 for 4
assert c234 { ((((q + r) - ((P->P) & (iden & A->A))) + (((P->P) & r) & ~(A->P))) in (~((P->P) - (P->A)) & r)) implies (((((q & K->K) + (r & K->K)) - (((P&K)->(P&K)) & (iden & K->K))) + ((((P&K)->(P&K)) & (r & K->K)) & ~(K->(P&K)))) in (~(((P&K)->(P&K)) - ((P&K)->K)) & (r & K->K))) }
k234: check c234 for 4
assert c235 { (no (((q + r) - ((P->P) & (iden & A->A))) + (((P->P) & r) & ~(A->P))) & (~((P->P) - (P->A)) & r)) implies (no ((((q & K->K) + (r & K->K)) - (((P&K)->(P&K)) & (iden & K->K))) + ((((P&K)->(P&K)) & (r & K->K)) & ~(K->(P&K)))) & (~(((P&K)->(P&K)) - ((P&K)->K)) & (r & K->K))) }
k235: check c235 for 4
assert c236 { (all x: A | lone x.(^(q . (P->A)) - r)) implies (all x: K | lone x.(^((q & K->K) . ((P&K)->K)) - (r & K->K))) }
k236: check c236 for 4
assert c237 { (~((K->(P&K)) . (q & K->K)) . ((((P&K)->K) - (iden & K->K)) & ^((P&K)->(P&K)))) = (~((A->P) . q) . (((P->A) - (iden & A->A)) & ^(P->P))) & K->K }
k237: check c237 for 4
assert c238 { (((iden & A->A) & r) in ^(q . ((A->P) + (A->P)))) implies (((iden & K->K) & (r & K->K)) in ^((q & K->K) . ((K->(P&K)) + (K->(P&K))))) }
k238: check c238 for 4
assert c239 { (all x: A | some x.^(q . ((A->P) + (A->P)))) implies (all x: K | some x.^((q & K->K) . ((K->(P&K)) + (K->(P&K))))) }
k239: check c239 for 4
assert c240 { ((r & K->K) + ~((P&K)->(P&K))) = (r + ~(P->P)) & K->K }
k240: check c240 for 4
assert c241 { (((P&K)->(P&K)) - ((((P&K)->K) & (iden & K->K)) + (iden & K->K))) in ((P->P) - (((P->A) & (iden & A->A)) + (iden & A->A))) }
k241: check c241 for 4
assert c242 { ((r - (r & ((P->A) + (P->A)))) in ((q & ((A->P) - (iden & A->A))) & (P->P))) implies (((r & K->K) - ((r & K->K) & (((P&K)->K) + ((P&K)->K)))) in (((q & K->K) & ((K->(P&K)) - (iden & K->K))) & ((P&K)->(P&K)))) }
k242: check c242 for 4
assert c243 { (no (r - (r & ((P->A) + (P->A)))) & ((q & ((A->P) - (iden & A->A))) & (P->P))) implies (no ((r & K->K) - ((r & K->K) & (((P&K)->K) + ((P&K)->K)))) & (((q & K->K) & ((K->(P&K)) - (iden & K->K))) & ((P&K)->(P&K)))) }
k243: check c243 for 4
assert c244 { (all x: A | lone x.(((q + r) & ((P->P) & q)) - ((A->P) + (P->P)))) implies (all x: K | lone x.((((q & K->K) + (r & K->K)) & (((P&K)->(P&K)) & (q & K->K))) - ((K->(P&K)) + ((P&K)->(P&K))))) }
k244: check c244 for 4
assert c245 { (^(((iden & K->K) & (K->(P&K))) & ~((P&K)->K)) + (iden & K->K)) = (^(((iden & A->A) & (A->P)) & ~(P->A)) + (iden & A->A)) & K->K }
k245: check c245 for 4
assert c246 { ((~(iden & A->A) + (P->A)) in (((P->A) . ((P->A) . q)) . (((P->P) . (P->P)) & (q . (A->P))))) implies ((~(iden & K->K) + ((P&K)->K)) in ((((P&K)->K) . (((P&K)->K) . (q & K->K))) . ((((P&K)->(P&K)) . ((P&K)->(P&K))) & ((q & K->K) . (K->(P&K)))))) }
k246: check c246 for 4
assert c247 { (all x: A | some x.(((P->A) . ((P->A) . q)) . (((P->P) . (P->P)) & (q . (A->P))))) implies (all x: K | some x.((((P&K)->K) . (((P&K)->K) . (q & K->K))) . ((((P&K)->(P&K)) . ((P&K)->(P&K))) & ((q & K->K) . (K->(P&K)))))) }
k247: check c247 for 4
assert c248 { (iden & K->K) = (iden & A->A) & K->K }
k248: check c248 for 4
assert c249 { ^(((P&K)->K) - (iden & K->K)) in ^((P->A) - (iden & A->A)) }
k249: check c249 for 4
assert c250 { (((((iden & A->A) . (P->A)) . (r . r)) & (iden & A->A)) in (P->P)) implies (((((iden & K->K) . ((P&K)->K)) . ((r & K->K) . (r & K->K))) & (iden & K->K)) in ((P&K)->(P&K))) }
k250: check c250 for 4
assert c251 { (no ((((iden & A->A) . (P->A)) . (r . r)) & (iden & A->A)) & (P->P)) implies (no ((((iden & K->K) . ((P&K)->K)) . ((r & K->K) . (r & K->K))) & (iden & K->K)) & ((P&K)->(P&K))) }
k251: check c251 for 4
assert c252 { (all x: A | lone x.(((r . (P->A)) . (A->P)) & r)) implies (all x: K | lone x.((((r & K->K) . ((P&K)->K)) . (K->(P&K))) & (r & K->K))) }
k252: check c252 for 4
assert c253 { ((^(r & K->K) + (iden & K->K)) - ((((P&K)->(P&K)) & (q & K->K)) + (((P&K)->(P&K)) & (q & K->K)))) = ((^r + (iden & A->A)) - (((P->P) & q) + ((P->P) & q))) & K->K }
k253: check c253 for 4
assert c254 { (~((P->P) & ((P->P) & q)) in ((~(P->P) + ^q) & ^((P->A) . q))) implies (~(((P&K)->(P&K)) & (((P&K)->(P&K)) & (q & K->K))) in ((~((P&K)->(P&K)) + ^(q & K->K)) & ^(((P&K)->K) . (q & K->K)))) }
k254: check c254 for 4
assert c255 { (all x: A | some x.((~(P->P) + ^q) & ^((P->A) . q))) implies (all x: K | some x.((~((P&K)->(P&K)) + ^(q & K->K)) & ^(((P&K)->K) . (q & K->K)))) }
k255: check c255 for 4
assert c256 { (((P&K)->K) + ((iden & K->K) & ((iden & K->K) & (K->(P&K))))) = ((P->A) + ((iden & A->A) & ((iden & A->A) & (A->P)))) & K->K }
k256: check c256 for 4
assert c257 { (K->(P&K)) in (A->P) }
k257: check c257 for 4
assert c258 { ((~^r . ((r - (iden & A->A)) . (^q + (iden & A->A)))) in ((P->P) + (P->P))) implies ((~^(r & K->K) . (((r & K->K) - (iden & K->K)) . (^(q & K->K) + (iden & K->K)))) in (((P&K)->(P&K)) + ((P&K)->(P&K)))) }
k258: check c258 for 4
assert c259 { (no (~^r . ((r - (iden & A->A)) . (^q + (iden & A->A)))) & ((P->P) + (P->P))) implies (no (~^(r & K->K) . (((r & K->K) - (iden & K->K)) . (^(q & K->K) + (iden & K->K)))) & (((P&K)->(P&K)) + ((P&K)->(P&K)))) }
k259: check c259 for 4
assert c260 { (all x: A | lone x.((P->A) . ^((P->A) . (A->P)))) implies (all x: K | lone x.(((P&K)->K) . ^(((P&K)->K) . (K->(P&K))))) }
k260: check c260 for 4
assert c261 { (((^(K->(P&K)) + (iden & K->K)) + (((P&K)->(P&K)) - (K->(P&K)))) - (~(q & K->K) + ((P&K)->(P&K)))) = (((^(A->P) + (iden & A->A)) + ((P->P) - (A->P))) - (~q + (P->P))) & K->K }
k261: check c261 for 4
assert c262 { ((((P->P) + (r + r)) + q) in (((q & (A->P)) - ((iden & A->A) & r)) . (^q . (P->P)))) implies (((((P&K)->(P&K)) + ((r & K->K) + (r & K->K))) + (q & K->K)) in ((((q & K->K) & (K->(P&K))) - ((iden & K->K) & (r & K->K))) . (^(q & K->K) . ((P&K)->(P&K))))) }
k262: check c262 for 4
assert c263 { (all x: A | some x.(((q & (A->P)) - ((iden & A->A) & r)) . (^q . (P->P)))) implies (all x: K | some x.((((q & K->K) & (K->(P&K))) - ((iden & K->K) & (r & K->K))) . (^(q & K->K) . ((P&K)->(P&K))))) }
k263: check c263 for 4
assert c264 { (((((P&K)->K) - (K->(P&K))) & ((q & K->K) + (iden & K->K))) - ~(((P&K)->K) & ((P&K)->(P&K)))) = ((((P->A) - (A->P)) & (q + (iden & A->A))) - ~((P->A) & (P->P))) & K->K }
k264: check c264 for 4
assert c265 { ~(^(q & K->K) - (((P&K)->(P&K)) & (K->(P&K)))) in ~(^q - ((P->P) & (A->P))) }
k265: check c265 for 4
assert c266 { (^~(iden & A->A) in q) implies (^~(iden & K->K) in (q & K->K)) }
k266: check c266 for 4
assert c267 { (no ^~(iden & A->A) & q) implies (no ^~(iden & K->K) & (q & K->K)) }
k267: check c267 for 4
assert c268 { (all x: A | lone x.(iden & A->A)) implies (all x: K | lone x.(iden & K->K)) }
k268: check c268 for 4
assert c269 { (((^(iden & K->K) + (iden & K->K)) - (iden & K->K)) + (iden & K->K)) = (((^(iden & A->A) + (iden & A->A)) - (iden & A->A)) + (iden & A->A)) & K->K }
k269: check c269 for 4
assert c270 { (((iden & A->A) & ~(P->P)) in ((P->P) . (P->P))) implies (((iden & K->K) & ~((P&K)->(P&K))) in (((P&K)->(P&K)) . ((P&K)->(P&K)))) }
k270: check c270 for 4
assert c271 { (all x: A | some x.((P->P) . (P->P))) implies (all x: K | some x.(((P&K)->(P&K)) . ((P&K)->(P&K)))) }
k271: check c271 for 4
assert c272 { ~((iden & K->K) & (((P&K)->K) & ((P&K)->(P&K)))) = ~((iden & A->A) & ((P->A) & (P->P))) & K->K }
k272: check c272 for 4
assert c273 { (((K->(P&K)) + (r & K->K)) . ~((P&K)->(P&K))) in (((A->P) + r) . ~(P->P)) }
k273: check c273 for 4
assert c274 { ((~(^r + (iden & A->A)) . ((q + (A->P)) . ((P->A) - (P->A)))) in (((r - r) & q) & (((iden & A->A) - r) & ((P->P) & r)))) implies ((~(^(r & K->K) + (iden & K->K)) . (((q & K->K) + (K->(P&K))) . (((P&K)->K) - ((P&K)->K)))) in ((((r & K->K) - (r & K->K)) & (q & K->K)) & (((iden & K->K) - (r & K->K)) & (((P&K)->(P&K)) & (r & K->K))))) }
k274: check c274 for 4
assert c275 { (no (~(^r + (iden & A->A)) . ((q + (A->P)) . ((P->A) - (P->A)))) & (((r - r) & q) & (((iden & A->A) - r) & ((P->P) & r)))) implies (no (~(^(r & K->K) + (iden & K->K)) . (((q & K->K) + (K->(P&K))) . (((P&K)->K) - ((P&K)->K)))) & ((((r & K->K) - (r & K->K)) & (q & K->K)) & (((iden & K->K) - (r & K->K)) & (((P&K)->(P&K)) & (r & K->K))))) }
k275: check c275 for 4
assert c276 { (all x: A | lone x.^(P->A)) implies (all x: K | lone x.^((P&K)->K)) }
k276: check c276 for 4
assert c277 { ^((((P&K)->K) - (K->(P&K))) - (r & K->K)) = ^(((P->A) - (A->P)) - r) & K->K }
k277: check c277 for 4
assert c278 { (r in (((P->P) & ~(A->P)) . ((q . (P->P)) & ((P->P) - (P->P))))) implies ((r & K->K) in ((((P&K)->(P&K)) & ~(K->(P&K))) . (((q & K->K) . ((P&K)->(P&K))) & (((P&K)->(P&K)) - ((P&K)->(P&K)))))) }
k278: check c278 for 4
assert c279 { (all x: A | some x.(((P->P) & ~(A->P)) . ((q . (P->P)) & ((P->P) - (P->P))))) implies (all x: K | some x.((((P&K)->(P&K)) & ~(K->(P&K))) . (((q & K->K) . ((P&K)->(P&K))) & (((P&K)->(P&K)) - ((P&K)->(P&K)))))) }
k279: check c279 for 4
assert c280 { (~((P&K)->K) & (((P&K)->(P&K)) - (r & K->K))) = (~(P->A) & ((P->P) - r)) & K->K }
k280: check c280 for 4
assert c281 { ((((K->(P&K)) . (q & K->K)) - ((K->(P&K)) - ((P&K)->K))) + ((((P&K)->K) - ((P&K)->(P&K))) . ~((P&K)->(P&K)))) in ((((A->P) . q) - ((A->P) - (P->A))) + (((P->A) - (P->P)) . ~(P->P))) }
k281: check c281 for 4
assert c282 { (((~(iden & A->A) & ^(P->A)) . ^(r . (P->A))) in ~((iden & A->A) & ~q)) implies (((~(iden & K->K) & ^((P&K)->K)) . ^((r & K->K) . ((P&K)->K))) in ~((iden & K->K) & ~(q & K->K))) }
k282: check c282 for 4
assert c283 { (no ((~(iden & A->A) & ^(P->A)) . ^(r . (P->A))) & ~((iden & A->A) & ~q)) implies (no ((~(iden & K->K) & ^((P&K)->K)) . ^((r & K->K) . ((P&K)->K))) & ~((iden & K->K) & ~(q & K->K))) }
k283: check c283 for 4
assert c284 { (all x: A | lone x.((((P->A) - (iden & A->A)) & (q + q)) + ((q & q) + ((iden & A->A) + r)))) implies (all x: K | lone x.(((((P&K)->K) - (iden & K->K)) & ((q & K->K) + (q & K->K))) + (((q & K->K) & (q & K->K)) + ((iden & K->K) + (r & K->K))))) }
k284: check c284 for 4
assert c285 { (((((P&K)->(P&K)) - (iden & K->K)) & ((P&K)->K)) . ^^((P&K)->(P&K))) = ((((P->P) - (iden & A->A)) & (P->A)) . ^^(P->P)) & K->K }
k285: check c285 for 4
assert c286 { ((r - (P->A)) in (((^(P->A) + (iden & A->A)) + (q & q)) . (((iden & A->A) . (A->P)) . ((iden & A->A) . (P->A))))) implies (((r & K->K) - ((P&K)->K)) in (((^((P&K)->K) + (iden & K->K)) + ((q & K->K) & (q & K->K))) . (((iden & K->K) . (K->(P&K))) . ((iden & K->K) . ((P&K)->K))))) }
k286: check c286 for 4
assert c287 { (all x: A | some x.(((^(P->A) + (iden & A->A)) + (q & q)) . (((iden & A->A) . (A->P)) . ((iden & A->A) . (P->A))))) implies (all x: K | some x.(((^((P&K)->K) + (iden & K->K)) + ((q & K->K) & (q & K->K))) . (((iden & K->K) . (K->(P&K))) . ((iden & K->K) . ((P&K)->K))))) }
k287: check c287 for 4
assert c288 { (~~(K->(P&K)) + (K->(P&K))) = (~~(A->P) + (A->P)) & K->K }
k288: check c288 for 4
assert c289 { (iden & K->K) in (iden & A->A) }
k289: check c289 for 4
assert c290 { ((((q - q) . (iden & A->A)) . (^q + ^(P->P))) in (r & r)) implies (((((q & K->K) - (q & K->K)) . (iden & K->K)) . (^(q & K->K) + ^((P&K)->(P&K)))) in ((r & K->K) & (r & K->K))) }
k290: check c290 for 4
assert c291 { (no (((q - q) . (iden & A->A)) . (^q + ^(P->P))) & (r & r)) implies (no ((((q & K->K) - (q & K->K)) . (iden & K->K)) . (^(q & K->K) + ^((P&K)->(P&K)))) & ((r & K->K) & (r & K->K))) }
k291: check c291 for 4
assert c292 { (all x: A | lone x.~((r . (P->A)) . ((iden & A->A) . q))) implies (all x: K | lone x.~(((r & K->K) . ((P&K)->K)) . ((iden & K->K) . (q & K->K)))) }
k292: check c292 for 4
assert c293 { ~^((r & K->K) . (K->(P&K))) = ~^(r . (A->P)) & K->K }
k293: check c293 for 4
assert c294 { ((P->A) in ^^(q . q)) implies (((P&K)->K) in ^^((q & K->K) . (q & K->K))) }
k294: check c294 for 4
assert c295 { (all x: A | some x.^^(q . q)) implies (all x: K | some x.^^((q & K->K) . (q & K->K))) }
k295: check c295 for 4
assert c296 { (~(r & K->K) - (r & K->K)) = (~r - r) & K->K }
k296: check c296 for 4
assert c297 { ((P&K)->K) in (P->A) }
k297: check c297 for 4
assert c298 { (((^((A->P) . (iden & A->A)) + (iden & A->A)) . ^^(P->A)) in (iden & A->A)) implies (((^((K->(P&K)) . (iden & K->K)) + (iden & K->K)) . ^^((P&K)->K)) in (iden & K->K)) }
k298: check c298 for 4
assert c299 { (no ((^((A->P) . (iden & A->A)) + (iden & A->A)) . ^^(P->A)) & (iden & A->A)) implies (no ((^((K->(P&K)) . (iden & K->K)) + (iden & K->K)) . ^^((P&K)->K)) & (iden & K->K)) }
k299: check c299 for 4
assert c300 { (all x: A | lone x.~(((P->A) & (iden & A->A)) - ((P->A) & r))) implies (all x: K | lone x.~((((P&K)->K) & (iden & K->K)) - (((P&K)->K) & (r & K->K)))) }
k300: check c300 for 4
assert c301 { (((((P&K)->(P&K)) - (iden & K->K)) . (iden & K->K)) . ^(^((P&K)->K) + (iden & K->K))) = ((((P->P) - (iden & A->A)) . (iden & A->A)) . ^(^(P->A) + (iden & A->A))) & K->K }
k301: check c301 for 4
assert c302 { ((iden & A->A) in ^((r . r) + ((P->P) + (P->A)))) implies ((iden & K->K) in ^(((r & K->K) . (r & K->K)) + (((P&K)->(P&K)) + ((P&K)->K)))) }
k302: check c302 for 4
assert c303 { (all x: A | some x.^((r . r) + ((P->P) + (P->A)))) implies (all x: K | some x.^(((r & K->K) . (r & K->K)) + (((P&K)->(P&K)) + ((P&K)->K)))) }
k303: check c303 for 4
assert c304 { ((P&K)->(P&K)) = (P->P) & K->K }
k304: check c304 for 4
assert c305 { ~(((q & K->K) - (iden & K->K)) . ((r & K->K) + (K->(P&K)))) in ~((q - (iden & A->A)) . (r + (A->P))) }
k305: check c305 for 4
assert c306 { (~(((P->A) - (P->A)) + (P->P)) in ((A->P) & (((iden & A->A) - (P->A)) - q))) implies (~((((P&K)->K) - ((P&K)->K)) + ((P&K)->(P&K))) in ((K->(P&K)) & (((iden & K->K) - ((P&K)->K)) - (q & K->K)))) }
k306: check c306 for 4
assert c307 { (no ~(((P->A) - (P->A)) + (P->P)) & ((A->P) & (((iden & A->A) - (P->A)) - q))) implies (no ~((((P&K)->K) - ((P&K)->K)) + ((P&K)->(P&K))) & ((K->(P&K)) & (((iden & K->K) - ((P&K)->K)) - (q & K->K)))) }
k307: check c307 for 4
assert c308 { (all x: A | lone x.((~q - ((P->P) + (A->P))) + (((A->P) & q) . (iden & A->A)))) implies (all x: K | lone x.((~(q & K->K) - (((P&K)->(P&K)) + (K->(P&K)))) + (((K->(P&K)) & (q & K->K)) . (iden & K->K)))) }
k308: check c308 for 4
assert c309 { ^(^(((P&K)->K) . ((P&K)->K)) + (iden & K->K)) = ^(^((P->A) . (P->A)) + (iden & A->A)) & K->K }
k309: check c309 for 4
assert c310 { ((((q + (P->A)) + ((iden & A->A) & q)) + (((A->P) - r) & (P->A))) in (^(((P->A) + (A->P)) + (^(A->P) + (iden & A->A))) + (iden & A->A))) implies (((((q & K->K) + ((P&K)->K)) + ((iden & K->K) & (q & K->K))) + (((K->(P&K)) - (r & K->K)) & ((P&K)->K))) in (^((((P&K)->K) + (K->(P&K))) + (^(K->(P&K)) + (iden & K->K))) + (iden & K->K))) }
k310: check c310 for 4
assert c311 { (all x: A | some x.(^(((P->A) + (A->P)) + (^(A->P) + (iden & A->A))) + (iden & A->A))) implies (all x: K | some x.(^((((P&K)->K) + (K->(P&K))) + (^(K->(P&K)) + (iden & K->K))) + (iden & K->K))) }
k311: check c311 for 4
assert c312 { ((K->(P&K)) & ((P&K)->(P&K))) = ((A->P) & (P->P)) & K->K }
k312: check c312 for 4
assert c313 { (^(((P&K)->(P&K)) - ((P&K)->(P&K))) - (r & K->K)) in (^((P->P) - (P->P)) - r) }
k313: check c313 for 4
assert c314 { ((((q - (P->P)) + q) . (~(P->A) - r)) in ((P->A) & (r + (r - (A->P))))) implies (((((q & K->K) - ((P&K)->(P&K))) + (q & K->K)) . (~((P&K)->K) - (r & K->K))) in (((P&K)->K) & ((r & K->K) + ((r & K->K) - (K->(P&K)))))) }
k314: check c314 for 4
assert c315 { (no (((q - (P->P)) + q) . (~(P->A) - r)) & ((P->A) & (r + (r - (A->P))))) implies (no ((((q & K->K) - ((P&K)->(P&K))) + (q & K->K)) . (~((P&K)->K) - (r & K->K))) & (((P&K)->K) & ((r & K->K) + ((r & K->K) - (K->(P&K)))))) }
k315: check c315 for 4
assert c316 { (all x: A | lone x.(^(q - (P->P)) . ((r + (A->P)) - (P->P)))) implies (all x: K | lone x.(^((q & K->K) - ((P&K)->(P&K))) . (((r & K->K) + (K->(P&K))) - ((P&K)->(P&K))))) }
k316: check c316 for 4
assert c317 { (((((P&K)->K) . (iden & K->K)) . ^(r & K->K)) . (((K->(P&K)) . (iden & K->K)) . ((r & K->K) + (r & K->K)))) = ((((P->A) . (iden & A->A)) . ^r) . (((A->P) . (iden & A->A)) . (r + r))) & K->K }
k317: check c317 for 4
assert c318 { (((r & (A->P)) + (P->A)) in (~((P->A) + (iden & A->A)) . (((iden & A->A) - (iden & A->A)) . ((iden & A->A) + (A->P))))) implies ((((r & K->K) & (K->(P&K))) + ((P&K)->K)) in (~(((P&K)->K) + (iden & K->K)) . (((iden & K->K) - (iden & K->K)) . ((iden & K->K) + (K->(P&K)))))) }
k318: check c318 for 4
assert c319 { (all x: A | some x.(~((P->A) + (iden & A->A)) . (((iden & A->A) - (iden & A->A)) . ((iden & A->A) + (A->P))))) implies (all x: K | some x.(~(((P&K)->K) + (iden & K->K)) . (((iden & K->K) - (iden & K->K)) . ((iden & K->K) + (K->(P&K)))))) }
k319: check c319 for 4
assert c320 { ~(((P&K)->K) + (q & K->K)) = ~((P->A) + q) & K->K }
k320: check c320 for 4
assert c321 { (~((P&K)->K) - (K->(P&K))) in (~(P->A) - (A->P)) }
k321: check c321 for 4
assert c322 { ((^(P->A) + (iden & A->A)) in (((P->P) + ~(A->P)) + q)) implies ((^((P&K)->K) + (iden & K->K)) in ((((P&K)->(P&K)) + ~(K->(P&K))) + (q & K->K))) }
k322: check c322 for 4
assert c323 { (no (^(P->A) + (iden & A->A)) & (((P->P) + ~(A->P)) + q)) implies (no (^((P&K)->K) + (iden & K->K)) & ((((P&K)->(P&K)) + ~(K->(P&K))) + (q & K->K))) }
k323: check c323 for 4
assert c324 { (all x: A | lone x.~(((P->P) & r) + q)) implies (all x: K | lone x.~((((P&K)->(P&K)) & (r & K->K)) + (q & K->K))) }
k324: check c324 for 4
assert c325 { ((((iden & K->K) . ((P&K)->(P&K))) - (((P&K)->(P&K)) - (K->(P&K)))) & (^((q & K->K) . (r & K->K)) + (iden & K->K))) = ((((iden & A->A) . (P->P)) - ((P->P) - (A->P))) & (^(q . r) + (iden & A->A))) & K->K }
k325: check c325 for 4
assert c326 { ((A->P) in ~((^(P->P) + (iden & A->A)) . ~(P->A))) implies ((K->(P&K)) in ~((^((P&K)->(P&K)) + (iden & K->K)) . ~((P&K)->K))) }
k326: check c326 for 4
assert c327 { (all x: A | some x.~((^(P->P) + (iden & A->A)) . ~(P->A))) implies (all x: K | some x.~((^((P&K)->(P&K)) + (iden & K->K)) . ~((P&K)->K))) }
k327: check c327 for 4
assert c328 { (((((P&K)->K) + (K->(P&K))) - (((P&K)->K) & (q & K->K))) & ((P&K)->K)) = ((((P->A) + (A->P)) - ((P->A) & q)) & (P->A)) & K->K }
k328: check c328 for 4
assert c329 { (^((iden & K->K) - (iden & K->K)) & ((iden & K->K) . ((iden & K->K) & (r & K->K)))) in (^((iden & A->A) - (iden & A->A)) & ((iden & A->A) . ((iden & A->A) & r))) }
k329: check c329 for 4
assert c330 { ((^^((P->A) & (A->P)) + (iden & A->A)) in ((A->P) & r)) implies ((^^(((P&K)->K) & (K->(P&K))) + (iden & K->K)) in ((K->(P&K)) & (r & K->K))) }
k330: check c330 for 4
assert c331 { (no (^^((P->A) & (A->P)) + (iden & A->A)) & ((A->P) & r)) implies (no (^^(((P&K)->K) & (K->(P&K))) + (iden & K->K)) & ((K->(P&K)) & (r & K->K))) }
k331: check c331 for 4
assert c332 { (all x: A | lone x.((~r & ((P->A) - (iden & A->A))) - r)) implies (all x: K | lone x.((~(r & K->K) & (((P&K)->K) - (iden & K->K))) - (r & K->K))) }
k332: check c332 for 4
assert c333 { ^(((r & K->K) + (r & K->K)) - ((iden & K->K) + (K->(P&K)))) = ^((r + r) - ((iden & A->A) + (A->P))) & K->K }
k333: check c333 for 4
assert c334 { ((((P->A) & (P->P)) & ~((A->P) - (P->P))) in ^(((A->P) & q) . ((iden & A->A) . (A->P)))) implies (((((P&K)->K) & ((P&K)->(P&K))) & ~((K->(P&K)) - ((P&K)->(P&K)))) in ^(((K->(P&K)) & (q & K->K)) . ((iden & K->K) . (K->(P&K))))) }
k334: check c334 for 4
assert c335 { (all x: A | some x.^(((A->P) & q) . ((iden & A->A) . (A->P)))) implies (all x: K | some x.^(((K->(P&K)) & (q & K->K)) . ((iden & K->K) . (K->(P&K))))) }
k335: check c335 for 4
assert c336 { ((q & K->K) & (r & K->K)) = (q & r) & K->K }
k336: check c336 for 4
assert c337 { (~((K->(P&K)) + ((P&K)->K)) & ~^((P&K)->K)) in (~((A->P) + (P->A)) & ~^(P->A)) }
k337: check c337 for 4
assert c338 { (((q + ((iden & A->A) . q)) & ((r - r) - ((iden & A->A) + (iden & A->A)))) in ((((iden & A->A) - (P->A)) + ((P->P) + (A->P))) & (P->A))) implies ((((q & K->K) + ((iden & K->K) . (q & K->K))) & (((r & K->K) - (r & K->K)) - ((iden & K->K) + (iden & K->K)))) in ((((iden & K->K) - ((P&K)->K)) + (((P&K)->(P&K)) + (K->(P&K)))) & ((P&K)->K))) }
k338: check c338 for 4
assert c339 { (no ((q + ((iden & A->A) . q)) & ((r - r) - ((iden & A->A) + (iden & A->A)))) & ((((iden & A->A) - (P->A)) + ((P->P) + (A->P))) & (P->A))) implies (no (((q & K->K) + ((iden & K->K) . (q & K->K))) & (((r & K->K) - (r & K->K)) - ((iden & K->K) + (iden & K->K)))) & ((((iden & K->K) - ((P&K)->K)) + (((P&K)->(P&K)) + (K->(P&K)))) & ((P&K)->K))) }
k339: check c339 for 4
assert c340 { (all x: A | lone x.(^(((A->P) & (A->P)) & ((P->P) + (P->P))) + (iden & A->A))) implies (all x: K | lone x.(^(((K->(P&K)) & (K->(P&K))) & (((P&K)->(P&K)) + ((P&K)->(P&K)))) + (iden & K->K))) }
k340: check c340 for 4
assert c341 { ((((r & K->K) . (K->(P&K))) + ((iden & K->K) . ((P&K)->(P&K)))) . ((r & K->K) . ((K->(P&K)) + ((P&K)->(P&K))))) = (((r . (A->P)) + ((iden & A->A) . (P->P))) . (r . ((A->P) + (P->P)))) & K->K }
k341: check c341 for 4
assert c342 { ((P->A) in ((P->A) . (((iden & A->A) - (P->P)) & ((iden & A->A) & (P->P))))) implies (((P&K)->K) in (((P&K)->K) . (((iden & K->K) - ((P&K)->(P&K))) & ((iden & K->K) & ((P&K)->(P&K)))))) }
k342: check c342 for 4
assert c343 { (all x: A | some x.((P->A) . (((iden & A->A) - (P->P)) & ((iden & A->A) & (P->P))))) implies (all x: K | some x.(((P&K)->K) . (((iden & K->K) - ((P&K)->(P&K))) & ((iden & K->K) & ((P&K)->(P&K)))))) }
k343: check c343 for 4
assert c344 { ~~(((P&K)->(P&K)) + (q & K->K)) = ~~((P->P) + q) & K->K }
k344: check c344 for 4
assert c345 { (r & K->K) in r }
k345: check c345 for 4
assert c346 { (~(((P->A) - (iden & A->A)) - (P->P)) in ((P->A) + (iden & A->A))) implies (~((((P&K)->K) - (iden & K->K)) - ((P&K)->(P&K))) in (((P&K)->K) + (iden & K->K))) }
k346: check c346 for 4
assert c347 { (no ~(((P->A) - (iden & A->A)) - (P->P)) & ((P->A) + (iden & A->A))) implies (no ~((((P&K)->K) - (iden & K->K)) - ((P&K)->(P&K))) & (((P&K)->K) + (iden & K->K))) }
k347: check c347 for 4
assert c348 { (all x: A | lone x.(((P->P) & ((iden & A->A) + q)) . (^(P->A) + (iden & A->A)))) implies (all x: K | lone x.((((P&K)->(P&K)) & ((iden & K->K) + (q & K->K))) . (^((P&K)->K) + (iden & K->K)))) }
k348: check c348 for 4
assert c349 { ^(~(q & K->K) & (^(K->(P&K)) + (iden & K->K))) = ^(~q & (^(A->P) + (iden & A->A))) & K->K }
k349: check c349 for 4
assert c350 { (r in ^(^(A->P) - ((iden & A->A) + r))) implies ((r & K->K) in ^(^(K->(P&K)) - ((iden & K->K) + (r & K->K)))) }
k350: check c350 for 4
assert c351 { (all x: A | some x.^(^(A->P) - ((iden & A->A) + r))) implies (all x: K | some x.^(^(K->(P&K)) - ((iden & K->K) + (r & K->K)))) }
k351: check c351 for 4
assert c352 { ((P&K)->K) = (P->A) & K->K }
k352: check c352 for 4
assert c353 { ((r & K->K) & (r & K->K)) in (r & r) }
k353: check c353 for 4
assert c354 { ((A->P) in q) implies ((K->(P&K)) in (q & K->K)) }
k354: check c354 for 4
assert c355 { (no (A->P) & q) implies (no (K->(P&K)) & (q & K->K)) }
k355: check c355 for 4
assert c356 { (all x: A | lone x.r) implies (all x: K | lone x.(r & K->K)) }
k356: check c356 for 4
assert c357 { (((K->(P&K)) - (q & K->K)) & ^((K->(P&K)) - ((P&K)->(P&K)))) = (((A->P) - q) & ^((A->P) - (P->P))) & K->K }
k357: check c357 for 4
assert c358 { (~(~(A->P) & ((A->P) & q)) in ((((P->P) - (A->P)) . ^(P->P)) + ((r + q) + (r - (iden & A->A))))) implies (~(~(K->(P&K)) & ((K->(P&K)) & (q & K->K))) in (((((P&K)->(P&K)) - (K->(P&K))) . ^((P&K)->(P&K))) + (((r & K->K) + (q & K->K)) + ((r & K->K) - (iden & K->K))))) }
k358: check c358 for 4
assert c359 { (all x: A | some x.((((P->P) - (A->P)) . ^(P->P)) + ((r + q) + (r - (iden & A->A))))) implies (all x: K | some x.(((((P&K)->(P&K)) - (K->(P&K))) . ^((P&K)->(P&K))) + (((r & K->K) + (q & K->K)) + ((r & K->K) - (iden & K->K))))) }
k359: check c359 for 4
assert c360 { ~(q & K->K) = ~q & K->K }
k360: check c360 for 4
assert c361 { (((P&K)->(P&K)) + (K->(P&K))) in ((P->P) + (A->P)) }
k361: check c361 for 4
assert c362 { (((((A->P) & (A->P)) - r) . ~((P->A) . (A->P))) in q) implies (((((K->(P&K)) & (K->(P&K))) - (r & K->K)) . ~(((P&K)->K) . (K->(P&K)))) in (q & K->K)) }
k362: check c362 for 4
assert c363 { (no ((((A->P) & (A->P)) - r) . ~((P->A) . (A->P))) & q) implies (no ((((K->(P&K)) & (K->(P&K))) - (r & K->K)) . ~(((P&K)->K) . (K->(P&K)))) & (q & K->K)) }
k363: check c363 for 4
assert c364 { (all x: A | lone x.(^(((iden & A->A) & (iden & A->A)) & (^(P->A) + (iden & A->A))) + (iden & A->A))) implies (all x: K | lone x.(^(((iden & K->K) & (iden & K->K)) & (^((P&K)->K) + (iden & K->K))) + (iden & K->K))) }
k364: check c364 for 4
assert c365 { ^(((iden & K->K) . ((P&K)->(P&K))) . ^((P&K)->(P&K))) = ^(((iden & A->A) . (P->P)) . ^(P->P)) & K->K }
k365: check c365 for 4
assert c366 { ((((P->A) - ~(iden & A->A)) - ((A->P) & (iden & A->A))) in ((((P->P) . (P->A)) + ^(P->A)) . (A->P))) implies (((((P&K)->K) - ~(iden & K->K)) - ((K->(P&K)) & (iden & K->K))) in (((((P&K)->(P&K)) . ((P&K)->K)) + ^((P&K)->K)) . (K->(P&K)))) }
k366: check c366 for 4
assert c367 { (all x: A | some x.((((P->P) . (P->A)) + ^(P->A)) . (A->P))) implies (all x: K | some x.(((((P&K)->(P&K)) . ((P&K)->K)) + ^((P&K)->K)) . (K->(P&K)))) }
k367: check c367 for 4
assert c368 { (((P&K)->K) + ~((K->(P&K)) + ((P&K)->(P&K)))) = ((P->A) + ~((A->P) + (P->P))) & K->K }
k368: check c368 for 4
assert c369 { ((iden & K->K) - (K->(P&K))) in ((iden & A->A) - (A->P)) }
k369: check c369 for 4
assert c370 { (^~(q - (P->A)) in (P->A)) implies (^~((q & K->K) - ((P&K)->K)) in ((P&K)->K)) }
k370: check c370 for 4
assert c371 { (no ^~(q - (P->A)) & (P->A)) implies (no ^~((q & K->K) - ((P&K)->K)) & ((P&K)->K)) }
k371: check c371 for 4
assert c372 { (all x: A | lone x.~(((A->P) . (A->P)) & (q + (A->P)))) implies (all x: K | lone x.~(((K->(P&K)) . (K->(P&K))) & ((q & K->K) + (K->(P&K))))) }
k372: check c372 for 4
assert c373 { (^(^(q & K->K) . ((q & K->K) . ((P&K)->(P&K)))) + (iden & K->K)) = (^(^q . (q . (P->P))) + (iden & A->A)) & K->K }
k373: check c373 for 4
assert c374 { ((P->A) in ^((^q + (iden & A->A)) . ~(P->P))) implies (((P&K)->K) in ^((^(q & K->K) + (iden & K->K)) . ~((P&K)->(P&K)))) }
k374: check c374 for 4
assert c375 { (all x: A | some x.^((^q + (iden & A->A)) . ~(P->P))) implies (all x: K | some x.^((^(q & K->K) + (iden & K->K)) . ~((P&K)->(P&K)))) }
k375: check c375 for 4
assert c376 { ((iden & K->K) & ~(((P&K)->K) & ((P&K)->K))) = ((iden & A->A) & ~((P->A) & (P->A))) & K->K }
k376: check c376 for 4
assert c377 { ((~(q & K->K) . ~(r & K->K)) . ((P&K)->(P&K))) in ((~q . ~r) . (P->P)) }
k377: check c377 for 4
assert c378 { (~((q - (iden & A->A)) & (P->A)) in (((r & (iden & A->A)) & ((P->P) + r)) - (P->A))) implies (~(((q & K->K) - (iden & K->K)) & ((P&K)->K)) in ((((r & K->K) & (iden & K->K)) & (((P&K)->(P&K)) + (r & K->K))) - ((P&K)->K))) }
k378: check c378 for 4
assert c379 { (no ~((q - (iden & A->A)) & (P->A)) & (((r & (iden & A->A)) & ((P->P) + r)) - (P->A))) implies (no ~(((q & K->K) - (iden & K->K)) & ((P&K)->K)) & ((((r & K->K) & (iden & K->K)) & (((P&K)->(P&K)) + (r & K->K))) - ((P&K)->K))) }
k379: check c379 for 4
assert c380 { (all x: A | lone x.((((A->P) - (A->P)) + q) . (((A->P) . r) . ((A->P) . (iden & A->A))))) implies (all x: K | lone x.((((K->(P&K)) - (K->(P&K))) + (q & K->K)) . (((K->(P&K)) . (r & K->K)) . ((K->(P&K)) . (iden & K->K))))) }
k380: check c380 for 4
assert c381 { (^(r & K->K) + (iden & K->K)) = (^r + (iden & A->A)) & K->K }
k381: check c381 for 4
assert c382 { ((((P->A) + ((A->P) & (iden & A->A))) - (((A->P) & r) + (q - (A->P)))) in ((iden & A->A) . ~((P->A) . (P->P)))) implies (((((P&K)->K) + ((K->(P&K)) & (iden & K->K))) - (((K->(P&K)) & (r & K->K)) + ((q & K->K) - (K->(P&K))))) in ((iden & K->K) . ~(((P&K)->K) . ((P&K)->(P&K))))) }
k382: check c382 for 4
assert c383 { (all x: A | some x.((iden & A->A) . ~((P->A) . (P->P)))) implies (all x: K | some x.((iden & K->K) . ~(((P&K)->K) . ((P&K)->(P&K))))) }
k383: check c383 for 4
assert c384 { ((K->(P&K)) & ((((P&K)->(P&K)) - ((P&K)->K)) - (q & K->K))) = ((A->P) & (((P->P) - (P->A)) - q)) & K->K }
k384: check c384 for 4
assert c385 { (^((K->(P&K)) - (iden & K->K)) . ^^((P&K)->K)) in (^((A->P) - (iden & A->A)) . ^^(P->A)) }
k385: check c385 for 4
assert c386 { (((((iden & A->A) . r) . (q . (P->P))) . (((A->P) + q) + ((P->A) + (A->P)))) in ((r + ((A->P) - (P->A))) & (((P->A) + (A->P)) & q))) implies (((((iden & K->K) . (r & K->K)) . ((q & K->K) . ((P&K)->(P&K)))) . (((K->(P&K)) + (q & K->K)) + (((P&K)->K) + (K->(P&K))))) in (((r & K->K) + ((K->(P&K)) - ((P&K)->K))) & ((((P&K)->K) + (K->(P&K))) & (q & K->K)))) }
k386: check c386 for 4
assert c387 { (no ((((iden & A->A) . r) . (q . (P->P))) . (((A->P) + q) + ((P->A) + (A->P)))) & ((r + ((A->P) - (P->A))) & (((P->A) + (A->P)) & q))) implies (no ((((iden & K->K) . (r & K->K)) . ((q & K->K) . ((P&K)->(P&K)))) . (((K->(P&K)) + (q & K->K)) + (((P&K)->K) + (K->(P&K))))) & (((r & K->K) + ((K->(P&K)) - ((P&K)->K))) & ((((P&K)->K) + (K->(P&K))) & (q & K->K)))) }
k387: check c387 for 4
assert c388 { (all x: A | lone x.~((q + (P->P)) & ((A->P) & q))) implies (all x: K | lone x.~(((q & K->K) + ((P&K)->(P&K))) & ((K->(P&K)) & (q & K->K)))) }
k388: check c388 for 4
assert c389 { ((((r & K->K) . (iden & K->K)) . ^(K->(P&K))) . (^((K->(P&K)) . ((P&K)->(P&K))) + (iden & K->K))) = (((r . (iden & A->A)) . ^(A->P)) . (^((A->P) . (P->P)) + (iden & A->A))) & K->K }
k389: check c389 for 4
assert c390 { (((r - (r - q)) + (P->P)) in ((^^(A->P) + (iden & A->A)) . (((iden & A->A) + q) - ((A->P) + (iden & A->A))))) implies ((((r & K->K) - ((r & K->K) - (q & K->K))) + ((P&K)->(P&K))) in ((^^(K->(P&K)) + (iden & K->K)) . (((iden & K->K) + (q & K->K)) - ((K->(P&K)) + (iden & K->K))))) }
k390: check c390 for 4
assert c391 { (all x: A | some x.((^^(A->P) + (iden & A->A)) . (((iden & A->A) + q) - ((A->P) + (iden & A->A))))) implies (all x: K | some x.((^^(K->(P&K)) + (iden & K->K)) . (((iden & K->K) + (q & K->K)) - ((K->(P&K)) + (iden & K->K))))) }
k391: check c391 for 4
assert c392 { (((P&K)->K) & (((q & K->K) + (iden & K->K)) & (((P&K)->(P&K)) + (r & K->K)))) = ((P->A) & ((q + (iden & A->A)) & ((P->P) + r))) & K->K }
k392: check c392 for 4
assert c393 { ~(((q & K->K) - (K->(P&K))) . ((r & K->K) . (q & K->K))) in ~((q - (A->P)) . (r . q)) }
k393: check c393 for 4
assert c394 { (((iden & A->A) + ^((A->P) + (iden & A->A))) in ((iden & A->A) - (P->A))) implies (((iden & K->K) + ^((K->(P&K)) + (iden & K->K))) in ((iden & K->K) - ((P&K)->K))) }
k394: check c394 for 4
assert c395 { (no ((iden & A->A) + ^((A->P) + (iden & A->A))) & ((iden & A->A) - (P->A))) implies (no ((iden & K->K) + ^((K->(P&K)) + (iden & K->K))) & ((iden & K->K) - ((P&K)->K))) }
k395: check c395 for 4
assert c396 { (all x: A | lone x.(^((P->A) & q) + (iden & A->A))) implies (all x: K | lone x.(^(((P&K)->K) & (q & K->K)) + (iden & K->K))) }
k396: check c396 for 4
assert c397 { (((r & K->K) . ((q & K->K) . (r & K->K))) . ((((P&K)->K) & (r & K->K)) + ((r & K->K) . ((P&K)->K)))) = ((r . (q . r)) . (((P->A) & r) + (r . (P->A)))) & K->K }
k397: check c397 for 4
assert c398 { ((iden & A->A) in ^(~(P->P) . (r & r))) implies ((iden & K->K) in ^(~((P&K)->(P&K)) . ((r & K->K) & (r & K->K)))) }
k398: check c398 for 4
assert c399 { (all x: A | some x.^(~(P->P) . (r & r))) implies (all x: K | some x.^(~((P&K)->(P&K)) . ((r & K->K) & (r & K->K)))) }
k399: check c399 for 4
assert c400 { ((((iden & K->K) - (r & K->K)) & (((P&K)->K) & (q & K->K))) - (iden & K->K)) = ((((iden & A->A) - r) & ((P->A) & q)) - (iden & A->A)) & K->K }
k400: check c400 for 4
assert c401 { (K->(P&K)) in (A->P) }
k401: check c401 for 4
assert c402 { ((((^(A->P) + (iden & A->A)) - (P->A)) + (A->P)) in ((r + (q & r)) + (((iden & A->A) + (P->P)) & ~(iden & A->A)))) implies ((((^(K->(P&K)) + (iden & K->K)) - ((P&K)->K)) + (K->(P&K))) in (((r & K->K) + ((q & K->K) & (r & K->K))) + (((iden & K->K) + ((P&K)->(P&K))) & ~(iden & K->K)))) }
k402: check c402 for 4
assert c403 { (no (((^(A->P) + (iden & A->A)) - (P->A)) + (A->P)) & ((r + (q & r)) + (((iden & A->A) + (P->P)) & ~(iden & A->A)))) implies (no (((^(K->(P&K)) + (iden & K->K)) - ((P&K)->K)) + (K->(P&K))) & (((r & K->K) + ((q & K->K) & (r & K->K))) + (((iden & K->K) + ((P&K)->(P&K))) & ~(iden & K->K)))) }
k403: check c403 for 4
assert c404 { (all x: A | lone x.((iden & A->A) . (~(A->P) . ((P->P) - (P->P))))) implies (all x: K | lone x.((iden & K->K) . (~(K->(P&K)) . (((P&K)->(P&K)) - ((P&K)->(P&K)))))) }
k404: check c404 for 4
assert c405 { ^(((r & K->K) . ((P&K)->(P&K))) . ^(iden & K->K)) = ^((r . (P->P)) . ^(iden & A->A)) & K->K }
k405: check c405 for 4
assert c406 { (~((A->P) - ((P->A) - (P->A))) in (^((P->P) & (P->A)) - (r + ((A->P) & (P->A))))) implies (~((K->(P&K)) - (((P&K)->K) - ((P&K)->K))) in (^(((P&K)->(P&K)) & ((P&K)->K)) - ((r & K->K) + ((K->(P&K)) & ((P&K)->K))))) }
k406: check c406 for 4
assert c407 { (all x: A | some x.(^((P->P) & (P->A)) - (r + ((A->P) & (P->A))))) implies (all x: K | some x.(^(((P&K)->(P&K)) & ((P&K)->K)) - ((r & K->K) + ((K->(P&K)) & ((P&K)->K))))) }
k407: check c407 for 4
assert c408 { ((P&K)->K) = (P->A) & K->K }
k408: check c408 for 4
assert c409 { (((r & K->K) & ((r & K->K) + (r & K->K))) - ~((K->(P&K)) & (q & K->K))) in ((r & (r + r)) - ~((A->P) & q)) }
k409: check c409 for 4
assert c410 { (((((iden & A->A) . q) - ((A->P) + q)) . q) in ((iden & A->A) - q)) implies (((((iden & K->K) . (q & K->K)) - ((K->(P&K)) + (q & K->K))) . (q & K->K)) in ((iden & K->K) - (q & K->K))) }
k410: check c410 for 4
assert c411 { (no ((((iden & A->A) . q) - ((A->P) + q)) . q) & ((iden & A->A) - q)) implies (no ((((iden & K->K) . (q & K->K)) - ((K->(P&K)) + (q & K->K))) . (q & K->K)) & ((iden & K->K) - (q & K->K))) }
k411: check c411 for 4
assert c412 { (all x: A | lone x.(~((iden & A->A) . (iden & A->A)) . (((iden & A->A) . q) + ((A->P) + (P->P))))) implies (all x: K | lone x.(~((iden & K->K) . (iden & K->K)) . (((iden & K->K) . (q & K->K)) + ((K->(P&K)) + ((P&K)->(P&K)))))) }
k412: check c412 for 4
assert c413 { (^(^(iden & K->K) + (iden & K->K)) + (^((P&K)->K) + (iden & K->K))) = (^(^(iden & A->A) + (iden & A->A)) + (^(P->A) + (iden & A->A))) & K->K }
k413: check c413 for 4
assert c414 { (((((P->A) + q) - ((A->P) & q)) - (P->A)) in ((q - ~r) + ((q . (P->P)) + ((iden & A->A) - (A->P))))) implies ((((((P&K)->K) + (q & K->K)) - ((K->(P&K)) & (q & K->K))) - ((P&K)->K)) in (((q & K->K) - ~(r & K->K)) + (((q & K->K) . ((P&K)->(P&K))) + ((iden & K->K) - (K->(P&K)))))) }
k414: check c414 for 4
assert c415 { (all x: A | some x.((q - ~r) + ((q . (P->P)) + ((iden & A->A) - (A->P))))) implies (all x: K | some x.(((q & K->K) - ~(r & K->K)) + (((q & K->K) . ((P&K)->(P&K))) + ((iden & K->K) - (K->(P&K)))))) }
k415: check c415 for 4
assert c416 { ((r & K->K) - ((P&K)->K)) = (r - (P->A)) & K->K }
k416: check c416 for 4
assert c417 { ^~^(q & K->K) in ^~^q }
k417: check c417 for 4
assert c418 { (~(~(iden & A->A) + ((iden & A->A) . r)) in (~(P->A) & (r - (P->A)))) implies (~(~(iden & K->K) + ((iden & K->K) . (r & K->K))) in (~((P&K)->K) & ((r & K->K) - ((P&K)->K)))) }
k418: check c418 for 4
assert c419 { (no ~(~(iden & A->A) + ((iden & A->A) . r)) & (~(P->A) & (r - (P->A)))) implies (no ~(~(iden & K->K) + ((iden & K->K) . (r & K->K))) & (~((P&K)->K) & ((r & K->K) - ((P&K)->K)))) }
k419: check c419 for 4
assert c420 { (all x: A | lone x.(A->P)) implies (all x: K | lone x.(K->(P&K))) }
k420: check c420 for 4
assert c421 { ^^~(r & K->K) = ^^~r & K->K }
k421: check c421 for 4
assert c422 { (((~(P->P) + (P->P)) - q) in ((P->A) . ((q . (iden & A->A)) . ~(P->A)))) implies (((~((P&K)->(P&K)) + ((P&K)->(P&K))) - (q & K->K)) in (((P&K)->K) . (((q & K->K) . (iden & K->K)) . ~((P&K)->K)))) }
k422: check c422 for 4
assert c423 { (all x: A | some x.((P->A) . ((q . (iden & A->A)) . ~(P->A)))) implies (all x: K | some x.(((P&K)->K) . (((q & K->K) . (iden & K->K)) . ~((P&K)->K)))) }
k423: check c423 for 4
assert c424 { (q & K->K) = q & K->K }
k424: check c424 for 4
assert c425 { ((^~(K->(P&K)) + (iden & K->K)) - ((r & K->K) + ((P&K)->K))) in ((^~(A->P) + (iden & A->A)) - (r + (P->A))) }
k425: check c425 for 4
assert c426 { (((~q . ((P->A) . (P->P))) - (A->P)) in r) implies (((~(q & K->K) . (((P&K)->K) . ((P&K)->(P&K)))) - (K->(P&K))) in (r & K->K)) }
k426: check c426 for 4
assert c427 { (no ((~q . ((P->A) . (P->P))) - (A->P)) & r) implies (no ((~(q & K->K) . (((P&K)->K) . ((P&K)->(P&K)))) - (K->(P&K))) & (r & K->K)) }
k427: check c427 for 4
assert c428 { (all x: A | lone x.((((P->P) & r) . ^(A->P)) + (^(P->A) - (A->P)))) implies (all x: K | lone x.(((((P&K)->(P&K)) & (r & K->K)) . ^(K->(P&K))) + (^((P&K)->K) - (K->(P&K))))) }
k428: check c428 for 4
assert c429 { ^~((r & K->K) + ((P&K)->(P&K))) = ^~(r + (P->P)) & K->K }
k429: check c429 for 4
assert c430 { ((A->P) in (^(r . q) + (iden & A->A))) implies ((K->(P&K)) in (^((r & K->K) . (q & K->K)) + (iden & K->K))) }
k430: check c430 for 4
assert c431 { (all x: A | some x.(^(r . q) + (iden & A->A))) implies (all x: K | some x.(^((r & K->K) . (q & K->K)) + (iden & K->K))) }
k431: check c431 for 4
assert c432 { (iden & K->K) = (iden & A->A) & K->K }
k432: check c432 for 4
assert c433 { ((r & K->K) - ((K->(P&K)) & (q & K->K))) in (r - ((A->P) & q)) }
k433: check c433 for 4
assert c434 { ((((^q + (iden & A->A)) . (iden & A->A)) - (P->P)) in (((P->P) - ((A->P) & (A->P))) - ~(P->A))) implies ((((^(q & K->K) + (iden & K->K)) . (iden & K->K)) - ((P&K)->(P&K))) in ((((P&K)->(P&K)) - ((K->(P&K)) & (K->(P&K)))) - ~((P&K)->K))) }
k434: check c434 for 4
assert c435 { (no (((^q + (iden & A->A)) . (iden & A->A)) - (P->P)) & (((P->P) - ((A->P) & (A->P))) - ~(P->A))) implies (no (((^(q & K->K) + (iden & K->K)) . (iden & K->K)) - ((P&K)->(P&K))) & ((((P&K)->(P&K)) - ((K->(P&K)) & (K->(P&K)))) - ~((P&K)->K))) }
k435: check c435 for 4
assert c436 { (all x: A | lone x.(A->P)) implies (all x: K | lone x.(K->(P&K))) }
k436: check c436 for 4
assert c437 { ((^((P&K)->K) + (iden & K->K)) . ~(^((P&K)->(P&K)) + (iden & K->K))) = ((^(P->A) + (iden & A->A)) . ~(^(P->P) + (iden & A->A))) & K->K }
k437: check c437 for 4
assert c438 { (((iden & A->A) - q) in (((r . (iden & A->A)) . ((P->A) . (iden & A->A))) & ((q . (P->P)) - (P->P)))) implies (((iden & K->K) - (q & K->K)) in ((((r & K->K) . (iden & K->K)) . (((P&K)->K) . (iden & K->K))) & (((q & K->K) . ((P&K)->(P&K))) - ((P&K)->(P&K))))) }
k438: check c438 for 4
assert c439 { (all x: A | some x.(((r . (iden & A->A)) . ((P->A) . (iden & A->A))) & ((q . (P->P)) - (P->P)))) implies (all x: K | some x.((((r & K->K) . (iden & K->K)) . (((P&K)->K) . (iden & K->K))) & (((q & K->K) . ((P&K)->(P&K))) - ((P&K)->(P&K))))) }
k439: check c439 for 4
assert c440 { ((q & K->K) & ((P&K)->K)) = (q & (P->A)) & K->K }
k440: check c440 for 4
assert c441 { (((((P&K)->(P&K)) . (K->(P&K))) + (((P&K)->(P&K)) & ((P&K)->K))) . (((r & K->K) & ((P&K)->K)) . (((P&K)->K) & (q & K->K)))) in ((((P->P) . (A->P)) + ((P->P) & (P->A))) . ((r & (P->A)) . ((P->A) & q))) }
k441: check c441 for 4
assert c442 { (^(((P->P) - r) - ((P->P) - q)) in (~(iden & A->A) - (P->P))) implies (^((((P&K)->(P&K)) - (r & K->K)) - (((P&K)->(P&K)) - (q & K->K))) in (~(iden & K->K) - ((P&K)->(P&K)))) }
k442: check c442 for 4
assert c443 { (no ^(((P->P) - r) - ((P->P) - q)) & (~(iden & A->A) - (P->P))) implies (no ^((((P&K)->(P&K)) - (r & K->K)) - (((P&K)->(P&K)) - (q & K->K))) & (~(iden & K->K) - ((P&K)->(P&K)))) }
k443: check c443 for 4
assert c444 { (all x: A | lone x.~(((P->P) . (P->P)) + (iden & A->A))) implies (all x: K | lone x.~((((P&K)->(P&K)) . ((P&K)->(P&K))) + (iden & K->K))) }
k444: check c444 for 4
assert c445 { ((((P&K)->(P&K)) - (K->(P&K))) . (^((K->(P&K)) & ((P&K)->(P&K))) + (iden & K->K))) = (((P->P) - (A->P)) . (^((A->P) & (P->P)) + (iden & A->A))) & K->K }
k445: check c445 for 4
assert c446 { (((q & (P->P)) + (r & q)) in (((iden & A->A) . (q - (iden & A->A))) . ((q & (P->A)) . ~r))) implies ((((q & K->K) & ((P&K)->(P&K))) + ((r & K->K) & (q & K->K))) in (((iden & K->K) . ((q & K->K) - (iden & K->K))) . (((q & K->K) & ((P&K)->K)) . ~(r & K->K)))) }
k446: check c446 for 4
assert c447 { (all x: A | some x.(((iden & A->A) . (q - (iden & A->A))) . ((q & (P->A)) . ~r))) implies (all x: K | some x.(((iden & K->K) . ((q & K->K) - (iden & K->K))) . (((q & K->K) & ((P&K)->K)) . ~(r & K->K)))) }
k447: check c447 for 4
assert c448 { ((r & K->K) & (K->(P&K))) = (r & (A->P)) & K->K }
k448: check c448 for 4
assert c449 { (K->(P&K)) in (A->P) }
k449: check c449 for 4
assert c450 { (((~(P->A) & (A->P)) . ^((P->A) - (P->A))) in (P->P)) implies (((~((P&K)->K) & (K->(P&K))) . ^(((P&K)->K) - ((P&K)->K))) in ((P&K)->(P&K))) }
k450: check c450 for 4
assert c451 { (no ((~(P->A) & (A->P)) . ^((P->A) - (P->A))) & (P->P)) implies (no ((~((P&K)->K) & (K->(P&K))) . ^(((P&K)->K) - ((P&K)->K))) & ((P&K)->(P&K))) }
k451: check c451 for 4
assert c452 { (all x: A | lone x.^(r - (P->A))) implies (all x: K | lone x.^((r & K->K) - ((P&K)->K))) }
k452: check c452 for 4
assert c453 { ((^^((P&K)->(P&K)) + (iden & K->K)) . (((q & K->K) . ((P&K)->(P&K))) & ((P&K)->K))) = ((^^(P->P) + (iden & A->A)) . ((q . (P->P)) & (P->A))) & K->K }
k453: check c453 for 4
assert c454 { (((r - q) & (A->P)) in ^((r & (P->P)) & q)) implies ((((r & K->K) - (q & K->K)) & (K->(P&K))) in ^(((r & K->K) & ((P&K)->(P&K))) & (q & K->K))) }
k454: check c454 for 4
assert c455 { (all x: A | some x.^((r & (P->P)) & q)) implies (all x: K | some x.^(((r & K->K) & ((P&K)->(P&K))) & (q & K->K))) }
k455: check c455 for 4
assert c456 { (K->(P&K)) = (A->P) & K->K }
k456: check c456 for 4
assert c457 { (q & K->K) in q }
k457: check c457 for 4
assert c458 { (^((r . (iden & A->A)) . ((A->P) + r)) in r) implies (^(((r & K->K) . (iden & K->K)) . ((K->(P&K)) + (r & K->K))) in (r & K->K)) }
k458: check c458 for 4
assert c459 { (no ^((r . (iden & A->A)) . ((A->P) + r)) & r) implies (no ^(((r & K->K) . (iden & K->K)) . ((K->(P&K)) + (r & K->K))) & (r & K->K)) }
k459: check c459 for 4
assert c460 { (all x: A | lone x.((~r - (q & (iden & A->A))) . ((^(P->P) + (iden & A->A)) + (r . r)))) implies (all x: K | lone x.((~(r & K->K) - ((q & K->K) & (iden & K->K))) . ((^((P&K)->(P&K)) + (iden & K->K)) + ((r & K->K) . (r & K->K))))) }
k460: check c460 for 4
assert c461 { ((((P&K)->(P&K)) & ((iden & K->K) + ((P&K)->K))) . ~((r & K->K) - (K->(P&K)))) = (((P->P) & ((iden & A->A) + (P->A))) . ~(r - (A->P))) & K->K }
k461: check c461 for 4
assert c462 { ((P->P) in (^^((P->A) & (A->P)) + (iden & A->A))) implies (((P&K)->(P&K)) in (^^(((P&K)->K) & (K->(P&K))) + (iden & K->K))) }
k462: check c462 for 4
assert c463 { (all x: A | some x.(^^((P->A) & (A->P)) + (iden & A->A))) implies (all x: K | some x.(^^(((P&K)->K) & (K->(P&K))) + (iden & K->K))) }
k463: check c463 for 4
assert c464 { ((K->(P&K)) + ((iden & K->K) - ~((P&K)->K))) = ((A->P) + ((iden & A->A) - ~(P->A))) & K->K }
k464: check c464 for 4
assert c465 { (^((q & K->K) . (K->(P&K))) + (q & K->K)) in (^(q . (A->P)) + q) }
k465: check c465 for 4
assert c466 { (((((P->A) & r) - (P->A)) - (((iden & A->A) + (P->A)) & (P->A))) in (iden & A->A)) implies ((((((P&K)->K) & (r & K->K)) - ((P&K)->K)) - (((iden & K->K) + ((P&K)->K)) & ((P&K)->K))) in (iden & K->K)) }
k466: check c466 for 4
assert c467 { (no ((((P->A) & r) - (P->A)) - (((iden & A->A) + (P->A)) & (P->A))) & (iden & A->A)) implies (no (((((P&K)->K) & (r & K->K)) - ((P&K)->K)) - (((iden & K->K) + ((P&K)->K)) & ((P&K)->K))) & (iden & K->K)) }
k467: check c467 for 4
assert c468 { (all x: A | lone x.((~(P->P) + ((P->A) + q)) . ((A->P) . r))) implies (all x: K | lone x.((~((P&K)->(P&K)) + (((P&K)->K) + (q & K->K))) . ((K->(P&K)) . (r & K->K)))) }
k468: check c468 for 4
assert c469 { (^((iden & K->K) . ((q & K->K) . (r & K->K))) + (iden & K->K)) = (^((iden & A->A) . (q . r)) + (iden & A->A)) & K->K }
k469: check c469 for 4
assert c470 { ((((A->P) + ~q) & (~r + (A->P))) in ((((iden & A->A) & r) . ((iden & A->A) . (A->P))) + ^(P->A))) implies ((((K->(P&K)) + ~(q & K->K)) & (~(r & K->K) + (K->(P&K)))) in ((((iden & K->K) & (r & K->K)) . ((iden & K->K) . (K->(P&K)))) + ^((P&K)->K))) }
k470: check c470 for 4
assert c471 { (all x: A | some x.((((iden & A->A) & r) . ((iden & A->A) . (A->P))) + ^(P->A))) implies (all x: K | some x.((((iden & K->K) & (r & K->K)) . ((iden & K->K) . (K->(P&K)))) + ^((P&K)->K))) }
k471: check c471 for 4
assert c472 { (((K->(P&K)) + (((P&K)->(P&K)) - (r & K->K))) & ~~(iden & K->K)) = (((A->P) + ((P->P) - r)) & ~~(iden & A->A)) & K->K }
k472: check c472 for 4
assert c473 { ((~(iden & K->K) - ((P&K)->(P&K))) & ((r & K->K) - (q & K->K))) in ((~(iden & A->A) - (P->P)) & (r - q)) }
k473: check c473 for 4
assert c474 { (((((P->P) & (iden & A->A)) . ((A->P) & (P->P))) - ((r & (A->P)) + (P->P))) in (P->P)) implies ((((((P&K)->(P&K)) & (iden & K->K)) . ((K->(P&K)) & ((P&K)->(P&K)))) - (((r & K->K) & (K->(P&K))) + ((P&K)->(P&K)))) in ((P&K)->(P&K))) }
k474: check c474 for 4
assert c475 { (no ((((P->P) & (iden & A->A)) . ((A->P) & (P->P))) - ((r & (A->P)) + (P->P))) & (P->P)) implies (no (((((P&K)->(P&K)) & (iden & K->K)) . ((K->(P&K)) & ((P&K)->(P&K)))) - (((r & K->K) & (K->(P&K))) + ((P&K)->(P&K)))) & ((P&K)->(P&K))) }
k475: check c475 for 4
assert c476 { (all x: A | lone x.((((P->A) . (iden & A->A)) & (A->P)) - (A->P))) implies (all x: K | lone x.(((((P&K)->K) . (iden & K->K)) & (K->(P&K))) - (K->(P&K)))) }
k476: check c476 for 4
assert c477 { ((((r & K->K) . (r & K->K)) & (iden & K->K)) & ((q & K->K) - (q & K->K))) = (((r . r) & (iden & A->A)) & (q - q)) & K->K }
k477: check c477 for 4
assert c478 { ((((P->A) & ~q) & (~(P->A) - ~r)) in (((r & r) . ~(iden & A->A)) . (~r - (P->A)))) implies (((((P&K)->K) & ~(q & K->K)) & (~((P&K)->K) - ~(r & K->K))) in ((((r & K->K) & (r & K->K)) . ~(iden & K->K)) . (~(r & K->K) - ((P&K)->K)))) }
k478: check c478 for 4
assert c479 { (all x: A | some x.(((r & r) . ~(iden & A->A)) . (~r - (P->A)))) implies (all x: K | some x.((((r & K->K) & (r & K->K)) . ~(iden & K->K)) . (~(r & K->K) - ((P&K)->K)))) }
k479: check c479 for 4
