// Alloy4Fun "Courses" (first version), exercise inv12 ("a person has at most one grade in each course"): verbatim
// signatures and reference predicates; `stu` is a student's answer, verbatim. The hidden check assumes the eleven
// earlier invariants and ran `for 2`. It ACCEPTED `stu`. (In the next two versions of the challenge the same
// check runs `for 3`.)
open util/ordering[Grade]
sig Person { teaches : set Course, enrolled : set Course, projects : set Project }
sig Professor,Student in Person {}
sig Course { projects : set Project, grades : Person -> Grade }
sig Project {}
sig Grade {}
pred inv1o { enrolled in Student -> Course }
pred inv2o { teaches in Professor -> Course }
pred inv3o { teaches in Person some -> Course }
pred inv4o { all p : Project | one (Course <: projects).p }
pred inv5o { all p : Project | some (Person <: projects).p   all p : Project | (Person <: projects).p in Student }
pred inv6o { all p : Person | p.projects in p.enrolled.projects }
pred inv7o { all p : Person, c : Course | lone p.projects & c.projects }
pred inv8o { (all p : Person | no p.teaches & p.enrolled) }
pred inv9o { all p : Person | no (p.teaches.~teaches - p) & p.teaches.~enrolled }
pred inv10o { Course.grades.Grade in Student }
pred inv11o { all c : Course | c.grades.Grade in enrolled.c }
pred assumed { inv1o and inv2o and inv3o and inv4o and inv5o and inv6o and inv7o and inv8o and inv9o and inv10o and inv11o }
pred ref { all p : Person, c : Course | lone p.(c.grades) }
pred stu { all c:Course | lone c.grades }
// with nothing assumed, two people with a grade each are the whole counterexample
check bare2 { stu iff ref } for 2
// as the platform ran it
check assumed2 { assumed implies (stu iff ref) } for 2
check assumed3 { assumed implies (stu iff ref) } for 3
check assumed_3Person_only { assumed implies (stu iff ref) } for 3 Person, 1 Course, 0 Project, 1 Grade
check assumed_2Person { assumed implies (stu iff ref) } for 6 but 2 Person
