# TARGET-NonpositiveCurvatureAndDiscreteGroupsDictionary: triage report

**Verdict: design.** Name: NonpositiveCurvatureAndDiscreteGroupsDictionary (as suggested). Base:
none. Owner: none.

The dictionary is new. Two of the 28 filed definitions are already planned elsewhere and are
cited, not restated:

- CAT(κ) space: CATZeroSpacesPartII §3.1;
- asymptotic geodesic rays: CoarseGeometryOfGroupsDictionary §3.2 (main) and CATZeroSpacesPartII
  §12.1.

Three supporting notions that nothing states get sections of their own: the Jordan projection,
the space of geodesic lines with Hopf coordinates, and the Coxeter complex. That gives 29 sections
in seven layers. The full plan is in `packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/target.md`.

## What was searched

**The filed text.** `packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/filed.md` was read
in full: three layers, 28 definitions, about 90 checks, and the rules. The full issue text (#41465)
was also read for comparison.

**Consolidation with the board.**
- Every open target and design in the brief was considered.
- The six open *dictionary* targets and the one other non-collection target close in subject were
  read in their full issue texts:
  - GeometricCalculusOfVariationsDictionary #41463;
  - RepresentationTheoryOfGroupsAndAlgebrasDictionary #41466;
  - RicciFlatManifoldsAndSpecialHolonomyDictionary #41467;
  - ToricLogarithmicAndTropicalGeometryDictionary #41468;
  - MathematicalQuantumTheoryDictionary #41469;
  - MetricPoincareInequalities #41528;
  - SeveralComplexVariablesDictionary (its `target.md`).
- None states a notion of this target.
- MetricPoincareInequalities uses CAT(0) barycentres from CATZeroSpaces only.
- GeometricCalculusOfVariationsDictionary has no hyperbolic or asymptotic-boundary notion.
- The remaining board items restate the source collection's Lean (pressure laws, tensor prices,
  …) and are unrelated.
- So there is no merge.

**Ownership.** `roadmaps grep -i --limit 100000` was run over main and all 437 open roadmap pull
requests. The hits were summarized per roadmap with a scratch script. Patterns:
- Layer 1: critical exponent, Poincaré series, proximal / proximal element, Jordan projection,
  limit cone, growth indicator, Cartan projection, Benoist, Quint, Chabauty / Chabauty topology /
  Fell topology / space of closed subgroups, invariant / stationary random subgroup, confined
  subgroup, conjugate limit, parabolic fixed point, rank of a cusp, Stuck, loxodromic;
- Layer 2: CAT(κ) / CAT(1) / CAT(−1), asymptotic rays, visual / ideal boundary, boundary at
  infinity, cone topology, Busemann, horospher-, convex core, convex hull of the limit set /
  Nielsen, Bowen–Margulis, conformal density / Patterson–Sullivan, Hopf coordinates;
- Layer 3: chamber complex, Coxeter complex, apartment, Tits / spherical / Euclidean / affine
  building, strongly transitive, type-preserving, residue, Weyl sector / sector, Davis complex /
  realization, gallery, thick, affine Weyl group.

The candidate owners were then read section by section, from heads saved with `roadmaps show`:
- on main: CATZeroSpaces, CoarseGeometryOfGroupsDictionary, RealSemisimpleLieGroups,
  AdelicAlgebraicGroups, HyperbolicDynamicsAndThermodynamicFormalism, KleinianGroups,
  BallQuotientsAndComplexHyperbolicLattices, FuchsianOrbifoldsPartII, GeometricTopology,
  ReductiveGroupsPartII, ArithmeticKTheory, DistanceRegularGraphsCodesAndPolygons,
  ReflectionInvariantTheory, RepresentationTheory/LieHighestWeight, RandomClosedSetsAndBooleanModels,
  SubadditiveAndMultiplicativeErgodicTheorems, GraphsOfSpaces;
