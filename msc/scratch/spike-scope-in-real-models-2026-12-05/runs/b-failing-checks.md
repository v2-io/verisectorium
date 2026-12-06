# Checks that fail at their authored scope in the expert and benchmark models, shrunk

*80 failing checks after counting identical files once. Shrinking lowers one scope number at a time (the overall number, then each per-signature number in written order) while the check still fails, and repeats until nothing lowers; the result is a local minimum, not proved global. "time" is the largest scope of a signature that stands for time or state by its name; "other" is the largest remaining atom scope, including the overall number when it is still in the command. "atoms" is the number of atoms in top-level signatures in the instance Alloy returned at the shrunk scope, which includes every `one sig` and so can be far larger than any scope number. Flags: E = the command says `expect 1` (the author expects a counterexample); B = the check is named Bad...; L = an eventuality by its name, whose failure at a short time scope is the trace ending and not an error; Z = written with an overall scope of 0. Built by `scripts/b_shrink_table.py` from `runs/b-table.jsonl`.*

| family | model | check | flags | authored | shrunk | time: authored → shrunk | other: authored → shrunk | atoms |
|---|---|---|---|---|---|---|---|---|
| ARepair faulty models | realbugs/addrFaulty.als | lookupEndsInAddr |  | 4 | 1 | - → - | 4 → 1 | 2 |
| ARepair faulty models | realbugs/bemplFaulty.als | no_thief_in_seclab |  | default | 1 | - → - | 3 → 1 | 3 |
| ARepair faulty models | realbugs/gradeFaulty.als | NoOneCanGradeTheirOwnAssignment |  | default | 2 | - → - | 3 → 2 | 6 |
| ARepair faulty models | realbugs/otherFaulty.als | no_thief_in_seclab |  | default | 3 | - → - | 3 → 3 | 5 |
| OLAPUsagePrefs | OLAPUsagePrefs/OLAPUsagePrefs.als | CheckRules |  | 8 but 4 Table, exactly 5 Field, exactly 32 SubsetFields | 0 but 1 Table, exactly 2 Field, exactly 0 SubsetFields | - → - | 32 → 2 | 8 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_1_0.als | hippocratic |  | 6 but 2 State | 4 but 2 State | 2 → 2 | 6 → 4 | 29 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_2_0.als | hippocratic |  | 4 but 2 State | 4 but 2 State | 2 → 2 | 4 → 4 | 27 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_3_0.als | deterministic_export |  | 3 but 3 ORCID, 1 PTCris, 5 Output | 0 but 3 ORCID, 1 PTCris, 0 Output | - → - | 5 → 3 | 37 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_3_0.als | export_incorrect |  | 1 but 2 ORCID, 1 PTCris, 3 Output | 0 but 2 ORCID, 1 PTCris, 0 Output | - → - | 3 → 2 | 36 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_4_0.als | deterministic_export |  | 3 but 3 ORCID, 1 PTCris, 5 Output | 0 but 3 ORCID, 1 PTCris, 0 Output | - → - | 5 → 3 | 44 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_4_0.als | export_incorrect |  | 1 but 2 ORCID, 1 PTCris, 3 Output | 0 but 2 ORCID, 1 PTCris, 0 Output | - → - | 3 → 2 | 43 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_4_3.als | hippocratic_import |  | 7 but 1 ORCID, 2 PTCris, 5 Work, 5 Production, 3 Notification, 3 Group | 0 but 1 ORCID, 2 PTCris, 5 Work, 5 Production, 3 Notification, 3 Group | - → - | 7 → 5 | 45 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_4_3.als | deterministic_export |  | 7 but 3 ORCID, 1 PTCris, 5 Work, 4 Production, 3 Notification, 3 Group | 0 but 3 ORCID, 1 PTCris, 0 Work, 0 Production, 0 Notification, 0 Group | - → - | 7 → 3 | 43 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_4_3.als | deterministic_sync |  | 8 but 3 ORCID, 3 PTCris, 6 Work, 6 Production, 4 Notification, 4 Group | 0 but 3 ORCID, 3 PTCris, 0 Work, 0 Production, 0 Notification, 0 Group | - → - | 8 → 3 | 45 |
| PTCRIS synchronisation | PTCRISync/ptcris_v0_4_3.als | export_incorrect |  | 3 but 2 ORCID, 1 PTCris, 3 Work, 3 Production, 3 Notification, 2 Group | 0 but 2 ORCID, 1 PTCris, 0 Work, 0 Production, 0 Notification, 0 Group | - → - | 3 → 2 | 42 |
| address book | chapter2/addressBook1g.als | delUndoesAdd |  | 3 | 2 | - → - | 3 → 2 | 5 |
| address book | chapter2/addressBook2e.als | addLocal |  | 3 but 2 Book | 3 but 2 Book | - → - | 3 → 3 | 5 |
| address book | chapter2/addressBook2e.als | lookupYields |  | 4 but 1 Book | 2 but 1 Book | - → - | 4 → 2 | 3 |
| address book | chapter2/addressBook3b.als | lookupYields |  | 3 but 4 Book | 2 but 2 Book | - → - | 4 → 2 | 5 |
| address book | chapter2/addressBook3c.als | lookupYields |  | 3 but 4 Book | 3 but 4 Book | - → - | 4 → 4 | 8 |
| address book | chapter5/addressBook.als | addLocal |  | 3 but 2 Book | 3 but 2 Book | - → - | 3 → 3 | 5 |
| birthday | books/birthday.als | DelIsUndo | E | 3 but 2 BirthdayBook expect 1 | 1 but 2 BirthdayBook expect 1 | - → - | 3 → 2 | 4 |
| chord | distributed-hashtable/chord.als | FPisActive | E | 3 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 3 → 2 | 7 |
| chord | distributed-hashtable/chord.als | SameFP | E | 3 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 3 → 2 | 7 |
| chord | distributed-hashtable/chord.als | FindSuccessorWorks | E | 3 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 3 → 2 | 6 |
| chordbugmodel | distributed-hashtable/chordbugmodel.als | StrongerFindSuccessorWorks | E | 4 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 4 → 2 | 7 |
| closure | appendixA/closure.als | Equivalence |  | 3 | 0 | - → - | 3 → 0 | 0 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | O1 | EZ | 0 but 5 State, 5 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 5 → 2 | 0 → 0 | 27 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | T1 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 6 State, 6 Event expect 1 | 9 → 6 | 0 → 0 | 35 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | X1 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 7 State, 7 Event expect 1 | 9 → 7 | 0 → 0 | 37 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | EO1 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | A1 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | A1"" | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | E2 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | O2 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | X2 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 7 State, 7 Event expect 1 | 9 → 7 | 0 → 0 | 37 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | EO2 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | A2 | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | E3a | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | O3a | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | T3a | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 9 State, 9 Event expect 1 | 9 → 9 | 0 → 0 | 41 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | X3a | Z | 0 but 9 State, 9 Event | 0 but 9 State, 9 Event | 9 → 9 | 0 → 0 | 41 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | EO3a | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| elevator product line | ElevatorSPL/elevator_spl_events.als | A3a | EZ | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| file_system | file-system/file_system.als | check$1 | E | 5 expect 1 | 2 expect 1 | - → - | 5 → 2 | 6 |
| filesystem | chapter4/filesystem.als | RootTop |  | default | 0 | - → - | 3 → 0 | 1 |
| firewire | firewire/firewire.als | OneEventuallyElected | EL | 7 Op, 2 Msg, 3 Node, 6 Link, 3 Queue, 9 State expect 1 | 0 Op, 0 Msg, 1 Node, 0 Link, 0 Queue, 1 State expect 1 | 9 → 1 | 7 → 1 | 12 |
| fm2cfs | FM2CF/fm2cfs.als | R_1_good |  | exactly 3 Class1, exactly 3 Class2, exactly 4 Feature, exactly 4 String | exactly 0 Class1, exactly 0 Class2, exactly 1 Feature, exactly 1 String | - → - | 4 → 1 | 1 |
| fm2cfs | FM2CF/fm2cfs.als | check$8 |  | exactly 0 Class1, exactly 0 Class2, exactly 1 Feature, exactly 10 String | exactly 0 Class1, exactly 0 Class2, exactly 1 Feature, exactly 1 String | - → - | 10 → 1 | 1 |
| hotel locking | HotelLocking/HotelVar.als | BadSafety | B | 5 but 20 Time | 3 but 5 Time | 20 → 5 | 5 → 3 | 14 |
| hotel locking | HotelLocking_fixcfg/hotel_s1.als | BadSafety | BZ | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 18 |
| hotel locking | HotelLocking_fixcfg/hotel_s2.als | BadSafety | BZ | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 20 |
| hotel locking | HotelLocking_fixcfg/hotel_s3.als | BadSafety | BZ | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 20 |
| hotel locking | HotelLocking_fixcfg/hotel_s4.als | BadSafety | BZ | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 17 |
| hotel locking | HotelLocking_fixcfg/hotel_s5.als | BadSafety | BZ | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 19 |
| hotel locking | appendixE/p300-hotel.als | NoIntruder |  | 3 but 6 Time, 1 Room, 2 Guest | 2 but 6 Time, 1 Room, 2 Guest | 6 → 6 | 3 → 2 | 15 |
| hotel locking | appendixE/p303-hotel.als | NoIntruder |  | 4 but 7 Time, 1 Room, 2 Guest | 4 but 7 Time, 1 Room, 2 Guest | 7 → 7 | 4 → 4 | 20 |
| hotel locking | chapter6/hotel1.als | NoBadEntry | B | 3 but 2 Room, 2 Guest, 5 Time | 3 but 1 Room, 2 Guest, 5 Time | 5 → 5 | 3 → 3 | 14 |
| hotel locking | chapter6/hotel2.als | NoBadEntry | B | 3 but 2 Room, 2 Guest, 5 Time | 3 but 1 Room, 2 Guest, 5 Time | 5 → 5 | 3 → 3 | 14 |
| hotel locking | chapter6/hotel2.als | NoBadEntry | B | 3 but 3 Room, 3 Guest, 7 Time | 3 but 1 Room, 2 Guest, 5 Time | 7 → 5 | 3 → 3 | 14 |
| hotel locking | chapter6/hotel2.als | NoBadEntry | B | 5 but 3 Room, 3 Guest, 9 Time | 3 but 1 Room, 2 Guest, 5 Time | 9 → 5 | 5 → 3 | 14 |
| hotel locking | chapter6/hotel3.als | NoBadEntry | B | 5 but 3 Room, 3 Guest, 5 Time, 4 Event | 3 but 1 Room, 2 Guest, 5 Time, 4 Event | 5 → 5 | 5 → 3 | 18 |
| mesh subdivision | 3zltn65gds66b6f4q3lvbtgdkb6snmuu-alloy/fullsub.als | SameFinalStates |  | 6 int, 2 Mesh, 3 Triangle, 5 Vertex, 12 State, 6 F, 6 S | 6 int, 0 Mesh, 2 Triangle, 4 Vertex, 0 State, 6 F, 6 S | 12 → 0 | 6 → 6 | 28 |
| mesh subdivision | 3zltn65gds66b6f4q3lvbtgdkb6snmuu-alloy/fullsub.als | SameFinalStates3 |  | 6 int, 2 Mesh, 2 Triangle, 4 Vertex, 12 State, 6 F, 6 S | 6 int, 0 Mesh, 2 Triangle, 4 Vertex, 0 State, 6 F, 6 S | 12 → 0 | 6 → 6 | 28 |
| mesh subdivision | 3zltn65gds66b6f4q3lvbtgdkb6snmuu-alloy/fullsub.als | SameFinalStates4 |  | 6 int, 2 Mesh, 2 Triangle, 4 Vertex, 12 State, 6 F, 6 S | 6 int, 0 Mesh, 2 Triangle, 4 Vertex, 0 State, 6 F, 6 S | 12 → 0 | 6 → 6 | 28 |
| origin-tracking | jackson-cacm-2019/origin-tracking.als | check$2 |  | 5 | 5 | - → - | 5 → 5 | 10 |
| paragraph-numbering | typography/paragraph-numbering.als | AddNeverReduces | E | 5 expect 1 | 2 expect 1 | - → - | 5 → 2 | 5 |
| philosophers | logic/philosophers.als | Liveliness |  | 15 but 4 int, exactly 4 P, 4 Fork | 2 but 4 int, exactly 1 P, 1 Fork | - → - | 15 → 2 | 5 |
| railway | transport/railway.als | PolicyWorks | E | 2 Train, 1 GateState, 2 TrainState, 4 Seg expect 1 | 2 Train, 1 GateState, 2 TrainState, 4 Seg expect 1 | 2 → 2 | 4 → 4 | 9 |
| redblacktree | RedBlackTree/redblacktree.als | check$2 |  | 2 but 5 int, exactly 10 Node | 0 but 5 int, exactly 3 Node | - → - | 10 → 3 | 6 |
| ring election | RingLeader/ring.als | BadLiveness | BL | 3 but 10 Time | 1 but 0 Time | 10 → 0 | 3 → 1 | 5 |
| ring election | chapter6/ringElection1.als | AtLeastOneElected | L | 3 Process, 7 Time | 1 Process, 1 Time | 7 → 1 | 3 → 1 | 4 |
| sets1 | chapter5/sets1.als | Closed |  | default | 2 | - → - | 3 → 2 | 4 |
| span_tree | SpanningTree/span_tree.als | BadLiveness | BL | 3 but 10 State | 2 but 1 State | 10 → 1 | 3 → 2 | 7 |
| stable-orient-ring | ring-orientation/stable-orient-ring.als | Closure | E | 1 but 2 Tick, 2 Bool, 3 Process expect 1 | 0 but 2 Tick, 0 Bool, 3 Process expect 1 | 2 → 2 | 3 → 3 | 8 |
| syllogism | syllogism/syllogism.als | check$2 |  | 5 Men | 1 Men | - → - | 5 → 1 | 2 |
| textbookSnapshotIsolation | 7d25ioxqmue65lp6ntzz735gpbg4fmgq-amazon-snapshot-spec/textbookSnapshotIsolation.als | check$1 |  | 2 but 13 Time, 3 TxnId, 2 Key | 0 but 13 Time, 3 TxnId, 2 Key | 13 → 13 | 3 → 3 | 20 |
| view-backing | mapping/view-backing.als | zippishOK | E | 6 but 8 State, 3 ViewType expect 1 | 6 but 8 State, 0 ViewType expect 1 | 8 → 8 | 6 → 6 | 24 |

