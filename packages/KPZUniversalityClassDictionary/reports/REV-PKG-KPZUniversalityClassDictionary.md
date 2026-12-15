<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35062#issuecomment-7731584703 -->
Review (claude) of 5caf7ec

Verdict: needs_changes

**Source independence:** 24 passages compared with 12 sources, none shared beyond what the mathematics forces (the three conditions of the directed landscape, the two conditions of the Airy sheet, short definitions); largest share BCY, 20 of 149 locators; contents compared with BCY (its sections 1.4, 1.5, 4.1–4.3 as read): independent, no run of layers follows any source's sections.

**Research link:** The layers are the definitions in which CH14, DOV (2022), Dau23, DDV, AH21/AH23, QRV, BCY, AKQ and ACQ state their main theorems (existence and Brownian Gibbs property of the Airy line ensemble, the directed landscape, its 27 geodesic networks and large deviations, open-KPZ stationary measures, the crossover law); README consumers list and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 1.1 that "on a compact Λ the condition is open" is false when Σ is infinite

   A reader who relies on this sentence would treat the strictly ordered configurations of the Airy line ensemble on a compact window as an open set, for instance to get measurability or positivity of an event for free; the section's own bullet claims only that the set is Borel, and that is all that is true in general. In the third Check of 1.1 (line 141), after the two-curve example on Λ = ℝ, the text says "On a compact Λ the condition is open." Take Σ = ℤ≥1, Λ = [0, 1] and L_i ≡ −i, which is strictly ordered. A basic neighbourhood of L in the compact-open topology of C(Σ × Λ, ℝ) constrains the configuration only on a compact subset of Σ × Λ, hence on finitely many curves, say those with i ≤ N. The configuration that agrees with L for i ≤ N and has L_(N+1) = L_(N+2) ≡ −(N + 1) lies in that neighbourhood and is not strictly ordered. So no neighbourhood of L consists of strictly ordered configurations, and the set is not open.

   The smallest repair is to add the missing hypothesis: "On a compact Λ with Σ finite the condition is open." This is true (finitely many continuous functions L_i − L_j, each with a positive minimum on the compact Λ), it is exactly what 2.1 uses for the non-crossing event of k curves on [a, b], and on the instance above it no longer claims anything. The instance itself would make a good negative control next to it.

**Summary.** The package needs one change: a Check in 1.1 asserts that strict ordering is an open condition on a compact time interval, which is false for the infinitely many curves the same section allows. Everything else I recomputed or opened holds: the twelve `sorry`'d theorems of `Suggested.lean` are true as far as I could test them, the file elaborates with `sorry` as its only warning, the sampled locators agree with the sources, every supplier section and library declaration cited exists where it is cited, and the supplier addition (StochasticCalculus §8.4) is correctly placed and its route checks out. There are three small corrections and two format notes, none blocking.

## C01 — The supplier contract locates the scope note on non-Hermitian kernels in DeterminantalPointProcesses §2.1; it stands in that roadmap's scope section, and says such kernels are excluded

Under "From TauCetiRoadmap.DeterminantalPointProcesses" (line 1323) the contract reads "§2.1 (the count form of the definition, with its scope note on non-Hermitian kernels)". On main, §2.1 of DeterminantalPointProcesses carries no such note; the sentence is in its scope and ownership section ("Non-Hermitian kernels, which occur for space-time processes, are excluded"). What this roadmap uses is sound: the definition `TauCeti.IsDeterminantal` (file `TauCeti/Probability/Determinantal/PointProcess.lean`) takes an arbitrary measurable kernel with almost everywhere nonnegative determinants and no Hermitian hypothesis, and the Check of 1.2 already says that only the count form is used. The contract line would be accurate as "§2.1 (the count form of the definition; that roadmap's scope section excludes the theory of non-Hermitian kernels, none of which is used here)".

## C02 — In 5.3 Gaussian integration by parts is attributed to WienerChaosAndMalliavinCalculus §4.3, which is the chain rule; and a bounded C¹ test functional is called a smooth cylinder functional

