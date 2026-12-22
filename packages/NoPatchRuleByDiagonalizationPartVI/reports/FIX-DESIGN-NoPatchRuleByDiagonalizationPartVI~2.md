# Repair report: FIX-DESIGN-NoPatchRuleByDiagonalizationPartVI~2

Repair of the design of NoPatchRuleByDiagonalizationPartVI (`packages/NoPatchRuleByDiagonalizationPartVI/design/README.md`, `design/plan.json`) after the review REV-DESIGN-NoPatchRuleByDiagonalizationPartVI (three findings, all P2). `sources.toml` is unchanged: OAI26lib is still the only source, and 2.1 still cites it. There is no `Suggested.lean` at the design stage, so nothing was elaborated and no `#check` was run.

## F01 (P2) — applied differently

The additions now carry ids: AlmostPeriodicityAndBohrSets §5.6 and SymbolicMethodAndCombinatorialClasses §6.5, main's next ids. The ids appear in 3.1(a), 3.2(a), routes, Dependencies and contracts. `plan.json` gaps hold each unit's full text and placement. Needs lines name each addition by layer and title. Planned ids are refused there, and a design fix cannot write `additions/`.

## F02 (P2) — applied

NoPatchRuleByDiagonalizationPartII is now accepted and in the board's merge order, so it precedes this roadmap. The filed citations are restored. 2.1 now states only the substitution, derived from NoPatchRuleByDiagonalizationPartII §1.1(a). 2.2 cites §§1.2–1.3 for boundary sums, joins and renaming. 2.3 cites §§1.1–1.2. The disc Comparison is back in 2.2, and Scope and the contracts are updated.

## F03 (P2) — applied

Old 2.3 Check: "f(a) = f(b) gives g(a) + g(b)". New: without injectivity, the evaluation at f(a) is the sum of g over the fibre of f(a). Witness: Q = {a, b}, k = 1, f(a) = f(b) = ((0, 0)), g = 1; the evaluation is 2, not 1. The `plan.json` test of 2.3 was changed to match.

## Evidence for F01

- **What the review asks.** It asks for the units to be materialised (`additions.json`, `additions/`) and for the ids to be cited from the Needs lines. The files this design fix may edit are `design/README.md`, `design/plan.json` and `sources.toml`. The worker's fix lane offers addition files only at the package stage. So each unit went into its `gaps[].detail` in `plan.json` ("Unit, as the package writes it into the supplier:" followed by the unit in the supplier's own style), and `gaps[].section` names the id and placement ("a new section at its end, §5.6, after §5.5"; "§6.5, after §6.4").
- **Ids.** I computed them with the worker's numbering (`additions.outline`, `next_ids`, `accepted_ids` and `referenced_ids`) on content main a2a5a2901. AlmostPeriodicityAndBohrSets Layer 5 ends at ### 5.5, so the next and accepted id is 5.6. SymbolicMethodAndCombinatorialClasses Layer 6 ends at ### 6.4 on main, so the next and accepted id is 6.5.
- **Simulation.** A scratch package held the design README, the plan, an `additions.json` built from the plan's gaps and the two unit files. The worker's checks on it gave: `additions.package_problems` → `[]`, `apply_package` → `[]`, and `supplier_addition` → `[]` for both suppliers. The units land as `### 5.6 The size of a dissociated set` (followed by `## Layer 6`) and `### 6.5 A triangle on every pair that crosses no member of a non-crossing set` (followed by `### Dependencies`).
- **Needs-line probe.** A scratch copy of the README had `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.5` on the Needs lines of 3.1 and 3.2. The section check returned `UNRESOLVED: …:241: AlmostPeriodicityAndBohrSets §5.6: not in the README` and `UNRESOLVED: …:269: SymbolicMethodAndCombinatorialClasses §6.5: not in the README`, both of which block. That check writes only this README into a clone of main and applies no unit. So the Needs lines now read "AlmostPeriodicityAndBohrSets Layer 5 (the section this roadmap adds at its end: the size of a dissociated set)", and the same form for Layer 6. With that wording the check reports nothing for these lines (see Checks). The ids stay in the statement text, the routes, the Dependencies paragraph and the contracts, where `additions.package_problems` requires `<Supplier> §<id>` to appear.
- **The review's witnesses.** Both are carried. In ℤ/4 the subset sums of {1, 2} are 0, 1, 2, 3, so 4 ≤ 4. For D = {(0, 3)} and (a, b) = (0, 5), m = 3 gives two compatible pairs and m = 1 leaves (1, 5) crossing (0, 3).

