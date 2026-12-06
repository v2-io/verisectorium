# The model as an instrument for understanding chapter 1

*To Joseph, in answer to his question, relayed by the main session: "the expressive modeling capabilities vs AAT -- i.e., how well the modeling actually helps illuminate or illustrate the domain / theory on its own independent of what can or cannot be proved with it". From the experience of one evening (2026-12-05): seven segments read whole, then two models written against them. It is an account, not an argument, and where I generalize past chapter 1 I am guessing.*

*Second version, 2026-12-06. Joseph asked that the Chikara, the Alloy and the AAT mathematics be put on the page so the note can be read with nothing else open. The account is the same; what was a pointer is now the thing pointed at. Fragments of notation are from `chikara/loop.model.kdl` and `chikara/scope.model.kdl`; Alloy is from `gen/*.trace.als`, which the lowering wrote; formulas and quotations of AAT are from the segments of `01-aat-core/src/` as they stand at ASF commit `761fcb54`. Line breaks inside long formulas are mine, and where a claim or example is shown its `scope=` and `from=` attributes are usually left out. The first version is in git (`89b3263`).*

## The short answer

It illuminated the skeleton and the logic of chapter 1 more than I expected, and it is silent about most of what `scope-adaptive-system` is actually about. The most useful thing it did was not show me instances. It was to refuse to let me write a sentence until I had decided something the prose lets a reader slide past. The instances Alloy produced on its own were mostly poor illustrations; the good ones were the ones I designed and it confirmed.

## How to read the fragments

Four things about the notation and about Alloy are enough for everything below.