In the route of the product theorem (line 718) and in the Check on the divergence (line 741) the integration by parts formula is cited as §4.3. On main, the formula `E⟪DF, h⟫ = E[F W(h)]` for smooth cylinder functionals and its product version are in §4.1, its extension to 𝔻¹,² is in §4.2, and §4.3 is the chain rule. The `*Needs:*` line lists §§4.1–4.3, so nothing is unowned; only the inline pointers mislead. In the same Check, "each test functional is a smooth cylinder functional" is not quite what the supplier provides: its smooth cylinder functionals are built from smooth functions of polynomial growth, while a test functional here is bounded and C¹ with bounded gradient. It lies in 𝔻¹,² with derivative Σ_j ∂_jF e_j by the chain rule of §4.3 applied to the W(e_j), and the divergence of §5.1 is tested against all of 𝔻¹,², so the conclusion stands. Suggested wording: cite §4.1–§4.2 for integration by parts, and say "each test functional lies in 𝔻¹,² with derivative Σ_j ∂_jF e_j, by the chain rule (§4.3)".

## C03 — The summary's clause "which for space-time white noise is the Walsh integral of F·h" is not stated in `Suggested.lean`, and its module docstring does not say so

The fourth headline of the summary ends with the agreement with the Walsh integral. `isSkorokhodIntegral_mul` states the value F·W(h) of the Skorokhod integral; it does not mention the Walsh integral, which has no carrier in the file (the definition of 5.2, with its filtration, elementary integrands and two limits in probability, is a README target). The module docstring and the theorem's docstring both describe the theorem as "the agreement with the Walsh integral of README 5.2", which reads as if that clause were stated. One sentence in the list "Not statable at the pins" would settle it: the identification of F·W(h) with the Walsh integral of F·h needs the Walsh integral of 5.2, which the file does not define.

## N01 — The new unit StochasticCalculus §8.4 rests on §6.1 and §6.2, while Layer 8's Dependencies name only Layers 1 and 3

No cycle arises (Layer 6 needs Layers 0–5 and Layer 8 comes later), and the unit's own `*Needs:*` line is complete. A sentence appended to Layer 8's Dependencies naming §§6.1–6.2 for §8.4 would keep that paragraph true; the rule for additions allows it.

## N02 — The test class of 5.3 (bounded C¹ with bounded gradient) is cited as QRV Definition 8, which asks only for differentiable F with bounded gradient

The two classes give the same integral (QRV Remark 9 reduces to smooth compactly supported F). A half sentence saying that the C¹ class is used and why it is equivalent would stop a reader comparing the two texts from suspecting a narrowing.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1 | yes, "1.1 Definitions and Maclaurin series" | yes | Ai; `Real.airyAi` at the pin |
| 1.2 | SpecialFunctionsAiry §3.4 | yes, "3.4 Oscillatory and rotated expansions" | yes | boundedness of Ai on (−∞, 0] follows from the expansion |
| 1.2 | SpecialFunctionsAiry §3.6 | yes, "3.6 Consequences on the real line" | yes | tail bound `0 < Ai(x) ≤ Ai(0) e^{−(2/3)x^{3/2}}` |
| 1.2 | SpecialFunctionsAiry §8.5 | yes, "8.5 The Airy kernel" | yes | `K_Ai(x, y) = ∫₀^∞ Ai(x+t)Ai(y+t) dt`, exponential bounds |
| 1.2 | DeterminantalPointProcesses §1.1 | yes, "1.1 Hadamard's inequality" | yes | for positive semidefinite kernels; K_Ai is one |
| 1.2 | DeterminantalPointProcesses §2.1 | yes, "2.1 The definition" | yes | count form; the scope note is elsewhere (C01) |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | `PointMeasure`, counts |
| 1.2 | RandomMatrices §8.4 | yes, "8.4 Bulk and edge limits" | yes | F₂ = det(I − K_Ai), Fredholm series, `∫_s^∞ K_Ai(x,x) dx < ∞` |
| 2.1 | StochasticCalculus §1.4 | yes, "1.4 transformations" | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes, "6.2 reflection and one-dimensional exits" | yes | `P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a)`; used in a Check |
| 2.1 | StochasticCalculus Layer 8 | yes | yes | Cameron–Martin density |
| 2.1 | StochasticCalculus §8.4 | the package's addition; 8.4 is the next free id of Layer 8 on main (8.1–8.3 exist) | yes | full support; reviewed below |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | `IsIsonormal`, existence |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | Chentsov modification; filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measure, Brownian integral |
| 5.3 | WienerChaosAndMalliavinCalculus §§4.1–4.3 | yes | yes | integration by parts is §4.1–4.2, chain rule §4.3 (C02) |
| 5.3 | WienerChaosAndMalliavinCalculus §5.1 | yes, "5.1 Definition and domain" | yes | divergence tested against 𝔻¹,²; uniqueness under generation |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener space; Cameron–Martin |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law |
| addition §8.4 | StochasticCalculus §1.2, §1.4, §6.1, §6.2, §8.2, §8.3 | yes, all six | yes | Wiener measure on `C(ℝ≥0, ℝ)`; bridge; restart (strong Markov, used at deterministic times); reflection; positive density for Cameron–Martin shifts; polygonal interpolation |

