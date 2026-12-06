-- generated from scope-sab1.model.kdl by lower2_alloy.rb (whole runs); do not edit

module aat_scope_sab1_trace

open util/ordering[Tick]

sig Tick {}

sig Omega {}   -- a state of the environment

sig Obs {}   -- an observation

sig Act {}   -- an action

sig Law {   -- the environment's law, as what it leaves possible
  T : Omega -> Act -> Omega,
  h : Omega -> Act -> Obs,
  h1 : Omega -> Obs
}

fact Counts_Law {
  all x_ : Law, k0 : Omega, k1 : Act | some x_.T[k0][k1]
  all x_ : Law, k0 : Omega, k1 : Act | some x_.h[k0][k1]
  all x_ : Law, k0 : Omega | some x_.h1[k0]
}

sig Loop {   -- a declared world: the (law, first state) pairs the agent's design leaves possible
  poss : Law -> Omega
}

sig Run {   -- one run of a loop, with what its history leaves possible
  loop : one Loop,
  law : one Law,
  om : Tick -> Omega,
  ob : Tick -> Obs,
  ac : Tick -> Act,
  pa : Tick -> Act,
  K : Tick -> Law -> Omega
}

fact Counts_Run {
  all x_ : Run, k0 : Tick | one x_.om[k0]
  all x_ : Run, k0 : Tick | one x_.ob[k0]
  all x_ : Run, k0 : Tick | one x_.ac[k0]
  all x_ : Run, k0 : Tick | lone x_.pa[k0]
}

sig Probe {   -- a witness that something can still be learned: one possible pair, followed along one run from one step, until the run's observations rule it out
  along : one Run,
  origin : one Tick,
  pt : Law -> Omega,
  trk : Tick -> Law -> Omega
}

sig Cert {   -- a witness that nothing can be learned: a relation on (law, state) pairs
  E : Law -> Omega -> Law -> Omega
}

sig Region {   -- a witness that nothing new can be reached: a set of states
  R : set Omega
}

fact Rules_Run {
  all r : Run {
    r.law -> r.om[first] in r.loop.poss
    r.ob[first] in r.law.h1[r.om[first]]
    no r.pa[first]
    r.K[first] = { l : Law, x : Omega | l -> x in r.loop.poss and r.ob[first] in l.h1[x] }
    all t : Tick, tn : t.next {
      r.pa[tn] = r.ac[t]
      r.om[tn] in r.law.T[r.om[t]][r.ac[t]]
      r.ob[tn] in r.law.h[r.om[tn]][r.ac[t]]
      r.K[tn] = { l : Law, y : Omega | some x : Omega | l -> x in r.K[t] and y in l.T[x][r.ac[t]] and r.ob[tn] in l.h[x][r.ac[t]] }
    }
  }
}

fact Rules_Probe {
  all p : Probe {
    let s = p.origin { one p.pt and p.pt in p.along.K[s] and p.trk[s] = p.pt and (all t : s.prevs | no p.trk[t]) and (all t : s + s.nexts, u : t.next | p.trk[u] = { l : Law, y : Omega | some x : Omega | l -> x in p.trk[t] and y in l.T[x][p.along.ac[t]] and p.along.ob[u] in l.h[y][p.along.ac[t]] }) }
  }
}

pred det[] {   -- every kernel is a function (each already has at least one value): no chance after the first state and the law are drawn
  (all l : Law, x : Omega, a : Act | lone l.T[x][a] and lone l.h[x][a]) and (all l : Law, x : Omega | lone l.h1[x])
}

pred sameHist[r1 : Run, r2 : Run, t : Tick] {   -- the same chronica at t
  r1.loop = r2.loop and (all k : t.prevs + t | r1.ob[k] = r2.ob[k] and r1.pa[k] = r2.pa[k])
}

pred In[r : Run, t : Tick] {   -- pointwise, at r's chronica at t: some possible continuation rules out a pair the chronica leaves possible
  some p : Probe | p.origin = t and sameHist[p.along, r, t] and (some u : t.nexts | no p.trk[u])
}

pred matchedR[E : Law -> Omega -> Law -> Omega] {   -- related pairs stay related under every action and show the same possible observations (a bisimulation)
  all l, m : Law, x, y : Omega | l -> x -> m -> y in E implies (all a : Act | (all x2 : l.T[x][a] | some y2 : m.T[y][a] | l -> x2 -> m -> y2 in E and l.h[x2][a] = m.h[y2][a]) and (all y2 : m.T[y][a] | some x2 : l.T[x][a] | l -> x2 -> m -> y2 in E and l.h[x2][a] = m.h[y2][a]))
}

