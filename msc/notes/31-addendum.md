# Addendum to note 31: the formal semantics behind the outside tools, and what applies

*To Joseph, and to a reader who has note 31 and not the conversation after it. Written 2026-11-29 by the same Claude Fable 5.2 session, at his request, after reading the five scope-graph papers in `~/src/address-theory/ref/` and looking up Alloy's kernel semantics, Elixir's type system, Statix and Gel (formerly EdgeDB) at their own documentation. Note 31 said what a modeling notation needs. This says how the existing tools define their meaning formally, shows examples, and sorts what could be taken from each. Nothing here has been built or run. The last section lists what was read, with links, and what was not.*

---

## In short

1. A formal semantics has three parts: a grammar, a definition of when a world satisfies what was written, and rules for computing a world. Theorems say the last two agree.
2. **Alloy** supplies the cleanest definition of "a world satisfies a rule". It is about a page long.
3. **Scope graphs** supply a definition of a lookup: where it starts, what it seeks, which routes are allowed, which result wins. They also supply the one result I found about *when* a lookup may be trusted.
4. **Set-theoretic types** supply shapes with *or*, *and* and *not*. Elixir's version, released in June 2026, adds a way to report only what is certainly wrong.
5. **Gel** is the nearest existing schema language to the first half of note 31's sketch, and its migrations are kept as a chain of recorded schema changes.
6. None of them defines layered gates, an "accepted but unsettled" answer, or what happens to a lookup when something is renamed or removed. Those are the parts you would have to define yourself.

## 1. What a formal semantics consists of

**A grammar.** What can be written.

**A declarative definition.** When does a given world satisfy what was written? It says nothing about how to find such a world. Usually given as a function from (text, world) to true or false, or as rules with premises above a line and a conclusion below.

**Step rules.** How to compute a world, or an answer, one small step at a time.

**Theorems tying them together.** *Sound*: whatever the steps produce satisfies the definition. *Complete*: whatever satisfies the definition can be produced. *Confluent*: the order of the steps does not change the result.

Note 25 here reached the same structure from the other side. Its Rocq author wrote that every condition should be written twice, once as the sentence and once as the function, with a proof that they agree. The declarative definition is the sentence, the step rules are the function, and soundness is the proof.

## 2. Alloy: a world and a rule

*Source: Appendix C of Jackson's* Software Abstractions *(the PDF at this repository's top level), read whole. It is three pages.*

An **instance** assigns to each declared relation a set of tuples. The meaning of a formula is a function from instances to true or false. The meaning of a model is the set of instances on which its formulas come out true. The whole kernel is two functions, `M` for formulas and `E` for expressions, where `i` is the instance:

```
M[p in q]i         = E[p]i ⊆ E[q]i
M[not f]i          = not M[f]i
M[f and g]i        = M[f]i and M[g]i
M[all x: e | f]i   = f holds for every single element x of E[e]i

E[p + q]i  = E[p]i ∪ E[q]i          union
E[p & q]i  = E[p]i ∩ E[q]i          intersection
E[p - q]i  = E[p]i ∖ E[q]i          difference
E[p . q]i  = join: match the last column of p to the first of q, drop both
E[p -> q]i = every tuple of p followed by every tuple of q
E[~p]i     = p with its two columns swapped
E[^p]i     = every pair connected by one or more steps of p
E[r]i      = i(r)                   a relation name means what the instance assigns it
```

Three things in that appendix matter here.

- **`in` is subset, and it does both jobs.** It serves for "this element is in that set" and for "this set is inside that one", because an element is a one-member set.
- **Every operator is total.** In the book's words, "there are no undefined expressions in Alloy". A lookup that finds nothing gives the empty set and the formula still has a value.
- **Equality is equality of sets,** "with none of the distinctions between identity and contents often made in object-oriented languages".

There are no step rules. Alloy does not compute a world from a specification; its analyzer searches for one within a size bound.

**What applies.** This is the declarative definition I would use for the rule half of a notation: a world is an assignment of tuples to relations, and a rule is a formula over them. It is small, total, and already matches how you think about normalized tables. What it lacks is anything inside a value, any notion of time in the kernel, and any way to compute.

## 3. Scope graphs: a lookup

*Sources: Néron et al. 2015, read whole; van Antwerpen et al. 2018, sections 1 and 2; the Statix reference pages on scope graphs and queries.*

A **scope graph** has scopes, labelled links between scopes, and declarations attached to scopes. A lookup is a search for a path from a starting scope to a declaration.

The 2015 paper gives the definition as rules. The simplest:

```
x_ref is in scope S      x_decl is in scope S
---------------------------------------------
          x_ref resolves to x_decl
```

The full version replaces "in the same scope" with "reachable by a path", and adds two conditions. The path must have an allowed shape; in that paper, any number of parent steps followed by any number of import steps, written `P* I*`. And no other path to a same-named declaration may rank ahead of it; the ranking there is local first, then imported, then parent.

The 2018 paper turns those fixed choices into parameters of each lookup. In today's Statix the form is:

```
query var
  filter P* I?  and { name' :- name' == name }
  min $ < P     and true
  in s |-> R
```

| Part | Meaning |
|---|---|
| `var` | which relation is sought (variables, not modules or types) |
| `filter P* I?` | allowed routes: any number of parent links, then at most one import |
| `and { name' :- name' == name }` | which declarations count: those with this name |
| `min $ < P` | which result wins: a path that ends sooner beats one that takes another parent link |
| `in s` | where it starts |
| `R` | the result: a list of (path, declaration) pairs |

The route pattern is a full regular expression over labels, including *and* and *not*. The result always carries the path, which is the evidence for the answer.

The 2020 paper states the same thing as one line:

```
Ans(G, s -r-> D) = { p | p is a path in G from s to some s',
                         its labels spell a word matching r,
                         and the data at s' satisfies D }
```

and the winning results are the minimum of that set under the declared order. In SQL terms it is a recursive query with a filter on the sequence of labels and another on the row reached.

Two results come with it.

- **The algorithm finds exactly what the rules allow** (2015, Theorem 1).
- **A rename has a correctness test** (2015, section 6). Put every use and every declaration that resolve to each other into one group. Two texts mean the same, up to naming, when they have the same structure and the same groups. A rename is valid when it leaves the groups unchanged.

**What applies.** A link in a model is a lookup with these parameters fixed in the schema. The address theory's definitions already follow this line and add two things the papers leave in the machinery: the moment, and the declared count. The rename test could be run on each entry of the name log in note 31. Two limits the authors state themselves: the ordering compares paths label by label from the front, which is not enough for some real languages; and the whole framework was built for a text that does not change.

## 4. Scopes as types: a record's shape is a scope

*Source: van Antwerpen et al. 2018, section 2.*

A record type is a scope. Its fields are the declarations in that scope. Field access is a lookup that starts there:

```
e has type REC(s_r)      x resolves within s_r to a declaration x : T
----------------------------------------------------------------------
                         e.x has type T
```

One record type may stand in for another when every field visible in the second also resolves in the first, to something compatible:

```
for every field x : T visible in s2,
   x also resolves in s1, to some x : U with U usable as T
-----------------------------------------------------------
              REC(s1) may be used where REC(s2) is expected
```

Extending a record adds a link from the new scope to the old one, and precedence is settled at lookup by the label order. The paper contrasts this with the usual approach of merging the two field lists up front, which loses the record of where each field came from. Named classes work the same way: one class is a subclass of another when a path of "extends" links connects their scopes.

**What applies.** Note 31 treated shapes and pointing as two halves. This shows that the first can be written in the second's terms, so an element kind's schema is a scope, and `g.owner.home.city` is three lookups of one sort. It also matches Rowan's choice to keep a store composition's history instead of flattening it. It does not give *or*, *and* or *not* on shapes.

## 5. Statix-core: computing a world, and knowing when to ask

*Sources: Rouvoet et al. 2020, sections 1 to 5; the Statix reference page on scope graphs.*

This is the only one of the five papers with all three parts.

**Grammar.** A specification is built from about ten forms:

| Form | Reads as |
|---|---|
| `C * C` | both hold, and each piece of the graph is claimed by exactly one side |
| `t = t` | these terms are equal |
| `∃x. C` | there is some `x` for which `C` holds |
| `∇ s ↦ d` | there is a scope `s` holding data `d`, and this statement owns it |
| `s -l-> s'` | there is a link labelled `l` from `s` to `s'` |
| `query s -r-> D as z. C` | look up from `s`; call the result `z` in `C` |

**Declarative definition.** A graph is a model of a specification when it satisfies every statement *and* every scope and link in it is asserted by some statement, exactly once. The paper calls that being "supported". It rules out junk: nothing exists that was not said to exist. Alloy has no such condition, which is why its instances contain spare, unreferenced things.

**Step rules.** The state is the graph built so far and the statements left. Three of the rules, simplified:

