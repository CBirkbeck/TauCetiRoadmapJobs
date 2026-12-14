<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34168#issuecomment-7702544912 -->
Review (claude) of 058bad8

Verdict: needs_changes

**Source independence:** 12 passages compared with 9 sources, none shared; largest share abb-subriemannian, 20 of 75 locators; contents compared with abb-subriemannian: independent (only 5.1–5.3 touch its Chapter 3, and their order is forced by 5.2 needing 5.1 and 5.3 needing 5.2).

**Research link:** the README's motivation and the sources read support that Layers 1–3 are the vocabulary in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024) and Dong–Song (2025) state their theorems, Layer 5 that of Mohsen (2024), Layer 4 that of Berdnikov–Guth–Manin (2024).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) On a disconnected finite complex `d_g` is not a geodesic metric, so 4.3 and the fourth headline are false as stated.

   An implementer of 4.3 is asked to prove, for every complex with finitely many faces, that `(|K|, d_g)` is a compact geodesic space through `TauCeti.isGeodesicSpace_of_properSpace`, and the Summary (lines 29–31) promises "a complete geodesic metric" on every finite simplicial complex. The roadmap's own Check in 4.2 (line 634) refutes this: two isolated vertices form a complex with two faces and are at distance `∞`, so no geodesic joins them and `d_g` is not real-valued. The library agrees: `TauCeti.IsGeodesicSpace` is a class on `[PseudoMetricSpace X]` and `TauCeti.isGeodesicSpace_of_properSpace` needs `[ProperSpace X]` (`TauCeti/Topology/MetricSpace/Length.lean`, `TauCeti/Topology/MetricSpace/Length/Proper.lean`), neither of which exists for a distance taking the value `∞`.

   The smallest change is one hypothesis: in the first bullet of 4.3 (lines 645–648) and in the headline, say "connected finite complex" for the metric and geodesic statements, and state the general finite case in the extended form (an extended metric at least a constant times the `ℓ²` distance, inducing the weak topology, each connected component a compact geodesic space). Tested on two isolated vertices: the extended form gives distance `∞` and two one-point geodesic components, which is correct. The bi-Lipschitz bullet is true as it stands for extended distances (`∞ ≤ C·∞`).

2. **F02** (P2) The angle metric of `S^(n−1)` is the intrinsic metric of the chordal sphere only for `n ≥ 2`; for `S⁰` the intrinsic distance is `∞`, not `π`.

   The Conventions (lines 81–83) and the second API bullet of 3.1 (lines 439–442) assert, for the unit sphere of `ℝⁿ` with no restriction on `n`, that the angle metric equals `TauCeti.intrinsicEDist` of the chordal sphere. For `n = 1` the sphere is `{1, −1}`, the angle between the points is `π`, and no path joins them; `TauCeti.intrinsicEDist` is the infimum over `Path x y` of the variation (`TauCeti/Topology/MetricSpace/Intrinsic/Basic.lean`), so it is `∞`. The case is not marginal here: 3.3 uses `S⁰` and `S^(n−k−1)` with `k = n − 1`, and 3.4 uses "for `n = 1` the sphere is two points of mass `1`".

   Add "for `n ≥ 2`" to both sentences, and say that for `n = 1` the angle metric is the two-point space of diameter `π` (which is what the isometry `C(S⁰) ≅ ℝ` needs). Nothing else in 3.1 depends on the identification: the isometry `[r, u] ↦ r·u` uses only `|ru − sv|² = r² + s² − 2rs⟨u, v⟩`, and I checked it for `n = 0, 1, 2`.

