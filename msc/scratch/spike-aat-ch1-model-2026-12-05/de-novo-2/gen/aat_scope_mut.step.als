-- generated from scope-mut.model.kdl by lower2_alloy.rb (one step at a time); do not edit

-- Every declaration here is weakened to one that only forbids (one -> lone, some -> set), there is

-- no ordered step type, and a thing that unfolds is a chain of its moments joined by `nxt`.

-- Fewer rules means more instances, so no counterexample here means none in the whole-run module.

module aat_scope_mut_step

sig Omega {}   -- a state of the environment

sig Obs {}   -- an observation

sig Act {}   -- an action

sig Law {   -- the environment's law, as what it leaves possible
  T : Omega -> Act -> Omega,
  h : Omega -> Act -> Obs,
  h1 : Omega -> Obs
}

sig Loop {   -- a declared world: the (law, first state) pairs the agent's design leaves possible
  poss : Law -> Omega
}

sig Run {   -- one run of a loop, with what its history leaves possible
  loop : lone Loop,
  law : lone Law,
  om : lone Omega,
  ob : lone Obs,
  ac : lone Act,
  pa : lone Act,
  K : Law -> Omega,
  nxt : lone Run
}

sig Start_Run in Run {}   -- the moments at which a run begins

pred whole[x_ : Run] {   -- every field declared exactly-one has its value: assumed only of the moments a claim names
  one x_.loop and one x_.law and one x_.om and one x_.ob and one x_.ac
}

sig Cert {   -- a witness that nothing can be learned: a relation on (law, state) pairs
  E : Law -> Omega -> Law -> Omega
}

sig Region {   -- a witness that nothing new can be reached: a set of states
  R : set Omega
}

fact Step_Run {
  all r : Run, r_n : r.nxt {
    r_n.loop = r.loop
    r_n.law = r.law
    r_n.pa = r.ac
    r_n.om in r.law.T[r.om][r.ac]
    r_n.ob in r.law.h[r_n.om][r.ac]
    r_n.K = { l : Law, y : Omega | some x : Omega | l -> x in r.K and y in l.T[x][r.ac] and r_n.ob in l.h[y][r.ac] }
  }
  no r : Run | r in r.^nxt
  no nxt.Start_Run
}

fact Start_Run_rules {
  all r : Start_Run {
    r.law -> r.om in r.loop.poss
    r.ob in r.law.h1[r.om]
    no r.pa
    r.K = { l : Law, x : Omega | l -> x in r.loop.poss and r.ob in l.h1[x] }
  }
}

pred det[] {   -- every kernel is a function (each already has at least one value): no chance after the first state and the law are drawn
  (all l : Law, x : Omega, a : Act | lone l.T[x][a] and lone l.h[x][a]) and (all l : Law, x : Omega | lone l.h1[x])
}

pred matchedR[E : Law -> Omega -> Law -> Omega] {   -- related pairs stay related under every action and show the same possible observations (a bisimulation)
  all l, m : Law, x, y : Omega | l -> x -> m -> y in E implies (all a : Act | (all x2 : l.T[x][a] | some y2 : m.T[y][a] | l -> x2 -> m -> y2 in E and l.h[x2][a] = m.h[y2][a]) and (all y2 : m.T[y][a] | some x2 : l.T[x][a] | l -> x2 -> m -> y2 in E and l.h[x2][a] = m.h[y2][a]))
}

pred matched[c : Cert] {
  matchedR[c.E]
}

pred reads[l : Law] {   -- the channel reads the state: no observation is possible from two states
  all disj x, y : Omega | no l.h1[x] & l.h1[y] and (all a : Act | no l.h[x][a] & l.h[y][a])
}

pred zero[l : Law] {   -- post-causal-structure's zero coupling: neither the next state nor the observation depends on the action
  all x : Omega, a, b : Act | l.T[x][a] = l.T[x][b] and l.h[x][a] = l.h[x][b]
}

pred noContrast[l : Law] {   -- under det: whatever is done, the two results are matched and look the same
  some c : Cert | matched[c] and (all x : Omega, a, b : Act | l -> l.T[x][a] -> l -> l.T[x][b] in c.E and l.h[l.T[x][a]][a] = l.h[l.T[x][b]][b])
}

