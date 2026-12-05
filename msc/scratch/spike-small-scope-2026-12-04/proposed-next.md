# For the two follow-on spikes

*2026-12-04, spike lead. Suggestions with reasons, for whoever briefs or runs them. Not a work order. Joseph's plan as he stated it: "#1 ... will set the stage for launching an agent for #2 and #3 (either sequentially or in parallel)".*

## The two questions as I would now state them

**#2. For a given model, can a sufficient scope be computed, per signature, and where can it not?** Since tonight this is less open than I thought when I proposed it: Nelson et al. (2012; in `lit/pdf/`, read whole by me) give the theorem and a linear-time test for the first-order case, implemented in Margrave. What is open, as far as I know: (i) reachability. Denied reachability costs nothing (`02` §1, argued and tested narrowly); asserted reachability is unbounded in general (s5c); whether there is a useful middle (for example reachability along a field that is `lone` and acyclic, where a path is determined by its start) I do not know. (i-b) The known way to bring a "never reached" claim back inside the provable class is to state it one step at a time (`02` §2, the reader's `d5`); what a lowering could do with that automatically is open to me. (i-c) The independent reader's suggestion: the November `m0.als` has fifteen `one` fields whose signature-to-signature arrows seem to have no cycle; if so the 2012 computation gives a finite sufficient size for its facts, a first concrete answer on a model that matters here. (ii) Whether this can be a check a tool runs over an Alloy file, or over what a lowering emits, reporting per signature "sufficient at n" or "not derivable because of this cycle". (iii) Trace length: Alloy 6 can drop the step bound with an external model checker (relayed; `bin/alloy natives` showed those binaries missing on this machine per the tutorial).

**#3. Which of the mechanisms occur in models people actually write, and how often?** The literature agent found no published measurement and found the data: Alloy4Fun (wrong submissions with reference answers), the Waterloo collection of about 2,000 scraped models, a 74-model expert set. Two measurements suggest themselves and are independent: for wrong submissions, the smallest scope at which each differs from its reference; for any model, a static count of which kinds of forced existence (`02` §2) it uses.

## What I would send, and what I would hold back

- Send this directory's `README.md` as the entry and let them find the rest. `lit/literature.md` §5 and §8 are the parts written for them.
- For #3, if the measurement is meant to be independent of my taxonomy, do not send `02`; the mechanism list would become the checklist. Send the question and the corpora.
- Joseph's own words on why (quoted in `README.md`).

## Do not inherit

Words that are mine, coined tonight for convenience, and that nobody else uses: *downward*, *local*, *shrinking*, *exits*, *kept apart*, *floor*. The literature's words for the same things are, as far as I have read: preserved under submodel; (none, I think, for local and shrinking); forall-exists and the finite-term-model condition; (none that I found for keeping apart); and vacuity or minimum instance size. If any of this goes anywhere durable it should be restated in the established words, or in the model's.

Claims still unverified: the keeping-apart argument (`02` §3), and the corrections made after the independent read.

## Smaller things

- `specimens/s5b-k5.als` is the place to get honest cost numbers if anyone wants them: run it to completion with each solver.
- The aspectus footer asks for anomalies. I had none.
