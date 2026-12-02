# What a notation for modeling domains needs at its base

*To Joseph, and to whoever picks this up without the conversation it came from. Written 2026-11-29 by a Claude Fable 5.2 session, at Joseph's request, after three days of his questions (2026-11-27 to 29) about Alloy, OCaml, Ash, Rowan and event sourcing, and what they have in common. It is a proposal. Nothing in it has been built or run, and he had not read it when it was filed. His own words from the conversation are quoted and marked as his; everything else is my reading. Each section says where its material comes from: a file I read, or general knowledge I did not check. The last section lists both in full.*

*Revised the same day at his request, to carry the details behind each point instead of assuming them.*

*An addendum, `31-addendum.md` beside this file, covers the formal semantics of the outside tools (Alloy, scope graphs and Statix, set-theoretic types, Gel) and what applies from each. It also revises one point here: section 2 treats shapes and pointing as two halves, and the addendum's section 4 shows the first can be written in the second's terms.*

---

## In short

1. The four notations Joseph asked about describe different things. SQL and Alloy describe a whole world at once, as tables of ids. OCaml and Elixir types describe the inside of one value. A modeling notation needs both, and they fit together because both are about sets.
2. The author has to choose, link by link, between containing a thing and pointing at it. None of the four tools offers both natively. Udon does.
3. The store is the authority, and every change passes a gate. The gate can refuse, accept, or accept and leave something unsettled. A rule says at which layer it is due.
4. What the store holds is a record of facts in order. The current state is computed from it. Deciding and applying are separate.
5. When the model itself changes, names are handled by a log and shapes by set operations. Answers about a piece are never converted automatically.
6. Three things have to be in the base from the start: contain versus point, time, and what a failed rule does. Most of the rest can be added later.

## 1. Four notations, two subjects

*Alloy: from the tutorial in `~/src/alloy-tutorial` and the Alloy fork's note in `msc/scratch/spike-formal-perspectives-2026-11-10/alloy/`. Types: general knowledge.*

The same small model, four ways:

```sql
CREATE TABLE person  (id PRIMARY KEY);
CREATE TABLE grp     (id PRIMARY KEY, owner_id NOT NULL REFERENCES person);
CREATE TABLE members (grp_id REFERENCES grp, person_id REFERENCES person);
```

```alloy
sig Person {}
sig Group { owner: one Person, members: set Person }
```

```elixir
@type group :: %{owner: person_id, members: [person_id]}
```

```ocaml
type group = { owner : person_id; members : person_id list }
```

### Alloy is fully normalized SQL with the columns reduced to ids

Alloy has one kind of value: a relation, which is a set of rows of ids. There are no records, no nulls and no nested values.

- A **sig** is a one-column table.
- A **field** is its own table, and its first column is always the sig it is declared in. `owner` above is a two-column table (group, person). So is `members`.
- `g.members` is a join that drops the matched column: the people in `g`. Because `members` is one global table, `members.p` works as well: the groups `p` is in.

A field can have more columns. This one, from Jackson's address-book example, is three wide:

```alloy
sig Name, Addr {}
sig Book { addr: Name -> lone Addr }
```

```sql
CREATE TABLE addr (book_id, name_id, addr_id NOT NULL,
                   PRIMARY KEY (book_id, name_id));
```

`->` means "paired with", not "mapped to". `Name -> Addr` alone allows any set of pairs. The mapping behaviour comes from the word in front of a column, which limits how many of that column there may be for each value of the other:

| Declaration | Meaning |
|---|---|
| `Name -> Addr` | any pairs at all |
| `Name -> lone Addr` | each name has at most one address |
| `Name -> one Addr` | each name has exactly one address |
| `Name lone -> Addr` | each address belongs to at most one name |
| `Name some -> lone Addr` | at most one address per name, and every address has at least one name |

A relation is a set, so it cannot hold the same row twice. That is why "at most one address per name" and "no name appears in two rows" are the same rule. Each book here is a dictionary from names to addresses. Udon's Alloy model of its own core uses the same shape: `attributes : Name -> lone Attribute`, at most one attribute per name on each node.

Four more things about Alloy that matter for using it:

- **It shows what you allowed, not what you meant.** Run the address book and some instances contain names and addresses that are in no book. Nothing said they had to be. This is the tool working.
- **A `fact` removes worlds; a `pred` describes them.** Anything that a state may fail has to be a pred. Moving a rule into a fact makes every later check about a narrower model, and no output says so.
- **Results are lopsided.** A found example or counterexample is certain. "None found" means none up to the size searched. If the facts contradict each other, no world exists and every check passes; the guard is to keep a plain `run` beside each `check` and confirm it finds something.
- **Its values are thin.** Integers are a few bits wide, strings are opaque labels, there is no recursion (closure, `^r`, covers most of that need), and it refuses to quantify over all sets or all functions.

### Types describe one value

A group contains its owner and its list. A type rules out badly shaped values, one value at a time, before the program runs. A rule that spans two tables ("the owner must be one of the members") is one line in Alloy, a trigger in SQL, and cannot be said in an OCaml or Elixir type; you write a function that checks it.

OCaml's alternatives are closed and named: `type t = I of int | S of string`. There is no bare "int or string", no "A but not B", and two types with the same shape and different names are unrelated.

### Set-theoretic types

These take "a type is a set of values" literally, and allow *or*, *and* and *not* on types. Subtype means subset. A schema change, in Elixir's notation as I recall it:

```elixir
old = %{name: binary()}
new = %{full_name: binary()}

old or new        # what must be accepted while both exist
old and not new   # the records still to convert
```

Both lines are ordinary types. Elixir also separates a closed map, `%{name: binary()}`, from an open one, `%{..., name: binary()}`, meaning "at least this key". CDuce, an ML-family language built for XML, adds patterns over sequences. A July spike in the address theory's reference folder (`type-algebra.md`) worked out a version of this for udon's own data model. Its results that I would carry: "old or new" and "old and not new" are both types, so the transition and the count of what remains need no extra machinery; and no schema can be read off a body of data without a choice of how far to generalize, so closing a record ("no other keys") is always a decision and never a finding.

### How they compare

| | What it can say | Where it stops |
|---|---|---|
| SQL | Tables, keys, set operations on rows | A table has one shape; "either of two shapes" becomes nullable columns |
| Alloy | Sets, links, counts, closure, any set operation | Members are bare ids with nothing inside |
| OCaml | The exact shape of a value; one of these named cases | No union, intersection or difference of types; no rule across values |
| Set-theoretic types | Shapes, plus *or*, *and*, *not* on them | Still one value at a time; nothing about which things exist or link |

So the two halves use the same operations on different things. The unifying statement is that everything is a set: a value type is a set of values, a kind is a set of ids, a link is a set of pairs, a rule says one set sits inside another, a query is a set expression, and a schema is the set of worlds it allows.

Alloy can stand in for a type checker only within bounds. Make values into things, make a type a set of them, and `check { A in B }` will find a value in A and not in B if a small one exists. It cannot prove there is none, and it cannot reason about types of functions.

## 2. Containing and pointing

*General knowledge, plus the seven definition files in `~/src/address-theory/def/`.*

A composite thing can be written two ways that carry the same information:

| | As one shaped value | As rows and links |
|---|---|---|
| A group and its members | `%{owner: p1, members: [p2, p3]}` | a group row plus rows in join tables |
| The members are | inside the group | elsewhere, pointed at |
| To get the other form | flatten it | join it |

Relational tools point at everything and rebuild nesting with joins. Typed values contain everything and add pointing by hand, with ids. An ORM is uncomfortable because it translates between two notations that each assume the opposite.

What decides the natural form for one link is whether the inner thing has a life of its own. Point at it when it has its own identity, can be reached from several places and changes independently. Contain it when it belongs wholly to its owner and is compared by content. Alloy only points. OCaml only contains, natively. Udon has both built in: children are contained, references point.

The contained side is where types belong. The pointing side is what the address theory is about. Its definitions, in plain words:

- **Reference.** Recorded material that stands in for things not at hand. It states how many it expects to reach, and it is written once and used later, while the world may change in between.
- **Two ways it reaches something.** A *binding*: someone maintains a name-to-thing association (a foreign key to a primary key; a filename). A *match*: a test is run at the time of use (a `WHERE` clause; a glob). A binding fails when its upkeep lapses or two things get one name. A match fails quietly, when the world moves and the same test picks out something else.
- **Scope.** Where a set of names is kept and where duplicates count. Scopes link to each other, so a short local name can be reached from far away.
- **Resolution.** A reference, used from a starting scope at a moment, gives a set of results, each with the route taken. Zero and too many are ordinary outcomes whose meaning depends on the count the reference declared.
- **Generator.** Recorded material that produces new material when used: a template, a view, a build rule.