pred matched[c : Cert] {
  matchedR[c.E]
}

pred Out[r : Run, t : Tick] {   -- every two pairs the chronica leaves possible are matched: no continuation can tell them apart. Exact when det; sufficient otherwise
  some c : Cert | matched[c] and r.K[t] -> r.K[t] in c.E
}

pred reads[l : Law] {   -- the channel reads the state: no observation is possible from two states
  all disj x, y : Omega | no l.h1[x] & l.h1[y] and (all a : Act | no l.h[x][a] & l.h[y][a])
}

pred zero[l : Law] {   -- post-causal-structure's zero coupling: neither the next state nor the observation depends on the action
  all x : Omega, a, b : Act | l.T[x][a] = l.T[x][b] and l.h[x][a] = l.h[x][b]
}

pred Contrast[r1 : Run, r2 : Run, t : Tick] {   -- one world, one history, two actions, the same conduct afterwards, and a different observation at some later step. Under det this is an interventional contrast
  sameHist[r1, r2, t] and r1.law = r2.law and r1.om[t] = r2.om[t] and r1.ac[t] != r2.ac[t] and (all k : t.nexts | r1.ac[k] = r2.ac[k]) and (some k : t.nexts | r1.ob[k] != r2.ob[k])
}

pred noContrast[l : Law] {   -- under det: whatever is done, the two results are matched and look the same
  some c : Cert | matched[c] and (all x : Omega, a, b : Act | l -> l.T[x][a] -> l -> l.T[x][b] in c.E and l.h[l.T[x][a]][a] = l.h[l.T[x][b]][b])
}

pred visited[r : Run, k : Tick, x : Omega, a : Act] {   -- before step k the run has taken action a in state x
  some j : k.prevs | r.om[j] = x and r.ac[j] = a
}

pred tab[L : Loop] {   -- scope-adaptive-system (c), the second case: the channel reads the state and is given; every successor map is possible (any one row of a possible law can be changed to any state)
  let laws = L.poss.Omega | L.poss = laws -> L.poss[Law] and (all l, m : laws | l.h = m.h and l.h1 = m.h1) and (all l : laws | reads[l]) and (all l : laws, x, y : Omega, a : Act | some m : laws | m.T = l.T - (x -> a -> Omega) + (x -> a -> y))
}

assert KSound {
  all r : Run, t : Tick |
    ((r.law -> r.om[t] in r.K[t]))
}
KSound_whole : check KSound for 4

assert KIsOfTheChronica {
  all r1, r2 : Run, t : Tick |
    ((r1.loop = r2.loop) and (all k : t.prevs + t | r1.ob[k] = r2.ob[k] and r1.pa[k] = r2.pa[k])) implies
    ((r1.K[t] = r2.K[t]))
}
KIsOfTheChronica_whole : check KIsOfTheChronica for 4

assert NotBoth {
  (all r : Run, t : Tick | not (In[r, t] and Out[r, t]))
}
NotBoth_whole : check NotBoth for 3 but 1 Cert, 1 Probe, 0 Region

assert ResidualIsNeeded {
  (all r : Run, t : Tick | In[r, t] implies not lone r.K[t])
}
ResidualIsNeeded_whole : check ResidualIsNeeded for 3 but 1 Probe, 0 Region

ResidualIsNotEnough : run {
  (det[] and (some r : Run, t : Tick | not lone r.K[t] and Out[r, t]))
} for 3 but 1 Cert, 0 Probe, 0 Region

assert ChannelMustVary {
  (all r : Run, t : Tick | In[r, t] implies not lone Obs)
}
ChannelMustVary_whole : check ChannelMustVary for 3 but 1 Probe, 0 Region

assert KnownAndReadIsOut {
  (all r : Run, t : Tick | (one r.loop.poss.Omega and reads[r.law]) implies not In[r, t])
}
KnownAndReadIsOut_whole : check KnownAndReadIsOut for 3 but 1 Probe, 0 Region

assert CarriesNothingIsOut {
  (all r : Run, t : Tick | (all l, m : r.loop.poss.Omega, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a]) implies not In[r, t])
}
CarriesNothingIsOut_whole : check CarriesNothingIsOut for 3 but 1 Probe, 0 Region