Dependency check output: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. All seven suppliers are on main. No `gap:` token or "must provide" line anywhere in the package; the one planned gap has its record in `additions.json`.

## The supplier addition (StochasticCalculus §8.4, full support of Wiener measure)

It belongs to StochasticCalculus and to Layer 8: the statement is about Wiener measure alone and its route is the Cameron–Martin density. It is stated in the supplier's generality (any probability measure on `C(ℝ≥0, ℝ)` whose coordinate process is `IsBrownianReal`, any open set meeting the paths from 0), not shaped by this consumer. I found no statement of it in StochasticCalculus on main (no "full support", "support of Wiener", "small ball" or tube statement), none in the pinned Tau Ceti Brownian-motion folder, and none in the open roadmaps. The heading takes the form of `### 8.3 constructive proof dictionary` and the id 8.4 is free. It has no source line and derives its statement from the cited sections; I recomputed the route: by reflection `P(sup_[0,δ] |B| ≥ ε/4) ≤ 4P(B_δ ≥ ε/4)`; by symmetry each sign of the end increment has at least half the remaining probability; from a grid position p with |p| < ε/2 an increment of the opposite sign and size < ε/4 lands in (−ε/2, ε/2) and stays within 3ε/4 in between; so the tube has probability at least `(½(1 − 4P(B_δ ≥ ε/4)))^⌈T/δ⌉`. Its numerical Check: δ = 1/16 gives `B_δ ≥ 1/4` iff `N ≥ 1`, 0.1587, times 4 is 0.635, and (½ · 0.365)^16 > 0. The Lean declaration elaborates on its own (`sorry` the only warning) and no declaration named `brownian_fullSupport` exists in the supplier's `Suggested.lean`. No record line, no gap wording. One format note (N01).

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check, ordering open on compact Λ | Σ = ℤ≥1, Λ = [0,1], L_i = −i; neighbour with L_(N+1) = L_(N+2) | neighbour agrees with L on curves ≤ N, is unordered | false for infinite Σ; true for finite Σ | R01 |
| 1.1 Check, not open on ℝ | L₁⁽ⁿ⁾ at \|t\| = n + 1 | 1/(1 + (n+1)²) − 1 < 0 | true | none |
| 1.2 kernel, s < t bound and blow-up | ∫_(−∞)^0 e^(u(t−s)) du; ∫₀^∞ e^(−vδ)/(2π√v) dv | 1/(t−s); Γ(½)/(2π√δ) = (4πδ)^(−1/2) | both as stated | none |
| 1.2 transpose convention (PS02 (4.8)) | PS kernel for y > y′ after λ → −w | −∫_(−∞)^0 e^(w(y−y′)) Ai Ai = K(t, ·; s, ·) with t < s | transpose, as stated | none |
| 1.2 one-point law, Lean `measure_le` | P = 0; m = 0 in `isDeterminantal`; k = 0 term of `tracyWidomCDF` | n = 0 of `lintegral_factorialCountMoment` gives P(univ) = 1, so P = 0 is excluded; k = 0 term is 1 | not vacuous, no junk case | none |
| 1.2 laws of R₁, ℒ₁ | P(2^(−1/2)(A₁ − t²) ≤ s) | F₂(√2 s + t²); R₁: F₂(s + t²) | as stated | none |
| 1.2 Check, 2 × 2 determinant | off-diagonal product for s ≠ t | positive × negative < 0, so det > K_Ai(x,x)² > 0 | true | none |
| 2.1 `avoidingAcceptance_pos` | k = 0; k = 1 with f ≡ +∞, g ≡ −1; g ≡ 0 touching; barriers ±∞ on parts | k = 0: event is univ, measure 1; 1 − e^(−2) = 0.865; touching violates `ha`; `hgf` forces f ≠ ⊥, g ≠ ⊤ | true; hypotheses needed | none |
| 2.1 `bridgePath` variance | time t | θ(b−a)·u(1−u) with u = (t−a)/(b−a) = θ(t−a)(b−t)/(b−a) | matches the Check | none |
| 2.1 scaling | c = √2 | rate θ ↦ c²θ = 2θ; √2 ℒ = R | consistent with Conventions | none |
| 2.2 Checks | rate-2 motion at ½ given 0 at 0 and 1; deterministic pair | variance 2·¼ = ½ ≠ ¼; Dirac versus positive variance | true | none |
| 3.1 `isNegativeDirectedMetric_dirichletMetric` | p = q; p ≠ q = r; p = r ≠ q; back in time; chain (0,0),(1,1),(2,2); q = (0,1); r = (5,½) | 0; equality; one leg ⊥; ⊥; −2 = −1 − 1; −4 < −2; −50 | true; Checks true | none |
| 3.1 E finer than compact convergence | f_n(r) = max(0, 1 − nr) | subadditive (nonincreasing, ≥ 0); sup f_n(t − s) = 1 on a bounded set | true | none |
| 3.2 last passage | k = ℓ; f_i = c_i t; (2t, t) and (t, 2t); three lines 0, 0, 2t; two Brownian lines | f_k(y) − f_k(x); (y−x) max c_i; 1 + t₁ ≤ 2 at t₁ = 1 and 2 − t₁ ≤ 2 at t₁ = 0; 2 with t₃ = t₂ = t₁ = 0; E max = √(t/π) | true | none |
| 4.1 Airy sheet | (S_σ)_τ; one-point law; x = 2, k = 4 | τσS(x/(σ²τ²), ·); S(x,y) ~ A₁(y−x) − (y−x)²; −√(4/4) = −1 | true | none |
| 4.2 one-point law and rescalings | scale σ = (t−s)^(1/3); ε and q applied to d; skew at x = y = t = 0, s = c = 1 | σT − (y−x)²/σ³; d fixed by both; DOV form gives L(0,0;1,1) + 1 ~ F₂, Dau23's printed form gives −1 | true; the slip in Dau23 is real | none |
| 4.3 `isGeodesic_dirichletMetric_iff` | affine path; π = r² on [0,1]; one-point partition off the segment; discontinuous π; s ≥ t | every sum = d(p;q); −(4n²−1)/(3n²) ↓ −4/3 < −1; strict Cauchy–Schwarz; statement needs no continuity; `hst` excludes the empty infimum ⊤ | true in both directions | none |
| 4.3 negative control | e = t − s | every partition sum is t − s | every path a geodesic | none |
| 5.1 Checks | covariance at r = 1, r′ = 3; dyadic sums | min(1,3)·1 = 1; mean 2^(n/2)√(2/π), variance 1 − 2/π | true | none |
| 5.2 Check | ∫ M dM | ½(M₁² − 1): mean 0, variance 2/4 = ½ = ∫₀¹ r dr | true | none |
| 5.3 `IsSkorokhodIntegral.ae_eq` | S′ = S + Y, Y centred independent of W | excluded by `Measurable[isonormalSigma W]`; `HilbertBasis ℕ` forces H complete, infinite-dimensional; isonormal forces P a probability measure | true | none |
| 5.3 `isSkorokhodIntegral_mul` | h = 0; K = 0, F ≡ 1; F = W(h) (not orthogonal); K not closed | 0 = 0; Stein: E[W(g)Φ] = Σ⟨g,e_j⟩E ∂_jΦ; Wick square W(h)² − 1 ≠ W(h)², excluded by h ∈ Kᗮ; Kᗮ = (closure K)ᗮ and W(h) independent of the noise on K | true | none |
| 6.1 Robin form and coercivity | u = e^(cx); trace inequality | q(u,w) = −c²⟨u,w⟩ iff μ = ν = c; \|u(x)\|² ≤ ‖u‖²/L + 2‖u‖‖u′‖; q + c‖·‖² ≥ ½‖u‖²_H¹ | true | none |
| 6.1 `tendstoUniformlyOn_robinHeatKernel` | negative eigenvalue −c² on [t₁, ∞); arbitrary enumeration; L ≤ 0 | finitely many λ_n < Λ, tail has λ_n ≥ 0 so e^(−λt/2) ≤ e^(−λt₁/2); absolute convergence; no eigenbasis exists (L² is zero) | true | none |
| 6.1 exponential eigenfunction, Lean and README | μ = ν = c; c = 0; ν = −c | eigenvalue −c², factor e^(c²t/2); mass 1; ce^(cL) ≠ −ce^(cL) | true | none |
| 6.1/Conventions heat kernel | g₁(0); `TauCeti.heatKernel 1 0` | (2π)^(−1/2) = 0.399; (4π)^(−1/2) = 0.282; `heatKernel (t/2)` = g_t | true | none |
| 7.1 second-moment classes | δ_x datum | E Z² ≥ g_(κr)(0)² = (2πκr)^(−1), unbounded | true | none |
| 7.2 planar kernel | variances αt, t | (2πt√α)^(−1) exp(−z₁²/(2αt) − z₂²/(2t)) | true | none |
| 8.1 Hopf–Cole | Z = exp(λh/κ); (κ, −λ, −σ); σ = 0 with h₀ = cx | (κ/2)Z_xx + βZξ with β = λσ/κ; same Z, same β; h = cx + c²t/2 | true | none |
| 8.1 Check, data condition | h₀ = xN² | E e^(2xN²) = ∞ iff x ≥ ¼ | true | none |
| 8.2 | F_T versus F_KPZ; mean | F_T(s) = F_KPZ(T, p e^(s − T/24)); Jensen gives mean ≤ T/24 | true | none |
| 8.3 `integrable_hariyaYorWeight` | u = v = 0; u + v = 0; u = 1, v = 0; general | 1; E = e^(u²L); ≥ 1/(e^L − 1); E e^(−2v(B₁−B₂)(L)) = e^(4v²L), E e^(−2mD_s) = e^(4m²s), A^(2m) ≤ 1 + A for 0 < 2m < 1 | true | none |
| 8.3 drift form | Cameron–Martin densities | product e^(−v(B₁(L) − B₂(L))) e^(−v²L): factor e^(v²L) as in BCY (9) | true | none |
| 9.1 | β = 0; mean | bridge densities; ∏ g by independence over disjoint slabs | true | none |
| addition §8.4 | {ω(0) > 1}; ε = T = 1, δ = 1/16 | measure 0; 0.635 < 1, bound (0.1825)^16 > 0 | true | none |

