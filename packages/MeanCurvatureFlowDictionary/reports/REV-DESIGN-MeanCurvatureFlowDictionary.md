<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34346#issuecomment-7707407376 -->
Review (claude) of 7dc0a99

Verdict: needs_changes

**Source independence:** 21 passages compared with 14 sources; no sentence shared beyond what the definitions force (longest run about 8 word-and-symbol tokens, "K⁺_t is obtained from K♯_t by discarding", in 6.4 against Haslhofer–Kleiner Definition 1.17); largest share CCMS2020, 15 of 122 locators; contents compared with CCMS2020 §2 (spacetime, classical flows, set flows, Brakke flows, density, unit-regular and cyclic, shrinkers, conventions, entropy): independent, the layers here run smooth flows and entropy, shrinkers, Brakke flows, density classes, set flows, surgery.

**Research link:** The definitions are those in which Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025) state generic mean curvature flow, Haslhofer–Kleiner (2017) and Daniels-Holgate (2022) flows with surgery, and Choi–Haslhofer–Hershkovits–White (2022) the classification of ancient asymptotically cylindrical flows; README consumers and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Gaussian area that the plan adds to Varifolds Layer 6 is already stated there by an open revision of Varifolds, so the plan would give Varifolds the same object twice

   The plan records one statement for a supplier (the Gaussian area `F_(x₀,t₀)` of a measure read in dimension k, with its scaling law, radial form, plane value and area-ratio bound, as a new section at the end of Varifolds Layer 6), and says of it "Not on main; it duplicates nothing there". That is true of main only. The open draft pull request #6212 (head e99547e, a revision of Varifolds among other roadmaps) adds to `TauCetiRoadmap/Varifolds/README.md` a section `### 6.3b Gaussian area` (line 1306 at that head) which defines the same `F_{x₀,t₀}(μ)` for a Borel measure on E read in dimension k, extends it to varifolds through the weight, and proves exactly the four facts: the scaling law through the dilation `μ_{x,λ}`, the radial form by `MeasureTheory.lintegral_eq_lintegral_meas_lt`, the bound `Λ/ω_k` when `μ(B_r(x₀)) ≤ Λr^k`, and the value `e^{−d²/(4t₀)}` on a k-plane at distance d (its first Check). If both merge, Varifolds Layer 6 holds the Gaussian area in two sections with two ids, and this roadmap cites the later one.

   The smallest change: drop the planned addition (the `gaps` entry of `design/plan.json`, the `gap:gaussian-area` prerequisites of 1.4, 2.3, 4.1 and 4.2, and the bullet "Planned addition, Layer 6 …" under "From TauCetiRoadmap.Varifolds") and cite `Varifolds §6.3b` in its place in 1.4, 2.3, 4.1, 4.2, the Conventions and the Dependencies of Layers 1, 2 and 4. That id is defined only by the open revision, so the description of this roadmap's pull request must name that revision as a dependency. If the author prefers not to depend on a draft, the alternative that still leaves one owner is to state the Gaussian area in 1.4 here and say there that it belongs in Varifolds Layer 6; then the revision's 6.3b and this section must be reconciled when the second of the two merges. Tested on the instance: with the citation, 4.1's bound `λ(μ) ≤ Λ/ω_n` is 6.3b's radial-form bullet verbatim in content, and the plane value used in 1.4's first Check is 6.3b's first Check.