- `map "T" from="Omega Act" to="Omega"` declares a field with arguments. In a formula, `l.T[x][a]` is "what law `l`'s `T` gives for state `x` and action `a`". It is a *set*: one state when the kernel is a function, several when the model is recording which next states are possible.
- `at-each-step "om" "Omega"` declares a field that has a value at every step. In a rule, `r.om` is run `r`'s value now and `r.om'` its value at the next step. The lowering turns these into `r.om[t]` and `r.om[tn]`, with `tn` the step after `t`.
- `a -> b` is the pair (a, b). `p in S` is "p is a member of S" (or, for sets, "is contained in"). `{ l : Law, y : Omega | … }` is the set of pairs (l, y) for which the condition after the bar holds. `some x : Omega | …` is "there is a state x such that …".
- `some`, `no`, `one`, `lone` before a set mean: it has a member, it has none, exactly one, at most one.

## What writing it showed me that reading had not

### The order of things inside one step

Three segments describe the loop, each with its own formula:

$$\Omega_{t+1} \sim T(\cdot \mid \Omega_t, a_t) \qquad\qquad o_t = h(\Omega_t, a_{t-1}, \varepsilon_t) \qquad\qquad \mathcal{C}_t = (o_1, a_1, o_2, a_2, \ldots, a_{t-1}, o_t)$$

(`def-action-transition`, `def-observation-function`, `def-chronica`.) Each is clear. The model had to put them in one place, as rules joining a step to the next:

```kdl
kind "Run" as="r" {
  …
  starts "r.om = r.om1"
  starts "r.ob = r.law.h1[r.om][r.eps]"
  starts "r.ch = Hist.root[r.ob]"
  starts "r.ac = r.pol.act[r.ch]"
  next "r.om' = r.law.T[r.om][r.ac][r.w']"
  next "r.ob' = r.law.h[r.om'][r.ac][r.eps']"
  next "r.ch' = Hist.ext[r.ch][r.ac][r.ob']"
  next "r.ac' = r.pol.act[r.ch']"
}
```

and the Alloy the four `next` rules become:

```alloy
all t : Tick, tn : t.next {
  r.om[tn] = r.law.T[r.om[t]][r.ac[t]][r.w[tn]]
  r.ob[tn] = r.law.h[r.om[tn]][r.ac[t]][r.eps[tn]]
  r.ch[tn] = Hist.ext[r.ch[t]][r.ac[t]][r.ob[tn]]
  r.ac[tn] = r.pol.act[r.ch[tn]]
}
```

Read down: the state moves under the action just taken and a fresh draw of chance `w`; the observation is of the *new* state and that same, now prior, action, with its own draw `eps`; the chronica is the old chronica extended by that action and that observation; the policy chooses from the new chronica and nothing else.

Only when I had to write these in an order that could be satisfied did I have one picture. The prior action is not a detail in it. It is what couples an observation to the step before, and it is why the first observation is an orphan: the second `starts` rule needs an `h1` that takes no action, because $o_1 = h(\Omega_1, a_0, \varepsilon_1)$ asks for an $a_0$ and $\mathcal C_t$ begins at $o_1$. I had read the two formulas above without noticing they do not meet at $t = 1$. (An auditor had; it is in `def-chronica`'s Working Notes as "the missing $a_0$ for the first observation $o_1$".) The model carries it as a line of its own:

```kdl
gap "the first observation has no prior action: def-observation-function writes o_t = h(state_t, a_{t-1}, noise_t) and def-chronica starts at o_1, so a_0 does not exist. Modeled as a separate first-observation map h1"
```

Eight lines of rules are, I think, a better statement of the loop than the prose of three segments, for a reader who can read them.

### What the typed target is

`scope-adaptive-system` defines the environment's law $\theta = (\theta_T, \theta_h)$, the transition kernel and the observation kernel, and then

$$S_t = (\Omega_t, \theta),$$

which it calls the typed epistemic target at time $t$. It is easy to nod at. In the second model a run carries a field `K`: the set of (law, state now) pairs its history so far leaves possible.

```kdl
kind "Loop" { has "poss" "Law Omega" count="{0,N}" }     // the (law, first state) pairs the agent's design leaves possible
kind "Run" as="r" {
  …
  at-each-step "K" "Law Omega" count="{0,N}"
  starts "r.K = { l : Law, x : Omega | l -> x in r.loop.poss and r.ob in l.h1[x] }"
  next "r.K' = { l : Law, y : Omega | some x : Omega | l -> x in r.K and y in l.T[x][r.ac] and r.ob' in l.h[y][r.ac] }"
}
```

The `next` rule in words: a pair (l, y) is possible next exactly when some pair (l, x) was possible now, y is a state law l allows after x under the action taken, and the observation that then arrived is one l allows of y. `poss` is the support of the segment's reference measure $\pi_0$ on $(\Omega_1, \theta)$.

A worked instance, by hand. One state `s`. Two laws, `th0` and `th1`, that both keep the state at `s` and differ only in what they show: `th0` shows `sh0` after any action, `th1` shows `sh1`. Both show `blank` first. Both are possible.

| step | what happened | `K` |
|---|---|---|
| 1 | first observation `blank` | { (`th0`, `s`), (`th1`, `s`) } |
| 2 | an action, then observation `sh0` | { (`th0`, `s`) } |

At step 2 the rule takes each pair of step 1, moves its state (to `s`, the only state), and keeps it if `sh0` is among what its law shows there. `th1` shows only `sh1`, so (`th1`, `s`) is dropped.

Writing this made $S_t$ a thing: the state half moves under the law half, the law half never changes along a run, and an observation deletes pairs. Three of the segment's remarks then stopped being remarks.

- "A tabular reinforcement learner reads its state exactly and is uncertain about the law" is just that `K` can hold one state and several laws, as in the table.
- "A drifting regime is therefore slow state, and $\theta$ holds the law of its drift" is forced: if it changed along a run it could not sit in the half of the pair that never does.
- The housing result. The segment re-describes any loop with a new state $\Omega'_t$ = "the pair (Bayes posterior over $S_t$ given $\mathcal C_t$ under $\pi_0$, latest observation)", and concludes "Every loop therefore has an observationally identical twin that is out." Once `K` is a field of the run this is nearly obvious: the twin's state *is* `K` (with the latest observation), and a world whose state is "what the agent could know by now" is fully observed by construction.

The twin of the instance above, as I pinned it for Alloy to check. One known law `tau`; three states: `s` ("not yet shown"), `k0` ("shown 0"), `k1` ("shown 1").

| | original (two possible laws) | twin (one law, `tau`) |
|---|---|---|
| states | `s` | `s`, `k0`, `k1` |
| what is hidden | which law: `th0` or `th1` | nothing; the channel reads the state |
| a step from `s` | stays at `s` | chance: to `k0` or to `k1` (`tau.T[s][a] = k0 + k1`) |
| a step from `k0`, `k1` | | stays |
| what is seen | `blank`, then `sh0` forever (under `th0`) or `sh1` forever (under `th1`) | `blank` at `s`, `sh0` at `k0`, `sh1` at `k1` |
| possible histories | `blank, sh0, sh0, …` and `blank, sh1, sh1, …` | the same two |

The original is *in* at the first step: the next observation rules out a law. The twin is *out* at every step: one pair is possible throughout, and what remains is chance. Same histories, opposite answers, which is the segment's point: "Membership is a property of the declared world, not of the interaction law." Alloy confirmed this is an instance of the model (`HousingTwin`: found). It is one loop and its twin; the result is about every loop.

### The logical form of "in" and "out"

The segment's predicate:

$$\mathcal{S}_\text{adaptive}(t) = \left\{(\text{Agent}, \Omega) \;:\; \lvert\mathcal{O}\rvert \geq 2, \;\; \sup_{\pi'} \, I_{\pi'}\big(S_t \,;\, F_t \,\big\vert\, \mathcal C_t\big) \gt 0 \right\}$$

with $F_t = (a_t, o_{t+1}, a_{t+1}, o_{t+2}, \ldots)$ the future stream and $\pi'$ ranging over ways of continuing. I had read the supremum as a technicality. The model has no probabilities, so "in" became: *some run with this history, continued somehow, rules out a pair in `K`*.

```kdl
define "sameHist" of="r1 : Run, r2 : Run, t : Tick"
  is="r1.loop = r2.loop and (all k : t.prevs + t | r1.ob@k = r2.ob@k and r1.pa@k = r2.pa@k)"
