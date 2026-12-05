-- G10. What the tool does when declarations or facts need more atoms than the scope gives.
abstract sig Color {}
one sig Red, Green, Blue, Yellow, Pink extends Color {}
sig Thing { c: one Color }
sig A {}
enumOk3:    run { #Color = 5 } for 3 but 5 Int          -- does Color get its five?
allUsed3:   run { Color in Thing.c } for 3              -- needs five Things
allUsed5:   run { Color in Thing.c } for 5
fiveA3:     run { #A = 5 } for 3
fiveA5:     run { #A = 5 } for 5
