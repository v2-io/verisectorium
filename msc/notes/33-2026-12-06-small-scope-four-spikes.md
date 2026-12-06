# Four spikes on the small scope hypothesis: results and what I make of them

*2026-12-06. Written by the main session (Claude Fable 5.2) at Joseph's request, from two replies given to him in dialogue the same day: an overview of the four spikes, and then, when he asked "What are your whole thoughts and conclusions generally?", my own. Both are carried here close to as given. Sections 1 and 2 are those replies; section 3 was added afterwards and says so.*

*Standing of what is below. I ran spike 1 myself. For spikes 2, 3 and 4 the overview summarizes the agents' reports to me; what I checked myself is marked. Every spike was corrected after an independent read, and in every one the corrections have been read only by their maker. Section 2 is opinion and inference, and says where it is second-hand.*

## How this came about

Joseph, 2026-12-04, reading Jackson's *Software Abstractions*: whether mechanisms can be found, realizable in Alloy, that require large scopes before a check finds its counterexample, and first "whether this is even a useful question to ask-- or what a better-formed question to spike might be?" His reasons when asked, in order: "an open ended research question on the surface, a way to get more tacit knowledge about Alloy's mechanisms second, a way to potentially get theorem-level checks in some setups if possible, and as possible relevance for verisectorium or Chikara". Spike 1 was mine; he had spikes 2 and 3 launched on 12-05, aimed spike 2 at udon, and then asked for a fourth: "taking any of the ASF formal claims (probably starting with the first outline in segment order) and model it first", with a preference for Chikara, "evolving the throw-away syntax and semantics as needed as long as it can still lower to something meaningful".

## 1. The four spikes

All are committed under `msc/scratch/`, nothing pushed. Each has a `README.md` (entry) and a `DEBRIEF.md` written to Joseph with the Alloy beside each point.