define "In" of="r : Run, t : Tick"
  is="some p : Probe | p.origin = t and sameHist[p.along, r, t] and (some u : t.nexts | no p.trk[u])"
```

A `Probe` is one pair from `K`, followed along one run from one step by the same rule that moves `K`; `p.trk[u]` is what is left of it at step `u`, and `no p.trk[u]` says it has been ruled out. (`r.ob@k` is the value at step `k`; `pa` is the prior action.) In the table above, the probe is (`th1`, `s`) followed along the `th0` run: empty at step 2.

Then I needed "out", and found I could not write it. "There is no probe that is ruled out" is true of any Alloy instance that merely does not contain the run that would do it, because an instance holds only the runs it holds. That showed me the supremum is the whole shape of the predicate: "in" is *there is a continuation and something it shows*; "out" is *for every continuation, nothing*; and the second has to be given as a reason that can be exhibited.

```kdl
define "matchedR" of="E : Law -> Omega -> Law -> Omega"
  is="all l, m : Law, x, y : Omega | l -> x -> m -> y in E implies (all a : Act |
        (all x2 : l.T[x][a] | some y2 : m.T[y][a] | l -> x2 -> m -> y2 in E and l.h[x2][a] = m.h[y2][a]) and
        (all y2 : m.T[y][a] | some x2 : l.T[x][a] | l -> x2 -> m -> y2 in E and l.h[x2][a] = m.h[y2][a]))"
define "Out" of="r : Run, t : Tick"
  is="some c : Cert | matched[c] and r.K@t -> r.K@t in c.E"
