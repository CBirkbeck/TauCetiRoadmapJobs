# Review of MeanCurvatureFlowDictionary (pull request #6329 at 1db36b6)

**Verdict:** needs changes

**Summary.** Needs changes for one finding: a Check in 1.1 says that every family of curves satisfying Tau Ceti's curve-shortening hypothesis is a mean curvature flow, which fails for curves that are not regular and is fixed by one added word. The four headline statements, all fifteen sampled sections and their locators, the supplier citations and the Lean file otherwise hold as written. There is one small correction (the reason the Lean docstring gives for not stating the shrinking-sphere headline) and no format notes. For the human reviewers: the Gaussian area of 1.5 is also stated as Varifolds §6.3b in the open revision #6212, which the merge order places first.

## R01 (P2) — The curve-shortening Check of 1.1 holds only for regular curves, and the Tau Ceti hypothesis it cites does not exclude other curves

As written, the Check calls a family a mean curvature flow even when its slices are not immersions, which 1.1's definition forbids. Tau Ceti sets the curvature vector to zero where the velocity vanishes (`TauCeti.Manifold.curveCurvatureVector_eq_zero_of_curveVelocity_eq_zero`, in `TauCeti/Geometry/Manifold/Riemannian/Curve/CurvatureVector.lean`). So the constant family c(t, x) = p satisfies the hypothesis, with both sides equal to 0, yet every slice is a constant map. Tau Ceti's own curve-shortening theorem, `TauCeti.Manifold.hasDerivAt_speed_of_curveShortening`, assumes nonvanishing velocity (`hvel`) as a hypothesis separate from the flow equation.

The smallest change is in the fifth Check of 1.1 (line 156): "A smooth family of regular curves c (nonvanishing velocity) on a Riemannian surface satisfying Tau Ceti's curve-shortening hypothesis … is a mean curvature flow with n = 1 …".

## C01 — The `Suggested.lean` docstring blames a missing carrier for leaving out the shrinking-sphere headline, but the pin can express integral varifolds

The module docstring (lines 40–50) says the pinned Tau Ceti has "no integral (integer-multiplicity rectifiable) varifold". The pin has `Distribution.IsIntegerRectifiable.toVarifold` (`TauCeti/Geometry/MeasureTheory/Varifold/Current/Basic.lean`), the varifold of an integer-rectifiable current on an open subset of a Euclidean space. "V is integral" is therefore one existential away. What keeps the headline out of the file is the size of the remaining encoding: Brakke's inequality with its integrability clauses, regular points through local smooth flows, tangent flows through convergence of flows, the Gaussian density and the reduced-boundary condition. Leaving that encoding out is the right call. Giving that as the reason would make the docstring accurate.

## Verified sound

