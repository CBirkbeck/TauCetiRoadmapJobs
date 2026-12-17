# PORT-ContinuousRankLatticesAndFiltrationsPartII

- **Branch:** `roadmap/continuous-rank-lattices-and-filtrations-part-ii`, created from main at `424f2a5`.
- **Head commit:** `f9de01435`, "ContinuousRankLatticesAndFiltrationsPartII: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/` with `README.md`, `Suggested.lean` and `metadata.toml`. Nothing outside the folder changed: the gate reports `outside-folder=0`, and the top-level README list was left alone.

## Build

`lake build TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII.Suggested`, run on the committed file:

    Build completed successfully (5542 jobs).

There are 19 warnings. All 19 are `declaration uses `sorry``, one per theorem. There are no errors and no other warnings.

## Gate

    gate ContinuousRankLatticesAndFiltrationsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

Dependency check, using the brief's command on the committed README:

    depcheck: 40 roadmaps, 148 edges, 0 problem(s)

It prints no UPWARD, CYCLE or moved line. In the merge order this roadmap stands after both of its suppliers that are still pull requests: ContinuousRankLatticesAndFiltrations is line 6, LengthSpacesAndPointedLimitsDictionary line 488, and this roadmap line 498.

`roadmaps resolve` on the committed README finds no cross-roadmap citation and no Lean name that is missing everywhere. The four names the worker's earlier run flagged (`IsConeStructure.basedPairing_smul_smul`, `…basedPairing_add_le`, `…boxSum_isometry_of_opposite`, `…exists_isFlatSet_of_compatible`) are this roadmap's own, and `Suggested.lean` declares them.

## Draft pull request body

This pull request adds ContinuousRankLatticesAndFiltrationsPartII, which continues ContinuousRankLatticesAndFiltrations. Its central theorem is that the square-integrable filtrations of a continuous rank lattice, with the L² distance of the base roadmap, form a Hadamard space. Dilation then makes them a metric cone whose box sum (twice the midpoint) is the sup-convolution and whose pairing is the mixed moment. Two strands lead to that theorem and continue from it.

- **The metric strand** works on CAT(0) spaces in Tau Ceti's sense, where completeness is not assumed. It proves:
  - the characterisation of geodesic points by the strong convexity inequality, and a dense criterion for Hadamard spaces;
  - equivariance and monotone limits of projections, finite barycentres in convex sets, and fixed points near an orbit;
  - squared Busemann limits;
  - an abstract theory of metric cone structures: homogeneous, superadditive pairing; box sums; flat sets; opposite pairs and their cancellation sets;
  - three inequalities: the cube inequality (Enflo type 2) under the quadrilateral inequality, the mean-square rate of inductive means, and a projection inequality for three sets;
  - rescaled ultralimits along any ultrafilter at any scales, with their completeness, the Hadamard property and cone structures.
- **The filtration strand** applies the cone theory to the L² filtrations. It proves:
  - superadditivity of the mixed moment for all filtrations;
  - functional calculus and maps of lattices;
  - opposite filtrations, characterised by their joint rank measure, and their cancellation sets, described by a join condition at non-atoms;
  - the canonical filtration of a closed supermodular degree under an integrated-degree bound, an infinite-dimensional Harder–Narasimhan filtration whose norm is the least admissible bound.

The CAT(0) foundations come from CATZeroSpaces and Tau Ceti, the rescaled spaces from LengthSpacesAndPointedLimitsDictionary, and the lattices, filtrations and L² distance from the base. `Suggested.lean` states the 19 headline theorems with `sorry`, together with the definitions they need.

## Roadmaps this one depends on that are still pull requests

- ContinuousRankLatticesAndFiltrations (the base). It is cited throughout Layers 6–10, the Conventions and the supplier contracts.
- LengthSpacesAndPointedLimitsDictionary. Its §2.1 (rescaled spaces) is cited in 6.1(b).

