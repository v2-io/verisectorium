-- How long udon's hardest check takes as the scope grows. (Timing only.)
open u0core
check UnderOneTop8  { all n : Node | no inside.n or (one t : tops | n in t.^inside) } for 8 but 3 seq
check UnderOneTop8s { all n : Node | no inside.n or (one t : tops | n in t.^inside) } for 8 but 7 seq
check UnderOneTop10 { all n : Node | no inside.n or (one t : tops | n in t.^inside) } for 10 but 5 Int, 9 seq
check UnderOneTop13 { all n : Node | no inside.n or (one t : tops | n in t.^inside) } for 13 but 5 Int, 12 seq
