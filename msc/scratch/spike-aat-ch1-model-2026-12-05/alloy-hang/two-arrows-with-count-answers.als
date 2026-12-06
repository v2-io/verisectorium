sig Omega {} sig Act {}
sig Law { T : Omega -> Act -> lone Omega }
check { all l: Law, o: Omega, a: Act | lone l.T[o][a] } for 2
