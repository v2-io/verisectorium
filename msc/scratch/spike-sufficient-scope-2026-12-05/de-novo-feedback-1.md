# Independent read of the sufficient-scope spike

*2026-12-05, about 17:30 to 17:45 MST. An agent (Claude Fable 5.2) launched with a two-line brief and no account of what to expect. The directory was being edited while I read it; I read the state at about 17:32 and then the diffs up to 17:40 (the `u5` restatement, `tools/claim_scope.py`, the `hard` fuzz arm, the added sentences in `20-three-routes.md` and `DEBRIEF.md`). Anything later I have not seen.*

## Verdict in six lines

1. **The pruning lemma's proof holds up.** I re-derived every step from the text of `10-the-pruning-lemma.md` (the construction, that the result is an instance, items 1 to 7, both counts, the light version) and found no error. Small imprecisions are listed below.
2. **The corollary as stated is wrong about one thing: Alloy's scope for `Kind`.** A claim inside the stated covered form has no counterexample at the lemma's scope and one a scope higher. Run, below. It does not touch udon's six checks.
3. **The lemma's "special to udon" step depends on a question the generated file itself marks as open** (`-- GAP: whether nil, int, float and bool may be an element's children or only an attribute's`). Resolved the second way, the light scope misses. Run, below. No file here mentions it.
4. **The conclusion "each of udon's six checks holds in every finite instance" is true, and does not need the lemma.** Each has a proof of one or two lines from the rules. For `UnderOneTop` the lemma's own Setting paragraph is that proof, and the lemma's proof uses it, so the bounded check adds nothing to it there.
5. The 2012 verdict (no bound) stands, but one sentence about the paper is contradicted by the paper, and "wrong reason" in `05` is too hard on the first guess.
6. The Alloy-side evidence for the lemma is thinner than the tallies suggest, in three specific ways the README only partly says.

## What I did, by kind

- **Read whole:** `README.md`, `DEBRIEF.md`, `00`, `05`, `10`, `20`; the brief (`spike-2-sent.txt`); specimens `u0` (generated), `u1`, `u2`, `u3b`, `u3c`, `u3d`, `u4`, `u5`, `u5b`, `u5c`, `u6`, `u7`, `u8`, `u9`; `tools/prune_check.py`, `fuzz_claims.py`, `export_check.py`, `claim_scope.py`, `scope_report.rb`; every `runs/*.log`, `prune-check.txt`, `scope-report.txt`, `claim-scope.txt`; the tails and tallies of the `fuzz-*.txt` files.
- **Read in part:** Nelson et al. 2012, sections 2, 4, 5, 6, 7 (from `pdftotext`), not sections 1, 3, 8.
- **Re-run by me** (outputs kept outside this directory): `u3c`, `u3d`, `u4`, `u6`, `u8`, `u9`: every verdict matches the logs. `prune_check.py exhaustive 4` and three random runs with new seeds (991, 992, 993; 3,000 instances each, up to 40 nodes; full, without holders, light): all passed. `ruby lower_alloy.rb tree.model.kdl` in udon compared with `specimens/u0-generated-udon-core.als`: identical. `tools/fixtures/tree.model.kdl` compared with udon's: identical.
- **Not read or not done:** `u0split` beyond its diff against `u0core`; `u3` (first schema specimen); `tools/fixtures/model.rb`; the sibling spike beyond its brief; udon's `spec/alloy-def/*.md` (so "verbatim" in `u8` is unchecked against the source; I only compared `u8`'s two rule sets with each other); the 2013 paper named for the fourth route; `prune_check.py exhaustive 5`; any fuzz or export run of my own. I wrote no second implementation of the construction.

## 1. The lemma: what I checked and what I found

Checked, each by working it from the definitions:

- Every kept node that is not a top has, as nearest kept node above it, either its holder in M or a step node outside K0 that carries it alone. (The proof's argument is right. The one thing it leaves implicit: a step node c with c ≠ x is never in K0, because y is the nearest K0 node above x.)
- A K0 node holds in M′ only what it held in M, so names cannot collide there and children only need renumbering.
- Each rule of the generated model holds in M′, including "at most one holder" for elements and the typing of `attributes` and `children`.
- Items 1 to 7, with item 6 needing the children of the meeting point on each side to be kept (they are: each is a step node or in K0).
- The counts. One thing the text skips: closing B under meeting points could in general add |B| − 1 nodes, which would be 2j, not j − 1. It is j − 1 here because the meeting point of a holder with anything is either that holder or the meeting point of the named node it holds. The bound is right; the reason is not written.

Imprecisions, none of which changes a result:

- **"Pruning never lengthens [a sequence]" (corollary) is false as written.** A step node outside K0 that had no children can get one (item 5 says so). What is true: the longest sequence in M′ is no longer than the longest in M, since a step node gets a child only if that child was somebody's child in M. The conclusion about sequence scopes stands.
- Item 6 says "if x and y are both children". What `prune_check.py` tests, and what the proof shows, is about the two sides *at the meeting point* being children. x and y can both be children while one side at the meeting point is an attribute, and then there is no order to keep.
- The corollary's 2k clause says "ψ says nothing about holders or positions … [or] order". The light lemma gives items 1, 2 and 3 only. The recipe's fourth bullet (`lone y.inside`, `no x.children`) is neither holders, positions nor order, and light pruning does not keep it: a top that held one thing can come to hold two named things directly, and a named node with no children can get one. I tried to build a claim that the 2k scope misses this way and could not (each named node brings one extra node and two units of scope). So: an unproved clause, not a demonstrated miss. `claim_scope.py`'s only one-way atoms are "directly inside, positively" and "nothing inside", and light pruning does keep both of those.
- A sequence scope above 7 needs `5 Int` or Alloy refuses the command ("With integer bitwidth of 4, you cannot have sequence length longer than 7"; I ran it). `u2` knows this. `scope_report.rb`'s "sequence scope: things − 1" does not say it. The failure is loud, so this cannot produce a false proof.

## 2. The corollary misses on `Kind` (run)

The lemma says M′'s "names and kinds are among M's" and the corollary says "a `check` at that scope". In Alloy, `for n` gives `Kind` a scope of n, and `one sig RootKind extends Kind` takes one of those whether or not there is a root. An instance of n elements with n different kinds, none a root, needs n + 1 `Kind` atoms.

```alloy
open u0core
pred bad[x : Node] {
  x in Element and not (no inside.x)
  all y : Node | y in Element and not (y in Root) and not (no y.kind)
  all y : Node | y = x or not (x.kind = y.kind)
}
s2   : check { no x : Node | bad[x] } for 2 but 3 seq          -- UNSAT
s3   : check { no x : Node | bad[x] } for 3 but 3 seq          -- SAT
s2k3 : check { no x : Node | bad[x] } for 2 but 3 seq, 3 Kind  -- SAT
```

Every atom is from the recipe's first bullet (signature, is-a-top, `no x.kind`, equality, same kind, each in a permitted sign). One named node, no holders, no order, so the corollary's scope is 2k = 2. The counterexample is two elements, one inside the other, with different kinds: two nodes, three `Kind` atoms. The same with two named nodes in two trees (four elements, pairwise different kinds): none at 4, one at 5, one at `4 but … 5 Kind`.

What this is and is not:

- It is a miss of the corollary as written, and of `scope_report.rb`'s table (which lists "same field value" among what is kept and gives one number for "things") and of `claim_scope.py` wherever `samekind` appears.
- The lemma itself is untouched: M′ is an instance. The error is in going from "an instance with at most N nodes" to "found by `for N`".
- The repair is one line: the `Kind` scope must be the node scope plus one, or (where the claim says nothing of kinds) the argument must add "erase every kind but the roots'", which keeps all six rules.
- **Udon's six checks are not affected**: none of their failures mentions a kind except to compare with `RootKind`, so kinds can be erased.
- I could not make it bite at the 4k − 1 or 5k − 1 scopes. It needs the kept set to be nearly all elements of forced-different kinds, and nothing in the covered form forces that many nodes.
- No fuzz arm could have found it: none runs at the light scope (see 6).
- `Name` has no such problem (attributes are at most nodes minus one, and no name is forced to exist).

## 3. The lemma's model-specific step and the file's own open question (run)

`10-the-pruning-lemma.md` says "Udon's rules put no other condition on what may hold what" and that a schema (Part 4) is what will change this. `scope_report.rb` prints "This notation cannot state a rule tying what a thing holds to what its holder holds, so nothing else is in the way."

The generated core file ends with five lines marked GAP. One is: *whether nil, int, float and bool may be an element's children or only an attribute's.* That is a rule tying what a node is to what holds it, in the core and not in a schema. Resolved as "only an attribute's":

```alloy
open u0core
fact ValuesOnlyUnderAttributes { all v : Nil + IntNode + Float + Bool | children.v.Int in Attribute }
pred bad[x : Node] { x in Nil }
s2 : check { no x : Node | bad[x] } for 2 but 3 seq   -- UNSAT
s3 : check { no x : Node | bad[x] } for 3 but 3 seq   -- SAT
```

The light scope for one named node is 2; a nil then needs three nodes (itself, its attribute, the attribute's holder).

Argued, not run: with that rule the with-holders version of the lemma survives. A value node is only ever in the kept set as a named node; with holders kept, a named node is never re-hung; and what does get re-hung is then always a complex node, which anything may hold. The light version and the 4k − 1 version do not survive, since both can hang a named value from a node that is not its holder. So the cost of that resolution would be "always keep holders". Of udon's six, the two whose light count includes a node that could be a value (`UnderOneTop`, `OnlyTheRootIsParentless`) would need recounting, and a light version that also keeps holders would need its own short proof, which I have not written; by the 5k − 1 formula as it stands their scopes would become 14 and 9 (`u2` had an answer at 8 in half a minute and none at 10 in ten minutes, on a loaded machine). Section 4 makes that harmless for these two claims, but it is the shape of what the open question costs.

The other four GAP lines I did not think through. "Any other kinds of simple node" looks harmless; "what else a root carries" depends on what it is.

## 4. The six checks have short direct proofs

For Joseph's stated interest ("theorem-level checks in some setups"), this bears on how much the six examples show.

| check | proof from the rules |
|---|---|
| `OneNameEach` | Rule (5) says an attribute has exactly one (holder, name) pair. `nameOf` is the set of names in those pairs. |
| `ValuesAreNeverAlone` | Rule (1) restricted to four of `SimpleNode`'s subsignatures. |
| `EveryTopIsAnElement` | `ComplexNode` is abstract with two children; an attribute is held by rule (5); so a complex node with no holder is an element. |
| `OnlyTheRootIsParentless` | n = r: a root has no holder, rule (3). n strictly under r: n has a holder, and n ≠ r by rule (6). |
| `UnderOneTop` | Each node has at most one holder (rules 1, 2, 5 and the field types), nothing is inside itself, the instance is finite: so following holders ends at exactly one top. |
| `RulesSame` | The two sets are the same six formulas (I compared the two predicates in `u8` line by line). True of every structure, finite or not. |

Three things follow.

- **For `UnderOneTop`, the route through the lemma is circular in what it adds.** The Setting paragraph of `10` contains the proof in the last row, and the lemma's proof relies on it ("a node that is not a top in M has its top in K"). The check at scope 4 is exact *because* of an argument that already contains the claim. That is not a logical fault; it means the README's line 4 ("by it, all six of udon's checks are proofs at scope 4 or less") credits the lemma with a result its own first paragraph proves outright. `DEBRIEF.md` §5 says well that this claim is true only by finiteness; neither file says that the lemma's premises include it.
- **For `RulesSame`, the lemma cannot be applied in one direction without assuming the answer.** The check has no facts, so in the direction "the hand-written rules hold and a generated rule fails" the structure is an instance only if the hand-written rules imply the generated ones. `20` caution 2 says this for *differently stated* rules; the table row above it ("1, with holder, 4") and `claim_scope.py`'s row give a lemma-derived scope with no such mark. The syntactic identity is the whole proof, as `20` and `DEBRIEF` §6 both say.
- So the six checks show that the computed scopes are *consistent* with claims known true by other means. None of them is a case where the lemma establishes something not otherwise in hand. The cases that would be (`u9`'s T1 to T3, the fuzz claims) are tests of the lemma, not uses of it. I think the spike's value is the method and the map of where it stops, and that the headline should say the six were easy targets.

## 5. Route 1 and the 2012 paper

- **"The paper's logic cannot say `abstract` (membership in a sort is not a formula). Said the only way it can be said…"** (`20`, and `05` row G1). The paper, section 4: "an Alloy signature is a sort *or a predicate* within an overall order-sorted signature." With `Attribute` and `Element` as predicates over one sort, `abstract` is a universal sentence with no "there exists", and the holder rule becomes a function from the sort to itself: a cycle at once, with no help from `abstract`. That is the first guess G1's reason. So under one encoding the cause is `one` with `abstract`, and under the other it is `one` alone; the "no bound" verdict holds under both. `05`'s "right conclusion, wrong reason" and `DEBRIEF` §3's "I can say exactly which two words" are true of the signatures-as-sorts encoding and should say so.
- The semantic content behind "two words" I do agree with: delete `abstract` and the Alloy model really does have the small-model property by deletion, since a holder can be a bare complex node that nothing requires to be held.
- "The paper's own Example 15 is this shape": yes (A ≤ B, a function from A to B, no cycle).
- I did not check what Margrave did with `abstract`; neither did the lead, and says so.

## 6. How much the Alloy-side tests test

The README's own paragraph ("Little, on their own") is fair. Three things it does not say:

- **No fuzz arm runs at the light scope.** `exact` uses 4k − 1, the others 5k − 1. The light bound is the one used for three of udon's six (`UnderOneTop`, `OnlyTheRootIsParentless`, `EveryTopIsAnElement`), and on the Alloy side it rests on `u6` alone. Both misses above are at the light scope.
- **The control arm had shown nothing when I looked.** `fuzz-outside-k1-14.txt` at 157 claims: no miss. Its purpose is to show the test can see a claim the lemma does not cover; with one named node and a comparison only two scopes up, it may never do so. Until it does, the fuzz arms have no demonstrated power, and `u3c`/`u3d`/`u7` are the only evidence that Alloy exposes a miss.
- **"Wide" is not wider in sequences.** Both runs use `3 seq`. For covered claims that is sound; for the control arm it removes one of the ways a miss could show.
- `export-check-2.txt` was empty when I read it. From the instance directories under `runs/export/`, every M and M′ written so far had an instance, and no `bad` control case had been generated at all (0 files). So that control had not fired either.
- `prune_check.py` uses one non-root kind (`KINDS = (None, "K1")`) and `export_check.py` therefore never needs more than two `Kind` atoms. That is why neither met section 2.

On the Python test itself: I read it against the lemma and it checks what the README says it checks. Its instances are its author's reading of the rules, as stated; my reading of the rules agrees with it on every rule in `violations()`.

## 7. Smaller things

- `10`, "Where it stops", second row: "the three-name run is reported in `README.md`". It is not. `runs/u3b-schema-rule-3-bits.log` has one result (`at11`, UNSAT) and stops in the middle of the second command, with no exit line.
- `DEBRIEF.md` short version: "tested two ways". README: "tested three ways".
- `README.md` line 4 gives "4k − 1" as the lemma's number; the lemma's first statement is 5k − 1, with 4k − 1 for the version without holders. Both are in the README two lines later in spirit, but the five-line summary reads as if 4k − 1 covered `OneNameEach`, which uses 5k − 1.
- Route 2's table says `OneNameEach`'s failure names "the attribute; its holder; two more holders": I count three nodes and two names (the `held` holder can be one of the two). Scope 4 is still sufficient, so no result changes; it is a third hand count that is off, in the safe direction this time.
- `u4`'s comment on the last command says the weak-world check finds nothing "at this scope or, by the argument in `20-three-routes.md`, at any". True (I checked: at most one holder, no cycles, finite), but `20` does not contain that argument; it contains the argument that the result is not a proof.
- The claim that `seq` belongs on the sibling's list: the sibling's last commit message says it was added. I did not open the sibling to confirm.
- A `tools/__pycache__/` directory exists (from `export_check.py` importing `prune_check`). The lead removed one compiled file from a commit already; this is where the next comes from.

## 8. What I would change in the headline

Not a softening; the present headline is both stronger and weaker than what the files support.

- Stronger than supported: "a sufficient scope of at most 4k − 1 nodes" is a statement about nodes. As an Alloy command it needs `Kind` at one more, and it is conditional on the open question in section 3.
- Weaker than supported: the six checks are theorems outright, by the table in section 4, whether or not anyone ever reads the lemma. `DEBRIEF.md` §10 ("the lemma, until someone else has read the proof. Everything in point 6 is conditional on it") can drop the condition for the six.
- What the lemma does establish that nothing else here does: a decision procedure for a class of claims over this model, of which `u9`'s are the only non-trivial members exercised. That is the result, and the thing worth testing harder (a light-scope fuzz arm; more than one non-root kind in the Python test; a control arm strong enough to fail).

## 9. Scope of this read

I found two misses by looking where the argument crosses from "an instance exists" to "this command finds it", and where the lemma names its own model-specific step. I did not look as hard anywhere else. In particular I did not test the recipe's fourth bullet (upper bounds) against Alloy at all, did not examine `scope_report.rb`'s chain arithmetic for the layered model, and did not verify route 2's gap-closing for `seq` beyond agreeing with the argument. Treat the list of findings as the content of this report, and its silence about the rest as silence.
