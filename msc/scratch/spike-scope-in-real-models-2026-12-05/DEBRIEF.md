# Debrief

*To Joseph, 2026-12-05, from the agent that ran the third small-scope spike. Second version: an independent agent read the first (`de-novo-feedback-1.md`) and found eight things wrong with it, most of them places where a headline said more than its data. I accepted all eight; `notes/05-corrections-after-the-independent-read.md` has each one. A day later a second audit, by a different model family, found 22 rows in my table that were not student answers and corrected my reading of the overflow case in section 4; `notes/06-corrections-after-the-cross-model-audit.md` has that. Every model shown is a file in `specimens/`, and every result beside it is from that file's log in `runs/specimens/`. Counts are from the reports in `runs/`. Where something is my reading and not a run, it says so. Nobody but me has read this version.*

## The short version

I took every student answer in the Alloy4Fun dataset, and every check in about four hundred models by practiced modelers, and asked of each error: what is the smallest scope at which Alloy shows it?

- For **atoms**, I found nothing against Jackson's hypothesis. The exercise authors checked at scopes of 2 to 5. Of the 13,852 distinct answers their checks accepted, 31 turn out wrong at a larger scope, each exactly one above the author's, and none of a random third of them shows anything further up to scope 8. The 46,028 errors the platform did catch mostly needed far less than it gave them: 92% show at scope 2.
- For **time**, the picture is different, on thin evidence. Of ten families of expert models that have a failing check over explicit time, four need 4 or more instants, and one needs 13. When I planted errors in expert models, the ones that got past the author's scope were nearly all in models with explicit time or state.
- For **integers**, the default settings give wrong answers in both directions at the default scope, and I found the platform telling students that correct answers were wrong.
- One escape is in the sample models distributed with *Software Abstractions*: a check whose comment says "This should not find any counterexample" finds one when `2 Book` becomes `3 Book`.
- I looked for a number, computable from a model alone, that says what scope its errors will need. Two candidates. Neither beats "use 3".

## Two things about the examples

**An equivalence check.** Alloy4Fun gives the student an empty predicate and an English sentence, and holds back a reference predicate. Its hidden command is `check { stu iff ref }`. A counterexample is an instance on which the student's predicate and the reference disagree. "The platform accepted it" means that command found none at the scope its author gave it.

**A row.** The same predicate text submitted fifty times is one error. I grouped submissions by the text of every predicate the hidden check reaches, and each group is one row: 62,992 rows from 129,635 runs. Each row was re-run at `for 0`, `for 1`, up to `for 6`. My re-run of the platform's own command agrees with the verdict the platform recorded on every row.

## 1. The base rate for atoms

| smallest scope with a counterexample | 0 | 1 | 2 | 3 | 4 | 5 or 6 |
|---|---|---|---|---|---|---|
| distinct predicates that differ from the reference (19 exercise sets, no mutable state) | 1,483 | 25,354 | 15,651 | 3,442 | 135 | 0 |
| cumulative | 3.2% | 58.3% | 92.2% | 99.7% | 100% | |

This table needs one warning, which my first version left out. All but 37 of these 46,065 were caught by the platform, at the scope the exercise author wrote, which was 2, 3, 4 or 5. None of them *could* have needed more. So the table does not show that scope 4 is enough. It shows that caught errors sit well below the scope that caught them. Whether anything needs more is a question about the answers the platform *accepted*, and that is the next section.

Scope 0 is the empty universe in the models that declare no `one sig`: `all` is true of it and `some` is false, which already separates some wrong answers from their reference. These are also trial-and-error submissions against an oracle, so the large share at scope 1 says as much about first attempts as about errors. If instead of the scope you count atoms (lower each signature separately until the counterexample goes away), 70% of the errors that need any atom need 3 or fewer in total and the most is 10.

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

Seven distinct accepted answers to this exercise do this, and one to another exercise. It is the only mechanism I saw where the person writing the error sets how large the counterexample is. (Five more answers do the same in an exercise that tells the student to assume three persons and forbids closure. I counted those as escapes at first. The reader pointed out that they are the answer the exercise asks for.)

**The count.** 13,852 distinct answers were accepted. 31 of them are wrong at a larger scope, in 7 exercises, and they are variants of about a dozen mistakes. Every one is wrong at exactly the author's scope plus one. A random 4,242 of the accepted answers were also run at scopes 7 and 8, and nothing new appeared.

