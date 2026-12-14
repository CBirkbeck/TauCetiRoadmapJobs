<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34168#issuecomment-7704016200 -->
Review (claude) of 24b09e3

Verdict: accepted

**Source independence:** 12 passages compared with 8 sources, none shared; largest share abb-subriemannian, 25 of 64 citations; contents compared with abb-subriemannian: independent (only 5.1–5.4 touch its Chapter 3, in an order their dependency lines force, and the route of 5.4 is written for arbitrary structures in the README's own words).

**Research link:** Layers 1–3 are the vocabulary in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024) and Dong–Song (2025) state their theorems, Layer 5 that of Mohsen (2024, Theorem A), Layer 4 that of Berdnikov–Guth–Manin (2024, Theorem B); this rests on the README's consumers paragraph and on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. All nine remarks of the first review are repaired, the new section 5.4 (the Rashevskii–Chow theorem) and every other changed passage survive recomputation, the fifteen sampled targets agree with their sources at the locators given, and every cited library declaration and supplier section exists where it is cited. There is no finding; there are three small corrections and one format note, none blocking, for the package stage to apply.

## The first review's remarks, one by one

- **F01 (4.3 false on disconnected finite complexes): repaired.** 4.3 now reads "`d_g` is an extended metric, at least a positive constant times the `ℓ²` distance of barycentric coordinates … `d_g` is finite exactly between points of the same connected component of `|K|` … each component with the restriction of `d_g` is a compact geodesic metric space … When `K` is connected, that is, any two vertices are joined by an edge path, `d_g` is a metric and `(|K|, d_g)` is a compact geodesic space", and the Summary says "On a connected finite simplicial complex … on a disconnected one the distance is infinite between components". Tested on two isolated vertices: distance `∞`, two one-point components. A Check records it.
- **F02 (angle metric intrinsic only for `n ≥ 2`): repaired.** Conventions: "which for `n ≥ 2` is the intrinsic metric of the chordal sphere; for `n = 1` it makes `S⁰ = {±1}` the two-point space of diameter `π`, while the intrinsic distance of `S⁰` is `∞`"; the second API bullet of 3.1 says the same. The same degenerate `n` is now handled in the sphere Check of 1.1, the chordal Check of 3.1 and the first Check of 3.4.
- **F03 (`(M, d_CC)` never a metric space): repaired.** New 5.4: "let `M` be a connected, Hausdorff, boundaryless smooth manifold of finite dimension `n` with a bracket-generating sub-Riemannian structure `(U, f)` … Then `d_CC(x, y) < ∞` for all `x, y ∈ M`, and the topology of `d_CC` is the manifold topology. Hence `d_CC` is a metric on `M` (5.3) … a metric space to which Layers 1 and 2 apply". Scope lists the theorem as owned; the Heisenberg group as its own tangent cone is now a Check of 5.4 with a proof of properness.
- **C01: repaired.** Scope: "Tau Ceti `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace` (Completed/HopfRinow Layer 4) and `TauCeti.intrinsicEDist`"; the HopfRinow contract names only the first two.
- **C02: repaired.** Scope: "`TauCeti.MetricMeasureSpace` (OptimalTransport 3.9)".
- **C03: repaired.** 1.2: "That section states the formula for correspondences between carriers in `Type`; here its four inequalities are verified directly, for any nonempty relation of distortion at most `2η` between metric spaces in any universe".
- **N01: repaired** in 1.4, 2.2 and 5.1 ("for the first Check only, the example of 2.2", and so on); the same pattern remains in 3.1, 5.3 and 5.4 (N01 below).
- **N02: repaired.** 3.4: "`μ(δ_c(A)) = c^N μ(A)`, so that the push-forward of the cone measure `μ` by `δ_c` is `c^(−N) μ`".
- **N03: repaired.** 1.3: "Properness cannot be dropped, and already completeness fails without it".
- Both questions are answered in the text: 3.5 says the definition of a flat metric cone is "the roadmap's reading of a term that those passages use without defining it", and 1.6 says that item B4 of GMS, Proposition 3.28, as printed integrates over all of `X_n`.

## C01 — The Summary states two headline results with fewer hypotheses than the layers that prove them.