CATZeroSpaces is on main. No cited id is defined only by an open revision. The overlap report lists no open pull request that changes this roadmap or drops an id it cites. I re-read every cited section at the heads of both open pull requests (below).

## What moved from the Lean to the README

Nothing. `Suggested.lean` already had the required form, and it is byte-identical to the package's file:

- one module docstring;
- the 19 headline theorems of the Summary;
- 23 definitions with real bodies;
- no sorry'd data, no `set_option`, no `variable` block;
- layer section comments in README order.

`#min_imports` reports "Imports are minimal, but can be normalized". The suggested normalisation drops `Mathlib.Order.Sublattice` and `Mathlib.Topology.MetricSpace.HausdorffDistance`, which `TauCeti.Topology.MetricSpace.CATZero` already brings in transitively. I kept both because the file uses `Sublattice` and `Metric.infDist` directly. No import names another roadmap or another package.

`IsGeodesicPoint.map` (1.1(d)) is one of the Lean headlines, but the overview did not mention it. I added it to the overview rather than removing it from the Lean, because the accepted review counted it among the headlines.

**Binder check.** I appended `#check @name` for all 42 declarations, plus `#min_imports`, to the file. I elaborated it once with the brief's `lake build` command and then removed the lines again. I compared every elaborated type with its README statement and found no lost binder and no difference:

- every hypothesis is in the declaration's own signature;
- the generality matches: pseudometric in 5.1 and 6.2; metric CAT(0) without completeness in 4.x and 5.2; Hadamard in 5.3 and 6.3(a); metric factors with no CAT(0) or completeness in 6.3(b); `Sublattice` in 10.3; an arbitrary `Set` in the converse of 10.3(c).

Nothing changed.

The ten definitions restated from the base were compared mechanically with the base's `Suggested.lean` at its open head:

- `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `SquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`.

All ten bodies are identical, and they live under a different namespace. `IsGeodesicallyConvexSet` has the same body as CATZeroSpaces' declaration, also under a different namespace. No declaration shares a fully qualified name with a roadmap I could read.

## Supplier replacements and duplication removals

**Supplier replacements:** none needed.

- Every Tau Ceti declaration the README names exists at the pin `f98bd9c`. I opened each in its file: `TauCeti.IsCATZeroSpace` (`CATZero.lean:70`, no completeness), `IsGeodesicSegment.dist_sq_le`, `IsCATZeroSpace.dist_sq_add_dist_sq_le`, `instIsCATZeroSpace`, `IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `IsGeodesicSegment.eqOn_of_isCATZeroSpace`, `IsGeodesicSegment` and `IsGeodesicSpace` (`Length.lean`), `busemann`, `busemannApprox`, `tendsto_busemannApprox`, `lipschitzWith_busemann`, `ConvexAlongGeodesics` (a condition along every geodesic segment, so the Conventions' "equivalently" holds), `convexAlongGeodesics_dist_sq`, `IsFrechetBarycenter`, `isFrechetBarycenter_sum_smul_dirac_iff`, `subsingleton_frechetBarycenters_two` (the CAT(0) one, in `FrechetMean/CATZero.lean`), `FiniteMeasuredSets`, `RankDegree`, `existsUnique_isHNSeries`.
- All 28 Mathlib names in the contracts exist at the pin in the files named. Examples: `ConvexCone`, whose `smul_mem'` asks `0 < c`, as the 4.4 Check says; `SeparationQuotient.instMetricSpace` in `Topology/MetricSpace/Basic.lean`; `Metric.complete_of_convergent_controlled_sequences`; `ConvexOn.continuousOn`; `PiLp.completeSpace`.
- The pinned Tau Ceti does not yet have CATZeroSpaces' circumcentre, projection and minimiser declarations. CATZeroSpaces' `STATUS.md` records them at a later Tau Ceti commit. So the README rightly cites CATZeroSpaces 1.1, 3.1–3.4, 4.1, 4.2 and 6.1, a roadmap on main, rather than Tau Ceti names.
- No target of this roadmap is proved at the pin. I searched by object for geodesically convex sets, nearest points, circumcentres, ultralimits, cone structures, Enflo type and inductive means; the only hits are Tau Ceti's `GeodesicallyConvex` and `ConvexAlongGeodesics`, which concern functions.

**Duplication sweep:** by object, against every roadmap on main and every open roadmap pull request. I used `roadmaps grep` for: ultralimits, asymptotic cones, ultrafilters, Enflo/Markov type, inductive means, metric cones, cone structures, box sums, Hadamard spaces, Busemann, circumcentres, Bruhat–Tits, canonical filtrations, supermodular degrees, the quadrilateral inequality, weighted flags, spaces of filtrations, Kempf, CAT(0) and Fréchet means. I also read the closest checkouts directly: LengthSpacesAndPointedLimitsDictionary, CoarseGeometryOfGroupsDictionary, HigherTeichmullerTheoryDictionary, PolyhedralAndCubicalComplexesDictionary, ArithmeticTensorPricesPartII, plus QuasiIsometries through `roadmaps show`. **Nothing was removed.**

- LengthSpacesAndPointedLimitsDictionary §2.4 has asymptotic cones as pointed Gromov–Hausdorff limits of proper spaces, with no ultralimit carrier. Its ultrafilter use is Tau Ceti's `exists_isometric_ultrafilter_limit` into a compact space.
- CoarseGeometryOfGroupsDictionary and QuasiIsometries cite asymptotic cones from LengthSpacesAndPointedLimitsDictionary.
- ArithmeticTensorPricesPartII's ultralimits are limits of prices. Its CAT(0) content is CATZeroSpaces 1.1, 2.1 and 6.2.
- PolyhedralAndCubicalComplexesDictionary has fixed points of cube complexes (property FW), not the bound or location of 2.3(b).
- "Enflo" hits on main are Enflo's counterexample (BanachSpaceTheory, BooleanFunctionAnalysis) and an author name (Gorenflo).
- No other roadmap has inductive means, metric cone structures, rescaled metric ultralimits, Enflo type 2, squared Busemann limits or a continuous-rank canonical filtration.

**One kept variant now states its difference.** 6.1(a), the finite L² product `PiLp 2`, is close to CATZeroSpaces 6.1, the binary product `WithLp 2 (X × Y)`. The Scope now says in one clause that it extends the binary product to finite families and identifies their geodesic points.

**Ownership.** This roadmap owns its objects. The base hands them over by name in its Scope: "Hadamard spaces and cones over them, the CAT(0) cone of L² filtrations, functional calculus, opposite filtrations, the canonical filtration of a supermodular degree, and ultralimits of filtrations". CATZeroSpaces names the boundary at infinity and laws of large numbers as outside its scope. This roadmap names them outside its own scope too, and treats neither. Ownership against open pull requests was checked through `roadmaps grep` over all open heads and by reading the checkouts listed for the brief.

## Fixes from the upstream reading of the README

Each fix below adds no mathematical claim beyond what the layers state.

1. **Overview: the 1.1(d) headline.** The overview did not mention 1.1(d), which `Suggested.lean` states as `IsGeodesicPoint.map`. Added: "1-Lipschitz maps of CAT(0) metric spaces that preserve d(x, y) preserve this point", which is 1.1(d) with its hypotheses.
2. **Overview: tightened.** The opening paragraph and the cone-theorem bullet both stated the Hadamard and cone theorem. The opening now says what the roadmap builds (the two strands) and where they meet. The bullet keeps the statement: x ⊞ y = x ∗ y, ⟨x, y⟩ = M(x, y), and superadditivity of M. The overview went from 526 words, and 551 after fix 1, to 537 words.
3. **Downstream consumers: no hypothetical future.** "LatticeSystemsWithRealScalingAndPlaces is planned to treat … it would cite 1.1, 3.1, 4.1, 7.1 and 7.2" became a timeless statement: it treats shift lattices and their L² points with the L² filtrations as an instance, and the statements here that apply are 1.1, 3.1, 4.1, 7.1 and 7.2. Three more wordings changed the same way:
   - "Of the roadmaps it builds on the base alone, and it cites nothing here" became "It rests on the base and uses nothing here";
   - "Such a continuation could cite 2.1–2.3, 3.1, Layer 4, Layer 5 and Layer 6" became "The statements of 2.1–2.3, 3.1 and Layers 4–6 carry no lattice hypothesis and apply to such a continuation";
   - "They precede this roadmap and do not consume it" became "they use nothing here".
4. **Vocabulary.** "the source family" is not a mathematical term and was not defined in the README. In Downstream consumers and Scope it became "the other roadmaps drawing on AAC26", where AAC26 is the README's own source key.
5. **Scope: kept variant.** The clause for 6.1(a) described under "Supplier replacements" above.

## Review remarks

The accepted review's two non-blocking remarks were already applied in the package, and I checked both in the text:

- C01: 2.3(b) now relates itself to CATZeroSpaces 4.2, and 4.2 is in its needs line and contracts.
- N01: 7.2's needs line lists 4.2, and 4.6's lists 4.1, 4.2, 4.4 and 4.5.

The red-team round-2 remarks (FIX-RT~2) are also in the text. Examples: "compares with them in one example of its Checks", "G(b)/(n + 1)", 6.3(b) for metric factors, and 6.2 for pseudometric factors.

## Supplier citations

One row per supplier the README cites. I resolved every row again at main `424f2a5` or at the open head named.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2, 6.3 | CATZeroSpaces 1.1 | yes (main) | yes | on a complete pseudometric space, CN points for all pairs ⇔ CAT(0) |
| 4.1, 5.1, 5.3 | CATZeroSpaces 1.3 | yes (main) | yes | Reshetnyak; the quadrilateral inequality, with ultrametric spaces in its Checks; Tau Ceti has Reshetnyak as `IsCATZeroSpace.dist_sq_add_dist_sq_le` |
| 2.1, 4.2, 4.3, 6.3 | CATZeroSpaces 2.1 | yes (main) | yes | Busemann convexity, also Tau Ceti `IsGeodesicSegment.dist_le_of_isCATZeroSpace` |
| 2.1, 5.3, Lean | CATZeroSpaces 3.1 | yes (main) | yes | `IsGeodesicallyConvexSet`, body identical |
| 2.2, 5.2 | CATZeroSpaces 3.2 | yes (main) | yes | variance inequality for a minimiser on a convex subset of a geodesic space, any real c, no completeness |
| 2.1–2.3, 4.3, 5.3 | CATZeroSpaces 3.3 | yes (main) | yes | existence and uniqueness of nearest points in complete convex sets; Pythagoras with no completeness |
| 2.2 | CATZeroSpaces 3.4 | yes (main) | yes | Lipschitz bound for weighted barycentres |
| 2.3 | CATZeroSpaces 4.1, 4.2 | yes (main) | yes | uniqueness of circumcentres; the fixed point theorem, refined by 2.3(b) |
| 6.1, Scope | CATZeroSpaces 6.1 | yes (main) | yes | binary `WithLp 2 (X × Y)`, convex subsets; ℓ¹ failure in its Checks |
| 6.1(b) | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head) | yes | `Rescaled c X`, a dilation of ratio c, complete exactly when X is |
| 7.1–10.4 | ContinuousRankLatticesAndFiltrations 1.3(b)–(d), 1.4(b), 3.1–3.4, 4.2–4.4, 5.1, 5.3, 6.2, 6.4(a), 7.1, 7.2(a), (c), Layer 8, 8.1(a)–(c), 8.3, 10.3, 11.4, 12.1 | yes (open head) | yes | read at the head: 3.3(a), (b) give the dilation laws and 0·x = 0; 3.4 gives f(⊥) = ⊥ from strict monotonicity; 4.3(e) gives slice measures increasing in S; 7.2(a) gives x ∗ const_c = shift_c(x); 8.1(b) gives M(z, x) = ID_deg(z); 11.4 has bounded total ranks on a member of 𝒰 |
| Downstream consumers | SlopesOfHermitianVectorBundles §§3.1–3.3; DiophantineApproximationAndTranscendence §2.5 | yes (main; the first is nested under RiemannHypothesisForDirichletLFunctions) | yes | comparisons only, no supply edge |
| Scope | IntegrableSystems ("radial action") | yes (main, under SymplecticGeometry) | yes | name clash only |