**Is there a warning sign?** Every exercise that leaked was one where some caught error had needed the author's whole scope. I wrote in the first version that this means "your scope is probably one short". The table I cited says otherwise: of 106 exercises with that property, 7 leaked. Of 79 without it, none did. It is a sign worth a second look, and it is wrong fourteen times in fifteen.

The authors seem to have noticed the leaks themselves. `specimens/a4-accepted-at-2-wrong-at-3.als` is an answer accepted at `for 2` in the first edition of the Courses exercises; in the second and third editions that check runs `for 3`. (That they changed it for this reason is my inference.)

## 3. What makes an error need more atoms, and why I could not turn it into a number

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

So part of the size is the error's (the 3-cycle) and part is the model's (what the assumptions demand before any instance exists). I tried to make that into a measurement, and the reader took the first attempt apart, rightly. Here is what is left.

**What can be measured without any student.** For each exercise, the smallest scope at which the reference can be false under its assumptions, and the smallest at which it can be true. Below the first, no answer that is too permissive can be caught; below the second, none that is too strict. The larger of the two is the smallest scope at which the reference could go either way. It is 1, 2 or 3 across the 226 exercises (2 for the one above). I called this "the floor" in the first version. It is not a floor: one wrong answer in six shows *below* it, because an error only needs the direction it errs in to be possible.

**What adds to it.** Three things, from reading the exercises where answers need the most:

- what the check assumes, as above;
- the reference's own inner structure. One exercise asks for `u.suggested = u.follows.follows - u.follows - u`. The right-hand side is empty until there are three users, so even the answer "nobody has suggestions" needs scope 3 to be told from it. That is the reader's example, and half of all the answers that need two more than the measured number are in that one exercise. I had put this down to the errors;
- how far the wrong answer was written out: one more atom than the depth of a hand-unrolled closure, a second element where `one` was written for `some`.

**The attempt to rescue a number.** If the reference's inner structure matters, mutate the reference: change one token at a time (1,037 mutants over 208 exercises), find the smallest scope at which each mutant can be told from the original, and take the largest. That needs no student and should see the second thing above. Then ask how well it predicts what the 45,575 real errors needed:

| scope chosen by | errors it would catch | scope wasted on average |
|---|---|---|
| always 2 | 92.3% | 0.62 |
| always 3 | 99.7% | 1.54 |
| the either-way scope above | 80.1% | 0.18 |
| the reference-mutation scope | 94.5% | 0.69 |
| the reference-mutation scope, plus one | 99.7% | 1.64 |

It is no better than the constant beside it. As a warning that an exercise's scope was too small, it fired on one of the seven that leaked and on none of the 178 that did not.

Why it fails, as far as I can see: there is almost nothing to predict (every need is between 0 and 4), and the errors that need the most are the hand-unrolled ones, whose depth is the student's choice and is not written anywhere in the model. For the exercise in section 2, every mutant of the reference shows by scope 2; the author checked at 3; the answers that got through need 4.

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

How to read it. `~adj` is `adj` with every edge reversed, so `adj - ~adj` is the edges with no reverse. The two predicates are equivalent: removing nothing leaves the count unchanged exactly when there was nothing to remove. With enough integer bits Alloy agrees at both scopes. With the default bits, wrap-around invents a counterexample at 4 nodes (sixteen edges count as zero). With overflow forbidden, Alloy returns as a counterexample at 3 nodes an instance with eight edges, in which `s` and `o` are both false, so they do not disagree.

Two readers narrowed this, and I re-ran their commands. At 3 nodes with overflow forbidden:

| command | result with `-n` |
|---|---|
| `check { s implies o } for 3` | SAT |
| `run { not (s implies o) } for 3` | SAT |
| `check { (not s) or o } for 3` | UNSAT |
| `run { s and not o } for 3` | UNSAT |

The first and last rows are the first reader's, and from them I concluded that a check and the run of its own negation disagree. The second audit added the middle two, which show that conclusion was wrong: a check and the run of its literal negation agree (rows 1 and 2). What differ are two ways of writing the same condition. `s implies o` and `(not s) or o` mean the same thing, and with overflow forbidden Alloy answers them differently. The audit traces this to how the option's published translation handles `implies`; I have not checked that and pass it on as theirs.

