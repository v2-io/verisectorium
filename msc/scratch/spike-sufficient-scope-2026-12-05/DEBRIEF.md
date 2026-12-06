# Debrief: at what scope is one of udon's checks a proof?

*To Joseph, 2026-12-05, from the agent that ran the second spike (Claude Fable 5.2, launched by the main session). Second version, rewritten in places after an independent agent read the directory (`de-novo-feedback-1.md`): it found no error in the lemma's proof, two real misses beside it, and that I had given the lemma credit it had not earned. Those are in points 6, 7 and 10. Written by re-reading my files and logs, not from memory of the work. Every Alloy fragment is from a file in `specimens/`, named each time; every result is from its log in `runs/`. Where something is my argument and not a run, it says so. The corrections made after the read have been read by nobody but me.*

## The short version

Udon's Alloy has six checks, all run at `for 6 but 3 seq`. Every one of them is a theorem for every finite size and sequence length. That part turned out to be easy: each follows from the rules in a line or two, which the independent reader showed me after I had taken the long way round. What the long way round produced is a lemma about udon's tree that makes a bounded check *exact* for a whole class of claims, at a scope that can be computed (at most 4k − 1 nodes for a claim whose failure names k nodes, 5k − 1 if it speaks of their holders, and one more for kinds). The lemma is argued, tested three ways, and its proof has been re-derived by one independent reader who found no error in it.

The published theorem the first spike found (2012) does not give this. It says no bound can be derived for udon's model, and I can say which words in the model cause that. A second, simpler route proves four of the five structural checks from textbook material alone. The fifth, "every node is under exactly one top", turns out to be true *only because instances are finite*, which is worth knowing about your model whatever happens to the rest of this.

For Chikara: the description it lowers from already contains what is needed to compute the scope, and a script here does it. The thing that will take a model out of this comfortable class is a schema.

## 1. The question, turned around

A `check` searches for an instance of "the rules hold and the claim fails". It is a proof when a counterexample of any size would mean one inside the scope. So "what scope is enough" is the same question as: **what can be thrown away from a big counterexample so that it is still a counterexample?** Everything below is an answer to that.

The first spike's answer: throw away every atom the failure does not name. That works when the rules only forbid.

## 2. Udon's rules, and which of them make things exist

`specimens/u0-generated-udon-core.als` is what `lower_alloy.rb` prints from `tree.model.kdl`, untouched. Its rules:

```alloy
all x : SimpleNode | one children.x      -- (1)
all x : Element | lone children.x        -- (2)
no inside.Root                           -- (3)
all e : Element | e in Root iff e.kind = RootKind    -- (4)
all x : Attribute | one attributes.x     -- (5)
no n : Node | n in n.^inside             -- (6)
```

How to read them. `children.x` is the join from the right: the (holder, position) pairs that have `x` as the child. `lone` is "at most one", which only forbids. `one` is "exactly one", and it is two rules in one word: at most one (forbids), and **at least one (makes a holder exist)**. So (1) and (5) are where udon's model makes atoms exist. They are what the chikara description writes as `alone="never"`.

There is a third, hidden in a declaration: `children : seq (Element + SimpleNode)`. A `seq` is a relation from positions to things with no gaps, so a thing at position 2 makes things exist at 0 and 1. `specimens/u3c-absolute-position.als`:

```alloy
assert NothingAtPosition4 { no c : ComplexNode | some c.children[4] }
```

| command | result |
|---|---|
| `check … for 4 but 5 seq` | no counterexample |
| `check … for 5 but 5 seq` | no counterexample |
| `check … for 6 but 5 seq` | counterexample |