assert LeavingIsFinal {
  (det[] implies (all r : Run, t : Tick, u : t.nexts | Out[r, t] implies not In[r, u]))
}
LeavingIsFinal_whole : check LeavingIsFinal for 3 but 1 Cert, 1 Probe, 0 Region

RenewalReenters : run {
  (some r : Run, t : Tick, u : t.nexts | Out[r, t] and one r.K[t] and In[r, u])
} for 4 but 3 Tick, 1 Cert, 1 Probe, 1 Loop, 1 Law, 2 Run

OutOnOneRunInOnAnother : run {
  (det[] and (some r1, r2 : Run, t : Tick | r1.loop = r2.loop and In[r1, t] and Out[r2, t]))
} for 3 but 1 Cert, 1 Probe, 0 Region

InWhileOwnConductShowsNothing : run {
  (det[] and (some r : Run | (all t : Tick - last | In[r, t]) and (all t : Tick | r.K[t] = r.K[first].Omega -> r.om[t]) and not lone r.K[first]))
} for 3 but 2 Probe, 0 Cert, 0 Region

assert ZeroCouplingHasNoContrast {
  (det[] implies (all r1, r2 : Run, t : Tick | zero[r1.law] implies not Contrast[r1, r2, t]))
}
ZeroCouplingHasNoContrast_whole : check ZeroCouplingHasNoContrast for 3 but 0 Cert, 0 Probe, 0 Region

assert ContrastNeedsTwoActions {
  (all r1, r2 : Run, t : Tick | Contrast[r1, r2, t] implies not lone Act)
}
ContrastNeedsTwoActions_whole : check ContrastNeedsTwoActions for 3 but 0 Cert, 0 Probe, 0 Region

NoContrastButNotZero : run {
  (det[] and (some l : Law | noContrast[l] and not zero[l] and (some x : Omega, a, b : Act | l.T[x][a] != l.T[x][b])))
} for 3 but 1 Cert, 0 Probe, 0 Run, 0 Loop, 1 Law, 0 Region

ContrastThroughPerceptionAlone : run {
  (det[] and (some r1, r2 : Run, t : Tick | Contrast[r1, r2, t] and (all x : Omega, a, b : Act | r1.law.T[x][a] = r1.law.T[x][b])))
} for 3 but 0 Cert, 0 Probe, 0 Region

ContrastWithoutAdaptiveScope : run {
  (det[] and (some r1, r2 : Run, t : Tick | Contrast[r1, r2, t] and Out[r1, first] and one r1.loop.poss))
} for 3 but 1 Cert, 0 Probe, 0 Region

SomethingIsIn : run {
  (det[] and (some r : Run, t : Tick | In[r, t]))
} for 3 but 1 Probe, 0 Cert, 0 Region

AKnownReadLoopRuns : run {
  (not lone Omega and (some r : Run | one r.loop.poss.Omega and reads[r.law]))
} for 3 but 0 Probe, 0 Cert, 0 Region

ASilentChannelWithUncertainty : run {
  (det[] and (some r : Run | (all l, m : r.loop.poss.Omega, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a]) and (some disj l, m : r.K[first].Omega | l.T != m.T)))
} for 3 but 0 Probe, 0 Cert, 0 Region

AZeroCoupledRunWithChoice : run {
  (det[] and not lone Act and not lone Obs and (some r : Run | zero[r.law] and (some t, u : Tick | r.ob[t] != r.ob[u])))
} for 3 but 0 Probe, 0 Cert, 0 Region

assert UnreachableDoesNotCount {
  (all r : Run, t : Tick, g : Region | (det[] and r.K[t][Law] = r.om[t] and r.om[t] in g.R and (all l : r.K[t].Omega, x : g.R, a : Act | l.T[x][a] = r.law.T[x][a] and l.T[x][a] in g.R and l.h[x][a] = r.law.h[x][a])) implies not In[r, t])
}
UnreachableDoesNotCount_whole : check UnreachableDoesNotCount for 3 but 1 Probe, 0 Cert, 1 Region

UnreachableUncertaintyExists : run {
  (some r : Run, t : Tick, g : Region | det[] and (some l : r.K[t].Omega | l.T != r.law.T) and r.K[t][Law] = r.om[t] and r.om[t] in g.R and (all l : r.K[t].Omega, x : g.R, a : Act | l.T[x][a] = r.law.T[x][a] and l.T[x][a] in g.R and l.h[x][a] = r.law.h[x][a]))
} for 3 but 0 Probe, 0 Cert, 1 Region

