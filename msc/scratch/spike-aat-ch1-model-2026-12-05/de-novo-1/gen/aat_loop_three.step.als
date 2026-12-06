-- generated from loop-three.model.kdl by lower2_alloy.rb (one step at a time); do not edit

-- Every declaration here is weakened to one that only forbids (one -> lone, some -> set), there is

-- no ordered step type, and a thing that unfolds is a chain of its moments joined by `nxt`.

-- Fewer rules means more instances, so no counterexample here means none in the whole-run module.

module aat_loop_three_step

sig Omega {}   -- a state of the environment (def-agent-environment)

sig Obs {}   -- an observation: a member of the observation space (def-observation-function)

sig Act {}   -- an action: a member of the action space (def-action-transition)

sig Noise {}   -- one draw of chance; fresh at every step by being a separate input at every step

sig Law {   -- the environment's law: a transition part and an observation part, as functions of chance
  T : Omega -> Act -> Noise -> Omega,
  h : Omega -> Act -> Noise -> Obs,
  h1 : Omega -> Noise -> Obs
}

fact Counts_Law {
  all x_ : Law, k0 : Omega, k1 : Act, k2 : Noise | lone x_.T[k0][k1][k2]
  all x_ : Law, k0 : Omega, k1 : Act, k2 : Noise | lone x_.h[k0][k1][k2]
  all x_ : Law, k0 : Omega, k1 : Noise | lone x_.h1[k0][k1]
}

sig Chron {   -- a chronica: (o1) or an earlier chronica extended by one action and the observation after it
  prev : lone Chron,
  did : lone Act,
  saw : lone Obs
}

one sig Hist {   -- how chronicae are built: a chronica is a value, the same whenever its content is the same
  root : Obs -> Chron,
  ext : Chron -> Act -> Obs -> Chron
}

fact Counts_Hist {
  all x_ : Hist, k0 : Obs | lone x_.root[k0]
  all x_ : Hist, k0 : Chron, k1 : Act, k2 : Obs | lone x_.ext[k0][k1][k2]
}

sig Policy {   -- how the agent chooses: a function of the chronica so far and of nothing else
  act : Chron -> Act
}

fact Counts_Policy {
  all x_ : Policy, k0 : Chron | lone x_.act[k0]
}

sig Run {   -- one run of the loop
  law : lone Law,
  pol : lone Policy,
  om1 : lone Omega,
  om : lone Omega,
  ob : lone Obs,
  ac : lone Act,
  ch : lone Chron,
  eps : lone Noise,
  w : lone Noise,
  nxt : lone Run
}

sig Start_Run in Run {}   -- the moments at which a run begins

pred whole[x_ : Run] {   -- every field declared exactly-one has its value: assumed only of the moments a claim names
  one x_.law and one x_.pol and one x_.om1 and one x_.om and one x_.ob and one x_.ac and one x_.ch and one x_.eps and one x_.w
}

fact Rules_Chron {
  all c : Chron {
    c not in c.^prev
  }
}

fact Rules_Hist {
  all H : Hist {
    all o : Obs, c : Chron | H.root[o] = c implies (no c.prev and no c.did and c.saw = o)
    all p, c : Chron, x : Act, o : Obs | H.ext[p][x][o] = c implies (c.prev = p and c.did = x and c.saw = o)
  }
}

fact Step_Run {
  all r : Run, r_n : r.nxt {
    r_n.law = r.law
    r_n.pol = r.pol
    r_n.om1 = r.om1
    r_n.om = r.law.T[r.om][r.ac][r_n.w]
    r_n.ob = r.law.h[r_n.om][r.ac][r_n.eps]
    r_n.ch = Hist.ext[r.ch][r.ac][r_n.ob]
    r_n.ac = r.pol.act[r_n.ch]
  }
  no r : Run | r in r.^nxt
  no nxt.Start_Run
}

fact Start_Run_rules {
  all r : Start_Run {
    r.om = r.om1
    r.ob = r.law.h1[r.om][r.eps]
    r.ch = Hist.root[r.ob]
    r.ac = r.pol.act[r.ch]
  }
}

