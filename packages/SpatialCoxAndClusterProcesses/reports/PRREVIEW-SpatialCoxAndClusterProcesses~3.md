# Review of SpatialCoxAndClusterProcesses (pull request #3389 at 9187f92)

**Verdict:** accepted

**Summary.** Accepted: the previous round's finding (the bound g ≥ 1 where the intensity is infinite) is repaired, the new Laplace-functional criterion for mixing and the routes that use it are correct as stated, and every statement, formula and Check I recomputed came out as written; `Suggested.lean` elaborates with `sorry` as the only warning. There is one small correction and no format note, none blocking. The overlap with the open PointProcesses proposal, one licence and the ten sources that could not be read are left to the human reviewers.

## C01 — The existence bullet of 3.1 says that joint measurability of Y holds for continuous paths; for almost surely continuous paths it holds only for a version of Y

An implementer of "Existence" in 3.1 (README line 458) who assumes only almost surely continuous paths cannot prove that Y itself is jointly measurable, which the bullet asserts ("the joint measurability of Y and local finiteness hold for continuous paths") and which the definition of the director Λ = exp(Y) μ uses. Take Ω = [0, 1] with its Borel sets and Lebesgue measure, S = ℝ, a non-Borel subset V of the Cantor set, a jointly measurable Gaussian field G with continuous paths, and Y(x, ω) = G(x, ω) + 1 if x = ω ∈ V, Y = G otherwise. Each Y(x) is measurable and equals G(x) almost surely, so Y is Gaussian with almost surely continuous paths, but {Y − G = 1} is the diagonal copy of V, which is not measurable in the product.

What is true: on a measurable event of probability one on which the paths are continuous, Y is jointly measurable (continuous in x, measurable in ω, S separable metric), so Y has a jointly measurable version with the same finite-dimensional laws. The smallest change is "a version of Y is jointly measurable" in that clause, or "paths that are all continuous". The Lean statements of 3.3 already assume joint measurability separately, so no stated result changes.

## Verified sound

Previous review (at a3c4fc2), remark by remark:

