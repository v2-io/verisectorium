-- G3. A numeral in the assertion, and what the default 4-bit integers do to a numeral that does not fit.
sig A {}
assert lt6 { #A < 6 }
assert lt9 { #A < 9 }
lt6at5:      check lt6 for 5
lt6at6:      check lt6 for 6
lt9at3:      check lt9 for 3
lt9at8:      check lt9 for 8
lt9at9:      check lt9 for 9
lt9at8wide:  check lt9 for 8 but 5 Int
lt9at9wide:  check lt9 for 9 but 5 Int