ATabularLoop : run {
  (det[] and (some r : Run | tab[r.loop]))
} for 3 but exactly 2 Omega, exactly 1 Act, exactly 4 Law, 1 Loop, 2 Run, 0 Probe, 0 Cert, 0 Region

assert TabularInMeansUnvisitedReachable {
  (all r : Run, t : Tick, g : Region | (det[] and tab[r.loop] and r.om[t] in g.R and (all x : g.R, a : Act | visited[r, t, x, a] and r.law.T[x][a] in g.R)) implies not In[r, t])
}
TabularInMeansUnvisitedReachable_whole : check TabularInMeansUnvisitedReachable for 3 but 4 Tick, exactly 2 Omega, exactly 1 Act, exactly 4 Law, 1 Loop, 2 Run, 1 Probe, 0 Cert, 1 Region

assert TabularInMeansUnvisitedReachable2 {
  (all r : Run, t : Tick, g : Region | (det[] and tab[r.loop] and r.om[t] in g.R and (all x : g.R, a : Act | visited[r, t, x, a] and r.law.T[x][a] in g.R)) implies not In[r, t])
}
TabularInMeansUnvisitedReachable2_whole : check TabularInMeansUnvisitedReachable2 for 3 but 4 Tick, exactly 2 Omega, exactly 2 Act, exactly 16 Law, 1 Loop, 2 Run, 1 Probe, 0 Cert, 1 Region

assert TabularUnvisitedReachableMeansIn {
  (all r, r2 : Run, t : Tick, k : t + t.nexts | (det[] and tab[r.loop] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]]) implies not Out[r, t])
}
TabularUnvisitedReachableMeansIn_whole : check TabularUnvisitedReachableMeansIn for 3 but 2 Omega, exactly 1 Act, 4 Law, 1 Loop, 2 Run, 0 Probe, 1 Cert, 0 Region

assert TabularUnvisitedReachableMeansInWithTwoStates {
  (all r, r2 : Run, t : Tick, k : t + t.nexts | (det[] and tab[r.loop] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]]) implies not Out[r, t])
}
TabularUnvisitedReachableMeansInWithTwoStates_whole : check TabularUnvisitedReachableMeansInWithTwoStates for 3 but exactly 2 Omega, exactly 1 Act, exactly 4 Law, 1 Loop, 2 Run, 0 Probe, 1 Cert, 0 Region

assert TabularUnvisitedReachableMeansInWithTwoStates2 {
  (all r, r2 : Run, t : Tick, k : t + t.nexts | (det[] and tab[r.loop] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]]) implies not Out[r, t])
}
TabularUnvisitedReachableMeansInWithTwoStates2_whole : check TabularUnvisitedReachableMeansInWithTwoStates2 for 3 but exactly 2 Omega, exactly 2 Act, exactly 16 Law, 1 Loop, 2 Run, 0 Probe, 1 Cert, 0 Region

assert VisitedRowsAreFixed {
  (all r : Run, t : Tick | (det[] and (all l, m : r.loop.poss.Omega | l.h = m.h and l.h1 = m.h1 and reads[l])) implies (r.K[t][Law] = r.om[t] and (all l : r.K[t].Omega, x : Omega, a : Act | visited[r, t, x, a] implies l.T[x][a] = r.law.T[x][a])))
}
VisitedRowsAreFixed_whole : check VisitedRowsAreFixed for 3 but 4 Tick, 1 Loop, 2 Run, 0 Probe, 0 Cert, 0 Region

CorrelatedRowsBreakTheTabularSentence : run {
  (det[] and (some r, r2 : Run, t : Tick, k : t + t.nexts | (all l, m : r.loop.poss.Omega | l.h = m.h and l.h1 = m.h1 and reads[l]) and (all x : Omega, a : Act | not lone r.loop.poss.Omega.T[x][a]) and r.loop.poss = r.loop.poss.Omega -> r.loop.poss[Law] and not lone r.K[first] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]] and Out[r, t]))
} for 3 but exactly 2 Omega, exactly 1 Act, 2 Law, 1 Loop, 2 Run, 0 Probe, 1 Cert, 0 Region

