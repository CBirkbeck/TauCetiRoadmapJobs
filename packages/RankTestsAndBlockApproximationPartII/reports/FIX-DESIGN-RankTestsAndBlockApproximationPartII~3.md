# FIX-DESIGN-RankTestsAndBlockApproximationPartII~3

Repair of the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~2` (review of `eeefbcc`): one finding, F01 (P2). The review lists no small corrections and no format notes. Its "For the human reviewers" items (the scope of the finite-field extension, the licence) are not findings, and nothing was changed for them. Files changed: `packages/RankTestsAndBlockApproximationPartII/design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied differently

Old: the Needs lines of 2.1, 2.3 and 2.4, the Layer 2 Dependencies, the routes, Conventions, Scope and both contracts cited the two additions by title. New: they cite DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5 by id. In plan.json, the suppliers name those ids, and each planned addition's `detail` carries the unit text as it goes into the supplier.

### What is applied, and what is disputed

- **Applied: citations by id.** The finding is right that a section with an id is cited by that id, not by its title (rule 6 for writing an addition). Every place that used the two statements now cites the id:
  - Needs lines: 2.1 (§2.5), 2.3 (§7.11 and §2.5) and 2.4 (§2.5);
  - routes: 2.1 Module structure, 2.3(a) and 2.4;
  - the Layer 2 Dependencies;
  - Conventions, the "Reading the library" bullets;
  - Scope and ownership;
  - the two `### From TauCetiRoadmap.…` contracts.

  No other place in the README names the additions; the Summary and the guide to the layers name them in words, without locators, as the overview rules require. The plan's summary and its `suppliers` entries now name the ids as well (`§7.11 (addition at the end of Layer 7)`, `§2.5 (addition at the end of Layer 2)`).
- **Applied in the form the design stage has: the units are written.** Each unit was written in its supplier's own form. Both units were checked with the worker's addition code against main `a47988c` (details below). Each unit's text is recorded, as it goes into the supplier, in the `detail` of its planned-addition entry in plan.json, so the package copies it. Each entry also records what the package adds with the unit:
  - for ZeroDimensionalIdeals, a theorem in its `Suggested.lean`, which states one headline per section; ZeroDimensionalIdeals has no list of downstream consumers;
  - for DeformationAndDerivedPatchingAlgebra, no declaration, since its `Suggested.lean` states layer headlines only; instead, one line for this roadmap in its downstream consumers.
- **Disputed: the files `additions.json` and `additions/<slug>.md`, and replacing the `gap:` prerequisites.** These are package-stage deliverables. Their absence at the design stage is not a defect. Evidence:
  - The planning rule for designs says that a prerequisite which another roadmap should state is planned "with `gap:<slug>` and a `gaps` entry with that `slug`, `needs`, `supplier` and `section`". It adds: "This is planning, not a contract: the package leaves no gap, and writes each entry as a supplier addition … In the README, list each planned addition under its supplier in 'Exact supplier contracts' as a section the package adds."
  - The design does exactly this. Its `gaps` entries name the supplier, the layer and the id (§7.11, §2.5), and the README lists each addition under its supplier as a "Section this roadmap adds".
  - The README contains no `gap:` token and no "must provide" contract.
  - A design-stage repair may change only `design/README.md`, `design/plan.json` and `sources.toml`. Any other file is refused as "not a deliverable of this job".
  - Replacing `gap:…` by `roadmap:ZeroDimensionalIdeals §2.5` in plan.json would record as supplied a section that main does not yet have. The planning rule prescribes the `gap:` form, so the prerequisites keep it.
- **Not moved back into this roadmap.** The other repair the rules allow, stating both results here in sections of their own, is ruled out by the first review's F03. That finding settled that both results are general, belong to these two active roadmaps on main, and do not fall under the own-section exception, which covers only completed or not-yet-merged suppliers. I agree on the mathematics: neither statement mentions corners, codes or setups.

### Placement and form of the units (checked at main `a47988c`)

- **DeformationAndDerivedPatchingAlgebra.** Layer 7 ends with `### 7.10`. The worker's `additions.accepted_ids` and `next_ids` (with `referenced_ids`) give `7.11`. `apply_addition` inserts the unit at the end of Layer 7, and `supplier_addition` reports `[]` (no problem). The unit has:
  - the `### 7.11 The length test for freeness` heading;
  - the statement, with the local form and the residue-degree-one form;
  - the route;
  - three Checks: k[ε]/(ε²) giving 1 < 2, 3 < 4 and 4 = 4; ℤ × ℤ/2; and n = 0 together with the zero ring;
  - a plain `Needs:` paragraph in Layer 7's form, naming Mathlib `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_eq_zero_iff`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank`, `IsLocalRing.map_mkQ_eq_top` and `IsLocalRing.length_restrictScalars`. All seven are at the pin (`RingTheory/Length.lean` lines 47, 168, 245, 271 and 292; `RingTheory/LocalRing/Module.lean:68`; `RingTheory/LocalRing/Length.lean:55`).
  - no source line: the statement is derived from those declarations.