| statement | instances tried | values computed (README / source or Lean) | result | change |
|---|---|---|---|---|
| 1.2 rescaled flow | x(τ) = e^{τ/2}y(−e^{−τ}); √(−2nt)Sⁿ | normal speed x^⊥/2 + H⃗ / LSS (2.1) same; radius e^{τ/2}√(2ne^{−τ}) = √(2n) | holds | none |
| 1.2 forward rescaled flow | x = e^{−τ/2}y(e^τ) | speed H⃗ − x^⊥/2, τ < log T / CDS §2.7 p. 11 same | holds | none |
| 1.2 dilation of measures | X₀ = 0; D₂ on H¹⌞S¹ | λⁿμ_{λ⁻²t}(λ⁻¹A) / CHHW footnote 3 same; mass 2·2π = 4π | holds | none |
| 1.4 entropy | S⁰ = {±1}, n = 0; Lebesgue, n < N; S¹(√2), S²(2) | sup → 2 as t₀ → ∞; (4πt₀)^{(N−n)/2} → ∞; √(2π/e) ≈ 1.520, 4/e ≈ 1.472 / CMS2023 Rem. 1.9 | holds | none |
| 1.5 Gaussian area | plane through x₀; circle C_R; k = 0, m points; radial integral | 1; √π u e^{−u²/4}, max √(2π/e) at u = √2; ≤ m; ∫ρᵏ(ρ/2t₀)e^{−ρ²/4t₀} = (4t₀)^{k/2}Γ(k/2+1) ⇒ Λ/ω_k | holds | humans: also Varifolds §6.3b at #6212 |
| 2.2 shrinking sphere | r = √(2n(T−t)); D_((a,T),λ) | r′ = −n/r; radius λ√(2n(T−t)) = √(−2ns) / CM §0 p. 2 radius √(−2nt) | holds | none |
| 2.3 / `isSelfShrinker_iff_of_range_subset_generalizedCylinder` | S^j(r)×ℝ^{n−j}, j = n, M = ∅ | H⃗ = −(j/r²)y, x^⊥ = y ⇒ (1/2 − j/r²)y = 0 ⟺ r² = 2j; ∅ would make ⇒ false, `[Nonempty M]` present | holds | none |
| 2.3 / `entropy_generalizedCylinder` | j = n; j < n, centre (y₀, z₀) | F_n = F_j(y₀,t₀)(S^j(r))·1 (Euclidean factor integrates to 1); j = n: same set both sides | holds | none |
| 2.4 self-expanders | sphere about c; plane {x_{n+1} = 1} | −n/r = (r + ⟨c,ν⟩)/2 forces c = 0, then impossible; ρΣ → {x_{n+1} = 0} / CDS (2.3), §2.5 | holds | none |
| 3.5 tangent flows, blowdowns | P(x,t) = (a + λRx, b + λ²t); I = (−∞, T), T ≷ 0 | D_(P(X₀),μ)∘P = R∘D_(X₀,λμ); λ²I exhausts (−∞, 0) for all T / CHHW Def. 1.3, §2 p. 22 | holds | none |
| 3.6 cylindrical points | j = n − 1; sphere of multiplicity 2 | neck ↔ Lee–Zhu k = 1 (Def. 2.5); tangent flows multiplicity 2 ⇒ not cylindrical / CMS2023 Def. 1.11(3) | holds | none |
| 3.1 Checks (headline 3) | shrinking sphere continued by 0; static closed disc | t₁ < T ≤ t₂: both sides −∫f dμ_{t₁}; ∫|H|²dμ = n²\|Sⁿ\|r^{n−2}, exponent (n−2)/2 > −1; disc: σ = H¹⌞∂D ≠ 0 | holds | none |
| 4.2 density off the support | X off spt, area ratios ≤ Λ; shrinking circle at (0,0), I = (−∞,0) | Θ ≤ Λπ^{−n/2}∫_{ε²/4r²}^∞ u^{n/2}e^{−u}du → 0; circle Θ = √(2π/e) ≠ 0 since 0 ∉ I | holds | none |
| 4.3 unit-regular | v_n at extinction point, n = 1, 2; plane vanishing at 0 | v_n = 2√π(n/2e)^{n/2}/Γ((n+1)/2): 1.520, 4/e; Wendel + Stirling ⇒ ≥ √2e^{−1/6n} ≈ 1.197; Θ((x,0)) = 1, not regular / CDS §2.4, CCMS2020 §2.6 | holds | none |
| 5.1 classical flows | static flat disc; sphere on [a, T] | heat boundary D×{a} ∪ ∂D×[a,b]; slice at T is a point, not injective / CCMS2020 §2.2, CDS §2.1 same hypotheses | holds | none |
| 5.2 weak set flows | static unit sphere; truncation at a | √(1.21 − 2nt) meets Sⁿ at t = 0.21/(2n); restricted competitor: case a₁ = t* = a excluded by heat boundary / HWAV §2 p. 3 | holds | none |
| 5.3 level set flow | point; Sⁿ(R); hyperplane | radius √(s²+2nt−2nτ); initial radius √(\|q\|²+2nt) ≠ R off √(R²−2nt); s² + 2nt < (s+d)² for large s / ILM p. 17, HWAV Thm 19 proof | holds | none |
| 5.5 fattening | cone λC = C; sphere | F_t(C) = √t F₁(C) from F_{λ²t}(λΓ) = λF_t(Γ); inf ∅ = +∞ / HWNF Defs 1–2, CDS §2.1 | holds | none |
| 6.1 two-convexity | ball, cylinder, n = 2, 3; B̄^{n−1}×ℝ² | κ = (1,…,1): 2 ≥ βn; κ = (1,…,1,0): 1 ≥ β(n−1); λ₁=λ₂=0, H = n−2 / DH Def. 2.16 strict, HK p. 6 | holds | none |
| 6.2 / ball theorem (Lean) | α = n, α > n, α = 0, α < 0 | inner ball centre (1−α/n)p radius α/n ⊆ B̄ iff α ≤ n; α = 0: {p}; α < 0: ∅; outer ball stays at \|x\| ≥ 1 / HK Def. 1.1 | holds | none |
| 6.2 / cylinder theorem (Lean) | ρ = α/(n−1); β; n = 2 | fits iff ρ ≤ 1; β ≤ 1/(n−1); Lean elaborates `α ≤ ↑n − 1`, `β ≤ (↑n − 1)⁻¹` (real subtraction) | holds | none |
| 6.4 (α, δ)-flows | N = 3, 4; ball of radius R | HK Def. 1.15 ranges (0,N−2)×(0,1/(N−2)); ball: α ≤ N−1, β ≤ 2/(N−1) ⊇ ranges iff N ≥ 3; Remark 1.18 discard | holds | none |
| 6.5 weak flows | DH Ex. 3.21 dropping at H_th | \|H\| = H_th ≠ H_trig violates 3.17(ii); not > H_th violates (iv); 3.17(v) cites 3.11(iv) | README's reading right | source issues |
| Headline 1 (Lean, three theorems) | n = 0; λ = 0, ∞; R > 0 | F_(y,R²) ≥ (4πR²)^{−n/2}e^{−1/4}μ(B_R) ⇒ constant (4π)^{n/2}e^{1/4}; ω₀ = vol(point) = 1 | holds | none |
| `entropy_affineSubspace` | n-plane, d = dist; n = 0 | μHE[n] = Lebesgue on planes (Mathlib `Geometry/Euclidean/Volume/Measure.lean`); F = e^{−d²/4t₀}, sup 1; μHE[0] = counting | holds | none |
| 1.1 CSF Check (R01) | c(t,x) = p constant | velocity 0 = curvature vector 0 by convention; slices not immersions ⇒ not MCF | false as worded | R01 |
| Lean docstring (C01) | pin search | `Distribution.IsIntegerRectifiable.toVarifold` exists; no varifold predicate | reason inexact | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RiemannianGeometry R5a | yes (main) | yes: B and normal splitting of an immersion | |
| 1.1 | RiemannianGeometry R5a.2 | yes (main) | yes: H = (tr B)/m; tr B = −2ν on the unit 2-sphere | averaged; roadmap uses n times it |
| 1.1 Check | CalibratedGeometry §5.3 | yes (main) | yes: special Lagrangians, phase, mean curvature | Check only |
| 1.2 | Varifolds §3.1, §3.2 | yes (main) | yes: push-forward; ‖V_{x,λ}‖(A) = λ^{−k}‖V‖(x+λA) | |
| 1.4, 1.5 | Varifolds §2.3 | yes (main) | yes: ‖[Σ]‖ = Hᵏ⌞Σ | |
| 2.5 Check | RiemannianGeometry R4.9.6, R4.9.6b | yes (main) | yes: planar translators, grim reaper, Θ_χ | Check only |
| 3.1 | Varifolds §1.3, §2.1, §2.2 | yes (main) | yes: weight; approximate tangent spaces; integral v(Γ, θ) determined by its weight | |
| 3.1 | Varifolds §4.3, §4.4 | yes (main) | yes: locally bounded first variation; H_V, σ_V | |
| 3.4 | Varifolds §1.4 | yes (main) | yes: `VarifoldTendsto` against C_c | |
| 4.4 | Varifolds §2.2 | yes (main) | yes: v(Γ, θ) | |
| 4.4 | GeometricMeasureTheory conventions 7–8, §5.3 | yes (main) | yes: perimeter in Ω, reduced boundary, De Giorgi | |
| 6.1 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1 | yes (main) | yes: II, Weingarten map, averaged H (ball 1, cylinder 1/2), strict convexity ⟺ κ > 0, regular domains | |
| 6.1 | RiemannianGeometry R5a | yes (main) | yes | |
| contracts | RiemannianManifoldsWithConvexBoundary §3.6 | yes (main) | yes: comparison with immersion geometry | |

