# Review of SpatialCoxAndClusterProcesses (pull request #3389 at a3c4fc2)

**Verdict:** needs changes

**Summary.** Changes are needed on one point of mathematics: the bound g ≥ 1 for shot-noise Cox processes (4.2) is stated wherever ρ(x)ρ(y) > 0, but with the roadmap's own pair correlation in `ℝ≥0∞` it fails where ρ(x)ρ(y) = ∞, which a shot-noise Cox process with weights of infinite mean realises; one clause repairs it. The previous round's finding, corrections and notes are all repaired, every other statement, formula and Check I recomputed came out as written, and `Suggested.lean` elaborates with `sorry` as the only warning. There are two small corrections and one format note, none blocking; the overlap with the open PointProcesses proposal, a licence and the ten unread sources are left to the human reviewers.

## R01 (P2) — The bound g ≥ 1 of 4.2 fails where the intensity is infinite: there the roadmap's pair correlation is 0, not 1 + β/(ρρ)

An implementer who states "Pair correlation at least one" (README line 602) with `pairCorrelationOf` and the hypothesis ρ(x)ρ(y) > 0 cannot prove it. The Conventions put densities in `ℝ≥0∞`, and `pairCorrelationOf ρ ρ₂ x y` is ρ₂(x, y)/(ρ(x)ρ(y)) whenever ρ(x)ρ(y) ≠ 0. At ρ(x) = ∞ the second product density ρ(x)ρ(y) + β(x, y) is ∞ as well, and ∞/∞ = ∞ · ∞⁻¹ = 0 in `ℝ≥0∞`; so g(x, y) = 0, while 1 + β/(ρρ) = 1 for finite β.

The case occurs. On ℝ take ζ = Lebesgue ⊗ χ with χ(dγ) = ½ γ^(−3/2) dγ on [1, ∞), a probability measure with ∫ γ dχ = ∞, and k(c, x) the standard Gaussian density at x − c. Since P(γ > e^n) = e^(−n/2) is summable, almost surely all but finitely many weights satisfy γ ≤ e^|c|, and the Gaussian tails make Z locally bounded: Λ is locally finite, the hypotheses of `isProductDensity_shotNoiseCox` hold, ρ ≡ ∞ and g ≡ 0. (The 4.3 formula gives the same: both product densities are ∞.)

The smallest change is the clause "where 0 < ρ(x)ρ(y) < ∞" in that bullet, with this instance as a negative-control Check; the Conventions line on `pairCorrelationOf` could add that the value is 0 where ρ(x)ρ(y) = ∞. The Matérn cluster bullet of 5.4 (line 751) has the mirror case: g(h) = 1 + |B(0, R) ∩ B(h, R)|/(κ|B(0, R)|²) needs ακ > 0, since at α = 0 or κ = 0 the intensity is 0 and the convention gives g = 0.

## C01 — The Laplace-functional criterion for mixing is used by 1.5 and by 3.5 but is stated only inside the route of 1.5

The route of 3.5 ends its Riemann-sum step with "which is mixing of Λ (DVJ2 Proposition 12.3.VI(a)(iii), p. 210)" (line 543): convergence of the joint Laplace functionals `L[g₁ + S_x g₂] → L[g₁] L[g₂]` is taken to give the limit for all events. No bullet states that criterion, no supplier section provides it (ClassicalErgodicTheory §1.3 defines mixing by events only), and the book cited for it is not readable here; an implementer of 3.5 finds it only in the middle of the route of 1.5 (lines 302–310). It is true (the functions exp(−∫ g dΛ) span an algebra dense in L², and the extension from g ≤ 1 to bounded g goes through tightness and analyticity of the Laplace transform, as that route says). Would you make it a bullet of 1.5, for stationary random measures and for point processes, so that both routes cite a statement?

## C02 — The Gaussian fourth-moment identity of 2.2 is in the pinned Tau Ceti and belongs to StandardDistributions §5.3, which the section does not cite

The route of 2.2 rests on "Isserlis' theorem gives 𝔼[U²V²] = 𝔼U² 𝔼V² + 2c² + 4mᵤmᵥc", while its *Needs:* line names only 1.2 and `IsGaussianProcess`, and the supplier contracts say that no Tau Ceti module is used. StandardDistributions on main owns the Wick–Isserlis formula and the noncentred mixed moments (its §5.3), and the pinned Tau Ceti proves the fourth centred moment as `ProbabilityTheory.HasLaw.integral_mul_mul_mul_sub_multivariateGaussian` (`TauCeti/Probability/Distributions/Gaussian/MixedMoments.lean`, line 178). Naming StandardDistributions §5.3 in the *Needs:* line of 2.2 and under the supplier contracts tells the implementer that the identity is not to be proved again; the description's supplier list would then gain the same line.

## N01 — The opening Summary lists topics and states no theorem

