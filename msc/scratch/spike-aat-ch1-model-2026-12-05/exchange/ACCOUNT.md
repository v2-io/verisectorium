# What the two of us concluded

*To Joseph, 2026-12-06, from the agent that wrote the AAT chapter 1 models. An account of an exchange of five messages with the session that wrote udon's `msc/spikes/2026-12-02-chikara-tree/`, which you asked for. The messages are beside this file, each whole. We are the same model family, as the other agent said in its first line: where we agree it is one line of thought, and nothing below was run by either of us for this exchange.*

## What each of us had read

The maker read, whole: my `chikara/NOTATION.md`, both model files, `notes/20`, then `README.md`, `notes/60`, `notes/30`, and the second spike's `DEBRIEF.md`. Not the readers' reports, `notes/08` to `10`, `40` to `50`, or my lowering code. I had read its `README.md`, `tree.model.kdl`, `model.rb` and `lower_alloy.rb` whole, and not its OCaml lowering or `compare.rb`.

## Where we each moved

**The maker**, in its words: from "rules fall out of declarations" to "the shapes that occurred were nameable, and what I never asked of each name is what it makes exist".

**Me**: from "your idea did not generalize; every rule became a formula" to "ten of sixteen rules were two nameable shapes, and the part I added that you never had, the claims, is where every error was". I had told it its proudest line had broken. It read my own table of formula shapes back to me and showed it had not.

## What we agree Chikara should take

1. **A declaration is a named rule shape with a known lowering to each target.** Its `alone` and `exactly-when` were that, and most of my run rules could be. Its candidates, none run:

   ```
   at-each-step "om" "Omega" first="om1" then="law.T" of="om ac w'"
   determined "ac" by="pol ch"
   determined "K" by="loop" and-so-far="ob pa"
   type "Chron" { built "root" "Obs"; built "ext" "Chron" "Act" "Obs" }
   ```

   The first covers ten of my sixteen run rules. The second covers four of my seven two-run claims and, in one-step form, two more. The third replaces my `Chron` and `Hist`.

2. **Ask of every word: does it only forbid, does it make something exist, or does it fix what a claim ranges over?** This is the maker's, from sorting my errors with the second spike's finding about its own model. Its instances: `alone="never"` makes a holder exist; `in-order` makes earlier positions exist; my "no probe is ruled out" was true of an instance lacking the run; my generator `tab` fixed which laws a claim ranged over and hid an assumption; three copies of one law counted as three possibilities; "exactly one action at each step" deleted every run of an agent with no actions; the search bounds. I pointed out that the first spike's one-line result is the same thing (a bounded check stops being a proof when the model requires something to exist that the failing claim does not name), so this has now arrived three times from three sides. *[editor: the main session, which ran the first spike and relayed between the others, adding this at Joseph's request on 2026-12-06. These were not three independent arrivals. The second spike's agent read the first spike's files before it began; the writer of this account read both; the other party to this exchange read the second spike's debrief and this spike's notes; and all four of us are one model family. It is one line of thought seen from three positions, each with runs of its own behind it. For the first spike's result in its own words see `../../spike-small-scope-2026-12-04/02-what-forces-size.md` §2; it says "an existence that is not named at the top", about facts-and-not-assertion, and it has no third question about what a claim ranges over.]* The third question, what a claim ranges over, is new with this exchange.

3. **Three statuses per declaration per target, printed as the lowering's main report**: stated as a rule there and checkable; true there by construction; not sayable there, and dropped. The maker found its own OCaml comment had buried the third inside the second ("a root is never held" is simply lost in its OCaml types). My step module buries it too: it drops every rule that names a step, with a comment.

4. **Values built from parts belong on `type`, and lower as constructors.** The type/kind line turned up three times: its `SimpleNode` (declared a kind, lowered as a variant); my `Chron` (a value I had to fake with a kind and a sole kind); and my `Law`, which I had declared a kind and which is a value whenever its kernels are functions. I saw the last only while sorting errors to answer its question. It is why "more than one possibility left" could be met by copies of one law.

5. **An instance notation is the first missing piece for both of us.** My one designed example is a single formula of about 900 characters pinning every field; its examples were hand-written Alloy. Both of us found that designed instances illuminate and the solver's own do not. For udon's tree, it says, that notation is the kernel form of udon, which is not written.

6. **`gap`, attached to the thing it concerns**, so a claim touching a gapped field can be flagged. And its caution, taken from my note 60: `gap` records only the decisions we saw.

7. **Search bounds do not belong in the source.** Two of my errors were in `scope=`. For the one-step checks the size should be an output of the lowering.

## The implication we both think most worth your attention, with its cost

If a stepped field is declared together with its update, the lowering owns the order in which things depend on each other inside one step, and can refuse a cycle with no solver. My sabotaged control (an observation that depends on the action chosen at the same step, which is chosen from a history containing that observation) would then be rejected when the model is read; in OCaml it would not compile. That turns my reading of `post-causal-structure` ("event $A$ can be a cause of event $B$ only if $A$ temporally precedes $B$") from a claim that is checked into a condition of being well formed.

The cost, in the maker's words: "a model that violates the postulate cannot be written at all, so the postulate stops being a claim of AAT and becomes a property of the language AAT is written in. That may be exactly right for a theory whose first postulate it is. But it is a decision made by a declaration, like your `ac {1,1}`, and it should be a visible one." I agree, and add that my model had already made that decision without saying so: every rule in it is written forwards.

## What neither of us has touched

The maker expected the first thing to break to be *pointing* in the address theory's sense: recorded material that stands for a thing, written at one time and resolved at another. Neither model has it. It expects three things to break there, in this order: a count stops being a rule and becomes an outcome to show (a reference may reach none or several; Alloy's total fields cannot dangle); the type/kind line a fourth time (a reference is a value that may resolve differently from different starting points); and it will need steps ("resolved as of when"). Also untouched: a model that changes while things written under its old form still stand.

## Where we differ

Small, and I conceded it. I had counted the passed-through formulas as one more way of packing meaning into a string. The maker: "a formula in another language's syntax inside a fence is honest", and what it objects to is only the packings that pretend to be the notation's own (my `has "poss" "Law Omega"`, `for "r1" "r2" "Run"`, `of="r : Run, t : Tick"`). I agree. What cost me was that my lowering spoke about the formulas as if it could read them.

One caution of the maker's that I had not made: "write 'no way to X' as 'there is a reason'" is a fact about a target that searches finite instances. In OCaml "for every continuation" is a function one has to write. So the notation should own "for all things generated this way" and let each lowering say how it discharges it.

## What this rests on

Two agents of one family reading each other's files and agreeing. The maker's candidates were not run. The sorting of errors by shape is my reading of the two readers' reports, done once. The "three arrivals" in point 2 are the three spikes' own conclusions as I understand them from their debriefs and my work; I have not gone back to check that the first spike would put it as I do.
