# The small scope hypothesis: what is written and known

*Literature side of the small-scope spike. Written 2026-12-04 in one sitting of web search plus local reading of downloaded primaries. Readers: the spike's lead today, and two follow-on agents later (one on computing or proving a sufficient scope, one on which scope-inflating mechanisms occur in real models).*

## How to read this

Every claim carries a tag saying what it rests on. Almost nothing here was read cover to cover; **[P]** means I read the cited passage in the primary text, not the whole paper.

- **[P]** I read the cited passage in the primary (PDF text extracted locally, or the book).
- **[A]** I read only the abstract or introduction of the primary.
- **[F]** I fetched the page through a summarizing tool; quotes are the tool's relay of the page, not text I saw raw.
- **[S]** Secondary: a search engine's summary of the source, or another paper's description of it.
- **[M]** From my training memory, not checked today.
- **[I]** My inference from the sources. Not something a source says.

PDFs are in `lit/pdf/`, named `year-authors--title`. Section 11 lists what I looked for and did not find, and what I could not fetch. I did not read `00-guesses-before-running.md`, so nothing below was shaped by the lead's prior list.

## 1. Where the field differs from what an agent like us would assume

1. **The evidence base is much thinner than the hypothesis's reputation.** The one study everyone cites (Andoni, Daniliuc, Khurshid, Marinov) is an unpublished 2002 MIT draft about testing ten Java data-structure implementations with Korat and mutants. It is about code and test inputs, not about Alloy models and assertions. I found no systematic measurement of the scope needed to expose errors in Alloy models, although the data to do one now exists (section 8). [P for the draft; the absence is a dry well, section 11]
2. **"Scope" is at least three separate things, and the evidence differs sharply between them.** Atoms per signature, integer bitwidth, and trace length (steps, loop unrollings). The hypothesis is well supported for the first, and its own author and its best-known practitioner both say it is weak for the third. Jackson, ICSE 2017 keynote: "most bugs in small scopes? yes, but two caveats: integers are nasty: 'special' semantics; trace length must be set higher." [P] Zave on Chord: counterexamples needed at most 5 or 6 nodes, but "a typical trace is 20 events, far beyond the searchable length of under 5." [P]
3. **Computing a sufficient scope is a solved problem for a real fragment, and has been since 2012.** Nelson, Dougherty, Fisler and Krishnamurthi give a linear-time membership test and a cubic-time bound computation for an order-sorted generalization of Bernays-Schönfinkel-Ramsey, implemented in Margrave, not in Alloy. [P] A second line (cutoff proofs for first-order transition systems, 2017 to 2024) proves a sufficient size per protocol with an SMT solver. [A]
4. **The trace dimension is no longer inherently bounded in Alloy.** Alloy 6 accepts `for 1.. steps` and hands the problem to NuSMV or nuXmv for complete model checking over time, at fixed signature scopes. [F]
5. **Small scopes are used constructively now, not just defensively.** I4 and IC3PO infer an inductive invariant from a small finite instance and then check that it holds at all sizes; IC3PO has an explicit "finite convergence" test for when the instance was large enough. Marić, Sprenger and Basin describe their cutoff result as proving the hypothesis for a class of consensus algorithms. [P, A]
6. **"Small" is partly an artifact of the SAT backend.** Portus (TSE 2026) translates Alloy to many-sorted first-order logic for SMT-based finite model finding and reports queries that scale to scope 80 where Kodkod does not. [P, scattered lines]
7. **Scope monotonicity has a theory.** Blanchette and Krauss give calculi that infer whether satisfiability at one cardinality implies satisfiability at all larger ones; Nitpick (which runs on Kodkod) uses it. Jackson's book treats monotonicity as a property you get from non-exact scopes; this work treats it as a property of the formula that can fail and can be inferred. [P intro]
8. **Someone is trying to turn the hypothesis into a theorem for programs.** Sotoudeh (2025): "The original motivation of this work was to better understand the small scope hypothesis," with a technique that "works by proving that failure-inducing inputs are small." [P]

