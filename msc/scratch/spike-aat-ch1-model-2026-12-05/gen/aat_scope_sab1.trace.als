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

pred det[] {   -- every kernel is a function: no chance after the first state and the law are drawn
  (all l : Law, x : Omega, a : Act | one l.T[x][a] and one l.h[x][a]) and (all l : Law, x : Omega | one l.h1[x])
}

pred sameHist[r1 : Run, r2 : Run, t : Tick] {   -- the same chronica at t
  r1.loop = r2.loop and (all k : t.prevs + t | r1.ob[k] = r2.ob[k] and r1.pa[k] = r2.pa[k])
}

pred In[r : Run, t : Tick] {   -- pointwise, at r's chronica at t: some possible continuation rules out a pair the chronica leaves possible
  some p : Probe | p.origin = t and sameHist[p.along, r, t] and (some u : t.nexts | no p.trk[u])
}

pred matched[c : Cert] {   -- related pairs stay related under every action and show the same possible observations (a bisimulation)
  all l, m : Law, x, y : Omega | l -> x -> m -> y in c.E implies (all a : Act | (all x2 : l.T[x][a] | some y2 : m.T[y][a] | l -> x2 -> m -> y2 in c.E and l.h[x2][a] = m.h[y2][a]) and (all y2 : m.T[y][a] | some x2 : l.T[x][a] | l -> x2 -> m -> y2 in c.E and l.h[x2][a] = m.h[y2][a]))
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
