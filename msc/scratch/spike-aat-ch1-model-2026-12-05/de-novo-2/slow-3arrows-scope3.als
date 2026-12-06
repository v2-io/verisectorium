sig Omega {} sig Act {} sig Noise {}
sig Law { T : Omega -> Act -> Noise -> lone Omega }
check { all l: Law, o: Omega, a: Act, n: Noise | lone l.T[o][a][n] } for 3 but 1 Int
