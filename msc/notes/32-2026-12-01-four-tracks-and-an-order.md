# Four tracks and an order for them: udon, don, Chikara, verisectorium

*To Joseph, and to whoever picks up any of these four without the conversation this came from. Written 2026-12-01 by a Claude Fable 5.2 session working from the udon repository, at Joseph's request, at the end of a planning conversation of 2026-11-30 and 12-01. He asked how three overlapping tracks (verisectorium, udon, and don) should be ordered, then named a fourth (a modeling language, called Chikara for now). Part of the conversation ran through a second agent whose replies he pasted in; I do not know which model or session it was, and its words are quoted and marked as its own. This is a proposal. Nothing in it has been built or run. His words are quoted and marked as his; the rest is my reading. The last section lists what I read whole, what I did not, and what is second-hand.*

*Revised twice the same day. First, at his request, so that it assumes nothing: no other note and none of the four projects. Then after he scanned that version and wrote: "already I worry at how heavily it relies on deprecated or superseded artifacts and uses older vocabulary". He was right, and it was more than vocabulary. I had built the first step on formal work of 2026-11-10 without having read the two later revisions of the model. I have now read them, and this version states the model in its current words, says for every source whether it is current, and treats the earlier formal work as evidence to re-check and not as a specification to extend. Section 1.3 is the table of what is current.*

*It is filed among the verisectorium notes because most of what it draws on is there. It is not about the verisectorium model alone.*

*A dated appendix at the end says what a fresh agent's read changed later the same day. Where sections 8 to 10 differ from `32-tracks-conclusions.md`, the conclusions file is the later thinking.*

---

## In short

*The terms used here are explained in section 1.*

1. There are four things, and they are not parallel projects of the same sort:
  - **Udon** is how content is written.
  - **Chikara** is where kinds, links, rules and what each reader requires are declared.
  - **Don** holds what was written and what was done, and computes from them.
  - **Verisectorium** is one library of kinds and questions on top, plus practice.
2. Don has no home yet. Its thinking is spread across a notebook sketch, a theory of addresses, one long note and an older framework called Rowan. Chikara has four partial versions already written, one of them with running code.
3. A project-by-project order (udon, then a schema language, then don, then verisectorium) points its arrows the right way and misplaces two things: it leaves time and gates out of the modeling language's base, and it treats verisectorium as only the last consumer when its model is the first input.
4. What all four share is short. It can be stated from the current model in a page or two of plain data definitions. An earlier form of it was built twice in November 2026, in older words and with rules that have since changed; those results are the first things to re-check, not a foundation to build on unexamined.
5. The principle I would put underneath: what is written is immutable versions; everything done, or computed and written down, says what it relied on and speaks only for that; how things stand is computed wherever it can be, in place of being simply asserted; rest is said per reader.
6. The order: (1) the shared base, stated in current terms and attacked in Alloy against a fixed list of claims; (2) udon's Parts 1 to 3 and a parser, in parallel; (3) Chikara's static fragment, with udon's core as its first model; (4) don; (5) the verisectorium engine.

## 1. Background

Everything in this section is restated from files I read, named in the last section. A reader who knows these projects can skip to section 2, after looking at the table in 1.3.

### 1.1 The people and the words for them

Joseph Wecker is the **steward**: the person who answers for each of these bodies of work and the only one who decides what is settled in them. The work is done by AI agents in sessions that each start knowing nothing. A **lead** is an agent session that carried one of these efforts for a day or more. A **spike** is an open-ended attempt at something not yet known. A **pilot** is a mind imagining, for one real body of work, what a tool built on the model would have to declare and show. A **lean** is his current inclination, recorded as that and cheap to reconsider; it is not a ruling.

### 1.2 A verisectorium, in its current words

*From "The Model (In a Nutshell)" of 2026-11-19, which is note 30 in this directory, and its addendum of 11-20 and 21. Note 30 is the model as restated after being taken to four real bodies of work by pilots. Joseph edited its first section himself and went through its vocabulary with its author in three rounds; the words below are the ones those rounds settled on. The addendum carries several corrections of his, quoted where used.*

A verisectorium is a body of work in which many minds, each arriving cold, raise the proportion of what is true and built upon to what a reader has to get through. The word is his (roughly, a place for cutting truth). He has several dozen of them, kept by hand across his projects (a mathematical theory, a specification, a paper built from sources, a collection of sayings and practices, among others), and most of them are older than the name. Joseph, 2026-12-01: "It's been called verisectorium since Aug 5; most of the verisectoria themselves have been around for about a year or more". So the practice is a year or more old, the name dates from 2026-08-05, and the notes this section draws on are from November 2026. One tool has run one: vsect 0.1, built on 2026-10-30 on git and markdown and used on the mathematical theory, where its store is still live (1,234 records and 2,259 events when I ran it on 2026-12-01). I did not read its design or its record, and nothing below draws on it; the feedback file beside this note's conclusions does. Note 30 presents one October 2026 sprint on the mathematical theory, in which nothing brought in was ever retired, as what prompted the model. Joseph, 2026-12-01: "the project started well before that AAT sprint. Yes, it had no drains-- that could be fixed easily. Not relevant."

**How work moves.** Something is made off to the side on its own merits. It is checked on its own premises by something other than its maker. It is reflected into the whole on the whole's terms, replacing what it supersedes.

**Pieces and kinds.** The work is made of **pieces**, gathered into larger pieces to any depth. Each is of a **kind**, and the kind says what can be asked of it. Each such question is a **dimension**; the dimensions that decide whether a piece of that kind is right are its **determinants**. In plain data terms (the addendum's translation, which is its author's and not his): a kind declares fields.

**Two kinds of answer.** Every answer is **found out** or **decided**. A found-out answer stands by evidence and changes when what it relied on changes or evidence shows it wrong. A decided answer stands by whoever is behind it and changes when they say so. He has called these "the two critical atomic components that everything else ends up reducing to". For a decided answer the record holds what was actually done in deciding (a ruling, an assent, a lean, a choice made by an agent to close a hole) and points at the decider's own words.

**Outlines.** An **outline** is a piece that gathers others in an order; each entry is a **slot**. A slot may be filled **on approval**. A **canonical outline** is one the work answers for. The pilots found that six of note 30's general phrases ("the whole", "reaches", "held to", "answers for", "at rest", "built-upon") are facets of one declaration, which all four pilots wrote (the first two "almost identically", by the addendum's account). A canonical outline declares:

| Field | What it says | Seen in |
|---|---|---|
| a reader | who this is for and where they start | all four pilots |
| what it includes | which slots count | all four |
| what it requires | for each kind, which answers this reader needs, each either **blocking** (a missing answer leaves the work unsettled) or only **shown**, with its age | all four |
| an order | the sequence the reader meets things in, which can itself be relied on | the paper, the collection |
| a limit on size | "within the venue's length"; "it has to fit in a mind" | three of four |
| who may see it | pieces that are in the work and may not appear in a public outline | two of four |

Most bodies of work want several canonical outlines over the same pieces, because they have several readers.

**What is held as fact.** Two things only:

- **What was written**: each piece at each of its versions, which never change.
- **What was done**: who or what did it; about exactly what (a piece at a version, and where narrower, which part); by what method; and what it relied on (the pieces it read, at their versions, and things outside the pieces, at theirs where they have any).