2. **F02** (P2) In 4.2, "Θ(𝓜, X) = 0 at every X off the support" is false at the final time of a flow on an interval open at its right end

   The second API bullet of 4.2 (line 609) says that for a flow with bounded area ratios the Gaussian density vanishes at every X off the support. By 3.2 the support is a closed subset of U × I, while 4.2 defines Θ(𝓜, X) at every X = (x, t) with t − r² ∈ I for small r, which includes t = sup I when sup I ∉ I. Take the shrinking sphere of 2.2 on I = (−∞, T): it has bounded area ratios (4.1, second Check), the point (a, T) is not in U × I and so is off the support, and Θ(𝓜, (a, T), r) = F_(0,1)(Sⁿ(√(2n))) for every r, which is √(2π/e) ≈ 1.520 for n = 1. The second Check of the same section computes exactly this value for the shrinking circle `∂B_(√(−2t))`, t < 0, at X = (0, 0), so the section refutes its own bullet. An implementer would be asked to prove a false statement (the plan names it as a target, "With bounded area ratios, Θ = 0 off the support").

   The smallest change is the missing hypothesis: "Θ(𝓜, X) = 0 at every X = (x, t) with t ∈ I that is off the support". With t ∈ I, a neighbourhood `B_ε(x) × ((t − ε², t + ε²) ∩ I)` carries no mass, and the radial form with the area-ratio bound Λ gives Θ(X, r) ≤ C Λ r⁻ⁿ ∫_ε^∞ ρⁿ (ρ/(2r²)) exp(−ρ²/(4r²)) dρ → 0. On the instance above the repaired statement says nothing about (a, T), as it should. The same hypothesis goes into the plan's statement of that target.

**Summary.** The design is sound mathematics almost throughout: every sampled locator was read in the source and supports its statement, every cited supplier section and library declaration exists, and the computed Checks I recomputed are right. Two findings need a change: the Gaussian area planned as a new section of Varifolds Layer 6 is already stated, with the same four facts, by an open revision of Varifolds, and one bullet of 4.2 (density zero off the support) is false at the final time of a half-open interval, as the section's own Check on the shrinking circle shows. There are five small corrections and two format notes, none blocking.

## C01 — In 2.1, "translations do not" carry shrinkers to shrinkers is true only in general

The second API bullet of 2.1 (line 283) reads as a universal statement, and it fails for a hyperplane through 0 translated along itself and for a cylinder of 2.3 translated along its axis; the first Check of the same section has the right statement (a hyperplane is a shrinker exactly when it passes through 0). "A translation carries a shrinker to a shrinker only when it preserves it up to the equation; for example the sphere about c ≠ 0 is not one" or simply "translations need not" says what is meant.

## C02 — Three locators name a place that does not say what is attributed to it

In 1.3 (line 201) Angenent–Daskalopoulos–Sesum Definition 1.2 is cited for ancient flows; that definition is the Ancient Oval (ADS2020 line 117), and only its notation `{M_t : −∞ < t < T}` bears on 1.3: cite it as the notation used there, or cite Definition 1.3 beside it. In 2.3 (line 322) the Lee–Zhu footnote on the letter k is called footnote 2; in the text I read, footnote 2 is about the curve case (LeeZhu2024 line 131) and the footnote attached to the cylinder notation is footnote 3, on the page after Definition 2.3 (LeeZhu2024 line 218 and line 252). In 2.1 (line 272) "properly embedded" is attributed to CMS2023 Definition 1.8, which says "complete"; the properly embedded form is CCMS2021 §1.3 (CCMS2021, printed page 4).

## C03 — Two readings of a source phrase are stated as if the sources defined them

6.3 says a strong δ-neck "has curvature H_neck if s = (N − 2)/H_neck" inside a paragraph that cites Haslhofer–Kleiner Definition 2.3. Haslhofer–Kleiner use the phrase "of curvature H_neck" in Definition 1.17 without defining it, and their construction takes necks centred at boundary points with H(p) = H_neck (HaslhoferKleinerSurgery line 1023), which differs from s = (N − 2)/H_neck by a factor 1 + O(δ). Likewise item 3 of the (α, δ)-Brakke flow in 6.5 writes "δ-close in C^(⌊1/δ⌋) to 𝓜 on N_j" where Daniels-Holgate Definition 3.11(iii) says the flow "can be written as a δ-graph over" 𝓜 there. Both are reasonable choices; say, as 6.3 already does for item 4 of the replacement, that each is the roadmap's reading.