## Headline theorems, padding, signatures

Headlines of the summary: the Airy one-point law (stated, `IsStationaryAiryLineEnsemble.measure_le`); positivity of avoiding bridges (stated, `avoidingAcceptance_pos`); the Robin heat kernel (stated in five theorems: existence, uniform convergence, basis independence, Chapman–Kolmogorov, exponential eigenfunction); the Skorokhod integral (uniqueness and the product value stated; agreement with the divergence named in the docstring as not statable, correctly: the pinned Tau Ceti Malliavin files are `Isonormal`, `Cylinder` and `WickPower`, with no divergence; the Walsh clause is C03); the Dirichlet metric and its geodesics (stated); the Hariya–Yor weight (stated). No statable headline is absent.

One-tactic probe on a copy of the file, all twelve theorems, with `first | rfl | simp | infer_instance | (constructor <;> simp)`: none closes. None restates a definition or mirrors a Check by reading either. No padding.

Elaboration: `lake env lean` on `packages/KPZUniversalityClassDictionary/Suggested.lean` from the content repository gives twelve `declaration uses sorry` warnings and nothing else. No `set_option`, no `lemma`, no sorry'd data, no line over 100 characters, no machine path in any file of the folder. The elaborated types of the 24 declarations were compared with the README statements; the three section variables of the Skorokhod block all occur in the types, and nothing was lost. All 24 backticked names the README gives as its own are declared; `brownian_fullSupport` is declared by the addition.

