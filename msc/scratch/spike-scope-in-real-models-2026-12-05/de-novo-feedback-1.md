# Independent read of the scope-in-real-models spike

*2026-12-05, 19:25 to 19:36 MST by the clock, by a fresh agent (Claude Fable 5.2) asked for a critical pass with no brief beyond the directory. I read the spike as committed at `c1a6758`. While I worked, the authoring agent added `scripts/a4f_altered.py`, `runs/a4f-altered.txt`, `scripts/e_llm_scores.py` and `runs/e-llm-scores.txt`; I read the first two and not the last two. README and DEBRIEF are as they stood at 19:25.*

## What I did

- **Read whole:** `README.md`, `DEBRIEF.md`, all five notes, every script in `scripts/` except `Drv.java` and `e_llm_scores.py`, all seven specimens and their logs, `runs/a4f-report.txt`, `a4f-authored.txt`, `a4f-floor-test.txt`, `a4f-temporal.txt`, `b-report.txt`, `b-failing-checks.md`, `d-report.txt`.
- **Recomputed from the committed tables** (`a4f-rows.csv.gz`, `b-table.jsonl.gz`, `d-table.jsonl.gz`): every count in README findings 1, 2, 3, 4, 7 and 8, and the tables in 5.
- **Re-ran with Alloy 6.2.0:** six of the seven specimens; every unmutated population D check at shifts −3 to −1 (316 checks); the 21 (mutant, check) requests the sample had not reached for the 16 late-caught mutants; a new eight-command probe of the overflow specimen.
- **Checked against sources:** the two book specimens against the fetched originals (identical apart from the prime rewrite and the appended commands); the hotel and firewire quotations; the book's §2.3 and fig. 2.13 against the PDF at the repository root; the dataset's entry counts.
- **Did not check:** the raw solver output behind the tables, except through the reports; `Drv2`'s shrink loop beyond reading it; whether `to_alloy6.py` preserves meaning; the temporal grid; the mutation operator's correctness; the 14 verdict changes in finding 6 the README leaves unresolved; anything in the first two spikes. Silence about something here is not a pass.

## What holds

The arithmetic is sound. Every number I recomputed matches the README, with the small exceptions listed at the end. All six specimens I re-ran give the results their headers state. The platform-verdict reproduction (63,014 of 63,014 rows) is real and is good evidence that the reassembly of hidden checks is right. The book citation is accurate: §2.3, fig. 2.13, and "we decide that the model doesn't need to be fixed". The book's own trace listing does not carry `addLocal`, so the "should not find any counterexample" comment in `addressBook3b.als` comes from the distributed models, and it is false at three books as the spike says. The ring-election reading is right, and can be said more exactly: the instants needed are $1 + n(n+1)/2$, which gives 7 for three processes and 11 for four.