## 2. Jackson's own statement, and his own limits on it

All from *Software Abstractions*, revised edition, the PDF at the repository root. [P throughout]

- The statement (§5.1.3): "Most bugs have small counterexamples. That is, if an assertion is invalid, it probably has a small counterexample."
- The earlier and more explanatory wording (ch. 1, p. 15): "Most flaws in models can be illustrated by small instances, since they arise from some shape being handled incorrectly, and whether the shape belongs to a large or small instance makes no difference." This is the only place I found him giving a *reason*, and the reason is about shapes.
- It is explicitly not a theorem: "It makes a claim about the assertions that arise in practice, not the space of all possible assertions. One can construct an invalid assertion whose smallest counterexample is just beyond any given scope." And: "sometimes the scope needed to find a bug is larger than intuition would suggest."
- On computing a sufficient scope: a general procedure "would contradict the undecidability of the logic," but "there are subsets of first-order logic that have a 'small model theorem,' which allows a sufficient scope to be determined from the structure of an assertion," citing Kuncak and Rinard on set-valued fields.
- On resource limits as an apparent counterexample: abstractions avoid them because the limit is "represented more abstractly, either by a parameter in the model which can be set arbitrarily low, or by nondeterministic behavior."
- On scope not being one number (§5.1.2): automatic scope incrementing "presupposes a scope that is just a number"; each signature is bounded separately.
- Scope monotonicity (§5.4.2): holds because scopes are upper bounds; `exactly` "violates scope monotonicity." In §6.1.4 he adds that `util/ordering` forces the ordered signature to its exact maximum, that this is a violation, and that "this kind of eventuality property is never scope monotonic." For a safety check under an exact time scope, "it's conceivable that there are bad traces ... that cannot be extended to the full length required by the scope. Unfortunately, it's not possible to check that this doesn't happen."
- On traces specifically (§6.1.5): exhaustive analysis "usually seems like a reasonable way to catch most bugs ... But the bounding of traces seems less compelling." He then bounds the machine diameter by asking for loopless paths of increasing length: no loopless trace at 13 time steps means 12 suffices "with respect to Time, the analysis is complete."
- Reified tuples (§5.4.2 discussion): "the scope does not constrain the size of the set of possible values. Rather it constrains the size of the set of values that can appear in the instance."
- Spurious counterexamples from missing atoms (§5.3, unbounded universals and generator axioms), and the "bounded-universal rule" under which omitting a generator axiom does not change results.

Later statements. The 2019 CACM article restates the hypothesis without the caveats and notes "exciting progress ... in applying decidable fragments of first-order logic to certain problems." [P] The ICSE 2017 keynote slide carries the caveats quoted in section 1 and a mechanism for the trace one: "in scope 5, call-user has ≤ 25 pairs; can check an operation on 2^25 pre-states; but if initially empty, 25 steps to populate?" (the extraction gives "225"; I read it as 2 to the 25th) The slide's three bar charts (bugs found against scope, bit width, unrolling, for 19 specification-violating methods in the KOA voting code, credited to Greg Dennis 2008) did not survive text extraction, so I do not have the numbers. Slide text saved as `lit/2017-jackson-icse17-keynote--small-scopes-slide-text.txt`; the deck is at https://people.csail.mit.edu/dnj/talks/icse17/icse17-builds.pdf (64 MB, not kept). [P]

The name predates the book: Vaziri and Jackson (TACAS 2003) write "a fundamental assumption of our work, which we refer to as the small scope hypothesis, is that most bugs can be demonstrated with small counterexamples." [P via full-text search result] Oetsch et al. attribute the idea to Jackson and Damon 1996. [P for the attribution; I did not read Jackson and Damon]

## 3. Evidence for

