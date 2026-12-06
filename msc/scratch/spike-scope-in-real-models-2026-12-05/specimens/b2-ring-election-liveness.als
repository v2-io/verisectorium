// The model below the dashed line is `software-abstractions-book/chapter6/ringElection2.als` from
// https://github.com/AlloyTools/models (commit 969f5f8, Apache License 2.0): Chang and Roberts leader election in
// a ring, from Daniel Jackson's "Software Abstractions", section 6.1. Changed only so that Alloy 6 parses it
// (primes in identifiers written as double quotes). Six commands are appended at the end.
//
// What it shows. `AtLeastOneElected` says: if the protocol keeps making progress, somebody is elected at some
// time. Time is an ordered signature, so "N Time" is exactly N instants, and the claim can only be about what
// happens within them. With too few instants it FAILS, not because the protocol is wrong but because the
// election has not finished yet; with enough it passes. The number that is enough grows with the ring:
//
//   alloy exec -f -s glucose -c '*' b2-ring-election-liveness.als     (Alloy 6.2.0, observed 2026-12-05)
//     check AtLeastOneElected for 3 Process, 6 Time    SAT  (a "counterexample")
//     check AtLeastOneElected for 3 Process, 7 Time    UNSAT (as distributed)
//     check AtLeastOneElected for 3 Process, 8 Time    UNSAT
//     check AtLeastOneElected for 4 Process, 8 Time    SAT
//     check AtLeastOneElected for 4 Process, 9 Time    SAT
//     check AtLeastOneElected for 4 Process, 10 Time   SAT
//     check AtLeastOneElected for 4 Process, 11 Time   UNSAT
//
// So raising every scope by one (4 Process, 8 Time) turns a passing check into a failing one. Here a LARGER
// scope in one signature produces a false alarm unless another signature's scope is raised by more.
// ------------------------------------------------------------------------------------------------------------
module chapter6/ringElection2 --- the final version (as depicted in Fig 6.1)

open util/ordering[Time] as TO
open util/ordering[Process] as PO

sig Time {}

sig Process {
	succ: Process,
	toSend: Process -> Time,
	elected: set Time
	}

fact ring {
	all p: Process | Process in p.^succ
	}

pred init [t: Time] {
	all p: Process | p.toSend.t = p
	}

pred step [t, t": Time, p: Process] {
	let from = p.toSend, to = p.succ.toSend |
		some id: from.t {
			from.t" = from.t - id
			to.t" = to.t + (id - p.succ.prevs)
		}
	}

fact defineElected {
	no elected.first
	all t: Time-first | elected.t = {p: Process | p in p.toSend.t - p.toSend.(t.prev)}
	}

fact traces {
	init [first]
	all t: Time-last |
		let t" = t.next |
			all p: Process |
				step [t, t", p] or step [t, t", succ.p] or skip [t, t", p]
	}

pred skip [t, t": Time, p: Process] {
	p.toSend.t = p.toSend.t"
	}

pred show { some elected }
run show for 3 Process, 4 Time
// This generates an instance similar to Fig 6.4

assert AtMostOneElected { lone elected.Time }
check AtMostOneElected for 3 Process, 7 Time
// This should not find any counterexample

pred progress  {
	all t: Time - TO/last |
		let t" = TO/next [t] |
			some Process.toSend.t => some p: Process | not skip [t, t", p]
	}

assert AtLeastOneElected { progress => some elected.Time }
check AtLeastOneElected for 3 Process, 7 Time
// This should not find any counterexample

pred looplessPath { no disj t, t": Time | toSend.t = toSend.t" }

// This produces an instance
run looplessPath for 3 Process, 12 Time

// This does not produce an instance
run looplessPath for 3 Process, 13 Time

// Therefore, we can conclude that a scope of 12 for Time is
// sufficient to reach all states of the protocol for a three-node ring.

// ---- appended for this spike ----
check AtLeastOneElected for 3 Process, 6 Time
check AtLeastOneElected for 3 Process, 8 Time
check AtLeastOneElected for 4 Process, 8 Time
check AtLeastOneElected for 4 Process, 9 Time
check AtLeastOneElected for 4 Process, 10 Time
check AtLeastOneElected for 4 Process, 11 Time
