# Checks that fail at their authored scope in the expert and benchmark models, shrunk

*80 failing checks after counting identical files once. Shrinking lowers one scope number at a time (the overall number, then each per-signature number in written order) while the check still fails, and repeats until nothing lowers; the result is a local minimum, not proved global. "time" is the largest scope of a signature that stands for time or state by its name; "other" is the largest remaining atom scope, including the overall number when it is still in the command. Built by `scripts/b_shrink_table.py` from `runs/b-table.jsonl`.*

| model | check | authored | shrunk | time: authored → shrunk | other: authored → shrunk | atoms |
|---|---|---|---|---|---|---|
| realbugs/addrFaulty.als | lookupEndsInAddr | 4 | 1 | - → - | 4 → 1 | 2 |
| realbugs/bemplFaulty.als | no_thief_in_seclab | default | 1 | - → - | 3 → 1 | 3 |
| realbugs/gradeFaulty.als | NoOneCanGradeTheirOwnAssignment | default | 2 | - → - | 3 → 2 | 6 |
| realbugs/otherFaulty.als | no_thief_in_seclab | default | 3 | - → - | 3 → 3 | 5 |
| 3zltn65gds66b6f4q3lvbtgdkb6snmuu-alloy/fullsub.als | SameFinalStates | 6 int, 2 Mesh, 3 Triangle, 5 Vertex, 12 State, 6 F, 6 S | 6 int, 0 Mesh, 2 Triangle, 4 Vertex, 0 State, 6 F, 6 S | 12 → 0 | 6 → 6 | 28 |
| 3zltn65gds66b6f4q3lvbtgdkb6snmuu-alloy/fullsub.als | SameFinalStates3 | 6 int, 2 Mesh, 2 Triangle, 4 Vertex, 12 State, 6 F, 6 S | 6 int, 0 Mesh, 2 Triangle, 4 Vertex, 0 State, 6 F, 6 S | 12 → 0 | 6 → 6 | 28 |
| 3zltn65gds66b6f4q3lvbtgdkb6snmuu-alloy/fullsub.als | SameFinalStates4 | 6 int, 2 Mesh, 2 Triangle, 4 Vertex, 12 State, 6 F, 6 S | 6 int, 0 Mesh, 2 Triangle, 4 Vertex, 0 State, 6 F, 6 S | 12 → 0 | 6 → 6 | 28 |
| 7d25ioxqmue65lp6ntzz735gpbg4fmgq-amazon-snapshot-spec/textbookSnapshotIsolation.als | check$1 | 2 but 13 Time, 3 TxnId, 2 Key | 0 but 13 Time, 3 TxnId, 2 Key | 13 → 13 | 3 → 3 | 20 |
| RedBlackTree/redblacktree.als | check$2 | 2 but 5 int, exactly 10 Node | 0 but 5 int, exactly 3 Node | - → - | 10 → 3 | 6 |
| RingLeader/ring.als | BadLiveness | 3 but 10 Time | 1 but 0 Time | 10 → 0 | 3 → 1 | 5 |
| SpanningTree/span_tree.als | BadLiveness | 3 but 10 State | 2 but 1 State | 10 → 1 | 3 → 2 | 7 |
| OLAPUsagePrefs/OLAPUsagePrefs.als | CheckRules | 8 but 4 Table, exactly 5 Field, exactly 32 SubsetFields | 0 but 1 Table, exactly 2 Field, exactly 0 SubsetFields | - → - | 32 → 2 | 8 |
| PTCRISync/ptcris_v0_1_0.als | hippocratic | 6 but 2 State | 4 but 2 State | 2 → 2 | 6 → 4 | 29 |
| PTCRISync/ptcris_v0_2_0.als | hippocratic | 4 but 2 State | 4 but 2 State | 2 → 2 | 4 → 4 | 27 |
| PTCRISync/ptcris_v0_3_0.als | deterministic_export | 3 but 3 ORCID, 1 PTCris, 5 Output | 0 but 3 ORCID, 1 PTCris, 0 Output | - → - | 5 → 3 | 37 |
| PTCRISync/ptcris_v0_3_0.als | export_incorrect | 1 but 2 ORCID, 1 PTCris, 3 Output | 0 but 2 ORCID, 1 PTCris, 0 Output | - → - | 3 → 2 | 36 |
| PTCRISync/ptcris_v0_4_0.als | deterministic_export | 3 but 3 ORCID, 1 PTCris, 5 Output | 0 but 3 ORCID, 1 PTCris, 0 Output | - → - | 5 → 3 | 44 |
| PTCRISync/ptcris_v0_4_0.als | export_incorrect | 1 but 2 ORCID, 1 PTCris, 3 Output | 0 but 2 ORCID, 1 PTCris, 0 Output | - → - | 3 → 2 | 43 |
| PTCRISync/ptcris_v0_4_3.als | hippocratic_import | 7 but 1 ORCID, 2 PTCris, 5 Work, 5 Production, 3 Notification, 3 Group | 0 but 1 ORCID, 2 PTCris, 5 Work, 5 Production, 3 Notification, 3 Group | - → - | 7 → 5 | 45 |
| PTCRISync/ptcris_v0_4_3.als | deterministic_export | 7 but 3 ORCID, 1 PTCris, 5 Work, 4 Production, 3 Notification, 3 Group | 0 but 3 ORCID, 1 PTCris, 0 Work, 0 Production, 0 Notification, 0 Group | - → - | 7 → 3 | 43 |
| PTCRISync/ptcris_v0_4_3.als | deterministic_sync | 8 but 3 ORCID, 3 PTCris, 6 Work, 6 Production, 4 Notification, 4 Group | 0 but 3 ORCID, 3 PTCris, 0 Work, 0 Production, 0 Notification, 0 Group | - → - | 8 → 3 | 45 |
| PTCRISync/ptcris_v0_4_3.als | export_incorrect | 3 but 2 ORCID, 1 PTCris, 3 Work, 3 Production, 3 Notification, 2 Group | 0 but 2 ORCID, 1 PTCris, 0 Work, 0 Production, 0 Notification, 0 Group | - → - | 3 → 2 | 42 |
| ElevatorSPL/elevator_spl_events.als | O1 | 0 but 5 State, 5 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 5 → 2 | 0 → 0 | 27 |
| ElevatorSPL/elevator_spl_events.als | T1 | 0 but 9 State, 9 Event expect 1 | 0 but 6 State, 6 Event expect 1 | 9 → 6 | 0 → 0 | 35 |
| ElevatorSPL/elevator_spl_events.als | X1 | 0 but 9 State, 9 Event expect 1 | 0 but 7 State, 7 Event expect 1 | 9 → 7 | 0 → 0 | 37 |
| ElevatorSPL/elevator_spl_events.als | EO1 | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| ElevatorSPL/elevator_spl_events.als | A1 | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| ElevatorSPL/elevator_spl_events.als | A1"" | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| ElevatorSPL/elevator_spl_events.als | E2 | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| ElevatorSPL/elevator_spl_events.als | O2 | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| ElevatorSPL/elevator_spl_events.als | X2 | 0 but 9 State, 9 Event expect 1 | 0 but 7 State, 7 Event expect 1 | 9 → 7 | 0 → 0 | 37 |
| ElevatorSPL/elevator_spl_events.als | EO2 | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| ElevatorSPL/elevator_spl_events.als | A2 | 0 but 9 State, 9 Event expect 1 | 0 but 2 State, 2 Event expect 1 | 9 → 2 | 0 → 0 | 27 |
| ElevatorSPL/elevator_spl_events.als | E3a | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| ElevatorSPL/elevator_spl_events.als | O3a | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| ElevatorSPL/elevator_spl_events.als | T3a | 0 but 9 State, 9 Event expect 1 | 0 but 9 State, 9 Event expect 1 | 9 → 9 | 0 → 0 | 41 |
| ElevatorSPL/elevator_spl_events.als | X3a | 0 but 9 State, 9 Event | 0 but 9 State, 9 Event | 9 → 9 | 0 → 0 | 41 |
| ElevatorSPL/elevator_spl_events.als | EO3a | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| ElevatorSPL/elevator_spl_events.als | A3a | 0 but 9 State, 9 Event expect 1 | 0 but 4 State, 4 Event expect 1 | 9 → 4 | 0 → 0 | 31 |
| FM2CF/fm2cfs.als | R_1_good | exactly 3 Class1, exactly 3 Class2, exactly 4 Feature, exactly 4 String | exactly 0 Class1, exactly 0 Class2, exactly 1 Feature, exactly 1 String | - → - | 4 → 1 | 1 |
| FM2CF/fm2cfs.als | check$8 | exactly 0 Class1, exactly 0 Class2, exactly 1 Feature, exactly 10 String | exactly 0 Class1, exactly 0 Class2, exactly 1 Feature, exactly 1 String | - → - | 10 → 1 | 1 |
| HotelLocking/HotelVar.als | BadSafety | 5 but 20 Time | 3 but 5 Time | 20 → 5 | 5 → 3 | 14 |
| HotelLocking_fixcfg/hotel_s1.als | BadSafety | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 18 |
| HotelLocking_fixcfg/hotel_s2.als | BadSafety | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 20 |
| HotelLocking_fixcfg/hotel_s3.als | BadSafety | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 20 |
| HotelLocking_fixcfg/hotel_s4.als | BadSafety | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 17 |
| HotelLocking_fixcfg/hotel_s5.als | BadSafety | 0 but 20 Time | 0 but 5 Time | 20 → 5 | 0 → 0 | 19 |
| distributed-hashtable/chord.als | FPisActive | 3 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 3 → 2 | 7 |
| distributed-hashtable/chord.als | SameFP | 3 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 3 → 2 | 7 |
| distributed-hashtable/chord.als | FindSuccessorWorks | 3 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 3 → 2 | 6 |
| distributed-hashtable/chordbugmodel.als | StrongerFindSuccessorWorks | 4 but 1 State expect 1 | 2 but 1 State expect 1 | 1 → 1 | 4 → 2 | 7 |
| mapping/view-backing.als | zippishOK | 6 but 8 State, 3 ViewType expect 1 | 6 but 8 State, 0 ViewType expect 1 | 8 → 8 | 6 → 6 | 24 |
| ring-orientation/stable-orient-ring.als | Closure | 1 but 2 Tick, 2 Bool, 3 Process expect 1 | 0 but 2 Tick, 0 Bool, 3 Process expect 1 | 2 → 2 | 3 → 3 | 8 |
| syllogism/syllogism.als | check$2 | 5 Men | 1 Men | - → - | 5 → 1 | 2 |
| file-system/file_system.als | check$1 | 5 expect 1 | 2 expect 1 | - → - | 5 → 2 | 6 |
| firewire/firewire.als | OneEventuallyElected | 7 Op, 2 Msg, 3 Node, 6 Link, 3 Queue, 9 State expect 1 | 0 Op, 0 Msg, 1 Node, 0 Link, 0 Queue, 1 State expect 1 | 9 → 1 | 7 → 1 | 12 |
| logic/philosophers.als | Liveliness | 15 but 4 int, exactly 4 P, 4 Fork | 2 but 4 int, exactly 1 P, 1 Fork | - → - | 15 → 2 | 5 |
| transport/railway.als | PolicyWorks | 2 Train, 1 GateState, 2 TrainState, 4 Seg expect 1 | 2 Train, 1 GateState, 2 TrainState, 4 Seg expect 1 | 2 → 2 | 4 → 4 | 9 |
| typography/paragraph-numbering.als | AddNeverReduces | 5 expect 1 | 2 expect 1 | - → - | 5 → 2 | 5 |
| jackson-cacm-2019/origin-tracking.als | check$2 | 5 | 5 | - → - | 5 → 5 | 10 |
| books/birthday.als | DelIsUndo | 3 but 2 BirthdayBook expect 1 | 1 but 2 BirthdayBook expect 1 | - → - | 3 → 2 | 4 |
| appendixA/closure.als | Equivalence | 3 | 0 | - → - | 3 → 0 | 0 |
| appendixE/p300-hotel.als | NoIntruder | 3 but 6 Time, 1 Room, 2 Guest | 2 but 6 Time, 1 Room, 2 Guest | 6 → 6 | 3 → 2 | 15 |
| appendixE/p303-hotel.als | NoIntruder | 4 but 7 Time, 1 Room, 2 Guest | 4 but 7 Time, 1 Room, 2 Guest | 7 → 7 | 4 → 4 | 20 |
| chapter2/addressBook1g.als | delUndoesAdd | 3 | 2 | - → - | 3 → 2 | 5 |
| chapter2/addressBook2e.als | addLocal | 3 but 2 Book | 3 but 2 Book | - → - | 3 → 3 | 5 |
| chapter2/addressBook2e.als | lookupYields | 4 but 1 Book | 2 but 1 Book | - → - | 4 → 2 | 3 |
| chapter2/addressBook3b.als | lookupYields | 3 but 4 Book | 2 but 2 Book | - → - | 4 → 2 | 5 |
| chapter2/addressBook3c.als | lookupYields | 3 but 4 Book | 3 but 4 Book | - → - | 4 → 4 | 8 |
| chapter4/filesystem.als | RootTop | default | 0 | - → - | 3 → 0 | 1 |
| chapter5/addressBook.als | addLocal | 3 but 2 Book | 3 but 2 Book | - → - | 3 → 3 | 5 |
| chapter5/sets1.als | Closed | default | 2 | - → - | 3 → 2 | 4 |
| chapter6/hotel1.als | NoBadEntry | 3 but 2 Room, 2 Guest, 5 Time | 3 but 1 Room, 2 Guest, 5 Time | 5 → 5 | 3 → 3 | 14 |
| chapter6/hotel2.als | NoBadEntry | 3 but 2 Room, 2 Guest, 5 Time | 3 but 1 Room, 2 Guest, 5 Time | 5 → 5 | 3 → 3 | 14 |
| chapter6/hotel2.als | NoBadEntry | 3 but 3 Room, 3 Guest, 7 Time | 3 but 1 Room, 2 Guest, 5 Time | 7 → 5 | 3 → 3 | 14 |
| chapter6/hotel2.als | NoBadEntry | 5 but 3 Room, 3 Guest, 9 Time | 3 but 1 Room, 2 Guest, 5 Time | 9 → 5 | 5 → 3 | 14 |
| chapter6/hotel3.als | NoBadEntry | 5 but 3 Room, 3 Guest, 5 Time, 4 Event | 3 but 1 Room, 2 Guest, 5 Time, 4 Event | 5 → 5 | 5 → 3 | 18 |
| chapter6/ringElection1.als | AtLeastOneElected | 3 Process, 7 Time | 1 Process, 1 Time | 7 → 1 | 3 → 1 | 4 |

Shrink did not finish within its time limit for 2 further checks.

Largest "other" scope after shrinking: 0: 24, 1: 8, 2: 19, 3: 16, 4: 5, 5: 2, 6: 4

Largest "time" scope after shrinking (- = the check names no time signature): 0: 4, 1: 7, 2: 11, 4: 5, 5: 11, 6: 2, 7: 3, 8: 1, 9: 2, 13: 1, -: 31

Largest scope number of either kind after shrinking: 0: 2, 1: 8, 2: 25, 3: 9, 4: 9, 5: 13, 6: 5, 7: 3, 8: 1, 9: 2, 13: 1
