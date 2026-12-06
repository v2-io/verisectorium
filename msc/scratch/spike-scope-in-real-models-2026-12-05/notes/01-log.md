# Running log

*Appended as things happen. Each entry says what was run and what it showed. Times are from `date`.*

## 2026-12-05 (first session)

**Setup.** Alloy4Fun dataset (Zenodo record 17390557, the October 2025 version, 21 challenge files) downloading into `data/a4f/` (ignored by git). Expert models fetched at the commits the Portus evaluation used (`data/expert/`), plus ARepair, ICEBAR, WatForm's model sets and LLM benchmark.

**Method for Alloy4Fun.** `scripts/a4f_assemble.py` rebuilds each submission as student code plus the root model's `//SECRET` paragraphs. `scripts/Drv2.java` (a worker using the Alloy 6.2 jar directly) computes a key per (command, text of every predicate the command reaches, signature declarations), so that the same predicate text submitted many times is one row. For each row it then re-runs the hidden check at `for 0`, `for 1`, ... `for 8` with no per-signature scopes.

**First surprise (run on Classroom FOL, default bitwidth, overflow allowed).** Seven distinct predicates agreed with the reference at every scope from 0 to 7 and disagreed at scope 8. All seven use `#`:

    inv6  all t : Teacher | (#t.Teaches)>0          reference: all t:Teacher | some t.Teaches
    inv8  all t : Teacher | #(t.Teaches) < 2        reference: all t:Teacher | lone t.Teaches
    inv9  all c : Class | #(Teacher->c & Teaches) < 2
    inv5  some t: Teacher | #t.Teaches > 0

Reading: the default bitwidth is 4, so integers run from -8 to 7. A set of 8 atoms has cardinality 8, which wraps to -8, so `#s > 0` is false of an 8-element set. These are not errors in the predicates; they are what happens when the atom scope reaches $2^{\text{bitwidth}-1}$ and the bitwidth is left alone. (Status: the seven rows are observed; the wrap-around explanation is my reading, checked next by re-running with overflow forbidden and bitwidth scaled.)

Consequence for the method: every sweep now runs two variants per scope. `u`: bitwidth raised so that n can be counted, and Alloy's forbid-overflow option on. `w`: the command's own bitwidth (default 4), overflow allowed, which is what `alloy exec` does by default. The headline numbers use `u`; the difference between `u` and `w` is itself a measurement.

**The lighter JVM flags mattered more than worker count.** The first pools ran 14 JVMs with default GC and JIT threads on 16 cores, and load average went above 60. With `-XX:+UseSerialGC -XX:ActiveProcessorCount=2` the same sweeps ran roughly ten times faster. (Also: my sense of elapsed time was off by a factor of five; everything here is timed by `date`.)

**Second surprise: the forbid-overflow option is not a safe way to get integer-free answers.** I had set the "semantic" variant to forbid overflow (Alloy's `-n`, the GUI's "Prevent overflows"). A Graphs submission, `#(adj - ~adj) = #adj` against the reference `no adj & ~adj`, then showed a counterexample at 3 nodes under forbid-overflow, and none until 4 nodes under wrap-around. In real arithmetic the two predicates are equivalent, so both counterexamples are artifacts. The one at 3 nodes is an instance with 8 edges: `#adj` overflows 4-bit integers, and under forbid-overflow Alloy reports the instance as a counterexample to `s iff o` although `s` and `o` are both false in it. Reproduced by hand with the command line: `specimens/forbid-overflow-spurious.als` (the four results are in its header comment). With `6 Int` there is no counterexample at either scope.

So there are three integer regimes, and they give different answers on the same check:
- `w`: bitwidth as written (default 4), wrap-around allowed. The command-line default.
- `f`: bitwidth as written, overflow forbidden. The GUI default, and what I first called "semantic".
- `u`: wrap-around allowed, bitwidth wide enough to count $n^3$ tuples. This is the one I now use for "is there a real difference at scope n".

Phase A (scopes 0 to 6) had already been started with the first definition; for scopes up to 7 its "u" runs are exactly regime `f`. They are kept under that name, and the integer-using rows are re-run under the new `u`.

**17:44. A hypothesis formed from partial data, written down before the test is run.** Reading the scope-3 and scope-4 rows in the challenges finished so far, the needed scope looks like a sum of two things with different owners:

- a *floor* that belongs to the model and the property, not to the error. In Production line v4, exercise inv10, the empty predicate (`true`) only differs from the reference at scope 3: below that, the other invariants the check assumes make the reference property hold in every instance. In Train Station v2, a student's "no 1-cycles and no 2-cycles" against the reference "no cycles" needs a 3-cycle, but the smallest counterexample has 4 tracks, because the assumed invariants also require an entry track outside the cycle.
- an *excess* that belongs to the error: one more atom than the depth to which a student unrolled a closure by hand, two atoms where `one` was written for `some`, and so on.

Two numbers per exercise need no student at all: `m_true`, the smallest scope at which the check fails when the student predicate is `true` (so: the smallest scope at which the reference can be *false* given what the check assumes), and `m_false`, the same for `false` (the smallest scope at which the reference can be *true*). Every wrong answer needs at least min(m_true, m_false).

Prediction H1, to be scored: at least 80% of distinct wrong predicates have minN ≤ max(m_true, m_false) of their exercise, and in most exercises no wrong predicate needs more than max(m_true, m_false) + 1. If that holds, a number computable from the model alone (the scope at which each constraint first becomes both satisfiable and violable given the others) predicts the scope its errors need.

**18:03. A measurement bug found and fixed before any number was reported.** Rows where my re-run of the original command had no recorded result (56 of the first 35,000) turned out to be lines lost in parsing. The glucose solver is native code and prints a line of its own on standard output after each solve; its output buffer can be flushed mid-line, and the worker's next JSON line then arrives glued to the tail of that chatter. My collector had been dropping any line that did not start with `{`. `scripts/rawio.py` now finds the JSON wherever it sits in the line, and every script reads raw output through it. After the fix the re-run agrees with the platform's recorded verdict on every row collected so far. Nothing needed re-running: the raw files had the lines all along.

**18:03. Read the first spike** (`02-what-forces-size.md`, `README.md`, `DEBRIEF.md`, whole) only after `notes/02-account-before-spike-1.md` was written. (One slip to own: I ran `git add -N .` inside the first spike's directory by reflex while listing it. I checked `git status` and `git diff --cached` straight after: it staged nothing, since everything there is tracked or ignored.)

**18:13 to 19:22. The rest, in order.**

- Phase A finished for all 19 static sets. A chained script then ran: the integer-using rows again under wide integers; the two temporal sets on a grid of scope 0 to 4 by 1 to 12 steps; a final per-signature lowering for every row (the first version skipped abstract signatures, which undercounted atoms). The planned scopes 7 and 8 for all accepted rows were too slow (unsatisfiable instances at scope 8 often ran to the time limit), so I killed that phase and re-ran it in random order as a sample, stopped at 19:22 with 4,242 rows done.
- Expert models: every check at its authored scope; the 80 distinct failing ones shrunk; 280 passing ones raised by 1 to 3. I stopped the remaining 69 heavy `run` commands (TransForm, weak_atomics) at 18:13 to free the machine; they are not used in any finding.
- Mutants: generated at 18:14 (24 per file, seeded), run in random order by two pools, stopped at 19:22 with 4,211 of 7,509 requests done.
- A commit I made at 18:14 held 24 MB of per-row tables. It was still the unpushed tip, so I amended it (twice: the first amend with a pathspec put the files straight back) and the tables are now ignored. `runs/a4f-rows.csv.gz` is the committed form.
- My first mutant restart left two pools appending to one output file for about a minute (a `kill` that matched two process ids failed). The report takes the smallest failing shift per (mutant, check), so a duplicated line cannot change a result; I did not otherwise check that file for damage beyond every line parsing.
- Three "escapes" in the experts' own models turned out, on reading, to be three different things (README finding 6). I had been about to count them all as one.

**Sources, for a re-run.** Alloy4Fun: https://zenodo.org/records/17390557 (21 JSON files, about 390 MB). Expert models: the repositories and commits listed in `get-expert-models.sh` of https://github.com/WatForm/portus-evaluation (which I read and re-implemented without its `git config --global` line), fetched at those commits; Zave's Chord model from her site (it does not parse under 6.2 after my rewrite and is unused). https://github.com/WatForm/catalyst `model-sets/` (the book models and WatForm's); https://github.com/WatForm/watform-models; https://github.com/kaiyuanw/ARepair `experiments/`. Also cloned and not used: ICEBAR, WatForm's alloy-llm-benchmark (7,427 Alloy files written by language models against reference models; a ready population of machine-written models that I did not get to).

**19:25 to 19:55. The independent read, and after.**

- 19:25: committed the first full version (`c1a6758`) and launched a fresh agent with the two-sentence brief the spike's own brief prescribes. While it read I added nothing to the audited documents and did three things on the side: tested my lower-bound claim on every row (one violation, which led to the 820 altered rows); tested the edge sign on the mutants; ran the address-book model under Alloy 5.1; and parsed the language-model benchmark's score reports.
- 19:36: its report arrived (`de-novo-feedback-1.md`). Eight findings, all accepted. The largest: my time percentage counted one model thirteen times; my "floor" was not a floor; six of 37 escapes were not escapes; "probably one short" contradicted its own table; two late-caught mutants were artifacts of sampling and of a scoring rule.
- 19:37 to 19:48: ran the 3,309 mutant requests the sample had not reached and the 316 unmutated checks at lowered scopes, and rewrote the scoring per shift.
- 19:38: the strengthening attempt on the floor claim: 1,156 reference-mutant sweeps in 98 seconds. It failed (README finding 3; `notes/05`).
- Rewrote README and DEBRIEF, revised `notes/03` and `notes/04`, wrote `notes/05`.

## 2026-12-06

**The cross-model audit.** The coordinator passed on a second audit (`msc/notes/.archive/33-2026-12-06-small-scope-four-spikes.feedback-1.md`). Two things in it about this spike, both checked and both right: 22 rows of the table were student `run` commands and not answers; and my statement that under forbid-overflow "a check and the run of its own negation disagree" was wrong (they agree; two spellings of one condition differ). Fixed the grouping script, dropped the rows, regenerated the reports, corrected the documents and the specimen. `notes/06-corrections-after-the-cross-model-audit.md` has the detail.