## Duplication and ownership

Library, at the pins: `Real.airyAi` (`TauCeti/Analysis/SpecialFunctions/Airy/Real.lean`), `TauCeti.IsDeterminantal` and its field `ae_det_nonneg` (`TauCeti/Probability/Determinantal/PointProcess.lean`), `TauCeti.PointMeasure`, `TauCeti.standardBrownianBridgeMeasure` (on `C(unitInterval, ℝ)`, the image of `wienerMeasure`, as the README says), `TauCeti.brownianBridgeMeasure` (on `Set.Iic T → ℝ`, the product carrier the README contrasts it with), `TauCeti.wienerMeasure`, `TauCeti.IsIsonormal`, `TauCeti.isonormalSigma`, `TauCeti.gaussianL2`, `TauCeti.exists_isIsonormal`, `TauCeti.cylinderGrad`, `TauCeti.Probability.IsFilteredPreBrownianReal`, `TauCeti.Probability.IsItoIntegral`, `TauCeti.Probability.isItoIntegral_unique`, `TauCeti.BrownianIntegrable.exists_isItoIntegral`, `TauCeti.W1p.intervalTraceL`, `TauCeti.W1p.intervalRepresentativeL`, `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv`, `TauCeti.isLipschitzDomainWith_setOf_fst_mem_Ioo`, `IsCoercive.formOperator`, `IsCoercive.exists_hilbertBasis_formOperator` (eigenvalues > −c, finitely many below every bound, as used), `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty` ((kπ/(b−a))², as used), `TauCeti.heatKernel` ((4πt)^(−n/2) e^(−‖x‖²/(4t))), `TauCeti.gaussWeierstrass`, `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`; Mathlib `ContinuousMap.measurableSpace`, `ContinuousMap.borel_eq_iSup_comap_eval`, `ProbabilityTheory.IsBrownianReal`, `ProbabilityTheory.IsPreBrownianReal`, `ProbabilityTheory.gaussianPDFReal`, `jacobiTheta₂_functional_equation`, `MeasureTheory.Filtration.predictable`, `UniformOnFun`, `MeasureTheory.Measure.tilted`. All exist. None of the twelve theorems is in the pinned libraries (no Tracy–Widom, extended Airy kernel, directed metric, Robin kernel or Skorokhod declaration there).