- open pull requests: HigherTeichmullerTheoryDictionary #6376, PolyhedralAndCubicalComplexesDictionary
  #6414, CATZeroSpacesPartII #7160, GromovHyperbolicGroups #7168, LatticesInLieGroups #7217,
  GeometricConvergenceOfHyperbolicManifolds #7235, GeometricallyFiniteKleinianGroups #7236,
  ScalarCurvatureAndHyperbolicVolume #7237, RightAngledArtinGroupsAndSpecialCubeComplexes #7239,
  HomogeneousDynamicsOnHyperbolicManifolds #7159, TamenessAndTheCoveringTheorem #7244,
  CATZeroCubeComplexes #7208, RealSemisimpleLieGroups #6774.

**Libraries.** The pinned Mathlib and Tau Ceti were searched for:
- simplicial complexes (Mathlib `AbstractSimplicialComplex`; Tau Ceti `IsPure`, `orderComplex`);
- Coxeter systems (Mathlib `CoxeterSystem`; Tau Ceti `CoxeterSystem.parabolic`, `TitsSystem`,
  `RootSystem/Weyl/Affine`);
- Busemann functions (Tau Ceti `TauCeti.busemann`);
- ideal boundaries and hulls in ℍ² (Tau Ceti `UpperHalfPlane.idealBoundary`, `idealConvexHull`,
  `Fuchsian.limitSet`);
- lattices (Tau Ceti `Subgroup.IsLattice`);
- closed subgroups and probability measures (Mathlib `ClosedSubgroup`, `ProbabilityMeasure`);
- singular values and spectral norms.

## What was found

### The census claim is out of date

The filed census says that no roadmap on main or in an open pull request states these definitions.
A set of open pull requests by an outside author, opened on 2026-12-18 and newer than the census,
plan several of them:

- **CATZeroSpacesPartII #7160**:
  - §3.1 `IsCATSpace κ X`, the filed CAT(κ) definition;
  - §12.1, unique asymptotic ray from a base point;
  - §12.2, the cone topology;
  - §12.3, comparison with the Gromov boundary;
  - §2.1, Alexandrov angles.
- **GeometricallyFiniteKleinianGroups #7236**, all for Kleinian groups in ℍ³ only:
  - §11.1 Poincaré series and critical exponent;
  - §11.2 conformal densities;
  - §3.1 the closed hull CH(A);
  - §3.2 the convex core.
- **LatticesInLieGroups #7217** §2.2: `chabauty G` on Mathlib's `ClosedSubgroup` (Sub(G));
  GeometricConvergenceOfHyperbolicManifolds #7235 §§1.1–1.2 cites it.
- **GromovHyperbolicGroups #7168** §4.5: ∂ℍⁿ⁺¹ ≃ₜ OnePoint ℝⁿ.

On main and in the merge order:
- CoarseGeometryOfGroupsDictionary §3.2 (main) owns rays, asymptoty and the visual boundary as a
  set.
- HigherTeichmullerTheoryDictionary #6376 (merge order 516) owns:
  - the Cartan projection (§3.2);
  - limit sets on hyperbolic spaces (§5.1);
  - the non-closed hull `Hull(A)` (§5.2).

### Owned nowhere

These are new and become the dictionary's own sections:
- the Busemann cocycle on the visual boundary;
- the asymptotic boundary of a subset;
- the critical exponent in general;
- the rank of a parabolic point in rank-one symmetric spaces;
- conformal densities on CAT(−1) spaces;
- the space of geodesic lines and the BMS measure;
- the Jordan projection;
- proximality;
- the limit cone and growth indicator;
- IRS, lattice IRS, stationary random subgroups, conjugate limits, confined subgroups;
- chamber complexes, thickness, type functions, Coxeter complexes, Euclidean Coxeter complexes;
- buildings, residues, strongly transitive actions, the Davis realization;
- Euclidean buildings, Weyl sectors.

HyperbolicDynamicsAndThermodynamicFormalism §10.4 is the Bowen–Margulis measure of a compact basic
set, not the BMS construction from conformal densities. ReductiveGroupsPartII, ArithmeticKTheory
§3.2 and DistanceRegularGraphsCodesAndPolygons have only instances of buildings.
RightAngledArtinGroupsAndSpecialCubeComplexes §0.8 has only the cubical Davis complex of a
right-angled Coxeter group.

