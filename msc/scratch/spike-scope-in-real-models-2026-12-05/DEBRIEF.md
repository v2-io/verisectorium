# Debrief

*To Joseph, 2026-12-05, from the agent that ran the third small-scope spike. Every model shown is a file in `specimens/`, and every result beside it is from that file's log in `runs/specimens/`, re-read while writing this. Counts are from the reports in `runs/`. Where something is my reading and not a run, it says so.*

## The short version

I took every student answer in the Alloy4Fun dataset, and every check in about four hundred models by practiced modelers, and asked of each error: what is the smallest scope at which Alloy shows it?

- For **atoms**, Jackson's hypothesis holds with room to spare. Of 46,087 distinct wrong student predicates, 92% show at scope 2, 99.7% at scope 3, all at scope 4. In models by experts, 86% of failing checks need 3 or fewer of every ordinary signature.
- For **time**, it does not. Of 47 expert checks that fail and have an explicit time or state signature, more than half need 4 or more instants and one needs 13.
- For **integers**, the default settings give wrong answers in both directions at the default scope, and I found the platform telling students that correct answers were wrong.
- A handful of errors do get past the scope their checker used. They are rare (0.27% of what the platform accepted), they sit exactly one scope above it, and there was a visible warning each time: some other error had needed the whole scope.
- One of the escapes is in the sample models distributed with *Software Abstractions*: a check whose comment says "This should not find any counterexample" finds one when `2 Book` becomes `3 Book`.

## Two things about the examples

**An equivalence check.** Alloy4Fun gives the student an empty predicate and an English sentence, and holds back a reference predicate. Its hidden command is `check { stu iff ref }`. A counterexample is an instance on which the student's predicate and the reference disagree. "The platform accepted it" means that command found none at the scope its author gave it.

**A row.** The same predicate text submitted fifty times is one error. I grouped submissions by the text of every predicate the hidden check reaches, and each group is one row: 63,014 rows from 129,672 runs. Each row was re-run at `for 0`, `for 1`, up to `for 6`. My re-run of the platform's own command agrees with the verdict the platform recorded on every row.

## 1. The base rate for atoms

| smallest scope with a counterexample | 0 | 1 | 2 | 3 | 4 | 5 or 6 |
|---|---|---|---|---|---|---|
| distinct wrong predicates (19 exercise sets, no mutable state) | 1,501 | 25,358 | 15,651 | 3,442 | 135 | 0 |
| cumulative | 3.3% | 58.3% | 92.2% | 99.7% | 100% | |

Scope 0 is the empty universe: `all` is true of it and `some` is false, which already separates a good share of wrong answers from their reference. If instead of the scope you count atoms (lower each signature separately until the counterexample goes away), 70% of the errors that need any atom need 3 or fewer in total and the most is 10.

## 2. An error that got through

`specimens/a1-unrolled-closure-escape.als`. The exercise: "all states are reachable from an initial state". The student's answer is verbatim.

```alloy
sig State { trans : Event -> State }
sig Init in State {}
sig Event {}
pred stu { all s : State | s in Init.trans[Event]
                             + Init.trans[Event].trans[Event]
                             + Init.trans[Event].trans[Event].trans[Event] }
pred ref { let ts = {s1,s2:State | some e:Event | s1->e->s2 in trans} |
           all s:State | some i:Init | s in i.^ts }
```

| command | result |
|---|---|
| `check { stu iff ref } for 3` (what the platform ran: the default) | UNSAT: accepted |
| `check { stu iff ref } for 4` | SAT |
| `check { stu iff ref } for 4 but 1 Event` | SAT |
| `check { stu iff ref } for 8 but 3 State` | UNSAT |

How to read it. `trans` is a three-column relation: state, event, next state. `Init.trans[Event]` is "the states one step from an initial state by any event". The student wrote out one step, two steps, three steps, where the reference uses `^` (one or more steps). With three states, anything reachable is reachable in three steps, so the two agree. A fourth state, four steps out, is reachable and is not in the student's set. The last row shows it is the number of *states* that matters: eight events and three states still find nothing.

Seven distinct accepted answers to this exercise do this, five to a similar one, one to a third. It is the only mechanism I saw where the person writing the error chooses how large the counterexample is: write out the closure to the depth the checker can see, and the answer is right at every scope that will be tried.

All 37 escapes in the static sets are exactly one scope above what the exercise author wrote. They fall in 9 exercises. In the 8 of those with a single scope number, some *caught* wrong answer had needed the author's entire scope; among the 109 exercises where every caught error fit with a scope to spare, there are no escapes. On this data: if the smallest counterexample you can find to anything needs your whole scope, your scope is probably one short.