HousingTwin : run {
  (some disj L1, L2 : Loop, disj th0, th1, tau : Law, disj s, k0, k1 : Omega, disj blank, sh0, sh1 : Obs, disj ra, rb, qa, qb : Run | L1.poss = (th0 + th1) -> s and L2.poss = tau -> s and (all l : th0 + th1, a : Act | l.T[s][a] = s) and (all l : th0 + th1 | l.h1[s] = blank) and (all a : Act | th0.h[s][a] = sh0 and th1.h[s][a] = sh1 and tau.T[s][a] = k0 + k1 and tau.T[k0][a] = k0 and tau.T[k1][a] = k1 and tau.h[k0][a] = sh0 and tau.h[k1][a] = sh1 and tau.h[s][a] = blank) and tau.h1[s] = blank and tau.h1[k0] = sh0 and tau.h1[k1] = sh1 and ra.loop = L1 and rb.loop = L1 and ra.law = th0 and rb.law = th1 and qa.loop = L2 and qb.loop = L2 and (all t : Tick | ra.ob[t] = qa.ob[t] and rb.ob[t] = qb.ob[t]) and qa.ob[last] = sh0 and qb.ob[last] = sh1 and In[ra, first] and In[rb, first] and reads[tau] and (all t : Tick | Out[qa, t] and Out[qb, t]))
} for 3 but exactly 1 Act, 2 Loop, 4 Run, 1 Probe, 1 Cert, 0 Region

ATabularLoopWithTwoActions : run {
  (det[] and (some r : Run | tab[r.loop]))
} for 3 but exactly 2 Omega, exactly 2 Act, exactly 16 Law, 1 Loop, 2 Run, 0 Probe, 0 Cert, 0 Region

assert ReadStateFollowsTheChronica {
  all r1, r2 : Run, t : Tick |
    ((r1.law = r2.law and reads[r1.law]) and (all k : t.prevs + t | r1.ob[k] = r2.ob[k] and r1.pa[k] = r2.pa[k])) implies
    ((r1.om[t] = r2.om[t]))
}
ReadStateFollowsTheChronica_whole : check ReadStateFollowsTheChronica for 4

assert KnownAndReadLeavesOnePair {
  all r : Run, t : Tick |
    ((r.loop.poss.Omega in r.law and reads[r.law])) implies
    ((r.K[t] = r.law -> r.om[t]))
}
KnownAndReadLeavesOnePair_whole : check KnownAndReadLeavesOnePair for 4

assert SameStateSameFuture {
  all r1, r2 : Run, t : Tick, tn : t.next |
    (det[] and r1.law = r2.law and r1.om[t] = r2.om[t] and r1.ac[t] = r2.ac[t]) implies
    (r1.om[tn] = r2.om[tn] and r1.ob[tn] = r2.ob[tn])
}
SameStateSameFuture_whole : check SameStateSameFuture for 4

assert ZeroCouplingIgnoresTheAction {
  all r1, r2 : Run, t : Tick, tn : t.next |
    (det[] and r1.law = r2.law and zero[r1.law] and r1.om[t] = r2.om[t]) implies
    (r1.om[tn] = r2.om[tn] and r1.ob[tn] = r2.ob[tn])
}
ZeroCouplingIgnoresTheAction_whole : check ZeroCouplingIgnoresTheAction for 4

assert OutIsKept {
  all r : Run, t : Tick, tn : t.next |
    (det[] and (some c : Cert | matched[c] and r.K[t] -> r.K[t] in c.E)) implies
    (all c : Cert | (matched[c] and r.K[t] -> r.K[t] in c.E) implies r.K[tn] -> r.K[tn] in c.E)
}
OutIsKept_whole : check OutIsKept for 3 but 1 Cert, 0 Probe, 0 Region

OutIsNotKeptUnderChance : run {
  (some r : Run, t : Tick, u : t.next, c : Cert | matched[c] and r.K[t] -> r.K[t] in c.E and r.K[u] -> r.K[u] not in c.E)
} for 3 but 1 Cert, 0 Probe, 0 Region

TabularHypothesisBeforeTheEnd : run {
  (some r : Run, t : Tick - last, g : Region | det[] and tab[r.loop] and r.om[t] in g.R and (all x : g.R, a : Act | visited[r, t, x, a] and r.law.T[x][a] in g.R))
} for 3 but 4 Tick, exactly 2 Omega, exactly 1 Act, exactly 4 Law, 1 Loop, 2 Run, 0 Probe, 0 Cert, 1 Region

