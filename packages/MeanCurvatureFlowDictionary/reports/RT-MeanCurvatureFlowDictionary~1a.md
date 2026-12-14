<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34489#issuecomment-7715109178 -->
Red team round 1 pass a (claude) of 6376642

Verdict: needs_changes

**Source independence:** 14 passages compared with 9 sources (the definitions of Brakke flow, weak set flow, classical flow, unit-regular and cyclic in CCMS2020 §2.2–§2.6; shrinker classes in CMS2023 Definition 1.8; outer and inner flows in Hershkovits–White; the surgery definitions in Haslhofer–Kleiner and Daniels-Holgate; rescalings in Lotay–Schulze–Székelyhidi; noncollapsing in Angenent–Daskalopoulos–Sesum; CHHW §2), no sentence shared, longest shared run about six words in the item lists of 6.4 (see the human reviewers' section); largest share Daniels-Holgate, about 20 of about 140 locators (CCMS2020 has 18); contents compared with Daniels-Holgate (§2 preliminaries, §3 weak surgery flows, §4–§6 barriers and existence) and with CCMS2020 §2: independent, since only Layer 6 draws on the former and the README's order (entropy, solitons, Brakke flows, density classes, set flows) is not that of CCMS2020 §2.

**Research link:** The vocabulary is that of Chodosh–Choi–Mantoulidis–Schulze (2024) on generic initial data, Choi–Haslhofer–Hershkovits–White (2022) on ancient asymptotically cylindrical flows, Haslhofer–Kleiner (2017) and Daniels-Holgate (2022) on surgery, and Lee–Zhu (2026) on arrival times, whose theorems are stated in these terms; rests on the README's consumer list and on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) "Eternal" and "immortal" in 1.3, applied to a family of Radon measures, are not the notions of the source cited for them: the shrinking sphere continued by 0 is eternal and immortal under 1.3

   Section 1.3 (README lines 212–217) defines, for "a mean curvature flow, or a family of Radon
   measures, indexed by an interval I", eternal as I = ℝ and immortal as I unbounded above, cites CHHW
   for it, and adds that no further condition is part of the definition. For a smooth flow this is the
   usual meaning. For a family of measures it is not, because a Brakke flow can always be continued
   by the zero measure (the README does so itself in 3.1, last-but-one Check, and in the third summary
   statement). Under 1.3 the shrinking sphere continued by 0 on I = ℝ is eternal and immortal; so is
   the zero flow; and every ancient Brakke flow becomes eternal after continuation by 0. CHHW, whose
   flows are Brakke flows `{μ_t}` on `(−∞, T_e(𝓜)]`, uses the two words for non-extinction: Corollary
   4.5(i) reads "T_e(𝓜) = ∞, i.e. the flow is eternal" and opposes it to the round shrinking cylinder
   in (ii), and Theorem 6.5 reads "immortal, i.e. T_e(𝓜) = ∞" (CHHW2022 line 199, lines 1503–1506,
   line 2403; also line 661, "eternal (i.e. does not vanish at any finite time)"). A consumer who
   states CHHW's trichotomy or Theorem 6.5 in the vocabulary of 1.3 obtains a statement that holds for
   every flow continued by 0, including the cylinder of alternative (ii). The README names CHHW among
   the consumers of 1.3 (Downstream consumers, line 1249). The first Check of 1.3 ("the shrinking
   sphere on (−∞, T) is ancient and not immortal") only tests the smooth flow, so it does not see this.

   Smallest repair: keep the three time-domain classes for smooth flows as they are. For a family of
   measures, keep "ancient" (I unbounded below; this is CHHW Definition 1.1 and the notation of CHHW
   line 199), define the extinction time T_e = sup{t ∈ I : μ_t ≠ 0}, and let "immortal" mean I
   unbounded above and T_e = +∞, "eternal" mean I = ℝ and T_e = +∞ (μ_t ≠ 0 for all t). Add the
   negative control as a Check: the shrinking sphere continued by 0 is ancient, has T_e = T, and is
   neither eternal nor immortal; the static plane is eternal. In 3.5 (line 615) replace "on ℝ if it is
   eternal" by "on ℝ if I = ℝ", which is what that sentence uses. No Lean declaration is affected.

One finding (P2), three small corrections, one format note. Everything else I recomputed or opened
is recorded under `## Verified sound`, with the values.

## C01 — Haslhofer–Kleiner (mean convex) Definition 1.1 is cited for the exact-radius form of the Andrews condition, but it is the "radius at least α/H" form

In 6.2 (lines 1012–1016) the two Haslhofer–Kleiner definitions are cited together for the balls of
radius exactly α/H(p), and the sentence that follows attributes "radius at least α/H" to
Angenent–Daskalopoulos–Sesum and Daniels-Holgate only. Haslhofer–Kleiner (surgery) Definition 1.1
does use the exact radius (HaslhoferKleinerSurgery lines 118–123), but Haslhofer–Kleiner (mean
convex) Definition 1.1 asks for closed balls "of radius at least α/H(p)" and has no open set U
(HaslhoferKleinerMeanConvex lines 225–228). Nothing stated becomes false, since the README's next
clause shows the two forms agree; move the (mean convex) citation to the "at least" group.

## C02 — "The neck singularities of CHHW Definition 1.16" are not defined by a tangent flow, so 3.6 should say that they correspond to its neck points, not that they are them

Section 3.6 (lines 640–641) says a cylindrical point of type n − 1 "is a neck …, the neck
singularities of Lee–Zhu Definition 2.5 and CHHW Definition 1.16". Lee–Zhu Definition 2.5 is the
tangent-flow definition (LeeZhu2024 lines 235–237). CHHW Definition 1.16 is stated for the level
set flow of a closed embedded hypersurface: the rescaled domains `D_λ(K − X)` (inward) or
`D_λ(K′ − X)` (outward) converge smoothly with multiplicity one to the shrinking solid cylinder
(CHHW2022 lines 486–489). It carries an inside/outside and no Brakke flow. The README's own next
sentence (lines 643–645) says a statement about a level set flow must name the Brakke flow it uses;
say here that CHHW's notion is the level-set counterpart, with the inward and outward cases, and
that its comparison with 3.6 goes through such a Brakke flow.

## C03 — The fattening time is defined in 5.5 for compact smoothly embedded hypersurfaces, and its first Check applies it to a point

Section 5.5 (lines 926–928) defines the fattening time for a compact smoothly embedded
hypersurface M (Hershkovits–White (non-fattening) Definition 1), and the first Check (lines
938–939) says of "the round sphere and a point" that "their fattening time is +∞". A point is not
in the domain of the definition. Either state the fattening time for every closed Γ₀ (the infimum
makes sense verbatim) or restrict the last sentence of the Check to the sphere.

## N01 — 2.3 spends two sentences on Lee–Zhu's footnote 3 without saying what it gives

Lines 384–386 say the footnote "gives their reason for counting the Euclidean factors" and do not
state the reason; a reader gains nothing. Either state it in a clause or drop the sentence.

## The adversarial pass: statements, instances, values

`Suggested.lean` has 15 declarations (6 definitions, 9 theorems), all read in full. I ran no Lean
(this pass is read-only); the signatures were compared by reading, against the pinned definitions
quoted below.

| statement | context | instances tried, values on each side | result |
|---|---|---|---|
| `gaussianArea` (def) | explicit `{N} k μ x₀ t₀`, no section variables | k-plane through x₀: `(4πt₀)^(−k/2)·(4πt₀)^(k/2) = 1`; ambient normalisation would give `(4πt₀)^((k−N)/2)`; k = 0, m points: sum of m factors ≤ m | sound; `TauCeti.heatKernel` at the pin normalises by `finrank ℝ E`, as the README says |
| `entropy` (def) | explicit binders | zero measure 0; plane of multiplicity k: k; two points ±1, n = 0: `<2`, limit 2 as t₀ → ∞ | sound |
| `entropy_le_div_of_measure_ball_le` | `{N n} μ Λ h` | radial form: `∫₀^∞ ρⁿ(ρ/2t)e^(−ρ²/4t)dρ = (4t)^(n/2)Γ(n/2+1)`, so `F ≤ ΛΓ(n/2+1)/π^(n/2) = Λ/ω_n`; Λ = ∞ trivial; Λ = 0 forces μ = 0, 0 ≤ 0; n = 0: μ(univ) ≤ Λ and ω₀ = 1; N = 0, n ≥ 1: hypothesis forces μ = 0 | true as typed |
| `measure_ball_le_mul_entropy` | `{N n} μ y {R} hR` | on `B_R(y)` the kernel at (y, R²) is ≥ `(4πR²)^(−n/2)e^(−1/4)`; entropy = ∞: right side ∞; entropy = 0 forces μ = 0; n and N independent, still true | true as typed |
| `entropy_lt_top_iff` | `{N n} μ` | both directions from the two bounds; Λ finite gives `Λ/ω_n < ∞` since ω_n > 0; Lebesgue on ℝ^N read in n < N: `F = (4πt)^((N−n)/2)` unbounded, ratios `ω_N R^(N−n)` unbounded | true as typed |
| `entropy_affineSubspace` | `{N n} P hP hn` | `F = exp(−d²/4t₀)`, sup = 1; n = 0: Dirac mass, sup of `exp(−d²/4t₀)` = 1; P = ⊤, n = N: Lebesgue, 1; empty P excluded by `hP` (entropy would be 0) | true as typed; `hP` needed |
| `IsSelfShrinker` (def) | section variables E H M I, `IsManifold I 2 M`, `RiemannianBundle`; all occur in the type | sphere radius r about c: `−n/r + (r + ⟨c,ν⟩)/2`, zero iff c = 0, r² = 2n; hyperplane: x^⊥ constant normal, zero iff through 0 | intended object when the metric is the induced one, as the docstring says |
| `generalizedCylinder` (def) | explicit | j = n: the sphere `|x| = r` of ℝⁿ⁺¹; indices 0..j are j + 1 coordinates | sound |
| `isSelfShrinker_iff_of_range_subset_generalizedCylinder` | all binders in the signature; `[Nonempty M]`, `hE`, `hf`, `hg`, `hrange` | `H⃗ + x^⊥/2 = (1/2 − j/r²)y`, y ≠ 0 since r > 0; M empty would make the left side true for every r, so `Nonempty` is needed; j = n, r² = 2n: the sphere | true as typed |
| `entropy_generalizedCylinder` | `{n j} hj hjn {r} hr` | Gaussian area factorises, Euclidean factor `(4πt)^(−(n−j)/2)(4πt)^((n−j)/2) = 1`; j = n: both sides the same measure | true as typed |
| `IsMeanConvex`, `IsUniformlyTwoConvex` (defs) | section variables n, M and four instances, all in the types | filter `n ≤ i + 2` selects i = n − 2, n − 1 for n ≥ 2 (one index for n = 1, none for n = 0); pinned `boundaryPrincipalCurvatures` is antitone (`boundaryPrincipalCurvatures_antitone`), so these are λ₂, λ₁ | sound for n ≥ 2, the README's range |
| `IsAndrewsIn` (def) | `{M}` made implicit by `variable {M} in`; α, U, j explicit | α = 0: both balls `{p}`, both inclusions hold; α < 0: empty balls | agrees with the README's remark on α ≤ 0 |
| `…_of_range_eq_closedBall` | all binders explicit, `hn : 2 ≤ n` | κ_i = 1, H = n (pinned `boundaryPrincipalCurvatures_closedBall`, `boundaryMeanCurvature_closedBall`; sign: Weingarten of the outward normal, S = id); inner ball centre (1 − ρ)p, radius ρ = α/n, inside iff ρ ≤ 1; outer ball at distance ≥ 1 from 0; β·n ≤ 2. n = 1: the β half would read β ≤ 1 ≠ 2/n, so `hn` is needed | true as typed |
| `…_of_range_eq_solidCylinder` | same | κ = (1, …, 1, 0), H = n − 1, λ₁ + λ₂ = 1 (n = 2: 1 + 0); ρ = α/(n − 1) ≤ 1; β(n − 1) ≤ 1. n = 1: the strip, H = 0, not mean convex | true as typed |
| 1.1 Checks | | sphere: `∂_tF = −(n/r)p = H⃗`; extinction n = 2, R = 1: 1/4 (averaged: 1/2); grim reaper: normal (−sin x, cos x), speed cos x, curvature sec²x/sec³x = cos x | sound |
| 1.2 | | `D_((a,T),λ)` as P with R = 1, a = −λx₀, b = −λ²t₀; rescaled sphere `e^(τ/2)√(2n e^(−τ)) = √(2n)`; forward rescaled velocity `H⃗ − x^⊥/2`; D₂ on the unit circle: mass 2·2π = 4π | sound |
| 1.3 | | shrinking sphere continued by 0 on ℝ: eternal and immortal under the definition | R01 |
| 1.4, 1.5 Checks | | `F_(0,1)(S¹(√2)) = √(2π/e) ≈ 1.5203`; `F_(0,1)(S²(2)) = 4/e ≈ 1.4715`; circle: `√π u e^(−u²/4)`, max at u = √2 | sound |
| 2.1–2.5 Checks | | torus S¹(√2) × S¹(√2): H⃗ = −x/2, x normal; expander on a sphere: `−n/r = r/2` impossible; translator `cΣ`: velocity v/c; grim reaper curvature cos x = ⟨e₂, ν⟩ | sound |
| 3.1 Checks | | static circle: `0 ≤ −2π(t₂ − t₁)` fails; vanishing plane: reduces to `0 ≤ ∫_P f(·,0)`; sphere: `∫|H|²dμ_t = n²|Sⁿ|r^(n−2)`, integrable for n ≥ 1; disc: σ_V = H¹⌞∂D, barrier sphere `√(R² − 4t)` reaches ∂D at `(R² − 1)/4` | sound |
| 3.2–3.6 Checks | | two planes: `−∫_Q f(·,0) ≤ 0`; `D_(P(X₀),μ) ∘ P = R ∘ D_(X₀,λμ)` verified on (x, t); extinction point: fixed Σ contradiction both ways | sound |
| 4.1–4.4 | | off-support bound: `Λπ^(−n/2)∫_(ε²/4r²)^∞ u^(n/2)e^(−u)du → 0`; shrinking circle Θ = √(2π/e) at every r; `v_n = 2√π(n/2e)^(n/2)/Γ((n+1)/2)`, Wendel and Stirling give `Γ((n+1)/2) ≤ √(2π)(n/2e)^(n/2)e^(1/(6n))`, so `v_n ≥ √2 e^(−1/(6n)) ≥ √2 e^(−1/6) ≈ 1.197`; triple junction: three unit vectors at 2π/3 sum to 0 | sound |
| 5.1–5.5 Checks | | static sphere: barrier radius 1.1, meets at `0.21/(2n)`; point: sphere through (q, t) with initial radius `√(s² + 2nt) ≠ |p − c|`; hyperplane: `s² + 2nt < (s + d)²` for s large; ball: `𝓕(t) ⊆ B̄_r(t)`, `𝓕′(t) ∩ B_r(t) = ∅`; cone: `F_t(C) = √t F₁(C)`; F″ = F for F regular closed | sound (C03 on wording) |
| 6.1–6.5 Checks | | `B̄ⁿ⁻¹ × ℝ²`: λ₁ = λ₂ = 0, H = n − 2; `1/(N − 2) ≤ 2/(N − 1)` iff N ≥ 3; model cylinder radius `√(1 − 2(N − 2)τ)`, s = (N − 2)/H_neck; capped cylinder C^(1,1); two-cap disconnection for δ′ < 1; sphere dropped at H_trig satisfies items 2–4 of the weak flow | sound |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| conventions, 1.1, 6.1 | RiemannianGeometry R5a, R5a.2 | yes | yes | R5a.2: H = (tr B)/m; Check "unit two-sphere tr B = −2ν" is there |
| 1.1 Check, 2.5 Check, scope | RiemannianGeometry R4.9.6, R4.9.6b | yes | yes | planar shrinkers, convex translators and the grim reaper occur in R4.9.6b; the ratio Θ_χ too |
| 1.2, 1.5 | Varifolds §3.1, §3.2 | yes | yes | §3.2: `‖V_{x,λ}‖(A) = λ^{−k}‖V‖(x + λA)`, the form used with r = 1/λ |
| 1.4, 1.5 | Varifolds §2.3 | yes | yes | `‖[Σ]‖ = Hᵏ⌞Σ` |
| 1.5, scope | Varifolds Layer 6 | yes | named as subject only | "From here on 1 ≤ k ≤ N" opens the layer; no section of it is used |
| 3.1 | Varifolds §1.3, §2.1, §2.2, §4.3, §4.4 | yes | yes | §2.2 gives that a rectifiable varifold is determined by its weight; the Riesz decomposition with σ_V is in the conventions and §4.4 |
| 3.4 | Varifolds §1.4 | yes | yes | convergence against compactly supported continuous functions |
| 4.4 | Varifolds §2.2 | yes | yes | v(Γ, θ) |
| 4.4 | GeometricMeasureTheory conventions 7, 8 and §5.3 | yes | yes | perimeter in an open set, reduced boundary, De Giorgi's theorem |
| conventions, 6.1, 6.2 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1, §3.6 | yes | yes | §1.5 averages (H = tr S/n), inward normal, as the README says |
| 1.1 Check | CalibratedGeometry §5.3 | yes | yes | special Lagrangians are minimal |

Dependency check output: `depcheck: 25 roadmaps, 103 edges, 0 problem(s)` (no UPWARD, CYCLE or
moved line). Varifolds, RiemannianGeometry, GeometricMeasureTheory, CalibratedGeometry and
RiemannianManifoldsWithConvexBoundary are all on main. `additions.json` is empty and the pull
request changes nothing outside the package folder; the README contains no gap and no "must
provide" line.

## Verified sound

- **Declarations read:** 15 of 15, each against its README statement; generality agrees in every
  case (table above). Headline theorems: the four summary statements; 1, 2 and 4 are stated
  (four, two and two theorems), and 3 is named in the module docstring as not statable. I
  confirmed the reason at the pin: the Tau Ceti varifold files have `Euclidean.weight`,
  `Euclidean.HasLocallyBoundedFirstVariation`, `Euclidean.generalizedBoundaryMeasure`,
  `Euclidean.generalizedMeanCurvature` and no integral or rectifiable varifold predicate. No
  padding found by the one-tactic probe: the pin has the ball's principal curvatures
  (`TauCeti.boundaryPrincipalCurvatures_closedBall`) and their invariance under isometries
  (`TauCeti.boundaryPrincipalCurvatures_map`), but the ball theorem is stated for an arbitrary
  (M, j) and adds the Andrews half, so it is not one library lemma. No sorry'd data, no
  `set_option`, `theorem` throughout, every declaration has a docstring.
- **Targets read:** all 30 sections, the conventions, scope, supplier contracts and references.
- **Checks tested:** all 99 Check bullets read and every one with a computable value recomputed
  (table above); none false. R01 is a Check that is missing, C03 a Check outside its definition's
  domain.
- **Pinned declarations opened:** `TauCeti.immersionMeanCurvatureVector` (averaged, `(finrank)⁻¹ •
  metricTrace`, metric on the source an instance), `TauCeti.orthogonalNormalSpace`,
  `TauCeti.immersionPrincipalCurvatures` (decreasing), `TauCeti.boundaryPrincipalCurvatures`
  (decreasing), `TauCeti.boundaryMeanCurvature` (`trace / n`), `TauCeti.inwardUnitNormal`,
  `TauCeti.IsLocalRiemannianIsometry` (smooth, invertible differential, inner products preserved),
  `TauCeti.heatKernel`, `TauCeti.VarifoldTendsto`, `TauCeti.perimeter`, `TauCeti.reducedBoundary`,
  `TauCeti.Manifold.curveVelocity`, `TauCeti.Manifold.curveCurvatureVector`,
  `TauCeti.Manifold.parabolicRescale`, `TauCeti.imInnerSymplecticForm`,
  `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap`, `TauCeti.IsRegularValue`,
  `TauCeti.scalarRegularSublevelMetric`, `TauCeti.inducedRiemannianMetric`, the five `Euclidean.*`
  names; Mathlib `MeasureTheory.lintegral_eq_lintegral_meas_lt`,
  `GaussianFourier.integral_rexp_neg_mul_sq_norm`, `MeasureTheory.Measure.support`,
  `Manifold.IsSmoothEmbedding`, `CovariantDerivative.leviCivitaConnection`. All exist where cited
  and say what the README says of them.
- **Locators verified in the texts (86):** CCMS2020 §2.1–§2.9, (2.1)–(2.6), Theorem G.2 (its
  statement, whose hypothesis (2) asks an absolutely continuous first variation); CMS2023
  Definitions 1.6, 1.8, 1.10, 1.11, Remarks 1.7, 1.9, the convention before Corollary 1.23;
  CCMS2021 §1.3 (pages 4 and 5), Definition 1.6; Lee–Zhu Definitions 2.3, 2.5 and the range of k
  before 2.3; Chodosh–Daniels-Holgate–Schulze §2.1–§2.3; Lotay–Schulze–Székelyhidi §2.2,
  Definitions 2.5, 2.6, 2.8, Remark 2.9, (2.1); Angenent–Daskalopoulos–Sesum (1.1), Definitions
  1.1–1.3; CHHW Definitions 1.1, 1.3, 1.4, 1.16, (7) with footnote 3, §2 page 22 with (33)–(36),
  footnote 13;
  Haslhofer–Kleiner (surgery) Definitions 1.1, 1.3, 1.15, 1.17, 2.2–2.4, Conventions 1.2, 2.1,
  Remarks 1.4, 1.18; Haslhofer–Kleiner (mean convex) Definition 1.1; Daniels-Holgate Definitions
  2.14–2.16, 3.1, 3.3, 3.6, 3.10, 3.11, 3.17, Remark 3.2, Examples 3.20, 3.21, §6 page 33;
  Hershkovits–White (non-fattening) Definitions 1, 2, display (2) and the sentence after it;
  Hershkovits–White (avoidance) Theorem 19 with its proof, Definition 20, Proposition 21;
  Colding–Minicozzi (0.1)–(0.6); Lahiri (B4) and Main Result; White (flat chains) §4.1, §4.2
  (30)–(31), §4.5; Andrews Definition 1; Ilmanen's lectures, printed pages 17 and 18.
- **Ownership:** searched every roadmap on main and at the open heads for Brakke flows, level set
  and weak set flows, self-shrinkers, the entropy, Gaussian density, mean-convex, two-convex and
  noncollapsed domains, bounded area ratios, and the Lean names. No other owner on main. One
  overlap with an open revision is reported to the human reviewers below.
- **Policy:** no pull-request numbers, process narrative, machine paths or `line N` locators in the
  README or the Lean file.

Source independence: 14 passages compared with 9 sources (the definitions of Brakke flow, weak set flow, classical flow, unit-regular and cyclic in CCMS2020 §2.2–§2.6; shrinker classes in CMS2023 Definition 1.8; outer and inner flows in Hershkovits–White; the surgery definitions in Haslhofer–Kleiner and Daniels-Holgate; rescalings in Lotay–Schulze–Székelyhidi; noncollapsing in Angenent–Daskalopoulos–Sesum; CHHW §2), no sentence shared, longest shared run about six words in the item lists of 6.4 (see the human reviewers' section); largest share Daniels-Holgate, about 20 of about 140 locators (CCMS2020 has 18); contents compared with Daniels-Holgate (§2 preliminaries, §3 weak surgery flows, §4–§6 barriers and existence) and with CCMS2020 §2: independent, since only Layer 6 draws on the former and the README's order (entropy, solitons, Brakke flows, density classes, set flows) is not that of CCMS2020 §2.

Research link: The vocabulary is that of Chodosh–Choi–Mantoulidis–Schulze (2024) on generic initial data, Choi–Haslhofer–Hershkovits–White (2022) on ancient asymptotically cylindrical flows, Haslhofer–Kleiner (2017) and Daniels-Holgate (2022) on surgery, and Lee–Zhu (2026) on arrival times, whose theorems are stated in these terms; rests on the README's consumer list and on the sources read.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass, so the `#check` comparison was
  not repeated; the statements were compared with the README and the pinned definitions by reading.
- Ilmanen's memoir (1994), cited for attribution and for §6 through CHHW: no text, cited by locator
  only.
- White's comparison lemma and the other results the README lists as "theorems not stated here":
  not checked, since nothing stated depends on them.
- That the pinned `immersionSecondFundamentalFormAt` takes its classical value at boundary and
  corner points of the source (the cylinder theorem allows a model with corners): read from the
  module docstring of the pinned file, not from the proofs.

## Source issues

- **Misprint** in CCMS2021 at §1.3, printed page 5, the display defining the generic shrinkers: the source says the index runs over j = 1, …, k; it should be j = 1, …, n, as the sequel CMS2023 writes in Definition 1.8(3); affects nothing.
- **Error** in DanielsHolgate2022 at Example 3.21: the source says the sphere vanishing once its mean curvature reaches H_th is a weak surgery flow; it should vanish at H_trig, since Definition 3.17(ii) and (iv) require H_trig and |H| > H_th; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.17(v): the source says item (iv) of Definition 3.11 holds with the smaller neck parameter; it should refer to property (4) of Definition 2.19, the closeness to standard caps; affects a stated result.
- **Gap** in LeeZhu2024 at the sentence before Definition 2.3: the source says generalized cylinders are indexed by k = 0, …, n; for k = n the sphere factor has radius 0, so the range should stop at n − 1 or the plane be named; affects nothing.
- **Gap** in HaslhoferKleinerSurgery at Definition 1.17(2): the source says necks "of curvature H_neck" without defining the phrase; it should say that the neck radius is (N − 2)/H_neck up to the neck tolerance; affects a stated result.

## For the human reviewers

- Scope: a roadmap of definitions with computed examples; it proves no theorem of the field. Of the 19 sources, 16 are refereed articles read in their arXiv versions; Lahiri and Ilmanen's lectures are arXiv only, and Ilmanen's memoir was not read.
- Licence: the numbered item lists of 6.3–6.5 restate Haslhofer–Kleiner Definitions 1.3, 1.17, 2.4 and Daniels-Holgate Definitions 3.11, 3.17 item by item in the roadmap's words (README lines 1068–1074, 1110–1128, 1174–1192); longest shared run about six words.
- Overlap: the open revision of Varifolds adds a section 6.3b "Gaussian area" with the definition of README 1.5 (k ≥ 1 there, k ≥ 0 here). Whichever merges second should cite the other; main has neither today.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "637664283bb13cb900a0fcce4cdb30e2ef1c616f", "job": "RT-MeanCurvatureFlowDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