| Source | Setting | What it found | Tag |
|---|---|---|---|
| Andoni, Daniliuc, Khurshid, Marinov, "Evaluating the 'Small Scope Hypothesis'", MIT draft 2002. https://groups.csail.mit.edu/sdg/pubs/2002/SSH.pdf | 10 Java data structures, Korat inputs, about 200 to 300 mutants each | Scopes 3 to 7 reach maximum coverage and kill 89% to 99% of mutants. Survivors judged mostly equivalent by hand, "not able to definitely establish" for all. Kill rate keeps rising after full coverage; one mutant in `SearchTree.remove` needs a 5-node tree because the loop must run twice. | P |
| Dennis, Chang, Jackson, "Modular verification of code with SAT" (ISSTA 2006), §5.4 | Java linked-list implementations against specs | "No violation required more than a single loop unrolling"; all but one found with lists of length 2 and 3-bit integers; the last needed 3 entries and 4-bit integers. | P |
| Zave, "Using lightweight modeling to understand Chord" (CCR 2012) and Cornell slides | Chord ring maintenance in Alloy | New counterexamples at network sizes 2, 3, 4 "(many of each), and 5 (just one)" for the original protocol; at 4, 5 and 6 (just one) for the version with minimum ring size 3. She checked to 8 and stopped. One invariant has a counterexample family "for each odd ring size above 2." | P |
| Cunha and Macedo, arXiv 2510.23350 (2025) | Alloy4Fun wrong submissions for four exercises | By brute force, "in most cases it suffices to have N = 2 with a scope of 3 for top-level signatures" to catch every wrong specification in the benchmark. An aside in the paper, not its subject. | P (one sentence) |
| Oetsch, Prischink, Pührer, Schwengerer, Tompits (KR 2012) | Answer-set programs, mutation analysis | Encodings needed "a scope greater than the size of their active domains plus the maximal number of distinct variables occurring in any rule," and "no encoding requires more than a few additional constants." | P |
| "Reevaluating the Small-Scope Testing Hypothesis of Answer Set Programs" (ICTSS 2024) | Same, with real test oracles | "small scopes can indeed find a high proportion of errors, but results depend on the observed benchmark and appropriate test oracles are required." | A |
| Yuan et al., OSDI 2014 | 198 failures in five distributed systems | "Almost all (98%) of the failures are guaranteed to manifest on no more than 3 nodes. 84% will manifest on no more than 2 nodes." One failure needed over 1024 nodes. | P (Finding 3) |
| Lu et al., ASPLOS 2008 | 105 concurrency bugs | "Almost all (96%) ... are guaranteed to manifest if certain partial order between 2 threads is enforced"; 92% "if certain partial order among no more than 4 memory accesses is enforced." | P (findings list) |
| Kuhn, Wallace, Gallo, IEEE TSE 2004, and NIST's "interaction rule" | Failures by number of interacting parameters | Most failures involve one or two parameters; none reported needing more than six. | S |
| Sullivan, Yang, Coppit, Khurshid, Jackson, ISSTA 2004 | Bounded exhaustive testing of the Galileo fault-tree tool | Found faults in the implementation, the specification and the oracle. | S (PDF in `lit/pdf/`, not read) |

Three things about this table. [I]

- The Andoni definition of "sufficient scope" is the scope at which the kill rate stops improving within what they could run, with survivors presumed equivalent. It cannot detect a mutant whose first distinguishing input is beyond the largest scope tried. The study supports "small scopes kill most first-order mutants of textbook data structures," which is narrower than how it is cited. Its publication status is also murky: the SDG-hosted PDF is the primary, Oetsch et al. cite it as "Unpublished draft," Google Scholar lists it as "In Popl 2, 2003," which I could not confirm.
- Every row measures width (objects, nodes, threads, parameters, constants). None measures depth.
- The answer-set result and the Bernays-Schönfinkel-Ramsey bound (section 5) have the same form: needed size is about the constants present plus the number of variables. That convergence between an empirical regularity and a theorem is the most suggestive thing I found for the taxonomy.

## 4. Evidence against, and the limits people report