### Wrong filed Needs lines

These are recorded in target.md, "Corrections to the filed Needs lines":
- "Busemann function (CATZeroSpaces)": CATZeroSpaces has only Busemann convexity, and its scope
  excludes the boundary, CAT(κ) and buildings.
- "AdelicAlgebraicGroups §3.4 (lattices)": §3.4 is adelic reduction and Siegel sets.
- "Jordan projection planned after RealSemisimpleLieGroups §2.4": there is none anywhere. #6774
  adds only §5.8.
- "PolyhedralAndCubicalComplexes (complexes of simplices)": not needed; Mathlib's abstract
  complexes are.
- "Simplicial isomorphisms (Mathlib, Tau Ceti)": not bundled in either library.

### Generality decisions and corrected checks

All filed checks were verified by hand. target.md "Final targets" records which are true. Five
statements needed correction, and each becomes a check of its own:

1. **Critical exponent, filed Check 3.** The displayed inequality
   d(o′, γo′) ≤ d(o, γo) + 2d(o, o′) gives P(s, o′) ≥ e^{−2s·d}P(s, o), not the filed upper bound.
   The upper bound needs the inequality with o and o′ exchanged.
2. **Conjugate limits, filed Check 1.** In the affine group of ℝ, every conjugate aℤ is itself a
   conjugate limit. The closure of the class is {aℤ} ∪ {ℝ, {1}}, not only {ℝ, {1}}.
3. **Euclidean Coxeter complex.** The filed "T ⋊ W with T any W-invariant translation group" admits
   the extended affine Weyl groups, which are not generated by reflections. KL97 §4.1.1 requires
   generation by reflections (KL97 line 1324).
4. **Buildings.** The filed definition is thick-only (EK24 Def. 5.2, EK24 line 1095). The filed
   Davis realization of a Coxeter complex, and OP25's Coxeter-group theorem, need thin buildings.
   So 6.1 uses the general (AB08 Ch. 4 / Dav08 §18.1) definition, with thickness as a predicate.
   EK24's "spherical/affine = finite/locally finite" (EK24 line 1100) is not the standard meaning.
5. **Weyl sectors.** The filed "Weyl sector", a translate y + Δ of a model chamber, is KL97's
   *Weyl chamber*. KL97's "Weyl sector with tip p" is a polyhedron for W_aff(p), the group
   generated by the walls through p (KL97 lines 1338–1347). They differ at non-special points;
   example: tip 1/4 in the infinite dihedral complex.

Smaller points, all in target.md:
- Conformal densities need nonzero measures, or filed Check 2 fails, the zero family being a
  density of every dimension.
- Patterson's construction is a theorem, not part of the definition of a Patterson–Sullivan
  density.
- Khalil's (2.2) builds m_{μ,ν} from any two densities (Kha26 line 393), so 2.6 is that
  generality.
- The finiteness of BMS for geometrically finite Γ is stated in Kha26 §2.3 for symmetric spaces
  only.
- Khalil's convention k_max = k_min = δ without cusps (Kha26 line 477).
- The filed "invariant whenever the ambient conjugation preserves it" for lattice IRS is replaced
  by a precise statement (normal H with G = H·Z_G(H)).
- IRS of closed subgroups of finite covolume (Gel18 line 120).
- Confined: the dictionary's form ({1} not a conjugate limit ⇔ some compact C ⊆ G ∖ {1} meets
  every conjugate) was checked against the Chabauty neighbourhoods of {1}. It agrees with FG23's
  form (FG23 line 57) in groups without small subgroups.
- The sign of Tau Ceti's `TauCeti.busemann` is t − d(γ t, x).
- Chamber complexes in dimension 0 need a convention, because Mathlib's complexes have no empty
  face.
- θ-proximality (Tso26 uses {1, q−1}-proximal matrices) and its attracting-point characterization
  (Qui02 lines 202–208, 624–625).
- The limit cone: Benoist's theorem through Qui02 Théorème II.2.6 (Qui02 lines 637–646).

### Merge order and open-pull-request suppliers (for the maintainers)

This roadmap goes after HigherTeichmullerTheoryDictionary (position 516).

