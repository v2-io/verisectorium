# Spike: how large a scope do real errors in real Alloy models need?

*Started 2026-12-05. Status: in progress; this file is rewritten as results land. The third of three spikes on Jackson's small scope hypothesis; the first is in `../spike-small-scope-2026-12-04/`, whose `briefs/spike-3-sent.txt` is the brief this answers.*

## Where things are

- `notes/00-before-data.md`: the measurement design and my guesses, written before any data.
- `notes/01-log.md`: running log, appended as things happen.
- `scripts/`: everything needed to re-run. `Drv2.java` is a worker on the Alloy 6.2 jar; `pool.py` runs requests over a pool of workers with a per-request timeout.
- `runs/`: result tables (committed). `runs/raw/` and `data/` are ignored by git: raw solver output, and downloaded datasets that are other people's work.

## Not yet written

Findings, debrief, the comparison with the first spike's taxonomy.