**Depth.** Besides Jackson and Zave above: Newcombe et al. (CACM 2015) on DynamoDB: "the shortest error trace exhibiting the bug contained 35 high level steps," found by distributed TLC on ten 8-core machines. [P] Zave found her long Chord traces by hand: a counterexample "must be discovered manually, by working backward from a violation. After discovery, the long trace can be checked for validity by the Analyzer, because no search is required." [P] Her remedy is the standard one in the Alloy tradition: stop searching from the initial state, state an invariant, and check each operation from arbitrary states satisfying it (her slides: "Define an invariant and show that it is true of all reachable states ... AUTOMATED (exhaustive search over a finite domain)"). [P] That trades the depth problem for the problem of finding an invariant strong enough to be inductive. [I]

**Integers.** Milicevic and Jackson (ABZ 2012): under bounded bitwidth, wrap-around "produces unexpected counterexamples that do not correspond to cases that would arise in the unbounded setting"; their fix suppresses instances that would overflow. [S for the quote, PDF in `lit/pdf/`] So bitwidth is a scope dimension in which a *smaller* scope produces spurious counterexamples, the opposite direction from a missed bug. [I]

**Capacity bugs.** Regehr, "Testing with Small Capacities" (2014): bugs that fire only when an implementation limit is exceeded fall outside the hypothesis; his remedy is to shrink the capacity for testing. Alex Groce comments that this is essential for file-system testing and that code rarely tolerates small limits unless designed for them. [F] https://blog.regehr.org/archives/1138 This is the same move as Jackson's "parameter in the model which can be set arbitrarily low." [I]

**Spurious counterexamples at small scope.** Jackson's §5.3; Kuncak and Jackson (FSE 2005) give "a simple syntactic criterion that guarantees that a formula being analyzed will not suffer from spurious counterexamples" when the generator axiom for algebraic datatypes is dropped (existential-bounded-universal sentences). [P] Blanchette (TAP 2010) notes that criterion rejects formulas like `True ∨ ∀n∈nat. P(n)` and uses three-valued logic instead. [S] Dunets, Schellhorn and Reif (TAP 2008), "Bounded relational analysis of free data types," is in `lit/pdf/`, title only read.

**Vacuity at small scope.** Farheen's thesis (Waterloo 2018) addresses "spurious instances produced when generating instances at small scopes" in Alloy transition-system models by adding *significance axioms* "which ensure the instance contains interesting behaviour," and defines a *significant scope* derived from them. [A] Eid's thesis says the relationship between scopes, generator axioms and significance axioms "should be" studied further, which reads as an open problem stated by the group that owns both ideas. [P]

**Forced sizes from multiplicities.** UML class diagrams lack the finite model property; interacting cardinality constraints and cyclic inclusions can make a diagram satisfiable only by infinite structures or only at particular sizes. Cadoli, Calvanese, De Giacomo and Mancini encode finite satisfiability as a constraint problem over class sizes. [S; PDF in `lit/pdf/`, not read]

**The plain logical limit.** Trakhtenbrot: no computable function bounds the smallest finite model of a satisfiable first-order sentence. [M] This is what Jackson's undecidability remark amounts to. Even inside decidable fragments the smallest model can be large: two-variable logic has an exponential model property (Grädel, Kolaitis, Vardi), [S] and Nelson et al. note their computed bound "can be exponential in the size of the sentence." [P]

## 5. Theory: when a sufficient scope exists and can be computed

For the follow-on spike on sufficient scopes. Ordered from most to least directly usable for an Alloy-targeting language. [the ordering is I]

**Order-sorted effectively propositional logic (OS-EPL).** Nelson, Dougherty, Fisler, Krishnamurthi, "Toward a More Complete Alloy" (ABZ 2012). https://cs.brown.edu/people/sk/Publications/Papers/Published/ndfk-toward-more-comp-alloy/paper.pdf [P: intro, §2, §6, §7]

