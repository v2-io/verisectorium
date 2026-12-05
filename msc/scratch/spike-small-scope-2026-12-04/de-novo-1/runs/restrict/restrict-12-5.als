sig A { r, q: set A }
sig P in A {}
sig K in A {}
assert c0 { ((((r & K->K) & ((P&K)->K)) & ((P&K)->K)) + (((iden & K->K) & ((P&K)->K)) & ((P&K)->(P&K)))) = (((r & (P->A)) & (P->A)) + (((iden & A->A) & (P->A)) & (P->P))) & K->K }
k0: check c0 for 5
assert c1 { (((iden & K->K) - ((r & K->K) - (r & K->K))) - ((((P&K)->K) & (r & K->K)) - ((K->(P&K)) & (K->(P&K))))) in (((iden & A->A) - (r - r)) - (((P->A) & r) - ((A->P) & (A->P)))) }
k1: check c1 for 5
assert c2 { (^~(r - (P->A)) in ((((iden & A->A) & q) + ~(P->P)) & ~((P->P) - q))) implies (^~((r & K->K) - ((P&K)->K)) in ((((iden & K->K) & (q & K->K)) + ~((P&K)->(P&K))) & ~(((P&K)->(P&K)) - (q & K->K)))) }
k2: check c2 for 5
assert c3 { (no ^~(r - (P->A)) & ((((iden & A->A) & q) + ~(P->P)) & ~((P->P) - q))) implies (no ^~((r & K->K) - ((P&K)->K)) & ((((iden & K->K) & (q & K->K)) + ~((P&K)->(P&K))) & ~(((P&K)->(P&K)) - (q & K->K)))) }
k3: check c3 for 5
assert c4 { (all x: A | lone x.((^(P->A) . (q & q)) . (((iden & A->A) + (P->A)) + (r . (P->P))))) implies (all x: K | lone x.((^((P&K)->K) . ((q & K->K) & (q & K->K))) . (((iden & K->K) + ((P&K)->K)) + ((r & K->K) . ((P&K)->(P&K)))))) }
k4: check c4 for 5
assert c5 { ((~(q & K->K) . ((iden & K->K) . ((P&K)->(P&K)))) . (((K->(P&K)) & ((P&K)->(P&K))) - ~(r & K->K))) = ((~q . ((iden & A->A) . (P->P))) . (((A->P) & (P->P)) - ~r)) & K->K }
k5: check c5 for 5
assert c6 { ((q & ((r + q) & (q + (P->A)))) in (((^(A->P) + (iden & A->A)) - ((P->P) + (P->A))) - ((P->P) - ((P->P) & (A->P))))) implies (((q & K->K) & (((r & K->K) + (q & K->K)) & ((q & K->K) + ((P&K)->K)))) in (((^(K->(P&K)) + (iden & K->K)) - (((P&K)->(P&K)) + ((P&K)->K))) - (((P&K)->(P&K)) - (((P&K)->(P&K)) & (K->(P&K)))))) }
k6: check c6 for 5
assert c7 { (all x: A | some x.(((^(A->P) + (iden & A->A)) - ((P->P) + (P->A))) - ((P->P) - ((P->P) & (A->P))))) implies (all x: K | some x.(((^(K->(P&K)) + (iden & K->K)) - (((P&K)->(P&K)) + ((P&K)->K))) - (((P&K)->(P&K)) - (((P&K)->(P&K)) & (K->(P&K)))))) }
k7: check c7 for 5
assert c8 { ((K->(P&K)) + (~(r & K->K) & (K->(P&K)))) = ((A->P) + (~r & (A->P))) & K->K }
k8: check c8 for 5
assert c9 { (q & K->K) in q }
k9: check c9 for 5
assert c10 { (^((r . r) . ((A->P) & r)) in ((P->P) & ~((A->P) & q))) implies (^(((r & K->K) . (r & K->K)) . ((K->(P&K)) & (r & K->K))) in (((P&K)->(P&K)) & ~((K->(P&K)) & (q & K->K)))) }
k10: check c10 for 5
assert c11 { (no ^((r . r) . ((A->P) & r)) & ((P->P) & ~((A->P) & q))) implies (no ^(((r & K->K) . (r & K->K)) . ((K->(P&K)) & (r & K->K))) & (((P&K)->(P&K)) & ~((K->(P&K)) & (q & K->K)))) }
k11: check c11 for 5
assert c12 { (all x: A | lone x.^(((P->P) . (iden & A->A)) + (iden & A->A))) implies (all x: K | lone x.^((((P&K)->(P&K)) . (iden & K->K)) + (iden & K->K))) }
k12: check c12 for 5
assert c13 { (((^(q & K->K) + (iden & K->K)) & ^((P&K)->K)) . (^(r & K->K) . (((P&K)->K) & (r & K->K)))) = (((^q + (iden & A->A)) & ^(P->A)) . (^r . ((P->A) & r))) & K->K }
k13: check c13 for 5
assert c14 { (((((P->A) & (A->P)) - (P->A)) - (P->P)) in ~^(^(P->P) + (iden & A->A))) implies ((((((P&K)->K) & (K->(P&K))) - ((P&K)->K)) - ((P&K)->(P&K))) in ~^(^((P&K)->(P&K)) + (iden & K->K))) }
k14: check c14 for 5
assert c15 { (all x: A | some x.~^(^(P->P) + (iden & A->A))) implies (all x: K | some x.~^(^((P&K)->(P&K)) + (iden & K->K))) }
k15: check c15 for 5
assert c16 { (iden & K->K) = (iden & A->A) & K->K }
k16: check c16 for 5
assert c17 { ^(((q & K->K) - (r & K->K)) . (((P&K)->K) & ((P&K)->(P&K)))) in ^((q - r) . ((P->A) & (P->P))) }
k17: check c17 for 5
assert c18 { ((((q . r) . ~(iden & A->A)) . (((P->P) & (P->P)) - (r - r))) in q) implies (((((q & K->K) . (r & K->K)) . ~(iden & K->K)) . ((((P&K)->(P&K)) & ((P&K)->(P&K))) - ((r & K->K) - (r & K->K)))) in (q & K->K)) }
k18: check c18 for 5
assert c19 { (no (((q . r) . ~(iden & A->A)) . (((P->P) & (P->P)) - (r - r))) & q) implies (no ((((q & K->K) . (r & K->K)) . ~(iden & K->K)) . ((((P&K)->(P&K)) & ((P&K)->(P&K))) - ((r & K->K) - (r & K->K)))) & (q & K->K)) }
k19: check c19 for 5
assert c20 { (all x: A | lone x.(P->P)) implies (all x: K | lone x.((P&K)->(P&K))) }
k20: check c20 for 5
assert c21 { ^(^(((P&K)->K) . ((P&K)->(P&K))) + (iden & K->K)) = ^(^((P->A) . (P->P)) + (iden & A->A)) & K->K }
k21: check c21 for 5
assert c22 { ((~((P->A) & (P->P)) & ((r - (P->A)) - r)) in ((((iden & A->A) & (iden & A->A)) - ((A->P) - (P->A))) & (^((P->P) . (iden & A->A)) + (iden & A->A)))) implies ((~(((P&K)->K) & ((P&K)->(P&K))) & (((r & K->K) - ((P&K)->K)) - (r & K->K))) in ((((iden & K->K) & (iden & K->K)) - ((K->(P&K)) - ((P&K)->K))) & (^(((P&K)->(P&K)) . (iden & K->K)) + (iden & K->K)))) }
k22: check c22 for 5
assert c23 { (all x: A | some x.((((iden & A->A) & (iden & A->A)) - ((A->P) - (P->A))) & (^((P->P) . (iden & A->A)) + (iden & A->A)))) implies (all x: K | some x.((((iden & K->K) & (iden & K->K)) - ((K->(P&K)) - ((P&K)->K))) & (^(((P&K)->(P&K)) . (iden & K->K)) + (iden & K->K)))) }
k23: check c23 for 5
assert c24 { (~~((P&K)->(P&K)) & (r & K->K)) = (~~(P->P) & r) & K->K }
k24: check c24 for 5
assert c25 { (^(^((P&K)->K) + (iden & K->K)) - ((P&K)->(P&K))) in (^(^(P->A) + (iden & A->A)) - (P->P)) }
k25: check c25 for 5
assert c26 { (((((P->A) . (iden & A->A)) + ^(P->A)) & (^(P->A) . (r + (P->A)))) in (A->P)) implies ((((((P&K)->K) . (iden & K->K)) + ^((P&K)->K)) & (^((P&K)->K) . ((r & K->K) + ((P&K)->K)))) in (K->(P&K))) }
k26: check c26 for 5
assert c27 { (no ((((P->A) . (iden & A->A)) + ^(P->A)) & (^(P->A) . (r + (P->A)))) & (A->P)) implies (no (((((P&K)->K) . (iden & K->K)) + ^((P&K)->K)) & (^((P&K)->K) . ((r & K->K) + ((P&K)->K)))) & (K->(P&K))) }
k27: check c27 for 5
assert c28 { (all x: A | lone x.((P->P) & (P->P))) implies (all x: K | lone x.(((P&K)->(P&K)) & ((P&K)->(P&K)))) }
k28: check c28 for 5
assert c29 { ~(^(K->(P&K)) + (iden & K->K)) = ~(^(A->P) + (iden & A->A)) & K->K }
k29: check c29 for 5
assert c30 { (~((P->A) & r) in (~((P->A) . q) . (((iden & A->A) & (iden & A->A)) + (P->A)))) implies (~(((P&K)->K) & (r & K->K)) in (~(((P&K)->K) . (q & K->K)) . (((iden & K->K) & (iden & K->K)) + ((P&K)->K)))) }
k30: check c30 for 5
assert c31 { (all x: A | some x.(~((P->A) . q) . (((iden & A->A) & (iden & A->A)) + (P->A)))) implies (all x: K | some x.(~(((P&K)->K) . (q & K->K)) . (((iden & K->K) & (iden & K->K)) + ((P&K)->K)))) }
k31: check c31 for 5
assert c32 { (r & K->K) = r & K->K }
k32: check c32 for 5
assert c33 { ((iden & K->K) & ~~(K->(P&K))) in ((iden & A->A) & ~~(A->P)) }
k33: check c33 for 5
assert c34 { ((((r . q) . (A->P)) . ((q . (A->P)) . ((P->P) - q))) in ~(((P->P) + (A->P)) - ~(A->P))) implies (((((r & K->K) . (q & K->K)) . (K->(P&K))) . (((q & K->K) . (K->(P&K))) . (((P&K)->(P&K)) - (q & K->K)))) in ~((((P&K)->(P&K)) + (K->(P&K))) - ~(K->(P&K)))) }
k34: check c34 for 5
assert c35 { (no (((r . q) . (A->P)) . ((q . (A->P)) . ((P->P) - q))) & ~(((P->P) + (A->P)) - ~(A->P))) implies (no ((((r & K->K) . (q & K->K)) . (K->(P&K))) . (((q & K->K) . (K->(P&K))) . (((P&K)->(P&K)) - (q & K->K)))) & ~((((P&K)->(P&K)) + (K->(P&K))) - ~(K->(P&K)))) }
k35: check c35 for 5
assert c36 { (all x: A | lone x.^~^(P->P)) implies (all x: K | lone x.^~^((P&K)->(P&K))) }
k36: check c36 for 5
assert c37 { (^^(K->(P&K)) - (r & K->K)) = (^^(A->P) - r) & K->K }
k37: check c37 for 5
assert c38 { (((q - q) & (A->P)) in ((((A->P) - (P->P)) . ~(A->P)) & (^(P->P) + (^r + (iden & A->A))))) implies ((((q & K->K) - (q & K->K)) & (K->(P&K))) in ((((K->(P&K)) - ((P&K)->(P&K))) . ~(K->(P&K))) & (^((P&K)->(P&K)) + (^(r & K->K) + (iden & K->K))))) }
k38: check c38 for 5
assert c39 { (all x: A | some x.((((A->P) - (P->P)) . ~(A->P)) & (^(P->P) + (^r + (iden & A->A))))) implies (all x: K | some x.((((K->(P&K)) - ((P&K)->(P&K))) . ~(K->(P&K))) & (^((P&K)->(P&K)) + (^(r & K->K) + (iden & K->K))))) }
k39: check c39 for 5
assert c40 { (((P&K)->(P&K)) + ~((P&K)->K)) = ((P->P) + ~(P->A)) & K->K }
k40: check c40 for 5
assert c41 { ((P&K)->K) in (P->A) }
k41: check c41 for 5
assert c42 { (^(((P->P) + q) + (A->P)) in (P->P)) implies (^((((P&K)->(P&K)) + (q & K->K)) + (K->(P&K))) in ((P&K)->(P&K))) }
k42: check c42 for 5
assert c43 { (no ^(((P->P) + q) + (A->P)) & (P->P)) implies (no ^((((P&K)->(P&K)) + (q & K->K)) + (K->(P&K))) & ((P&K)->(P&K))) }
k43: check c43 for 5
assert c44 { (all x: A | lone x.((P->P) + (P->P))) implies (all x: K | lone x.(((P&K)->(P&K)) + ((P&K)->(P&K)))) }
k44: check c44 for 5
assert c45 { ^^~(K->(P&K)) = ^^~(A->P) & K->K }
k45: check c45 for 5
assert c46 { (~~(P->P) in (((A->P) - (q & r)) . ~(P->A))) implies (~~((P&K)->(P&K)) in (((K->(P&K)) - ((q & K->K) & (r & K->K))) . ~((P&K)->K))) }
k46: check c46 for 5
assert c47 { (all x: A | some x.(((A->P) - (q & r)) . ~(P->A))) implies (all x: K | some x.(((K->(P&K)) - ((q & K->K) & (r & K->K))) . ~((P&K)->K))) }
k47: check c47 for 5
assert c48 { (((P&K)->(P&K)) - (r & K->K)) = ((P->P) - r) & K->K }
k48: check c48 for 5
assert c49 { (^~((q & K->K) . (iden & K->K)) + (iden & K->K)) in (^~(q . (iden & A->A)) + (iden & A->A)) }
k49: check c49 for 5
assert c50 { (((((P->A) - (P->A)) - ((iden & A->A) & (iden & A->A))) . (q + (iden & A->A))) in q) implies ((((((P&K)->K) - ((P&K)->K)) - ((iden & K->K) & (iden & K->K))) . ((q & K->K) + (iden & K->K))) in (q & K->K)) }
k50: check c50 for 5
assert c51 { (no ((((P->A) - (P->A)) - ((iden & A->A) & (iden & A->A))) . (q + (iden & A->A))) & q) implies (no (((((P&K)->K) - ((P&K)->K)) - ((iden & K->K) & (iden & K->K))) . ((q & K->K) + (iden & K->K))) & (q & K->K)) }
k51: check c51 for 5
assert c52 { (all x: A | lone x.((~r + (P->A)) . ((q - q) - (iden & A->A)))) implies (all x: K | lone x.((~(r & K->K) + ((P&K)->K)) . (((q & K->K) - (q & K->K)) - (iden & K->K)))) }
k52: check c52 for 5
assert c53 { (^(((q & K->K) - (r & K->K)) + ((iden & K->K) - (q & K->K))) + (iden & K->K)) = (^((q - r) + ((iden & A->A) - q)) + (iden & A->A)) & K->K }
k53: check c53 for 5
assert c54 { ((P->A) in ((^(q . (A->P)) + (iden & A->A)) - r)) implies (((P&K)->K) in ((^((q & K->K) . (K->(P&K))) + (iden & K->K)) - (r & K->K))) }
k54: check c54 for 5
assert c55 { (all x: A | some x.((^(q . (A->P)) + (iden & A->A)) - r)) implies (all x: K | some x.((^((q & K->K) . (K->(P&K))) + (iden & K->K)) - (r & K->K))) }
k55: check c55 for 5
assert c56 { ((r & K->K) & (((P&K)->(P&K)) & ((iden & K->K) + (K->(P&K))))) = (r & ((P->P) & ((iden & A->A) + (A->P)))) & K->K }
k56: check c56 for 5
assert c57 { (^(((P&K)->K) & (r & K->K)) & ((P&K)->(P&K))) in (^((P->A) & r) & (P->P)) }
k57: check c57 for 5
assert c58 { (((((A->P) . (iden & A->A)) . ((P->A) & (P->P))) + (~(iden & A->A) - (P->P))) in ((r + r) - (P->A))) implies (((((K->(P&K)) . (iden & K->K)) . (((P&K)->K) & ((P&K)->(P&K)))) + (~(iden & K->K) - ((P&K)->(P&K)))) in (((r & K->K) + (r & K->K)) - ((P&K)->K))) }
k58: check c58 for 5
assert c59 { (no ((((A->P) . (iden & A->A)) . ((P->A) & (P->P))) + (~(iden & A->A) - (P->P))) & ((r + r) - (P->A))) implies (no ((((K->(P&K)) . (iden & K->K)) . (((P&K)->K) & ((P&K)->(P&K)))) + (~(iden & K->K) - ((P&K)->(P&K)))) & (((r & K->K) + (r & K->K)) - ((P&K)->K))) }
k59: check c59 for 5
assert c60 { (all x: A | lone x.((^((iden & A->A) - (P->A)) + (iden & A->A)) - (q & ((iden & A->A) & (P->A))))) implies (all x: K | lone x.((^((iden & K->K) - ((P&K)->K)) + (iden & K->K)) - ((q & K->K) & ((iden & K->K) & ((P&K)->K))))) }
k60: check c60 for 5
assert c61 { (((((P&K)->(P&K)) + (iden & K->K)) . ~((P&K)->K)) . (~((P&K)->K) & (r & K->K))) = ((((P->P) + (iden & A->A)) . ~(P->A)) . (~(P->A) & r)) & K->K }
k61: check c61 for 5
assert c62 { (((P->P) & (q + (P->A))) in (((P->P) . q) . (((iden & A->A) + r) - ~(iden & A->A)))) implies ((((P&K)->(P&K)) & ((q & K->K) + ((P&K)->K))) in ((((P&K)->(P&K)) . (q & K->K)) . (((iden & K->K) + (r & K->K)) - ~(iden & K->K)))) }
k62: check c62 for 5
assert c63 { (all x: A | some x.(((P->P) . q) . (((iden & A->A) + r) - ~(iden & A->A)))) implies (all x: K | some x.((((P&K)->(P&K)) . (q & K->K)) . (((iden & K->K) + (r & K->K)) - ~(iden & K->K)))) }
k63: check c63 for 5
assert c64 { ((r & K->K) & ~((q & K->K) + (q & K->K))) = (r & ~(q + q)) & K->K }
k64: check c64 for 5
assert c65 { ((((r & K->K) & (r & K->K)) . (((P&K)->(P&K)) . (q & K->K))) + ^(^(r & K->K) + (iden & K->K))) in (((r & r) . ((P->P) . q)) + ^(^r + (iden & A->A))) }
k65: check c65 for 5
assert c66 { (~(~(iden & A->A) & ~(A->P)) in (A->P)) implies (~(~(iden & K->K) & ~(K->(P&K))) in (K->(P&K))) }
k66: check c66 for 5
assert c67 { (no ~(~(iden & A->A) & ~(A->P)) & (A->P)) implies (no ~(~(iden & K->K) & ~(K->(P&K))) & (K->(P&K))) }
k67: check c67 for 5
assert c68 { (all x: A | lone x.((^(iden & A->A) & (P->A)) . (((P->A) . r) + (r - (A->P))))) implies (all x: K | lone x.((^(iden & K->K) & ((P&K)->K)) . ((((P&K)->K) . (r & K->K)) + ((r & K->K) - (K->(P&K)))))) }
k68: check c68 for 5
assert c69 { ((^((iden & K->K) - (q & K->K)) + (iden & K->K)) & ((((P&K)->(P&K)) - ((P&K)->K)) - ~(K->(P&K)))) = ((^((iden & A->A) - q) + (iden & A->A)) & (((P->P) - (P->A)) - ~(A->P))) & K->K }
k69: check c69 for 5
assert c70 { (((((iden & A->A) + r) & (r & (A->P))) + q) in ^(((P->A) - r) - ((P->A) & (P->P)))) implies (((((iden & K->K) + (r & K->K)) & ((r & K->K) & (K->(P&K)))) + (q & K->K)) in ^((((P&K)->K) - (r & K->K)) - (((P&K)->K) & ((P&K)->(P&K))))) }
k70: check c70 for 5
assert c71 { (all x: A | some x.^(((P->A) - r) - ((P->A) & (P->P)))) implies (all x: K | some x.^((((P&K)->K) - (r & K->K)) - (((P&K)->K) & ((P&K)->(P&K))))) }
k71: check c71 for 5
assert c72 { ((P&K)->K) = (P->A) & K->K }
k72: check c72 for 5
assert c73 { (((K->(P&K)) & ((P&K)->K)) & (q & K->K)) in (((A->P) & (P->A)) & q) }
k73: check c73 for 5
assert c74 { ((iden & A->A) in (((q - (A->P)) + (A->P)) + (P->A))) implies ((iden & K->K) in ((((q & K->K) - (K->(P&K))) + (K->(P&K))) + ((P&K)->K))) }
k74: check c74 for 5
assert c75 { (no (iden & A->A) & (((q - (A->P)) + (A->P)) + (P->A))) implies (no (iden & K->K) & ((((q & K->K) - (K->(P&K))) + (K->(P&K))) + ((P&K)->K))) }
k75: check c75 for 5
assert c76 { (all x: A | lone x.(^^(P->A) . (P->P))) implies (all x: K | lone x.(^^((P&K)->K) . ((P&K)->(P&K)))) }
k76: check c76 for 5
assert c77 { (((^(q & K->K) + (iden & K->K)) . ((q & K->K) + ((P&K)->K))) & (^(q & K->K) & ((iden & K->K) & (K->(P&K))))) = (((^q + (iden & A->A)) . (q + (P->A))) & (^q & ((iden & A->A) & (A->P)))) & K->K }
k77: check c77 for 5
assert c78 { (((A->P) - (~(P->A) - (P->A))) in ^(iden & A->A)) implies (((K->(P&K)) - (~((P&K)->K) - ((P&K)->K))) in ^(iden & K->K)) }
k78: check c78 for 5
assert c79 { (all x: A | some x.^(iden & A->A)) implies (all x: K | some x.^(iden & K->K)) }
k79: check c79 for 5
assert c80 { (K->(P&K)) = (A->P) & K->K }
k80: check c80 for 5
assert c81 { ^~(((P&K)->K) - (K->(P&K))) in ^~((P->A) - (A->P)) }
k81: check c81 for 5
assert c82 { ((((^q + (iden & A->A)) + ((iden & A->A) - q)) . (q - ((A->P) & (P->P)))) in ((A->P) - ((P->A) - ((iden & A->A) + (P->A))))) implies ((((^(q & K->K) + (iden & K->K)) + ((iden & K->K) - (q & K->K))) . ((q & K->K) - ((K->(P&K)) & ((P&K)->(P&K))))) in ((K->(P&K)) - (((P&K)->K) - ((iden & K->K) + ((P&K)->K))))) }
k82: check c82 for 5
assert c83 { (no (((^q + (iden & A->A)) + ((iden & A->A) - q)) . (q - ((A->P) & (P->P)))) & ((A->P) - ((P->A) - ((iden & A->A) + (P->A))))) implies (no (((^(q & K->K) + (iden & K->K)) + ((iden & K->K) - (q & K->K))) . ((q & K->K) - ((K->(P&K)) & ((P&K)->(P&K))))) & ((K->(P&K)) - (((P&K)->K) - ((iden & K->K) + ((P&K)->K))))) }
k83: check c83 for 5
assert c84 { (all x: A | lone x.~(iden & A->A)) implies (all x: K | lone x.~(iden & K->K)) }
k84: check c84 for 5
assert c85 { (^(^((P&K)->(P&K)) & (((P&K)->(P&K)) - (K->(P&K)))) + (iden & K->K)) = (^(^(P->P) & ((P->P) - (A->P))) + (iden & A->A)) & K->K }
k85: check c85 for 5
assert c86 { ((((r + q) - (iden & A->A)) + ((r & q) & ((iden & A->A) - (P->A)))) in ^(((A->P) . r) . ((P->A) . (iden & A->A)))) implies (((((r & K->K) + (q & K->K)) - (iden & K->K)) + (((r & K->K) & (q & K->K)) & ((iden & K->K) - ((P&K)->K)))) in ^(((K->(P&K)) . (r & K->K)) . (((P&K)->K) . (iden & K->K)))) }
k86: check c86 for 5
assert c87 { (all x: A | some x.^(((A->P) . r) . ((P->A) . (iden & A->A)))) implies (all x: K | some x.^(((K->(P&K)) . (r & K->K)) . (((P&K)->K) . (iden & K->K)))) }
k87: check c87 for 5
assert c88 { (iden & K->K) = (iden & A->A) & K->K }
k88: check c88 for 5
assert c89 { ^~((iden & K->K) & (K->(P&K))) in ^~((iden & A->A) & (A->P)) }
k89: check c89 for 5
assert c90 { (((A->P) . (((A->P) . (iden & A->A)) . ~(iden & A->A))) in (P->P)) implies (((K->(P&K)) . (((K->(P&K)) . (iden & K->K)) . ~(iden & K->K))) in ((P&K)->(P&K))) }
k90: check c90 for 5
assert c91 { (no ((A->P) . (((A->P) . (iden & A->A)) . ~(iden & A->A))) & (P->P)) implies (no ((K->(P&K)) . (((K->(P&K)) . (iden & K->K)) . ~(iden & K->K))) & ((P&K)->(P&K))) }
k91: check c91 for 5
assert c92 { (all x: A | lone x.((((iden & A->A) + (P->A)) . ((A->P) - (P->A))) - ((q + (iden & A->A)) - ((A->P) + (P->A))))) implies (all x: K | lone x.((((iden & K->K) + ((P&K)->K)) . ((K->(P&K)) - ((P&K)->K))) - (((q & K->K) + (iden & K->K)) - ((K->(P&K)) + ((P&K)->K))))) }
k92: check c92 for 5
assert c93 { (((^(iden & K->K) + (iden & K->K)) . ((iden & K->K) . (r & K->K))) + ~(K->(P&K))) = (((^(iden & A->A) + (iden & A->A)) . ((iden & A->A) . r)) + ~(A->P)) & K->K }
k93: check c93 for 5
assert c94 { (((r + (q - (P->P))) & ((r - (iden & A->A)) & (P->A))) in (^~((A->P) - (iden & A->A)) + (iden & A->A))) implies ((((r & K->K) + ((q & K->K) - ((P&K)->(P&K)))) & (((r & K->K) - (iden & K->K)) & ((P&K)->K))) in (^~((K->(P&K)) - (iden & K->K)) + (iden & K->K))) }
k94: check c94 for 5
assert c95 { (all x: A | some x.(^~((A->P) - (iden & A->A)) + (iden & A->A))) implies (all x: K | some x.(^~((K->(P&K)) - (iden & K->K)) + (iden & K->K))) }
k95: check c95 for 5
assert c96 { ((P&K)->K) = (P->A) & K->K }
k96: check c96 for 5
assert c97 { ~(((r & K->K) - (K->(P&K))) . (^((P&K)->K) + (iden & K->K))) in ~((r - (A->P)) . (^(P->A) + (iden & A->A))) }
k97: check c97 for 5
assert c98 { (~(((iden & A->A) - (A->P)) - (A->P)) in (A->P)) implies (~(((iden & K->K) - (K->(P&K))) - (K->(P&K))) in (K->(P&K))) }
k98: check c98 for 5
assert c99 { (no ~(((iden & A->A) - (A->P)) - (A->P)) & (A->P)) implies (no ~(((iden & K->K) - (K->(P&K))) - (K->(P&K))) & (K->(P&K))) }
k99: check c99 for 5
assert c100 { (all x: A | lone x.(P->P)) implies (all x: K | lone x.((P&K)->(P&K))) }
k100: check c100 for 5
assert c101 { ^~((P&K)->K) = ^~(P->A) & K->K }
k101: check c101 for 5
assert c102 { ((P->A) in ((^^(A->P) + (iden & A->A)) . (((A->P) + (A->P)) & ((A->P) & (P->P))))) implies (((P&K)->K) in ((^^(K->(P&K)) + (iden & K->K)) . (((K->(P&K)) + (K->(P&K))) & ((K->(P&K)) & ((P&K)->(P&K)))))) }
k102: check c102 for 5
assert c103 { (all x: A | some x.((^^(A->P) + (iden & A->A)) . (((A->P) + (A->P)) & ((A->P) & (P->P))))) implies (all x: K | some x.((^^(K->(P&K)) + (iden & K->K)) . (((K->(P&K)) + (K->(P&K))) & ((K->(P&K)) & ((P&K)->(P&K)))))) }
k103: check c103 for 5
assert c104 { ((((r & K->K) - ((P&K)->K)) - ((r & K->K) + (K->(P&K)))) - ((P&K)->(P&K))) = (((r - (P->A)) - (r + (A->P))) - (P->P)) & K->K }
k104: check c104 for 5
assert c105 { ((((q & K->K) + ((P&K)->(P&K))) . ((iden & K->K) . (K->(P&K)))) . ^(((P&K)->K) & (r & K->K))) in (((q + (P->P)) . ((iden & A->A) . (A->P))) . ^((P->A) & r)) }
k105: check c105 for 5
assert c106 { (r in ~(iden & A->A)) implies ((r & K->K) in ~(iden & K->K)) }
k106: check c106 for 5
assert c107 { (no r & ~(iden & A->A)) implies (no (r & K->K) & ~(iden & K->K)) }
k107: check c107 for 5
assert c108 { (all x: A | lone x.(((q - (P->P)) - ((iden & A->A) + (P->A))) + q)) implies (all x: K | lone x.((((q & K->K) - ((P&K)->(P&K))) - ((iden & K->K) + ((P&K)->K))) + (q & K->K))) }
k108: check c108 for 5
assert c109 { (((((P&K)->(P&K)) . (K->(P&K))) . ^((P&K)->(P&K))) . (^((P&K)->(P&K)) + (iden & K->K))) = ((((P->P) . (A->P)) . ^(P->P)) . (^(P->P) + (iden & A->A))) & K->K }
k109: check c109 for 5
assert c110 { ((A->P) in (((P->A) - ~(A->P)) & ((q . q) . ~q))) implies ((K->(P&K)) in ((((P&K)->K) - ~(K->(P&K))) & (((q & K->K) . (q & K->K)) . ~(q & K->K)))) }
k110: check c110 for 5
assert c111 { (all x: A | some x.(((P->A) - ~(A->P)) & ((q . q) . ~q))) implies (all x: K | some x.((((P&K)->K) - ~(K->(P&K))) & (((q & K->K) . (q & K->K)) . ~(q & K->K)))) }
k111: check c111 for 5
assert c112 { ~(K->(P&K)) = ~(A->P) & K->K }
k112: check c112 for 5
assert c113 { (((K->(P&K)) . (q & K->K)) . ((((P&K)->K) . (iden & K->K)) . ^((P&K)->(P&K)))) in (((A->P) . q) . (((P->A) . (iden & A->A)) . ^(P->P))) }
k113: check c113 for 5
assert c114 { ((~((P->P) + (A->P)) . (r & ((P->P) - (P->P)))) in (P->P)) implies ((~(((P&K)->(P&K)) + (K->(P&K))) . ((r & K->K) & (((P&K)->(P&K)) - ((P&K)->(P&K))))) in ((P&K)->(P&K))) }
k114: check c114 for 5
assert c115 { (no (~((P->P) + (A->P)) . (r & ((P->P) - (P->P)))) & (P->P)) implies (no (~(((P&K)->(P&K)) + (K->(P&K))) . ((r & K->K) & (((P&K)->(P&K)) - ((P&K)->(P&K))))) & ((P&K)->(P&K))) }
k115: check c115 for 5
assert c116 { (all x: A | lone x.(~(^(P->A) + (iden & A->A)) & (((iden & A->A) + (A->P)) . ^(P->A)))) implies (all x: K | lone x.(~(^((P&K)->K) + (iden & K->K)) & (((iden & K->K) + (K->(P&K))) . ^((P&K)->K)))) }
k116: check c116 for 5
assert c117 { (((P&K)->(P&K)) . ~((P&K)->(P&K))) = ((P->P) . ~(P->P)) & K->K }
k117: check c117 for 5
assert c118 { ((((r - r) & ~(A->P)) + (((P->A) - (P->P)) - ((P->P) - (P->A)))) in ((q - (q & q)) & (((P->P) & r) . (^(P->P) + (iden & A->A))))) implies (((((r & K->K) - (r & K->K)) & ~(K->(P&K))) + ((((P&K)->K) - ((P&K)->(P&K))) - (((P&K)->(P&K)) - ((P&K)->K)))) in (((q & K->K) - ((q & K->K) & (q & K->K))) & ((((P&K)->(P&K)) & (r & K->K)) . (^((P&K)->(P&K)) + (iden & K->K))))) }
k118: check c118 for 5
assert c119 { (all x: A | some x.((q - (q & q)) & (((P->P) & r) . (^(P->P) + (iden & A->A))))) implies (all x: K | some x.(((q & K->K) - ((q & K->K) & (q & K->K))) & ((((P&K)->(P&K)) & (r & K->K)) . (^((P&K)->(P&K)) + (iden & K->K))))) }
k119: check c119 for 5
assert c120 { ((P&K)->(P&K)) = (P->P) & K->K }
k120: check c120 for 5
assert c121 { ~(((q & K->K) & (q & K->K)) + (^(iden & K->K) + (iden & K->K))) in ~((q & q) + (^(iden & A->A) + (iden & A->A))) }
k121: check c121 for 5
assert c122 { ((((r + (iden & A->A)) & ((A->P) + (P->A))) & ~(P->P)) in (P->A)) implies (((((r & K->K) + (iden & K->K)) & ((K->(P&K)) + ((P&K)->K))) & ~((P&K)->(P&K))) in ((P&K)->K)) }
k122: check c122 for 5
assert c123 { (no (((r + (iden & A->A)) & ((A->P) + (P->A))) & ~(P->P)) & (P->A)) implies (no ((((r & K->K) + (iden & K->K)) & ((K->(P&K)) + ((P&K)->K))) & ~((P&K)->(P&K))) & ((P&K)->K)) }
k123: check c123 for 5
assert c124 { (all x: A | lone x.(iden & A->A)) implies (all x: K | lone x.(iden & K->K)) }
k124: check c124 for 5
assert c125 { (^(^((P&K)->(P&K)) + (iden & K->K)) . (r & K->K)) = (^(^(P->P) + (iden & A->A)) . r) & K->K }
k125: check c125 for 5
assert c126 { ((~((A->P) - r) & ((P->P) + ((iden & A->A) - (P->A)))) in (((q . (iden & A->A)) . ((P->P) . q)) + (P->P))) implies ((~((K->(P&K)) - (r & K->K)) & (((P&K)->(P&K)) + ((iden & K->K) - ((P&K)->K)))) in ((((q & K->K) . (iden & K->K)) . (((P&K)->(P&K)) . (q & K->K))) + ((P&K)->(P&K)))) }
k126: check c126 for 5
assert c127 { (all x: A | some x.(((q . (iden & A->A)) . ((P->P) . q)) + (P->P))) implies (all x: K | some x.((((q & K->K) . (iden & K->K)) . (((P&K)->(P&K)) . (q & K->K))) + ((P&K)->(P&K)))) }
k127: check c127 for 5
assert c128 { ((P&K)->(P&K)) = (P->P) & K->K }
k128: check c128 for 5
assert c129 { ((P&K)->(P&K)) in (P->P) }
k129: check c129 for 5
assert c130 { (((^(q - q) + (iden & A->A)) . (((iden & A->A) - r) - (r + r))) in ~(~q - (iden & A->A))) implies (((^((q & K->K) - (q & K->K)) + (iden & K->K)) . (((iden & K->K) - (r & K->K)) - ((r & K->K) + (r & K->K)))) in ~(~(q & K->K) - (iden & K->K))) }
k130: check c130 for 5
assert c131 { (no ((^(q - q) + (iden & A->A)) . (((iden & A->A) - r) - (r + r))) & ~(~q - (iden & A->A))) implies (no ((^((q & K->K) - (q & K->K)) + (iden & K->K)) . (((iden & K->K) - (r & K->K)) - ((r & K->K) + (r & K->K)))) & ~(~(q & K->K) - (iden & K->K))) }
k131: check c131 for 5
assert c132 { (all x: A | lone x.(r . ^(iden & A->A))) implies (all x: K | lone x.((r & K->K) . ^(iden & K->K))) }
k132: check c132 for 5
assert c133 { (((((P&K)->(P&K)) . (iden & K->K)) . ((iden & K->K) . (iden & K->K))) - (iden & K->K)) = ((((P->P) . (iden & A->A)) . ((iden & A->A) . (iden & A->A))) - (iden & A->A)) & K->K }
k133: check c133 for 5
assert c134 { (~((P->P) + ((A->P) + q)) in (^((q - (P->P)) - (A->P)) + (iden & A->A))) implies (~(((P&K)->(P&K)) + ((K->(P&K)) + (q & K->K))) in (^(((q & K->K) - ((P&K)->(P&K))) - (K->(P&K))) + (iden & K->K))) }
k134: check c134 for 5
assert c135 { (all x: A | some x.(^((q - (P->P)) - (A->P)) + (iden & A->A))) implies (all x: K | some x.(^(((q & K->K) - ((P&K)->(P&K))) - (K->(P&K))) + (iden & K->K))) }
k135: check c135 for 5
assert c136 { (K->(P&K)) = (A->P) & K->K }
k136: check c136 for 5
assert c137 { (((P&K)->K) . (((q & K->K) & (r & K->K)) + ((K->(P&K)) + (r & K->K)))) in ((P->A) . ((q & r) + ((A->P) + r))) }
k137: check c137 for 5
assert c138 { ((r + ((A->P) + (iden & A->A))) in (q - q)) implies (((r & K->K) + ((K->(P&K)) + (iden & K->K))) in ((q & K->K) - (q & K->K))) }
k138: check c138 for 5
assert c139 { (no (r + ((A->P) + (iden & A->A))) & (q - q)) implies (no ((r & K->K) + ((K->(P&K)) + (iden & K->K))) & ((q & K->K) - (q & K->K))) }
k139: check c139 for 5
assert c140 { (all x: A | lone x.((^^(P->P) + (iden & A->A)) . ((P->A) - (q + q)))) implies (all x: K | lone x.((^^((P&K)->(P&K)) + (iden & K->K)) . (((P&K)->K) - ((q & K->K) + (q & K->K))))) }
k140: check c140 for 5
assert c141 { (((((P&K)->K) - (iden & K->K)) + (q & K->K)) . (((iden & K->K) + (q & K->K)) & ((iden & K->K) & (K->(P&K))))) = ((((P->A) - (iden & A->A)) + q) . (((iden & A->A) + q) & ((iden & A->A) & (A->P)))) & K->K }
k141: check c141 for 5
assert c142 { (r in ((^q . (q . (iden & A->A))) - (A->P))) implies ((r & K->K) in ((^(q & K->K) . ((q & K->K) . (iden & K->K))) - (K->(P&K)))) }
k142: check c142 for 5
assert c143 { (all x: A | some x.((^q . (q . (iden & A->A))) - (A->P))) implies (all x: K | some x.((^(q & K->K) . ((q & K->K) . (iden & K->K))) - (K->(P&K)))) }
k143: check c143 for 5
assert c144 { (iden & K->K) = (iden & A->A) & K->K }
k144: check c144 for 5
assert c145 { (^((^((P&K)->(P&K)) + (iden & K->K)) . ^(r & K->K)) + (iden & K->K)) in (^((^(P->P) + (iden & A->A)) . ^r) + (iden & A->A)) }
k145: check c145 for 5
assert c146 { ((^(r . ((A->P) . (P->A))) + (iden & A->A)) in ~(A->P)) implies ((^((r & K->K) . ((K->(P&K)) . ((P&K)->K))) + (iden & K->K)) in ~(K->(P&K))) }
k146: check c146 for 5
assert c147 { (no (^(r . ((A->P) . (P->A))) + (iden & A->A)) & ~(A->P)) implies (no (^((r & K->K) . ((K->(P&K)) . ((P&K)->K))) + (iden & K->K)) & ~(K->(P&K))) }
k147: check c147 for 5
assert c148 { (all x: A | lone x.((A->P) & (r - q))) implies (all x: K | lone x.((K->(P&K)) & ((r & K->K) - (q & K->K)))) }
k148: check c148 for 5
assert c149 { ^(^(^(r & K->K) + (iden & K->K)) + (iden & K->K)) = ^(^(^r + (iden & A->A)) + (iden & A->A)) & K->K }
k149: check c149 for 5
assert c150 { ((q - (P->A)) in (((P->A) - r) + ^(q & r))) implies (((q & K->K) - ((P&K)->K)) in ((((P&K)->K) - (r & K->K)) + ^((q & K->K) & (r & K->K)))) }
k150: check c150 for 5
assert c151 { (all x: A | some x.(((P->A) - r) + ^(q & r))) implies (all x: K | some x.((((P&K)->K) - (r & K->K)) + ^((q & K->K) & (r & K->K)))) }
k151: check c151 for 5
assert c152 { (q & K->K) = q & K->K }
k152: check c152 for 5
assert c153 { ((q & K->K) . (r & K->K)) in (q . r) }
k153: check c153 for 5
assert c154 { (((^(P->A) . ((A->P) . r)) - (((P->P) - r) & ((P->P) & r))) in q) implies (((^((P&K)->K) . ((K->(P&K)) . (r & K->K))) - ((((P&K)->(P&K)) - (r & K->K)) & (((P&K)->(P&K)) & (r & K->K)))) in (q & K->K)) }
k154: check c154 for 5
assert c155 { (no ((^(P->A) . ((A->P) . r)) - (((P->P) - r) & ((P->P) & r))) & q) implies (no ((^((P&K)->K) . ((K->(P&K)) . (r & K->K))) - ((((P&K)->(P&K)) - (r & K->K)) & (((P&K)->(P&K)) & (r & K->K)))) & (q & K->K)) }
k155: check c155 for 5
assert c156 { (all x: A | lone x.^(((A->P) . r) . ((P->P) - r))) implies (all x: K | lone x.^(((K->(P&K)) . (r & K->K)) . (((P&K)->(P&K)) - (r & K->K)))) }
k156: check c156 for 5
assert c157 { ((^(iden & K->K) + (iden & K->K)) . (((K->(P&K)) + ((P&K)->(P&K))) . (((P&K)->K) + (iden & K->K)))) = ((^(iden & A->A) + (iden & A->A)) . (((A->P) + (P->P)) . ((P->A) + (iden & A->A)))) & K->K }
k157: check c157 for 5
assert c158 { (q in (((P->A) - q) . (((P->P) . (iden & A->A)) + ((iden & A->A) + (P->A))))) implies ((q & K->K) in ((((P&K)->K) - (q & K->K)) . ((((P&K)->(P&K)) . (iden & K->K)) + ((iden & K->K) + ((P&K)->K))))) }
k158: check c158 for 5
assert c159 { (all x: A | some x.(((P->A) - q) . (((P->P) . (iden & A->A)) + ((iden & A->A) + (P->A))))) implies (all x: K | some x.((((P&K)->K) - (q & K->K)) . ((((P&K)->(P&K)) . (iden & K->K)) + ((iden & K->K) + ((P&K)->K))))) }
k159: check c159 for 5
assert c160 { (r & K->K) = r & K->K }
k160: check c160 for 5
assert c161 { (^(((P&K)->(P&K)) + (q & K->K)) + (((P&K)->K) & ^(iden & K->K))) in (^((P->P) + q) + ((P->A) & ^(iden & A->A))) }
k161: check c161 for 5
assert c162 { ((^(~q - (P->A)) + (iden & A->A)) in ~((P->P) + ((A->P) - (iden & A->A)))) implies ((^(~(q & K->K) - ((P&K)->K)) + (iden & K->K)) in ~(((P&K)->(P&K)) + ((K->(P&K)) - (iden & K->K)))) }
k162: check c162 for 5
assert c163 { (no (^(~q - (P->A)) + (iden & A->A)) & ~((P->P) + ((A->P) - (iden & A->A)))) implies (no (^(~(q & K->K) - ((P&K)->K)) + (iden & K->K)) & ~(((P&K)->(P&K)) + ((K->(P&K)) - (iden & K->K)))) }
k163: check c163 for 5
assert c164 { (all x: A | lone x.(^(^(iden & A->A) + (r + (A->P))) + (iden & A->A))) implies (all x: K | lone x.(^(^(iden & K->K) + ((r & K->K) + (K->(P&K)))) + (iden & K->K))) }
k164: check c164 for 5
assert c165 { ((((r & K->K) - ((P&K)->K)) . (((P&K)->K) . (iden & K->K))) + ((((P&K)->(P&K)) - ((P&K)->(P&K))) + ((q & K->K) & (q & K->K)))) = (((r - (P->A)) . ((P->A) . (iden & A->A))) + (((P->P) - (P->P)) + (q & q))) & K->K }
k165: check c165 for 5
assert c166 { ((r - ((A->P) - (P->P))) in (((r + r) . ((P->P) + (P->P))) . r)) implies (((r & K->K) - ((K->(P&K)) - ((P&K)->(P&K)))) in ((((r & K->K) + (r & K->K)) . (((P&K)->(P&K)) + ((P&K)->(P&K)))) . (r & K->K))) }
k166: check c166 for 5
assert c167 { (all x: A | some x.(((r + r) . ((P->P) + (P->P))) . r)) implies (all x: K | some x.((((r & K->K) + (r & K->K)) . (((P&K)->(P&K)) + ((P&K)->(P&K)))) . (r & K->K))) }
k167: check c167 for 5
assert c168 { ((P&K)->(P&K)) = (P->P) & K->K }
k168: check c168 for 5
assert c169 { ((((q & K->K) . (r & K->K)) - (q & K->K)) - ((iden & K->K) - (((P&K)->(P&K)) & (q & K->K)))) in (((q . r) - q) - ((iden & A->A) - ((P->P) & q))) }
k169: check c169 for 5
assert c170 { ((((A->P) . (q . (P->A))) . ^(r - q)) in ((((P->P) & r) + (P->P)) & ((q + (iden & A->A)) - (iden & A->A)))) implies ((((K->(P&K)) . ((q & K->K) . ((P&K)->K))) . ^((r & K->K) - (q & K->K))) in (((((P&K)->(P&K)) & (r & K->K)) + ((P&K)->(P&K))) & (((q & K->K) + (iden & K->K)) - (iden & K->K)))) }
k170: check c170 for 5
assert c171 { (no (((A->P) . (q . (P->A))) . ^(r - q)) & ((((P->P) & r) + (P->P)) & ((q + (iden & A->A)) - (iden & A->A)))) implies (no (((K->(P&K)) . ((q & K->K) . ((P&K)->K))) . ^((r & K->K) - (q & K->K))) & (((((P&K)->(P&K)) & (r & K->K)) + ((P&K)->(P&K))) & (((q & K->K) + (iden & K->K)) - (iden & K->K)))) }
k171: check c171 for 5
assert c172 { (all x: A | lone x.(q . (^((A->P) + r) + (iden & A->A)))) implies (all x: K | lone x.((q & K->K) . (^((K->(P&K)) + (r & K->K)) + (iden & K->K)))) }
k172: check c172 for 5
assert c173 { (^(r & K->K) - ((P&K)->K)) = (^r - (P->A)) & K->K }
k173: check c173 for 5
assert c174 { ((P->P) in (^(P->P) & (((P->A) - r) + (P->A)))) implies (((P&K)->(P&K)) in (^((P&K)->(P&K)) & ((((P&K)->K) - (r & K->K)) + ((P&K)->K)))) }
k174: check c174 for 5
assert c175 { (all x: A | some x.(^(P->P) & (((P->A) - r) + (P->A)))) implies (all x: K | some x.(^((P&K)->(P&K)) & ((((P&K)->K) - (r & K->K)) + ((P&K)->K)))) }
k175: check c175 for 5
assert c176 { (r & K->K) = r & K->K }
k176: check c176 for 5
assert c177 { ^^((P&K)->(P&K)) in ^^(P->P) }
k177: check c177 for 5
assert c178 { ((~((P->A) & (P->P)) - ((iden & A->A) & ~(iden & A->A))) in ((P->P) & (P->A))) implies ((~(((P&K)->K) & ((P&K)->(P&K))) - ((iden & K->K) & ~(iden & K->K))) in (((P&K)->(P&K)) & ((P&K)->K))) }
k178: check c178 for 5
assert c179 { (no (~((P->A) & (P->P)) - ((iden & A->A) & ~(iden & A->A))) & ((P->P) & (P->A))) implies (no (~(((P&K)->K) & ((P&K)->(P&K))) - ((iden & K->K) & ~(iden & K->K))) & (((P&K)->(P&K)) & ((P&K)->K))) }
k179: check c179 for 5
assert c180 { (all x: A | lone x.((((iden & A->A) - q) & (^r + (iden & A->A))) - ~((iden & A->A) + (iden & A->A)))) implies (all x: K | lone x.((((iden & K->K) - (q & K->K)) & (^(r & K->K) + (iden & K->K))) - ~((iden & K->K) + (iden & K->K)))) }
k180: check c180 for 5
assert c181 { ^(((q & K->K) + (iden & K->K)) + ((q & K->K) . ((P&K)->(P&K)))) = ^((q + (iden & A->A)) + (q . (P->P))) & K->K }
k181: check c181 for 5
assert c182 { ((q & (((A->P) & (P->P)) & ((iden & A->A) & (iden & A->A)))) in ((^(P->P) - ((iden & A->A) - (iden & A->A))) . ((r . (P->A)) . ((P->P) - (P->P))))) implies (((q & K->K) & (((K->(P&K)) & ((P&K)->(P&K))) & ((iden & K->K) & (iden & K->K)))) in ((^((P&K)->(P&K)) - ((iden & K->K) - (iden & K->K))) . (((r & K->K) . ((P&K)->K)) . (((P&K)->(P&K)) - ((P&K)->(P&K)))))) }
k182: check c182 for 5
assert c183 { (all x: A | some x.((^(P->P) - ((iden & A->A) - (iden & A->A))) . ((r . (P->A)) . ((P->P) - (P->P))))) implies (all x: K | some x.((^((P&K)->(P&K)) - ((iden & K->K) - (iden & K->K))) . (((r & K->K) . ((P&K)->K)) . (((P&K)->(P&K)) - ((P&K)->(P&K)))))) }
k183: check c183 for 5
assert c184 { (iden & K->K) = (iden & A->A) & K->K }
k184: check c184 for 5
assert c185 { ~((((P&K)->(P&K)) . (q & K->K)) + (q & K->K)) in ~(((P->P) . q) + q) }
k185: check c185 for 5
assert c186 { (((P->A) - (A->P)) in r) implies ((((P&K)->K) - (K->(P&K))) in (r & K->K)) }
k186: check c186 for 5
assert c187 { (no ((P->A) - (A->P)) & r) implies (no (((P&K)->K) - (K->(P&K))) & (r & K->K)) }
k187: check c187 for 5
assert c188 { (all x: A | lone x.((((P->P) . r) . ((iden & A->A) . (P->A))) - q)) implies (all x: K | lone x.(((((P&K)->(P&K)) . (r & K->K)) . ((iden & K->K) . ((P&K)->K))) - (q & K->K))) }
k188: check c188 for 5
assert c189 { ((((iden & K->K) . (r & K->K)) - (iden & K->K)) - ~((K->(P&K)) - ((P&K)->K))) = ((((iden & A->A) . r) - (iden & A->A)) - ~((A->P) - (P->A))) & K->K }
k189: check c189 for 5
assert c190 { ((q + q) in (q . (((P->P) - (A->P)) . (r . (P->P))))) implies (((q & K->K) + (q & K->K)) in ((q & K->K) . ((((P&K)->(P&K)) - (K->(P&K))) . ((r & K->K) . ((P&K)->(P&K)))))) }
k190: check c190 for 5
assert c191 { (all x: A | some x.(q . (((P->P) - (A->P)) . (r . (P->P))))) implies (all x: K | some x.((q & K->K) . ((((P&K)->(P&K)) - (K->(P&K))) . ((r & K->K) . ((P&K)->(P&K)))))) }
k191: check c191 for 5
assert c192 { (((P&K)->(P&K)) + ~((q & K->K) & ((P&K)->(P&K)))) = ((P->P) + ~(q & (P->P))) & K->K }
k192: check c192 for 5
assert c193 { ((((q & K->K) . (q & K->K)) . (((P&K)->K) & (q & K->K))) . (^(r & K->K) + (iden & K->K))) in (((q . q) . ((P->A) & q)) . (^r + (iden & A->A))) }
k193: check c193 for 5
assert c194 { (((^q - q) . ~~(P->A)) in (q - (((A->P) & q) + ((iden & A->A) & (A->P))))) implies (((^(q & K->K) - (q & K->K)) . ~~((P&K)->K)) in ((q & K->K) - (((K->(P&K)) & (q & K->K)) + ((iden & K->K) & (K->(P&K)))))) }
k194: check c194 for 5
assert c195 { (no ((^q - q) . ~~(P->A)) & (q - (((A->P) & q) + ((iden & A->A) & (A->P))))) implies (no ((^(q & K->K) - (q & K->K)) . ~~((P&K)->K)) & ((q & K->K) - (((K->(P&K)) & (q & K->K)) + ((iden & K->K) & (K->(P&K)))))) }
k195: check c195 for 5
assert c196 { (all x: A | lone x.(~q + (~(P->P) . (r . (P->A))))) implies (all x: K | lone x.(~(q & K->K) + (~((P&K)->(P&K)) . ((r & K->K) . ((P&K)->K))))) }
k196: check c196 for 5
assert c197 { ((((iden & K->K) & (K->(P&K))) . ((q & K->K) - (r & K->K))) . ~(((P&K)->K) - ((P&K)->(P&K)))) = ((((iden & A->A) & (A->P)) . (q - r)) . ~((P->A) - (P->P))) & K->K }
k197: check c197 for 5
assert c198 { ((~r - ((iden & A->A) - ((P->A) & (A->P)))) in (((q - (iden & A->A)) . (q + (P->A))) . ((P->A) & ((iden & A->A) & q)))) implies ((~(r & K->K) - ((iden & K->K) - (((P&K)->K) & (K->(P&K))))) in ((((q & K->K) - (iden & K->K)) . ((q & K->K) + ((P&K)->K))) . (((P&K)->K) & ((iden & K->K) & (q & K->K))))) }
k198: check c198 for 5
assert c199 { (all x: A | some x.(((q - (iden & A->A)) . (q + (P->A))) . ((P->A) & ((iden & A->A) & q)))) implies (all x: K | some x.((((q & K->K) - (iden & K->K)) . ((q & K->K) + ((P&K)->K))) . (((P&K)->K) & ((iden & K->K) & (q & K->K))))) }
k199: check c199 for 5
assert c200 { ((~((P&K)->K) & (q & K->K)) - (q & K->K)) = ((~(P->A) & q) - q) & K->K }
k200: check c200 for 5
assert c201 { (q & K->K) in q }
k201: check c201 for 5
assert c202 { (((P->P) . (((A->P) . q) & ~(P->P))) in ~((iden & A->A) - (iden & A->A))) implies ((((P&K)->(P&K)) . (((K->(P&K)) . (q & K->K)) & ~((P&K)->(P&K)))) in ~((iden & K->K) - (iden & K->K))) }
k202: check c202 for 5
assert c203 { (no ((P->P) . (((A->P) . q) & ~(P->P))) & ~((iden & A->A) - (iden & A->A))) implies (no (((P&K)->(P&K)) . (((K->(P&K)) . (q & K->K)) & ~((P&K)->(P&K)))) & ~((iden & K->K) - (iden & K->K))) }
k203: check c203 for 5
assert c204 { (all x: A | lone x.((^q + ((P->A) . q)) . ~((P->A) - q))) implies (all x: K | lone x.((^(q & K->K) + (((P&K)->K) . (q & K->K))) . ~(((P&K)->K) - (q & K->K)))) }
k204: check c204 for 5
assert c205 { (^~(^((P&K)->K) + (iden & K->K)) + (iden & K->K)) = (^~(^(P->A) + (iden & A->A)) + (iden & A->A)) & K->K }
k205: check c205 for 5
assert c206 { (r in ((~(P->P) - r) + ((^(iden & A->A) + (iden & A->A)) . ((P->A) . (P->P))))) implies ((r & K->K) in ((~((P&K)->(P&K)) - (r & K->K)) + ((^(iden & K->K) + (iden & K->K)) . (((P&K)->K) . ((P&K)->(P&K)))))) }
k206: check c206 for 5
assert c207 { (all x: A | some x.((~(P->P) - r) + ((^(iden & A->A) + (iden & A->A)) . ((P->A) . (P->P))))) implies (all x: K | some x.((~((P&K)->(P&K)) - (r & K->K)) + ((^(iden & K->K) + (iden & K->K)) . (((P&K)->K) . ((P&K)->(P&K)))))) }
k207: check c207 for 5
assert c208 { (iden & K->K) = (iden & A->A) & K->K }
k208: check c208 for 5
assert c209 { ^(((iden & K->K) . (r & K->K)) . (iden & K->K)) in ^(((iden & A->A) . r) . (iden & A->A)) }
k209: check c209 for 5
assert c210 { ((((P->P) + ((iden & A->A) . q)) & ~((iden & A->A) - (P->A))) in (iden & A->A)) implies (((((P&K)->(P&K)) + ((iden & K->K) . (q & K->K))) & ~((iden & K->K) - ((P&K)->K))) in (iden & K->K)) }
k210: check c210 for 5
assert c211 { (no (((P->P) + ((iden & A->A) . q)) & ~((iden & A->A) - (P->A))) & (iden & A->A)) implies (no ((((P&K)->(P&K)) + ((iden & K->K) . (q & K->K))) & ~((iden & K->K) - ((P&K)->K))) & (iden & K->K)) }
k211: check c211 for 5
assert c212 { (all x: A | lone x.((^(^(P->A) + (iden & A->A)) + (iden & A->A)) - (((P->P) & (iden & A->A)) & ((P->A) & r)))) implies (all x: K | lone x.((^(^((P&K)->K) + (iden & K->K)) + (iden & K->K)) - ((((P&K)->(P&K)) & (iden & K->K)) & (((P&K)->K) & (r & K->K))))) }
k212: check c212 for 5
assert c213 { (^(iden & K->K) + (iden & K->K)) = (^(iden & A->A) + (iden & A->A)) & K->K }
k213: check c213 for 5
assert c214 { ((iden & A->A) in ((~(P->A) - (q & (A->P))) . (iden & A->A))) implies ((iden & K->K) in ((~((P&K)->K) - ((q & K->K) & (K->(P&K)))) . (iden & K->K))) }
k214: check c214 for 5
assert c215 { (all x: A | some x.((~(P->A) - (q & (A->P))) . (iden & A->A))) implies (all x: K | some x.((~((P&K)->K) - ((q & K->K) & (K->(P&K)))) . (iden & K->K))) }
k215: check c215 for 5
assert c216 { ((((iden & K->K) - (iden & K->K)) - (((P&K)->K) + (r & K->K))) & ((((P&K)->(P&K)) - ((P&K)->(P&K))) + (((P&K)->(P&K)) & ((P&K)->K)))) = ((((iden & A->A) - (iden & A->A)) - ((P->A) + r)) & (((P->P) - (P->P)) + ((P->P) & (P->A)))) & K->K }
k216: check c216 for 5
assert c217 { (((((P&K)->(P&K)) - (K->(P&K))) - (K->(P&K))) & (iden & K->K)) in ((((P->P) - (A->P)) - (A->P)) & (iden & A->A)) }
k217: check c217 for 5
assert c218 { (((^(P->A) + (r & r)) . (((A->P) + (P->A)) . (r . (P->A)))) in ((~(P->A) & ((P->P) - r)) + r)) implies (((^((P&K)->K) + ((r & K->K) & (r & K->K))) . (((K->(P&K)) + ((P&K)->K)) . ((r & K->K) . ((P&K)->K)))) in ((~((P&K)->K) & (((P&K)->(P&K)) - (r & K->K))) + (r & K->K))) }
k218: check c218 for 5
assert c219 { (no ((^(P->A) + (r & r)) . (((A->P) + (P->A)) . (r . (P->A)))) & ((~(P->A) & ((P->P) - r)) + r)) implies (no ((^((P&K)->K) + ((r & K->K) & (r & K->K))) . (((K->(P&K)) + ((P&K)->K)) . ((r & K->K) . ((P&K)->K)))) & ((~((P&K)->K) & (((P&K)->(P&K)) - (r & K->K))) + (r & K->K))) }
k219: check c219 for 5
assert c220 { (all x: A | lone x.(~((P->A) . (A->P)) & (~r & ((iden & A->A) . (iden & A->A))))) implies (all x: K | lone x.(~(((P&K)->K) . (K->(P&K))) & (~(r & K->K) & ((iden & K->K) . (iden & K->K))))) }
k220: check c220 for 5
assert c221 { ~(^((P&K)->(P&K)) & (^((P&K)->(P&K)) + (iden & K->K))) = ~(^(P->P) & (^(P->P) + (iden & A->A))) & K->K }
k221: check c221 for 5
assert c222 { (q in ((^(P->P) . r) . (^(r . (A->P)) + (iden & A->A)))) implies ((q & K->K) in ((^((P&K)->(P&K)) . (r & K->K)) . (^((r & K->K) . (K->(P&K))) + (iden & K->K)))) }
k222: check c222 for 5
assert c223 { (all x: A | some x.((^(P->P) . r) . (^(r . (A->P)) + (iden & A->A)))) implies (all x: K | some x.((^((P&K)->(P&K)) . (r & K->K)) . (^((r & K->K) . (K->(P&K))) + (iden & K->K)))) }
k223: check c223 for 5
assert c224 { (((P&K)->K) & (iden & K->K)) = ((P->A) & (iden & A->A)) & K->K }
k224: check c224 for 5
assert c225 { ~(((P&K)->(P&K)) + (((P&K)->K) + ((P&K)->(P&K)))) in ~((P->P) + ((P->A) + (P->P))) }
k225: check c225 for 5
assert c226 { (^((r - r) + ((P->P) . (P->A))) in ((iden & A->A) & ~(q - r))) implies (^(((r & K->K) - (r & K->K)) + (((P&K)->(P&K)) . ((P&K)->K))) in ((iden & K->K) & ~((q & K->K) - (r & K->K)))) }
k226: check c226 for 5
assert c227 { (no ^((r - r) + ((P->P) . (P->A))) & ((iden & A->A) & ~(q - r))) implies (no ^(((r & K->K) - (r & K->K)) + (((P&K)->(P&K)) . ((P&K)->K))) & ((iden & K->K) & ~((q & K->K) - (r & K->K)))) }
k227: check c227 for 5
assert c228 { (all x: A | lone x.(((r . (A->P)) . (^q + (iden & A->A))) . (((P->A) - r) & (iden & A->A)))) implies (all x: K | lone x.((((r & K->K) . (K->(P&K))) . (^(q & K->K) + (iden & K->K))) . ((((P&K)->K) - (r & K->K)) & (iden & K->K)))) }
k228: check c228 for 5
assert c229 { (((((P&K)->K) . (q & K->K)) - ((q & K->K) - (iden & K->K))) . (~(iden & K->K) & (q & K->K))) = ((((P->A) . q) - (q - (iden & A->A))) . (~(iden & A->A) & q)) & K->K }
k229: check c229 for 5
assert c230 { (~~r in (~(^r + (iden & A->A)) - (A->P))) implies (~~(r & K->K) in (~(^(r & K->K) + (iden & K->K)) - (K->(P&K)))) }
k230: check c230 for 5
assert c231 { (all x: A | some x.(~(^r + (iden & A->A)) - (A->P))) implies (all x: K | some x.(~(^(r & K->K) + (iden & K->K)) - (K->(P&K)))) }
k231: check c231 for 5
assert c232 { ((iden & K->K) & ((K->(P&K)) - (r & K->K))) = ((iden & A->A) & ((A->P) - r)) & K->K }
k232: check c232 for 5
assert c233 { (((P&K)->K) - ((P&K)->(P&K))) in ((P->A) - (P->P)) }
k233: check c233 for 5
assert c234 { (~((r + r) - ((A->P) - (iden & A->A))) in (iden & A->A)) implies (~(((r & K->K) + (r & K->K)) - ((K->(P&K)) - (iden & K->K))) in (iden & K->K)) }
k234: check c234 for 5
assert c235 { (no ~((r + r) - ((A->P) - (iden & A->A))) & (iden & A->A)) implies (no ~(((r & K->K) + (r & K->K)) - ((K->(P&K)) - (iden & K->K))) & (iden & K->K)) }
k235: check c235 for 5
assert c236 { (all x: A | lone x.((((iden & A->A) . (P->P)) - (r & (P->P))) + ((r . (P->P)) & ((A->P) . (P->A))))) implies (all x: K | lone x.((((iden & K->K) . ((P&K)->(P&K))) - ((r & K->K) & ((P&K)->(P&K)))) + (((r & K->K) . ((P&K)->(P&K))) & ((K->(P&K)) . ((P&K)->K))))) }
k236: check c236 for 5
assert c237 { (^(((K->(P&K)) + (r & K->K)) . ^(q & K->K)) + (iden & K->K)) = (^(((A->P) + r) . ^q) + (iden & A->A)) & K->K }
k237: check c237 for 5
assert c238 { ((~(q & (P->P)) & (~r + ~r)) in ^((r . r) & r)) implies ((~((q & K->K) & ((P&K)->(P&K))) & (~(r & K->K) + ~(r & K->K))) in ^(((r & K->K) . (r & K->K)) & (r & K->K))) }
k238: check c238 for 5
assert c239 { (all x: A | some x.^((r . r) & r)) implies (all x: K | some x.^(((r & K->K) . (r & K->K)) & (r & K->K))) }
k239: check c239 for 5
assert c240 { ((~(K->(P&K)) + ((P&K)->K)) & ((P&K)->(P&K))) = ((~(A->P) + (P->A)) & (P->P)) & K->K }
k240: check c240 for 5
assert c241 { (~(iden & K->K) . ~((q & K->K) & ((P&K)->(P&K)))) in (~(iden & A->A) . ~(q & (P->P))) }
k241: check c241 for 5
assert c242 { (((((P->A) & (A->P)) & (q - (A->P))) & (^(P->A) + (iden & A->A))) in (r + ~(P->P))) implies ((((((P&K)->K) & (K->(P&K))) & ((q & K->K) - (K->(P&K)))) & (^((P&K)->K) + (iden & K->K))) in ((r & K->K) + ~((P&K)->(P&K)))) }
k242: check c242 for 5
assert c243 { (no ((((P->A) & (A->P)) & (q - (A->P))) & (^(P->A) + (iden & A->A))) & (r + ~(P->P))) implies (no (((((P&K)->K) & (K->(P&K))) & ((q & K->K) - (K->(P&K)))) & (^((P&K)->K) + (iden & K->K))) & ((r & K->K) + ~((P&K)->(P&K)))) }
k243: check c243 for 5
assert c244 { (all x: A | lone x.(P->A)) implies (all x: K | lone x.((P&K)->K)) }
k244: check c244 for 5
assert c245 { (~((r & K->K) - (q & K->K)) . ~(q & K->K)) = (~(r - q) . ~q) & K->K }
k245: check c245 for 5
assert c246 { (((r + (q - (iden & A->A))) & (P->P)) in ((((P->P) & q) - (P->P)) . (((A->P) . r) - (r - r)))) implies ((((r & K->K) + ((q & K->K) - (iden & K->K))) & ((P&K)->(P&K))) in (((((P&K)->(P&K)) & (q & K->K)) - ((P&K)->(P&K))) . (((K->(P&K)) . (r & K->K)) - ((r & K->K) - (r & K->K))))) }
k246: check c246 for 5
assert c247 { (all x: A | some x.((((P->P) & q) - (P->P)) . (((A->P) . r) - (r - r)))) implies (all x: K | some x.(((((P&K)->(P&K)) & (q & K->K)) - ((P&K)->(P&K))) . (((K->(P&K)) . (r & K->K)) - ((r & K->K) - (r & K->K))))) }
k247: check c247 for 5
assert c248 { (q & K->K) = q & K->K }
k248: check c248 for 5
assert c249 { ((^(^(r & K->K) + (iden & K->K)) + (iden & K->K)) + ^((r & K->K) - (iden & K->K))) in ((^(^r + (iden & A->A)) + (iden & A->A)) + ^(r - (iden & A->A))) }
k249: check c249 for 5
assert c250 { ((((A->P) . (q - q)) . ~(q - r)) in q) implies ((((K->(P&K)) . ((q & K->K) - (q & K->K))) . ~((q & K->K) - (r & K->K))) in (q & K->K)) }
k250: check c250 for 5
assert c251 { (no (((A->P) . (q - q)) . ~(q - r)) & q) implies (no (((K->(P&K)) . ((q & K->K) - (q & K->K))) . ~((q & K->K) - (r & K->K))) & (q & K->K)) }
k251: check c251 for 5
assert c252 { (all x: A | lone x.(((iden & A->A) + ~q) - (iden & A->A))) implies (all x: K | lone x.(((iden & K->K) + ~(q & K->K)) - (iden & K->K))) }
k252: check c252 for 5
assert c253 { (~((q & K->K) & (q & K->K)) . ^((q & K->K) . (K->(P&K)))) = (~(q & q) . ^(q . (A->P))) & K->K }
k253: check c253 for 5
assert c254 { (((~q + (P->P)) - ((iden & A->A) & ((P->P) - q))) in ((((iden & A->A) . (iden & A->A)) - (iden & A->A)) . (((P->A) - (A->P)) . (iden & A->A)))) implies (((~(q & K->K) + ((P&K)->(P&K))) - ((iden & K->K) & (((P&K)->(P&K)) - (q & K->K)))) in ((((iden & K->K) . (iden & K->K)) - (iden & K->K)) . ((((P&K)->K) - (K->(P&K))) . (iden & K->K)))) }
k254: check c254 for 5
assert c255 { (all x: A | some x.((((iden & A->A) . (iden & A->A)) - (iden & A->A)) . (((P->A) - (A->P)) . (iden & A->A)))) implies (all x: K | some x.((((iden & K->K) . (iden & K->K)) - (iden & K->K)) . ((((P&K)->K) - (K->(P&K))) . (iden & K->K)))) }
k255: check c255 for 5
assert c256 { (K->(P&K)) = (A->P) & K->K }
k256: check c256 for 5
assert c257 { (r & K->K) in r }
k257: check c257 for 5
assert c258 { ((P->A) in ((q & (A->P)) + (P->A))) implies (((P&K)->K) in (((q & K->K) & (K->(P&K))) + ((P&K)->K))) }
k258: check c258 for 5
assert c259 { (no (P->A) & ((q & (A->P)) + (P->A))) implies (no ((P&K)->K) & (((q & K->K) & (K->(P&K))) + ((P&K)->K))) }
k259: check c259 for 5
assert c260 { (all x: A | lone x.(^(^(P->P) - (P->A)) + (iden & A->A))) implies (all x: K | lone x.(^(^((P&K)->(P&K)) - ((P&K)->K)) + (iden & K->K))) }
k260: check c260 for 5
assert c261 { (~(^(q & K->K) + (iden & K->K)) - ~((P&K)->K)) = (~(^q + (iden & A->A)) - ~(P->A)) & K->K }
k261: check c261 for 5
assert c262 { (((q - (A->P)) & q) in ((~(P->P) . (^(iden & A->A) + (iden & A->A))) . (((P->P) . (iden & A->A)) + ^(P->A)))) implies ((((q & K->K) - (K->(P&K))) & (q & K->K)) in ((~((P&K)->(P&K)) . (^(iden & K->K) + (iden & K->K))) . ((((P&K)->(P&K)) . (iden & K->K)) + ^((P&K)->K)))) }
k262: check c262 for 5
assert c263 { (all x: A | some x.((~(P->P) . (^(iden & A->A) + (iden & A->A))) . (((P->P) . (iden & A->A)) + ^(P->A)))) implies (all x: K | some x.((~((P&K)->(P&K)) . (^(iden & K->K) + (iden & K->K))) . ((((P&K)->(P&K)) . (iden & K->K)) + ^((P&K)->K)))) }
k263: check c263 for 5
assert c264 { (((iden & K->K) & (q & K->K)) & ((P&K)->(P&K))) = (((iden & A->A) & q) & (P->P)) & K->K }
k264: check c264 for 5
assert c265 { ~~~(q & K->K) in ~~~q }
k265: check c265 for 5
assert c266 { ((^(^(P->A) . (q . q)) + (iden & A->A)) in (q - ((P->A) & (A->P)))) implies ((^(^((P&K)->K) . ((q & K->K) . (q & K->K))) + (iden & K->K)) in ((q & K->K) - (((P&K)->K) & (K->(P&K))))) }
k266: check c266 for 5
assert c267 { (no (^(^(P->A) . (q . q)) + (iden & A->A)) & (q - ((P->A) & (A->P)))) implies (no (^(^((P&K)->K) . ((q & K->K) . (q & K->K))) + (iden & K->K)) & ((q & K->K) - (((P&K)->K) & (K->(P&K))))) }
k267: check c267 for 5
assert c268 { (all x: A | lone x.r) implies (all x: K | lone x.(r & K->K)) }
k268: check c268 for 5
assert c269 { ^^(((P&K)->(P&K)) & ((P&K)->K)) = ^^((P->P) & (P->A)) & K->K }
k269: check c269 for 5
assert c270 { (((P->A) + (((P->A) - q) + r)) in (((q + (P->P)) . ~r) - (((iden & A->A) & (A->P)) & (P->P)))) implies ((((P&K)->K) + ((((P&K)->K) - (q & K->K)) + (r & K->K))) in ((((q & K->K) + ((P&K)->(P&K))) . ~(r & K->K)) - (((iden & K->K) & (K->(P&K))) & ((P&K)->(P&K))))) }
k270: check c270 for 5
assert c271 { (all x: A | some x.(((q + (P->P)) . ~r) - (((iden & A->A) & (A->P)) & (P->P)))) implies (all x: K | some x.((((q & K->K) + ((P&K)->(P&K))) . ~(r & K->K)) - (((iden & K->K) & (K->(P&K))) & ((P&K)->(P&K))))) }
k271: check c271 for 5
assert c272 { (((((P&K)->(P&K)) & ((P&K)->K)) & ((q & K->K) + (q & K->K))) + (iden & K->K)) = ((((P->P) & (P->A)) & (q + q)) + (iden & A->A)) & K->K }
k272: check c272 for 5
assert c273 { ^(K->(P&K)) in ^(A->P) }
k273: check c273 for 5
assert c274 { (r in (iden & A->A)) implies ((r & K->K) in (iden & K->K)) }
k274: check c274 for 5
assert c275 { (no r & (iden & A->A)) implies (no (r & K->K) & (iden & K->K)) }
k275: check c275 for 5
assert c276 { (all x: A | lone x.((A->P) + ^(P->A))) implies (all x: K | lone x.((K->(P&K)) + ^((P&K)->K))) }
k276: check c276 for 5
assert c277 { (((((P&K)->(P&K)) - ((P&K)->(P&K))) + ((iden & K->K) - ((P&K)->(P&K)))) . (q & K->K)) = ((((P->P) - (P->P)) + ((iden & A->A) - (P->P))) . q) & K->K }
k277: check c277 for 5
assert c278 { ((A->P) in (~q . (A->P))) implies ((K->(P&K)) in (~(q & K->K) . (K->(P&K)))) }
k278: check c278 for 5
assert c279 { (all x: A | some x.(~q . (A->P))) implies (all x: K | some x.(~(q & K->K) . (K->(P&K)))) }
k279: check c279 for 5
assert c280 { (r & K->K) = r & K->K }
k280: check c280 for 5
assert c281 { ^(((r & K->K) & ((P&K)->K)) - ((iden & K->K) - (q & K->K))) in ^((r & (P->A)) - ((iden & A->A) - q)) }
k281: check c281 for 5
assert c282 { (~((iden & A->A) - (P->A)) in (P->A)) implies (~((iden & K->K) - ((P&K)->K)) in ((P&K)->K)) }
k282: check c282 for 5
assert c283 { (no ~((iden & A->A) - (P->A)) & (P->A)) implies (no ~((iden & K->K) - ((P&K)->K)) & ((P&K)->K)) }
k283: check c283 for 5
assert c284 { (all x: A | lone x.(((A->P) & q) . (iden & A->A))) implies (all x: K | lone x.(((K->(P&K)) & (q & K->K)) . (iden & K->K))) }
k284: check c284 for 5
assert c285 { (((((P&K)->(P&K)) + (iden & K->K)) - (((P&K)->K) - (K->(P&K)))) . (((iden & K->K) + (q & K->K)) & ((q & K->K) + (iden & K->K)))) = ((((P->P) + (iden & A->A)) - ((P->A) - (A->P))) . (((iden & A->A) + q) & (q + (iden & A->A)))) & K->K }
k285: check c285 for 5
assert c286 { (r in (((A->P) - ((A->P) - r)) + (^^(P->A) + (iden & A->A)))) implies ((r & K->K) in (((K->(P&K)) - ((K->(P&K)) - (r & K->K))) + (^^((P&K)->K) + (iden & K->K)))) }
k286: check c286 for 5
assert c287 { (all x: A | some x.(((A->P) - ((A->P) - r)) + (^^(P->A) + (iden & A->A)))) implies (all x: K | some x.(((K->(P&K)) - ((K->(P&K)) - (r & K->K))) + (^^((P&K)->K) + (iden & K->K)))) }
k287: check c287 for 5
assert c288 { ((iden & K->K) & (iden & K->K)) = ((iden & A->A) & (iden & A->A)) & K->K }
k288: check c288 for 5
assert c289 { (~~((P&K)->(P&K)) . ^^((P&K)->K)) in (~~(P->P) . ^^(P->A)) }
k289: check c289 for 5
assert c290 { (((P->P) & (((P->P) . (A->P)) . ^(P->P))) in (iden & A->A)) implies ((((P&K)->(P&K)) & ((((P&K)->(P&K)) . (K->(P&K))) . ^((P&K)->(P&K)))) in (iden & K->K)) }
k290: check c290 for 5
assert c291 { (no ((P->P) & (((P->P) . (A->P)) . ^(P->P))) & (iden & A->A)) implies (no (((P&K)->(P&K)) & ((((P&K)->(P&K)) . (K->(P&K))) . ^((P&K)->(P&K)))) & (iden & K->K)) }
k291: check c291 for 5
assert c292 { (all x: A | lone x.(^(P->P) + (iden & A->A))) implies (all x: K | lone x.(^((P&K)->(P&K)) + (iden & K->K))) }
k292: check c292 for 5
assert c293 { (^((q & K->K) . (K->(P&K))) . (K->(P&K))) = (^(q . (A->P)) . (A->P)) & K->K }
k293: check c293 for 5
assert c294 { ((((r & (A->P)) - (q & (P->A))) + (P->A)) in ((^(P->A) + (iden & A->A)) . (^(q - (iden & A->A)) + (iden & A->A)))) implies (((((r & K->K) & (K->(P&K))) - ((q & K->K) & ((P&K)->K))) + ((P&K)->K)) in ((^((P&K)->K) + (iden & K->K)) . (^((q & K->K) - (iden & K->K)) + (iden & K->K)))) }
k294: check c294 for 5
assert c295 { (all x: A | some x.((^(P->A) + (iden & A->A)) . (^(q - (iden & A->A)) + (iden & A->A)))) implies (all x: K | some x.((^((P&K)->K) + (iden & K->K)) . (^((q & K->K) - (iden & K->K)) + (iden & K->K)))) }
k295: check c295 for 5
assert c296 { (iden & K->K) = (iden & A->A) & K->K }
k296: check c296 for 5
assert c297 { (^((r & K->K) & (r & K->K)) & (^((P&K)->K) - (((P&K)->K) + ((P&K)->(P&K))))) in (^(r & r) & (^(P->A) - ((P->A) + (P->P)))) }
k297: check c297 for 5
assert c298 { ((^((P->P) & (P->A)) - (~(P->A) + (iden & A->A))) in ((P->A) + (P->P))) implies ((^(((P&K)->(P&K)) & ((P&K)->K)) - (~((P&K)->K) + (iden & K->K))) in (((P&K)->K) + ((P&K)->(P&K)))) }
k298: check c298 for 5
assert c299 { (no (^((P->P) & (P->A)) - (~(P->A) + (iden & A->A))) & ((P->A) + (P->P))) implies (no (^(((P&K)->(P&K)) & ((P&K)->K)) - (~((P&K)->K) + (iden & K->K))) & (((P&K)->K) + ((P&K)->(P&K)))) }
k299: check c299 for 5
assert c300 { (all x: A | lone x.((((iden & A->A) + (iden & A->A)) & ((A->P) - (iden & A->A))) & (((P->P) - q) . (P->P)))) implies (all x: K | lone x.((((iden & K->K) + (iden & K->K)) & ((K->(P&K)) - (iden & K->K))) & ((((P&K)->(P&K)) - (q & K->K)) . ((P&K)->(P&K))))) }
k300: check c300 for 5
assert c301 { ^(r & K->K) = ^r & K->K }
k301: check c301 for 5
assert c302 { ((P->A) in ~^(q . (A->P))) implies (((P&K)->K) in ~^((q & K->K) . (K->(P&K)))) }
k302: check c302 for 5
assert c303 { (all x: A | some x.~^(q . (A->P))) implies (all x: K | some x.~^((q & K->K) . (K->(P&K)))) }
k303: check c303 for 5
assert c304 { ~(~((P&K)->(P&K)) - ((K->(P&K)) - ((P&K)->(P&K)))) = ~(~(P->P) - ((A->P) - (P->P))) & K->K }
k304: check c304 for 5
assert c305 { ^(^(iden & K->K) . ((q & K->K) + (iden & K->K))) in ^(^(iden & A->A) . (q + (iden & A->A))) }
k305: check c305 for 5
assert c306 { (((((A->P) . q) . ((P->A) + (A->P))) + r) in (P->P)) implies (((((K->(P&K)) . (q & K->K)) . (((P&K)->K) + (K->(P&K)))) + (r & K->K)) in ((P&K)->(P&K))) }
k306: check c306 for 5
assert c307 { (no ((((A->P) . q) . ((P->A) + (A->P))) + r) & (P->P)) implies (no ((((K->(P&K)) . (q & K->K)) . (((P&K)->K) + (K->(P&K)))) + (r & K->K)) & ((P&K)->(P&K))) }
k307: check c307 for 5
assert c308 { (all x: A | lone x.((((P->P) . q) . ((A->P) & r)) + (P->A))) implies (all x: K | lone x.(((((P&K)->(P&K)) . (q & K->K)) . ((K->(P&K)) & (r & K->K))) + ((P&K)->K))) }
k308: check c308 for 5
assert c309 { (((iden & K->K) . (((P&K)->(P&K)) . (r & K->K))) . (~((P&K)->(P&K)) + ((P&K)->(P&K)))) = (((iden & A->A) . ((P->P) . r)) . (~(P->P) + (P->P))) & K->K }
k309: check c309 for 5
assert c310 { (r in ^((q + (P->P)) + ((P->P) & q))) implies ((r & K->K) in ^(((q & K->K) + ((P&K)->(P&K))) + (((P&K)->(P&K)) & (q & K->K)))) }
k310: check c310 for 5
assert c311 { (all x: A | some x.^((q + (P->P)) + ((P->P) & q))) implies (all x: K | some x.^(((q & K->K) + ((P&K)->(P&K))) + (((P&K)->(P&K)) & (q & K->K)))) }
k311: check c311 for 5
assert c312 { (iden & K->K) = (iden & A->A) & K->K }
k312: check c312 for 5
assert c313 { ~((P&K)->(P&K)) in ~(P->P) }
k313: check c313 for 5
assert c314 { (((^^(iden & A->A) + (iden & A->A)) . ((^(P->P) + (iden & A->A)) . ((P->A) - q))) in (A->P)) implies (((^^(iden & K->K) + (iden & K->K)) . ((^((P&K)->(P&K)) + (iden & K->K)) . (((P&K)->K) - (q & K->K)))) in (K->(P&K))) }
k314: check c314 for 5
assert c315 { (no ((^^(iden & A->A) + (iden & A->A)) . ((^(P->P) + (iden & A->A)) . ((P->A) - q))) & (A->P)) implies (no ((^^(iden & K->K) + (iden & K->K)) . ((^((P&K)->(P&K)) + (iden & K->K)) . (((P&K)->K) - (q & K->K)))) & (K->(P&K))) }
k315: check c315 for 5
assert c316 { (all x: A | lone x.((~(P->A) + (r + (iden & A->A))) . (r . ((P->A) - (A->P))))) implies (all x: K | lone x.((~((P&K)->K) + ((r & K->K) + (iden & K->K))) . ((r & K->K) . (((P&K)->K) - (K->(P&K)))))) }
k316: check c316 for 5
assert c317 { ((~(iden & K->K) . ^(r & K->K)) . ((((P&K)->K) - (iden & K->K)) . ((iden & K->K) & (r & K->K)))) = ((~(iden & A->A) . ^r) . (((P->A) - (iden & A->A)) . ((iden & A->A) & r))) & K->K }
k317: check c317 for 5
assert c318 { (((((A->P) - (P->A)) & (P->A)) + r) in ((^r - (A->P)) . (~r & ^(P->A)))) implies (((((K->(P&K)) - ((P&K)->K)) & ((P&K)->K)) + (r & K->K)) in ((^(r & K->K) - (K->(P&K))) . (~(r & K->K) & ^((P&K)->K)))) }
k318: check c318 for 5
assert c319 { (all x: A | some x.((^r - (A->P)) . (~r & ^(P->A)))) implies (all x: K | some x.((^(r & K->K) - (K->(P&K))) . (~(r & K->K) & ^((P&K)->K)))) }
k319: check c319 for 5
assert c320 { (((((P&K)->(P&K)) - (r & K->K)) + ((K->(P&K)) - (iden & K->K))) - (((q & K->K) + (K->(P&K))) - (iden & K->K))) = ((((P->P) - r) + ((A->P) - (iden & A->A))) - ((q + (A->P)) - (iden & A->A))) & K->K }
k320: check c320 for 5
assert c321 { ~~(r & K->K) in ~~r }
k321: check c321 for 5
assert c322 { (^(((A->P) . (P->P)) . (P->A)) in ~(P->A)) implies (^(((K->(P&K)) . ((P&K)->(P&K))) . ((P&K)->K)) in ~((P&K)->K)) }
k322: check c322 for 5
assert c323 { (no ^(((A->P) . (P->P)) . (P->A)) & ~(P->A)) implies (no ^(((K->(P&K)) . ((P&K)->(P&K))) . ((P&K)->K)) & ~((P&K)->K)) }
k323: check c323 for 5
assert c324 { (all x: A | lone x.(((P->A) & q) . ~((iden & A->A) + (A->P)))) implies (all x: K | lone x.((((P&K)->K) & (q & K->K)) . ~((iden & K->K) + (K->(P&K))))) }
k324: check c324 for 5
assert c325 { (^((q & K->K) - ((P&K)->K)) + ((((P&K)->(P&K)) - (r & K->K)) . (iden & K->K))) = (^(q - (P->A)) + (((P->P) - r) . (iden & A->A))) & K->K }
k325: check c325 for 5
assert c326 { ((~((P->P) - q) - ((iden & A->A) & (P->P))) in ((((A->P) . (P->A)) . ((A->P) & (P->A))) . ~(^q + (iden & A->A)))) implies ((~(((P&K)->(P&K)) - (q & K->K)) - ((iden & K->K) & ((P&K)->(P&K)))) in ((((K->(P&K)) . ((P&K)->K)) . ((K->(P&K)) & ((P&K)->K))) . ~(^(q & K->K) + (iden & K->K)))) }
k326: check c326 for 5
assert c327 { (all x: A | some x.((((A->P) . (P->A)) . ((A->P) & (P->A))) . ~(^q + (iden & A->A)))) implies (all x: K | some x.((((K->(P&K)) . ((P&K)->K)) . ((K->(P&K)) & ((P&K)->K))) . ~(^(q & K->K) + (iden & K->K)))) }
k327: check c327 for 5
assert c328 { ((P&K)->K) = (P->A) & K->K }
k328: check c328 for 5
assert c329 { ((P&K)->K) in (P->A) }
k329: check c329 for 5
assert c330 { ((~(iden & A->A) & ((A->P) + ((P->A) + q))) in (A->P)) implies ((~(iden & K->K) & ((K->(P&K)) + (((P&K)->K) + (q & K->K)))) in (K->(P&K))) }
k330: check c330 for 5
assert c331 { (no (~(iden & A->A) & ((A->P) + ((P->A) + q))) & (A->P)) implies (no (~(iden & K->K) & ((K->(P&K)) + (((P&K)->K) + (q & K->K)))) & (K->(P&K))) }
k331: check c331 for 5
assert c332 { (all x: A | lone x.(^(~(P->P) & ^(A->P)) + (iden & A->A))) implies (all x: K | lone x.(^(~((P&K)->(P&K)) & ^(K->(P&K))) + (iden & K->K))) }
k332: check c332 for 5
assert c333 { (((r & K->K) & (((P&K)->(P&K)) - (K->(P&K)))) & (^(((P&K)->(P&K)) & (r & K->K)) + (iden & K->K))) = ((r & ((P->P) - (A->P))) & (^((P->P) & r) + (iden & A->A))) & K->K }
k333: check c333 for 5
assert c334 { (((q - q) & (A->P)) in ^~((iden & A->A) . (iden & A->A))) implies ((((q & K->K) - (q & K->K)) & (K->(P&K))) in ^~((iden & K->K) . (iden & K->K))) }
k334: check c334 for 5
assert c335 { (all x: A | some x.^~((iden & A->A) . (iden & A->A))) implies (all x: K | some x.^~((iden & K->K) . (iden & K->K))) }
k335: check c335 for 5
assert c336 { (K->(P&K)) = (A->P) & K->K }
k336: check c336 for 5
assert c337 { (^(((P&K)->K) + (q & K->K)) + ((P&K)->(P&K))) in (^((P->A) + q) + (P->P)) }
k337: check c337 for 5
assert c338 { ((A->P) in ((P->A) + ((A->P) - ~r))) implies ((K->(P&K)) in (((P&K)->K) + ((K->(P&K)) - ~(r & K->K)))) }
k338: check c338 for 5
assert c339 { (no (A->P) & ((P->A) + ((A->P) - ~r))) implies (no (K->(P&K)) & (((P&K)->K) + ((K->(P&K)) - ~(r & K->K)))) }
k339: check c339 for 5
assert c340 { (all x: A | lone x.(^~(P->A) + (iden & A->A))) implies (all x: K | lone x.(^~((P&K)->K) + (iden & K->K))) }
k340: check c340 for 5
assert c341 { ((^(((P&K)->K) & ((P&K)->K)) + (iden & K->K)) . ^(((P&K)->(P&K)) - (r & K->K))) = ((^((P->A) & (P->A)) + (iden & A->A)) . ^((P->P) - r)) & K->K }
k341: check c341 for 5
assert c342 { ((q & (((P->P) - (P->A)) + q)) in ((((A->P) & (P->A)) + ((iden & A->A) + (iden & A->A))) . ^~(iden & A->A))) implies (((q & K->K) & ((((P&K)->(P&K)) - ((P&K)->K)) + (q & K->K))) in ((((K->(P&K)) & ((P&K)->K)) + ((iden & K->K) + (iden & K->K))) . ^~(iden & K->K))) }
k342: check c342 for 5
assert c343 { (all x: A | some x.((((A->P) & (P->A)) + ((iden & A->A) + (iden & A->A))) . ^~(iden & A->A))) implies (all x: K | some x.((((K->(P&K)) & ((P&K)->K)) + ((iden & K->K) + (iden & K->K))) . ^~(iden & K->K))) }
k343: check c343 for 5
assert c344 { (iden & K->K) = (iden & A->A) & K->K }
k344: check c344 for 5
assert c345 { ^(^(q & K->K) & (^(q & K->K) + (iden & K->K))) in ^(^q & (^q + (iden & A->A))) }
k345: check c345 for 5
assert c346 { (((^(iden & A->A) + (iden & A->A)) . (^(P->A) + r)) in ((((A->P) - (P->P)) & q) & (A->P))) implies (((^(iden & K->K) + (iden & K->K)) . (^((P&K)->K) + (r & K->K))) in ((((K->(P&K)) - ((P&K)->(P&K))) & (q & K->K)) & (K->(P&K)))) }
k346: check c346 for 5
assert c347 { (no ((^(iden & A->A) + (iden & A->A)) . (^(P->A) + r)) & ((((A->P) - (P->P)) & q) & (A->P))) implies (no ((^(iden & K->K) + (iden & K->K)) . (^((P&K)->K) + (r & K->K))) & ((((K->(P&K)) - ((P&K)->(P&K))) & (q & K->K)) & (K->(P&K)))) }
k347: check c347 for 5
assert c348 { (all x: A | lone x.~(~(A->P) - (P->P))) implies (all x: K | lone x.~(~(K->(P&K)) - ((P&K)->(P&K)))) }
k348: check c348 for 5
assert c349 { ((((P&K)->(P&K)) + ((P&K)->(P&K))) . ((((P&K)->(P&K)) . (iden & K->K)) . ((r & K->K) - (iden & K->K)))) = (((P->P) + (P->P)) . (((P->P) . (iden & A->A)) . (r - (iden & A->A)))) & K->K }
k349: check c349 for 5
assert c350 { ((P->P) in ~^(r - (P->A))) implies (((P&K)->(P&K)) in ~^((r & K->K) - ((P&K)->K))) }
k350: check c350 for 5
assert c351 { (all x: A | some x.~^(r - (P->A))) implies (all x: K | some x.~^((r & K->K) - ((P&K)->K))) }
k351: check c351 for 5
assert c352 { (r & K->K) = r & K->K }
k352: check c352 for 5
assert c353 { ((~(q & K->K) & (((P&K)->K) + ((P&K)->K))) - ~(q & K->K)) in ((~q & ((P->A) + (P->A))) - ~q) }
k353: check c353 for 5
assert c354 { ((iden & A->A) in (~r + ~~(P->A))) implies ((iden & K->K) in (~(r & K->K) + ~~((P&K)->K))) }
k354: check c354 for 5
assert c355 { (no (iden & A->A) & (~r + ~~(P->A))) implies (no (iden & K->K) & (~(r & K->K) + ~~((P&K)->K))) }
k355: check c355 for 5
assert c356 { (all x: A | lone x.(iden & A->A)) implies (all x: K | lone x.(iden & K->K)) }
k356: check c356 for 5
assert c357 { (((r & K->K) . ^((P&K)->K)) + (r & K->K)) = ((r . ^(P->A)) + r) & K->K }
k357: check c357 for 5
assert c358 { (((iden & A->A) & (P->P)) in (^((P->P) . (iden & A->A)) . ((A->P) . ((P->P) - q)))) implies (((iden & K->K) & ((P&K)->(P&K))) in (^(((P&K)->(P&K)) . (iden & K->K)) . ((K->(P&K)) . (((P&K)->(P&K)) - (q & K->K))))) }
k358: check c358 for 5
assert c359 { (all x: A | some x.(^((P->P) . (iden & A->A)) . ((A->P) . ((P->P) - q)))) implies (all x: K | some x.(^(((P&K)->(P&K)) . (iden & K->K)) . ((K->(P&K)) . (((P&K)->(P&K)) - (q & K->K))))) }
k359: check c359 for 5
assert c360 { ((P&K)->K) = (P->A) & K->K }
k360: check c360 for 5
assert c361 { (((P&K)->K) - (~(K->(P&K)) & (K->(P&K)))) in ((P->A) - (~(A->P) & (A->P))) }
k361: check c361 for 5
assert c362 { (((^(q + r) + (iden & A->A)) + (~(A->P) + (A->P))) in (P->P)) implies (((^((q & K->K) + (r & K->K)) + (iden & K->K)) + (~(K->(P&K)) + (K->(P&K)))) in ((P&K)->(P&K))) }
k362: check c362 for 5
assert c363 { (no ((^(q + r) + (iden & A->A)) + (~(A->P) + (A->P))) & (P->P)) implies (no ((^((q & K->K) + (r & K->K)) + (iden & K->K)) + (~(K->(P&K)) + (K->(P&K)))) & ((P&K)->(P&K))) }
k363: check c363 for 5
assert c364 { (all x: A | lone x.((~(A->P) & (iden & A->A)) & (^(iden & A->A) . (r . (iden & A->A))))) implies (all x: K | lone x.((~(K->(P&K)) & (iden & K->K)) & (^(iden & K->K) . ((r & K->K) . (iden & K->K))))) }
k364: check c364 for 5
assert c365 { ((((q & K->K) & ((P&K)->K)) . (^(iden & K->K) + (iden & K->K))) + ((^(q & K->K) + (iden & K->K)) - ((P&K)->K))) = (((q & (P->A)) . (^(iden & A->A) + (iden & A->A))) + ((^q + (iden & A->A)) - (P->A))) & K->K }
k365: check c365 for 5
assert c366 { (((~(A->P) & q) & (A->P)) in ^(((A->P) - r) & q)) implies (((~(K->(P&K)) & (q & K->K)) & (K->(P&K))) in ^(((K->(P&K)) - (r & K->K)) & (q & K->K))) }
k366: check c366 for 5
assert c367 { (all x: A | some x.^(((A->P) - r) & q)) implies (all x: K | some x.^(((K->(P&K)) - (r & K->K)) & (q & K->K))) }
k367: check c367 for 5
assert c368 { (K->(P&K)) = (A->P) & K->K }
k368: check c368 for 5
assert c369 { ^((P&K)->(P&K)) in ^(P->P) }
k369: check c369 for 5
assert c370 { (^(((P->A) . (iden & A->A)) . (q + q)) in (P->A)) implies (^((((P&K)->K) . (iden & K->K)) . ((q & K->K) + (q & K->K))) in ((P&K)->K)) }
k370: check c370 for 5
assert c371 { (no ^(((P->A) . (iden & A->A)) . (q + q)) & (P->A)) implies (no ^((((P&K)->K) . (iden & K->K)) . ((q & K->K) + (q & K->K))) & ((P&K)->K)) }
k371: check c371 for 5
assert c372 { (all x: A | lone x.(((A->P) + (A->P)) - ((iden & A->A) + q))) implies (all x: K | lone x.(((K->(P&K)) + (K->(P&K))) - ((iden & K->K) + (q & K->K)))) }
k372: check c372 for 5
assert c373 { (^~^(r & K->K) + (iden & K->K)) = (^~^r + (iden & A->A)) & K->K }
k373: check c373 for 5
assert c374 { ((iden & A->A) in (~~(iden & A->A) . (((A->P) . (A->P)) & ((iden & A->A) . r)))) implies ((iden & K->K) in (~~(iden & K->K) . (((K->(P&K)) . (K->(P&K))) & ((iden & K->K) . (r & K->K))))) }
k374: check c374 for 5
assert c375 { (all x: A | some x.(~~(iden & A->A) . (((A->P) . (A->P)) & ((iden & A->A) . r)))) implies (all x: K | some x.(~~(iden & K->K) . (((K->(P&K)) . (K->(P&K))) & ((iden & K->K) . (r & K->K))))) }
k375: check c375 for 5
assert c376 { ~(K->(P&K)) = ~(A->P) & K->K }
k376: check c376 for 5
assert c377 { ^~(((P&K)->K) + (q & K->K)) in ^~((P->A) + q) }
k377: check c377 for 5
assert c378 { ((P->A) in (iden & A->A)) implies (((P&K)->K) in (iden & K->K)) }
k378: check c378 for 5
assert c379 { (no (P->A) & (iden & A->A)) implies (no ((P&K)->K) & (iden & K->K)) }
k379: check c379 for 5
assert c380 { (all x: A | lone x.((((A->P) - (iden & A->A)) . ((P->A) & (iden & A->A))) - (iden & A->A))) implies (all x: K | lone x.((((K->(P&K)) - (iden & K->K)) . (((P&K)->K) & (iden & K->K))) - (iden & K->K))) }
k380: check c380 for 5
assert c381 { ((((iden & K->K) + (iden & K->K)) - (K->(P&K))) . (^((P&K)->K) + (iden & K->K))) = ((((iden & A->A) + (iden & A->A)) - (A->P)) . (^(P->A) + (iden & A->A))) & K->K }
k381: check c381 for 5
assert c382 { ((P->P) in ^(((iden & A->A) - (A->P)) . (iden & A->A))) implies (((P&K)->(P&K)) in ^(((iden & K->K) - (K->(P&K))) . (iden & K->K))) }
k382: check c382 for 5
assert c383 { (all x: A | some x.^(((iden & A->A) - (A->P)) . (iden & A->A))) implies (all x: K | some x.^(((iden & K->K) - (K->(P&K))) . (iden & K->K))) }
k383: check c383 for 5
assert c384 { (iden & K->K) = (iden & A->A) & K->K }
k384: check c384 for 5
assert c385 { ((^(r & K->K) . (^(r & K->K) + (iden & K->K))) & (((K->(P&K)) . ((P&K)->(P&K))) . ((K->(P&K)) - ((P&K)->K)))) in ((^r . (^r + (iden & A->A))) & (((A->P) . (P->P)) . ((A->P) - (P->A)))) }
k385: check c385 for 5
assert c386 { ((^(^(A->P) . ~r) + (iden & A->A)) in ~(((iden & A->A) + q) & q)) implies ((^(^(K->(P&K)) . ~(r & K->K)) + (iden & K->K)) in ~(((iden & K->K) + (q & K->K)) & (q & K->K))) }
k386: check c386 for 5
assert c387 { (no (^(^(A->P) . ~r) + (iden & A->A)) & ~(((iden & A->A) + q) & q)) implies (no (^(^(K->(P&K)) . ~(r & K->K)) + (iden & K->K)) & ~(((iden & K->K) + (q & K->K)) & (q & K->K))) }
k387: check c387 for 5
assert c388 { (all x: A | lone x.(A->P)) implies (all x: K | lone x.(K->(P&K))) }
k388: check c388 for 5
assert c389 { (^^((P&K)->K) . ^((K->(P&K)) + (iden & K->K))) = (^^(P->A) . ^((A->P) + (iden & A->A))) & K->K }
k389: check c389 for 5
assert c390 { ((~(q - (iden & A->A)) - ((A->P) & ((P->P) - (P->P)))) in ((~r . ((A->P) & (A->P))) . ^(q - r))) implies ((~((q & K->K) - (iden & K->K)) - ((K->(P&K)) & (((P&K)->(P&K)) - ((P&K)->(P&K))))) in ((~(r & K->K) . ((K->(P&K)) & (K->(P&K)))) . ^((q & K->K) - (r & K->K)))) }
k390: check c390 for 5
assert c391 { (all x: A | some x.((~r . ((A->P) & (A->P))) . ^(q - r))) implies (all x: K | some x.((~(r & K->K) . ((K->(P&K)) & (K->(P&K)))) . ^((q & K->K) - (r & K->K)))) }
k391: check c391 for 5
assert c392 { (iden & K->K) = (iden & A->A) & K->K }
k392: check c392 for 5
assert c393 { ((^((iden & K->K) + (iden & K->K)) + (iden & K->K)) . (~(q & K->K) & ^(iden & K->K))) in ((^((iden & A->A) + (iden & A->A)) + (iden & A->A)) . (~q & ^(iden & A->A))) }
k393: check c393 for 5
assert c394 { ((A->P) in (~((P->P) - (iden & A->A)) & ((r + (A->P)) - r))) implies ((K->(P&K)) in (~(((P&K)->(P&K)) - (iden & K->K)) & (((r & K->K) + (K->(P&K))) - (r & K->K)))) }
k394: check c394 for 5
assert c395 { (no (A->P) & (~((P->P) - (iden & A->A)) & ((r + (A->P)) - r))) implies (no (K->(P&K)) & (~(((P&K)->(P&K)) - (iden & K->K)) & (((r & K->K) + (K->(P&K))) - (r & K->K)))) }
k395: check c395 for 5
assert c396 { (all x: A | lone x.(((q & (A->P)) & (r + q)) & ((P->P) . ^q))) implies (all x: K | lone x.((((q & K->K) & (K->(P&K))) & ((r & K->K) + (q & K->K))) & (((P&K)->(P&K)) . ^(q & K->K)))) }
k396: check c396 for 5
assert c397 { ((((q & K->K) . (K->(P&K))) & (^(iden & K->K) + (iden & K->K))) . ((^(iden & K->K) + (iden & K->K)) . ((K->(P&K)) . (iden & K->K)))) = (((q . (A->P)) & (^(iden & A->A) + (iden & A->A))) . ((^(iden & A->A) + (iden & A->A)) . ((A->P) . (iden & A->A)))) & K->K }
k397: check c397 for 5
assert c398 { (((((iden & A->A) & (iden & A->A)) + (P->A)) - (A->P)) in ((((P->A) & q) - (P->P)) . (~(P->A) + ~r))) implies (((((iden & K->K) & (iden & K->K)) + ((P&K)->K)) - (K->(P&K))) in (((((P&K)->K) & (q & K->K)) - ((P&K)->(P&K))) . (~((P&K)->K) + ~(r & K->K)))) }
k398: check c398 for 5
assert c399 { (all x: A | some x.((((P->A) & q) - (P->P)) . (~(P->A) + ~r))) implies (all x: K | some x.(((((P&K)->K) & (q & K->K)) - ((P&K)->(P&K))) . (~((P&K)->K) + ~(r & K->K)))) }
k399: check c399 for 5
assert c400 { ((((r & K->K) + ((P&K)->(P&K))) & ((P&K)->K)) - (K->(P&K))) = (((r + (P->P)) & (P->A)) - (A->P)) & K->K }
k400: check c400 for 5
assert c401 { ^(q & K->K) in ^q }
k401: check c401 for 5
assert c402 { ((r - (P->P)) in q) implies (((r & K->K) - ((P&K)->(P&K))) in (q & K->K)) }
k402: check c402 for 5
assert c403 { (no (r - (P->P)) & q) implies (no ((r & K->K) - ((P&K)->(P&K))) & (q & K->K)) }
k403: check c403 for 5
assert c404 { (all x: A | lone x.^(q . ((iden & A->A) + r))) implies (all x: K | lone x.^((q & K->K) . ((iden & K->K) + (r & K->K)))) }
k404: check c404 for 5
assert c405 { (^(((q & K->K) & ((P&K)->K)) - ((K->(P&K)) + (q & K->K))) + (iden & K->K)) = (^((q & (P->A)) - ((A->P) + q)) + (iden & A->A)) & K->K }
k405: check c405 for 5
assert c406 { (((P->P) & (iden & A->A)) in ((((iden & A->A) + (A->P)) - (r & q)) + ((^q + (iden & A->A)) . ((P->A) - (P->P))))) implies ((((P&K)->(P&K)) & (iden & K->K)) in ((((iden & K->K) + (K->(P&K))) - ((r & K->K) & (q & K->K))) + ((^(q & K->K) + (iden & K->K)) . (((P&K)->K) - ((P&K)->(P&K)))))) }
k406: check c406 for 5
assert c407 { (all x: A | some x.((((iden & A->A) + (A->P)) - (r & q)) + ((^q + (iden & A->A)) . ((P->A) - (P->P))))) implies (all x: K | some x.((((iden & K->K) + (K->(P&K))) - ((r & K->K) & (q & K->K))) + ((^(q & K->K) + (iden & K->K)) . (((P&K)->K) - ((P&K)->(P&K)))))) }
k407: check c407 for 5
assert c408 { ((K->(P&K)) - ~((q & K->K) + ((P&K)->(P&K)))) = ((A->P) - ~(q + (P->P))) & K->K }
k408: check c408 for 5
assert c409 { (iden & K->K) in (iden & A->A) }
k409: check c409 for 5
assert c410 { (((^~(P->A) + (iden & A->A)) - (A->P)) in (iden & A->A)) implies (((^~((P&K)->K) + (iden & K->K)) - (K->(P&K))) in (iden & K->K)) }
k410: check c410 for 5
assert c411 { (no ((^~(P->A) + (iden & A->A)) - (A->P)) & (iden & A->A)) implies (no ((^~((P&K)->K) + (iden & K->K)) - (K->(P&K))) & (iden & K->K)) }
k411: check c411 for 5
assert c412 { (all x: A | lone x.((((iden & A->A) . (P->P)) . ~(A->P)) - (((P->P) & (iden & A->A)) & (r + q)))) implies (all x: K | lone x.((((iden & K->K) . ((P&K)->(P&K))) . ~(K->(P&K))) - ((((P&K)->(P&K)) & (iden & K->K)) & ((r & K->K) + (q & K->K))))) }
k412: check c412 for 5
assert c413 { ~((((P&K)->(P&K)) - (K->(P&K))) . ((iden & K->K) - (iden & K->K))) = ~(((P->P) - (A->P)) . ((iden & A->A) - (iden & A->A))) & K->K }
k413: check c413 for 5
assert c414 { (((iden & A->A) + (P->A)) in (^((P->A) - r) - ((P->A) + (P->P)))) implies (((iden & K->K) + ((P&K)->K)) in (^(((P&K)->K) - (r & K->K)) - (((P&K)->K) + ((P&K)->(P&K))))) }
k414: check c414 for 5
assert c415 { (all x: A | some x.(^((P->A) - r) - ((P->A) + (P->P)))) implies (all x: K | some x.(^(((P&K)->K) - (r & K->K)) - (((P&K)->K) + ((P&K)->(P&K))))) }
k415: check c415 for 5
assert c416 { ((P&K)->K) = (P->A) & K->K }
k416: check c416 for 5
assert c417 { (^(^((P&K)->(P&K)) + (iden & K->K)) . ^((iden & K->K) . ((P&K)->(P&K)))) in (^(^(P->P) + (iden & A->A)) . ^((iden & A->A) . (P->P))) }
k417: check c417 for 5
assert c418 { (~(((P->A) & (A->P)) & ((A->P) & q)) in ((((iden & A->A) - (P->A)) - (P->A)) - q)) implies (~((((P&K)->K) & (K->(P&K))) & ((K->(P&K)) & (q & K->K))) in ((((iden & K->K) - ((P&K)->K)) - ((P&K)->K)) - (q & K->K))) }
k418: check c418 for 5
assert c419 { (no ~(((P->A) & (A->P)) & ((A->P) & q)) & ((((iden & A->A) - (P->A)) - (P->A)) - q)) implies (no ~((((P&K)->K) & (K->(P&K))) & ((K->(P&K)) & (q & K->K))) & ((((iden & K->K) - ((P&K)->K)) - ((P&K)->K)) - (q & K->K))) }
k419: check c419 for 5
assert c420 { (all x: A | lone x.(^((P->A) - (P->P)) & ^(q . (P->A)))) implies (all x: K | lone x.(^(((P&K)->K) - ((P&K)->(P&K))) & ^((q & K->K) . ((P&K)->K)))) }
k420: check c420 for 5
assert c421 { ^~((r & K->K) - (K->(P&K))) = ^~(r - (A->P)) & K->K }
k421: check c421 for 5
assert c422 { (((P->A) & (iden & A->A)) in (~((P->A) . (iden & A->A)) + (((P->A) - q) . (^q + (iden & A->A))))) implies ((((P&K)->K) & (iden & K->K)) in (~(((P&K)->K) . (iden & K->K)) + ((((P&K)->K) - (q & K->K)) . (^(q & K->K) + (iden & K->K))))) }
k422: check c422 for 5
assert c423 { (all x: A | some x.(~((P->A) . (iden & A->A)) + (((P->A) - q) . (^q + (iden & A->A))))) implies (all x: K | some x.(~(((P&K)->K) . (iden & K->K)) + ((((P&K)->K) - (q & K->K)) . (^(q & K->K) + (iden & K->K))))) }
k423: check c423 for 5
assert c424 { ((((P&K)->(P&K)) - (iden & K->K)) & (((P&K)->(P&K)) + (((P&K)->(P&K)) & (K->(P&K))))) = (((P->P) - (iden & A->A)) & ((P->P) + ((P->P) & (A->P)))) & K->K }
k424: check c424 for 5
assert c425 { (^(((P&K)->K) . ((P&K)->(P&K))) & (^((r & K->K) . ((P&K)->K)) + (iden & K->K))) in (^((P->A) . (P->P)) & (^(r . (P->A)) + (iden & A->A))) }
k425: check c425 for 5
assert c426 { ((((^(P->P) + (iden & A->A)) . ^(A->P)) + (((A->P) + (A->P)) . ^(iden & A->A))) in (r + ((A->P) & (r - (P->P))))) implies ((((^((P&K)->(P&K)) + (iden & K->K)) . ^(K->(P&K))) + (((K->(P&K)) + (K->(P&K))) . ^(iden & K->K))) in ((r & K->K) + ((K->(P&K)) & ((r & K->K) - ((P&K)->(P&K)))))) }
k426: check c426 for 5
assert c427 { (no (((^(P->P) + (iden & A->A)) . ^(A->P)) + (((A->P) + (A->P)) . ^(iden & A->A))) & (r + ((A->P) & (r - (P->P))))) implies (no (((^((P&K)->(P&K)) + (iden & K->K)) . ^(K->(P&K))) + (((K->(P&K)) + (K->(P&K))) . ^(iden & K->K))) & ((r & K->K) + ((K->(P&K)) & ((r & K->K) - ((P&K)->(P&K)))))) }
k427: check c427 for 5
assert c428 { (all x: A | lone x.(^(((P->A) . (P->P)) + ((iden & A->A) . (iden & A->A))) + (iden & A->A))) implies (all x: K | lone x.(^((((P&K)->K) . ((P&K)->(P&K))) + ((iden & K->K) . (iden & K->K))) + (iden & K->K))) }
k428: check c428 for 5
assert c429 { (~((iden & K->K) . (q & K->K)) . (((r & K->K) . ((P&K)->(P&K))) - (iden & K->K))) = (~((iden & A->A) . q) . ((r . (P->P)) - (iden & A->A))) & K->K }
k429: check c429 for 5
assert c430 { (((((P->P) & (iden & A->A)) & q) + (q & (iden & A->A))) in (^r + (iden & A->A))) implies ((((((P&K)->(P&K)) & (iden & K->K)) & (q & K->K)) + ((q & K->K) & (iden & K->K))) in (^(r & K->K) + (iden & K->K))) }
k430: check c430 for 5
assert c431 { (all x: A | some x.(^r + (iden & A->A))) implies (all x: K | some x.(^(r & K->K) + (iden & K->K))) }
k431: check c431 for 5
assert c432 { ((((P&K)->K) & ((q & K->K) & ((P&K)->K))) + ((((P&K)->(P&K)) - ((P&K)->(P&K))) - (K->(P&K)))) = (((P->A) & (q & (P->A))) + (((P->P) - (P->P)) - (A->P))) & K->K }
k432: check c432 for 5
assert c433 { (K->(P&K)) in (A->P) }
k433: check c433 for 5
assert c434 { (((q + (r . (P->P))) & ((^(iden & A->A) + (iden & A->A)) + ((A->P) - (iden & A->A)))) in (A->P)) implies ((((q & K->K) + ((r & K->K) . ((P&K)->(P&K)))) & ((^(iden & K->K) + (iden & K->K)) + ((K->(P&K)) - (iden & K->K)))) in (K->(P&K))) }
k434: check c434 for 5
assert c435 { (no ((q + (r . (P->P))) & ((^(iden & A->A) + (iden & A->A)) + ((A->P) - (iden & A->A)))) & (A->P)) implies (no (((q & K->K) + ((r & K->K) . ((P&K)->(P&K)))) & ((^(iden & K->K) + (iden & K->K)) + ((K->(P&K)) - (iden & K->K)))) & (K->(P&K))) }
k435: check c435 for 5
assert c436 { (all x: A | lone x.((((P->A) + (iden & A->A)) & (A->P)) . (((P->A) & (iden & A->A)) & (P->A)))) implies (all x: K | lone x.(((((P&K)->K) + (iden & K->K)) & (K->(P&K))) . ((((P&K)->K) & (iden & K->K)) & ((P&K)->K)))) }
k436: check c436 for 5
assert c437 { ((^((P&K)->K) - ((P&K)->(P&K))) . (~(q & K->K) . ((K->(P&K)) . ((P&K)->(P&K))))) = ((^(P->A) - (P->P)) . (~q . ((A->P) . (P->P)))) & K->K }
k437: check c437 for 5
assert c438 { (~(A->P) in ((r - (A->P)) . ^(^r + (iden & A->A)))) implies (~(K->(P&K)) in (((r & K->K) - (K->(P&K))) . ^(^(r & K->K) + (iden & K->K)))) }
k438: check c438 for 5
assert c439 { (all x: A | some x.((r - (A->P)) . ^(^r + (iden & A->A)))) implies (all x: K | some x.(((r & K->K) - (K->(P&K))) . ^(^(r & K->K) + (iden & K->K)))) }
k439: check c439 for 5
assert c440 { ((P&K)->(P&K)) = (P->P) & K->K }
k440: check c440 for 5
assert c441 { ^^((iden & K->K) + ((P&K)->K)) in ^^((iden & A->A) + (P->A)) }
k441: check c441 for 5
assert c442 { (q in (iden & A->A)) implies ((q & K->K) in (iden & K->K)) }
k442: check c442 for 5
assert c443 { (no q & (iden & A->A)) implies (no (q & K->K) & (iden & K->K)) }
k443: check c443 for 5
assert c444 { (all x: A | lone x.((((iden & A->A) + (P->P)) - (A->P)) . ((P->A) + ((P->P) & r)))) implies (all x: K | lone x.((((iden & K->K) + ((P&K)->(P&K))) - (K->(P&K))) . (((P&K)->K) + (((P&K)->(P&K)) & (r & K->K))))) }
k444: check c444 for 5
assert c445 { ((((P&K)->(P&K)) - ~((P&K)->(P&K))) . (^^(iden & K->K) + (iden & K->K))) = (((P->P) - ~(P->P)) . (^^(iden & A->A) + (iden & A->A))) & K->K }
k445: check c445 for 5
assert c446 { ((r + (P->P)) in ^((q - (iden & A->A)) - ((iden & A->A) + (A->P)))) implies (((r & K->K) + ((P&K)->(P&K))) in ^(((q & K->K) - (iden & K->K)) - ((iden & K->K) + (K->(P&K))))) }
k446: check c446 for 5
assert c447 { (all x: A | some x.^((q - (iden & A->A)) - ((iden & A->A) + (A->P)))) implies (all x: K | some x.^(((q & K->K) - (iden & K->K)) - ((iden & K->K) + (K->(P&K))))) }
k447: check c447 for 5
assert c448 { ((((r & K->K) & (iden & K->K)) & (iden & K->K)) + (r & K->K)) = (((r & (iden & A->A)) & (iden & A->A)) + r) & K->K }
k448: check c448 for 5
assert c449 { ~^((iden & K->K) + ((P&K)->(P&K))) in ~^((iden & A->A) + (P->P)) }
k449: check c449 for 5
assert c450 { (^^(q . (P->A)) in q) implies (^^((q & K->K) . ((P&K)->K)) in (q & K->K)) }
k450: check c450 for 5
assert c451 { (no ^^(q . (P->A)) & q) implies (no ^^((q & K->K) . ((P&K)->K)) & (q & K->K)) }
k451: check c451 for 5
assert c452 { (all x: A | lone x.(((^r + (iden & A->A)) . ~(A->P)) . (^q & (q & (P->A))))) implies (all x: K | lone x.(((^(r & K->K) + (iden & K->K)) . ~(K->(P&K))) . (^(q & K->K) & ((q & K->K) & ((P&K)->K))))) }
k452: check c452 for 5
assert c453 { (((((P&K)->K) . (iden & K->K)) . (iden & K->K)) - ((P&K)->K)) = ((((P->A) . (iden & A->A)) . (iden & A->A)) - (P->A)) & K->K }
k453: check c453 for 5
assert c454 { ((A->P) in (((q - r) + (P->P)) . ^(iden & A->A))) implies ((K->(P&K)) in ((((q & K->K) - (r & K->K)) + ((P&K)->(P&K))) . ^(iden & K->K))) }
k454: check c454 for 5
assert c455 { (all x: A | some x.(((q - r) + (P->P)) . ^(iden & A->A))) implies (all x: K | some x.((((q & K->K) - (r & K->K)) + ((P&K)->(P&K))) . ^(iden & K->K))) }
k455: check c455 for 5
assert c456 { (q & K->K) = q & K->K }
k456: check c456 for 5
assert c457 { ^(^^(iden & K->K) + (iden & K->K)) in ^(^^(iden & A->A) + (iden & A->A)) }
k457: check c457 for 5
assert c458 { (((((P->A) & (P->P)) . (^(iden & A->A) + (iden & A->A))) + (((P->A) & q) . (^(iden & A->A) + (iden & A->A)))) in ((A->P) + ~(q & q))) implies ((((((P&K)->K) & ((P&K)->(P&K))) . (^(iden & K->K) + (iden & K->K))) + ((((P&K)->K) & (q & K->K)) . (^(iden & K->K) + (iden & K->K)))) in ((K->(P&K)) + ~((q & K->K) & (q & K->K)))) }
k458: check c458 for 5
assert c459 { (no ((((P->A) & (P->P)) . (^(iden & A->A) + (iden & A->A))) + (((P->A) & q) . (^(iden & A->A) + (iden & A->A)))) & ((A->P) + ~(q & q))) implies (no (((((P&K)->K) & ((P&K)->(P&K))) . (^(iden & K->K) + (iden & K->K))) + ((((P&K)->K) & (q & K->K)) . (^(iden & K->K) + (iden & K->K)))) & ((K->(P&K)) + ~((q & K->K) & (q & K->K)))) }
k459: check c459 for 5
assert c460 { (all x: A | lone x.~((r & (iden & A->A)) & ((P->P) & (iden & A->A)))) implies (all x: K | lone x.~(((r & K->K) & (iden & K->K)) & (((P&K)->(P&K)) & (iden & K->K)))) }
k460: check c460 for 5
assert c461 { ~(((K->(P&K)) . (q & K->K)) - (K->(P&K))) = ~(((A->P) . q) - (A->P)) & K->K }
k461: check c461 for 5
assert c462 { ((q - q) in (^(^r + (iden & A->A)) . ((iden & A->A) & ((iden & A->A) + (P->P))))) implies (((q & K->K) - (q & K->K)) in (^(^(r & K->K) + (iden & K->K)) . ((iden & K->K) & ((iden & K->K) + ((P&K)->(P&K)))))) }
k462: check c462 for 5
assert c463 { (all x: A | some x.(^(^r + (iden & A->A)) . ((iden & A->A) & ((iden & A->A) + (P->P))))) implies (all x: K | some x.(^(^(r & K->K) + (iden & K->K)) . ((iden & K->K) & ((iden & K->K) + ((P&K)->(P&K)))))) }
k463: check c463 for 5
assert c464 { ((K->(P&K)) + ((r & K->K) & (((P&K)->(P&K)) + (q & K->K)))) = ((A->P) + (r & ((P->P) + q))) & K->K }
k464: check c464 for 5
assert c465 { ((((K->(P&K)) . ((P&K)->K)) + ((iden & K->K) . (q & K->K))) & ~((r & K->K) + (iden & K->K))) in ((((A->P) . (P->A)) + ((iden & A->A) . q)) & ~(r + (iden & A->A))) }
k465: check c465 for 5
assert c466 { ((((q & r) & ~r) . (((P->A) . (P->A)) & ((A->P) & r))) in q) implies (((((q & K->K) & (r & K->K)) & ~(r & K->K)) . ((((P&K)->K) . ((P&K)->K)) & ((K->(P&K)) & (r & K->K)))) in (q & K->K)) }
k466: check c466 for 5
assert c467 { (no (((q & r) & ~r) . (((P->A) . (P->A)) & ((A->P) & r))) & q) implies (no ((((q & K->K) & (r & K->K)) & ~(r & K->K)) . ((((P&K)->K) . ((P&K)->K)) & ((K->(P&K)) & (r & K->K)))) & (q & K->K)) }
k467: check c467 for 5
assert c468 { (all x: A | lone x.(((P->A) - ((A->P) - (P->P))) & (((P->P) & (P->P)) & (P->P)))) implies (all x: K | lone x.((((P&K)->K) - ((K->(P&K)) - ((P&K)->(P&K)))) & ((((P&K)->(P&K)) & ((P&K)->(P&K))) & ((P&K)->(P&K))))) }
k468: check c468 for 5
assert c469 { (((P&K)->K) . (((iden & K->K) . (K->(P&K))) & (((P&K)->(P&K)) . (K->(P&K))))) = ((P->A) . (((iden & A->A) . (A->P)) & ((P->P) . (A->P)))) & K->K }
k469: check c469 for 5
assert c470 { ((~((P->A) & (A->P)) - ~((P->A) & r)) in ^(((iden & A->A) - q) + ((P->P) . (P->P)))) implies ((~(((P&K)->K) & (K->(P&K))) - ~(((P&K)->K) & (r & K->K))) in ^(((iden & K->K) - (q & K->K)) + (((P&K)->(P&K)) . ((P&K)->(P&K))))) }
k470: check c470 for 5
assert c471 { (all x: A | some x.^(((iden & A->A) - q) + ((P->P) . (P->P)))) implies (all x: K | some x.^(((iden & K->K) - (q & K->K)) + (((P&K)->(P&K)) . ((P&K)->(P&K))))) }
k471: check c471 for 5
assert c472 { ((P&K)->K) = (P->A) & K->K }
k472: check c472 for 5
assert c473 { ((((K->(P&K)) & (r & K->K)) - ((P&K)->(P&K))) & (((P&K)->(P&K)) - (iden & K->K))) in ((((A->P) & r) - (P->P)) & ((P->P) - (iden & A->A))) }
k473: check c473 for 5
assert c474 { ((^((^(P->A) + (iden & A->A)) & ((iden & A->A) . (P->A))) + (iden & A->A)) in (P->P)) implies ((^((^((P&K)->K) + (iden & K->K)) & ((iden & K->K) . ((P&K)->K))) + (iden & K->K)) in ((P&K)->(P&K))) }
k474: check c474 for 5
assert c475 { (no (^((^(P->A) + (iden & A->A)) & ((iden & A->A) . (P->A))) + (iden & A->A)) & (P->P)) implies (no (^((^((P&K)->K) + (iden & K->K)) & ((iden & K->K) . ((P&K)->K))) + (iden & K->K)) & ((P&K)->(P&K))) }
k475: check c475 for 5
assert c476 { (all x: A | lone x.(^(^((iden & A->A) - (P->P)) + (iden & A->A)) + (iden & A->A))) implies (all x: K | lone x.(^(^((iden & K->K) - ((P&K)->(P&K))) + (iden & K->K)) + (iden & K->K))) }
k476: check c476 for 5
assert c477 { (^((K->(P&K)) - (iden & K->K)) . (((q & K->K) . (r & K->K)) & (K->(P&K)))) = (^((A->P) - (iden & A->A)) . ((q . r) & (A->P))) & K->K }
k477: check c477 for 5
assert c478 { ((A->P) in ((((iden & A->A) & (P->P)) + (r . (iden & A->A))) . (q - (r - q)))) implies ((K->(P&K)) in ((((iden & K->K) & ((P&K)->(P&K))) + ((r & K->K) . (iden & K->K))) . ((q & K->K) - ((r & K->K) - (q & K->K))))) }
k478: check c478 for 5
assert c479 { (all x: A | some x.((((iden & A->A) & (P->P)) + (r . (iden & A->A))) . (q - (r - q)))) implies (all x: K | some x.((((iden & K->K) & ((P&K)->(P&K))) + ((r & K->K) . (iden & K->K))) . ((q & K->K) - ((r & K->K) - (q & K->K))))) }
k479: check c479 for 5
assert c480 { ((q & K->K) & (((P&K)->(P&K)) - (iden & K->K))) = (q & ((P->P) - (iden & A->A))) & K->K }
k480: check c480 for 5
assert c481 { (((P&K)->(P&K)) + (((iden & K->K) + (q & K->K)) & (q & K->K))) in ((P->P) + (((iden & A->A) + q) & q)) }
k481: check c481 for 5
assert c482 { (~((iden & A->A) - (P->A)) in (((A->P) & r) - ~((P->A) - r))) implies (~((iden & K->K) - ((P&K)->K)) in (((K->(P&K)) & (r & K->K)) - ~(((P&K)->K) - (r & K->K)))) }
k482: check c482 for 5
assert c483 { (no ~((iden & A->A) - (P->A)) & (((A->P) & r) - ~((P->A) - r))) implies (no ~((iden & K->K) - ((P&K)->K)) & (((K->(P&K)) & (r & K->K)) - ~(((P&K)->K) - (r & K->K)))) }
k483: check c483 for 5
assert c484 { (all x: A | lone x.((((P->P) + q) . ((iden & A->A) . (P->A))) . r)) implies (all x: K | lone x.(((((P&K)->(P&K)) + (q & K->K)) . ((iden & K->K) . ((P&K)->K))) . (r & K->K))) }
k484: check c484 for 5
assert c485 { ^((((P&K)->(P&K)) + (K->(P&K))) . ((q & K->K) + (r & K->K))) = ^(((P->P) + (A->P)) . (q + r)) & K->K }
k485: check c485 for 5
assert c486 { (q in (~((iden & A->A) + (iden & A->A)) + ^~(P->A))) implies ((q & K->K) in (~((iden & K->K) + (iden & K->K)) + ^~((P&K)->K))) }
k486: check c486 for 5
assert c487 { (all x: A | some x.(~((iden & A->A) + (iden & A->A)) + ^~(P->A))) implies (all x: K | some x.(~((iden & K->K) + (iden & K->K)) + ^~((P&K)->K))) }
k487: check c487 for 5
assert c488 { (K->(P&K)) = (A->P) & K->K }
k488: check c488 for 5
assert c489 { ^((P&K)->K) in ^(P->A) }
k489: check c489 for 5
assert c490 { (((((A->P) . q) & (iden & A->A)) . (((iden & A->A) & (iden & A->A)) + (r . (P->A)))) in (iden & A->A)) implies (((((K->(P&K)) . (q & K->K)) & (iden & K->K)) . (((iden & K->K) & (iden & K->K)) + ((r & K->K) . ((P&K)->K)))) in (iden & K->K)) }
k490: check c490 for 5
assert c491 { (no ((((A->P) . q) & (iden & A->A)) . (((iden & A->A) & (iden & A->A)) + (r . (P->A)))) & (iden & A->A)) implies (no ((((K->(P&K)) . (q & K->K)) & (iden & K->K)) . (((iden & K->K) & (iden & K->K)) + ((r & K->K) . ((P&K)->K)))) & (iden & K->K)) }
k491: check c491 for 5
assert c492 { (all x: A | lone x.(r & ((A->P) + (P->P)))) implies (all x: K | lone x.((r & K->K) & ((K->(P&K)) + ((P&K)->(P&K))))) }
k492: check c492 for 5
assert c493 { ((((K->(P&K)) - (r & K->K)) . ((K->(P&K)) . (q & K->K))) & ((q & K->K) - ((iden & K->K) + (r & K->K)))) = ((((A->P) - r) . ((A->P) . q)) & (q - ((iden & A->A) + r))) & K->K }
k493: check c493 for 5
assert c494 { (q in ((^((iden & A->A) + (A->P)) + (iden & A->A)) & (^(P->P) + (iden & A->A)))) implies ((q & K->K) in ((^((iden & K->K) + (K->(P&K))) + (iden & K->K)) & (^((P&K)->(P&K)) + (iden & K->K)))) }
k494: check c494 for 5
assert c495 { (all x: A | some x.((^((iden & A->A) + (A->P)) + (iden & A->A)) & (^(P->P) + (iden & A->A)))) implies (all x: K | some x.((^((iden & K->K) + (K->(P&K))) + (iden & K->K)) & (^((P&K)->(P&K)) + (iden & K->K)))) }
k495: check c495 for 5
assert c496 { (((P&K)->K) & ~(((P&K)->K) & (q & K->K))) = ((P->A) & ~((P->A) & q)) & K->K }
k496: check c496 for 5
assert c497 { ((((K->(P&K)) . ((P&K)->(P&K))) . ((K->(P&K)) & (K->(P&K)))) . ((^(K->(P&K)) + (iden & K->K)) . ((K->(P&K)) & (iden & K->K)))) in ((((A->P) . (P->P)) . ((A->P) & (A->P))) . ((^(A->P) + (iden & A->A)) . ((A->P) & (iden & A->A)))) }
k497: check c497 for 5
assert c498 { (^((P->A) + (r + q)) in (A->P)) implies (^(((P&K)->K) + ((r & K->K) + (q & K->K))) in (K->(P&K))) }
k498: check c498 for 5
assert c499 { (no ^((P->A) + (r + q)) & (A->P)) implies (no ^(((P&K)->K) + ((r & K->K) + (q & K->K))) & (K->(P&K))) }
k499: check c499 for 5
assert c500 { (all x: A | lone x.(iden & A->A)) implies (all x: K | lone x.(iden & K->K)) }
k500: check c500 for 5
assert c501 { (^(((P&K)->(P&K)) . ((P&K)->(P&K))) . ((^((P&K)->(P&K)) + (iden & K->K)) . ~(iden & K->K))) = (^((P->P) . (P->P)) . ((^(P->P) + (iden & A->A)) . ~(iden & A->A))) & K->K }
k501: check c501 for 5
assert c502 { (~((r & r) & ((iden & A->A) - q)) in (((q - (iden & A->A)) & ^(P->A)) - (A->P))) implies (~(((r & K->K) & (r & K->K)) & ((iden & K->K) - (q & K->K))) in ((((q & K->K) - (iden & K->K)) & ^((P&K)->K)) - (K->(P&K)))) }
k502: check c502 for 5
assert c503 { (all x: A | some x.(((q - (iden & A->A)) & ^(P->A)) - (A->P))) implies (all x: K | some x.((((q & K->K) - (iden & K->K)) & ^((P&K)->K)) - (K->(P&K)))) }
k503: check c503 for 5
assert c504 { (iden & K->K) = (iden & A->A) & K->K }
k504: check c504 for 5
assert c505 { ((((iden & K->K) + (q & K->K)) - ((K->(P&K)) - (r & K->K))) + ((((P&K)->K) & (q & K->K)) - ((iden & K->K) & (K->(P&K))))) in ((((iden & A->A) + q) - ((A->P) - r)) + (((P->A) & q) - ((iden & A->A) & (A->P)))) }
k505: check c505 for 5
assert c506 { ((P->A) in (P->P)) implies (((P&K)->K) in ((P&K)->(P&K))) }
k506: check c506 for 5
assert c507 { (no (P->A) & (P->P)) implies (no ((P&K)->K) & ((P&K)->(P&K))) }
k507: check c507 for 5
assert c508 { (all x: A | lone x.(P->P)) implies (all x: K | lone x.((P&K)->(P&K))) }
k508: check c508 for 5
assert c509 { ((^^((P&K)->K) + (iden & K->K)) . ^((r & K->K) & (r & K->K))) = ((^^(P->A) + (iden & A->A)) . ^(r & r)) & K->K }
k509: check c509 for 5
assert c510 { (r in (^(P->A) + (iden & A->A))) implies ((r & K->K) in (^((P&K)->K) + (iden & K->K))) }
k510: check c510 for 5
assert c511 { (all x: A | some x.(^(P->A) + (iden & A->A))) implies (all x: K | some x.(^((P&K)->K) + (iden & K->K))) }
k511: check c511 for 5
assert c512 { (((P&K)->K) + ((r & K->K) + (((P&K)->(P&K)) & (r & K->K)))) = ((P->A) + (r + ((P->P) & r))) & K->K }
k512: check c512 for 5
assert c513 { ~(^(r & K->K) . ~(K->(P&K))) in ~(^r . ~(A->P)) }
k513: check c513 for 5
assert c514 { (((((P->P) . q) . r) . (((A->P) . r) & (^(P->P) + (iden & A->A)))) in ((~(P->A) - ((A->P) + r)) - (((P->P) - (iden & A->A)) & (iden & A->A)))) implies ((((((P&K)->(P&K)) . (q & K->K)) . (r & K->K)) . (((K->(P&K)) . (r & K->K)) & (^((P&K)->(P&K)) + (iden & K->K)))) in ((~((P&K)->K) - ((K->(P&K)) + (r & K->K))) - ((((P&K)->(P&K)) - (iden & K->K)) & (iden & K->K)))) }
k514: check c514 for 5
assert c515 { (no ((((P->P) . q) . r) . (((A->P) . r) & (^(P->P) + (iden & A->A)))) & ((~(P->A) - ((A->P) + r)) - (((P->P) - (iden & A->A)) & (iden & A->A)))) implies (no (((((P&K)->(P&K)) . (q & K->K)) . (r & K->K)) . (((K->(P&K)) . (r & K->K)) & (^((P&K)->(P&K)) + (iden & K->K)))) & ((~((P&K)->K) - ((K->(P&K)) + (r & K->K))) - ((((P&K)->(P&K)) - (iden & K->K)) & (iden & K->K)))) }
k515: check c515 for 5
assert c516 { (all x: A | lone x.(q . (((P->A) . (A->P)) & (r + r)))) implies (all x: K | lone x.((q & K->K) . ((((P&K)->K) . (K->(P&K))) & ((r & K->K) + (r & K->K))))) }
k516: check c516 for 5
assert c517 { ((^((K->(P&K)) - (r & K->K)) + (iden & K->K)) + (((K->(P&K)) + (iden & K->K)) + (((P&K)->(P&K)) - (iden & K->K)))) = ((^((A->P) - r) + (iden & A->A)) + (((A->P) + (iden & A->A)) + ((P->P) - (iden & A->A)))) & K->K }
k517: check c517 for 5
assert c518 { ((((A->P) & ((P->A) & (iden & A->A))) & (A->P)) in (((r - r) + ((iden & A->A) + (P->P))) . (((P->P) . (P->P)) & ~(A->P)))) implies ((((K->(P&K)) & (((P&K)->K) & (iden & K->K))) & (K->(P&K))) in ((((r & K->K) - (r & K->K)) + ((iden & K->K) + ((P&K)->(P&K)))) . ((((P&K)->(P&K)) . ((P&K)->(P&K))) & ~(K->(P&K))))) }
k518: check c518 for 5
assert c519 { (all x: A | some x.(((r - r) + ((iden & A->A) + (P->P))) . (((P->P) . (P->P)) & ~(A->P)))) implies (all x: K | some x.((((r & K->K) - (r & K->K)) + ((iden & K->K) + ((P&K)->(P&K)))) . ((((P&K)->(P&K)) . ((P&K)->(P&K))) & ~(K->(P&K))))) }
k519: check c519 for 5
assert c520 { ((((r & K->K) + ((P&K)->K)) - ((r & K->K) + (K->(P&K)))) & (K->(P&K))) = (((r + (P->A)) - (r + (A->P))) & (A->P)) & K->K }
k520: check c520 for 5
assert c521 { ((q & K->K) & ~(r & K->K)) in (q & ~r) }
k521: check c521 for 5
assert c522 { (((r & ((A->P) - r)) . (~(A->P) & (r - q))) in (~(q + (iden & A->A)) & (r & ((A->P) & r)))) implies ((((r & K->K) & ((K->(P&K)) - (r & K->K))) . (~(K->(P&K)) & ((r & K->K) - (q & K->K)))) in (~((q & K->K) + (iden & K->K)) & ((r & K->K) & ((K->(P&K)) & (r & K->K))))) }
k522: check c522 for 5
assert c523 { (no ((r & ((A->P) - r)) . (~(A->P) & (r - q))) & (~(q + (iden & A->A)) & (r & ((A->P) & r)))) implies (no (((r & K->K) & ((K->(P&K)) - (r & K->K))) . (~(K->(P&K)) & ((r & K->K) - (q & K->K)))) & (~((q & K->K) + (iden & K->K)) & ((r & K->K) & ((K->(P&K)) & (r & K->K))))) }
k523: check c523 for 5
assert c524 { (all x: A | lone x.((q . ^(iden & A->A)) . ((^r + (iden & A->A)) . ((iden & A->A) . q)))) implies (all x: K | lone x.(((q & K->K) . ^(iden & K->K)) . ((^(r & K->K) + (iden & K->K)) . ((iden & K->K) . (q & K->K))))) }
k524: check c524 for 5
assert c525 { ((((iden & K->K) . (K->(P&K))) - (K->(P&K))) . (((r & K->K) - (r & K->K)) . ((K->(P&K)) + ((P&K)->(P&K))))) = ((((iden & A->A) . (A->P)) - (A->P)) . ((r - r) . ((A->P) + (P->P)))) & K->K }
k525: check c525 for 5
assert c526 { (((((P->P) - (P->A)) - (iden & A->A)) & (((P->A) & r) - ((P->P) - q))) in ^~(q & (A->P))) implies ((((((P&K)->(P&K)) - ((P&K)->K)) - (iden & K->K)) & ((((P&K)->K) & (r & K->K)) - (((P&K)->(P&K)) - (q & K->K)))) in ^~((q & K->K) & (K->(P&K)))) }
k526: check c526 for 5
assert c527 { (all x: A | some x.^~(q & (A->P))) implies (all x: K | some x.^~((q & K->K) & (K->(P&K)))) }
k527: check c527 for 5
assert c528 { ((P&K)->(P&K)) = (P->P) & K->K }
k528: check c528 for 5
assert c529 { (~((iden & K->K) + ((P&K)->(P&K))) - (((P&K)->(P&K)) + ((iden & K->K) - ((P&K)->K)))) in (~((iden & A->A) + (P->P)) - ((P->P) + ((iden & A->A) - (P->A)))) }
k529: check c529 for 5
assert c530 { (((~(P->A) - r) + (((A->P) . (iden & A->A)) & (A->P))) in (((P->A) + (q - q)) & (((A->P) - (A->P)) & (q - (iden & A->A))))) implies (((~((P&K)->K) - (r & K->K)) + (((K->(P&K)) . (iden & K->K)) & (K->(P&K)))) in ((((P&K)->K) + ((q & K->K) - (q & K->K))) & (((K->(P&K)) - (K->(P&K))) & ((q & K->K) - (iden & K->K))))) }
k530: check c530 for 5
assert c531 { (no ((~(P->A) - r) + (((A->P) . (iden & A->A)) & (A->P))) & (((P->A) + (q - q)) & (((A->P) - (A->P)) & (q - (iden & A->A))))) implies (no ((~((P&K)->K) - (r & K->K)) + (((K->(P&K)) . (iden & K->K)) & (K->(P&K)))) & ((((P&K)->K) + ((q & K->K) - (q & K->K))) & (((K->(P&K)) - (K->(P&K))) & ((q & K->K) - (iden & K->K))))) }
k531: check c531 for 5
assert c532 { (all x: A | lone x.((A->P) . (((iden & A->A) . (iden & A->A)) & ((P->A) . (P->P))))) implies (all x: K | lone x.((K->(P&K)) . (((iden & K->K) . (iden & K->K)) & (((P&K)->K) . ((P&K)->(P&K)))))) }
k532: check c532 for 5
assert c533 { (^(((iden & K->K) - (r & K->K)) + ((iden & K->K) & (K->(P&K)))) + (iden & K->K)) = (^(((iden & A->A) - r) + ((iden & A->A) & (A->P))) + (iden & A->A)) & K->K }
k533: check c533 for 5
assert c534 { (((P->P) + ((A->P) + q)) in (((q & (A->P)) & ((iden & A->A) . (P->P))) - (P->P))) implies ((((P&K)->(P&K)) + ((K->(P&K)) + (q & K->K))) in ((((q & K->K) & (K->(P&K))) & ((iden & K->K) . ((P&K)->(P&K)))) - ((P&K)->(P&K)))) }
k534: check c534 for 5
assert c535 { (all x: A | some x.(((q & (A->P)) & ((iden & A->A) . (P->P))) - (P->P))) implies (all x: K | some x.((((q & K->K) & (K->(P&K))) & ((iden & K->K) . ((P&K)->(P&K)))) - ((P&K)->(P&K)))) }
k535: check c535 for 5
assert c536 { ~((r & K->K) + (((P&K)->K) & (r & K->K))) = ~(r + ((P->A) & r)) & K->K }
k536: check c536 for 5
assert c537 { (((q & K->K) + (((P&K)->K) - (K->(P&K)))) + (^(r & K->K) . ^(K->(P&K)))) in ((q + ((P->A) - (A->P))) + (^r . ^(A->P))) }
k537: check c537 for 5
assert c538 { (^(^(A->P) - r) in (((P->P) & ((A->P) & r)) + r)) implies (^(^(K->(P&K)) - (r & K->K)) in ((((P&K)->(P&K)) & ((K->(P&K)) & (r & K->K))) + (r & K->K))) }
k538: check c538 for 5
assert c539 { (no ^(^(A->P) - r) & (((P->P) & ((A->P) & r)) + r)) implies (no ^(^(K->(P&K)) - (r & K->K)) & ((((P&K)->(P&K)) & ((K->(P&K)) & (r & K->K))) + (r & K->K))) }
k539: check c539 for 5
assert c540 { (all x: A | lone x.q) implies (all x: K | lone x.(q & K->K)) }
k540: check c540 for 5
assert c541 { ~(^((r & K->K) & (r & K->K)) + (iden & K->K)) = ~(^(r & r) + (iden & A->A)) & K->K }
k541: check c541 for 5
assert c542 { (q in (^r . r)) implies ((q & K->K) in (^(r & K->K) . (r & K->K))) }
k542: check c542 for 5
assert c543 { (all x: A | some x.(^r . r)) implies (all x: K | some x.(^(r & K->K) . (r & K->K))) }
k543: check c543 for 5
assert c544 { (((((P&K)->(P&K)) & (iden & K->K)) - (iden & K->K)) + (K->(P&K))) = ((((P->P) & (iden & A->A)) - (iden & A->A)) + (A->P)) & K->K }
k544: check c544 for 5
assert c545 { ((P&K)->K) in (P->A) }
k545: check c545 for 5
assert c546 { ((((r . (P->P)) . ((A->P) & r)) . ^((iden & A->A) + r)) in q) implies (((((r & K->K) . ((P&K)->(P&K))) . ((K->(P&K)) & (r & K->K))) . ^((iden & K->K) + (r & K->K))) in (q & K->K)) }
k546: check c546 for 5
assert c547 { (no (((r . (P->P)) . ((A->P) & r)) . ^((iden & A->A) + r)) & q) implies (no ((((r & K->K) . ((P&K)->(P&K))) . ((K->(P&K)) & (r & K->K))) . ^((iden & K->K) + (r & K->K))) & (q & K->K)) }
k547: check c547 for 5
assert c548 { (all x: A | lone x.(r - ((q + (A->P)) & (iden & A->A)))) implies (all x: K | lone x.((r & K->K) - (((q & K->K) + (K->(P&K))) & (iden & K->K)))) }
k548: check c548 for 5
assert c549 { (^(((P&K)->K) + (iden & K->K)) . ^~((P&K)->K)) = (^((P->A) + (iden & A->A)) . ^~(P->A)) & K->K }
k549: check c549 for 5
assert c550 { ((P->A) in ^(~(P->P) - (P->A))) implies (((P&K)->K) in ^(~((P&K)->(P&K)) - ((P&K)->K))) }
k550: check c550 for 5
assert c551 { (all x: A | some x.^(~(P->P) - (P->A))) implies (all x: K | some x.^(~((P&K)->(P&K)) - ((P&K)->K))) }
k551: check c551 for 5
assert c552 { (K->(P&K)) = (A->P) & K->K }
k552: check c552 for 5
assert c553 { ((^(q & K->K) + (iden & K->K)) . (r & K->K)) in ((^q + (iden & A->A)) . r) }
k553: check c553 for 5
assert c554 { ((iden & A->A) in ((((A->P) - (P->A)) & r) + ((P->P) + (q - (iden & A->A))))) implies ((iden & K->K) in ((((K->(P&K)) - ((P&K)->K)) & (r & K->K)) + (((P&K)->(P&K)) + ((q & K->K) - (iden & K->K))))) }
k554: check c554 for 5
assert c555 { (no (iden & A->A) & ((((A->P) - (P->A)) & r) + ((P->P) + (q - (iden & A->A))))) implies (no (iden & K->K) & ((((K->(P&K)) - ((P&K)->K)) & (r & K->K)) + (((P&K)->(P&K)) + ((q & K->K) - (iden & K->K))))) }
k555: check c555 for 5
assert c556 { (all x: A | lone x.(((^r + (iden & A->A)) & ^(P->A)) . (((P->P) - (A->P)) - ((iden & A->A) - q)))) implies (all x: K | lone x.(((^(r & K->K) + (iden & K->K)) & ^((P&K)->K)) . ((((P&K)->(P&K)) - (K->(P&K))) - ((iden & K->K) - (q & K->K))))) }
k556: check c556 for 5
assert c557 { ~(^(((P&K)->(P&K)) . (K->(P&K))) + (iden & K->K)) = ~(^((P->P) . (A->P)) + (iden & A->A)) & K->K }
k557: check c557 for 5
assert c558 { (~((P->P) - ((P->P) + (A->P))) in ^(^((iden & A->A) . r) + (iden & A->A))) implies (~(((P&K)->(P&K)) - (((P&K)->(P&K)) + (K->(P&K)))) in ^(^((iden & K->K) . (r & K->K)) + (iden & K->K))) }
k558: check c558 for 5
assert c559 { (all x: A | some x.^(^((iden & A->A) . r) + (iden & A->A))) implies (all x: K | some x.^(^((iden & K->K) . (r & K->K)) + (iden & K->K))) }
k559: check c559 for 5
assert c560 { (K->(P&K)) = (A->P) & K->K }
k560: check c560 for 5
assert c561 { ((q & K->K) - ((iden & K->K) + ((K->(P&K)) - (K->(P&K))))) in (q - ((iden & A->A) + ((A->P) - (A->P)))) }
k561: check c561 for 5
assert c562 { (((^q + ((P->P) . (P->A))) . ((^(A->P) + (iden & A->A)) - (r + (A->P)))) in (r - (r - (P->A)))) implies (((^(q & K->K) + (((P&K)->(P&K)) . ((P&K)->K))) . ((^(K->(P&K)) + (iden & K->K)) - ((r & K->K) + (K->(P&K))))) in ((r & K->K) - ((r & K->K) - ((P&K)->K)))) }
k562: check c562 for 5
assert c563 { (no ((^q + ((P->P) . (P->A))) . ((^(A->P) + (iden & A->A)) - (r + (A->P)))) & (r - (r - (P->A)))) implies (no ((^(q & K->K) + (((P&K)->(P&K)) . ((P&K)->K))) . ((^(K->(P&K)) + (iden & K->K)) - ((r & K->K) + (K->(P&K))))) & ((r & K->K) - ((r & K->K) - ((P&K)->K)))) }
k563: check c563 for 5
assert c564 { (all x: A | lone x.((P->A) - q)) implies (all x: K | lone x.(((P&K)->K) - (q & K->K))) }
k564: check c564 for 5
assert c565 { ^((^((P&K)->K) + (iden & K->K)) + ((q & K->K) . ((P&K)->K))) = ^((^(P->A) + (iden & A->A)) + (q . (P->A))) & K->K }
k565: check c565 for 5
assert c566 { ((P->A) in (((P->A) + (P->A)) . ~~(A->P))) implies (((P&K)->K) in ((((P&K)->K) + ((P&K)->K)) . ~~(K->(P&K)))) }
k566: check c566 for 5
assert c567 { (all x: A | some x.(((P->A) + (P->A)) . ~~(A->P))) implies (all x: K | some x.((((P&K)->K) + ((P&K)->K)) . ~~(K->(P&K)))) }
k567: check c567 for 5
assert c568 { (~(iden & K->K) + (q & K->K)) = (~(iden & A->A) + q) & K->K }
k568: check c568 for 5
assert c569 { ((iden & K->K) + ((P&K)->K)) in ((iden & A->A) + (P->A)) }
k569: check c569 for 5
assert c570 { (^(((P->P) . (P->P)) . (r . (A->P))) in (P->P)) implies (^((((P&K)->(P&K)) . ((P&K)->(P&K))) . ((r & K->K) . (K->(P&K)))) in ((P&K)->(P&K))) }
k570: check c570 for 5
assert c571 { (no ^(((P->P) . (P->P)) . (r . (A->P))) & (P->P)) implies (no ^((((P&K)->(P&K)) . ((P&K)->(P&K))) . ((r & K->K) . (K->(P&K)))) & ((P&K)->(P&K))) }
k571: check c571 for 5
assert c572 { (all x: A | lone x.(~(P->A) . (^(iden & A->A) + (iden & A->A)))) implies (all x: K | lone x.(~((P&K)->K) . (^(iden & K->K) + (iden & K->K)))) }
k572: check c572 for 5
assert c573 { ((((K->(P&K)) . ((P&K)->K)) - (((P&K)->K) & ((P&K)->K))) & (((K->(P&K)) . (iden & K->K)) . (((P&K)->K) . (r & K->K)))) = ((((A->P) . (P->A)) - ((P->A) & (P->A))) & (((A->P) . (iden & A->A)) . ((P->A) . r))) & K->K }
k573: check c573 for 5
assert c574 { ((~((P->P) & (iden & A->A)) - (P->A)) in ((((P->A) + (iden & A->A)) + (^(P->P) + (iden & A->A))) + ~((P->A) - (P->P)))) implies ((~(((P&K)->(P&K)) & (iden & K->K)) - ((P&K)->K)) in (((((P&K)->K) + (iden & K->K)) + (^((P&K)->(P&K)) + (iden & K->K))) + ~(((P&K)->K) - ((P&K)->(P&K))))) }
k574: check c574 for 5
assert c575 { (all x: A | some x.((((P->A) + (iden & A->A)) + (^(P->P) + (iden & A->A))) + ~((P->A) - (P->P)))) implies (all x: K | some x.(((((P&K)->K) + (iden & K->K)) + (^((P&K)->(P&K)) + (iden & K->K))) + ~(((P&K)->K) - ((P&K)->(P&K))))) }
k575: check c575 for 5
assert c576 { (q & K->K) = q & K->K }
k576: check c576 for 5
assert c577 { ((((r & K->K) - ((P&K)->K)) + (((P&K)->K) & (iden & K->K))) . (r & K->K)) in (((r - (P->A)) + ((P->A) & (iden & A->A))) . r) }
k577: check c577 for 5
assert c578 { (((((P->P) . q) + ~(iden & A->A)) . (((iden & A->A) & (P->P)) & r)) in (iden & A->A)) implies ((((((P&K)->(P&K)) . (q & K->K)) + ~(iden & K->K)) . (((iden & K->K) & ((P&K)->(P&K))) & (r & K->K))) in (iden & K->K)) }
k578: check c578 for 5
assert c579 { (no ((((P->P) . q) + ~(iden & A->A)) . (((iden & A->A) & (P->P)) & r)) & (iden & A->A)) implies (no (((((P&K)->(P&K)) . (q & K->K)) + ~(iden & K->K)) . (((iden & K->K) & ((P&K)->(P&K))) & (r & K->K))) & (iden & K->K)) }
k579: check c579 for 5
assert c580 { (all x: A | lone x.(~(^(A->P) + (iden & A->A)) & ((r & (A->P)) & ((P->P) - (iden & A->A))))) implies (all x: K | lone x.(~(^(K->(P&K)) + (iden & K->K)) & (((r & K->K) & (K->(P&K))) & (((P&K)->(P&K)) - (iden & K->K))))) }
k580: check c580 for 5
assert c581 { (((K->(P&K)) - ((P&K)->K)) & (((K->(P&K)) . ((P&K)->K)) + ((iden & K->K) - (q & K->K)))) = (((A->P) - (P->A)) & (((A->P) . (P->A)) + ((iden & A->A) - q))) & K->K }
k581: check c581 for 5
assert c582 { (~r in ((^(P->P) . (r . (iden & A->A))) & (~(P->P) & (q & (iden & A->A))))) implies (~(r & K->K) in ((^((P&K)->(P&K)) . ((r & K->K) . (iden & K->K))) & (~((P&K)->(P&K)) & ((q & K->K) & (iden & K->K))))) }
k582: check c582 for 5
assert c583 { (all x: A | some x.((^(P->P) . (r . (iden & A->A))) & (~(P->P) & (q & (iden & A->A))))) implies (all x: K | some x.((^((P&K)->(P&K)) . ((r & K->K) . (iden & K->K))) & (~((P&K)->(P&K)) & ((q & K->K) & (iden & K->K))))) }
k583: check c583 for 5
assert c584 { ((P&K)->K) = (P->A) & K->K }
k584: check c584 for 5
assert c585 { (((P&K)->(P&K)) + ((P&K)->K)) in ((P->P) + (P->A)) }
k585: check c585 for 5
assert c586 { ((~r - ~(iden & A->A)) in q) implies ((~(r & K->K) - ~(iden & K->K)) in (q & K->K)) }
k586: check c586 for 5
assert c587 { (no (~r - ~(iden & A->A)) & q) implies (no (~(r & K->K) - ~(iden & K->K)) & (q & K->K)) }
k587: check c587 for 5
assert c588 { (all x: A | lone x.((((P->A) - r) & ((P->P) + q)) + q)) implies (all x: K | lone x.(((((P&K)->K) - (r & K->K)) & (((P&K)->(P&K)) + (q & K->K))) + (q & K->K))) }
k588: check c588 for 5
assert c589 { ((((K->(P&K)) . ((P&K)->K)) & ^((P&K)->K)) - (K->(P&K))) = ((((A->P) . (P->A)) & ^(P->A)) - (A->P)) & K->K }
k589: check c589 for 5
assert c590 { ((A->P) in (~(A->P) + (^(A->P) . ((A->P) . (P->P))))) implies ((K->(P&K)) in (~(K->(P&K)) + (^(K->(P&K)) . ((K->(P&K)) . ((P&K)->(P&K)))))) }
k590: check c590 for 5
assert c591 { (all x: A | some x.(~(A->P) + (^(A->P) . ((A->P) . (P->P))))) implies (all x: K | some x.(~(K->(P&K)) + (^(K->(P&K)) . ((K->(P&K)) . ((P&K)->(P&K)))))) }
k591: check c591 for 5
assert c592 { (iden & K->K) = (iden & A->A) & K->K }
k592: check c592 for 5
assert c593 { ((((r & K->K) & (K->(P&K))) + ((r & K->K) - ((P&K)->(P&K)))) . (((r & K->K) & (q & K->K)) - (K->(P&K)))) in (((r & (A->P)) + (r - (P->P))) . ((r & q) - (A->P))) }
k593: check c593 for 5
assert c594 { ((q . (((iden & A->A) . r) . (r + (A->P)))) in (iden & A->A)) implies (((q & K->K) . (((iden & K->K) . (r & K->K)) . ((r & K->K) + (K->(P&K))))) in (iden & K->K)) }
k594: check c594 for 5
assert c595 { (no (q . (((iden & A->A) . r) . (r + (A->P)))) & (iden & A->A)) implies (no ((q & K->K) . (((iden & K->K) . (r & K->K)) . ((r & K->K) + (K->(P&K))))) & (iden & K->K)) }
k595: check c595 for 5
assert c596 { (all x: A | lone x.((P->A) & q)) implies (all x: K | lone x.(((P&K)->K) & (q & K->K))) }
k596: check c596 for 5
assert c597 { ((((P&K)->K) . ((q & K->K) + (iden & K->K))) - ~((r & K->K) & (iden & K->K))) = (((P->A) . (q + (iden & A->A))) - ~(r & (iden & A->A))) & K->K }
k597: check c597 for 5
assert c598 { ((((iden & A->A) & ~(P->P)) + r) in ((q + (r - q)) . (^((P->P) & (iden & A->A)) + (iden & A->A)))) implies ((((iden & K->K) & ~((P&K)->(P&K))) + (r & K->K)) in (((q & K->K) + ((r & K->K) - (q & K->K))) . (^(((P&K)->(P&K)) & (iden & K->K)) + (iden & K->K)))) }
k598: check c598 for 5
assert c599 { (all x: A | some x.((q + (r - q)) . (^((P->P) & (iden & A->A)) + (iden & A->A)))) implies (all x: K | some x.(((q & K->K) + ((r & K->K) - (q & K->K))) . (^(((P&K)->(P&K)) & (iden & K->K)) + (iden & K->K)))) }
k599: check c599 for 5
assert c600 { (K->(P&K)) = (A->P) & K->K }
k600: check c600 for 5
assert c601 { (^((P&K)->K) . (((K->(P&K)) + ((P&K)->(P&K))) . ((iden & K->K) - (K->(P&K))))) in (^(P->A) . (((A->P) + (P->P)) . ((iden & A->A) - (A->P)))) }
k601: check c601 for 5
assert c602 { ((^(^r + (iden & A->A)) & ^((iden & A->A) + (iden & A->A))) in ~(P->A)) implies ((^(^(r & K->K) + (iden & K->K)) & ^((iden & K->K) + (iden & K->K))) in ~((P&K)->K)) }
k602: check c602 for 5
assert c603 { (no (^(^r + (iden & A->A)) & ^((iden & A->A) + (iden & A->A))) & ~(P->A)) implies (no (^(^(r & K->K) + (iden & K->K)) & ^((iden & K->K) + (iden & K->K))) & ~((P&K)->K)) }
k603: check c603 for 5
assert c604 { (all x: A | lone x.^(^(iden & A->A) . ((iden & A->A) . (P->P)))) implies (all x: K | lone x.^(^(iden & K->K) . ((iden & K->K) . ((P&K)->(P&K))))) }
k604: check c604 for 5
assert c605 { (^(~((P&K)->(P&K)) + (r & K->K)) + (iden & K->K)) = (^(~(P->P) + r) + (iden & A->A)) & K->K }
k605: check c605 for 5
assert c606 { (((P->P) & ((q + q) & r)) in ((((A->P) - (iden & A->A)) + r) . ((P->A) . ^(P->P)))) implies ((((P&K)->(P&K)) & (((q & K->K) + (q & K->K)) & (r & K->K))) in ((((K->(P&K)) - (iden & K->K)) + (r & K->K)) . (((P&K)->K) . ^((P&K)->(P&K))))) }
k606: check c606 for 5
assert c607 { (all x: A | some x.((((A->P) - (iden & A->A)) + r) . ((P->A) . ^(P->P)))) implies (all x: K | some x.((((K->(P&K)) - (iden & K->K)) + (r & K->K)) . (((P&K)->K) . ^((P&K)->(P&K))))) }
k607: check c607 for 5
assert c608 { (q & K->K) = q & K->K }
k608: check c608 for 5
assert c609 { (((((P&K)->K) . (iden & K->K)) - ~(r & K->K)) . ^((q & K->K) & (iden & K->K))) in ((((P->A) . (iden & A->A)) - ~r) . ^(q & (iden & A->A))) }
k609: check c609 for 5
assert c610 { (~q in (A->P)) implies (~(q & K->K) in (K->(P&K))) }
k610: check c610 for 5
assert c611 { (no ~q & (A->P)) implies (no ~(q & K->K) & (K->(P&K))) }
k611: check c611 for 5
assert c612 { (all x: A | lone x.(((iden & A->A) + ((P->P) + q)) . ~q)) implies (all x: K | lone x.(((iden & K->K) + (((P&K)->(P&K)) + (q & K->K))) . ~(q & K->K))) }
k612: check c612 for 5
assert c613 { ((~(r & K->K) - ((P&K)->K)) . ((((P&K)->K) . ((P&K)->(P&K))) & ((r & K->K) . (K->(P&K))))) = ((~r - (P->A)) . (((P->A) . (P->P)) & (r . (A->P)))) & K->K }
k613: check c613 for 5
assert c614 { ((~((P->A) & (P->A)) & (iden & A->A)) in ^^((A->P) . (P->A))) implies ((~(((P&K)->K) & ((P&K)->K)) & (iden & K->K)) in ^^((K->(P&K)) . ((P&K)->K))) }
k614: check c614 for 5
assert c615 { (all x: A | some x.^^((A->P) . (P->A))) implies (all x: K | some x.^^((K->(P&K)) . ((P&K)->K))) }
k615: check c615 for 5
assert c616 { ((P&K)->K) = (P->A) & K->K }
k616: check c616 for 5
assert c617 { ^((((P&K)->K) . (K->(P&K))) & (^(r & K->K) + (iden & K->K))) in ^(((P->A) . (A->P)) & (^r + (iden & A->A))) }
k617: check c617 for 5
assert c618 { (^(~(iden & A->A) - (P->P)) in (q + (A->P))) implies (^(~(iden & K->K) - ((P&K)->(P&K))) in ((q & K->K) + (K->(P&K)))) }
k618: check c618 for 5
assert c619 { (no ^(~(iden & A->A) - (P->P)) & (q + (A->P))) implies (no ^(~(iden & K->K) - ((P&K)->(P&K))) & ((q & K->K) + (K->(P&K)))) }
k619: check c619 for 5
assert c620 { (all x: A | lone x.(~((iden & A->A) - r) & (r - ~(P->P)))) implies (all x: K | lone x.(~((iden & K->K) - (r & K->K)) & ((r & K->K) - ~((P&K)->(P&K))))) }
k620: check c620 for 5
assert c621 { ~((q & K->K) . ((iden & K->K) - (r & K->K))) = ~(q . ((iden & A->A) - r)) & K->K }
k621: check c621 for 5
assert c622 { ((((P->A) - q) - ((P->P) + ((P->A) + r))) in (~((P->P) & r) + (^((P->P) . (P->A)) + (iden & A->A)))) implies (((((P&K)->K) - (q & K->K)) - (((P&K)->(P&K)) + (((P&K)->K) + (r & K->K)))) in (~(((P&K)->(P&K)) & (r & K->K)) + (^(((P&K)->(P&K)) . ((P&K)->K)) + (iden & K->K)))) }
k622: check c622 for 5
assert c623 { (all x: A | some x.(~((P->P) & r) + (^((P->P) . (P->A)) + (iden & A->A)))) implies (all x: K | some x.(~(((P&K)->(P&K)) & (r & K->K)) + (^(((P&K)->(P&K)) . ((P&K)->K)) + (iden & K->K)))) }
k623: check c623 for 5
assert c624 { (~((iden & K->K) & (iden & K->K)) + ~((r & K->K) - (r & K->K))) = (~((iden & A->A) & (iden & A->A)) + ~(r - r)) & K->K }
k624: check c624 for 5
assert c625 { (^((K->(P&K)) + ((P&K)->K)) . (^(r & K->K) . (^(iden & K->K) + (iden & K->K)))) in (^((A->P) + (P->A)) . (^r . (^(iden & A->A) + (iden & A->A)))) }
k625: check c625 for 5
assert c626 { (^(^r . ((A->P) & (A->P))) in (P->A)) implies (^(^(r & K->K) . ((K->(P&K)) & (K->(P&K)))) in ((P&K)->K)) }
k626: check c626 for 5
assert c627 { (no ^(^r . ((A->P) & (A->P))) & (P->A)) implies (no ^(^(r & K->K) . ((K->(P&K)) & (K->(P&K)))) & ((P&K)->K)) }
k627: check c627 for 5
assert c628 { (all x: A | lone x.(r . ((q - q) . ((iden & A->A) - q)))) implies (all x: K | lone x.((r & K->K) . (((q & K->K) - (q & K->K)) . ((iden & K->K) - (q & K->K))))) }
k628: check c628 for 5
assert c629 { ((((q & K->K) - (q & K->K)) . ((K->(P&K)) . ((P&K)->K))) . ((r & K->K) . (r & K->K))) = (((q - q) . ((A->P) . (P->A))) . (r . r)) & K->K }
k629: check c629 for 5
assert c630 { ((A->P) in (~(P->P) . (((A->P) & r) - r))) implies ((K->(P&K)) in (~((P&K)->(P&K)) . (((K->(P&K)) & (r & K->K)) - (r & K->K)))) }
k630: check c630 for 5
assert c631 { (all x: A | some x.(~(P->P) . (((A->P) & r) - r))) implies (all x: K | some x.(~((P&K)->(P&K)) . (((K->(P&K)) & (r & K->K)) - (r & K->K)))) }
k631: check c631 for 5
assert c632 { (q & K->K) = q & K->K }
k632: check c632 for 5
assert c633 { ((^((P&K)->(P&K)) . ((K->(P&K)) & (r & K->K))) & (~(r & K->K) + ((r & K->K) & (r & K->K)))) in ((^(P->P) . ((A->P) & r)) & (~r + (r & r))) }
k633: check c633 for 5
assert c634 { (((^((A->P) . (A->P)) + (iden & A->A)) . (^(^(A->P) + (iden & A->A)) + (iden & A->A))) in (((A->P) & r) & ~(iden & A->A))) implies (((^((K->(P&K)) . (K->(P&K))) + (iden & K->K)) . (^(^(K->(P&K)) + (iden & K->K)) + (iden & K->K))) in (((K->(P&K)) & (r & K->K)) & ~(iden & K->K))) }
k634: check c634 for 5
assert c635 { (no ((^((A->P) . (A->P)) + (iden & A->A)) . (^(^(A->P) + (iden & A->A)) + (iden & A->A))) & (((A->P) & r) & ~(iden & A->A))) implies (no ((^((K->(P&K)) . (K->(P&K))) + (iden & K->K)) . (^(^(K->(P&K)) + (iden & K->K)) + (iden & K->K))) & (((K->(P&K)) & (r & K->K)) & ~(iden & K->K))) }
k635: check c635 for 5
assert c636 { (all x: A | lone x.(((^(P->A) + (iden & A->A)) . ~(iden & A->A)) - (A->P))) implies (all x: K | lone x.(((^((P&K)->K) + (iden & K->K)) . ~(iden & K->K)) - (K->(P&K)))) }
k636: check c636 for 5
assert c637 { ((~(q & K->K) . ((iden & K->K) . (q & K->K))) - ((((P&K)->(P&K)) - (K->(P&K))) - ((q & K->K) & (r & K->K)))) = ((~q . ((iden & A->A) . q)) - (((P->P) - (A->P)) - (q & r))) & K->K }
k637: check c637 for 5
assert c638 { ((r & ((P->A) + r)) in ((((A->P) + (P->A)) . ((P->A) + (P->A))) - (~(P->P) - (P->P)))) implies (((r & K->K) & (((P&K)->K) + (r & K->K))) in ((((K->(P&K)) + ((P&K)->K)) . (((P&K)->K) + ((P&K)->K))) - (~((P&K)->(P&K)) - ((P&K)->(P&K))))) }
k638: check c638 for 5
assert c639 { (all x: A | some x.((((A->P) + (P->A)) . ((P->A) + (P->A))) - (~(P->P) - (P->P)))) implies (all x: K | some x.((((K->(P&K)) + ((P&K)->K)) . (((P&K)->K) + ((P&K)->K))) - (~((P&K)->(P&K)) - ((P&K)->(P&K))))) }
k639: check c639 for 5
assert c640 { ((P&K)->(P&K)) = (P->P) & K->K }
k640: check c640 for 5
assert c641 { (((((P&K)->(P&K)) - ((P&K)->K)) & (r & K->K)) + ~(((P&K)->K) & (r & K->K))) in ((((P->P) - (P->A)) & r) + ~((P->A) & r)) }
k641: check c641 for 5
assert c642 { ((P->P) in (q + (P->A))) implies (((P&K)->(P&K)) in ((q & K->K) + ((P&K)->K))) }
k642: check c642 for 5
assert c643 { (no (P->P) & (q + (P->A))) implies (no ((P&K)->(P&K)) & ((q & K->K) + ((P&K)->K))) }
k643: check c643 for 5
assert c644 { (all x: A | lone x.((iden & A->A) - (iden & A->A))) implies (all x: K | lone x.((iden & K->K) - (iden & K->K))) }
k644: check c644 for 5
assert c645 { ~(^(^(iden & K->K) + (iden & K->K)) + (iden & K->K)) = ~(^(^(iden & A->A) + (iden & A->A)) + (iden & A->A)) & K->K }
k645: check c645 for 5
assert c646 { ((A->P) in ((((iden & A->A) . r) + ((A->P) . q)) + ((r . (P->P)) & ((P->A) . q)))) implies ((K->(P&K)) in ((((iden & K->K) . (r & K->K)) + ((K->(P&K)) . (q & K->K))) + (((r & K->K) . ((P&K)->(P&K))) & (((P&K)->K) . (q & K->K))))) }
k646: check c646 for 5
assert c647 { (all x: A | some x.((((iden & A->A) . r) + ((A->P) . q)) + ((r . (P->P)) & ((P->A) . q)))) implies (all x: K | some x.((((iden & K->K) . (r & K->K)) + ((K->(P&K)) . (q & K->K))) + (((r & K->K) . ((P&K)->(P&K))) & (((P&K)->K) . (q & K->K))))) }
k647: check c647 for 5
assert c648 { (iden & K->K) = (iden & A->A) & K->K }
k648: check c648 for 5
assert c649 { (~(r & K->K) & (K->(P&K))) in (~r & (A->P)) }
k649: check c649 for 5
assert c650 { (((A->P) . ((r . q) . (r & (P->P)))) in (A->P)) implies (((K->(P&K)) . (((r & K->K) . (q & K->K)) . ((r & K->K) & ((P&K)->(P&K))))) in (K->(P&K))) }
k650: check c650 for 5
assert c651 { (no ((A->P) . ((r . q) . (r & (P->P)))) & (A->P)) implies (no ((K->(P&K)) . (((r & K->K) . (q & K->K)) . ((r & K->K) & ((P&K)->(P&K))))) & (K->(P&K))) }
k651: check c651 for 5
assert c652 { (all x: A | lone x.((((iden & A->A) . (P->P)) . ~(P->P)) . ((r & (iden & A->A)) & (r - (A->P))))) implies (all x: K | lone x.((((iden & K->K) . ((P&K)->(P&K))) . ~((P&K)->(P&K))) . (((r & K->K) & (iden & K->K)) & ((r & K->K) - (K->(P&K)))))) }
k652: check c652 for 5
assert c653 { (((((P&K)->K) . (K->(P&K))) + ~(K->(P&K))) . (((iden & K->K) + ((P&K)->(P&K))) & ((K->(P&K)) - (r & K->K)))) = ((((P->A) . (A->P)) + ~(A->P)) . (((iden & A->A) + (P->P)) & ((A->P) - r))) & K->K }
k653: check c653 for 5
assert c654 { (~(q + ((P->P) - (iden & A->A))) in (((q - (P->A)) . (^q + (iden & A->A))) + (P->P))) implies (~((q & K->K) + (((P&K)->(P&K)) - (iden & K->K))) in ((((q & K->K) - ((P&K)->K)) . (^(q & K->K) + (iden & K->K))) + ((P&K)->(P&K)))) }
k654: check c654 for 5
assert c655 { (all x: A | some x.(((q - (P->A)) . (^q + (iden & A->A))) + (P->P))) implies (all x: K | some x.((((q & K->K) - ((P&K)->K)) . (^(q & K->K) + (iden & K->K))) + ((P&K)->(P&K)))) }
k655: check c655 for 5
assert c656 { ((P&K)->K) = (P->A) & K->K }
k656: check c656 for 5
assert c657 { ((((iden & K->K) - ((P&K)->(P&K))) . (^(q & K->K) + (iden & K->K))) & ((P&K)->(P&K))) in ((((iden & A->A) - (P->P)) . (^q + (iden & A->A))) & (P->P)) }
k657: check c657 for 5
assert c658 { (((^q - ((iden & A->A) & (P->A))) . ((^r + (iden & A->A)) . (q & r))) in (A->P)) implies (((^(q & K->K) - ((iden & K->K) & ((P&K)->K))) . ((^(r & K->K) + (iden & K->K)) . ((q & K->K) & (r & K->K)))) in (K->(P&K))) }
k658: check c658 for 5
assert c659 { (no ((^q - ((iden & A->A) & (P->A))) . ((^r + (iden & A->A)) . (q & r))) & (A->P)) implies (no ((^(q & K->K) - ((iden & K->K) & ((P&K)->K))) . ((^(r & K->K) + (iden & K->K)) . ((q & K->K) & (r & K->K)))) & (K->(P&K))) }
k659: check c659 for 5
assert c660 { (all x: A | lone x.(P->P)) implies (all x: K | lone x.((P&K)->(P&K))) }
k660: check c660 for 5
assert c661 { ((^((P&K)->K) - ((iden & K->K) + ((P&K)->(P&K)))) & ~((P&K)->K)) = ((^(P->A) - ((iden & A->A) + (P->P))) & ~(P->A)) & K->K }
k661: check c661 for 5
assert c662 { ((q + (iden & A->A)) in ((^q . (^q + (iden & A->A))) + ((P->P) & (q & (iden & A->A))))) implies (((q & K->K) + (iden & K->K)) in ((^(q & K->K) . (^(q & K->K) + (iden & K->K))) + (((P&K)->(P&K)) & ((q & K->K) & (iden & K->K))))) }
k662: check c662 for 5
assert c663 { (all x: A | some x.((^q . (^q + (iden & A->A))) + ((P->P) & (q & (iden & A->A))))) implies (all x: K | some x.((^(q & K->K) . (^(q & K->K) + (iden & K->K))) + (((P&K)->(P&K)) & ((q & K->K) & (iden & K->K))))) }
k663: check c663 for 5
assert c664 { (((P&K)->(P&K)) + (q & K->K)) = ((P->P) + q) & K->K }
k664: check c664 for 5
assert c665 { (^(iden & K->K) + ((((P&K)->K) - ((P&K)->K)) + ^((P&K)->(P&K)))) in (^(iden & A->A) + (((P->A) - (P->A)) + ^(P->P))) }
k665: check c665 for 5
assert c666 { (((P->P) & ((P->P) - (r & (iden & A->A)))) in ~(iden & A->A)) implies ((((P&K)->(P&K)) & (((P&K)->(P&K)) - ((r & K->K) & (iden & K->K)))) in ~(iden & K->K)) }
k666: check c666 for 5
assert c667 { (no ((P->P) & ((P->P) - (r & (iden & A->A)))) & ~(iden & A->A)) implies (no (((P&K)->(P&K)) & (((P&K)->(P&K)) - ((r & K->K) & (iden & K->K)))) & ~(iden & K->K)) }
k667: check c667 for 5
assert c668 { (all x: A | lone x.(~((P->A) . (A->P)) & (P->P))) implies (all x: K | lone x.(~(((P&K)->K) . (K->(P&K))) & ((P&K)->(P&K)))) }
k668: check c668 for 5
assert c669 { (^((iden & K->K) . (q & K->K)) + (iden & K->K)) = (^((iden & A->A) . q) + (iden & A->A)) & K->K }
k669: check c669 for 5
assert c670 { ((A->P) in ((((A->P) . r) + (P->P)) - r)) implies ((K->(P&K)) in ((((K->(P&K)) . (r & K->K)) + ((P&K)->(P&K))) - (r & K->K))) }
k670: check c670 for 5
assert c671 { (all x: A | some x.((((A->P) . r) + (P->P)) - r)) implies (all x: K | some x.((((K->(P&K)) . (r & K->K)) + ((P&K)->(P&K))) - (r & K->K))) }
k671: check c671 for 5
assert c672 { ((P&K)->(P&K)) = (P->P) & K->K }
k672: check c672 for 5
assert c673 { ((((P&K)->(P&K)) + (q & K->K)) & ~~(K->(P&K))) in (((P->P) + q) & ~~(A->P)) }
k673: check c673 for 5
assert c674 { ((iden & A->A) in ~(P->P)) implies ((iden & K->K) in ~((P&K)->(P&K))) }
k674: check c674 for 5
assert c675 { (no (iden & A->A) & ~(P->P)) implies (no (iden & K->K) & ~((P&K)->(P&K))) }
k675: check c675 for 5
assert c676 { (all x: A | lone x.(~((P->A) + (P->P)) & (((A->P) . (P->P)) . ((P->P) + (P->A))))) implies (all x: K | lone x.(~(((P&K)->K) + ((P&K)->(P&K))) & (((K->(P&K)) . ((P&K)->(P&K))) . (((P&K)->(P&K)) + ((P&K)->K))))) }
k676: check c676 for 5
assert c677 { ^(((K->(P&K)) + (K->(P&K))) + (q & K->K)) = ^(((A->P) + (A->P)) + q) & K->K }
k677: check c677 for 5
assert c678 { ((((P->A) + (r + r)) & q) in ((((P->A) . (P->P)) + ((A->P) . (P->P))) . q)) implies (((((P&K)->K) + ((r & K->K) + (r & K->K))) & (q & K->K)) in (((((P&K)->K) . ((P&K)->(P&K))) + ((K->(P&K)) . ((P&K)->(P&K)))) . (q & K->K))) }
k678: check c678 for 5
assert c679 { (all x: A | some x.((((P->A) . (P->P)) + ((A->P) . (P->P))) . q)) implies (all x: K | some x.(((((P&K)->K) . ((P&K)->(P&K))) + ((K->(P&K)) . ((P&K)->(P&K)))) . (q & K->K))) }
k679: check c679 for 5
assert c680 { (r & K->K) = r & K->K }
k680: check c680 for 5
assert c681 { ~^((q & K->K) & ((P&K)->K)) in ~^(q & (P->A)) }
k681: check c681 for 5
assert c682 { (~((r - r) - (P->A)) in r) implies (~(((r & K->K) - (r & K->K)) - ((P&K)->K)) in (r & K->K)) }
k682: check c682 for 5
assert c683 { (no ~((r - r) - (P->A)) & r) implies (no ~(((r & K->K) - (r & K->K)) - ((P&K)->K)) & (r & K->K)) }
k683: check c683 for 5
assert c684 { (all x: A | lone x.(^(~(iden & A->A) + ^r) + (iden & A->A))) implies (all x: K | lone x.(^(~(iden & K->K) + ^(r & K->K)) + (iden & K->K))) }
k684: check c684 for 5
assert c685 { ((((iden & K->K) . ((P&K)->K)) . ^(r & K->K)) - ~~(iden & K->K)) = ((((iden & A->A) . (P->A)) . ^r) - ~~(iden & A->A)) & K->K }
k685: check c685 for 5
assert c686 { (q in ((^r . ((P->P) . (A->P))) + ^(r & r))) implies ((q & K->K) in ((^(r & K->K) . (((P&K)->(P&K)) . (K->(P&K)))) + ^((r & K->K) & (r & K->K)))) }
k686: check c686 for 5
assert c687 { (all x: A | some x.((^r . ((P->P) . (A->P))) + ^(r & r))) implies (all x: K | some x.((^(r & K->K) . (((P&K)->(P&K)) . (K->(P&K)))) + ^((r & K->K) & (r & K->K)))) }
k687: check c687 for 5
assert c688 { (((((P&K)->(P&K)) - ((P&K)->K)) & ~(K->(P&K))) - ((r & K->K) & (q & K->K))) = ((((P->P) - (P->A)) & ~(A->P)) - (r & q)) & K->K }
k688: check c688 for 5
assert c689 { ((((r & K->K) & (K->(P&K))) . ((q & K->K) . ((P&K)->K))) . (K->(P&K))) in (((r & (A->P)) . (q . (P->A))) . (A->P)) }
k689: check c689 for 5
assert c690 { ((iden & A->A) in ((((P->A) - (iden & A->A)) - (iden & A->A)) - ~(P->P))) implies ((iden & K->K) in (((((P&K)->K) - (iden & K->K)) - (iden & K->K)) - ~((P&K)->(P&K)))) }
k690: check c690 for 5
assert c691 { (no (iden & A->A) & ((((P->A) - (iden & A->A)) - (iden & A->A)) - ~(P->P))) implies (no (iden & K->K) & (((((P&K)->K) - (iden & K->K)) - (iden & K->K)) - ~((P&K)->(P&K)))) }
k691: check c691 for 5
assert c692 { (all x: A | lone x.^((r . (P->A)) . ((A->P) & (A->P)))) implies (all x: K | lone x.^(((r & K->K) . ((P&K)->K)) . ((K->(P&K)) & (K->(P&K))))) }
k692: check c692 for 5
assert c693 { ~(^((iden & K->K) . (r & K->K)) + (iden & K->K)) = ~(^((iden & A->A) . r) + (iden & A->A)) & K->K }
k693: check c693 for 5
assert c694 { (((((P->P) + (A->P)) - (r & (P->P))) & ~((iden & A->A) & r)) in ((((iden & A->A) + r) . r) . ((q & r) & ((P->A) - (A->P))))) implies ((((((P&K)->(P&K)) + (K->(P&K))) - ((r & K->K) & ((P&K)->(P&K)))) & ~((iden & K->K) & (r & K->K))) in ((((iden & K->K) + (r & K->K)) . (r & K->K)) . (((q & K->K) & (r & K->K)) & (((P&K)->K) - (K->(P&K)))))) }
k694: check c694 for 5
assert c695 { (all x: A | some x.((((iden & A->A) + r) . r) . ((q & r) & ((P->A) - (A->P))))) implies (all x: K | some x.((((iden & K->K) + (r & K->K)) . (r & K->K)) . (((q & K->K) & (r & K->K)) & (((P&K)->K) - (K->(P&K)))))) }
k695: check c695 for 5
assert c696 { ((((q & K->K) & (r & K->K)) - ((P&K)->(P&K))) + (q & K->K)) = (((q & r) - (P->P)) + q) & K->K }
k696: check c696 for 5
assert c697 { ((q & K->K) + (^(((P&K)->K) . (r & K->K)) + (iden & K->K))) in (q + (^((P->A) . r) + (iden & A->A))) }
k697: check c697 for 5
assert c698 { ((((r - (A->P)) + ((iden & A->A) & r)) & (A->P)) in ~(q - r)) implies (((((r & K->K) - (K->(P&K))) + ((iden & K->K) & (r & K->K))) & (K->(P&K))) in ~((q & K->K) - (r & K->K))) }
k698: check c698 for 5
assert c699 { (no (((r - (A->P)) + ((iden & A->A) & r)) & (A->P)) & ~(q - r)) implies (no ((((r & K->K) - (K->(P&K))) + ((iden & K->K) & (r & K->K))) & (K->(P&K))) & ~((q & K->K) - (r & K->K))) }
k699: check c699 for 5
assert c700 { (all x: A | lone x.((iden & A->A) - (((P->A) + (P->P)) + ((P->P) & (A->P))))) implies (all x: K | lone x.((iden & K->K) - ((((P&K)->K) + ((P&K)->(P&K))) + (((P&K)->(P&K)) & (K->(P&K)))))) }
k700: check c700 for 5
assert c701 { (^((iden & K->K) - (((P&K)->(P&K)) + (K->(P&K)))) + (iden & K->K)) = (^((iden & A->A) - ((P->P) + (A->P))) + (iden & A->A)) & K->K }
k701: check c701 for 5
assert c702 { (((((P->P) + (A->P)) & r) - (((A->P) & (P->P)) - ((P->A) & r))) in (^((P->A) . (iden & A->A)) & (A->P))) implies ((((((P&K)->(P&K)) + (K->(P&K))) & (r & K->K)) - (((K->(P&K)) & ((P&K)->(P&K))) - (((P&K)->K) & (r & K->K)))) in (^(((P&K)->K) . (iden & K->K)) & (K->(P&K)))) }
k702: check c702 for 5
assert c703 { (all x: A | some x.(^((P->A) . (iden & A->A)) & (A->P))) implies (all x: K | some x.(^(((P&K)->K) . (iden & K->K)) & (K->(P&K)))) }
k703: check c703 for 5
assert c704 { (((P&K)->K) - ((r & K->K) + (((P&K)->K) - (K->(P&K))))) = ((P->A) - (r + ((P->A) - (A->P)))) & K->K }
k704: check c704 for 5
assert c705 { (~(((P&K)->K) & (r & K->K)) - ((P&K)->(P&K))) in (~((P->A) & r) - (P->P)) }
k705: check c705 for 5
assert c706 { (^(((iden & A->A) . (P->P)) . (^(iden & A->A) + (iden & A->A))) in ~(P->P)) implies (^(((iden & K->K) . ((P&K)->(P&K))) . (^(iden & K->K) + (iden & K->K))) in ~((P&K)->(P&K))) }
k706: check c706 for 5
assert c707 { (no ^(((iden & A->A) . (P->P)) . (^(iden & A->A) + (iden & A->A))) & ~(P->P)) implies (no ^(((iden & K->K) . ((P&K)->(P&K))) . (^(iden & K->K) + (iden & K->K))) & ~((P&K)->(P&K))) }
k707: check c707 for 5
assert c708 { (all x: A | lone x.(iden & A->A)) implies (all x: K | lone x.(iden & K->K)) }
k708: check c708 for 5
assert c709 { (^(^((P&K)->K) + (iden & K->K)) . (((r & K->K) - (q & K->K)) + (iden & K->K))) = (^(^(P->A) + (iden & A->A)) . ((r - q) + (iden & A->A))) & K->K }
k709: check c709 for 5
assert c710 { (((r + (q & (A->P))) - (iden & A->A)) in (r + ((q . (P->P)) . ^(iden & A->A)))) implies ((((r & K->K) + ((q & K->K) & (K->(P&K)))) - (iden & K->K)) in ((r & K->K) + (((q & K->K) . ((P&K)->(P&K))) . ^(iden & K->K)))) }
k710: check c710 for 5
assert c711 { (all x: A | some x.(r + ((q . (P->P)) . ^(iden & A->A)))) implies (all x: K | some x.((r & K->K) + (((q & K->K) . ((P&K)->(P&K))) . ^(iden & K->K)))) }
k711: check c711 for 5
assert c712 { ((P&K)->(P&K)) = (P->P) & K->K }
k712: check c712 for 5
assert c713 { ^(q & K->K) in ^q }
k713: check c713 for 5
assert c714 { (^(r . ~(A->P)) in ((~(P->P) - ~(A->P)) - ((P->P) & (A->P)))) implies (^((r & K->K) . ~(K->(P&K))) in ((~((P&K)->(P&K)) - ~(K->(P&K))) - (((P&K)->(P&K)) & (K->(P&K))))) }
k714: check c714 for 5
assert c715 { (no ^(r . ~(A->P)) & ((~(P->P) - ~(A->P)) - ((P->P) & (A->P)))) implies (no ^((r & K->K) . ~(K->(P&K))) & ((~((P&K)->(P&K)) - ~(K->(P&K))) - (((P&K)->(P&K)) & (K->(P&K))))) }
k715: check c715 for 5
assert c716 { (all x: A | lone x.^(^q + (iden & A->A))) implies (all x: K | lone x.^(^(q & K->K) + (iden & K->K))) }
k716: check c716 for 5
assert c717 { ~(((K->(P&K)) - ((P&K)->(P&K))) + ^(r & K->K)) = ~(((A->P) - (P->P)) + ^r) & K->K }
k717: check c717 for 5
assert c718 { ((P->A) in (((A->P) . ((P->A) + (P->P))) . (^r . (^(iden & A->A) + (iden & A->A))))) implies (((P&K)->K) in (((K->(P&K)) . (((P&K)->K) + ((P&K)->(P&K)))) . (^(r & K->K) . (^(iden & K->K) + (iden & K->K))))) }
k718: check c718 for 5
assert c719 { (all x: A | some x.(((A->P) . ((P->A) + (P->P))) . (^r . (^(iden & A->A) + (iden & A->A))))) implies (all x: K | some x.(((K->(P&K)) . (((P&K)->K) + ((P&K)->(P&K)))) . (^(r & K->K) . (^(iden & K->K) + (iden & K->K))))) }
k719: check c719 for 5
assert c720 { (((P&K)->(P&K)) + ((((P&K)->K) + (K->(P&K))) + ((r & K->K) - ((P&K)->K)))) = ((P->P) + (((P->A) + (A->P)) + (r - (P->A)))) & K->K }
k720: check c720 for 5
assert c721 { ~~(iden & K->K) in ~~(iden & A->A) }
k721: check c721 for 5
assert c722 { ((iden & A->A) in ~(P->A)) implies ((iden & K->K) in ~((P&K)->K)) }
k722: check c722 for 5
assert c723 { (no (iden & A->A) & ~(P->A)) implies (no (iden & K->K) & ~((P&K)->K)) }
k723: check c723 for 5
assert c724 { (all x: A | lone x.(((P->A) + (P->A)) & (A->P))) implies (all x: K | lone x.((((P&K)->K) + ((P&K)->K)) & (K->(P&K)))) }
k724: check c724 for 5
assert c725 { ^~((K->(P&K)) - ((P&K)->K)) = ^~((A->P) - (P->A)) & K->K }
k725: check c725 for 5
assert c726 { (((((iden & A->A) & (P->A)) & (P->A)) & (P->P)) in (~(P->A) . (^(P->P) - q))) implies (((((iden & K->K) & ((P&K)->K)) & ((P&K)->K)) & ((P&K)->(P&K))) in (~((P&K)->K) . (^((P&K)->(P&K)) - (q & K->K)))) }
k726: check c726 for 5
assert c727 { (all x: A | some x.(~(P->A) . (^(P->P) - q))) implies (all x: K | some x.(~((P&K)->K) . (^((P&K)->(P&K)) - (q & K->K)))) }
k727: check c727 for 5
assert c728 { ~(((q & K->K) + ((P&K)->K)) - ((P&K)->K)) = ~((q + (P->A)) - (P->A)) & K->K }
k728: check c728 for 5
assert c729 { ^(((iden & K->K) - (K->(P&K))) - (K->(P&K))) in ^(((iden & A->A) - (A->P)) - (A->P)) }
k729: check c729 for 5
assert c730 { ((((^(P->A) + (iden & A->A)) . q) . (^^q + (iden & A->A))) in r) implies ((((^((P&K)->K) + (iden & K->K)) . (q & K->K)) . (^^(q & K->K) + (iden & K->K))) in (r & K->K)) }
k730: check c730 for 5
assert c731 { (no (((^(P->A) + (iden & A->A)) . q) . (^^q + (iden & A->A))) & r) implies (no (((^((P&K)->K) + (iden & K->K)) . (q & K->K)) . (^^(q & K->K) + (iden & K->K))) & (r & K->K)) }
k731: check c731 for 5
assert c732 { (all x: A | lone x.^((^q + (iden & A->A)) . ((P->P) + r))) implies (all x: K | lone x.^((^(q & K->K) + (iden & K->K)) . (((P&K)->(P&K)) + (r & K->K)))) }
k732: check c732 for 5
assert c733 { ((((K->(P&K)) - (r & K->K)) . ((iden & K->K) - (K->(P&K)))) . (~((P&K)->(P&K)) . ((r & K->K) - ((P&K)->K)))) = ((((A->P) - r) . ((iden & A->A) - (A->P))) . (~(P->P) . (r - (P->A)))) & K->K }
k733: check c733 for 5
assert c734 { ((((iden & A->A) - ((A->P) & (P->A))) + (P->A)) in (^((A->P) . (iden & A->A)) . (((P->P) + r) . q))) implies ((((iden & K->K) - ((K->(P&K)) & ((P&K)->K))) + ((P&K)->K)) in (^((K->(P&K)) . (iden & K->K)) . ((((P&K)->(P&K)) + (r & K->K)) . (q & K->K)))) }
k734: check c734 for 5
assert c735 { (all x: A | some x.(^((A->P) . (iden & A->A)) . (((P->P) + r) . q))) implies (all x: K | some x.(^((K->(P&K)) . (iden & K->K)) . ((((P&K)->(P&K)) + (r & K->K)) . (q & K->K)))) }
k735: check c735 for 5
assert c736 { ((P&K)->K) = (P->A) & K->K }
k736: check c736 for 5
assert c737 { (((P&K)->(P&K)) . (iden & K->K)) in ((P->P) . (iden & A->A)) }
k737: check c737 for 5
assert c738 { (~((^(P->A) + (iden & A->A)) + (A->P)) in ~(P->P)) implies (~((^((P&K)->K) + (iden & K->K)) + (K->(P&K))) in ~((P&K)->(P&K))) }
k738: check c738 for 5
assert c739 { (no ~((^(P->A) + (iden & A->A)) + (A->P)) & ~(P->P)) implies (no ~((^((P&K)->K) + (iden & K->K)) + (K->(P&K))) & ~((P&K)->(P&K))) }
k739: check c739 for 5
assert c740 { (all x: A | lone x.^((r - (P->P)) . (q . (iden & A->A)))) implies (all x: K | lone x.^(((r & K->K) - ((P&K)->(P&K))) . ((q & K->K) . (iden & K->K)))) }
k740: check c740 for 5
assert c741 { (((((P&K)->(P&K)) - (r & K->K)) . ((r & K->K) . (r & K->K))) + (((K->(P&K)) & (K->(P&K))) & ((P&K)->K))) = ((((P->P) - r) . (r . r)) + (((A->P) & (A->P)) & (P->A))) & K->K }
k741: check c741 for 5
assert c742 { (q in ^(((P->A) . (A->P)) . (A->P))) implies ((q & K->K) in ^((((P&K)->K) . (K->(P&K))) . (K->(P&K)))) }
k742: check c742 for 5
assert c743 { (all x: A | some x.^(((P->A) . (A->P)) . (A->P))) implies (all x: K | some x.^((((P&K)->K) . (K->(P&K))) . (K->(P&K)))) }
k743: check c743 for 5
assert c744 { ((P&K)->(P&K)) = (P->P) & K->K }
k744: check c744 for 5
assert c745 { (((((P&K)->K) & (iden & K->K)) + (iden & K->K)) . (((P&K)->(P&K)) & ((r & K->K) . ((P&K)->(P&K))))) in ((((P->A) & (iden & A->A)) + (iden & A->A)) . ((P->P) & (r . (P->P)))) }
k745: check c745 for 5
assert c746 { (((^((iden & A->A) . r) + (iden & A->A)) + (((iden & A->A) . r) & ~r)) in ((P->P) & (~r & ~r))) implies (((^((iden & K->K) . (r & K->K)) + (iden & K->K)) + (((iden & K->K) . (r & K->K)) & ~(r & K->K))) in (((P&K)->(P&K)) & (~(r & K->K) & ~(r & K->K)))) }
k746: check c746 for 5
assert c747 { (no ((^((iden & A->A) . r) + (iden & A->A)) + (((iden & A->A) . r) & ~r)) & ((P->P) & (~r & ~r))) implies (no ((^((iden & K->K) . (r & K->K)) + (iden & K->K)) + (((iden & K->K) . (r & K->K)) & ~(r & K->K))) & (((P&K)->(P&K)) & (~(r & K->K) & ~(r & K->K)))) }
k747: check c747 for 5
assert c748 { (all x: A | lone x.(^(^r . ((A->P) . r)) + (iden & A->A))) implies (all x: K | lone x.(^(^(r & K->K) . ((K->(P&K)) . (r & K->K))) + (iden & K->K))) }
k748: check c748 for 5
assert c749 { ((^(((P&K)->K) - (iden & K->K)) + (iden & K->K)) . (((K->(P&K)) & (q & K->K)) . (((P&K)->(P&K)) . ((P&K)->(P&K))))) = ((^((P->A) - (iden & A->A)) + (iden & A->A)) . (((A->P) & q) . ((P->P) . (P->P)))) & K->K }
k749: check c749 for 5
assert c750 { ((iden & A->A) in ((((P->P) - (P->P)) . (^(iden & A->A) + (iden & A->A))) . (~r + (r . (iden & A->A))))) implies ((iden & K->K) in (((((P&K)->(P&K)) - ((P&K)->(P&K))) . (^(iden & K->K) + (iden & K->K))) . (~(r & K->K) + ((r & K->K) . (iden & K->K))))) }
k750: check c750 for 5
assert c751 { (all x: A | some x.((((P->P) - (P->P)) . (^(iden & A->A) + (iden & A->A))) . (~r + (r . (iden & A->A))))) implies (all x: K | some x.(((((P&K)->(P&K)) - ((P&K)->(P&K))) . (^(iden & K->K) + (iden & K->K))) . (~(r & K->K) + ((r & K->K) . (iden & K->K))))) }
k751: check c751 for 5
assert c752 { ((q & K->K) - ~((r & K->K) - ((P&K)->(P&K)))) = (q - ~(r - (P->P))) & K->K }
k752: check c752 for 5
assert c753 { (^((iden & K->K) . (iden & K->K)) . ~((K->(P&K)) - ((P&K)->K))) in (^((iden & A->A) . (iden & A->A)) . ~((A->P) - (P->A))) }
k753: check c753 for 5
assert c754 { ((((A->P) - q) + ((r + q) . ((iden & A->A) - (P->A)))) in (~(P->A) & (P->P))) implies ((((K->(P&K)) - (q & K->K)) + (((r & K->K) + (q & K->K)) . ((iden & K->K) - ((P&K)->K)))) in (~((P&K)->K) & ((P&K)->(P&K)))) }
k754: check c754 for 5
assert c755 { (no (((A->P) - q) + ((r + q) . ((iden & A->A) - (P->A)))) & (~(P->A) & (P->P))) implies (no (((K->(P&K)) - (q & K->K)) + (((r & K->K) + (q & K->K)) . ((iden & K->K) - ((P&K)->K)))) & (~((P&K)->K) & ((P&K)->(P&K)))) }
k755: check c755 for 5
assert c756 { (all x: A | lone x.((((P->A) . q) . ^q) + ((^q + (iden & A->A)) . ((P->A) - (P->A))))) implies (all x: K | lone x.(((((P&K)->K) . (q & K->K)) . ^(q & K->K)) + ((^(q & K->K) + (iden & K->K)) . (((P&K)->K) - ((P&K)->K))))) }
k756: check c756 for 5
assert c757 { (^(iden & K->K) + (iden & K->K)) = (^(iden & A->A) + (iden & A->A)) & K->K }
k757: check c757 for 5
assert c758 { ((r & (P->A)) in ~^(^(P->P) + (iden & A->A))) implies (((r & K->K) & ((P&K)->K)) in ~^(^((P&K)->(P&K)) + (iden & K->K))) }
k758: check c758 for 5
assert c759 { (all x: A | some x.~^(^(P->P) + (iden & A->A))) implies (all x: K | some x.~^(^((P&K)->(P&K)) + (iden & K->K))) }
k759: check c759 for 5
assert c760 { (r & K->K) = r & K->K }
k760: check c760 for 5
assert c761 { ((r & K->K) & (((K->(P&K)) - ((P&K)->(P&K))) + ((P&K)->K))) in (r & (((A->P) - (P->P)) + (P->A))) }
k761: check c761 for 5
assert c762 { (((A->P) - r) in ~(q + q)) implies (((K->(P&K)) - (r & K->K)) in ~((q & K->K) + (q & K->K))) }
k762: check c762 for 5
assert c763 { (no ((A->P) - r) & ~(q + q)) implies (no ((K->(P&K)) - (r & K->K)) & ~((q & K->K) + (q & K->K))) }
k763: check c763 for 5
assert c764 { (all x: A | lone x.^(^(A->P) + ((P->A) . q))) implies (all x: K | lone x.^(^(K->(P&K)) + (((P&K)->K) . (q & K->K)))) }
k764: check c764 for 5
assert c765 { ((((P&K)->(P&K)) . ((q & K->K) . (r & K->K))) + ((iden & K->K) + (^((P&K)->K) + (iden & K->K)))) = (((P->P) . (q . r)) + ((iden & A->A) + (^(P->A) + (iden & A->A)))) & K->K }
k765: check c765 for 5
assert c766 { (((P->P) - (((A->P) + (P->A)) - ((P->P) & (P->P)))) in (((^q + (iden & A->A)) . (A->P)) + ~((P->P) . (iden & A->A)))) implies ((((P&K)->(P&K)) - (((K->(P&K)) + ((P&K)->K)) - (((P&K)->(P&K)) & ((P&K)->(P&K))))) in (((^(q & K->K) + (iden & K->K)) . (K->(P&K))) + ~(((P&K)->(P&K)) . (iden & K->K)))) }
k766: check c766 for 5
assert c767 { (all x: A | some x.(((^q + (iden & A->A)) . (A->P)) + ~((P->P) . (iden & A->A)))) implies (all x: K | some x.(((^(q & K->K) + (iden & K->K)) . (K->(P&K))) + ~(((P&K)->(P&K)) . (iden & K->K)))) }
k767: check c767 for 5
assert c768 { (q & K->K) = q & K->K }
k768: check c768 for 5
assert c769 { ((r & K->K) . (^^(K->(P&K)) + (iden & K->K))) in (r . (^^(A->P) + (iden & A->A))) }
k769: check c769 for 5
assert c770 { ((((iden & A->A) - (r & (A->P))) + ((r + (iden & A->A)) . q)) in r) implies ((((iden & K->K) - ((r & K->K) & (K->(P&K)))) + (((r & K->K) + (iden & K->K)) . (q & K->K))) in (r & K->K)) }
k770: check c770 for 5
assert c771 { (no (((iden & A->A) - (r & (A->P))) + ((r + (iden & A->A)) . q)) & r) implies (no (((iden & K->K) - ((r & K->K) & (K->(P&K)))) + (((r & K->K) + (iden & K->K)) . (q & K->K))) & (r & K->K)) }
k771: check c771 for 5
assert c772 { (all x: A | lone x.(^^((P->P) & (P->A)) + (iden & A->A))) implies (all x: K | lone x.(^^(((P&K)->(P&K)) & ((P&K)->K)) + (iden & K->K))) }
k772: check c772 for 5
assert c773 { ((((q & K->K) - ((P&K)->(P&K))) + (((P&K)->K) & (r & K->K))) . ((P&K)->K)) = (((q - (P->P)) + ((P->A) & r)) . (P->A)) & K->K }
k773: check c773 for 5
assert c774 { (~(P->A) in (q . ((q - (iden & A->A)) . (q + (P->A))))) implies (~((P&K)->K) in ((q & K->K) . (((q & K->K) - (iden & K->K)) . ((q & K->K) + ((P&K)->K))))) }
k774: check c774 for 5
assert c775 { (all x: A | some x.(q . ((q - (iden & A->A)) . (q + (P->A))))) implies (all x: K | some x.((q & K->K) . (((q & K->K) - (iden & K->K)) . ((q & K->K) + ((P&K)->K))))) }
k775: check c775 for 5
assert c776 { ((P&K)->(P&K)) = (P->P) & K->K }
k776: check c776 for 5
assert c777 { ~((((P&K)->K) - (iden & K->K)) + ~((P&K)->K)) in ~(((P->A) - (iden & A->A)) + ~(P->A)) }
k777: check c777 for 5
assert c778 { ((^^(iden & A->A) . ~q) in (q - ((q & (P->P)) - ~r))) implies ((^^(iden & K->K) . ~(q & K->K)) in ((q & K->K) - (((q & K->K) & ((P&K)->(P&K))) - ~(r & K->K)))) }
k778: check c778 for 5
assert c779 { (no (^^(iden & A->A) . ~q) & (q - ((q & (P->P)) - ~r))) implies (no (^^(iden & K->K) . ~(q & K->K)) & ((q & K->K) - (((q & K->K) & ((P&K)->(P&K))) - ~(r & K->K)))) }
k779: check c779 for 5
assert c780 { (all x: A | lone x.(^(^(iden & A->A) + (iden & A->A)) & ((q . r) & (r + (P->P))))) implies (all x: K | lone x.(^(^(iden & K->K) + (iden & K->K)) & (((q & K->K) . (r & K->K)) & ((r & K->K) + ((P&K)->(P&K)))))) }
k780: check c780 for 5
assert c781 { (^((((P&K)->(P&K)) & (q & K->K)) . (((P&K)->K) . (K->(P&K)))) + (iden & K->K)) = (^(((P->P) & q) . ((P->A) . (A->P))) + (iden & A->A)) & K->K }
k781: check c781 for 5
assert c782 { ((A->P) in ((^((P->A) + q) + (iden & A->A)) - ((P->A) + ~(P->A)))) implies ((K->(P&K)) in ((^(((P&K)->K) + (q & K->K)) + (iden & K->K)) - (((P&K)->K) + ~((P&K)->K)))) }
k782: check c782 for 5
assert c783 { (all x: A | some x.((^((P->A) + q) + (iden & A->A)) - ((P->A) + ~(P->A)))) implies (all x: K | some x.((^(((P&K)->K) + (q & K->K)) + (iden & K->K)) - (((P&K)->K) + ~((P&K)->K)))) }
k783: check c783 for 5
assert c784 { (((((P&K)->(P&K)) - ((P&K)->(P&K))) - (iden & K->K)) + (((iden & K->K) & (iden & K->K)) + ~(r & K->K))) = ((((P->P) - (P->P)) - (iden & A->A)) + (((iden & A->A) & (iden & A->A)) + ~r)) & K->K }
k784: check c784 for 5
assert c785 { (^((K->(P&K)) . (iden & K->K)) & ((^(K->(P&K)) + (iden & K->K)) & (r & K->K))) in (^((A->P) . (iden & A->A)) & ((^(A->P) + (iden & A->A)) & r)) }
k785: check c785 for 5
assert c786 { ((^((q + q) - (P->P)) + (iden & A->A)) in q) implies ((^(((q & K->K) + (q & K->K)) - ((P&K)->(P&K))) + (iden & K->K)) in (q & K->K)) }
k786: check c786 for 5
assert c787 { (no (^((q + q) - (P->P)) + (iden & A->A)) & q) implies (no (^(((q & K->K) + (q & K->K)) - ((P&K)->(P&K))) + (iden & K->K)) & (q & K->K)) }
k787: check c787 for 5
assert c788 { (all x: A | lone x.(P->A)) implies (all x: K | lone x.((P&K)->K)) }
k788: check c788 for 5
assert c789 { ((((q & K->K) + (iden & K->K)) . (^((P&K)->K) + (iden & K->K))) & (((K->(P&K)) - (q & K->K)) . ((r & K->K) - ((P&K)->K)))) = (((q + (iden & A->A)) . (^(P->A) + (iden & A->A))) & (((A->P) - q) . (r - (P->A)))) & K->K }
k789: check c789 for 5
assert c790 { ((~(iden & A->A) - ~((P->A) + r)) in (((r - (iden & A->A)) - (iden & A->A)) . ((^(iden & A->A) + (iden & A->A)) + ((P->A) & (iden & A->A))))) implies ((~(iden & K->K) - ~(((P&K)->K) + (r & K->K))) in ((((r & K->K) - (iden & K->K)) - (iden & K->K)) . ((^(iden & K->K) + (iden & K->K)) + (((P&K)->K) & (iden & K->K))))) }
k790: check c790 for 5
assert c791 { (all x: A | some x.(((r - (iden & A->A)) - (iden & A->A)) . ((^(iden & A->A) + (iden & A->A)) + ((P->A) & (iden & A->A))))) implies (all x: K | some x.((((r & K->K) - (iden & K->K)) - (iden & K->K)) . ((^(iden & K->K) + (iden & K->K)) + (((P&K)->K) & (iden & K->K))))) }
k791: check c791 for 5
assert c792 { (K->(P&K)) = (A->P) & K->K }
k792: check c792 for 5
assert c793 { ^(K->(P&K)) in ^(A->P) }
k793: check c793 for 5
assert c794 { ((((r + (P->A)) & (q - (P->A))) . (((A->P) . (iden & A->A)) . ^q)) in q) implies (((((r & K->K) + ((P&K)->K)) & ((q & K->K) - ((P&K)->K))) . (((K->(P&K)) . (iden & K->K)) . ^(q & K->K))) in (q & K->K)) }
k794: check c794 for 5
assert c795 { (no (((r + (P->A)) & (q - (P->A))) . (((A->P) . (iden & A->A)) . ^q)) & q) implies (no ((((r & K->K) + ((P&K)->K)) & ((q & K->K) - ((P&K)->K))) . (((K->(P&K)) . (iden & K->K)) . ^(q & K->K))) & (q & K->K)) }
k795: check c795 for 5
assert c796 { (all x: A | lone x.(((P->A) - ((A->P) - (A->P))) + (((iden & A->A) & (P->P)) + (P->P)))) implies (all x: K | lone x.((((P&K)->K) - ((K->(P&K)) - (K->(P&K)))) + (((iden & K->K) & ((P&K)->(P&K))) + ((P&K)->(P&K))))) }
k796: check c796 for 5
assert c797 { ((((q & K->K) & ((P&K)->K)) . ((K->(P&K)) . (q & K->K))) + (~(K->(P&K)) - (K->(P&K)))) = (((q & (P->A)) . ((A->P) . q)) + (~(A->P) - (A->P))) & K->K }
k797: check c797 for 5
assert c798 { ((iden & A->A) in ^(q . (r + (A->P)))) implies ((iden & K->K) in ^((q & K->K) . ((r & K->K) + (K->(P&K))))) }
k798: check c798 for 5
assert c799 { (all x: A | some x.^(q . (r + (A->P)))) implies (all x: K | some x.^((q & K->K) . ((r & K->K) + (K->(P&K))))) }
k799: check c799 for 5
assert c800 { (iden & K->K) = (iden & A->A) & K->K }
k800: check c800 for 5
assert c801 { ((^((P&K)->(P&K)) & ((K->(P&K)) + ((P&K)->(P&K)))) . (((iden & K->K) . (K->(P&K))) - (r & K->K))) in ((^(P->P) & ((A->P) + (P->P))) . (((iden & A->A) . (A->P)) - r)) }
k801: check c801 for 5
assert c802 { (^(((iden & A->A) + r) . ~(A->P)) in q) implies (^(((iden & K->K) + (r & K->K)) . ~(K->(P&K))) in (q & K->K)) }
k802: check c802 for 5
assert c803 { (no ^(((iden & A->A) + r) . ~(A->P)) & q) implies (no ^(((iden & K->K) + (r & K->K)) . ~(K->(P&K))) & (q & K->K)) }
k803: check c803 for 5
assert c804 { (all x: A | lone x.((^((P->A) + (P->P)) + (iden & A->A)) . ~^(iden & A->A))) implies (all x: K | lone x.((^(((P&K)->K) + ((P&K)->(P&K))) + (iden & K->K)) . ~^(iden & K->K))) }
k804: check c804 for 5
assert c805 { ((^(K->(P&K)) . (^(K->(P&K)) + (iden & K->K))) - (iden & K->K)) = ((^(A->P) . (^(A->P) + (iden & A->A))) - (iden & A->A)) & K->K }
k805: check c805 for 5
assert c806 { ((((P->A) - ((iden & A->A) + q)) & (A->P)) in (^(P->P) + (iden & A->A))) implies (((((P&K)->K) - ((iden & K->K) + (q & K->K))) & (K->(P&K))) in (^((P&K)->(P&K)) + (iden & K->K))) }
k806: check c806 for 5
assert c807 { (all x: A | some x.(^(P->P) + (iden & A->A))) implies (all x: K | some x.(^((P&K)->(P&K)) + (iden & K->K))) }
k807: check c807 for 5
assert c808 { ((iden & K->K) + (((P&K)->(P&K)) + (r & K->K))) = ((iden & A->A) + ((P->P) + r)) & K->K }
k808: check c808 for 5
assert c809 { ((((K->(P&K)) & (iden & K->K)) & (K->(P&K))) . ^^(K->(P&K))) in ((((A->P) & (iden & A->A)) & (A->P)) . ^^(A->P)) }
k809: check c809 for 5
assert c810 { (((((P->A) + (A->P)) . ((P->P) & (P->P))) . (((A->P) . (P->A)) + ((P->A) . q))) in ~(((A->P) + r) - q)) implies ((((((P&K)->K) + (K->(P&K))) . (((P&K)->(P&K)) & ((P&K)->(P&K)))) . (((K->(P&K)) . ((P&K)->K)) + (((P&K)->K) . (q & K->K)))) in ~(((K->(P&K)) + (r & K->K)) - (q & K->K))) }
k810: check c810 for 5
assert c811 { (no ((((P->A) + (A->P)) . ((P->P) & (P->P))) . (((A->P) . (P->A)) + ((P->A) . q))) & ~(((A->P) + r) - q)) implies (no (((((P&K)->K) + (K->(P&K))) . (((P&K)->(P&K)) & ((P&K)->(P&K)))) . (((K->(P&K)) . ((P&K)->K)) + (((P&K)->K) . (q & K->K)))) & ~(((K->(P&K)) + (r & K->K)) - (q & K->K))) }
k811: check c811 for 5
assert c812 { (all x: A | lone x.(iden & A->A)) implies (all x: K | lone x.(iden & K->K)) }
k812: check c812 for 5
assert c813 { (((((P&K)->(P&K)) & (q & K->K)) & ^(K->(P&K))) + (((r & K->K) . (K->(P&K))) . (((P&K)->K) + (q & K->K)))) = ((((P->P) & q) & ^(A->P)) + ((r . (A->P)) . ((P->A) + q))) & K->K }
k813: check c813 for 5
assert c814 { ((((P->P) - q) & ((P->A) + ((P->A) & (P->A)))) in ((^(iden & A->A) + ^q) . ((q . (P->P)) . (^(P->P) + (iden & A->A))))) implies (((((P&K)->(P&K)) - (q & K->K)) & (((P&K)->K) + (((P&K)->K) & ((P&K)->K)))) in ((^(iden & K->K) + ^(q & K->K)) . (((q & K->K) . ((P&K)->(P&K))) . (^((P&K)->(P&K)) + (iden & K->K))))) }
k814: check c814 for 5
assert c815 { (all x: A | some x.((^(iden & A->A) + ^q) . ((q . (P->P)) . (^(P->P) + (iden & A->A))))) implies (all x: K | some x.((^(iden & K->K) + ^(q & K->K)) . (((q & K->K) . ((P&K)->(P&K))) . (^((P&K)->(P&K)) + (iden & K->K))))) }
k815: check c815 for 5
assert c816 { (r & K->K) = r & K->K }
k816: check c816 for 5
assert c817 { ((^(((P&K)->K) . (q & K->K)) + (iden & K->K)) . ((P&K)->(P&K))) in ((^((P->A) . q) + (iden & A->A)) . (P->P)) }
k817: check c817 for 5
assert c818 { ((^(r . r) - (P->P)) in ((iden & A->A) - ((r + q) & r))) implies ((^((r & K->K) . (r & K->K)) - ((P&K)->(P&K))) in ((iden & K->K) - (((r & K->K) + (q & K->K)) & (r & K->K)))) }
k818: check c818 for 5
assert c819 { (no (^(r . r) - (P->P)) & ((iden & A->A) - ((r + q) & r))) implies (no (^((r & K->K) . (r & K->K)) - ((P&K)->(P&K))) & ((iden & K->K) - (((r & K->K) + (q & K->K)) & (r & K->K)))) }
k819: check c819 for 5
assert c820 { (all x: A | lone x.((A->P) & ((r & (P->P)) + (r . r)))) implies (all x: K | lone x.((K->(P&K)) & (((r & K->K) & ((P&K)->(P&K))) + ((r & K->K) . (r & K->K))))) }
k820: check c820 for 5
assert c821 { (((r & K->K) - (r & K->K)) . (K->(P&K))) = ((r - r) . (A->P)) & K->K }
k821: check c821 for 5
assert c822 { (((A->P) - (r + r)) in (((r + (iden & A->A)) . ((P->P) & r)) . (^((iden & A->A) & r) + (iden & A->A)))) implies (((K->(P&K)) - ((r & K->K) + (r & K->K))) in ((((r & K->K) + (iden & K->K)) . (((P&K)->(P&K)) & (r & K->K))) . (^((iden & K->K) & (r & K->K)) + (iden & K->K)))) }
k822: check c822 for 5
assert c823 { (all x: A | some x.(((r + (iden & A->A)) . ((P->P) & r)) . (^((iden & A->A) & r) + (iden & A->A)))) implies (all x: K | some x.((((r & K->K) + (iden & K->K)) . (((P&K)->(P&K)) & (r & K->K))) . (^((iden & K->K) & (r & K->K)) + (iden & K->K)))) }
k823: check c823 for 5
assert c824 { (~((K->(P&K)) - ((P&K)->K)) - ((P&K)->(P&K))) = (~((A->P) - (P->A)) - (P->P)) & K->K }
k824: check c824 for 5
assert c825 { (^((((P&K)->K) - (q & K->K)) . (((P&K)->K) . ((P&K)->K))) + (iden & K->K)) in (^(((P->A) - q) . ((P->A) . (P->A))) + (iden & A->A)) }
k825: check c825 for 5
assert c826 { (q in (A->P)) implies ((q & K->K) in (K->(P&K))) }
k826: check c826 for 5
assert c827 { (no q & (A->P)) implies (no (q & K->K) & (K->(P&K))) }
k827: check c827 for 5
assert c828 { (all x: A | lone x.(^((P->A) . (iden & A->A)) . ((q . (iden & A->A)) - q))) implies (all x: K | lone x.(^(((P&K)->K) . (iden & K->K)) . (((q & K->K) . (iden & K->K)) - (q & K->K)))) }
k828: check c828 for 5
assert c829 { (((((P&K)->K) . ((P&K)->(P&K))) - (K->(P&K))) . (~(r & K->K) + ((r & K->K) & (K->(P&K))))) = ((((P->A) . (P->P)) - (A->P)) . (~r + (r & (A->P)))) & K->K }
k829: check c829 for 5
assert c830 { ((P->A) in ((^(r . (A->P)) + (iden & A->A)) . ((r + (iden & A->A)) & (q + r)))) implies (((P&K)->K) in ((^((r & K->K) . (K->(P&K))) + (iden & K->K)) . (((r & K->K) + (iden & K->K)) & ((q & K->K) + (r & K->K))))) }
k830: check c830 for 5
assert c831 { (all x: A | some x.((^(r . (A->P)) + (iden & A->A)) . ((r + (iden & A->A)) & (q + r)))) implies (all x: K | some x.((^((r & K->K) . (K->(P&K))) + (iden & K->K)) . (((r & K->K) + (iden & K->K)) & ((q & K->K) + (r & K->K))))) }
k831: check c831 for 5
assert c832 { ((((q & K->K) + (r & K->K)) & ((P&K)->(P&K))) & ~((iden & K->K) + (r & K->K))) = (((q + r) & (P->P)) & ~((iden & A->A) + r)) & K->K }
k832: check c832 for 5
assert c833 { ((^^((P&K)->(P&K)) + (iden & K->K)) + ((P&K)->(P&K))) in ((^^(P->P) + (iden & A->A)) + (P->P)) }
k833: check c833 for 5
assert c834 { (((A->P) - (P->P)) in (q - ((P->P) + ~q))) implies (((K->(P&K)) - ((P&K)->(P&K))) in ((q & K->K) - (((P&K)->(P&K)) + ~(q & K->K)))) }
k834: check c834 for 5
assert c835 { (no ((A->P) - (P->P)) & (q - ((P->P) + ~q))) implies (no ((K->(P&K)) - ((P&K)->(P&K))) & ((q & K->K) - (((P&K)->(P&K)) + ~(q & K->K)))) }
k835: check c835 for 5
assert c836 { (all x: A | lone x.(^(q & (P->A)) . ((P->A) - ((iden & A->A) + (A->P))))) implies (all x: K | lone x.(^((q & K->K) & ((P&K)->K)) . (((P&K)->K) - ((iden & K->K) + (K->(P&K)))))) }
k836: check c836 for 5
assert c837 { (~(K->(P&K)) & ((((P&K)->K) . (K->(P&K))) - ~(iden & K->K))) = (~(A->P) & (((P->A) . (A->P)) - ~(iden & A->A))) & K->K }
k837: check c837 for 5
assert c838 { ((P->P) in (~((P->P) . (iden & A->A)) . (q - ((P->A) & (iden & A->A))))) implies (((P&K)->(P&K)) in (~(((P&K)->(P&K)) . (iden & K->K)) . ((q & K->K) - (((P&K)->K) & (iden & K->K))))) }
k838: check c838 for 5
assert c839 { (all x: A | some x.(~((P->P) . (iden & A->A)) . (q - ((P->A) & (iden & A->A))))) implies (all x: K | some x.(~(((P&K)->(P&K)) . (iden & K->K)) . ((q & K->K) - (((P&K)->K) & (iden & K->K))))) }
k839: check c839 for 5
assert c840 { (iden & K->K) = (iden & A->A) & K->K }
k840: check c840 for 5
assert c841 { (((iden & K->K) & ((P&K)->K)) . (^((P&K)->K) & (iden & K->K))) in (((iden & A->A) & (P->A)) . (^(P->A) & (iden & A->A))) }
k841: check c841 for 5
assert c842 { ((((r . r) . (r + q)) . ((r & q) & ((P->A) - r))) in ((((iden & A->A) - (P->A)) - ((P->P) + (P->A))) & ((iden & A->A) & (P->A)))) implies (((((r & K->K) . (r & K->K)) . ((r & K->K) + (q & K->K))) . (((r & K->K) & (q & K->K)) & (((P&K)->K) - (r & K->K)))) in ((((iden & K->K) - ((P&K)->K)) - (((P&K)->(P&K)) + ((P&K)->K))) & ((iden & K->K) & ((P&K)->K)))) }
k842: check c842 for 5
assert c843 { (no (((r . r) . (r + q)) . ((r & q) & ((P->A) - r))) & ((((iden & A->A) - (P->A)) - ((P->P) + (P->A))) & ((iden & A->A) & (P->A)))) implies (no ((((r & K->K) . (r & K->K)) . ((r & K->K) + (q & K->K))) . (((r & K->K) & (q & K->K)) & (((P&K)->K) - (r & K->K)))) & ((((iden & K->K) - ((P&K)->K)) - (((P&K)->(P&K)) + ((P&K)->K))) & ((iden & K->K) & ((P&K)->K)))) }
k843: check c843 for 5
assert c844 { (all x: A | lone x.((((P->P) - (P->A)) + (q . (iden & A->A))) + (iden & A->A))) implies (all x: K | lone x.(((((P&K)->(P&K)) - ((P&K)->K)) + ((q & K->K) . (iden & K->K))) + (iden & K->K))) }
k844: check c844 for 5
assert c845 { ((^((iden & K->K) . (iden & K->K)) + (iden & K->K)) + (((q & K->K) - (K->(P&K))) . ((q & K->K) - (iden & K->K)))) = ((^((iden & A->A) . (iden & A->A)) + (iden & A->A)) + ((q - (A->P)) . (q - (iden & A->A)))) & K->K }
k845: check c845 for 5
assert c846 { (((((P->P) & r) - q) - (((P->P) & q) + (q & (A->P)))) in ^(P->P)) implies ((((((P&K)->(P&K)) & (r & K->K)) - (q & K->K)) - ((((P&K)->(P&K)) & (q & K->K)) + ((q & K->K) & (K->(P&K))))) in ^((P&K)->(P&K))) }
k846: check c846 for 5
assert c847 { (all x: A | some x.^(P->P)) implies (all x: K | some x.^((P&K)->(P&K))) }
k847: check c847 for 5
assert c848 { ((((K->(P&K)) + (K->(P&K))) - ((P&K)->(P&K))) & (K->(P&K))) = ((((A->P) + (A->P)) - (P->P)) & (A->P)) & K->K }
k848: check c848 for 5
assert c849 { ~(((r & K->K) & (r & K->K)) + (q & K->K)) in ~((r & r) + q) }
k849: check c849 for 5
assert c850 { ((^(^((iden & A->A) . r) + (iden & A->A)) + (iden & A->A)) in (P->P)) implies ((^(^((iden & K->K) . (r & K->K)) + (iden & K->K)) + (iden & K->K)) in ((P&K)->(P&K))) }
k850: check c850 for 5
assert c851 { (no (^(^((iden & A->A) . r) + (iden & A->A)) + (iden & A->A)) & (P->P)) implies (no (^(^((iden & K->K) . (r & K->K)) + (iden & K->K)) + (iden & K->K)) & ((P&K)->(P&K))) }
k851: check c851 for 5
assert c852 { (all x: A | lone x.~(((iden & A->A) . (A->P)) . ((A->P) . r))) implies (all x: K | lone x.~(((iden & K->K) . (K->(P&K))) . ((K->(P&K)) . (r & K->K)))) }
k852: check c852 for 5
assert c853 { ((((q & K->K) - (q & K->K)) . ^(r & K->K)) & (^^(q & K->K) + (iden & K->K))) = (((q - q) . ^r) & (^^q + (iden & A->A))) & K->K }
k853: check c853 for 5
assert c854 { (((A->P) + (P->P)) in (~((iden & A->A) & (A->P)) . (((P->P) & (P->A)) + q))) implies (((K->(P&K)) + ((P&K)->(P&K))) in (~((iden & K->K) & (K->(P&K))) . ((((P&K)->(P&K)) & ((P&K)->K)) + (q & K->K)))) }
k854: check c854 for 5
assert c855 { (all x: A | some x.(~((iden & A->A) & (A->P)) . (((P->P) & (P->A)) + q))) implies (all x: K | some x.(~((iden & K->K) & (K->(P&K))) . ((((P&K)->(P&K)) & ((P&K)->K)) + (q & K->K)))) }
k855: check c855 for 5
assert c856 { (((r & K->K) & ((P&K)->(P&K))) + (r & K->K)) = ((r & (P->P)) + r) & K->K }
k856: check c856 for 5
assert c857 { ((((iden & K->K) - (r & K->K)) & ((iden & K->K) . ((P&K)->(P&K)))) . (r & K->K)) in ((((iden & A->A) - r) & ((iden & A->A) . (P->P))) . r) }
k857: check c857 for 5
assert c858 { (~(((P->P) + r) & r) in (((P->A) + q) + (((P->A) + (A->P)) + (q & q)))) implies (~((((P&K)->(P&K)) + (r & K->K)) & (r & K->K)) in ((((P&K)->K) + (q & K->K)) + ((((P&K)->K) + (K->(P&K))) + ((q & K->K) & (q & K->K))))) }
k858: check c858 for 5
assert c859 { (no ~(((P->P) + r) & r) & (((P->A) + q) + (((P->A) + (A->P)) + (q & q)))) implies (no ~((((P&K)->(P&K)) + (r & K->K)) & (r & K->K)) & ((((P&K)->K) + (q & K->K)) + ((((P&K)->K) + (K->(P&K))) + ((q & K->K) & (q & K->K))))) }
k859: check c859 for 5
assert c860 { (all x: A | lone x.(P->P)) implies (all x: K | lone x.((P&K)->(P&K))) }
k860: check c860 for 5
assert c861 { ((^((P&K)->K) & ^(q & K->K)) & (((P&K)->(P&K)) + ~(r & K->K))) = ((^(P->A) & ^q) & ((P->P) + ~r)) & K->K }
k861: check c861 for 5
assert c862 { (((A->P) + ((q - r) - ((P->P) & q))) in ~^~(P->A)) implies (((K->(P&K)) + (((q & K->K) - (r & K->K)) - (((P&K)->(P&K)) & (q & K->K)))) in ~^~((P&K)->K)) }
k862: check c862 for 5
assert c863 { (all x: A | some x.~^~(P->A)) implies (all x: K | some x.~^~((P&K)->K)) }
k863: check c863 for 5
assert c864 { (r & K->K) = r & K->K }
k864: check c864 for 5
assert c865 { ~(((q & K->K) - (K->(P&K))) - (K->(P&K))) in ~((q - (A->P)) - (A->P)) }
k865: check c865 for 5
assert c866 { (((~(P->A) + (q . (P->P))) & ((^(iden & A->A) + (iden & A->A)) . ((P->P) . (P->A)))) in (A->P)) implies (((~((P&K)->K) + ((q & K->K) . ((P&K)->(P&K)))) & ((^(iden & K->K) + (iden & K->K)) . (((P&K)->(P&K)) . ((P&K)->K)))) in (K->(P&K))) }
k866: check c866 for 5
assert c867 { (no ((~(P->A) + (q . (P->P))) & ((^(iden & A->A) + (iden & A->A)) . ((P->P) . (P->A)))) & (A->P)) implies (no ((~((P&K)->K) + ((q & K->K) . ((P&K)->(P&K)))) & ((^(iden & K->K) + (iden & K->K)) . (((P&K)->(P&K)) . ((P&K)->K)))) & (K->(P&K))) }
k867: check c867 for 5
assert c868 { (all x: A | lone x.~~q) implies (all x: K | lone x.~~(q & K->K)) }
k868: check c868 for 5
assert c869 { ^((((P&K)->K) & (r & K->K)) + ((P&K)->(P&K))) = ^(((P->A) & r) + (P->P)) & K->K }
k869: check c869 for 5
assert c870 { (((iden & A->A) + (((iden & A->A) & (P->P)) - q)) in ^(^(^q + (iden & A->A)) + (iden & A->A))) implies (((iden & K->K) + (((iden & K->K) & ((P&K)->(P&K))) - (q & K->K))) in ^(^(^(q & K->K) + (iden & K->K)) + (iden & K->K))) }
k870: check c870 for 5
assert c871 { (all x: A | some x.^(^(^q + (iden & A->A)) + (iden & A->A))) implies (all x: K | some x.^(^(^(q & K->K) + (iden & K->K)) + (iden & K->K))) }
k871: check c871 for 5
assert c872 { (iden & K->K) = (iden & A->A) & K->K }
k872: check c872 for 5
assert c873 { ~((P&K)->(P&K)) in ~(P->P) }
k873: check c873 for 5
assert c874 { ((((P->A) & (iden & A->A)) . (^(^(iden & A->A) + (iden & A->A)) + (iden & A->A))) in ((P->P) + (P->A))) implies (((((P&K)->K) & (iden & K->K)) . (^(^(iden & K->K) + (iden & K->K)) + (iden & K->K))) in (((P&K)->(P&K)) + ((P&K)->K))) }
k874: check c874 for 5
assert c875 { (no (((P->A) & (iden & A->A)) . (^(^(iden & A->A) + (iden & A->A)) + (iden & A->A))) & ((P->P) + (P->A))) implies (no ((((P&K)->K) & (iden & K->K)) . (^(^(iden & K->K) + (iden & K->K)) + (iden & K->K))) & (((P&K)->(P&K)) + ((P&K)->K))) }
k875: check c875 for 5
assert c876 { (all x: A | lone x.(~(iden & A->A) + (~q + ((A->P) & (P->P))))) implies (all x: K | lone x.(~(iden & K->K) + (~(q & K->K) + ((K->(P&K)) & ((P&K)->(P&K)))))) }
k876: check c876 for 5
assert c877 { (^((q & K->K) . (r & K->K)) . ~((iden & K->K) . (q & K->K))) = (^(q . r) . ~((iden & A->A) . q)) & K->K }
k877: check c877 for 5
assert c878 { (~((iden & A->A) + ~q) in (^(((P->P) & r) . (q . q)) + (iden & A->A))) implies (~((iden & K->K) + ~(q & K->K)) in (^((((P&K)->(P&K)) & (r & K->K)) . ((q & K->K) . (q & K->K))) + (iden & K->K))) }
k878: check c878 for 5
assert c879 { (all x: A | some x.(^(((P->P) & r) . (q . q)) + (iden & A->A))) implies (all x: K | some x.(^((((P&K)->(P&K)) & (r & K->K)) . ((q & K->K) . (q & K->K))) + (iden & K->K))) }
k879: check c879 for 5
assert c880 { (((((P&K)->K) - ((P&K)->K)) & ((K->(P&K)) - (q & K->K))) - (((P&K)->(P&K)) & ((P&K)->K))) = ((((P->A) - (P->A)) & ((A->P) - q)) - ((P->P) & (P->A))) & K->K }
k880: check c880 for 5
assert c881 { ((~(r & K->K) . ((iden & K->K) . (iden & K->K))) . (((q & K->K) . (r & K->K)) - (r & K->K))) in ((~r . ((iden & A->A) . (iden & A->A))) . ((q . r) - r)) }
k881: check c881 for 5
assert c882 { (((((P->P) - r) + r) . ((r & r) & ((P->P) & (P->P)))) in q) implies ((((((P&K)->(P&K)) - (r & K->K)) + (r & K->K)) . (((r & K->K) & (r & K->K)) & (((P&K)->(P&K)) & ((P&K)->(P&K))))) in (q & K->K)) }
k882: check c882 for 5
assert c883 { (no ((((P->P) - r) + r) . ((r & r) & ((P->P) & (P->P)))) & q) implies (no (((((P&K)->(P&K)) - (r & K->K)) + (r & K->K)) . (((r & K->K) & (r & K->K)) & (((P&K)->(P&K)) & ((P&K)->(P&K))))) & (q & K->K)) }
k883: check c883 for 5
assert c884 { (all x: A | lone x.((^r . (^(A->P) + (iden & A->A))) + ((r . (P->A)) . ((P->A) - (A->P))))) implies (all x: K | lone x.((^(r & K->K) . (^(K->(P&K)) + (iden & K->K))) + (((r & K->K) . ((P&K)->K)) . (((P&K)->K) - (K->(P&K)))))) }
k884: check c884 for 5
assert c885 { (((((P&K)->K) . (q & K->K)) . ((r & K->K) + (iden & K->K))) & ^(((P&K)->K) + (iden & K->K))) = ((((P->A) . q) . (r + (iden & A->A))) & ^((P->A) + (iden & A->A))) & K->K }
k885: check c885 for 5
assert c886 { (((P->P) + r) in (((q & (P->A)) . ^r) - r)) implies ((((P&K)->(P&K)) + (r & K->K)) in ((((q & K->K) & ((P&K)->K)) . ^(r & K->K)) - (r & K->K))) }
k886: check c886 for 5
assert c887 { (all x: A | some x.(((q & (P->A)) . ^r) - r)) implies (all x: K | some x.((((q & K->K) & ((P&K)->K)) . ^(r & K->K)) - (r & K->K))) }
k887: check c887 for 5
assert c888 { (((iden & K->K) & (K->(P&K))) + (((iden & K->K) - ((P&K)->(P&K))) - (q & K->K))) = (((iden & A->A) & (A->P)) + (((iden & A->A) - (P->P)) - q)) & K->K }
k888: check c888 for 5
assert c889 { ((iden & K->K) & (K->(P&K))) in ((iden & A->A) & (A->P)) }
k889: check c889 for 5
assert c890 { ((((q - r) . (r . r)) . (P->P)) in (r + (((P->P) - (iden & A->A)) & ~(P->A)))) implies (((((q & K->K) - (r & K->K)) . ((r & K->K) . (r & K->K))) . ((P&K)->(P&K))) in ((r & K->K) + ((((P&K)->(P&K)) - (iden & K->K)) & ~((P&K)->K)))) }
k890: check c890 for 5
assert c891 { (no (((q - r) . (r . r)) . (P->P)) & (r + (((P->P) - (iden & A->A)) & ~(P->A)))) implies (no ((((q & K->K) - (r & K->K)) . ((r & K->K) . (r & K->K))) . ((P&K)->(P&K))) & ((r & K->K) + ((((P&K)->(P&K)) - (iden & K->K)) & ~((P&K)->K)))) }
k891: check c891 for 5
assert c892 { (all x: A | lone x.^(((P->A) . q) - ~(A->P))) implies (all x: K | lone x.^((((P&K)->K) . (q & K->K)) - ~(K->(P&K)))) }
k892: check c892 for 5
assert c893 { ^(((K->(P&K)) - (iden & K->K)) - (((P&K)->K) & (q & K->K))) = ^(((A->P) - (iden & A->A)) - ((P->A) & q)) & K->K }
k893: check c893 for 5
assert c894 { (q in (((q & r) + ((P->P) . (iden & A->A))) . (^^r + (iden & A->A)))) implies ((q & K->K) in ((((q & K->K) & (r & K->K)) + (((P&K)->(P&K)) . (iden & K->K))) . (^^(r & K->K) + (iden & K->K)))) }
k894: check c894 for 5
assert c895 { (all x: A | some x.(((q & r) + ((P->P) . (iden & A->A))) . (^^r + (iden & A->A)))) implies (all x: K | some x.((((q & K->K) & (r & K->K)) + (((P&K)->(P&K)) . (iden & K->K))) . (^^(r & K->K) + (iden & K->K)))) }
k895: check c895 for 5
assert c896 { (K->(P&K)) = (A->P) & K->K }
k896: check c896 for 5
assert c897 { (((((P&K)->K) - (q & K->K)) . (((P&K)->(P&K)) . ((P&K)->K))) . (((iden & K->K) + (K->(P&K))) . ~((P&K)->(P&K)))) in ((((P->A) - q) . ((P->P) . (P->A))) . (((iden & A->A) + (A->P)) . ~(P->P))) }
k897: check c897 for 5
assert c898 { (((((iden & A->A) - (P->A)) . ((A->P) & (P->A))) - (~(A->P) - (A->P))) in (P->P)) implies (((((iden & K->K) - ((P&K)->K)) . ((K->(P&K)) & ((P&K)->K))) - (~(K->(P&K)) - (K->(P&K)))) in ((P&K)->(P&K))) }
k898: check c898 for 5
assert c899 { (no ((((iden & A->A) - (P->A)) . ((A->P) & (P->A))) - (~(A->P) - (A->P))) & (P->P)) implies (no ((((iden & K->K) - ((P&K)->K)) . ((K->(P&K)) & ((P&K)->K))) - (~(K->(P&K)) - (K->(P&K)))) & ((P&K)->(P&K))) }
k899: check c899 for 5
assert c900 { (all x: A | lone x.^((P->P) & (r & r))) implies (all x: K | lone x.^(((P&K)->(P&K)) & ((r & K->K) & (r & K->K)))) }
k900: check c900 for 5
assert c901 { (((^(iden & K->K) + (iden & K->K)) + ~(q & K->K)) - ((K->(P&K)) - (K->(P&K)))) = (((^(iden & A->A) + (iden & A->A)) + ~q) - ((A->P) - (A->P))) & K->K }
k901: check c901 for 5
assert c902 { ((iden & A->A) in (((^(iden & A->A) + (iden & A->A)) . ((P->P) . (P->A))) + ^((P->A) & (P->A)))) implies ((iden & K->K) in (((^(iden & K->K) + (iden & K->K)) . (((P&K)->(P&K)) . ((P&K)->K))) + ^(((P&K)->K) & ((P&K)->K)))) }
k902: check c902 for 5
assert c903 { (all x: A | some x.(((^(iden & A->A) + (iden & A->A)) . ((P->P) . (P->A))) + ^((P->A) & (P->A)))) implies (all x: K | some x.(((^(iden & K->K) + (iden & K->K)) . (((P&K)->(P&K)) . ((P&K)->K))) + ^(((P&K)->K) & ((P&K)->K)))) }
k903: check c903 for 5
assert c904 { ((((K->(P&K)) + (r & K->K)) & ((P&K)->K)) & (((q & K->K) - ((P&K)->(P&K))) + ((P&K)->(P&K)))) = ((((A->P) + r) & (P->A)) & ((q - (P->P)) + (P->P))) & K->K }
k904: check c904 for 5
assert c905 { (^(^((P&K)->(P&K)) + (iden & K->K)) . (((iden & K->K) + (iden & K->K)) & (r & K->K))) in (^(^(P->P) + (iden & A->A)) . (((iden & A->A) + (iden & A->A)) & r)) }
k905: check c905 for 5
assert c906 { (q in (iden & A->A)) implies ((q & K->K) in (iden & K->K)) }
k906: check c906 for 5
assert c907 { (no q & (iden & A->A)) implies (no (q & K->K) & (iden & K->K)) }
k907: check c907 for 5
assert c908 { (all x: A | lone x.(^(^q + (iden & A->A)) & ((A->P) . (iden & A->A)))) implies (all x: K | lone x.(^(^(q & K->K) + (iden & K->K)) & ((K->(P&K)) . (iden & K->K)))) }
k908: check c908 for 5
assert c909 { (^(^(iden & K->K) + (iden & K->K)) . (((P&K)->(P&K)) . ((r & K->K) & ((P&K)->(P&K))))) = (^(^(iden & A->A) + (iden & A->A)) . ((P->P) . (r & (P->P)))) & K->K }
k909: check c909 for 5
assert c910 { ((r & ((P->P) - r)) in (((r & r) + ^r) & (^q . ((iden & A->A) . (A->P))))) implies (((r & K->K) & (((P&K)->(P&K)) - (r & K->K))) in ((((r & K->K) & (r & K->K)) + ^(r & K->K)) & (^(q & K->K) . ((iden & K->K) . (K->(P&K)))))) }
k910: check c910 for 5
assert c911 { (all x: A | some x.(((r & r) + ^r) & (^q . ((iden & A->A) . (A->P))))) implies (all x: K | some x.((((r & K->K) & (r & K->K)) + ^(r & K->K)) & (^(q & K->K) . ((iden & K->K) . (K->(P&K)))))) }
k911: check c911 for 5
assert c912 { ((P&K)->K) = (P->A) & K->K }
k912: check c912 for 5
assert c913 { (^(((K->(P&K)) + (K->(P&K))) . ((iden & K->K) & (r & K->K))) + (iden & K->K)) in (^(((A->P) + (A->P)) . ((iden & A->A) & r)) + (iden & A->A)) }
k913: check c913 for 5
assert c914 { (((((P->P) - q) + (P->A)) . (^(A->P) + (iden & A->A))) in (q + (P->A))) implies ((((((P&K)->(P&K)) - (q & K->K)) + ((P&K)->K)) . (^(K->(P&K)) + (iden & K->K))) in ((q & K->K) + ((P&K)->K))) }
k914: check c914 for 5
assert c915 { (no ((((P->P) - q) + (P->A)) . (^(A->P) + (iden & A->A))) & (q + (P->A))) implies (no (((((P&K)->(P&K)) - (q & K->K)) + ((P&K)->K)) . (^(K->(P&K)) + (iden & K->K))) & ((q & K->K) + ((P&K)->K))) }
k915: check c915 for 5
assert c916 { (all x: A | lone x.((r + ((P->A) . (iden & A->A))) - ((iden & A->A) & ((P->A) & (P->P))))) implies (all x: K | lone x.(((r & K->K) + (((P&K)->K) . (iden & K->K))) - ((iden & K->K) & (((P&K)->K) & ((P&K)->(P&K)))))) }
k916: check c916 for 5
assert c917 { ((~(K->(P&K)) - ((r & K->K) - ((P&K)->K))) . ((^(iden & K->K) + (iden & K->K)) & ~(r & K->K))) = ((~(A->P) - (r - (P->A))) . ((^(iden & A->A) + (iden & A->A)) & ~r)) & K->K }
k917: check c917 for 5
assert c918 { ((((q & (iden & A->A)) - ((P->P) & q)) - q) in ((((A->P) . (P->P)) + ^(A->P)) . (((A->P) + (P->A)) . ((iden & A->A) + (A->P))))) implies (((((q & K->K) & (iden & K->K)) - (((P&K)->(P&K)) & (q & K->K))) - (q & K->K)) in ((((K->(P&K)) . ((P&K)->(P&K))) + ^(K->(P&K))) . (((K->(P&K)) + ((P&K)->K)) . ((iden & K->K) + (K->(P&K)))))) }
k918: check c918 for 5
assert c919 { (all x: A | some x.((((A->P) . (P->P)) + ^(A->P)) . (((A->P) + (P->A)) . ((iden & A->A) + (A->P))))) implies (all x: K | some x.((((K->(P&K)) . ((P&K)->(P&K))) + ^(K->(P&K))) . (((K->(P&K)) + ((P&K)->K)) . ((iden & K->K) + (K->(P&K)))))) }
k919: check c919 for 5
assert c920 { (K->(P&K)) = (A->P) & K->K }
k920: check c920 for 5
assert c921 { (((((P&K)->K) . ((P&K)->K)) . (((P&K)->(P&K)) + (r & K->K))) . (^~(r & K->K) + (iden & K->K))) in ((((P->A) . (P->A)) . ((P->P) + r)) . (^~r + (iden & A->A))) }
k921: check c921 for 5
assert c922 { ((~(P->A) - ~q) in (P->A)) implies ((~((P&K)->K) - ~(q & K->K)) in ((P&K)->K)) }
k922: check c922 for 5
assert c923 { (no (~(P->A) - ~q) & (P->A)) implies (no (~((P&K)->K) - ~(q & K->K)) & ((P&K)->K)) }
k923: check c923 for 5
assert c924 { (all x: A | lone x.(~^(A->P) - q)) implies (all x: K | lone x.(~^(K->(P&K)) - (q & K->K))) }
k924: check c924 for 5
assert c925 { ((r & K->K) . ((((P&K)->K) + ((P&K)->K)) - ((P&K)->(P&K)))) = (r . (((P->A) + (P->A)) - (P->P))) & K->K }
k925: check c925 for 5
assert c926 { ((P->A) in ((iden & A->A) & (^(iden & A->A) + (r + (iden & A->A))))) implies (((P&K)->K) in ((iden & K->K) & (^(iden & K->K) + ((r & K->K) + (iden & K->K))))) }
k926: check c926 for 5
assert c927 { (all x: A | some x.((iden & A->A) & (^(iden & A->A) + (r + (iden & A->A))))) implies (all x: K | some x.((iden & K->K) & (^(iden & K->K) + ((r & K->K) + (iden & K->K))))) }
k927: check c927 for 5
assert c928 { (~(K->(P&K)) + (((P&K)->(P&K)) + ~(q & K->K))) = (~(A->P) + ((P->P) + ~q)) & K->K }
k928: check c928 for 5
assert c929 { (((K->(P&K)) + (((P&K)->(P&K)) + (r & K->K))) + (((K->(P&K)) + ((P&K)->K)) - ~(r & K->K))) in (((A->P) + ((P->P) + r)) + (((A->P) + (P->A)) - ~r)) }
k929: check c929 for 5
assert c930 { (^~(r . r) in (((iden & A->A) - (r + (P->P))) & (P->A))) implies (^~((r & K->K) . (r & K->K)) in (((iden & K->K) - ((r & K->K) + ((P&K)->(P&K)))) & ((P&K)->K))) }
k930: check c930 for 5
assert c931 { (no ^~(r . r) & (((iden & A->A) - (r + (P->P))) & (P->A))) implies (no ^~((r & K->K) . (r & K->K)) & (((iden & K->K) - ((r & K->K) + ((P&K)->(P&K)))) & ((P&K)->K))) }
k931: check c931 for 5
assert c932 { (all x: A | lone x.((~(P->A) & (q - (P->A))) . ((r - (P->P)) & (^q + (iden & A->A))))) implies (all x: K | lone x.((~((P&K)->K) & ((q & K->K) - ((P&K)->K))) . (((r & K->K) - ((P&K)->(P&K))) & (^(q & K->K) + (iden & K->K))))) }
k932: check c932 for 5
assert c933 { ((^(iden & K->K) - (r & K->K)) . (((q & K->K) - (K->(P&K))) . ((K->(P&K)) & (r & K->K)))) = ((^(iden & A->A) - r) . ((q - (A->P)) . ((A->P) & r))) & K->K }
k933: check c933 for 5
assert c934 { ((((r + (P->P)) & (q & (A->P))) + r) in ^(((iden & A->A) & (iden & A->A)) & q)) implies (((((r & K->K) + ((P&K)->(P&K))) & ((q & K->K) & (K->(P&K)))) + (r & K->K)) in ^(((iden & K->K) & (iden & K->K)) & (q & K->K))) }
k934: check c934 for 5
assert c935 { (all x: A | some x.^(((iden & A->A) & (iden & A->A)) & q)) implies (all x: K | some x.^(((iden & K->K) & (iden & K->K)) & (q & K->K))) }
k935: check c935 for 5
assert c936 { (iden & K->K) = (iden & A->A) & K->K }
k936: check c936 for 5
assert c937 { ((((q & K->K) - ((P&K)->K)) . (^(K->(P&K)) + (iden & K->K))) . ((((P&K)->K) . (r & K->K)) + ^((P&K)->K))) in (((q - (P->A)) . (^(A->P) + (iden & A->A))) . (((P->A) . r) + ^(P->A))) }
k937: check c937 for 5
assert c938 { (((P->A) . ~((P->A) + q)) in (((P->A) + q) + ~(q + q))) implies ((((P&K)->K) . ~(((P&K)->K) + (q & K->K))) in ((((P&K)->K) + (q & K->K)) + ~((q & K->K) + (q & K->K)))) }
k938: check c938 for 5
assert c939 { (no ((P->A) . ~((P->A) + q)) & (((P->A) + q) + ~(q + q))) implies (no (((P&K)->K) . ~(((P&K)->K) + (q & K->K))) & ((((P&K)->K) + (q & K->K)) + ~((q & K->K) + (q & K->K)))) }
k939: check c939 for 5
assert c940 { (all x: A | lone x.((^(r - (P->A)) + (iden & A->A)) . (^((P->P) - (P->P)) + (iden & A->A)))) implies (all x: K | lone x.((^((r & K->K) - ((P&K)->K)) + (iden & K->K)) . (^(((P&K)->(P&K)) - ((P&K)->(P&K))) + (iden & K->K)))) }
k940: check c940 for 5
assert c941 { (((^(q & K->K) + (iden & K->K)) - ((P&K)->(P&K))) . ^(((P&K)->(P&K)) . (r & K->K))) = (((^q + (iden & A->A)) - (P->P)) . ^((P->P) . r)) & K->K }
k941: check c941 for 5
assert c942 { ((P->P) in ((^(A->P) + (iden & A->A)) + ^((A->P) - (P->P)))) implies (((P&K)->(P&K)) in ((^(K->(P&K)) + (iden & K->K)) + ^((K->(P&K)) - ((P&K)->(P&K))))) }
k942: check c942 for 5
assert c943 { (all x: A | some x.((^(A->P) + (iden & A->A)) + ^((A->P) - (P->P)))) implies (all x: K | some x.((^(K->(P&K)) + (iden & K->K)) + ^((K->(P&K)) - ((P&K)->(P&K))))) }
k943: check c943 for 5
assert c944 { ~((iden & K->K) - (K->(P&K))) = ~((iden & A->A) - (A->P)) & K->K }
k944: check c944 for 5
assert c945 { ~~((q & K->K) . ((P&K)->K)) in ~~(q . (P->A)) }
k945: check c945 for 5
assert c946 { (((P->A) + (P->A)) in ((((iden & A->A) & (iden & A->A)) & ~(P->A)) - (iden & A->A))) implies ((((P&K)->K) + ((P&K)->K)) in ((((iden & K->K) & (iden & K->K)) & ~((P&K)->K)) - (iden & K->K))) }
k946: check c946 for 5
assert c947 { (no ((P->A) + (P->A)) & ((((iden & A->A) & (iden & A->A)) & ~(P->A)) - (iden & A->A))) implies (no (((P&K)->K) + ((P&K)->K)) & ((((iden & K->K) & (iden & K->K)) & ~((P&K)->K)) - (iden & K->K))) }
k947: check c947 for 5
assert c948 { (all x: A | lone x.(((r . (P->P)) + ((P->P) - (iden & A->A))) - (q + (r + (iden & A->A))))) implies (all x: K | lone x.((((r & K->K) . ((P&K)->(P&K))) + (((P&K)->(P&K)) - (iden & K->K))) - ((q & K->K) + ((r & K->K) + (iden & K->K))))) }
k948: check c948 for 5
assert c949 { (^~^(q & K->K) + (iden & K->K)) = (^~^q + (iden & A->A)) & K->K }
k949: check c949 for 5
assert c950 { (((A->P) - ~(r & r)) in (^(A->P) + (iden & A->A))) implies (((K->(P&K)) - ~((r & K->K) & (r & K->K))) in (^(K->(P&K)) + (iden & K->K))) }
k950: check c950 for 5
assert c951 { (all x: A | some x.(^(A->P) + (iden & A->A))) implies (all x: K | some x.(^(K->(P&K)) + (iden & K->K))) }
k951: check c951 for 5
assert c952 { (q & K->K) = q & K->K }
k952: check c952 for 5
assert c953 { ((((P&K)->(P&K)) & (((P&K)->(P&K)) + ((P&K)->K))) - ((r & K->K) - ((r & K->K) & ((P&K)->K)))) in (((P->P) & ((P->P) + (P->A))) - (r - (r & (P->A)))) }
k953: check c953 for 5
assert c954 { (((^(r - (P->A)) + (iden & A->A)) . r) in (A->P)) implies (((^((r & K->K) - ((P&K)->K)) + (iden & K->K)) . (r & K->K)) in (K->(P&K))) }
k954: check c954 for 5
assert c955 { (no ((^(r - (P->A)) + (iden & A->A)) . r) & (A->P)) implies (no ((^((r & K->K) - ((P&K)->K)) + (iden & K->K)) . (r & K->K)) & (K->(P&K))) }
k955: check c955 for 5
assert c956 { (all x: A | lone x.(~((P->P) . (A->P)) & ((iden & A->A) + r))) implies (all x: K | lone x.(~(((P&K)->(P&K)) . (K->(P&K))) & ((iden & K->K) + (r & K->K)))) }
k956: check c956 for 5
assert c957 { ^~((K->(P&K)) & (K->(P&K))) = ^~((A->P) & (A->P)) & K->K }
k957: check c957 for 5
assert c958 { (~~~(A->P) in ((((P->P) - q) & (^(P->A) + (iden & A->A))) - (A->P))) implies (~~~(K->(P&K)) in (((((P&K)->(P&K)) - (q & K->K)) & (^((P&K)->K) + (iden & K->K))) - (K->(P&K)))) }
k958: check c958 for 5
assert c959 { (all x: A | some x.((((P->P) - q) & (^(P->A) + (iden & A->A))) - (A->P))) implies (all x: K | some x.(((((P&K)->(P&K)) - (q & K->K)) & (^((P&K)->K) + (iden & K->K))) - (K->(P&K)))) }
k959: check c959 for 5