## C04 — The Check "K♯ ⊆ K⁻ for every replacement" in 6.3 restates the definition

The replacement is defined as a domain K♯ ⊆ K⁻, so the third Check of 6.3 (line 948) holds for every candidate and tests nothing. One that could fail: for the exact cylinder `D̄ᴺ⁻¹ × ℝ` with s = 1, the region removed lies in B(p, 5Γ) and contains the slab of the solid cylinder between the two caps, so K♯ has two components there.

## C05 — 1.4 reads the Gaussian area in dimension 0, which Varifolds Layer 6 excludes

1.4 defines λ(Sᵏ) for k ≥ 0 and its second Check computes λ(S⁰) = 2 from two points of ℝ with n = 0; the Conventions also allow n ≥ 0. Varifolds Layer 6 opens with "From here on 1 ≤ k ≤ N" (on main, and at the head of the open revision), so the supplier's Gaussian area does not cover k = 0. One sentence in 1.4 settles it: for n = 0 the Gaussian area is read directly as `∫ exp(−|x−x₀|²/(4t₀)) dμ`, and the cited section is used for n ≥ 1.

## N01 — "the census papers" (Layer 5 opening, Downstream consumers) is not defined; name the papers or say "the sources of this roadmap".

## N02 — "Planned addition" in the supplier contracts is a process word; it disappears with R01, and should not return in another form.

## Questions for the author

- 3.1, second API bullet: a smooth flow of properly embedded submanifolds on an interval I with a closed endpoint is, by 1.1, only continuous at that endpoint. Is the bullet meant for open I, or with F smooth up to the endpoint? I could not construct a counterexample (area would have to jump up at the endpoint), so this is a question.
- 5.5 cites Chodosh–Daniels-Holgate–Schulze §2.1 for non-fattening; that source asks for empty interior at every t ≥ 0, the text here at every t > 0. For a hypersurface the two agree; is the change intended for sets with interior?

## Verified sound

**Dependency check.** Output of the gate on the design:

    candidate: MeanCurvatureFlowDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 24 roadmaps, 103 edges, 0 problem(s)

No UPWARD or CYCLE line. All five suppliers are on main.

**Supplier citations (all resolved on main).**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | RiemannianGeometry R5a, R5a.2 | yes | yes | R5a.2: H = (tr B)/m; Check "unit two-sphere tr B = −2ν" is there |
| 1.1, 2.5 Checks | RiemannianGeometry R4.9.6, R4.9.6b | yes | yes | translator classification and grim reaper in R4.9.6a and R4.9.6b; Θ_χ in R4.9.6b |
| 1.2 | Varifolds §3.1, §3.2 | yes | yes | §3.2: `‖V_{x,λ}‖(A) = λ^{−k}‖V‖(x + λA)`, η_{x,λ}(y) = λ⁻¹(y − x) |
| 1.4 | Varifolds §2.3 | yes | yes | ‖[Σ]‖ = Hᵏ⌞Σ |
| 1.4, 2.3, 4.1, 4.2 | Varifolds Layer 6, Gaussian area | not on main | no | R01: stated as §6.3b by an open revision |
| 3.1 | Varifolds §1.3, §2.1, §2.2, §4.3, §4.4 | yes | yes | §2.2 characterisation gives "determined by its weight"; §4.4 names H_V |
| 3.4 | Varifolds §1.4 | yes | yes | `VarifoldTendsto` |
| 4.4 | Varifolds §2.2; GeometricMeasureTheory Conventions 7, 8 and §5.3 | yes | yes | `TauCeti.perimeter`, `TauCeti.reducedBoundary`; §5.3 De Giorgi |
| 1.1 Check | CalibratedGeometry §5.3 | yes | yes | minimality of special Lagrangians |
| Conventions, 6.1, 6.2 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1, §3.6 | yes | yes | §1.5: H = tr S/n, unit ball S = id; §2.1: strictly convex iff all principal curvatures positive; §3.1: `D_ρ = {ρ ≥ 0}` |