The declared count is the same four-way choice as Alloy's `one`, `lone`, `some`, `set`. A field in a model is a reference with an expected kind and an expected count. The theory's second part is empty so far. What its definitions leave open, in the order I would expect them: what a lookup gives back and when; compound references (an address as a chain of names; directions as steps that require doing something); what is owed when a lookup is stale or early; things that move or are renamed; and who may reach what.

## 3. A sketch

The syntax is invented and stands for nothing but the parts.

```
value Address { street: text, city: text }      -- contained; compared by content

entity Person { name: text, home: Address? }    -- has identity
entity Group  { title: text
                owner:   one  Person             -- pointing, with a count
                members: some Person }

rule  owner-is-member:  all g: Group | g.owner in g.members
view  groups-of(p: Person) = members.p           -- result: a set of Group
```

One navigation operator covers both sides. In `g.owner.home.city` the first step follows a link and the next two go inside a contained value. Alloy's dot already works this way, since looking up a field is a join against a table with one row per thing.

The hard part is not this syntax. Once rules range over whole worlds, "can these rules all hold?" and "does this change preserve that rule?" have no general procedure. The choices are an exact answer for a restricted fragment, a bounded search, or a proof written by hand.

Something close to the first half exists. As I recall, EdgeDB (now Gel) declares object types with links marked required or optional and single or multi, which are the four counts, plus computed properties and constraints.

## 4. Lowering: sending the model to a tool

*The second OCaml spike in `(udon)/msc/spikes/2026-11-23-ocaml/`, whose findings file I read whole.*

To lower something is to translate it from the notation you want to write into one an existing tool understands, so that the tool does the work. The model and the data are lowered separately:

| You write | Lowered to OCaml |
|---|---|
| Schema: a `piece` has a `kind` and an `author` | `type piece = { kind : piece_kind; author : string }` |
| Data: `\|piece[p1] :kind quote :author "Joseph"` | `let p1 = { kind = Quote; author = "Joseph" }` |

Then the OCaml compiler runs on the result, and its errors are the schema check. The November spike did this with a verisectorium store written in udon. A misspelled attribute, a missing required one, a reference to the wrong kind of thing, a draft piece in a slot that requires an accepted one, and a term cited in prose that nothing defines all failed to compile, each reported at the right line of the udon file, with no validator written. Rules that span several records (the maker of a piece is not its checker; nothing relies on itself in a loop) stayed in a hand-written file of checks.

What that spike found about the limits:

- **The data cannot be lowered without the schema.** Which attributes are optional, which repeat, which bare words are enumeration values: all of that comes from the schema. Without one, udon lowers only to a generic tree.
- **A state on a piece lowers to a type only along one axis.** Draft-or-accepted worked. Several independent axes, or traits that add up, fell back to run-time lists.
- **Unordered attributes break OCaml's built-in equality**, so equality has to be written by hand.

Each target keeps only what its own notation can say. OCaml takes one fixed schema version well and has no form for "old or new". SQL takes one shape per table. Alloy takes the links and counts and drops what is inside values; there you lower the schema only, and Alloy invents the instances. Ash and Rowan lower to SQL: "migrations are derived from the resource" means exactly this. Desugaring is lowering within one notation.

The eight-language comparison in note 25 adds one finding that belongs here. When each language was made to write the same small slice of the model, the two that put kinds into types (OCaml, Lean) refused the most at compile time, and the OCaml author's own caution was that a verisectorium then "cannot declare a new kind without this file being edited and recompiled". Generating the types from a schema is the way out of that, which is what the later spike did.

## 5. Event sourcing, and two libraries that do it differently

*Definitions: general knowledge. The two libraries: the first 551 lines of `~/src/rowan/docs/msc/commanded-research.md`, dated 2025-12-21. I read that note and not the libraries, so details may have moved.*

The core idea: the authority is an append-only record of what happened, and the current state is computed from it.

| Term | Meaning |
|---|---|
| Event | A record that something happened, in the past tense, never changed afterward |
| Log (or stream) | The ordered, append-only sequence of events, usually one stream per thing |
| State | The result of replaying the events in order from an empty start |
| Command | A request to do something; checked against current state, then refused or turned into events |
| Aggregate | The cluster of things whose rules are checked together in one command |
| Projection | A table or view built from the events for some reader; disposable and rebuildable |
| Snapshot | A saved state at some point in the log, so replay need not start from the beginning |
| Upcasting | Converting old events to the current shape as they are read; stored events are never rewritten |
| Process manager (saga) | Something that watches events and issues further commands, for work spanning several aggregates |

