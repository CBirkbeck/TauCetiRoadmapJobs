# Review of EquivalenceOfGaussianMeasuresAndInfillAsymptotics (pull request #3450 at a64092b)

**Verdict:** needs changes

**Summary.** Changes are needed. The lattice theorem of 6.2 is false under its stated hypotheses (an explicit pair of spectral densities satisfies all of them and keeps `E₁e₁²/E₀e₁²` at least `4/3` while `c = 1`), in the README, in the opening summary and in `Suggested.lean`; and the measurability negative control of 6.1 claims a failure that does not occur for its own example. There are four small corrections and three format notes, none blocking. Zhang (2004) was read and its locators agree; Stein (1999), which carries 33 of the 52 locators, and the Handbook chapter could not be read, which is left to the human reviewers.

## R01 (P1) — The lattice theorem of 6.2 is false as stated: integrability and `f₁ → 0` at infinity do not make the alias sums `∑_{j≠0} f₁(ω + 2πj/δ)` small on bounded sets

An implementer cannot prove `lattice_misspecified_asymptotics`, and the summary's sentence that a ratio tending to `c > 0` makes "the misspecified predictor ... asymptotically optimal and its presumed error ... off by the factor `c`" promises more than is true.

Counterexample in `d = 1`. Let `g(ω) = 1/(1 + ω²)`, `Nᵢ = 4^i`, and `f₁ = max(g, sᵢ : i ≥ 1)`, where `sᵢ` equals `1/i` on the intervals of width `wᵢ = 2^{−i}/i` centred at `2πkNᵢ`, `k = 1, …, i`, and `0` elsewhere. Then `f₁ ≥ g` is bounded away from `0` on bounded sets, is integrable (`∑ᵢ i · (1/i) · wᵢ < ∞`) and tends to `0` at infinity (a point at distance `≥ 2πNᵢ − 1` meets only blocks of height `≤ 1/i`). Put `ρ(ω) = 1 + 1/(1 + ω²)` and `f₀ = f₁/ρ`: `f₀ ≤ f₁ ≤ 2f₀` and `f₁/f₀ → c = 1`. Every hypothesis of 6.2 holds (in Lean: `hf₀`, `hi₀`, `hi₁`, `hlim`, `hcomp` with `A = 1`, `B = 2`, `hbdd`, `hzero`). Take `δᵢ = 1/Nᵢ` and `H` the indicator of `Uᵢ = (−wᵢ/2, wᵢ/2)`. For `ω ∈ Uᵢ`, `ω ≠ 0`, write `S = ∑ⱼ f₁(ω + 2πjNᵢ)` (finite) and `π₀ = f₁(ω)/S`. The aliases `j = 1, …, i` each lie in a spike and contribute at least `1/i`, so `S − f₁(ω) ≥ 1 ≥ f₁(ω)` and `π₀ ≤ ½`. The error `e₁` is `1 − π₀` at `ω` and `−π₀` at every alias, and `0` over base points outside `Uᵢ`. So the integrand of `E₁e₁²` over `Uᵢ` is `Sπ₀(1 − π₀) > 0`, and that of `E₀e₁²` is at most `Sπ₀(1 − π₀)[(1 − π₀)/ρ(ω) + π₀]`, with `ρ(ω) ≥ 2 − wᵢ²`. Hence `E₁e₁²/E₀e₁² ≥ 2/(1 + π₀) − o(1) ≥ 4/3 − o(1)` along `δᵢ → 0`, against the limit `c = 1` claimed in (54) uniformly in `H`. The share of the error carried by the bounded set `Uᵢ` is `1 − π₀ ≥ ½`, so the step quoted from Stein's Theorem 9 fails for this `f₁` as well.

The smallest repair is the missing hypothesis: for every `R`, `sup_{‖ω‖ ≤ R} ∑_{j ≠ 0} f₁(ω + (2π/δ)j) → 0` as `δ ↓ 0` (it follows from `f₁(ω) ≤ C(1 + ‖ω‖)^{−α}` with `α > d`). With it the share of the error at an alias `ω_k` in a bounded set is at most `(S − f₁(ω_k))/f₁(ω_k)`, since `H_k − r = ∑_{l≠k} f_l(H_k − H_l)/S` for the weighted mean `r`, and this tends to `0` uniformly by the lower bound on bounded sets. I could not read Stein §3.8: please set the statement beside the exact hypotheses of his Theorems 9 and 10 and carry over the condition that plays this role, in 6.2 (README line 764), in the summary bullet (line 35) and in the Lean statement (line 554), and keep the example above as a negative-control Check. If Stein's hypotheses are the ones stated here, the gap is in the source and belongs in the text as such.

