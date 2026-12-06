# De novo audit of note 33 and the four small-scope spikes

*2026-12-06. Cold audit starting at `msc/notes/33-2026-12-06-small-scope-four-spikes.md`, covering the note itself, all four spikes under `msc/scratch/`, the Section 3 witness counter (`witness-count/`), the two primary PDFs in `spike-small-scope-2026-12-04/lit/pdf/`, and the referenced targets in `~/src/arch/asf` and `~/src/arch/firmatum/udon`. Every finding below was re-derived from the written code, specs, raw tables, and proofs, and where noted was tested directly in Alloy 6.2.0 (`/opt/homebrew/bin/alloy`) or against the raw 63,014-row dataset. The prior `de-novo-feedback-*.md` reports were deliberately left unread so this pass stayed unprimed; the authors' own post-review correction logs were read only after the independent pass over Spikes 1–4 and Section 3.*

*Evidence tags used below: **run** (executed directly in Alloy 6.2.0 or Java/Python against the repository's own files and raw data), **re-derived** (checked by hand from the written proof, AST, or Alloy text), **read** (verified directly in primary source text, including the PDFs and ASF/udon files), and **judgment** (synthesis or methodological assessment).*

---

## Executive summary

**What held up strongly.** The mathematical core of the work is sound. Spike 1's downward-preservation rules (`02-what-forces-size.md` §1) hold for the operators listed. Spike 2's pruning construction, items 1–7, and node-count bounds (`5k - 1`, `4k - 1`, `2k`) re-derive cleanly, and `tree.model.kdl` matches udon's spike verbatim. Spike 3's main empirical conclusion—student static errors cluster at small scopes, explicit time is where expert models need larger scopes, and Alloy's default integers break under both overflow settings—stands. Spike 4's ten core one-step proofs re-derive cleanly, its substantive finding in ASF ("nominal agent" is strictly wider than "zero coupling") is confirmed in the primary segments, both ASF commits (`e7e4b450`, `761fcb54`) are strictly append-only Working Notes, and `vsect check` in ASF is clean. Note 33 itself is unusually well-calibrated about epistemic standing and correctly predicted that unread post-review corrections and Section 3's unread counter were the highest-risk surfaces.

**Six findings that change numbers, proofs, recommendations, or open puzzles:**

1. **Section 3's three "unexplained" unflagged shortfalls are `run` commands, not `check`s, due to a filter bug in Spike 3; `verifypre` double-counting inflated Section 3's headline waste; and per-signature `hivec` fails silently on 32.8% of unflagged checks including a real AST-walker soundness bug (run).**
   - Spike 3's `scripts/a4f_sweepreq.py` matched command labels against root check names without checking `cmd.check == True`, letting **22 student `run` commands** into `a4f-rows.csv.gz`. `WCount.java` itself printed `"run"` in column 7, which `analyze.py` ignored. All 3 unflagged shortfalls (and all 9 `need=0, hi=0` rows) are those `run` commands. Removing them leaves **0 / 3,246** uniform-`hi` shortfalls on unflagged checks.
   - Alloy4Fun's `verifypre`/`verify` wrapper writes `(some ThisShouldBeRejected iff (s and not o)) and p implies (s iff o)`. `WCount.java` counted witnesses of both conjuncts and added them, changing `hi` on **19,158 / 45,965 (41.7%)** of static checks. Stripping only the dummy `ThisShouldBeRejected`/`RejectedByOracle` conjunct drops mean wasted scope from **3.78 → 2.73** overall (exactness 5.1% → 7.2%) and from **1.21 → 0.93** on unflagged checks (exactness 37.1% → 48.8%, matching constant 2's waste at 100% coverage and beating constant 3's 1.93 by more than 2×). Note 33 line 124 ("no better than a constant 3, and more than twice as wasteful") is substantially an artifact of counting Alloy4Fun's UI boilerplate twice.
   - Running the omitted per-signature check (`hivec` vs Spike 3's `vec`) shows `WCount`'s actual per-signature vector falls short on **20,004 / 44,454 (45.0%)** of all checks with `vec`, and on **936 / 2,850 (32.84%)** of unflagged checks. 935 of the 936 come from Alloy's `Command.formula` omitting declaration-level constraints (`util/ordering[Grade]`, `one sig`, `field: one/some ...`, `var sig`), which `WCount` never inspected. The 936th (`Classroom FOL inv9OK`, `YH3ANm7Y5Qe5dSYem/a56188c043b2.als` cmd 8) is a **pure AST-walker soundness bug**: `T(ExprQt)` omits `case LONE:`, hitting `default: return zero()`, yielding unflagged `Person=2, Group=0, Class=1` where the real counterexample needs `Class=2` (confirmed in Alloy 6.2.0: `UNSAT` at `hivec`, `SAT` at `Class=2`).
2. **Spike 3's unsolved `-n` (`forbid-overflow`) mystery is proved: it is a polarity-tracking bug in Milicevic & Jackson 2012 / Kodkod on `implies` (and `iff`), not a check-vs-run contradiction (run, read).**
   - Spike 3 reported that under `-n` on `forbid-overflow-spurious.als`, `check { s implies o }` is `SAT` while `run { s and not o }` is `UNSAT`, and left the cause open. Running all four Boolean equivalents in Alloy 6.2.0 under `-n` shows `check { s implies o }` and `run { not (s implies o) }` **agree** (both `SAT`), while `check { (not s) or o }` and `run { s and not o }` **agree** (both `UNSAT`). Reading Milicevic & Jackson 2012 (ABZ 2012, Fig. 5–6) confirms the mechanism: the overflow translator fails to flip polarity `bpol` on the antecedent of `implies`, so `ensureDef` turns an overflowing antecedent under `not (s implies o)` into `TRUE` instead of `FALSE`.
3. **Spike 4 has three findings in its unread post-review work and synthesis (run, re-derived, read):**
   - The new post-review example `CorrelatedRowsBreakTheTabularSentence` (`scope.model.kdl:182`, added in `notes/09`) has a **degenerate saved instance** (`Loop$0.poss = {Law$0->Omega$1, Law$1->Omega$0}`—not a product, so `Run$1.K@Tick$0` is already singleton before any transition occurs, exhibiting the exact same shortcut `notes/09` fixed in three other examples). The mathematical counterexample in prose and ASF commit `761fcb54` still holds.
   - `ChronicaAlternates_step` (`aat_loop.step.als:128–133`) has a **syntactic witness-count shortfall** (`3 Chron, 3 Act` run vs 4 of each needed by pure deletion, miscounted in `notes/08:18`). The theorem holds only by silently invoking `ChronicaExtends` (`r.nxt.ch.prev = r.ch`, `r.nxt.ch.did = r.ac`), which `notes/30` never cites.
   - Note 33's claim *"Only chapter 1 is sayable this way. From chapter 2 on the claims are real analysis and probability"* (lines 57, 93) is **ungrounded and overstated**. Neither Spike 2 nor Spike 4 read Parts II–III of `~/src/arch/asf/01-aat-core/OUTLINE.md`, which contain substantial purely graph- and relation-structural segments squarely in Alloy's domain (`#deriv-graph-structure`, `#der-directed-separation`, `#hyp-directed-separation-under-composition`, `#der-class-coercion-via-wrapping`, `#der-orient-cascade`, `#der-observability-dominance`).
4. **Spike 2's pruning lemma corollary has two concrete bugs outside its core node-count proof (re-derived):**
   - The claim that pruning never raises maximum sequence length *"so the result holds at each sequence scope separately"* (`10-the-pruning-lemma.md:72`, `tools/scope_report.rb:88`) is **false for light pruning (`2k`)**: three `Element`s each sitting as the sole child of three distinct `Attribute`s on `Root` have max sequence length `1` in $M$ and `3` ($= k$) in $M'$.
   - The Corollary's Alloy command `for N but (N + 1) Kind` and the remark *"`Name` has no such problem"* (`10-the-pruning-lemma.md:70–72`) **fail when a claim names `Name` atoms or unattached `Kind` atoms directly**, as the Corollary explicitly invites ("and possibly some names and kinds").
5. **Spike 1's per-signature bound fails under Alloy subsignatures (`extends`), and Alloy 6's temporal lasso requirement creates a silent soundness trap for note 33's one-step lowering recommendation (run, re-derived):**
   - `02-what-forces-size.md:15` ("each signature needs at most as many atoms as there are witnesses of that signature") fails when translated literally to per-subsignature scopes: `check noSub1 for 1 Super, 0 Sub1, 0 Sub2` and `for 0 Super, 1 Sub1, 0 Sub2` both return `UNSAT` on a valid counterexample (verified in Alloy 6.2.0).
   - For any deterministic system with a forced cycle of length $\ge 3$ (e.g. `A -> B -> C -> A` with `fact { always step }`), lowering a one-step preservation check as `check { (cur != B) implies (cur' != B) } for 2 steps` returns **`UNSAT` (false pass)** in Alloy 6.2.0 because Alloy 6 temporal traces must close into a lasso within 2 steps, whereas `for 3 steps` returns `SAT`. Note 33's recommendation to *"Lower 'always' claims in one-step form as well as whole-run form"* (line 88) must use a static two-state encoding (as Spike 4 did) or drop `always` / permit stuttering—never `for 2 steps` with `always trans`.
6. **Several small synthesis slips in note 33 itself** (line 54 conflating `loop`'s 5/7 claims into "Five of seven every-step claims" when there are 12 `step`/`always` claims across both models; line 43 dropping the scope-6 sweep ceiling caveat; line 47 smoothing over `OLAPUsagePrefs.als`'s reified powerset; line 56 describing ASF's pushed commits as unpushed; line 57 omitting Spike 4's open edge on draw-counting).

---

## 1. Section 3 (`WCount.java`, `30-witness-count-against-measured-scopes.md`) and Spike 3's `a4f_sweepreq.py`

Section 3 of note 33 rests on `msc/scratch/spike-sufficient-scope-2026-12-05/30-witness-count-against-measured-scopes.md` and `witness-count/{WCount.java, analyze.py, report.txt}`, none of which had received an independent read. I re-ran `WCount` (plus an instrumented version recording `c.check`, raw AST hazards, `verifypre`-stripped counts, and full per-signature vectors) across all 63,014 rows of `a4f-rows.csv.gz` and joined every row against Spike 3's `minN`, `min_k`, and `vec` columns. The base counts reproduced `witness-count/report.txt` to the exact row (`45,987` rows used, `3,258` unflagged, `93` shortfalls, `3` unflagged shortfalls, `9` rows with `need=0, hi=0`, Spearman `0.244`).

### 1.1 All three "unexplained" unflagged shortfalls—and 19 other rows—are student `run` commands (run)

In Spike 3's `scripts/a4f_sweepreq.py` (lines 15 and 32–35), commands are selected by matching the command's name against the set of hidden check labels (`k[0] in root_checks`, `r['cmd_n'] == k[0]`), without checking `r['cmd_c'] == True` (`check` vs `run`). Whenever a student added their own `run` command bearing the same name as a hidden oracle check (`run inv3 {}`, `run inv4 {}`, `run inv6{}`, `run undirected`, `run inv1`..`inv8`), Spike 3 treated that `run` command as a failing check.

Across the 63,014 rows of `a4f-rows.csv.gz`, **22 rows** are `run` commands (all 22 are in the `45,987` static set; **12 are unflagged**):

- **All 3 of Section 3's unexplained unflagged shortfalls** (`30-witness-count-against-measured-scopes.md` lines 10, 47, 52; note 33 line 125):
  - `Production line v4 inv3` (`dyj49tEp7j6aWAQQX/c4e4bd160017.als`, `cmd=0`): `run inv3 {}`, `c.formula = AND[]` (`hi = 0`), `need = 1` (`Workstation=1` from `one sig begin, end in Workstation {}`).
  - `Production line v4 inv4` (`dyj49tEp7j6aWAQQX/5bf826cb4a59.als`, `cmd=0`): `run inv4 {}`, `hi = 0`, `need = 1` (`Workstation=1`).
  - `Courses v3 inv6` (`iP5JL36afv5KbDKP6/11230df10e35.als`, `cmd=0`): `run inv6{}`, `hi = 0`, `need = 1` (`Grade=1` from `open util/ordering[Grade]`).
- **All 9 of the `need=0, hi=0` rows** in `witness-count/report.txt`: 3 `Graphs undirected` runs (`gAeD3MTGCCv8YNTaK/{362a60aaa286, a08e40b3e3eb, f6c1494d776a}.als`, `cmd=0`) and 6 `Social network v2` runs (`x3JXgWhJ3uti5Dzxz/{0b582f4403e0, 0e3ac3f9c6ff, fb158f3aa36c}.als`).
- **10 flagged `run` rows** (`Courses v3 inv5`: 1; `Social network v2`: 9).

Remarkably, `WCount.java` line 207 already wrote `(c.check ? "check" : "run")` into column 7 of its own `out-*.tsv` files, and `witness-count/analyze.py` line 10 simply did not parse column 7. Spike 3's 100% `orig == rec` reproduction check did not catch these 22 rows because the student had executed their own `run` command on Alloy4Fun (`sat=1`), so re-running it reproduced `sat=1`.

Once the 22 `run` rows are excluded, uniform `hi` falls short **0 / 3,246 times (100.00% coverage)** on unflagged `check` rows—though §1.3 shows this apparent perfection is masked by uniform scoping.

### 1.2 Alloy4Fun's `verifypre`/`verify` wrapper double-counted witnesses on 41.7% of checks, inflating Section 3's "waste" headline (run)

Many Alloy4Fun exercises wrap their hidden oracle check in a UI-classification idiom:

```alloy
let verifypre[p, s, o] {
  (some ThisShouldBeRejected iff (s and not o)) and (p implies (s iff o))
}
```

(or `RejectedByOracle` in `Trash LTL`). In `WCount.T(c.formula)`, Alloy negates this conjunction into `F(...)` / `T(...)` where the dummy `some ThisShouldBeRejected iff (s and not o)` conjunct evaluates `s` and `o` in both polarities and `.add()`s their witness counts straight on top of `(s iff o)`.

Re-running `WCount` over all 45,965 static `check` rows with **only** the dummy `ThisShouldBeRejected`/`RejectedByOracle` `iff` conjunct skipped (`WCountAudit.java`):

- `hi` changed on **19,158 / 45,965 checks (41.7%)** and on **605 / 3,246 unflagged checks (18.6%)**. Flags changed on **0** rows.
- Three previously masked flagged shortfalls appeared (`Production line v4 inv5`, `inv6`; `Courses v3 inv5`, all flagged `FE MULT`), returning the flagged shortfall count to 93.

| Subset & bound (re-computed on `analyze.py`'s exact filter) | Rows | Covers need | Exactly right | Mean scope wasted (where covers) | Short |
|---|---:|---:|---:|---:|---:|
| **All `analyze.py` static rows (`used`, includes 22 `run`s)** | | | | | |
| constant 2 | 45,987 | 92.29% | 33.92% | 0.67 | 3,547 |
| constant 3 | 45,987 | 99.71% | 7.42% | 1.54 | 135 |
| `WCount` original `hi` (as published in Section 3) | 45,987 | 99.80% | 5.09% | 3.78 | 93 |
| **Static `check` rows only (22 `run`s removed)** | | | | | |
| `WCount` original `hi` | 45,965 | 99.80% | 5.07% | 3.78 | 90 |
| `WCount` `verifypre`-stripped `hi` | 45,965 | 99.80% | 7.21% | **2.73** | 93 |
| **Unflagged `check` rows only (12 unflagged `run`s removed)** | | | | | |
| constant 2 | 3,246 | 99.72% | 18.33% | 0.93 | 9 |
| constant 3 | 3,246 | 100.00% | 0.28% | 1.93 | 0 |
| `WCount` original `hi` | 3,246 | 100.00% | 37.09% | 1.21 | 0 |
| `WCount` `verifypre`-stripped `hi` | 3,246 | **100.00%** | **48.77%** | **0.93** | **0** |

Rank correlation (Spearman) on static checks rises modestly from `0.244` to `0.276` (`0.025` → `0.055` on unflagged checks), so Section 3's qualitative point that a sufficient bound does not predict the minimal counterexample size stands. However, note 33 line 124 (*"As a bound: no better than a constant 3, and more than twice as wasteful"*) overstates the waste by a full scope unit across all checks (`2.73` vs `3.78`), and on the unflagged class where the theorem actually applies, stripped `hi` gets **100.0% coverage at 0.93 mean waste**—matching constant 2's waste while beating constant 2's coverage (99.7%) and cutting constant 3's waste (1.93) in half.

### 1.3 Per-signature comparison (`hivec` vs `vec`) reveals 32.8% silent shortfalls on unflagged checks and a real AST soundness bug (run)

Section 3 explicitly noted that per-signature comparison against Spike 3's `vec` column was not done (`30-witness-count-against-measured-scopes.md:59`, note 33 line 135). Running it across all static `check` rows that have a non-empty `vec`:

- **All static `check` rows with `vec` (`44,454` rows):** `WCount`'s per-signature `hivec` falls short of `vec` on **20,004 rows (45.0%)** (`20,053`, 45.1% after stripping `verifypre`). Top missed signatures: `Grade` (9,133), `Day` (5,255), `Worker` (5,028), `Person` (198), `Workstation` (135), `Id` (132).
- **Unflagged static `check` rows with `vec` (`2,850` rows):** `hivec` falls short on **936 rows (32.84%)** (identical before and after `verifypre` stripping):
  - `Courses v1/v2/v3` (`inv1`, `inv2`): **817 rows** where `Grade` needs `1` (`open util/ordering[Grade]`) and `hivec` says `0`.
  - `Production line v2/v3/v4` (`inv1`): **118 rows** where `Workstation` needs `1` (`one sig begin, end in Workstation {}`) and `hivec` says `0`.
  - `Courses v3 inv1` (`iP5JL36afv5KbDKP6/6d6e9c070d7e.als` cmd 0): **1 row** (also missing `Grade`) where student-imported `natural/Natural` needs `1` and `hivec` says `0`.
  - **`Classroom FOL inv9OK`** (`YH3ANm7Y5Qe5dSYem/a56188c043b2.als`, cmd 8): **1 pure AST-walker soundness bug.** The student wrote `pred inv9 { all c: Class | lone t: Teacher | t.Teaches = c }` against oracle `pred inv9o { all c: Class | lone Teacher & Teaches.c }`. A counterexample needs `Person=2, Class=2` (one teacher teaches `{C0, C1}`, another teaches `{C0}`). `WCount` produced **no flags** and `hivec = {Person=2, Group=0, Class=1}`. Uniform `for 2` masked `Class=1` only by accident because `Person=2` raised the overall scope. Running the check directly in Alloy 6.2.0 confirms:
    - `check { inv9 iff inv9o } for 2 Person, 0 Group, 1 Class` → **`UNSAT`** (false pass at `WCount`'s unflagged bound);
    - `check { inv9 iff inv9o } for 2 Person, 0 Group, 2 Class` → **`SAT`** (real counterexample).

**Two separate causes produced these 936 failures:**

1. **Declaration blind spot in `Command.formula` (935 rows).** Inspecting `CompModule.getAllCommands().get(i).formula` directly in Alloy 6.2.0 (`t_cformula.als`, `Courses`, `Production line`, `Social network`, `Train Station`) confirms that `c.formula` conjoins explicit `fact { ... }` blocks, but does **not** include `one`/`some` signature multiplicities, `field: one/some ...` declarations, or `open util/ordering[S]` axioms. `30-witness-count-against-measured-scopes.md` line 22 noted that `one` fields were invisible, yet `WCount` also missed `one sig`s (worse: line 56 marks `one sig` as `varish`—"already counted"—without ever adding `1` for it to the signature's base count), `util/ordering[Grade]`, `var sig`s, and student-added `some` fields.
2. **Missing `case LONE:` in `WCount.T(ExprQt)` (the `Classroom FOL inv9OK` failure).** In `WCount.java` lines 130–135, `T(ExprQt)` switches on `ALL`, `NO`, `SOME`, `ONE`—and omits `LONE`, falling into `default: return zero()`! (By contrast, `F(ExprQt)` line 183 handles `LONE`.) Under `T(lone t: Teacher | t.Teaches = c)`, expanding `lone` yields `all disj t1, t2 | t1.Teaches != c or t2.Teaches != c`, where `t1.Teaches != c` introduces an existential `Class` witness under `all c, t1, t2`—genuine `FE`!

### 1.4 Additional AST-walker bugs and leaks inside the 3,246 unflagged checks (run, re-derived)

Scanning the exact 3,246 unflagged `check` rows with an AST hazard detector (`AuditWCount.java`) turned up a cluster of additional bugs in `WCount.java` and `analyze.py`:

| Defect in `WCount.java` / `analyze.py` | Lines | Unflagged `check` rows affected (of 3,246) | Consequence |
|---|---|---:|---|
| `analyze.py` filters only `"TEMP" in fl`, not `var sig` / `min_k` | `analyze.py:15` | **21** (`Trash LTL prop1Ok/2Ok`; 36 of 45,987 total incl. 14 `Train Station v1`) | Temporal-model rows without LTL operators in the check leak into the "static" set. |
| `one`/`some` sig declarations never counted (`varish` assumes counted) | `WCount.java:56, 204` | **186** (`Production line`, etc.) | Unsound per-signature count (`Workstation=0`). |
| `open util/ordering[S]` never read | `WCount.java:204` | **841** (`Courses v1/v2/v3` `Grade`; 1 `natural/Natural`) | Unsound per-signature count (`Grade=0`). |
| Student-added `one`/`some` fields in sig declarations invisible | `WCount.java:204` | **4** (e.g. `QxGnrFQnXPGh2Lh8C/1d013e20e75c.als`: `entries: some Entry, exits: some Exit`) | Missed `FE` on declaration-level `some` fields. |
| `T(ExprQt)` omits `LONE` (hits `default: zero()`) and `ONE` omits `lone` half | `WCount.java:131–135` | **37** (`QT_LONE`) | Directly caused the `Classroom FOL inv9OK` false `UNSAT` above. |
| `ExprCall` walks `fun.getBody()` ignoring actual arguments `c.args` | `WCount.java:87, 138, 187` | **23** | Hides joins/closures/atoms passed via arguments. |
| `hid(MINUS)` and `Fin(a, b)` ignore `b` / `b.right` | `WCount.java:83, 142` | **21** | Misses hidden atoms / `FE` in `A - B.r`. |
| `T(NO)`, `T(LONE)`, `F(SOME)` return `zero()` without inspecting `u.sub` | `WCount.java:107, 152` | **15** | Misses `FE` on non-local sets inside `no (...)`, e.g. `no (A - B.r)` is `all a: A | some b: B | b->a in r`. |
| `ExprLet` ignores bound expression `l.expr` | `WCount.java:86, 137, 186` | **14** (e.g. `PQAJE67kz8w5NWJuM/da83f10da81e.als`: `let x = File.link & Trash | x.link in Trash`) | Treats let-bound expression as `varish`, hiding 2 of 3 `File` witnesses. |
| `T(EQUALS)` calls `fe(hid(b.left))` even when `b.right` is `none` | `WCount.java:121` | **59** (`EQ_NONE` in unflagged; also over-flags `FE` in flagged rows) | False-positive `FE` on `x.r.s = none` (which is downward!). |

**What survives of the "7%" takeaway (judgment).** The exact figures ("3,258 / 7% in the class", "3 unexplained", "3.78 mean waste") do not survive as stated. Removing the 12 `run`s, 21 `Trash LTL` rows, and the AST-buggy rows trims the clean unflagged set slightly, while fixing false-positive `EQ_NONE` moves a small number back in, and properly handling `one sig` / `util/ordering` keeps `Courses` and `Production line` in the class with correct per-signature base counts (`+1` for `Grade`, `+1` for `Workstation`). So the qualitative conclusion—only a small single-digit fraction (roughly ~5–7%) of freehand student Alloy4Fun checks land in $\exists^*\forall^*$, largely because the exercises' assumed invariants carry $\forall\exists$—remains intact.

---

## 2. Spike 3 (`spike-scope-in-real-models-2026-12-05/`)

### 2.1 Root cause of the `-n` (`forbid-overflow`) false counterexample proved (run, read)

Spike 3 (`README.md:88`, `DEBRIEF.md:148`, `notes/03-against-spike-1.md:28`) left an intriguing anomaly unresolved: on `specimens/forbid-overflow-spurious.als` at scope 3 under `-n` (`forbid-overflow`), `check { s implies o }` returned `SAT` while `run { s and not o }` returned `UNSAT`, and the spike summarized this as *"Under that option a check and the run of its own negation disagree. Neither of us read Kodkod's source for the cause."*

I read the primary paper in Spike 1's archive (`lit/pdf/2012-milicevic-jackson--preventing-arithmetic-overflows-in-alloy-abz12.pdf`, Figs. 5–6) and tested all four logically equivalent commands on `forbid-overflow-spurious.als` in Alloy 6.2.0 (`alloy exec -n`):

| Command at scope `for 3` under `-n` | Alloy 6.2.0 verdict |
|---|---|
| `check { s implies o } for 3` | **`SAT`** (spurious counterexample with `#adj = 8`, overflows 4-bit `Int`) |
| `run { not (s implies o) } for 3` | **`SAT`** (same spurious counterexample!) |
| `check { (not s) or o } for 3` | **`UNSAT`** |
| `run { s and not o } for 3` | **`UNSAT`** |

**Conclusion:** A `check` does **not** disagree with a `run` of its literal negation (`check { s implies o }` and `run { not (s implies o) }` both return `SAT`). The bug is in **Milicevic & Jackson 2012 Fig. 5 (and Kodkod's implementation of `-n`)**: the polarity-tracking translation for `implies` (and `iff`) fails to flip the boolean polarity `bpol` on the antecedent of `implies`. Under `not (s implies o)`, `not` flips `bpol` from `true` to `false`, `implies` passes `bpol = false` unchanged to `s` instead of flipping it back to `true`, and `ensureDef` (Fig. 6) then rewrites the overflowing `s` (`#adj = 8`) to `TRUE` instead of `FALSE`, making `not (TRUE implies FALSE)` satisfiable. Writing `(not s) or o` flips `bpol` twice (`true → false → true`) and restores the right answer.

Note 33 line 46 (*"forbidding overflow can create a false counterexample"*) is therefore true as observed in Alloy 6.2.0, and its exact mechanism is now known: an upstream polarity bug on `implies`/`iff` under `-n`, not a check/run mismatch.

### 2.2 Pipeline bug and minor discrepancies in Spike 3 (run, read)

- **`scripts/a4f_sweepreq.py` missing `check` filter (lines 15, 32–35).** As documented in §1.1, 22 student `run` commands entered `a4f-rows.csv.gz` (out of 46,087 static counterexample rows = 0.05%). On Spike 3's own rounded percentages (`3.3% / 58.3% / 92.2% / 99.7%`), removing those 22 rows changes nothing past the second decimal place; the impact was entirely downstream in Section 3.
- **Stale docstring in `scripts/a4f_report.py` lines 6–7.** The comment states that `minN` uses *"overflow forbidden and bitwidth scaled"*, whereas `Drv2.java` (`sweepwide`), `a4f_collect.py`, and `README.md` line 23 actually compute `minN` (`u`) with wrap-around allowed and `bwWide` wide enough to count $n^3$ tuples.
- **Name-based time heuristic in `scripts/b_shrink_table.py` (lines 8, 43, 62, 77).** Two edge cases illustrate why Spike 3 was right to call the `4 of 10` family count thin:
  - `mesh subdivision` (`fullsub.als`) shrinks `12 State → 0 State` (its failing check does not need `State` at all), yet `0` is non-null so `mesh subdivision` is counted among the 6 time-bearing families needing `<= 3` instants (`runs/b-failing-checks.md:120, 130`).
  - `logic/philosophers.als` (`open util/ordering[Table]`) uses `Table` as its explicit time/state signature (`15 → 2`) and is omitted from the 10 time families because `Table` does not match `TIME` (`Time|State|Event|Tick|Step|\w*State|\w*Time`). (Checking `philosophers.als` directly confirmed its `Liveliness` assertion is deadlock-freedom, `no table : Table | no p : P | p.step[table, none]`, not a liveness eventuality—so `b_shrink_table.py` was right not to flag it `L`.)

---

## 3. Spike 4 (`spike-aat-ch1-model-2026-12-05/`) and ASF

### 3.1 `CorrelatedRowsBreakTheTabularSentence` has a degenerate saved instance (run, read)

In `notes/09-corrections-after-the-second-read.md` (§1–2), the Spike 4 author fixed three examples whose Alloy instances had taken unintended shortcuts (`ASilentChannelWithUncertainty`, `InWhileOwnConductShowsNothing`, `UnreachableUncertaintyExists`) and added a fourth example, `CorrelatedRowsBreakTheTabularSentence` (`chikara/scope.model.kdl:181–183`), to witness the second reader's counterexample against the original ASF Working Note on item (c). The author checked the saved instances of the three remade examples (`notes/09:57–65`) and did not check the saved instance of `CorrelatedRowsBreakTheTabularSentence`.

Reading `runs/out-aat_scope.trace/CorrelatedRowsBreakTheTabularSentence/aat_scope.trace-solution-0.txt` directly shows the exact same degeneracy:

- `this/Loop<:poss = { Loop$0->Law$0->Omega$1, Loop$0->Law$1->Omega$0 }` — **not a product** `laws -> states`. It correlates `Law$0` exclusively with initial state `Omega$1` and `Law$1` exclusively with `Omega$0`.
- `this/Law<:h1 = { Law$0->Omega$0->Obs$2, Law$0->Omega$1->Obs$1, Law$1->Omega$0->Obs$2, Law$1->Omega$1->Obs$1 }`, so `h1` reads the state immediately at `Tick$0`.
- For `skolem r = Run$1` (`law = Law$0`, `om@Tick$0 = Omega$1`, `ob@Tick$0 = Obs$1`), `this/Run<:K` already satisfies `Run$1.K@Tick$0 = { Law$0->Omega$1 }` — **singleton before any transition happens!**
- Thus `Run$1` is already `Out` at `Tick$0` solely because `Loop$0.poss` leaked the law through the initial state, not because taking one transition from `Omega$1` learned the correlated row at `Omega$0`. Even two identical transition tables would satisfy the formula as written (it lacks either a product constraint `r.loop.poss = r.loop.poss.Omega -> r.loop.poss[Law]` or `not lone r.K@first`).

Importantly, the **mathematical counterexample** stated in prose (`notes/45:38`, `notes/09:20`, and ASF commit `761fcb54`) is completely valid; only the Alloy example `CorrelatedRowsBreakTheTabularSentence` failed to pin it.

I also opened and verified the other saved instances under `runs/out-aat_scope.trace/`: `ASilentChannelWithUncertainty`, `UnreachableUncertaintyExists`, `InWhileOwnConductShowsNothing`, `OutOnOneRunInOnAnother`, and `ContrastThroughPerceptionAlone` are all genuine, non-degenerate instances matching their claims. (One tiny prose detail on `InWhileOwnConductShowsNothing`: `notes/09:62` and `notes/60:281` say the run *"takes two of the three actions"*; in `solution-0.txt`, `Run$2` takes `Act$2` at `Tick$0`, `Act$0` at `Tick$1`, and `Act$1` at the final `Tick$2` whose transition is unobserved—so "two of the three actions" is accurate for the two observed steps.)

### 3.2 Syntactic witness-count shortfall in `ChronicaAlternates_step` (re-derived)

In `gen/aat_loop.step.als` lines 128–133:

```alloy
assert ChronicaAlternates_step {
  all r : Run |
    (some r.nxt and whole[r] and whole[r.nxt] and
      (r.ch.saw = r.ob and (some r.ch.prev iff some r.ch.did))) implies
    (r.nxt.ch.saw = r.nxt.ob and (some r.nxt.ch.prev iff some r.nxt.ch.did))
}
ChronicaAlternates_step_c : check ChronicaAlternates_step
  for 2 but 2 Run, 4 Omega, 3 Obs, 3 Act, 5 Noise, 2 Law, 3 Chron, 2 Policy
```

To refute this implication without invoking external lemmas, the negated assertion must simultaneously keep witnesses for:

- `r.ch` and `r.nxt.ch` (the two stepped chronica values),
- `r.ch.prev` (if the hypothesis's `some r.ch.prev iff some r.ch.did` holds on the true branch), AND
- `r.nxt.ch.prev` (if the negated conclusion holds via `some r.nxt.ch.prev and no r.nxt.ch.did`).

That is **4 `Chron`** atoms (and symmetrically **4 `Act`** atoms: `r.ac`, `r.nxt.ac`, `r.ch.did`, `r.nxt.ch.did`)—one more than the `3 Chron, 3 Act` run by `ChronicaAlternates_step_c` (`lower2_alloy.rb` adds `slack = 1` past the two moments' field values). In `notes/08-corrections-after-the-independent-read.md` line 18, the author explicitly addressed the first reader's worry about a field followed once from each of two moments and miscounted this claim: *"none of the eleven claims does that (I looked again: the only claims that follow a field past a stepped one are `ChronicaExtends` and `ChronicaAlternates`, each about one run, each reaching one chronica, one action and one observation past the field values)."* In fact, `ChronicaAlternates_step` follows `prev` and `did` from **both** `r.ch` and `r.nxt.ch`.

Why does `ChronicaAlternates_step` remain a theorem? Only because the step rules themselves force `ChronicaExtends` (`r.nxt.ch.prev = r.ch` and `r.nxt.ch.did = r.ac`), collapsing the 4th `Chron` onto `r.ch` and the 4th `Act` onto `r.ac`. That is a model-specific lemma not cited in `notes/30`; pure submodel deletion from the syntax of `ChronicaAlternates_step` requires `4 Chron, 4 Act`.

I re-derived all 10 other step proofs (`ChronicaExtends`, `NoAnticipation`, `ForkIsPermanent`, `CausalOrder` in `aat_loop.step.als`; `KSound`, `KIsOfTheChronica`, `ReadStateFollowsTheChronica`, `KnownAndReadLeavesOnePair`, `SameStateSameFuture`, `ZeroCouplingIgnoresTheAction` in `aat_scope.step.als`). All 10 are airtight at their run scopes.

### 3.3 Note 33 overstates ASF's unmodelability beyond Chapter 1 (read)

Note 33 states twice:
- Line 57: *"Only chapter 1 is sayable this way. From chapter 2 on the claims are real analysis and probability."*
- Line 93: *"Relational modeling reached chapter 1 and stopped. If a working model with depth is wanted, Alloy is the wrong place for most of ASF: the content from chapter 2 on needs a target that can state real analysis and probability."*

Neither spike checked this claim against ASF's outline. Spike 4 explicitly disclosed (`README.md:54`): *"Chapter 2 onward. I read none of it."* (Spike 2 sampled only Part I Ch. 1–4's segment list and three Formal Expressions.)

Reading `~/src/arch/asf/01-aat-core/OUTLINE.md` directly shows that **Parts II and III** contain substantial purely structural, graph-theoretic, and relational material where Alloy / Chikara is directly applicable—and where non-trivial counterexample search could genuinely do work beyond two-line proofs:

- **Graph & composition structure (Part II–III):** `#deriv-graph-structure` (DAG + Markov + AND/OR tree characterization for exact status propagation), `#scope-and-or` (AND/OR goal-tree structure), `#der-orient-cascade` (dependency-order propagation across the orient cascade), `#def-agent-spectrum` (discrete class taxonomy).
- **Causal separation & class coercion (Part III):** `#der-directed-separation` and `#hyp-directed-separation-under-composition` (causal-path separation and goal-blind routing across Class 1/2/3 composites—classic relational graph-reachability/separation claims), `#der-class-coercion-via-wrapping` (structural wrapping of agent classes), `#der-observability-dominance` (reachability and freezing of unobserved edges), and discrete witness constructions like `#deriv-mechanism-counterfactual-separation`.

The quantitative dynamics of Chapters 2–6 (gain, mismatch, Lyapunov stability, information-theoretic bounds) genuinely require real analysis and probability; declaring *"Only chapter 1 is sayable this way"* collapses all of ASF into Part I's continuous chapters without having read Parts II and III.

### 3.4 ASF primary check and commit verification (read, run)

- Checked `~/src/arch/asf/01-aat-core/src/scope-agency.md` and `post-causal-structure.md` directly. Spike 4's finding §2 ("nominal agent" is strictly wider than "zero coupling": zero coupling implies $P(O_{t+1} \mid \Omega_t, a_t)$ is independent of $a_t$, whereas `scope-agency`'s condition 2 allows an action-dependent transition/observation channel as long as no causal path from action to world/reward makes the agent's policy adaptively consequential—or in the channel reading, where a passive observer has constant policy / no contrast across its actions) is faithfully grounded in the primary text.
- Verified `git -C ~/src/arch/asf show e7e4b450 761fcb54`: `e7e4b450` adds 12 lines (0 deletions) across three segments; `761fcb54` adds 3 lines (0 deletions) correcting the tabular Working Note.
- Ran `vsect check` in `~/src/arch/asf`: `Structure: clean (1234 records, 2259 events, as of 761fcb54)`. Note that `761fcb54` is now at `origin/main` in `~/src/arch/asf` (note 33 line 56's *"two unpushed commits"* is now stale).

---

## 4. Spike 2 (`spike-sufficient-scope-2026-12-05/`) and udon

Re-deriving `10-the-pruning-lemma.md` end-to-end confirms the pruning construction, items 1–7, and the node-count bounds (`5k - 1` with holders, `4k - 1` without holders, `2k` light). Comparing `tools/fixtures/tree.model.kdl` against `~/src/arch/firmatum/udon/msc/spikes/2026-12-02-chikara-tree/tree.model.kdl` confirms they are byte-identical, and reading `compare.rb` there confirms `RulesSame` really is the same six formulas up to ordering and variable names. Route 2 (`specimens/u4`) and Route 4 (`specimens/u5`, `u5b`, `u5c`) also re-derive cleanly.

Two concrete bugs and two smaller issues remain outside the core node-count proof:

### 4.1 Light pruning (`2k`) falsifies the "sequences do not lengthen" claim (re-derived)

`10-the-pruning-lemma.md` line 72 asserts:

> *"Sequences: the longest sequence in $M'$ is no longer than the longest in $M$ (a step node can gain a child, but only something that was a child somewhere in $M$; my first wording, 'pruning never lengthens a sequence', was false of a single sequence), so the result holds at each sequence scope separately, and a sequence scope of the node scope minus one covers every length."*

And `tools/scope_report.rb` line 88 prints `"things - 1, or any fixed length"` across all three columns, **including `light`**.

**Counterexample for light pruning (`2k`):** Let $W = \{w_1, w_2, w_3\}$ be 3 `Element`s (0 attributes, so the light-pruning precondition "at most one attribute in $W$" holds). In $M$, `Root` has **0 children** and 3 `Attribute`s $a_1, a_2, a_3$ under distinct names, and each $a_i$ has 1 child $w_i$ (`children = [w_i]`). Every sequence in $M$ has length at most **1** (so $M$ is admitted by `1 seq`). Under light pruning (`10-the-pruning-lemma.md:64`), $K = \{\text{Root}, w_1, w_2, w_3\}$ (the attributes $a_1, a_2, a_3$ are deleted, no step nodes are kept), and each $w_i$ hangs directly from `Root` as a child. Thus `Root.children` in $M'$ has length **3** ($= k$), jumping from `1 seq` to `3 seq`!

(Notably, `10-the-pruning-lemma.md` line 79 already observed that under light pruning *"a top that held one thing can come to hold two named things"*, without noticing that this breaks line 72's *"the longest sequence in $M'$ is no longer than the longest in $M$ … so the result holds at each sequence scope separately"*.)

The claim **does** hold for full and holderless pruning (`5k - 1` and `4k - 1`): there, every kept descendant branch under a kept node $z$ passes through a kept step node directly inside $z$ (an attribute stays an attribute, a child stays a child), and any branch point where two kept nodes meet is itself kept as a meeting point. Consequently each kept node in $M'$ carries at most as many children as it did in $M$, except possibly a step node that held no children in $M$ and gains a single child in $M'$—which still cannot exceed the maximum sequence length of $M$, because any kept element that sat below an attribute already sat as a child somewhere in $M$ (length $\ge 1$). Thus full and holderless pruning preserve maximum sequence length; **light pruning does not**.

For light pruning, `"any fixed length"` in `10-the-pruning-lemma.md:72` and `tools/scope_report.rb:88` is false: a light-pruning check needs `k seq` (or `things - 1 seq`), not the original sequence scope.

### 4.2 Corollary's Alloy command breaks when a claim names `Name` or extra `Kind` atoms (re-derived)

`10-the-pruning-lemma.md` line 70 states the Corollary for failures of the form *"there are $k$ nodes (and possibly some names and kinds) such that $\psi$"*, and line 72 gives the Alloy command `for N but (N + 1) Kind` and writes *"`Name` has no such problem"* (repeated in `DEBRIEF.md:155`).

If $\psi$ names $m$ distinct `Name` atoms directly (for example, $k = 1$ node, $N = 2$ light, and 3 distinct `Name` atoms—say checking a property involving three named attributes or a name not attached to the kept node), `for 2 but 3 Kind` sets `Name` scope to `2` and misses the counterexample. Likewise, if $\psi$ names $r$ distinct `Kind` atoms not carried by the kept nodes (beyond `RootKind`), `for N but (N + 1) Kind` is too small. The sound scope is:
- `Name`: $\max(N,\ \text{named\_names} + \text{kept\_attributes})$ (or `N + named_names` conservatively);
- `Kind`: $1 + \max(N,\ \text{named\_kinds} + \text{kept\_elements})$ (or `N + 1 + named_kinds`).

### 4.3 Minor issues in Spike 2 (read, re-derived)

- **Stale prose in `20-three-routes.md` line 100:** Still reads *"A fourth route exists and I did not build it (argued)"*, contradicting `DEBRIEF.md` §8 and `README.md` line 36 (`specimens/u5`, `u5b`, `u5c` are built and run).
- **`seq` gap-closing argument in `20-three-routes.md` line 66:** Says *"delete the unnamed atoms and close the gaps"* suffices for Route 2 because the four failures never mention a position. Strictly speaking, gap-closing alone does not bound a kept node's `children` sequence length to $k$ if a single kept atom appeared more than $k$ times in the same `children` sequence; here that is blocked because udon's `OnlyForbids` rule `lone children.x` (no duplicate children) prevents repeated appearances of any kept node. Worth stating explicitly as a premise of gap-closing.

---

## 5. Spike 1 (`spike-small-scope-2026-12-04/`)

### 5.1 Per-signature witness bound fails under Alloy subsignatures (`extends`) (run)

`02-what-forces-size.md` line 15 states:

> *"each signature needs at most as many atoms as there are witnesses of that signature (plus its `one sig` constants). A `check` at that scope that finds nothing is a proof for every scope."*

In Alloy, `extends` subsignatures are **disjoint subsets** of their parent signature whose scopes are bounded independently unless omitted. Testing directly in Alloy 6.2.0 (`t_subsig.als`) with:

```alloy
sig Super {}
sig Sub1, Sub2 extends Super {}
assert noSub1 { all x: Super | x not in Sub1 }
```

Here the negated assertion names **1 `Super`, 0 `Sub1`, 0 `Sub2`**. Running Alloy 6.2.0:
- `check noSub1 for 1 Super, 0 Sub1, 0 Sub2` → **`UNSAT`** (false pass—`0 Sub1` forbids the witness `x` from belonging to `Sub1`!);
- `check noSub1 for 0 Super, 1 Sub1, 0 Sub2` → **`UNSAT`** (in Alloy, `0 Super` caps the parent so `Sub1` cannot be populated either);
- `check noSub1 for 1 Super` (leaving subsignatures unscoped, or propagating parent witnesses down and child witnesses up into the top-level signature) → **`SAT`**.

The bound in `02` line 15 must be stated over **top-level** signatures (summing witnesses of a parent and all its `extends` descendants into the top-level scope, with subsignatures left unscoped or given the same upper bound).

### 5.2 Alloy 6 temporal lasso trap on one-step induction lowering (run, re-derived)

Note 33 line 26 summarizes Spike 1's one-step induction point as *"Restated one step at a time (true at the start, preserved by each step) they come back into the class, and a check at two atoms is a proof"*, and Section 2 (line 88) recommends for Chikara: *"Lower 'always' claims in one-step form as well as whole-run form, and report which one passed."*

Two caveats matter here:

1. **"Two atoms" holds only when states have no internal structure and transitions take no parameters.** Even Spike 1's own specimen `de-novo-1/specimens/d5-inductive.als` proves its property at `for exactly 3 Bit, 2 Num` (holding `Bit` whole—so only for 3-bit counters, not unconditionally at two atoms). In Spike 4, one-step checks needed up to `2 Run, 4 Omega, 3 Obs, 3 Act, 5 Noise, 2 Law, 3 Chron, 2 Policy`.
2. **Alloy 6 temporal lasso soundness trap (run).** If a Chikara lowering emits a one-step preservation check using Alloy 6's native temporal syntax (`always step` with `for 2 steps`), **the check is unsound on any deterministic system whose transitions force a cycle of length $\ge 3$!** Verified in Alloy 6.2.0 (`t_lasso.als`):
   ```alloy
   abstract sig State {}
   one sig A, B, C extends State {}
   var one sig cur in State {}
   pred step { (cur = A => cur' = B) and (cur = B => cur' = C) and (cur = C => cur' = A) }
   fact { always step }
   assert indStep { (cur != B) implies (cur' != B) }
   check indStep for 2 steps   // -> UNSAT (FALSE PASS!)
   check indStep for 3 steps   // -> SAT   (counterexample A -> B -> C -> A)
   ```
   Because Alloy 6 temporal traces must close into an infinite lasso within the step bound, `A -> B` has no 2-state loop when `B` must go to `C` and `C` to `A`; hence `check indStep for 2 steps` has **no valid trace through `A -> B`** (vacuously `UNSAT` for the exact transition that violates the invariant, even though `run { always step }` is also `UNSAT` here—and if the model ALSO has a 1-state self-loop `D -> D` that satisfies `cur != B`, then **`run { always step }` IS `SAT` while `check indStep for 2 steps` STILL returns false `UNSAT`**!). Thus even an emptiness guard (`run {}`) does not protect a `for 2 steps` temporal check under `always step`. One-step lowering MUST emit either an explicit static two-moment encoding (as Spike 4's `.step.als` did) or drop `always` on the transition relation so only step 0→1 is constrained.

### 5.3 Primary-source omissions on Nelson et al. 2012 and minor Spike 1 notes (read, re-derived)

- **Nelson et al. 2012 (`lit/pdf/2012-nelson-dougherty-fisler-krishnamurthi--toward-a-more-complete-alloy.pdf`) vs `02-what-forces-size.md:92`.** Line 92 summarizes Nelson et al.'s acyclicity test as *"if no chain of such functions returns to a signature it started from, the number of nameable atoms per signature is finite and computable in cubic time"*. Reading the paper whole shows two omitted details from their actual grammar construction (Def. 12, Thm. 14, Ex. 9 & 15):
  1. **Subsort edges** ($A \le B$ adds grammar production $B \to A$): a single function $f: A \to B$ with $B \le A$ already cycles even though $f$ moves between two different signatures. (Spike 2 independently ran into this with `Attribute` / `ComplexNode`.)
  2. **Uninhabited sorts** (Ex. 9): eliminating useless nonterminals first means a cycle inside an uninhabited sort still yields a finite (empty) kernel.
- **Downward rules (`02-what-forces-size.md` §1) check out.** Every rule listed in lines 23–28 is mathematically valid. Two tiny refinements: `x.r` for a kept variable `x` is actually *local* (not merely shrinking), and relational override `++` is neither local nor shrinking (correctly omitted from line 25).
- **`specimens/s6-tower.als` extensionality.** The helper predicates `lt1`/`lt2` compare sets lexicographically and are total orders only under extensionality (no two atoms with identical subsets). At the run scope `2 L1, 4 L2`, `full1`/`full2` force every subset to exist, making the mapping bijective so `t15`/`t16` results are valid; raising `L1` above `2` breaks `lt1`'s totality.

---

## 6. Line-by-line fidelity & synthesis check of note 33

Checking every factual line of `msc/notes/33-2026-12-06-small-scope-four-spikes.md` against the underlying spikes turned up the following drifts (beyond the major items in §§1–5):

| Note 33 line | What note 33 says | What the files actually show |
|---|---|---|
| **Line 26** | *"Restated one step at a time … they come back into the class, and a check at two atoms is a proof."* | Needs enough atoms for internal state + transition parameters (Spike 1's own `d5-inductive.als` holds `3 Bit` whole), and fails silently under Alloy 6 `for 2 steps` with `always step` (§5.2). |
| **Line 43** | *"92% of caught errors show at scope 2 and none needs more than 4. Only 31 of 13,852 accepted answers were wrong at a larger scope…"* | Drops the measurement ceiling: "none needs more than 4" is *among errors found through scope 6* (61 accepted rows timed out before scope 6; scopes 7–8 were checked on a 31% random sample of accepted rows). Also 22 of the 46,087 rows are `run` commands (§1.1). |
| **Line 46** | *"forbidding overflow can create a false counterexample."* | True as observed in Alloy 6.2.0; now explained as Kodkod's `-n` polarity bug on `implies`/`iff` (§2.1). |
| **Line 47** | *"of its five kinds of growth, only 'atoms written into the claim' appears in what people actually wrote."* | Slightly smoothed: Spike 3 `notes/03:17` notes one expert model (`OLAPUsagePrefs.als`) *was* written with a reified powerset (`exactly 5 Field, exactly 32 SubsetFields`), though its failing check shrank to `0 SubsetFields`. |
| **Line 54** | *"Five of seven every-step claims are proofs by one-step checks."* | Conflates two numbers. `loop.model.kdl` has **7 claims total** (5 `step`/`always` + 2 whole-run `holds`), of which 5 are step proofs (with `ChronicaAlternates` relying silently on `ChronicaExtends`, §3.2). Across **both** models there are **12** `step`/`always` claims (5 in `loop`, 7 in `scope`), of which **11** are claimed as one-step proofs (`OutIsKept` stays bounded because of `Cert`). |
| **Line 56** | *"in two unpushed commits there, `e7e4b450` and `761fcb54`."* | Both commits are verified append-only and `vsect check` is clean; `761fcb54` is now pushed (`origin/main` in `~/src/arch/asf`). |
| **Line 57, 93** | *"Only chapter 1 is sayable this way. From chapter 2 on the claims are real analysis and probability."* | Ungrounded and false for Parts II–III of `01-aat-core/OUTLINE.md` (§3.3). Also omits Spike 4's open edge on draw-counting (`de-novo-2/coin-counting.als`, `README.md:20`). |
| **Line 88** | *"Lower 'always' claims in one-step form as well as whole-run form…"* | Must specify static two-state lowering (or no `always` / stuttering allowed); native Alloy 6 `for 2 steps` under `always trans` gives false `UNSAT` even with a passing `run {}` (§5.2). |
| **Lines 117–126** | Section 3 table, "more than twice as wasteful", "fell short 3 times", "unexplained". | All 3 unflagged shortfalls are `run` commands; `verifypre` inflated waste (`3.78 → 2.73`, unflagged `1.21 → 0.93`); per-signature `hivec` fails on 32.8% of unflagged checks including a real `QT_LONE` soundness bug (§1). |

**On Section 2's overall conclusions (judgment).** The core architectural thesis of note 33—that the main payoff for verisectorium/Chikara is *labelling what a passing check means* (proof vs bounded vs vacuous), and that provability comes from a lowering controlling what it emits rather than from luck on hand-written Alloy—holds up well and is actually **strengthened** by two of our findings:
- The `WCount.java` audit (§1.3–1.4) reinforces line 77 (*"Nobody got a tool to do the labelling reliably"*): even a careful 200-line AST walker written over Alloy's parsed `Command.formula` silently missed every declaration-level constraint (`one sig`, `one`/`some` fields, `util/ordering`) and dropped `case LONE:` in `T(ExprQt)`, yielding a false `UNSAT` at its own unflagged bound. A trustworthy scope certificate has to come from a small, owned IR (or mechanized kernel), not an ad-hoc pass over full Alloy ASTs.
- Conversely, two of Section 2's deflations were slightly too pessimistic: (a) once `verifypre` boilerplate is stripped, witness-count bounds inside the unflagged class (`0.93` mean waste, `48.8%` exact, `100%` coverage on uniform scope) are markedly tighter than Section 3 suggested; and (b) ASF is not exhausted at Chapter 1—Parts II and III have real graph-separation and structural-coercion claims where Alloy/Chikara can still earn its keep, provided Chikara lowers one-step checks safely around Alloy 6's lasso trap.

---

## 7. Scope honesty (what was and was not checked)

Treat this report's finding list, not its silence, as its content.

**Verified, re-run, or re-derived directly:**
- `msc/notes/33-2026-12-06-small-scope-four-spikes.md` read whole and checked line by line.
- **Section 3 / `witness-count/`:** Read `30-witness-count-against-measured-scopes.md`, `WCount.java`, `analyze.py`, `make-requests.py`, `run.sh`, `report.txt` whole. Compiled and ran instrumented Java audits over all **63,014** rows of `a4f-rows.csv.gz` (original `WCount`, `verifypre`-stripped `WCount`, `c.check` status, per-signature `hivec` vs `vec`, and AST-hazard scan over all 3,246 unflagged checks). Verified `Command.formula` behavior on declarations and ran `Classroom FOL inv9OK` (`a56188c043b2.als`) directly in Alloy 6.2.0.
- **Spike 1:** Read `README.md`, `DEBRIEF.md`, `02-what-forces-size.md`, `lit/literature.md`, `08-corrections-after-the-independent-read.md`, `fuzz.py`, `fuzz_expr.py`, all `specimens/*.als`, all `de-novo-1/specimens/*.als`, `runs/*.log`, and both PDFs in `lit/pdf/` whole (`2012-nelson-dougherty-fisler-krishnamurthi`, `2012-milicevic-jackson`). Ran new Alloy 6.2.0 tests for subsignature scoping (`t_subsig.als`), enum override (`t_enum.als`), and the temporal lasso trap (`t_lasso.als`).
- **Spike 2:** Read `README.md`, `DEBRIEF.md`, `10-the-pruning-lemma.md`, `20-three-routes.md`, `05-what-the-guesses-came-to.md`, `specimens/u0, u0split, u4, u5, u5b, u5c, u6, u8, u9, u10, u11`, `tools/{scope_report.rb, claim_scope.py, prune_check.py}`, and `~/src/arch/firmatum/udon/msc/spikes/2026-12-02-chikara-tree/{tree.model.kdl, compare.rb, README.md}`. Re-derived the pruning lemma, all bounds, Route 2, and Route 4 by hand.
- **Spike 3:** Read `README.md`, `DEBRIEF.md`, `notes/{03-against-spike-1, 05-corrections-after-the-independent-read}.md`, `scripts/{Drv2.java, a4f_assemble.py, a4f_keyreq.py, a4f_sweepreq.py, a4f_collect.py, a4f_report.py, b_report.py, b_shrink_table.py, d_report.py}`, `specimens/{forbid-overflow-spurious.als, b1-addressbook3b-addlocal.als}`, `runs/{a4f-report.txt, b-failing-checks.md, d-report.txt, e-llm-scores.txt}`, and `data/b6/.../philosophers.als`. Ran all four `-n` polarity tests on `forbid-overflow-spurious.als` in Alloy 6.2.0.
- **Spike 4 & ASF:** Read `README.md`, `DEBRIEF.md`, `notes/{08, 09, 10, 30, 40, 45, 50, 60}*.md`, `chikara/{lower2_alloy.rb, loop.model.kdl, scope.model.kdl}`, `gen/{aat_loop.step.als, aat_scope.step.als}`, `runs/{aat_loop.step.txt, aat_scope.step.txt, aat_scope.trace.txt}`, and six saved instances under `runs/out-aat_scope.trace/`. Re-derived all 11 step-proof witness counts by hand. Checked `~/src/arch/asf` commits `e7e4b450` and `761fcb54`, ran `vsect check`, and read `01-aat-core/{OUTLINE.md, src/scope-agency.md, src/post-causal-structure.md}`.

**Not checked / not re-run:**
- Did **not** re-run Spike 3's Alloy4Fun 63,014-row solver sweeps, Population B/C expert model sweeps, or Population D's 7,509 mutant runs; Spike 3's raw `a4f-rows.csv.gz` and `b-table.jsonl` solver outcomes were accepted as recorded (except for `forbid-overflow-spurious.als` and `Classroom FOL inv9OK`, which were re-run directly).
- Did **not** inspect WatForm's `alloy-llm-benchmark` source scripts behind Spike 3's Population E.
- Did **not** re-run Spike 1's `fuzz.py` / `fuzz_expr.py` or Spike 2's `prune_check.py` / `fuzz_claims.py` / `u2` timings.
- Did **not** open the remaining saved instances under Spike 4's `runs/out-aat_scope.trace/` beyond the six named in §3.1, nor did I re-run Spike 4's `.trace.als` / `.step.als` modules or `de-novo-2/coin-counting.als`.
- Did **not** read the earlier `de-novo-feedback-*.md` files in Spikes 1–4 (intentionally, to stay unprimed), nor Abadi–Rabinovich–Sagiv 2010 or Jackson's *Software Abstractions* PDF.
- Did **not** audit Spike 3's `scripts/mutate.py` or `scripts/d_run.py` line by line.
