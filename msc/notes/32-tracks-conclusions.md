# Udon, Don, Chikara, & Verisectorium

> [!NOTE]
> The distilled plan from `32-2026-12-01-four-tracks-and-an-order.md`

## What they are for

This document proposes the separation of responsibilities and then the implementation sequence or dependencies for «Udon», «Don», «Chikara», and «Verisectorium»; four projects that have been intermingled and have other consumers, but that mutually rely on each other. They are tools that each help develop an affordance that will be particularly useful in agentic contexts. In particular, they serve projects where the projects rely on agents with:

- High turnover;
- Each agent needing orientation and potentially certification;
- Each agent being able to work for a short time with bounded context and attention;
- The project corpus often bigger than what any one context can hold;
- Language-oriented (therefore prose-oriented) principal communication and thought;
- Truth determination and Decision adjudication elements;
- The need to know exactly how far any part can be trusted.

Verisectorium is a consumer of the other three and represents a *solution to 100% agentic turnover in highly complex creation project*, Udon is a notation we are trying to optimize specifically for agents, Don (the Udon logical store) is where Udon becomes a true (and somewhat dynamic) database instead of just an adhoc collection of artifacts, and Chikara is the working name for underlying modeling language with some formalisms that facilitate all of the above. There are three general objectives for the tooling as a whole:

1. To get a mind quickly to the locus of action where they can make a difference;
2. Keep its thinking in the *domain of the problem*, not the tooling; and
3. Prevent all easily preventable errors.

## The Four Responsibilities

| | What it is | What it is for | What it has to supply to the others |
|---|---|---|---|
| **Udon** | A prose-first notation for typed knowledge;  text representing a tree of elements, attributes, and prose | Structured prose-- between markdown and KDL-- more machine-determined and executable than the former, and more open and fluid than the latter. | Spelling, syntax, structure, with its parser, lexical interpretation, and normalization. |
| **Chikara** | A domain modeling language, (in an intermediate syntax initially, likely to migrate to udon later) | The domain description can be lowered to various targets for, e.g.,: inconsistency checks, unanticipated implications, static typing, diagrams, the scaffold of a verisectorium, schemas, specs, lexicons, etc. | What a kind, a rule and a gate are; how a model changes while things written under its earlier form still stand; formal guarantees for various assertions important to the others |
| **Don** | An Udon document store ("logical udon") | Store built with intrinsically Udon data, with RDBMS and Event Sourcing capabilities | Path and query resolution, schema and metastructure beyond single documents and partials, RDBMS & ES guarantees |
| **Verisectorium** | A way of keeping a body of work true and readable (low entropy) despite high churn. Outline & segments. | The V. schema (ontology) and tooling ensure regular provable consistency and progress toward that V.'s primary truth determinants. Uses are everything from app pipeline to theory to an essay to a language spec, and many more. | An early consumer of the others, it can also be used afterward (or in adhoc ways earlier) to develop and evolve the other three |

## What each is responsible for

Stated as things each one has to do. Items marked *(open)* are proposed and have not been decided.

### Udon

- A text is read into one tree (elements, attributes, prose), the same way by every parser.
- Two texts that differ only in layout (indentation, line wrapping, the order attributes are written in) are recognized as the same content. This is the normalization.
- Typed values written in the text are interpreted lexically.

Not Udon's: what a tree means, and anything that spans more than one document.

#### Important Links

- `(udon)/msc/notes/2026-11-27-where-things-stand.md`: where the `v2` branch stands. L11–19: the three versions of Part 1 that disagree. L21–28: what is waiting on Joseph. L30–40: what the 2026-11-23 spikes showed.
- `(udon)/spec/canonical.outline.md`: the spec's outline in six parts. L26–41: Part 1 as outlined (older than the Alloy statement). L43–50: Part 2, the kernel. L63–69: Part 4, schema, empty.
- `(udon)/spec/alloy-def/core.md` L9–71: the tree in words and as an Alloy model; the most current statement of it. `(udon)/spec/alloy-def/root.md` L81: the open question of what the top of a parse is.
- `(udon)/DECISIONS.kdl`: every working lean in Joseph's words. L208–212: the six parts. L214–229: complex nodes and the partial. L176–179: why the spec's own files stay markdown and KDL for now.
- `(udon)/spec/PRAXIS.md` L45: equality of trees stated by what may be observed of them, which is what normalization has to deliver.
- `(udon)/.archive/v2/spec-lite-0.1.0/`: the earlier spec effort, archived; the source that segments are pulled from. Not read by the session that added this link.