assert ChronicaExtends_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt]) implies
    ((r.nxt.ch.prev = r.ch and r.nxt.ch.did = r.ac and r.nxt.ch.saw = r.nxt.ob))
}
ChronicaExtends_step_c : check ChronicaExtends_step for 2 but 2 Run, 4 Omega, 3 Obs, 3 Act, 5 Noise, 2 Law, 3 Chron, 2 Policy

ChronicaExtends_step_live : run {
  some r : Run | some r.nxt and whole[r] and whole[r.nxt]
} for 2 but 2 Run, 4 Omega, 3 Obs, 3 Act, 5 Noise, 2 Law, 3 Chron, 2 Policy

assert ChronicaAlternates_start {
  all r : Start_Run |
    (whole[r]) implies
    ((r.ch.saw = r.ob and (some r.ch.prev iff some r.ch.did)))
}
ChronicaAlternates_start_c : check ChronicaAlternates_start for 2 but 1 Run, 3 Omega, 2 Obs, 2 Act, 3 Noise, 2 Law, 2 Chron, 2 Policy

assert ChronicaAlternates_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt] and ((r.ch.saw = r.ob and (some r.ch.prev iff some r.ch.did)))) implies
    ((r.nxt.ch.saw = r.nxt.ob and (some r.nxt.ch.prev iff some r.nxt.ch.did)))
}
ChronicaAlternates_step_c : check ChronicaAlternates_step for 2 but 2 Run, 4 Omega, 3 Obs, 3 Act, 5 Noise, 2 Law, 3 Chron, 2 Policy

ChronicaAlternates_step_live : run {
  some r : Run | some r.nxt and whole[r] and whole[r.nxt] and ((r.ch.saw = r.ob and (some r.ch.prev iff some r.ch.did)))
} for 2 but 2 Run, 4 Omega, 3 Obs, 3 Act, 5 Noise, 2 Law, 3 Chron, 2 Policy

assert NoAnticipation_start {
  all r1, r2 : Start_Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and whole[r1] and whole[r2] and (r1.pol = r2.pol)) implies
    ((r1.ch = r2.ch implies r1.ac = r2.ac))
}
NoAnticipation_start_c : check NoAnticipation_start for 2 but 2 Run, 5 Omega, 3 Obs, 3 Act, 5 Noise, 3 Law, 3 Chron, 3 Policy

assert NoAnticipation_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.pol = r2.pol) and ((r1.ch = r2.ch implies r1.ac = r2.ac))) implies
    ((r1.nxt.ch = r2.nxt.ch implies r1.nxt.ac = r2.nxt.ac))
}
NoAnticipation_step_c : check NoAnticipation_step for 2 but 4 Run, 7 Omega, 5 Obs, 5 Act, 9 Noise, 3 Law, 5 Chron, 3 Policy

NoAnticipation_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.pol = r2.pol) and ((r1.ch = r2.ch implies r1.ac = r2.ac))
} for 2 but 4 Run, 7 Omega, 5 Obs, 5 Act, 9 Noise, 3 Law, 5 Chron, 3 Policy

assert ForkIsPermanent_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.ch != r2.ch)) implies
    ((r1.nxt.ch != r2.nxt.ch))
}
ForkIsPermanent_step_c : check ForkIsPermanent_step for 2 but 4 Run, 7 Omega, 5 Obs, 5 Act, 9 Noise, 3 Law, 5 Chron, 3 Policy

ForkIsPermanent_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.ch != r2.ch)
} for 2 but 4 Run, 7 Omega, 5 Obs, 5 Act, 9 Noise, 3 Law, 5 Chron, 3 Policy

