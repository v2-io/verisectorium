sig Color {}
one sig Red, Green, Blue, Yellow, Pink extends Color {}
e1: run { some Color - (Red+Green+Blue+Yellow+Pink) } for 3
e2: run { some Color - (Red+Green+Blue+Yellow+Pink) } for 6
e3: run {} for 3 but 2 Color
