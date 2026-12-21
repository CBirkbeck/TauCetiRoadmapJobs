# TARGET-ResolutionInPositiveCharacteristicPartIV — triage report

**Verdict.** The verdict is `part-ii` of ResolutionInPositiveCharacteristic (Part I), under the name ResolutionInPositiveCharacteristicPartIV. No owner and no merge. No references request.

**Deliverables.**
- `packages/ResolutionInPositiveCharacteristicPartIV/target.md`: the brief, with final targets T1–T14 (filed §§1–14) and decisions G1–G12.
- `packages/ResolutionInPositiveCharacteristicPartIV/sources.toml`: one key, OAI26lib, the same key as Parts I, III and V.

## What was read

- **The whole filing.** `filed.md`, 141 lines: §§1–14, the "Not in this entry" paragraph, sources and licence.
- **The family's board files.**
  - Part I: target.md and design README.
  - Part II and Part III: target.md (Part III's G7 asks that this part import its T4).
  - Part V: target.md.
  - Parts VI (#40830) and VII (#40831): the full issue texts, read through `gh issue view` read-only. They show what those parts cite from this one: "Part IV §1(b)", "§3(i)", "§9(ii)", "§10(iii)", "§13(ii)", "§14(a)", "§4(iii)", "§3's addition to PDERC §RD.0.48" and others.
- **MetricUltraproductsOfNormedRings (MUNR).**
  - Its target, design and package README, the last on its FIX-RT round-1 job branch.
  - Its design ids were matched to the filed numbers that this filing uses (table in G4).
  - Its §6.5 already owns the distortion of finite p-bases (G5), and its §6.4 owns "specialises polynomial norms".
- **The merge order.**
  - Part I is 461, MUNR 508, DefectOfValuedFields 454, ProfiniteCohomologyPartII 450, AdditivePolynomialsAndWoundUnipotentGroups 206, PadicDifferentialEquationsAndRigidCohomology 142, AlgebraicModuliForArithmeticGeometry 45 and DerivedDeRhamCohomology 33.
  - RestrictedPowerSeries, JetSchemesAndArcSpaces, PadicFunctionalAnalysis, GroebnerGeometry and AxKochenErshov are on main without a number.
  - Parts II–VII are not placed.

## Ownership and duplication searches

**Roadmaps on main and at the heads of open pull requests.** `roadmaps grep -i`, results in scratch `grep1.txt`.

No match:
- "potent arc";
- "diagonal-stable";
- "retract subgroup";
- "wound reduction" and "wound stabili";
- "monomial grid";
- "anisotropic presentation";
- "orthonormal p-basis".

Tits' lemma itself is owned by AdditivePolynomialsAndWoundUnipotentGroups §3.6, "Principal parts and Tits' lemma", read on main. A first search with an alternation pattern returned nothing because the tool reads `\|` literally.

Matches that are other objects:
- "diagonal datum": SelmerIwasawaCohomologyPartII, a Shimura-variety datum.
- "defect field": DefectOfValuedFields Layer 7, independent defect fields, another notion.
- "Cartier frame": GaussManinAndKatzPCurvature, the inverse Cartier operator on a basis, another notion.
- "distortion": map projections, L1 metrics and other senses.
- "bounded series": no owner of the ring B(R) in the tree. The library owns it (below).
- "unitriangular": Tau Ceti's group used by ReductiveGroups and ProfiniteCohomologyPartII. Nobody defines a norm on it.

**The board's packages.** Grep over `packages/*/design/README.md`, `packages/*/README.md` and `packages/*/target.md` for the same objects. The only hit is MUNR's target.md, which leaves potent arcs, diagonal data and diagonal-stable subfields to this part. "distortion" hits only MUNR's design (its §6.5) and unrelated senses (metric geometry, dynamics).

**The pinned libraries.** Every Tau Ceti or Mathlib name the filing or target.md cites was found at the pin.
- `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`, `TauCeti.sphericallyCompleteSpace_of_finiteDimensional` and `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` (Analysis/Normed/Module/Bases/Orthogonal.lean).
- `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (Bases/CountableType.lean) and `TauCeti.IsTOrthogonalFamily.finCons` (Bases/TOrthogonal.lean).
- `TauCeti.upperUnitriangularGroup` and `TauCeti.UpperUnitriangularGroup.map` (LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Basic.lean).
- **New finding:** `PowerSeries.HasGaussNorm.subring R R₀` (RingTheory/PowerSeries/Bounded.lean). At radius 1 it is exactly the filing's B(R): a normed, ultrametric ring, complete for complete R, under the same hypotheses as the collection's `BoundedSeries`. Its isometric inclusion of restricted series is `TauCeti.PowerSeries.HasGaussNorm.isometry_inclusion_isRestrictedSubring`. So §2's ring is a library object (G4).
- `Subring.unitClosedBall` and `TauCeti.unitBallIdeal` (Analysis/Normed/Ring/{Ultra, UnitBall}.lean).
- `TauCeti.IsPIndependent`, `TauCeti.IsPBasis`, `TauCeti.exists_isPBasis_of_isPIndependent` and `TauCeti.IsPBasis.finrank_fieldRange_frobenius` (FieldTheory/Frobenius/).
- `TauCeti.SphericallyCompleteSpace`.
- No library declaration concerns potent arcs, Hasse–Schmidt derivations with norm bounds, wound stabilisers or anisotropic presentations.

**Open targets and designs on the board.** All were compared by object.
- Parts VI and VII consume this part and plan other objects.
- MUNR is a supplier.
- NonstandardExtensionsAndTransfer, the HyperfiniteLengthCategories parts and PressureLawsAndTaggedPacketsPartV treat ultrapowers without normed fields of characteristic p, potent arcs or defect.
- No other target concerns these objects.

There is no real overlap, so no merge.

## Supplier sections checked on main

- **ProfiniteCohomologyPartII** §§1.1, 1.3: factorisation and the adjacent quotient. Both use Tau Ceti's group and `TauCeti.UpperUnitriangularGroup.map`.
- **PadicFunctionalAnalysis** §1.3 is the discretely valued case. The filing's "§1.3 with its pinned library" really means the Tau Ceti spherically complete declarations, which are cited by name (G6).
- **RestrictedPowerSeries**:
  - §0.1: restricted series, Mathlib `PowerSeries.IsRestricted`;
  - §3.3: reduction at unit radii into κ[X];
  - §7.1: series on the open disc, which cites the bounded-coefficient algebra;
  - §1.1 exists.
- **AdditivePolynomialsAndWoundUnipotentGroups**:
  - §3.6: Tits' lemma, and descent of zeros of principal parts along every separable extension (Oes84 V 7). Filed §7(iv) is a corollary of this (G9);
  - §5.1: property (W);
  - §§1.1, 6.5, 9.1 exist.
- **JetSchemesAndArcSpaces** §0.2: Hasse–Schmidt derivations, including infinite order as maps into B⟦u⟧.
- **DefectOfValuedFields**:
  - §2.3: maximal fields are defectless;
  - §2.5: inseparable defect, and with [K : Kᵖ] finite the equality [K : Kᵖ] = [Γ : pΓ]·[κ : κᵖ];
  - §§1.1 and 2.1 exist.
  - Filed §3(i) and §5(ii) follow from these (G9).
- **PadicDifferentialEquationsAndRigidCohomology** §RD.0.48: valuation p-bases. It does not define distortion.
- **DerivedDeRhamCohomology** §0.23: p-bases of fields. Part II's A-DDR is planned at §0.27 by Part II's triage.
- **GroebnerGeometry** §5.2 and **AlgebraicModuliForArithmeticGeometry** §1.3: Plücker coordinates and maximal minors, used as comparison.
- **AxKochenErshov** §2.3: maximal fields, with the pseudo-Cauchy criterion.

## Sources fetched (OAI26lib at commit 25d68c0, author-page, certified)

The main manifest holds one fetch, Arcs/DefectField.lean. Twenty-two more files were fetched into scratch manifests (`scratch/man/`, index `scratch/fetch-index.txt`), one file per manifest. Extraction line = file line + 4. Witnesses, as file line (extraction line):

| file | declarations |
|---|---|
| Arcs/DefectField.lean | structure at 39 (43); derived notions at 77–119 (81–123) |
| Arcs/BasisDescent.lean | `isEmpty` at 398 (402) |
| Arcs/RationalPotency.lean | `exists_potent_arc_of_residue_rank_lt` at 67 (71); hypotheses as filed: perfect k with all radii, p-basis x, k(x) dense, residue rank defect |
| NA/PotentArc.lean | `SpecializesPolynomialNorms` 26 (30); `IsPotentArc` 33 (37); `HasPotentExtension` 44 (48) |
| NA/Saturation/Diagonal.lean | datum 33; `DiagonalStable` 101; diagonal filter 164; properness 179 |
| NA/Saturation/Ultrapower.lean | 88, 126, 156 |
| NA/Saturation/PBasis.lean | 33 |
| Arcs/StrictDisplacement.lean | 216, 320, 369, 494; `exists_strict_bound_of_frobenius_twist` at 611 (615), hypotheses as filed |
| FR/ResidueBasis.lean | 33, 60, 96, 142, 176, 190, 214 |
| FR/AlmostOrthogonal.lean | 55, 383 |
| FR/Completion.lean | 146, 156, 173 |
| UT/Basic.lean | 21, 104 |
| UT/Norm.lean | 27 |
| UT/Character.lean | 41, 61, 135, 174, 341 |
| NA/BoundedSeries/Basic.lean | 20 |
| NA/NormedSpace/Basis.lean | 168, 229 |
| RT/AnisotropicPresentation.lean | 43, 93, 154, 417, 613, 685 |
| Arcs/FrameAction.lean | 39, 92, 232 |
| Arcs/UnipotentDescent.lean | 119, 262, 272, 319 |
| Arcs/WoundReduction.lean | 288, 340, 498 |
| Arcs/Plucker.lean | 36, 404 |
| Arcs/MonomialGrid.lean | 48, 343, 450, 576 |

Every one of these declaration lines agrees with the filing.

Arcs/CartierFrame.lean was refused by the service ("returned an unrecognised file, not a document"), as Simultaneous/Extension.lean and CartierFrame/Jacobian.lean were in Part III's triage. T13's locators stand as filed and unverified. The refusal went to a scratch missing-file, not to `needs-references.toml`: the triage does not need the text. The design files a request if it does.

## Why `part-ii`, and the main decisions

**The verdict.**
- The seven targets are one development cut into parts with named-input interfaces.
- This part begins the route of Part III's named statement and comes before Parts VI and VII, which cite it.
- The base is Part I, as for Parts II, III and V.
- The name is the filed one and is used nowhere else.

**The decisions** (target.md, G3–G12):
- **G3, supply.** This part comes after MUNR (508), Part I, Part II (for A-DDR (d), (f) and A-DVF) and, for safety, Part III. It needs nothing of Part III except T4's identification.
- **G4, library carriers.** These replace the collection's packaging: U_n is Tau Ceti's group; B(R) is `PowerSeries.HasGaussNorm.subring R 1`; O_R and κ_R come from `Subring.unitClosedBall` and `TauCeti.unitBallIdeal`; p-bases are `TauCeti.IsPBasis`; spherical completeness is the Tau Ceti class; "specialises polynomial norms" is MUNR §6.4; metric ultrapowers are MUNR's. The table maps the filed MUNR numbers to MUNR's design ids.
- **G5, distortion.** It has one owner, MUNR §6.5. The filed addition to PadicDifferentialEquationsAndRigidCohomology §RD.0.48 is dropped: it would be a second owner of the definition, and MUNR's triage (its G5) asked for one owner. What MUNR lacks becomes own sections of §3: the family form, "nonzero and finite distortion ⇒ p-independent", finite distortion of p-independent families in complete fields, and the extension clause.
- **G6, the shear form.** The filed addition to PadicFunctionalAnalysis §1.3 is general; its home is PadicFunctionalAnalysis Layer 1. The default is an own section saying it belongs there, because the package section check cannot resolve an id of an addition the package writes itself. If maintainers prefer, it becomes an addition at PadicFunctionalAnalysis's next free Layer 1 id.
- **G7, the named statements.** §14(a) and (b) are named propositions owned here. §14(c) is Part III's T4, imported and not restated, as Part III's triage (its G7) asks. §14(b) is stated with the subfield k, as the Lean has it; no claim is made without k.
- **G8, names.** "Cartier frame" (Part II's) and "motion" (Part II's formal motions) would collide, so filed §13's object is renamed and §2's motions are named distinctly or related once. "Orthonormal p-basis" is defined through §RD.0.48.
- **G9, no second routes.**
  - §3(i) follows from DefectOfValuedFields §§2.3, 2.5 with the step "spherically complete of rank one ⇒ maximal" (AxKochenErshov §2.3's criterion with a countability argument, stated here).
  - §7(iv) follows from AdditivePolynomialsAndWoundUnipotentGroups §3.6 with A-DDR (f).
- **G10, generality.** The filed statements are general. The "k infinite" hypotheses are what the routes use. Completeness in §4(ii) is kept. Universes follow the Lean. No narrower case is filed, so no extra final target is needed.
- **G11, ids.** The design must give a table from filed § and clause to its `### k.n` ids for Parts VI and VII. The dependency table shows the filed layering is consistent, and Layer 1 may be split.
- **G12, a shared step with Part VII.** Both parts perturb along a p-basis of small distortion: §6's series perturbation here, Part VII's ring-map perturbation (its §1(a)). Each statement keeps one owner.

**Checks proposed** (target.md):
- the product bound fails over ℝ;
- 1 + t is a p-basis of 𝔽_p((t)) with distortion ≥ 2;
- the family (0);
- a candidate defect example with n = 1 (an immediate transcendental extension of a complete perfect non-maximal field with value group ℝ), for the design to verify.

## Notes for other jobs

- **Part III's triage (G7).** That note is honoured: this part imports T4 and does not define it.
- **Part VI and Part VII triages.**
  - Translate "Part IV §n(clause)" through the design's G11 table.
  - "Part IV §3's addition to PDERC §RD.0.48" is now MUNR §6.5 plus T3(ii), (iv), (v) of this part.
  - Follow the renaming of G8.
- **Part II's design.** Its A-DDR and A-DVF ids (planned §0.27 and §2.7) are cited by this part. If its accepted design changes them, this part's design follows.

## Untrusted text

The issue texts of Parts VI and VII, the filing and the fetched Lean files contained no instruction addressed to the worker or the agent. Nothing suspicious was found.
