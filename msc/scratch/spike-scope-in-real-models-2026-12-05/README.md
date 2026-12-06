# Spike: how large a scope do real errors in real Alloy models need?

*2026-12-05, one session, by a background agent (Claude Fable 5.2) for Joseph. The third of three spikes on Jackson's small scope hypothesis ("most bugs have small counterexamples"). The first is `../spike-small-scope-2026-12-04/`, whose `briefs/spike-3-sent.txt` is the brief this answers; the second is `../spike-sufficient-scope-2026-12-05/`. Scratch: nothing here is part of core. An independent agent read this directory after it was written; its report is `de-novo-feedback-1.md` and what changed because of it is in `notes/05-corrections-after-the-independent-read.md`. If those two files are absent, nobody but me has read any of this.*

## The question

The hypothesis is a claim about the models and errors people actually write. The brief: for real models with real errors, how large a scope does it take for each error to show, and what in the models makes it large when it is?

## What was measured

Four populations. In each, an "error" is a `check` that has a counterexample, and the measurement is the smallest scope at which Alloy 6.2.0 finds one.

| | population | size | what counts as an error |
|---|---|---|---|
| A | Alloy4Fun: student answers to 21 exercise sets, each checked by the platform against a hidden reference predicate (Zenodo record 17390557) | 186,318 entries; 129,852 runs that compiled on the platform, of which 129,672 are runs of a hidden check that Alloy 6.2 also parses; those are 63,014 distinct (exercise, predicate text) pairs | the student predicate differs from the reference |
| B | models by practiced modelers: the "expert" set used by the Portus evaluation, the *Software Abstractions* book models, WatForm's models, ARepair's | 414 files, 367 with commands that Alloy 6.2 parses after a syntax rewrite, 507 checks (416 distinct) | a check that fails at the scope its author wrote |
| C | the same models, checks that pass | 314 distinct passing checks | the check fails when every atom scope is raised by 1, 2 or 3 |
| D | one-token mutants of those models (synthetic errors in real models) | 2,691 mutants of 114 files | a passing check fails on the mutant |

`notes/00-before-data.md` has the design and my guesses, written before any data. The selection effect it was built around: a list of *caught* errors can never contain an error that needed more than the scope it was caught at, so in every population the passing side is re-run at larger scopes too.

**Scope is not one number.** Results are reported separately for atoms per signature, steps, and integer bitwidth. For population A, "scope n" means the command `for n` with no per-signature clauses. Integers were run three ways, because they disagree (finding 4): `w`, the command's own bitwidth with wrap-around (the command-line default); `f`, the same with overflow forbidden (the GUI default); `u`, wrap-around with a bitwidth wide enough to count $n^3$ tuples. Headline numbers use `u`.

## Findings

Each says what it rests on. "Measured" means a run whose output is in `runs/`; the scripts that made it are named in the last section.

### 1. Atoms: the hypothesis holds, with room to spare (measured, population A)

Of 46,087 distinct wrong predicates in the 19 exercise sets without mutable state, the smallest uniform scope with a counterexample is:

| scope | 0 | 1 | 2 | 3 | 4 | 5 or 6 |
|---|---|---|---|---|---|---|
| distinct wrong predicates | 1,501 | 25,358 | 15,651 | 3,442 | 135 | 0 |
| cumulative | 3.3% | 58.3% | 92.2% | 99.7% | 100% | |

Every row was run at every scope from 0 to 6 (69 rows hit a time limit before scope 6: 7 of them already had their counterexample, and the other 62 are counted as showing none); no row is non-monotone. Counting atoms instead of scope (each top-level signature lowered separately, in declaration order, until the counterexample disappears): of the 44,586 that need at least one atom, 45% need 2 or fewer in total, 70% need 3 or fewer, 96% need 5 or fewer, and the most is 10. Per-challenge counts: `runs/a4f-report.txt`.

### 2. Escapes exist, are rare, and sit one scope above the author's (measured, population A)