**Library declarations opened at the pins (all exist).** Tau Ceti: `TauCeti.immersionSecondFundamentalFormAt` (Geometry/Manifold/Riemannian/Immersion/SecondFundamentalForm/Norm.lean), `TauCeti.immersionMeanCurvatureVector` and `TauCeti.immersionPrincipalCurvatures` (…/Immersion/MeanCurvature.lean; the vector is `(finrank)⁻¹ •` trace, the curvatures are `Antitone`, as the Conventions say), `TauCeti.inducedRiemannianMetric`, `TauCeti.Manifold.curveVelocity`, `TauCeti.Manifold.curveCurvatureVector` (the curve-shortening hypothesis is in Geometry/RicciFlow/Curve/Shortening.lean), `TauCeti.Manifold.parabolicRescale` (`Q g(t₀ + s/Q)`, matching the Check of 1.2 with Q = λ²), `TauCeti.imInnerSymplecticForm`, `IsLagrangianMap` (Geometry/Symplectic/Lagrangian/Manifold.lean), `TauCeti.perimeter`, `TauCeti.reducedBoundary`, `TauCeti.IsRegularValue`, `TauCeti.heatKernel` (ambient-dimension exponent, as stated). Mathlib: `MeasureTheory.Measure.euclideanHausdorffMeasure`, `MeasureTheory.Measure.support`, `MeasureTheory.IsFiniteMeasureOnCompacts`, `MeasureTheory.Measure.map`, `MeasureTheory.lintegral_eq_lintegral_meas_lt`, `GaussianFourier.integral_rexp_neg_mul_sq_norm`, `Manifold.IsSmoothEmbedding`, `CovariantDerivative.leviCivitaConnection`, `gradient`, `Real.Gamma`.