pred tab[L : Loop] {   -- scope-adaptive-system (c), the second case: the channel reads the state and is given; every successor map is possible (any one row of a possible law can be changed to any state)
  let laws = L.poss.Omega | L.poss = laws -> L.poss[Law] and (all l, m : laws | l.h = m.h and l.h1 = m.h1) and (all l : laws | reads[l]) and (all l : laws, x, y : Omega, a : Act | some m : laws | m.T = l.T - (x -> a -> Omega) + (x -> a -> y))
}

assert KSound_start {
  all r : Start_Run |
    (whole[r]) implies
    ((r.law -> r.om in r.K))
}
KSound_start_c : check KSound_start for 2 but 1 Run, 3 Omega, 3 Obs, 4 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

assert KSound_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt] and ((r.law -> r.om in r.K))) implies
    ((r.law -> r.nxt.om in r.nxt.K))
}
KSound_step_c : check KSound_step for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

KSound_step_live : run {
  some r : Run | some r.nxt and whole[r] and whole[r.nxt] and ((r.law -> r.om in r.K))
} for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

assert KIsOfTheChronica_start {
  all r1, r2 : Start_Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and whole[r1] and whole[r2] and (r1.loop = r2.loop) and (r1.ob = r2.ob and r1.pa = r2.pa)) implies
    ((r1.K = r2.K))
}
KIsOfTheChronica_start_c : check KIsOfTheChronica_start for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert KIsOfTheChronica_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.loop = r2.loop) and (r1.ob = r2.ob and r1.pa = r2.pa) and (r1.nxt.ob = r2.nxt.ob and r1.nxt.pa = r2.nxt.pa) and ((r1.K = r2.K))) implies
    ((r1.nxt.K = r2.nxt.K))
}
KIsOfTheChronica_step_c : check KIsOfTheChronica_step for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

KIsOfTheChronica_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.loop = r2.loop) and (r1.ob = r2.ob and r1.pa = r2.pa) and (r1.nxt.ob = r2.nxt.ob and r1.nxt.pa = r2.nxt.pa) and ((r1.K = r2.K))
} for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert ReadStateFollowsTheChronica_start {
  all r1, r2 : Start_Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and whole[r1] and whole[r2] and (r1.law = r2.law and reads[r1.law]) and (r1.ob = r2.ob and r1.pa = r2.pa)) implies
    ((r1.om = r2.om))
}
ReadStateFollowsTheChronica_start_c : check ReadStateFollowsTheChronica_start for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert ReadStateFollowsTheChronica_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.law = r2.law and reads[r1.law]) and (r1.ob = r2.ob and r1.pa = r2.pa) and (r1.nxt.ob = r2.nxt.ob and r1.nxt.pa = r2.nxt.pa) and ((r1.om = r2.om))) implies
    ((r1.nxt.om = r2.nxt.om))
}
ReadStateFollowsTheChronica_step_c : check ReadStateFollowsTheChronica_step for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

ReadStateFollowsTheChronica_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.law = r2.law and reads[r1.law]) and (r1.ob = r2.ob and r1.pa = r2.pa) and (r1.nxt.ob = r2.nxt.ob and r1.nxt.pa = r2.nxt.pa) and ((r1.om = r2.om))
} for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert KnownAndReadLeavesOnePair_start {
  all r : Start_Run |
    (whole[r] and (r.loop.poss.Omega in r.law and reads[r.law])) implies
    ((r.K = r.law -> r.om))
}
KnownAndReadLeavesOnePair_start_c : check KnownAndReadLeavesOnePair_start for 2 but 1 Run, 3 Omega, 3 Obs, 4 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

assert KnownAndReadLeavesOnePair_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt] and (r.loop.poss.Omega in r.law and reads[r.law]) and ((r.K = r.law -> r.om))) implies
    ((r.nxt.K = r.law -> r.nxt.om))
}
KnownAndReadLeavesOnePair_step_c : check KnownAndReadLeavesOnePair_step for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

KnownAndReadLeavesOnePair_step_live : run {
  some r : Run | some r.nxt and whole[r] and whole[r.nxt] and (r.loop.poss.Omega in r.law and reads[r.law]) and ((r.K = r.law -> r.om))
} for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

assert SameStateSameFuture_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (det[] and r1.law = r2.law and r1.om = r2.om and r1.ac = r2.ac)) implies
    ((r1.nxt.om = r2.nxt.om and r1.nxt.ob = r2.nxt.ob))
}
SameStateSameFuture_step_c : check SameStateSameFuture_step for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