Shrink did not finish within its time limit for 2 further checks.

Flags over the shrunk checks: B: 13, E: 27, L: 4, Z: 22, none: 36

Largest "other" scope after shrinking, all shrunk checks: 0: 24, 1: 8, 2: 19, 3: 16, 4: 5, 5: 2, 6: 4

The same leaving out checks written with overall scope 0 and eventualities: 0: 2, 1: 5, 2: 18, 3: 16, 4: 5, 5: 2, 6: 4

Largest "time" scope after shrinking (- = the check names no time signature), all shrunk checks: 0: 4, 1: 7, 2: 11, 4: 5, 5: 11, 6: 2, 7: 3, 8: 1, 9: 2, 13: 1, -: 31

The same leaving out eventualities: 0: 3, 1: 4, 2: 11, 4: 5, 5: 11, 6: 2, 7: 3, 8: 1, 9: 2, 13: 1, -: 31

## By model family

| family | files | failing checks | largest time scope any non-eventuality check still needs | largest other scope |
|---|---|---|---|---|
| textbookSnapshotIsolation | 1 | 1 | 13 | 3 |
| elevator product line | 1 | 17 | 9 | - |
| view-backing | 1 | 1 | 8 | 6 |
| hotel locking | 11 | 13 | 7 | 4 |
| PTCRIS synchronisation | 5 | 10 | 2 | 5 |
| railway | 1 | 1 | 2 | 4 |
| stable-orient-ring | 1 | 1 | 2 | 3 |
| chord | 1 | 3 | 1 | 2 |
| chordbugmodel | 1 | 1 | 1 | 2 |
| ARepair faulty models | 4 | 4 | - | 3 |
| OLAPUsagePrefs | 1 | 1 | - | 2 |
| address book | 5 | 6 | - | 4 |
| birthday | 1 | 1 | - | 2 |
| closure | 1 | 1 | - | 0 |
| file_system | 1 | 1 | - | 2 |
| filesystem | 1 | 1 | - | 0 |
| firewire | 1 | 1 | - | - |
| fm2cfs | 1 | 2 | - | 1 |
| mesh subdivision | 1 | 3 | 0 | 6 |
| origin-tracking | 1 | 1 | - | 5 |
| paragraph-numbering | 1 | 1 | - | 2 |
| philosophers | 1 | 1 | - | 2 |
| redblacktree | 1 | 1 | - | 3 |
| ring election | 2 | 2 | - | - |
| sets1 | 1 | 1 | - | 2 |
| span_tree | 1 | 1 | - | - |
| syllogism | 1 | 1 | - | 1 |

Families with a failing non-eventuality check that names a time or state signature: 10; of those, needing 4 or more of it: 4; needing 1 to 3: 5; needing none of it (shrunk to 0): 1.

Families in all: 27; largest other scope 3 or less in 16 of the 23 that have a check not written at overall 0.