**Adversarial table** (sampled targets, the four headline statements, and the targets the findings touch).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Headline 1 / 4.1: λ(μ) ≤ Λ/ω_n; R⁻ⁿμ(B_R) ≤ (4π)^(n/2) e^(1/4) λ | n-plane mult. k; Lebesgue on ℝ^N, n < N; circle | plane: ratios kω_n, radial form gives k = λ; Lebesgue: F = (4πt)^((N−n)/2) → ∞, ratios ω_N R^(N−n) → ∞; on B_R, exp(−|x−y|²/4R²) ≥ e^(−1/4); circle: π ≥ 1.520 | true | none |
| Headline 2 / 2.3: S^j(r) × ℝ^(n−j) shrinker iff r² = 2j; λ(S¹) ≥ √(2π/e), λ(S²) ≥ 4/e | j = n = 1, 2; j = 1, n = 2 | H⃗ = −(j/r²)y, x^⊥ = y, so j/r² = 1/2; F_(0,1): n = 1: 2π√2 e^(−1/2)/(2√π) = 1.5203; n = 2: 4π·4·e⁻¹/(4π) = 1.4715 | true | none |
| Headline 3 / 3.1, 3.3, 3.6, 4.3, 4.4: sphere continued by 0 | n = 1, 2; t₁ < T ≤ t₂ | both sides of Brakke = −∫f dμ_(t₁); ∫|H|²dμ_t = n²|Sⁿ|r^(n−2), integrable (n = 1: (T−t)^(−1/2)); v_n ≥ √2 e^(−1/(6n)) ≥ 1.197 > 1 via Wendel and Stirling at x = n/2; v_1 = 1.520, v_2 = 1.472 | true | none |
| Headline 4 / 6.1, 6.2: ball α ≤ n, β ≤ 2/n; cylinder α ≤ n−1, β ≤ 1/(n−1) | n = 2, 3 | ball: H = n, inner radius α/n ≤ 1, λ₁+λ₂ = 2 ≥ βn; cylinder: H = n−1, inner radius α/(n−1) ≤ 1, λ₁+λ₂ = 1 | true | none |
| 1.1 definition and Checks | sphere, grim reaper, static sphere | r′ = −n/r; extinct at 1/4 (n = 2, R = 1), averaged vector would give 1/2; grim reaper: curvature sec²/sec³ = cos x = e₂·ν | true | none |
| Conventions: domain flow ∂_tρ = |∇ρ| div(∇ρ/|∇ρ|) | ρ = R² − 2nt − |x|² | −2n on both sides; H = −div ν_in = n/R | true | none |
| 1.2 dilations | D_2 on unit circle; composition | mass 2·2π = 4π; D_(P(X₀),μ) ∘ P = R ∘ D_(X₀,λμ) checked coordinatewise; rescaled sphere radius e^(τ/2)√(2n e^(−τ)) = √(2n) | true | none |
| 1.4 entropy | two points ±1, n = 0; zero measure | sum of two Gaussians < 2, → 2 as t₀ → ∞; 0 | true | C05 (k = 0) |
| 2.1 shrinkers | sphere about c; Clifford-type torus in ℂ²; translated plane | c = 0 and r² = 2n; H⃗ = −x/2 with x normal; plane through 0 translated along itself stays a shrinker | bullet "translations do not" too strong | C01 |
| 2.5 translators | grim reaper; cΣ; plane | curvature cos x = ⟨e₂, ν⟩; velocity c⁻¹v; plane ∋ v: H⃗ = 0 = v^⊥ | true | none |
| 3.1 Checks | static circle; vanishing plane; mult. 2 and 1/2 | 0 ≤ −2π(t₂−t₁) fails; reduces to 0 ≤ ∫_P f(·,0); 2 integral, 1/2 not | true | none |
| 3.2 support | two parallel planes losing Q at t = 0 | inequality reads −∫_Q f(·,0) ≤ 0; Q × {0} in the support, not in supp(μ_t ⊗ dt) | true | none |
| 3.4 convergence | planes vanishing at 1/i | limit at t = 0 is P (0 < 1/i for all i); a.e. variant admits the flow vanishing from 0 | true, notions differ | none |
| 3.5 tangent flows | sphere continued by 0; shrinker flow | D_((a,T),λ) gives the sphere about (0,0) for every λ; √(−t)Σ fixed by D_λ | true | none |
| 4.2 density | static plane mult. k; shrinking circle on (−∞, 0) at (0,0) | k exp(−d²/4r²); √(2π/e) at a point off the support in U × I | bullet false | R02 |
| 5.2 weak set flows | Γ(0) × {0}; truncation; static unit sphere | a classical flow from time 0 meets it only in its initial slice (heat boundary); truncation keeps the property; sphere of radius √(1.21 − 2nt) hits radius 1 at t = 0.21/(2n) | true | none |
| 5.3 level set flow | point; sphere; hyperplane; ∅ | sphere through (q,t) with initial radius √(s²+2nt) ≠ |p−c|; centred sphere initial radius √(|q|²+2nt) ≠ R; 2nt < 2sd + d² for s large; flow of ∅ is ∅ | true | none |
| 5.4 outer and inner | F″ = F; unit ball; half-space | cl(F^c) regular closed with the same frontier; s + √(s²+2nt) < 1 for small s when 2nt < 1 | true | none |
| 5.5 fattening | sphere, point, cone | F_t inside a sphere, a point or ∅; F_t(C) = √t F_1(C) | true | none |
| 6.4 flows with surgery | ball of radius R | α < N−2 < N−1; 1/(N−2) ≤ 2/(N−1) iff N ≥ 3; H = (N−1)/R ≤ γ; discarded at H_trig > H_th | true | none |
| 6.5 weak flows | shrinking sphere, k = 1; two concentric spheres | dropped at H_trig satisfies items 2 and 4, dropping at H_th violates both; local interior ball → ∅ while enclosed region annulus → B̄₂ | true | C03 |