```
⟨G | (C1 * C2), rest⟩   →  ⟨G | C1, C2, rest⟩
⟨G | ∇x ↦ d, rest⟩      →  ⟨G + new scope s holding d | rest with s for x⟩
⟨G | s1 -l-> s2, rest⟩  →  ⟨G + that link | rest⟩
```

**The hard rule is the one for `query`.** Answered too early, a lookup can be invalidated by a link added later. The paper's example is a query that asserts "nothing is reachable by a parent link from here", answered before the parent link is added. The paper's result:

- A lookup's answer survives later additions exactly when none of them is a **critical edge**: a missing link that starts somewhere the lookup can already reach and continues a route the lookup allows (Lemma 5.2).
- That cannot be checked without knowing the future, so it is approximated: wait until no statement left could add *any* link with a relevant label out of *any* scope reached so far.
- What makes the approximation checkable is a restriction on who may add to a scope. The current documentation puts it this way: "In order to make query execution sound, Statix statically limits to which scopes new edges or declarations may be added." A rule may extend a scope it created, or one handed to it directly by a rule that had that right. Anyone may query any scope.

**Theorems.** The steps are sound (5.9) and confluent (4.5). The cost is stated plainly: because the check is an over-approximation, the solver can get stuck on valid input, and the 2023 survey reports that one real module system could be specified and not executed.

**What applies.** This is the formal version of two things in note 31. "Zero only from a complete view" becomes: a lookup may answer once every scope it can reach is closed for the links it follows. And a layer boundary becomes: the point at which the owner of a set of scopes declares them closed. Ownership of scopes is the mechanism, and it is the same single-writer idea as an aggregate in event sourcing. The limit is important: the theorem covers a graph that only grows. A rename or a removal is outside it.

## 6. Access as a test on the path

*Source: Zwaan and Bach Poulsen 2024, abstract and sections 1 to 3.*

The access level is stored with the declaration. After a lookup returns a path, a predicate checks that path against the level: a private field reached by crossing an "extends" link is an error. Whether this check runs before or after "nearer wins" changes which declaration is found, and the paper shows Java cases of each. A re-export is modelled as an import plus a new declaration at the re-exporting scope.

**What applies.** A policy can take the route as an argument, and not only who is asking and what was found. "Nothing private reaches this outline" in note 30 is a rule of that form.

## 7. Set-theoretic types

*Sources: the Elixir documentation page "Gradual set-theoretic types" (development version) and the v1.20 release announcement of 2026-06-03, both read whole. The underlying theory is from memory.*

**The definition.** A type denotes a set of values. One type is a subtype of another when its set is inside the other's. As I recall the theory (Frisch, Castagna and Benzaken), that is decided by asking whether "A and not B" is empty. I did not check that source.

**What Elixir has today.** Since v1.20 the compiler infers types for all code and checks them. There are no user-written signatures yet. The notation, as the compiler prints it:

```elixir
atom() or integer()                  # union
atom() and not nil                   # difference, written as "and not"
%{name: binary(), age: integer()}    # closed map: exactly these keys
%{..., name: binary()}               # open map: at least this key
%{name: binary(), age: if_set(integer())}   # age is optional
%{..., age: not_set()}               # any keys except age
(integer() -> integer()) and (boolean() -> boolean())   # a function with two clauses
```

**The part I had not known.** Elixir's `dynamic()` is not "anything goes". It is a range. The announcement: "When calling a function with a dynamic() type, Elixir will only emit a typing violation if the supplied types and the accepted types are disjoint." So with `dynamic(integer() or binary())`, a call that accepts integers passes, and a call that accepts only maps is reported. They call the result "verified bugs": reports that are certain to fail if the code runs.

**What is not there.** The same announcement lists what must be solved before signatures arrive: efficient recursive types, efficient parametric types, and iterating over a map's key-value pairs.

**What applies.**

- The shape vocabulary transfers directly: open and closed records, optional and forbidden keys, and "old or new" as a type.
- The range idea is the type-level form of the third gate answer. A check has three outcomes, not two: certainly fits, certainly does not, and cannot yet tell. Only the second is refused. That is how a schema can be applied to old or half-described data without drowning in false alarms.
- The missing recursive types matter. A document is a tree, and its schema is recursive. The theory covers recursion; this implementation does not do it efficiently yet, so it cannot simply be borrowed.

## 8. Gel

*Sources: the Gel documentation's schema, links, constraints, inheritance, access-policy, trigger, mutation-rewrite and migration pages. I read the passages quoted here and the opening of each page, not each page whole.*

Gel is a database with its own schema language over Postgres. The store is the authority.