- Source locators checked against the text: about 75, in 17 cached texts, covering every locator of the fifteen seeded sections plus 1.4, 2.1, 3.1, 4.1, 4.2 and 4.4. None is wrong; the README flags no locator as unverified.
- Library declarations opened at the pins: about 20, among them `TauCeti.immersionMeanCurvatureVector` and `TauCeti.immersionPrincipalCurvatures` (`Immersion/MeanCurvature.lean`), `TauCeti.immersionSecondFundamentalFormAt`, `TauCeti.orthogonalNormalSpace`, `TauCeti.boundaryPrincipalCurvatures`, `TauCeti.boundaryMeanCurvature` and the two closed-ball lemmas, `TauCeti.IsLocalRiemannianIsometry`, `TauCeti.Manifold.curveCurvatureVector`, `TauCeti.heatKernel`, `Distribution.IsIntegerRectifiable`, and Mathlib's `euclideanHausdorffMeasure`, `lintegral_eq_lintegral_meas_lt`, `integral_rexp_neg_mul_sq_norm`, `leviCivitaConnection`.
- Cross-roadmap citations resolved on main: 25 sections of Varifolds, RiemannianGeometry, GeometricMeasureTheory, RiemannianManifoldsWithConvexBoundary and CalibratedGeometry; none is missing or cited for something it does not state.
- Duplication: neither pin has a mean curvature flow, Brakke flow, self-shrinker, level set flow, entropy or mean-convexity notion; no roadmap on main owns one.
- Dependency check: `depcheck: 26 roadmaps, 112 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The worker's automatic checks all passed. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else. In a one-tactic probe (`rfl`/`simp`/`infer_instance`/`norm_num`/`positivity`) none of the eight theorems closes. `#check` confirms every hypothesis is carried in each signature; no section binder is lost.
- Downstream use: CCMS2021 Theorem 1.7, 9 clauses: closed embedded M → Mathlib `Manifold.IsSmoothEmbedding` + Varifolds §2.3; λ(M) ≤ Λ → 1.4; Λ ∈ (λ(Sⁿ), λ(S^{n−2})] → 1.4 with k = 0 of 1.5; regular minimal cones → MinimalSurfaces §7.8; 𝒮*_{n−1}(Λ) ⊆ 𝒮^gen_{n−1} → 2.1, 2.3; small C^∞ graphs → GeometricTopology §1.5; F(M′) → 3.1, 4.3, 4.4; sing = sing_gen → 3.3, 3.6; non-fattening → 5.3, 5.5.
- Downstream use: Haslhofer–Kleiner (surgery) Theorem 1.21, 5 clauses: (α, β, γ) → 6.4; δ, μ, C_ℓ, δ′, Γ → 6.3; H → 6.4; (α, δ, H)-flow → 6.4 on 6.1–6.3 and the conventions' domain flows; α-controlled initial condition → 6.4. Summary statement 3, 6 clauses: integral Brakke flow → 3.1; continued by 0 → 3.1 Check; singular → 3.3; spherical → 3.6, 3.5, 3.4; unit-regular → 4.3, 4.2; cyclic → 4.4. All have providers.

