# Three routes from a bounded check to a proof, tried on udon's checks

*2026-12-05, spike lead. Tags: **run**, **argued**, **read**, as in `10-the-pruning-lemma.md`. "Instance" means a finite instance of udon's generated Alloy (`specimens/u0-generated-udon-core.als`).*

## The question, as it now stands

A `check` searches for an instance of "the rules, and the claim fails". It is a proof when a counterexample of any size would imply one inside the scope. So the question "what scope is sufficient" is always: **what can be thrown away from a large counterexample so that it is still a counterexample?** The three routes are three answers to "what can be thrown away".

| route | what is thrown away | what it rests on | udon's rules |
|---|---|---|---|
| 1. The 2012 criterion | every atom not named and not forced by a named one | Nelson et al. 2012, Theorem 10 (read) | outside it |
| 2. Assume less | every atom not named, after first dropping the rules that force atoms (keeping them only at the named ones) | the same theorem's classical core, plus the sibling spike's rule for `^` | four of the five checks; not `UnderOneTop` |
| 3. Pruning | every node not in a small kept set, with what was under it re-hung | `10-the-pruning-lemma.md` (argued; tested) | all of them |

## Route 1: the 2012 criterion says no, and why (argued, from reading the paper whole)

The paper's method: replace each "there exists" that sits under a "for all" by a function, and count the terms that can be built. If no chain of functions returns to a sort it started from, the terms are finitely many and that many atoms suffice.

Udon's rule `all x : Attribute | one attributes.x` gives a function from attributes to complex nodes (the holder). Read by the letter of the paper, with signatures as sorts, that is not a cycle: the holder is a term of sort `ComplexNode`, not of sort `Attribute`, so it has no holder-of-holder term. The paper's own Example 15 is this shape. The bound would be 2.

But the model it would give is not an Alloy instance: the holder is a complex node that is neither an element nor an attribute, and `abstract sig ComplexNode` says there is no such thing. With signatures as sorts the paper's logic cannot say "abstract" (membership in a sort is not a formula there); said as "every complex node is equal to some element or to some attribute", it adds a function from complex nodes to attributes, and now the chain returns: attribute, holder, which is an attribute, holder, …

The paper allows a second encoding, which I missed and the independent reader found in its section 4 ("an Alloy signature is a sort or a predicate within an overall order-sorted signature"). With `Element` and `Attribute` as predicates over one sort of nodes, `abstract` is an ordinary for-all sentence, and the holder rule is a function from that sort to itself: a cycle at once, from `one` alone. So **under either encoding udon's model is outside the 2012 class**; which words cause it depends on the encoding (`one` with `abstract` if signatures are sorts, `one` alone if they are predicates). What does not depend on the encoding, and the reader agrees: delete `abstract` and the Alloy model really does have a small sufficient scope by deleting atoms, since a holder can then be a bare complex node that nothing requires to be held. `tools/scope_report.rb` computes the verdict from the chikara description (`runs/scope-report.txt`): for udon's tree it finds the cycle; for a made-up model of six layers each holding only the next it finds none.

I did not find or run the paper's own tool (the address it gives is a 2012 web application). What it did with `abstract` I do not know.

Two more things in udon's Alloy that the criterion does not cover: `^inside` (the paper has no closure) and `seq` (a thing at position 2 forces things at 0 and 1; `specimens/u3c-absolute-position.als`, run: the claim "nothing is at position 4" names one node, has no counterexample at 4 or 5, and one at 6). **`seq` belongs on the sibling spike's list of things that do not survive deleting atoms**; it is not there.

## Route 2: assume less (run: `specimens/u4-proofs-by-assuming-less.als`)

If the rules that force atoms are in the way, do not assume them, except where the claim needs them. Split udon's six rules:

```alloy
fact OnlyForbids {                         -- survives deleting atoms
  all x : SimpleNode | lone children.x
  all x : Element | lone children.x
  no inside.Root
  all e : Element | e in Root iff e.kind = RootKind
  all x : Attribute | lone attributes.x
  no n : Node | n in n.^inside
}
pred held[x : Node] {                      -- the two "exactly one holder" rules, at one node
  x in SimpleNode implies some children.x
  x in Attribute implies some attributes.x
}
```

and check the claim with `held` assumed only of the nodes it names:

```alloy
check { all a : Attribute | held[a] implies one nameOf[a] } for 4 but 3 seq
```

What is searched for is now "some named atoms such that …, and nothing else has to exist", which is the form the sibling spike's theorem covers. If that weaker question has no counterexample at the scope that counts its named atoms, it has none at any size; and the real question has more rules, so fewer instances, so none either. A counterexample to the weaker question may be one that the dropped rules would have excluded: then assume `held` of one more node and try again.

