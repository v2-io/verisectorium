# What the guesses came to

*2026-12-05, spike lead. Against `00-map-and-guesses.md`, written before the first run.*

| guess | outcome |
|---|---|
| **G1.** The 2012 criterion gives no bound for udon's node signatures, because of the holder rule | **Right conclusion, wrong reason.** By the letter of the paper, with signatures as sorts, the holder rule is *not* a cycle (the forced holder is "a complex node", not "an attribute", and has no holder of its own). The cycle comes from `abstract`: the paper's logic cannot say that every complex node is an element or an attribute, and said the only way it can be, it closes the loop. I had the uneasy "wait" in the map file and did not resolve it until I worked the paper's Example 15 against udon. Argued, not run |
| **G2.** `UnderOneTop` is true in finite instances and false in an infinite one, so routes that also cover infinite structures cannot prove it | **Held** (argued; a finite run cannot show an infinite structure). The attributes-holding-attributes chain is the structure |
| **G3.** A sufficient scope exists anyway, by cutting the forest down to named nodes, tops, branching points and one node under each, linear in the named nodes | **Held**, as `10-the-pruning-lemma.md`. Names forced the branching points and step nodes (I had them in the guess for the wrong reason, order); positions needed renumbering; typing needed nothing in udon as it stands. The linear number has about a factor of two of slack against the claims I could build (`u9`: 4, 5, 7 nodes needed against 7, 9, 14) |
| **G4.** The boundary is rules tying a node's content to its holder's; the counter reappears down a path | **Held for the kind chain** (run, `u3d`: 9 against the lemma's 7). **For the binary counter I overclaimed at first**: my two-name specimen needs 8 nodes, and I wrote it up as passing the lemma's 7 before noticing that its failure names four nodes, not two (19). The path does double per name; passing the lemma's number that way needs four names and I did not run it |
| **G5.** `RulesSame` has no small-scope argument as it stands | **Wrong.** Each way it can fail is "one rule of the other set fails at some node", which names one node. Scope 4. And the two rule sets are the same six formulas, which settles it without any search |
| **G6.** Lowering `in-order` to `seq` is itself a forced existence, measurably different from an order relation | **Half.** `seq` is a forced existence for routes 1 and 2 (run, `u3c`). Under pruning it makes no difference. I did not build the order-relation lowering to compare |
| **G7.** All three kinds of report occur among udon's checks | **Held, differently than expected.** Under pruning all six are proofs at scope 4 or less. "Only after restating" occurs under route 2 (`OnlyTheRootIsParentless`) and route 4 (`UnderOneTop`). "No bound derivable, because of this construct" occurs for route 1 (the holder cycle) and for a schema rule |

## Errors of mine that the runs or a re-read caught

- A comment in `u4` said "assuming `held` at the named node is not enough" about a check that then returned no counterexample. The run was right. The correct statement is that the check passing is not a proof by that route. Same kind of error as the sibling lead's: a sentence written before the run it describes.
- Two route-2 scopes miscounted by hand (2 where 3 was needed). Results unchanged at 3.
- Item 5 of the lemma first said a kept node gains no attributes and no children. A step node can gain an attribute it did not have. The Python test only checked the total, which is what is true; I found it re-reading the proof, not from a failing run.
- The first schema specimen had an escape (a path through an attribute) that Alloy found at once.
- `scope_report.rb` first reported a cycle for the six-layer model, which has none (it tested one step of "the holder is itself always held", not whether the chain returns).