3. **F03** (P2) Layer 5 never makes `(M, d_CC)` a metric space, so the tangent cones of Layer 2 cannot be applied to it and the consumer statement named for Layers 2 and 5 is not writable.

   The README says sub-Riemannian geometry (Mohsen, Theorem A) uses Layers 2 and 5 (line 798). Writing that statement out clause by clause: bracket-generating of depth `N` is 5.1; `d_CC` is 5.3; the rescalings `(M, t_n⁻¹ d_CC, x_n)` and their limit are 2.1, 1.1 and 2.2. But 1.1–2.4 are stated for a `MetricSpace` (Conventions, line 53), while 5.3 gives an extended distance with values in `[0, ∞]`, and the one result that makes it finite, the Rashevskii–Chow theorem (ABB, Theorem 3.31), is listed under "Not treated here" (line 843) with no owner; I searched the roadmaps on main and the open roadmap pull requests for Carnot–Carathéodory, sub-Riemannian and bracket-generating and found no roadmap that states it. The README concedes the point in the Heisenberg Check of 5.3 (lines 766–767: "With the Rashevskii–Chow theorem, which this roadmap does not state, these dilations would make the Heisenberg group its own tangent cone"). So the clause "`(M, d_CC)` is a metric space" has no provider, and the roadmap's own model example cannot be fed to its own Layer 2.

   The repair that fits a general library is to add the finiteness statement to 5.3 as a target: on a connected manifold with a bracket-generating structure, `d_CC` is finite and induces the manifold topology (ABB, Theorem 3.31, a locator the README already gives), and then `M` with `d_CC` is a metric space to which Layers 1 and 2 apply. If the author prefers to keep that theorem outside, the minimum is a target in 5.3 saying that whenever `d_CC` is finite on `M` it is a metric (by the positivity already proved) and so an input of 1.1–2.4, together with a sentence in the consumers and scope paragraphs that the finiteness theorem is then a prerequisite of that consumer which no roadmap owns. Either way the Heisenberg Check becomes a statement instead of a conditional.

**Summary.** The design is careful and almost everything in it survives recomputation: every sampled locator holds, every cited library declaration exists at the pins, no other roadmap owns any of its objects, and the dependency check is clean. Three statements need a change before acceptance: the finite-complex theorem of 4.3 (and the fourth headline) is false for disconnected complexes, by the roadmap's own example of two isolated vertices; the identification of the angle metric of `S^(n−1)` with the intrinsic metric of the chordal sphere fails for `n = 1`, a case the roadmap uses; and the Carnot–Carathéodory distance of Layer 5 is never made a metric space, so the consumer statement the README names for Layers 2 and 5 cannot be written. There are three small corrections and three format notes, none blocking.

## C01 — `TauCeti.intrinsicEDist` is attributed to HopfRinow Layer 4, which does not name it.

The scope paragraph (lines 816–817) and the HopfRinow contract (lines 929–930) say Layer 4 of the completed HopfRinow roadmap delivers `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace` and `TauCeti.intrinsicEDist`. Its "Metric length-space API" item describes length and geodesic spaces in `TauCeti/Topology/MetricSpace/Length.lean`; the intrinsic distance lives in `TauCeti/Topology/MetricSpace/Intrinsic/Basic.lean` and that README does not mention it. Cite `TauCeti.intrinsicEDist` as a Tau Ceti declaration only (it is already listed correctly under "From Tau Ceti").

## C02 — The metric measure carrier is OptimalTransport 3.9, not 14.1.

The scope line "Tau Ceti `TauCeti.MetricMeasureSpace` (OptimalTransport 14.1)" (lines 827–828) points at a section that works with a full-support reference measure. The carrier with a measure finite on bounded sets and no full-support assumption, which is what 1.6 uses and what the structure at the pin is, is introduced in OptimalTransport 3.9 ("The measured-metric carrier"). Cite 3.9.

## C03 — The route of 1.2 applies GromovHausdorffProkhorov 1.4 outside the universe in which that section states its correspondence results.

GromovHausdorffProkhorov 1.4 says its correspondence statements take carriers in `Type`, as the prototypes of TopologicalDataAnalysis 5.4 do. The step (c) ⇒ (b) of 1.2 applies it to the domain and range of a relation between arbitrary metric spaces. Either say that 1.2 is stated for carriers in `Type`, or say that the coupling `inf over (x′, y′) ∈ C of d(x, x′) + η + d(y′, y)` is verified directly here (the four inequalities of `TauCeti.IsMetricCoupling` take a few lines and need no universe restriction). The mathematics is unaffected: I rechecked the three implications with the constants in the table below.

## N01 — Three Checks use sections their `*Needs:*` lines do not list.

The first Check of 1.4 uses 2.2; the second Check of 2.2 uses 3.2; the Checks of 5.1 use Tau Ceti's distributions. None creates a cycle. Mark each as "used by the Check only" on the `*Needs:*` line, as 2.2 and 5.3 already do in the layer's Dependencies.

## N02 — "The dilation by `c` multiplies it by `c^N`" in 3.4 can be read two ways.

The measure of the dilated set is `c^N` times the measure of the set; the push-forward of the cone measure under the dilation is `c^(−N)` times it. Say which.

## N03 — The first Check of 1.3 is labelled "Completeness cannot be dropped", but the hypothesis of 1.3 is properness.