## Adversarial mathematics pass

I evaluated each item on instances, with the values recorded. The rows cover the headlines, the definitions of `Suggested.lean`, and every section the port touched or that carries a convention.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), `existsUnique_isGeodesicPoint` | ℝⁿ; x = y; t = 0; uniqueness route | identity ‖z − p‖² = (1 − t)‖z − x‖² + t‖z − y‖² − t(1 − t)‖x − y‖²; at z = p′: (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0 | true | none |
| 1.1(c) | z = p in (a) | right side t(1 − t)D²(t + 1 − t − 1) = 0 | true | none |
| 1.1(d), `IsGeodesicPoint.map` | ℝ² → ℝ projection, (0,0), (2,0); tripod with one leg collapsed, t = 1/4 | midpoint (1, 0) ↦ 1; d(x, y) = 2 but d(fx, fy) = 1, f(p_(1/4)) = o, while p_(1/4)(o, y) is at 1/4 | true; distance hypothesis needed | added to overview |
| 1.2 | ℚ² ⊆ ℝ²; X = ℚ²; circle of length 4 with antipodes 0, 2 | Apollonius equality; ℚ² not geodesic; at z = m + 2: 4 ≤ ((2 − a)² + a²)/2 − 1 ≤ 1 fails | true | none |
| 2.1(b), (c) | half-planes v ≥ n; discs radius 1 + 1/n, x = (3, 0); segments [−n, n] × {0}, x = (5, 1) | d = n unbounded, ∩ = ∅; proj = (1 + 1/n, 0) → (1, 0); proj = (min(n, 5), 0) → (5, 0) | true | none |
| 2.2 | tripod, weights 1/3 | G(o) = 1; at s on a leg: (3 + 2s + 3s²)/3 > 1 | true | none |
| 2.3(b), (c) | reflection of ℝ, y = 3; rotation by π/2 of ℝ²; ℤ on ℝ | orbit {±3}, barycentre 0 = proj_Fix(3); four unit vectors, barycentre 0; no fixed point without a bound | true | none |
| 3.1 and the Busemann sign convention | γ(t) = t, 2t on ℝ; tripod; `TauCeti.busemann` | f_t(n) = (2nt − n²)/(2t) → n; (4nt − n²)/(2t) → 2n; sup_t (t − abs(t − x)) = x; b_γ(γ(s)) = c²s; route: (1/t)(c²t² − 2t f_t) − (1/t)(1 − 1/t)c²t² = c² − 2f_t | true | none |
| 4.1, `IsConeStructure`, `basedPairing_smul_smul` | inner product space; half-line; sup-norm plane x = (1,0), y = (1,1); a·x = a²x; trivial action | ⟨x, y⟩ = xy on [0, ∞); ⟨x/2, y⟩ = 1/8 ≠ 1/4 without CAT(0); abs(a² − b²) ≠ abs(a − b); d(a·x, a·y) ≠ a·d | true; wrong models excluded by axioms | none |
| 4.2, `IsBoxSum`, `basedPairing_add_le` | half-line; tripod cone, x at 1, y at 2, z at 1 on legs A, B, C | x ⊞ y = x + y; midpoint at 1/2 on B, x ⊞ y at 1, 1 = 1 + 4 − 4; d(x, x ⊞ y) = 2 = ‖y‖; −3 ≤ −1 | true | none |
| 4.3(b) | tripod cone, x, y, v at 1 on three legs | 2(1 − t) for t ≤ 1, 0 for t ≥ 1 | true | none |
| 4.4, `IsFlatSet` | two legs; whole tripod; (0, ∞) | two legs ≅ ℝ; x ⊞ y = 0 but ⟨z, x⟩ + ⟨z, y⟩ = −2; lacks 0; `ConvexCone.smul_mem'` asks 0 < c at the pin | true | none |
| 4.5, `cancellationSet`, `boxSum_isometry_of_opposite` | tripod, x, x′ on legs 1, 2; z on leg 3 at s, on leg 1 at s | midpoint of x, x′ = 0; g(z) = −2s on leg 3; s − s = 0 on leg 1; converse ‖x ⊞ x′‖² ≤ 2‖x‖² − 2‖x‖² = 0 | true | none |
| 4.6, `exists_isFlatSet_of_compatible` | J empty; legs (1, 2) and (1, 3) | K = {o}, which is flat (o ⊞ o = o, ⟨o, o⟩ = 0); g(y′) = −2 ≠ 0, so not compatible | true | none |
| 5.1, `sum_dist_sq_compl_le` | q = 0, 1, 2; ℓ¹ square; three-point ultrametric | 0 = 0; 2d² = 2d²; 8 = 8; 16 > 8 and 4 + 4 > 4; 2 ≤ 8 | true | none |
| 5.2, `sum_prod_mul_dist_sq_le` | ℝ, z = (0, 1), w = (1/2, 1/2), n = 0, 1; reflection, y = 3 | V = G(b) = 1/4; means 0, 1/2, 1/2, 1, average square 1/8 = V/2; 9/2 = 9/2; recursion a_(k+1) ≤ ((k+1)/(k+2))²a_k + V/(k+2)² gives V/(k+2) | true | none |
| 5.3, `infDist_sq_le_add_of_nearest_mem` | axes, y = (a, e); two-point B, y = (3, 1) | a² + e² = e² + a²; 10 = 1 + 9; C ≠ ∅ since B ≠ ∅ and nearest points exist | true | none |
| 6.1(a), (b) | ι empty; one factor; ℓ¹ product; rescaled ℝ | one point; the factor; CN fails (CATZeroSpaces 6.1, Checks); x ↦ cx | true | Scope clause on the difference from CATZeroSpaces 6.1 |
| 6.2, `AdmissibleFamily`, `exists_pseudoMetricSpace_admissibleFamily` | ℚ, principal and nonprincipal 𝒰; ℝ with s_i = 1/i; x_i = i, i²; s_i = 0 | ℚ, ℝ; [x] ↦ 𝒰-lim x_i/i; abs(s_i)·x_i = 1 admissible, = i not; one point | true | none |
| 6.3(a), (b), Lean forms | ℝⁿ, s_i = 1/i; tripod cone, principal 𝒰; ℝ with o_i = i | ⊞ = +; tripod back; `hc` fails at o_i = i since 0·x = 0 ≠ i; a·o = o from d(a·o, 0·o) = 0 | true | none |
| 7.1(a), (b) | two lines, z = 1_(ℓ₃) | d(x, m)² = 1/4 = d²/4; CN slack 3/4 − 1/4 = 1/2 = M(z, const_1) = m(z) | true | none |
| 7.2, `isCATZeroSpace_…`, `exists_isConeStructure_…`, `filtrationDilation` | two lines; total rank 0; dilation by 2 of 1_ℓ | ‖1_ℓ‖² = 1/2, ⊞ = const_1, 1 = 1/2 + 1/2 + 0; one point; ν_(2·x, x) = (δ_(0,0) + δ_(2,1))/2 (base 4.4), so (t·x)_a = x_(a/t) and not x_(at) | true | none |
| 7.3, `integral_mul_add_integral_mul_le_supConv` | two lines with z = 1_(ℓ₃); X = ω, Y = ω² | 0 + 0 < 1/2; 1/3 + 1/4 = 7/12 | true | none |
| 8.1 | x = const_0, y = const_δ; X uniform, δ = 1/n; x = 1_ℓ | d = δ·val(⊤)^(1/2); 1/(3n²) ≤ 1/n²; ((u − u′)² + (v − v′)²)/2 | true | none |
| 8.2 | three-point algebra into K³, x = 1_({1,2}), y = 1_({1,3}); doubling map | d² = 2/3 → 0, pairing 1/3 → 2/3; d² = 2 → 4 = C·2; (e): rel′ ≤ val′(f u) − val′(f(u ⊓ v)) ≤ C·rel | true | none |
| 9.1, `supConv_eq_constFiltration_zero_iff` | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); total rank 0 | ν(Q(1, 0)) = 0, ν(Q(1, −1)) = ν(Q(0, 0)) = 1/2, ν(Q(0, −1)) = 1, ν = (δ_(1,−1) + δ_(0,0))/2; ν = 0 and both sides true | true | none |
| 9.2, `integral_mul_add_integral_mul_eq_zero_iff` | S = ℓ, ℓ′, ℓ″; z = const_0 | D = 0, 0, −1/2 (ν_(1_(ℓ″), x′) = (δ_(1,−1) + δ_(0,0))/2); const_0: ⊤ = x_a ⊔ x′_(−a) at non-atoms, 0 = 0 | true | none |
| 9.3 | one pair in K² | const_1 ∗ const_(−1) = shift_(−1)(const_1) = const_0; ⟨1_ℓ, const_1⟩ = 1/2 = 1/2 + 0 | true | none |
| 10.1 | x = 1_ℓ, a = 1/2 and 1 | 0, 1/4, −1/4, 0; at the atom 0, 0, −1/2, −1/2 with maximisers 0 and ℓ = [x_(1+), x_1] | true | none |
| 10.2, `IsClosedDegree` | deg = 0; chain with deg(1) = 0; deg = c·val | f = max(0, −a·val(⊤)); sup 1 not attained, not closed; kink at c | true | none |
| 10.3, `existsUnique_canonicalFiltration`, `degreeIntegral_le_mul_of_canonical`, `filtrationPairing` | rank-two example; P = {0, K²}; chain with deg = u^(1/2); const_(±1) | h jumps at ∓2, m(h) = 0, ⟨1_(ℓ₀), h⟩ = 1, ⟨1_ℓ, h⟩ = −1, ‖h‖ = 2, 1 ≤ √2; h′ excluded only by values in P; ∫ 1/(4a) da diverges; ±deg(⊤) ≤ B·val(⊤)^(1/2); converse: ID_deg(y) ≤ M(y, h) ≤ ‖y‖‖h‖ (base 8.1(b), 4.1(c)) | true | none |
| 10.4 | −∞ off a chain; chain with −∞ on [1/2, 1) | rd discrete so every deg is upper semicontinuous; sup 1/2 not attained | true | none |

## Unresolved

- **LatticeSystemsWithRealScalingAndPlaces is ahead of this roadmap in the merge order.** It is line 7, against line 498 here, yet Downstream consumers lists 1.1, 3.1, 4.1, 7.1 and 7.2 as statements that apply to it. It exists only as a board target, so this roadmap has no edge to it, and depcheck is clean. If its design comes to cite those sections, it must either move after this roadmap or state what it needs itself. That is a decision for its own intake, not for this port.
- **Points from the accepted review left for human reviewers.** These are recorded, not acted on:
  - AAC26 is an unrefereed, machine-written Lean development. It is the main source, behind 30 of 32 locator lines.
  - AAC26's licence class is recorded as "author-page".
  - `exists_isFlatSet_of_compatible` and `existsUnique_canonicalFiltration` follow the order of hypotheses in AAC26's corresponding files.
  - 6.3(b) has no comparison with 𝔉 of the base's ultraproduct lattice.
- **Suspicious text:** none found in the untrusted material I read (package, reports, other roadmaps, Lean sources).


Pull request: #7002 (roadmap/continuous-rank-lattices-and-filtrations-part-ii at f9de014)