- R01 (g ≥ 1 false where ρ(x)ρ(y) = ∞): repaired. The bullet of 4.2 now reads "Where 0 < ρ(x)ρ(y) < ∞, g = 1 + β/(ρρ) ≥ 1" (line 642), the Conventions add "so a statement g = 1 + … or g ≥ 1 assumes 0 < ρ(x)ρ(y) < ∞" (line 128), the Pareto instance is a negative-control Check (lines 660–665; recomputed: mean number of large points ∫ e^(−|c|/2) dc = 4, ρ ≡ ∞, β ≡ ∞, ∞ · ∞⁻¹ = 0), and the Matérn bullet of 5.4 reads "For ακ > 0 and R > 0" (line 799).
- C01 (the Laplace-functional criterion stated only inside a route): repaired. It is the bullet `mixing_iff_tendsto_laplaceFunctional` of 1.5 (line 312), stated in `Suggested.lean` (line 445), with the point-process form as a prose bullet (line 323); 3.5 cites it by name (line 583).
- C02 (the Gaussian fourth-moment identity not attributed): repaired. 2.2 names StandardDistributions §5.3 and the Tau Ceti declaration in its route and *Needs:* line (lines 398–405), the supplier contracts have a subsection for it (line 933), and the description lists it.
- N01 (the Summary states no theorem): repaired. Three theorems with hypotheses (lines 22–27), each agreeing with its layer statement (1.1, 3.3, 3.5).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsCoxOnWindows`, joint clause | n = 0; independent copy at C = {X ≤ 1}, Gamma(2, scale 1.5) | P(Λ ∈ C) both sides; 0.14430 · 0.16 = 0.02309 against 0.16 · 0.49633 = 0.07941 | clause excludes the independent model |
| 1.1 `exists_poissonPointKernel` | count on ∅; S empty | law of N(∅) is δ₀, so κ(λ) has mass 1; one point measure | sound; LP line 5752 read |
| 1.1 Laplace functional, void, identifiability | f = ∞·1_B; t = 0.7 on [0, 1]; equal intensities 3 | 2.5⁻² = 0.16; 1.755122⁻² = 0.32463; variances 3 and 7.5 | sound; LP lines 5838–5864 read |
| 1.2 product densities, `pairCorrelationOf` (sample) | ρ(x) = ∞; ρ(x) = 0 with ρ₂ = 1; Gamma a = 2 | ∞ · ∞⁻¹ = 0; convention 0, bare quotient ∞; 13.5/9 = 1.5 | sound; LP (13.10) line 5834 read |
| 1.3 second moments, variance | Λ(A) = ∞ with Λ(B) = 0; u = 1; u = x | 0 on both sides; 3 + 4.5 = 7.5; 1 + 1.125 = 2.125 | sound; LP lines 5811–5814 read |
| 1.4 thinning | p = 0 on D; ρ(x) = ∞; 0 < ρρ < ∞ | 0 on D × D; 0 both sides; ppρ₂/(ppρρ) = ρ₂/(ρρ) | sound; LP lines 6012–6021 read |
| 1.5 Laplace criterion for mixing (new) | d = 0; X · Lebesgue, Gamma(2, 1.5); converse with fixed marginals | both sides trivial on `cocompact = ⊥`; 4⁻² = 0.0625 against 0.16² = 0.0256; error ≤ ‖1_A − f‖₁‖g‖∞ + ‖1_B − g‖₁, uniform in x | sound in both directions |
| 1.5 point-process criterion, transfer of mixing (sample) | h with zeros; identity for 1 − h₁S_x h₂ | exp(∫ log h dN) bounded, forward direction direct; (1 − a) + (1 − b) − (1 − a)(1 − b) = 1 − ab | sound; extension from g ≤ 1 by analyticity and tightness |
| 1.5 Palm | size-biased Gamma | 𝔼X²/𝔼X = 13.5/3 = 4.5 = ρ g | sound; LP (13.7) line 5805 read |
| 2.1 reweighted fields (sample) | R = exp(Y − σ²/2), c = 0.45; third conjunct | e^0.45 = 1.5683; ρρ · a/(ρρ) = a for finite ρρ ≠ 0 | sound |
| 2.2 χ² | k = 0; m = (0.7, −0.4), σ = (1.1, 0.9), r = 0.6; μ = 0.5, σ² = 1, r = 0.4 | 0 = 0; 2c(c + 2mm′) = 1.188 · 0.034 = 0.0404; 2.2825/1.5625 = 1.4608 against 1.1008 | sound |
| 2.3 two-phase (sample) | p = 0.3, λ = (5, 1); C = p², C = p; minus sign | 4.84/4.84 = 1; 8.2/4.84 = 1.6942; 0.04/4.84 = 0.0083 | sound |
| 2.4 mixed Poisson (sample) | Gamma a = 2; log-normal | 1 + 1/a = 1.5; exp(σ²) | sound |
| 3.1 product densities (sample; C01) | n = 1; n = 3 with the given matrix; i < j only | e^0.7 = 2.0138; e^(0.9 + 2.25) = 23.336; factor e^1.2 = 3.3201 lost | sound; existence clause: C01 |
| 3.2 stationary form, identifiability (sample) | exponent at n; pair without r(0) = 1; sinc, σ² = 2, d = 3 | n m + n C(0)/2 + Σ_{i<j}; both give e^(μ + σ²/2), e^(σ²r); e^−0.4344 = 0.6476 in (0.5134, 0.7165) | sound |
| 3.3 stationarity iff (sample) | d = 0; Y changed on a null set | both sides hold on a point; Λ unchanged, mean not constant | continuity needed and present |
| 3.4 tilting (sample) | c = 0; mass of Q | mean m; 𝔼 e^Y = e^(m + v/2), mass 1; intensity ρ₂/ρ(x₀) | sound |
| 3.5 mixing of Gaussian fields, ergodicity (sample) | r(h) = e^−3; r ≡ 1; d = 0; point space | 1/4 + arcsin(0.049787)/(2π) = 0.257927; 1/2; trivial filter; Poisson(e^Y) count not 0–1 | sound; d ≥ 1 needed and present |
| 4.1 shot-noise moments (sample) | rate 3, Exp(1), σ = 0.4; n = 0; n = 3 | 9 + 3.6763 = 12.676323; 65.501808; one empty partition, 1 = 1 | sound; LP Proposition 12.6 lines 5138–5148 read at nᵢ = 1 |
| 4.2 product densities, g ≥ 1, Laplace functional (sample) | κ = 4, α = 3, σ = 0.15; Pareto weights | void 0.009459; variance 12 + 36 · 0.83074 = 41.907; g = 0 at ρρ = ∞, excluded | sound |
| 4.3 stationary case (sample) | G-measure κ = 2, τ = 1.5, α = −0.5, 0.4; change of variable z = y − c | 1.5 · 1.2247/2 = 0.91856; 0.3/1.17608 = 0.25508; k₀(z)k₀(z + x − y) | sound |
| 5.1 Neyman–Scott (sample) | κ = 0; α = 0; ∫kk = ∞ with ακ > 0 | 0 · (1 + ∞ · c) = 0; 0; ∞ = ∞ | sound |
| 5.2 cluster processes | one-point and double-point clusters; Bin(4, ½); Poisson(3) | Λ ⊗ Λ; 3.4 + 11.56 = 14.96; 8 + 12 · 0.83074 = 17.969 against 24.615; 0.052686; 0.030128 | sound |
| 5.3 Thomas (sample) | σ = 0, d = 0 and d ≥ 1; d = 2, σ = 0.1, h = 0.07; κ = 0 | 1 = 1; 0 = 0; 7.9577 · 0.88470 = 7.0403, g = 2.4081, 19.860 in d = 3; 0 | sound |
| 5.4 Matérn, lens | R ≤ 0; r = 0; R = 0.5, r = 0.6; κ = 5 | ∞ · 0 = 0 and 0/0 = 0; πR²; 0.463648 − 0.24 = 0.223648; 1.36683; 1.25465 | sound for ακ > 0, R > 0 as stated |

- Source locators checked against the text: 14, all in LP (Lemma 13.4, Definition 13.5, (13.3)–(13.5), p. 129; the construction, (13.7), Proposition 13.6, (13.8), p. 130; (13.10), Theorem 13.7 and its proof, (13.11), Theorem 13.8, p. 131; Theorem 13.11, p. 133; Exercises 13.4 and 13.8, pp. 134–135; Proposition 12.6, (12.15), p. 116): all agree (LP lines 5138–5148, 5752–5868, 5950, 5991–5998, 6012–6021).
- Library declarations opened at the pin: `ProbabilityTheory.IsGaussianProcess` (Mathlib/Probability/Distributions/Gaussian/IsGaussianProcess/Def.lean:30), `ProbabilityTheory.HasLaw.integral_mul_mul_mul_sub_multivariateGaussian` (TauCeti/Probability/Distributions/Gaussian/MixedMoments.lean:178), and the thirteen `#check` lines of `Suggested.lean`, all of which resolve; neither pinned library has a Poisson random measure, a Laplace functional, or Cox, shot-noise or cluster processes (searched by object).
- Cross-roadmap citations resolved on main: SpatialPointProcessFoundations §§1.1, 1.2, 2.1, 2.2, 3.2, 4.1, 4.2, 5.1, 5.2, 5.3, 6.2, 6.3, 7.1, 7.4 (§§1.2, 2.2, 4.2, 5.2, 5.3, 6.3, 7.4 read in full, with their hypotheses: no finiteness for the Poisson Laplace functional, σ-finite intensity on a countably generated space for the multivariate Mecke equation); SecondOrderRandomFields §§1.2, 1.3, 3.2; ClassicalErgodicTheory §1.3; StandardDistributions §5.3: each states what is consumed. The 23 local copies were compared mechanically with the suppliers' `Suggested.lean`: identical bodies.
- Elaboration: `Suggested.lean` elaborates with exit code 0, 38 `sorry` warnings and nothing else. All 40 theorem signatures read against the README: every hypothesis is an explicit binder, and the generality agrees. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 38 sorried theorems closes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; all four suppliers are on main; nothing changes outside the folder.
- Pull-request text: 51 headlines, 38 with a Lean name, 38 `sorry`, the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d), the four suppliers and the one Tau Ceti import all agree with the head.
- Headline theorems: the 38 Lean-named ones are stated; the 13 prose-only ones are each named in the module docstring with a reason.
- Overlap check: read SpatialPointProcessFoundations, SecondOrderRandomFields, MarkovRandomFieldsAndAutoModels, PointProcesses (open), DeterminantalPointProcesses (open), FiniteGibbsPointProcesses (open), ShotNoiseAndCampbellTheorem (open), GaussianFieldsSupremaAndExcursions (open); Cox and Poisson cluster processes are also stated by the open PointProcesses proposal, which the project does not cite, while SpatialPointProcessFoundations on main lists them as a consumer's subject outside its scope, so this roadmap owns them on those carriers; ShotNoiseAndCampbellTheorem owns a line model built from exponential gaps and disclaims shot-noise Cox processes; DeterminantalPointProcesses' pair correlation is a function of a kernel, another object; the mixing of Gaussian fields has no other owner; nothing else shared.

