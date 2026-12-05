-- G11. Sequence length is its own scope.
sig A {}
sig L { s: seq A }
assert short { all l: L | #l.s < 4 }
short3:     check short for 3
short3s4:   check short for 3 but 4 seq
short5:     check short for 5