The usual practices: commands and events are kept apart; writes (commands in, events appended) are separated from reads (projections), which is what CQRS names; a mistake is corrected by a later event and never by editing; a past state is had by replaying up to a point; and events are named for intent, so "address corrected" and "customer moved" are different events though they change the same field. The known hard parts are changing an event's shape after many are stored, rules that span aggregates, projections that lag the log, and data that must be removed.

### Commanded

A standalone Elixir library that follows the pattern above directly. Every command, event and handler is written by hand. Its central device is two functions per aggregate:

```elixir
# Deciding. May refuse.
def execute(%Account{status: :active}, %DebitAccount{amount: amount}) when amount > 0 do
  %AccountDebited{amount: amount}
end
def execute(%Account{status: :closed}, _command), do: {:error, :account_closed}

# Applying. Must never fail, because it also replays history.
def apply(%Account{} = account, %AccountDebited{amount: amount}) do
  %Account{account | balance: account.balance - amount}
end
```

Other things the note records about it:

- **The deciding state is kept minimal.** An aggregate holds only what its rules need. Everything a reader wants belongs in a projection.
- **Upcasting is built in.** A small function turns a version-1 event into version 2 as it is read, so every consumer sees only the latest shape and stored events stay as they were. The note's stated limit: this handles backward-compatible changes; a breaking change needs a new event type.
- **Two writers are caught by a version number.** Each append states the stream version it expects. The database refuses the second of two appends at the same version, and the loser retries on fresh state. No locks.
- **A projection can opt into being current.** By default projections catch up later. One marked "strong" makes the command wait until it is up to date.
- **Sagas run the other way from aggregates:** events in, commands out. A compensating command must be safe to repeat and must not fail.
- **Two traps.** Changing an aggregate's shape without bumping its snapshot version reads old snapshots wrongly. Renaming a projector creates a new subscription that replays everything and can duplicate data.
- **Tests are plain.** Given a state and a command, assert the events. No database.

### AshEvents

An extension to Ash that gets event sourcing without a separate event vocabulary. Every action on a tracked resource is recorded automatically, in one log table for all resources, as: which resource, which record, which action, the inputs, and a version number. Replay clears the data and runs the actions again in order.

- **Inputs and system-added values are stored apart.** `data` holds what the caller gave. `changed_attributes` holds timestamps, defaults and generated ids. Replay reuses the original generated values, so a replayed record keeps its original timestamp.
- **Hooks are skipped on replay,** so an email is not sent twice. The recommended pattern follows from that: make the side effect its own tracked action ("send this notification"), so it is in the log and is not re-run.
- **Old events are routed, not converted.** Each action has a current version. An event recorded under an older version is sent to an action kept for that purpose, and one old event may be routed to several current actions, even on other resources. This can restructure a model, which upcasting cannot.
- **It can run as an audit trail only,** with no replay, by declaring no versions.
- The note's open questions about it: how replay routing is tested, what happens when one action calls another, and whether there are snapshots.

### The difference that matters

| | Commanded | AshEvents |
|---|---|---|
| What is stored | what happened ("account debited") | which action was called, with its inputs and what it changed |
| Replay | runs `apply` only | runs the actions again |
| Needs old decision code to replay? | no | yes; hence routing old versions to kept-around actions |
| Old events after a model change | converted on read (upcast) | sent to code that still understands them (routed) |
| Cost | every command, event and handler written by hand | none; derived from the action declarations |

Joseph: "I definitely like Commanded's approach generally, I think. It seems more principled." I agree, for the second and third rows. A record of facts can be replayed forever with nothing but the apply functions. A record of calls depends on old code being kept.

## 6. The store is the authority

I first assumed that edits arriving from outside any gate were the permanent condition. Joseph corrected that:

> "Verisectorium has always assumed that it is evolving toward a system where all changes are gated and passed in through `vsect` or something ... I think we can assume that "store is the authority" and any "file as authority" is a temporary workaround as the systems are coming together."