The first debrief said: "Forbidding overflow removes the false alarm and replaces it with a false pass." In its example, yes. Here forbidding overflow creates the false alarm.

How much this matters in practice: of 4,798 integer-using rows the three settings disagree on 10. Small. But all ten are correct answers.

## 5. Time

Student temporal exercises turned out shallow: of 2,726 distinct wrong temporal predicates, 59% have a counterexample within one step, 99% within two, all within three. Those exercises are single formulas ("the trash is eventually emptied") with no machine to step through.

For models with a machine in them I turned to the experts' models, and here I have to be careful about what the population is. 80 distinct checks in them fail at the scope their author wrote. Most are not errors that surprised anyone: 27 say `expect 1`, 13 are named `BadSafety` or the like, others sit under a comment saying a counterexample will appear. They are demonstrations, with the scope chosen to show a counterexample the author already knew. What I measured is how much of that scope the counterexample needs, by lowering each scope number, one at a time, until the check stops failing.

My first version then counted checks, and reported that 25 of the 47 with explicit time need four or more instants. The reader counted what those 25 are: thirteen versions of the hotel model, ten checks in one elevator file, and two others. By model family it is this:

| | families |
|---|---|
| have a failing check over an explicit time or state signature (leaving out eventualities) | 10 |
| of those, still need 4 or more instants after shrinking | 4: snapshot isolation 13, elevator 9, view-backing 8, hotel 7 |
| of those, need 1 to 3 | 5 |
| of those, name a state signature the failing check does not need | 1 |
| ordinary signatures: no scope above 3 left after shrinking | 16 of the 23 families that have such a check; the most is 6 |

The book's hotel model is the picture of it. `check NoBadEntry for 3 but 2 Room, 2 Guest, 5 Time` shrinks to `3 but 1 Room, 2 Guest, 5 Time`, and so do the two larger commands in the same file (`... 7 Time`, `... 9 Time`): one room, two guests, three keys, and five instants, none of which can be given up.

So: four families, which is not much. But it points the same way as two other things here that do not depend on it. The escapes I planted (section 7) are nearly all in models with explicit state or time. And every check in the experts' models that changed its verdict when I raised its scopes (section 6) is in such a model. That is what the first spike's table predicts (a claim that *forbids* a path is the expensive kind, because its failure is a whole path), and the authors write as if they know it: where a check names a time signature, that signature usually gets the largest number in the command.

One caution about shrinking, also the reader's. A check for "something eventually happens" over a fixed number of instants shrinks all the way to one instant, because it fails when time runs out. That is not a small counterexample to anything. Four such checks are flagged and left out above.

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

How to read it. `addLocal` says adding an entry for one name does not change what any other name looks up to. It is false when the other name is an alias for the one being added to: in the counterexample, book 1 maps `Alias0` to `Group0`, book 2 adds `Group0 -> Addr0`, and `Alias0` now reaches an address it did not before. The book shows exactly this (§2.3, fig. 2.13) for the earlier version of the model, and decides it is reasonable behaviour. This later version puts the books in order and says the first is empty. An ordered signature has *exactly* its scope, so `2 Book` is now "the empty book and the one after it", and the failing shape needs a non-empty book *before* the add: three books. More names and addresses do not help (rows 3 and 4). The scope was right for the model it was written for, was carried forward, and the comment went with it. (The older models had to be rewritten slightly to parse under Alloy 6, so I also ran this file untouched under Alloy 5.1: the same two results.)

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

The student errors are real but the models are tiny. The expert models are real-sized but their failing checks are demonstrations. So I made some errors: change one token in a model (`all` to `some`, `=` to `!=`, drop a `^`), and re-run each check that used to pass, at the author's scope and at every scope shifted from three below it to two above. A result at a shifted scope counts only if the untouched model passes the check there.

| the smallest shift at which some check catches the mutant | mutants |
|---|---|
| three below the author's scope (the lowest tried) | 228 |
| two below | 168 |
| one below | 218 |
| only at the author's scope | 120 |
| **one above** | **17** |
| **two above** | **7** |
| never from three below to two above (the mutant has instances) | 1,540 |
| never, because the mutant has no instances at all at that scope | 167 |