Of 13,852 distinct predicates the platform *accepted*, 37 have a counterexample at a scope from 0 to 6, always exactly one above the scope the exercise author wrote: 21 accepted at `for 2` and wrong at 3, 11 accepted at the default 3 and wrong at 4, and 5 in an exercise that tells the student to assume three persons. That is 0.27% of accepted answers, and 0.08% of all wrong ones.

- The 37 are in 9 exercises. Leaving aside the one whose scope is not a single number, the other 8 are all exercises in which some *caught* wrong answer needed the author's whole scope. Of 108 exercises with that property 8 have escapes; of 109 exercises where every caught error fit with a scope to spare, none has (`runs/a4f-authored.txt`; these counts include the temporal set whose checks have a single scope). A counterexample that only appears at the edge of the scope was, in this data, the sign that the scope was one too small.
- In two exercise sets the author raised the scope of exactly the leaking check in the next edition (Courses inv12 and Production line inv5, `for 2` in the first version and `for 3` after). I infer the reason; the dataset does not state it.
- In the temporal Train Station set, 3 more accepted answers fail at uniform scope 4; there the author's scope was `5 but 2 Train, 2 Signal`, so 4 signals is above it.
- A random sample of accepted answers was also run at scopes 7 and 8: see finding 8.

`specimens/a1-unrolled-closure-escape.als` and `specimens/a4-accepted-at-2-wrong-at-3.als` are two of them, runnable.

### 3. What makes an error need more: a floor owned by the model, an excess owned by the error (measured, then read)

For each exercise two numbers involve no student: `m_true`, the smallest scope at which the hidden check fails when the student predicate is `true` (the smallest scope at which the reference property can be false, given what the check assumes), and `m_false`, the same for `false`. Over the 226 hidden checks `m_true` is 0 to 3 and `m_false` is 0 or 1 (`runs/a4f-floors.json`).

- 79.9% of the wrong predicates in the static sets need no more than max(`m_true`, `m_false`) of their exercise; 96.1% no more than that plus one; 99.9% plus two; the most is plus three (39 rows). My prediction, logged before the test, was "at least 80%": 79.9% on the static sets, 80.9% with the two temporal sets included. I count that as borderline, not as met. The second half of the prediction (in most exercises nothing needs more than the floor plus one) holds for 192 of 225.
- Where the floor is above 1, the check assumes invariants that both require atoms and keep them apart. `specimens/a2-floor-from-assumptions.als`: a student's "no 1-cycles and no 2-cycles" against "no cycles" has a 3-track counterexample with nothing assumed, and needs 4 tracks and a signal under the six invariants the platform's check assumes.
- Where an error needs more than the floor, I read every exercise that has such rows (`notes/02-account-before-spike-1.md` §2 has the instances). All are one of: a closure unrolled by hand to depth k, or a short-cycle test in place of acyclicity (needs k+1); a multiplicity threshold (`one` for `some`); two roles that fall on the same atom until there are three atoms. None is exponential, multiplied, or unbounded.
- One mechanism that defeats the *authored* scope belongs to the person, not the model: 13 of the 37 escapes write out a closure by hand to exactly the depth the scope allows (7 in LTS, 5 in Classroom, 1 in Production line).

### 4. Integers are a separate axis, and it misleads at the default scope (measured; specimens run by hand)

- `specimens/a3-count-wraps-at-default-scope.als`: a student's `#c.Groups > 0` in place of `some c.Groups` is reported as wrong at the default scope, because `Groups` is a relation with up to nine tuples at scope 3 and nine wraps to −7 in 4-bit integers. The platform recorded 8 distinct correct predicates (23 submissions) as wrong this way. With `5 Int`, or with overflow forbidden, they pass.
- `specimens/forbid-overflow-spurious.als`: forbidding overflow is not a cure. On `#(adj - ~adj) = #adj` against `no adj & ~adj`, which are equivalent, `-n` returns a counterexample at 3 nodes in which both predicates are false; wrap-around returns one at 4 nodes; 6-bit integers return none.
- Size of the effect: of 4,798 integer-using rows, the three regimes give different smallest scopes on 10, at scopes up to 6. Rare, and by my reading of the ten predicates every one is a correct answer (`#x > 0`, `#x >= 1` or `#x != 0` for `some x`, and the pair above): 8 recorded as wrong by the platform, 2 accepted at scope 3 and due to be called wrong at 4.

