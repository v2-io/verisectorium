// Alloy4Fun "Classroom", exercise inv11 ("a class only has groups if it has a teacher assigned"), verbatim
// signatures. `stu` was submitted by a student and RECORDED AS WRONG by the platform. In real arithmetic it is
// equivalent to `ref`: `#x > 0` and `some x` say the same thing.
sig Person { Tutors : set Person, Teaches : set Class }
sig Group {}
sig Class { Groups : Person -> Group }
sig Teacher in Person {}
sig Student in Person {}
pred stu { all c: Class | #c.Groups > 0 implies (some t: Teacher | t -> c in Teaches) }
pred ref { all c:Class | some c.Groups implies some Teacher&Teaches.c }
check default3 { stu iff ref }                 // the platform's command: default scope, default 4-bit integers
check at2 { stu iff ref } for 2
check at3_5Int { stu iff ref } for 3 but 5 Int
check at6_7Int { stu iff ref } for 6 but 7 Int
