


- «Kind»: From different sources there are different partial or full synonyms:
  - `class`: Generally or colloquially
  - `type`: Generally or colloquially
  - `signature`: Formal models like Alloy
  - `sort`: Multi-sorted or many-sorted logic & logic in general
  - `carrier`: Algebra
  - `domain`: Relational Theory



**On the word.** "Sort" is the established term in logic, so anyone who looks it up will find the right thing. But the collision you hit is real and would recur. The same idea goes by other names in neighbouring fields: "domain" in relational theory, "signature" in Alloy, "carrier" in algebra. Each of those collides with something else of yours.

My suggestion is that you already have the word: kind. In your verisectorium model a kind says what a thing holds and what can be asked of it, which is what a sort is. So I'd say "kind", use "member kind" where it needs spelling out, and mention "many-sorted" once as the outside name. The one cost is that "kind" means something different to Haskell programmers. It's your call.

**Event sourcing.** This is from general [LLM] knowledge.
The core idea is that the authority is an append-only record of what happened, and the current state is computed from it.

| Term                   | Meaning                                                                                                |
| ---------------------- | ------------------------------------------------------------------------------------------------------ |
| Event                  | A record that something happened, in the past tense, never changed afterward: "address corrected"      |
| Log (or stream)        | The ordered, append-only sequence of events. Usually one stream per thing                              |
| State                  | The result of replaying the events in order from an empty start                                        |
| Command                | A request to do something. It is checked against the current state, then refused or turned into events |
| Aggregate              | The cluster of things whose rules are checked together in one command. The unit of consistency         |
| Projection             | A table or view built from the events for some reader. Disposable, and rebuildable by replaying        |
| Snapshot               | A saved state at some point in the log, so replay need not start from the beginning                    |
| Upcasting              | Converting old events to the current shape when they are read. Stored events are never rewritten       |
| Process manager (saga) | Something that watches events and issues further commands, for work that spans several aggregates      |

The working methods that go with it:

- **Commands and events are kept apart.** A command can be refused; an event cannot, because it already happened. This is your gate: the command is what arrives at it, and the event is what gets recorded when it passes.
- **Writes and reads are separated.** The write side takes commands and appends events. The read side serves projections. This is usually called CQRS.
- **Corrections are new events.** Nothing is edited. A mistake is followed by an event that corrects it.
- **Past states are free.** Replay up to a point to get the state as of then.
- **Events are named for intent.** "Address corrected" and "customer moved" change the same field and mean different things. Choosing that granularity is most of the design work.

The known hard parts:

- Changing an event's shape after thousands are stored.
- Rules that span several aggregates.
- Projections that lag behind the log.
- Removing data that must be removed.

*(In your terms: the acta are the log, an actum is an event, the four computed readings are projections, and "a state as of a point in the acta" is replay. Rowan's JSONL adapter and its rebuild-projection routine are the same pattern. There is also a `commanded-research.md` in Rowan's docs, which I saw listed and did not read; Commanded is the main Elixir library for this.)*

