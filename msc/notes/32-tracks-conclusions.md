# Udon, don, Chikara, verisectorium: the conclusions

> [!NOTE]
> The distilled plan from `32-2026-12-01-four-tracks-and-an-order.md`, beside this file. That note has the background, who said what, which sources are current and which superseded, what was read and not read, and the reasoning. This one has only where it landed. Written 2026-12-01 by the same Claude Fable 5.2 session, at Joseph's request.
>
> Revised later the same day after a fresh agent's read of the first version (`32-tracks-conclusions.feedback-1.md`), which found framing the first version had missed. What changed is listed in the dated section at the end of note 32. A proposal: nothing here has been built or run, and Joseph had not read it when it was filed. The purpose statement and principles 1 and 3 are readings of his words gathered across a year by search; he may have moved on from any of them.

## What it is for

A mind arriving cold, with a bounded context, is handed the true things it needs with how far to trust each, and adds to them at about the price of writing prose.

That sentence is a synthesis, not his. It is put together from what he has said each part is for: a verisectorium as "a *solution to 100% agentic turnover in highly complex creation project*"; udon as a notation "we are trying to optimize specifically for agents"; a store where "what are the TODOs for spikes" resolves to "the right thing" at any level of file layout; and his three objectives for the tooling (get a mind to the locus of action; keep its thinking "in the *domain of the problem*, not the tooling"; prevent the easily preventable errors).

Everything below is in service of it, and a step that leaves an arriving mind no better off has not worked, whatever else it shows.

## The four things

| | What it is | What it is for | What it has to supply to the others |
|---|---|---|---|
| **Udon** | A prose-first notation; a text is read into a tree of elements, attributes and text | Structure at the price of prose. If recording something costs more than a sentence, minds write the sentence | When two texts are the same content |
| **Chikara** | A modeling language (working name), in any syntax at first and in udon later | A thing is said once, loosely at first, and the rest is derived: checks, types, diagrams, the scaffold of a hand-kept store | What a kind, a rule and a gate are; how a model changes while things written under its earlier form still stand |
| **Don** | A udon document store ("logical udon") | A thing is asked for by name and the right content comes back, at whatever stage of file layout it has reached, assembled for the one asking | Names that keep resolving; every version written; the record; everything computed from them |
| **Verisectorium** | A way of keeping a body of work true and readable under many arriving minds | Keeps what is handed over true, small, and safe to add to | The model is one library of kinds and questions; its practice is where most of the requirements above were learned |

Don and Chikara have no repository or file of their own yet.

## The principles

1. **A thing is called by one name from the start.** What the name reaches may change form and gain structure without the name changing.
2. **What is written is immutable versions of things that have identity.** Declarations (kinds, rules, what a reader requires) are among them.
3. **Nothing has to be declared before it can be written.** What is undeclared, or does not conform to what is now declared, is admitted and shown.
4. **A recorded result says what it observed of what it relied on, and speaks only for that.** Whether a later change is a change for it is computed where there is a normal form, and judged where there is not; the judgment is itself recorded.
5. **How anything stands is computed from those wherever it can be,** in place of being simply asserted. Where it has to be asserted, the assertion is itself a thing done, on record.

What each one is doing:

- **1** is his norm for how these things actually grow: a to-do list is first only called "the project's TODO", then is a loose markdown file, then loose udon, then schema-controlled, then split into several files, then a directory, then one record per file, "*without changing how it's called / communicated*". It is also what a rename and a moved file need. A store in which a name stops working when the layout changes has failed at the thing it is for.
- **2**, with declarations included, makes a change to the model the same sort of event as a change to a piece. A check answered a question as the kind defined it that day.
- **3** is why markdown and KDL now and udon later, or any syntax now and udon later, are the principle at work and not workarounds. It is also what a schema change looks like from inside: pieces written under the old form are still there, are shown as not yet conforming, and can be counted.
- **4** replaces the first version's "speaks only for what it relied on". That was true and too coarse. The one tool that has run it (below) silenced about forty checks for each one a change actually bore on.
- **5** is unchanged.

Two limits. For something outside with no version, nothing announces that it moved, so staleness is judged by how likely it is to have changed and how long that use can afford it. And evidence against a piece is deliberately not silenced by a rewrite: it stays as a question on the piece until something other than the repairer answers it.

A gate can still refuse. Principle 3 says only that being unfinished, undeclared or not yet conforming is never by itself the reason.

## What the one real run showed

vsect 0.1 was built on 2026-10-30 on git and markdown and used on the mathematical theory for a sprint of parallel agents. It bound each check to the exact versions it read, so it ran principle 4 in its coarse form. Its store is still live. The totals are from running it on 2026-12-01; the other figures are as the feedback file reports them from the tool's own flow review, which I did not read.