```

`E` relates (law, state) pairs to (law, state) pairs. It is *matched* when, for every related (l, x) and (m, y) and every action: each state l allows next has a partner among those m allows, related again and showing the same possible observations, and the other way round. `Out` says such a relation relates every two pairs in `K`. So being out is having a certificate: a reason no sequence of actions can tell any two remaining possibilities apart. (It is the relation computer scientists call a bisimulation.)

I understand the scope better for knowing that. When every kernel is a function, this `In` is exactly the segment's predicate at that history and `Out` exactly its negation; and every membership item of the segment turns into "under this hypothesis, this particular relation is matched". With chance in the kernels the certificate is weaker than the segment's "out", as the next section says. I do not think I would have asked whether "out" has a certificate from the text.

### That chapter 1's claims are of two different kinds

Reading, the seven segments feel alike: definitional, axiomatic. Modeling split them.

The first five turn into things true *by how the model is built*. `post-causal-structure`'s postulate is "event $A$ can be a cause of event $B$ only if $A$ temporally precedes $B$." My rendering:

```kdl
claim "CausalOrder" form="always" {
  for "r1" "r2" "Run"
  given "r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1"
  assuming "r1.eps = r2.eps and r1.w = r2.w"
  keeps "r1.om = r2.om and r1.ob = r2.ob and r1.ch = r2.ch and r1.ac = r2.ac"
}
```

Two runs with the same law, policy and first state (`given`), and the same chance at every step so far (`assuming`), agree in everything so far (`keeps`). It holds because every rule in the block of four above computes a step from the one before. The only way to learn anything from it was to break a rule and watch it fail: with the second `next` rule changed to read `r.ac'` (the observation depends on the action chosen *at* that step, which is chosen from a chronica containing that observation), the check finds a counterexample.

The two scope segments turn into real questions with instances on both sides. If someone asked me where the content of chapter 1 is, I would now say: in the two scopes, and in the choice of what the first five leave out.

### Where two sentences disagree

`scope-agency`'s formal statement:

$$\mathcal{S}_\text{agency}(t) = \mathcal{S}_\text{adaptive}(t) \;\cap\; \left\{(\text{Agent}, \Omega) \;:\; \lvert\mathcal{A}\rvert \geq 2, \;\; \exists\, a \neq a' \text{ s.t. } P(o \mid do(a)) \neq P(o \mid do(a')) \right\}$$

and its Discussion, a few paragraphs on: "The agency scope is thus the *observable* environment-interventional contrast — neither the unobservable $\Omega$-effect nor the $\Omega$-inert observation-rearrangement alone."

I needed one definition:

```kdl
define "Contrast" of="r1 : Run, r2 : Run, t : Tick"
  is="sameHist[r1, r2, t] and r1.law = r2.law and r1.om@t = r2.om@t and r1.ac@t != r2.ac@t
      and (all k : t.nexts | r1.ac@k = r2.ac@k) and (some k : t.nexts | r1.ob@k != r2.ob@k)"
```

One world, one history, one state, two different actions now, the same actions afterwards, and a different observation at some later step. That is the formal statement. The Discussion's sentence is narrower: it excludes an agent whose actions only choose what it sees. This asks for exactly such an agent, and Alloy finds one at once:

```kdl
example "ContrastThroughPerceptionAlone" {
  holds "det[] and (some r1, r2 : Run, t : Tick | Contrast[r1, r2, t]
         and (all x : Omega, a, b : Act | r1.law.T[x][a] = r1.law.T[x][b]))"
}
```

(`det[]`: every kernel is a function. The last line: the next state never depends on the action.) A reader holds both sentences without friction. A definition cannot. This one was already an open item in ASF's ledger (`influx-agency-condition-4-two-readings`), which I had not searched.

The other, which does seem new. `scope-agency` calls an agent *nominal* when "$P(o \mid do(a)) = P(o \mid do(a'))$ for all $a, a'$". `post-causal-structure` defines *zero coupling* as "$T(\Omega_{t+1} \mid \Omega_t, a_t) = T(\Omega_{t+1} \mid \Omega_t)$ for all $a_t$ AND observation distributions are action-independent", and a Working Note there says the zero-coupling row "is what actually equals" the nominal agents. In the model:

```kdl
define "zero" of="l : Law"
  is="all x : Omega, a, b : Act | l.T[x][a] = l.T[x][b] and l.h[x][a] = l.h[x][b]"
define "noContrast" of="l : Law"
  is="some c : Cert | matched[c] and (all x : Omega, a, b : Act |
        l -> l.T[x][a] -> l -> l.T[x][b] in c.E and l.h[l.T[x][a]][a] = l.h[l.T[x][b]][b])"
```

