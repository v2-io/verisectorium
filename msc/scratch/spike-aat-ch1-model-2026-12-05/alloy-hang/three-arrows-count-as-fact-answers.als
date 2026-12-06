sig Omega {} sig Act {} sig Noise {}
sig Law { T : Omega -> Act -> Noise -> Omega }
fact { all l: Law, o: Omega, a: Act, n: Noise | lone l.T[o][a][n] }
check { all l: Law, o: Omega, a: Act, n: Noise | lone l.T[o][a][n] } for 2