---
*(We looked at the commanded-research which compares Ash's event-sourcing model to Commanded.)*

---


Read, lines 1 to 551. The file is from December 2025, so AshEvents details may have moved since. These are the insights that bear on what we've been building up.

...
**1. Deciding and applying are separate functions.** In Commanded, `execute` looks at the current state and a command and may refuse. `apply` takes an event that already happened and updates the state, and it must never fail, because it also replays history. This is the gate and the record, as two pieces of code.

It also grounds the "accept and owe" answer from earlier. Rules live only at the gate, and old events were admitted under the rules of their day. A new rule therefore cannot refuse them. All it can do is produce a reading that shows what no longer measures up.

**2. A log of facts versus a log of requests.** This is the difference between the two libraries.

|                          | Commanded                         | AshEvents                                              |
| ------------------------ | --------------------------------- | ------------------------------------------------------ |
| What is stored           | what happened ("account debited") | which action was called, with its inputs               |
| Replay                   | runs `apply` only                 | re-runs the actions                                    |
| Needs old decision code? | no                                | yes, hence routing old versions to kept-around actions |

For your acts I think this matters a great deal. "This was checked against that version, with this outcome" is a fact. Replaying it should not depend on any old code still existing.

**3. Two ways to handle old events.** Upcasting rewrites an old event into today's shape as it is read. Routing sends it to something that still understands the old shape. Upcasting is fine for plain data. For a recorded judgment it risks stating something nobody said, so routing, or leaving the event alone, is safer.

**4. What was given versus what the system added.** AshEvents stores the caller's inputs separately from timestamps, defaults and generated ids. Replay then reuses the original generated values instead of making new ones. It is the written-versus-computed line again, drawn inside a single event.

**5. Anything that touches the outside world is its own recorded action.** Hooks are skipped on replay so emails aren't sent twice. Their fix is to make "send the email" a tracked action. Your intake is the same idea pointed inward: what was seen outside gets recorded once and is never re-fetched on replay.

**6. Keep only what decisions need at the gate.** Commanded's advice is that the state used for deciding holds just enough to enforce the rules, and everything a reader wants is a projection. That matches your split between what is held as fact and the computed readings.

---

> Yes-- execute vs apply is exactly what I scanned when I realized you should probably read the first half of the file. It's excellent solution space for us.
> 
  > 3. Yes-- in particular, it gives another grounding anchor to what a consistent state consists of at the outermost loop-- all pieces with high-order dimensions / determinants upcasted (with routing used for lazy or on-demand schema evolution essentially for instance).
> 
  > 5. This is a very interesting second channel or dynamic to consider vs the outside world-- we've started looking carefully at outside coming in-- the obsolescence curve and potential change frequency and staleness-tolerance of an internal reference to an external referent. But this is the correct symmetrical other side where we also need to track what was done (and whether it was idempotent or causally a side-effect that should not be run again like the emails)...
> 
  > I definitely like Commanded's approach generally, I think. It seems more principled.

---

Agreed on all three, with one refinement each.

**On 3.** That works cleanly for pieces. Bringing a piece to the current shape is itself a change through the gate, so it produces a new version and its old checks stop counting, which your model already says. The part I'd keep separate is the answers about a piece: checks and decisions. Those shouldn't be upcast automatically. If a schema change alters what a determinant asks, an old answer was given to a different question. So the outermost state is consistent when both of these hold:

- every piece is in the current shape;
- every determinant answer was made under the current definition, or someone with standing has recorded that the old answer still stands.

**On 5.** Yes, and you already have one case of it. Your nutshell note has "delivered": a resting state sent out, kept exactly as it went, with whatever comes back treated as new intake. That is an outbound action with its inbound partner. Generalising, each outbound action would record three things:

- **What was intended, and what was actually sent.** Recorded in that order, so a crash between the two is visible afterward.
- **Whether repeating it is harmless.** Rebuilding a file is. Sending an email is not.
- **Whether the outcome was observed.** "Sent" and "confirmed received" are different facts.

The first of those is a standard pattern, usually called an outbox: record the intent together with the change, deliver afterward, then record the delivery.

**On Commanded.** I think it is more principled for the reason in point 2: its log holds facts, and replay needs no old decision code. Its cost is boilerplate, since every command, event and apply function is written by hand. AshEvents avoids that by deriving everything from the declared action, but what it derives is a record of the call.

My lean is to take the declaration from Ash and the log from Commanded. Declare each action once in the model, and have the framework derive from it both the gate check and a fact-shaped event recording what resulted. That is a design guess on my part; I haven't seen it done or tried it.


---




Temporal perspectives

[outside expectation of schema (might be a bit behind)-- minting by external]
[outside expectations of schema in API terms -- e.g., during transition window in distributed super-system]
[influx & backlocks]
[stable snapshots and atomic changesets]
[external referents and their drift]
[externalized actions / side-effects]
[internal: current state]
[internal: past causal chain & replay]