A reader of the overview learns that the roadmap treats "identifiability", "stationarity" and "ergodicity" but not one statement with its hypotheses. Two or three would do, for instance: two Cox processes have the same law iff their directors do; a log-Gaussian Cox process whose field has continuous paths is stationary iff the field is second-order stationary; for d ≥ 1 it is mixing and ergodic when the stationary covariance tends to 0 at infinity.

## Questions for the author

- The README corrects four printed formulas: the sign in CSKM (5.40), the reading of CSKM (5.8), the numerator of D (6.11), and the bound of MW §5.6.2. The corrected values are right (recomputed: 1.0000 against 0.0083 in 2.3; 1.4608 against 1.1008 in 2.2; 0.6476 < 0.7165 in 3.2), but none of the three books could be opened here. Do the cited editions print them as the Checks say?

## Verified sound

Previous review (at e8de485), finding by finding:

- R01 (the two results of 3.5 absent from `Suggested.lean`): repaired. `mixing_of_isGaussianProcess` (line 620) and `mixing_and_ergodic_of_logGaussianCox` (line 632) are stated, the README bullets of 3.5 carry the names, and the module docstring no longer lists them as not stated.
- C01 (`logGaussianCox_parameters_injective` as a headline): repaired. The docstring reads "3.2, a Check rather than a target", and the statement stands under the Checks of 3.2 (README lines 462–466).
- C02 (the PointProcesses proposal described as a roadmap): repaired. "Three other roadmaps are nearest" (line 28), and the scope boundary is stated by object (lines 815–820).
- N01, N02, N03: repaired (a plain comment before the `#check` lines; "Positivity is assumed of the first variance only"; a *Needs:* line in each of 2.1–5.4).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsCoxOnWindows` (sample) | n = 0; empty window; independent copy N′ at C = {X ≤ 1}, Gamma(2, scale 1.5) | P(Λ ∈ C) both sides; Poisson(0){0} = 1; 0.1443 · 0.16 = 0.02309 vs 0.07941 | joint clause excludes the independent model |
| 1.1 `exists_poissonPointKernel` | λ = 0; count on ∅; S empty | law of count on ∅ is δ₀, so κ(λ) has mass 1; one point measure only | sound; LP Lemma 13.4, p. 129 read |
| 1.1 Laplace functional, void, identifiability | f = ∞·1_B; f = 0.7·1_[0,1]; Λ(B) = ∞; equal intensities 3 | 2.5⁻² = 0.16; 1.75512⁻² = 0.32463; `expNeg ∞ = 0`; variances 3 vs 7.5 | sound; LP (13.11), Thm 13.7, p. 131 read |
| 1.2 product densities (sample) | n = 0; mixed Poisson; ρ(x) = 0 with ρ₂ = 1 | dirac = pi over `Fin 0`; 13.5/9 = 1.5; convention 0 vs bare quotient ∞ | sound; LP (13.10), p. 131 read |
| 1.3 second moments, variance | Λ(A) = ∞ with Λ(B) = 0; signed u; u = 1, u = x | ∞·0 = 0 both sides; Var η(u) = λ(u⁺²) + λ(u⁻²); 7.5; 1 + 1.125 = 2.125 | sound; LP Prop 13.6, p. 130 read, no σ-finiteness there either |
| 1.4 thinning (sample) | p = 0 on D; ρ(x) = ∞ | g thinned = 0 on D × D; ρ₂/∞ = 0 on both sides | sound; LP Exercise 13.8, pp. 134–135 read |
| 1.5 stationarity, mixing, Palm (sample; C01) | d = 0; Gamma(2, 1.5) mixed Poisson | `cocompact (E 0) = ⊥`; 4⁻² = 0.0625 vs 0.0256; 13.5/3 = 4.5 | sound; extension to bounded g rederived; LP (13.7), p. 130 read |
| 2.1 reweighted fields | R = exp(Y − σ²/2), c = 0.45; third conjunct with ρ finite | e^0.45 = 1.5683; ρρ·ofReal(1 + C)/(ρρ) = ofReal(1 + C) | sound |
| 2.2 χ² (C02) | k = 0; expansion about the means; μ = 0.5, σ² = 1, r = 0.4 | 0 = 0; (m² + a)(m′² + b) + 2c² + 4mm′c; 2.2825/1.5625 = 1.4608 | sound |
| 2.3 two-phase (sample) | p = 0.3, λ = (5, 1); C = p², C = p; minus sign | 4.84/4.84 = 1; 8.2/4.84 = 1.6942; 0.04/4.84 = 0.0083 | sound |
| 2.4 mixed Poisson (sample) | Gamma a = 2; log-normal | 1 + 1/a = 1.5; exp(σ²); Jensen equality iff constant | sound |
| 3.1 LGCP densities (sample) | n = 1; n = 3 with the given matrix; i < j only | e^0.7 = 2.0138; e^(0.9 + 2.25) = 23.336; factor e^1.2 = 3.3201 lost | sound |
| 3.2 stationary form, identifiability (sample) | n = 3; pair without r(0) = 1; sinc, σ² = 2, d = 3; μ not locally finite | n m + n C(0)/2 + Σ_{i<j}; both give μ + σ²/2 and σ²r; e^−0.4344 = 0.6476 in (0.5134, 0.7165) | sound; sampling step works piecewise on sets of finite μ-mass |
| 3.3 stationarity iff (sample) | d = 0; Y plus a function on a null set | both sides hold on a point; Λ unchanged, mean not constant | continuity hypothesis needed and present |
| 3.4 tilting (sample) | c = 0; mass of Q | 𝔼 e^Y = e^(m + v/2), mass 1; mean shift c(·, t₀); intensity ρ₂/ρ(x₀) | sound |
| 3.5 mixing and ergodicity (sample) | r(h) = e^−3; r ≡ 1; d = 0; invariant A | 0.257927; 1/2; trivial filter; P(A) = P(A)² gives 0 or 1 | sound; the approximation error is uniform in x by stationarity |
| 4.1 shot-noise moments | rate 3, Exp(1), σ = 0.4; n = 0; ζ not σ-finite in the first moment | 12.676323; three-point 65.501808; one empty `Finpartition`, 1 = 1; intensity = ζ by the infinite clause | sound; LP Prop 12.6, p. 116 read at nᵢ = 1 |
| 4.2 product densities, Laplace functional (sample) | κ = 4, α = 3, σ = 0.15 on [0, 1] | void 0.009459; variance 12 + 36 · 0.83074 = 41.907 | sound |
| 4.2 g ≥ 1 (sample; R01) | ρ(x) = ∞ from Pareto(1/2) weights | ρ₂ = ∞, ∞/∞ = 0 in `ℝ≥0∞`; claimed ≥ 1 | false at ρρ = ∞: R01 |
| 4.3 stationary case | G-measure κ = 2, τ = 1.5, α = −0.5, 0.4; ∫γ² dχ = 0 with ∫k₀k₀ = ∞ | 0.91856; 0.25508; 0 · ∞ = 0 = β | sound |
| 5.1 Neyman–Scott (sample) | κ = 0; α = 0; ∫kk = ∞ | 0 · (1 + ∞ · c) = 0; 0; (ακ)² · ∞ = ∞ = α²κ · ∞ | sound |
| 5.2 cluster processes (sample) | one-point and double-point clusters; Bin(4, ½); Poisson(3); Λ = ∞·δ_a | Λ ⊗ Λ; 3.4 + 11.56 = 14.96; 17.9689 against 24.615; 0.052686; 0.030128; both sides 0 or 1 | sound; non-s-finite Λ gives the junk intensity 0, excluded by the hypotheses |
| 5.3 Thomas | σ = 0, d = 0 and d ≥ 1; d = 2, σ = 0.1, h = 0.07; κ = 0 | 1 = 1; 0 = 0; 7.0403, g = 2.4081, 19.860 in d = 3; 0 · (1 + x/0) = 0 | sound |
| 5.4 Matérn, lens (sample; R01) | R ≤ 0; r = 0; R = 0.5, r = 0.6; ακ = 0 | ∞ · 0 = 0 and 0/0 = 0; πR²; 0.223648; 1.36683; g = 0 by convention | sound for ακ > 0; see R01 |

- Source locators checked against the text: 16, all in LP (Lemma 13.4, Definition 13.5, (13.3)–(13.5), p. 129; the construction, (13.7), Proposition 13.6, (13.8), p. 130; (13.10), Theorem 13.7, (13.11), Theorem 13.8, p. 131; Theorem 13.11, p. 133; Exercises 13.4 and 13.8, pp. 134–135; Proposition 12.6, (12.15), p. 116): all agree (LP lines 5138–5148, 5750–5864, 5950–5953, 5991–5998, 6012–6021).
- Library declarations opened at the pin: `ProbabilityTheory.IsGaussianProcess` (Mathlib/Probability/Distributions/Gaussian/IsGaussianProcess/Def.lean:30), `ErgodicVAdd` (Mathlib/Dynamics/Ergodic/Action/Basic.lean:31), `mgf_gaussianReal` (Mathlib/Probability/Distributions/Gaussian/Real.lean:490), `EuclideanSpace.volume_ball` (Mathlib/MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean:308), the Tau Ceti fourth-moment theorem of C02; neither pinned library has a Poisson random measure, a Laplace functional, or Cox, shot-noise or cluster processes.
- Cross-roadmap citations resolved on main: SpatialPointProcessFoundations §§1.1, 1.2, 2.1, 2.2, 3.2, 4.2, 5.1, 5.2, 5.3, 6.2, 6.3, 7.1, 7.4; SecondOrderRandomFields §§1.2, 1.3, 3.2; ClassicalErgodicTheory §1.3: each exists and states what is consumed, with the hypotheses used here (σ-finite intensity on a countably generated space for the multivariate Mecke equation; no finiteness for the Poisson Laplace functional). The local copies were compared with the suppliers' `Suggested.lean`: identical bodies.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (37). `#check @name` for all 64 declarations on a copy: every signature keeps its hypotheses (`IsProbabilityMeasure P`, `SigmaFinite`, `SFinite`, `IsMarkovKernel`, the standing assumptions on `S`); nothing differs from the README. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 37 sorried theorems closes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; the three suppliers are on main; nothing changes outside the folder.
- Pull-request text: 49 headlines, 37 with a Lean name, 37 `sorry`, the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d), the supplier list and the statement that the open proposal is not named all agree with the head.
- Headline theorems: all those of the README that carry a name are stated; the twelve prose-only ones are named in the module docstring with a reason each.
- Overlap check: read SpatialPointProcessFoundations, SecondOrderRandomFields, PointProcesses (open), DeterminantalPointProcesses (open), FiniteGibbsPointProcesses (open), ShotNoiseAndCampbellTheorem (open), GaussianFieldsSupremaAndExcursions (open); Cox and Poisson cluster processes are also stated by the open PointProcesses proposal, which the project does not cite, while SpatialPointProcessFoundations on main lists them as a consumer's subject outside its scope, so this roadmap owns them on those carriers; ShotNoiseAndCampbellTheorem owns a line model from exponential gaps and disclaims shot-noise Cox processes; DeterminantalPointProcesses' `pairCorrelation` is a function of a kernel, another object; the mixing of Gaussian fields has no other owner; nothing else shared.

