# A witness count against spike 3's measured minimum scopes

*2026-12-06, the lead of this spike, at Joseph's request relayed by the main session: "go ahead and run the scope calculator as you recommended and incorporate the results / thoughts". The recommendation was the main session's (note 33, section 2): "run spike 2's scope calculator against spike 3's table of 63,014 measured minimum scopes. That would show whether 'atoms named by the failure' predicts what real errors need." Everything is in `witness-count/`. Nothing here has been read by anyone but me. Tags: **run**, **argued**.*

## Corrected after an outside audit (read this first)

*2026-12-06. An audit by a different model family (note 33's `feedback-1.md`, its section 1) re-ran the counter and found four things. I checked three by rerunning and one by reasoning; all four hold. The text below this section is as first written and its numbers are superseded where this section gives new ones. `witness-count/report.txt` and `report-wrapper-stripped.txt` are the corrected tables; `report-third-version-as-first-published.txt` is what the text below describes.*

1. **The three "unexplained" shortfalls were not checks.** 22 rows of spike 3's table are a student's own `run` command that happens to carry a hidden check's name. My counter wrote "check" or "run" in its last column and my analysis did not read it. With those rows left out, the count falls short on **0 of 3,232** unflagged rows. (Rerun by me: held.)
2. **About 1.0 of the 3.8 "waste" was mine.** Alloy4Fun wraps many hidden checks as `(some ThisShouldBeRejected iff (s and not o)) and (p implies (s iff o))`. The first half is the platform's bookkeeping, and counting it added both predicates' needs a second time. With that conjunct skipped (`STRIP_WRAPPER=1`), over all 45,965 static checks the count covers 99.8% with mean waste **2.74** (constant 3: 99.7%, 1.54). In the unflagged class it covers **100%, is exactly right for 48.4%, and wastes 0.94** (constant 2: 99.7%, 18.0%, 0.94; constant 3: 100%, 0.3%, 1.93). Rank correlation with the need: 0.28 overall. (Rerun by me: held; the audit's figures are 2.73, 48.77% and 0.93, and the small differences are the next item moving a few rows.)
3. **A missing case in the counter.** `lone x | f`, when it must be true, fell through to "needs nothing". It is a for-all over pairs and can need atoms for each. The audit shows a student answer where this gave a per-signature count too small, confirmed by its own Alloy run. Fixed (it now flags FE); I did not rerun the audit's Alloy check. (Reasoned: held.)
4. **Per signature the count is too small on about a third of unflagged rows, because it does not read declarations.** `one sig`, `open util/ordering[S]` and `one`/`some` fields make atoms exist and are not in the command's formula. My text said declarations were not read and did not see how much that mattered; the uniform comparison hid it. (Not rerun by me. The cause is as the audit says; its count, 936 of 2,850, is its own.)

It also lists further faults in the walker (arguments of calls not followed, the right side of a difference ignored, `let` bodies, a false FE flag on `e = none`), a few dozen rows each. I have not fixed or checked those.

**What changes in the answer.** Point 2 below ("as a predictor: no") stands: 0.28. Point 3 ("as a bound … a constant does as well with less waste") is wrong for the class where the count is justified: there, with the wrapper skipped, it covers everything a constant 3 covers at half the waste, and is exactly right for nearly half the rows where a constant 2 is right for 18% and misses some. Outside that class a constant is still as good and tighter. Point 4's "7%" stands as about 7% (3,232 of 45,965), with the caution that the audit's list of walker faults moves a few dozen rows each way. And the counter is plainly not finished: a per-signature count has to read declarations.

## The answer first (as first written; see above for what is superseded)

1. **The calculator of this spike could not be pointed at the table.** `tools/claim_scope.py` reads a failure written by hand in a dozen atoms about udon's tree. The table's rows are student-written Alloy predicates compared with a hidden reference under assumed invariants. So I wrote a different tool, `witness-count/WCount.java`: a count over Alloy's own typed syntax tree of the atoms that "the check fails" names. It is the idea, not the calculator. It was written in an evening, changed twice after I looked at where it fell short, and has had no second reader.
2. **As a predictor of what a real error needs: no.** Over the 45,987 static rows that have a counterexample, the rank correlation between the count and the measured minimum scope is 0.24. The count is exactly right for 5% of rows. A constant 2 is exactly right for 34%. (run)
3. **As a bound: it covers, and so does a constant.** The count is at least the measured need in 99.8% of rows; a constant 3 in 99.7%. The count wastes far more: where it covers it is on average 3.8 above the need, against 1.5 for the constant. (run)
4. **Only 7% of the rows are in the class where a count means anything.** In 3,258 rows the failure names atoms and requires nothing else. In those the count covered all but 3. In the other 93% something in the check (the student's predicate, the reference, or an assumed invariant) makes atoms exist for every value of a for-all, or asserts a closure, or bounds a relation with a multiplicity arrow, or counts. There the first spike's theorem gives no finite number and the count is only a habit. (run; the 3 are unexplained)
5. **So the question as put was ill-posed in two ways, and the well-formed one underneath has a plain answer.** The count is a *sufficient* scope: the largest any counterexample of that shape could need. The table measures the *smallest* scope at which some counterexample appears. Those are different quantities, and for trial-and-error answers the second is almost always 1 or 2 whatever the first is. What the table can test is whether the count is ever too small where the theory says it cannot be: 3 times in 3,258.

## What was counted

For each row, the hidden check is `check { assumed invariants implies (student iff reference) }`. Alloy's parser gives the command's formula already negated: "the assumptions hold and exactly one of the two predicates does". `WCount` walks it with two functions, T (what a formula needs in order to be true) and F (in order to be false), returning a number of atoms per top-level signature:

- a variable that must exist (a `some x`, or the `x` of an `all x` that must fail) costs one atom of its signature;
- a join between two things neither of which is a variable hides one atom (the first spike's "a join hides an atom");
- an expression that must contain a tuple costs one atom per column, unless the tuple is built from variables already counted;
- where there is a choice (an `or` that must be true, an `and` that must be false, the two ways an `iff` fails), **hi** takes the larger need per signature and **lo** follows the branch whose largest need is smaller.

The predicted scope is the largest entry over signatures, since `for n` gives each signature n. Four flags mark where no finite count is justified: **FE** (something must exist for every value of a for-all), **CL** (a closure is asserted, so a path of unwritten length), **CARD** (integers or `#`), **MULT** (a bound like `r in A some -> B`). Predicates are followed into their bodies. Declarations are not read: a `one` field in a signature is invisible to it.

`hi` is the number the first spike's theorem is about. `lo` is not a bound of anything: the cheaper branch may be impossible (an empty student predicate cannot be false), and I report it only because it is the nearer thing to "what the error needs".

## The tables (run; `witness-count/report.txt`)

Rows used: 45,987 of 63,014. Left out: 13,831 with no counterexample at any scope from 0 to 6 (the accepted answers, and a few time-outs), and 3,196 whose check has a temporal operator. No parse errors.

| | covers the need | exactly right | mean scope wasted where it covers |
|---|---|---|---|
| **all 45,987 rows** | | | |
| constant 2 | 92.3% | 33.9% | 0.67 |
| constant 3 | 99.7% | 7.4% | 1.54 |
| count, hi | 99.8% | 5.1% | 3.78 |
| count, lo | 95.1% | 26.0% | 1.40 |
| **the 3,258 rows with no flag** | | | |
| constant 2 | 99.7% | 18.3% | 0.94 |
| constant 3 | 100.0% | 0.3% | 1.93 |
| count, hi | 99.9% (3 rows short) | 37.2% | 1.21 |
| count, lo | 92.0% | 70.8% | 0.25 |

Flags, of the 45,987: FE 41,263 (90%); MULT 18,861 (41%); CL 9,488 (21%); CARD 1,278 (3%); none 3,258 (7%).

Rank correlation of the need with hi: 0.24 over all rows, 0.03 over the unflagged rows. With lo: 0.34.

Where hi falls short of the need: 93 rows in all. 65 of them are two Graphs exercises about connectivity and acyclicity, flagged CL, short by one: a path one longer than the count allowed for, which is the first spike's point about asserted reachability, seen in student answers. 3 are unflagged.

## What I make of it (argued)

- **Why the count does not predict.** Nine rows in ten carry a for-all-exists somewhere, usually in the invariants the check assumes, and then the count is counting the wrong thing. And in the remaining tenth, the need is "the smallest way this answer can be wrong", and a wrong answer written by trial and error is usually wrong in a small way that has nothing to do with the largest shape its formula could describe. Spike 3 found the same from its side with two other numbers: nothing computed from the exercise beat a constant.
- **What the unflagged rows do show.** Where the first spike's theorem applies, a mechanical count over real student Alloy was too small 3 times in 3,258. I have not looked at those three; they are either a rule of mine that is wrong or a construct the flags miss, as the two earlier shortfalls were (containment in a join; multiplicity arrows). Both of those were found by exactly this comparison, so the table is a good instrument for debugging a counter even though the counter is a poor instrument for predicting the table.
- **The 7% is itself the finding I would carry forward.** In hand-written Alloy by students, the class in which "count the named atoms" is a theorem is small. That is evidence for the literature agent's remark in the first spike that a lowering should *keep its output inside* a class with a computable bound, since people writing freely do not stay in one. It is one population (21 exercise sets, novices, short predicates), and the checks' assumed invariants do much of the flagging.
- **For what the note asked** ("whether 'atoms named by the failure' predicts what real errors need, which nobody has checked"): now checked, on this population, with this counter, and it does not. A sufficient scope and a needed scope are different things, and the first spike's theorem is about the first.

## What I did not do

- Look at the 3 unflagged shortfalls, or at any sample of rows where hi is far above the need, to see whether the counter is merely loose or wrong there.
- Count per signature against spike 3's per-signature vectors (its `vec` column); I compared only the uniform scope.
- Weight rows by submissions, or separate first attempts from later ones.
- Anything on the accepted rows, which have no need to compare with, or on the temporal rows.
- A second reader. The two rule changes were made after seeing where the count fell short; the three reports (`report-first-…`, `report-second-…`, `report.txt`) show what each changed. A counter adjusted against the data it is tested on is not independently tested by that data.

## Files

`witness-count/WCount.java` (the counter; its header has the rules), `run.sh` (three JVMs, with the settings spike 3 found necessary on this shared machine; about 45 seconds for all 63,014), `analyze.py`, `report.txt` and the two earlier reports. The request and output files (`req-*.tsv`, `out-*.tsv`, 63,014 lines) hold absolute paths into spike 3's `data/` and are not committed; `run.sh` regenerates the outputs once the requests are rebuilt from spike 3's table, as the first lines of this session's work did (path `data/a4f-models/<stem>/<code>.als`, command index from the `cmd_index` column).
