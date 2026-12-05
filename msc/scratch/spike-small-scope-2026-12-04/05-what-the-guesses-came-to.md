# What the guesses came to

*2026-12-04, spike lead. `00-guesses-before-running.md` was written before the specimens were run (one, the first counter, had been run already and is marked there). Results are in `runs/<specimen>.log`.*

| | guess | what happened | where |
|---|---|---|---|
| G0 | with only universal facts and `k` witnesses, scope `k` per signature is enough; a random search finds no exception | No exception in 800 random models. **But the statement was wrong as I first wrote it**: "facts are universal" is not enough. The assertion must also not *deny* a path (s5c), since its negation then asserts one. I first wrote this the wrong way round; the independent read caught it. The corrected statement is `02` §1 | `fuzz.py`, `fuzz_expr.py`, `runs/fuzz-*.txt` |
| G0b | forcing existence and keeping atoms apart are both needed | Held wherever it was met (s1, s2, the expression control arm: 0 misses in 200). Not tested directly | `02` §3 |
| G0c | three classes: written out, generated, none finite | "Written out is linear" is false when a definition is reused (the independent reader's `d1`). And it was missing one class: sizes multiplied down a chain of different signatures (s4), which is the class the literature has a theorem for | `02` §4 |
| G1 | acyclic, `r.r.r.r in r`: 5 | Held: none at 4, one at 5. With cycles allowed, 2 | s1 |
| G2 | closure against a three-step unrolling: 4 on a cycle, 5 acyclic | Held | s2 |
| G3 | `#A < 6` fails at 6; `#A < 9` at default integers gives an error or warning | First half held. **Second half wrong**: no error, no warning; the numeral wraps and `check` reports a counterexample at scope 3 that is not one. The tutorial in `~/src/alloy-tutorial` had already recorded the silent wrap; I read it after writing the guess | s3 |
| G4 | fan-out floor 1, 2, 4, 8; silent vacuous pass at 3 | Held | s4 |
| G5 | counter needs 2^k; the "no" just below is slower than the "yes" | 2^k held in three forms. **My reading of the first run was wrong**: it was a floor under the model, not a large counterexample (`02` §4). The cost guess is not settled: with glucose the forced and reachable forms answer in seconds at 16; the universal-facts form took 658 seconds, mostly on the *yes*. The five-bit run finished later: none at 31, one at 32, 730 seconds for the file | s5a, s5b, s5c |
| G6 | tower 1, 2, 4, 16 | Held: none at 15, one at 16, sixteen distinct sets; floors at the lower levels confirmed | s6 |
| G7 | one-to-one and not onto: unsatisfiable at every scope; "one-to-one implies onto" passes everywhere | Held at 1, 4, 8, 12 | s7 |
| G8 | temporal counter: 7 no, 8 yes with stuttering; no behaviour below 8 without | Held, and the default of ten steps passes a false claim for four bits | s8a, s8b |
| G9 | integers | Not run by me: already measured in the tutorial (pass 6) | |
| G10 | enumeration of five gets its five under `for 3`; `#A = 5` under `for 3` is silently unsatisfiable | Held, for abstract and non-abstract parents | s10, s10b |
| G11 | sequence length is its own scope | Held | s11 |

I said I expected to be wrong on at least one of G3, G8, G10. It was G3. The two errors that mattered were not on that list: the baseline's statement (G0) and the reading of my own first run (G5).
