# Spike: a model of AAT chapter 1, its checks, and which of them can be proofs

*2026-12-05. Done by an agent (Claude Fable 5.2) launched by the main session, for Joseph. The fourth of the spikes on Jackson's small scope hypothesis; the brief is `../spike-small-scope-2026-12-04/briefs/spike-4-sent.txt`. Scratch: nothing here is part of core. Outside this directory the spike wrote only two commits of Working Notes in ASF, under a permission of Joseph's given during the evening (`notes/50`, foot). Two independent readers have read it; status at the foot.*

## The ask

From the brief: "Model the opening of ASF's first volume as he describes, write the checks such a model should carry, and then ask of each check whether it can be a proof and at what size." Joseph's words behind it: "taking any of the ASF formal claims (probably starting with the first outline in segment order) and model it first (either Chikara or straight to Alloy)-- since that will be a working model for us with a lot more depth." And, arriving as the work began: "my preference is Chikara, evolving the throw-away syntax and semantics as needed as long as it can still lower to something meaningful, unless it has a good reason not to".

The opening taken: the seven segments of chapter 1 of `~/src/arch/asf/01-aat-core/` ("The Coupled Loop: Ontology and Scope"), each read whole.

## What was found, in eight lines

1. Chapter 1 can be written in a grown version of udon's throwaway notation and lowered to Alloy. It needed three things the notation did not have (maps of several arguments, steps, formulas) and the formulas stayed Alloy's. Two model files, 34 claims and 21 examples between them.
2. **Five of the seven claims about every step in the first five segments are proofs by a one-step check at a small size**; of the other two, one follows on paper and one is a bounded check with a paper argument beside it. Stated once as an `always` claim, each gets from the lowering a one-step form whose rules only forbid and a size counted from the declarations. That the size is enough for a given claim is a reading of the claim done by hand: the lowering does not read claims, and a false claim that reaches too far passes (`chikara/loop-adv.model.kdl`, the independent reader's specimen). (`notes/30`.)
3. **The adaptive scope has an exact relational reading when every kernel is a function, and a one-sided one otherwise**: "in" means some possible future rules out a (law, state) pair the history leaves possible. Learning that only reweights (a coin of unknown bias, Dirichlet rows, a Kalman filter) is in the segment's scope and invisible to this model, and with chance the model's "out" is the segment's only where one pair is left. (Argued from the segment's item (h′): `notes/10`.)
4. **The segment's membership items (a), (d), (e), (f), (g), condition 2 and the tabular case of (c) are theorems of the model**, by one lemma on paper (a reason for being out excludes every witness of being in) and one relation named per item. This route is the independent reader's (`notes/45`). The whole-run checks agree at every size tried. The housing result's twin is shown for one small loop.
5. Every proof here is of a statement that also has a direct proof of two or three lines. The exercise shows that the model and the segments agree and which machinery reaches what. It settled nothing about the theory that was in doubt.
6. Five places where the text needs a decision or a word are in `notes/50`. **The reading found them, not the model**: four of the five are in my guesses written before any model ran, and the solver then confirmed each with an instance (the second reader's point; `notes/09`). The largest, two boundaries for the agency scope, was already an open item in ASF's ledger, which I had not searched. The one that appears new: "nominal agent" is strictly wider than "zero coupling", where two audits and an open naming item say they are the same.
7. Alloy 6.2.0 is much slower on a field declared with three arrows and a count on the last: at scope 2, 41 seconds against under one on a loaded machine and 15 against under one on a quiet one (the two readers' measurements). I first reported it as a hang. The second reader found the cost follows the number of integer atoms and is gone with `but 1 Int`. The lowering works around it another way.
8. **Where this model stops is where the *support* reading stops, and I did not try to move it.** The loop model writes chance as an explicit draw; the scope model drops the draw. The second reader argues that counting draws would let "same support, different kernel" be said without probabilities, and ran a one-step toy (`de-novo-2/coin-counting.als`). Also: the two models share type names and nothing else; no claim connects a run of one to a run of the other. Both are open edges.

## Read in this order

1. `DEBRIEF.md`: to Joseph, with the notation and the Alloy beside each point.
2. `de-novo-feedback-1.md` and `de-novo-feedback-2.md`: the two independent reads. Worth reading before trusting anything below them in this list. Then `notes/08` and `notes/09`, what each changed. (A reader who means to be cold should read these four last; the second reader said so.)
3. `notes/40-the-checks.md`: every check, where in the text it comes from, its result, and what the result is worth. With `notes/45-the-membership-items-as-theorems.md`.
4. `notes/50-what-the-model-found-in-the-text.md`.
5. `notes/10-the-relational-reading-of-the-adaptive-scope.md`, then `notes/30-when-a-step-check-is-a-proof.md`: the two arguments everything leans on. Both are mine; the reader re-derived them for the claims they are used on.
6. `notes/20-what-the-notation-needed.md` and `chikara/NOTATION.md`.
7. `notes/05-what-the-guesses-came-to.md` beside `notes/00-reading-and-guesses.md`.
8. `notes/60-as-an-instrument.md`: Joseph's later question, how well the modeling illuminates the theory apart from what it proves. A firsthand account.

## What exists

- `chikara/loop.model.kdl`: the loop with chance written out (law, chronica, policy, run), from `def-agent-environment`, `def-action-transition`, `def-observation-function`, `def-chronica`, `post-causal-structure`.
- `chikara/scope.model.kdl`: the two scopes in the "what is still possible" reading, from `scope-adaptive-system`, `scope-agency`, and the coupling strengths of `post-causal-structure`.
- `chikara/*-sab*.model.kdl`: three sabotaged copies, as controls. `chikara/loop-adv.model.kdl`: the loop model with the reader's false claim, a control on what the lowering says about sizes.
- `chikara/model2.rb`, `chikara/lower2_alloy.rb`: the reader and the lowering. `chikara/NOTATION.md` says what each word means. `chikara/orig/` is udon's spike of 2026-12-02, copied unchanged.
- `gen/`: what the lowering wrote. For each model, `<name>.trace.als` (whole runs), `<name>.step.als` (one step at a time), `<name>.report.txt`.
- `./run.sh <stem> [trace|step] [seconds]` lowers and runs every command, each on its own under a time limit. One line per command in `runs/<module>.txt`; solver output in `runs/<module>.log`; instances under `runs/out-<module>/` (on this machine, not committed).
- `alloy-slow-declaration/`: the three small files of the bisection.
- `de-novo-1/`: the independent reader's own files and runs.
- `./complete22.sh`: the scope model's "… implies not In" claims at a size where the number of steps is enough to be complete (see `notes/40`).
- Alloy 6.2.0 from Homebrew, glucose, Ruby 4.0 with the `kdl` gem.

## What was not done

- Probabilities, or the counting of draws that might stand in for them. See points 3 and 8.
- A bridge between the two models.
- Sizes for the five `Reason…` checks. They have no runs or steps in them and are the nearest thing here to the first spike's cheap case; I left them at one size and did not ask the brief's question of them.
- Reading Nelson et al. 2012, whose bound computation is what a lowering that owned its formulas would use where mine has a text test that was broken twice.
- The averaged predicate, and the agent's own conduct before the time of assessment (the model has the pointwise predicate at one run's history).
- A lowering to OCaml. The declarations could be lowered; the rules and claims are Alloy text (`notes/20`).
- Chapter 2 onward. I read none of it beyond the outline's tables. A later audit names segments in Parts II and III whose content is graphs and relations (`#deriv-graph-structure`, `#scope-and-or`, `#der-orient-cascade`, `#der-directed-separation`); those are the obvious next thing to model, and more likely than chapter 1 to yield something reading would not.
- A reader of the generated Alloy other than Alloy.

## Status at the foot

- 2026-12-05, evening: a first independent read (`de-novo-feedback-1.md`), after the first commit; answered in `notes/08`.
- 2026-12-05, later: a second independent read (`de-novo-feedback-2.md`), of the corrected state. It re-derived the lemma and table of `notes/45`, both tabular directions, both claims of `notes/10` and Part 1 of `notes/30`, and reran the four main modules with the same 84 results. It found three examples whose instances were not what they were named for, an insufficient repair in a note I had added to ASF, six statements that did not match the files, and that "the model found" overstated the model's part. Answered in `notes/09`.
- 2026-12-06: a cross-family audit (Gemini; `../../notes/.archive/33-2026-12-06-small-scope-four-spikes.feedback-1.md`, §3). It re-derived ten of the eleven step proofs as sound and found the eleventh's size leans on a rule of the model; found that an example I added after the second read had a degenerate instance I had not opened; and confirmed the "nominal agent" finding from the segments. Answered in the last section of `notes/09`.
- What has been read by nobody but me (as of the second read): `notes/09`, the changes it lists (three examples, two new entries, the gaps), and the second ASF commit.
