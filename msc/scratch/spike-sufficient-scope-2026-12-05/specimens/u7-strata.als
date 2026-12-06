-- tools/fixtures/strata.model.kdl written out by hand (udon's lower_alloy.rb handles one holding kind only).
-- Six kinds, each holding only the next. Claim: an A6 is never under an A1.
-- The failure names two things. Pruning without chains would say 2*2 = 4; a chain of four must be kept between them.
abstract sig Thing {}
sig A1 extends Thing { p1 : seq A2 }
sig A2 extends Thing { p2 : seq A3 }
sig A3 extends Thing { p3 : seq A4 }
sig A4 extends Thing { p4 : seq A5 }
sig A5 extends Thing { p5 : seq A6 }
sig A6 extends Thing {}
fun inside : Thing -> Thing { { c, n : Thing | n in c.p1.elems + c.p2.elems + c.p3.elems + c.p4.elems + c.p5.elems } }
fact {
  all x : A2 | one p1.x
  all x : A3 | one p2.x
  all x : A4 | one p3.x
  all x : A5 | one p4.x
  all x : A6 | one p5.x
}
assert NoA6UnderA1 { no a : A1, z : A6 | z in a.^inside }
at4 : check NoA6UnderA1 for 4 but 3 seq
at5 : check NoA6UnderA1 for 5 but 3 seq
at6 : check NoA6UnderA1 for 6 but 3 seq
