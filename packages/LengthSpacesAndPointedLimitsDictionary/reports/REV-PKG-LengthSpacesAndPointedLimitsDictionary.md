<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34357#issuecomment-7708001513 -->
Review (claude) of e3a7b53

Verdict: needs_changes

**Source independence:** 34 passages compared with 9 sources (GMS, Dong–Song, Sun–Zhang, Mohsen, BPS, DSS, Ketterer, BGM, ABB), none shared beyond standard names of at most six words; largest share abb-subriemannian, 25 of 69 locators; contents compared with abb-subriemannian: independent (only 5.1–5.4 fall in its Chapter 3, in the order that the lines "5.2 needs 5.1", "5.3 needs 5.2", "5.4 needs 5.1–5.3" force; Layers 1–4 have no counterpart there).

**Research link:** Layers 1–3 are the vocabulary in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024), Dong–Song (2025) and Deruelle–Schulze–Simon (2025) state their theorems; Layer 5 with Layer 2 is the setting of Mohsen (2024), Theorem A; Layer 4 that of Berdnikov–Guth–Manin (2024), Theorem B. Rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) A headline of the Summary, that the cone over the round sphere `S^(n−1)` with its angle metric is `ℝⁿ`, is neither stated in `Suggested.lean` nor named in its module docstring, and its metric half is statable at the pins.

   The Summary's third headline (README lines 25–29) has two sentences: the cone formula is a metric and the cone is proper exactly when `Z` is compact; and, for `n ≥ 1`, the cone over the round sphere with its angle metric and surface measure, with the measure `r^(n−1) dr ⊗ σ`, is `ℝⁿ` with Lebesgue measure. The Lean file states the first sentence (`exists_metricSpace_euclideanCone`, `properSpace_euclideanCone_iff`). The second is absent, and the module docstring, which lists the headlines stated and names one as not statable (the finite piecewise Riemannian complexes of 4.3), says nothing about it. A reader who takes the Lean file as the acceptance test would conclude that the roadmap is never tested on the one example that ties `coneDist` to Euclidean space, which is also the statement that separates the angle metric from Mathlib's chordal sphere (Conventions, 3.1 Checks).

   The metric half is statable. I added the following to a scratch copy of the file, after Layer 3, with the two further imports `Mathlib.Geometry.Euclidean.Angle.Unoriented.TriangleInequality` and `Mathlib.Analysis.InnerProductSpace.PiL2`; it elaborates, with `sorry` only where shown (the last field of the instance would have to be proved in a real file, from the fact that two unit vectors at angle `0` are equal):

   ```lean
   structure AngleSphere (n : ℕ) where
     val : sphere (0 : EuclideanSpace ℝ (Fin n)) 1

   instance (n : ℕ) : MetricSpace (AngleSphere n) where
     dist a b := InnerProductGeometry.angle (a.val : EuclideanSpace ℝ (Fin n)) b.val
     dist_self a := InnerProductGeometry.angle_self (by
       have := a.val.2; intro h; simp [h] at this)
     dist_comm a b := InnerProductGeometry.angle_comm _ _
     dist_triangle a b c := InnerProductGeometry.angle_le_angle_add_angle _ _ _
     eq_of_dist_eq_zero {a b} h := by sorry

   theorem euclideanCone_angleSphere (n : ℕ) :
       ∃ e : EuclideanCone (AngleSphere n) ≃ EuclideanSpace ℝ (Fin n),
         e none = 0 ∧ ∀ a b, dist (e a) (e b) = coneDist a b := by
     sorry
   ```

   The statement is true for every `n`, including `n = 0` (both sides are a point) and `n = 1` (`S⁰` is two points at angle `π`, and `coneDist` gives `r + s` across them). The measure half needs a Borel structure and a cone measure on `EuclideanCone`, which the file does not have.

   The smallest change is one of two. Either state the metric half (a definition of the angle sphere with a complete instance, and the theorem above) and say in the module docstring that the measure half is not stated because the file has no measurable structure on the cone, noting that the measure identity itself is Mathlib's `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`. Or, if the sphere is meant as the example that checks the definition rather than as a theorem the roadmap is built to reach, say so in the Summary (move the sentence out of the list of headline statements, for instance into the guide to Layer 3), so that the list of headlines and the Lean file agree. The README's 3.1 and 3.4 keep the statement either way.