### Chikara

- A domain is described once: the kinds of things in it, what each contains and what it points at (and how many), and the rules that must hold.
- That description is lowered to whatever needs it:
  - Alloy, to find inconsistencies and implications nobody anticipated;
  - OCaml types, so that ill-shaped data is rejected before anything runs;
  - diagrams;
  - schemas (who writes and runs Don's schema is open; see the aside below);
  - the starting files of a verisectorium (outline, kinds, templates);
  - lexicons and spec outlines.
- A change to a description is itself described: the old form and the new form are both stated, so that what was written under the old form can be found and counted.
- It gives the formal guarantees the others lean on. Two candidates: Udon's tree never has a node inside itself; a binding Don maintains reaches the same thing after a rename.

Lowering a description and running what it was lowered to (the Alloy search, the OCaml compile) are Chikara's own acts. Not Chikara's: holding the data.

The first thing described in it would be Udon's own tree, which today is kept by hand three times (prose, OCaml types, Alloy) and has drifted.

#### Important Links

- [`31-2026-11-29-what-a-modeling-notation-needs.md`](31-2026-11-29-what-a-modeling-notation-needs.md): the note Joseph pointed at for what Chikara's core would need. L20–115: what SQL, Alloy and types each describe. L117–141: containing against pointing. L143–163: a sketch of the notation. L165–186: lowering, and what the OCaml spike showed. L304–328: when the model changes. L376–384: what must be in the base from the start.
- [`31-addendum.md`](31-addendum.md) L273–290: what each outside tool supplies and what none does. L292–313: a possible shape for the notation's own semantics.
- [`13-2026-11-06-thoughts-dsl.md`](13-2026-11-06-thoughts-dsl.md) L41–95: seven kinds of store, each described in a few lines.
- `(udon)/spec/.kinds/term.kdl`: a schema for one real kind of document, written by hand, read by no tool. The case proposed in the aside below.
- `(udon)/spec/alloy-def/verify.rb`: an existing lowering, from fenced blocks in markdown to a runnable Alloy model.
- `(udon)/msc/spikes/2026-11-23-ocaml/README.md`, and `spike-2-udon-ddd-adts/` beside it (`schemas/udon_spec.schema.ud`, `schemas/verisectorium.schema.ud`, `udon2ml.py`): a schema and data written in Udon and lowered to OCaml. The spike's own files were not read by the session that added this link, only its summary.
- `(rowan)/docs/dev/adr-003-document-schema-first.md` L47–66: one schema as the truth, each store a projection of it. `(rowan)/docs/usr/10-schema-evolution.md` L34–73: a rename stated in the definition.
- `(verisectorium)/msc/scratch/idiomatic-slice-2026-11-11/`: one slice of a model written by hand in a dozen formal languages. Not read by the session that added this link.
- `~/.claude/history.jsonl` L24504 (2026-11-27) and L17687 (2026-07-28), local only: Joseph's own statements of what he is after ("the core of most domain modeling"; schema evolution as "an adjudication point").

> [!ASIDE] Chikara <-> Schema convergence
> Who is responsible for schemas is open. Joseph's sketch of it, 2026-12-02, in his words and by his own description initial and naive, not discussed and not decided:
>
> > "I kind of thought that the lowering and running of various things would be primarily a `chikara` act-- and then kind of thought (not discussed yet-- not decided yet-- just initial naive thinking) that Don would model some things about itself that chikara would check, and that it would also probably create an udon-based schema schema (syntax) that it would be in charge of running etc. but that would probably use chikara tooling / lowering for various aspects of it, depending on how close the schema language and chikara language end up converging or diverging...  ?"
>
> Read as three parts:
>
> 1. Chikara lowers descriptions and runs the results. What it does not do is hold the data.
> 2. Don describes some things about itself in Chikara, and Chikara checks them.
> 3. Don has its own schema syntax, written in Udon, which Don runs, using Chikara's tooling for parts of that to whatever degree the two languages converge.
>
> A lean on the third part, from the session that wrote this file, untested: the two would be one language except in one place. A schema that Don runs has to be checkable on every write, quickly, against real documents ("this record has these fields"; "this key is unique in its collection"; "this reference reaches a record of that kind"). A Chikara description can also hold rules that are only worth exploring: statements about a whole world that Alloy can search for a counterexample to within a small bound, and that nobody could check on each write to a large store ("no sequence of changes ever leaves a binding pointing at two things"). So the test for where a statement lives would be whether it can be checked on every write. If it can, it is schema and Don runs it. If it cannot, it stays in Chikara and is checked at design time. On that reading Don's schema language is the runnable part of Chikara, plus whatever is purely about storage.
>
> A cheap way to find out: `(udon)/spec/.kinds/term.kdl` is a schema for a real kind of document. Writing that one schema twice, once as a Chikara description and once as what Don would run, would show whether the two are the same text.

### Don

- It maintains bindings: each token it keeps pointed at a thing stays pointed at that thing when the files behind it are split, moved or renamed. There are three sorts.

  | Binding | Example | Reaches |
  |---|---|---|
  | a collection's base name | `TODO`, `LEXICON` in some directory | the whole set of records, however many files or subdirectories it is spread over |
  | a record's key | the `P2389` in `|item[P2389]` | one record |
  | a field's name | `full_name`, formerly `name` | one attribute of every record of a kind |

- It resolves a path, which is a chain of such bindings (project, then collection, then record), and a query, which is a test run at the time of asking.
- It holds the schema and structure that span documents, and checks content against them. Where that schema comes from, and in what language it is written, is open; see the aside under Chikara.
- It keeps every earlier version retrievable, schemas included, and the changes in order.
- Several steps can be made to count as one change.
- *(open)* Content can be written before its schema exists, and content that does not fit a later schema is flagged and counted, not refused. This is what a collection growing from a loose file into schema-controlled records needs. It sits uneasily beside "RDBMS guarantees", where content that breaks a constraint is refused. Which guarantees are meant has to be said.
- *(open)* Whether Don sits on git. Every store here is already a git repository, and git already keeps earlier versions and work done off to the side. The answer decides most of Don's size.

Don has no repository or file of its own yet. Neither does Chikara.

#### Important Links

- `(arch)/notes/NORMS.md` L4–78, in Joseph's hand: how a named collection grows from a loose file to schema-controlled records in a directory "*without changing how it's called / communicated*". L9–28: one base name, several manifestations. L40–61: the to-do list example.
- `(udon)/.archive/v2/notebook-sketch-pipeline.md` L7–44, with `notebook-sketch-pipeline.jpg` beside it: his sketch of schemas and a store spec feeding a pipeline that ends in the store. Archived.
- `(address-theory)/def/def-binding.ud`, `def-match.ud`, `def-scope.ud`, `def-resolution.ud`: what a binding is and who maintains it; reaching things by a test; where names are kept; what a lookup gives back.
- `(address-theory)/inf/RESULT-AND-MOMENT-2026-10-09.md` L9–21 and L81–89: at which stage a reference is resolved, and who chooses. L3–7: Joseph's remark that names a "don" store. `(address-theory)/inf/jaw-scratch.md` L77: his note on a logical-udon union of a file and a directory.
- [`31-2026-11-29-what-a-modeling-notation-needs.md`](31-2026-11-29-what-a-modeling-notation-needs.md) L257–286: the store as the authority, with his words. L188–255: event sourcing, and two libraries that do it differently. L342–362: schema against store spec, and what Rowan worked out about stores.
- `(rowan)/docs/dev/adr-001-store-composition.md` L51–109: a store as a composition of roles. `(rowan)/docs/usr/10-schema-evolution.md`: schema history, branch safety, reading old data through a rename. `(rowan)/docs/msc/commanded-research.md`: Commanded against AshEvents; not read by the session that added this link.
- `(udon)/.archive/v2/spec-lite-0.1.0/sop/adr/cross-store-links.md` L92 and `one-record-per-file.md` L66: two earlier decisions that name a don store as their reason to reopen.

### Verisectorium

As in the table. What it needs from the other three, concretely:

- from Udon: a way to write its outline and segments, and normalization, so that a check is not thrown out by a change that altered nothing it read;
- from Chikara: a language to write its ontology in (its kinds, the questions asked of each, what each outline requires), and the generated starting files;
- from Don: bindings that hold, earlier versions, and a record of what each check read, so that how a segment stands can be looked up and not typed in.

#### Important Links

- [`30-2026-11-19-model-in-a-nutshell-after-four-stores.md`](30-2026-11-19-model-in-a-nutshell-after-four-stores.md): the model in its current words. L7–14: the whole in two paragraphs. L48–76: what an arriving mind would be shown. L107–119: outlines and who they are for. L138–157: what is held as fact. L159–178: what is computed, and rest.
- [`30-addendum.md`](30-addendum.md) L9–42 and L86–109: what the model's general phrases turned into in four real bodies of work. L235–275: things relied on that are outside. L300–332: the model in database terms, with Joseph's correction of that reading.
- `(verisectorium)/README.md`: what lives where in this repository.
- `(verisectorium)/.archive/prior-vsect/README.md` and `MATURATION-PLAN.md`: vsect 0.1, the one tool that has run a verisectorium. Its store is live in `(arch)/asf` (run `vsect` there); a review of how it went is at `(arch)/asf/msc/inside-out-2026-10/system-review/vsect-flow-2026-11-02/`. Neither the plan nor the review was read by the session that added this link.
- [`23-2026-11-10-kernel-synthesis.md`](23-2026-11-10-kernel-synthesis.md) L9–19 and L76–92, and `(verisectorium)/msc/scratch/kernel-2/KERNEL-SPEC.md`: an earlier form of the model built twice, formally. In older words, with rules that have since changed.
- `(verisectorium)/msc/scratch/vision-2026-11-21/PRIMER.md`: what weighed most in a week of work on the model, and its dead ends.
- [`32-tracks-conclusions.feedback-1.md`](32-tracks-conclusions.feedback-1.md): a fresh agent's read of an earlier version of this file.

## What depends on what

| | Needs | Can start |
|---|---|---|
| Udon's tree, syntax and normalization (spec Parts 1 to 3) and a parser | nothing | now |
| Chikara, in an intermediate syntax | nothing; its first subject is Udon's tree | now |
| Chikara lowered to the starting files of a hand-kept verisectorium | Chikara | as soon as Chikara can describe one |
| Chikara written in Udon; Udon's schema (spec Part 4) | Udon's syntax settled | after Udon Parts 1 to 3 |
| Don | Udon's parser and normalization; schemas from Chikara | after both exist in a first form |
| Verisectorium tooling | all three | last; hand-kept verisectoria continue meanwhile |

These lean on each other in both directions, so the work is expected to go round more than once: a thin first version of each, on one real body of work, and then a fuller one.

## Proposed sequence

1. **Udon Parts 1 to 3**: one statement of the tree in place of three, the kernel form (which is what normalization produces), the syntax, and a parser.
2. **Chikara, first slice**, alongside step 1: describe Udon's tree and generate the Alloy and OCaml now kept by hand. It worked if the generated ones agree with the hand-written ones and the hand-written ones can be deleted.
3. **Chikara, second slice**: describe one real verisectorium and generate its starting files. It worked if an agent can be pointed at the result and work in it. This needs neither Don nor new verisectorium tooling, and may be the first thing of use to the verisectoria that already exist.
4. **Don, first slice**: one collection (a to-do list or a lexicon) whose base name and record keys keep resolving while it grows from one loose file to schema-controlled records in a directory. It worked if nothing that referred to it had to change.
5. **Verisectorium tooling** on top: how each segment stands, what is unsettled, and what has piled up, computed for that one body of work.

## Open

- Which body of work the first pass is made on. Udon's own spec is nearest to hand.
- Which RDBMS guarantees Don gives, given that content which does not yet conform may need to be admitted.
- Whether Don sits on git.
- Who writes and runs schemas, and how far Don's schema language and Chikara converge (the aside under Chikara).
- Where the store's own configuration (where things live, when a reference is resolved) is written: in Chikara, or in Don.
- Where Chikara and Don live.
