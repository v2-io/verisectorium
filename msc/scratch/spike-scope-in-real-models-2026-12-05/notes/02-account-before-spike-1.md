# My account of what I see, written before reading the first spike

*Left as written, as a record of what I thought before reading the first spike. Two things in it did not survive the independent read of this spike: calling max(m_true, m_false) a "floor" (it is not a lower bound), and saying the rest is "owned by the error" (part of it belongs to the reference). The README's finding 3 is the corrected account.*

*Written 2026-12-05 about 18:00, with phase A (scopes 0 to 6) finished for 17 of the 19 static Alloy4Fun challenges and nothing yet from the temporal challenges, the expert models or the mutants. I have not opened anything in `../spike-small-scope-2026-12-04/` except the brief and the literature report. Numbers here are interim and are superseded by the README; the account is what this file is for.*

## What I am primed by

The literature report (its §7 and §9.4) had already told me that the sources name mechanisms, and had offered "the number of distinct roles atoms must play in a witness" as a unit. So the convergence below with that idea is weak evidence at best. What is mine is the decomposition into floor and excess, the three integer regimes, and the reading of the specific rows.

## 1. The needed scope is a sum of two parts with different owners

For a wrong predicate S against a reference O, checked under assumptions P (facts, plus the other invariants the hidden check assumes), the scope needed is the size of the smallest instance of P in which S and O disagree. Reading rows, that size splits:

- **Floor: owned by the model and the property.** Two numbers per exercise that involve no student: `m_true`, the smallest scope at which O can be false under P, and `m_false`, the smallest at which O can be true. No wrong answer can show below min(m_true, m_false), and a wrong answer that errs in only one direction cannot show below that direction's number. In the 226 exercises, m_true is 0, 1, 2 or 3 and m_false is 0 or 1. The floor is above 1 exactly where P is demanding: an exercise that assumes "every signal belongs to one track, entries have speed signals, tracks form no cycles" has no small instances in which its own property fails.
- **Excess: owned by the error.** How much more than the floor a particular wrong answer needs. Interim distribution over 20,117 distinct wrong predicates, excess taken against max(m_true, m_false): -2 or -1 for 17%, 0 for 61%, +1 for 19%, +2 for 3%, +3 for 0.1% (24 rows). Nothing above +3.

## 2. What produces excess, from reading every exercise that has rows at +2 or more

All of it is one thing seen four ways: the two formulas agree on every instance in which some set of *roles* is played by too few distinct atoms, and a counterexample needs one atom per role.

1. **Chain length.** O speaks of paths of any length (`^`, `*`), S of paths up to k. A counterexample needs a path, or a cycle, of length k+1.
   - Graphs, acyclic. S: `all x, y : Node | x->y in adj implies y->x not in adj`. O: `all n : Node | n not in n.^adj`. Needs a 3-cycle: 3 nodes.
   - LTS, inv4. S: `all s : State | s in Init.trans[Event] + Init.trans[Event].trans[Event] + Init.trans[Event].trans[Event].trans[Event]`. O uses `^`. Needs a state four steps out: 4 states. This one was *accepted* by the platform at its default scope 3.
   - The student can pick k. A student who knows or guesses the scope and unrolls to exactly that depth has written an answer that is correct at every scope the checker tries and wrong at the next one. This is the only mechanism I saw in which the needed scope is chosen by the author of the error.
2. **Roles that coincide when atoms are scarce.** S joins through a whole signature where O joins through one atom, or S quantifies two variables that O forces to be related.
   - Graphs, oriented. S: `no (Node.adj & Node.(~adj))`. O: `no adj & ~adj`. With 2 nodes the two say the same thing whenever they matter; 3 nodes are needed to have an edge into a node and an edge out of it that are not each other's reverse.
   - Trash, inv9. S: `all f,g:File | f->g in link implies g->f not in link`. O: `no link.link`. Needs three files in a row.
3. **Counting thresholds.** `one` where `some` was meant, `lone` where `set` was meant: two elements, plus whatever the element needs around it. Production line v1, Inv1: `all c:Component | one c.parts` against `some c.parts`: one component and two parts, 3 products.
4. **The assumptions' own demands, added on top.** Train Station v2, inv7: S says "no 1-cycles and no 2-cycles", O says "no cycles". The 3-cycle is three tracks; the smallest counterexample has four (measured). My reading of why, from the check's text: it assumes inv1 to inv6, which require some entry track and some exit track, an entry being a track with no predecessor and an exit a track with no successor. Neither can lie on a cycle; one isolated track can be both. Three plus one.

## 3. Integers are a separate axis, and it bites at the default scope

Three regimes give three different answers on the same check (the specimen is `specimens/forbid-overflow-spurious.als`):

- wrap-around allowed at the default 4 bits (what `alloy exec` does): a correct `#c.Groups > 0` is reported *wrong* at the default scope 3, because `Groups` is a relation with up to 9 tuples in it and 9 wraps to -7. Eight distinct predicates in three challenges, all of the form `#x > 0` for `some x`, were recorded as wrong by the platform this way; my re-run under wrap-around reproduces the platform's verdict, and under forbid-overflow they show no counterexample through scope 6. (Their re-run under wide integers was still pending when this was written.)
- overflow forbidden (the GUI default): produced a counterexample to `s iff o` at 3 nodes in which s and o are both false.
- wide integers: neither artifact.

A set's cardinality reaches 8 only at scope 8, but a binary relation's reaches 9 at scope 3. So "raise the scope to be safe" and "use `#`" interact at once.

## 4. What I expect to be different outside this population (guesses, labelled)

- These are single predicates over models with five signatures. Floors are at most 3 here. In a model with a dozen constraints that each demand witnesses, I would expect the floor to dominate, and to be the number worth computing.
- Nothing here has depth. The temporal challenges and the expert models with explicit time will say whether steps behave like atoms.
- Every error here was written by a person looking at an English sentence. An error introduced by a translation step would not be shaped like these.

## 5. What would change my mind

- A population in which excess is routinely large while floors are small: that would make the error, not the model, the thing to characterize.
- Escapes (accepted, then wrong at a larger scope) that are not chain-length cases.