So the base case is the gated one, which is the arrangement Ash and Rowan have. His reason for pointing at Rowan in particular was that it "added to ash's "primarily rdbms" the concept that had been developing of versioned schema-based document-based stores (yaml and json etc.)". The file-based stores (udon's spec, this repository's `core/`) are scaffolding. If their files already have the store's shape, pieces plus a log of what was done, loading them later is an import. `DECISIONS.kdl` in udon and `core/log.kdl` here look to me as if they do.

Three things follow from the gate.

**Deciding and applying are separate,** as in Commanded. Rules live only at the gate. An old fact was admitted under the rules of its day and cannot be refused later. A new rule can only produce a reading that shows what no longer measures up.

**The record holds facts.** "This was checked against that version, with this outcome" is a fact.

**The gate has three answers.** Refuse, accept, or accept and leave something unsettled. The third is what a rewrite does to a piece's checks, and what a new rule does to old data. Ash and Rowan have the first two.

Joseph's account of why the third exists:

> "Every system (just about, it seems) -- needs an allowance for an intermediate inconsistent state ... There will very likely almost always need to be (or want to be) several layers-- with their own gates (hence static ones earlier than dynamic ones etc.). Verisectorium has the job of assuring essentially the outermost loop / consistency (or other high-order truth-fitness) check-- one where what constitutes a fully coherent checked step might include multiple commits, multiple schema changes, and high level adjudications and decisions"

| Layer | Where things may be inconsistent | Gate | What can pass it |
|---|---|---|---|
| Value | text being written | parse and type check | a compiler |
| Record | a change being assembled | validations | the framework |
| Transaction | several writes in flight | constraints at commit | the store |
| Verisectorium step | several commits and schema changes | everything settled for a reader | checks by other minds, and decisions |

So a rule should name the layer at which it is due. "Unsettled" then means only that the rule is due further out. A static check is a rule due at the innermost gate. SQL has the two-layer case: a constraint declared deferrable is checked at commit and not at each statement. Each layer also has its own holding area: git's staging area, a change under construction, and influx here are the same thing at different layers. The outermost gate includes decisions, which nothing computes, and I think that is why it is outermost: it is the scarcest kind of check, so everything cheaper should already have run.

The formal-language spikes had met this choice from the other side. In note 25, the Alloy author observed that a fact removes worlds while a pred describes them; the clingo author, that a rule is either a constraint (the state cannot exist) or a derived fact (the state exists and something is reported), and that "it takes one character to change your mind". The outline of `core/` has a gap row for it, "refusals". Naming a layer per rule is my proposal for filling it.

## 7. Time

If a world is "the tables as they are now", then history, past-state queries and evolution all have to be fitted on afterward. If the base is the ordered record and the state is computed from it, they come nearly free. The acta already work this way. Alloy needed a merger with another project to get time, and the 11-08 research here found no conversion-on-read anywhere in Ash or AshEvents, only routing.

A note waiting on Joseph in the address theory (`inf/RESULT-AND-MOMENT-2026-10-09.md`) proposes three moments for any lookup:

| Moment | Question it answers | Example |
|---|---|---|
| written | when was the intent fixed? | the envelope was addressed on Monday |
| performed | when, and at which stage, was it looked up? | the carrier read it on Thursday |
| as-of | against which state of the world? | who lived there on the date in question |

I think that split is right, and that a "stage" in a pipeline is the same thing as a "layer" above. Its sharpest point: whenever an early stage looks something up and writes the result down, that result is new recorded material that later stages will use while the world goes on moving. So it should carry its as-of moment and, where possible, something to check against. The note gives Elixir's compile-time configuration as a built example: the value read at compile time is recorded, and at boot it is compared with the current one.

Alloy's temporal features are a good way to test claims here. A relation marked `var` can differ between states, an operation is a rule relating one state to the next, and Alloy will search for a short sequence in which, say, a reference comes to reach a different thing and nothing flags it. Two of its ideas are worth keeping. An operation must say what it leaves unchanged, because nothing is assumed to stay the same. And "nothing bad ever happens" is a different kind of claim from "something good eventually happens"; the second holds only if someone keeps acting, which is the difference between a store that is consistent and one that is stalled. Its limits: one line of whole-world states, so no forks, and no past moment treated as a value.

## 8. When the model changes

*Ash and Rowan: the 2026-11-08 research in `msc/scratch/rowan-ash-research.md`, whose author read both code bases and ran probes against Rowan. I am relaying it.*

What the two frameworks do today:

