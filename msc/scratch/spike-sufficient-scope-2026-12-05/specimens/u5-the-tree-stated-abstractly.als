-- The fourth route, in the small. "Is above" is a plain relation `up`, not a closure. Held things and tops
-- are two signatures, and each held thing has its top as a field. Every rule below either only forbids, or
-- forces an atom of a signature from which nothing further is forced (Held -> Top, and a Top forces nothing).
-- That is the shape the 2012 theorem covers, so the scope that counts named and forced atoms is sufficient.
abstract sig N { up : set N }             -- everything strictly above
sig Top extends N {}
sig Held extends N { top : one Top }
fact Forest {
  no iden & up                                               -- nothing is above itself
  up.up in up                                                -- above of above is above
  all x : N, a, b : x.up | a = b or a in b.up or b in a.up   -- what is above a thing is a chain
  no Top.up                                                  -- nothing is above a top
  all h : Held | h.top in h.up                               -- a held thing is under its top
}
-- (The claim is stated of held things: with `abstract`, "every N is a top or …" says the same, but then the
--  failure would name "an N", and the 2012 theorem's count needs every named and forced atom to be of a
--  signature that is not abstract. An earlier version of this file had `all n : N | n in Top or …`; same results.)
-- UnderOneTop. Fails where: some held n with no top above (named: n; forced: n.top),
-- or two different tops above (named: n and two tops; forced: n.top). At most 1 Held and 3 Top.
UnderOneTop : check { all n : Held | one t : Top | t in n.up } for 1 Held, 3 Top
UnderOneTop_wider : check { all n : Held | one t : Top | t in n.up } for 6
NotEmpty : run { some h : Held | some h.up & Held } for 1 Top, 2 Held
