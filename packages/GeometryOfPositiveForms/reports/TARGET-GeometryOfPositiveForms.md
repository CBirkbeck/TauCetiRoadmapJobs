# Triage report: TARGET-GeometryOfPositiveForms (board issue #45757)

Verdict: **design**. GeometryOfPositiveForms is a new roadmap and Part I of two. Brief:
`packages/GeometryOfPositiveForms/target.md`.

## Why this verdict

- **Not a merge.** No open target or design on the board plans the same objects (see
  "Consolidation"). Part II (#45758) is a separate target of the same family. It plans other
  theorems and imports only this part's conventions and §3(c). It becomes the part-ii on this base.
- **Not a duplicate.** Nothing on main, in the open roadmap pull requests, on the board or in the
  pinned libraries states the headlines or most of the layers (see "Ownership"). The pieces that
  are stated elsewhere are citations in the brief. These are the complex cone's metric and
  geodesics, the weighted geometric mean and its laws, Minkowski reduction, Siegel's theorem, the
  Borel–Harish-Chandra criterion, and the standard part on *ℝ.
- **Not a Part II.** No existing roadmap is continued in its own direction. The nearest base,
  OperatorMonotoneFunctionsAndMatrixMeans, owns the complex cone as matrix analysis. This target is
  about the real cone, flows and convex functions on sublevel sets, products, and frames modulo
  GL_n(ℤ), with near-standard points. That is a different direction, and the target uses the base
  as a supplier, with one addition (A1).

## Consolidation (step 0)

I compared the target with every open target and design listed in the job, by object. I saved the
full issue bodies of the related targets into the scratch directory (read as data) and searched
them for "GeometryOfPositiveForms", positive definite forms, frames, near-standard points and
fundamental domains. The related targets are #45758, #45720, #46661, #46788, #46995, #47125,
#47241, #46270, #46360, #46405, #46449, #46648, #46808, #46787 and #47029.

- **GeometryOfPositiveFormsPartII (#45758).** It is the same family. Its "Owned elsewhere" imports
  Part I's conventions with (N1) and §3(c)(i), (ii), (iii), (v), and it plans different theorems.
  No overlap.
- **Consumers, not overlaps.** Each of the following cites this entry by section and plans none of
  its objects:
  - SimultaneousTranslatedFlags Parts II (#46360: §§8, 9(b), (c)), V (#46648: §§1(d), 6(a), (c),
    (d), (g)) and VI (#46808);
  - FrobeniusShearsOnGrids Parts I (#46661: conventions), III (#46995: §3(c)) and V (#47241: §1,
    (K2), (K3));
  - CalibrationOfShiftedHeight Parts I (#46787: conventions, §1, §3(c), §6) and II (#47029: §6).
- **QuadraticDistanceLattices (#45720, claimed).** It treats CAT(0) lattices with a squared
  distance on an L² model. It shares the area of nonpositive curvature only, which is Part II's
  concern, not this part's. No overlap.
- **Other designs on the board.** I found none that treats P(n), monads or GL_n(ℤ) frames.
  RestrictionToSynchronizedIntervalsPartII (#43244) restates the constants radius, bins and length
  of §9(b) in its §3(e). That is a shared definition, not a shared theory. It is handled in the
  brief (C4, R5).

## Ownership (step 1): what I searched and found

**Roadmaps on main** (grep of `content/TauCetiRoadmap/*/README.md`, then reading the sections):

- **OperatorMonotoneFunctionsAndMatrixMeans.** I read the Conventions, 1.2, Layers 6–7, "Scope
  and ownership" and the supplier contracts. It works over `Matrix (Fin n) (Fin n) ℂ`. It owns δ,
  its invariances, the metric, geodesics with uniqueness, the semiparallelogram law, completeness
  and barycentres. It sends the Riemannian manifold of the **real** cone to ManifoldOptimization
  O0.3. It states nothing on the Loewner order of real matrices, flows, sublevel sets or blocks.
- **CATZeroSpaces §6.3**: the complex cone is complete and CAT(0). Comparison.
- **RealSemisimpleLieGroups §§5.2, 5.5**: G/K, flats and "two points lie in a common maximal flat".
  Comparison for (N1).
- **LatticePackingsAndPerfectForms 1.1, 1.7, 1.9.** I read 1.9 whole. Minkowski reduction gives
  the diagonal bound A_ii ≤ ((i−1)!)² λ_i², the product bound and a coordinate bound. It has no
  simultaneous basis–dual reduction.
- **SuccessiveMinima Layer 1**: `ZLattice.successiveMin`.
- **AdelicAlgebraicGroups §3.4**: Siegel sets and the Borel–Harish-Chandra criterion
  (`Reduction.arithmetic_finite_volume_iff`, "Lean: none; specified in the README only").
- **ProbabilisticAndMetricNumberTheory §4.9a** (`lattice_invariant_probability_unique`, the
  topology of the quotient) and **§4.9b** (the modular lattice, Mahler).
- **GeometryOfNumbersAndQuadraticArithmetic §4.6.1** (`siegel_mean_value_nonneg`) and **4.4.13**
  (dual transference).
- **Searches with no owner found:** "near-standard", "nearstandard" and "standard part" in every
  README on main and in `Completed/` (no hit); "monad" (only category-theoretic hits); "Seysen",
  "reciprocal basis" and "Korkine" (only an unrelated Höhn–Seysen citation in CFSGBasicProperties);
  "LLL", "Banaszczyk" and "transference theorem" (GeometryOfNumbersAndQuadraticArithmetic Layer 5,
  LLL, and 4.4, transference; no simultaneous reduction with a d^(O(log d)) constant); "fundamental
  domain" together with GL_n(ℤ)/SL_n(ℤ) (AdelicAlgebraicGroups, ProbabilisticAndMetricNumberTheory,
  GeometryOfNumbersAndQuadraticArithmetic, LatticePackingsAndPerfectForms: Siegel sets, the
  modular domain, covolume; none states a strict Borel fundamental domain for GL_n(ℤ) in GL_n(ℝ)
  inside a reduced set, or finiteness of its volume in a band of determinants).

**Open roadmap pull requests** (`roadmaps list`, saved to scratch; `roadmaps show`):

- **NonstandardExtensionsAndTransfer (#8484).** I read Conventions, 1.14, 5.10, 5.15, "Scope and
  ownership" and "Not treated here". It has transfer, the product bijection, ext(*S) = *S and the
  standard part on *ℝ. It has no monads or near-standard points of a topological space. So §1 is
  new and NonstandardExtensionsAndTransfer is its supplier.
- **ValuationsOfOrderedFields (#8690)**: I read 1.2.
- **ManifoldOptimization (#1506, draft, not in the merge order).** I read O0.3. It builds P(n) as
  a Riemannian manifold with the affine-invariant metric. It proves that the Riemannian distance is
  the closed form and that the midpoint is A # B. It plans none of §§2–9. Comparison only.

**Board packages.** I grepped every `packages/*/{filed,target,README}.md` for near-standard and
monad. There were no relevant hits; the hits were category-theory monads. I read
HyperfiniteLengthCategories/target.md (scope: the collection's universe; it does not plan monads
in topological spaces) and RestrictionToSynchronizedIntervalsPartII (filed §3(e), target line on
RC/Frames/Size).

**Pinned libraries.**

- **Tau Ceti.** These apply to real matrices; I checked the variable lines and `Matrix.PosDef.det_wgm`
  for `RCLike 𝕜`:
  - `TauCeti.wgm` (OperatorMean.lean), stated for an ordered star ring with a continuous functional
    calculus over ℝ;
  - `TauCeti.wgm_symm`, `TauCeti.wgm_star_left_conjugate` and `TauCeti.wgm_ringInverse_ringInverse`
    (WeightedGeometricMean.lean);
  - `Matrix.PosDef.det_wgm` and `Matrix.PosDef.wgm_eq_rpow_mul_rpow`;
  - `Matrix.riemDist` with `riemDist_conjTranspose_mul_mul`, `riemDist_inv`, `riemDist_comm`,
    `riemDist_self` and `riemDist_sq_eq_sum_roots`, over `RCLike 𝕜`.

  Also present: `TauCeti.isOperatorMonotoneOn_neg_inv_Ioi` (complex Hermitian);
  `TauCeti.ConvexAlongGeodesics`; `Subgroup.exists_isFundamentalDomain_op` (up to null sets);
  `ZLattice.successiveMin`; `TauCeti.PosDefMatrix` (Cholesky files).

  Searched, absent:
  - continuity or a triangle inequality for `riemDist` or `wgm`;
  - an inverse law for the real Loewner order;
  - SL_n(ℤ) covolume beyond `MeasureTheory/Group/Lattice/SpecialLinearTwo`;
  - LLL or Seysen-type reduction (the `IntegralLattice/PosDef` folder has Minkowski reduction only);
  - near-standard points (`nearStandard` and `monad … nhds`: no hit).
- **Mathlib.** All Mathlib names the filing gives exist at the pin (list in the brief).
  `Matrix.le_iff` is for any `RCLike 𝕜`. `CStarAlgebra.inv_le_inv` is for C⋆-algebras, so it covers
  complex matrices, not real ones. Mathlib's only near-standard notion is for `Hyperreal`, and
  `ArchimedeanClass.stdPart` is on ordered fields.

## Additions (step 5)

- **A1** (to OperatorMonotoneFunctionsAndMatrixMeans Layer 7) asks for three statements: δ induces
  the entrywise topology, closed δ-bounded sets are compact, and (A, B, t) ↦ A #ₜ B is continuous
  for all real t. Only part of this is stated: one inequality of (i) is the exponential metric
  increasing clause of 7.2. Clause (ii) and the continuity of δ appear only inside the routes of
  7.3 and 7.4 ("continuity of t ↦ A #ₜ B", "a closed δ-ball is compact by the same eigenvalue
  bounds"). Neither library has a continuity statement. So A1 is recorded whole as an addition,
  citing 7.2. CATZeroSpaces §6.3 states completeness for the δ-uniformity and explicitly not for
  the entrywise one. That is consistent and gives no clause of A1.
- **A2** (to LatticePackingsAndPerfectForms, next to 1.9) asks for a simultaneous basis–dual
  reduction with β(d) = (8d⁴)^⌈log₂ d⌉. Nothing states it. 1.9 together with
  GeometryOfNumbersAndQuadraticArithmetic 4.4.13 gives a bound of the same shape, but with a
  superexponential constant. From A_ii ≤ ((i−1)!)² λ_i², λ_d(L)·λ_1(L*) ≤ d, and the
  Hadamard–Minkowski bound on (A⁻¹)_ii, one gets min(A⁻¹)·tr A ≤ d³((d−1)!)² and
  min(A)·tr A⁻¹ ≤ d·(∏_(j<d) j!)²·c_d^d. With that constant, R(d)² grows like e^(c·d² log d), so
  tol(d) = d·256^(−d)·(1 + R(d)²) → ∞, and the constants of the headline §9(c) would change. A2 is
  therefore a genuine addition, recorded whole.

## Checks of the filed mathematics

The design checks every route. I spot-checked the following and found them consistent:

- (K3);
- §2(d) second clause;
- §3(c)(iii) (θ = 0 case and the shear reduction);
- §3(c)(iv)–(v) (u, v, r bookkeeping and the cosh inequality);
- §3(c)(vi) (z² ≥ 0 for u ≥ 0, Q_11 = e^(b+u), det Q = e^(a+b), c_(1/2)(P, c_2(P, M)) = M);
- §4(b) Step 1 (T⁻¹ ≤ p⁻¹ ≤ r, first block of X⁻¹ = T⁻¹ + CCᵀ, Y_1 = prp = T);
- §5(b) (1 + 1/a ≤ e^(1/a));
- §5(c) Step 4 (c_u(p′, ρ) = e^(us)·φ_(−us)(p′) has value p′(x));
- the two hand checks of §5;
- §6(c) (e^(3t) and 3(t − s)²);
- §6(d) (N_x constant along c_s(r, w′));
- §6(e);
- A2 step (1) (Hermite-type bound (ν/a)^a ≤ det p from Minkowski and the inscribed cube);
- §8(d) (m(E) ≤ V_d·τ^d ≤ (2τ)^d ≤ 256^(−d));
- §9(a) (the count |Y| ≥ (1 − 2e)L − |J|²);
- §9(c) (bins − 1 bounds the cell index; |J|² = ε·L; the norm estimates);
- the claim tol(41) > 1 > tol(42): log₂ tol(42) ≈ −0.8 and log₂ tol(41) ≈ +5.5.

Two presentational points became conventions of the brief:
- §8(a)–(c), (f) have no statements (C7);
- d denotes both the distance and |n| (C8).

## Sources

- **OAI26BSD** was fetched through the service (author-page, certified; same sha256 as the
  EllipticCurveEnvironments manifests). Theorem 4.63 "Integer frames" is at OAI26BSD line 9831,
  under the running head of printed p. 198 (line 9810). Clause (2) is at lines 9839–9842, and §4.6.3
  begins at line 9811. Reference [41] (Seysen) is at line 45038. The filed comparison in §9(d)
  matches the printed clause.
- **OAI26lib** was keyed by SPD/Horo.lean; Frames/Ensemble.lean, Frames/Basis.lean,
  Frames/Size.lean and NSA/Near.lean were read without the manifest at the same commit. Witnesses,
  with file line = extraction line − 4:
  - SPD/Horo: `ray_le` line 20, `exists_expand` line 36, `horo_le` lines 78–81, matching the filed
    :16, :32, :74;
  - Frames/Ensemble: `Bounded`, `slack`, `Follows`, `Ensemble` lines 20–37 and `exists_ensemble`
    line 146 (filed :142, with :16–28 and :37);
  - Frames/Basis: `basis_spd` line 184 and `basis` line 193 (filed :180, :189);
  - Frames/Size: lines 14–21;
  - NSA/Near: `near_of_compact` line 145 (filed :141).

  Each statement agrees with the filed one, including the (1 − 5ε)·L count and both lines of
  `Follows`.
- **Sey93**: the service classified DOI 10.1007/BF01202355 as paywalled and recorded it
  uncertified. I checked the metadata against the Crossref record of the DOI.
- **GN** (Goldbring's notes; the key NonstandardExtensionsAndTransfer uses) would give §1 textbook
  locators for monads, near-standard points and Robinson's characterization of compactness. A
  fetch for this manifest was refused by the service's author-name check on the URL. The filing
  cites no textbook for §1, and its routes are complete from Mathlib and
  NonstandardExtensionsAndTransfer. So I neither recorded nor requested GN. The design or the
  worker can reuse NonstandardExtensionsAndTransfer's certified entry if wanted.
- `sources check` on the manifest reports 0 problems. There is no `needs-references.toml`; nothing
  is pending.

## Suspicious passages

None. The filed text and the issue bodies read contain mathematics and citations only, and no
instructions to the triager.
