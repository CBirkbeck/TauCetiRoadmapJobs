# Repair report: FIX-DESIGN-NoPatchRuleByDiagonalizationPartVI~3

This round repairs the design of NoPatchRuleByDiagonalizationPartVI (`packages/NoPatchRuleByDiagonalizationPartVI/design/README.md`) after the review REV-DESIGN-NoPatchRuleByDiagonalizationPartVI~2. That review raised one finding (F01, P2, re-raised from the first round) and one small correction (C01).

Files changed: four citation sentences of the README (lines 248, 273, 276 and 289). `design/plan.json` and `sources.toml` are unchanged. The design stage has no `Suggested.lean`, so nothing was elaborated and no `#check` was run.

## F01 (P2) — disputed

No file change for F01. The two units are complete. The design and the plan carry them in the one form this stage can carry them, and the next lane writes them from that form. The evidence follows.

**1. This lane cannot write the files the finding asks for.**
- The finding asks for `packages/NoPatchRuleByDiagonalizationPartVI/additions.json` and `additions/<slug>.md`.
- This lane may edit `design/README.md`, `design/plan.json` and `sources.toml`, and nothing else.
- The worker's `board.allowed_paths` grants the addition paths only to jobs for which `board.writes_package` holds. Those are the package, the package's fixes and red-team fixes on its board pull request.
- A fix of a DESIGN artefact gets the report, the manifest and the two design files. A submission that wrote `additions/` here would be refused.

**2. The plan form the review objects to is the stage's required hand-over.**
- The design lane is told to plan a supplier addition as a `gap:<slug>` prerequisite plus a `gaps` entry naming the supplier and its layer. That is "planning, not a contract": the package lane writes each entry as an addition.
- The package lane's check, `additions.package_problems`, refuses a package when a `gaps` entry of the accepted plan has no record in `additions.json`. So these two entries are what obliges the package to write `additions/dissociated-size.md` and `additions/noncrossing-split.md`.
- At the package stage, `board.plan_change_problems` lets plan.json change only by retiring such a gap together with its `gap:` prerequisites.
- Deleting the entries now, or rewriting the prerequisites as `roadmap:` citations, would remove the instruction that makes the next stage deliver the units.

**3. The README states no gap.**
- There is no `gap:` token and no "must provide" line in it.
- Under `## Exact supplier contracts` (lines 625 and 629), each unit appears in full: supplier, layer, id (next free on main), title, statement, route, Checks and needs. `plan.json` `gaps[].detail` holds the same units in the suppliers' own form.

**4. The ids and placements still hold on main.** I re-checked them this round against content main 3f88161 and against the main that `roadmaps show` reads (11d9c27; the two supplier READMEs are identical there).
- AlmostPeriodicityAndBohrSets Layer 5 ends at `### 5.5 The quasi-polynomial Bogolyubov–Ruzsa lemma`, and no line of its README contains `5.6`.
- SymbolicMethodAndCombinatorialClasses Layer 6 ends at `### 6.4 Narayana numbers and peaks`, and no line contains `6.5`.
- I simulated the package in scratch, with this README, an `additions.json` built from the plan's `gaps` and the two unit files. Results:
  - `additions.package_problems` → `[]`;
  - `additions.apply_package` → `[]`;
  - `additions.supplier_addition` → `[]` for each supplier.
- The units land as `### 5.6 The size of a dissociated set`, directly before `## Layer 6: regular Bohr sets and local Fourier analysis`, and as `### 6.5 A triangle on every pair that crosses no member of a non-crossing set`, directly before Layer 6's `### Dependencies`.

**5. Stating the two results as this roadmap's own sections would depart from the filed text.** The brief allows this as the other repair of a gap, but it does not apply here.
- The filed §5 asks for "Addition to AlmostPeriodicityAndBohrSets §5.2 (the size of a dissociated set)".
- The filed §6 asks for "Addition to SymbolicMethodAndCombinatorialClasses §6.1 (a triangle on every pair that crosses no member of a non-crossing set)".
- The filer's additions to other roadmaps are carried as filed, and no finding shows either one false.
- Both suppliers are active roadmaps on main, so the exception for a completed supplier or one still in a pull request does not apply.
- Neither statement is special to this roadmap: one is a counting bound for any dissociated set, the other a splitting lemma for any non-crossing family of integer pairs.