**Sources read at their locators** (15 sampled targets; 14 of the 19 manifest sources opened): CCMS2020 §2.2–§2.9 and (2.1)–(2.6); CCMS2021 printed pages 4–5 and Definition 1.6; CMS2023 Definitions 1.6, 1.8, 1.10–1.12, Remarks 1.7 and 1.9, the convention before Corollary 1.23; Lee–Zhu, the cylinder list before Definition 2.3 and Definitions 2.3, 2.5; Lotay–Schulze–Székelyhidi §2.2, Definitions 2.5, 2.6, 2.8, Remark 2.9, (2.1); CHHW Definitions 1.1, 1.3, 1.4, 1.16, (7) with footnote 3, (33), footnote 13, printed page 22; Colding–Minicozzi (0.1)–(0.3), (0.5)–(0.6) and printed page 3; Hershkovits–White (avoidance) Definitions 1–2, Theorems 17, 19 with its proof, Definition 20, Proposition 21, Theorem 22; Hershkovits–White (non-fattening) §2, Definitions 1–2, display (2); Chodosh–Daniels-Holgate–Schulze §2.1–§2.5; Ilmanen's lectures printed pages 17–18; Haslhofer–Kleiner (surgery) Definitions 1.1, 1.3, 1.15, 1.17, 2.2–2.4, Conventions 1.2, 2.1, Remarks 1.4, 1.18; Daniels-Holgate Definitions 2.7, 2.14–2.19, 3.1, 3.3, 3.6, 3.10, 3.11, 3.17, Remark 3.2, Examples 3.20–3.22 and printed page 33; ADS (1.1), Definitions 1.1–1.3; Lahiri (B1)–(B5) and Main Result; White (flat chains) §4.1, §4.2 with (30)–(31), §4.5. All support the statements as written, apart from C02 and C03. No locator was flagged by the author as unverified other than Ilmanen's memoir, which is uncertified and cited by locator only.

**Duplication audit.** No roadmap on main states mean curvature flow of immersions, the entropy, shrinkers in dimension above one, Brakke flows, weak set flows, the level set flow, or mean-convex and noncollapsed domains; the pinned Tau Ceti has no declaration on any of them. RiemannianGeometry R4.9.6 owns curve-shortening on surfaces, which the design cites as the case n = 1. The only overlap is R01. Ownership against the open roadmap pull requests was checked by search at their heads.

Overlap check: read SingularRicciFlows, MinimalSurfaces, Varifolds (main, and Varifolds at the open revision); the Gaussian area of a measure is shared with Varifolds §6.3b of the open revision, owner Varifolds (R01); nothing else shared.

**Organisation.** Layers 1–6 are named by their mathematics and their order is forced by the dependency lines (2 needs 1.4; 3 needs 1.2 and Varifolds; 4 needs 3; 6.5 needs 3.6, 4.3, 4.4, 5.4). No layer follows a source's sections.

**Headline theorems.** The four statements of the Summary are stated with the same hypotheses in 4.1, 2.3 with 1.4, 3.1/3.3/3.6/4.3/4.4, and 6.1/6.2. This is a design: there is no Lean file, and this lane does not elaborate.

