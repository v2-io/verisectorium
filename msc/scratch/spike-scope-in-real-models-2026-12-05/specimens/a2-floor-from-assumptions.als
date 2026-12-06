// Alloy4Fun "Train Station" (second version), exercise inv7 ("the station has no cycles"), verbatim signatures and
// reference predicates. The hidden check assumes the six earlier invariants. `stu` is a student's answer:
// no track is its own successor, and no two tracks are each other's successors.
sig Track { succs : set Track, signals : set Signal }
sig Junction, Entry, Exit in Track {}
sig Signal {}
sig Semaphore, Speed extends Signal {}
pred inv1o { some Entry  some Exit }
pred inv2o { all s : Signal | one signals.s }
pred inv3o { all t : Track | t in Exit iff no t.succs }
pred inv4o { all t : Track | t in Entry iff no succs.t }
pred inv5o { all t : Track | t not in Junction iff lone succs.t }
pred inv6o { all t : Entry | some t.signals & Speed }
pred ref { no t : Track | t in t.^succs }
pred stu { all t:Track | t not in t.succs  all disj t1,t2:Track | t2 in t1.succs => t1 not in t2.succs }
pred assumed { inv1o and inv2o and inv3o and inv4o and inv5o and inv6o }
// with nothing assumed, a 3-cycle is the whole counterexample
check bare3 { stu iff ref } for 3
check bare2 { stu iff ref } for 2
// with the earlier invariants assumed, as in the platform's check
check assumed3 { assumed implies (stu iff ref) } for 3
check assumed4 { assumed implies (stu iff ref) } for 4
check assumed_4Track_1Signal { assumed implies (stu iff ref) } for 4 Track, 1 Signal
check assumed_4Track_0Signal { assumed implies (stu iff ref) } for 4 Track, 0 Signal
// a number that involves no student: the smallest scope at which the reference can fail under the assumptions
// (satisfiable already at 2, so this exercise's m_true is 2; the student's answer above needs 4)
run refCanFail2 { assumed and not ref } for 2
run refCanFail3 { assumed and not ref } for 3
run refCanFail4 { assumed and not ref } for 4
