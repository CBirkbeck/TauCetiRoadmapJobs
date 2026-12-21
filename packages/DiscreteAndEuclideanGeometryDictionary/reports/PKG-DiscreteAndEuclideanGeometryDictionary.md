# PKG-DiscreteAndEuclideanGeometryDictionary

## Deliverables

The package folder is `packages/DiscreteAndEuclideanGeometryDictionary/`.

- `README.md`: the accepted design README (`design/README.md`, accepted by
  REV-DESIGN-DiscreteAndEuclideanGeometryDictionary~3 with no findings, no small corrections and no
  format notes) written out in the TauCetiRoadmap shape. It carries:
  - a new opening overview: the end goal in its first two sentences, then the four headline groups
    with the hypotheses of `Suggested.lean`, the nearest neighbours, and a guide to the layers
    below;
  - the Lean names of `Suggested.lean` in 1.9, 5.1–5.5, 6.2, 6.4, 7.1 and 7.2;
  - the corrections listed under "Corrections to the design text";
  - every Needs line and Dependencies paragraph updated for the library declarations the Lean
    statements use, and the supplier contracts extended to match;
  - every line at most 100 characters (a reflow that changes no word).
  All 7 layers, all 37 sections, every Check and every worked example of the design stay, under
  their design ids.
- `Suggested.lean`: 21 definitions (one inductive type with three constructors, and 20 `def`s)
  and 11 theorems. Each theorem carries `sorry`; every definition has a real body, and the one proof
  obligation in a definition (`apollonianGenerator`: S_i² = 1) is discharged by `decide`. First line
  `module`; 14 Mathlib modules and 3 Tau Ceti modules imported, no `import Mathlib`, no
  `set_option`.
- `metadata.toml`: `topic = "math.MG"`, `core = true`. The roadmap builds Euclidean and discrete
  geometry (core: geometry and combinatorics). LatticePackingsAndPerfectForms, the nearest main
  roadmap in subject, carries the same two keys.
- `sources.toml`: 18 sources, unchanged except the GT24 locator, refined from "§1, pp. 1–2" to
  "§1.1 and Remark 1.1, pp. 1–2; p. 2 (one-periodic and weakly periodic sets)" (GT24 line 33,
  §1.1; line 42, Remark 1.1; line 91, page 2, weakly periodic). No work is newly cited and nothing
  is requested: no `needs-references.toml` was written.