Three things in that table.

Of the 758 planted errors that some check catches, 24 need more than the author's scope: 3.2%. They come from six model families (an e-health model in several copies accounts for 12), and all but 2 are in models with explicit state or time. Sixteen are under a bare `for 3`, which gives the model three states to work with. This is section 5 from the other side: where time gets a small number, errors get through.

167 planted errors made the model contradictory, so that it has no instances at the author's scope and every check on it passes. No scope shows that. A `run` does.

And two thirds of the planted errors were caught by nothing at any of the six scopes. I did not find out why (many will be changes that make no difference, or that no check looks at), so the 3.2% is a fraction of the errors that were caught, not of the errors that exist.

(The first version of this section reported a 56% sample and compared its rate with the students'. The reader showed that two of the sixteen late catches then listed were artifacts of the sampling and of my scoring rule. I ran the remainder, fixed the rule, and dropped the comparison: the two rates are not built the same way.)

## 8. Models a machine wrote

I did not run this; I read it from someone else's results. A WatForm benchmark has language models write Alloy models from English descriptions and compares each with a reference at scopes 1 to (mostly) 5. Of the 193 pairs where their tool reports a difference, the smallest scope showing it is 1 for 135, 2 for 36, 3 for 14, and 4, 5 or 6 for 8. That is 4% first differing at scope 4 or more, where the student errors have 0.3%, and most pairs were not looked at beyond 5. Five of the eight are one reference model. It is a different measurement (whole models, their tool, their notion of scope, which I did not check), so I would not put the two percentages side by side for more than this: the one population here that was not written by a person by hand is also the one with the heaviest tail.

## 9. Against the first spike's taxonomy

`notes/03-against-spike-1.md` has this in full. In short: of its five kinds of growth (atoms written into the claim; fan-out multiplied down a chain; a successor rule generating $2^k$; a tower; no finite instance), the first is the only one I found in what people actually wrote, and it stays at 6 or under. Its point that a forced atom inflates nothing unless something keeps it apart is what the exercises with a larger either-way scope show. Its polarity table predicts where the expert models are large. What it treats lightly and these populations bring forward: time, and an error fitted to the scope by its author. And one sentence of its debrief does not survive: forbidding overflow does not only trade a false alarm for a false pass; it can create a false alarm (section 4).

## 10. What I would take from this for a language that lowers to Alloy (my judgment, not a measurement)

A lowering knows what each signature is *for*, which is exactly what the scope number does not say. The data suggest four kinds, each needing different treatment:

- **Ordinary entities.** Small scopes are adequate on this evidence, and I could not improve on a constant: scope 3 shows 99.7% of the student errors I found, and scope 4 all of them. Below the either-way scope of a constraint a check cannot catch errors in one of the two directions at all, and that scope costs two runs per scope to compute; it is worth knowing as a minimum, and it is not a recommendation.
- **Time.** Not covered by a small number, and the number that is enough depends on the other scopes. This is where the first spike's "way back in" (say it one step at a time) and Alloy 6's unbounded steps earn their place.
- **Integers.** Either keep `#` out of what is emitted, or set the bitwidth from the scope so that the largest relation can be counted. Neither of Alloy's overflow settings makes a too-small bitwidth safe.
- **Enumerations and anything else whose size is a fact about the model.** Emit them as facts (`abstract`, `one sig`), not as scopes, so that raising a scope can never change what the model says.

Two more, which are about checking and not about scope. Run the facts alone beside every check: 7% of my planted errors made the model empty, and nothing else shows that. And a scope is public: of the 31 student answers that got through, 8 were written out to exactly the depth the checker could see.

## What I would not lean on

- The student models are small and each error is one predicate, submitted by trial and error. Nothing in them tests a model with many interacting constraints.
- "No counterexample through scope 6" for the accepted answers is that and no more.
- The time result is four model families.
- The shrunk scopes in section 5 are the result of lowering numbers in the order they were written. A different order could trade one signature against another.
- Time and state signatures were recognized by their names.
- The older models had to be rewritten to parse under Alloy 6. I checked one of them against Alloy 5.1 and no others.
- The three "things that add" in section 3 are what I saw when I read the exercises with the largest needs. They are a description. Nothing here tests them as a classification.
- Section 10 is advice from one evening's data.