Roadmaps: a search of main and the open heads for the directed landscape, Brownian Gibbs, the Airy sheet, directed metrics, the Walsh integral, space-time white noise, the stochastic heat equation and the Robin heat kernel finds no other owner; the Airy line ensemble is named once, by DysonBrownianMotion, as outside its scope; Hopf–Cole once, by HamiltonJacobiAndConservationLaws, for Burgers' equation, which this README lists as a comparison. `tracyWidomCDF` is a local copy of an object RandomMatrices §8.4 owns, declared under this roadmap's own namespace and said to be a copy; a roadmap's module cannot be imported, so this is the right form. No board package on the subject appears in the index of packages. The overlap report lists no dropped id, no second copy, no other pull request changing this roadmap and no second adder of StochasticCalculus §8.4.

Overlap check: read WienerChaosAndMalliavinCalculus, DysonBrownianMotion, MalliavinSteinAndFourthMoment, StochasticCalculus; nothing shared (the divergence and the Malliavin derivative stay with WienerChaosAndMalliavinCalculus and are cited; the L¹ Skorokhod integral with a fixed basis is defined only here; Airy line ensembles are outside DysonBrownianMotion by its own scope section).

## Verified sound

- Principles: a dictionary of definitions with elementary theorems, no route-specific shortcut, no re-planned roadmap, single direction of supply, no algorithm, no copied passage found, layers named by their mathematics and ordered by their dependency lines (two independent strands; no layer is named after a source's section).
- Sources: all 14 manifest texts opened. Read at the locator and found to support the statement: CH14 Definitions 2.1–2.3 and Theorem 3.1; AH21 Definitions 2.6–2.7; AH23 Definitions 2.1–2.4, Lemma 2.5, Lemma 21.1 on p. 223 with its use of Lemma 4.8, and the abstract; PS02 (4.8)–(4.10); DOV (1), §1 pp. 3 and 5, Definitions 1.2, 1.4, 10.1, Theorem 1.3, Remark 8.1, Proposition 8.2, Lemma 10.2, Corollary 10.7; DV21 §1.3, (1.2), Example 1.6; Dau23 (1), (2), (10), (13), §1 p. 3, Definition 2.1, Lemma 2.2; DDV (1.1)–(1.3), §1, §3 p. 17, Definitions 3.1–3.2; QRV Definitions 1, 8, 10, 34, (2)–(4), (12)–(14), (18), §2.1, Proposition 12, Theorems 4–5; BCY Definition 1.7 with (8)–(10), Theorem 1.8 and the paragraph on u + v ≥ 0, L = 1, Definition 4.1 with (100)–(101) and the sentence after it; CS18 Definition 2.5, Remark 2.6, Proposition 2.7 with (2.11); AKQ (14)–(15), (18)–(19), Theorem 3.1, Definition 4.1, Lemma 4.2; ACQ (1.4)–(1.6), (1.9)–(1.13), Corollary 1.3, Proposition 1.4. The author flagged no locator as unverified.
- All 15 sampled targets (1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2, 4.3, 5.1, 5.3, 6.1, 7.2, 8.1, 8.3, 9.1) checked against these texts; no locator slip found. Every cited work is in the manifest; the README cites the arXiv versions it names, which are the versions read.
- Checks: every Check of the nineteen sections recomputed; one is false (R01), the others are true and each separates a plausible wrong variant (rate, sign at L, transpose, endpoint convention, back-in-time pairs, product versus Wick square).
- Downstream use: the Brownian Gibbs property of the parabolic Airy line ensemble at rate 2 (CH14 Theorem 3.1, named in "Outside this roadmap" and in the consumers list), 5 clauses: line ensemble → 1.1; stationary and parabolic ensembles → 1.2; avoiding law with barriers in the extended reals → 2.1; its measurability in the data → 2.1; the conditional-expectation identity → 2.2 with Mathlib `MeasureTheory.condExp`.
- Downstream use: stationarity of the Hariya–Yor law for the open KPZ equation (BCY Theorem 1.8, consumers list), 7 clauses: noise on ℝ × [0, L] with a filtration → 5.1; Walsh integral → 5.2; Robin kernel with μ = u − ½, ν = ½ − v → 6.1; mild solution with a random datum measurable at time t₀ → 7.1; Hopf–Cole solution → 8.1; stationarity notion with its second-moment class and data condition → 8.1; the law and its moments → 8.3.
- Downstream use: geodesic networks of the directed landscape (Dau23, consumers list), 5 clauses: last passage across the parabolic ensemble → 3.2 and 1.2; Airy sheet → 4.1; landscape → 4.2; length and geodesics → 4.3; network graph → 4.3 (prose definition, for finitely many geodesics).
- These three statements cannot be written in Lean against the file as it stands, by design: their carriers are README definitions and the file keeps only what its twelve theorems need. No trial statement was written beyond the probes above.

Source independence: 24 passages compared with 12 sources, none shared beyond what the mathematics forces (the three conditions of the directed landscape, the two conditions of the Airy sheet, short definitions); largest share BCY, 20 of 149 locators; contents compared with BCY (its sections 1.4, 1.5, 4.1–4.3 as read): independent, no run of layers follows any source's sections.

Research link: The layers are the definitions in which CH14, DOV (2022), Dau23, DDV, AH21/AH23, QRV, BCY, AKQ and ACQ state their main theorems (existence and Brownian Gibbs property of the Airy line ensemble, the directed landscape, its 27 geodesic networks and large deviations, open-KPZ stationary measures, the crossover law); README consumers list and the sources read.

## Not verifiable

- DQS: Definition 2.1, (2.1), (2.5), Propositions 2.5 and 2.6 were located with the right subjects, but their statements were not read in full; DV21 Definition 1.22, Dau23 Definition 2.11, QRV Lemma 25, QRV Theorems 2, 3 and 6 and AKQ §§5.1–5.2 likewise (all cited for results the README leaves outside, or for a variant of a definition read elsewhere).
- The journal data of the reference list (volumes and years, some given as 2025 and 2026) were not checked; the arXiv texts do not carry them.
- Agreement of the arXiv numbering with the journal versions was not checked; the README cites the arXiv versions by number.
- Ownership against open pull requests was checked through the search of their heads, not by reading each of them.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4, printed p. 14: the source says the skew correction is s⁻¹ times (x − y)² minus (x − y − sc)²; it should be the opposite difference, as in DOV Lemma 10.2 item 4, so that one-point laws match; affects a stated result.
- **Misprint** in ACQ2011 at (1.11), printed p. 3: the source says the integral equation for Z has a plus sign before the stochastic integral; it should be a minus sign, to agree with (1.5) and the series (1.8); affects nothing.

## For the human reviewers

- Licence and bibliography: the reference list gives journal volumes for AH21, AH23, DDV, QRV and Dau23 (some dated 2025–2026) that I could not confirm from the arXiv texts read; see the References section of `packages/KPZUniversalityClassDictionary/README.md`.
- Scope: BCY Theorem 1.8, which 8.3 serves, is proved in the source modulo its Conjecture 4.2 for general u, v (BCY2023 line 396); the README says so and keeps it outside.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5caf7ec577621d6e5d4c3bfa897d181e2470e164", "job": "REV-PKG-KPZUniversalityClassDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