Overlap check: read Varifolds (main, and the heads of #6212 and #5417), MinimalSurfaces (#6212) and SingularRicciFlows (main). Shared: the Gaussian area of a measure, owned both here (1.5) and by Varifolds §6.3b at the head of #6212 (`TauCetiRoadmap/Varifolds/README.md`, §6.3b at line 1305, Scope and ownership at line 2242). It was settled in the earlier repair report: a revision of a roadmap on main is never a supplier, and whichever of the two merges second reduces its copy to a citation. Not re-raised; reported to the human reviewers. Nothing else is shared.

Source independence: 20 passages compared with 10 sources (CCMS2020, CDS2023, Haslhofer–Kleiner (surgery), Daniels-Holgate, LSS2022, CHHW2022, CMS2023, both Hershkovits–White papers, Ilmanen's lectures). None shares more than 7 consecutive words, and those are definition clauses (Daniels-Holgate Definition 3.11(iv)). The restatements of Haslhofer–Kleiner Definitions 1.3, 1.17 and 2.4 and Daniels-Holgate 3.11 and 3.17 keep the sources' item order, which faithful definitions force, with re-worded clauses. Largest share: CCMS2020, about 19 of about 145 source mentions. Contents compared with CCMS2020 §2.1–§2.9: independent. CCMS2020 runs set flows → Brakke flows → density → shrinkers → entropy; the layers put entropy and shrinkers first and set flows after Brakke flows.

Research link: Layers 1–4 are the vocabulary of the generic and low-entropy flow theorems of Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025). Layer 5 is that of Hershkovits–White (2020) and Chodosh–Daniels-Holgate–Schulze (2024), and Layer 6 that of the surgery of Haslhofer–Kleiner (2017) and Daniels-Holgate (2022). This rests on the README's Downstream consumers and on the sources read.

## Not verifiable

- Ilmanen1994 (Mem. AMS): recorded as uncertified and paywalled. It is cited only for attribution (CHHW §2 points to its §6) and was not opened.

## Source issues

- **Misprint** in CDS2023 at §2.4, p. 8: the source says the scales run over 0 < r ≤ √(T₀ − t₀) for t₀ > T₀; it should be √(t₀ − T₀); affects nothing.
- **Misprint** in CCMS2021 at §1.3, p. 5: the source says the generic shrinkers 𝒮^gen_n are indexed by j = 1, …, k; it should be j = 1, …, n; affects nothing.
- **Misprint** in HershkovitsWhite2020 at §2, display (2), p. 3: the source says U′ is the complement of U, an open set, while level set flows start from closed sets; it should be the closure of the complement; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.17(v), p. 15: the source says item (iv) of Definition 3.11 holds with the smaller δ̂, but that item is about dropping components; it should be the cap-closeness item (4) of Definition 2.19; affects nothing.
- **Error** in DanielsHolgate2022 at Example 3.21, p. 16: the source says the shrinking sphere dropped once its mean curvature reaches H_th is a weak (α, δ, H)-flow; it should be dropped at H_trig, with |H| > H_th (Definition 3.17(ii), (iv)); affects a stated result.
- **Misprint** in HershkovitsWhiteAvoidance at Theorem 17(4), p. 13: the source says, for a flow on [a, b], that M(0) is disjoint from Z(0); it should be M(a) and Z(a); affects nothing.
- **Misprint** in HershkovitsWhiteAvoidance at the proof of Proposition 21, p. 15: the source says Theorem 21 follows; it should be Proposition 21; affects nothing.
- **Misprint** in Andrews2012 at Definition 1: the source says x lies on the boundary of Ω, which always holds; it should be the boundary of the interior ball B (tangency at x); affects nothing.

## For the human reviewers

- Varifolds §6.3b of revision #6212 states the same Gaussian area as 1.5 (definition, scaling, radial form, area-ratio bound, Checks). The merge order puts #6212 first; if so, this roadmap needs one more revision citing it.
