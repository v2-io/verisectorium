-- G7. Total, one-to-one, and not onto: only infinite sets can do that.
sig N { f: one N }
pred oneToOne { all disj a, b: N | a.f != b.f }
pred notOnto  { some n: N | no f.n }
assert pigeon { oneToOne implies N in N.f }   -- true of every finite set, false of the naturals with +1
any1:  run { oneToOne and notOnto } for 1
any4:  run { oneToOne and notOnto } for 4
any8:  run { oneToOne and notOnto } for 8
any12: run { oneToOne and notOnto } for 12
p8:    check pigeon for 8
p12:   check pigeon for 12