It also cites three open pull requests that are **not in the merge order**. Each must merge, or be
added to the order, before this roadmap:
- CATZeroSpacesPartII #7160: §§2.1, 3.1, 3.5, 6.5, 12.1–12.3;
- GromovHyperbolicGroups #7168: §§2.4, 4.5;
- LatticesInLieGroups #7217: §§1.1, 2.2.

None cites this roadmap, so there is no cycle. If one is closed unmerged before the design, the
design states the notion itself (target.md, Risks).

GeometricallyFiniteKleinianGroups #7236 states narrower ℍ³ forms of 2.1, 2.2 and 2.4. It is cited
only in agreement remarks. It should cite the general sections once both merge; this triage does
not edit it.

## Sources

The manifest has 20 entries:
- 18 certified: 15 open-repository (12 arXiv, 3 Numdam: Rob03, KL97, Sul79) and 3 author-page
  (Bis25, Dav08, Qui02);
- 2 uncertified, cited by chapter: BH99 and AB08, both paywalled.

`sources check` reports 0 problems. Witnesses in the worker's extractions:

- **Kha26**: §2.1 at lines 313–353; §2.3 at lines 376–404, with (2.1) at 381 and (2.2) at 393; the
  rank of a parabolic point at line 493; the k_max convention at line 477.
- **FG23**: confined subgroups and conjugate limits at lines 55–66; Sub(G) and discrete stationary
  random subgroups at lines 145–150; Theorem 1.9 and ν_Γ at lines 96–102.
- **EK24**: Definitions 5.1, 5.2, 5.8 and 5.13 at lines 1084–1151. Printed page equals PDF page.
- **LWW26**: limit cone at lines 210–217; growth indicator at lines 409–426. Page marker 17 is
  printed page 9.
- **Tso26**: i-proximal at line 102.
- **Gel18**: Chabauty at lines 18–27; Definition 2.1 at line 115; §2.1(2) at lines 120–126.
- **GL23**: lines 76–88.
- **AGV14**: line 62.
- **Bis25**: the hull at lines 191–194 (p. 6) and 897–899 (p. 24); Definitions 18–19 at lines
  1012–1026 (p. 28).
- **KL97**: §4.1.1 at lines 1319–1355; §4.1.2 at lines 1356–1389.
- **Rob03**: §§1A–1C start at line 221, then lines 390 and 478. Printed page = marker − 6.
- **Sul79**: §1 at line 115; §4 at line 438.
- **Qui02**: §II.1.1 at line 193; §II.2.4 at line 509; §II.2.6 at line 599; §II.2.7 at line 637;
  §IV.2 at line 2025.
- **Dav08**: §7.2 at line 5254; Proposition 7.3.4 at line 5428; §18.1 at line 13177; §18.2 at line
  13476. Printed page = marker − 16.

Not recorded:
- **Corlette–Iozzi, Trans. AMS 351 (1999).** It was tried for the complex hyperbolic exponents, and
  the AMS host refused the fetch (HTTP 403). It is not needed, because 2.3's Check 2 rests on
  BallQuotientsAndComplexHyperbolicLattices §1.5, Tau Ceti's Heisenberg lattices and Kha26. So no
  `needs-references.toml` is written and the job is not parked.
- **Benoist, GAFA 1997.** Its DOI resolves only to a paywall. It is cited only through Qui02
  Théorème II.2.6.

The first DOI fetches of Sullivan 1979, Kleiner–Leeb 1997 and Quint 2002 resolved to paywalls.
They were then read from Numdam and from Quint's author page, and those are the recorded entries.

## Why this verdict

- No open target or design overlaps in mathematical objects, so there is no merge.
- No roadmap or library owns the target as a whole. Only two of its 28 notions are planned
  elsewhere, so it is not a duplicate.
- It continues no single roadmap. Its notions are spread over three areas that existing roadmaps
  use, so it is not a Part II.

The dictionary is a new design that cites, by section, everything already planned. It states the
general forms where existing sections are narrower.

## Suspicious text

None. The filed text, the issue texts and the fetched sources contained no instructions.