`ℚ` fails both; "Properness cannot be weakened to nothing: already completeness fails" or simply "Properness cannot be dropped" matches the statement.

## Questions for the author

- 3.5 defines "flat metric cone of dimension `n`" and cites Sun–Zhang, Theorem 1.2 and Example 3.12, and DSS §1. Those passages use the term without defining it (I read them). Is the definition meant as this roadmap's reading of the term? If so, a clause saying so would keep a reader from looking for it in the sources.
- 1.6 cites GMS, Proposition 3.28 "with the integral taken over the ball". As printed, item B4 integrates over all of `X_n`, and the third Check of 1.6 refutes that form (see Source issues). Would a clause saying that the printed form is different, and why, be acceptable in the README?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 restriction to `(R′, 3ε)` | `y ∈ B̄(q, R′−3ε)`, `x` with `d(f x, y) ≤ ε` | `d(x,p) ≤ d(y,q) + 2ε ≤ R′ − ε`; with the closed thickening, `≤ R′ − ε + η` | holds | none |
| 1.1 Check, spheres | chordal `ρ`-ball of the sphere of radius `R` | height `h = ρ²/(2R)`, distortion of projection `≤ ρ²/(2R) ≤ ρ²/R`; arc − chord `≈ c³/(24R²)` | holds | none |
| 1.1 Check, compact case | `[0,1] ∪ {i}` | `d_GH ≥ ½·|diam − diam| = (i−1)/2`; correspondence `{d(f x, y) ≤ ε}` has distortion `≤ 3ε` | holds | none |
| 1.2 (a)⇒(c)⇒(b)⇒(a) | general | graph plus approximate preimages: distortion `≤ 3ε′`; coupling `≤ η` on `C`; back: distortion `≤ 2ε′`, `B̄(q, R′−3ε′)` within `2ε′` of the image, preimage at distance `< R′ − ε′` | holds | C03 |
| 1.2 Check | relation `{(p, q)}` | distortion `0` between any two spaces | holds | none |
| 1.3 uniqueness | `(ℝ,0)` versus `(ℚ,0)`; `([0,1],0)` versus `([0,1],½)` | `ℚ` not proper; isometries of `[0,1]` are the identity and the flip, neither sends `½` to `0` | holds | N03 |
| 1.4 ball criterion | length limit; limit `{0,1}` | point at distance in `[D, D+δ]` is within `2δ` of the ball; point of the ball within `4δ` of `B̄(q, D−3δ)`; preimage at distance `≤ D − δ`. For `{0,1}`: rescaled unit balls `⊂ [0, 2^(1−2^j)]` converge to `{0}`, unit ball of the limit is `{0,1}` | holds; negative control valid | none |
| 1.5 triangle inequality | `ε₁, ε₂` with sum `< ½` | `1/ε₂ − 1/(ε₁+ε₂) = ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁` since `ε₂(ε₁+ε₂) < ¼` | holds | none |
| 1.5 Check `{0,a}` versus a point | couplings `s = φ(0,*)`, `t = φ(a,*)`, `a ≤ s+t` | admissible set `{ε > a/2} ∪ {ε ≥ 1/a}`; value `min(½, a/2, 1/a)`; `a = 4` gives `¼` | holds | none |
| 1.5 Check point versus `ℝ` | admissible `ε` | `2/ε ≤ 2ε` forces `ε ≥ 1 > ½` | holds | none |
| 1.6 one sequence of maps | `X_n = [0,1] ∪ {n}`, `m_n = Leb + δ_n` | over the ball: `1`; over `X_n`: `2` for every Borel `f_n` | README form holds; printed source form fails | none (Source issues) |
| 1.6 Check `Leb/i + (1−1/i)δ₀` | carrier `[0,1]` | weak limit `δ₀` on `[0,1]`; a one-point limit is excluded by 1.3 on the carriers | holds | none |
| 2.1 commutation | `(R, ε)` for `d` | `(cR, cε)` for `c·d`; `{0,1}` scaled by `2` has diameter `2 ≠ 1` | holds | none |
| 2.2 Check `{0} ∪ {4^(−k)}` | `t_k = 4^(−k)`, `2·4^(−k)` | limits `{0} ∪ 4^ℤ` and `{0} ∪ ½·4^ℤ = {0} ∪ 2·4^ℤ`; `1 ∉ 2·4^ℤ` | holds | none |
| 2.2 Check `{0} ∪ {2^(−2^j)}` | `t_j = 2^(−2^j)/(1+1/j)` | own point `1 + 1/j`; larger `≥ 2^(2^(j−1))`; smaller `≤ 2^(1−2^j)` | holds | none |
| 2.2 moving base points | `[0,1]`, `x_n = t_n`, `√t_n`, `0` | `([0,∞),1)`, `(ℝ,0)` (ends at `−1/√t_n` and `1/t_n − 1/√t_n`), `([0,∞),0)` | holds | none |
| 2.3 measured tangent cones | `ℝⁿ`; `[0,∞)` | push-forward of `Leb/(ω_n tⁿ)` under `x ↦ x/t` is `Leb/ω_n`; `θ = ω_n`; half-line: `m(B̄(0,t)) = t` | holds | none |
| 2.4 asymptotic cones | compact; `ℤ`; `[0,∞)` at `5`; `{0} ∪ {4^k}` | point; `ℝ`; base point drifts by `5/t_n → 0`; two cones as in 2.2 | holds | none |
| 3.1 cone metric | `Z = ∅`, point, two points at `1`, `π`, `4` | vertex; `[0,∞)`; `2 sin ½ ≈ 0.959`; `2`; `2` (untruncated `2|sin 2| ≈ 1.819`) | holds | none |
| 3.1 chordal sphere | antipodes | `√(2 − 2cos 2) = 2 sin 1 ≈ 1.683 ≠ 2` | holds | none |
| 3.1 angle metric is intrinsic | `n = 1`, `n = 2` | `n = 1`: angle `π`, intrinsic `∞`; `n = 2`: arc length | false for `n = 1` | R02 |
| 3.1 `C(S^(n−1)) ≅ ℝⁿ` | `n = 0, 1, 2` | point; `ℝ`; plane | holds | none |
| 3.1 Check `ℝ²/(ℤ/k)` | `β = 1/k` | both distances `√(r² + s² − 2rs cos θ)`, `θ ≤ π/k` | holds | none |
| 3.2 length-space criterion | two points at `1` | distance `0.959`, curves through `o` of length `≥ 2` | holds | none |
| 3.2 smooth cone | two circles at mutual distance `π` | cone distance `2`, Riemannian distance `∞` | negative control valid | none |
| 3.4 cone measure | circle, `N = 2`; `S⁰`, `n = 1` | `2π·1/2 = π`; with `r² dr`: `2π/3`; `toSphere {1} = 1·Leb((0,1)) = 1` | holds | N02 |
| 3.5 `C_β` | `β < 1`; `β > 1` | diameter of `S(o,ε)` is `2ε sin(πβ/2) < 2ε`; six points at circle distance `πβ/3 > π/3`, cone distance `> 2ε sin(π/6) = ε` | holds | none |
| 3.5 `ℝⁿ/Γ` | `Γ ≠ 1` free, including `n = 1`, `Γ = ±1` | diameter `π` would force `g y = −x` for all `g`, so `|Γ| = 1` | holds | none |
| 4.1 flat metrics | `3, 4, 5`; `1, 1, 3` | `(9 + 16 − 25)/2 = 0`; Gram determinant `1 − 49/4 = −45/4` | holds | none |
| 4.2 Checks | square boundary; shrinking ray | `2` versus `√2`; distance to `v_n` at least `2^(−m−1)` | holds | none |
| 4.3 finite complexes | two isolated vertices | `d_g = ∞`; no geodesic; no `PseudoMetricSpace` | false as stated | R01 |
| 5.1 bracket formula and Checks | Heisenberg; `∂_x`, `x^k ∂_y` | `[X₁, X₂] = (½ + ½)∂_z`; `ad^k = k!·∂_y`, lower brackets vanish on `{x = 0}` | holds | none |
| 5.2 Grushin norm | `∂_y` at `x ≠ 0` | `u₂ = 1/x`, norm `1/|x|` | holds | none |
| 5.3 Heisenberg bounds | circle of area `|c|` | radius `√(|c|/π)`, length `2√(π|c|)`; `z′ = (xy′ − yx′)/2` | holds | none |
| 5.3 flat-function structure | `(−1,0)` to `(−1,δ)` | `x` must travel `> 1` each way: `≥ 2` | holds | none |
| 5.3 bounded control; Cantor curve | `(t, t²)`; Cantor function | `u₂ = 2/t`; length `0` against distance `1` | negative controls valid | none |
| 5.3 with Layer 2 | Heisenberg group as its own tangent cone | needs finiteness of `d_CC`, provided nowhere | interface gap | R03 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, on main | yes: coupling of a correspondence of distortion `≤ 2η`, cross distance `≤ η` on it | carriers in `Type` there (C03) |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes | yes: scaling of compact classes (comparison only) | |
| 1.6 Checks, scope | GromovHausdorffProkhorov 6.3; OptimalTransport §15.6 | yes | yes: measured convergence on supports and Gromov–Prokhorov (comparison only) | |
| scope | OptimalTransport 14.1, 14.5, Layer 14 | yes | 14.5 and Layer 14 yes; the carrier is 3.9 | C02 |
| scope | TopologicalDataAnalysis 5.4 | yes | yes: correspondences, distortion, `ghDist_eq_iInf_distortion` | |
| 2.2, 5.3 Checks | Completed/HopfRinow Layer 0 | yes | yes: piecewise `C¹` comparison and restriction to open submanifolds | |
| scope | Completed/HopfRinow Layer 4 | yes | length and geodesic spaces yes; intrinsic distance no | C01 |
| Summary, scope | GeometricTopology §11.1 | yes | yes: the realization and its properties | |
| scope | DifferentialGeometry Layer 4 | yes | yes: distributions and involutivity | |
| scope | CATZeroSpaces | yes | named as an exclusion only | |

