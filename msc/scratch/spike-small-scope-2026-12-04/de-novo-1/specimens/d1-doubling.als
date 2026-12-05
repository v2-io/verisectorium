-- "Written out" sizes are not linear in the text once a definition is reused: each line doubles the path.
sig N { r: set N }
fun r2:  N->N { r.r }
fun r4:  N->N { r2.r2 }
fun r8:  N->N { r4.r4 }
fun r16: N->N { r8.r8 }
pred acyclic { no iden & ^r }
assert a8  { acyclic implies r8 in r }
assert a16 { acyclic implies r16 in r }
a8at8:   check a8  for 8
a8at9:   check a8  for 9
a16at16: check a16 for 16
a16at17: check a16 for 17
