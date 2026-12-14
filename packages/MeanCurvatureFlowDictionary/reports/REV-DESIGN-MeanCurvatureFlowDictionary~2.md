<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34346#issuecomment-7709877019 -->
Review (claude) of 3f1f97a

Verdict: accepted

**Source independence:** 18 passages compared with 13 sources (5.1, 5.2, 3.1, 3.4, 4.3, 2.1 against CCMS2020 §2; 2.1, 3.3 against CMS2023; 1.2, 2.5 against Lotay–Schulze–Székelyhidi; 2.4, 5.4, 5.5 against Chodosh–Daniels-Holgate–Schulze; 3.5 against CHHW and Daniels-Holgate; 4.4 against White; 6.4 against Haslhofer–Kleiner; 6.5 against Daniels-Holgate); no sentence shared beyond what the definitions force (longest run about 8 word-and-symbol tokens, in item 3 of the (α, δ, H)-flow of 6.4 against Haslhofer–Kleiner Definition 1.17(3), HaslhoferKleinerSurgery line 240); largest share CCMS2020, about 15 of about 110 locators; contents compared with CCMS2020 §2 (spacetime, classical flows, set flows, Brakke flows, density, unit-regular and cyclic, shrinkers, curvature conventions, entropy): independent, the layers here run smooth flows and entropy, self-similar solutions, Brakke flows, density classes, set flows, surgery.

**Research link:** The definitions are those in which Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025) state generic mean curvature flow, Haslhofer–Kleiner (2017) and Daniels-Holgate (2022) flows with surgery, and Choi–Haslhofer–Hershkovits–White (2022) the classification of ancient asymptotically cylindrical flows; README consumers and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. Both findings of the first round are repaired: the Gaussian area is now stated in section 1.5 of this roadmap, with a sentence saying that its subject belongs to Varifolds Layer 6, and the bullet of 4.2 on vanishing density off the support now carries the hypothesis t ∈ I with a proof that I recomputed. The five small corrections and two format notes of the first round are applied as well. This round has no finding; it has three small corrections and one format note, none blocking, and two questions for the author.

## Repairs of the first round, item by item

- **F01 (Gaussian area planned as a second section of Varifolds Layer 6): repaired**, by the alternative the first review offered. Section 1.5 now reads "Let μ be a Borel measure on ℝ^N read in dimension k ≥ 0. For x₀ ∈ ℝ^N and t₀ > 0 its Gaussian area is F_(x₀,t₀)(μ) = (4πt₀)^(−k/2) ∫ exp(−|x−x₀|²/(4t₀)) dμ(x) … The subject belongs to Varifolds Layer 6 …, which reads measures in dimensions 1 ≤ k ≤ N; the case k = 0, with factor 1, is the one 1.4 uses for λ(S⁰)." The plan's `gaps` list is empty, the four former gap prerequisites are `target:1.5`, and no "Planned addition" line remains under "From TauCetiRoadmap.Varifolds". Varifolds on main still has no Gaussian area (Layer 6 is 6.1–6.5 there); the open revision of Varifolds (pull request #6212) still has `### 6.3b Gaussian area`, with the same normalisation (factor in k, not N) and the same scaling law, radial form and area-ratio bound, so the two texts agree where they overlap (see the overlap line and the first question).
- **F02 (density zero off the support, false at the final time of a half-open interval): repaired.** 4.2 now reads "For a flow with area ratios bounded by Λ, Θ(𝓜, X) = 0 at every X = (x, t) off the support with t ∈ I. … for r < ε the radial form of 1.5 gives Θ(𝓜, X, r) ≤ Λ π^(−n/2) ∫ over (ε²/(4r²), ∞) of u^(n/2) e^(−u) du, which tends to 0 as r ↓ 0. The condition t ∈ I cannot be dropped (second Check)." I recomputed the bound (row 4.2 of the table); the plan's item follows.
- **C01: repaired.** 2.1: "A translate Σ + v is a self-shrinker exactly when v is tangent to Σ at every point, since H⃗ is unchanged and (x + v)^⊥ = x^⊥ + v^⊥".
- **C02: repaired.** 1.3 cites Angenent–Daskalopoulos–Sesum for "the notation {M_t : −∞ < t < T} of their Definitions 1.2 and 1.3" (ADS2020 lines 117–119); 2.3 says "Their footnote 3 … gives their reason for counting the Euclidean factors" (LeeZhu2024 lines 218 and 252); 2.1 gives completeness to CMS2023 Definition 1.8 and proper embedding to CCMS2021 §1.3, page 4 (CMS2023 line 168; CCMS2021 line 170, printed page 4).
- **C03: repaired.** 6.3: "This is the roadmap's reading: Haslhofer–Kleiner use the phrase in Definition 1.17 without defining it"; 6.5: "δ-closeness in C^(⌊1/δ⌋) (conventions) is the roadmap's reading of Daniels-Holgate's condition that 𝓜ⁱ can be written as a δ-graph over 𝓜 on N_j" (DanielsHolgate2022 line 590).
- **C04: repaired**, with a different Check that I verified: "the choice K♯ = K⁻ satisfies items 1 and 3 … and fails item 4 when δ′(δ) < 1" (row 6.3 of the table).
- **C05: repaired** by 1.5 (k ≥ 0, with the Check on the counting measure of m points).
- **N01, N02: repaired.** "the census papers" is gone from the Layer 5 opening and from the Downstream consumers; no "Planned addition" remains.
- The two first-round questions were answered in the text: the second API bullet of 3.1 now asks for M without boundary, proper embeddings, and an open I or a restriction of such a flow; 5.5 now says "for every t ≥ 0, the time 0 included", as Chodosh–Daniels-Holgate–Schulze §2.1 does (CDS2023 line 239).

