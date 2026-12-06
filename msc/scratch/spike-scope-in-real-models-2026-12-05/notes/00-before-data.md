# Before any data: design and guesses

*Written 2026-12-05, after reading the brief and `../spike-small-scope-2026-12-04/lit/literature.md` whole, and before opening any dataset or the first spike's taxonomy. Everything here is a plan or a guess, labelled.*

## What I have and have not read

- Read whole: the brief (`briefs/spike-3-sent.txt` in the first spike's directory), the literature report.
- Deliberately not read: anything else in the first spike's directory. I ran `aspectus` on `msc/scratch/` and saw the first screen of its listing, which included two specimen file names (`e1-proof-at-small-scope`, `s5c-counter-universal-facts`); I did not read the rest of the listing.
- The literature report already names mechanisms (its §7) and offers a unit ("number of distinct roles atoms must play in a witness", §9.4). So I am not unprimed; I am unprimed only with respect to the first spike's own taxonomy.

## The measurement, as I would design it (plan)

The hypothesis says: if an assertion is invalid, it probably has a small counterexample. To measure it one needs a population of invalid assertions and, for each, the smallest scope at which a counterexample exists.

1. **A selection effect to design around.** A dataset of "wrong" submissions is a dataset of errors that were *caught*, at whatever scope the platform or author used. Their minimum scope is at most that scope by construction. The errors that would dent the hypothesis are in the other pile: things recorded as correct, or checks recorded as passing, that fail at a larger scope. So for every population I measure both: the minimum scope of the caught errors, and how many of the "passing" ones fail when the scope is raised.
2. **Scope is a vector.** Per-signature atom bounds, integer bitwidth, trace length. I will report the smallest uniform `for N` first because it is what people type, then where feasible the smallest total number of atoms and which signature needed the most.
3. **Count errors, not submissions.** Identical text submitted many times is one error. I will report both distinct (after whitespace/comment normalization) and raw counts.
4. **What cannot be measured.** A check that still passes at the largest scope I can run is not thereby valid. Every "no escape found up to N" is exactly that and no more.

Populations I intend to try, in order:
- A. Alloy4Fun: a student predicate against a hidden reference predicate, tens of thousands of them, on tiny models.
- B. Models written by practiced modelers (the Catalyst scrape and its expert subset): authored `check` commands. Which fail at the authored scope and how small is the counterexample; which pass at the authored scope and fail above it.
- C. Faulty models with known fixes (ARepair, ICEBAR benchmarks).
- D. If time: mutants of B's models, as synthetic errors on real models.

## Guesses (so they can be scored later)

- G1. In A, among caught errors, more than 90% of distinct wrong predicates differ from the reference at uniform scope 2 or less; a visible fraction at scope 1; a few at scope 0 (empty universe).
- G2. In A, escapes exist (recorded correct, wrong at a larger scope), and are under 1% of distinct wrong predicates.
- G3. What makes the needed scope large in A, when it is: explicit counting (`#`, "at most two"), a chain that transitive closure must traverse, several quantified variables that must be distinct, one atom needed per subsignature, and for temporal exercises the number of steps.
- G4. In B, most authored checks pass at their authored scope and keep passing; the handful that fail above it will be in models with integers or `util/ordering`.
- G5. Trace length will behave differently from atom counts: needed steps will more often sit near the default (10) than needed atoms sit near the default (3).
- G6. A predictor: the needed scope for a signature is about the number of distinct atoms of it that the differing formulas quantify over together (the literature report's "roles" idea). I expect it to fit A well and to fail exactly on closure and counting.

I hold G6 loosely: it came from the literature report, not from me.