## R02 (P2) — The measurability negative control of 6.1 claims that minimality fails for `H = 1`, but for `H = 1` both sides are `0`

A reader takes this Check as the evidence that `G` must be measurable, and its example does not show it. The Check (README line 757) says that for a periodic nonmeasurable `G = ±1` and `H = 1` "its Bochner integral is Lean's junk value `0` and minimality would fail". For `H = 1` the predictor is `∑ⱼ f(ωⱼ)/∑ⱼ f(ωⱼ) = 1` wherever the alias sum is finite and positive, and `f = 0` on the aliases where it vanishes, so `∫ |latticeError f δ 1|² f = 0` and the inequality reads `0 ≤ 0`.

Replace `H = 1` by a predictand with positive error, for example `H(ω) = e^{iωδ/2}` in the exponential Check above it, where `∫ |latticeError|² f = tanh(δ/2) > 0`; then `|H − G|² = 2 − 2G cos(ωδ/2)` is nonmeasurable, the junk integral is `0`, and minimality does fail.

## C01 — The prose of 7.3 omits `1 ≤ d ≤ 3`, `ν > 0` and bounded `T`, which its Lean statement carries

Read on its own, the headline of 7.3 (README line 855) gives merging "for any sequence of sites in `T`" whenever `σ²/θ^{2ν}` agrees, with `d` and `T` not introduced; the route needs 7.1, hence all three. `tendsto_tvDist_condDistrib_maternLaw` has `hd₁`, `hd₃`, `hν`, `hT`. Add the hypotheses to the sentence, as 7.2 does.

## C02 — `IsMicroergodic` is declared in `Suggested.lean` and no statement there uses it

The one target that needs the definition, the microergodicity of `σ²/θ^{2ν}` in 7.1, is left in prose as "one step from Zhang's theorem", so the definition is in the file with nothing stated about it. The target is statable at the pins in a few lines (`IsMicroergodic` for the family `maternLaw ν σ² θ T` on the positive parameters and the function `σ²/θ^{2ν}`, and its negation for `σ²` and for `θ`). Either state it, or keep the definition in the README only.

## C03 — The microergodicity bullet of 7.1 cites Zhang, p. 253, for a notion Zhang does not use

Zhang's text has no occurrence of "microergodic"; on p. 253 (Zhang2004 lines 366–376) he says that `c = σ²α^{2ν}` can be estimated consistently and `α` cannot. The statement here is a consequence of his Theorem 2, p. 252, as the bullet's own route says. Cite Theorem 2 for it, and p. 253 for the remark on estimability.

## C04 — The path-space theorems are stated for a law picked by choice

`gaussianFieldLaw m K` is `Classical.choose` of an existence statement, with the Dirac mass as fallback, so 2.4–2.6, 3.3, 4.1, 4.2, 5.2 and Layer 7 speak of a law known only through the target of 2.1. They are true as stated (for a kernel that is not positive semidefinite the law is that of `K = 0`), but a user holding a concrete Gaussian law must first rewrite it by 2.1. Stating them for arbitrary `μ₀`, `μ₁` with `IsGaussianFieldLaw` hypotheses would need neither the choice nor the fallback; would that serve as well?

## N01 — Two references are incomplete

"(Loève)" in the route of 2.6 (line 453) has no locator and no entry under References; Stein (2004) is listed without volume and pages, although 4.1 in `d ≥ 2` rests on its Theorem A.1.

## N02 — A Check names a Lean hypothesis

The second Check of 2.5 says "`hon` excludes this basis"; say "orthonormality under the first law excludes it".

## N03 — The negative control of 7.3 cites a ratio the Checks of 5.1 do not list

It takes "their ratio tends to `2`" from 5.1, whose Checks give only `E₀e₁²/E₁e₁² → 0.5` for the orthogonal pair. The value is right (`E₁e₁²/E₀e₀² = 1.973, 1.9996, 2.0000` at `n = 5, 33, 513`); state it in 5.1 or in 7.3.

