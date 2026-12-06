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

*Added 2026-12-06, after sections 1 and 2 were filed. Joseph asked for the test section 2 recommends and suggested a spike agent familiar with the ground do it; the spike 2 agent did. Its write-up, which I read whole, is `msc/scratch/spike-sufficient-scope-2026-12-05/30-witness-count-against-measured-scopes.md`, with its tool and reports in `witness-count/` beside it. The numbers below are from that write-up. I reran nothing, and nobody but that agent has read its counter.*

**The recommendation was ill-posed, and I should say so plainly since section 2 still carries it as I gave it.** It mixed up two quantities. The count of atoms named by a failure is a *sufficient* scope: the most any counterexample of that shape could need. The table measures the *smallest* scope at which some counterexample to a wrong answer appears. The theorem of spike 1 is about the first. For answers written by trial and error the second is almost always 1 or 2, whatever the first is. I had suspected something was off when I handed the work over and had not seen what.

**What was run.** Spike 2's calculator could not be pointed at the table (it reads failures transcribed by hand about udon's tree), so the agent wrote a different tool that counts, over Alloy's own parsed form of each check, the atoms its failure names. It ran on all 63,014 rows. 45,987 are static and have a counterexample; the rest have none through scope 6 or are temporal.

| over the 45,987 rows | covers the need | exactly right | mean scope wasted where it covers |
|---|---|---|---|
| constant 2 | 92.3% | 33.9% | 0.67 |
| constant 3 | 99.7% | 7.4% | 1.54 |
| the count (larger branch) | 99.8% | 5.1% | 3.78 |

- **As a predictor of what an error needs: no.** Rank correlation between the count and the measured minimum is 0.24. A constant 2 is exactly right far more often.
- **As a bound: no better than a constant 3,** and more than twice as wasteful.
- **Only 7% of rows (3,258) are in the class where the count is a theorem.** In those the count fell short 3 times; the agent did not look at the three, so they are either a wrong rule in the counter or a construct its flags miss. In the other 93% something in the check takes it outside the class: something must exist for every value of a for-all (90% of rows, often in the invariants the exercise assumes), a multiplicity arrow used as a bound (41%), an asserted path (21%), or integers (3%).
- **Where the count falls short at all (93 rows), 65 are two exercises about connectivity and acyclicity,** short by one: a path one longer than counted. That is spike 1's point about asserted reachability, appearing in student answers.

**What I take from it.**

- The 7% is the finding. People writing Alloy freely do not stay inside the class with a computable bound; the facts an exercise assumes usually take them out of it before they write a word. So "theorem-level checks" are not something a hand-written model gets by luck. They are something a lowering would have to arrange, by keeping what it emits inside such a class, and this is the first measurement I know of behind that inference. It is one population: 21 exercise sets, novices, short predicates.
- It also sharpens the labelling point in section 2. Of the three things a passing check can be, "a proof" was available for about one check in fourteen here, on a generous reading.
- Section 2's sentence "The theorem is more usable than its reputation" now needs its limit beside it: usable where a model is built to stay in the class, and rarely applicable to models as people write them.
- Two cautions the agent gave, which I repeat because they bear on how far to lean on this: it changed the counter's rules twice after seeing where it fell short, so the table is not an independent test of the final counter; and it compared one uniform scope per row, not spike 3's per-signature numbers.

What is not done: the three unexplained rows; a second reader for the counter; the per-signature comparison.
