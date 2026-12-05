-- What happens when the scope of an enumeration's parent is written out and is too small?
abstract sig Color {}
one sig Red, Green, Blue, Yellow, Pink extends Color {}
sig Thing { c: one Color }
e1: run {} for 3 but 2 Color
