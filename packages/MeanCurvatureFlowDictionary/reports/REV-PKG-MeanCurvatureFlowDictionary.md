<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34489#issuecomment-7713321617 -->
Review (claude) of 0df5a34

Verdict: needs_changes

**Source independence:** 31 passages compared with 16 sources, none copied; the longest shared run is 8 words, in the one-sentence definition of a standard cap; the numbered conditions of 6.3–6.5 follow the items of the definitions they restate (to the human reviewers); largest share DanielsHolgate2022, 17 of 121 source mentions in the layers; contents compared with DanielsHolgate2022 (§2–§3) and CCMS2020 (§2.1–§2.9): independent, the layers run smooth flows, shrinkers, Brakke flows, density classes, set flows, surgery, and neither source has that order.

**Research link:** the vocabulary of generic mean curvature flow (Chodosh–Choi–Mantoulidis–Schulze 2024; Chodosh–Mantoulidis–Schulze 2025), flows from cones (Chodosh–Daniels-Holgate–Schulze 2024), ancient flows (Angenent–Daskalopoulos–Sesum 2020; Choi–Haslhofer–Hershkovits–White 2022) and surgery (Haslhofer–Kleiner 2017; Daniels-Holgate 2022); rests on the README's consumers list and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The definition of an integral Brakke flow in 3.1 admits static minimal surfaces with boundary, because it does not ask that the first variation have no singular part

   A consumer who states "the support of a Brakke flow is a weak set flow", a compactness theorem, or anything about singular points with this definition states it for a larger class than the literature's, and the first of these is then false. Property 1 of 3.1 (README lines 477–482) asks that `V_t` have locally bounded first variation in the sense of Varifolds §4.3, with `H_t` the generalized mean curvature of Varifolds §4.4. That section is the Riesz decomposition `δV = −∫⟨H_V, X⟩ d‖V‖ + ∫⟨η_V, X⟩ dσ_V`, with a boundary measure `σ_V` singular to `‖V‖`; nothing in 3.1 asks `σ_{V_t} = 0`. The paragraph after the three properties (lines 491–495) then lists "the form in which δV_t has no singular part" as another form, "recorded and not used".

   The instance: the static closed unit disc `D ⊂ ℝ² × {0} ⊂ ℝ³`, `μ_t = H²⌞D` for all t (n = 2, U = ℝ³). Property 1: `v(D, 1)` is integral, `δV(X) = ∫_{∂D} ⟨X, η⟩ dH¹` so `‖δV‖(K) ≤ H¹(∂D ∩ K)`, `H_V = 0`, `σ_V = H¹⌞∂D`. Property 2: `∫∫_K (1 + 0) dμ_t dt < ∞`. Property 3: the right side is `∫∫ ∂_t f dμ dt = ∫ f(·, t₂) dμ − ∫ f(·, t₁) dμ`, so the inequality holds with equality. So the static disc is an integral Brakke flow in the sense of 3.1. Its support `D × ℝ` is not a weak set flow in the sense of 5.2: the centred sphere of radius `√(R² − 4t)`, R > 1, has heat boundary the sphere of radius R at time 0, which misses D, and meets D at `t = (R² − 1)/4`, when its radius is 1. The same computation with a half-line in ℝ² or a half-plane gives the same result.

   The sources mean the smaller class. White (flat chains), proof of Lemma 4.3 (White2009 lines 495–496), recalls that for almost all t the varifold of a Brakke flow has bounded first variation whose singular part is 0. CCMS2020, Theorem G.2 with its reference back to §2.4 (CCMS2020 lines 3511–3516 and 3643–3645), verifies the Brakke property by showing that `V(t)` has absolutely continuous first variation. CHHW §2 (CHHW2022 lines 712–716) reads the right side as −∞ where it makes no sense, which gives −∞ for the disc. CCMS2020 §2.4 item (1), which 3.1 follows, does not write the condition out.

   The smallest change: in property 1 add that the first variation has no singular part, `δV_t(X) = −∫ ⟨H_t, X⟩ dμ_t` for every compactly supported C¹ field X on U (that is, `σ_{V_t} = 0` in Varifolds §4.4); in the paragraph after the properties, drop "the form in which δV_t has no singular part" from the forms "recorded and not used", since it is now part of the definition; and add the disc (or the static half-line in ℝ²) as a negative-control Check: it satisfies properties 2 and 3 with H = 0 and fails property 1 because `σ_V = H¹⌞∂D ≠ 0`. Tested on the instance: the disc is excluded, and the Checks of 3.1 are unchanged (the plane, the vanishing plane, the multiplicity-two plane, the shrinking sphere and the triple junction of 4.4 all have `σ = 0`). The second API bullet of 3.1 needs no change: M has no boundary and the properness makes each slice closed in U, so `σ = 0`.