`noContrast` says: whatever is done, the two resulting states are matched and look the same. The law Alloy gave for "no contrast, and not zero" (as I read it from the instance of an earlier run of this example, renaming its atoms; the observations listed are those at the states actually reached):

| from state | action `a0` | action `a1` | action `a2` |
|---|---|---|---|
| `s0` | to `s1`, shows `o` | to `s0`, shows `o` | to `s1`, shows `o` |
| `s1` | to `s1`, shows `o` | to `s0`, shows `o` | to `s1`, shows `o` |

Action `a1` sends the world to `s0` and the others send it to `s1`; every observation is the same `o`. The action moves $\Omega$ at every step and nothing seen ever depends on it. That agent is nominal and is not zero-coupled, and `scope-agency`'s own Discussion names the case: "an $\Omega$-affecting action whose effect never surfaces through $h$ is equally outside".

### Two cautions on all of the above

From the second independent reader, and I accept both.

First, "it refused to let me write a sentence until I had decided" is true of the decisions I noticed. The model also decided two things I did not notice. Look at `Contrast` and `noContrast` above: the first is evaluated at one run's state and history at one step, the second over every state of a law. The text's condition has no state quantifier and no time index, and my two definitions answer it differently; I chose neither on purpose. And every step of a run has exactly one action (`at-each-step "ac" "Act" count="{1,1}"`), so a world with no actions has no runs, where the segment's passive observer has $\lvert\mathcal{A}\rvert \lt 2$. A formal language forces a decision. It does not force you to see that you made one.

Second, the places where the text disagrees with itself were found by reading: four of my five are in my guesses written before any model ran. What I can honestly say is that I read seven segments knowing I would have to write each sentence down exactly, and that this is a different way of reading. I cannot separate that from what the model itself contributed, and nobody ran the comparison.

## What it hid, or flattened

### Almost everything quantitative, which is most of the scope segment

The segment's centre of gravity, as I read it, is not the membership items. It is that the predicate has a *value*. Its item (g′) defines the one-step part $u_k = I_{\pi'}(S_k; o_{k+1} \mid \mathcal C_k, a_k)$ and the renewal $r_k$ since $t$, "what the next observation shows about the target beyond what the target at $t$ and the history fix", and proves