One worry I had and tested turned out empty. Population D scores a mutant as "caught below the authored scope" without checking that the unmutated check passes there, and with ordered signatures a lower scope can fail on its own (the spike's own ring election does). I ran all 316 unmutated checks at −3, −2 and −1. One fails (`stable_ringlead.als`, `CMustConverge`, at −2), and it was already excluded. The "caught below" counts stand.

## Findings, largest first

### 1. The time result rests on four model families, and the hotel is counted thirteen times

README finding 5 and DEBRIEF §5 say that of 47 failing expert checks with a time or state signature, 25 (53%) need four or more instants, and conclude that time "is the main reason a scope has to be large". Reading `runs/b-failing-checks.md` row by row, the 25 are:

| family | checks | files |
|---|---|---|
| hotel locking | 13 | the book's `hotel1`, `hotel2` (three commands on one assertion), `hotel3`, `p300`, `p303`, and six variants of the same model in the MSV collection |
| elevator product line | 10 | one file, `elevator_spl_events.als` |
| snapshot isolation | 1 | one file |
| view backing | 1 | one file |

Deduplication is by identical file text, so thirteen versions of one protocol count as thirteen checks. The three `hotel2` commands shrink to the same command. The sample size for "more than half" is four. The direction is plausible and the 13-instant case is real, but the percentage carries no weight, and the same is true of "9 or more in 84" of 140 commands: 27 of those are the one elevator file.

The other side of the same table has a related problem. Of the 51 checks in the "0 to 2" column for ordinary signatures, 22 were *written* with an overall scope of 0 (17 elevator, 5 hotel), so their row measures nothing. Without them the figure is 45 of 56, 80% in place of 86%.

### 2. "Real failing checks" are mostly counterexamples the author meant to show

Of the 95 failing checks, 27 carry `expect 1`. Others are named `BadSafety` and `BadLiveness`, or sit under a comment such as "This shows a counterexample similar to Fig 2.13". Four are ARepair's real bugs. So population B's errors are, for the most part, demonstrations whose scope the author chose in order to exhibit a known counterexample. That is a different population from "errors in expert models", and the README's table row and the phrase "86% of real failing checks" do not say so.

Two further things blur what "the scope it needs" means there.

- **Shrinking finds a degenerate counterexample where one exists.** `ringElection1.als` `AtLeastOneElected` shrinks to 1 Process, 1 Time; `ring.als` `BadLiveness` to 0 Time; `firewire` `OneEventuallyElected` to 1 State. These are eventualities failing because time ran out, which finding 6 calls a false alarm. Finding 5 counts them as real errors with small needs. Both cannot be right about the same checks.
- **A scope number is not the size of the instance.** The PTCRIS checks shrink to scopes of 3 or less and their counterexamples have 36 to 45 atoms; the elevator checks at "0 but 2 State, 2 Event" have 27. The atoms come from `one sig` declarations. "Needs 3 or fewer of every ordinary signature" is true of the numbers in the command and is not a statement that the counterexample is small.

### 3. Five of the 37 escapes are correct answers to the exercise as posed, and one is on an altered model

The Classroom exercise inv15 reads: "Assuming a universe of 3 persons, the tutoring chain of every person eventually reaches a Teacher." Its check is `for 0 but 3 Person`, and the Classroom FOL file opens with "Solve the following exercises using only Alloy's first-order" logic, which rules out closure. A student who writes three steps out has answered the question asked. The README mentions the assumption in passing and then counts the five as escapes, and counts them again among the 13 answers that "write out a closure by hand to exactly the depth the scope allows", described as a mechanism that "belongs to the person". The DEBRIEF's closing line, "a scope is public. An answer can be written to it", leans on these. For Classroom the answer was written to the specification.

The authoring agent's own uncommitted `runs/a4f-altered.txt` shows that the single Courses v1 inv5 escape is a row in which the student changed the model's declarations.

That leaves 31 escapes in 7 exercises, and 8 hand-unrolled closures (7 in LTS, 1 in Production line). The LTS exercise states no bound, so those 7 stand.

All counts here are of distinct predicate *texts*. The 37 are variants of roughly a dozen mistakes: 10 of them are one exercise (Courses v1 inv12), 8 another (Production line v2 inv5), 7 a third (LTS inv4).

### 4. The edge-of-scope warning is right 8 times in 108, and the comparison group is padded

README finding 2: "A counterexample that only appears at the edge of the scope was, in this data, the sign that the scope was one too small." DEBRIEF: "your scope is probably one short". `runs/a4f-authored.txt` gives 108 exercises with that property, of which 8 have an escape. So in 100 of 108 the sign was present and no escape was found through scope 6. "Probably" is contradicted by the table it cites; the rate is 7%.

The other group, "109 exercises where every caught error fit with a scope to spare, none has", is not 109 exercises:

- 20 are temporal exercises, where the binding axis is steps.
- 8 are not exercises. `a4f_authored.py` keys on (challenge, label, authored scope), and 15 rows of Social network v2 carry `for 5` on checks whose scope is 3 or 4 for every other row. They form eight extra "exercises" with slack 5.

That leaves 81. And the association is mostly the authored scope itself: of the 54 exercises checked at `for 2`, 53 are at the edge, so the sign cannot discriminate there. Within the default scope 3 it is 4 of 45 against 0 of 50, which has a one-sided hypergeometric probability of about 0.047. With finding 3's corrections the 8 becomes 7.

DEBRIEF §9's "one cheap warning would have flagged every exercise that leaked" is true, and the warning would also fire on half of all exercises.

### 5. The floor is not a floor, and "excess" is not owned by the error

README finding 3 defines the floor as max(`m_true`, `m_false`). DEBRIEF §9 says it "says below what scope a check on it cannot mean anything".

- **16.4% of wrong predicates show a counterexample below it** (7,558 of 46,087; the README's own floor-test file lists them as excess −1 and −2). The true lower bound is the minimum of the two, which is 0 or 1 in all 226 exercises, so as a bound it says nothing.
- **As a predictor it is weak against a constant.** 79.9% of rows need no more than their floor. 92.2% need no more than 2, with no model knowledge. The floor does track: mean needed scope is 1.31, 1.63 and 2.47 for floors 1, 2 and 3. But it matches the needed scope exactly in 63.5% of rows, against 55.0% for the constant 1. `notes/03` says the floor is "the larger part of what an error needs"; the data do not carry that.
- **Half of the +2 excess is one exercise where the emptiest answer needs scope 3.** Social network inv7 has reference `u.suggested = u.follows.follows - u.follows - u`, floor 1. A student's `all u : User | no u.suggested` needs three users, because the right-hand side is empty until there are three. That is excess +2 for an answer with no shape of its own. The two versions of this exercise hold 914 of the 1,778 rows at +2. The two floor numbers ask only whether the reference can be true or false at all; they miss the scope at which its parts first come apart, and that scope is then booked to the error.
- **The specimen tells a different decomposition from the one measured.** DEBRIEF §3 says of `a2`: the error's shape is three atoms, and "the other atom and the signal belong to the model". The measured floor for that exercise is 2 (the specimen's own `refCanFail2` is satisfiable), and the excess is +2. Three plus one and two plus two are different accounts, and the text moves from the first to "I measured that second part" as if they were the same.

The claim that every above-floor case is "one of" three mechanisms is recorded for six instances in `notes/02`, written when 20,117 of 46,087 rows existed. I sampled 20 rows at +2 or more across ten exercises. Most fit loosely. The third category ("two roles that fall on the same atom until there are three atoms") is wide enough to hold any error that needs three atoms, so I do not think the catalogue can fail.

### 6. Two of the 16 late-caught mutants are caught at the authored scope by the file's own checks

The mutant table takes, per mutant, the smallest shift over the checks that happened to be sampled. 984 of 1,900 compiling mutants had only some of their checks run, and 7 of the 16 late ones are among them. I ran the 21 missing requests.

- `p306-hotel.als`, mutant 004: the file has three `NoIntruder` commands. The sample ran the smallest. The second, `for 4 but 7 Time, 1 Room, 2 Guest`, catches the mutant as written.
- `ringElection2.als`, mutant 020: `AtLeastOneElected` catches it at the authored scope. The scoring drops that check entirely because it fails unmutated when raised, which discards its valid result at shift 0.

The other five stay late. So 14 of 456, about 3.1%, and they come from four model families: landing gear (3), e-health in three copies (8, with one edit appearing three times), FM2CF (2), ring election (1). Restricting to the 916 mutants whose checks were all run gives 9 of 246, 3.7%, so the rate itself is stable. The README's statement that the run "is a random sample" is true of requests; a minimum over a random subset of a mutant's checks is biased late, and 696 of the 1,255 "not caught" mutants are also only partly run.

"Some forty times the rate among the student errors" compares 16 of 456 against 37 of 46,087. After findings 3 and 6 it is 14 against 31, and the two denominators are built differently (a window of −3 to +2 against a sweep of 0 to 6). I would drop the multiple.

### 7. The overflow case can be narrowed, and the equivalence is not what triggers it

The DEBRIEF says of `forbid-overflow-spurious.als`: "I did not find out why." This probe, at 3 nodes with `-n`, narrows it:

```alloy
sig Node { adj : set Node }
pred s { #(adj - ~adj) = #adj }
pred o { no adj & ~adj }
check s_imp_o3 { s implies o } for 3      // -n: SAT     default: UNSAT
check o_imp_s3 { o implies s } for 3      // -n: UNSAT   default: UNSAT
run   s_and_noto { s and not o } for 3    // -n: UNSAT   default: UNSAT
run   both_false_8 { not s and not o and #adj = 8 } for 3   // -n: UNSAT   default: SAT
```

With overflow forbidden, `check { s implies o }` reports a counterexample and `run { s and not o }`, which asks for the same instances, reports none. So the false alarm needs no `iff`: it appears when the overflowing comparison sits under the negation a `check` applies, and is treated as true there. That is the reverse of what the option is for. I did not read Kodkod's source, so the mechanism is still an inference; the four results are what I ran. For a lowering this is sharper than "neither setting is safe": under `-n`, a check and the run of its negation can disagree.

### 8. Population A's ceiling is partly built in, and the debrief's headline does not say so

`notes/00` and the README's method paragraph state the selection effect plainly. The DEBRIEF's first bullet does not: "92% show at scope 2, 99.7% at scope 3, all at scope 4." 46,050 of the 46,087 were caught by the platform at authored scopes of 2 to 5, so none of them could need more than that. The evidence about larger scopes is the accepted pile: 31 to 37 found through scope 6 among 13,852, and none in a 31% sample through 8. That is the result, and it is a good one. The cumulative row reads as if scope 4 were measured to be enough.

Two smaller points on the same table. "Scope 0 is the empty universe" is not true of every model: Social network has an `abstract one sig`, which has its atom at any scope. And these are trial-and-error submissions against an oracle, so a 58% share at scope 1 says a good deal about how wrong a first attempt is.

## Small discrepancies

- `notes/03` gives 45,490 wrong predicates, "78% of errors outright and all but 3%", "65,000 formula pairs" and "fifteen accepted LTS and Classroom answers". The README has 46,087, 79.9% and 96.1%, 63,014, and twelve. The note was not updated.
- README finding 1: the 62 time-limited rows "counted as showing none" include one the platform recorded as wrong (Courses v1 inv14, `f640db839006`, sweep stopped at scope 1). It is a wrong predicate with an unknown minimum, and it is missing from the 46,087.
- README finding 2: Production line inv5 changed from `for 2` to `for 3` between the second and third versions, not "the first version and after".
- README "State of the runs": 69 `run` commands never run. `b-report.txt` shows 54 with no result.
- README finding 6 classifies one of the two firewire verdict changes (`NoOverflow`). `AtMostOneElected` changes at the same shift and is not mentioned.
- Finding 6's "raise every atom scope" does not raise signatures left at the default when a command names per-signature scopes without an overall number (`Drv2` raise mode leaves `overall` at −1).
- Three rows with integers stopped short of scope 6 without the `incomplete` flag (maximum scope 2 or 3).
- 820 rows are answers in which the student changed declarations. The authoring agent has this in hand; the distribution barely moves.

## What I would change in the two documents

1. State population B's failing checks as demonstrations for the most part, and report the time result as four families with the hotel named.
2. Remove the Classroom five and the altered row from the escapes, and take Classroom out of "fitted to the scope".
3. Replace "probably one short" with the rate, and rebuild the comparison group from exercises.
4. Rename the floor or redefine it. As max it is a typical value, and DEBRIEF §9's sentence about it is false on the data.
5. Give the mutant rate as 14 of 456 from four families, and drop "forty times".
6. Put the built-in ceiling in the DEBRIEF's first bullet.

## Files

Nothing in the spike was changed except this file. My request and output files are in `/private/tmp/claude-505/s/529599637202/scratchpad/` (`dlow.tsv`, `dlow.jsonl`, `dlate.tsv`, `dlate.jsonl`, `sp/ov.als`), which a reboot will clear. Both runs used the spike's own `scripts/pool.py` with request lines of the form `raise <file> <command index> -3 -1 a` and `raise <mutant> <command index> -3 2 ap`.