assert CausalOrder_start {
  all r1, r2 : Start_Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and whole[r1] and whole[r2] and (r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1) and (r1.eps = r2.eps and r1.w = r2.w)) implies
    ((r1.om = r2.om and r1.ob = r2.ob and r1.ch = r2.ch and r1.ac = r2.ac))
}
CausalOrder_start_c : check CausalOrder_start for 2 but 2 Run, 5 Omega, 3 Obs, 3 Act, 5 Noise, 3 Law, 3 Chron, 3 Policy

assert CausalOrder_step {
  all r1, r2 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1) and (r1.eps = r2.eps and r1.w = r2.w) and (r1.nxt.eps = r2.nxt.eps and r1.nxt.w = r2.nxt.w) and ((r1.om = r2.om and r1.ob = r2.ob and r1.ch = r2.ch and r1.ac = r2.ac))) implies
    ((r1.nxt.om = r2.nxt.om and r1.nxt.ob = r2.nxt.ob and r1.nxt.ch = r2.nxt.ch and r1.nxt.ac = r2.nxt.ac))
}
CausalOrder_step_c : check CausalOrder_step for 2 but 4 Run, 7 Omega, 5 Obs, 5 Act, 9 Noise, 3 Law, 5 Chron, 3 Policy

CausalOrder_step_live : run {
  some disj r1, r2 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and (r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1) and (r1.eps = r2.eps and r1.w = r2.w) and (r1.nxt.eps = r2.nxt.eps and r1.nxt.w = r2.nxt.w) and ((r1.om = r2.om and r1.ob = r2.ob and r1.ch = r2.ch and r1.ac = r2.ac))
} for 2 but 4 Run, 7 Omega, 5 Obs, 5 Act, 9 Noise, 3 Law, 5 Chron, 3 Policy

assert ThreeRunsAgree_start {
  all r1, r2, r3 : Start_Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and (r1 = r3 or (r1 not in r3.*nxt and r3 not in r1.*nxt)) and (r2 = r3 or (r2 not in r3.*nxt and r3 not in r2.*nxt)) and whole[r1] and whole[r2] and whole[r3] and (r1.pol = r2.pol and r2.pol = r3.pol)) implies
    (((r1.ch = r2.ch and r2.ch = r3.ch) implies (r1.ac = r3.ac)))
}
ThreeRunsAgree_start_c : check ThreeRunsAgree_start for 2 but 3 Run, 7 Omega, 4 Obs, 4 Act, 7 Noise, 4 Law, 4 Chron, 4 Policy

assert ThreeRunsAgree_step {
  all r1, r2, r3 : Run |
    ((r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and (r1 = r3 or (r1 not in r3.*nxt and r3 not in r1.*nxt)) and (r2 = r3 or (r2 not in r3.*nxt and r3 not in r2.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and some r3.nxt and whole[r3] and whole[r3.nxt] and (r1.pol = r2.pol and r2.pol = r3.pol) and (((r1.ch = r2.ch and r2.ch = r3.ch) implies (r1.ac = r3.ac)))) implies
    (((r1.nxt.ch = r2.nxt.ch and r2.nxt.ch = r3.nxt.ch) implies (r1.nxt.ac = r3.nxt.ac)))
}
ThreeRunsAgree_step_c : check ThreeRunsAgree_step for 2 but 6 Run, 10 Omega, 7 Obs, 7 Act, 13 Noise, 4 Law, 7 Chron, 4 Policy

ThreeRunsAgree_step_live : run {
  some disj r1, r2, r3 : Run | (r1 = r2 or (r1 not in r2.*nxt and r2 not in r1.*nxt)) and (r1 = r3 or (r1 not in r3.*nxt and r3 not in r1.*nxt)) and (r2 = r3 or (r2 not in r3.*nxt and r3 not in r2.*nxt)) and some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt] and some r3.nxt and whole[r3] and whole[r3.nxt] and (r1.pol = r2.pol and r2.pol = r3.pol) and (((r1.ch = r2.ch and r2.ch = r3.ch) implies (r1.ac = r3.ac)))
} for 2 but 6 Run, 10 Omega, 7 Obs, 7 Act, 13 Noise, 4 Law, 7 Chron, 4 Policy
