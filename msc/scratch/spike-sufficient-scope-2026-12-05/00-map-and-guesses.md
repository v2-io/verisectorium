# Map of the ground, and guesses before running anything

*2026-12-05, spike lead for this directory (Claude Fable 5.2, launched as an agent by the main session). Written after reading and before the first run. Tags as in the sibling spike: **read** (whole, by me), **listed** (seen only in a listing), **argued** (mine, unchecked), **guess**.*

## What I read whole before starting

- The brief (`../spike-small-scope-2026-12-04/briefs/spike-2-sent.txt`).
- Sibling spike: `README.md`, `DEBRIEF.md`, `02-what-forces-size.md`, `de-novo-feedback-1.md`, `08-corrections-after-the-independent-read.md`, `proposed-next.md`, `01-neighborhood.md`, `lit/literature.md`. Not its specimens, logs or fuzzers.
- Nelson, Dougherty, Fisler, Krishnamurthi, "Toward a More Complete Alloy" (2012), all 14 pages, from `pdftotext -layout`. Not its technical report (the term-counting algorithm is only sketched in the paper).
- udon (`~/src/arch/firmatum/udon`, branch `v2`): `README.md`, `spec/alloy.outline.md`, `spec/alloy-def/core.md`, `spec/alloy-def/root.md`, `msc/spikes/2026-11-24-alloy/udon_core.als`, and everything in `msc/spikes/2026-12-02-chikara-tree/` except that I read only the first 50 lines of `spec/alloy-def/verify.rb`.

## What udon's Alloy is, for this question

One structure: a forest of typed nodes. A complex node holds attributes under names (`Name -> lone Attribute`) and children in order (`seq`). The rules (generated form, `specimens/u0-generated-udon-core.als`, which is `lower_alloy.rb tree.model.kdl` verbatim):

```alloy
all x : SimpleNode | one children.x      -- exactly one holder and position
all x : Element | lone children.x
no inside.Root
all e : Element | e in Root iff e.kind = RootKind
all x : Attribute | one attributes.x     -- exactly one holder and name
no n : Node | n in n.^inside
```

The checks udon has: `UnderOneTop`, `OneNameEach`, `OnlyTheRootIsParentless`, and in the chikara spike `EveryTopIsAnElement`, `ValuesAreNeverAlone`, and `RulesSame` (generated rules iff hand-written facts). All at `for 6 but 3 seq`.

## Where it sits against the 2012 theorem (argued, before running)

The rule "an attribute has exactly one holder" is a for-all-there-exists whose forced atom (a `ComplexNode`) is of a sort that contains the forcing sort (`Attribute`). In the paper's grammar that is a cycle (`ComplexNode -> p Attribute`, `ComplexNode -> Attribute` is harmless, but the function's result sort `ComplexNode` and its argument sort `Attribute <= ComplexNode` give terms `p(a)`, and `p(a)` is not of sort `Attribute`, so wait: this needs care, see guess G1). Sequences add a second forced existence (a child at position 2 forces children at 0 and 1). And three of the checks use `^inside` or `*inside`.

## Guesses

- **G1.** Applied faithfully, the 2012 criterion gives no bound for the node signatures of udon's model, because of the holder rule. I am not sure of this: the paper's sorts are not Alloy's signatures-as-sets, and whether `p : Attribute -> ComplexNode` is cyclic depends on whether a forced holder can itself be an attribute needing a holder (it can). So: no bound. Confidence 80%.
- **G2.** `UnderOneTop` is true in every finite instance and false in an infinite one (a chain of holders with no top). So no argument that also covers infinite models can prove it, and that rules out both the 2012 route and any "instantiate the facts a few times" route. Confidence 90%.
- **G3.** There is nevertheless a sufficient scope for udon's checks, by a different argument: a forest can be cut down to the named nodes, their tops, their branching points, and one child under each branching point, with everything else spliced out, and that keeps every rule. The scope would be linear in the number of named nodes (a small multiple). Confidence 60% that a clean statement survives contact with names, positions and typing.
- **G4.** The boundary of G3 will be rules that tie a node's content to its holder's content (a schema). There the binary counter of the sibling spike can be rebuilt down a path, and the sufficient scope becomes the number of distinguishable local states, exponential in the rules. Confidence 70%.
- **G5.** For the equivalence check `RulesSame`, no small-scope argument of the G3 kind applies as it stands, since each side negated is not of the "some named atoms, and nothing else required" form; but it can be split per rule into checks that are. Confidence 50%.
- **G6.** Lowering `in-order` to `seq` is itself a forced existence (positions are a prefix), and an order relation among siblings would not be. Confidence 75% that this shows up as a measurable difference in what can be proved.
- **G7.** What a lowering can report: for each claim, one of "proof at scope n per signature, by rule R", "proof only after restating (how)", "no bound derivable (which construct)". I expect all three to occur among udon's six checks. Confidence 60%.

## Not yet looked at

`~/src/address-theory` (listed), `~/src/arch/asf` and `~/src/aat-v3` for anything Alloy-shaped (a search for `.als` found none there), the November `m0.als`, `~/src/alloy-tutorial`, the 41 other PDFs. A parallel spike exists at `../spike-scope-in-real-models-2026-12-05/` (listed only; it is the third spike and I have not read it).
