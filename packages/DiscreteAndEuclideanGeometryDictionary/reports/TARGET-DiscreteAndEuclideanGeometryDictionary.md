# TARGET-DiscreteAndEuclideanGeometryDictionary — triage report

Verdict: **design**, name DiscreteAndEuclideanGeometryDictionary, no base, no owner. The filed target is a dictionary of 32 definitions from discrete and Euclidean geometry that 14 recent papers need to state their main theorems. No roadmap on main, no open roadmap pull request, no board package and neither library owns any of them, and none of the open board targets overlaps it. It becomes a new roadmap of 36 sections in seven layers (`target.md`).

## What was searched

- **Open board targets and designs.** Every open target issue listed in the brief was read in full on TauCetiRoadmapJobs (#41461–#41469 and #40836). None states a notion of this list; none is a dictionary over the same area. No merge.
- **The name.** "DiscreteAndEuclideanGeometryDictionary" has no hit in `roadmaps list`, on main, in the merge order (`merge-order/ORDER.txt`, 539 entries) or among the board packages.
- **Roadmaps on main and in open pull requests.** `roadmaps grep` for Apollonian, Descartes quadruple and configuration, Soddy, hyperuniform, stealthy, parallelohedr, Voronoi conjecture, translational til, periodic tiling, aperiodic, rigidity matroid, rigidity matrix, generically rigid, Born, ionic, charge distribution, hypocycloid, deltoid, astroid, bicentric, tangential, incircle, isosceles, obtuse, regular polygon, rectangle, eccentricity, autocorrelation, diffraction, asymptotic density. Results:
  - no owner for any of the 32 definitions;
  - "autocorrelation" appears only for stationary time series and Gowers norms, "diffraction" only for time-harmonic scattering, "aperiodic" only for Markov chains, words and ergodic theory, "density" of sets of integers only in the Schnirelmann density roadmap (open, #6473), a different notion;
  - isosceles triangles, incircles and regular polygons appear only as words inside proofs and Checks of other roadmaps; RulerAndCompassConstructions Layer 2 constructs the vertex e^{2πi/n}, not the polygon;
  - KleinianGroups §0.1 is the action of PSL(2, ℂ) on hyperbolic 3-space, not on the Riemann sphere.
- **The owners named in the filed text.** Each was checked:
  - CombinatorialConvexPolytopes (open #4859): `IsConvexPolytope` (convex hull of a finite set), faces as exposed sets, `IsFacet`; no centrally symmetric set.
  - BodiesOfConstantWidth (open #3360): `regularReuleauxVertex n w k = ρ e^{2πik/n}`, ρ = w/(2 cos(π/(2n))).
  - SwitchingGamesForestCountsAndBracedGrids (open #3461): planar frameworks, `infFlexes p bar`, `IsInfRigid`.
  - GradedPosetsAndGeometricLattices (open #6060, §2.4): `IsLinearMatroid`.
  - LatticePackingsAndPerfectForms §3.1: `voronoiCell A`.
  - ThetaSeries Conventions 1 and 4 and §1.1; SpatialPointProcessFoundations §§1.1–1.2; SpecialFunctionsTheta §1.1; TuttePolynomialAndArrangements §4.1; EllipticIntegrals §8.1; MathematicalBilliards §7.1.
  - EllipsoidalFiguresOfEquilibrium: pull request #3455 was closed without merging on 2026-12-17.
  - "TranslationalTilings", "ApollonianCirclePackings", "MatroidOptimization", "AlmostPeriodicityAndBohrSets", "ConformalMapping": either no such roadmap, or not needed by any definition.
  - None of the four open pull requests is in the merge order.
- **Mathlib and Tau Ceti at the pins.** Found and cited:
  - Mathlib: triangles (`Affine.Triangle`, `Affine.Simplex.Equilateral`, `AcuteAngled`, all angles strictly below π/2), `insphere`/`inradius`, spheres with `IsTangent`, `Concyclic`, `Polygon` (a vertex family `Fin n → P`), `IsExposed`, `Set.extremePoints`, `OnePoint.instGLAction`, `IsZLattice`, `MeasureTheory.Measure.support`, tempered distributions and their Fourier transform, matroids, `AlgebraicIndependent`.
  - Tau Ceti: `Polygon.IsSimple`, `ZLattice.dual`, Poisson summation, `TauCeti.IsCompletelyMonotone` with `TauCeti.exists_representsLaplace_of_isCompletelyMonotone`.
  - Not found: no generalised circle, polytope, linear matroid, autocorrelation or diffraction notion in either library.
- **Sources.** All 12 papers of the filed list were located. Eleven are on arXiv and were fetched and recorded as certified. The twelfth, McMullen's paper, is paywalled; the service refused the copy on the author's departmental page, whose address does not name him, so it is recorded uncertified. Four more were fetched because the definitions need them: GLMWY03, LMW02, TS03 and BH24. Judge–Mondal was refetched as arXiv v4, because v5 is the erratum alone.

## What was found, definition by definition

Every filed Check was recomputed by hand; all hold, with the corrections below. A short script computed the Apollonian orbit of (−1, 2, 2, 3) modulo 24: {2, 3, 6, 11, 14, 15, 18, 23}. It also listed the curvatures of that packing up to 60, and none of the admissible ones is missing.

- **Layer 1 (triangles, polygons, curves).**
  - CGY26 line 104–106 gives the apex-angle definitions of sub- and superequilateral triangles.
  - KM26 Definition 1.3 (OCR text) defines bicentric quadrilaterals.
  - GL26 line 80–82 has the regular-polygon pinwheels.
  - Hag26 line 94–95 has the rectangles in the maximal operator.
  - The filed "eccentricity" of a rectangle is renamed aspect ratio, so that 1.10 keeps the word.
  - A convex-polygon section (1.6) is added: the convex polygons of CombinatorialConvexPolytopes are in an open pull request outside the merge order.
  - The hypocycloid's univalence on the exterior disc is proved directly (1.9 Check 5) instead of citing a conformal-mapping roadmap.
- **Layer 2 (tilings).**
  - GT24 line 33–44 and 63–73: periodic means a finite union of cosets of a finite-index subgroup. GT24 calls a set with one period "one-periodic" and reserves "weakly periodic" for finite disjoint unions of one-periodic sets. The filed text used "weakly periodic" for the former; both are kept, under GT24's names.
  - New Check: ℝᵈ has no proper finite-index subgroup, so point sets need the lattice form.
- **Layer 3 (parallelohedra).**
  - Gar25 line 183–226 (Definitions 2.1–2.3) and line 375–391 (Definition 2.13, Lemma 2.14).
  - The filed "centre of the facet" of a parallelohedron "centred at the origin" presupposes the Minkowski central symmetry theorem. The vertex barycentre replaces it; it needs no hypothesis.
  - "Affinely Voronoi" is stated through LatticePackingsAndPerfectForms §3.1's `voronoiCell A`, with the Cholesky translation (B maps `voronoiCell (BᵀB)` onto the Dirichlet–Voronoi cell of Bℤⁿ) as a Check.
  - Convex polytopes, facets and central symmetry form a supporting section (3.1), for the same merge-order reason as 1.6.
- **Layer 4 (point sets).**
  - AKKV25 Definition 2.8 (rendered page 7) gives both definitions of hyperuniformity. Its form (1) divides the number variance by vol(B_R)² and averages over the same ball. Every set with a uniform density satisfies that, so it is weaker than hyperuniformity. The standard normalisation divides by vol(B_R) (TS03 eq. (3) and (41); BH24 line 50–55 and Definitions 3.1–3.2).
  - The roadmap defines hyperuniformity by the spectral form (2), as a supporting section (4.4). The filed list's "another entry" for it does not exist.
  - Stealthy hyperuniformity implies hyperuniformity, so the filed hypothesis is dropped.
- **Layer 5 (Apollonian packings).**
  - HKRS24 line 1848–1863: Descartes quadruples with positive sum, root quadruple, missing curvature.
  - HKRS24 line 1949–1959: Proposition 2.1, the residue types.
  - HKRS24 line 2028–2035: the moves, "up to permutation".
  - GLMWY03 Definitions 2.1 and 3.1, Theorem 3.2 and line 1687–1688 (the root-quadruple inequalities).
  - LMW02 line 24–62: Descartes configurations and oriented curvature.
  - The filed order is reversed so that bends and quadruples precede packings. A Descartes-configuration section (5.3) is added.
  - The root quadruple is stated by GLMWY03's inequalities, because "the four smallest curvatures" is ambiguous for the strip packing.
  - The single-orbit claim is corrected to "up to permutation".
  - The gasket and the parabolic-generator remark are dropped, since no census paper needs them.
- **Layer 6 (rigidity).**
  - GJKV25 line 123–147: their R(G, p) is the full Jacobian, twice the filed matrix; the row matroid is unchanged.
  - The rank of complete graphs holds for n ≥ d (GJKV25 property (a)), sharper than the filed n ≥ d + 1.
  - The rigidity matrix is written without any edge orientation (each endpoint gets its own position minus the other's).
  - Generic independence is shown equivalent to independence at some placement, which also gives the matroid axioms.
- **Layer 7 (charges).**
  - BFS26 line 3054–3070 and 3202–3214 (Appendix A.4, (A.3), rendered page 48): the energy sums over all x ∈ Λ, including x = y. The filed formula excludes the diagonal. On admissible distributions the two differ by p(0). Both are stated: the off-diagonal one as the general form, and BFS26's as E + p(0).
  - The θ₄ Check is restated in SpecialFunctionsTheta's notation, θ₄(0 | it/π) − 1.
  - The periodicity is basis-free (invariance under NL).

## Why this verdict

- **Not a duplicate, not a merge.** No owner exists for any notion, and no open target overlaps.
- **Not a Part II.** No roadmap is a natural base: the notions come from seven unrelated areas, and the filed text asks for one dictionary with one place per notion.
- **Design.** The definitions are short and statable with the libraries at the pins, apart from the carriers listed under Risks. The roadmap only cites the existing owners (Mathlib, Tau Ceti, six roadmaps on main) and adds the four supporting sections that the "no gaps" rule requires.

## Notes for the design

- Re-check the merge order for CombinatorialConvexPolytopes, BodiesOfConstantWidth, SwitchingGamesForestCountsAndBracedGrids and GradedPosetsAndGeometricLattices. Any of them that has entered it should be cited in Needs lines instead of agreement remarks, and 1.6/3.1 should shrink accordingly.
- `voronoiCell` is a roadmap definition, not in Tau Ceti at the pin.
- Generalised circles need their own small carrier (5.1).
- The rigidity matroid is best stated through its rank function, or as a predicate on a matroid (6.3).