| check | assumed | atoms the failure names | scope run | result |
|---|---|---|---|---|
| `OneNameEach` | `held[a]` | the attribute; its holder; one more holder for "two names" (I first wrote two more; the reader counts three nodes and two names, and is right; 4 was more than enough) | 4 | no counterexample |
| `EveryTopIsAnElement` | `held[c]` | the complex node; its holder | 2 | none |
| `ValuesAreNeverAlone` | `held[v]` | the value; its holder; a second holder for "held twice" | 3 | none |
| `OnlyTheRootIsParentless` | nothing; "n is under r" replaced by what it implies in one step, "n is directly inside something" | the root; the node; its holder | 3 | none |
| the first three without the assumption | | | same | a counterexample each: the assumption is doing the work |

I first ran the third and fourth at scope 2, having counted the atoms wrongly by hand. The results were the same at 3, but a proof by computed scope is only as good as the count, and I miscounted twice in four. A tool should do the counting.

One thing here is argued and not in the sibling spike: `seq`. Deleting an atom from the middle of a sequence does not leave a sequence. For these four claims it does no harm, because their failures never mention a position: delete the unnamed atoms and close the gaps. I have argued that and not tested it separately.

**What route 2 cannot do: `UnderOneTop`.** The last line of the file runs it with `held[n]` assumed, and finds nothing at scope 6. That is not a proof at any scope, and no variant of route 2 will make it one. The claim is "every node is a top or under exactly one top". It is true in every finite instance and false in an infinite one: attributes a0, a1, a2, …, each held by the next, satisfy every rule, and a0 is under no top. Route 2's reasoning (and route 1's) is valid for infinite structures too, so anything it proves is true there. So it cannot prove this. The claim needs "following holders upward ends", which is finiteness, and only an argument that uses finiteness can supply it. (Guess G2 in `00-map-and-guesses.md`; it held.)

## Route 3: pruning (run: `specimens/u6-udon-checks-at-their-computed-scopes.als`)

`10-the-pruning-lemma.md` has the lemma. Applied to each check, with the lemma's own count:

| check | it fails where | what the failure uses | named nodes | scope from the lemma | result at that scope |
|---|---|---|---|---|---|
| `UnderOneTop` | some n is held, and no top is above it | is-a-top, above | 1, light | 2 | |
| | or: some n, and two different tops above it | is-a-top, above, equality | 3, of which only n can be an attribute (a top never is), light | n, the two tops, n's top: **4** | none |
| `OneNameEach` | some attribute whose set of (holder, name) pairs is not exactly one pair | the named node's holding | 1, with holder | 5·1 − 1 = **4** | none |
| `OnlyTheRootIsParentless` | a root r and an n at or under it, with exactly one of "n is a top", "n = r" | signature, is-a-top, above, equality | 2, light | **4** | none |
| `EveryTopIsAnElement` | some complex node that is a top and not an element | signature, is-a-top | 1, light | **2** | none |
| `ValuesAreNeverAlone` | some value whose set of (holder, position) pairs is not exactly one pair | the named node's holding | 1, with holder | **4** | none |
| `RulesSame` (`specimens/u8-rules-same.als`) | one rule set holds and a rule of the other fails at some node | each of the above kinds | 1, with holder | **4** | none; and with one word of the hand-written rules changed, a counterexample at 4 |

Each scope is also shown to be large enough to see a nearby false claim fail (the `m_…` commands in `u6`).

**Every check udon has is already a proof, and the lemma is not what makes it so.** Udon runs them at `for 6 but 3 seq`; the largest scope the lemma computes for any of them is 4 nodes. But, as the independent reader showed and I should have seen, each of the six follows from the rules directly in a line or two (`de-novo-feedback-1.md` section 4), so they are theorems on that ground alone, including the chikara README's "equivalent … up to 6 of each thing and sequences of 3", which can read "the same six formulas". What the table above shows is that the lemma's computed scopes agree with claims known true another way. Where the lemma earns anything is on claims that are not obvious by inspection, and the only ones run here are the three of `specimens/u9`.

Three cautions on that sentence.

- The lemma's proof has been re-derived by one independent reader, who found no error in it and several around it (`10-the-pruning-lemma.md` has them). For `UnderOneTop` the lemma is circular in what it adds: its proof assumes that following holders upward ends at a top, which is the claim.
- For `RulesSame` the lemma is the long way round, and in the direction that assumes the hand-written rules it is not available at all without first knowing those rules make the structure an instance. The table's "4" for that row is the lemma's number for the other direction only. The two rule sets are the same six formulas in a different order with different variable names (I compared them by eye; `u8` has both). A lowering can establish that by normalizing and comparing text, with no model finding at all. The lemma matters when the hand-written rules are *differently stated*, as udon's older `msc/spikes/2026-11-24-alloy/udon_core.als` is (`all n : Node | lone inside.n`, a separate rule for one attribute per name); I did not run that comparison, and there the lemma would have to be re-proved for the other rule set before it could be used in the direction that assumes it.
- "Proof for all sizes" is about nodes, names and kinds, and sequence lengths. It is not about the integers: an `IntNode` carries an Alloy `Int`, and a check says nothing about other widths. None of udon's checks mentions a value.