**Summary.** The mathematics of the package is sound: every statement I computed came out true, the nine sorried theorems elaborate with `sorry` as the only warning, none of them is padding, every sampled locator is where the README says it is, and the supplier direction is clean. One finding blocks: the Summary lists the identification of the cone over the round sphere with `ℝⁿ` among the headline statements, and `Suggested.lean` neither states it nor names it as not statable, although its metric half can be written at the pins with one short definition. There are three small corrections and two format notes, none blocking, and one question for the author.

## C01 — In 3.5 the sentence "for compact `Z` the vertex is regular exactly when `C(Z)` is isometric to `ℝⁿ`" needs "regular of dimension `n`".

The README defines "regular of dimension `n`" in 2.2 and no unqualified "regular". Read as "regular of some dimension", the sentence fails on the degenerate cone: for `Z = ∅` the cone is the vertex alone, it is flat of dimension `n` for every `n` (the condition on the other points is empty), its vertex is regular of dimension `0`, and for `n ≥ 1` it is not isometric to `ℝⁿ`. With "regular of dimension `n`" the sentence is true there as well (both sides hold exactly when `n = 0`) and for every nonempty compact `Z` (by 3.2, the cone is its own unique tangent cone at the vertex). Write "the vertex is regular of dimension `n` exactly when …" (README line 579).

## C02 — The witness in the first Check of 3.1 shows that the map `[r, u] ↦ r·u` is not an isometry for the chordal sphere, not that the cone "is not `ℝⁿ`", when `n ≥ 2`.

The Check computes three distances, `d(o, [1, u]) = d(o, [1, −u]) = 1` and `d([1, u], [1, −u]) = 2 sin 1 ≈ 1.683`. For `n = 1` no three points of `ℝ` have these distances, so the cone is not isometric to `ℝ`. For `n ≥ 2` an isosceles triangle with sides `1, 1, 1.683` exists in `ℝⁿ`, so the three points alone do not exclude some other isometry. The claim itself is true: on the chordal sphere two distinct nearby points are at chord distance less than the length of every curve joining them, so by the fourth bullet of 3.2 the cone is not a length space, and `ℝⁿ` is. Either say that the witness refutes the map of 3.1, or add "and by 3.2 the cone is not a length space" (README lines 482–485).

## C03 — The paragraph on downstream consumers says that "a dictionary of polyhedral complexes cites Layer 4", and no such roadmap exists.

I searched the roadmaps on main, the open roadmap pull requests listed for this review, the packages on the board and the merge order for a roadmap of polyhedral or `M_κ`-complexes and found none (the nearest names, ConeComplexesAndSubdivisions and IntegerPolyhedraAndTotalUnimodularity, are about fans and integer programming). The next clause of the same sentence already says "would cite" for the CAT(κ) theory of cones. Use the same wording for the polyhedral dictionary, and likewise for the "roadmaps on noncollapsed Ricci limit spaces … use Layers 1–3" at the head of the paragraph, which are consumers to come and not existing ones (README lines 917–926).

## N01 — `EuclideanCone` carries no `MetricSpace` instance, so every statement about the cone as a metric space (3.2–3.5, and any consumer's) has to quantify over a metric structure with a hypothesis that its distance is `coneDist`, as `properSpace_euclideanCone_iff` does. This changes no statement; a sentence in the module docstring's conventions saying so would spare a consumer the search for the instance.

## N02 — In `sources.toml` three `cited_for` lists name sections that do not cite the source: `sun-zhang-collapsing` lists 1.2 and 2.1, and `gms-convergence` lists 2.3; the README cites neither work in those sections.

## Questions for the author

- In 1.1 the second API bullet says that convergence "is the convergence of Dong–Song's `ε`-pointed approximations, which take `R = 1/ε`". Dong–Song's condition (2) of §2.3 (dong-song-pmt line 244) asks that the whole ball `B(y, 1/ε)` lie in the `ε`-neighbourhood of `f(B(x, 1/ε))`, where 1.1 covers only `B̄(q, R − ε)`, and their convergence is that the infimum of the admissible `ε` tends to `0`. If the bullet means the `(1/ε, ε)`-approximations of 1.1, it is immediate from the first bullet. If it means Dong–Song's literal form, the direction from 1.1 needs, for arbitrary (non-length) spaces, a radius `1/ε` at which points of the limit just inside the ball have approximants inside the ball, and I could neither prove that such a radius always exists nor find a counterexample. Which is meant? If the literal form, what is the argument?