TabularHypothesisBeforeTheEnd2 : run {
  (some r : Run, t : Tick - last, g : Region | det[] and tab[r.loop] and r.om[t] in g.R and (all x : g.R, a : Act | visited[r, t, x, a] and r.law.T[x][a] in g.R))
} for 3 but 4 Tick, exactly 2 Omega, exactly 2 Act, exactly 16 Law, 1 Loop, 2 Run, 0 Probe, 0 Cert, 1 Region

assert ReasonWhenOnePairIsLeft {
  (matchedR[{ l : Law, x : Omega, m : Law, y : Omega | l = m and x = y }])
}
ReasonWhenOnePairIsLeft_whole : check ReasonWhenOnePairIsLeft for 4 but 1 Tick, 0 Loop, 0 Run, 0 Probe, 0 Cert, 0 Region

assert ReasonWhenOneObservation {
  (lone Obs implies matchedR[Law -> Omega -> Law -> Omega])
}
ReasonWhenOneObservation_whole : check ReasonWhenOneObservation for 4 but 1 Tick, 0 Loop, 0 Run, 0 Probe, 0 Cert, 0 Region

assert ReasonWhenChannelCarriesNothing {
  (all L : Loop | let laws = L.poss.Omega | (all l, m : laws, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a]) implies matchedR[laws -> Omega -> laws -> Omega])
}
ReasonWhenChannelCarriesNothing_whole : check ReasonWhenChannelCarriesNothing for 4 but 1 Tick, 1 Loop, 0 Run, 0 Probe, 0 Cert, 0 Region

assert ReasonWhenUnreachable {
  (det[] implies (all ls : set Law, m0 : ls, g : Region | (all l : ls, x : g.R, a : Act | l.T[x][a] = m0.T[x][a] and l.T[x][a] in g.R and l.h[x][a] = m0.h[x][a]) implies matchedR[{ l : ls, x : g.R, m : ls, y : g.R | x = y }]))
}
ReasonWhenUnreachable_whole : check ReasonWhenUnreachable for 4 but 1 Tick, 0 Loop, 0 Run, 0 Probe, 0 Cert, 1 Region

assert ReasonWhenUnreachableWithoutClosure {
  (det[] implies (all ls : set Law, m0 : ls, g : Region | (all l : ls, x : g.R, a : Act | l.T[x][a] = m0.T[x][a] and l.h[x][a] = m0.h[x][a]) implies matchedR[{ l : ls, x : g.R, m : ls, y : g.R | x = y }]))
}
ReasonWhenUnreachableWithoutClosure_whole : check ReasonWhenUnreachableWithoutClosure for 4 but 1 Tick, 0 Loop, 0 Run, 0 Probe, 0 Cert, 1 Region

-- GAP: probabilities: a law here says what is possible, not how likely. Learning that only reweights (Dirichlet rows, a Kalman filter) is in the segment's scope and is invisible here

-- GAP: the adaptive scope is defined averaged over histories and for a loop with a given agent; this model has the pointwise predicate at one run's chronica, and leaves the agent's own conduct before t free

-- GAP: P(o | do(a)): scope-agency states the contrast on distributions; here it is a contrast on what happens in one world from one state, which under det is the same thing and otherwise is not

-- GAP: the first observation has no prior action (see the loop model)

-- GAP: two Law atoms can have equal fields. Under functions for kernels that is one law twice, and it counts as more than one pair left; an example that means real uncertainty has to say what differs (the second independent reader found three that did not)

-- GAP: condition 4 of scope-agency has no state quantifier and no time index (ASF item influx-agency-condition-4-two-readings). This model answers twice, differently, and silently until the second reader said so: Contrast is at one run's state and history at one step; noContrast is over every state of a law

-- GAP: every step has exactly one action chosen, so a world with no actions has no runs: the model takes a passive observer to have one action, where scope-agency says fewer than two

-- GAP: this model does not build on the loop model: no policy, no chronica as a value, no draw of chance. Nothing states that a run of that model projects to a run of this one

-- GAP: what a Law atom is: one kernel, of which the model records only the support. Two kernels with one support are two atoms the model cannot tell apart, so with chance Out can hold of a loop the segment calls in (the independent reader ran such an instance)

-- GAP: Out is exact only when every kernel is a function; with chance, a matched relation is sufficient for 'nothing can be ruled out' and not necessary
