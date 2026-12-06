# What the guesses came to

*2026-12-05, written after the runs, beside `00-reading-and-guesses.md`.*

| Guess | Outcome |
|---|---|
| 1. About twenty checks; about half provable one step at a time. | The two models carried 28 claims and 18 examples at the first commit (34 and 21 after the two independent reads) (count them with `grep -c '^claim\|^example' chikara/loop.model.kdl chikara/scope.model.kdl`). Eleven claims have step forms that I count as proofs (five in the loop model, six in the scope model), and one more has a step form I do not (`OutIsKept`). So fewer than half of the claims, and all of the ones in the first five segments that speak of every step. |
| 2. The relational reach of the adaptive scope is "what is still possible": exact when every kernel is a function, one-sided otherwise. | Still an argument (`notes/10`). Nothing run contradicts it, and nothing run could confirm the exactness, since the model has no probabilities to compare with. |
| 3. At least three places where the text needs a decision: the first observation; "nominal agent" against "zero coupling"; condition 4 against its Discussion. | All three, each with an instance, and two smaller ones (`notes/50`). The first was already in a Working Note. |
| 4. The sentence of item (c) fails for a world with one state. | It does (`TabularUnvisitedReachableMeansIn`: found, one state), and has no counterexample at exactly two states. |
| 5. Failures of "… is out" claims are paths of length at most the number of (law, state) pairs minus one. | Argued, not measured. I did not find a way to make Alloy measure it without writing "there is no shorter probe", which is the kind of sentence the model avoids. One complete run at a small size uses the bound (`complete22.sh`). |
| 6. The notation needs maps of several arguments, steps, and formulas; the formulas stay Alloy's. | Yes, and three things I did not foresee: a value built from parts (the chronica), kinds that exist only to be found (`Probe`, `Cert`, `Region`), and a missing word for one thing unfolding beside another. |

## Where I was wrong, or surprised

- I expected "the chronica alternates" to be a real check. Written with constructors it holds by how a chronica is built, and the claim that remains (`ChronicaAlternates`) is nearly empty. The content of `def-chronica` that survived as checks is growth, non-anticipation and non-forkability.
- My first chronica had a rule "no two have the same content". I took it for a rule that only forbids. It is not (two things *differ somewhere* is an existence), and I saw that only when working out why the deletion argument would not go through.
- My first plan wrote "out" as "there is no run that …". An instance without the run would have satisfied it. I caught this on paper before any model ran; had I not, every "… implies In" claim would have had false counterexamples and every hypothesis mentioning "out" would have been satisfiable for the wrong reason.
- My first step checks all failed, because with every count weakened a moment's fields can be absent. The repair (assume `whole` of the named moments only) is the second spike's "assume the existing half only of the node the claim is about".
- I did not expect a declaration to cost Alloy forty seconds. I took it for a hang; the independent reader let it finish.
- I expected the two scope segments to be where the relational model had least to say. They carry more of the model than the first five segments do.

## Errors caught by running, in the order they happened

1. Primed names in generated Alloy (`t'`): a parse error.
2. `no c in c.^prev` is "no (c in …)": a type error. Written as `c not in c.^prev`.
3. A bound variable `o` shadowing the field `o`.
4. The slow declaration (three arrows and a count), which cost about fifteen minutes before bisection.
5. Fields named `run` and `since`.
6. A sed pattern with `\b` that macOS sed ignores, leaving a field half renamed.
7. My run script lost every command after the first because `alloy exec` read the loop's input, and then lost every command from the tenth because `alloy commands` changes its spacing at two digits.
8. A wait loop using `pgrep -f` that matched itself.