Downstream use: "a unit-regular cyclic integral Brakke flow 𝓜 with μ_0 = Hⁿ⌞M and λ(M) ≤ Λ has only cylindrical singular points, and the level set flow of M does not fatten" (the form of CCMS2021 Theorem 1.7 and CMS2023 Definition 1.12, taken from the README's consumers), 7 clauses: integral Brakke flow → 3.1; unit-regular → 4.3; cyclic → 4.4; μ_0 = Hⁿ⌞M → Varifolds §2.3 and Mathlib `euclideanHausdorffMeasure`; λ(M) ≤ Λ → 1.4, resting on the Gaussian area (R01); cylindrical singular points → 3.3, 3.6, 2.3; non-fattening → 5.3, 5.5.

Downstream use: "for an **α**-controlled initial condition there is an (α, δ, H)-flow" (Haslhofer–Kleiner Theorem 1.21), 4 clauses: **α**-controlled initial condition → 6.4 with 6.1, 6.2; strong δ-necks and replacement → 6.3; (α, δ)-flow → 6.4; the three curvature scales and items 1–4 → 6.4.

Source independence: 21 passages compared with 14 sources; no sentence shared beyond what the definitions force (longest run about 8 word-and-symbol tokens, "K⁺_t is obtained from K♯_t by discarding", in 6.4 against Haslhofer–Kleiner Definition 1.17); largest share CCMS2020, 15 of 122 locators; contents compared with CCMS2020 §2 (spacetime, classical flows, set flows, Brakke flows, density, unit-regular and cyclic, shrinkers, conventions, entropy): independent, the layers here run smooth flows and entropy, shrinkers, Brakke flows, density classes, set flows, surgery.

Research link: The definitions are those in which Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025) state generic mean curvature flow, Haslhofer–Kleiner (2017) and Daniels-Holgate (2022) flows with surgery, and Choi–Haslhofer–Hershkovits–White (2022) the classification of ancient asymptotically cylindrical flows; README consumers and the sources read.

## Not verifiable

- Ilmanen's memoir (1994): uncertified, no open copy; its locators (§6, §7, 10.5, §11.3–§11.4) were checked only as CCMS2020, CDS2023, CHHW and White cite them.
- Lee–Zhu, the full wording of the footnote on the letter k: the text I had is partly garbled there; the footnote number (3) and its place were read, the sentence about other papers' use of the letter only in part.
- Elaboration: not available in this lane, and a design has no Lean file.
- Andrews Definition 1 and Haslhofer–Kleiner (mean convex) Definition 1.1 were not opened; they are cited for recorded variants only, outside the sample.

## Source issues

- **Misprint** in CCMS2021 at §1.3, printed page 5: the source says the generic shrinkers are indexed by j = 1, …, k; it should be j = 1, …, n, as in CMS2023 Definition 1.8(3); affects nothing.
- **Misprint** in LeeZhu2024 at the paragraph before Definition 2.3, printed page 5: the source says the cylinders `S^(n−k)(√(2(n−k))) × ℝ^k` run over k = 0, …, n; it should be k = 0, …, n − 1, since k = n gives a sphere of radius 0; affects nothing.
- **Misprint** in HershkovitsWhite2020 at §2, before display (2), printed page 3: the source says U′ is the complement of U and takes its level set flow; it should be the closure of the complement, a closed set; affects nothing.
- **Misprint** in CDS2023 at §2.3, printed page 7: the source says F′ is the complement of F and takes its level set flow; it should be the closure of the complement; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.17(v), printed page 15: the source says item (iv) of Definition 3.11 holds with the smaller neck parameter; it should be property (4) of Definition 2.19, the closeness to standard caps; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.11(v), printed page 14: the source says the necks of item (i) have comparable radii; it should be the necks of item (ii), since item (i) names no necks; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.11(vi), printed page 14: the source says the last flow's support is the outer flow from the initial condition of the k-th flow; it should be of the (k+1)-st flow; affects nothing.
- **Error** in DanielsHolgate2022 at Example 3.21, printed page 16: the source says the sphere that vanishes when its mean curvature reaches the thick curvature is a weak surgery flow; it should be the trigger curvature, by Definition 3.17(ii) and (iv); affects nothing.

## For the human reviewers

- **Licence.** 6.3–6.5 follow the enumerated items of Haslhofer–Kleiner Definitions 1.3, 1.17, 2.4 and Daniels-Holgate Definitions 3.11, 3.17 item for item (`design/README.md` lines 916–926, 958–976, 1021–1039); I judged the lists forced by the definitions.
- **Scope.** One source, Ilmanen's lectures (IlmanenLectures), is a 2026 arXiv posting of unpublished lecture notes from the 1990s; it is cited for three recorded variants in Layer 5, beside refereed sources.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7dc0a991fc69a2a31fa7833ef33fc4552627c008", "job": "REV-DESIGN-MeanCurvatureFlowDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
