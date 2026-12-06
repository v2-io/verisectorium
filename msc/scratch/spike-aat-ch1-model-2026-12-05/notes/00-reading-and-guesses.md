# What was read, and guesses before anything ran

*2026-12-05, about 18:05 MST, by the agent running this spike. Written before the first model had produced a result. The guesses are guesses; `05-what-the-guesses-came-to.md` is written afterwards.*

## Read whole, by me

- The brief (`../spike-small-scope-2026-12-04/briefs/spike-4-sent.txt`).
- ASF: `doc/sop/agents.sop.md`; `01-aat-core/OUTLINE.md` lines 1 to 196 (through Part II's last chapter table; the rest of the file not read); and in `01-aat-core/src/` the seven segments of chapter 1, each from frontmatter to the end of its Working Notes: `def-agent-environment`, `def-action-transition`, `def-observation-function`, `def-chronica`, `scope-adaptive-system`, `scope-agency`, `post-causal-structure`.
- The siblings: `../spike-small-scope-2026-12-04/README.md` and `DEBRIEF.md`; `../spike-sufficient-scope-2026-12-05/README.md` and `DEBRIEF.md`.
- Udon's chikara spike, `~/src/arch/firmatum/udon/msc/spikes/2026-12-02-chikara-tree/`: `README.md`, `tree.model.kdl`, `model.rb`, `lower_alloy.rb`. Copied unchanged into `chikara/orig/`.

## Not read

Everything else in ASF, including chapter 2 onward, `NOTATION.md`, `LEXICON.md`, `FORMAT.md`, the other SOPs, the spikes the scope segment's Working Notes name, and `INTRODUCTION.md`. The siblings' other files (the pruning lemma, the literature report, the independent reads). The third sibling spike entirely.

## Guesses

1. Chapter 1 yields about twenty checks. About half can be put in a one-step form and proved at two steps and a handful of atoms.
2. The relational reach of `scope-adaptive-system` is its "which worlds are still possible" reading. It is exact when every kernel is a function (argued from the segment's item (h′), below), and one-sided when learning is by reweighting.
3. Writing the model will expose at least three places where the text needs a decision it does not state: the first observation's missing prior action; "nominal agent" in `scope-agency` against "zero coupling" in `post-causal-structure`; condition 4 as written against the Discussion paragraph that narrows it.
4. The sentence in item (c), "the learner is in exactly while some continuation can, with positive probability, reach a pair it has not visited", fails for a world with one state.
5. Claims of the form "such a loop is out" fail, when they fail, by a path whose length is bounded by the number of (law, state) pairs minus one (Moore's bound on distinguishing experiments), so the number of steps a check needs is computable from the other sizes and is not bounded on its own.
6. The chikara notation will need three things it does not have: maps of several arguments, steps, and formulas. I expect the formulas to stay Alloy's.

## The argument behind guess 2 (mine; not run)

Item (h′) of `scope-adaptive-system`: with finitely many states, observations and actions, "the predicate fails exactly when, for every continuation, block and history of positive probability, that block law is constant almost everywhere under the posterior given the history", and membership depends on $\pi_0$ only through its support.

Suppose every kernel entry is $0$ or $1$ (the next state and the observation are functions of state and action; all chance is in the draw of the first state and the law). Then the law of a block of the future, given a (state, law) pair and the history, is a point mass on the observations that pair produces under the continuation's actions. "Constant on the posterior's support" becomes: every (state, law) pair the history leaves possible produces the same observations. If two pairs produce different observations under some continuation, then up to the first difference the two histories agree, so the continuation takes the same actions on both, and the fixed sequence of those actions already tells them apart. So, pointwise at a history: **in, exactly when two pairs the history leaves possible can be told apart by some sequence of actions**. That statement has no probabilities in it.

With chance in the kernels the same reading is one-sided. If some possible future has positive probability from one possible pair and zero from another, the block laws differ, so the loop is in. The converse fails: two pairs can give every future positive probability with different weights (a coin of unknown bias), and then the loop is in and no future ever rules anything out.