**What is computed**, in place of being simply asserted, wherever that is possible. Four readings of that one record:

1. what has piled up, and what is waiting on someone, with how many and how old;
2. how each piece stands: the answers on record for each question its kind asks, each with who or what gave it, by what method, and about which version and part;
3. how much latitude there is: what relied on this, run both ways;
4. where the work is **unsettled** for a reader.

Two things unsettle, the same for every kind: something relied on has since moved, or something that reader's outline requires has no answer. A canonical outline is **at rest** when nothing it includes is unsettled, and what its reader builds on is a **resting state**. Shown beside it: what was **knowingly left**, with the reason and when it will be looked at again, and what is **open at the edge**. A resting state can be **delivered** (sent to a journal, published, loaded into a session), and is then kept exactly as it went.

**A status written into a piece** is the fault the model exists to remove. In note 30's words, it "does not say who asserted it, about which version, by what method or relying on what", and so "goes on saying the same thing after what it rested on has moved". Asserting is not itself the fault: where something has to be asserted, the assertion is a thing done, on record with who made it. His wording for this, 2026-11-18: "computed instead of simply asserted wherever possible".

**Three consequences note 30 draws.** A change lowers certainty by itself, since a check is about an exact version. A check that can be run again (a **repeatable check**: a test, a script) gives it back as fast as it runs. And, as a chosen rule, evidence against a piece outlasts a rewrite: a check that found something wrong also puts a question to the piece, and a question is about the piece and not a version, so it stays until it is answered by something other than whoever made the repair.