- 2,259 events on 1,234 records. 94 records have a check recorded; 6 hold now; 336 checks have lapsed and 223 rewordings wait for a second mind. (The store has stood largely untouched for a month, so this is what one sprint left, not a steady state.)
- Of about 120 lapsed checks a confirmer went through, 3 had actually been touched by the change.
- Checks recorded by the mind that made the change: 116 confirmed, none broken or narrowed. Checks by another mind: 88 confirmed, 22 broken, 43 narrowed.

Three things follow.

- **Sameness is for a use.** What made the coarse rule payable in the tool were two things: a record of what a check actually read of what it relied on, and a recorded judgment that a change was not a change for that check. Udon's kernel form is the case where that judgment can be computed. Everywhere else it is a judgment by a second mind.
- **The rates are what the rule does when it runs.** Lapsing outran confirming. A store that lapses strictly, with no account of how much checking there is to go round, reports honestly that almost nothing is checked.
- **Who checked cannot be ignored when reading how a piece stands.** Whose evidence counts stays out of the base. But any reading of standing that counts confirmations without separating the maker's own from another mind's is mostly reporting the maker's word.

## Three levels, not one base

The first version put these in one table. They are three things, and each of the four above needs a different one.

**What any model is** (Chikara's subject):

| | |
|---|---|
| a **kind** | its fields; what it contains and what it points at, with how many |
| a **rule** | a statement that is true or false of a state |
| a **gate** | the rules it requires for a change to be admitted, or for a state to count as settled for some purpose |
| a **shape during change** | "old or new" is what is accepted while a kind is changing; "old and not new" is what remains to bring over |

Every one of these is itself written, has versions, and may be absent.

**What any store keeps** (don's subject):

| | |
|---|---|
| a **name** | bound to a thing, with the history of what it was bound to; keeps resolving through renames and changes of layout |
| a **version** | one written state of one thing, identified by content |
| the **record** | ordered and only added to; work is done off to the side, can be rewound or abandoned, and rejoins as one logical step |
| a **recorded result** | what it was about, what it observed of what it relied on, and its outcome |
| a **sameness judgment** | that two versions do not differ for a named result |
| an **outside thing** | where it is; its version if it has one; if not, its expected rate of change |
| computed | the state as of any point; which results still speak; what fails which gate |

**What a verisectorium adds** (a library written in the first, kept in the second):

| | |
|---|---|
| two kinds of answer | found out, standing by evidence; decided, standing by whoever is behind it, with what was actually done in deciding and in whose located words |
| a thing done | a recorded result that also says who or what did it and by what method |
| a canonical outline | a gate for a reader: who the reader is; what it includes; what it requires, each requirement blocking or only shown; an order; a size limit; who may see |
| a question | put to a piece by evidence against it; outlasts a rewrite |
| bringing in | a source accounted for in full; a decision for each chunk |
| four readings | what has piled up and what is waiting on whom; how each piece stands; how much rests on it; where the work is unsettled for each reader |
| rest | said per reader: nothing that reader's outline requires as blocking is unsettled |

Udon's own core, the smallest real model, uses only the first table.

One placement is a lean and decides how large don is: I have put "a recorded result with what it observed" in the store, because a generated file and a resolved reference obey it with no verisectorium in sight, and "who, by what method, found out or decided" in the library. If the whole of a thing done belongs to the store, don is most of the engine.

Left out at every level on purpose: whose evidence counts and who may decide what. Who did each thing is always recorded.

## The order

The five rows are what needs what. They are not five phases to finish in turn. His own description of these efforts is a spiral: one advances a little, which lets the next advance, which helps the first. So the plan is a thin pass through all five on one real body of work, then a thicker one.

| Layer | Needs | Thinnest first slice | Shows it worked |
|---|---|---|---|
| 1. **The model and store levels, written down** | nothing | A page or two: the first two tables above, with the principles. No verisectorium terms in it | Replayed against records that exist (the vsect 0.1 store, udon's decision log, verisectorium's change log): does it say what those records needed said, and what they recorded that never mattered? Then Alloy on the claims below |
| 2. **Udon Parts 1 to 3** and a parser | nothing | One statement of the core in place of three; a kernel form | A compliant parser; two texts can be said to be the same content |
| 3. **Chikara** | 1 | Udon's core as a model, lowered to Alloy and OCaml; one real verisectorium's kinds and outlines as a model, lowered to the files a hand-kept store needs (outline, kinds, templates); one change to a kind, written as versions | The generated Alloy and OCaml agree with the hand-written ones; an agent can be pointed at the generated scaffold and work; the change shows what does not yet conform, with a count |
| 4. **Don** | 1, 2, 3 | One named thing (a project's to-do list or lexicon) that resolves to the right content at each stage of the layout it grows through, with its record beside it | The name never had to change; an arriving agent asks by name and gets what it needs |
| 5. **The verisectorium engine** | all | The four readings computed for that one body of work | They are true, and a mind arriving cold is better off for them |

Four things about building it:

- **Layer 2 depends on nothing else** and can proceed now.
- **What layer 1 is checked against matters more than how.** Formal checking finds edge cases without end and cannot say which matter; use says that. Replaying recorded episodes through the page is the nearest thing to use that exists before anything is built. Alloy comes second and is bounded by the claims below.
- **One product is nearer than the engine.** A model lowered to a hand-keepable verisectorium needs neither don nor the engine, and is close to what he asked for in August 2026: a way, on needing another verisectorium, "to answer some key questions and have it automatically build everything I need so that I can just point agents at it and let loose". It may be the first thing of use to the several dozen he already keeps.
- **Each slice should need a reaction from him, not an essay.** His understanding becoming written words is the dearest channel in all of this. What worked in November was his reading a phrase and correcting it in a line.

Chikara moves to udon syntax once udon's Parts 1 to 3 are pinned. Udon's Part 4 (schema) is then Chikara written in udon, with dense rule expressions in code fences.

## The claims for layer 1

Fixed in advance, so that checking does not grow the vocabulary. Nothing is added that none of these forces.

About any store:

1. The state is a function of the record.
2. A recorded result is silent exactly when something it observed has changed for it. (The content of this claim is in what "observed" and "changed for it" mean; it is the test of whether a pipeline stage that resolves a reference and a check are one mechanism.)
3. A lookup through a maintained name gives the same result before and after a rename recorded as a fact. A lookup by a test run at the time of use may not, and that change is shown.
4. Two attempts off to the side, neither of which observed what the other changed, can both rejoin, in either order, to the same state.
5. A name resolves to the same thing at every stage of the layout that thing passes through.

About any model:

6. With no rule conditioned on whether something else is settled, what fails each gate has exactly one answer; with one such condition there is a small counterexample.
7. A fact admitted at a point is never refused by a rule or a kind introduced or changed later; it can only be shown as not conforming.
8. Something written with no kind declared for it is admitted, shown as undeclared, and can later be brought under a kind without being rewritten.

About the verisectorium library:

9. A confirmation never makes anything newly unsettled.
10. A question put by evidence against a piece is not closed by a rewrite, and is closed only by something other than whoever made the repair.
11. Two outlines over the same pieces, with different requirements, are each at rest or not independently, and a requirement marked "shown" never keeps either from rest.

Claims 1, 4, 6 and 9 were shown in an earlier form by two formal builds in November 2026, under rules that have since changed. Claims 4, 6 and 9 may be one condition: a spike of 2026-11-11 found the model as then written was stratified (no rule depends on the absence of something that depends on it), that with that restriction "every program has exactly one answer … and the answer does not depend on the order anything is written in", and that the one decision the choice hangs on is whether a decision may carry a condition.

## What the plan does not cover

- **How the work moves forward.** Nearly everything here is about not losing ground. What makes a body of work advance (new material from the world, the steward's understanding, what an arriving mind brings from its training, room left for others to find things) has no place in it.
- **How much checking there is to go round**, and what a store should do when lapsing outruns it.
- **Git.** Every one of his stores is a git repository, and git already keeps immutable versions and work off to the side. Whether don sits on git, beside it or in place of it decides most of don's size.
- **The address theory as its own track.** It is half of what a model needs to say about pointing, and it is folded into don's row here.
- **Where Chikara and don live**, and what they are finally called.

## Open

- Whether the three levels are cut in the right places, in particular where a thing done belongs.
- Whether "found out" and "decided" are the library's, as placed here, or belong lower.
- Whether "contained by exactly one" is a fact of construction (as in udon's tree) or a declared count; it may simply be both, by level.
- What a reader is: a person, a role, a task or a moment.
- Which body of work the first pass should be made on. Udon's spec is the nearest to hand; the verisectorium repository's README names the mathematical theory as the first the model is written for.

**What would show this wrong.** A name that cannot be kept stable through some stage of growth his stores actually go through. A recorded result for which "what it observed" cannot be said more finely than "these whole versions". Replay of the existing records finding that most of what they needed said is outside the first two tables. A model lowered to a hand-kept scaffold that agents cannot work from.