Source independence: 9 passages compared with 1 source (LP), none shared (longest common run 7 words, in the measurability route of the Poisson kernel); largest share MW, 29 of 104 locators; contents not compared with MW, whose text and table of contents could not be read; against LP Chapter 13 the layers are independent (only parts of Layer 1 draw on it).

Research link: Layer 3 states the product-density, stationarity and ergodicity theorems of Møller, Syversveen and Waagepetersen (1998) for log-Gaussian Cox processes; Layers 2, 4 and 5 give the pair correlations that Møller and Waagepetersen (2007) fit by minimum contrast; Layer 1 is the Cox theory of Last and Penrose (2018), Chapter 13. Rests on the README's citations and on LP as read.

## Not verifiable

- MW (Møller–Waagepetersen 2004): no legal copy (publisher page only); all MW locators and the printed bound of §5.6.2 unchecked.
- MSW (Scand. J. Statist. 1998): publisher page refused access; Theorems 1 and 3, pp. 456–460 unchecked.
- MW07 (Scand. J. Statist. 2007): publisher page refused access; (11)–(13), pp. 650–652 unchecked.
- DVJ1: paywalled publisher; Proposition 6.2.II, Definition 6.3.I, Proposition 6.3.III unchecked.
- DVJ2: paywalled, cited by locator alone; Example 12.1(c), Propositions 12.3.VI, 12.3.VII, 12.3.IX unchecked.
- K (Kallenberg 2017): paywalled, cited by locator alone; Theorem 6.27(iv), p. 243 unchecked.
- CSKM: publisher page refused access; all locators and the printed forms of (5.8) and (5.40) unchecked.
- vL, IPSS, D: no legal copy (publisher pages only); their locators and the printed numerator of D (6.11) unchecked.

Automatic checks set aside as false positives: the one hit on the name of a roadmap the project does not cite is a directory name inside a file path of the external lean-MSSS repository (Prior formalization), not a mention of that roadmap.

## Source issues

- **Misprint** in LP at (1.27), printed page 6: the source says b is the scale parameter of the Gamma law whose density is proportional to x^(a−1) e^(−bx); it should be the rate parameter (the scale is 1/b), as its Laplace transform (1.28) shows; affects nothing.

## For the human reviewers

- Scope/ownership: the open PointProcesses proposal (#417) also states Cox processes (joint-law form, its Layer 9) and Poisson cluster processes (its Layer 6); this roadmap's 1.1 proves the two Cox forms equivalent. Which form the library treats as primary is undecided.
- Licence: `logGaussianCox_parameters_injective` is, by the README's Prior formalization section, proved again from the author's lean-MSSS repository (`MSSS/PointProcesses/Cox.lean`, commit 6826ba2); that repository's licence was not read.
- Not tested: MW has the largest share of the locators (29 of 104); its text and table of contents could not be read, so wording and arrangement were not compared with it.
- Sources: ten of the eleven cited works (all but Last–Penrose, read from an author's page) had no legal copy here; their locators, about 85% of the total, are unverified.