- **ZeroDimensionalIdeals.** Layer 2 ends with `### 2.4`, and the accepted id is `2.5`. `apply_addition` and `supplier_addition` again report no problem. The unit has:
  - the `### 2.5 Monomial ideals of truncated polynomial rings` heading, in that roadmap's notation (`MvPolynomial σ K ⧸ …`, `x_i` the class of `X i`);
  - a "Route." paragraph;
  - four Checks: (x, y) and (x) in K[x, y]/(x², y²); the extreme ideals; the non-monomial ideal (x − y); and no variables;
  - an italic `*Needs:*` line, as in that layer: Mathlib `MvPolynomial.mem_ideal_span_monomial_image` and `MvPolynomial.basisMonomials`.
- **No second adder of either id.** `roadmaps overlaps` lists #3027 as the only open change to DeformationAndDerivedPatchingAlgebra; its Layer 7 also ends at §7.10. ZeroDimensionalIdeals has no open change, and no board package's `additions.json` names either supplier. `roadmaps grep` on main and the 419 open heads finds no other statement of the length criterion or of annihilators of monomial ideals in truncated polynomial rings.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | planned addition; the unit applies at the end of Layer 2 on main | yes: the ring A_e, its box basis, locality, and monomial ideals times modules | used with e = (m, B), m, B ≥ 1 where locality is used |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | planned addition; the unit applies at the end of Layer 7 on main | yes: the local form, with lengths equal to dimensions for residue degree one | 2.3(a) is its case for A_(m,B), of length mB |
| 2.3 | ZeroDimensionalIdeals §2.5 | as above | yes: the box basis of A_(m,B) (freeness of J) | mB > 0 gives e_i ≥ 1 |
| 2.4 | ZeroDimensionalIdeals §2.5 | as above | yes: the free-module part (𝔞F, its opposite-monomial test, dim F/𝔞F = ρ·#N(𝔞)) | 𝔞 = I_κ and I′_n are generated by monomials |

## Adversarial pass on the changed text

The statements of this roadmap are unchanged; only their citations changed. The two units are the contract statements, now in their suppliers' form. All rows below were recomputed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §7.11 main form | A = k[ε]/(ε²) with M = k (n = 1), A × k (n = 2), A² (n = 2); n = 0; the zero ring; A = ℤ, M = ℤ × ℤ/2 | lengths against n·length(A): 1 < 2, generator not a basis (ε kills it); 3 < 4, not a basis; 4 = 4, the standard basis; 0 = 0, empty family a basis of 0; length(A) = 0, every module 0, 0 = n·0, every family a basis; ∞ = 2·∞ but (0, 1) is torsion | true; finite length is needed | none |
| §7.11 local form | the same A with M = k, A × k, A², 0 | ρ = 1, 2, 2, 0; lengths 1 < 2, 3 < 4, 4 = 4, 0 = 0; for A², the family (1 + ε, 0), (0, 1) lifts the residue basis and is a basis | true | none |
| §7.11 algebra form | A = k[ε]/(ε²) over k; 𝔽₄ over 𝔽₂ | length_A(A) = 2 = dim_k A; length_(𝔽₄)(𝔽₄) = 1, but dim over 𝔽₂ is 2 (residue degree 2) | the residue-degree-one hypothesis is needed | none |
| §2.5 bases and locality | e = (2, 2); e = (3); σ empty; e = (0) | box {0,1}², dimension 4 = 2·2; dimension 3; A_e = K, box {0}, dimension 1 = empty product; (x, y)³ = 0 in A_(2,2), every degree-3 monomial having an exponent ≥ 2; e = (0) gives A_e = 0, not local | true; e_i ≥ 1 is needed for locality | none |
| §2.5 annihilator and test | e = (2, 2) with 𝔞 = (x, y), (x), 0, A_e; f = x + y and x + xy tested against (x) | N = {(0,0)} and Ann = K·xy (dim 1 = #N); N = {(0,0),(0,1)} and Ann = span{xy, x} = (x) (y·x ≠ 0, so y ∉ Ann); N = box and Ann = A_e; N = ∅ and Ann = 0; test monomials xy and x: x·(x + y) = xy ≠ 0, so x + y ∉ (x); x·(x + xy) = 0 and xy·(x + xy) = 0, so x + xy ∈ (x) | true in both directions | none |
| §2.5 free modules | F = A_(2,2)², 𝔞 = (x, y) | dim F/𝔞F = 2 = 2·#N; v is killed by xy exactly when both coordinates have no constant term, that is v ∈ 𝔞F | true | none |
| §2.5 monomial hypothesis | (x − y) in A_(2,2) | (x − y) = span{x − y, xy}; g(x − y) = a(x − y) + (c − b)xy for g = a + bx + cy + dxy, so Ann = span{x + y, xy}, of dimension 2, whose only monomial is xy | the test fails without the hypothesis | none |
| 2.3(a) via §7.11 | J = A_(2,2), r = 1; J = k⁴ with x = t = 0 | length 4 ≤ 1·4, equality, free; ρ = 4, length 4 < 4·4, not free (and not of size (2, 2, 1)) | agrees with the direct count of 2.3 | citation only |
| 2.4 via §2.5 | (m, B) = (2, 2), r = 1, κ = (1, 0) and (0, 1) | I_κ = (t, x) = 𝔪, N = {(0,0)}, quotient 1 = r·Σκ̂ = 1·(1 + 0); I_κ = (1, xt) = A, N = ∅, quotient 0 = r·Σκ̂ with κ̂ = (0, 0) | agrees with 2.4(a) and its Checks | citation only |
| hypotheses carried into the citations | 2.1 at m = 0 or B = 0; 2.3 and 2.4 with mB > 0 | 2.1 names A_(m,B) for every m, B (the zero ring when mB = 0), and uses locality only "for m, B ≥ 1"; mB > 0 gives e = (m, B) with both entries ≥ 1 | §2.5's hypothesis is met wherever it is used | none |

## Checks

Dependency check (`gate --candidate`), after the edits:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 188 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections`), after the edits:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:137: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:203: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:327: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:565: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:585: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:608: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:631: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 19 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **The 15 RankTestsAndBlockApproximation lines.** These are the lines the review set aside. They have only moved line numbers. Part I is a board design that precedes this roadmap in the merge order; it is neither on main nor an open pull request.
- **The four new lines** are the ids of the two planned additions, which the finding asked to cite. The check writes this README alone into a clone of main, where §7.11 and §2.5 do not yet exist.
- **Proof that these 19 lines are the only cause.** I built a scratch clone of main `a47988c` with:
  - the two units applied by `apply_addition` (as the port does);
  - Part I's board design README;
  - this README.

  There the content repository's `check_sections.py --roadmap RankTestsAndBlockApproximationPartII` prints `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`. The same check on the two suppliers also gives 0 errors.
- **Negative control.** With the ZeroDimensionalIdeals unit taken out again, exactly the three `ZeroDimensionalIdeals §2.5` lines (137, 177, 203) return.
- **Nothing else is new.** The edits add no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Other checks, run with the worker's own code:

- `design.validate_plan`: `[]`.
- `design.design_summary`: 6 layers, 28 targets, 64 tests, 2 gaps (2 for suppliers). This is unchanged; the two entries are the planned additions.
- The design lane's text scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids): no hits.
- `depgraph.sign_problems`: `[]`.
- `board.file_problems` on the three deliverables: `[]`.
- `gates.manifest_text_problems` on `sources.toml`: `[]`.
- `roadmaps resolve` lists only the Part I board-design citation, as before.

**Suggested.lean.** The design stage has no Lean file, so nothing was elaborated and no `#check` comparison was run.

**Ownership against open pull requests.** I checked the two statements against all 419 open heads and main with `roadmaps grep`, and ran `roadmaps overlaps` on both suppliers. Neither statement has another owner, and no one else claims either id.

**Sources.** Nothing was fetched, and no `needs-references.toml` was written. The units cite no source; each is derived from the Mathlib declarations its needs line names.

## For the maintainer

- **The package stage writes the two additions** from the `detail` of the plan's two planned-addition entries:
  - `additions/length-test-for-freeness.md` (DeformationAndDerivedPatchingAlgebra, Layer 7, §7.11), with one line for this roadmap in that roadmap's downstream consumers and no `.lean` unit;
  - `additions/monomial-ideals-of-truncated-polynomial-rings.md` (ZeroDimensionalIdeals, Layer 2, §2.5), with a `.lean` unit holding one theorem for ZeroDimensionalIdeals' `Suggested.lean`, named in the unit's first sentence in that roadmap's "Prove `name`:" form;
  - the two records in `additions.json`.
- **The package-stage section check will keep reporting the four §7.11/§2.5 lines.** Until a human changes it, that check writes only the package README into main and applies no additions. The README is sound, as the scratch proof above shows. Earlier packages escaped this by turning additions into own sections, but the first review's F03 rules that out here, so this needs a decision on the check rather than another edit.
- **No other roadmap is affected.** No id of this roadmap changed, and no name another roadmap cites changed.