The authors seem to have found the same thing. `specimens/a4-accepted-at-2-wrong-at-3.als` is an answer accepted at `for 2` in the first edition of the Courses exercises; in the second and third editions that check runs `for 3`. (That they changed it for this reason is my inference.)

## 3. What makes an error need more atoms: the model's floor, plus the error's own shape

`specimens/a2-floor-from-assumptions.als`, from the Train Station exercises. The student is asked for "the station has no cycles". The check assumes six earlier invariants, among them: there is some entry track and some exit track; an entry is a track with no predecessor; an exit is a track with no successor; every entry track has a speed signal.

```alloy
pred ref { no t : Track | t in t.^succs }
pred stu { all t:Track | t not in t.succs
           all disj t1,t2:Track | t2 in t1.succs => t1 not in t2.succs }
```

| command | result |
|---|---|
| `check { stu iff ref } for 2` | UNSAT |
| `check { stu iff ref } for 3` | SAT |
| `check { assumed implies (stu iff ref) } for 3` | UNSAT |
| `check { assumed implies (stu iff ref) } for 4` | SAT |
| the same `for 4 Track, 1 Signal` | SAT |
| the same `for 4 Track, 0 Signal` | UNSAT |

How to read it. The student rules out a track that follows itself and two tracks that follow each other. A cycle of three passes the student's test and fails the reference: three tracks, and with nothing assumed that is the whole counterexample. Under the assumptions it is not enough. There must be an entry and an exit, and neither can be on a cycle (everything on a cycle has a predecessor and a successor), so a fourth track is needed, isolated, which is both. And an entry must carry a speed signal, so with no signals at all there is no instance.

So the size has two owners. The error's own shape is three atoms. The other atom and the signal belong to the model: they are what any instance needs before this property can be at stake. I measured that second part with no student involved, by asking for each exercise the smallest scope at which the reference can be false under its assumptions, and the smallest at which it can be true. Call the larger of the two the floor. It is 1, 2 or 3 across the 226 exercises. About 80% of all wrong answers need no more than their exercise's floor, 96% no more than the floor plus one, and none more than the floor plus three.