## Evidence for F02

- **Supplier order.** Board main has `b9eb67e25 Merge order: insert NoPatchRuleByDiagonalizationPartII after its last supplier` (ORDER.txt line 549, after EdgeSeparatorsOfMinorSparseGraphs). `7f70f4db1 Board: REV-DESIGN-NoPatchRuleByDiagonalizationPartII (accepted)` added `design/review.json` with status accepted, 0 findings. This is the review's first repair option, "arranging Part II before its consumers". The branch's ORDER.txt (548 lines) predates that insertion.
- **What NoPatchRuleByDiagonalizationPartII states,** read in its accepted design on board main:
  - §1.1(a): area(a ++ b) = area(a) + area(b) + wedge(Σa, Σb). §1.1(c): zero vectors may be inserted or deleted.
  - §1.2(a): flows vanish at stubs off the list, in a group without elements of order 2. §1.2(b): boundary sums along a duplicate-free list of stubs on a finite set.
  - §1.3: renaming carries connectedness and Disk. Joins: (b) connectedness for connected, nonempty pieces; (c) additivity of total areas.
  - §2.3(c) and §2.6(c): the disc criterion.
  - Its Downstream consumers list "NoPatchRuleByDiagonalizationPartVI the area calculus, flows and joins (Layer 1) and the criterion (2.3, 2.6)". No Needs line of it cites this roadmap, so there is no cycle.
- **Id mapping.** The filed numbering maps to PartII's numbering as follows. "Part II §1(a)" (area calculus) is §1.1. "Part II §1(b)" (flows sum to zero, renaming) is §§1.2–1.3. "Part II §1(c)" (joins) is §1.3. "Part II §2" (discs, comparison) is §§2.3 and 2.6.
- **Pattern sweep.** I searched for every place where this roadmap re-proved PartII's calculus and found four:
  - 2.1(a)–(b) were restated; they are now cited.
  - The route of 2.2(a)(i) argued connectedness and area additivity directly; it now cites the join, §1.3(b)–(c).
  - The route of 2.2(b) said "every condition is carried dart by dart"; it now cites renaming, §1.3.
  - The route of 2.3(a) used 2.1(b) and the stub vanishing; it now cites §§1.1(c) and 1.2(a).
- **Other sections.** 4.3 uses no areas. The Scope paragraph claimed that "no statement here rests on that roadmap", which is now false, and it was replaced. The "cross term" Check of 2.1 tested the concatenation identity. PartII §1.1 carries that identical Check, so here it was replaced by a Check of the substitution itself ("Both summands on the left").
- **Locator.** OAI26lib D/PatchNetwork.lean `area_subst` has hypotheses x = −y and (y :: c).sum = 0 and concludes area(a ++ x :: b) + area(y :: c) = area(a ++ c ++ b) (OAI26lib extraction of PatchNetwork.lean, line 188). Its proof rewrites with DiskBasic `area_cons_closed`, `area_append` and `area_cons` (lines 193–194), so the locator of 2.1 names those three.

## Evidence for F03

The definition counts every legal state. A state c is legal at the list f(a) exactly when the messages at the first k ports are f(a); the other ports carry (0, 0), which equals its own swap. So the evaluation is Σ over c with f(c) = f(a) of g(c). A script evaluating the box gives 2 for the two-state witness, and the review's three-state instance gives 3. The pattern sweep found no other such Check: the "Λ injective" Check of 2.2 uses a B with exactly one state, so its factor 2 is right.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | yes, accepted board design (board main) | yes: (a) concatenation for lists in ℚ², (c) zero vectors | board-only, like the base roadmap |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes: (b) boundary sums for finite V and a duplicate-free list of stubs, values in a group without 2-torsion (ℚ²) | NoPatchRuleByDiagonalization §2.1(a) kept for ℚ² |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes: renaming; joins, (b) connectedness for connected nonempty pieces, (c) additivity for finite index and vertex sets | graft = join along the involution exchanging p and q |
| 2.2 | NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6 | yes | yes: §2.3(c) for connected finite port maps with distinct stubs, b ≥ 1; §2.6(c) disc with a boundary | Comparison only |
| 2.3 | NoPatchRuleByDiagonalizationPartII §§1.1 and 1.2 | yes | yes: §1.1(c) zeros, §1.2(a) vanishing at stubs off the list | |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5 (§5.6, this roadmap's addition) | planned; applies at §5.6 in the simulation | yes: 2^#Δ ≤ #F for finite dissociated Δ | Needs line by title |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 (§6.5, this roadmap's addition) | planned; applies at §6.5 in the simulation | yes: the splitting for any set of pairwise non-crossing integer pairs | open PR #6060 also adds a §6.5 |