**6. Needs lines.**
- A section-check probe in the previous round put `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.5` on the Needs lines of 3.1 and 3.2. It returned `UNRESOLVED … not in the README` for both, and those lines block. The check clones main and applies no unit.
- So the Needs lines name each section by its layer and title. The ids appear in the statements, routes, Dependencies and contracts, which is where `package_problems` looks for `<Supplier> §<id>`.
- Once the units are on main, the Needs lines can take the ids.

**7. The mathematics is not in dispute.** I recomputed it this round (table below):
- the ℤ/4 and ℤ/8 values;
- the exhaustive split count, 25,216 sets, 164,992 cases, 0 failures;
- the review's witness D = {(0, 3)}, (a, b) = (0, 5).

**Not marked "not actionable in this package".** The brief forbids that answer for a gap finding, and the worker refuses it (`additions.gap_left_unanswered`). As in the precedent below, the dispute is the only answer this lane can give.

**Precedent.** REV-DESIGN-ResolutionInPositiveCharacteristic~8 accepted a design whose supplier units were written in full in its contracts and plan. It read them as "supplier additions under review, not gaps", because a design holds only its README, plan and manifest.

## Small corrections

- **C01 (applied).** In 3.2, three citations named the planned SymbolicMethodAndCombinatorialClasses §6.5 by number alone, and open pull request #6060 adds a different §6.5 ("Two-row tableaux and Dyck words"). Each now carries the title "a triangle on every pair that crosses no member of a non-crossing set": route step 1 (line 273), the route detail (line 276) and the Layer 3 Dependencies (line 289).
  - The same pattern for AlmostPeriodicityAndBohrSets §5.6 was repaired too: the route detail of 3.1 (line 248) and the Dependencies (line 289) now name "the size of a dissociated set".
  - Every other citation of either id already carried its title (lines 233, 262, 625, 629).
  - The numbers stay: the package check needs `<Supplier> §<id>`, and the second of the two to merge renumbers its addition and its citations.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 (route detail, Dependencies) | AlmostPeriodicityAndBohrSets §5.6 | planned addition; Layer 5 found on main, ends at §5.5, and the unit applies at §5.6 in the simulation | yes: 2^#Δ ≤ #F for a finite dissociated Δ whose subset products lie in a finite F, and 2^#Δ ≤ #G in a finite abelian group | unit in the contracts (line 625) and in plan `gaps` |
| 3.2 (route step 1, route detail, Dependencies) | SymbolicMethodAndCombinatorialClasses §6.5 | planned addition; Layer 6 found on main, ends at §6.4, and the unit applies at §6.5 in the simulation | yes: the split of any pair (a, b), a + 2 ≤ b, that crosses no member of a pairwise non-crossing set of integer pairs | unit in the contracts (line 629) and in plan `gaps`; open PR #6060 adds a different §6.5 |

## Adversarial pass (statements the dispute rests on; no statement changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.6 unit, 2^#Δ ≤ #F | every subset of ℤ/4 and of ℤ/8 | ℤ/4: largest dissociated size 2 ({1,2}, {2,3}), 2^2 = 4 ≤ 4; ℤ/8: largest size 3 ({1,2,4}, {1,4,6}, {2,3,4}), 2^3 = 8 ≤ 8; 0 dissociated sets with 2^#Δ > #G | holds, attained | none |
| §5.6 unit, Checks | {1,2} and {1,3} in ℤ/4; {1,2,4} in ℤ/8 | {1,2}: sums 0,1,2,3 distinct; {1,3}: 1 + 3 ≡ 0 = empty sum, not dissociated; {1,2,4}: 8 distinct sums | Checks true | none |
| §5.6 unit, Δ = ∅ | empty Δ | 2^0 = 1 ≤ #F, as F contains the empty product | holds | none |
| §6.5 unit, splitting by the route's m | every pairwise non-crossing D of pairs in {0,…,6}, every (a, b), a + 2 ≤ b ≤ 6, crossing no member | 25,216 sets, 164,992 cases, 0 failures | holds | none |
| §6.5 unit, choice of m | D = {(0,3)}, (a,b) = (0,5) | m = 3: (0,3), (3,5) cross nothing; m = 1: (1,5) crosses (0,3) | the largest m is needed | none |
| 3.2(a) via §6.5 | no chords | every m = a + 1 splits | holds | none |

