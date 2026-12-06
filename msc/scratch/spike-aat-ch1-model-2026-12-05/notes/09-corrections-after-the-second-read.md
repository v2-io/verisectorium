# Corrections after the second independent read

*2026-12-05, night. `de-novo-feedback-2.md` is the second reader's report, of the state after `notes/08`'s corrections; I read it whole. For each of its points: what I checked myself, and what changed. This file and the changes it lists have been read by nobody but me.*

## 1. Three examples whose instances were not what they were named for (its §3)

Right. I had read one of Alloy's instances closely and two more in passing, and the first reader one. The second reader opened six and three were wrong in the same way: nothing makes two `Law` atoms differ, so "more than one pair left" can be met by copies of one law, or by laws differing only in the first-observation map.

Changed, in `chikara/scope.model.kdl`, using the reader's formulas:

- `ASilentChannelWithUncertainty` now requires functions for kernels and two laws left possible whose transitions differ.
- `InWhileOwnConductShowsNothing` now requires functions for kernels, the state known at every step, the same laws left at every step along the run itself, more than one of them, and In at every step but the last.
- `UnreachableUncertaintyExists` now requires a law left possible whose transition differs from the true one.
- A `gap` says two `Law` atoms can have equal fields and what that does to examples.

Checked: after the rerun I opened each of the three new instances and read it against its name (the foot of this file says what each one is). I did not open the saved instances of the other examples that neither reader opened; `notes/40` now says which instances have been read by someone and which have not.

## 2. The note I added to ASF about item (c) was not sufficient (its §4)

Right. "Two or more states" is not the condition; independent rows, each with more than one possible successor, is. I checked the counter-instance by hand (two states; "everything goes to the first" or "everything goes to the second"; one step from the second state tells all) and it is right. My `tab` builds independence in, so no check of mine could have seen it, and I wrote "holds" into ASF on the strength of an argument made under `tab`.

Changed: a correction bullet appended beneath the note in ASF (`761fcb54`; the original bullet left as written). `CorrelatedRowsBreakTheTabularSentence` added to the model. `notes/45` and `notes/50` §5 corrected.

## 3. "The model found five places" (its §5)

Right, by my own `notes/00`. The README, the debrief and the title of `notes/50` now say the reading found them and the solver confirmed them. The two decisions the model made without my noticing (condition 4's missing quantifiers, answered two ways; one action for a passive observer) are `gap` lines and `notes/50` §7, and `notes/60` carries both cautions.

## 4. "Where a relational model stops" (its §6)

Right that I stated a no-go and demonstrated nothing: I did not try to get past the support reading. I have not tried now either. The README (point 8), the debrief's short version and `notes/10` say what the reader argued, that its toy is all that exists, and that this is open. That the two models are not connected is also said there, and as a `gap`.

Not done: the counting model; the bridge.

## 5. Finding §2 has more behind it (its §7)

Checked: the two phrases the reader quotes from audit 731548 are in the files it names (I searched for the exact words). I did not read the audits whole either. `notes/50` §2 now says so, and the ASF note has a paragraph naming the audits and the open item's world / channel / self typing.

## 6. Six statements that did not match the files (its §2)

All six corrected: the README's "nothing was written outside this directory"; `NotBoth`'s `from=` in the model (I had changed the table and not the model); `9 Chron` in the debrief's Alloy; "1 to 4 moments"; "the other two follow on paper" (one follows, one is bounded with a paper argument); the sentence about reporting no timings.

## 7. Claim 1 of `notes/10` does not need item (h′) (its §8)

Agreed after checking the argument. `notes/10` and the debrief's "what I would not lean on" changed.

## 8. The size argument (its §9)

- Its ten false claims inside the stated reach were all caught at the computed size. That is the first evidence of that kind; I have not rerun them.
- `VisitedRowsAreFixed`, the invariant `notes/45`'s row for (c) uses, is now a claim (bounded).
- The `Reason…` checks were not asked the brief's question. True. The README lists it under what was not done.
- Nelson et al. 2012 has a bound computation that nobody in this spike read. Listed likewise.

## 9. The slow declaration (its §10)

Its measurement (the time follows the number of integer atoms; `but 1 Int` removes it) is in the README and the debrief as its measurement. I did not rerun it.

## The three remade instances, read

From `runs/out-aat_scope.trace/<name>/` after the rerun (on this machine; not committed). Each read by me against its name.

- **`ASilentChannelWithUncertainty`.** Three states, three laws whose transitions all differ, every observation after the first the same one. The run's history leaves five (law, state) pairs at the first step. A channel that carries nothing, with real things unknown.
- **`InWhileOwnConductShowsNothing`.** The run stays in one state under its law and is left the same three laws at that state at all three steps; it takes two of the three actions. Two probes show it is In at the first and second steps, and both run along *other* runs with its history that take the third action, which the run itself never takes; that action's observation rules a law out. This is the segment's shape: something shown only after an action the agent never takes.
- **`UnreachableUncertaintyExists`.** At the second step the state is known and two laws are left. They agree at the two states of the region, which is closed under both, and differ in their rows at the third state, which is outside it. Uncertainty about the law at a state no continuation reaches.

Not reread: `NoContrastButNotZero` and `TabularUnvisitedReachableMeansIn`. I read those from an earlier run of the same commands; their formulas have not changed since, but the instances on disk now are from the last run and I have not opened them.

## After a cross-family audit (2026-12-06)

At Joseph's request a different model family (Gemini) read all four spikes cold; its report is `../../../notes/.archive/33-2026-12-06-small-scope-four-spikes.feedback-1.md`, and its §3 is about this spike. I read §3 whole and checked each point myself.

- **`CorrelatedRowsBreakTheTabularSentence` had a degenerate instance, and I had not opened it.** Right. I added that example in this very file's round, one section after writing that three examples had been wrong because nobody opened their instances, and did not open this one. The saved instance had the declared world pair each law with a different first state, so one pair was left at the first step and the loop was out before anything happened. I checked the file: so it was. The formula now also requires that every law is possible from every possible first state and that more than one pair is left at the first step. Found again, and read: two laws, "everything goes to the second state" and "everything goes to the first"; both possible from both states; the run starts in the first state under the first law with two pairs left, takes one step, is left one pair, and stands at a pair it has never visited. That is the counter-instance as stated in prose.
- **`ChronicaAlternates`'s step check was run one chronica and one action short of what its words alone need.** Right, and my sentence in `notes/08` saying otherwise was a miscount. The size is still enough, by a rule of the model; `notes/30` now gives that argument. Run at one more of each: none.
- **The other ten step proofs it re-derived as sound**, and it confirmed from the segments that "nominal agent" is wider than "zero coupling", and that both ASF commits only add lines.
- **"Only chapter 1 is sayable this way" was never mine to say, and is wrong.** That sentence was in the main session's note 33, built on my relay of the second spike's impression; the audit names segments in Parts II and III of the outline whose content is graphs and relations (`#deriv-graph-structure`, `#scope-and-or`, `#der-orient-cascade`, `#der-directed-separation`, and others). I had read that outline through Part II's tables and still let "chapter 2 onward is past it almost entirely" stand in my own first debrief. `notes/60` and the README now say what I did and did not look at.

What this leaves read only by me: this section, and the tightened example's instance.