**Summary.** The package is careful and almost everything in it checks: every sampled locator was read in its source and supports the statement, every cited library declaration and supplier section exists where it is cited, `Suggested.lean` elaborates with `sorry` as its only warning, and all the Checks I recomputed are right. One finding needs a change: the definition of an integral Brakke flow in 3.1 allows the first variation to have a singular part, so it admits a static flat disc with boundary, which the cited sources exclude and for which the theorems the roadmap names fail. There are also four small corrections and one format note, none blocking.

## C01 — Section 2.2 carries no locator, and the manifest sends it to a section that does not mention the round shrinker

2.2 (README lines 359–373) defines the shrinking sphere with no source. The manifest's CCMS2020 entry lists "Target 2.2 (the round shrinker, §2.7)", but CCMS2020 §2.7 (lines 529–541) states the shrinker equation and its three equivalent forms and does not mention the sphere. A locator that does: Colding–Minicozzi §0, printed pages 2–3, where the spheres of radius `√(−2nt)` about the origin are given as the simplest flow and as the model self-shrinker before (0.3) (ColdingMinicozzi2012 lines 67–69 and 91–95). Add it to 2.2 and move the `cited_for` entry.

## C02 — The bullet of 4.2 on vanishing density off the support assigns a value where the density is not defined

The second API bullet of 4.2 (lines 703–707) says `Θ(𝓜, X) = 0` at every `X = (x, t)` off the support with `t ∈ I`. The definition in the same section gives `Θ(𝓜, X)` only when `t − r² ∈ I` for all small r, which fails at `t = min I`: for the static plane P on `I = [0, ∞)` and `X = (x, 0)`, `x ∉ P`, the point is off the support, `t ∈ I`, and no density ratio exists. Write "with `t ∈ I`, `t > inf I`"; the proof given then goes through as it stands.

## C03 — The last Check of 3.5 needs the shrinker to be complete and properly embedded

The Check (lines 617–618) says the shrinking flow of "a self-shrinker", continued by 0, is its own tangent flow at (0, 0). 2.1 defines a self-shrinker as any immersed submanifold with `H⃗ + x^⊥/2 = 0`, which includes the open half-plane `{x₁ > 0, x_{n+1} = 0}` (H⃗ = 0, x^⊥ = 0). Its shrinking flow is the static half-plane, which is not a Brakke flow once R01 is repaired, so it has no tangent flow in the sense of 3.5. Say "of a shrinker Σ ∈ 𝒮_n (2.1)".

## C04 — `entropy_sphere_lower_bounds` restates a Check

The last Check of 1.4 evaluates `F_(0,1)` of `Sⁿ(√(2n))` and concludes `λ(S¹) ≥ √(2π/e)` and `λ(S²) ≥ 4/e`; the third API bullet of 2.3 says that the Lean statement is that Check, and its proof is the evaluation of one Gaussian area. As a target it computes two values. Delete it from `Suggested.lean`; the README keeps the bullet and the Check. `entropy_affineSubspace` is also a Check of 1.4, but it is the statement that separates the normalisation by n from the normalisation by N, and I would keep it.

