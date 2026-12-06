-- A one-step check must not be lowered through Alloy 6 time. A behaviour has to close into a loop within the
-- step bound; the step A to B lies on no two-state loop, so at 2 steps the failing step is simply absent.
-- State D loops on itself, so run {} at 2 steps succeeds and does not warn of this.
-- (Found by the cross-family audit of 2026-12-06; rerun here.)
abstract sig State {}
one sig A, B, C, D extends State {}
var one sig cur in State {}
pred step { (cur = A => cur' = B) and (cur = B => cur' = C) and (cur = C => cur' = A) and (cur = D => cur' = D) }
fact { always step }
assert indStep { (cur != B) implies (cur' != B) }
any2:  run {} for 2 steps
ind2:  check indStep for 2 steps
ind3:  check indStep for 3 steps