## Questions for the author

- 3.3, negative control: are the laws of `e^{−|t|}` and `(1 − |t|)₊` on `[0, T]` equivalent at the boundary value `T = 1`, as "exactly when `T ≤ 1`" says? I could not read Stein, p. 122 and Exercise 19.
- 3.2, Lévy–Baxter: does Stein's Theorem 1 of §4.2 assume only `K(t) = C − D|t| + o(|t|)` at the origin, with nothing on `K` away from `0`? The statement here does; the case `D = 0` and the rate case I checked, the general case I could not, without the text.
- 6.2: what are the exact hypotheses of Stein's Theorems 9 and 10 of §3.8 (see R01)?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `misspecified_prediction_bounds` | one observation, correlations 0.8/0.5; 2000 random pairs; null directions | `0.36`, `0.45`, ratio `1.25 ≤ 4/3`, `a=0.8333`, `b=2.5`, `1.667`; all in bounds, worst `0.8928`; `hcomp`+`he` force equal null spaces | sound | none |
| 1.2 ordered comparison (sample) | AR(1) `0.6^{|i−j|}`, `Σ₁=Σ₀−λ_min/2·I`; `Σ₀+3e₁e₁ᵀ` | `λ_min=0.272104`; chain `0.43982 ≤ 0.45497 ≤ 0.64 ≤ 0.66283`; control `1.72 > 0.64` | sound; Stein p. 61 not readable | none |
| 1.2 perfect prediction | `ψ=Y₁=0` under `P₀`, independent normals under `P₁` | `E₀e₀²=0`, `E₁e₁²=1`; null hypothesis fails at `h=ψ` | sound | none |
| 2.1 Gaussian field laws (sample) | `K=(−1)`, `K=0`, empty `D`, uniform law | no law for `K=(−1)`; fallback `δ_m` is the law of `K=0`; uniform variance `(2√3)²/12=1` | sound; supplier §1.2 gives existence and uniqueness | none |
| 2.2 finite dimension (sample) | `diag(1,0)` vs `I₂`, vs `((3,0),diag(5,0))`, vs `((0,1),diag(1,0))` | orthogonal; equivalent; disjoint supports | sound; instance of the cited §1.2 | none |
| 2.3 Hellinger affinity (sample) | `N(0,1)/N(0,4)`, `N(0,2)/N(0,3)`, `N(.3,2)/N(−1,.5)`; products | `0.894427`, `0.989846`, `0.75535`; `0.941455`, `0.941397`; `0.6959`, `0.5016`; `1.63e−13` | sound | none |
| 2.4 dichotomy, separation | `G(0,(1))` vs `G(1,(0))`; non-PSD `K`; uncountable `D` | left false, right `true ∧ false`; non-PSD reduces to `K=0` on both sides | sound | none |
| 2.5 Hilbert–Schmidt criterion (sample) | `J` empty; `diag(1,0)` with `m₁=(0,1)`; both directions | `J=∅` forces both laws `δ_{m₀}`; `∫(x₁−cx₀)²dG₁=1+c²`; `hcomp` gives `I+B ≥ a`, same coefficients under both laws | sound; Stein Thm 7, p. 129 corroborated by Zhang2004 line 991 | none |
| 2.6 mean shifts (sample) | `K=0`; `Fin 1`; `min(s,t)`, `m=1`; white noise on uncountable `D` | `H={0}`, `m=0` only; `H=ℝ`; coordinate at 0 is `0` vs `1`; `m∈ℓ²(D)` | sound; `RKHS.kernel H s t 1` real | none |
| 3.1 non-consistency | nonmeasurable `est`; `½(δ₀+δ₁)` vs `δ₀` | subsequence lemma needs no measurability; limit `h θ₁` at point of mass `½` | sound; Zhang p. 252 read | none |
| 3.2 mean, rates, limit | `e^{−|t|}`; mixture; `D=0`; `t^{3/2}` control; `n=0` | `−0.48374…−0.49998`; `1.8348…1.9998`; `−1.6516…−1.7161`; `−1.2499`, `−6.2185`; `0.9497,0.9842,0.9950`; `0=0` | sound; general limit rests on Stein Thm 1 | none |
| 3.3 slopes | `D=0` allowed; restriction of a process on `ℝ` | `Var U_n ≤ 2(EU_n)²`; submatrix of PSD kernel is PSD | sound | none |
| 4.1 spectral criterion (sample) | `d=0`; junk `/0` where `f₀=0`; exponential, Matérn pairs | `d=0`: `δ₀` vs `N(0,1)`; `C ≥ R` removes junk; `0.699875`; `0.920311`; `1.0611`, `0.184` per decade; `167.6` in `d=4` | sound; Zhang (4)–(5), p. 252 read | none |
| 4.2 exponential (sample) | `(1,1)` vs `(0.5,2)`; `L=0` | `(f₁−f₀)/f₀=−3/(4+ω²)`; `{0}`: always equivalent | sound; Zhang p. 252 read | none |
| 5.1 Stein's theorem (sample) | dyadic design, `n=5,33,513`, both pairs | `1.003282, 1.000008, 1.0`; `1.0171, 1.0002, 1.0`; `0.9879, 0.9998, 1.0`; `0.5085, 0.5001, 0.5` | Checks reproduce; `ψ ∈ L²(μ₁)` follows from equivalence | none |
| 5.2 universal kriging (sample) | ordinary kriging, same design; non-PSD `K` | `1.000602, 1.000002, 1.0`; `1.0129, 1.0002`; `0.5065, 0.5001`; non-PSD contradicts positivity | sound; reduces to 5.1 on contrasts | none |
| 5.3 merging (sample) | `μ₁=μ₀`; iid `N(0,1)` vs `N(0,2)` | `0`; `tvDist = 1+1 = 2` | sound; Zhang (3), p. 252 read | none |
| 6.1 lattice predictor (sample) | `x=δ/2`, `δ=.5,.1,.02`; wrong alias scale; naive `G`; `H=1` | `0.244900, 0.049955, 0.009999` vs `tanh`; `0.3750, 0.6104`; `0.3150`; `H=1`: both sides `0` | theorem sound; Check false | R02 |
| 6.2 lattice theorem (sample) | exponential pair; spiked `f₁` | `1.8454, 1.9945, 1.9998`; `0.5247, 0.5012, 0.50005`; `2.2e−2, 2.7e−4, 2.2e−6`; spikes: ratio `≥ 4/3`, `c=1` | false as stated | R01 |
| 7.1 Zhang's theorem (sample) | `ν=½`; `θ=0`; ratio at `10³` | `0.583645`; correlation `0` off diagonal; `0.244141` | sound; Zhang Thm 2, p. 252 read | none |
| 7.2 non-consistency | `T=∅`; finite `T`; `(1,.5)` vs `(2,.5·2^{1/2ν})` | constants cannot converge to every `σ²`; equal `σ²/θ^{2ν}` | sound; Zhang Cor. 1, p. 253 read | none |
| 7.3 merging (sample) | finite `T`, repeated sites | image laws equivalent; `E₁e₁²/E₀e₀² = 1.973, 1.9996, 2.0` | sound; prose hypotheses | C01 |
| 7.4 MLE | `ν=½`, `d=1,2`; one-point `Dₙ`; empty `D₀` | `1.9504, 1.9875, 1.9975`; `0.392, 0.199, 0.089`; `1.9249, 1.9781, 1.9895`; maximiser `z²` | sound; Zhang Thm 3, p. 253 read | none |