Source independence: 10 passages compared with 1 source (LP), none shared (longest common run 7 words, in the measurability route of the Poisson kernel); largest share MW, 21 of 83 locators in the layers; contents not compared with MW, whose text and table of contents could not be read; against LP Chapter 13 the layers are independent (only parts of Layer 1 draw on it).

Research link: Layer 3 states the product-density, stationarity and ergodicity theorems of Møller, Syversveen and Waagepetersen (1998) for log-Gaussian Cox processes; Layers 2, 4 and 5 give the pair correlations that Møller and Waagepetersen (2007) fit by minimum contrast; Layer 1 is the Cox theory of Last and Penrose (2018), Chapter 13. Rests on the README's citations and on LP as read.

## Not verifiable

- MSW (Scand. J. Statist. 1998): the sources service found no legal copy (arXiv search and the publisher's page both refused access); Theorems 1 and 3, pp. 456–460 unchecked.
- MW (Møller–Waagepetersen 2004), MW07, DVJ1, CSKM, vL, IPSS, D: no legal copy found in the previous round (publisher pages only) and none recorded since; their locators and the printed forms of CSKM (5.8) and (5.40), D (6.11) and the bound of MW §5.6.2, which the README corrects, are unchecked. The corrected values themselves were recomputed (table above).
- DVJ2 and K: paywalled, cited by locator alone; Example 12.1(c), Propositions 12.3.VI, 12.3.VII, 12.3.IX and Theorem 6.27(iv) unchecked. The statements cited from DVJ2 12.3.VI and 12.3.VII were rederived (rows of 1.5).

Automatic checks set aside as false positives: the one hit on the name of a roadmap the project does not cite is a directory name inside a file path of the external lean-MSSS repository (Prior formalization), not a mention of that roadmap.

## Source issues

- **Misprint** in LP at (1.27), printed page 6: the source says b is the scale parameter of the Gamma law whose density is proportional to x^(a−1) e^(−bx); it should be the rate parameter (the scale is 1/b), as its Laplace transform (1.28) shows; affects nothing.

## For the human reviewers

- Scope/ownership: the open PointProcesses proposal (#417) also states Cox processes (joint-law form, its Layer 9) and Poisson cluster processes (its Layer 6); this roadmap's 1.1 proves the window and joint-law forms equivalent. Which form the library treats as primary is undecided.
- Licence: `logGaussianCox_parameters_injective` is, by the README's Prior formalization section, proved again from the author's lean-MSSS repository (`MSSS/PointProcesses/Cox.lean`, commit 6826ba2); that repository's licence was not read.
- Not tested: MW has the largest share of the locators (21 of 83); its text and table of contents could not be read, so wording and arrangement were not compared with it.
- Sources: ten of the eleven cited works (all but Last–Penrose, read from an author's page) had no legal copy here; their locators, about 85% of the total, are unverified.