## What each route costs to trust

- Route 1: a published theorem. Not applicable here.
- Route 2: a textbook theorem, the sibling spike's rule that a denied `^` survives deletion (argued there, tested there by two people), and my unstated-until-now gap-closing for `seq`. Its counterexamples can be false alarms.
- Route 3: one lemma about udon's rules, argued once, here. Its counterexamples are real, and for the claims it covers the check at the computed scope is exact in both directions.

A fourth route exists, built in the small as `specimens/u5`, `u5b` and `u5c` (run) after this section was first written: state the tree abstractly, with "is above" as a plain relation constrained to be a strict order in which what is above any node is a chain, with two disjoint sorts for held nodes and tops and a function from each held node to its top. Every rule is then of the form the 2012 paper covers, with no cycle (held to top, and tops go nowhere), so its theorem applies verbatim. The cost is that the abstract statement and the concrete Alloy must be shown to describe the same finite structures, which is the same amount of once-only argument as the lemma, placed differently. The known result behind it is that "reachable along a pointer that each node has at most one of" can be axiomatized by such an order over finite structures (I recalled this from work on verifying linked lists in decidable logic. A web search afterwards confirmed only that the paper I had in mind exists and is about what I remembered: Itzhaky, Banerjee, Immerman, Nanevski and Sagiv, "Effectively-Propositional Reasoning about Reachability in Linked Data Structures", CAV 2013; I saw a search engine's summary of its abstract and did not read the paper, so the specific statement in this paragraph is still a recollection. It is not in the sibling's literature report.)

## How the scope a check needs compares with what the tool can do (run, `runs/u2-cost-of-larger-scopes.log`)

`UnderOneTop` on udon's generated model, glucose, on a machine that was heavily loaded by other work at the time (load average near 100 on 16 cores): scope 6, under a second; scope 8, 32 seconds; scope 10 with 9-long sequences, no answer in 600 seconds, when I stopped it. The lemma's general number for a failure naming three nodes is 4·3 − 1 = 11. So for this claim the general formula gives a scope the tool could not reach in the time I gave it, and the count made for the claim itself (4) is what makes the proof available. A report that only gave the general formula would be correct and useless here. (The agent running the third spike told me afterwards that a dozen of its Alloy processes were running at the time and that, with default settings, each starts a full set of garbage-collection and compiler threads; it measured a tenfold difference from that alone. So these timings are worse than the tool's own, by an amount I did not measure.)

## What a lowering could report (run, `tools/scope_report.rb`, output in `runs/scope-report.txt`)

From the chikara description alone, with no claim in hand, the script reports: which kinds are always held and whether that forms a cycle (route 1's verdict); whether everything that can be above a thing can hold it directly (the one step of the lemma's proof that depends on the model), and if not, the longest of the shortest allowed chains; and the scope per number of named nodes. (Two things its output says that are too strong, found by the independent reader: "this notation cannot state a rule tying what a thing holds to what its holder holds, so nothing else is in the way" overlooks that the description's own `gap` lines can become such a rule, and one of them would (`specimens/u11`); and its one number for "things" needs one more for `Kind` (`specimens/u10`). The script now prints both cautions.) For udon's tree: cycle, yes; lemma applies as stated; 3, 7, 11 nodes for one, two, three named nodes (4, 9, 14 with holders; 2, 4, 6 light). For the six-layer model: no cycle; chains of up to four between; and `specimens/u7-strata.als` (run) confirms that the unadjusted number misses: "an A6 is never under an A1" has no counterexample at 4 or 5 and one at 6.

What it does not do: read a claim. Deciding that a claim's failure "says only what pruning keeps", and counting its named nodes, I first did by hand for udon's six, and miscounted twice on route 2.

`tools/claim_scope.py` (run, output in `runs/claim-scope.txt`) is the other half in the small: given how a claim fails, written in a fixed vocabulary of a dozen atoms, it applies the recipe of `10-the-pruning-lemma.md` (which atoms may be negated, which may not, what must be named) and counts. For udon's six it gives 4, 4, 3, 1, 4 and 4, which are at or under the scopes `u6` and `u8` were run at (I had used 4 and 2 for the third and fourth, not having used "a root is a top" and "a top is its own top"). It refuses "nothing is at position 4" and a claim that denies "directly inside" for a pair of unnamed nodes. It does not read Alloy: the six failures are transcribed by hand into its vocabulary at the bottom of the file, and a mistake in that transcription would be mine and invisible to it. For a lowering that also states the claims, in a form where what is named is visible, that transcription is the lowering's own output.
