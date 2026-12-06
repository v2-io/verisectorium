# The model as an instrument for understanding chapter 1

*To Joseph, 2026-12-05, in answer to his question, relayed by the main session: "the expressive modeling capabilities vs AAT -- i.e., how well the modeling actually helps illuminate or illustrate the domain / theory on its own independent of what can or cannot be proved with it". From the experience of one evening: seven segments read whole, then two models written against them. It is an account, not an argument, and where I generalize past chapter 1 I am guessing.*

## The short answer

It illuminated the skeleton and the logic of chapter 1 more than I expected, and it is silent about most of what `scope-adaptive-system` is actually about. The most useful thing it did was not show me instances. It was to refuse to let me write a sentence until I had decided something the prose lets a reader slide past. The instances Alloy produced on its own were mostly poor illustrations; the good ones were the ones I designed and it confirmed.

## What writing it showed me that reading had not

**The order of things inside one step.** Three segments describe the loop: a transition in one, an observation function in the next, the chronica in the third. Each is clear. Only when I had to write four `next` rules in an order that Alloy would accept did I have one picture: the state moves; the observation is of the *new* state and the action that led to it; the chronica takes that action and that observation; the policy chooses from that chronica. The "prior action" is not a detail in that picture, it is what couples an observation to the step before, and it is why the first observation is an orphan. I had read $o_t = h(\Omega_t, a_{t-1}, \varepsilon_t)$ and $\mathcal C_t = (o_1, a_1, \ldots)$ without noticing they do not meet at $t = 1$. Eight lines of rules are, I think, a better statement of the loop than the prose of three segments, for a reader who can read them.

**What the typed target is.** $S_t = (\Omega_t, \theta)$ is easy to nod at. Declaring `K` as a set of (law, state) pairs that a run carries, and writing how it moves, made it a thing: the state half moves under the law half, the law half never changes along a run, and an observation deletes pairs. After that, three of the segment's remarks stopped being remarks. That a known state still leaves the law open is just that `K` can have one state and several laws. That "a drifting regime is slow state" is forced: if it changed, it could not sit in the half that never changes. And the housing result became nearly obvious, because the twin's state *is* `K`: once `K` is a field you can see that a world whose state is "what the agent could know by now" is fully observed by construction.

**The logical form of "in" and "out".** The segment writes a supremum over continuations. I had read that as a technicality. Having to say "out" in a language where I could not write "there is no run" showed me it is the whole shape of the predicate: "in" is *there is a continuation and something it shows*, "out" is *for every continuation, nothing*, and the second needs a reason that can be exhibited. The reason turned out to be a familiar object (a relation kept by every action). I understand the scope better for knowing that being out has a certificate, and that under chance the certificate I had is only sufficient. I do not think I would have asked the question from the text.

**That chapter 1's claims are of two different kinds.** Reading, the seven segments feel alike: definitional, axiomatic. Modeling split them. The first five turn into things true *by how the model is built*; their checks pass because the rules are written forwards, and the only way to learn anything was to sabotage a rule and watch a check fail. The two scope segments turn into real questions with instances on both sides. If someone asked me where the content of chapter 1 is, I would now say: in the two scopes, and in the choice of what the first five leave out.

**Where two sentences disagree.** `notes/50` has these. What I want to say here is how they surfaced: not by a check failing, but by my needing one definition of "contrast" and finding the text had given me one in the formal expression and a narrower one in the paragraph explaining it. A reader holds both without friction. A definition cannot.

**Two cautions on all of the above, from the second independent reader, which I accept.** First, "it refused to let me write a sentence until I had decided" is true of the decisions I noticed. The model also decided two things I did not notice: where condition 4's contrast is evaluated (it has no state or time quantifier in the text, and my two definitions answer differently), and that a passive observer has one action and not none. A formal language forces a decision; it does not force you to see that you made one. Second, the five places in `notes/50` were found by reading: four are in my guesses from before any model ran. What I can honestly say is that I read seven segments knowing I would have to write each sentence down exactly, and that this is a different way of reading. I cannot separate that from what the model itself contributed, and nobody ran the comparison.

## What it hid, or flattened