- Classical base: a sentence of the form exists-star forall-star with no function symbols "has a model if and only if it has a model of size bounded by n plus the number of constants."
- Their generalization: Skolemize; if the resulting signature has only finitely many well-sorted ground terms, the sentence has a model no larger per sort than the number of ground terms of that sort (Theorem 10). Sorts make this far more permissive than the unsorted class: a Skolem function from A to B generates no infinite tower unless the sort graph has a cycle.
- Deciding membership is a cycle check on a graph built from the Skolem functions and the subsort order, linear time (Theorem 14, Corollary 16). Counting the terms is cubic (Theorem 17).
- The subsort direction matters. For `∀y1:A ∃x:B ∀y2:A. φ` with A a subsort of B, the bounds are nA constants at A and 2·nA + nB at B; with B a subsort of A the property is lost.
- Complications they handle because Alloy has them: sorts that may be empty (Skolemization is then not equisatisfiable) and overlapping sorts.
- It works per sort: "Margrave computes sufficient bounds on some sorts (even when others can not be bounded)." In their conference-manager policy example the computed number is "typically a single-digit number."
- Earlier many-sorted results they build on: Abadi, Rabinovich, Sagiv; Fontaine and Gribomont. [S]

What this means for a model [I]: an assertion's universally quantified variables become Skolem constants when negated, so facts that are purely universal plus an assertion with k universal variables need scope about k plus named constants. Scope inflation starts where the facts leave the fragment: forall-exists facts that cycle through a sort (a total field from a signature to itself, `some`/`one` multiplicities along a cycle), transitive closure, cardinality and arithmetic, higher-order quantification. Nelson et al. do not put it this way; it is my reading of what their cycle condition says about Alloy idioms, and it would be worth checking against the lead's hand-built specimens.

**Data independence.** Momtahan, Oxford RR-04-11 (and a 2007 thesis). A system is data-independent in a type if it only inputs, outputs, stores and equality-tests values of it; the theorem "calculates for such types T a threshold size. If no counterexamples are found at the threshold, the theorem guarantees that increasing the scope on T beyond the threshold still yields no counterexamples." It excludes a list of "banned constructs." [A, plus the theorem statement line] http://www.cs.ox.ac.uk/files/691/RR-04-11.pdf

**Cutoffs for first-order transition systems.** Lotan, Frenkel, Shoham (arXiv 2408.10685, 2024): show "that any safety violation in a system instance of size larger than some bound can be simulated by a safety violation in a system of a smaller size," with the simulation encoded in first-order logic and discharged by SMT; some examples "cannot be proven by a first-order inductive invariant." [A] Bhat and Nagar (arXiv 2211.15175, 2022): sufficient conditions, SMT-checkable, for an instance to be a cutoff instance, plus a static analysis that synthesizes one. [A] Marić, Sprenger, Basin (CAV 2017): algorithm-dependent cutoff bounds for a language of benign-fault consensus algorithms; "we obtain bounds of 5 or 7." [A] Older ring and token-passing cutoffs (Emerson and Namjoshi; the Bloem et al. survey book) [S]; Zave's slides cite Emerson and Namjoshi for "to verify assertions relating pairs of nodes, it is only necessary to check rings of up to size 4" and mark it "not directly relevant to Chord." [P]

**Finite convergence.** Goel and Sakallah, IC3PO (arXiv 2103.14831), §6: derive an invariant at a finite size, then check it is inductive at size plus one in each sort, increasing "until protocol behaviors saturate." "If the instance size is too small, [the instance] may not include all protocol behaviors." The starting size comes from "a simple analysis of the protocol description," for example at least 3 nodes, 3 quorums, 2 values. [P] I4 (Ma et al., SOSP 2019) rests on "the observation that the basic elements of these invariants are independent of the size of the system." [P/S]

**Design for decidability.** Ivy and mypyvy keep verification conditions in EPR so that every counterexample to induction is finite and bounded in size. [S] Jackson's CACM article is where I saw him acknowledge this line. [P]

**Trace length: completeness thresholds.** For safety properties the threshold is the reachability diameter; the recurrence diameter (longest loop-free path) over-approximates it and is what Jackson's `looplessPath` trick computes. [P for the book; S for the terminology] Kroening et al. (CAV 2011) give linear thresholds in the diameter and recurrence diameter for a class of LTL formulas; Bundala, Ouaknine, Worrell (LICS 2012) show LTL thresholds are "either linear or exponential." [A/S] Alloy 6: with no horizon given the default is `for 10 steps`; traces are lassos; `for 1.. steps` is unbounded and needs a solver that supports complete model checking, and the documentation advises it for "small models." [F] https://alloytools.org/alloy6.html

