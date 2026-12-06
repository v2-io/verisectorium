# Spike: a model of AAT chapter 1, its checks, and which of them can be proofs

*2026-12-05. Done by an agent (Claude Fable 5.2) launched by the main session, for Joseph. The fourth of the spikes on Jackson's small scope hypothesis; the brief is `../spike-small-scope-2026-12-04/briefs/spike-4-sent.txt`. Scratch: nothing here is part of core, and nothing was written outside this directory. Status of independent reading is at the foot.*

## The ask

From the brief: "Model the opening of ASF's first volume as he describes, write the checks such a model should carry, and then ask of each check whether it can be a proof and at what size." Joseph's words behind it: "taking any of the ASF formal claims (probably starting with the first outline in segment order) and model it first (either Chikara or straight to Alloy)-- since that will be a working model for us with a lot more depth." And, arriving as the work began: "my preference is Chikara, evolving the throw-away syntax and semantics as needed as long as it can still lower to something meaningful, unless it has a good reason not to".

The opening taken: the seven segments of chapter 1 of `~/src/arch/asf/01-aat-core/` ("The Coupled Loop: Ontology and Scope"), each read whole.

## What was found, in six lines

1. Chapter 1 can be written in a grown version of udon's throwaway notation and lowered to Alloy. It needed three things the notation did not have (maps of several arguments, steps, formulas) and the formulas stayed Alloy's. Two model files, 28 claims and 18 examples between them.
2. **Everything in the first five segments that is a claim about every step is a proof at a small size**: stated once as an `always` claim, the lowering writes a one-step form whose rules only forbid, computes the size at which it is exact, and Alloy finds nothing there. (The size argument is mine and unread: `notes/30`.)
3. **The adaptive scope has an exact relational reading when every kernel is a function, and a one-sided one otherwise**: "in" means some possible future rules out a (law, state) pair the history leaves possible. Learning that only reweights (a coin of unknown bias, Dirichlet rows, a Kalman filter) is in the segment's scope and invisible to this model. (Argued from the segment's item (h′): `notes/10`.)
4. The segment's membership items (a), (d), (e), (f), (g), condition 2, the tabular case of (c), and the housing result's twin all came out as the segment says, on every loop of up to 3 states, laws, actions and observations over 3 steps. These are bounded checks. A handful have one-step forms that carry the weight; the rest could have them if the notation could say that one thing unfolds beside another.
5. The model found five places where the text needs a decision or a word: see `notes/50-what-the-model-found-in-the-text.md`. The two with content: `scope-agency`'s condition 4 as written and its Discussion's "the agency scope is thus …" draw two different boundaries, and `post-causal-structure` sides with the first; and "nominal agent" is strictly wider than "zero coupling", where a Working Note says they are equal.
6. Alloy 6.2.0 hangs on a field declared with three or more arrows and a count on the last. Found by bisection; the lowering works around it.

## Read in this order

1. `DEBRIEF.md`: to Joseph, with the notation and the Alloy beside each point.
2. `notes/40-the-checks.md`: every check, where in the text it comes from, what it was lowered to, its result, and whether that result is a proof and at what size.
3. `notes/50-what-the-model-found-in-the-text.md`.
4. `notes/10-the-relational-reading-of-the-adaptive-scope.md`, then `notes/30-when-a-step-check-is-a-proof.md`: the two arguments everything leans on. Both are mine and unread by anyone else.
5. `notes/20-what-the-notation-needed.md` and `chikara/NOTATION.md`.
6. `notes/05-what-the-guesses-came-to.md` beside `notes/00-reading-and-guesses.md`.
7. `notes/60-as-an-instrument.md`: Joseph's later question, how well the modeling illuminates the theory apart from what it proves. A firsthand account.

## What exists

- `chikara/loop.model.kdl`: the loop with chance written out (law, chronica, policy, run), from `def-agent-environment`, `def-action-transition`, `def-observation-function`, `def-chronica`, `post-causal-structure`.
- `chikara/scope.model.kdl`: the two scopes in the "what is still possible" reading, from `scope-adaptive-system`, `scope-agency`, and the coupling strengths of `post-causal-structure`.
- `chikara/*-sab*.model.kdl`: three sabotaged copies, as controls.
- `chikara/model2.rb`, `chikara/lower2_alloy.rb`: the reader and the lowering. `chikara/NOTATION.md` says what each word means. `chikara/orig/` is udon's spike of 2026-12-02, copied unchanged.
- `gen/`: what the lowering wrote. For each model, `<name>.trace.als` (whole runs), `<name>.step.als` (one step at a time), `<name>.report.txt`.
- `./run.sh <stem> [trace|step] [seconds]` lowers and runs every command, each on its own under a time limit. One line per command in `runs/<module>.txt`; solver output in `runs/<module>.log`; instances under `runs/out-<module>/` (on this machine, not committed).
- `./complete22.sh`: the scope model's "… implies not In" claims at a size where the number of steps is enough to be complete (see `notes/40`).
- Alloy 6.2.0 from Homebrew, glucose, Ruby 4.0 with the `kdl` gem.

## What was not done

- Probabilities. See point 3.
- The averaged predicate, and the agent's own conduct before the time of assessment (the model has the pointwise predicate at one run's history).
- One-step forms for the claims about `In`.
- A lowering to OCaml. The declarations could be lowered; the rules and claims are Alloy text (`notes/20`).
- Chapter 2 onward. I read none of it.
- A reader of the generated Alloy other than Alloy.

## Status at the foot

*(filled in as readers report)*
