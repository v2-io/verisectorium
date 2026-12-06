// The model below the dashed line is `software-abstractions-book/chapter2/addressBook3b.als` from
// https://github.com/AlloyTools/models (commit 969f5f8, Apache License 2.0), which distributes the models of
// Daniel Jackson's "Software Abstractions". Changed only so that Alloy 6 parses it: every prime in an identifier
// (b') is written as a double quote (b"). Its commands are kept; five commands are appended at the end.
//
// What it shows. The file says of `check addLocal for 3 but 2 Book`: "This should not find any counterexample."
// At that scope none is found. With three books one is. The book itself (section 2.3, fig. 2.13) shows this
// assertion failing in the version of the model without traces, and decides the behaviour is reasonable. This
// version adds an ordering on Book and the fact that the first book is empty. `util/ordering` makes the scope of
// Book exact, so "2 Book" now means "the empty first book and the one after it", and the failing shape needs a
// non-empty book before the add. The scope was carried over from the earlier version and stopped being enough.
//
//   alloy exec -f -s glucose -c '*' b1-addressbook3b-addlocal.als     (Alloy 6.2.0, observed 2026-12-05)
//     check addLocal for 3 but 2 Book   UNSAT   (as distributed)
//     check addLocal for 3 but 3 Book   SAT
//     check addLocal for 4 but 2 Book   UNSAT
//     check addLocal for 8 but 2 Book   UNSAT
//     check addLocal for 2 but 3 Book   UNSAT
//     check addLocal for 1 but 3 Book   UNSAT
// The unmodified file (primes intact) under Alloy 5.1.0 gives the same for the first two: `for 3 but 2 Book`
// unsatisfiable, `for 3 but 3 Book` an instance.
// ------------------------------------------------------------------------------------------------------------
module tour/addressBook3b ----- Page 26

open util/ordering [Book] as BookOrder

abstract sig Target { }
sig Addr extends Target { }
abstract sig Name extends Target { }

sig Alias, Group extends Name { }

sig Book {
	names: set Name,
	addr: names->some Target
} {
	no n: Name | n in n.^addr
	all a: Alias | lone a.addr
}

pred add [b, b": Book, n: Name, t: Target] { b".addr = b.addr + n->t }
pred del [b, b": Book, n: Name, t: Target] { b".addr = b.addr - n->t }
fun lookup [b: Book, n: Name] : set Addr { n.^(b.addr) & Addr }

pred init [b: Book]  { no b.addr }

fact traces {
	init [first]
	all b: Book-last |
	  let b" = b.next |
	    some n: Name, t: Target |
	      add [b, b", n, t] or del [b, b", n, t]
}

------------------------------------------------------

assert delUndoesAdd {
	all b, b", b"": Book, n: Name, t: Target |
		no n.(b.addr) and add [b, b", n, t] and del [b", b"", n, t]
		implies
		b.addr = b"".addr
}

// This should not find any counterexample.
check delUndoesAdd for 3

------------------------------------------------------

assert addIdempotent {
	all b, b", b"": Book, n: Name, t: Target |
		add [b, b", n, t] and add [b", b"", n, t]
		implies
		b".addr = b"".addr
}

// This should not find any counterexample.
check addIdempotent for 3

------------------------------------------------------

assert addLocal {
	all b, b": Book, n, n": Name, t: Target |
		add [b, b", n, t] and n != n"
		implies
		lookup [b, n"] = lookup [b", n"]
}

// This should not find any counterexample.
check addLocal for 3 but 2 Book

------------------------------------------------------

assert lookupYields {
	all b: Book, n: b.names | some lookup [b,n]
}

// This shows a counterexample similar to Fig 2.16
check lookupYields for 3 but 4 Book

// ---- appended for this spike ----
check addLocal for 3 but 3 Book
check addLocal for 4 but 2 Book
check addLocal for 8 but 2 Book
check addLocal for 2 but 3 Book
check addLocal for 1 but 3 Book