Everything above the floor, in every exercise I read, was one of three things: a path longer than the one written out (above); `one` where `some` was meant, which needs a second element; and two things the formula treats alike that only come apart with a third atom (`Node.adj & Node.(~adj)` for `adj & ~adj` needs an edge into a node and an edge out of it that are not each other's reverse: three nodes).

## 4. Integers

`specimens/a3-count-wraps-at-default-scope.als`. A student's answer, verbatim, recorded by the platform as **wrong**:

```alloy
sig Person { Tutors : set Person, Teaches : set Class }
sig Group {}
sig Class { Groups : Person -> Group }
sig Teacher in Person {}
pred stu { all c: Class | #c.Groups > 0 implies (some t: Teacher | t -> c in Teaches) }
pred ref { all c:Class | some c.Groups implies some Teacher&Teaches.c }
```

| command | result | with overflow forbidden (`-n`) |
|---|---|---|
| `check { stu iff ref }` (default scope 3, default integers) | SAT: "wrong" | UNSAT |
| `check { stu iff ref } for 2` | UNSAT | UNSAT |
| `check { stu iff ref } for 3 but 5 Int` | UNSAT | UNSAT |
| `check { stu iff ref } for 6 but 7 Int` | UNSAT | UNSAT |

How to read it. `#x > 0` and `some x` say the same thing. But `c.Groups` is a set of person-group pairs, and with three persons and three groups it can hold nine. Alloy's default integers are the sixteen values −8 to 7, so nine wraps to −7, which is not greater than zero. The first debrief showed a set of eight atoms wrapping at scope 8; a relation gets there at scope 3. Eight distinct correct answers in three exercises were recorded as wrong for this.

Forbidding overflow fixes this case. It does not fix counting. `specimens/forbid-overflow-spurious.als`, from another student's answer (the exercise: the graph has no edge in both directions):

```alloy
sig Node { adj : set Node }
pred s { #(adj - ~adj) = #adj }
pred o { no adj & ~adj }
```

| command | default | with overflow forbidden (`-n`) |
|---|---|---|
| `check { s iff o } for 3` | UNSAT | **SAT** |
| `check { s iff o } for 4` | SAT | SAT |
| `check { s iff o } for 3 but 6 Int` | UNSAT | UNSAT |
| `check { s iff o } for 4 but 6 Int` | UNSAT | UNSAT |

How to read it. `~adj` is `adj` with every edge reversed, so `adj - ~adj` is the edges with no reverse. The two predicates are equivalent: removing nothing leaves the count unchanged exactly when there was nothing to remove. With enough integer bits Alloy agrees at both scopes. With the default bits, wrap-around invents a counterexample at 4 nodes (sixteen edges count as zero). With overflow forbidden, Alloy returns as a counterexample at 3 nodes an instance with eight edges, in which `s` and `o` are both false, so they do not disagree. I did not find out why; the result is what I can vouch for.

The first debrief said: "Forbidding overflow removes the false alarm and replaces it with a false pass." In its example, yes. Here forbidding overflow creates the false alarm.

How much this matters in practice: of 4,798 integer-using rows the three settings disagree on 10. Small. But all ten are correct answers.

## 5. Time

Student temporal exercises turned out shallow: of 2,726 distinct wrong temporal predicates, 59% have a counterexample of one state, 99% of two, all of three. Those exercises are single formulas ("the trash is eventually emptied") with no machine to step through.

Models by experts are the opposite. I took the 80 distinct checks that fail at the scope their author wrote and lowered each scope number, one at a time, until the check stopped failing:

| after shrinking, the largest scope left on | 0 to 2 | 3 | 4 | 5 | 6 | 7 to 9 | 13 |
|---|---|---|---|---|---|---|---|
| a signature that is not time or state (78 checks) | 51 | 16 | 5 | 2 | 4 | 0 | 0 |
| a time or state signature (the 47 that have one) | 22 | 0 | 5 | 11 | 2 | 6 | 1 |

The book's hotel model is the picture of it. `check NoBadEntry for 3 but 2 Room, 2 Guest, 5 Time` shrinks to `3 but 1 Room, 2 Guest, 5 Time`, and so do the two larger commands in the same file (`... 7 Time`, `... 9 Time`): one room, two guests, three keys, and five instants, none of which can be given up. The sharpest case is a model of snapshot isolation that needs 13 Time with 3 transactions and 2 keys.

So the first spike's table (a claim that *forbids* a path is the expensive kind, because its failure is a whole path) is not a corner case. In models that have time at all, it is the main reason a scope has to be large, and the authors already write `9 State` and `20 Time` where they write `3` for everything else.

## 6. When the number in a scope means something

I raised every atom scope of the checks that *pass* by one, two and three, to look for escapes in the experts' own models. A number of checks changed verdict. Reading them, there are three different things going on, and only one is an escape.

**An escape.** `specimens/b1-addressbook3b-addlocal.als` is `addressBook3b.als` as distributed with the book's models. From it:

```alloy
open util/ordering [Book] as BookOrder
...
fun lookup [b: Book, n: Name] : set Addr { n.^(b.addr) & Addr }
pred init [b: Book]  { no b.addr }
fact traces {
	init [first]
	all b: Book-last | let b" = b.next |
	    some n: Name, t: Target | add [b, b", n, t] or del [b, b", n, t]
}
assert addLocal {
	all b, b": Book, n, n": Name, t: Target |
		add [b, b", n, t] and n != n" implies lookup [b, n"] = lookup [b", n"]
}
// This should not find any counterexample.
check addLocal for 3 but 2 Book
```

| command | result |
|---|---|
| `check addLocal for 3 but 2 Book` (as distributed) | UNSAT |
| `check addLocal for 3 but 3 Book` | SAT |
| `check addLocal for 4 but 2 Book`, `for 8 but 2 Book` | UNSAT |
| `check addLocal for 2 but 3 Book`, `for 1 but 3 Book` | UNSAT |

How to read it. `addLocal` says adding an entry for one name does not change what any other name looks up to. It is false when the other name is an alias for the one being added to: in the counterexample, book 1 maps `Alias0` to `Group0`, book 2 adds `Group0 -> Addr0`, and `Alias0` now reaches an address it did not before. The book shows exactly this (§2.3, fig. 2.13) for the earlier version of the model, and decides it is reasonable behaviour. This later version puts the books in order and says the first is empty. An ordered signature has *exactly* its scope, so `2 Book` is now "the empty book and the one after it", and the failing shape needs a non-empty book *before* the add: three books. More names and addresses do not help (rows 3 and 4). The scope was right for the model it was written for, was carried forward, and the comment went with it.

**A false alarm.** `specimens/b2-ring-election-liveness.als`, the book's ring election: "if the protocol keeps making progress, someone is elected".

| command | result |
|---|---|
| `check AtLeastOneElected for 3 Process, 6 Time` | SAT |
| `check AtLeastOneElected for 3 Process, 7 Time` (as distributed) | UNSAT |
| `check AtLeastOneElected for 4 Process, 8 Time` | SAT |
| `check AtLeastOneElected for 4 Process, 10 Time` | SAT |
| `check AtLeastOneElected for 4 Process, 11 Time` | UNSAT |

With too few instants the election has not finished, and Alloy reports that as a counterexample. Here a scope that is too *small* in one signature produces a failure, and raising another signature makes it too small again. Three processes need 7 instants; four need 11.

**A scope standing in for a declaration.** In `firewire.als` the operations are `sig Op {}` with seven `one sig` members, and `Op` is not abstract. `check NoOverflow for 7 Op, ...` passes. With `8 Op` and nothing else changed it fails; with every other scope raised and `7 Op` kept it passes. An eighth `Op` is an operation no rule mentions. The `7` is doing the work the word `abstract` would do.

These three cannot be told apart from the outside: in each, a check that passes starts failing when a number goes up.

## 7. Errors I planted in the experts' models

The student errors are real but the models are tiny. The expert models are real-sized but come with few known errors. So I made some: change one token in a model (`all` to `some`, `=` to `!=`, drop a `^`), and re-run each check that used to pass, at the author's scope and at every scope shifted from three below it to two above. This ran in random order and I stopped it at 56%, so it is a sample.

| the smallest shift at which a check catches the mutant | mutants |
|---|---|
| three below the author's scope | 157 |
| two below | 98 |
| one below | 121 |
| only at the author's scope | 64 |
| **one above** | **13** |
| **two above** | **3** |
| never from three below to two above (the mutant has instances) | 1,255 |
| never, because the mutant has no instances at all at that scope | 113 |

Three things in that table.

Of the 456 planted errors that some check catches, 16 need more than the author's scope: 3.5%, against 0.08% for the students. Fourteen of the 16 are in models with explicit state or time (the other two are in a model whose scopes are all `exactly`), and 11 of them under a bare `for 3`, which gives the model three states to work with. This is section 5 again from the other side: where the author gave time a small number, errors get through.

113 planted errors made the model contradictory, so that it has no instances at the author's scope and every check on it passes. No scope shows that. A `run` does.

And two thirds of the planted errors were caught by nothing at any of the six scopes. I did not find out why (many will be changes that make no difference, or that no check looks at), so the 3.5% is a fraction of the errors that were caught, not of the errors that exist.

## 8. Against the first spike's taxonomy

`notes/03-against-spike-1.md` has this in full. In short: of its five kinds of growth (atoms written into the claim; fan-out multiplied down a chain; a successor rule generating $2^k$; a tower; no finite instance), the first is the only one I found in what people actually wrote, and it stays between 3 and 6. Its point that a forced atom inflates nothing unless something keeps it apart is what the floors show. Its polarity table predicts where real models are large. What it treats lightly and the data make central: time; the floor as a number you can compute before any error exists; and an error fitted to the scope by its author.

## 9. What I would take from this for a language that lowers to Alloy (my judgment, not a measurement)

A lowering knows what each signature is *for*, which is exactly what the scope number does not say. The data suggest four kinds, each needing different treatment:

- **Ordinary entities.** Small scopes are adequate on this evidence: 3 catches 99.7% of student errors, and 4 all that I found. One cheap warning would have flagged every exercise that leaked: say so whenever the smallest counterexample to anything needs the whole scope. And the floor of each constraint (the smallest scope at which it can be both true and false given the others) is computable with two runs per scope and says below what scope a check on it cannot mean anything.
- **Time.** Not covered by a small number, and the number that is enough depends on the other scopes. This is where the first spike's "way back in" (say it one step at a time) and Alloy 6's unbounded steps earn their place.
- **Integers.** Either keep `#` out of what is emitted, or set the bitwidth from the scope so that the largest relation can be counted. Neither of Alloy's overflow settings makes a too-small bitwidth safe.
- **Enumerations and anything else whose size is a fact about the model.** Emit them as facts (`abstract`, `one sig`), not as scopes, so that raising a scope can never change what the model says.

And one thing about people, which a language cannot fix but a checker can use: a scope is public. An answer can be written to it.

## What I would not lean on

- The student models are small and each error is one predicate. Nothing in them tests a model with many interacting constraints, and nothing tests models a program wrote.
- "No counterexample through scope 6" for 13,815 accepted answers is that and no more.
- The shrunk scopes in section 5 are the result of lowering numbers in the order they were written. A different order could trade one signature against another.
- Time and state signatures were recognized by their names.
- The older models had to be rewritten to parse under Alloy 6. I did not check that each still means what its author's Alloy made it mean.
- Section 9 is advice from one evening's data.