## Checks

Dependency check (the brief's command, with this branch's merge order); the same output before and after the edits:

```text
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 268 edges, 0 problem(s)
```

The same check with board main's merge order, which has NoPatchRuleByDiagonalizationPartII at line 549:

```text
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 269 edges, 0 problem(s)
```

Neither run has an UPWARD or CYCLE line.

Section check (the brief's command):

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:93: NoPatchRuleByDiagonalizationPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §2.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalizationPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalizationPartII §1.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at bc4377d); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 7 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- The README before this round's edits gives the same seven findings (compared line by line).
- All seven are about NoPatchRuleByDiagonalizationPartII, an accepted board design: board main `design/review.json` has status accepted, and it is at ORDER line 549 on board main. It is neither on content main nor in an open pull request. Its cited headings §§1.1, 1.2, 1.3, 2.3 and 2.6 exist on board main.
- The review set these seven lines aside as false positives for that reason, and this brief lists no gate failure. So nothing was changed for them.
- There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no line for either planned addition.

Citation resolver (`roadmaps resolve`, main 11d9c27): two leads.
- NoPatchRuleByDiagonalizationPartII §1.1: the board-only supplier above.
- AlmostPeriodicityAndBohrSets §5.6: the planned addition of F01.

No Lean name was flagged. The earlier lead `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated` is the `to_additive` form of `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`, at `Mathlib/Combinatorics/Additive/Dissociation.lean` at the Mathlib pin.

Plan: `design.validate_plan` → `[]`. `design_summary`: "5 layers, 15 targets, 42 tests, 2 gaps (2 for suppliers)", unchanged.

Gate failures listed in the brief: none.

## For the maintainer

- **The F01 loop.** Rounds 1 to 3 of this design's review have each asked a design fix to write `additions/`, which only package-stage jobs may write. The same conflict kept RankTestsAndBlockApproximationPartII's design in review for fourteen rounds; ResolutionInPositiveCharacteristic's ended when review ~8 accepted full units in contracts and plan as the design-stage form. If the next review re-raises F01, a human decision ends it: either accept the design with its two planned additions, which the package lane must then deliver (its `package_problems` check enforces this), or let design fixes write `additions/`.
- **Two adders of SymbolicMethodAndCombinatorialClasses §6.5.** Open pull request #6060 adds `### 6.5 Two-row tableaux and Dyck words` to the same layer. The second to merge renumbers its addition and its citations. Here those are 3.2(a), route step 1, the route detail of 3.2, the Dependencies of Layer 3, the contract bullet and the plan's gap `noncrossing-split`.
- **A false dependency lead.** The overlaps report lists "SymbolicMethodAndCombinatorialClasses §6.5 … #6060 defines it … that pull request must merge first". The §6.5 cited here is this roadmap's own planned addition, not #6060's tableaux section, and nothing in 3.2 uses #6060. It should not become a merge-order dependency.
- **Merge order.** The intake should place this roadmap after NoPatchRuleByDiagonalizationPartII; the check above does so with board main's order.
- **Names other roadmaps cite.** None changed. No section id, heading or statement changed; only the wording of four citation sentences did.
- **Ownership against open pull requests.** No ownership changed this round. The only open pull request read for it was #6060, for C01.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §5 Signed representatives on a cut | 3.1; contract under AlmostPeriodicityAndBohrSets | reworded, as before. The filed "Addition to AlmostPeriodicityAndBohrSets §5.2 (the size of a dissociated set)" is the planned unit AlmostPeriodicityAndBohrSets §5.6 at the end of Layer 5, extending §5.2. This round only added the unit's title to two of its citations (route detail, Dependencies). |
| §6 Non-crossing chords and interval trees | 3.2; contract under SymbolicMethodAndCombinatorialClasses | reworded, as before. The filed "Addition to SymbolicMethodAndCombinatorialClasses §6.1 (a triangle on every pair that crosses no member of a non-crossing set)" is the planned unit SymbolicMethodAndCombinatorialClasses §6.5 at the end of Layer 6, extending §6.1. This round only added the unit's title to three of its citations (route step 1, route detail, Dependencies). |

No other filed section was touched.

## Beyond the filed text

None added this round.

## Doubts about the filed text

None.
