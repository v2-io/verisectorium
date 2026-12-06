-- generated from scope.model.kdl by lower2_alloy.rb (whole runs); do not edit

module aat_scope_trace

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
      r.K[tn] = { l : Law, y : Omega | some x : Omega | l -> x in r.K[t] and y in l.T[x][r.ac[t]] and r.ob[tn] in l.h[y][r.ac[t]] }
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

assert KIsOfTheChronica {
  all r1, r2 : Run, t : Tick |
    ((r1.loop = r2.loop) and (all k : t.prevs + t | r1.ob[k] = r2.ob[k] and r1.pa[k] = r2.pa[k])) implies
    ((r1.K[t] = r2.K[t]))
}

assert NotBoth {
  (all r : Run, t : Tick | not (In[r, t] and Out[r, t]))
}

assert ResidualIsNeeded {
  (all r : Run, t : Tick | In[r, t] implies not lone r.K[t])
}


assert ChannelMustVary {
  (all r : Run, t : Tick | In[r, t] implies not lone Obs)
}

assert KnownAndReadIsOut {
  (all r : Run, t : Tick | (one r.loop.poss.Omega and reads[r.law]) implies not In[r, t])
}

assert CarriesNothingIsOut {
  (all r : Run, t : Tick | (all l, m : r.loop.poss.Omega, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a]) implies not In[r, t])
}

assert LeavingIsFinal {
  (det[] implies (all r : Run, t : Tick, u : t.nexts | Out[r, t] implies not In[r, u]))
}




assert ZeroCouplingHasNoContrast {
  (det[] implies (all r1, r2 : Run, t : Tick | zero[r1.law] implies not Contrast[r1, r2, t]))
}

assert ContrastNeedsTwoActions {
  (all r1, r2 : Run, t : Tick | Contrast[r1, r2, t] implies not lone Act)
}








assert UnreachableDoesNotCount {
  (all r : Run, t : Tick, g : Region | (det[] and r.K[t][Law] = r.om[t] and r.om[t] in g.R and (all l : r.K[t].Omega, x : g.R, a : Act | l.T[x][a] = r.law.T[x][a] and l.T[x][a] in g.R and l.h[x][a] = r.law.h[x][a])) implies not In[r, t])
}



assert TabularInMeansUnvisitedReachable {
  (all r : Run, t : Tick, g : Region | (det[] and tab[r.loop] and r.om[t] in g.R and (all x : g.R, a : Act | visited[r, t, x, a] and r.law.T[x][a] in g.R)) implies not In[r, t])
}

assert TabularInMeansUnvisitedReachable2 {
  (all r : Run, t : Tick, g : Region | (det[] and tab[r.loop] and r.om[t] in g.R and (all x : g.R, a : Act | visited[r, t, x, a] and r.law.T[x][a] in g.R)) implies not In[r, t])
}

assert TabularUnvisitedReachableMeansIn {
  (all r, r2 : Run, t : Tick, k : t + t.nexts | (det[] and tab[r.loop] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]]) implies not Out[r, t])
}

assert TabularUnvisitedReachableMeansInWithTwoStates {
  (all r, r2 : Run, t : Tick, k : t + t.nexts | (det[] and tab[r.loop] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]]) implies not Out[r, t])
}

assert TabularUnvisitedReachableMeansInWithTwoStates2 {
  (all r, r2 : Run, t : Tick, k : t + t.nexts | (det[] and tab[r.loop] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]]) implies not Out[r, t])
}



assert ReadStateFollowsTheChronica {
  all r1, r2 : Run, t : Tick |
    ((r1.law = r2.law and reads[r1.law]) and (all k : t.prevs + t | r1.ob[k] = r2.ob[k] and r1.pa[k] = r2.pa[k])) implies
    ((r1.om[t] = r2.om[t]))
}

assert KnownAndReadLeavesOnePair {
  all r : Run, t : Tick |
    ((r.loop.poss.Omega in r.law and reads[r.law])) implies
    ((r.K[t] = r.law -> r.om[t]))
}

assert SameStateSameFuture {
  all r1, r2 : Run, t : Tick, tn : t.next |
    (det[] and r1.law = r2.law and r1.om[t] = r2.om[t] and r1.ac[t] = r2.ac[t]) implies
    (r1.om[tn] = r2.om[tn] and r1.ob[tn] = r2.ob[tn])
}

assert ZeroCouplingIgnoresTheAction {
  all r1, r2 : Run, t : Tick, tn : t.next |
    (det[] and r1.law = r2.law and zero[r1.law] and r1.om[t] = r2.om[t]) implies
    (r1.om[tn] = r2.om[tn] and r1.ob[tn] = r2.ob[tn])
}

assert OutIsKept {
  all r : Run, t : Tick, tn : t.next |
    (det[] and (some c : Cert | matched[c] and r.K[t] -> r.K[t] in c.E)) implies
    (all c : Cert | (matched[c] and r.K[t] -> r.K[t] in c.E) implies r.K[tn] -> r.K[tn] in c.E)
}




assert ReasonWhenOnePairIsLeft {
  (matchedR[{ l : Law, x : Omega, m : Law, y : Omega | l = m and x = y }])
}

