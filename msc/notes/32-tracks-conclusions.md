# Udon, don, Chikara, verisectorium: the conclusions

> [!NOTE]
> The distilled plan from `32-2026-12-01-four-tracks-and-an-order.md`, beside this file. That note has the background, who said what, which sources are current and which superseded, what was read and not read, and the reasoning behind each point. This one has only where it landed. Written 2026-12-01 by the same Claude Fable 5.2 session, at Joseph's request. A proposal: nothing here has been built or run, and he had not read it when it was filed.

## The four things

They are not four projects of the same sort. Each does one job for the others.

| | What it is | Its job |
|---|---|---|
| **Udon** | A prose-first notation; a text is read into a tree of elements, attributes and text | How content is written, and what makes two texts the same content |
| **Chikara** | A modeling language (working name), in any syntax at first and in udon later | Where kinds, what they contain and point at, rules, and what each reader requires are declared; the one source that is lowered to Alloy, OCaml, diagrams and spec outlines |
| **Don** | A udon document store ("logical udon") | Holds every version written and the record of what was done; computes the state and everything read from it; decides when each reference is reached through |
| **Verisectorium** | A way of keeping a body of work true and readable under many arriving minds | The model is the source of the requirements below. The engine is one library of kinds and questions written in Chikara and run on don |

Don and Chikara have no repository or file of their own yet.

## The principle

1. What is written is immutable versions of things that have identity.
2. Everything done, or computed and then written down, says what it relied on, and speaks only for that.
3. How anything stands is computed from those two wherever it can be, in place of being simply asserted. Where it has to be asserted, the assertion is itself a thing done, on record.
4. Rest is said per reader.

Line 2 is the one all four share. A check of a piece, a reference resolved early and written into a document, a file generated from a schema, and an assembled outline are each a recorded result that goes silent when what it relied on changes.

Two stated limits. For something outside with no version, nothing announces that it moved, so staleness is judged by how likely it is to have changed and how long that use can afford it. And evidence against a piece is deliberately not silenced by a rewrite: it stays as a question on the piece until something other than the repairer answers it.

## The shared base

Four things are declared, two are recorded, and the rest is computed.

| | What | Fields |
|---|---|---|
| Declared | a **kind** | its fields (the questions that can be asked of a piece of that kind), each marked found out or decided; which of them decide whether the piece is right; what it contains and what it points at, with how many |
| Declared | a **rule** | a statement that is true or false of a state |
| Declared | an **outline's requirements** | who the reader is; which slots it includes; what it requires of each kind, each requirement marked blocking or only shown; an order; a size limit; who may see it |
| Declared | an **outside thing** | where it is; its version if it has one; if not, its expected rate of change and, per use, how long staleness can be afforded |
| Recorded | a **version** of a piece | its content, identified by content; which piece it is a version of |
| Recorded | a **thing done** | who or what; about exactly what (piece, version, part); by what method; what it relied on; and either an outcome (found out) or what was actually done in deciding, in whose located words (decided) |

Also recorded, and kept open against a piece and not a version: a **question** put to it.

**The record** is ordered and only added to. Work is done off to the side, in steps that can be rewound or abandoned, and rejoins as one logical step. What was found out off to the side stays known after the attempt is abandoned, because it is about versions.

**Computed** from the record: the state as of any point; what has piled up and what is waiting on someone; how each piece stands; how much rests on each piece; and where the work is unsettled for each reader. Two things unsettle: something relied on has since moved, or something a reader's outline requires as blocking has no answer.

**Gates.** A change is either refused or admitted. A rule is a refusal where the innermost write requires it. Everything else that fails is admitted and shows up as unsettled for the readers whose outlines require it. The outer gates are the outline declarations; there are several, and their requirements need not be nested.

**Constraints on the rule language**, expected and untested: what a rule reads is computable from the rule; no rule is conditioned on how well something stands or on whether the work is settled; more confirmations never lower how a piece stands.

**Left out of the base on purpose:** whose evidence counts and who may decide what. Who did each thing is always recorded.

## The order