## N01 — "rotated so that its axis passes through 0" in 6.3

In the definition of a strong δ-neck (line 1040) a rotation about 0 keeps the axis through 0, so the clause does not say what is allowed. "up to a rotation about 0" is what is meant.

## Questions for the author

- The consumers' list says that ancient two-convex and asymptotically cylindrical flows use 1.3, 3.5, 6.1 and 6.2. The conclusions of those classification theorems name the bowl soliton and the ancient ovals, which the Scope places outside this roadmap "as named classes". Is the intention that the consuming roadmap defines them? ADS Definition 1.2 is a one-line definition of an ancient oval in this vocabulary.
- 1.5 and §6.3b of Varifolds at the head of open pull request #6212 state the same object for k ≥ 1 (below, Overlap check). When one of the two reaches main, does the other keep only what is its own (here the case k = 0)?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 flow equation, unaveraged `H⃗` | sphere `√(R²−2nt)Sⁿ`; n = 2, R = 1; grim reaper | `∂_tF = −(n/r)p = H⃗`; extinction 1/4 (averaged: 1/2); normal speed `cos x` = curvature `sec²x/sec³x` | holds | none |
| Conventions, domains: `∂_tρ = |∇ρ| div(∇ρ/|∇ρ|)` | `ρ = R² − 2nt − |x|²` | left −2n; right `2|x|·(−n/|x|) = −2n` | holds | none |
| 1.2 rescaled flows | velocity of `e^(τ/2)M_(−e^(−τ))`, `e^(−τ/2)M_(e^τ)` | `x/2 + e^(−τ/2)H_M = x/2 + H`; `−x/2 + H`; domain `τ > −log T` | holds | none |
| 1.3 ancient, eternal, immortal | static plane; sphere on (−∞, T), on (−1, T); `√tΣ` | I = ℝ; unbounded below only; bounded below; (0, ∞) unbounded above only | holds | none |
| 1.5 Gaussian area: radial form and area-ratio bound | `∫₀^∞ ρᵏ(ρ/2t₀)e^(−ρ²/4t₀)dρ` with `u = ρ²/4t₀`; k-plane; circle; k = 0, m points | `(4t₀)^(k/2)Γ(k/2+1)`, so `F ≤ Λπ^(−k/2)Γ(k/2+1) = Λ/ω_k`; plane `e^(−d²/4t₀)`; circle `√π u e^(−u²/4)`, max at u = √2 equal to `√(2π/e)`; ≤ m | holds | none |
| 1.4 entropy values | `F_(0,1)(Sⁿ(√(2n)))`, n = 1, 2; two points, n = 0; Lebesgue, n < N | `√(2π)e^(−1/2) ≈ 1.520`; `4/e ≈ 1.472`; sup 2, not attained; `(4πt₀)^((N−n)/2) → ∞` | holds | none |
| 2.1 shrinker equation | sphere radius r, centre c; torus `S¹(√2)²` | `−n/r + (r + ⟨c,ν⟩)/2 = 0` for all ν iff c = 0, r² = 2n; `H⃗ = −x/2`, `x^⊥ = x` | holds | none |
| 2.2 shrinking sphere | `r = √(2n(T−t))`; n = 2, T − t = 2 | `r′ = −n/r`; r = √8 | holds | C01 (locator) |
| 2.3 `isSelfShrinker_iff_…`, `entropy_generalizedCylinder` | j = n; j = 1, n = 2; j = 0 (excluded) | `(−j/r² + 1/2)y = 0`, y ≠ 0, iff r² = 2j; Lean index set `{i ≤ j}` has j + 1 elements for j ≤ n; product factor contributes 1 | holds | none |
| 2.5 translators | grim reaper `y = −log cos x`; plane ∌ v; scaling | curvature `cos x = ⟨e₂, ν⟩`; `v^⊥ ≠ 0 = H⃗`; `H⃗_(cΣ) = c⁻¹H⃗` | holds | none |
| 3.1 integral Brakke flow | static circle; vanishing plane; shrinking sphere; **static disc with boundary** | `0 ≤ −2π(t₂−t₁)` false; `0 ≤ ∫_P f(·,0)`; `∫|H|² = n²|Sⁿ|r^(n−2)`, integrable; disc: H = 0, `σ = H¹⌞∂D`, inequality with equality | disc admitted | R01 |
| 3.4 convergence | planes `{x_N = 1/i}`; plane vanishing at 1/i | limits at every t; White's a.e. variant admits two limits differing at t = 0 | holds | none |
| 3.5 dilation identity | `D_(P(X₀),μ) ∘ P` | `(μλR(x−x₀), μ²λ²(t−t₀)) = R ∘ D_(X₀,λμ)` | holds | C03 (a Check) |
| 3.6 cylindrical points | sphere; multiplicity-two sphere; shrinking neck | type n; tangent flows of multiplicity 2, not cylindrical; type n − 1 | holds | none |
| 4.1 `entropy_le_div…`, `measure_ball_le…`, `entropy_lt_top_iff`, `entropy_affineSubspace` | Λ = 0, ⊤; n = 0; N < n; N = 0; plane | Λ = 0 gives μ = 0, λ = 0; ⊤ trivial; n = 0: `λ = μ(univ) ≤ Λ`, ω₀ = 1; N < n forces μ = 0; on `B_R(y)` the kernel is `≥ e^(−1/4)`, so `μ(B_R) ≤ (4π)^(n/2)e^(1/4)Rⁿλ`; plane: sup of `e^(−d²/4t₀)` is 1 | holds | none |
| 4.2 density | plane of multiplicity k; shrinking circle at (0,0); bound off the support | `k e^(−d²/4r²)`; `(4πr²)^(−1/2)·2π√2r·e^(−1/2) = √(2π/e)`; `Λπ^(−n/2)∫_(ε²/4r²)^∞ u^(n/2)e^(−u)du → 0` | holds | C02 (t = min I) |
| 4.3 unit-regular | shrinking sphere, `v_n`; vanishing plane; multiplicity two | `v_n = 2√π(n/2e)^(n/2)/Γ((n+1)/2) ≥ √2e^(−1/(6n)) ≥ 1.197`, v₁ = 1.520; density 1 at (x, 0), not regular; density 2 | holds | none |
| 4.4 cyclic | closed hypersurface; multiplicity-two plane; triple junction | E = enclosed region; odd set ∅ = ∂*∅; three sign changes around a point impossible | holds | none |
| 5.2 weak set flows | `Γ(0) × {0}`; truncation at a; static unit sphere | flows missing Γ miss it; restriction to times ≤ a shrinks the heat boundary; sphere `√(1.21 − 2nt)` hits at `0.21/(2n)` | holds | none |
| 5.3–5.5 level set flow | point; sphere; hyperplane; cone | barrier spheres `√(s² + 2nt − 2nτ)`; `s² + 2nt < (s+d)²` for s large; `F_t(C) = √tF_1(C)` | holds | none |
| 6.1 `IsMeanConvex`, `IsUniformlyTwoConvex` | unit ball; `B̄ⁿ × ℝ`; `B̄ⁿ⁻¹ × ℝ²`; n = 2 | λ_i = 1, H = n, β ≤ 2/n; λ = (0,1,…,1), H = n − 1, β ≤ 1/(n−1); λ₁ = λ₂ = 0, H = n − 2; Lean filter `n ≤ i + 2` picks indices n − 2, n − 1 | holds | none |
| 6.2 `IsAndrewsIn`, the two theorems | ball; cylinder; α = 0; α < 0 | `ρ = α/n`: inner ball inside iff `|1−ρ| + ρ ≤ 1` iff ρ ≤ 1; outer ball at distance ≥ 1; cylinder `ρ = α/(n−1)`; α = 0 gives `{p}`; α < 0 gives ∅ | holds | none |
| 6.3 necks and caps | solid cylinder radius `√(1 − 2(N−2)τ)`; capped cylinder; `K♯ = K⁻` | `r′ = −(N−2)/r`, H = (N−2)/s at radius s; curvature jumps 1 to 0, C^(1,1) only; convex set against two disjoint closed pieces | holds | N01 |
| 6.4 ranges of **α** | ball of radius R, N ≥ 3 | `N − 2 < N − 1`; `1/(N−2) ≤ 2/(N−1)` iff N ≥ 3; H = (N−1)/R ≤ γ | holds | none |
| 6.5 weak (α, δ, H)-flows | shrinking sphere dropped at H_trig; at H_th | items 2 and 4 hold at H_trig; at H_th item 2 fails (H_th < H_trig) and item 4 fails (not > H_th) | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | RiemannianGeometry R5a, R5a.2 | yes | yes | averaged `H = (tr B)/m`; Check "tr B = −2ν" on the unit two-sphere is there |
| 1.1, 2.5 (Checks) | RiemannianGeometry R4.9.6, R4.9.6b | yes | yes | curve shortening on surfaces; translators and the grim reaper in R4.9.6a–b; `Θ_χ` in R4.9.6b |
| 1.1 (Check) | CalibratedGeometry §5.3 | yes | yes | minimality of special Lagrangians |
| 1.2, 1.5 | Varifolds §3.1, §3.2 | yes | yes | `η_{x,λ}(y) = λ⁻¹(y − x)`, `‖V_{x,λ}‖(A) = λ^(−k)‖V‖(x + λA)` |
| 1.4, 1.5 | Varifolds §2.3 | yes | yes | `‖[Σ]‖ = Hᵏ⌞Σ` |
| 1.5, Scope | Varifolds Layer 6 | yes | subject only | "From here on 1 ≤ k ≤ N"; no Gaussian area on main |
| 3.1 | Varifolds §1.3, §2.1, §2.2, §4.3, §4.4 | yes | yes | §4.4 keeps the singular part `σ_V` (R01) |
| 3.4 | Varifolds §1.4 | yes | yes | convergence against compactly supported continuous functions |
| 4.4 | Varifolds §2.2; GeometricMeasureTheory Conventions 7 and 8, §5.3 | yes | yes | perimeter, reduced boundary, De Giorgi's theorem |
| Conventions, 6.1 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1 (§3.6 in the contracts) | yes | yes | `D_ρ = {ρ ≥ 0}` through the sublevel of −ρ; averaged `H = tr S/n` |
| 6.1 | RiemannianGeometry R5a | yes | yes | second fundamental form B and shape operator S of an isometric immersion, paired by `⟨S_ηX,Y⟩ = ⟨B(X,Y),η⟩`, S self-adjoint on each tangent fibre (so the principal curvatures of ∂K are its eigenvalues), contraction of B giving the averaged mean curvature in positive source dimension; 6.1 takes H as n times the averaged value |

