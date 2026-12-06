# Spike: what makes a bounded check need a large scope

*2026-12-04. Done by the main session (Claude Fable 5.2) for Joseph, with one background agent for the literature. Scratch: nothing here is part of core, an independent agent read it the same evening (`de-novo-feedback-1.md`, its own runs in `de-novo-1/`) and the files were corrected afterwards (`08-corrections-after-the-independent-read.md`); the corrections have been read by nobody but their maker.*

## The ask

Joseph, 2026-12-04, on Jackson's small scope hypothesis: "do a full spike that starts with literature review ... and then your own math work and/or proofs of concept to discover whether or not mechanisms can be discovered, realizable with Alloy, that require (high) minimal scope runs in order for checks to be found ... my first question for you to ponder is, though, whether this is even a useful question to ask-- or what a better-formed question to spike might be?"

My answer to the first question was that existence is already conceded by Jackson (p. 146: "One can construct an invalid assertion whose smallest counterexample is just beyond any given scope") and that three better questions sit behind it. Joseph's reply: "It is just an open ended research question on the surface, a way to get more tacit knowledge about Alloy's mechanisms second, a way to potentially get theorem-level checks in some setups if possible, and as possible relevance for verisectorium or Chikara ... I vote you go ahead ... with spike #1, which will set the stage for launching an agent for #2 and #3."

Spike #1, this directory: **for each way a model can depart from the case where Jackson's reason is exactly right, build a minimal Alloy specimen and measure the smallest scope it forces.** #2 (can a sufficient scope be computed for a given model) and #3 (which mechanisms occur in real models) are not done here; `proposed-next.md` has what I would hand them.

## Read in this order

1. `DEBRIEF.md`: to Joseph. What was found.
2. `02-what-forces-size.md`: the findings with what each rests on.
3. `de-novo-feedback-1.md`, then `08-corrections-after-the-independent-read.md`.
4. `05-what-the-guesses-came-to.md` beside `00-guesses-before-running.md`: what I expected and where I was wrong.
5. `lit/literature.md`: the literature agent's report, every claim tagged by how it was read. Its 42 PDFs are in `lit/pdf/` on this machine and are not committed (the remote is public and they are other people's papers); the report gives a URL for each.
6. `01-neighborhood.md`: what this repository and `~/src/alloy-tutorial` already held.
7. `proposed-next.md`: for the follow-on spikes.

## What exists

- `specimens/*.als`: eighteen small models, each with named commands. `./run.sh <stem>` runs one with glucose and writes the whole output to `runs/<stem>.log` and found instances to `runs/out-<stem>/`.
- `fuzz.py`, `fuzz_expr.py`: random-model tests of the baseline claim. Tallies are in `runs/fuzz-*.txt`. The generated models and their logs (one `.als` and one `.log` each, in `runs/fuzz/`) are on this machine and not committed; the generators are seeded, and the arm, count and seed in each tally's last line reproduce them (three tallies lack that line; `08` gives their commands).
- Alloy 6.2.0 from Homebrew (`alloy` on the path).

`specimens/s5b-k5.als` (five bits) finished after the first write-up: a counterexample at 32 numbers, none at 31, 730 seconds for the file with glucose.