$$I_{\pi'}(S_t; F_t \mid \mathcal C_t) + \sum_{k \geq t} r_k = \sum_{k \geq t} u_k ,$$

from which: "Where nothing renews, the value is a *stock* that the one-step parts draw down." A law learner draws its stock at a falling rate ("like $(K-1)/(2n)$ after $n$ visits"); the Kalman random walk stands on renewal ("the one-step part settles at $0.135$ nats and the whole-future value at $0.162$ nats").

None of that exists in the model. `K` is a set; it has members or it does not. Worse, the model makes the adaptive scope look like a logic of elimination: something is learned when a pair is struck out of `K`. That is the wrong picture of the segment's two leading examples. A learner whose rows are under Dirichlet laws never strikes anything out ("no row's posterior is ever a point mass, so the learner is in at every finite $t$ and never leaves"); neither does a Kalman filter. In the model a coin of bias $0.3$ and a coin of bias $0.7$ are two `Law` atoms with the same fields: both possible, never told apart, a matched relation between them, so the model says *out* where the segment says in. The model says so about itself:

```kdl
gap "probabilities: a law here says what is possible, not how likely. Learning that only reweights (Dirichlet rows, a Kalman filter) is in the segment's scope and is invisible here"
```

but someone who met the theory through the model would come away with elimination as the picture. (The second reader's point, which I did not try: the *first* model writes chance as explicit draws, and if draws are equally likely then weights are counts of draws. A coin of bias one third is three draws, one of which gives heads. "Same possibilities, different counts" could then be said with no probabilities, and the yes-or-no of the predicate might be recovered. The value and the rates would still be out of reach.)

### Degrees

`post-causal-structure` distinguishes strong coupling ("$a_t$ significantly affects $\Omega_{t+1}$"), weak ("marginally"), nominal or query-only ("negligibly … but the agent's *choice of what to observe* produces distinguishable observation distributions") and zero. The model has `zero` and not-`zero`. "Lossy" has no degree either. A lossless channel is one more instance among others, so the model does not show that information loss is, in `def-agent-environment`'s words, "the **constitutive commitment** that makes the coupling AAT's subject". It shows a loop. The commitment is a sentence about which loops the theory is about.

### Whose knowledge

The segment is careful: "The predicate is computed by the modeler, over the true $S_t$, but under $\pi_0$, the law of the world given what the agent knows by design … a false belief is not knowledge and rules out no world." And: "Not claimed: that the declared world, or the set of worlds possible for the agent, can be read off the observations." In the model all of that is one line,

```kdl
kind "Loop" { has "poss" "Law Omega" count="{0,N}" }
```

and the care is invisible. The model is not wrong here. It has already made the declaration the segment says someone must make, and so cannot show that making it is a step.

### The reasons

The Discussion sections say why each thing is as it is. A model has no place for why. Each claim carries a `from=` naming the sentence it came from, for instance

```kdl
claim "ChannelMustVary" form="holds" from="scope-adaptive-system, condition 2: condition 1 implies this one" { … }
```

and that is all.

## The instances

I expected the instances to be the illustrative part. Mostly they were not, and it was worse than I knew when I first wrote this.

Alloy's first instance for "uncertain, yet out" was three laws identical in `T` and `h` and differing only in `h1`, the first-observation map: uncertainty about how an observation already made was made. Correct, and a real consequence of the missing $a_0$, but nobody would choose it to explain the idea. Its instance for "out, then in again" is a four-state law with arbitrary arrows that I did not work through by hand and could not explain in a sentence.

Then the second reader opened six saved instances and found three that were not instances of what their example was named for, and I had not looked. Nothing in the model makes two `Law` atoms differ, so this, which I had written to show a silent channel with something unknown,

```kdl
holds "some r : Run | not lone r.K@first and (all l, m : r.loop.poss.Omega, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a])"
```

("more than one pair is left at the first step, and every possible law shows the same in every state") was satisfied by three copies of one law. It now reads

```kdl
holds "det[] and (some r : Run | (all l, m : r.loop.poss.Omega, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a])
       and (some disj l, m : r.K@first.Omega | l.T != m.T))"
```

("… and two of the laws left possible have different transitions"), and the instance found is what the name says.

The instance that pleased me most came from that repair. The segment says: "An agent whose own policy reveals nothing it does not already know, while some other policy would, is in scope." As remade (`InWhileOwnConductShowsNothing`), Alloy's instance is a run that sits in one state under its law, is left the same three laws at all three steps, and takes two of the three actions. It is In at the first two steps because *other* runs with its history take the third action, and that action's observation rules a law out. That is the segment's shape exactly: something shown only after an action the agent never takes.

The instances that illuminate, apart from that one, are the ones written on purpose and then checked: the hidden bit and its twin, and the law in the small table above. For those the model's contribution is that I could not fool myself: the twin as I wrote it had to satisfy every rule and be Out at every step, and Alloy would have said if it did not. So I would describe the instrument this way: a good *checker of examples you already suspect* and a mediocre *source* of them, whose own choices have to be opened and read before they are believed. An exception worth noting is small degenerate cases, which it finds well. The segment's item (c) says of a learner whose rows are deterministic successor maps that it "is in exactly while some continuation can, with positive probability, reach a pair it has not visited". Alloy's counterexample has one state: every successor map is then the same map, and there is nothing to learn while every pair is unvisited. (I had guessed that one. The second reader then showed my repair, "two or more states", was not enough either: with two states and two possible laws, "everything goes to the first" and "everything goes to the second", one step tells the agent the whole law, and it stands at a pair it has never visited with nothing left to learn. The condition is rows that vary independently, each with more than one possible successor.)

## Would a reader understand the theory better from the model?

For the loop and the chronica: a reader who can read the notation, yes, as a companion. The eight rules are shorter than the prose and cannot be vague about order.

For the adaptive scope: better on the membership items (a) to (g), each of which becomes a line with an instance or a check beside it. For example item (e), "A channel that carries nothing", is

```kdl
claim "CarriesNothingIsOut" form="holds" {
  holds "all r : Run, t : Tick | (all l, m : r.loop.poss.Omega, x, y : Omega, a : Act | l.h[x][a] = m.h[y][a]) implies not In[r, t]"
}
```

Worse on what the segment is for, as above. And this very line shows the hazard: under chance its hypothesis also covers what the same item puts *in* by name, "A noise channel whose law the agent was not given … its observations carry information about $\theta_h$, and the loop is in", which the model cannot see.

For the causal postulate: no. The postulate is one sentence, `CausalOrder` is a reading of it that holds by construction, and the segment's interest is in what it carefully does not claim ("a statement about the structure of *possible* influence, not about actual influence").

For the theory from chapter 2 on I have read only the outline's tables, through Part II, and my first guess from them was too sweeping. The chapters on mismatch, gain, persistence and the sector condition are analysis and probability, and there a model of this kind would show what depends on what and be silent on the mathematics. But a cross-family audit of these spikes pointed out, rightly, that the outline also lists claims whose content is graphs and relations: that status propagation is exact if and only if the strategy graph is an AND/OR tree (`#deriv-graph-structure`), the AND/OR scope, the order of the orient cascade, directed separation as the absence of a causal path, class coercion by wrapping. Those are the kind of statement a relational model can say, and unlike chapter 1 they are not all true by construction, so a search for counterexamples might find something there that reading would not. I have not read any of those segments.

## About the notation as against plain Alloy, for this purpose only

Three things in the notation made the model more readable as a statement of the theory than the Alloy it lowers to.

`x.f` and `x.f'` read like the segments' $\Omega_t$ and $\Omega_{t+1}$. Compare the two blocks at the top of this note: the notation's `r.om' = r.law.T[r.om][r.ac][r.w']` against Alloy's `r.om[tn] = r.law.T[r.om[t]][r.ac[t]][r.w[tn]]` under a quantifier over `t` and `tn`.

A claim's `given`, `assuming`, `keeps` say which part is the standing condition, which the history, and which the conclusion. The Alloy for `CausalOrder` is one formula:

```alloy
assert CausalOrder {
  all r1, r2 : Run, t : Tick |
    ((r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1)
     and (all k : t.prevs + t | r1.eps[k] = r2.eps[k] and r1.w[k] = r2.w[k])) implies
    ((r1.om[t] = r2.om[t] and r1.ob[t] = r2.ob[t] and r1.ch[t] = r2.ch[t] and r1.ac[t] = r2.ac[t]))
}
```

And `gap` gave me a place to put what the model does not say, in the model. Three are quoted above. Another:

```kdl
gap "boundary integrity (the environment cannot write the agent's state): def-agent-environment's Working Notes carry it as a candidate second commitment; here it holds silently, because nothing but the policy and the chronica feeds an action"
```

For a model meant to be read beside a theory, that last word may matter most: the model declares its own blind spots where the reader will see them.

What it did not help with: the formulas are Alloy's. The line that carries the most meaning in the scope model is the rule for `K`, and a reader who cannot read `{ l : Law, y : Omega | some x : Omega | … }` gets nothing from it. The "How to read" section at the top of this note is the whole of what that reader would need, and the notation does not supply it.

## What I would do differently, knowing this

Design the examples first, as the segments' authors evidently did. The segment's own examples (the Kalman tracker; the tabular learner; "an invariant hidden bit that only the observation at some step $K$ reports"; "a state drawn afresh at every step, carrying a clock and the previous draw, whose previous draw the channel reports from time $K$ on") are better illustrations than anything Alloy generated. Then treat the model as the place where each example has to be made exact, as the hidden bit and its twin were. I pinned that one. Pinning the rest that this reading can express would make the scope model a better companion to the segment than it is now.