The failure names one node. It needs six: five children and their holder. (The first spike's list of what does not survive deleting atoms should have `seq` on it.)

## 3. Why the published theorem says "no bound" (my argument, from reading the 2012 paper whole)

The 2012 method: wherever a rule says "for every A there is some B", imagine a function from A's to B's, and count what the functions can build from the atoms the failure names. If no chain of functions comes back to where it started, the count is finite and is the sufficient scope.

Rule (5) is "for every attribute there is a holder", and a holder is a complex node:

```alloy
abstract sig ComplexNode extends Node { attributes : Name -> lone Attribute, … }
sig Element   extends ComplexNode { kind : lone Kind }
sig Attribute extends ComplexNode {}
```

An attribute's holder can be an attribute, which needs a holder, which can be an attribute. That is the chain coming back. Which words cause it depends on how Alloy's signatures are read into the paper's logic, and the paper allows two ways. If signatures are the paper's sorts, the words are **`one`** in rule (5) together with **`abstract`** on `ComplexNode`: without `abstract`, the theorem would let the holder be "just a complex node, neither element nor attribute", which needs no holder, and the bound would be 2. If signatures are predicates over one sort of node, `one` alone does it. I first wrote that only the first reading existed; the independent reader found the second in the paper. Either way: no bound. And either way it is true of the Alloy model itself that deleting `abstract` would give it a small sufficient scope by plain deletion.

`tools/scope_report.rb` computes this verdict from the chikara description: for udon's tree, a cycle; for a made-up model of six layers each holding only the next (`tools/fixtures/strata.model.kdl`), none.

## 4. A simple route that proves four of the five (`specimens/u4-proofs-by-assuming-less.als`)

If the rules that make things exist are in the way, do not assume them everywhere. Keep the forbidding halves as the only fact, and assume the existing half only of the node the claim is about:

```alloy
fact OnlyForbids {
  all x : SimpleNode | lone children.x
  all x : Element | lone children.x
  no inside.Root
  all e : Element | e in Root iff e.kind = RootKind
  all x : Attribute | lone attributes.x
  no n : Node | n in n.^inside
}
pred held[x : Node] {
  x in SimpleNode implies some children.x
  x in Attribute implies some attributes.x
}
check { all a : Attribute | held[a] implies one nameOf[a] } for 4 but 3 seq
```

Fewer rules means more instances, so if this weaker world has no counterexample, the real one has none. And in the weaker world the first spike's theorem applies: the failure is "an attribute, its holder, and at most two more holders", four atoms, and nothing else has to exist.

| claim | assumed of the named node | scope | result |
|---|---|---|---|
| `OneNameEach` | `held[a]` | 4 | no counterexample |
| `EveryTopIsAnElement` | `held[c]` | 2 | none |
| `ValuesAreNeverAlone` | `held[v]` | 3 | none |
| `OnlyTheRootIsParentless`, with "n is under r" replaced by "n is directly inside something" | nothing | 3 | none |
| the first three with the assumption removed | | same | a counterexample each |

This is the cheapest thing here to trust, and a lowering could emit it mechanically (it knows which rules it generated from `alone="never"`). Its price: a counterexample in the weaker world may be one the dropped rules would have excluded.

I counted atoms by hand for the scopes and got two of the four wrong the first time (2 where 3 was needed; the results did not change). A tool should count; for the route in point 6 one now does (`tools/claim_scope.py`).

## 5. One of udon's claims is true only because instances are finite

```alloy
check UnderOneTop { all n : Node | no inside.n or (one t : tops | n in t.^inside) } for 6 but 3 seq
```

Take attributes a0, a1, a2, … without end, each held by the next. Every rule holds: each has exactly one holder, nothing is inside itself. And a0 is held, and under no top, because there is no top. So the claim is false there.

Alloy never looks at that structure, and it is right not to: your trees are finite. But it means **no argument that would also be valid for infinite structures can prove this claim**, and both the 2012 theorem and the route in point 4 are such arguments. The last command in `u4` runs `UnderOneTop` in the weaker world and finds nothing at scope 6; that is true, and it is not a proof at any scope. What the claim needs is "following holders upward comes to an end", and that is finiteness. (This is an argument. No finite run can show it.)

## 6. The route that covers all of them: prune and re-hang (`10-the-pruning-lemma.md`)

Udon's rules do not survive deleting nodes. They do survive this: **delete a node and hang what was under it from the nearest node left above.** A forest stays a forest. An attribute still has a holder if the top of its tree was kept.

One thing can go wrong. Two attributes with the same name, held in different places, can arrive under the same holder, which may hold only one per name:

```
before                      after deleting q (wrong)       keep q (right)
root                        root                           root
 ├ attr "n"  (a)             ├ attr "n" (a)                 ├ attr "n" (a)
 └ child q                   └ attr "n" (b)   two "n"!      └ child q
    └ attr "n" (b)                                              └ attr "n" (b)
```

So some extra nodes are kept: for each pair of kept nodes, the lowest node above both, and under it the first node on the way down to each. The lemma says: starting from k named nodes, the kept set has at most 4k − 1 nodes (5k − 1 if the claim also speaks of the named nodes' holders; 2k if at most one named node can be an attribute and the claim does not speak of order), and what is left is a legal instance in which every kept node has the same signature, kind, name, the same "is a top", and the same "is above" relations as before.

So for a claim whose failure says only those things about k named nodes, a check at that scope is exact: a counterexample anywhere means one there.

Applied to udon's checks (`specimens/u6-udon-checks-at-their-computed-scopes.als`, `specimens/u8-rules-same.als`):

| check | it fails where | scope from the lemma | result there |
|---|---|---|---|
| `UnderOneTop` | some held n with no top above it; or some n with two tops above it | 4 | none |
| `OneNameEach` | some attribute not held under exactly one name | 4 | none |
| `OnlyTheRootIsParentless` | a root r and an n at or under it, where exactly one of "n is a top" and "n = r" holds | 4 | none |
| `EveryTopIsAnElement` | a complex node that is a top and not an element | 2 | none |
| `ValuesAreNeverAlone` | a value not held exactly once | 4 | none |
| `RulesSame` (generated rules iff hand-written) | a rule of one set fails at some node while the other set holds | 4 | none; with one word of the hand-written rules changed, a counterexample at 4 |

Each of those scopes also finds a counterexample to a nearby false claim (for instance "every top is a root" fails at 2), so none of them is too small to see anything.

**What that table does and does not show.** I first presented it as "by the lemma, all six are proofs". The independent reader pointed out that all six have direct proofs from the rules: `OneNameEach` is rule (5) read aloud; `EveryTopIsAnElement` is "a complex node is an element or an attribute, and an attribute is held"; `UnderOneTop` is "at most one holder each, nothing inside itself, finitely many nodes, so following holders ends at exactly one top". Worse for my framing, that last sentence is a step in the lemma's own proof, so for `UnderOneTop` the lemma assumes what the check would show. So the six are theorems without the lemma, and the table shows only that the lemma's numbers are consistent with them. Where the lemma does work nothing else here does is on claims that are *not* obvious, such as the three I built to stress it (`specimens/u9`): "no two same-named attributes, neither above the other, under the same tops, neither directly inside a top" and its three-attribute cousin. For those, Alloy's answer at the computed scope is the answer.

On the sentence in the chikara README, "equivalent … up to 6 of each thing and sequences of 3": it can drop the "up to", and not because of the lemma: the generated rules and the hand-written facts are the same six formulas in a different order with different variable names. I compared them by eye. A lowering could normalize and compare the text, with no search.

**What the lemma rests on.**

- A proof, in `10-the-pruning-lemma.md`, about a page. The independent reader re-derived each step and found no error in it. That is one reader, not a mechanized proof.
- `tools/prune_check.py`: the construction carried out on every instance of up to five nodes with every choice of up to three named nodes (2,486,130 cases, twice), and on 20,000 random instances of up to 40 nodes (twice), checking each time that the pruned instance breaks no rule and that everything the lemma says is kept is kept. Three deliberately broken versions of the construction fail the same test. This is in my own representation of udon's tree, so it tests my construction against my reading of the rules.
- `tools/export_check.py`: Alloy asked whether it accepts the instances that test built, and their pruned versions, as instances of the generated model. It accepted every one and rejected the deliberately broken ones (tallies in `README.md`).
- `tools/fuzz_claims.py`: random claims of the covered form, checked by Alloy at the lemma's scope and at two more. No disagreement, and this is the weakest of the three: the control arm, which generates claims the lemma does not cover, also showed no disagreement, so these random claims would not have noticed a wrong lemma.
- Claims built by hand to need as many nodes as I could make them need (`specimens/u9-…`): they needed 4, 5 and 7 nodes where the lemma allows 7, 9 and 14. So the lemma's numbers look about twice what is needed.

That slack matters. On udon's model, on a heavily loaded machine: scope 6 answers in under a second, scope 8 in 32 seconds, and scope 10 had not answered after ten minutes when I stopped it. The lemma's general number for a failure naming three nodes is 11. For `UnderOneTop` the count done for that claim in particular is 4. **The formula alone would have given a correct scope that the tool could not reach.**

**Two places I was wrong beside the lemma, both found by the reader and rerun by me.**

*Kinds.* I said "a check at that scope". `for 2` gives `Kind` two atoms, and `one sig RootKind extends Kind` takes one of them even when there is no root. So two elements with two different kinds do not fit in `for 2`, although they are two nodes (`specimens/u10-kind-scope.als`: no counterexample under `for 2`, one under `for 3` and under `for 2 but 3 Kind`). The scope the lemma gives is a number of nodes; the Alloy command needs `Kind` one higher. This is a fact about Alloy worth having on its own: **a `one sig` under a signature spends that signature's scope.**

*An undecided question in the description.* `tree.model.kdl` carries the line `gap "whether nil, int, float and bool may be an element's children or only an attribute's"`. If you decide "only an attribute's", that is a rule about what may hold what, and the two smaller versions of the lemma stop applying (`specimens/u11-…`: "no nil exists" names one node; none at 2; one at 3). The version that keeps holders survives, by the reader's argument, which I checked. So that small decision about udon would move the computed scopes from 2k and 4k − 1 to 5k − 1.

## 7. Where pruning stops (`specimens/u3d-kind-chain.als`)

The proof has one step that is special to udon as it stands: anything that can be above a thing can hold it directly. A complex node holds any attribute and any child, so re-hanging is always legal. Add a rule that ties what a node is to what holds it, and that step fails:

```alloy
one sig K1, K2, K3, K4, K5, K6, K7, K8, K9 extends Kind {}
fun nxt : Kind -> Kind { K1->K2 + K2->K3 + … + K8->K9 }
fact Schema { all e : Element, c : e.children.elems & Element | c.kind = e.kind.nxt and some c.kind }
assert NoK9UnderK1 { no a, b : Element | a.kind = K1 and b.kind = K9 and b in a.^inside }
```

| command | result |
|---|---|
| `check NoK9UnderK1 for 7 …` (the lemma's number for two named nodes) | no counterexample |
| `… for 8 …` | none |
| `… for 9 …` | counterexample: the chain of nine |

The failure names two elements and says only things pruning keeps. But you cannot hang a K9 directly under a K1. What must be kept is a shortest chain the rules allow, and its length is the number of different states a node can be in as far as the rules can tell: nine here. If the state were "which of n names it has attributes under", it would be 2ⁿ, and that is the first spike's binary counter living inside a tree. (I built that too, `u3`; the path doubles per name as expected, but at the two-name size I could run it does not yet exceed the lemma's number, and my first note on it said it did.)

That is what udon's Part 4, the schema, is: rules about what may hold what. So today's core is in the comfortable class and a schema will take it out, to a scope that is still computable from the schema but can be large.

## 8. A fourth route, in twelve lines (`specimens/u5-the-tree-stated-abstractly.als`)

The 2012 theorem does apply if the tree is stated differently. Make "is above" a plain relation, make tops and held things two signatures, and give each held thing its top:

```alloy
abstract sig N { up : set N }
sig Top extends N {}
sig Held extends N { top : one Top }
fact Forest {
  no iden & up                                               -- nothing is above itself
  up.up in up                                                -- above of above is above
  all x : N, a, b : x.up | a = b or a in b.up or b in a.up   -- what is above a thing is a chain
  no Top.up
  all h : Held | h.top in h.up
}
check { all n : Held | one t : Top | t in n.up } for 1 Held, 3 Top
```

The only rule that makes something exist goes from `Held` to `Top`, and a top needs nothing. No chain comes back, so the published theorem covers it, and the check above (no counterexample; with the chain rule removed, a counterexample at the same scope) is a proof *of the abstract statement*. Notice what happened to point 5: "a held thing has a top" is now a rule, written in. The finiteness that made it true has been assumed instead of derived. Whether that is honest depends on showing that udon's concrete tree always satisfies these five rules, which I checked at scope 5 (`u5c`) and argued in general, and that argument is the same size as the pruning lemma.

## 9. What I would take from this for Chikara

- **The description already knows enough.** `alone="never"` is a rule that makes a holder exist; `holds … by=` is where two things can collide; `in-order` is a `seq`. From those, `scope_report.rb` says which route applies and what scope a failure naming k things needs. It cannot read a claim. `tools/claim_scope.py` does the claim's half for failures written in a fixed vocabulary (it gives 4, 4, 3, 1, 4, 4 for udon's six and refuses the two kinds of claim the lemma does not cover), but I transcribed the six failures into that vocabulary by hand. If Chikara also states the claims, in a form where the named things are visible, that transcription is its own output and the whole count is mechanical.
- **Report the count for the claim, not only the formula.** See the end of point 6.
- **Emit the weaker check of point 4 beside the real one.** It costs nothing, needs no lemma, and when it passes it is a proof by old mathematics.
- **A `gap` can change the class too.** The description's own undecided questions are part of what the report should read: one of udon's five would change the scopes (point 6).
- **A schema changes the class**, and the number becomes "how many states can a node be in". That is computable when the schema is, and worth designing for.
- **Some claims will be true only by finiteness** (point 5). A language could say so: such a claim cannot be proved by instantiating rules, in Alloy or anywhere else, without an induction.
- I did not find an order-relation alternative to `seq` worth recommending: under pruning `seq` costs nothing, and under the other routes it costs only for claims that mention a position.

## 10. What I would not lean on yet

- The lemma as a mechanically safe thing. One reader has re-derived it; the two errors found were both mine and both just outside it, where its number becomes a command and where its one model-specific step meets the model. A third such error is what I would expect to exist. (The truth of udon's six checks does not depend on it.)
- The corrections in this version, which only I have read.
- The recipe for "says only what pruning keeps" beyond the forms the fuzzer generates.
- The schema account in point 7 past the one kind-chain run: the "number of states" bound is an argument.
- The timings. One evening, a machine with a load average near 100.
- Anything about integers. An `IntNode` carries an Alloy `Int`, and nothing here says anything about other widths.

## 11. On "AAT related"

I asked, and your answer came back through the main session: "I suppose wrt AAT I had in mind taking any of the ASF formal claims (probably starting with the first outline in segment order) and model it first (either Chikara or straight to Alloy)-- since that will be a working model for us with a lot more depth."

I looked, and did not do it. What I read: the top of `01-aat-core/OUTLINE.md` through its fourth chapter's table, and the "Formal Expression" sections of `def-agent-environment`, `def-chronica` and `post-causal-structure`. Not the segments whole.

What I think is there. The first chapter has a skeleton Alloy can say: an agent and an environment joined by a perception channel and an action channel; the chronica as one alternating sequence that only grows; "A can be a cause of B only if A precedes B". They are definitions and a postulate, so the checks would have to be written first ("an action cannot depend on a later observation"; "a later chronica extends an earlier one"). From the second chapter on, the outline's claims are about mutual information, an ODE, a sector condition, a Lyapunov argument. Alloy cannot state those, and a model would reach only what depends on what. So the first outline is modelable for about a chapter, and the depth you are after is mostly in the part Alloy cannot say. If that is wrong I would want to know, because it is a judgment from three formal sections and a table.

How the scope question would look there (argued, nothing built): the chronica is a sequence that grows over time, so the sizes that matter are sequence length and number of steps. Those are the first spike's expensive dimensions, and this spike's lemma says nothing about them. The route to a proof would be the first spike's: state each claim one step at a time (true of the empty chronica; kept by appending one event). That is a different piece of work from this one. I would do it on purpose, starting from the seven segments read whole, and I told the main session so.

The nearer neighbour of what I did build is address theory, whose outline (read: the README and five rows of the outline, not the definitions) describes scopes joined by containment and other labeled edges, and resolution as a walk. The containment part is this same forest, so "the nearest enclosing scope that binds this name" is a claim of the kind point 6 covers, with one wrinkle I worked through on paper and did not build. Edges that are not containment (imports) are ordinary reachability, the expensive case of the first spike.

## 12. Things beside the task

- The first spike's corrected files (`02`, `DEBRIEF`) read consistently against its independent reader's report; I did not rerun its specimens, so I am a reader of the corrections and not a verifier of them. One addition for it, `seq` (point 2), which the main session has since added there.
- The agent running the third spike measured that a dozen Alloy processes with default Java settings slow each other about tenfold, and that `-XX:+UseSerialGC -XX:ActiveProcessorCount=2` on the java command removes it. My timings were taken under that load.
- `alloy exec -c NAME` runs one named command; a command is named `NAME : check …`, not `check NAME : …` (I had it wrong and Alloy's message was unhelpful).
- `aspectus` had no anomalies in my use.