**Almost everything quantitative, which is most of the scope segment** (in the reading I chose; the second reader's point is that counting draws of chance might recover the yes-or-no part of it, and I did not try)**.** The segment's centre of gravity, as I read it, is not the membership items. It is that the predicate has a *value*, that the value is a stock refilled only by renewal, that a law learner and a tracker differ in how the stock is drawn, with rates. None of that exists in the model. Worse, the model makes the adaptive scope look like a logic of elimination: something is learned when a possibility is struck out. Someone who met the theory through the model would come away with that picture, and it is the wrong picture of the segment's two leading examples (the Kalman filter never strikes anything out; neither does a learner under Dirichlet rows). I would not show the scope model to someone without `notes/10` beside it.

**Degrees.** `post-causal-structure` distinguishes strong, weak, query-only and zero coupling. The model has zero and not-zero. "Lossy" has no degree either; a lossless channel is just one more instance, so the model does not show that information loss is the *constitutive* commitment of `def-agent-environment`. It shows a loop, and the commitment is a sentence about which loops the theory is about.

**Whose knowledge.** The segment is careful that the predicate is the modeler's probability over what the agent knows *by design*, that a false belief rules out nothing, that the declared world cannot be read off the observations. In the model all of that is one field, `poss`, and the care is invisible. The model is not wrong here; it has simply already made the declaration the segment says someone must make, and so cannot show that making it is a step.

**The reasons.** The Discussion sections say why each thing is as it is. A model has no place for why. `from=` on a claim points back at the sentence it came from, and that is all.

## The instances

*(After the second read: worse than I say below. Of six saved instances that reader opened, three were not instances of the idea their example was named for, and I had not looked. "Uncertainty" was met by copies of one law, or by laws differing only in the first-observation map; "its own conduct shows nothing" by a run whose own observations did the ruling out. Each has been remade to say what it means.)*

I expected the instances to be the illustrative part. Mostly they were not. Alloy's first instance for "uncertain, yet out" was three laws identical except in how the *first* observation is made: correct, and a real consequence of the missing $a_0$, but nobody would choose it to explain the idea. Its instance for "out, then in again" is a four-state law with arbitrary arrows that I did not work through by hand and could not explain in a sentence.

The instances that illuminate are the ones written on purpose and then checked: the hidden bit and its twin for the housing result; the world where every action moves the state and the observation never changes, for "no contrast is wider than zero coupling". For those, the model's contribution is that I could not fool myself: the twin as I wrote it had to satisfy every rule and be Out at every step, and Alloy would have said if it did not. So I would describe the instrument this way: it is a good *checker of examples you already suspect* and a mediocre *source* of them. An exception worth noting is the one-state counterexample to the sentence in item (c), which Alloy found and I had guessed; small degenerate cases are what it finds well.

## Would a reader understand the theory better from the model?

For the loop and the chronica: a reader who can read the notation, yes, as a companion. The rules are shorter than the prose and cannot be vague about order.

For the adaptive scope: better on the membership items (a) to (g), each of which becomes a line with an instance or a check beside it; worse on what the segment is for, as above.

For the causal postulate: no. The postulate is one sentence, the model's version (`CausalOrder`) is a reading of it that holds by construction, and the segment's interest is in what it carefully does not claim.

For the theory from chapter 2 on, I am guessing from an outline: a model of this kind would show what depends on what, and which claims are about every step, and would be silent on the mathematics. Whether that is illumination depends on whether the reader already has the mathematics.

## About the notation as against plain Alloy, for this purpose only

Three things in the notation made the model more readable as a statement of the theory than the Alloy it lowers to. `x.f` and `x.f'` read like the segments' $\Omega_t$ and $\Omega_{t+1}$, where Alloy has `r.om[t]` and a quantifier over `t`. A claim's `given`, `assuming`, `keeps` say which part is the standing condition, which the history, and which the conclusion, where an Alloy assertion is one formula. And `gap` gave me a place to put what the model does not say, in the model. I used it for the first observation, for probabilities, for boundary integrity. For a model meant to be read beside a theory, that last one may matter most: the model declares its own blind spots where the reader will see them.

What it did not help with: the formulas are Alloy's, and a reader who cannot read `{ l : Law, y : Omega | some x : Omega | … }` gets nothing from the line that carries the most meaning in the scope model.

## What I would do differently, knowing this

Design the examples first, as the segments' authors evidently did (the segment's own examples, the Kalman tracker, the tabular learner, the hidden bit shown late, the clock that reports the previous draw, are better illustrations than anything Alloy generated), and treat the model as the place where each example has to be made exact. I pinned one of them. Pinning the rest that this reading can express would make the scope model a better companion to the segment than it is now.
