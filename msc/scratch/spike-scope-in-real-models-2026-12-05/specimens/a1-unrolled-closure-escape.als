// Alloy4Fun "LTS" challenge, exercise inv4 ("all states are reachable from an initial state"), cut down to what
// the exercise uses. `stu` is a predicate a student submitted, verbatim; `ref` is the hidden reference.
// The platform's hidden check had no scope, so it ran at the default (3 per signature) and ACCEPTED `stu`.
sig State { trans : Event -> State }
sig Init in State {}
sig Event {}
pred stu { all s : State | s in Init.trans[Event] + Init.trans[Event].trans[Event] + Init.trans[Event].trans[Event].trans[Event] }
pred ref { let ts = {s1,s2:State | some e:Event | s1->e->s2 in trans} | all s:State | some i:Init | s in i.^ts }
check at3 { stu iff ref } for 3
check at4 { stu iff ref } for 4
check at4_1Event { stu iff ref } for 4 but 1 Event
check at3State_8Event { stu iff ref } for 8 but 3 State