A reader who takes the headline statements from the Summary gets two that are wider than 3.4 and 5.4. The third bullet (line 27) says that over `S^(n−1)` the cone with the measure `r^(n−1) dr ⊗ σ` is `ℝⁿ` with Lebesgue measure, with no restriction on `n`; 3.4 requires `N = n > 0` and its Check says `n ≥ 1`. For `n = 0` the sphere is empty, the cone is the vertex with the zero measure, and Lebesgue measure on `ℝ⁰` has mass `1`. The fourth bullet (lines 33–36) gives finiteness and the manifold topology of `d_CC` on a connected Hausdorff manifold; 5.4 assumes in addition that the manifold is boundaryless and of finite dimension.

Add "for `n ≥ 1`" to the third bullet and "boundaryless, finite-dimensional" to the fourth.

## C02 — 5.2 asserts that the norm of a horizontal vector is attained without saying that `U` has finite rank.

5.2 (lines 744–752) takes "a smooth real vector bundle `U`" with Mathlib's `Bundle.ContMDiffRiemannianMetric` and says that the norm of `v ∈ D_q` is the least `|u|` with `f(q, u) = v`, "attained at a unique `u`". Mathlib's vector bundles allow an infinite-dimensional normed fibre, which need not be complete for the fibre inner product (`Geometry/Manifold/VectorBundle/Riemannian.lean`, `ContMDiffRiemannianMetric`: a continuous positive form defining the fibre topology). Then the minimum can fail to exist: on `M = ℝ` with fibre the finitely supported sequences under the `ℓ²` inner product and `f(q, u) = (Σ u_i/i)·∂_x`, the infimum of `|u|` over `f(q, u) = ∂_x` is `(Σ 1/i²)^(−1/2)` and is approached only by multiples of truncations of `(1/i)`, never attained. The same sentence speaks of `rank U` and `dim M`, and `plan.json` lists "smooth finite-dimensional manifold `M`" and "`U` of finite rank" as hypotheses of 5.2, so the intent is clear; the README should say it, since 5.4 states finite dimension explicitly and 5.1–5.3 do not. The compact neighbourhood in the positivity argument of 5.3 uses the same hypothesis.

Say in 5.2 that `M` is finite-dimensional and `U` has finite rank, as the plan does.

## C03 — In the third Check of 1.1 the relation `d(f(x), y) ≤ ε` need not be a correspondence; `2ε` is.

The Conventions make "within `ε`" the closed thickening, an infimum that need not be attained when `f` is not continuous. With `X = [0, 1]`, `Y = [0, 1 + ε]`, `f(x) = x` for `x < 1` and `f(1) = 1 − ε/2`, the map is an approximation for every large `R`, yet no `x` has `d(f(x), 1 + ε) ≤ ε`. The Check's claim (pointed convergence of uniformly bounded compact spaces implies convergence in `GHSpace`) is unaffected: take the pairs with `d(f(x), y) ≤ 2ε`, of distortion at most `5ε`.

## N01 — The `*Needs:*` lines of 3.1, 5.3 and 5.4 omit items their statements or Checks use.

5.4 states its conclusion in terms of 2.1 and 2.2 and its first Check uses the Checks of 2.2; 5.3 uses 2.1 in its third API bullet and 2.2 with Completed/HopfRinow Layer 0 in its first Check; 3.1 uses Mathlib `Dilation` and Tau Ceti `TauCeti.intrinsicEDist` in its API. None creates a cycle; list them, the Check-only ones marked as such, as 1.4, 2.2 and 5.1 now do.

## Adversarial table