**Monotonicity.** Blanchette and Krauss (JAR 2011). In first-order logic without equality every formula is monotonic; "when equality is added, nonmonotonicity follows suit." Their examples: `∃x y. x ≠ y ∧ ∀z. z = x ∨ z = y` is satisfiable only at cardinality 2. Monotonicity is undecidable in general; their strongest calculus infers it for 85% of 1183 monotonic formulas. [P intro; S for the 85%]

**Proving a per-program small-model property.** Sotoudeh, arXiv 2505.18818. Stated goal: "any program in this syntactic class satisfies the small scope hypothesis, i.e., is correct on all inputs if and only if it is correct on all inputs of a certain size." Not yet a result. [P]

**Escaping bounds by proof.** Unbounded analysis of Alloy by translation to SMT (El Ghazi and Taghdiri, FM 2011; AlloyPE), to KeY (Kelloy), to Prover9 via fork algebras (Macedo and Cunha, arXiv 1209.5773), and earlier Prioni and Dynamite. [S; Prioni and Dynamite M] Portus says explicitly its aim is finite model finding "rather than to solve for unbounded scopes," with hybrid analysis as future work. [P]

## 6. Tools that choose or shrink scopes

- **SMT finite model finding.** cvc4/cvc5's finite model finder (Reynolds, Tinelli, Goel, Krstić, CAV 2013) uses a theory of finite cardinality constraints and searches for models with small sort cardinalities, raising the bounds when a candidate fails. [P two lines; S] It finds minimal sizes per sort without the user naming a scope, which is the thing Jackson's §5.1.2 says presupposes a single number. [I]
- **Fortress and Portus.** Vakili and Day (FM 2016); Dancy, Day et al. (arXiv 2411.15978v3). Portus supports exact and non-exact scopes, the ordering module and the signature hierarchy, and is evaluated against Kodkod on "a Benchmark Set of 74 Alloy models scraped from the web selected as models created by experts." [P scattered lines]
- **Bound selection for UML/OCL.** Clarisó, González, Cabot, "Smart Bound Selection for the Verification of UML/OCL Class Diagrams" (IEEE TSE 2019): infers and tightens bounds by bound propagation over a constraint system on the search-space boundaries. Motivation as stated: bounds too narrow miss defects, too wide are too slow. [S; the 2015 workshop version is in `lit/pdf/`, not read] This is tightening for speed, not a completeness guarantee. [I]
- **Exploring by size.** REACH (Jovanovic and Sullivan, 2021) enumerates Alloy scenarios in size order: "it is standard practice to start with a small scope." [P one line] Abstract Alloy Instances (Ringert and Sullivan, FM 2023) refines the bounds induced by scopes. [P one line]
- **Alloy's own scope inference.** Eid documents the derivation rules (subsignature scopes from parents, `one sig`, defaults). [P]

## 7. Mechanisms the sources themselves name

Collected so the lead can compare against a hand-built taxonomy; this is what the literature names, not a proposed taxonomy.