Dependency check output: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`. All five suppliers are on main; none is on the list of roadmaps never to cite.

Overlap check: read Varifolds (main, and at the head of open pull request #6212), SingularRicciFlows, MinimalSurfaces; the Gaussian area of a measure read in dimension k is stated here in 1.5 and in `TauCetiRoadmap/Varifolds/README.md` §6.3b (line 1306) of #6212, with the same factor, scaling law, radial form and bound; on main its only statement would be 1.5, which names Varifolds Layer 6 as the home of the subject and adds k = 0; a revision cannot be cited as a supplier, so nothing can change now (to the human reviewers); nothing else shared (SingularRicciFlows excludes mean curvature flow; MinimalSurfaces only cites White's regularity paper).

Source independence: 31 passages compared with 16 sources, none copied; the longest shared run is 8 words, in the one-sentence definition of a standard cap; the numbered conditions of 6.3–6.5 follow the items of the definitions they restate (to the human reviewers); largest share DanielsHolgate2022, 17 of 121 source mentions in the layers; contents compared with DanielsHolgate2022 (§2–§3) and CCMS2020 (§2.1–§2.9): independent, the layers run smooth flows, shrinkers, Brakke flows, density classes, set flows, surgery, and neither source has that order.

Research link: the vocabulary of generic mean curvature flow (Chodosh–Choi–Mantoulidis–Schulze 2024; Chodosh–Mantoulidis–Schulze 2025), flows from cones (Chodosh–Daniels-Holgate–Schulze 2024), ancient flows (Angenent–Daskalopoulos–Sesum 2020; Choi–Haslhofer–Hershkovits–White 2022) and surgery (Haslhofer–Kleiner 2017; Daniels-Holgate 2022); rests on the README's consumers list and the sources read.

## Verified sound

- **Elaboration.** `Suggested.lean` elaborates at the pins; the only warnings are the nine `sorry` declarations. No `set_option`, no sorry'd data, `theorem` throughout, 16 declarations each with a docstring; every import exists at the pins.
- **Padding probe.** All nine theorems tried with `simp`, `rfl`, `infer_instance`, `exact?`, `constructor <;> simp`, and `simp`/`norm_num` unfolding the file's definitions: none closes. C04 is raised by reading, not by the probe.
- **Signatures against the README.** The 16 elaborated types compared with their README statements: every hypothesis is explicit in its own signature, none lost; generality agrees (Borel measures on `ℝ^N` read in dimension n; `1 ≤ j ≤ n`, `r > 0`, nonempty M with the induced metric; `n ≥ 2`, every real α and β).
- **Headline theorems.** Four in the summary. Three are stated (entropy and area ratios, four declarations; generalized cylinders, three; noncollapsing constants, two). The fourth, the singular points of the shrinking sphere, is named in the module docstring as not statable, and the reason holds at the pin: Tau Ceti has Euclidean varifolds, their first variation and generalized mean curvature, and integer-rectifiable currents with their varifolds (`Distribution.IsIntegerRectifiable.toVarifold`), but no integral-varifold predicate; the one in the Varifolds roadmap's own Lean file cannot be imported.
- **Backticked names of this roadmap.** All 16 are declared in `Suggested.lean`.
- **Library declarations opened at the pins (30).** Tau Ceti: `immersionMeanCurvatureVector` (`(finrank ℝ E)⁻¹ •` metric trace, so averaged), `immersionPrincipalCurvatures` (decreasing), `immersionSecondFundamentalFormAt`, `orthogonalNormalSpace` (in `Geometry/Manifold/Riemannian/Immersion/`); `boundaryPrincipalCurvatures` (decreasing), `boundaryMeanCurvature` (`tr S / n`), with the module's statement that the unit sphere bounding the ball has `S = id` (`Geometry/Manifold/Riemannian/Boundary/Weingarten/Basic.lean`); `inwardUnitNormal`; `IsLocalRiemannianIsometry` (smooth, invertible differential, inner products preserved); `inducedRiemannianMetric`; `scalarRegularSublevelMetric` (sublevel `{f ≤ a}`); `IsRegularValue`; `Manifold.curveVelocity`, `Manifold.curveCurvatureVector` and the curve-shortening hypothesis; `Manifold.parabolicRescale` (`Q g(t₀ + s/Q)`); `heatKernel` (factor `(4πt)^(−finrank/2)`, the ambient dimension); `imInnerSymplecticForm`; `SmoothTwoForm.IsNondegenerate.IsLagrangianMap`; `perimeter`, `reducedBoundary`; `Euclidean.weight`, `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`, `Euclidean.generalizedMeanCurvature`, `VarifoldTendsto`. Mathlib: `MeasureTheory.Measure.euclideanHausdorffMeasure` (Hausdorff measure scaled to agree with Lebesgue), `MeasureTheory.lintegral_eq_lintegral_meas_lt`, `GaussianFourier.integral_rexp_neg_mul_sq_norm`, `MeasureTheory.Measure.support`, `Manifold.IsSmoothEmbedding`, `CovariantDerivative.leviCivitaConnection`.
- **Sampled locators (15 targets, all read).** 1.1: Colding–Minicozzi (0.1)–(0.2), ADS (1.1), CCMS2020 §2.8, LSS §2.2. 1.3: CHHW Definition 1.1, ADS Definitions 1.2–1.3, CDS §2.5. 1.5: Colding–Minicozzi (0.5), CCMS2020 (2.1). 2.2: none given (C01). 2.5: LSS Definition 2.8, Remark 2.9. 3.4: CCMS2020 §2.6, White §4.2 (30)–(31). 3.6: CHHW Definitions 1.4 and 1.16, Lee–Zhu Definition 2.5, CMS2023 Definition 1.11(3), CCMS2021 Definition 1.6. 4.1: LSS §2.2, CMS2023 after Definition 1.6, CHHW footnote 13. 4.3: CCMS2020 §2.6, CDS §2.4, CHHW §2 (printed page 22) and §1.1. 4.4: White §4.1 and §4.5, CCMS2020 §2.6. 5.2: CCMS2020 §2.3, CDS §2.1, Hershkovits–White (avoidance) Definitions 1–2, Theorem 17 and page 3, Ilmanen's lectures printed page 17, Daniels-Holgate Definition 2.14. 6.1: Haslhofer–Kleiner before Definition 1.17, Daniels-Holgate Definition 2.16, ADS Definition 1.3. 6.2: Haslhofer–Kleiner (surgery) Definition 1.1, (mean convex) Definition 1.1, ADS Definition 1.1, Daniels-Holgate Definitions 2.15 and 3.3, Andrews Definition 1. 6.3: Haslhofer–Kleiner Conventions 1.2 and 2.1, Definitions 2.2–2.4 and 1.17, Daniels-Holgate Definitions 2.17–2.19 and 3.1, Remark 3.2, §6 printed page 33. 6.5: Daniels-Holgate Definitions 3.6, 3.10, 3.11, 3.17, Examples 3.20–3.21. Beyond the sample: LSS Definitions 2.5–2.6 and (2.1), CMS2023 Definitions 1.6, 1.8, 1.10, Remarks 1.7 and 1.9 and the convention before Corollary 1.23, CCMS2021 pages 4–5, Lee–Zhu before Definition 2.3, Hershkovits–White (non-fattening) §2, (avoidance) Theorem 19 to Theorem 22, Haslhofer–Kleiner Definitions 1.3, 1.15, Remarks 1.4, 1.18, Lahiri (B1)–(B5).
- **Manifest.** 19 works cited, 19 recorded, one key each, no path; one `cited_for` entry is off (C01).
- **Form.** No pull-request number, date, process word, LaTeX delimiter, gap or machine path in the README, the Lean file or the manifest.
- Downstream use: "a unit-regular cyclic integral Brakke flow 𝓜 with μ_0 = Hⁿ⌞M and λ(M) ≤ Λ has only cylindrical singular points, and the level set flow of M does not fatten" (the form of CCMS2021 Definition 1.6 and CMS2023 Definition 1.12, from the consumers list), 8 clauses: closed embedded M → 1.1 and Mathlib `Manifold.IsSmoothEmbedding`; λ(M) ≤ Λ → 1.4 (`entropy`); integral Brakke flow → 3.1 (R01); unit-regular → 4.3; cyclic → 4.4; μ_0 = Hⁿ⌞M → Varifolds §2.3; singular and cylindrical points → 3.3, 3.6; non-fattening → 5.3, 5.5. Not statable in Lean at the pins (no integral varifold), as the docstring says.
- Downstream use: "for an **α**-controlled initial condition K₀ there is an (α, δ, H)-flow starting from K₀" (Haslhofer–Kleiner, existence of flows with surgery, from the consumers list), 5 clauses: α-Andrews → 6.2 (`IsAndrewsIn`); λ₁ + λ₂ ≥ βH and H ≤ γ → 6.1 (`IsUniformlyTwoConvex`); strong δ-necks of curvature H_neck and replacement → 6.3 with the closeness of the Conventions; (α, δ)-flow → 6.4; the three conditions on H → 6.4.

## Not verifiable

- Ilmanen's memoir (Ilmanen1994) is recorded as uncertified and was not read; it is cited for attribution and for the form of the Brakke inequality as CHHW §2 reports it.
- The published versions were not compared with the arXiv versions read; the manifest says so for each.
- White's definition of an integral Brakke flow in the paper CCMS2020 §2.4 follows ("[Whi21]") is not in the manifest and was not read; R01 rests on White (flat chains), CCMS2020 Appendix G and CHHW §2, which were.
- Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in CCMS2020 at §2.4, item (1), arXiv page 11: the source asks only for locally bounded first variation with a mean curvature vector; it should also say the first variation has no singular part, as its Theorem G.2 verifies; affects a stated result.
- **Misprint** in CCMS2021 at §1.3, printed page 5: the source prints the index range of the generic shrinkers as j = 1, …, k; it should be j = 1, …, n; affects nothing.
- **Misprint** in LeeZhu2024 at the sentence before Definition 2.3, arXiv page 5: the source lists the cylinders for k = 0, …, n, whose last case is a sphere of radius 0; it should be k = 0, …, n − 1; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.17(v): the source refers to item (iv) of Definition 3.11, which is about dropping components; it should be item (4) of Definition 2.19, the closeness to standard caps; affects a stated result.
- **Misprint** in DanielsHolgate2022 at Definition 3.11(v): the source says the necks "in item (i)"; it should be item (ii), where the necks are chosen; affects nothing.
- **Misprint** in DanielsHolgate2022 at Example 3.21: the source drops the shrinking sphere when its mean curvature reaches H_th; it should be H_trig, by Definition 3.17(ii) and (iv); affects nothing.
- **Gap** in HaslhoferKleinerSurgery at Definition 1.17(2): the source speaks of necks "of curvature H_neck" without defining the phrase; it should say the neck radius is (N − 2)/H_neck, as the proof of Theorem 1.21 uses; affects a stated result.
- **Gap** in HershkovitsWhite2020 at §2, before display (2), page 3: the source takes the level set flow of the complement of the region, an open set; it should be the closure of the complement; affects nothing.

## For the human reviewers

- Ownership and order: 1.5 here and Varifolds §6.3b at the head of open pull request #6212 state the same Gaussian area for k ≥ 1. Whichever reaches main second should cite the other; 1.5 adds only k = 0.
- Expression: the numbered conditions of 6.3 (README lines 1051–1057), 6.4 (lines 1093–1111) and 6.5 (lines 1157–1175) follow, item by item, Haslhofer–Kleiner Definitions 2.4, 1.3, 1.17 and Daniels-Holgate Definitions 3.11, 3.17. They restate definitions; I counted this as forced by the mathematics.
- Scope: the roadmap states definitions and computed examples and, in its own words, "proves none of the theorems of the field"; all 19 sources are research articles or lecture notes on arXiv, 17 of them published in journals.
- Licence: Ilmanen1994 (Mem. Amer. Math. Soc. 520) was not read, no open copy; it is cited by locator for attribution only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0df5a34cc0209a0d90fd9f8f5853045cae4be44f", "job": "REV-PKG-MeanCurvatureFlowDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
