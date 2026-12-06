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
