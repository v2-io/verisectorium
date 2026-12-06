# When a one-step check is a proof, and at what size

*2026-12-05. An argument, by the agent that built the lowering. Corrected after the independent read (`de-novo-feedback-1.md` §1 and §7). The reader re-derived Part 1, re-derived Part 2 for the loop model's five claims and for the scope model's six, and found them right; and showed that the first version's main sentence claimed more for the tool than the tool does. The runs referred to are in `runs/*.step.txt`.*

## What is claimed

For an `always` or `step` claim, the lowering writes checks in the step module (`gen/<model>.step.als`) and gives each a scope it computes. The claim here is:

> If a step check has no counterexample at its computed scope, **and the claim's own words reach at most one atom of each kind past the field values of the moments it names, and survive deleting atoms**, it has none at any scope. And if a claim's `_start` and `_step` checks have none, the claim holds of every run of every finite number of steps, at every size of every kind.

The condition in bold is not something the lowering establishes. It computes the size from the declarations alone: so many field values per named moment, plus a constant. It never reads the claim to see how far the claim reaches. The reader's specimen (`chikara/loop-adv.model.kdl`, the claim `no r.ch'.prev.prev.prev`: no chronica has three earlier ones) is false of any run of four steps, passes its step check at the computed size, passes its liveness search, and passes the whole-run check at three steps. It fails with one more chronica allowed. In the first spike's terms it is the expensive case, a claim that denies a path, and the constant allows a path of one.

After the read the lowering has a crude test of the claim's text (`reaches_past`: a `^` or `*`, two or more fields followed beyond a stepped field, a quantifier of the claim's own, a use of a definition) and its report now says `SIZE NOT ESTABLISHED` for that specimen and never says a size is exact. The first reader then checked that change and broke it too: a claim that applies a map twice with different arguments (`de-novo-1/loop-adv2.model.kdl`, "five particular states are never all different") reaches two atoms past the count, is false, and got the favourable line. So the lowering now gives no favourable line at all. For a model whose rules only forbid it prints `SIZE NEEDS THE CLAIM READ BY HAND`, with whatever its text test noticed; the test is a hint to the person reading, and nothing rests on it. For each claim counted as a proof in `notes/40`, that the condition holds is a reading done by hand, by me and again by the reader.

It has two parts with different standing.

## Part 1: from the step checks to runs of any length (the ordinary induction)

Take any instance of the whole-run module and any run in it. Make one *moment* for each (run, step) pair, with the run's fields at that step as the moment's fields; join each moment to the next step's; mark the first as a start. Every rule of the step module holds of the result, because the step module's rules are the whole-run module's rules with counts weakened and nothing added. Every moment is `whole` (the whole-run module gives every exactly-one field its value). So the `_start` check applies to the first moments and the `_step` check to every consecutive pair, and the claim follows at every step by induction on steps. For a claim about two runs the two moments are at the same step of different runs, or are the same moment; the step checks assume exactly that (`r1 = r2`, or neither is later than the other on one chain).

This part is the standard method (the first spike's point 4). The induction is on paper; no run does it.

## Part 2: why the computed scope is enough (deletion)

A step check fails in an instance that contains: the moments the claim names (for a claim about $n$ runs, $n$ at a start, $2n$ across a step), the values of those moments' fields, and whatever further atom the claim's own words point at (for instance `r.ch'.prev`, the earlier chronica of a named moment's chronica).

Take such an instance, of any size, and delete every atom except those. I claim what is left is still an instance and still fails the check, when the model's rules only forbid:

- **Declarations.** In the step module every count is "at most one" or "any number". Deleting atoms cannot give a field a second value.
- **A rule equating a stepped field with a map applied to fields** (`r.om' = r.law.T[r.om][r.ac][r.w']`). For a kept pair of consecutive moments every atom the rule mentions is a field value of one of them, so it is kept, and the map still holds the same entry. A kept moment whose neighbour was deleted is under no such rule (the rule speaks of a moment and its successor).
- **A rule that forbids a path** (`c not in c.^prev`). Deleting atoms cannot create a path.
- **A rule of the form "if this map gives c, then c's fields are these"** (the two rules of `Hist`). For kept atoms it reads as before.
- **`whole`** is assumed only of named moments, whose field values are kept.
- **The claim's failure** is a statement about named moments' fields being different or absent, and one further atom per kind covers what it reaches beyond them. For ten of the eleven claims that is true of the claim's words alone. For `ChronicaAlternates` it is true only with one of the model's rules (found by the cross-family audit of 2026-12-06; I had miscounted). Its step form speaks of `r.ch.prev`, `r.ch.did`, `r.nxt.ch.prev` and `r.nxt.ch.did`: two chronicae and two actions past the field values, where the count allows one of each. What saves the count is the step rule `r_n.ch = Hist.ext[r.ch][r.ac][r_n.ob]` with `Hist`'s rule that what `ext` gives has that earlier chronica and that action: in any instance of the step module, the next chronica's `prev` *is* `r.ch` and its `did` *is* `r.ac`, both already counted. So the size stands, by an argument that uses the model and not only the shape of the claim. (Run at one more chronica, action and observation, 2026-12-06: none.)