- **Ash** saves a snapshot of each resource, compares the current definition with the last snapshot, and generates a migration. When a removed and an added column might be a rename, it asks at the terminal, and nothing records the answer except the migration produced.
- **Rowan** adds four things: `was:` in the definition (`field :full_name, :string, was: :name`), so a rename is stated where a reviewer sees it; a `_schema: type/version` stamp written into each document; conversion on read for document stores, so old files are never rewritten; and a designed log of who resolved an ambiguity, by what route, and why.
- **Where Rowan falls short of its docs,** by that author's probes: `was:` reaches back one rename only, so after two renames the oldest data reads as empty with no error; and the decision log is read but nothing writes it.

Three parts, as I would do it.

**Names.** Treat "this name means that thing" as an association someone maintains, and record each change to it:

| at | op | name | thing | reason |
|---|---|---|---|---|
| Mon | mint | `name` | field 7 | |
| Thu | mint | `full_name` | field 7 | clearer |
| next month | retire | `name` | field 7 | no readers left |

The current names are the latest entry per name. Between Thursday and next month both reach the same field, which is the transition. An old document that says `name` still resolves however many renames ago it was written. `was:` is a good way to *say* a rename; it cannot be the *memory* of renames, because a definition holds one step.

**Shapes.** "Old or new" is what must be accepted during the change. "Old and not new" is what remains to convert, and counting it measures progress.

**Answers.** A piece can be brought to the current shape; that is a change through the gate, so it makes a new version and its checks stop counting. A check or a decision about a piece should not be converted automatically. If the change alters what a determinant asks, the old answer was given to a different question, and converting it would state something nobody said. Here routing, or leaving the record alone, is the safer of the two library answers. Joseph's reading was that a consistent outermost state has "all pieces with high-order dimensions / determinants upcasted", with routing for lazy conversion. My refinement: the state is consistent when every piece is in the current shape, and every determinant answer was either made under the current definition or recorded by someone with standing as still holding.

## 9. The outside

Things outside the store keep moving and cannot be gated: a source, a build, a message, another repository. Bringing one in is an action that records what was seen and at what version. Joseph pointed at the other direction, prompted by the AshEvents pattern above: "this is the correct symmetrical other side where we also need to track what was done (and whether it was idempotent or causally a side-effect that should not be run again like the emails)".

An outbound action would record three things:

- **What was intended, and what was sent,** in that order, so that a failure between the two is visible afterward. The usual name for this is an outbox: record the intent together with the change, deliver afterward, then record the delivery.
- **Whether repeating it is harmless.** Rebuilding a file is. Sending an email is not.
- **Whether the outcome was observed.** "Sent" and "confirmed received" are different facts.

"Delivered" in note 30, a resting state sent out and kept exactly as it went, with whatever comes back treated as new intake, is already one case.

## 10. Schema and store spec

*Joseph's pipeline sketch in `(udon)/.archive/v2/notebook-sketch-pipeline.md`; Rowan's store composition from an August first-hand reading note in the address theory's archive; Ash from the 11-08 research.*

The sketch draws two boxes. In the terms of this note:

- **The schema says what a valid world is:** kinds, the shape of what each contains, the links with their counts, rules with the layer each is due at, and the requests and facts the store deals in.
- **The store spec says how that world is kept and served:** where things live, which stores receive what, at which stage references are resolved, and the edges to the outside.

Ash puts both in one resource. Rowan separates them, and I think that is right, since one schema should be able to sit on different stores. What Rowan worked out about the store side is worth stating, because it is easy to mistake for a list of adapters:

- **A store is always a composition,** even when it has one entry. There is no separate "simple store".
- **Purpose and mechanism are kept apart.** An entry names a role (primary, event log, projection, cache) and, separately, the thing that moves bytes (a database, a directory of files, an append-only file). Any mechanism that meets a small contract fits any composition.
- **Role names are open; what a role does comes from a short fixed list.** One `create` reaches each role in its own form: the primary gets the record, the event log gets a "created" event, a projection gets a derived row, a cache gets invalidated.
- **Identity is assigned once, before the fan-out.** Every store is told the id and the timestamp; none makes its own. That is what lets the same thing be recognized across stores.
- **One declared schema change applies at a different moment per store:** as a migration before reads for SQL, as conversion at each read for files.
- **Writes across different kinds of store are not atomic,** and it says so. The recovery is to treat the event log as the truth and rebuild the others.