**Things relied on that are outside the pieces.** Not settled. The addendum sorts them into four that are being lumped (its author's sorting): material brought in and cut up; a versioned thing a piece is about that is never brought in (a build, a book at an edition); a piece in another verisectorium; and the world, with no version to name. For the last, Joseph keeps two questions apart: "what is the likelihood of this being stale by this time" and "how long can we afford having something stale if it is stale". The addendum's sketch of a record for an outside thing, from his phrase "meta-data + expected [obsolescence] curve": a locator, a version if it has one, when and how it was last checked, the expected rate of change of the source (found out), and how long this use can tolerate staleness (decided).

**Bringing in.** Everything enters the same way, whether made outside or by a spike here. What is brought in is accounted for in full: every part cut into chunks or on record as not read, and each chunk placed by a decision (into a piece, into a new one, already there, sent elsewhere, or left out with a reason).

**What the model is not reducible to.** The addendum maps the model into database terms (a kind is a table's schema, an outline is an ordered view, what was done is an append-only log, a written-in status is a stored copy of a derived value) and finds the epistemology adds three things: every value carries its provenance; values come in two types by what backs them; and constraints differ per reader. Joseph welcomed the mapping ("I don't mind that we're revisiting database theory in terms of epistemology-- I do mind that what has emerged sounds like a third thing altogether") and corrected its conclusion: the database reading is "a useful perspective on verisectorium (especially to help avoid generative clutter) but not as an attempt at defining verisectorium, which … has as much to do with the limits of individual reader's attention and minds and the difference between the sources, integration efforts, corpus, and outputs -- as a dynamical system -- all tied to the epistemology with ergonomics becoming first-class concerns accordingly". This note is written almost wholly from the database side, and section 10 says what that leaves out.

### 1.3 What is current and what is not

This note draws on material of very different standing. From most to least current:

| Source | Date | Standing |
|---|---|---|
| Note 30 and its addendum (the verisectorium model) | 11-19 to 11-21 | **Current.** The vocabulary settled with him. Not built or run. Its addendum lists eleven of its phrases as not yet examined |
| Note 31 and its addendum (what a modeling notation needs; the formal semantics of outside tools) | 11-29 | **Current.** Unread by him when filed |
| Udon's Alloy statement of its core structure | 11-24 | The most current statement of udon's tree. Unread by him |
| The other agent's replies in this conversation | 11-30, 12-01 | As pasted |
| Note 27 (a revision of the model by a session arriving cold) | 11-18 | **Superseded in wording** by note 30. Carries words of his I use, and the changes it made to the earlier rules |
| Notes 22 and 23, and the kernel specification with its two formal builds | 11-10 | **Superseded in wording, and in several of its rules.** The only formal build of the model. Section 9 says exactly what I take from it |
| Note 13 (seven kinds of store sketched in a few lines each) | 11-06 | Old; he called it "an excellent, superb higher-level abstraction"; untested |
| The verisectorium repository's `core/` directory | 11-08 to 11-10 | **Deprecated**, in his word. A note at the foot of its outline says it is "larger and finer-grained than the model needs" and is to be cut back. I quote two sentences of his that are recorded there and take nothing else from it |
| The address theory's definitions | to 10-09 | Its third edition; every definition marked proposed. One phrase I use is from its **archived** second edition |
| Rowan | late 2025 | Paused by him in 2025 |
| Udon's pipeline sketch; the earlier udon spec effort ("spec-lite") | 08-27; to 11-07 | **Archived** |

The older words that appear in the 11-10 material, and the current ones:

| Older | Current |
|---|---|
| segment; veritoid (the smallest one) | piece |
| root; canon | canonical outline; what the canonical outlines include |
| provisional (of a slot) | on approval |
| act; evidence | thing done; a check, or an answer found out |
| means | method |
| frontier; owed | where the work is unsettled |
| stationary; checkpoint; steady state | at rest; a resting state |
| fork | work off to the side |
| waiver | knowingly left |
| "computed, never typed" | computed wherever it can be, in place of being simply asserted |

### 1.4 Udon

*From the udon repository's README, its status note of 2026-11-27, its decision log, and its specification outlines.*

Udon ("Universal Document Object Notation") is a notation of his, begun in 2011 and revived in 2025, that he describes as "a prose-first notation for typed knowledge": prose and structure interleaved in one indentation-sensitive text. What a text is read into is a tree. In the most current statement of that tree:

- A **node** is simple or complex. A **simple node** holds only a value; text is the one kind so far.
- A **complex node** can have **attributes**, in no order and at most one of each name, and **children**, in order.
- An **element** is a complex node with at most one **element-kind** (the word for what sort of thing it is) and can be a child. An **attribute** is a complex node its parent holds under a name; it is never a child. A **partial** is what a text read on its own gives: just its top-level attributes and children.

His own sketch of one parse result, 2026-11-24, with his caution that the notation for writing such results down is "still … completely undiscussed and open":

```
(partial)
  ├ children
  │ ├ element(kind("a") attributes(...) children([]))
  │ └ text "hello!"
  └ attributes("b" => 909)
```

The udon repository was restarted from a clean slate on 2026-11-20, on a branch called `v2`; everything earlier is under `.archive/`. The new specification is itself kept by hand as a verisectorium: an outline of small pieces, in markdown and a configuration notation called KDL until udon can carry its own spec. It is outlined in six parts:

| Part | Name | What it is |
|---|---|---|
| 1 | udon-core | The tree itself, with every shorthand taken away |
| 2 | udon-kernel | A strict subset of udon, with no shorthand, that every udon text can be transformed into; how the spec writes a tree down |
| 3 | udon-syntax | The whole language as written, and the kernel text each form stands for |
| 4 | udon-schema | What a body of udon can be required to contain |
| 5 | udon-usage | For those who write and read udon: purposes, idioms, pitfalls |
| 6 | udon-dev | The parser's contract, from both sides |

### 1.5 The outside tools

*General knowledge, plus what note 31 records of each.*

- **Alloy** is a modeling tool in which a world is a set of things and relations among them (in effect, tables of ids), and a rule is a statement about such a world. Given rules, it searches for a small world that satisfies them, or a small counterexample to a claim. A found example is certain; "none found" means none up to the size searched. Its sixth version adds time, as one line of whole-world states.
- **OCaml** is a programming language whose types describe the exact shape of a value. A value of the wrong shape does not compile.
- **Ada/SPARK** is a language with a prover: the compiler generates obligations that code must be shown to meet, and reports which were discharged.
- **To lower** something is to translate it from the notation you want to write into one an existing tool understands, so that the tool does the work. In a spike of 2026-11-23, a small verisectorium store and its schema, both written in udon, were lowered to OCaml types and values. A misspelled attribute, a missing required one, a reference to the wrong kind of thing, and a draft piece placed in a slot requiring an accepted one each failed to compile, reported at the right line of the udon file, with no checker written. That store was invented for the spike.
- **Event sourcing** is the practice of making an append-only record of what happened the authority, and computing the current state from it. One Elixir library, Commanded, splits each operation into two functions: `execute`, which looks at the state and a request and may refuse, and `apply`, which takes a fact that already happened and updates the state, and must never fail because it also replays history. (From a December 2025 research note in the Rowan repository, as note 31 relays it; I did not read the library.)

### 1.6 The address theory

*From the repository `~/src/address-theory`: its seven definition files and a working note of 2026-10-09, all read whole. Every definition there is marked proposed.*

A separate small body of work of his, developed for udon, about how recorded material points at things. Its terms:

- A **reference** is recorded material that stands in for its **referents**, written once and used later while the world may change in between. It declares how many referents it intends to reach.
- It reaches them in one of two ways. A **binding** is a name-to-thing association that someone maintains (a filename; a key). A **match** is a test run at the time of use (a glob; a query). A binding fails when its upkeep lapses or two things get one name; a match fails quietly, when the world moves and the same test picks out something else.
- A **scope** is where a set of names is kept and where duplicates count. Scopes link to each other.
- A **resolution** is a reference used from a starting scope as of a moment, giving a set of results, each with the route taken.
- A **generator** is recorded material that produces new material when used (a template, a view).
- A deferred item (a reference or a generator) can be **held**, kept as a value, or **reached through**, actually resolved or run. A **stage** is a point in a pipeline at which that is done.

Its October note, by an agent and awaiting him, proposes three moments for any lookup (when the reference was written, when the lookup was performed, and against which state of the world it was asked) and observes that whenever an early stage reaches through and writes the result down, that result is new recorded material that later stages will use while the world goes on moving, so it "should carry its as-of, and ideally a check against the world it read". The theory holds that parsing a udon text determines nothing: references in it stay held until a consumer's first pass.

The theory draws on a line of academic work called scope graphs, and a constraint language built on it called Statix. One result of that line is used below: a lookup's answer can be trusted to survive later additions only when no link still to be added could extend a route the lookup allows (such a missing link is a **critical edge**). The result assumes a graph that only grows; a rename or a removal is outside it. I have this from the addendum to note 31 and did not read the papers.

### 1.7 Rowan

*From three of its documents, read whole: two design records and its schema-evolution guide.*

Rowan is his Ruby port, from late 2025, of an Elixir framework called Ash. In such a framework a **resource** is declared once (its fields, relationships, actions and constraints) and the framework derives storage, validation and interfaces from the declaration. Rowan added to Ash the idea of versioned, schema-checked document stores (YAML and JSON files) beside databases. Three things in it are used below:

- **One schema, several stores.** A resource's store is always a composition of entries, each naming a role (primary, event log, projection, cache) and a mechanism. One `create` reaches each role in its own form.
- **The schema is canonical and each store is a projection.** Its design record on this says: "RDBMS migrations become "best-effort projection" of the true schema." Its constraint vocabulary is JSON Schema's (`oneOf`, `anyOf`, `not`, `if/then/else`).
- **A rename is stated in the definition**, as `field :full_name, :string, was: :name`, and old files are read through the rename without being rewritten.

A message of his of 2026-07-16 says why Rowan stopped: "one of the reasons I did lose steam with Rowan was because specifically I got tired of all of the ruby DSL for the schema definitions and started craving udon and decided I wasn't going to move it forward anymore until udon was really ready".

### 1.8 Note 31: what a modeling notation needs at its base

*"What a notation for modeling domains needs at its base", 2026-11-29, by an earlier session, at his request after three days of his questions. Unread by him when filed.*

This is the note he pointed me at first, and the conversation this note records starts from it. Its argument, in the parts used below:

- **Two subjects, one vocabulary.** SQL and Alloy describe a whole world as tables of ids. Types (OCaml's, Elixir's) describe the inside of one value. A modeling notation needs both, and they fit together because both are about sets. Types that allow *or*, *and* and *not* on shapes (called set-theoretic types) make a schema change sayable: "old or new" is what must be accepted during the change, and "old and not new" is what remains to convert.
- **Containing and pointing.** For each link the author chooses between containing a thing and pointing at it. What decides is whether the inner thing has a life of its own.
- **The store is the authority.** Joseph, quoted there: "I think we can assume that "store is the authority" and any "file as authority" is a temporary workaround as the systems are coming together." Every change passes a **gate**.
- **The gate has three answers**: refuse, accept, or accept and leave something unsettled. And every rule names the **layer** at which it is due. Its table of layers:

  | Layer | Where things may be inconsistent | Gate | What can pass it |
  |---|---|---|---|
  | Value | text being written | parse and type check | a compiler |
  | Record | a change being assembled | validations | the framework |
  | Transaction | several writes in flight | constraints at commit | the store |
  | Verisectorium step | several commits and schema changes | everything settled for a reader | checks by other minds, and decisions |

- **Time.** What the store holds is a record of facts in order; the state is computed. Deciding and applying are separate, as in Commanded.
- **When the model changes.** Names are handled by a log of what each name was bound to and when; shapes by "old or new"; and an answer about a piece (a check, a decision) is never converted automatically.
- **Schema and store spec.** The schema says what a valid world is. The store spec says how that world is kept and served.
- **What has to be in the base from the start**, because it cannot be added later: contain versus point, time, and what a failed rule does. Most of the rest can be added afterward.

### 1.9 The formal work of 2026-11-10

*From notes 22 and 23 and the kernel specification, read whole, and from note 27 for what has changed since. I ran none of the code. All of this is in the older vocabulary; I translate it.*

On 2026-11-10 a lead wrote a short formal specification of the model as it then stood, called the kernel, and had it built twice by two agents who did not read each other: once in Ada/SPARK, with its proof obligations discharged, and once in OCaml, as an executable model run exhaustively over tiny universes. Both agents were the same model family working from one specification, so where they agree it is agreement and not independent confirmation.

The kernel's third draft had no order among things done. Both builds found the cost: a defect found at one version had to be met again at every other version for ever, and a wrong finding could not be undone. Joseph, the same evening: "there should be causal ordering, fwiw, definitely a clock and an [additive] base--- event sourcing style ---  but one that allows multi-step serial parts to be part of a logically simultaneous change and that distinct from the steady-state checkpoints *AND* the ability to rewind / unstage / fork at a checkpoint". The fourth draft follows that, and both agents rebuilt on it.

Two things have happened to it since, which is why it cannot simply be extended:

- **Its account of when the work is settled was nine conditions.** He was skeptical of the nine before reading them. Note 27 reduced them to three ideas, and note 30 to two (something relied on has moved; something required has no answer). Note 27 records the consequence: "The proofs were about the nine in an earlier wording. What each condition reads has changed in four places, and the builders named exactly that as the thing to re-check."
- **Its rule for when a found defect still stands has had three forms.** The builds found four ways to shed a defect under the kernel's wording. Note 27 replaced the rule; note 30 states a third version (the chosen rule in section 1.2).

Section 9 says which of its results I think carry over and which have to be run again.

## 2. The four things, and where each stands

Joseph's opening description: "There are kind of 3+ tracks that overlap and are happening in parallel right now that need careful planning and thought: verisectorium, udon, and don (udon document store, rowan-like; also known as "logical udon")."

### Udon

- **Part 1 exists three times and the three disagree.** The canonical outline and four definition files (prose rows, with blocks of OCaml types) are older than his later leans. A second outline states the structure once as an Alloy model, with a script that runs it; it is the most current, and is the version described in section 1.4. Two standalone sketches are superseded. He has not said which notation the spec will use, or read the Alloy version.
- **Part 2 has one definition**: the **root**, the element of kind `$root` that a whole document's text is read into in place of a partial. The kernel form itself is not yet written. **Part 3 has three inline terms.** **Parts 4 to 6 are empty.**
- Every entry in its decision log is recorded as a light working lean, in his words.

### Don

"Don" is his name for a udon document store, also "logical udon": udon content held as a store that can be queried and changed as records, as against a directory of files. There is no project, no directory and no file about it. A grep of the live trees of five repositories and one search of his message history found this:

- **A notebook sketch** of August 2026, recreated as a diagram, now archived. Two boxes, DON-SPEC ("Logical Udon Store Spec": layout, pipeline, context assembly) and UDON SCHEMA (dialects, types and parsers, context assembly), feed a pipeline of four numbered stages (markdown unification, template directives, joins, dereferencing) that ends in "DON, Udon Logical Store". Two questions are written on the page: whether dereferencing happens before or after template rendering ("A: a pipeline decision to make"), and "Modification via the store → how does it get back to files?" (the recreation's wording; the page has "Mod via store → how to files?") with the sketched answers "pipeline backwards? store projects en whole? store is canon?"
- **Three asides of his.** 2026-10-09: parse time against "things that get resolved later in a dynamic environment (an udon "don" store, or launch-time and again during runtime with code etc. etc.)". In the earlier spec effort: "logical udon stores (don) that can be treated more like a record database than us manually translating logical addresses to paths". And 2026-11-20, giving the chain the address theory was developed for: "udon's theory -> references -> paths -> selection -> schemas -> don stores -> logical addressing -> multi-pass -> ... ...".
- **Two decision records** in the earlier spec effort that name a don store as their reason to reopen.
- **The address theory's archived second edition**, which gave the store spec the job "decider of resolution moments": the store says at which stage each reference is reached through.
- **Note 31**, whose second half (the gate, time, model change, schema against store spec) never uses the word and is the nearest thing to a current design.

The sketch's last question has since been answered by his "store is the authority" statement of 2026-11-29. Nothing connects the sketch to that answer.

### Chikara

His description, when he named it as a fourth concern: "a general purpose modeling language (with any syntax initially and the intent to migrate it to be an Udon DSL potentially later)-- that we can call GPML for now since it hasn't been named-- the thing that lowers to alloy and ocaml (probably, and maybe some Ada or something in some cases) as well as to misc design and diagram tooling etc.-- and possibly lowering to things like an udon-spec-manual-verisectorium." Then: "actually I'm going to call it Chikara for now". On what it consists of: "that's kind of what note 31 was all about-- what the core would need to consist of. I'd rather focus on underlying principles than get caught up on "nouns vs verbs" etc. though."

Four partial versions of it are already written:

| Where | What it has | Running? |
|---|---|---|
| Note 13, 2026-11-06 | Sketches of seven kinds of store in a few lines each (a mathematical theory, empirical work, a formal spec, and so on), over a small fixed core and a library of patterns | no |
| The four pilots' ontology files, 2026-11-19 | For each of four real bodies of work: its kinds, and one outline declaration per reader, written in KDL. Example lines: `asks "rule" "stands-behind" at-least="lean"`; `asks behaviour "pinned" blocks-rest=#true` | no; imagined |
| Note 31 | A sketch in invented syntax: values, entities with identity, links with counts, rules, views | no |
| Rowan | A resource definition, projected to several stores | yes |

Udon's own Part 4 is the empty place where a fifth would go: "which kinds of «element» there are, the «attributes» and children each may have, how many, and of what type".

When I pointed out that Rowan already holds the one-schema-many-projections position, he answered: "Yes, that's why I started pulling Rowan back into the conversation".

Lowerings also exist already, each written for one case and with no common source language: the script that assembles udon's Alloy model out of fenced blocks in markdown files; the spike program that turned udon into OCaml; a script in the address theory that reads relation declarations with counts out of its definition files; and a description of what a term definition must contain, written in KDL in the udon repository, that no tool reads.

### Verisectorium

The model is as section 1.2 has it. An engine for the current model does not exist; vsect 0.1 was an engine for an earlier one. What matters for ordering is that these are two things. The model is where the record of things done, rest per reader, and bringing in come from, and nothing in Alloy, the address theory or Rowan supplies them. The engine is an application.

## 3. What he said about how to hold this

Three steers from the conversation, each of which changed what follows.

On my caution that udon is poor for dense expressions (a finding of the OCaml spikes): "True about alloy and ocaml type expressions as well. But in any case, udon has specialized code fences, so it's a non-issue, IMO-- not to say there aren't other issues."

On my suggestion that each stage be admitted only if it retires a hand-kept duplicate: "the develop-something-that-retires an existing manual artifact-set is a good aspiration to track; I'd want it to keep us grounded but not to pedantically cause us to refuse wise and principled execution."

On the questions recorded across these projects as waiting for him, which I had been treating as gates on the order: "There are millions of things "waiting on [me]" throughout these projects. Everything is waiting on me, and when I'm not doing anything nothing is being done. I don't even know most of what is waiting on me in detail, and this conversation is exactly what is trying to prioritize these things, yes." And: "What I *don't* want is to pretend that any of the things "waiting on [me]" are in any way principled or the right framing of anything. They were tactical questions and I'm still working through the underlying principles that need to inform them / make the answers self-evident."

So nothing below is ordered by which recorded question gets answered first.

A fourth, from the addendum to note 30 and not from this conversation, bears on how a note like this one should be written. He called several of note 30's phrases "pseudo-generalizations that aren't actually generalizations and are mostly semantic punts", and of one personifying phrase said it "just has us drifting further and further from actual underlying principles". Where I can, the sections below say things as data: what is declared, what is recorded, what is computed.

## 4. Three things seen across the tracks

1. **The smallest open matter in udon's core reaches into don.** His thought of 2026-11-27 about what the top of a parse is: "would it make more sense to have it always be `|$root` with `.file` or `.partial` or `.logical` or `.result`". A logical root and a result root exist only once there is a store.
2. **Udon's core, as drafted, only contains.** It has attributes held by name and children in order, and nothing that points. That is consistent with the address theory's position that parsing determines nothing. But a reference or a generator that is still held has to be something in the tree, and the core's only simple node is text. Its outline has an empty row for "the other kinds of «simple·node»", which may be for this; nothing there says so.
3. **Hand-kept records already have the store's shape.** Udon's decision log and the verisectorium repository's log of changes are both pieces plus an ordered record of what was done. Note 31 observed that loading such files into a store later would be an import. The udon status note of 2026-11-27 records that loading the real ones, in place of the spike's invented store, "would be the honest next test".

## 5. Is there a place for Chikara

Yes. The evidence I weigh is the hand duplication, since the notes' agreement with each other is one line of thought restated:

- Udon's Part 1 is maintained three times and has drifted. One source with an Alloy lowering and an OCaml lowering could not drift.
- The four pilots each wrote the same outline declaration by hand, in a notation each made up.
- The 11-10 kernel, or one slice of the model, was written by hand in a dozen formal languages and tools in November for a comparison (note 25, which I did not read; the index describes it).
- The lowerings listed in section 2 were each written for one case.

It is also what gives don something to be the runtime of: the schema says what a valid world is, and the store spec says how it is kept.

Two cautions survive his steers.

- The verisectorium work has twice grown a vocabulary faster than it tested one. Its first set of definitions reached eighty-five terms before any example was run; the second grew to about the same on 2026-11-10, and he said of that day that running little examples "tends to make the lead agent start becoming myopic and fixated on expanding the model and vocabulary and mechanisms and losing sight of the overall picture". Note 13 ends on the lean that two or three store definitions should be hand-written first and the language taken from what they share. Section 10 keeps to that.
- His correction in section 1.2 applies to Chikara as much as to any note: a language of kinds, links and rules is the database perspective, and the model is also about readers' attention and about rates.

## 6. How the order was arrived at

**The other agent's first sequence**, as pasted. "GPML" is Chikara before it was named, "AST" is the tree a parser gives, "acta" is the record of what was done, and "deref" is reaching through references:

```
Track A (small, concrete, unblocked now):
  Udon Parts 1–3 (core / kernel / syntax, using existing Alloy + OCaml)
    -> Udon parser (generic AST)

Track B (semantic modeling layer, can run in parallel):
  Address Theory (Part I already drafted) + GPML core (shapes, links+counts, rules/views)
    -> Udon Part 4 (udon-schema = GPML + Address Theory bound to Udon)

Join:
  Udon parser + Udon-schema/GPML + Address Theory
    -> Don (store spec, store composition, event log, name log, deref, schema evolution)
      -> Verisectorium (its ontology in udon-schema/GPML; its corpus & acta in Don)
        -> bootstraps GPML, Udon spec, Don, Verisectorium itself, AAT, ...
```

**What I thought it got right.** Track A is separable for a principled reason: text to a generic tree needs no schema, no store and no resolution.

**What I thought it got wrong.**

- It gives the modeling language's core as "shapes, links+counts, rules/views", which is the static half. Of note 31's three things that cannot be added later, it puts two (time, and what a failed rule does) inside don. An earlier seven-step list of my own had the same flaw.
- It places verisectorium last. The engine is last. The model is first.
- It draws A and B as independent, when udon's Part 1 is the smallest real model there is and already exists by hand in two notations.

**What the other agent thought I got wrong**, in its reply, and it was right. I had offered a table of four stages with one project as the instrument of each (text read: udon; shape and links checked: Chikara; changes admitted: don; everything settled for a reader: verisectorium). It rested on a hypothesis that four things are one idea: note 31's layers of gates, the address theory's stages, the sketch's numbered pipeline, and the "multi-pass" at the end of his chain. Its objections:

- Chikara is not a stage between udon and don: "it's the *modeling language* describing schemas, rules, transitions, and views across them." And links cannot be checked before a state exists.
- The things I grouped are "at least **two distinct mechanisms** that behave differently on failure": pipeline or binding-time stages, which "transform representation $A$ into representation $B$", and gates over a record, which "govern what facts enter the record and what is owed afterward". Its advice: "Don't assume those are one primitive on page 1 — test whether they unify when you attack that page in Alloy."

It accepted the reordering, and offered five primitives for the first page, quoted in section 9.

## 7. What happened to "layer"

Note 31 has a gate with three answers and has each rule name the layer at which it is due (section 1.8). Two changes came out of the exchange.

**The gate has two answers.** The other agent's formulation, where `world(at)` is the state computed from the record up to a point:

> - Every **rule** is just a declarative predicate (or violation query) over `world(at)`.
> - Every **command/milestone gate** (`WriteDraft`, `Commit`, `AcceptToCanon`, `CloseChangeset`, `Deliver`) is still ordinary **2-valued** (refuse, or emit facts): it simply names *which rules must hold (or be waived)* for that command to be admitted.
> - **"Accepted, and now unsettled" (`frontier`)** is then not a 3rd primitive return value of a gate or a closed-scope owner — it is simply the **derived view** of rules required by an outer gate (e.g., `SteadyState` / `Deliver`) that currently fail after an inner command (e.g., `EditSegment`) was admitted.

This is simpler than note 31's, and it is what the verisectorium model already says: where the work is unsettled is one of the four computed readings, and the 11-10 builds computed it as a pure function twice. It also answers a question those builds raised, "is a state that breaks it refused, or allowed and owed?": a rule is a refusal when the innermost write requires it, and shows up as unsettled when only an outer gate does.

**Layers are not a line, and the outer gates already have a declared form.** The reformulation has each gate name its rules, where note 31 had each rule name its layer. The model is on the gate's side, and concretely so: the outline declaration of section 1.2 is exactly a gate that names what it requires. It corrects my first statement of this in two ways.

- A canonical outline's requirements are not all blocking. Each is marked blocking or only shown. A two-valued gate has to carry that, or everything a reader would merely like to know becomes a reason the work cannot rest.
- An outline requires things that are not rules about pieces: an order, a size limit, who may see it.

And since a body of work has several canonical outlines, each at rest on its own terms, the outer gates are plural and their requirements need not be nested inside one another. A ladder of layers, as in note 31's table and in my four-stage table, is already false of the model.

## 8. The principle underneath

My synthesis. It comes from the same line of thought as the notes it draws on, so its agreement with them is not support.

1. **What is written is immutable versions of things that have identity.**
2. **Everything done, or computed and then written down, says what it relied on, and speaks only for that.**
3. **How anything stands is computed from those two wherever it can be, in place of being simply asserted. Where it has to be asserted, the assertion is itself a thing done.**
4. **Rest is said per reader.**

The second line is the one that recurs in every track under a different name:

| Where | The recorded result | What silences it |
|---|---|---|
| Verisectorium | a check of a piece at a version, by a method, having read these other pieces at their versions | any of those versions being replaced |
| Address theory | a reference reached through early, its result written into the document | the world moving after the moment it was asked as of |
| Chikara | a lowered file: OCaml types generated from one version of a schema | the schema changing |
| Any of them | an assembled outline; a page shown to a reader | any piece it drew on changing |

Two limits on that line, both from the current model.

- **It is clean only where what was relied on has a version.** For a thing outside with no version (the fourth kind in section 1.2), nothing announces that it moved. What stands in for "its version changed" is his two questions: how likely it is to be stale by now, and how long this use can afford that.
- **Evidence against a piece is deliberately not silenced by a rewrite.** That is the chosen rule of section 1.2: the question it puts is about the piece and stays until answered. So the line holds for confirmations and for derived results, and has one stated exception.

The strongest result behind the line is from the 11-10 builds, in their terms: what is unsettled about a set of pieces depends on nothing outside what those pieces read. It was proved in Ada/SPARK (656 checks) for every choice of kinds within small bounds, and tested in OCaml (19.8 million checks without a failure). It was proved for the nine conditions as then worded, so it is among the things to run again (section 9).

Joseph's own sentence from 2026-11-10 says the dynamic more shortly: "this perturbation makes these things now inconsistent-- and it isn't stationary until it's all consistent again".

**This is where I would look for the unity I first called "stage".** A pipeline stage that reaches through a reference and writes the result down has made a recorded result that relied on something, of the same form as a check. If that holds, the other agent's two mechanisms meet at one point. It is untested, and claim 7 in section 9 is the test.

**How the four divide, on this reading.**

- **Udon** is how versions are written. A version is identified by its content, so something has to say when two texts are the same content. Udon's kernel form (its Part 2) and a stated rule for when two trees are equal are what would say it for a document.
- **Chikara** is where kinds and their fields, contained shapes, links, rules, and each outline's declaration are written, and from which the lowerings are made.
- **Don** holds the versions and the record and does the computing: the state, the four readings, and at what moment a reference is reached through.
- **Verisectorium** is one library of kinds and questions and the practice around them.

## 9. The first step: the shared base

### What it has to say, in current terms

Four declared things and two recorded things, with everything else computed.

| | What | Fields |
|---|---|---|
| Declared | a **kind** | its fields (the questions that can be asked of a piece), each marked found out or decided, and which are determinants; what it contains and what it points at, with how many |
| Declared | a **rule** | a statement over the state that is true or false of it |
| Declared | an **outline's requirements** | the six fields of section 1.2: reader, what it includes, what it requires (each blocking or shown), order, size limit, who may see |
| Declared | an **outside thing** | a locator; a version if it has one; for one without, an expected rate of change and, per use, how long staleness can be afforded |
| Recorded | a **version** of a piece | its content, identified by content; which piece it is a version of |
| Recorded | a **thing done** | who or what; about exactly what (piece, version, part); by what method; what it relied on; and either an outcome (found out) or what was actually done in deciding and in whose located words (decided) |

And, recorded as a thing done but kept open against a piece and not a version: a **question** put to a piece.

**The order of the record** is his, stated on 2026-11-10 and quoted in section 1.9: a clock and an additive base; several serial steps that count as one logically simultaneous change; resting states distinct from the steps between them; and the ability to rewind, unstage or fork at a resting state. The current model says the same in a sentence: "Work is done off to the side and rejoins as one step. An attempt can be abandoned without losing what it found out, since what was found out is about a version, and a version is the same thing wherever it appears."

### The other agent's five, and what I would amend

Its offer for the first page:

> 1. **World** — relations + contained value shapes (keeping contain vs. point distinct).
> 2. **Record** — append-only facts (linear vs. causal DAG decided explicitly) with total `apply` computing `world(at)`.
> 3. **Rules & Derived Views** — pure predicates and queries over `world(at)`.
> 4. **Gates** — per-command `execute` checking a named set of rules (refuse, or emit facts).
> 5. **Lookups** — scope-graph queries evaluated `as-of` a point in the record, with critical-edge *invalidation* across transitions (which handles renames/removals without needing Statix's "grows only" assumption).

(`apply` and `execute` are Commanded's two functions, from section 1.5. "Total" means it cannot fail. A "causal DAG" would be a record ordered only where one fact depends on another.)

| Primitive | Amendment | From |
|---|---|---|
| World | Things have identity and immutable versions; the world at a point is a choice of one version of each. | the model: what was written |
| Record | Ordered and only added to, with work off to the side that can be rewound or abandoned and that rejoins as one step. `at` is a point on such a line. The five list linear versus DAG as a choice to make; on Joseph's words of 2026-11-10 it is made. | his statement |
| Record | Two sorts of fact with different laws. Something found out is about versions and stays known wherever those versions are, including after the attempt it was made in is abandoned. Something decided holds while what it rested on holds. | the model's two kinds of answer |
| Record | Every thing done says what it relied on and by what method. | the model: what was done |
| Rules and views | No rule may be conditioned on how well something stands or on whether the work is settled. The 11-10 builds found, twice and independently, that with such a condition "one piece and one decision have no answer at all". | the builds; to be re-run |
| Rules and views | What a rule reads must be computable from the rule. Otherwise the result that what is unsettled about a set depends only on what the set reads cannot hold. | my inference |
| Gates | The outer gates are outline declarations: plural, not nested, with requirements marked blocking or shown. A rule is a refusal where the innermost write requires it. | section 7 |
| Lookups | A lookup as of a point on a line has a fixed answer, because that state never changes. Only an answer written down and carried forward can go stale, and it is then a recorded result that relied on something, like any other. | the other agent's own point; section 8 |
| (missing from the five) | Things outside, and the two-question form of staleness for those with no version. | section 1.2 |
| (missing from the five) | Bringing in: a source accounted for in full, a decision per chunk. | section 1.2 |

**Deliberately left out of the base.** Whose evidence counts and who may decide what. Who did each thing is always recorded. Joseph, 2026-11-10, as an earlier note quotes him: that question "should be its own separate concern completely so we can make it initially 'any'".

### What the 11-10 formal work is worth here

It is the only formal build of the model, so I do not want to discard it, and it is in superseded wording with rules that have changed, so I do not want to build on it unexamined. What I take from it:

| Result, in current words | How well known then | Status now |
|---|---|---|
| Where the work is unsettled can be a pure function of the state and the record | built twice | carries over; it is the model's own claim |
| Having no order among things done is unworkable | found by both builds | carries over; his statement followed from it |
| Settledness has a definite answer provided nothing owed is conditioned on how well something stands | proved in Ada within small bounds; counterexample found by both | re-run against the current two conditions |
| Adding a confirmation never makes anything newly unsettled, under three stated conditions | proved in Ada; 118 million additions in OCaml | re-run |
| What is unsettled about a set depends only on what the set reads; two attempts off to the side that each leave their own part settled combine | proved in Ada, second round | re-run; "what each condition reads has changed in four places" |
| A check that read two parts of an outline together ties two otherwise unrelated repairs to each other; checks made part by part do not | shown by example in both | carries over as a caution about how "what it relied on" is recorded |
| When a found defect still stands | four ways to shed one under the kernel's wording | superseded twice; test note 30's chosen rule instead |

### The claims to break, fixed before the attack starts

His warning about small examples and a growing vocabulary is quoted in section 5. An Alloy attack is that activity, so I would bound it by this list and add nothing to the base that none of these forces.

Re-run from the earlier work, against the base as stated above:

1. The state is a function of the record.
2. With nothing owed conditioned on standing, settledness has a definite answer; with one such condition there is a small counterexample.
3. A confirmation never makes anything newly unsettled.
4. What is unsettled about a set depends on nothing outside what the set relied on.
5. Two attempts off to the side, neither of which read what the other changed, can both rejoin, in either order, to the same state.
6. Note 30's chosen rule: a question put by evidence against a piece is not closed by a rewrite, and is closed only by something other than whoever made the repair. The earlier wordings each had holes; does this one?

New:

7. A reference reached through early, with its result recorded as something that relied on what it read, is silent exactly when something it read has changed, and never otherwise. This is the test of whether pipeline stages and gates are one mechanism.
8. A rename, recorded as a fact, leaves every lookup's result unchanged.
9. A fact admitted at a point is never refused by a rule introduced later; it can only show up as unsettled.
10. Two canonical outlines over the same pieces, with different requirements, can each be at rest or not independently, and a requirement marked "shown" never keeps either from rest.

One practical limit: Alloy's own notion of time is one line of whole-world states. Work off to the side would have to be modeled as things, as the two earlier builds did.

## 10. The order

| Step | What it is | Takes in | Shows it worked |
|---|---|---|---|
| 1 | The shared base: section 9's table, written out in a page or two and attacked in Alloy on the ten claims | the current model (note 30 and its addendum); note 31 and its addendum; the address theory's definitions; the 11-10 builds as prior evidence | each claim holds within a bound, or a smallest counterexample and a changed base |
| 2 | Udon Parts 1 to 3, and a parser to a generic tree. Runs beside step 1 | the Alloy statement of the core and the older definition files; the archived spec effort as a source of pieces | a compliant parser; a kernel form in which two texts can be said to be the same content |
| 3 | Chikara's static fragment (kinds with their fields, contained shapes, links with counts, whole-state rules, outline declarations) in a throwaway syntax, with lowerings to Alloy, to OCaml, and to the rows of a spec outline. First model: udon's core. Second: the record that udon's decision log and the verisectorium change log already instantiate. Third: one pilot's outline declarations | step 1 for what a state and a rule are; step 2's Part 1 as the known answer | the generated Alloy and OCaml for udon's core agree with the hand-written ones, and Part 1 becomes one source; the two real logs load, or fail to, for reasons worth knowing |
| 4 | Don: the record and gates of step 1 made to run over udon documents; the store spec; the stage at which each reference is reached through; names kept with history; shapes during a change | steps 1 to 3; Rowan's store composition and schema evolution | one hand-kept body of work (udon's spec is the nearest) served from don, with its files as a projection |
| 5 | The verisectorium engine: the model's kinds and outline declarations written in Chikara, content and record in don | all of the above | the screen sketched in note 30 (what has piled up, what is waiting on whom, where the work is unsettled for each reader) shown for a real body of work and true |

Four notes on it.

- **Step 3 does not wait for step 1 to finish.** The static fragment needs only what a state and a rule are, and Alloy's own definition of those (a world assigns a set of tuples to each relation; a rule is a statement true or false of such a world) is enough to start. What has to be right from the start is that a model is defined over a record and not over a single state, even while only the single state is implemented.
- **The loop he asked about.** He acknowledged "there will probably need to be loops for bootstrapping what are initially more adhoc approaches". Udon's spec is kept by hand as a verisectorium while step 2 runs; step 3 makes its Part 1 one source; step 4 serves it from a store; step 5 gives it the engine it is already following by hand. Each step replaces one hand-kept thing, which is his aspiration from section 3, held as a check on each step and not as a rule that could refuse a wise one.
- **Chikara's surface moves to udon** when Parts 1 to 3 are pinned, and Part 4 is then Chikara written in udon. Dense rule expressions can sit in code fences, as he said.
- **What this order leaves out.** The table is the database side: what is stored and what must hold. His correction in section 1.2 names the other side: rates, what sits between sources and outputs, and how much one reader can take in. Nothing in the five steps addresses it.

## Not sure of

- **Whether the earlier results survive the current conditions, and then survive declared rules.** Two separate steps. The proofs were about nine conditions as worded on 11-10. The current model has two, and Chikara would let an author declare rules. I expect the results to need restrictions on the rule language (what a rule reads is computable; more confirmations never lower how a piece stands; nothing owed is conditional on standing). I have tried none of it.
- **Whether a reach-through result really behaves as a check.** Claim 7. If it fails, the other agent's two mechanisms stay two.
- **Whether the two kinds of answer belong in the base or only their laws do.** The base needs a fact that is about versions and known everywhere, and a fact that holds while what it rested on holds. Whether those are exactly "found out" and "decided" is unexamined; the addendum to note 30 lists that pair as the one thing its author had "not kicked … at all".
- **Containing, and "held by exactly one".** When one piece contains another, is "contained by exactly one" a fact of what a contained piece is, or something a state can violate? Udon's core answers it one way (a child has one parent, by construction) and the 11-10 builds answered it the other (an id in a table, with a rule). Chikara's contain-versus-point choice has to say which.
- **What a "reader" is.** The base takes "a reader" as a field of an outline. The addendum to note 30 found that every reader the pilots named is "a role, a task or a moment" and none an individual, against note 30's own wording, and lists it first among the phrases not yet examined.
- **How large step 1 is.** I say a page or two. Every earlier attempt at the model "at its real size" came out several hundred lines.
- **Where a change to the declared kinds and rules is itself recorded.** Note 31 calls the design in which the schema is a document in the store the cleaner one, and says it has a bootstrap problem. Step 4 cannot avoid it.
- **How much I have still not read.** Note 28, and the pilots themselves, which are kept outside this repository.

**What would show this wrong.** A claim on the list that holds only for the 11-10 wording and for nothing the current model says. A real body of work whose outer gates cannot be written as outline declarations. A recorded result somewhere in these tracks that stays valid after what it relied on has changed, other than under the stated exception. Step 3 needing something from step 1 that step 1 cannot supply without don existing.

## What this rests on

**Read whole, by me, in this session.**

| Where | What |
|---|---|
| Verisectorium, `msc/notes/` | 13; 22; 23; 27; 30 and its addendum; 31 and its addendum; `00-INDEX.md` |
| Verisectorium, elsewhere | `README.md`; `jaw-notes.md`; `core/model.outline.md`; `core/praxes/working-on-core.md`; `core/def/` decision, act, changeset, steady-state; `msc/scratch/kernel-2/KERNEL-SPEC.md` |
| Udon (`~/src/arch/firmatum/udon`, branch `v2`) | `msc/notes/2026-11-27-where-things-stand.md`; `DECISIONS.kdl`; `spec/canonical.outline.md`; `spec/alloy.outline.md`; `spec/alloy-def/core.md`, `root.md`, `verify.rb`; `spec/PRAXIS.md`; `spec/.kinds/term.kdl`; `msc/spikes/2026-11-23-ocaml/README.md`; `.archive/v2/notebook-sketch-pipeline.md` and its photograph |
| Address theory (`~/src/address-theory`) | `CLAUDE.md`; `ADDRESSING-THEORY.outline.md`; all seven `def/*.ud`; `inf/RESULT-AND-MOMENT-2026-10-09.md` |
| Rowan (`~/src/rowan`) | `docs/dev/adr-001-store-composition.md`; `docs/dev/adr-003-document-schema-first.md`; `docs/usr/10-schema-evolution.md` |

**Where the quoted sentences are.** His opening description, his description of Chikara, his three steers, "deprecated", and his remark on the earlier version of this note: this conversation, copied by hand from his messages. "Store is the authority": note 31. The causal-ordering statement: note 23 and the kernel spec, where "additive" is spelled as he typed it. The perturbation sentence: the working notes of `core/def/act.md`. The myopia warning: the working notes of `core/model.outline.md`. "Initially 'any'" and "the two critical atomic components": note 22's footnotes. "Computed instead of simply asserted wherever possible": note 27. His corrections on the database reading, on pseudo-generalizations and on personifying; his two staleness questions and "meta-data + expected obselescence curve" (his spelling): the addendum to note 30. The pilots' declaration lines: the same addendum, which quotes them from the pilots' files. The Rowan message of 2026-07-16: his message history. The don asides: the address theory's October note; `sop/influx/jaw-proposal-and-feedback.md` in udon's archived spec effort; the archived session record of 2026-11-20.

**Not read.** Note 28; notes 22a, 25 and 29; the four pilots and the two readings across them (local only, outside this repository); the two kernel builders' accounts and their code; the rest of `core/def/`; udon's `spec/def/` and `spec/.influx/`; the OCaml spikes' own findings files; any of Rowan's code; the AAT preparations; vsect 0.1; the scope-graph papers.

**Second-hand.** Everything about the pilots is the addendum to note 30, whose author read all four but opened none of the four bodies of work. Every count and proof result from the 11-10 builds is the lead's account of the builders' accounts. Everything about Statix and scope graphs is the addendum to note 31. Commanded is a research note as note 31 relays it. What the OCaml spike rejected at compile time is from its summary and from note 31. The other agent's text is as Joseph pasted it.

**Searches, and their limits.** That don has no file of its own rests on one grep of five live trees for a handful of phrases and one search of his message history. Transcripts may hold more.

**Two cautions on weight.** Everything here that agrees with the notes it draws on was written after reading them, and none of those notes, apart from the first section of note 30 and the passages where he is quoted correcting something, is his. And this note went through two versions that leaned on superseded material before this one; the same could be true of this version in ways I cannot see from inside it.

---

## Appendix, 2026-12-01 (later): what a fresh read changed

*Added by the same session after `32-tracks-conclusions.feedback-1.md` came back: a fresh Fable 5.2 agent, launched at Joseph's request with discretion over the whole estate and asked for framing and underlying principles. I read its file whole, read the one primary it cited that I had never opened (`~/src/arch/notes/NORMS.md`), ran `vsect` in the mathematical theory's repository to confirm its totals, and found four of its quotations of Joseph in his message history. Everything above this line is as it stood before that read, apart from one correction (that vsect 0.1 did run a verisectorium). Where sections 8, 9 and 10 above differ from the revised `32-tracks-conclusions.md`, the conclusions file is the later thinking.*

Six things the first version missed, and what I did with each.

1. **It described a finished store and not how a store gets there.** In section 9 a kind declares its fields before anything is written. His norm, in his own hand, is the other way round: a thing is first only called by a name ("Would you add such-and-such to the project's TODO?"), then is a loose markdown file, then loose udon, then schema-controlled, then several files, then a directory, then one record per file, each step "*without changing how it's called / communicated*", and "even *without* specialized tooling … it is *already* better than stalling at TODO.md". The conclusions now have two principles for this: a thing is called by one name from the start, and nothing has to be declared before it can be written.

2. **It split "declared" from "recorded".** A kind, a rule and a reader's requirements are written, change, and are relied on, so by this note's own first two principle lines they are versions like any other. Section 10 filed a change to the model under what step 4 "cannot avoid". The conclusions now treat a change to a declaration as an ordinary change: what was written under the earlier form is still there, is shown as not yet conforming, and can be counted. The feedback quotes him from 2026-07-28 on this: "a purposeful contraction / schema mutation that is *meant* to be an adjudication point".

3. **Its second principle line was true and too coarse.** "Speaks only for what it relied on", read as whole versions, is what vsect 0.1 ran. By the feedback's account of that tool's own review, about 3 of 120 lapsed checks had actually been touched by the change that lapsed them. What carries the weight is what a result observed of what it relied on, and whether a later change is a change for it: computed where there is a normal form (udon's kernel is the one case in these four tracks), judged and recorded where there is not. The line is restated that way.

4. **Its "shared base" was three levels in one table.** What any model is; what any store keeps; what a verisectorium is. I had written that verisectorium is "one library on top" and then put its outlines, readers and questions into the base. Udon's core, the first model in my own order, uses none of them. The conclusions now have three tables. A gate that names its rules is in the first; an outline for a reader is one kind of gate, in the third.

5. **It said how the work stays honest and not what it is for.** The conclusions now open with a purpose, marked as a synthesis of his statements and not his sentence, and the table of the four says what each is for before what it supplies. Each layer's test now includes whether an arriving mind is better off.

6. **Section 10 is a dependency order presented as a build order.** He described these efforts as mutually dependent, each advancing the other a little at a time. The conclusions keep the five rows as what needs what, and say the building is a thin pass through all five on one real body of work. Two further changes there: the written-down base is checked first by replaying records that already exist, and by Alloy second, since formal checking cannot say which counterexamples matter (his "the wrong universe was pushing back", 2026-11-21); and a model lowered to the files a hand-kept verisectorium needs is named as possibly the first useful product, since it needs neither don nor the engine.

Smaller things taken from the feedback's own addendum: section 9's claim 8 (a rename leaves every lookup unchanged) is false for a lookup that works by a test run at the time of use, and is restated for maintained names only; three of the claims may be one known condition (a spike of 2026-11-11 found the model as then written stratified); git, on which every one of his stores already sits, was not mentioned and is now listed as deciding most of don's size.

What I did not take up, and why. The feedback's suggestion that "rest is said per reader" belongs to the verisectorium library and not the base: taken, by moving it there. Its reading that his "store is the authority" is about where authority ends up and not a requirement that a store be fully declared first: I agree and have written the conclusions that way, and it is his to correct. Its section on what each step asks of him: reduced to one line, since the detail is about practice and not the plan.

One caution on weight, which the feedback states of itself: its first, second and fourth points are each built from a handful of his sentences found by search across a year, and it did not read notes 27 or 28, the address theory, or `core/`. And the pattern of this note is now four versions in two days, each corrected by something outside it. I would expect that to continue.

## Appendix, 2026-12-02: what was removed from the conclusions file

*Added by the same session. Joseph rewrote the top of `32-tracks-conclusions.md` (what the four are for, and a table of their responsibilities) and, reading down from there, said of the five "principles" below it that they "don't make sense to me still", and of the file as a whole: "It feels like there's a lot of digging to get to anything meaningful still in this conclusion".*

Asked which project the first of the five belonged to, I could only answer "Don". Sorting all five that way showed three were requirements on Don and two were what the verisectorium model already says. None was a principle of the four together, and the word "name" in them had been covering three different things (a collection's base name, a record's key, a field's name). What did make sense to him as a responsibility of Don was the plain statement under them: that Don maintains bindings.

So everything below his table was replaced with, for each project, a list of things it has to do in concrete terms, then what depends on what, then a five-step sequence. Removed from the conclusions file, and recoverable from commit `042fb50` of this repository: the five principles and their glosses; the section on what vsect 0.1's run showed; the three tables of levels (any model, any store, what a verisectorium adds); the eleven claims; and the lists of what the plan does not cover and what would show it wrong. They were my constructions and the fresh agent's, made in a day, and they should be read as conjecture.