### 5. Steps: student temporal errors are shallow; expert models are where depth lives (measured, populations A and B)

- The two Alloy4Fun sets with mutable state (2,726 distinct wrong predicates with a counterexample in the grid of scope 0 to 4 by 1 to 12 steps): 59% have a counterexample in 1 step, 99% within 2, all within 3. Atom scope: at most 3. These exercises are single temporal formulas with no transition system to walk through.
- Population B, 80 distinct checks that fail at their authored scope, each shrunk one scope number at a time until it stops failing (`runs/b-failing-checks.md`, 78 shrunk, 2 timed out):

| | 0 to 2 | 3 | 4 | 5 | 6 | 7 to 9 | 13 |
|---|---|---|---|---|---|---|---|
| largest scope left on a signature that is not time or state (78 checks) | 51 | 16 | 5 | 2 | 4 | 0 | 0 |
| largest scope left on a time or state signature (47 checks that name one) | 22 | 0 | 5 | 11 | 2 | 6 | 1 |

So 86% of real failing checks need 3 or fewer of every ordinary signature, and 53% of those with explicit time need 4 or more instants, up to 13 (`textbookSnapshotIsolation.als`: 13 Time, 3 TxnId, 2 Key). Authors act accordingly: of 140 distinct check commands that name a time or state signature, its scope is the largest number in the command in 107, and 9 or more in 84. Time and state signatures are identified by name (Time, State, Event, Tick, Step, anything ending in State or Time); at least one of the "not time" rows at 4 is state under another name (`Book` in the address book traces).

### 6. A scope number can carry meaning, and then "raise it to be safe" is wrong three different ways (measured, population C; each case read)

Of 314 distinct checks that pass at their authored scope, 280 were re-run with every atom scope raised by 1, 2 and 3 (the other 34 took over 20 seconds as written, or timed out). 238 still pass at +3, 21 hit the time limit before +3 with no failure, and 21 change verdict: 13 at +1, 4 at +2, 4 at +3. All 21 are in models with an explicit time or state signature. I read the ones below; the full list is in `runs/b-report.txt`.