## Adversarial table

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 restriction of an `(R, ε)`-approximation to `R′ ≤ R` | a point `y` with `d(y, q) ≤ R′ − 3ε`, approximant `x` with `d(f x, y) ≤ ε + δ` | `d(x, p) ≤ d(f x, q) + ε ≤ (ε + δ) + (R′ − 3ε) + ε = R′ − ε + δ ≤ R′` for `δ ≤ ε` | true | none |
| 1.1 Check, compact case | `X = [0,1]`, `Y = [0,1+ε]`, `f(x) = x` for `x < 1`, `f(1) = 1 − ε/2` | distortion `ε/2`; `d(f(1), 1+ε) = 3ε/2 > ε`, `inf_x d(f x, 1+ε) = ε`; correspondence `d(f x, y) ≤ 2ε` has distortion `≤ ε + 4ε = 5ε` | true; the factor 2 is needed | none |
| 1.1 Check, unbounded diameters | `([0,1] ∪ {i}, 0)` against `[0,1]` | diameters `i` and `1`, so `ghDist ≥ (i − 1)/2`; identity on `B̄(0, R)` for `i > R` | true | none |
| 1.2 (b) ⇒ (a) | a coupling `φ` with the three clauses | distortion `≤ φ(x, f x) + φ(x′, f x′) < 2ε`; a point of `B̄(q, R − 3ε)` has a partner with `d(x, p) < ε + (R − 3ε) + ε = R − ε` | true | none |
| 1.3 `PointedGHConverges.exists_isometryEquiv` | constant `(ℝ, 0)` with limits `ℝ` and `ℚ`; `([0,1], 0)` against `([0,1], 1/2)`; `l = ⊥` | `ℚ` is a limit by density and is not proper; farthest point from the base point `1` against `1/2`; with `l = ⊥` every space is a limit, so `[l.NeBot]` is needed and is present | true; properness and `NeBot` both needed | none |
| 1.4 `pointedGHConverges_iff_closedBall` | `Y` a length space, `X_i = (1/i)ℤ`; `Y = {0, 1}` with the rescalings of `{0} ∪ {2^(−2^j)}` | length case: a point with `D < d(q, y) ≤ D + δ` is within `2δ` of the ball, a point of the ball within `4δ` of `B̄(q, D − 3δ)` (curve of length `< D + δ`); non-length case: unit balls of the rescalings are `0` together with points below `2^(1−2^j)`, limit `{0}`, against the unit ball `{0, 1}` of the limit | true; the length hypothesis on the limit is needed, `D > 0` is used | none |
| 1.5 triangle inequality `cappedPointedDist_triangle` | admissible `ε₁, ε₂` with `ε₁ + ε₂ < 1/2` | `1/ε₂ − 1/(ε₁+ε₂) = ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁` since `ε₂(ε₁+ε₂) < 1/4`; glued cross distance `< ε₁ + ε₂` | true | none |
| 1.5 Check `({0, a}, 0)` against a point | cross distances `s = φ(0,∗)`, `t = φ(a,∗)` with `|s − t| ≤ a ≤ s + t` | admissible `ε` are those with `ε ≥ 1/a` (take `s = ε/2`) or `ε > a/2` (`s + t ≥ a`, `s ≤ ε`, `t < ε`); infimum `min(a/2, 1/a)`; `a = 4` gives `1/4`; `a = √2` gives `0.707`, capped at `1/2` | true | none |
| 1.5 Check, a point against `(ℝ, 0)` | two points of `(−1/ε, 1/ε)` both within `ε` of the point | `2/ε ≤ 2ε` forces `ε ≥ 1`, against `ε < 1/2` | true, value `1/2` | none |
| 1.5 `pointedGHConverges_iff_tendsto_cappedPointedDist` | upward closure of admissibility; `l = ⊥` | `ε′ > ε` admissible with the same coupling since `1/ε′ < 1/ε`; (b) with `R = 1/ε + 1` gives `ε` admissible; both sides true for `⊥` | true | none |
| 1.6 one sequence of maps (GMS Proposition 3.28) | `X_n = [0,1] ∪ {n}`, `m_n = Leb + δ_n`, base point `0` | pmGH limit `([0,1], Leb, 0)` (identity on `B̄(0, R)` for `n > R`); `∫ 1∘f_n dm_n` over `X_n` is `2`, over the ball `1` | the README's form (integral over the ball) is true; the source's printed item B4 is not | none (see Source issues) |
| 1.6 Check, `Leb/i + (1 − 1/i)δ₀` on `[0,1]` | test function `φ` | `∫φ dm_i = (1/i)∫φ + (1 − 1/i)φ(0) → φ(0)`; limit carrier `[0,1]` by 1.3, not `{0}` | true | none |
| 2.2 `isTangentCone_unique_of_tendsto` | a sequence `c_n → ∞`; `Y′` in a third universe | `Tendsto c atTop (comap Subtype.val atTop)` is `c_n → ∞`, so the hypothesis restricts to every such sequence; `comap Subtype.val atTop` on the positive reals is nontrivial; then 1.3 | true | none |
| 2.2 Check, `{0} ∪ {4^(−k)}` | `t_k = 4^(−k)` and `t_k = 2·4^(−k)` | `{0} ∪ {4^m : m ≤ k} → {0} ∪ 4^ℤ`; `{0} ∪ {4^m/2} → {0} ∪ 2·4^ℤ`; `1 = 4⁰` is a distance in the first, `2^(2m+1) ≠ 1` in the second | true | none |
| 2.2 Check, `{0} ∪ {2^(−2^j)}`, `t_j = 2^(−2^j)/(1 + 1/j)` | the three neighbouring points | `1 + 1/j`; `2^(2^(j−1))(1 + 1/j) → ∞`; `2^(−2^j)(1 + 1/j) → 0` | true, limit `{0, 1}` | none |
| 2.3 measured tangent cones | `(ℝⁿ, Leb)`; `([0, ∞), Leb)` at `0` | push-forward of `Leb` by `x ↦ x/t` is `tⁿ Leb`, normalised `Leb/ω_n`; with `t^(−n)`: `Leb = ω_n · Leb/ω_n`; half-line: `m(B̄(0, t)) = t`, limit `Leb` | true | none |
| 2.4 asymptotic cones | `[0, ∞)` at `5`; `{0} ∪ {4^k}` | `5/t_n → 0`; `{0} ∪ {4^m : m ≥ −k} → {0} ∪ 4^ℤ` and the `2·4^ℤ` variant | true | none |
| 3.1 `coneDist`, `exists_metricSpace_euclideanCone` | `Z = ∅`, a point, `{a, b}` at distance `π`, `4`, `1`; radicand | `Z = ∅`: one point; radicand `≥ (r − s)² ≥ 0`, so the square root has no junk value; `d = 4`: `2`, untruncated `2|sin 2| = 1.8186`; `d = 1`: `2 sin(1/2) = 0.9589`; zero distance forces `r = s` and `min(π, d) = 0` | true | none |
| 3.1 isometry `C(S^(n−1)) → ℝⁿ` | `n = 0, 1, 2`; chordal metric | `n = 1`: `d([r, 1], [s, −1]) = √(r² + s² + 2rs) = r + s`; chordal antipodes: `√(2 − 2cos 2) = 2 sin 1 = 1.6829 ≠ 2` | true for the angle metric, false for the chordal one | C02 on the witness |
| 3.2 `properSpace_euclideanCone_iff` | `Z = ∅`, `Z = ℕ` discrete with distances `π`, `Z` compact | `∅`: cone a point, proper, `CompactSpace ∅`; `ℕ`: unit sphere infinite and `2`-separated, closed and bounded, not compact; compact: `B̄(o, R)` is the image of `[0, R] × Z` | true | none |
| 3.2 length criterion | `Z = {a, b}`, `d = 1` and `d = π` | `d = 1`: cone distance `0.959`, curves through `o` have length `≥ 2`; `d = π`: cone is `ℝ`, condition vacuous | true | none |
| 3.3 `k`-symmetric cones | `ℝⁿ`, `k = n` and `k < n`; sup metric | `ℝ^n × C(∅) = ℝⁿ`; sup metric: `d((0,0),(1,1)) = 1 ≠ √2` | true | none |
| 3.4 cone measure | ball about `o`; dilation; circle of length `2π`, `N = 2`; `n = 1` sphere | `∫₀^R r^(N−1) dr · m_Z(Z) = m_Z(Z) R^N/N`; `μ(δ_c A) = c^N μ(A)`, so `(δ_c)_# μ = c^(−N) μ`; `2π · 1/2 = π`, with `r² dr`: `2π/3`; `toSphere` of a point of `S⁰`: `1 · Leb((0,1)) = 1` | true | none |
| 3.5 flat cones | `C_β`, `β < 1`, `β > 1`; half-plane; tripod; `ℝⁿ/Γ`; `Z = ∅` | `β < 1`: diameter of `S(o, ε)` is `2ε sin(πβ/2) < 2ε`; `β > 1`: six points at spacing `2πβ/6 > π/3`, pairwise `> ε`; half-plane: farthest point of the half-circle from `x + εν` at `ε√2 < 2ε`; `Γ` free: `d([x], [−x]) = π − min_γ angle(x, γx) < π`; `Z = ∅`: see C01 | true except the reading in C01 | C01 |
| 4.1 flat metrics | edge lengths `3, 4, 5` and `1, 1, 3` | `(9 + 16 − 25)/2 = 0`; `(1 + 1 − 9)/2 = −7/2`, determinant `1 − 49/4 < 0` | true | none |
| 4.2 length pseudometric | two vertices joined by paths of length `2/n`; ray with edges `2^(−n)` | infimum `0` between distinct points; `d(v_{m+1}, v_n) = Σ_{k=m+1}^{n−1} 2^(−k) ≥ 2^(−m−1)` | true | none |
| 4.3 finite complexes (headline, not statable) | two isolated vertices; edge of lengths `1` and `L` | `d_g = ∞`; constants `L` and `1/L`; `d_g ≥ c·ℓ²` piece by piece | true | none |
| 5.1 bracket convention and step | Heisenberg fields; `∂_x`, `x^k ∂_y` | `[X₁, X₂] = (1/2 + 1/2)∂_z = ∂_z`, matching `mlieBracket` (`D_V W − D_W V`); `ad_{∂_x}^j(x^k ∂_y) = k!/(k−j)!·x^(k−j) ∂_y`, zero at `x = 0` for `j < k`, `k! ∂_y` for `j = k` | true | none |
| 5.3 `ccEDist_pos` | `dim M = 0`; a manifold with boundary; line with two origins; non-measurable control | `dim 0`: curves are constant, infimum over the empty family is `∞ > 0`; boundary does not enter the chart estimate; two origins: length `2δ`, distance `0`, excluded by `[T2Space M]`; `lintegral` is monotone without measurability, so `|γ̇|_chart ≤ C_K √g(u,u)` a.e. still bounds the displacement | true; Hausdorff and finite rank are used | none |
| 5.3 Checks | Heisenberg; flat-function structure; `(t, t²)` for `(u₁, x²u₂)` | circle of area `|c|`: length `2π√(|c|/π) = 2√(π|c|)`; `x` must travel from `−1` to `0` and back, length `≥ 2`; control `u₂ = 2t/t² = 2/t` | true | none |
| 5.4 `rashevskii_chow` | `dim M = 0` (a point); two disjoint planes; `e^(−1/x²)` structure; non-paracompact `M` | point: constant curve with zero control has length `0`; two planes: `∞`, excluded by `[ConnectedSpace M]`; `2a + δ e^(1/a²) = 2a + √δ` with `1/a² = ½ ln(1/δ)`; the hypothesis and the route use global horizontal fields only, no partition of unity | true; connectedness, Hausdorff and boundaryless all used | none |
| 5.4 Check, Heisenberg is proper | a horizontal curve of length `L` from the origin | `|(x, y)| ≤ L`, `|z′| ≤ L|u|/2`, so `|z| ≤ L²/2` | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, on main | yes: the coupling `inf d(x, x′) + η + d(y′, y)` of a correspondence of distortion `≤ 2η`, carriers in `Type` | the README says the universe restriction and verifies the four inequalities itself for relations |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes, on main | yes: scaling of compact classes; cited for contrast only | none |
| 1.6 | OptimalTransport §15.6 | yes, on main | yes: Gromov–Prokhorov distance, measured convergence on supports | compared, not consumed |
| Scope | GromovHausdorffProkhorov 6.3 | yes, on main | yes: measured Gromov–Hausdorff convergence on the support quotient | compared, not consumed |
| Scope | OptimalTransport 3.9, 14.5, Layer 14 | yes, on main | yes: the measured-metric carrier; heat flows under pointed measured Gromov convergence; curvature-dimension | none |
| Scope | TopologicalDataAnalysis 5.4 | yes, on main | yes: correspondences and the Gromov–Hausdorff distance | none |
| Scope | GeometricTopology §11.1 | yes, on main | yes: the realization and its CW structure | none |
| Scope | DifferentialGeometry Layer 4 | yes, on main | yes: distributions, Frobenius | none |
| 2.2 | HopfRinow Layer 0 | yes, among the completed roadmaps on main | yes: the piecewise `C¹` comparison and the restriction to open submanifolds | used by the Riemannian Check only |
| 5.3 | HopfRinow Layer 0 | yes, among the completed roadmaps on main | yes: the piecewise `C¹` comparison of the Riemannian distance, used with the chart comparison of 2.2 | used by the first Check only, as the needs line of 5.3 says |
| Scope | HopfRinow Layer 4 | yes, among the completed roadmaps on main | yes: the metric length-space API | none |
| Scope | CATZeroSpaces | yes, on main | named as the owner of CAT(κ) theory; nothing consumed | none |

Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`. No UPWARD or CYCLE line. The package makes no supplier addition (`additions.json` is empty) and declares no gap.

Overlap check: read GromovHausdorffProkhorov, ContinuumRandomTrees, HopfRinow; nothing shared (GromovHausdorffProkhorov and ContinuumRandomTrees both list the noncompact pointed case as not treated; QuasiregularMaps, the nearest open roadmap, shares no object).

## Verified sound

- **Elaboration.** `Suggested.lean` elaborates against the pins with nine `declaration uses sorry` warnings and nothing else. No `set_option`, no sorried data: the fifteen definitions and the instance `Rescaled.instMetricSpace` have real bodies.
- **Padding probe, all nine theorems.** On a scratch copy each `sorry` was replaced by `first | rfl | infer_instance | simp | simp [the file's definitions] | exact? | sorry`; all nine still report `sorry`. None restates a definition, mirrors a Check or treats a boundary case.
- **Signatures.** I compared the elaborated type of each of the 25 declarations with its README statement. The four declarations whose section binders are thinned (`SubRiemannianStructure`, `horizontalFields`, `IsAdmissible`, `ccEDist`) lose only the fibrewise `IsTopologicalAddGroup` and `ContinuousConstSMul` instances, which their types do not use; `ccEDist_pos` and `rashevskii_chow` carry `T2Space`, `FiniteDimensional ℝ E`, `FiniteDimensional ℝ F`, and the second also `ConnectedSpace` and `I.Boundaryless`, as README 5.3 and 5.4 state. The generality of README and Lean agree throughout (arbitrary metric spaces in arbitrary universes, filters on the index type, properness only in 1.3 and 2.2).
- **Headlines.** Uniqueness of proper limits and of the tangent cone: stated. Ball criterion and capped distance (triangle inequality, convergence): stated. Cone metric and properness: stated; the sphere sentence: R01. Positivity of `d_CC` and Rashevskii–Chow: stated. Finite piecewise Riemannian complexes: named as not statable, and the reason holds at the pins (a search of the pinned Tau Ceti and Mathlib for a Riemannian metric on the simplices of a realization, or a length of simplexwise paths, finds none).
- **Backticked names of this roadmap.** All 24 that the README attributes to itself are declared in `Suggested.lean`.
- **Library declarations opened at the pins (name and file).** Tau Ceti: `TauCeti.IsCorrespondence`, `TauCeti.distortion`, `TauCeti.ghDist_eq_iInf_distortion`, `TauCeti.ghDist_le_toReal_distortion_div_two` (`Topology/MetricSpace/GromovHausdorff/Correspondence.lean`); `TauCeti.IsMetricCoupling` (four inequalities, no positivity of cross distances), `.pseudoEMetricSpace`, `.comp` (cross distance `⨅ y, f x y + g y z`), `.swap` (`Topology/EMetricSpace/MetricCoupling.lean`); `TauCeti.exists_isometric_ultrafilter_limit` (it asks `[CompactSpace B]` and `[l.NeBot]`) (`Topology/MetricSpace/Isometry/CompactLimit.lean`); `Isometry.surjective_of_compactSpace` (`…/Isometry/Group.lean`); `TauCeti.IsLengthSpace` (a class on `PseudoEMetricSpace`, so it applies to the pseudometric of 4.2), `.exists_eVariationOn_lt`, `TauCeti.IsGeodesicSpace` (`Topology/MetricSpace/Length.lean`); `TauCeti.isGeodesicSpace_of_properSpace`; `TauCeti.intrinsicEDist`; `TauCeti.MetricMeasureSpace` (complete, second countable, Borel carrier; `reference`, `finite_bounded`) and `.support`; `Bundle.ContMDiffRiemannianMetric.cone`; `TauCeti.Manifold.Cone.radiusDomain` (it is in `Geometry/Manifold/Cone.lean`); `TauCeti.Manifold.riemannianEDist_le_mul`, `TauCeti.Manifold.ofReal_mul_eNorm_sub_le_pathELength_comp`; `AbstractSimplicialComplex.Realization`, `.standardGeometricComplex`, `.StandardSimplex`, `.faceInclusion`, `.carrier`, `.isQuotientMap_sigma_faceInclusion`, `.compactSpace_realization_of_finite_faces`; `Geometry.SimplicialComplex.realizationToAmbient`; `TauCeti.IsContMDiffDistribution`, `TauCeti.IsInvolutiveDistribution`; `ODE.exists_contDiffOn_localFlow`. Mathlib: `InnerProductGeometry.angle_le_angle_add_angle`, `homeomorphUnitSphereProd`, `MeasureTheory.Measure.toSphere`, `.volumeIoiPow`, `.measurePreserving_homeomorphUnitSphereProd`, `Manifold.riemannianEDist`, `IsRiemannianManifold`, `VectorField.mlieBracket`, `AbstractSimplicialComplex`, `Geometry.SimplicialComplex.convexHull_inter_convexHull`, `AbsolutelyContinuousOnInterval`, `HasMFDerivWithinAt`, `ContDiffAt.toOpenPartialHomeomorph`, `EMetricSpace.toMetricSpace`, `WithLp.prod_dist_eq_of_L2`, `Dilation`, `Bundle.ContMDiffRiemannianMetric`. All exist under the names the README gives.
- **Duplication.** The pinned libraries have no pointed Gromov–Hausdorff convergence, metric tangent or asymptotic cone, Euclidean cone over a metric space, piecewise Riemannian metric, sub-Riemannian structure or Carnot–Carathéodory distance; neither has any roadmap on main or any open roadmap pull request I could read. What the libraries do have (length spaces, couplings, correspondences, metric measure spaces, the smooth cone metric, realizations, distributions, local flows, the polar decomposition of Lebesgue measure) is cited, not restated.
- **Sampled locators, all found at the place cited.** 1.1: GMS Definition 3.24 and the sentence before it citing BBI Definition 8.1.1; Dong–Song §2.3. 1.3: Sun–Zhang §2.1, Mohsen's introduction. 1.5: Sun–Zhang Definition 2.1 (minimum with `1/2`, a metric on the disjoint union, the class of pointed proper length spaces). 1.6: GMS (3.1a,b), (2.1), Definition 3.24, Remarks 3.25 and 3.27, Proposition 3.28. 2.2: Mohsen's introduction and Theorem A; BPS (1.3) and the regular set after it; DSS (1.3); Székelyhidi Theorem 36. 2.4: Sun–Zhang §2.1, the remark on the base point before Lemma 2.3, and Lemma 2.3 (second statement). 3.1 and 3.4: Ketterer's introduction (truncation at `π`, measure `r^N dr ⊗ m_F`), Definition 5.1 with `K = 0`, Remark 5.2 citing BBI Theorem 3.6.17; BPS §3.2 citing BBI Chapter 3. 3.3: BPS Theorem 1.4 (ii), Lemma 12.16. 3.5: Sun–Zhang Theorem 1.2 and Example 3.12; DSS §1 (cones with no cone points outside the apex). 4.3: BGM Theorem B and, in §3.3, the remark before Proposition 3.5. 5.1–5.4: ABB Definitions 3.1, 3.2, 3.3, 3.4, 3.8, 3.11, 3.14, 3.30, equations (3.4), (3.25), Remarks 3.6, 3.35, Exercises 3.9, 3.38, Lemmas 3.12, 3.32, 3.33, 3.36, Theorem 3.31 with Steps 1–3, §3.1.3 Examples 1 and 4, §3.2.2, Proposition 3.72; Mohsen §8 and (32). The hypotheses the README adds to a source's statement (properness in 1.3, Hausdorffness in 5.3–5.4, the length structure of the limit only in 1.4) are each marked as its own and each has a Check that shows it is needed.
- **Downstream use: tangent cones of a sub-Riemannian manifold along moving base points (Mohsen, Theorem A; README, Downstream consumers and 5.4), 6 clauses:** a bracket-generating structure on a connected manifold → 5.1, 5.2 (`SubRiemannianStructure`, `IsBracketGenerating`); `d_CC` is a metric inducing the topology → 5.3, 5.4 (`ccEDist`, `rashevskii_chow`; the metric structure is obtained through Mathlib `EMetricSpace.toMetricSpace` or quantified over, since the file gives no instance); rescalings `t⁻¹ d_CC` → 2.1 (`Rescaled`); base points `x_n → x` → 2.2 (prose; in Lean `PointedGHConverges` with the base points `⟨x n⟩`); pointed convergence → 1.1; the limit homogeneous space → the consumer's own.
- **Downstream use: regular points and `k`-symmetric tangent cones (BPS, Theorems 1.1 and 1.4), 4 clauses:** every tangent cone at `x` → 2.2 (`IsTangentCone`); is isometric to `ℝ^k × C(Z)` with the `ℓ²` product → 3.3, Mathlib `WithLp 2`, `coneDist` (see N01); `(ℝⁿ, 0)` is the unique tangent cone → 2.2 and `isTangentCone_unique_of_tendsto`; the cross-sections → 3.2. A scratch definition of "regular of dimension `n`" over `IsTangentCone x (0 : EuclideanSpace ℝ (Fin n))` elaborates; it fixes a universe for the competing cones, which changes no statement.
- **Downstream use: the unique asymptotic cone is a flat metric cone of dimension `d` (Sun–Zhang, Theorem 1.2), 3 clauses:** asymptotic cone and its uniqueness → 2.4; metric cone → 3.1; flat of dimension `d` → 3.5.
- **Form.** No pull-request number, date, hand-off note, machine path, LaTeX delimiter, gap or `set_option` in the README, the Lean file or the manifest; every cited work has a manifest entry (16 entries).

Source independence: 34 passages compared with 9 sources (GMS, Dong–Song, Sun–Zhang, Mohsen, BPS, DSS, Ketterer, BGM, ABB), none shared beyond standard names of at most six words; largest share abb-subriemannian, 25 of 69 locators; contents compared with abb-subriemannian: independent (only 5.1–5.4 fall in its Chapter 3, in the order that the lines "5.2 needs 5.1", "5.3 needs 5.2", "5.4 needs 5.1–5.3" force; Layers 1–4 have no counterpart there).

Research link: Layers 1–3 are the vocabulary in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024), Dong–Song (2025) and Deruelle–Schulze–Simon (2025) state their theorems; Layer 5 with Layer 2 is the setting of Mohsen (2024), Theorem A; Layer 4 that of Berdnikov–Guth–Manin (2024), Theorem B. Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- `bbi-metric-geometry` and `bridson-haefliger` are recorded as uncertified and were not read. The three BBI locators were confirmed only as citations inside open sources (GMS before Definition 3.24, BPS §3.2, Ketterer Remark 5.2); the statement of BBI Theorem 3.6.17 was checked only in Ketterer's paraphrase.
- Outside the sample and not checked against the text: Lafont–Ruffoni §2.1.4, Li–Wang Definition 3.7 and Theorem 1.3, Lee–Naber–Neumayer Definition 2.2 (a search of the extractions by number did not find the headings, which are typeset with ligatures; I did not pursue it), Chen–Viaclovsky–Zhang Theorem 1.13 beyond its existence, Székelyhidi (3) and Theorem 4.
- The numbering of the arXiv versions and of the ABB draft of 6 February 2019 was not compared with the published versions; the manifest says so for each.
- Ownership against open pull requests was checked through the search of the open roadmaps and the lists of closest roadmaps; the README of a package under review on another board pull request was not opened.

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4 (arXiv v1): the source says the integral of the test function composed with `f_n` over all of `X_n` converges, with `f_n` unconstrained off the ball; it should integrate over the ball of radius `R_n` about the base point; affects a stated result.

## For the human reviewers

- Scope: the roadmap is a dictionary; it proves no theorem of the ten research papers it serves, and its own headline theorems are textbook facts (BBI Chapters 3 and 8, ABB Chapter 3). README lines 9–11.
- Licence: `abb-subriemannian` was read as the authors' draft of 6 February 2019 from one author's page (class `author-page`); its numbering was not compared with the Cambridge edition of 2020.
- Not tested: `bbi-metric-geometry`, cited for 1.1, 3.1 and 3.2, was not read (publisher refused the request); its three locators are second-hand.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e3a7b53b3a47c4bd58bfc8d68bc1b1cad8f73434", "job": "REV-PKG-LengthSpacesAndPointedLimitsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