- `design/plan.json`: unchanged.
- `additions.json`: one record, for the plan's one gap `convex-polygon`, realised as this
  roadmap's own section 1.6, "Convex polygon (supporting)", in "Layer 1: Triangles, polygons and
  plane curves". Its natural owner, CombinatorialConvexPolytopes, is still an open pull request,
  so the section is stated here, and its text says where it belongs ("The notion belongs with the
  convex polygons of CombinatorialConvexPolytopes and is stated here in a section of its own").
  There is no unit under `additions/`: nothing is added to another roadmap.

## Headline theorems

The roadmap is a dictionary: it proves no theorem of the papers. Its deepest proved facts, those
the design's Summary names as headline facts, are listed first; each is stated in `Suggested.lean`.

| Headline theorem | README | Status | Lean name |
|---|---|---|---|
| For n ≥ 3, Φ_n(z) = z + z^{1−n}/(n − 1) is injective on \|z\| ≥ 1 | 1.9 | stated | `hypocycloidMap_injOn` |
| For n ≥ 3, the hypocycloid Φ_n(\|z\| = 1) is a Jordan curve | 1.9 | stated | `hypocycloid_isJordanCurve` |
| For n ≥ 3, ℂ ∖ Φ_n(\|z\| > 1) is the filled hull of the hypocycloid | 1.9 | stated | `hypocycloidRegion_eq_filledHull` |
| Descartes' circle theorem: the bend quadruple of a Descartes configuration is a Descartes quadruple | 5.3 | stated | `isDescartesQuadruple_bendQuadruple` |
| Every element of the Apollonian group preserves the Descartes form on ℝ⁴ | 5.5 | stated | `descartesForm_mulVec_of_mem_apollonianGroup` |
| Every element of the Apollonian group maps Descartes quadruples to Descartes quadruples | 5.5 | stated | `isDescartesQuadruple_mulVec_of_mem_apollonianGroup` |
| The bend quadruples of the configurations reached from a Descartes configuration by swaps form exactly its Apollonian orbit | 5.5 | stated | `bendQuadruple_reachable_eq_orbit` |
| Rows of the rigidity matrix are independent at a generic placement iff at some placement (so the generic rigidity matroid is well defined) | 6.4 | stated | `linearIndepOn_rigidityMatrix_iff` |
| In ℝ¹, at a placement with distinct points, rows are independent iff their edges form a forest (R_1 is the cycle matroid) | 6.4 | stated | `linearIndepOn_rigidityMatrix_one_iff` |
| The energy per site of a periodic charge distribution does not depend on the period | 7.2 | stated | `ionicEnergy_mul_period` |
| For an interaction represented as a Laplace transform on (0, ∞), the energy is the mixture of the Gaussian energies | 7.2 | stated | `ionicEnergy_eq_integral` |

Definitions declared because these statements need them, each with a real body:
`hypocycloidMap`, `hypocycloid`, `hypocycloidRegion` (1.9); `OrientedCircle` with
`OrientedCircle.interior`, `OrientedCircle.bend`, `OrientedCircle.circle`,
`OrientedCircle.IsTangentDisjoint` (5.1); `descartesForm`, `IsDescartesQuadruple` (5.2);
`IsDescartesConfiguration`, `bendQuadruple` (5.3); `IsDescartesSwap` (5.4);
`apollonianReflection`, `apollonianGenerator`, `apollonianGroup` (5.5); `rigidityMatrix` (6.2);
`IsGenericPlacement` (6.4); `periodCell`, `IsPeriodicCharge` (7.1); `ionicEnergy` (7.2).

Not statable at the pins: none. The module docstring says so.

## What the README could not support in Lean

Nothing among the headline statements. The other definitions (triangle classes, polygons,
tilings, parallelohedra, densities, autocorrelation and diffraction measures, packings, root
quadruples, missing curvatures, the rigidity matroid as a Mathlib `Matroid`, admissibility) stay
README targets, as the brief's acceptance-test rule requires; none is a headline. The cited
remarks of 5.4 on the gasket as a limit set have no carrier (limit sets of groups of Möbius maps)
and are recorded with their sources, as the design has them; they are not headlines of this
roadmap.

## Notions moved down from later roadmaps

None. Every supplier is on main or is a new roadmap folder in another author's open pull request
(GradedPosetsAndGeometricLattices, #6060 by another author, read at its head 2b09c67).

## Duplication sweep

Swept by object (not by name) in the pinned Mathlib (9a422c5b43) and Tau Ceti (f98bd9c3c2), on main
(18fd259), in the 423 open roadmap pull requests (`roadmaps grep`, which reads every open head,
including the 72 sibling checkouts), and in the board's packages.

Objects searched: Apollonian packings, Descartes quadruples and configurations, rigidity matrices
and matroids, parallelohedra, hyperuniformity, diffraction and autocorrelation measures, aperiodic
tiles, periodic tilings, translational tilings, hypocycloids (deltoid, astroid), bicentric and
tangential polygons and incircles, isosceles and obtuse triangles, regular polygons, eccentricity
of an ellipse, ionic crystals and charge distributions, row and linear matroids, convex polygons,
periodic and weakly periodic sets, asymptotic and upper densities, central symmetry.

Removals: none. No target of the design is stated elsewhere. What was found:

| Object | Found | Action |
|---|---|---|
| Delone sets | Mathlib `Delone.DeloneSet` (`Mathlib/Analysis/AperiodicOrder/Delone/Basic.lean`): a set bundled with packing and covering radii as data | Not a target here. Named in Conventions (point sets), in "Scope and ownership" and in the contracts; the Downstream consumers sentence that said a quasicrystal roadmap "would define Delone sets" now says it would take them from Mathlib. |
| Prototiles and placed tiles | Mathlib `DiscreteTiling.Prototile`, `DiscreteTiling.PlacedTile` (`Mathlib/Combinatorics/Tiling/Tile.lean`), for a group acting on a set; no tilings (no other file under `DiscreteTiling`) | 2.1(a) kept (Mathlib has no tiling); 2.1 and Scope say how A ⊕ F = G reads in Mathlib's language. |
| Axis-parallel rectangles | Mathlib `Complex.Rectangle z w` (`Mathlib/Basic/Complex/Basic.lean:842`), the closed product of intervals, degenerate when z and w share a coordinate | 1.5 kept (rotated rectangles, open and closed, with side lengths a ≥ b > 0); an agreement bullet and a Check added; Scope says so. |
| Regular polygons | RulerAndCompassConstructions (main) Layer 2 uses e^{2πi/n} for constructibility and defines no polygon | 1.4 kept; Scope names RulerAndCompassConstructions §2.2. |
| Isosceles, obtuse, regular, convex polygon, incircle on main | NBodyProblemAndCentralConfigurations (an isosceles configuration as an example), TensorProductCombinatorics ("obtuse corners" of hives), FuchsianOrbifolds §2.2 (hyperbolic convex polygons), NewtonPolygons (convex polygons as height functions), EllipticProblemsOnNonsmoothDomains (convex polygonal domains) | No definition of the same object; nothing to cite. |
| Densities | Tau Ceti `upperDensity` in `NumberTheory/ArithmeticStatistics/ArithmeticFamily/Density.lean` (densities of arithmetic families) and in `Geometry/MeasureTheory/Density.lean` (density of a measure at a point) | Different objects; 4.1 kept. |
| Tilings in Tau Ceti | `IsTiling` for lozenge tilings (`Combinatorics/Tiling/Lozenge/Tiling.lean`) and for cut equations in free groups | Different objects; 2.1 kept. |
| Linear (row) matroid | GradedPosetsAndGeometricLattices §2.4 (#6060) | Already cited by 6.3 (the design); unchanged at the new head 2b09c67. |
| Cycle matroid | TuttePolynomialAndArrangements §4.1 (main; same text at the #6060 head, where it is §4.1 too) | Already cited. |

Ownership against open work: no open pull request or board package states any object this
roadmap owns (every search above returned no open roadmap with these objects, apart from the
cited GradedPosetsAndGeometricLattices §2.4). The five nearest open roadmaps by vocabulary
(CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces, DelaunayTriangulations,
BodiesOfConstantWidth, CotangentLaplacianOfPlanarTriangulations) and the three on main
(RandomTessellations, MathematicalBilliards, TemperedDistributionsHomogeneousAndPrincipalValue) were
read by the design review; their scopes are unchanged at the index used here, and the overlap
report lists no shared roadmap, no second copy and no dropped id. No declaration of
`Suggested.lean` takes the fully qualified name of a declaration of another roadmap.

## Corrections to the design text

The accepted review left no notes to apply. Found in this package:

1. **Delone sets.** "A roadmap on Fourier quasicrystals would define Delone sets" → "would take
   Delone sets from Mathlib (`Delone.DeloneSet`)"; Conventions gain the Delone witness (ℤ ⊆ ℝ is
   Delone; ℕ ⊆ ℝ is a point set that is not relatively dense).
2. **Dual-lattice witness.** Conventions: "(2ℤ)* = ℤ/2" read as the cyclic group of order 2; now
   "(2ℤ)* = (1/2)ℤ".
3. **`QuotientAddGroup`** on the 7.1 Needs line and in the contracts is a namespace, not a
   declaration (it failed `#check` at the pin); now `QuotientAddGroup.mk`.
4. **Dimension one (6.4).** "In ℝ¹ a set of rows is independent exactly when its edges form a
   forest" holds at placements with distinct points, not at every placement; the bullet now says
   so, proves it from the signed incidence matrix, and a negative Check (the path 0–1–2 at
   p = (0, 0, 1)) is added. The generic statement is the special case.
5. **Single edge Check (6.4).** "independent in every dimension" → "in every dimension d ≥ 1"
   (for d = 0 every row is zero). The *Independence of p* bullet now says the equivalence holds for
   every d ≥ 0, with the d = 0 case.
6. **Laplace mixture (7.2).** "C_p = ∫ C_{e^{−t·}} dν(t) whenever the double sum and the integral
   converge absolutely together" → for every ν representing p on (0, ∞), under the energy's own
   absolute-convergence hypothesis alone, which by Tonelli is the joint absolute convergence; the
   bullet adds why ν({0}) = 0 for ε ≠ 0, d ≥ 1. Stated for every N-periodic ε (admissibility is not
   used); the definition paragraph says the expression makes sense for every N-periodic ε. A Check
   with p(r) = 1/r and its wrong-mixture control is added.
7. **5.1.** The half-plane is written as {z : Re(ū z) > c}, |u| = 1, the Lean model; a *Data*
   bullet says the interior determines the constructor and its data, so equality of oriented
   circles is equality of interiors (what `IsDescartesSwap`'s "D′ i ≠ D i" needs).
8. **Summary.** Rewritten to the brief's shape (end goal first, the headline statements with the
   Lean hypotheses, neighbours, a guide to the layers below).

Additions (agreements and Checks, no new targets): `Complex.Rectangle` agreement and Check in 1.5;
the `DiscreteTiling` sentence in 2.1; Scope's paragraph on Mathlib's neighbouring notions and
RulerAndCompassConstructions §2.2.

## Adversarial pass

On every statement written or changed here. Values are computed (exact, or numerically with a
script in the scratch directory; Lean `decide` where noted).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary end goal (claims about the papers) | JM20, Gar25, GT24, HKRS24 abstracts and titles | JM20 line 13: "settles the hot spots conjecture for triangles"; Gar25 lines 9–11: every convex 5-polytope tiling ℝ⁵ by translations is an affine image of a lattice Dirichlet–Voronoi polytope; GT24 and HKRS24 titles | Claims match the sources | none |
| Conventions, dual lattice | L = 2ℤ | {y : 2ky ∈ ℤ ∀k} = (1/2)ℤ; covol 2 | old "ℤ/2" ambiguous | corrected (2) |
| Conventions, Delone | ℤ, ℕ ⊆ ℝ | ℤ: distinct points at distance ≥ 1 > r for r < 1, every point within 1/2; ℕ: the point −R is at distance R from ℕ | ℤ Delone, ℕ not relatively dense | added |
| 1.5 `Complex.Rectangle` agreement | Rectangle 0 (2 + i); Rectangle 0 2 | [0, 2] × [0, 1], centre 1 + i/2, a = 2, b = 1; [0, 2] × {0}, interior empty | agreement for distinct coordinates, degenerate otherwise | added |
| `hypocycloidMap_injOn` (n ≥ 3) | n = 3: z = 1, −1, i; n = 2 control; 900 sample points with 1 ≤ \|z\| ≤ 3, n = 3–6 | Φ₃(1) = 3/2, Φ₃(−1) = −1/2, Φ₃(i) = −1/2 + i; Φ₂(i) = Φ₂(−i) = 0; min \|Φ(z) − Φ(w)\|/\|z − w\| on samples 0.0006, 0.0016, 0.003, 0.0049 > 0 | true for n ≥ 3; n = 2 fails, so the hypothesis is needed | none |
| `hypocycloidRegion_eq_filledHull` | \|z\| = 1.0001, n = 3, 4, 5 | min \|Φ_n\| = 0.5002, 0.66687, 0.7502 vs bound (n−2)/(n−1) = 0.5, 0.667, 0.75 | image of \|z\| > 1 avoids the disc of radius (n−2)/(n−1), so 0 ∈ P_n | none |
| `hypocycloid_isJordanCurve` | n = 3 | image of the compact circle under Φ₃, injective (row above) and continuous into Hausdorff ℂ | homeomorphism onto the image | none |
| astroid Check | t = 0.7 | (3/4)Φ₄(e^{0.7i}) = 0.447420 + 0.267361i; cos³ 0.7 = 0.447420, sin³ 0.7 = 0.267361 | agrees | none |
| `OrientedCircle` model | unit disc/exterior, lines Im z = 0 and 1, disc a r vs exterior a r | bends 1, −1, 0; parallel lines' circles meet only at ∞; same circle opposite orientations: interiors disjoint but circles meet in a circle, so not tangent | wrong models (unoriented circles, frontier in ℂ instead of ℂ̂) would lose the tangency at ∞ | Data bullet added |
| `IsDescartesConfiguration`, `isDescartesQuadruple_bendQuadruple` | (−1, 2, 2, 3) configuration of 5.3; reversed orientations | centre distances 0.5, 0.5, 0.6667 (exterior pairs, need r₂ − r₁ = 0.5, 0.5, 0.6667) and 1.0, 0.8333, 0.8333 (disc pairs, need r₁ + r₂); Q_D = 0, sum 6 > 0; reversed: sum −6 and overlapping interiors | theorem holds; the sign clause is what excludes the reversal | none |
| `descartesForm_mulVec_of_mem_apollonianGroup` | three random a ∈ ℝ⁴ | Q_D = −27.64567681 before and after each S_i (similarly −2.498955212, −22.972699477) | preserved | none |
| `isDescartesQuadruple_mulVec_of_mem_apollonianGroup` | (−1,2,2,3), (0,0,1,1), (−3,5,8,8), (−6,11,14,15) | sums before/after S_i: 6/22, 6/10, 6/10, 6/6; 2/6, 2/6, 2/2, 2/2; 18/66, 18/34, 18/22, 18/22; 34/126, 34/58, 34/46, 34/42 | sign kept (product 2t² + 2Σb² > 0) | none |
| `apollonianGenerator` (S_i² = 1) and S₁, S₄ Checks | all i; (−1, 2, 2, 3) | proved by `decide`; scratch `decide`: S₁(−1,2,2,3) = (15,2,2,3), S₄ fixes it | matrices as in the README | none |
| `bendQuadruple_reachable_eq_orbit` | (−1, 2, 2, 3); permuted (2, −1, 2, 3) | swaps give bends 15, 6, 6, 3 = S_i entries; permuted quadruple outside the orbit (largest entry 3 < 6) | ordered, swaps in place: true; arbitrary orderings: false, as the Check says | none |
| strip swap Check | new circle centre 1 + 7i/4, bend 4 | distances to i and 2 + i: 1.25 = 1 + 1/4; to Im z = 2: 0.25 | tangent | none |
| `rigidityMatrix` | K₃ at (0,0),(1,0),(0,1); collinear (0,0),(1,0),(2,0) | rank 3; rank 2 | entries as stated; special placements drop rank | none |
| `linearIndepOn_rigidityMatrix_iff` | K₄ random in ℝ²; complete graphs d = 3, n = 2, 3, 4; d = 2, n = 2, 3; d = 0 | ranks 5; 1, 3, 6 vs dn − d(d+1)/2 = 0, 3, 6; 1, 3 vs 1, 3; d = 0: no columns, rows independent iff empty, generic condition vacuous | equivalence true for every d, formula for n ≥ d only | d ≥ 0 noted |
| `linearIndepOn_rigidityMatrix_one_iff` | path 0–1–2 at (0,0,1) and (0,1,3); C₄ at (0,1,3,7) | ranks 1 and 2; C₄ rank 3 | forest independent at distinct points, dependent at a collision; cycle dependent | corrected (4), Check added |
| `periodCell`, `IsPeriodicCharge` | ℤ, N = 2, 4, ε = (−1)^x | K₂ = {0, 1}, K₄ = {0, …, 3}; sums 0, square sums 2, 4 | as 7.1 | none |
| `ionicEnergy_mul_period` | ℤ, ε = (−1)^x, p = e^{−r}, N = 2 and 4; ℤ² rock salt | θ₄(0 \| i/π) = 0.3006258009; C = −0.6993741991 for N = 2 and N = 4; ℤ²: −0.9096241279 = θ₄² − 1 | period-independent; Gaussian Checks agree | none |
| `ionicEnergy_eq_integral` | p(r) = 1/r, ν = Lebesgue on [0, ∞), ε = (−1)^x on ℤ; wrong mixture e^{−t}dt | C_p = −1.644934067 (−π²/6 = −1.644934067); ∫_{e^{−14}}^{e^{7}} (θ₄(0 \| is/π) − 1) ds = −1.644933235 (missing tail of order e^{−7}); e^{−t} mixture −0.727970945 = π/sinh π − 1 | mixture holds; wrong normalisation detected | statement simplified (6), Check added |
| ν({0}) = 0 argument | p = 1 + 1/r (ν = δ₀ + Lebesgue), ε = (−1)^x | Σ_{x≠y} \|ε(x)ε(y)\|(1 + 1/(x−y)²) = ∞ | hypothesis fails, as the bullet says | added |
| Lean context (binders) | `#check @` of 34 declarations | lattice instances, `Finite V`, `DecidableEq V`, `0 < N`, `0 < k`, `3 ≤ n` present in the theorems that use them | no hypothesis lost | none |
| Generality, README vs Lean | rigidity (any d), ionic (any periodic ε, lattice with basis), hypocycloid (n ≥ 3) | README states the same generality in 6.4, 7.2, 1.9 | equal | README adjusted (5, 6) |

Unused hypotheses: in `ionicEnergy_mul_period` the summability hypothesis is not needed for the
equality of the Lean `tsum`s (they are invariant under the shift x ↦ x + Nz even when they do not
converge); it is kept because the README defines the energy only under it. `0 < N` matches the
README's N ≥ 1 (for N = 0 both sides are degenerate).

## Elaboration

Command: `lake env lean` on `packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean` (given
by its absolute path), run from the content checkout. Output, verbatim:

```text
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:81:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:87:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:94:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:161:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:190:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:198:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:206:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:232:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:242:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:275:8: warning: declaration uses `sorry`
packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:287:8: warning: declaration uses `sorry`
```

Exactly 11 `sorry` warnings, one per theorem; no other message. The three Tau Ceti imports have
object files at the pin; no `lake build` was needed. The import header came from `#min_imports`
(run on a draft with `import Mathlib`, then removed), plus a few modules that look needed
(`PiL2`, `GeneralLinearGroup.Defs`, `GCDMonoid.Finset`, `Data.Set.Card`, `Tactic.FinCases`,
`Bochner.Basic`, `Logic.Relation`, `LinearIndependent.Defs`); the file elaborates with it.

## `#check @` on every declaration

A scratch copy of the file with `#check @name` for 34 declarations (the 11 theorems, the 20 `def`s
and the three constructors of `OrientedCircle`) was elaborated once. Every elaborated type
matches its README statement: the lattice instances (`DiscreteTopology`, `IsZLattice ℝ L`) and the
positivity hypotheses are in the signatures of the theorems that need them, `Finite V` and
`DecidableEq V` in the rigidity theorems, `3 ≤ n` in the hypocycloid theorems; the definitions keep
only their own binders (`rigidityMatrix` needs `DecidableEq V`, the energy definitions need only
the basis). Nothing changed as a result.

## Library names in the README

The citations tool checked roadmap citations only ("no pinned Lake packages on this host"), so every
backticked Mathlib and Tau Ceti name of the README (120 names) was checked by `#check` at the pins.
All resolve except `QuotientAddGroup` (a namespace; replaced by `QuotientAddGroup.mk`, correction 3).
Two Tau Ceti lemmas, `TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets` and
`TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`, live in modules without object
files on this host; they were confirmed in source at the pin
(`TauCeti/Analysis/Convex/Polyhedron/Facet.lean:207`, namespace `TauCeti.IsConvexPolyhedron`;
`TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/Topology.lean:64`, namespace
`TauCeti.LocallyFiniteMeasure`). Other roadmaps' names (`voronoiCell`, `IsGraphicMatroid`,
`IsLinearMatroid`, `IsConvexPolytope`, `IsFacet`, `infFlexes`, `bar`, `regularReuleauxVertex`)
appear only as comparisons with their roadmap named. Every backticked name of this roadmap's own is
declared in `Suggested.lean`, and every declaration of `Suggested.lean` appears in the README.

## Dependency check

```text
depcheck: 70 roadmaps, 255 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. The merge order lists this roadmap at line 475, right after its
last supplier on main, MathematicalBilliards.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes (main) | yes | polygonal tables over Tau Ceti simple polygons |
| 1.9 | ConformalMapping §5.3 | yes (main, completed) | yes | Jordan separation; bounded component = filled hull minus the curve |
| 1.10 | EllipticIntegrals §8.1 | yes (main) | yes | γ(t) = a cos t + i b sin t, e = √(1 − b²/a²), 0 < b ≤ a |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes (main) | yes | `voronoiCell A`: compact convex polytope, ℤⁿ-translates tile |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes (main) | yes | same; positive definite A |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes (main) | yes | point measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes (main) | yes | vague topology |
| 4.3 | ThetaSeries §1.1 | yes (main) | yes | Poisson summation over a full lattice |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes (#6060 head 2b09c67, a new folder by another author) | yes | linear matroid of a finite family over a division ring, rank = dimension of span |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes (main; same §4.1 at the #6060 head) | yes | cycle matroid: independent iff `SimpleGraph.fromEdgeSet I` acyclic |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes | yes | rank n − c(A) |
| 7.2 | SpecialFunctionsTheta §1.1 | yes (main) | yes | θ₄(z \| τ) = Σ (−1)ⁿ q^{n²} e^{2inz}, q = e^{iπτ} |

The overlap report lists no open pull request that drops an id cited here.

## Sources

No new source, no request. GT24's locator refined (above). McM26 stays `uncertified`, settled, cited
by its locator only, not requested again. Locators of the README were not changed except where the
design already had them.

## Filed text

The filed text is one board issue (#41460), a dictionary of 32 definitions in five filed layers.
The README carries all 32, in seven layers (the filed Layer 1 → Layer 1; filed Layer 2 → Layers 2,
3 and 4; filed Layer 3 → Layer 5; filed Layer 4 → Layer 6; filed Layer 5 → Layer 7).

| Filed section | Where | Mark | Note |
|---|---|---|---|
| Isosceles triangle | 1.1 | reworded | In any Euclidean affine space; apex by index; axis through apex and base midpoint, proved perpendicular. Checks 1–3 carried. |
| Obtuse triangle | 1.2 | same | Check 2's criterion is the law-of-cosines API, with the 2-3-4 Check. |
| Superequilateral triangle | 1.3 | same | Subequilateral included as filed; Check 3 is the "Two formulations" API. |
| Regular polygon | 1.4 | corrected: F04 | Filed: "BodiesOfConstantWidth's `regularReuleauxVertex n w` is the case c = 0, φ = 0, r = w/(2cos(π/(2n)))". Now: for n ≥ 2 and w > 0, k modulo n; w = 0 gives the zero family, which is no regular polygon. Rest as filed. |
| Rectangle | 1.5 | same | "Eccentricity" kept, "aspect ratio" as synonym; Check 3 split into API and Check. Agreement with Mathlib `Complex.Rectangle` added. |
| Incircle of a polygon | 1.7 | reworded | Tangent to the line of each side; "one point, lying on the side" is the first API bullet. Convex polygons stated as 1.6. Pitot's converse left out as filed. |
| Bicentric polygon | 1.8 | same | All filed Needs cited. |
| Hypocycloid | 1.9 | reworded | Similar images of Φ_n(unit circle), the filed "up to similarity" form; rolling circle an API bullet; injectivity, Jordan curve and region now Lean headlines. |
| Eccentricity of an ellipse | 1.10 | reworded | Definition and Checks 1–4; the EllipsoidalFiguresOfEquilibrium sentence carried as the spheroid Check (REV-DESIGN~2 F02); EllipticIntegrals §8.1 a supplier. |
| Translational tiling | 2.1 | same | Split into (a) discrete and (b) measurable; Mathlib's prototiles named. |
| Periodic set | 2.2 | reworded | The filed "weakly periodic" (A + h = A, h ≠ 0) is 2.2(b) under GT24's name "one-periodic"; GT24's "weakly periodic" (finite disjoint union of one-periodic sets) is 2.2(c). Both filed Checks hold for both. See Doubts. |
| Parallelohedron | 3.2 | same | Check 3 is the affine-covariance API. |
| Affinely Voronoi parallelohedron | 3.3 | reworded | Through `voronoiCell A` of LatticePackingsAndPerfectForms §3.1; the filed DV₀(Λ) and inner-product forms are API bullets. |
| Lattice of a parallelohedron | 3.4 | reworded | Facet vectors 2(b(F) − b(P)); equal to the filed 2c_F for centred P with centrally symmetric facets. |
| Free direction of a parallelohedron | 3.5 | same | Check 3 an API bullet. |
| Aperiodic tile | 2.3 | reworded | For every subset of an abelian group and measurable Σ ⊆ ℝᵈ; Check 3 the covariance API. |
| Asymptotic density of a point set | 4.1 | same | Open balls; Check 1 gives both counts. |
| Autocorrelation measure | 4.2 | same | Real R, sequences of radii, van Hove sequences. |
| Diffraction measure | 4.3 | reworded | Positive measure whose tempered distribution is the transform of γ; temperate growth from translation boundedness. |
| Stealthy hyperuniform point set | 4.5 | corrected: F03 | Filed Check 2: "Finite unions of translates of one lattice are stealthy". Now: unions of m ≥ 1 distinct cosets; the empty union is not stealthy. Hyperuniformity (4.4) is a hypothesis as filed. |
| Apollonian circle packing | 5.4 | reworded | Configuration in 5.3; "up to Euclidean motion" as congruence possibly reversing orientation; limit-set sentence a cited remark. Swaps in Lean via `IsDescartesSwap`. |
| Apollonian group | 5.5 | reworded | "The Descartes quadruples of a packing form a single 𝒜-orbit" stated precisely: ordered bend quadruples of configurations reached by swaps in place (now `bendQuadruple_reachable_eq_orbit`), unordered ones up to permutation. See Doubts. |
| Integral Apollonian circle packing | 5.6 | reworded | Four smallest curvatures with multiplicity; agreement with GLMWY03's root quadruple. |
| Missing curvature of an Apollonian packing | 5.7 | same | |
| Oriented curvature of a generalized circle | 5.1 | same | Lean model `OrientedCircle`; Check 4 carried, its tangency half in the Möbius API. |
| Descartes quadruple | 5.2 | same | Checks 1–4 carried; `IsDescartesQuadruple`. |
| Edge function of a framework | 6.1 | same | Planar frameworks of SwitchingGamesForestCountsAndBracedGrids an agreement bullet. |
| Rigidity matrix | 6.2 | same | `rigidityMatrix`; `infFlexes` an agreement bullet. |
| Generic rigidity matroid | 6.4 | same | Row matroid via 6.3 and GradedPosetsAndGeometricLattices §2.4; independence of the generic p and dimension one now Lean headlines. |
| Generically rigid graph | 6.5 | reworded | Check 2's "only applies for \|V\| ≥ d + 1" written "#V ≥ d" (see Doubts); the definition's "for \|V\| ≥ d + 1 that rank is …" kept. |
| Periodic charge distribution | 7.1 | same | `periodCell`, `IsPeriodicCharge`. |
| Ionic crystal energy | 7.2 | reworded | As filed, with absolute summability; Check 4 via representing measures on (0, ∞), now `ionicEnergy_eq_integral`, under the energy's own hypothesis; Check 3's θ₄(e^{−t}) written θ₄(0 \| it/π). |

Filed citations outside the numbered entries: CombinatorialConvexPolytopes (1.6, Scope),
MathematicalBilliards §7.1 (1.6), BodiesOfConstantWidth (1.4 agreement), KleinianGroups §0.1
(Scope, with the remark that Layer 5 uses Mathlib's GL₂(ℂ) action), ConformalMapping (§5.3 in 1.9),
TuttePolynomialAndArrangements §4.1 (6.4, 6.5), SwitchingGamesForestCountsAndBracedGrids §4.0
(6.1, 6.2 agreements), ThetaSeries Layer 1 (§1.1 in 4.3), SpatialPointProcessFoundations Layer 1
(§§1.1, 1.2), LatticePackingsAndPerfectForms (§3.1), SpecialFunctionsTheta (§1.1),
Completed/OneParameterSemigroups (Tau Ceti contract of 7.2), AlmostPeriodicityAndBohrSets Layer 8
(Scope: used by no definition). MatroidOptimization (matroid rank functions) is not cited: REV-DESIGN
F05 moved 6.3 to the linear matroid of GradedPosetsAndGeometricLattices §2.4, and ranks are Mathlib's
`Matroid.eRk`.

The filed rule "Suggested.lean declares the definitions that the pinned libraries can already
express, and the checks as statements where they are short" is a rule about the file's form, not a
numbered statement. The brief makes `Suggested.lean` an acceptance test of headline theorems, with
definitions only where a headline needs them and no declarations mirroring Checks; that rule is
followed, and every definition and Check stays in the README.

End goal: the filed "Why it matters" opens with the papers whose main theorems need these
definitions and names no roadmap that states them. The Summary's first two sentences state that end
goal as mathematics (four of the papers' main theorems by name, the rest by subject), and name no
roadmap for it.

## Beyond the filed text

Beyond the design's own additions (its report lists them: supporting sections 1.6, 3.1, 4.4, 5.3,
6.3; GT24's weakly periodic sets; wider generality; root-quadruple agreement; the BFS26 diagonal;
translation invariance and temperate growth for point sets; further Checks), this package adds:

- the eleven Lean statements and twenty-one definitions of `Suggested.lean`;
- the *Data* bullet of 5.1, the d ≥ 0 remark and the distinct-points form of dimension one in 6.4,
  the Laplace-mixture bullet of 7.2 for every representing measure and every periodic ε;
- Checks: `Complex.Rectangle` (1.5), the colliding path in ℝ¹ (6.4), p(r) = 1/r and the wrong
  mixture (7.2);
- library and roadmap pointers: `Delone.DeloneSet`, `DiscreteTiling.Prototile`,
  `DiscreteTiling.PlacedTile`, `Complex.Rectangle`, RulerAndCompassConstructions §2.2.

## Doubts about the filed text

Carried from the design report and still held; nothing new:

1. **Weakly periodic (2.2).** The filed "weakly periodic" (A + h = A, h ≠ 0) is GT24's
   one-periodic; GT24 (Remark 1.1 and p. 2, line 91) reserves "weakly periodic" for finite disjoint
   unions of one-periodic sets. Both are stated, under GT24's names; both filed Checks hold.
2. **Apollonian orbit (5.5).** For ordered quadruples in arbitrary order the filed single-orbit
   statement fails: (2, −1, 2, 3) is a Descartes quadruple of the packing of (−1, 2, 2, 3) outside
   its orbit. It holds for swaps in place, and up to permutation.
3. **Rigidity count (6.5, Check 2).** "Only applies for |V| ≥ d + 1" should read "for #V ≥ d": at
   n = d the formula gives (d choose 2), the true rank (d = 2, 3: 1 and 3, computed above).
4. **"Up to Euclidean motion" (5.4)**, **the limit-set sentence (5.4)**, **facet centres (3.4)**,
   **misattributed owners** ("TranslationalTilings", "ApollonianCirclePackings", central symmetry in
   CombinatorialConvexPolytopes, "Hyperuniform point set (another entry of the list)", "Mathlib
   matroids (row matroid of a matrix)"), **KleinianGroups §0.1**, **ConformalMapping for the
   hypocycloid**, **EllipsoidalFiguresOfEquilibrium (pr 3455)** (closed; its text cannot be opened),
   **the open-ball density count (4.1)** and **the ionic energy's diagonal and Bernstein interval
   (7.2)**: as in the design report's Doubts, unchanged.

## Suspicious text

None. No text read (filed text, design, reports, supplier READMEs, pull-request heads, sources) was
treated as an instruction.