| Step | What is built | Shows it worked |
|---|---|---|
| 1 | **The shared base**, written out in a page or two and attacked in Alloy on the ten claims below | each claim holds within a bound, or there is a smallest counterexample and the base changes |
| 2 | **Udon Parts 1 to 3** (core, kernel, syntax) and a parser to a generic tree. Runs beside step 1 | a compliant parser; a kernel form in which two texts can be said to be the same content |
| 3 | **Chikara's static fragment**: kinds, contained shapes, links with counts, whole-state rules and outline declarations, in a throwaway syntax, lowered to Alloy, to OCaml and to the rows of a spec outline | the generated Alloy and OCaml for udon's core agree with the hand-written ones, and udon's Part 1 becomes one source; the two real hand-kept logs (udon's decisions, verisectorium's changes) load, or fail for reasons worth knowing |
| 4 | **Don**: the record and gates of step 1 run over udon documents; the store spec; when each reference is reached through; names kept with history; shapes during a schema change | one hand-kept body of work (udon's spec is the nearest) served from don, with its files as a projection |
| 5 | **The verisectorium engine**: the model's kinds and outline declarations in Chikara, content and record in don | for a real body of work, a true screen of what has piled up, what is waiting on whom, and where it is unsettled for each reader |

How the steps relate:

- **Step 2 depends on nothing else.** Reading text into a tree needs no schema, no store and no resolution.
- **Step 3 can start before step 1 ends.** It needs only what a state and a rule are. It must define a model over a record from the start, even while only the single state is implemented.
- **Chikara's models, in order:** udon's core (the smallest real model, with a known answer in two notations); then the record the two hand-kept logs already instantiate; then one real set of outline declarations.
- **Chikara moves to udon syntax** once udon's Parts 1 to 3 are pinned. Udon's Part 4 (schema) is then Chikara written in udon, with dense rule expressions in code fences.
- **The bootstrapping loop:** udon's spec is kept by hand as a verisectorium throughout. Step 3 makes its Part 1 one source, step 4 serves it from a store, and step 5 gives it the engine it already follows by hand. Each step should retire one hand-kept thing; that is an aspiration to check each step against, not a rule.

## The ten claims for step 1

Fixed in advance, so the attack does not grow the vocabulary. Nothing is added to the base that none of these forces.

1. The state is a function of the record.
2. With nothing owed conditioned on standing, whether the work is settled has a definite answer; with one such condition there is a small counterexample.
3. A confirmation never makes anything newly unsettled.
4. What is unsettled about a set of pieces depends on nothing outside what the set relied on.
5. Two attempts off to the side, neither of which read what the other changed, can both rejoin, in either order, to the same state.
6. A question put by evidence against a piece is not closed by a rewrite, and is closed only by something other than whoever made the repair.
7. A reference reached through early, with its result recorded as something that relied on what it read, is silent exactly when something it read has changed.
8. A rename, recorded as a fact, leaves every lookup's result unchanged.
9. A fact admitted at a point is never refused by a rule introduced later; it can only show up as unsettled.
10. Two outlines over the same pieces, with different requirements, are each at rest or not independently, and a requirement marked "shown" never keeps either from rest.

Claims 1 to 5 were shown in an earlier form by two formal builds in November 2026, under rules that have since changed, so they are re-runs. Claim 7 is the test of whether a pipeline stage and a gate are one mechanism.

## What the plan does not cover

- **The dynamic side.** Everything above is what is stored and what must hold. It says nothing about rates: how fast material arrives, how fast it is integrated, what sits in between, and how much one reader can take in. Joseph has said the model is as much about those.
- **Where Chikara and don live**, and what they are finally called.
- **Where a change to the declared kinds and rules is itself recorded.** Step 4 cannot avoid it.

## Open

- Whether the earlier formal results survive the current two conditions for being unsettled, and then survive rules declared by an author.
- Whether "found out" and "decided" belong in the base as such, or only the two laws do (one kind of fact is about versions and known everywhere; the other holds while what it rested on holds).
- Whether "contained by exactly one" is a fact of what a contained thing is, as in udon's tree, or a rule a state can break.
- What a reader is: a person, a role, a task or a moment.
- How large step 1 really is.

**What would show this wrong.** One of the ten claims holding only under the November wording. A real body of work whose outer gates cannot be written as outline declarations. A recorded result that stays valid after what it relied on has changed, other than under the stated exception. Step 3 needing something from step 1 that cannot exist before don does.
