# Spike: how large a scope do real errors in real Alloy models need?

*2026-12-05, one session, by a background agent (Claude Fable 5.2) for Joseph. The third of three spikes on Jackson's small scope hypothesis ("most bugs have small counterexamples"). The first is `../spike-small-scope-2026-12-04/`, whose `briefs/spike-3-sent.txt` is the brief this answers; the second is `../spike-sufficient-scope-2026-12-05/`. Scratch: nothing here is part of core. An independent agent read the first version of this directory (`de-novo-feedback-1.md`); this file is the second version, rewritten after that read, and `notes/05-corrections-after-the-independent-read.md` lists what changed and why. On 2026-12-06 a second audit, by a different model family and covering all four spikes (`msc/notes/.archive/33-2026-12-06-small-scope-four-spikes.feedback-1.md`, its §1.1 and §2), found a pipeline bug and corrected my reading of the overflow case; `notes/06-corrections-after-the-cross-model-audit.md` has what I checked and changed. Those last changes have been read by nobody but me.*

## The question

The hypothesis is a claim about the models and errors people actually write. The brief: for real models with real errors, how large a scope does it take for each error to show, and what in the models makes it large when it is?

## What was measured

In each population an "error" is a `check` that has a counterexample, and the measurement is the smallest scope at which Alloy 6.2.0 finds one.