assert ReasonWhenOneObservation {
  (lone Obs implies matchedR[Law -> Omega -> Law -> Omega])
}

assert ReasonWhenChannelCarriesNothing {
  (all L : Loop | let laws = L.poss.Omega | (all l, m : laws, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a]) implies matchedR[laws -> Omega -> laws -> Omega])
}

assert ReasonWhenUnreachable {
  (det[] implies (all ls : set Law, m0 : ls, g : Region | (all l : ls, x : g.R, a : Act | l.T[x][a] = m0.T[x][a] and l.T[x][a] in g.R and l.h[x][a] = m0.h[x][a]) implies matchedR[{ l : ls, x : g.R, m : ls, y : g.R | x = y }]))
}

assert ReasonWhenUnreachableWithoutClosure {
  (det[] implies (all ls : set Law, m0 : ls, g : Region | (all l : ls, x : g.R, a : Act | l.T[x][a] = m0.T[x][a] and l.h[x][a] = m0.h[x][a]) implies matchedR[{ l : ls, x : g.R, m : ls, y : g.R | x = y }]))
}

-- GAP: probabilities: a law here says what is possible, not how likely. Learning that only reweights (Dirichlet rows, a Kalman filter) is in the segment's scope and is invisible here

-- GAP: the adaptive scope is defined averaged over histories and for a loop with a given agent; this model has the pointwise predicate at one run's chronica, and leaves the agent's own conduct before t free

-- GAP: P(o | do(a)): scope-agency states the contrast on distributions; here it is a contrast on what happens in one world from one state, which under det is the same thing and otherwise is not

-- GAP: the first observation has no prior action (see the loop model)

-- GAP: what a Law atom is: one kernel, of which the model records only the support. Two kernels with one support are two atoms the model cannot tell apart, so with chance Out can hold of a loop the segment calls in (the independent reader ran such an instance)

-- GAP: Out is exact only when every kernel is a function; with chance, a matched relation is sufficient for 'nothing can be ruled out' and not necessary

-- ===== de-novo-2 probes (not generated) =====
-- a "tabular" loop WITHOUT the product closure of tab: shared reading channel, every (law, first state) pair possible,
-- and every row individually uncertain (two possible laws differ at every (state, action)), but rows may be correlated.
pred sharedReads[L : Loop] { let laws = L.poss.Omega | L.poss = laws -> L.poss[Law] and (all l, m : laws | l.h = m.h and l.h1 = m.h1) and (all l : laws | reads[l]) }
pred everyRowOpen[L : Loop] { let laws = L.poss.Omega | all x : Omega, a : Act | some disj l, m : laws | l.T[x][a] != m.T[x][a] }

-- Q1: item (c)'s sentence, other direction, with two states and every row open but rows correlated: an unvisited pair is reached and taken, yet Out.
Q1_CorrelatedRows_TwoStates : run { det[] and (some r, r2 : Run, t : Tick, k : t + t.nexts | sharedReads[r.loop] and everyRowOpen[r.loop] and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]] and Out[r, t]) } for 3 but exactly 2 Omega, exactly 1 Act, 2 Law, 1 Loop, 2 Run, 0 Probe, 1 Cert, 0 Region
-- Q1b: the same with one row known by design (a point mass on that row), the other open
Q1b_OneRowKnown_TwoStates : run { det[] and (some r, r2 : Run, t : Tick, k : t + t.nexts | sharedReads[r.loop] and not lone r.loop.poss.Omega and sameHist[r2, r, t] and not visited[r2, k, r2.om[k], r2.ac[k]] and Out[r, t] and not lone r.K[t]) } for 3 but exactly 2 Omega, exactly 1 Act, 2 Law, 1 Loop, 2 Run, 0 Probe, 1 Cert, 0 Region

-- Q2: the invariant notes/45 uses for (c) and never states as a claim: with a shared channel that reads the state and functions for
-- kernels, the state is known and every law left possible agrees with the true law on every visited pair. No product closure needed.
Q2_VisitedRowsFixed : check { all r : Run, t : Tick | (det[] and sharedReads[r.loop]) implies (r.K[t][Law] = r.om[t] and (all l : r.K[t].Omega, x : Omega, a : Act | visited[r, t, x, a] implies l.T[x][a] = r.law.T[x][a])) } for 3 but 4 Tick, 0 Probe, 0 Cert, 0 Region
Q2_live : run { det[] and (some r : Run | sharedReads[r.loop] and not lone r.loop.poss.Omega and not lone Omega and not lone Act) } for 3 but 4 Tick, 0 Probe, 0 Cert, 0 Region

-- Q4: is every Out without det really limited to "nothing can be ruled out"? one law (known), chance, two pairs left, Out: the model says Out;
-- whether the segment says out depends on weights the model does not have. (An instance to look at, not a claim.)
Q4_KnownLaw_Chance_TwoPairs_Out : run { some r : Run, t : Tick | one r.loop.poss.Omega and not lone r.K[t] and Out[r, t] and (some u : t.nexts | some u.next) } for 3 but 4 Tick, 1 Law, 1 Loop, 1 Run, 0 Probe, 1 Cert, 0 Region
