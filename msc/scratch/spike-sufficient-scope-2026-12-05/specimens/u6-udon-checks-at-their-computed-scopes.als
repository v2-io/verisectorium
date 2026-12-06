-- udon's checks, each at the scope 20-three-routes.md computes for it from the pruning lemma.
-- udon's own commands run them at `for 6 but 3 seq`, which contains every one of these.
open u0core

-- fails where: some n with a holder and no top above it (1 named node, light: 2 nodes),
-- or some n and two different tops above it (3 named nodes of which at most one is an attribute, light: n, the two tops, n's top: 4 nodes)
UnderOneTop : check { all n : Node | no inside.n or (one t : tops | n in t.^inside) } for 4 but 3 seq
-- fails where: some attribute, and the set of (holder, name) pairs it is held by is not one pair (1 named node with its holder: 5*1-1 = 4)
OneNameEach : check { all a : Attribute | one nameOf[a] } for 4 but 3 seq
-- fails where: a root r and a node n at or under it, with n a top and not r, or n = r and held (2 named nodes, one of them a root, light: 2*2 = 4)
OnlyTheRootIsParentless : check { all r : Root, n : branch[r] | no inside.n iff n = r } for 4 but 3 seq
-- fails where: some complex node that is a top and not an element (1 named node, a top, light: 1; 2 to be safe)
EveryTopIsAnElement : check { tops in Element } for 2 but 3 seq
-- fails where: some value and the set of (holder, position) pairs it is held by is not one pair (1 named node with its holder: 4)
ValuesAreNeverAlone : check { all v : Nil + IntNode + Float + Bool | one children.v } for 4 but 3 seq

-- Each scope is large enough to see a failure of a nearby false claim:
m_UnderOneRoot : check { all n : Node | no inside.n or (one t : Root | n in t.^inside) } for 4 but 3 seq          -- a top need not be a root
m_OneNameAll   : check { all a : ComplexNode | one nameOf[a] } for 4 but 3 seq                                     -- an element has no name
m_OnlyRootsAreParentless : check { all n : Node | no inside.n implies n in Root } for 4 but 3 seq                  -- an element on its own
m_EveryTopIsARoot : check { tops in Root } for 2 but 3 seq
m_ElementsAreNeverAlone : check { all v : Element | one children.v } for 4 but 3 seq