## C01 — In 4.3, unit-regularity is said to pass to open subsets, where the Gaussian density is not defined

The API bullet of 4.3 says unit-regularity is preserved "by restriction to open subsets and open subintervals". An implementer cannot state the first half: 4.2 defines Θ(𝓜, X) only for a flow in ℝ^N (the Gaussian area integrates over all of ℝ^N), and the Scope section puts the cutoff-localized density ratios outside this roadmap, so a flow restricted to an open U ≠ ℝ^N has no density in this text and "unit-regular" has no meaning for it. The half about open subintervals is fine: Θ(𝓜, (x, t)) uses μ_(t−r²) for small r only.

The smallest change is to drop "open subsets and" from the bullet (and "restrictions" becomes "restriction to open subintervals" in the plan's item for 4.3). If the local statement is wanted, it needs the localized density, which the Scope section excludes.

## C02 — In 3.6, CHHW Definition 1.4 is cited for cylindrical singular points, but it defines a class of ancient flows through a blowdown limit

The sentence defining a cylindrical singular point ends "times s ≥ 0 are not compared (CHHW Definition 1.4)". Definition 1.4 there is the ancient asymptotically cylindrical flow: an ancient unit-regular integral Brakke flow some blowdown limit of which is the family of round shrinking cylinders for t < 0 (CHHW2022 lines 224–226). It supports the comparison at negative times only, for a blowdown, not a tangent flow at a singular point; a reader who opens it for the definition of a cylindrical point does not find one. Likewise "It is spherical for j = n and a neck for j = n − 1 (Lee–Zhu Definition 2.5; CHHW Definition 1.16)": Lee–Zhu Definition 2.5 names cylindrical and neck singularities (LeeZhu2024 lines 235–237) and CHHW Definition 1.16 names neck singularities through convergence of the rescaled domains to a solid cylinder (CHHW2022 lines 486–489); neither names the spherical case.

Say what each supports: "as in the blowdown comparison of CHHW Definition 1.4, which also compares only times t < 0", and cite the two definitions for the neck case, with "spherical" as this roadmap's name for j = n.

## C03 — The third Check of 6.4 calls the shrinking ball an (α, δ, H)-flow without the bound H ≤ γ on its initial slice

The Check takes "the ball of radius R with (N − 1)/R ≤ H_trig" and the Examples of Layer 6 list "the round ball as an (α, δ, H)-flow". By the definition in the same section an (α, δ, H)-flow starts from an **α**-controlled initial condition, and the preceding Check computes that the ball is one exactly when (N − 1)/R ≤ γ. For γ < (N − 1)/R ≤ H_trig the ball of the Check is not an **α**-controlled initial condition. Add "(N − 1)/R ≤ γ" to the Check's hypothesis.

## N01 — The second API bullet of 3.1 covers open intervals and restrictions of flows on larger open intervals; a flow that is smooth up to a closed endpoint, such as the pieces on [tᵢ₋₁, tᵢ] of 6.4 and 6.5, is also a Brakke flow by the same computation and continuity of t ↦ ∫ f dμ_t. One clause ("or when F is smooth on M × I with every slice a proper embedding") would cover the flows Layer 6 uses.

## Questions for the author

- 1.5 and the open revision of Varifolds (§6.3b at pull request #6212) state the same object for k ≥ 1 with the same four facts. I found no disagreement between them (same factor, same dilation convention, same layer-cake lemma). When that revision reaches main, is the intention that 1.5 keeps only k = 0 and cites Varifolds §6.3b for k ≥ 1? The Scope sentence on 1.5 would then say so. Nothing can be changed now: the revision is not on main and a revision of a roadmap on main is not a supplier.
- 3.1 (second API bullet) and the first Check of 3.3 take a smooth flow all of whose slices are proper embeddings into U. The Brakke identity and "every point of the support is regular" both use that the track is closed in U × I, that is, that no points F(pᵢ, tᵢ) with pᵢ leaving every compact subset of M accumulate in U. For compact M this is immediate. For noncompact M I could neither derive it from slice-wise properness nor build a counterexample (fingers of small width retracting from infinity remove mass from a compact set, they do not add it). Is slice-wise properness meant, or properness of (p, t) ↦ (F(p, t), t) into U × I?

## Verified sound

**Dependency check.** Output on the design:

    candidate: MeanCurvatureFlowDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 24 roadmaps, 103 edges, 0 problem(s)

No UPWARD or CYCLE line. The five supplier roadmaps (RiemannianGeometry, Varifolds, GeometricMeasureTheory, RiemannianManifoldsWithConvexBoundary, CalibratedGeometry) are on main. The plan has no gap and the package no supplier addition.

**Supplier citations of the changed sections, resolved on main.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | Varifolds §2.3 | yes | yes | "‖[Σ]‖ = Hᵏ⌞Σ" is its second bullet |
| 1.5, supplier contracts | Varifolds §3.2 | yes | yes | scaling law "‖V_{x,λ}‖(A) = λ^{−k}‖V‖(x + λA)", η_{x,λ} with dη = λ⁻¹·id |
| 1.5, Summary, Scope | Varifolds Layer 6 | yes | named as the home of the subject | "From here on 1 ≤ k ≤ N" opens the layer; no section of it is cited |
| 1.4 | Varifolds §2.3 | yes | yes | weight of an embedded submanifold |
| Conventions, 1.1 Check | RiemannianGeometry R5a.2 | yes | yes | "H=(tr B)/m"; "On the unit two-sphere tr B=−2ν" |
| 2.5 Check | RiemannianGeometry R4.9.6, R4.9.6b | yes | yes | headings R4.9.6 and R4.9.6b exist, curve-shortening on surfaces |
| 3.1, 3.4 | Varifolds §1.3, §1.4, §2.1, §2.2, §4.3, §4.4 | yes | yes | headings read; H_V is named in §4.4 |
| 4.4 | GeometricMeasureTheory Conventions 7, 8, §5.3 | yes | yes | `TauCeti.perimeter volume Ω s`; `TauCeti.reducedBoundary`; §5.3 De Giorgi |
| 6.1, 6.2 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1, §3.6 | yes | yes | headings read |
| 1.1 Check | CalibratedGeometry §5.3 | yes | yes | "Special Lagrangian submanifolds, phase and mean curvature" |

**Library declarations opened at the pins (all exist under the names the README gives).** Tau Ceti: `TauCeti.immersionSecondFundamentalFormAt` (Geometry/Manifold/Riemannian/Immersion/SecondFundamentalForm/Norm.lean); `TauCeti.immersionMeanCurvatureVector` and `TauCeti.immersionPrincipalCurvatures` (Geometry/Manifold/Riemannian/Immersion/MeanCurvature.lean; the vector is `(finrank ℝ E)⁻¹ •` the metric trace, so the factor n of the Conventions is right; the curvatures are "in decreasing order", so λ_i is the entry of index n − i); `TauCeti.inducedRiemannianMetric` (Geometry/Manifold/Riemannian/Induced.lean); `TauCeti.Manifold.curveVelocity` (Geometry/Manifold/MFDeriv/Curve.lean); `TauCeti.Manifold.curveCurvatureVector` (Geometry/Manifold/Riemannian/Curve/CurvatureVector.lean); `TauCeti.Manifold.parabolicRescale` (Geometry/RicciFlow/ParabolicRescale.lean); `TauCeti.imInnerSymplecticForm` (Geometry/Symplectic/Complex/ImInner/Basic.lean); `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap` (Geometry/Symplectic/Lagrangian/Manifold.lean); `TauCeti.perimeter` (Analysis/BoundedVariation/Perimeter.lean); `TauCeti.reducedBoundary` (Analysis/BoundedVariation/ReducedBoundary/Basic.lean); `TauCeti.IsRegularValue` (Geometry/Manifold/RegularValue.lean); `TauCeti.heatKernel` (Analysis/PDE/HeatKernel/Basic.lean; its exponent is `−finrank ℝ E / 2`, the ambient dimension, as 1.5 says). Mathlib: `MeasureTheory.Measure.euclideanHausdorffMeasure` (Geometry/Euclidean/Volume/Measure.lean), `MeasureTheory.lintegral_eq_lintegral_meas_lt` (MeasureTheory/Integral/Layercake.lean), `GaussianFourier.integral_rexp_neg_mul_sq_norm` (Analysis/SpecialFunctions/Gaussian/FourierTransform.lean), `MeasureTheory.Measure.support` (MeasureTheory/Measure/Support.lean), `Manifold.IsSmoothEmbedding` (Geometry/Manifold/SmoothEmbedding.lean), `CovariantDerivative.leviCivitaConnection` (Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean).

**Adversarial table** (the passages the repairs changed or added, the sampled targets, the headline statements, and the targets a remark touches). Rows of the first round that carried computed values and whose text is unchanged (Conventions, 1.2, 5.3, 6.1, 6.2) were re-read and not recomputed, except where listed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.5 scaling law | general μ, r = √t₀ | F_(0,1)(μ_(x₀,r)) = (4π)^(−k/2) r^(−k) ∫ exp(−|x−x₀|²/(4r²)) dμ = (4πt₀)^(−k/2) ∫ … | true | none |
| 1.5 radial form and area-ratio bound | u = ρ²/(4t₀) | (ρ/(2t₀)) dρ = du, ρᵏ = (4t₀)^(k/2) u^(k/2); integral (4t₀)^(k/2) Γ(k/2 + 1); bound Λ π^(−k/2) Γ(k/2 + 1) = Λ/ω_k | true | none |
| 1.5 Checks | k-plane at distance d; circle C_R, k = 1; m points, k = 0; plane with factor N | e^(−d²/(4t₀)); √π u e^(−u²/4), derivative zero at u = √2, value √π·√2·e^(−1/2) = 1.5203; sum of m terms ≤ 1, ω₀ = 1; (4πt₀)^((k−N)/2), not constant | true | none |
| Headline 1 / 4.1 | plane of multiplicity k; μ on B_R(y) | ratios kω_n, bound k = λ; exp(−|x−y|²/(4R²)) ≥ e^(−1/4) on B_R(y), so R⁻ⁿμ(B_R) ≤ (4π)^(n/2) e^(1/4) F_(y,R²) | true | none |
| 4.2 vanishing off the support (repaired) | general flow, t ∈ I, r < ε; static line, d > 0, r = d/4; shrinking circle on (−∞, 0) at (0, 0) | mass in B_ρ(x) is 0 for ρ < ε and ≤ Λρⁿ beyond: Θ(X, r) ≤ (4πr²)^(−n/2) Λ (2r)ⁿ ∫_(ε²/4r²)^∞ u^(n/2) e^(−u) du = Λ π^(−n/2) ∫ …; line: e^(−4) = 0.018 ≤ (2/√π) Γ(3/2, 4) = 0.046; circle: 2π√2 r e^(−1/2)/(2√π r) = 1.520 at a point with t ∉ I | true with t ∈ I, false without | none |
| 2.1 translates (repaired) | sphere about c; plane through 0, v tangent and v normal; Clifford torus | −n/r + (r + ⟨c, ν⟩)/2 = 0 for all ν iff c = 0, r² = 2n; v^⊥ = 0 and v^⊥ = v ≠ 0; H⃗ = −(x₁ + x₂)/2 with x normal | true | none |
| 2.1 entropy classes | hyperplane through 0, Λ = 1 and Λ > 1 | λ = 1, so in 𝒮_n(Λ) iff Λ > 1; 𝒮_n(1) = ∅ since λ ≥ 1 | true | none |
| Headline 2 / 2.3, 1.4 | S^j(r) × ℝⁿ⁻ʲ; n = 1, 2 | H⃗ = −(j/r²)y, x^⊥ = y, so r² = 2j; (4π)^(−1/2)·2π√2·e^(−1/2) = 1.5203; (4π)⁻¹·4π·4·e⁻¹ = 1.4715 | true | none |
| 2.4 expanders | sphere about c; plane {x_(n+1) = 1}; compact Σ | −n/r = (r + ⟨c, ν⟩)/2 forces c = 0 and −n/r = r/2, impossible; ρΣ = {x_(n+1) = ρ} → {x_(n+1) = 0}; ρΣ ∩ K = ∅ for small ρ while C ∩ K ≠ ∅ | true | none |
| 2.5 translators | grim reaper; cΣ; plane with and without v | curvature sec²/sec³ = cos x = ⟨e₂, (−sin x, cos x)⟩; H⃗_(cΣ) = c⁻¹v^⊥; 0 = v^⊥ and 0 ≠ v^⊥ | true | none |
| 1.1 Checks | shrinking sphere n = 2, R = 1; grim reaper y = t − log cos x | r′ = −n/r, extinct at 1/4 (1/2 with the averaged vector); normal speed (0, 1)·(−sin x, cos x) = cos x = curvature | true | none |
| 3.1 Checks | static circle; plane vanishing at 0; sphere continued by 0 | 0 ≤ −2π(t₂ − t₁) fails; reduces to 0 ≤ ∫_P f(·, 0); both sides −∫ f dμ_(t₁), ∫|H⃗|² dμ_t = n²|Sⁿ| r^(n−2), for n = 1 of order (T − t)^(−1/2), integrable | true | N01 |
| 3.3 | sphere at (a, T); plane of multiplicity two | a fixed Σ gives nonempty slices after T or empty ones before; density 2 ≠ 1 | true | question on proper tracks |
| 3.4 | planes vanishing at 1/i | μⁱ_0 = P for every i, so the limit has P at t = 0; under almost-every-time convergence the flow vanishing from 0 on is also a limit | true | none |
| 3.5 | D_(P(X₀),μ) ∘ P | (μλR(x − x₀), μ²λ²(t − t₀)) = R ∘ D_(X₀,λμ)(x, t) | true | none |
| Headline 3 / 3.6, 4.3, 4.4 | sphere continued by 0; sphere of multiplicity two; triple junction | tangent flow at (a, T) is the sphere about (0, 0); all tangent flows have multiplicity two; v_n = 2√π (n/(2e))^(n/2)/Γ((n+1)/2) ≥ 2√π/(√(2π) e^(1/(6n))) = √2 e^(−1/(6n)) ≥ 1.197; three sign changes around a point are impossible | true | C01, C02 |
| 5.2 | Γ(0) × {0}; truncation at a; static unit sphere | a classical flow starting at 0 meets it only in its initial slice, one starting before 0 meets Γ; restricted heat boundary is contained in the original; √(1.21 − 2nt) = 1 at t = 0.21/(2n) | true | none |
| 5.4 | F″; unit ball; half-space | (cl Fᶜ)ᶜ = int F, closure F; centred spheres of initial radius √(|q|² + 2nt) > 1 or < 1; ∂(𝓕(t)) ⊆ M(t) by closedness of 𝓕 | true | none |
| 5.5 | sphere, point, hyperplane, cone | F_t inside a sphere, a point or ∅, also at t = 0; F_t(P) ⊆ P; F_t(C) = F_t(√t C) = √t F_1(C) | true | none |
| 6.3 Check K♯ = K⁻ (repaired) | solid cylinder, s = 1, δ′(δ) < 1 | Ψ(Z) is two disjoint closed sets, each meeting B(0, 10Γ) since Ψ moves points by less than 1 and the caps lie at distance Γ; K⁻ ∩ B(p, 10Γ) convex, connected | item 4 fails, as stated | none |
| Headline 4 / 6.4 ranges | ball, cylinder, N ≥ 3 | ball: α ≤ N − 1, β ≤ 2/(N − 1); cylinder: α ≤ N − 2, β ≤ 1/(N − 2); 1/(N − 2) ≤ 2/(N − 1) iff N ≥ 3 | true | none |
| 6.4 Check, shrinking ball | γ < (N − 1)/R ≤ H_trig | the ball is not **α**-controlled (H = (N − 1)/R > γ) | hypothesis missing in the Check | C03 |
| 6.5 Check, sphere dropped at H_trig or at H_th | k = 1 | at H_trig: items 2 and 4 hold (|H| = H_trig > H_th); at H_th: no point has |H| = H_trig and |H| > H_th fails; support of the zero flow = outer flow of ∅ = ∅ | true | none |

**Sources read at their locators this round** (the 15 sampled targets; 13 of the 19 manifest sources opened). CCMS2020 §2.2–§2.9 with (2.1)–(2.6) (classical flows and heat boundary, weak set flows, items (1)–(3) of the Brakke flow, unit-regular, cyclic, convergence, shrinkers, curvature conventions, entropy); CMS2023 Definitions 1.6, 1.8, 1.10–1.12, Remarks 1.7 and 1.9, the convention before Corollary 1.23; CCMS2021 §1.3, printed pages 4–5, and Definition 1.6; Lotay–Schulze–Székelyhidi §2.2, Definitions 2.5, 2.6, 2.8, (2.1), Remark 2.9; Chodosh–Daniels-Holgate–Schulze §2.1, §2.3, §2.5 with (2.2)–(2.3), §2.7; CHHW Definitions 1.1, 1.3, 1.4, 1.16, (7) with footnote 3, §1.1, §2 with (33)–(36) and footnote 13, printed page 22; Lee–Zhu, the cylinders before Definition 2.3, Definitions 2.3 and 2.5, footnote 3; Hershkovits–White (non-fattening) §2, Definition 1, printed pages 2–3; Hershkovits–White (avoidance) Definition 1, Theorem 17 and the list of Definition 20, Proposition 21, Theorem 22; Haslhofer–Kleiner (surgery) Definitions 1.1, 1.3, 1.15, 1.17, Convention 1.2, Remarks 1.4 and 1.18; Daniels-Holgate Definitions 2.7, 2.14, 3.6, 3.10, 3.11, 3.17, Remark 3.2, Examples 3.20–3.22; Lahiri (B1)–(B5) and the Main Result; White (flat chains) §4.1, §4.2 with (30)–(31), §4.5; Colding–Minicozzi (0.1)–(0.3) and the tangent-flow paragraph of printed page 3; Angenent–Daskalopoulos–Sesum (1.1), Definitions 1.1–1.3; Ilmanen's lectures, printed pages 17–18. Every sampled statement is supported as written, apart from the two attributions of C02. The author flagged no locator as unverified other than Ilmanen's memoir, which is uncertified and cited by locator only.

**Duplication audit.** No roadmap on main and none of the open roadmap pull requests I could search states mean curvature flow of immersions in dimension above one, the entropy, shrinkers, expanders or translators in general dimension, Brakke flows, weak set flows, the level set flow, or noncollapsed domains (search for "Brakke flow", "mean curvature flow", "level set flow", "self-shrinker" at the open heads and on main: hits only in Varifolds, MinimalSurfaces, RiemannianGeometry and SingularRicciFlows, each a mention in a consumers or scope line or a reference title). RiemannianGeometry R4.9.6 owns curve shortening on surfaces, cited here as the case n = 1. The pinned Tau Ceti has no declaration on these objects. The only shared object is the Gaussian area (below).

Overlap check: read SingularRicciFlows, MinimalSurfaces, Varifolds (main, and Varifolds at the open revision #6212); the Gaussian area of a measure is stated in 1.5 here and in §6.3b of the open Varifolds revision, with the same conventions; on main its only statement would be this roadmap's 1.5, which names Varifolds Layer 6 as the home of the subject and keeps k = 0, which that layer excludes; nothing else shared.

**Organisation.** Layers 1–6 are named by their mathematics; the order is forced by the dependency lines (2.1 needs 1.4; 3.1 needs 1.2; 4.2 needs 1.5 and 3.2; 6.5 needs 3.6, 4.3, 4.4, 5.4). Layer 5 depends only on Layer 1 and could stand earlier; its place follows no source.

**Headline theorems.** The four statements of the Summary are made, with the same hypotheses, in 4.1 with 1.5; 2.3 with 1.4; 3.1, 3.3, 3.6, 4.3, 4.4; and 6.1, 6.2. This is a design: it has no Lean file, and this lane does not elaborate.

Downstream use: "a unit-regular cyclic integral Brakke flow 𝓜 with μ_0 = Hⁿ⌞M and λ(M) ≤ Λ has only cylindrical singular points, and the level set flow of M does not fatten" (the form of CMS2023 Definition 1.12 and Corollary 1.23, from the README's consumers), 7 clauses: integral Brakke flow → 3.1; unit-regular → 4.3 with 4.2; cyclic → 4.4; μ_0 = Hⁿ⌞M → Varifolds §2.3 and Mathlib `MeasureTheory.Measure.euclideanHausdorffMeasure`; λ(M) ≤ Λ → 1.4 on 1.5; cylindrical singular points → 3.3, 3.6, 2.3; non-fattening → 5.3, 5.5.

Downstream use: "for an **α**-controlled initial condition there is an (α, δ, H)-flow" (Haslhofer–Kleiner Theorem 1.21), 4 clauses: **α**-controlled initial condition → 6.4 with 6.1, 6.2; strong δ-necks and replacement → 6.3; (α, δ)-flow → 6.4; curvature scales and items 1–4 → 6.4.

Source independence: 18 passages compared with 13 sources (5.1, 5.2, 3.1, 3.4, 4.3, 2.1 against CCMS2020 §2; 2.1, 3.3 against CMS2023; 1.2, 2.5 against Lotay–Schulze–Székelyhidi; 2.4, 5.4, 5.5 against Chodosh–Daniels-Holgate–Schulze; 3.5 against CHHW and Daniels-Holgate; 4.4 against White; 6.4 against Haslhofer–Kleiner; 6.5 against Daniels-Holgate); no sentence shared beyond what the definitions force (longest run about 8 word-and-symbol tokens, in item 3 of the (α, δ, H)-flow of 6.4 against Haslhofer–Kleiner Definition 1.17(3), HaslhoferKleinerSurgery line 240); largest share CCMS2020, about 15 of about 110 locators; contents compared with CCMS2020 §2 (spacetime, classical flows, set flows, Brakke flows, density, unit-regular and cyclic, shrinkers, curvature conventions, entropy): independent, the layers here run smooth flows and entropy, self-similar solutions, Brakke flows, density classes, set flows, surgery.

Research link: The definitions are those in which Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025) state generic mean curvature flow, Haslhofer–Kleiner (2017) and Daniels-Holgate (2022) flows with surgery, and Choi–Haslhofer–Hershkovits–White (2022) the classification of ancient asymptotically cylindrical flows; README consumers and the sources read.

## Not verifiable

- Ilmanen's memoir (1994): uncertified, no open copy; its locators (§6, §7, 10.5, §11.3–§11.4) were read only as CCMS2020, Chodosh–Daniels-Holgate–Schulze, CHHW and White cite them.
- Lee–Zhu: the text I had is a recognised scan and is garbled in places (the display of Definition 2.3 and the cylinder list); the definition numbers, the footnote number and the sense of each item were read, not every symbol.
- Hershkovits–White (non-fattening) Proposition A3 and Theorems B5 and C10, Haslhofer–Kleiner (surgery) Corollary 1.25 and Definitions 2.2–2.4, Andrews Definition 1 and Haslhofer–Kleiner (mean convex) Definition 1.1 were not reopened this round; the first three were read through their citation in Chodosh–Daniels-Holgate–Schulze §2.3 and in the source's own introduction, the others are outside the sample and were covered by the first round.
- Elaboration: not available in this lane, and a design has no Lean file.
- Ownership against open pull requests was checked by search at the heads the roadmap search covers.

## Source issues

- **Misprint** in CHHW2022 at §2, equation (35), printed page 22: the source says the backward heat kernel has the factor 1/(4π(t₀ − t)); it should be (4π(t₀ − t))^(−n/2), as in CCMS2020 (2.1); affects nothing.
- **Misprint** in CCMS2021 at §1.3, printed page 5: the source says the generic shrinkers are indexed by j = 1, …, k; it should be j = 1, …, n, as in CMS2023 Definition 1.8(3); affects nothing.
- **Misprint** in LeeZhu2024 at the paragraph before Definition 2.3, printed page 5: the source says the cylinders run over k = 0, …, n Euclidean factors; it should be k = 0, …, n − 1, since k = n gives a sphere of radius 0; affects nothing.
- **Misprint** in HershkovitsWhite2020 at §2, before display (2), printed page 3: the source says U′ is the complement of U and takes its level set flow; it should be the closure of the complement, a closed set; affects nothing.
- **Misprint** in CDS2023 at §2.3, printed page 7: the source says F′ is the complement of F and takes its level set flow; it should be the closure of the complement; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.17(v), printed page 15: the source says item (iv) of Definition 3.11 holds with the smaller neck parameter; it should be property (4) of the neck replacement, Definition 2.19; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.11(v), printed page 14: the source says the necks of item (i) have comparable radii; it should be the necks of item (ii), since item (i) names no necks; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.11(vi), printed page 14: the source says the last flow's support is the outer flow from the initial condition of the k-th flow; it should be of the (k+1)-st flow; affects nothing.
- **Error** in DanielsHolgate2022 at Example 3.21, printed page 16: the source says the sphere that vanishes when its mean curvature reaches the thick curvature is a weak surgery flow; it should be the trigger curvature, by Definition 3.17(ii) and (iv); affects nothing.

## For the human reviewers

- **Licence.** 6.3–6.5 follow the enumerated items of Haslhofer–Kleiner Definitions 1.3, 1.17, 2.4 and Daniels-Holgate Definitions 3.6, 3.11, 3.17 item for item (`design/README.md`, sections 6.3–6.5); I judged the lists forced by the definitions.
- **Scope.** One source, Ilmanen's lectures (IlmanenLectures), is a 2026 arXiv posting of unpublished lecture notes from the 1990s; it is cited for three recorded variants in Layer 5, beside refereed sources.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3f1f97afd59d22e4e3dc21065d34c9dd4bb9cf24", "job": "REV-DESIGN-MeanCurvatureFlowDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
