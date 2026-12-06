-- generated from loop-mut.model.kdl by lower2_alloy.rb (whole runs); do not edit

module aat_loop_mut_trace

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

assert M1_TransitionNoiseForgotten {
  all r1, r2 : Run, t : Tick |
    ((r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1) and (all k : t.prevs + t | r1.eps[k] = r2.eps[k])) implies
    ((r1.om[t] = r2.om[t]))
}
M1_TransitionNoiseForgotten_whole : check M1_TransitionNoiseForgotten for 4

assert M2_DifferentPastDifferentAct {
  all r1, r2 : Run, t : Tick, tn : t.next |
    (r1.ch[t] != r2.ch[t]) implies
    (r1.ac[tn] != r2.ac[tn])
}
M2_DifferentPastDifferentAct_whole : check M2_DifferentPastDifferentAct for 4

assert M3_DidIsThisAction {
  all r : Run, t : Tick |
    ((r.ch[t].did = r.ac[t]))
}
M3_DidIsThisAction_whole : check M3_DidIsThisAction for 4

assert M4_StateAlwaysMoves {
  all r : Run, t : Tick, tn : t.next |
    (r.om[tn] != r.om[t])
}
M4_StateAlwaysMoves_whole : check M4_StateAlwaysMoves for 4

assert M5_LatestObservationDecides {
  all r1, r2 : Run, t : Tick |
    ((r1.pol = r2.pol)) implies
    ((r1.ob[t] = r2.ob[t] implies r1.ac[t] = r2.ac[t]))
}
M5_LatestObservationDecides_whole : check M5_LatestObservationDecides for 4

assert M6_SameStateSameChronica {
  all r1, r2 : Run, t : Tick |
    ((r1.law = r2.law)) implies
    ((r1.om[t] = r2.om[t] implies r1.ch[t] = r2.ch[t]))
}
M6_SameStateSameChronica_whole : check M6_SameStateSameChronica for 4
