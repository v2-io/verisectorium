# What the guesses came to

*2026-12-05, spike lead. Against `00-map-and-guesses.md`, written before the first run.*

| guess | outcome |
|---|---|
| **G1.** The 2012 criterion gives no bound for udon's node signatures, because of the holder rule | **Held**, and my first write-up of this row was too hard on it. With signatures as sorts, the holder rule is not a cycle by the letter of the paper and `abstract` is what closes it; I wrote "right conclusion, wrong reason". The independent reader pointed to the paper's section 4, which also allows signatures as predicates, and there the holder rule alone is the cycle, as guessed. Argued, not run |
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

## Errors the independent reader caught (`de-novo-feedback-1.md`), all accepted

- The corollary said "a `check` at that scope"; Alloy's `Kind` scope needs one more (`u10`). An error at exactly the place the reader looked: where "an instance exists" becomes "this command finds it".
- The lemma's "special to udon" step rests on a question the generated file marks as undecided (`u11`). I had read those GAP lines and not connected them.
- I credited the lemma with making udon's six checks proofs. They have direct proofs; for `UnderOneTop` the lemma's proof contains the claim.
- A sentence about the 2012 paper that the paper contradicts (G1 above).
- Item 6's wording; "never lengthens a sequence"; the 2k clause reaching atoms the light lemma does not keep; a fourth hand count off; a pointer to a result that was not there; "two ways" in one file and "three ways" in another.
- That my Alloy-side random tests had no demonstrated power, no arm at the light scope, and one kind in the Python test. The control arm has since finished: 200 claims, no miss, so the reader's doubt about it was right.

## Errors an outside audit caught (note 33's `feedback-1.md`, a different model family), all accepted

- Light pruning can lengthen a sequence (three elements under three attributes of one root). My "holds at each sequence scope separately" was false for the light version. Reasoned through by me: it holds.
- The Alloy command `for N but (N+1) Kind` is too small when the claim names names or kinds directly.
- `20-three-routes.md` still said the fourth route was not built.
- In the witness counter (`30-…`): student `run` commands counted as checks, a platform wrapper counted twice, a missing `lone` case, and declarations not read. The first two rerun by me and confirmed.