- **An escape the authors document.** `p303-hotel.als` (the book's appendix E) carries its own two commands and comments: `check NoIntruder for 3 but 6 Time, 1 Room, 2 Guest`, "This check now succeeds without finding any counterexample", then `for 4 but 7 Time, 1 Room, 2 Guest`, "To increase our confidence, we can increase the scope. This time, it finds a counterexample."
- **An escape nobody documented, in the same collection.** `specimens/b1-addressbook3b-addlocal.als`: the distributed `addressBook3b.als` says of `check addLocal for 3 but 2 Book` "This should not find any counterexample", and at 2 books none is found. At 3 books one is. The book (§2.3, fig. 2.13) shows this assertion failing in the model's earlier version and accepts the behaviour; the trace version orders `Book` and pins the first book to empty, so "2 Book" came to mean "the empty book and its successor", which cannot hold the failing shape. The scope was carried forward and stopped being enough. Raising the other scopes alone (to 8) finds nothing. The same assertion in `addressBook3c.als` and `3d` passes as written and fails at +2.
- **A false alarm from raising.** `specimens/b2-ring-election-liveness.als`: "someone is eventually elected" over an ordered `Time` passes at 3 processes with 7 instants and fails at 4 processes with 8, 9 or 10; it passes again at 11. A bounded eventuality fails when time is too *short*, and the time it needs grows with the other scope.
- **A scope doing the work of a declaration.** `firewire.als`: `check NoOverflow for 7 Op, ...` passes; with `8 Op` and everything else unchanged it fails, and with every scope raised except `Op` and `Msg` it passes. `Op` has seven declared members and is not abstract, so an eighth `Op` is an operation with no rules.
- Not resolved by me: `stable_ringlead.als` (fails at 4 processes even with 8 states), `prisoner.als` (fails at 4 prisoners with 12 or 13 states, passes at 3 with 13), eight landing-gear checks written at the default scope over an ordered `State` (so three states; at least one is an eventuality), two PTCRIS checks and two elevator checks. Each changes verdict when raised; I did not determine whether the property is meant to hold there.

### 7. Synthetic errors in real models: about one detectable mutant in thirty needs more than the author's scope (measured on a random 56% of population D)

Each mutant changes one token of a model (`all` to `some`, `=` to `!=`, a `^` dropped, and so on; `scripts/mutate.py`). Each check that passes on the unmutated model at its authored scope is re-run on the mutant with every atom scope shifted by d from −3 to +2; d = 0 is the authored scope. A mutant is scored only on checks that also pass unmutated at +1 and +2. The requests were run in random order and stopped at 19:22 with 4,211 of 7,509 done, so what follows is a random sample, not the population.

| per compiling mutant, the smallest shift at which any of its checks fails | mutants |
|---|---|
| caught three below the authored scope (or lower) | 157 |
| caught two below | 98 |
| caught one below | 121 |
| caught only at the authored scope | 64 |
| **first caught one above** | **13** |
| **first caught two above** | **3** |
| not caught anywhere from −3 to +2, and the mutant has instances | 1,255 |
| not caught, and the mutant has **no instance** at the authored scope | 113 |
| unknown (time limit) | 11 |
| not scored (every check on it fails unmutated when raised) | 65 |

- Of 456 mutants caught somewhere in the window, 16 (3.5%) are caught only above the authored scope. That is some forty times the rate among the student errors (0.08%). Fourteen are in models with explicit state or time, where the check gives that signature a small number (11 under a bare `for 3`, which gives `State` three atoms; 3 under `6 Time` or `7 Time`); the other 2 are in a model whose scopes are all `exactly`.
- 64 more are caught at the authored scope and not one below it. By finding 2's sign, those are the checks whose scope is at its edge.
- 113 mutants made the model unsatisfiable at the authored scope. Every check on such a model passes, at every scope that still has no instance. Only a `run` of the facts shows it, which is the first spike's point about `run {}` beside a check, here at a rate of 6% of compiling mutants.
- 1,255 are not caught at any shift. I did not look into whether they are equivalent to the original, lie outside what the file's checks constrain, or need more scope. So the 3.5% is of *detected* mutants and says nothing about these.
- Files that appear in two of the sources (the book models, some WatForm models) were mutated separately, so a few of the 16 are the same edit to two copies.

### 8. Accepted student answers at scopes 7 and 8 (measured on a random 31% sample)

4,242 of the 13,852 accepted predicates, taken in random order, were run at scopes 7 and 8 before I stopped the run. No new counterexample: 4,086 show none through 8 and 148 none through 7 (the remaining 8 are escapes already found at scope 3 or 4). Under wide integers, then, nothing in the sample needs a scope from 5 to 8. Under the default integers scope 8 is where a *set's* cardinality first wraps, and the first run of this spike (Classroom, default integers, scopes 0 to 8) showed seven correct `#`-predicates turning "wrong" there and nowhere below (`notes/01-log.md`).

## State of the runs

| run | coverage |
|---|---|
| A, scopes 0 to 6, three integer regimes, per-signature vectors, floors | all 63,014 rows; in the static sets 69 rows stopped short of scope 6 on a time limit, and about 80 more hit one only in the sampled scopes 7 and 8 (the largest completed scope is recorded per row) |
| A, temporal grid (scope 0 to 4 by 1 to 12 steps) | all 3,103 rows of the two temporal sets; 11 rows with a timed-out request |
| A, scopes 7 and 8 for accepted rows | random 31% (4,242 of 13,852), stopped by me |
| B, authored scope | all 507 checks; 18 distinct checks timed out at 120 to 180 s, 4 errors; of the 684 `run` commands, 69 were never run (I stopped them to free the machine) |
| B, shrink | 78 of 80 distinct failing checks; 2 hit a 900 s limit |
| C, raise by 1 to 3 | 280 of 314 distinct passing checks; 21 of them incomplete |
| D, mutants | random 56% of (mutant, check) requests, stopped by me |

## What I would not lean on

- **Population A is small models and single predicates.** Five signatures, one formula at a time, errors made by people translating an English sentence. Nothing in it speaks to depth, to models with a dozen interacting constraints, or to machine-written models.
- **"No counterexample through scope 6" is exactly that.** 13,815 accepted answers in the static sets show none; for 61 of them the sweep stopped at scope 4 or 5 on a time limit. I did not prove any of them equivalent to its reference.
- **Shrinking is greedy.** The shrunk scopes in finding 5 are local minima in the order the scopes were written, repeated to a fixpoint. A smaller counterexample with a different trade between signatures is possible.
- **Time signatures are recognized by name.**
- **Population B's models were rewritten to parse under Alloy 6** (primes to double quotes, new keywords escaped; `scripts/to_alloy6.py`). 47 files still do not parse and are left out. I did not check that Alloy 6 gives every model the meaning its author's Alloy 4 did.
- **The mutants are one-token edits**, not errors anyone made, and I did not classify the two thirds that no check caught.
- **"Raise every atom scope" is a blunt instrument**, as finding 6 shows: it raises enumeration scopes and time scopes along with the rest. I used it because it needs no knowledge of the model; its results in findings 6 and 7 are verdict changes, and only the ones I read are classified.
- **The escape-predicts-edge association** in finding 2 is 8 exercises against 0.
- Everything in `notes/02` §4 is a guess and says so.

## Read in this order

1. `DEBRIEF.md`: to Joseph, with the Alloy beside each point.
2. This file.
3. `notes/03-against-spike-1.md`: where these measurements agree and disagree with the first spike's taxonomy. `notes/02-account-before-spike-1.md` is my own account, written before I read that spike.
4. `notes/01-log.md`: what happened in order, including the mistakes.
5. `notes/00-before-data.md` and `notes/04-guesses-scored.md`.

## What exists, and how to re-run it

- `specimens/*.als`: seven small models, each with its results in a header comment and its full output in `runs/specimens/`. `alloy exec -f -s glucose -c '*' FILE` reproduces each.
- `runs/a4f-rows.csv.gz`: one line per distinct (exercise, predicate text) in population A, 63,014 lines, with the measured minimum under each integer regime, the per-signature vector, and the exercise's floors. `code` is the first 12 hex digits of the SHA-1 of the student's code text, which finds the submission in the public dataset. This is the table to reuse.
- `runs/*.txt`, `runs/b-failing-checks.md`, `runs/b-table.jsonl.gz`, `runs/d-table.jsonl.gz`: reports and tables for the other populations.
- `scripts/`: `Drv2.java` is a worker on the Alloy 6.2 jar (modes: key, sweep, sweepwide, vec, raise, shrink, list); `pool.py` runs requests over worker JVMs with a per-request time limit and resumes; `a4f_*.py` assemble, group, collect and report population A; `b_*.py`, `d_*.py`, `mutate.py` the others; `reports.sh` regenerates every text report. `data/` (the datasets and the models assembled from them, 1.7 GB, other people's work) and `runs/raw/` (solver output) are not committed; `notes/01-log.md` gives the sources and commits.
- Order of a full re-run: download (URLs in the log), `a4f_prepare.sh`, `a4f_phaseA.sh`, `a4f_rest.sh`, `a4f_floors.py` and its pool run, then `to_alloy6.py`, the list/authored/shrink/raise pool runs, `d_prepare.py` and its pool run, then `reports.sh`.
