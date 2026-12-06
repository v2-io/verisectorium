-- generated from loop-adv2.model.kdl by lower2_alloy.rb (whole runs); do not edit

module aat_loop_adv2_trace

open util/ordering[Tick]

sig Tick {}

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
  all x_ : Law, k0 : Omega, k1 : Act, k2 : Noise | one x_.T[k0][k1][k2]
  all x_ : Law, k0 : Omega, k1 : Act, k2 : Noise | one x_.h[k0][k1][k2]
  all x_ : Law, k0 : Omega, k1 : Noise | one x_.h1[k0][k1]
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
  law : one Law,
  pol : one Policy,
  om1 : one Omega,
  om : Tick -> Omega,
  ob : Tick -> Obs,
  ac : Tick -> Act,
  ch : Tick -> Chron,
  eps : Tick -> Noise,
  w : Tick -> Noise
}

fact Counts_Run {
  all x_ : Run, k0 : Tick | one x_.om[k0]
  all x_ : Run, k0 : Tick | one x_.ob[k0]
  all x_ : Run, k0 : Tick | one x_.ac[k0]
  all x_ : Run, k0 : Tick | one x_.ch[k0]
  all x_ : Run, k0 : Tick | one x_.eps[k0]
  all x_ : Run, k0 : Tick | one x_.w[k0]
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

fact Rules_Run {
  all r : Run {
    r.om[first] = r.om1
    r.ob[first] = r.law.h1[r.om[first]][r.eps[first]]
    r.ch[first] = Hist.root[r.ob[first]]
    r.ac[first] = r.pol.act[r.ch[first]]
    all t : Tick, tn : t.next {
      r.om[tn] = r.law.T[r.om[t]][r.ac[t]][r.w[tn]]
      r.ob[tn] = r.law.h[r.om[tn]][r.ac[t]][r.eps[tn]]
      r.ch[tn] = Hist.ext[r.ch[t]][r.ac[t]][r.ob[tn]]
      r.ac[tn] = r.pol.act[r.ch[tn]]
    }
  }
}

assert ChronicaExtends {
  all r : Run, t : Tick, tn : t.next |
    (r.ch[tn].prev = r.ch[t] and r.ch[tn].did = r.ac[t] and r.ch[tn].saw = r.ob[tn])
}
ChronicaExtends_whole : check ChronicaExtends for 3 but 9 Chron

assert ChronicaGrows {
  (all r : Run, t : Tick, u : t.nexts | r.ch[t] in r.ch[u].^prev)
}
ChronicaGrows_whole : check ChronicaGrows for 3 but 9 Chron

assert ChronicaAlternates {
  all r : Run, t : Tick |
    ((r.ch[t].saw = r.ob[t] and (some r.ch[t].prev iff some r.ch[t].did)))
}
ChronicaAlternates_whole : check ChronicaAlternates for 3 but 9 Chron

assert NoAnticipation {
  all r1, r2 : Run, t : Tick |
    ((r1.pol = r2.pol)) implies
    ((r1.ch[t] = r2.ch[t] implies r1.ac[t] = r2.ac[t]))
}
NoAnticipation_whole : check NoAnticipation for 3 but 9 Chron

assert ForkIsPermanent {
  all r1, r2 : Run, t : Tick, tn : t.next |
    (r1.ch[t] != r2.ch[t]) implies
    (r1.ch[tn] != r2.ch[tn])
}
ForkIsPermanent_whole : check ForkIsPermanent for 3 but 9 Chron

assert ForkNeverPrefix {
  (all r1, r2 : Run, t : Tick, u, v : t + t.nexts | r1.ch[t] != r2.ch[t] implies r1.ch[u] not in r2.ch[v].*prev)
}
ForkNeverPrefix_whole : check ForkNeverPrefix for 3 but 9 Chron

AForkExists : run {
  (some disj r1, r2 : Run, t : Tick, u : t.nexts | r1.ch[t] = r2.ch[t] and r1.ch[u] != r2.ch[u])
} for 3 but 9 Chron

assert CausalOrder {
  all r1, r2 : Run, t : Tick |
    ((r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1) and (all k : t.prevs + t | r1.eps[k] = r2.eps[k] and r1.w[k] = r2.w[k])) implies
    ((r1.om[t] = r2.om[t] and r1.ob[t] = r2.ob[t] and r1.ch[t] = r2.ch[t] and r1.ac[t] = r2.ac[t]))
}
CausalOrder_whole : check CausalOrder for 3 but 9 Chron

LaterChanceChangesOnlyLater : run {
  (some disj r1, r2 : Run, t : Tick, u : t.next | r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1 and r1.ch[t] = r2.ch[t] and r1.om[t] = r2.om[t] and r1.ob[u] != r2.ob[u])
} for 3 but 9 Chron

assert FewStates {
  all r : Run, t : Tick, tn : t.next |
    ((some r.law.T[r.om[t]][r.ac[t]][r.w[t]] and some r.law.T[r.om[t]][r.ac[t]][r.eps[t]]) implies not disj[r.om[t], r.om[tn], r.om1, r.law.T[r.om[t]][r.ac[t]][r.w[t]], r.law.T[r.om[t]][r.ac[t]][r.eps[t]]])
}
FewStates_whole : check FewStates for 3

-- GAP: the first observation has no prior action: def-observation-function writes o_t = h(state_t, a_{t-1}, noise_t) and def-chronica starts at o_1, so a_0 does not exist. Modeled as a separate first-observation map h1

-- GAP: independent randomness in the policy (scope-adaptive-system allows it) is left out: a policy here is a function of the chronica alone

-- GAP: the agent's internal state (the second of the three channels) is not modeled; chapter 2 gives it as a compression of the chronica

-- GAP: non-forkability: a chronica here is a value, so two runs with the same events have the SAME chronica. ForkIsPermanent says two different event sequences stay different; it does not give a copied agent a token of its own, which is what ASF's open item influx-non-forkability-tier says is derived nowhere

-- GAP: boundary integrity (the environment cannot write the agent's state): def-agent-environment's Working Notes carry it as a candidate second commitment; here it holds silently, because nothing but the policy and the chronica feeds an action