- Source locators checked against the text: 11 of Zhang's 12 (Zhang2004 lines 222–291, 305–350, 358–445, 937–1058, 1129–1130); 0 of Stein's 33 and 0 of the Handbook's 4.
- Library declarations opened at the pins: 13 (`IsGaussianProcess` Def.lean:30; `RKHS` Reproducing.lean:63, `kernel` :143; `tvDist` TotalVariation/Defs.lean:62, `tvDist_of_mutuallySingular` Basic.lean:42; `Matrix.PosSemidef` PosDef.lean:62; `condDistrib` CondDistrib.lean:64; `tendsto_ae_condExp` Convergence.lean:427; `TendstoInMeasure.exists_seq_tendsto_ae`; Tau Ceti `multivariateGaussianPDFReal` Density.lean:82, `support_multivariateGaussian` :229, `mutuallySingular_multivariateGaussian_volume` :326, `hilbertSchmidtEnergy` HilbertSchmidt/Basic.lean:89, `integral_mul_mul_mul_multivariateGaussian` MixedMoments.lean:162).
- Cross-roadmap citations resolved: 19 (SecondOrderRandomFields §§1.1–1.4, 2.1, 4.1; SpatialLinearPredictionAndLikelihood §§1.1, 1.2, 2.1, 2.2, 5.1, Layer 7; BayesianInverseProblemsAndGaussianPriors §§1.2, 1.3; MathematicalStatisticsNonparametric §1.1; MeansMajorizationAndDiscreteInequalities §2.4; StochasticCalculus §8.1, Layer 8; StandardDistributions §5.3). The 15 local copies agree with their owners' definitions.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no change outside the folder.
- Elaboration of `Suggested.lean`: 26 `sorry` warnings, no error. One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 26: none closes. Elaborated types compared with the README: the two dropped binders (`[Fintype ι]` on `designMatrix`, `[MeasurableSpace Ω]` on `halfQuadraticVariation`) are not needed.
- Numerical Checks recomputed: 1.1, 1.2, 2.3, 3.2, 4.1, 5.1, 5.2, 6.1, 6.2, 7.1, 7.4; all agree to the digits printed.