SameStateSameFuture_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (det[] and r1.law = r2.law and r1.om = r2.om and r1.ac = r2.ac)
} for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert ZeroCouplingIgnoresTheAction_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (det[] and r1.law = r2.law and zero[r1.law] and r1.om = r2.om)) implies
    ((r1.nxt.om = r2.nxt.om and r1.nxt.ob = r2.nxt.ob))
}
ZeroCouplingIgnoresTheAction_step_c : check ZeroCouplingIgnoresTheAction_step for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

ZeroCouplingIgnoresTheAction_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (det[] and r1.law = r2.law and zero[r1.law] and r1.om = r2.om)
} for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert OutIsKept_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt] and (det[] and (some c : Cert | matched[c] and r.K -> r.K in c.E))) implies
    ((all c : Cert | (matched[c] and r.K -> r.K in c.E) implies r.nxt.K -> r.nxt.K in c.E))
}
OutIsKept_step_c : check OutIsKept_step for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

OutIsKept_step_live : run {
  some r : Run | some r.nxt and whole[r] and whole[r.nxt] and (det[] and (some c : Cert | matched[c] and r.K -> r.K in c.E))
} for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

assert N1_KOfObservationsAlone_start {
  all r1, r2 : Start_Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and whole[r1] and whole[r2] and (r1.loop = r2.loop) and (r1.ob = r2.ob)) implies
    ((r1.K = r2.K))
}
N1_KOfObservationsAlone_start_c : check N1_KOfObservationsAlone_start for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert N1_KOfObservationsAlone_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.loop = r2.loop) and (r1.ob = r2.ob) and (r1.nxt.ob = r2.nxt.ob) and ((r1.K = r2.K))) implies
    ((r1.nxt.K = r2.nxt.K))
}
N1_KOfObservationsAlone_step_c : check N1_KOfObservationsAlone_step for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

N1_KOfObservationsAlone_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.loop = r2.loop) and (r1.ob = r2.ob) and (r1.nxt.ob = r2.nxt.ob) and ((r1.K = r2.K))
} for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert N2_KnownLeavesOnePair_start {
  all r : Start_Run |
    (whole[r] and (r.loop.poss.Omega in r.law)) implies
    ((r.K = r.law -> r.om))
}
N2_KnownLeavesOnePair_start_c : check N2_KnownLeavesOnePair_start for 2 but 1 Run, 3 Omega, 3 Obs, 4 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

assert N2_KnownLeavesOnePair_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt] and (r.loop.poss.Omega in r.law) and ((r.K = r.law -> r.om))) implies
    ((r.nxt.K = r.law -> r.nxt.om))
}
N2_KnownLeavesOnePair_step_c : check N2_KnownLeavesOnePair_step for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

N2_KnownLeavesOnePair_step_live : run {
  some r : Run | some r.nxt and whole[r] and whole[r.nxt] and (r.loop.poss.Omega in r.law) and ((r.K = r.law -> r.om))
} for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

assert N3_SameLawSameChronicaSameState_start {
  all r1, r2 : Start_Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and whole[r1] and whole[r2] and (r1.law = r2.law) and (r1.ob = r2.ob and r1.pa = r2.pa)) implies
    ((r1.om = r2.om))
}
N3_SameLawSameChronicaSameState_start_c : check N3_SameLawSameChronicaSameState_start for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert N3_SameLawSameChronicaSameState_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.law = r2.law) and (r1.ob = r2.ob and r1.pa = r2.pa) and (r1.nxt.ob = r2.nxt.ob and r1.nxt.pa = r2.nxt.pa) and ((r1.om = r2.om))) implies
    ((r1.nxt.om = r2.nxt.om))
}
N3_SameLawSameChronicaSameState_step_c : check N3_SameLawSameChronicaSameState_step for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

N3_SameLawSameChronicaSameState_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.law = r2.law) and (r1.ob = r2.ob and r1.pa = r2.pa) and (r1.nxt.ob = r2.nxt.ob and r1.nxt.pa = r2.nxt.pa) and ((r1.om = r2.om))
} for 2 but 4 Run, 6 Omega, 6 Obs, 10 Act, 4 Law, 4 Loop, 2 Cert, 2 Region

assert N4_KNeverGrows_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt]) implies
    ((r.nxt.K in r.K))
}
N4_KNeverGrows_step_c : check N4_KNeverGrows_step for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region

N4_KNeverGrows_step_live : run {
  some r : Run | some r.nxt and whole[r] and whole[r.nxt]
} for 2 but 2 Run, 4 Omega, 4 Obs, 6 Act, 3 Law, 3 Loop, 2 Cert, 2 Region