**Status, checked 2026-11-29 after this addendum was first filed.** Gel is a design to learn from and not something to build on. The company behind it, Gel Data Inc., announced on 2025-12-02 that it was shutting down and that its team was joining Vercel to work on Python; its hosted service closed on 2026-01-31. That much is from a web search I did not trace to the announcement itself. What I checked directly at GitHub: the server is Apache-2.0 and its repository is not archived; the last release is 7.0 (2025-11-05); the last commit to the main branch is 2025-12-24, and it adds a guide for moving off the hosted service; an issue opened on 2026-04-01 asks that the repository be marked as no longer actively maintained, and a security report from 2026-03-24 is still open.

**Schema.** The four counts are two keywords:

```sdl
type Movie {
  required title: str;

  cinematographer: Person;             # zero or one
  required director: Person;           # exactly one
  multi writers: Person;               # zero or more
  required multi actors: Person;       # one or more
}
```

Beyond that:

- **Links can carry their own properties.**
- **Types can extend several abstract types.** An inherited field can only be changed with the word `overloaded`.
- **Computed fields are expressions.** That includes the reverse of a link: `next := .<prev[is Event]`.
- **Constraints attach to a field or a type.** `constraint exclusive` is uniqueness, and `constraint expression on (...)` is a general rule. A constraint on an abstract type can be `delegated`, so that uniqueness is counted within each subtype separately.

**Access policies.** These are part of the schema: `access policy name allow|deny <operations> using (<expression>)`. The rules for combining them are set operations. Allow policies form a union; deny policies subtract from it; and "once a policy is added to a particular object type, all operations ... are now disallowed by default unless specifically allowed". Selects, deletes and the read side of updates silently skip whatever a policy hides; inserts and the write side of updates fail with an error.

**Triggers and rewrites.** A trigger runs after an insert, update or delete, in the same transaction, with the old and new object available. It may not modify the object that set it off, and a trigger that would loop is an error. A rewrite sets a field's value on insert or update.

**Migrations.** You edit the schema file. The server compares it with the live schema and asks about anything it cannot settle:

```
did you rename property 'description' of object type 'default::Character' to 'class'? [y,n,l,c,b,s,q,?]

Please specify an expression to populate existing objects in order to make
property 'name' of object type 'default::User' required:
fill_expr> 'change me'
```

The answers become a migration file, which names its parent:

```edgeql
CREATE MIGRATION m1pjiibv4sa4cao7txpgsbuw2erctmacyrj4qmn45ggapsaztmvxfa
    ONTO m1nlvzbm7buwktkp4vu4shylq6zp2shruokbbssyeidqmmmfqz77yq
{
  ALTER TYPE default::Post {
      CREATE REQUIRED PROPERTY body: std::str {
          SET REQUIRED USING ('No content');
      };
  };
};
```

**What applies.**

- The schema half of note 31's sketch exists here nearly as drawn: kinds, links with counts, rules, computed views, and policies as set expressions.
- The migration chain is a record of schema changes, each naming the one before it by hash. That is closer to note 31's name log than either Ash's snapshots or Rowan's `was:`: a rename is a recorded step, and the answer to "was this a rename?" is kept in the step.
- What it does not have. Old data is rewritten in place when a migration runs, so there is no period in which old and new shapes are both valid. There is no record of what was done to the data, only of what was done to the schema. A constraint can only refuse. I did not find where the documentation says at what point in a transaction constraints are checked.

## 9. What each supplies, and what none does

| Need, from note 31 | Supplied by | What is missing there |
|---|---|---|
| What a world is, and when a rule holds in it | Alloy's kernel | Anything inside a value; time; computing |
| What a lookup is | Scope-graph queries | The moment; the declared count; a changing graph |
| Shapes of contained values | Scopes as types, for records and extension | *Or*, *and*, *not* |
| Shapes with *or*, *and*, *not* | Set-theoretic types | Links and identity; efficient recursion, in Elixir's version |
| "Cannot yet tell" as a third outcome | Elixir's `dynamic()` as a range | It is about types only |
| When a lookup may be answered | Critical edges and ownership of scopes | Renames and removals |
| Who may reach what | Path predicates; Gel's allow and deny sets | — |
| A schema language with links and counts | Gel | Documents; coexisting shapes |
| A record of schema changes | Gel's migration chain | A record of everything else |
| A record of what was done, with state computed | Event sourcing (note 31, section 5) | A formal treatment, in anything I read |
| Gates in layers; rules due at a layer | Nothing I found | |
| "Accepted, and now unsettled" as a defined outcome | Nothing I found | |