Dependency check output: `candidate: LengthSpacesAndPointedLimitsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)` and `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`. No UPWARD or CYCLE line. The design declares no supplier addition and contains no gap token or "must provide" line.

## Verified sound

- Library declarations: all 49 Tau Ceti and Mathlib names I opened exist at the pins in the files the README gives, among them `TauCeti.distortion`, `TauCeti.IsCorrespondence`, `TauCeti.ghDist_le_toReal_distortion_div_two`, `TauCeti.ghDist_eq_iInf_distortion` (`TauCeti/Topology/MetricSpace/GromovHausdorff/Correspondence.lean`); `TauCeti.IsMetricCoupling` with `pseudoEMetricSpace`, `of_isometry`, `swap`, `comp` (`TauCeti/Topology/EMetricSpace/MetricCoupling.lean`; the cross distance of `comp` is `⨅ y, f x y + g y z` as the README says); `TauCeti.exists_isometric_ultrafilter_limit` (needs `[CompactSpace B]` and a nontrivial filter, as 1.3 uses it); `Isometry.surjective_of_compactSpace`; `TauCeti.IsLengthSpace.exists_eVariationOn_lt`; `TauCeti.MetricMeasureSpace` (complete, second countable, Borel, finite on bounded sets, no full support) and its `support`; `Bundle.ContMDiffRiemannianMetric.cone`; `TauCeti.Manifold.Cone.radiusDomain`; `TauCeti.Manifold.riemannianEDist_le_mul`; `TauCeti.Manifold.ofReal_mul_eNorm_sub_le_pathELength_comp`; the realization declarations including `isQuotientMap_sigma_faceInclusion` and `compactSpace_realization_of_finite_faces`; `TauCeti.IsContMDiffDistribution`, `TauCeti.IsInvolutiveDistribution`; Mathlib `InnerProductGeometry.angle_le_angle_add_angle`, `homeomorphUnitSphereProd`, `MeasureTheory.Measure.toSphere`, `volumeIoiPow`, `measurePreserving_homeomorphUnitSphereProd`, `Manifold.riemannianEDist`, `IsRiemannianManifold`, `VectorField.mlieBracket`, `Geometry.SimplicialComplex.convexHull_inter_convexHull`, `AbsolutelyContinuousOnInterval`, `WithLp.prod_dist_eq_of_L2`.
- Sources, the fifteen sampled targets: GMS §2.1 (2.1), (3.1a,b), Definition 3.24, Remarks 3.25 and 3.27, Proposition 3.28; Dong–Song §2.3 (the `ε`-approximations with `R = 1/ε`, the ball criterion stated for length `X_i`); Sun–Zhang Definition 2.1, §2.1 (tangent and asymptotic cones, base-point remark, Lemma 2.3), §2.2, Theorem 1.2, Example 3.12; Mohsen, introduction, Theorem A, §8 and (32); BPS (1.3) and the regular set, Theorem 1.4 (ii), Lemma 12.16, §3.2; DSS (1.3) and §1; Székelyhidi, Theorem 36; Ketterer, introduction, Definition 5.1 (measure `r^N dr ⊗ m_F` at `K = 0`), Remark 5.2; ABB Definitions 3.1–3.4, (3.4), Remark 3.6, Lemma 3.32, Lemma 3.36 and Step 3, §3.2.2, Exercise 3.38, with Definitions 3.8, 3.11, 3.14, 3.30, 3.69, Lemma 3.12, (3.25) and Proposition 3.72 located at those numbers in the draft of 6 February 2019. Each supports the statement it is cited for. The author flagged no locator as unverified.
- Duplication: no roadmap on main, no open roadmap pull request and no board package states pointed Gromov–Hausdorff convergence, metric tangent or asymptotic cones, the Euclidean cone over a metric space, piecewise Riemannian length metrics or the Carnot–Carathéodory distance; the pinned libraries have none of them (the tangent-cone files of Tau Ceti concern convex, algebraic and dynamical notions, and its rescalings are of smooth metric tensors). The claim of 2.1 that no pinned library rescales noncompact metric spaces agrees with what I found.
- Overlap check: read GromovHausdorffProkhorov, ContinuumRandomTrees, QuasiregularMaps; nothing shared (GromovHausdorffProkhorov's scope excludes the noncompact and pointed case, and ContinuumRandomTrees lists the pointed distance for locally finite measures as untreated).
- Downstream use: BPS, Theorem 1.4 (ii), 4 clauses: tangent cone at `x` → 2.2; `k`-symmetric → 3.3; cross-section `Z` → 3.1 and 3.2; noncollapsed Ricci limit space → the consumer's own (outside this roadmap).
- Downstream use: Sun–Zhang, Theorem 1.2, 4 clauses: asymptotic cone → 2.4; uniqueness → 2.4 with 1.3; flat metric cone of dimension `d` → 3.5; gravitational instanton → the consumer's own.
- Downstream use: Mohsen, Theorem A, 4 clauses: depth-`N` bracket generation → 5.1; `d_CC` → 5.3; rescalings along `(x_n, t_n)` and their limit → 2.1, 2.2; `(M, d_CC)` a metric space → no provider (R03).
- Headline theorems: uniqueness of pointed limits (1.3, 2.2), balls and the capped distance (1.4, 1.5), Euclidean cones (3.1, 3.2, 3.4), piecewise Riemannian complexes and Carnot–Carathéodory positivity (4.3, 5.3). Each is a layer statement with the same hypotheses, except the fourth (R01). This is the design stage: there is no `Suggested.lean`, so the padding probe and the statability check belong to the package stage.
- Source independence: 12 passages compared with 9 sources, none shared; largest share abb-subriemannian, 20 of 75 locators; contents compared with abb-subriemannian: independent (only 5.1–5.3 touch its Chapter 3, and their order is forced by 5.2 needing 5.1 and 5.3 needing 5.2).
- Research link: the README's motivation and the sources read support that Layers 1–3 are the vocabulary in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024) and Dong–Song (2025) state their theorems, Layer 5 that of Mohsen (2024), Layer 4 that of Berdnikov–Guth–Manin (2024).

## Not verifiable

- bbi-metric-geometry (Definition 8.1.1, Chapter 3, Theorem 3.6.17) and bridson-haefliger (Theorem I.7.50) are recorded as uncertified; I confirmed only that GMS, BPS, Ketterer and the README cite them at those numbers.
- Outside the sample I did not open Li–Wang, Chen–Viaclovsky–Zhang, Lafont–Ruffoni or Lee–Naber–Neumayer; for BGM I confirmed only that Theorem B and the remark before Proposition 3.5 are where the README says.
- Elaboration: not available (this lane does not elaborate), and the design has no Lean file.
- Ownership against open pull requests was checked through the roadmap search at their heads; the board lists no other package under review.

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4, printed page 25: the source says the integral of the test function composed with the map is taken over the whole approximating space, the map being arbitrary off the ball; it should be the integral over the ball of radius `R_n`; affects a stated result.

## For the human reviewers

- Scope: the README says the roadmap "proves no theorem of the papers that use them" (line 10); its headline statements are textbook facts proved here, and the research sources are cited for the definitions only.
- Licence: abb-subriemannian is read from an author's page (the draft of 6 February 2019), not the published book; bbi-metric-geometry and bridson-haefliger are cited by locator without the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "058bad82d22e7b026811ba95b7c02b9d5f77a1fb", "job": "REV-DESIGN-LengthSpacesAndPointedLimitsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