Overlap check: read SpatialLinearPredictionAndLikelihood, BayesianInverseProblemsAndGaussianPriors, GaussianMarkovRandomFieldsAndTheSPDELink, PointProcessLikelihood, GaussianFieldsSupremaAndExcursions, SecondOrderRandomFields, MathematicalStatisticsNonparametric, MathematicalStatisticsFoundations; nothing shared (Kakutani and Hilbert-space Feldman–Hájek: BayesianInverseProblemsAndGaussianPriors, which disowns arbitrary index sets; equal-variance affinity: MathematicalStatisticsNonparametric; misspecification and infill: disowned by SpatialLinearPredictionAndLikelihood and SecondOrderRandomFields).

Source independence: 7 passages compared with 1 source (Zhang2004), none shared; largest share Stein (1999), 33 of 52 locators, text and table of contents not readable; by the README's own locators Layers 1–6 draw on Stein §3.2, §4.2, §6.2 with §4.2, §4.2 with §6.2, §4.3, §3.8, not a run in the source's order: independent on that evidence.

Research link: Layers 2–5 and 7 state the equivalence and fixed-domain results of Stein (1999) and Zhang (2004), Theorems 2–3, which the infill-asymptotics literature (Ying 1991, named in Zhang p. 253 and the README's boundary list) builds on; rests on the README and Zhang2004.

## Not verifiable

- Stein (1999): paywalled, no legal copy found; all 33 locators (1.1, 1.2, 2.2, 2.4, 2.5, 3.1–3.3, 4.1, 4.2, 5.1, 5.3, 6.1, 6.2) unread. Zhang corroborates only Theorem 7, p. 129, and the spectral condition at p. 120.
- Handbook of Spatial Statistics, ch. 6: publisher host unreachable; Theorem 1, (6.1)–(6.4), pp. 80–86 unread.
- Stein (2004), Theorem A.1: read only as Zhang quotes it (Zhang2004 lines 321–334).
- The Monte Carlo Check of 3.2 was not rerun.

## Source issues

- **Misprint** in Zhang2004 at §3, the paragraph before Theorem 1, p. 252: the source says unequal `σ²/θ` gives orthogonal measures when `T` is finite and bounded; it should be infinite and bounded, as Theorem 2 requires; affects nothing.
- **Misprint** in Zhang2004 at Appendix, proof of Theorem 2, p. 260: the source says the criterion is Theorem 7, p. 129 of Stein 1990; it should be Stein 1999 (the 1990 paper has no p. 129); affects nothing.
- **Misprint** in Zhang2004 at §3, the paragraph before Theorem 3, p. 253: the source says the exponential covariogram is the case `α = 1/2`; it should be `ν = 1/2`; affects nothing.

## For the human reviewers

- **Not tested.** Stein (1999) carries 33 of the README's 52 source locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- **Not tested.** The Handbook chapter (source of 5.2) could not be read.
- **Licence.** Zhang (2004) was read from the author's page at Purdue University, not from the publisher.
- **Licence.** The README (lines 1065–1083) says the author's repository lean-MSSS (Apache-2.0) proves the target of 1.1 "under the same name"; the repository was not opened.