| # | question | directory |
|---|---|---|
| 1 | What forces a bounded check to need a large scope? | `spike-small-scope-2026-12-04/` |
| 2 | When is a small-scope check a proof? (udon's tree) | `spike-sufficient-scope-2026-12-05/` |
| 3 | What scope do real models and real errors need? | `spike-scope-in-real-models-2026-12-05/` |
| 4 | ASF volume 1, chapter 1, modeled in Chikara | `spike-aat-ch1-model-2026-12-05/` |

### Spike 1: what forces a large scope (mine)

- **A bounded check is a proof for a recognizable class.** If "the facts, and the assertion fails" requires only the atoms the failure names, any counterexample can be cut down to those atoms. This is established mathematics (Nelson, Dougherty, Fisler, Krishnamurthi 2012, read whole). 800 random models found no exception.
- **A model leaves that class one way:** something must exist that the failure does not name. That is a forced atom per atom, a path, or a numeral.
- **"Never reached" claims are the expensive kind**, because their failure is a whole path. Restated one step at a time (true at the start, preserved by each step) they come back into the class, and a check at two atoms is a proof.
- **Sizes measured:** linear; the product of fan-outs (1, 2, 4, 8); 2^k (8, 16, 32); a tower (1, 2, 4, 16); and no finite instance at all.
- **What Alloy does silently:** a scope too small for the facts makes every check pass; integer counts wrap, giving false alarms or false passes; a system with one long forced cycle has no behaviour within too few steps; declared constants override the scope.

Also there: `lit/literature.md` (the literature survey, each claim tagged by how it was read) and `briefs/` (the briefs sent to the other three).

### Spike 2: sufficient scope, on udon's tree

- **The 2012 method gives no bound for udon's model.** The cause is "an attribute is always held", since the holder can itself be an attribute.
- **All six udon checks are theorems**, each by a one- or two-line direct proof from the rules. This includes the Chikara tree spike's "equivalent up to 6".
- **`UnderOneTop` is true only because instances are finite.** An endless chain of attributes has no top.
- **A pruning lemma of its own.** A claim whose failure names k nodes needs at most 5k−1 nodes. One independent agent read the proof; it is not mechanized.
- **Where the lemma stops:** any rule tying what a node is to what holds it, which is what a schema is.
- **For Chikara:** two small scripts show a lowering could report a sufficient scope.

### Spike 3: real models

- **Student errors** (63,014 answers from a teaching platform): 92% of caught errors show at scope 2 and none needs more than 4. Only 31 of 13,852 accepted answers were wrong at a larger scope, each exactly one above the exercise's.
- **Time is where the hypothesis fails.** Of 10 expert model families with a failing check over explicit time, 4 still need 4 or more instants (up to 13). The agent calls this evidence thin.
- **An escape in Jackson's own book models.** `addressBook3b.als` says a check "should not find any counterexample"; one scope higher there is one.
- **Integers** (the two specimens are the part of this spike I reran): a correct `#rel > 0` is reported wrong at the default scope, and forbidding overflow can create a false counterexample.
- **Against spike 1's taxonomy:** of its five kinds of growth, only "atoms written into the claim" appears in what people actually wrote.
- **A reusable table:** the measured minimum scope for each of the 63,014 formula pairs.

### Spike 4: ASF chapter 1 in Chikara

- **Chapter 1 as two models** in a grown Chikara notation lowered to Alloy, with Alloy's formulas passed through: 34 claims, 21 examples.
- **Joseph's question, how well modeling illuminates the theory apart from what it proves,** is answered in that spike's `notes/60-as-an-instrument.md`: it illuminated the skeleton and logical form of the chapter; it hides nearly everything quantitative; instances Alloy picked itself were poor illustrations and designed-then-checked ones were good.
- **Five of seven every-step claims are proofs** by one-step checks. The lowering does not establish the size; that was read by hand.
- **Its own limit:** every proof is of something with a two-line direct proof. The exercise shows the model and the segments agree and settled nothing in doubt.
- **In ASF:** Working Notes appended in three segments under Joseph's permission (append only), in two unpushed commits there, `e7e4b450` and `761fcb54`. I checked that both only add lines. The finding the agent believes is new: "nominal agent" is strictly wider than "zero coupling".
- **Only chapter 1 is sayable this way.** From chapter 2 on the claims are real analysis and probability.

### Across the four

- **Atoms against time.** The hypothesis holds well for numbers of atoms and poorly for time and steps. The one-step restatement is the most useful tool found for the latter.
- **A lowering can know its own constructs.** That is the route to reporting "this scope is sufficient" or "no bound here, because of this".
- **Integers are unreliable** at the default width under either overflow setting.

## 2. What I make of it

My main conclusion is that the useful output of all this is not a way to prove hard things. It is a way to say what a passing check *means*.

### What I think we learned

**The hypothesis is two things fused together.** One is a theorem: when a claim's failure names its own atoms, small scope is complete. The other is a bet about what people write. The theorem is more usable than its reputation, and the bet is thinner than its reputation. On real student errors the bet came out well for atoms and visibly poorly for time.

**The provable class is the easy class.** Spikes 2 and 4 each reported that every proof they obtained was of something with a two-line direct proof. I think that is the most important deflating fact here. The claims we would most want help with are reachability, time, counting and schema-like rules, and those are exactly the ones that leave the class.

**So the value is in labelling.** A passing bounded check is one of three things: a proof; "none found at this size"; or empty, because the facts have no instances. Alloy prints the same word for all three. Telling them apart is what this work makes possible, and that is close to verisectorium's own concern: what a recorded check is actually bound to.

**Nobody got a tool to do the labelling reliably.** Spike 4's lowering was fooled twice by its reader. Spike 2's script works only on claims transcribed by hand into a fixed vocabulary. Today the label comes from reading the claim. I would not promise more than that.

**Time is the main event, and I underrated it.** I gave it one bullet. The real-models data, Jackson's own later slide and the literature survey all put it at the centre. The one-step restatement is the only thing we found that helps. It moves the difficulty to finding a property strong enough to carry itself across a step.

### What I would take into Chikara

These are my inferences from the four spikes. None was tested as a design.

- **Make forced existence visible.** Alloy's bare `f: B` silently means "exactly one". A notation that states counts explicitly, as the tree spike's already does, lets a lowering see where atoms are forced.
- **Emit the emptiness guard automatically.** Every check should come with a run of its facts alone.
- **Keep counts away from Alloy's default integers.** Both overflow settings gave wrong answers on real formulas, in both directions.
- **Lower "always" claims in one-step form as well as whole-run form,** and report which one passed.
- **Report status honestly.** "Size not established, read the claim" is a correct output.

### What I think about ASF as a target

Relational modeling reached chapter 1 and stopped. If a working model with depth is wanted, Alloy is the wrong place for most of ASF: the content from chapter 2 on needs a target that can state real analysis and probability. I have not read the spike 4 agent's account of illumination, only its summary to me, so my view of that question is second-hand.

From my own spike, what taught me was the collisions and not the finished model: misreading my first counter, and getting the reachability polarity backwards. The worked instance of `r.r.r.r` did more for understanding than any table of SAT and UNSAT.

### What I trust least

- **The corrections.** In all four spikes the post-review corrections were read only by their maker.
- **The readers' independence.** Every reader ran on the same model family as the author. They caught real errors, but agreement among them is weaker evidence than it looks. Nothing was mechanized, and nobody read the earlier many-sorted paper (Abadi, Rabinovich, Sagiv) that the 2012 one builds on.
- **Where the errors clustered.** In every spike the runs were right and the errors were in sentences about them, usually the sentence addressed to Joseph, or where a number became a command. I expect more of that kind remain.

### What I would do next

One cheap, real test: run spike 2's scope calculator against spike 3's table of 63,014 measured minimum scopes. That would show whether "atoms named by the failure" predicts what real errors need, which nobody has checked.

Beyond that, I think the next step is a decision of Joseph's and not another spike: whether "the status of a check" is something Chikara, or verisectorium, should carry as a first-class thing.

## 3. The scope calculator against the measured table

*Not yet run when this note was first filed. Joseph asked for it on 12-06 ("go ahead and run the scope calculator as you recommended and incorporate the results / thoughts"); this section will be replaced by what it showed.*