So the count per kind is: one value per chain for each constant field of that kind, one per moment for each stepped field of that kind, and one more. That is the scope the lowering prints. For the loop model's two-run step checks it is 4 moments, 7 states, 5 observations, 5 actions, 9 draws of chance, 3 laws, 5 chronicae, 3 policies.

What this rests on: the general fact that a statement with only "for all" in it, true in a structure, stays true when atoms are deleted (the first spike's point 1; Nelson et al. 2012, which I have not read, only the two debriefs' accounts of it). The step module is built so that its rules are of that kind. That they *are* of that kind is my reading of each generated rule, listed above; the lowering's own test is cruder (it looks for the words `some`, `one`, `iff`, `#`, `{`).

**Where it is not automatic: the scope model.** Its rule for what the history leaves possible builds a set from a witness:

```
r.K' = { l, y | some x | l -> x in r.K and y in l.T[x][r.ac] and r.ob' in l.h[y][r.ac] }
```

Deleting the witness `x` of a kept member breaks the rule. The repair, by hand: after deleting, *recompute* `K` at the later moment from the rule. The recomputed set is no larger. For `KSound` the failure is "the true pair is missing from the later set", which survives the set getting smaller, and its hypothesis is about the earlier set, which is untouched. For `KIsOfTheChronica` the failure is a pair in one run's later set and not the other's; keep that pair's law, state and witness, and it is still in the first after recomputing and still not in the second. So two more atoms per kind suffice there, which is the slack the lowering uses when it sees such a rule. This argument is specific to those two claims. `notes/40` gives the same label to four more (`ReadStateFollowsTheChronica`, `KnownAndReadLeavesOnePair`, `SameStateSameFuture`, `ZeroCouplingIgnoresTheAction`), which I had not argued when I labelled them. The reader redid it for those four: three of them do not mention `K`, so `K` can simply be recomputed after deleting; for `KnownAndReadLeavesOnePair` the failure is a missing true pair or an extra pair, and each survives with its witness kept. I have checked that reasoning and agree. Those four also use definitions (`det`, `reads`, `zero`); each of those is a for-all statement with no "there is" in it (at most one value; no shared observation; equal sets), so it survives deleting atoms.

## What the runs show, and do not

All step checks of the loop model and the scope model report no counterexample at the computed scopes, and each `_live` search finds an instance of the step check's hypotheses. Three sabotaged copies of the models (`chikara/*-sab*.model.kdl`) make a step check fail (see `runs/`). The earlier runs of the same checks at `for 4` (before the lowering computed scopes) also found nothing, which is a little corroboration and not more.

The runs do not test Part 2. A wrong deletion argument would show up only as a counterexample at a scope above the computed one. The reader raised every bound by two: nine of the nineteen step checks finished, all with no counterexample; the loop model's three two-run step checks would not translate at that size (74 atoms, with relations of five columns), and the rest timed out or were not reached. So there is almost no evidence from runs, and the reader's other point stands: every one of the eleven claims also has a direct proof of two or three lines, so their passing shows the computed sizes are consistent with claims known true by other means, and nothing more. The evidence for the size argument is the argument.

A limit of this encoding: a claim about three runs cannot be translated at the size computed for it (75 atoms; the reader ran it). The mechanical route stops at claims about two runs.

## What a step check cannot be made from

- A claim about the existence of a path ("there is a continuation that …"): the `example`s. Those are settled the other way: an instance found is an instance at every larger size.
- A claim whose hypothesis or conclusion is about some later step, unless it is restated as a condition kept at every step. `ChronicaGrows` ("every earlier chronica is in the past of every later one") is the pattern: it is not checked one step at a time, but it follows on paper from `ChronicaExtends` (one step back from the next chronica is this one), which is.
- The claims about `In` (the adaptive scope's items), as written: `In` is witnessed by a `Probe`, which follows a pair along a run. They do not need a step form. One lemma on paper removes the probe from all of them (`45-the-membership-items-as-theorems.md`, the independent reader's route).