## Adversarial pass (new or changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.1 substitution | a = ((1,0)), b = ((0,1)), c = ((0,1),(1,0)), x = (1,1), y = (−1,−1) | left 3 + (−1) = 2, right 2; without the second summand 3 | holds | Check added |
| 2.1 substitution | a = b = (), c = ((1,0)), y = (0,1), x = −y (y + Σc ≠ 0) | left −1, right 0 | closing hypothesis needed | Check kept |
| 2.1 substitution | a = b = c = (), so y = x = 0 | 0 + 0 = 0 | holds | none |
| 2.1 substitution | 20,000 random integer lists with entries in [−3, 3], c of length ≤ 3, y = −Σc | 0 failures | holds | none |
| 2.2(a)(i) via joins | the Check "order of the legs": V = 2, E = 1 | φ has one cycle A0 A1 B1 B2 B3 B0 A2 A3; F₀ = 0; 2 − 1 + 0 = 1; order A0, B1, B2, A2 on it | agrees with the area computation (0 along l ++ t ++ r, 2 along l ++ r ++ t) | Comparison added |
| 2.2 Comparison | one vertex, four stubs, l = (port 0) | V − E + F₀ = 1 − 0 + 0 = 1 | disc along (port 0), as the Check says | none |
| 2.2(b) via renaming | identity bijection | every condition unchanged | holds | none |
| 2.3 Check (fibre sum) | Q = {a, b}; Q = {a, b, c}, all f equal, g = 1 | 2; 3 | holds; old "g(a) + g(b)" fails on the second | Check repaired |
| §5.6 addition | ℤ/4: {1,2}, {1,3}; ℤ/8; Δ = ∅ | 4 ≤ 4; not dissociated (1 + 3 ≡ 0); maximum 3 ({1,2,4}), 8 ≤ 8; 1 ≤ #F, F containing the empty product | holds | ℤ/8 witness named |
| §6.5 addition | all non-crossing D among 0..6 (25,216 sets) and admissible (a, b) (164,992 cases) | route's m splits every case | holds | count replaced (see below) |
| §6.5 addition | ≤ 5 pairs among 0..5 | 1,766 sets, 9,692 cases, 0 failures (the review's 9,692) | holds | old count 13,210 not reproduced, removed |
| §6.5 corollary | N = 3 (no diagonals), side (0, 2); pentagon with (0,2), (0,3), side (0,4) | m = 1, triangle 0 1 2; m = 3, triangle 0 3 4 | holds | none |

The design's addition Check said "a split exists in all 13,210 cases given by a set of at most five pairs below 6". Under that description I count 9,692 cases, as the review did. I replaced it with the exhaustive count for pairs below 7. I also dropped the unreproducible random count (81,630 cases on 6,000 random sets), because the exhaustive count covers it.

## Checks

Dependency check (the brief's command, with the branch's merge order):

```text
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 266 edges, 0 problem(s)
```

The same check against a scratch copy of the board main's ORDER.txt, which has NoPatchRuleByDiagonalizationPartII at line 549:

```text
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 267 edges, 0 problem(s)
```

Neither run has an UPWARD or a CYCLE line. Before the edits the first command gave 74 roadmaps, 266 edges, 0 problems. The one new edge is the one to NoPatchRuleByDiagonalizationPartII.

Section check (16 lines; before the edits there were 10):

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:93: NoPatchRuleByDiagonalizationPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §2.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalizationPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalizationPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:361: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:435: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:490: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:521: NoPatchRuleByDiagonalization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:521: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 16 finding(s) against a2a5a2901b42 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I believe all 16 lines are false positives of one kind:

- NoPatchRuleByDiagonalization (9 lines) and NoPatchRuleByDiagonalizationPartII (7 lines) are accepted board texts. Neither is on content main or in an open roadmap pull request, so the check, which clones content main, finds no roadmap of either name.
- Every cited id exists at the board head:
  - NoPatchRuleByDiagonalization §§1.1, 2.1 and 3.2 are in its package README.
  - NoPatchRuleByDiagonalizationPartII §§1.1, 1.2, 1.3, 2.3 and 2.6 are headings of its accepted design.
- The review already set aside the base roadmap's lines for this reason. The 10th base line of the earlier run (README line 95, 2.1 citing NoPatchRuleByDiagonalization §2.1) is gone, because 2.1 now cites NoPatchRuleByDiagonalizationPartII §1.1.
- There is no CYCLE or HELD line, and no line for the two additions.

Citation resolver (`roadmaps resolve`) leads: NoPatchRuleByDiagonalization §2.1 and NoPatchRuleByDiagonalizationPartII §1.1 (board-only, as above), and AlmostPeriodicityAndBohrSets §5.6 (the planned addition). SymbolicMethodAndCombinatorialClasses §6.5 is not listed, only because open PR #6060 defines a different §6.5 ("Two-row tableaux and Dyck words").

`design.validate_plan` → `[]`. `design_summary`: 5 layers, 15 targets, 42 tests (41 before; the 2.2 disc comparison is a new compatibility test), 2 gaps (2 for suppliers). `plan.json` keeps its `indent=1` form with no trailing newline (round-trip check passed).

## For the maintainer

- **Merge order.** This roadmap now consumes NoPatchRuleByDiagonalizationPartII, so the intake must place it after that roadmap; the dependency check does so from board main's ORDER.txt. Board-only suppliers (the base roadmap and Part II) are what the section check reports.
- **Two adders of §6.5.** Open pull request #6060 also adds a §6.5 to SymbolicMethodAndCombinatorialClasses Layer 6. The second to merge renumbers its addition and its citations; here those are 3.2(a), the route of 3.2, the Dependencies of Layer 3, the contract bullet and the plan gap.
- **Needs lines.** When the units are on main, the title form on the Needs lines of 3.1 and 3.2 can be sharpened to `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.5`.
- **Names other roadmaps cite.** No Lean names exist at this stage. Section ids are unchanged. 2.1 keeps its id, but its letters (a)–(c) are gone: the internal citations 2.1(b) and 2.1(c) were rewritten. NoPatchRuleByDiagonalizationPartX's filed citations (1.1, 1.1(a), 5.4(b)) are untouched.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2 Networks, grafting and pieces | 2.1, 2.2 | reworded. Its citations of Part II are restored and follow that text to NoPatchRuleByDiagonalizationPartII's numbering: "Part II §1" (area calculus, flows, joins, renaming) becomes §§1.1–1.3 (2.1, 2.2 route and Needs), and "Part II §2 (comparison)" becomes §§2.3 and 2.6 (2.2 Comparison, restored from Scope). |
| §3 Boxes and decoders | 2.3 | reworded. "Part II §1(a)–(b)" becomes NoPatchRuleByDiagonalizationPartII §§1.1 and 1.2 (route (a), Needs). |
| §5 Signed representatives on a cut | 3.1, contract | reworded. The filed "addition to AlmostPeriodicityAndBohrSets §5.2" is the unit AlmostPeriodicityAndBohrSets §5.6 at the end of Layer 5; it extends §5.2, the section the filed text names. |
| §6 Non-crossing chords and interval trees | 3.2, contract | reworded. The filed "addition to SymbolicMethodAndCombinatorialClasses §6.1" is the unit SymbolicMethodAndCombinatorialClasses §6.5 at the end of Layer 6; it extends §6.1. |

No other filed section was touched.

## Beyond the filed text

- The Check of 2.1 "Both summands on the left".
- The fibre-sum form of the injectivity Check of 2.3.
- The exhaustive count in the Check of the §6.5 unit.
- The ℤ/8 witness {1, 2, 4} in the §5.6 unit.
- The contract subsection "From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII".
- The Scope bullet for NoPatchRuleByDiagonalizationPartII.

## Doubts about the filed text

None.
