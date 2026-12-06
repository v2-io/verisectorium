-- u5 with the rule "what is above a thing is a chain" left out: the claim fails at the same scope.
abstract sig N { up : set N }
sig Top extends N {}
sig Held extends N { top : one Top }
fact Forest {
  no iden & up
  up.up in up
  no Top.up
  all h : Held | h.top in h.up
}
UnderOneTop : check { all n : N | n in Top or (one t : Top | t in n.up) } for 1 Held, 3 Top