The last two rows, and the "renames and removals" gap, are the parts of your design that I found no existing definition for. I did not search the literature for them beyond these sources, so this is a statement about what I read.

## 10. A possible shape for the notation's own semantics

This is a proposal to react to. It is the smallest set of definitions I can see that would cover note 31.

**A world** is an assignment of tuples to relations, as in Alloy, where some relations hold contained values described by shapes.

**A record** is a sequence of facts. `world(n)` is the result of applying the first `n` facts in order to the empty world. Applying a fact is a total function: it cannot fail.

**A gate** is a function from a world and a request to either a refusal or a list of facts. Rules are consulted only here.

**A layer** is a set of scopes with one owner and a set of rules due there. A layer is **settled** at `n` when its owner has closed its scopes and every rule due at that layer or inside it holds in `world(n)`. Anything else is unsettled, and each unsettled item names its rule and its owner.

**A lookup** has a start, a relation, a route pattern, a data predicate, an order and a declared count. It is evaluated in `world(n)` for a stated `n`. Its answer is stable from `n` onward when every scope it can reach is closed for the labels it follows.

The theorems worth wanting, in rough order of usefulness:

1. **Replay.** The same record always gives the same world.
2. **Stability.** A lookup answered at a settled layer is not changed by later facts, as long as those facts only add.
3. **Rename.** A rename fact leaves every lookup's resolution groups unchanged.
4. **No silent refusal.** A fact admitted at `n` is never rejected by a rule introduced after `n`; it can only become unsettled.

The second is the 2020 paper's result restated. The third is the 2015 paper's. The first and fourth are easy to state, and I have not seen them proved for anything like this.

## Not sure of

- **Whether scopes-as-types and set-theoretic types combine.** One gives records as scopes; the other gives *or* and *not*. I do not know whether anyone has put them together, and I did not look.
- **Whether ownership of scopes fits a store with many agents.** The stability result needs each scope to have one party that can close it. Your layers have owners at the outer levels (a steward, a lead). I have not thought through the inner ones.
- **How far the "grows only" assumption can be stretched.** If a rename is recorded as a new fact and old names are retired by a later fact, the record itself only grows, even though the set of live names does not. Whether that is enough to recover the stability theorem is a real question and I do not know the answer.
- **Statix as a tool.** I read its documentation and three papers about it. I have not used it. The survey's authors say its checkers run about ten times slower than hand-written ones.

## What this rests on

**Read whole.** Néron, Tolmach, Visser and Wachsmuth, "A Theory of Name Resolution" (2015). Zwaan and van Antwerpen, "Scope Graphs: The Story so Far" (2023). Appendix C of Jackson's *Software Abstractions*. The Elixir documentation page on gradual set-theoretic types and the v1.20 announcement. The Statix reference pages on scope graphs and on queries.

**Read in part.** Van Antwerpen et al., "Scopes as Types" (2018): sections 1 and 2 and the opening of 3. Rouvoet et al., "Knowing When to Ask" (2020): sections 1 to 5. Zwaan and Bach Poulsen, "Defining Name Accessibility using Scope Graphs" (2024): abstract and sections 1 to 3. The Gel reference pages named in section 8: the quoted passages and the opening of each.

**Not read.** The proofs and case studies in the papers. The rest of Jackson's book. Gel's query language. Anything about Statix's implementation. The papers behind Elixir's types and CDuce.

**From memory, unchecked.** That subtyping for set-theoretic types is decided by an emptiness test, and its attribution.

**Links.**

- [Gradual set-theoretic types (Elixir docs)](https://elixir.hexdocs.pm/main/gradual-set-theoretic-types.html)
- [Elixir v1.20 released](https://elixir-lang.org/blog/2026/06/03/elixir-v1-20-0-released)
- [Statix: scope graph constraints](https://spoofax.dev/references/statix/scope-graphs/)
- [Statix: queries](https://spoofax.dev/references/statix/queries/)
- [Gel: schema](https://docs.geldata.com/learn/schema.md)
- [Gel: constraints](https://docs.geldata.com/reference/datamodel/constraints.md)
- [Gel: access policies](https://docs.geldata.com/reference/datamodel/access_policies.md)
- [Gel: triggers](https://docs.geldata.com/reference/datamodel/triggers.md)
- [Gel: mutation rewrites](https://docs.geldata.com/reference/datamodel/mutation_rewrites.md)
- [Gel: migrations](https://docs.geldata.com/reference/datamodel/migrations.md)
- [Gel: migration tips](https://docs.geldata.com/resources/guides/migrations/tips.md)

The five papers are in `~/src/address-theory/ref/`.