Rows for the passages the repair changed or added, the sampled targets and the headline statements. Rows of the first review that carry computed values and whose text is unchanged are not repeated.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 restriction API | `y ∈ B̄(q, R′−3ε)`, `x` with `d(f x, y) ≤ ε + η` | `d(x, p) ≤ (R′ − 3ε) + (ε + η) + ε ≤ R′` for `η ≤ ε`; `y` within `2ε` of the image of `B̄(p, R′)` | holds | none |
| 1.1 dense subset and completion | `Y = ℝ`, `A = ℚ` | nearest point of `A` within `η`: distortion `ε + 2η`; completion needs radius `R + η` | holds | none |
| 1.1 Check, spheres | `n = 0`: `{±R}` pointed at `R` | chordal: other point at `2R → ∞`, limit a point `= ℝ⁰`; intrinsic `∞` | holds with "`n ≥ 1`" for the intrinsic case | none |
| 1.1 Check, compact case | `X = [0,1]`, `Y = [0, 1+ε]`, `f(1) = 1 − ε/2` | no `x` with `d(f x, 1+ε) ≤ ε`; with `2ε`: total, distortion `≤ 5ε` | claim holds, constant slips | C03 |
| 1.2 (a)⇒(c) | approximation at radius `R + 1`, error `ε′` | graph–preimage pairs `≤ 2ε′ + η`, preimage–preimage `≤ 3ε′ + 2η` | holds | none |
| 1.2 (c)⇒(b), direct coupling | `(a, b), (a″, b″) ∈ C` | `d(x, x″) ≤ d(x, a) + d(b, b″) + 2η + d(a″, x″) ≤ φ(x, y) + φ(x″, y)`; `φ(p, q) ≤ η < ε`; `X = {0, 2}`, `Y` a point, `η = 1`: `φ ≡ 1`, `2 ≤ 1 + 1` | holds; `TauCeti.IsMetricCoupling` is stated for `X Y : Type*` | none |
| 1.2 (b)⇒(a) | `y ∈ B̄(q, R − 3ε)` | `d(x, p) < ε + (R − 3ε) + ε = R − ε`; `d(f x, y) < 2ε`; distortion `≤ 2ε` | holds | none |
| 1.4 ball criterion | `Y` length, `δ`-approximation at radius `D + 1` | image moved into `B̄(q, D)` by `≤ 2δ`: distortion `≤ 5δ`; `y′ ∈ B̄(q, D − 3δ)` has preimage at distance `≤ D − δ + η`; density `≤ 8δ` | holds; uses only the length structure of `Y` | none |
| 1.4 Check 1 | `{0} ∪ {2^(−2^j)}`, `t_j = 2^(−2^j)/(1 + 1/j)` | own point at `1 + 1/j > 1`; next point at `2^(−2^j)(1 + 1/j) ≤ 2^(1−2^j)`; unit balls → `{0}`, unit ball of the limit `{0, 1}` | negative control valid | none |
| 1.5 triangle inequality | `ε₁ + ε₂ < 1/2` | `1/ε₂ − 1/(ε₁+ε₂) = ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁` since `ε₂(ε₁+ε₂) ≤ 1/2` | holds | none |
| 1.6 definition | GMS, Definition 3.24 | four clauses there: base point, distortion on the ball, `ε`-neighbourhood covers `B_(R−ε)`, weak convergence of restricted push-forwards for a.e. `R` | README agrees | none |
| 1.6 one sequence ⇒ definition | `m(∂B̄(q, R)) = 0` | restricted push-forwards differ from `ν_n⌞B̄(q, R)` by mass in the annulus `R − ε_n ≤ d ≤ R + ε_n`, whose limsup is `≤ m(sphere) = 0` | holds | none |
| 1.6 Check 3 | `[0,1] ∪ {n}`, `Leb + δ_n`, `φ = 1` | over the ball: `1`; over `X_n`: `2` for every Borel `f_n` | README form holds, printed B4 fails | Source issues |
| 2.2 Check 3 | `t_k = 4^(−k)`, `2·4^(−k)` | `{0} ∪ {4^j : j ≤ k}` and `{0} ∪ {4^j/2 : j ≤ k}`; `½·4^ℤ = 2·4^ℤ ∌ 1` | holds | none |
| 2.3 normalisation | `ℝⁿ`, `n = 0, 1, 2`; `[0, ∞)` | `Leb(B(0, t)) = ω_n tⁿ`, limit `Leb/ω_n`, `θ = ω_n` (`ω_0 = 1`); half-line `m(B̄(0, t)) = t` | holds | none |
| 2.4 base-point independence | `[0, ∞)` at `5`; `{0} ∪ {4^k}` | shift `5/t_n → 0`; cones `{0} ∪ 4^ℤ`, `{0} ∪ 2·4^ℤ` | holds | none |
| 3.1 angle = intrinsic | `n = 2`: `e₁, e₂`; `n = 1` | angle `π/2`, chord `√2`, arc `π/2`; angle `π`, intrinsic `∞` | true for `n ≥ 2`, as now stated | none |
| 3.1 chordal cone | `n = 1`: `[1, 1]`, `[1, −1]`, `o` | distances `1, 1, 2 sin 1 ≈ 1.683`: no three points of `ℝ` | not `ℝ`; `n = 0` both a point | none |
| 3.2 length criterion | `Z = ∅`, point, two points at `1`, `π`, `4` | point, `[0, ∞)`: length; `0.959` against curves `≥ 2`: not length; line; line (criterion vacuous at distances `≥ π`) | holds; Ketterer, Remark 5.2 cites BBI 3.6.17 for it | none |
| 3.2 two circles at distance `π` | triangle inequality of `Z` | `π ≤ π + d`, `d ≤ π ≤ 2π`; cone distance `2`, Riemannian `∞` | negative control valid | none |
| 3.3 | `ℝⁿ`, `k = n − 1`, `k = n` | `ℝ^(n−1) × C(S⁰) = ℝ^(n−1) × ℝ`; `ℝⁿ × {o}`; sup metric gives `1 ≠ √2` | holds | none |
| 3.4 cone measure | `n = 1`; `n = 0`; circle, `N = 2`, `c = 2` | `toSphere {±1} = 1` each, cone measure `= Leb` on `ℝ`; `n = 0`: zero measure against mass `1`; `μ(δ_2 B) = 4π`, `(δ_2)_* μ(B) = π/4` | 3.4 holds (`N > 0`); Summary lacks `n ≥ 1` | C01 |
| 4.2 well-definedness and Checks | piece in `Δ_σ ∩ Δ_τ`; shrinking ray | velocity in `T_(σ∩τ)`, `g_σ = g_(σ∩τ) = g_τ` there; `d(x, v_n) ≥ Σ_(k=m+1)^(n−1) 2^(−k) ≥ 2^(−m−1)` | holds | none |
| 4.3 extended form | two isolated vertices; one edge of length `L`; empty complex | `∞ ≥ c·√2`; `L ≥ c√2` for `c ≤ L/√2`; no points | holds | none |
| 4.3 comparison | edge with lengths `1`, `L`; two isolated vertices | `C = L` and `1/L`; `∞ ≤ C·∞` | holds | none |
| 5.1 bracket formula | `X = ∂_x`, `Y = ∂_y`, `a = y`, `b = x` | `[y∂_x, x∂_y] = y∂_y − x∂_x`; formula: `0 + y·1·∂_y − x·1·∂_x` | holds | none |
| 5.2 norm attained | fibre of finite sequences, `f(u) = Σ u_i/i` | infimum `(π²/6)^(−1/2)`, not attained | needs finite rank (in the plan, not in the README) | C02 |
| 5.3 positivity | line with two origins; `ℝ` | `d_CC(0₁, 0₂) ≤ 2δ`; `d_CC(0, δ) = δ` | needs Hausdorff, as now stated | none |
| 5.3 Check 5 | `(u₁, x²u₂)`, curve `(t, t²)` | `u₂ = 2t/t² = 2/t` | holds; ABB, Remark 3.6 | none |
| 5.4 route, reversed flows | `ψ̂ = e^(−ŝ₁X₁) ∘ ⋯ ∘ e^(−ŝ_nX_n) ∘ ψ` | `ψ̂(ŝ) = q₀`; `2n` arcs of length `≤ C(Σ|s_i| + Σ|ŝ_i|)` | holds | none |
| 5.4 Heisenberg proper | horizontal curve of length `L` | `|(x, y)| ≤ L`, `|z′| ≤ L|u|/2`, `|z| ≤ L²/2`; circle of area `|c|`: `L² /2 = 2π|c| ≥ |c|` | holds | none |
| 5.4 Check 3, `e^(−1/x²)` | `δ = e^(−8)`; `δ = e^(−200)` | `a = 1/2`, `φ(a) = e^(−4) = √δ`, length `1 + e^(−4)`; `a = 0.1`, length `0.2 + e^(−100)` | tends to `0`; `Lie` at `x = 0` is `span ∂_x` | none |
| 5.4 Check 3, ABB Exercise 3.38 | `(−1, 0)`, `(−1, δ)` | `x` travels more than `1` each way | `d_CC ≥ 2` | none |
| 5.4 degenerate | `M` a point; two disjoint planes | trivial; `∞` across | connectedness needed | none |
| Headline: uniqueness (1.3) | `(ℝ, 0)` against `(ℚ, 0)`; `([0,1], 0)` against `([0,1], ½)` | `ℚ` not proper; no isometry of `[0,1]` sends `½` to `0` | holds | none |
| Headline: capped distance (1.5) | `{0, a}` against a point, `a = 4` | admissible `ε`: `ε > a/2` or `ε ≥ 1/a`; value `min(½, 2, ¼) = ¼` | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, contracts | GromovHausdorffProkhorov 1.4 | yes, on main | yes: coupling `⨅ d(x, x′) + η + d(y′, y)` of a correspondence of distortion `≤ 2η`, for carriers in `Type` | 1.2 verifies the formula itself in any universe |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes | yes: scaling (compared only) | |
| 1.6 Checks, scope | GromovHausdorffProkhorov 6.3; OptimalTransport §15.6 | yes | yes: measured convergence on the support quotient; Gromov–Prokhorov distance (compared only) | |
| scope | OptimalTransport 3.9 | yes | yes: the carrier with a reference measure finite on bounded sets | |
| scope | OptimalTransport 14.5, Layer 14 | yes | yes: named as comparison and exclusion | |
| scope | TopologicalDataAnalysis 5.4 | yes | yes: correspondences and `ghDist_eq_iInf_distortion` | |
| 2.2 and 5.3 Checks, contracts | Completed/HopfRinow Layer 0 | yes | yes: piecewise `C¹` comparison and restriction to open submanifolds | |
| scope, contracts | Completed/HopfRinow Layer 4 | yes | yes: the metric length-space API | |
| Summary, scope | GeometricTopology §11.1 | yes | yes: the realization and its CW structure | |
| scope | DifferentialGeometry Layer 4 | yes | yes: distributions and involutivity | |
| scope | CATZeroSpaces | yes | named as an exclusion only | |