| Mechanism | Direction | Source |
|---|---|---|
| Counterexample needs a loop to run twice, so one more node | missed bug at small scope | Andoni et al. [P] |
| State must be populated from an empty initial state, steps proportional to tuples | missed bug at short trace | Jackson 2017 [P] |
| Long failure-and-recovery interleavings | missed bug at short trace | Newcombe [P], Zave [P] |
| Parity or family structure (a counterexample per odd ring size) | missed at even sizes; breaks monotonic intuition | Zave [P] |
| Minimum well-formed size (Chord ring of 3; IC3PO's "non-trivial instance") | no instance below a floor | Zave [P], Goel and Sakallah [P] |
| Declared constants and `one sig`s exceed scope | no instance; Analyzer warns or silently unsatisfiable | Jackson §5.4.1 [P] |
| Reified tuples and records | scope counts values appearing, not possible | Jackson §5.4.2 [P] |
| Missing generated values (sets, lists) under unbounded universals | spurious counterexample at small scope | Jackson §5.3, Kuncak and Jackson [P] |
| Integer wrap-around at small bitwidth | spurious counterexample at small scope | Milicevic and Jackson [S] |
| `exactly`, `util/ordering` | non-monotonic; smaller counterexamples omitted | Jackson §5.4.2, §6.1.4 [P] |
| Eventuality properties over bounded time | never scope monotonic | Jackson §6.1.4 [P] |
| Equality-based upper bounds on cardinality | non-monotonic | Blanchette and Krauss [P] |
| Cardinality-ratio constraints, cyclic inclusions | only large or only infinite models | UML finite-satisfiability work [S] |
| Capacity limits | bug only above the limit | Regehr [F], Jackson §5.1.3 [P] |
| Forall-exists cycles through a sort | no computable bound from structure | Nelson et al. [P] |
| Instance too small to contain interesting behaviour | vacuous pass | Farheen [A] |

## 8. Corpora of real models

For the follow-on spike on which mechanisms occur in practice.

- **Catalyst / WatForm.** Eid's thesis (Waterloo 2021) profiles 2,138 Alloy models scraped from GitHub, with an expert subset; the journal version (Eid and Day, IEEE TSE 2023) reports 1,652. [P for the thesis; S for the journal count] Repositories: https://github.com/WatForm/alloy-model-sets (cited in the thesis as "Catalyst") and https://github.com/WatForm/alloy-models-empirical-analysis. [P reference list; S] Its scope finding (RQ 31), over signature scopes in all run and check commands: default non-exact 51.5%, model-exact 18.2%, set non-exact 15.6%, set exact 8.8%, derived non-exact 4.8%, derived exact 1.2%. "Most Alloy modelers formulate queries without specifying scopes." [P] The thesis also has sections on integers, set cardinality, field arity and partial versus total functions that I did not read. The PDF is in `lit/pdf/`.
- **Alloy4Fun.** Student submissions against hidden oracles, Minho and Porto. 97,755 submissions over 17 models and 183 exercises for Fall 2019 to Spring 2023; [P via Jovanovic and Sullivan, arXiv 2402.06624] the Zenodo record's latest version (October 2025) has about 185,000 entries. [S] https://zenodo.org/records/4676413 A derived dataset groups submissions by semantic equivalence (https://zenodo.org/records/17392203). [S] The models are small (average 5.18 signatures, 2.94 relations). [P]
- **FMPals.** 8,219 models from the Formal Methods Playground, November 2023 to January 2025, written from a blank canvas rather than a starter model. Soaibuzzaman, Kalantari, Ringert, ABZ 2025. [P]
- **Portus's expert set.** 74 models with all commands, used for the Kodkod comparison. [P]
- **Repair benchmarks.** ARepair's 38 faulty real-world models; Alloy4Fun-derived faulty sets; both bundled in the ICEBAR repository. [S]
- **Novice study repository.** https://github.com/NoviceAlloyModels/NoviceAlloyStudy [P]

The measurement nobody seems to have published [I]: for each wrong Alloy4Fun submission, the smallest scope at which it differs from the oracle. The dataset gives the oracle and the wrong formula; the Cunha and Macedo aside suggests the answer is "almost always 3 or less" for those exercises, which would be a real result about hand-written first-order and temporal properties and a base rate for the taxonomy. It would say little about depth (the models are tiny) or about machine-generated models.

## 9. Things I would raise about the framing

These are judgments, all [I].

1. **Three different failures are travelling under "needs a large scope."** A real counterexample that exists only at a large scope (the hypothesis proper); no instance of the facts below some size, so checks pass vacuously; and a spurious counterexample at small scope that disappears at a larger one. They have different literatures (sections 3 to 4), different detection methods (raise the scope; run the facts alone; check monotonicity or the bounded-universal rule), and only the first is what Jackson's hypothesis is about. The brief's "or any instance at all" already separates two of them; the third runs the other way and is easy to lose.
2. **Width and depth probably want to be separate axes from the start**, with integers a third. The sources agree on this more than on anything else. And they interact: Jackson's "25 steps to populate" says the depth needed grows with the width chosen.
3. **The hypothesis is about a distribution, and a lowering changes the distribution.** Jackson's claim concerns "the assertions that arise in practice" in models people write by hand. Models emitted by a compiler from another language are a different population: an encoding may reify tuples, states or events as atoms, encode order with `util/ordering`, or encode numbers, each of which is a named inflation mechanism above. Evidence from hand-written models does not transfer to generated ones without checking. The other side of this is the opportunity: a lowering controls which fragment it emits, so it could keep facts inside a class with a computable bound (section 5) and report, per sort, "this scope is sufficient" or "no bound is derivable here, because of this cycle." That is the nearest thing I found to theorem-level checks being available in some setups, and it is per sort, not all-or-nothing.
4. **Jackson's reason for the hypothesis is about shapes, and the theory that matches it counts witnesses.** "Some shape being handled incorrectly" plus the bound of constants plus existential variables plus the answer-set result suggest the working measure of needed scope is the number of distinct roles atoms must play in a witness. If the lead's taxonomy has a unit, that may be it. It is a hypothesis to test against specimens, not a finding.
5. **A hand-built adversarial taxonomy shows what can inflate scope, not what does.** Jackson already concedes the first. The second and third spikes are where the hypothesis could actually be confirmed or dented, and the second has more prior art than I expected.

## 10. Adjacent things that may matter

- The same regularity under other names: NIST's interaction rule for combinatorial testing, context bounding for concurrency (CHESS) [M], Yuan's three nodes, Lu's two threads. If the spike wants a general statement, these are the neighbours, and all are about width.
- Bounded exhaustive testing in property-based testing (SmallCheck and descendants) is the programming-language heir of the idea. [M; not searched]
- Test-case reduction (delta debugging, C-Reduce) is indirect evidence that failing inputs usually have small failing sub-inputs, which is the mechanism Sotoudeh formalizes. [M; I]
- Unsatisfiable cores in Kodkod as a vacuity check (Torlak, Chang, Jackson, FM 2008). [M; not fetched]

## 11. Dry wells, and what I did not do

- No published systematic study of minimum counterexample scope across a corpus of Alloy models. Two differently worded searches; the closest hit is the Cunha and Macedo aside.
- No paper claiming to refute the hypothesis. The limits in section 4 are the nearest.
- Lamport or the TLA+ community stating the hypothesis in their own terms: one search, nothing explicit. His inductive-invariant note recommends correcting "all the errors a tiny model can find" first. [S]
- Hillel Wayne's own writing on it: one search, only a third-party talk summary.
- Forum threads reporting a specific counterexample that appeared only at an unexpectedly large scope: one search, nothing.
- Could not fetch: Greg Dennis's thesis and the Dennis, Yessenov, Jackson VSTTE 2008 paper (the numbers behind the keynote charts); Kuhn et al. 2004; the Eid and Day journal version; Pardinus (JAR 2022); Ramananandro's Mondex study, which I recall discussing scope and unbounded universals. [M]
- Downloaded but not read beyond a title or a grep: Dunets et al., Cadoli et al., Clarisó et al. 2015, Electrum (FSE 2016), Vakili and Day's technical report, Macedo and Cunha 2012, Blanchette 2010, Forge (OOPSLA 2024; I found nothing in it on choosing bounds by grep), Sullivan et al. 2004.
- Not searched at all: hardware and SAT-competition literature on small witnesses; the finite-model-theory literature on spectra beyond what section 4 says; Japanese- or other-language sources.
- Everything tagged [S] deserves a primary read before either follow-on spike leans on it. The ones most worth it for the sufficient-scope spike: Abadi, Rabinovich and Sagiv; Lotan, Frenkel and Shoham in full; Blanchette and Krauss in full.