| | population | size | what counts as an error |
|---|---|---|---|
| A | Alloy4Fun: student answers to 21 exercise sets, each checked by the platform against a hidden reference predicate (Zenodo record 17390557) | 186,318 entries; 129,852 runs that compiled on the platform, of which 129,635 are runs of a hidden check that Alloy 6.2 also parses; those are 62,992 distinct (exercise, predicate text) pairs | the student predicate differs from the reference |
| B | models by practiced modelers: the "expert" set used by the Portus evaluation, the *Software Abstractions* book models, WatForm's models, ARepair's | 414 files, 367 with commands that Alloy 6.2 parses after a syntax rewrite, 507 checks (416 distinct) | a check that fails at the scope its author wrote. **Most of these are demonstrations**: the author expects the counterexample and chose the scope to show it (finding 5) |
| C | the same models, checks that pass | 314 distinct passing checks | the check fails when every atom scope is raised by 1, 2 or 3 |
| D | one-token mutants of those models (synthetic errors in real models) | 2,691 mutants of 114 files, 2,482 of which compile | a passing check fails on the mutant |
| E | models written by language models from English descriptions, each compared with a reference (WatForm's alloy-llm-benchmark). **Read from that project's score reports, not run by me** | 1,462 scored (model, reference) pairs | their difference tool reports a difference at some scope |

`notes/00-before-data.md` has the design and my guesses, written before any data. The selection effect it was built around: a list of *caught* errors can never contain an error that needed more than the scope it was caught at, so in every population the passing side is re-run at larger scopes too.

**Scope is not one number.** Results are reported separately for atoms per signature, steps, and integer bitwidth. For population A, "scope n" means the command `for n` with no per-signature clauses; `one sig` atoms exist at every scope, so scope 0 is the empty universe only in models without them. Integers were run three ways, because they disagree (finding 4): `w`, the command's own bitwidth with wrap-around (the command-line default); `f`, the same with overflow forbidden (the GUI default); `u`, wrap-around with a bitwidth wide enough to count $n^3$ tuples. Headline numbers use `u`.

## Findings

"Measured" means a run whose output is in `runs/`. Where the independent reader corrected me, the finding says so.

### 1. Atoms, student errors: no error found needs more than scope 4, and the reason to believe that is the accepted pile (measured, population A)

Of the 59,889 rows in the 19 exercise sets without mutable state, 46,065 have a counterexample at some scope from 0 to 6. The smallest such scope:

| scope | 0 | 1 | 2 | 3 | 4 | 5 or 6 |
|---|---|---|---|---|---|---|
| rows | 1,483 | 25,354 | 15,651 | 3,442 | 135 | 0 |
| cumulative | 3.2% | 58.3% | 92.2% | 99.7% | 100% | |

- **How to read this table.** 46,028 of these rows were caught by the platform, at authored scopes of 2 to 5, so none of them *could* have needed more than that. The table says how far below the authors' scopes the caught errors sit. That nothing needs more rests on the 13,852 accepted rows: findings 2 and 8.
- No row is non-monotone. 69 rows hit a time limit before scope 6: 7 already had their counterexample; 61 are accepted rows counted as showing none; one (Courses inv14) was recorded wrong by the platform, stopped at scope 1, and is missing from the table.
- These are trial-and-error submissions against an oracle, so the share at scope 1 says as much about first attempts as about errors.
- The first tables had 22 more rows that were not answers at all: a student's own `run` command that happened to carry a hidden check's name (found by the second audit; I confirmed all 22, they were at scope 0 or 1, and they are now dropped; no rounded percentage moved, the scope-0 share going from 3.3% to 3.2%).
- 818 of the 62,992 rows are answers in which the student also changed the model's declarations (`runs/a4f-altered.txt`). They are kept. Without them the cumulative row reads 3.2%, 58.4%, 92.3%, 99.7%.
- Counting atoms instead of scope (each top-level signature lowered separately, in declaration order, until the counterexample disappears; `one sig` atoms not counted): of the 44,582 rows that need at least one atom, 45% need 2 or fewer in total, 70% need 3 or fewer, 96% need 5 or fewer, and the most is 10.

### 2. Escapes: 31 in 13,852, each exactly one scope above the author's (measured, population A; corrected)

Of 13,852 distinct predicates the platform *accepted*, 37 have a counterexample at a scope from 0 to 6. Six should not be called escapes (the reader's finding 3, which I accept): five answer an exercise that says "assuming a universe of 3 persons" in a set that forbids closure, so writing three steps out is the answer asked for; one is on a model whose declarations the student changed. That leaves **31 escapes in 7 exercises**, 0.22% of accepted answers. All 31 are exactly one scope above the author's: 20 accepted at `for 2` and wrong at 3, 11 accepted at 3 and wrong at 4. They are variants of about a dozen mistakes: 10 are one exercise (Courses inv12), 8 another (Production line inv5), 7 a third (LTS inv4).

- **Eight of the 31 write out a closure by hand to exactly the depth the scope allows** (7 in LTS, 1 in Production line). `specimens/a1-unrolled-closure-escape.als` is one. This is the only mechanism I saw where the author of the error sets the size of the counterexample.
- **Is there a warning sign?** Every exercise that leaked is one in which some *caught* wrong answer needed the author's whole scope ("at the edge"). But most exercises at the edge did not leak (`runs/a4f-authored.txt`, static sets, 185 exercises with a single authored scope):

| authored scope | at the edge: exercises (with an escape) | not at the edge: exercises (with an escape) |
|---|---|---|
| `for 2` | 53 (3) | 1 (0) |
| `for 3` | 44 (4) | 47 (0) |
| `for 4` or `5` | 9 (0) | 31 (0) |
| all | 106 (7) | 79 (0) |

At `for 2` nearly every exercise is at the edge, so the sign says nothing there. At `for 3` it is 4 of 44 against 0 of 47, which is weak (the reader computes a one-sided probability near 0.05). In the mutant population (finding 7) the same sign, per check: 11 of 71 checks with a mutant caught only at the authored scope also have one caught above it, against 11 of 166 without. So: being at the edge roughly doubles a small risk. My first version said "probably one short", which the table contradicts.

- In two exercise sets the author raised the scope of exactly the leaking check in a later edition (Courses inv12, `for 2` in version 1 and `for 3` in versions 2 and 3; Production line inv5, `for 2` in version 2 and `for 3` in versions 3 and 4). I infer the reason; the dataset does not state it. `specimens/a4-accepted-at-2-wrong-at-3.als` is the Courses case.
- In the temporal Train Station set, 3 more accepted answers fail at uniform scope 4; there the author's scope was `5 but 2 Train, 2 Signal`, so 4 signals is above it.

### 3. What makes a student error need more atoms: three contributions, and no model-side number that beats a constant (measured; first version corrected; one strengthening attempt that failed)

My first version called max(`m_true`, `m_false`) "the floor" and said the rest was "owned by the error". The reader showed both names were wrong (their finding 5). What stands:

- **The contingency scope.** `m_true` is the smallest scope at which the hidden check fails when the student predicate is `true` (so: the reference can be false, given what the check assumes); `m_false` the same for `false`. Below `m_true` no too-permissive answer can show; below `m_false` no too-strict one can. Their maximum is the smallest scope at which the reference is contingent. It is 1, 2 or 3 over the 226 hidden checks. It is **not** a lower bound on what an error needs: 16.4% of rows show below it (an error in the direction that is already possible). Where it is above 1, the check assumes invariants that both require atoms and keep them apart.
- **Three things add to the scope a wrong answer needs.** (a) What the check assumes: `specimens/a2-floor-from-assumptions.als`, where a 3-track difference needs 4 tracks and a signal once six assumed invariants hold. (b) The reference's own structure: in Social network inv7 the reference is `u.suggested = u.follows.follows - u.follows - u`, whose right side is empty until there are three users, so even the answer `no User.suggested` needs scope 3. That one exercise holds 914 of the 1,778 rows that need the contingency scope plus two (the reader's observation, which I checked). (c) The error's own written-out depth: a closure unrolled to depth k, or a short-cycle test in place of acyclicity, needs k+1.
- **No student-free number I tried predicts the needed scope better than a constant** (`runs/a4f-refmut-test.txt`; 45,575 static rows that keep the exercise's declarations). "Covers" means the row needs no more than the predicted scope:

| predictor | covers | exactly right | mean scope wasted |
|---|---|---|---|
| constant 2 | 92.3% | 33.9% | 0.62 |
| constant 3 | 99.7% | 7.4% | 1.54 |
| contingency scope | 80.1% | 63.6% | 0.18 |
| contingency scope + 1 | 96.1% | 16.1% | 0.98 |
| reference-mutation scope | 94.5% | 35.6% | 0.69 |
| reference-mutation scope + 1 | 99.7% | 5.2% | 1.64 |

The reference-mutation scope was my attempt to rescue the claim after the reader's critique: change one token of the *reference* predicate at a time, and take the largest scope any such mutant needs to be told from the reference (1,037 mutants over 208 exercises). It would capture (b). It does no better than the constant next to it. As a leak warning it fired on 1 of the 7 leaking exercises (Production line inv5: authored 2, a reference mutant needs 3) and on none of 178 others.

- **Why the attempt fails, as far as I can see.** The needed scope ranges over 0 to 4 and 92% is within 2, so there is almost nothing for a predictor to explain; and the tail is set by (c), which no quantity computed from the reference can see. LTS inv4 is the case: every reference mutant shows by scope 2, the author checks at 3, and the escapes need 4.
- My logged prediction (H1: at least 80% of wrong predicates need no more than the contingency scope) came to 79.9% over all static rows and 80.1% over those with unchanged declarations. Borderline. Its second half (in most exercises nothing needs more than that plus one) holds for 192 of 225.

### 4. Integers are a separate axis, and it misleads at the default scope (measured; specimens run by hand; narrowed by the reader)

- `specimens/a3-count-wraps-at-default-scope.als`: a student's `#c.Groups > 0` in place of `some c.Groups` is reported as wrong at the default scope, because `Groups` is a relation with up to nine tuples at scope 3 and nine wraps to −7 in 4-bit integers. The platform recorded 8 distinct correct predicates (23 submissions) as wrong this way. With `5 Int`, or with overflow forbidden, they pass.
- `specimens/forbid-overflow-spurious.als`: forbidding overflow is not a cure. On `#(adj - ~adj) = #adj` against `no adj & ~adj`, which are equivalent, `-n` returns a counterexample at 3 nodes in which both predicates are false; wrap-around returns one at 4 nodes (sixteen edges count as zero); 6-bit integers return none. The first reader narrowed it: at 3 nodes with `-n`, `check { s implies o }` reports a counterexample while `run { s and not o }` reports none. I wrote that this means a check and the run of its own negation disagree. That was wrong, and the second audit showed it: `run { not (s implies o) }` also reports the counterexample, and `check { (not s) or o }` reports none (I re-ran all four; they are in the specimen). A check and the run of its literal negation agree. What differ under `-n` are two ways of writing one condition, `s implies o` and `(not s) or o`. The audit attributes this to how the 2012 overflow paper's translation carries polarity through `implies`; I have not read the paper or the solver's source and do not vouch for the attribution.
- Size of the effect: of 4,798 integer-using rows, the three regimes give different smallest scopes on 10, at scopes up to 6. By my reading of the ten predicates every one is a correct answer (`#x > 0`, `#x >= 1` or `#x != 0` for `some x`, and the pair above): 8 recorded as wrong by the platform, 2 accepted at scope 3 and due to be called wrong at 4.

### 5. Time: where real models need a large number, but on few independent cases (measured, populations A and B; corrected)

- **Student temporal errors are shallow.** The two Alloy4Fun sets with mutable state (2,726 rows with a counterexample in the grid of scope 0 to 4 by 1 to 12 steps): 59% have a counterexample within `1 steps`, 99% within 2, all within 3. Atom scope: at most 3. These exercises are single temporal formulas with no transition system to walk through.
- **Population B, and what it is.** 80 distinct checks fail at their authored scope. They are mostly not errors anyone was surprised by: 27 of the 78 I shrank say `expect 1`, 13 are named `Bad...`, others sit under a comment announcing the counterexample, and 4 are ARepair's collected faults. So this is "the scope an expert chose to exhibit a known counterexample, and how much of it was needed". Each was shrunk one scope number at a time until it stopped failing (`runs/b-failing-checks.md`; a local minimum).
- **By model family** (the reader's correction: counting checks counted the hotel thirteen times). Of 27 families, 10 have a failing check that names a time or state signature and is not an eventuality. **Four of the ten still need 4 or more instants after shrinking**: snapshot isolation 13, the elevator product line 9, view-backing 8, hotel locking 7. Five need 1 to 3, and one (the mesh model) names a state signature its failing check turns out not to need at all. The second audit points out an eleventh that the name test misses: the philosophers model's state signature is `Table`, covered by the overall number, which shrinks from 15 to 2. The percentage I gave before (53% of 47 checks) was 25 checks from these four families.
- **Ordinary signatures.** Leaving out 22 checks written with an overall scope of 0 and 4 eventualities, 41 of 52 failing checks keep no ordinary scope above 3 after shrinking, and the most is 6. By family: 16 of 23. A scope number is not the size of the instance: checks that shrink to scopes of 5 or less have counterexamples of up to 45 atoms where the model declares many `one sig`s.
- **Eventualities shrink to nonsense.** A check named for liveness shrinks to 0 or 1 instants, because a bounded eventuality fails when time runs out (finding 6). Those four are flagged in the table and left out of the numbers above.
- Authors give time the large number: of 140 distinct check commands that name a time or state signature, its scope is the largest number in the command in 107 (the reader counts 27 commands from one elevator file among them). Time and state signatures are identified by name; `Book`, which is the state in the address-book traces, is counted as ordinary.

### 6. A scope number can carry meaning, and then "raise it to be safe" goes wrong in three different ways (measured, population C; each case below read)

Of 314 distinct checks that pass at their authored scope, 280 were re-run with every atom scope raised by 1, 2 and 3 (the other 34 took over 20 seconds as written, or timed out). 238 still pass at +3, 21 hit the time limit before +3 with no failure, and 21 change verdict: 13 at +1, 4 at +2, 4 at +3. All 21 are in models with an explicit time or state signature. The full list is in `runs/b-report.txt`.

- **An escape the authors document.** `p303-hotel.als` (the book's appendix E) carries its own two commands and comments: `check NoIntruder for 3 but 6 Time, 1 Room, 2 Guest`, "This check now succeeds without finding any counterexample", then `for 4 but 7 Time, 1 Room, 2 Guest`, "To increase our confidence, we can increase the scope. This time, it finds a counterexample."
- **An escape nobody documented, in the same collection.** `specimens/b1-addressbook3b-addlocal.als`: the distributed `addressBook3b.als` says of `check addLocal for 3 but 2 Book` "This should not find any counterexample", and at 2 books none is found. At 3 books one is. The book (§2.3, fig. 2.13) shows this assertion failing in the model's earlier version and accepts the behaviour; the trace version orders `Book` and pins the first book to empty, so "2 Book" came to mean "the empty book and its successor", which cannot hold the failing shape. Raising the other scopes alone (to 8) finds nothing. I also ran the unmodified file, primes intact, under Alloy 5.1.0: the same two results. The same assertion in `addressBook3c.als` and `3d` passes as written and fails at +2.
- **A false alarm from raising.** `specimens/b2-ring-election-liveness.als`: "someone is eventually elected" over an ordered `Time` passes at 3 processes with 7 instants and fails at 4 processes with 8, 9 or 10; it passes again at 11. A bounded eventuality fails when time is too *short*, and the time it needs grows with the other scope (the reader gives the formula $1 + n(n+1)/2$, which fits both points; I did not derive it).
- **A scope doing the work of a declaration.** `firewire.als`: `check NoOverflow for 7 Op, ...` passes; with `8 Op` and everything else unchanged it fails, and with every scope raised except `Op` and `Msg` it passes. `Op` has seven declared members and is not abstract, so an eighth `Op` is an operation with no rules. The file's `AtMostOneElected` changes verdict at the same shift; my attempt to separate it timed out.
- Not resolved by me: `stable_ringlead.als` (fails at 4 processes even with 8 states), `prisoner.als` (fails at 4 prisoners with 12 or 13 states, passes at 3 with 13), eight landing-gear checks written at the default scope over an ordered `State` (at least one is an eventuality), two PTCRIS checks and two elevator checks. Each changes verdict when raised; I did not determine whether the property is meant to hold there.
- A limit of the method the reader found in the code: when a command names per-signature scopes and no overall number, "raise every atom scope" leaves the unnamed signatures at the default.

### 7. Synthetic errors in real models: 24 of 758 detected mutants need more than the author's scope, from six model families (measured, population D, complete; scoring corrected)

Each mutant changes one token of a model (`all` to `some`, `=` to `!=`, a `^` dropped, and so on; `scripts/mutate.py`). Each check that passes on the unmutated model at its authored scope is re-run on the mutant with every atom scope shifted by d from −3 to +2. A result at shift d counts only if the unmutated check passes at d. The first version reported a 56% sample and a scoring rule that discarded some valid results; the reader found two artifacts that way, and I then ran the rest (all 7,509 requests) and fixed the rule.

| per compiling mutant, the smallest shift at which any of its checks fails | mutants |
|---|---|
| caught at three below the authored scope (the lowest tried) | 228 |
| caught at two below | 168 |
| caught at one below | 218 |
| caught only at the authored scope | 120 |
| **first caught one above** | **17** |
| **first caught two above** | **7** |
| not caught anywhere from −3 to +2, and the mutant has instances | 1,540 |
| not caught, and the mutant has **no instance** at the authored scope | 167 |
| unknown (time limit) | 17 |

- **24 of 758 caught mutants (3.2%) are caught only above the authored scope.** They come from six model families: e-health 12 (two copies of one model and its two variants), address book 4, landing gear 4, FM2CF 2, ring election 1, a mutex model 1. All but the two FM2CF ones are in models with explicit state or time; 16 of them are checked under a bare `for 3`. I gave a multiple of the student rate in the first version; the two rates are built differently and I withdraw the comparison.
- 167 mutants (6.7% of those that compile) made the model unsatisfiable at the authored scope. Every check on such a model passes, at every scope that still has no instance. Only a `run` shows it.
- 1,540 are not caught at any shift. I did not look into whether they are equivalent to the original, lie outside what the file's checks constrain, or need more scope. The 3.2% is of *detected* mutants.
- Files that appear in two of the sources were mutated separately, so the 24 include the same edit made to two copies.

### 8. Accepted student answers at scopes 7 and 8 (measured on a random 31% sample)

4,242 of the 13,852 accepted predicates, taken in random order, were run at scopes 7 and 8 before I stopped the run. No new counterexample: 4,086 show none through 8 and 148 none through 7 (the other 8 are rows already found at scope 3 or 4). Under the default integers scope 8 is where a *set's* cardinality first wraps, and the first run of this spike (Classroom, default integers, scopes 0 to 8) showed seven correct `#`-predicates turning "wrong" there and nowhere below (`notes/01-log.md`).

### 9. Machine-written models, read from another project's reports (population E; not run by me)

WatForm's alloy-llm-benchmark has language models write Alloy models from 29 English descriptions (63 scored runs in the repository), and compares each with a reference using a semantic-difference tool at scopes 1 to (mostly) 5. I parsed their 63 score reports (`scripts/e_llm_scores.py`, `runs/e-llm-scores.txt`). Of 1,462 scored pairs, 193 have a reported difference; its smallest scope is 1 for 135 (70%), 2 for 36, 3 for 14, 4 for 2, 5 for 5, 6 for 1. So 8 of 193 (4%) first differ at scope 4 or more, against 0.3% of the student rows, and most pairs were not scored past 5. Five of the eight are one reference model. I did not check what their scripts pass as "scope", four pairs are non-monotone, and whole-model difference is not the same measurement as a single predicate. This is a pointer to a population that bears on the question the brief cares about, with one number attached.

## State of the runs

| run | coverage |
|---|---|
| A, scopes 0 to 6, three integer regimes, per-signature vectors, contingency scopes, reference mutants | all 62,992 rows; in the static sets 69 rows stopped short of scope 6 on a time limit |
| A, temporal grid (scope 0 to 4 by 1 to 12 steps) | all 3,103 rows of the two temporal sets; 11 rows with a timed-out request |
| A, scopes 7 and 8 for accepted rows | random 31% (4,242 of 13,852), stopped by me |
| B, authored scope | all 507 checks; 18 distinct checks timed out at 120 to 180 s, 4 errors; of the 684 `run` commands, 54 were never run (I stopped them to free the machine) and 13 timed out |
| B, shrink | 78 of 80 distinct failing checks; 2 hit a 900 s limit |
| C, raise by 1 to 3 | 280 of 314 distinct passing checks; 21 of them incomplete |
| D, mutants | all 7,509 (mutant, check) requests; 17 mutants have a timed-out request |

## What I would not lean on

- **Population A is small models and single predicates.** Five signatures, one formula at a time, errors made by people translating an English sentence, submitted by trial and error.
- **"No counterexample through scope 6" is exactly that.** I did not prove any accepted answer equivalent to its reference.
- **Population B is small in the unit that matters.** Four families carry the time result. Its "errors" are mostly demonstrations.
- **Shrinking is greedy**, in the order the scopes were written, repeated to a fixpoint. It also follows a check down to degenerate counterexamples where they exist.
- **Time signatures are recognized by name.**
- **Population B's models were rewritten to parse under Alloy 6** (primes to double quotes, new keywords escaped; `scripts/to_alloy6.py`). 47 files still do not parse and are left out. I checked one model (the address book) against Alloy 5.1 and no others.
- **The mutants are one-token edits**, not errors anyone made, and I did not classify the two thirds that no check caught.
- **"Raise every atom scope" is a blunt instrument**: it raises enumeration scopes and time scopes along with the rest.
- **The three contributions in finding 3 are a description, not a tested classification.** I read the exercises with the largest excess and sorted what I saw; the reader sampled 20 more rows and found most fit loosely, and pointed out that a category as wide as "two roles that coincide until there are three atoms" cannot fail.
- **Population E is somebody else's measurement.**

## Read in this order

1. `DEBRIEF.md`: to Joseph, with the Alloy beside each point.
2. This file.
3. `de-novo-feedback-1.md`, then `notes/05-corrections-after-the-independent-read.md`.
4. `notes/03-against-spike-1.md`: where these measurements agree and disagree with the first spike's taxonomy. `notes/02-account-before-spike-1.md` is my own account, written before I read that spike and left as written.
5. `notes/01-log.md`: what happened in order, including the mistakes.
6. `notes/00-before-data.md` and `notes/04-guesses-scored.md`.

## What exists, and how to re-run it

- `specimens/*.als`: seven small models, each with its results in a header comment and its full output in `runs/specimens/`. `alloy exec -f -s glucose -c '*' FILE` reproduces each (add `-n` for the forbid-overflow columns).
- `runs/a4f-rows.csv.gz`: one line per distinct (exercise, predicate text) in population A, 62,992 lines, with the measured minimum under each integer regime, the per-signature vector, and the exercise's two contingency numbers (columns `m_true`, `m_false`). `code` is the first 12 hex digits of the SHA-1 of the student's code text, which finds the submission in the public dataset. This is the table to reuse; a witness counter or a sufficient-scope calculator could be tested against it.
- `runs/*.txt`, `runs/b-failing-checks.md`, `runs/a4f-refmut.json`, `runs/b-table.jsonl.gz`, `runs/d-table.jsonl.gz`: reports and tables for the rest.
- `scripts/`: `Drv2.java` is a worker on the Alloy 6.2 jar (modes: key, sweep, sweepwide, vec, raise, shrink, list); `pool.py` runs requests over worker JVMs with a per-request time limit and resumes; `a4f_*.py` assemble, group, collect and report population A; `b_*.py`, `d_*.py`, `mutate.py`, `e_llm_scores.py` the others; `reports.sh` regenerates every text report. `data/` (the datasets and the models assembled from them, 1.7 GB, other people's work) and `runs/raw/` (solver output) are not committed; `notes/01-log.md` gives the sources and commits.
- Order of a full re-run: download (URLs in the log), `a4f_prepare.sh`, `a4f_phaseA.sh`, `a4f_rest.sh`, `a4f_floors.py` and `a4f_refmut.py` with their pool runs, then `to_alloy6.py`, the list/authored/shrink/raise/lower pool runs, `d_prepare.py` and its pool run, then `reports.sh`.