Dependency check output:

    candidate: LengthSpacesAndPointedLimitsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)
    depcheck: 24 roadmaps, 100 edges, 0 problem(s)

No UPWARD or CYCLE line. The design declares no supplier addition, and its text has no gap token and no "must provide" line.

## Verified sound

- Library declarations opened at the pins, in the files the README gives: the four new ones, `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`; a flow jointly `C^(n+1)` on an open set about `(a, 0)`, the equation holding near it, on a complete normed space), `ContDiffAt.toOpenPartialHomeomorph` (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/ContDiff.lean`), `EMetricSpace.toMetricSpace` (`Mathlib/Topology/MetricSpace/Basic.lean`; needs `∀ x y, edist x y ≠ ⊤`), `connectedComponent` (`Mathlib/Topology/Connected/Basic.lean`); and again `TauCeti.IsMetricCoupling` (four inequalities, values in `ℝ≥0∞`, `X Y : Type*`) with `pseudoEMetricSpace`, `swap`, `comp`; `TauCeti.distortion`, `TauCeti.IsCorrespondence`, `TauCeti.ghDist_le_toReal_distortion_div_two`, `TauCeti.ghDist_eq_iInf_distortion`; `TauCeti.exists_isometric_ultrafilter_limit` (compact target, nontrivial filter); `Isometry.surjective_of_compactSpace`; `TauCeti.IsLengthSpace` (on a `PseudoEMetricSpace`, so 4.2 may use it for an extended distance), `TauCeti.IsLengthSpace.exists_eVariationOn_lt`, `TauCeti.IsGeodesicSpace` (on a `PseudoMetricSpace`), `TauCeti.isGeodesicSpace_of_properSpace`, `TauCeti.intrinsicEDist`; `TauCeti.MetricMeasureSpace` and its `support`; `Bundle.ContMDiffRiemannianMetric.cone`, `TauCeti.Manifold.Cone.radiusDomain`; `TauCeti.Manifold.riemannianEDist_le_mul`, `TauCeti.Manifold.ofReal_mul_eNorm_sub_le_pathELength_comp`; the realization declarations (`Realization`, `StandardSimplex`, `standardGeometricComplex`, `faceInclusion`, `carrier`, `isQuotientMap_sigma_faceInclusion`, `compactSpace_realization_of_finite_faces`, `Geometry.SimplicialComplex.realizationToAmbient`); `TauCeti.IsContMDiffDistribution`, `TauCeti.IsInvolutiveDistribution`; Mathlib `InnerProductGeometry.angle_le_angle_add_angle`, `homeomorphUnitSphereProd`, `MeasureTheory.Measure.toSphere`, `volumeIoiPow`, `measurePreserving_homeomorphUnitSphereProd`, `Manifold.riemannianEDist`, `IsRiemannianManifold`, `VectorField.mlieBracket`, `AbstractSimplicialComplex`, `Geometry.SimplicialComplex.convexHull_inter_convexHull`, `AbsolutelyContinuousOnInterval`, `WithLp.prod_dist_eq_of_L2`, `Bundle.ContMDiffRiemannianMetric`. 44 names, none missing.
- Sources, the fifteen sampled targets, each read at its locator and found to support the statement: GMS §2.1 (2.1), (3.1a,b), Definition 3.24, Remarks 3.25 and 3.27, Proposition 3.28 (gms-convergence lines 297–305, 457–459, 1199–1240); Dong–Song §2.3 (dong-song-pmt lines 239–259: approximations with `R = 1/ε`, the ball criterion stated for length `X_i`) and Theorem 1.3; Sun–Zhang, Definition 2.1, §2.1 (tangent cones, asymptotic cones, base-point remark, Lemma 2.3), §2.2, Theorem 1.2, Example 3.12 (sun-zhang-collapsing lines 89–90, 160–215, 632); Mohsen, introduction and Theorem A, §8 and (32) (mohsen-tangent-groupoid lines 43–45, 137–141, 1235–1252); BPS (1.3) and the regular set, Theorem 1.4 (ii), Lemma 12.16, §3.2 (bps-noncollapsed lines 95–98, 158–163, 680–684, 3738–3740); DSS (1.3) and §1; Székelyhidi, (3), Theorems 4 and 36; Ketterer, introduction, Definition 5.1 (`sin_K^N t dt ⊗ m_F`, so `r^N dr` at `K = 0`) and Remark 5.2 (ketterer-cones lines 51, 81, 2308–2335); BGM, Theorem B and the sentence before Proposition 3.5 (bgm-degrees lines 76–78, 1180–1181); ABB, Definitions 3.1–3.4, (3.4), Remark 3.6, Definitions 3.8, 3.11, 3.14, 3.30, 3.69, Lemma 3.12, Exercise 3.9, Theorem 3.31, (3.25), Lemmas 3.32, 3.33, 3.36, Remark 3.35, Steps 1–3, §3.2.2, Exercise 3.38, Proposition 3.72 (abb-subriemannian lines 2683–2746, 3136–3371, 4108–4129). Outside the sample I also located Li–Wang, Definition 3.7 and Theorem 1.3; Chen–Viaclovsky–Zhang, Theorem 1.13; Lafont–Ruffoni §2.1.4 with its citation of Bridson–Haefliger I.7.50; Lee–Naber–Neumayer, Definition 2.2. The author flagged no locator as unverified. All sixteen works of the References are in the manifest.
- 5.4 against its source: ABB state Theorem 3.31 for a sub-Riemannian manifold with a finite generating family; the README's route proves the regular-point step for the horizontal fields `f ∘ σ` of an arbitrary structure from its own 5.1 API (ABB, Lemma 3.32), which I checked step by step (rows above). The route's inputs are targets here (5.1–5.3) or pinned declarations.
- Duplication and ownership: searched the roadmaps on main and the open roadmap pull requests at their heads for the Rashevskii–Chow theorem, Carnot–Carathéodory distances, sub-Riemannian structures, bracket-generating families, pointed Gromov–Hausdorff convergence, metric tangent and asymptotic cones, Euclidean cones over metric spaces and piecewise Riemannian metrics. No roadmap states any of them (YoungIntegrationAndRoughPaths names sub-Riemannian geodesics once in a proof route; RicciFlow uses "asymptotic cone" for a convex set; PositiveScalarCurvature's "metric cone" is the cone of metrics). No other package is under review on the board.
- Overlap check: read GromovHausdorffProkhorov, ContinuumRandomTrees, HopfRinow, QuasiregularMaps, MapProjections; nothing shared (GromovHausdorffProkhorov and ContinuumRandomTrees both list the noncompact and pointed case as not treated; HopfRinow supplies the length-space API cited here).
- Headline theorems (design stage, no `Suggested.lean`; the padding probe and the statability check belong to the package stage): uniqueness of pointed limits (1.3, 2.2); the ball criterion and the capped distance (1.4, 1.5); the cone metric, properness and the cone measure over the sphere (3.1, 3.2, 3.4); piecewise Riemannian complexes (4.3), positivity of `d_CC` (5.3) and the Rashevskii–Chow theorem (5.4). Each is a layer statement; the hypotheses agree except as in C01.
- Downstream use: Mohsen, Theorem A, 5 clauses: Hörmander's condition of depth `N` → 5.1; `d_CC` → 5.3; `(M, d_CC)` a metric space → 5.4; rescalings `(M, t_n⁻¹ d_CC, x_n)` and their pointed limit → 2.1, 1.1, 2.2 (moving base points); the limit `G/H` → the consumer's own.
- Downstream use: Sun–Zhang, Theorem 1.2, 4 clauses: asymptotic cone → 2.4; uniqueness → 2.4 with 1.3; flat metric cone of dimension `d ∈ {1, 2, 3, 4}` → 3.5 (half-line, `C_β`, `ℝⁿ/Γ` are its Checks); gravitational instanton → the consumer's own.
- Downstream use: BPS, Theorem 1.4 (ii), 4 clauses: tangent cone at `x` → 2.2; `(n − 4)`-symmetric → 3.3; cross-section `Z` → 3.1, 3.2; noncollapsed Ricci limit space → the consumer's own.
- Organisation: the five layers are named by their mathematics; the README does not say it follows a source. Only Layer 5 draws mainly on one text, and its order is forced (5.2 needs 5.1, 5.3 needs 5.2, 5.4 needs 5.1–5.3).
- Source independence: 12 passages compared with 8 sources, none shared; largest share abb-subriemannian, 25 of 64 citations; contents compared with abb-subriemannian: independent (only 5.1–5.4 touch its Chapter 3, in an order their dependency lines force, and the route of 5.4 is written for arbitrary structures in the README's own words).
- Research link: Layers 1–3 are the vocabulary in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024) and Dong–Song (2025) state their theorems, Layer 5 that of Mohsen (2024, Theorem A), Layer 4 that of Berdnikov–Guth–Manin (2024, Theorem B); this rests on the README's consumers paragraph and on the sources read.

## Not verifiable

- bbi-metric-geometry (Definition 8.1.1, Chapter 3, Theorem 3.6.17) and bridson-haefliger (Theorem I.7.50) are recorded as uncertified and were not read; I confirmed that GMS, BPS, Ketterer and Lafont–Ruffoni cite them at those numbers.
- The numbering of the published versions was not compared with the arXiv versions and the authors' draft of ABB that the README says it uses.
- Elaboration: not available (this lane does not elaborate), and the design has no Lean file.

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4, printed page 25: the source says the test function composed with the map is integrated over the whole approximating space, where the map is unconstrained off the ball; it should be the integral over the ball of radius `R_n`; affects a stated result.

## For the human reviewers

- Scope: the README says the roadmap "proves no theorem of the papers that use them" (Summary); its headline statements are textbook facts proved here, and the research articles are cited for definitions and as consumers.
- Licence: abb-subriemannian is read from an author's page (the draft of 6 February 2019), not the published book; bbi-metric-geometry and bridson-haefliger are cited by locator without the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "24b09e35686a6db4b4ede303d8c6a891e03bbb7a", "job": "REV-DESIGN-LengthSpacesAndPointedLimitsDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