From Ash, the idea I would take is underneath the resource: its grammar is itself data. A declaration lists the sections and options a definition may have; from that one description come the validation, the documentation and the editor support, and an unknown option is an error that names the valid ones. Definitions are processed in two phases, rewrites first and read-only checks after. Rowan has no such layer: by the 11-08 probes a misspelled flag draws a warning and is then ignored, and an unknown keyword is dropped without comment, which matters when the author is an agent. Ash's own history suggests the order, though: it ran for almost three years before that layer was pulled out of it.

Whether the schema is itself a document in the store is open. It is the cleaner design, since schema changes would then pass the same gate and be logged like everything else, and it has a bootstrap problem.

## 11. What each tool is for

| Tool | Use |
|---|---|
| Alloy | Before believing a general sentence about the model, ask for a small world where it is false. Good on links, counts, reachability and short sequences of change. |
| A set-theoretic type checker | The contained side: shapes, and shapes during a change. |
| OCaml | A compile target. Generate types from one settled schema version and values from the data, and let the compiler reject what does not fit. |
| SQL | The record: latest-per-name, state as of a moment, counts, on real data. |
| Rocq or Why3 | The few statements worth proving for every case. |

The Alloy author in note 25 put its place well: not the home for the model, and "the instrument you point at a sentence before you believe it". In that spike its author tightened one proposed sentence fourteen times, and each version came back defeated in under two minutes.

## 12. In the base, or added later

| Has to be in the base | Can be added afterward |
|---|---|
| Contain versus point, and what has identity | Proofs and bounded checks |
| Time: the record first, state computed | Translation targets |
| What a failed rule does, and at which layer it is due | Shorthand and surface syntax |

Joseph's summary of where this leaves things: "I think the fact that we're past the syntax & semantics being the hard part is a huge leap forward, with Rowan and to some degree Ash, and event sourcing." What I would stand behind is narrower. A coherent base is imaginable and uses nothing unusual. It is a sketch.

## Not sure of

- **One declaration, two derivations.** My lean is to declare each action once, as Ash does, and derive from it both the gate check and a fact-shaped record, as Commanded would want. That would give Commanded's log without its hand-written boilerplate. I have not seen it done.
- **Where requests and facts are declared.** I put them in the schema because they are domain vocabulary. They could as well sit with the store.
- **The word for the kind of thing a set contains.** Logic calls it a sort, which Joseph first read as ordering. He suggested "set element kind". I suggested plain "kind", since the model already uses it in that sense. Undecided.
- **Whether layers and stages are one idea.** I have treated them as one. Nothing tests it.
- **How much of the set-style typing a document notation needs.** Open records and "old or new" seem necessary. Patterns over ordered children may be more than a first version wants.

**What would show this wrong.** A real store whose rules cannot each be given a layer. A schema change that neither a name log nor "old or new" describes. A link for which the author cannot say whether it contains or points.

## What this rests on

Read whole, by me: notes 00, 13, 25 and 30 here, the outline of `core/` and its `kind` and `dimension` definitions, the Alloy fork's note, and the 11-08 Rowan and Ash research in `msc/scratch/`; in udon, the 2026-11-27 status note, `DECISIONS.kdl`, the Alloy shadow of Part 1, `PRAXIS.md`, the November OCaml spike's summary and its second spike, the archived pipeline sketch, and two August notes on material and deferred items; in the address theory, the seven definitions, the outline, the tracking file, the October note on results and moments, the type-algebra spike, and the archived second edition including its four Rowan reading notes; in Rowan, the README, the schema-evolution guide and patterns note, and the first 551 lines of `docs/msc/commanded-research.md`; the tutorial in `~/src/alloy-tutorial`.

Not read: Rowan's code, Ash's source, Commanded's and AshEvents' own documentation, the five scope-graph papers, Joseph's brainstorm file (`discussion-thoughts`), the udon schema spikes, the needs monograph, the 0.9.1 and 0.10 specifications.

From memory and unchecked: the details of Elixir's set-theoretic types and how much of them can be written in signatures today; CDuce; EdgeDB's link declarations; SQL's deferrable constraints, the outbox pattern, and the event-sourcing definitions as general practice.

Second-hand: everything about Commanded and AshEvents is from a December 2025 research note; everything about what Rowan's and Ash's code does is from the 11-08 research here.

One caution on weight. Nearly everything here that agrees with the estate's earlier work was written after reading that work, so the agreement is one line of thought restated and should not be counted as support for it.
