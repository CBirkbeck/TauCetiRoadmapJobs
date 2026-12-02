# Review of EquivalenceOfGaussianMeasuresAndInfillAsymptotics (pull request #3450 at a64092b)

**Verdict:** needs changes

**Summary.** Changes are needed: Stein's lattice theorem (6.2) is false as stated, in the README, in the opening summary and in `Suggested.lean`, because nothing in its hypotheses makes the aliased spectral mass negligible at low frequencies; and the measurability negative control of 6.1 asserts a failure that does not occur for its own example. There are two small corrections and three format notes, none blocking. None of the cited texts (Stein 1999, the Handbook chapter, Zhang 2004) could be read legally, so every source locator is unverified and the comparison of wording and arrangement with the sources is left to the human reviewers.

## R01 (P1) — The lattice theorem of 6.2 is false under its stated hypotheses: integrability and `f₁ → 0` at infinity do not make the alias sums `∑_{j≠0} f₁(ω + 2πj/δ)` small on bounded sets

An implementer cannot prove `lattice_misspecified_asymptotics`, and the summary's sentence "if two comparable spectral densities have a ratio tending to `c > 0` at infinity, the misspecified predictor is asymptotically optimal" promises more than is true.

Counterexample in `d = 1`. Let `g(ω) = 1/(1 + ω²)`, `Nᵢ = 4^i`, and let `f₁ = max(g, sᵢ : i ≥ 1)` where `sᵢ` is `1/i` on the intervals of width `wᵢ = 2^{−i}/i` centred at `2πkNᵢ`, `k = 1, …, i`, and `0` elsewhere. Then `f₁ ≥ g` is bounded away from `0` on bounded sets, is integrable (`∑ᵢ i · (1/i) · wᵢ < ∞`) and tends to `0` at infinity (block `i` lies in `[2πNᵢ − 1, 2πiNᵢ + 1]` and has height `1/i`). Put `ρ(ω) = 1 + 1/(1 + ω²)` and `f₀ = f₁/ρ`, so `f₀ ≤ f₁ ≤ 2f₀` and `f₁/f₀ → c = 1`. Every hypothesis of 6.2 holds (in the Lean statement: `hf₀`, `hi₀`, `hi₁`, `hlim`, `hcomp` with `A = 1`, `B = 2`, `hbdd`, `hzero`). Take `δᵢ = 1/Nᵢ` and `H` the indicator of `Uᵢ = (−wᵢ/2, wᵢ/2)`. For `ω ∈ Uᵢ` write `S = ∑ⱼ f₁(ω + 2πjNᵢ)` and `π₀ = f₁(ω)/S`; the aliases `k = 1, …, i` each contribute `1/i`, so `S − f₁(ω) ≥ 1 ≥ f₁(ω)` and `π₀ ≤ ½`. The error `e₁` is `1 − π₀` at `ω` and `−π₀` at each alias, so the integrand of `E₁e₁²` is `Sπ₀(1 − π₀)`, and that of `E₀e₁²` is `Sπ₀(1 − π₀)[(1 − π₀)/ρ(ω) + π₀/ρ(alias)]`, which is `Sπ₀(1 − π₀)(1 + π₀)/2` up to a factor `1 + O(wᵢ² + Nᵢ⁻²)`. Hence `E₁e₁²/E₀e₁² ≥ 2/(1 + ½) − o(1) = 4/3 − o(1)` along `δᵢ → 0`, while (54) claims the limit `c = 1`, uniformly in `H`. The low-frequency share of the error is exactly the alias fraction `1 − π₀`, which here stays at least `½`.

The smallest repair is the missing hypothesis: for every `R`, `sup_{‖ω‖ ≤ R} ∑_{j ≠ 0} f₁(ω + (2π/δ)j) → 0` as `δ ↓ 0` (it holds when `f₁ ≤ C(1 + ‖ω‖)^{−α}` with `α > d`, or when `f₁` has a radially nonincreasing integrable majorant). With it the low-frequency share is at most `sup (alias sum)/f₁ → 0`, which is what the route through Theorem 9 needs. I could not read Stein §3.8; please set the statement beside the exact hypotheses of his Theorems 9 and 10 and carry over whichever condition plays this role, in 6.2 (README line 764), in the summary bullet (line 35) and in the Lean statement, and keep the example above as a negative-control Check.

## R02 (P2) — The measurability negative control of 6.1 claims that minimality fails for `H = 1`, but for `H = 1` both sides are `0`

A reader takes the Check as evidence that the measurability of `G` is needed, and the example does not show it. The Check (README line 757) says that for a periodic nonmeasurable `G = ±1` and `H = 1` "its Bochner integral is Lean's junk value `0` and minimality would fail". For `H = 1` the predictor is `∑ⱼ f(ωⱼ)·1/∑ⱼ f(ωⱼ) = 1` wherever the alias sum is finite and positive, so `latticeError f δ 1 = 0` there and `∫ |latticeError f δ 1|² f = 0`; the claimed inequality `0 ≤ 0` holds.

Replace `H = 1` by a predictand that is not periodic, for example `H(ω) = e^{i⟨ω, x⟩}` with `x` not in `δℤ^d`: then `∫ |latticeError|² f > 0` (it is `tanh(δ/2)` in the exponential Check at `x = δ/2`), while `|H − G|² f` is nonmeasurable for a suitable choice of signs and its integral is the junk value `0`.

## C01 — The prose of 7.3 omits the hypotheses `1 ≤ d ≤ 3`, `ν > 0` and bounded `T` that its Lean statement carries

Read on its own, the headline of 7.3 (README line 855) says that equal `σ²/θ^{2ν}` gives merging "for any sequence of sites in `T`", with `T` and `d` not introduced in the sentence. For unbounded `T` this is false (sites may go to infinity, where laws with different scales separate), and for `d ≥ 4` it is not claimed. `tendsto_tvDist_condDistrib_maternLaw` has `hd₁`, `hd₃`, `hν` and `hT`. Add "for `1 ≤ d ≤ 3`, `ν > 0` and bounded `T`" to the sentence, as 7.2 does.

## C02 — `IsMicroergodic` is declared in `Suggested.lean` but no statement there uses it

The file keeps a definition only to make a headline statable, and the one headline that needs this definition, the microergodicity of `σ²/θ^{2ν}` in 7.1, is left in prose with the reason "one step from Zhang's theorem". It is statable at the pins in three lines (`IsMicroergodic` of `fun p ↦ maternLaw ν p.1 p.2 T` on the positive parameters for `p.1 / p.2 ^ (2ν)`, and its negation for the two coordinates). Either state it, so that the definition has a user, or keep `IsMicroergodic` in the README only.

## N01 — `gaussianFieldLaw` is defined by choice

`gaussianFieldLaw m K` picks a law by `Classical.choose`; it is determined for positive semidefinite `K` only through the target of 2.1 and is the Dirac mass otherwise. Would statements quantified over laws `μ₀`, `μ₁` with `IsGaussianFieldLaw` hypotheses serve as well? They need neither the choice nor the Dirac fallback, and apply to any law an implementer constructs.

## N02 — The reference to Stein (2004) is given second-hand

"cited through Zhang, whose reference list gives it as in press" describes the state of a bibliography in 2004. The paper is published (I believe in J. Statist. Plann. Inference 123 (2004), 1–11; please confirm); cite it with the locator of its Theorem A.1, since 4.1 in `d ≥ 2` rests on it.

## N03 — The negative control of 7.3 cites a ratio that the Checks of 5.1 do not list

It says the ratio of the conditional variances `E₀e₀²` and `E₁e₁²` tends to `2` "by 5.1, Checks"; those Checks give `E₀e₁²/E₁e₁² → 0.5` for the orthogonal pair, not this ratio. The value is right (I get `E₁e₁²/E₀e₀² = 1.97, 2.00` at `n = 5, 33`); add it to 5.1 or state it in 7.3.

## Questions for the author

- 3.3, negative control: are the laws of `e^{−|t|}` and `(1 − |t|)₊` on `[0, T]` equivalent at the boundary value `T = 1`, as "exactly when `T ≤ 1`" says? I could not read Stein, p. 122 and Exercise 19.
- 3.2, Lévy–Baxter: does Stein's Theorem 1 of §4.2 assume only `K(t) = C − D|t| + o(|t|)` at the origin, with nothing on `K` away from `0`? The statement here does; a heuristic spectral computation supports it, but I could not read the theorem.
- 4.1 in `d ≥ 2`: the README says the headline "rests on the statements of Zhang and the Handbook". Does Stein (2004), Theorem A.1, cover a density `f₀` that is only comparable to `‖ω‖^{−α}`, not isotropic, as the Lean statement allows? I could not read it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `misspecified_prediction_bounds` | one observation, correlations 0.8 / 0.5; null directions | `E₀e₀²=0.36`, `E₀e₁²=0.45`, ratio 1.25 ≤ 4/3; `a=0.8333`, `b=2.5`; `E₁e₁²/E₀e₁²=1.667`. `hcomp` with `he` forces equal null spaces | sound | none |
| 1.2 ordered comparison (sample) | AR(1) `0.6^{|i−j|}`, `Σ₁ = Σ₀ − λ_min/2·I`; `Σ₁ = Σ₀ + 3e₁e₁ᵀ` | chain `0.43982 ≤ 0.45497 ≤ 0.64 ≤ 0.66283`; control `E₁e₀² = 1.72 > 0.64` | sound; holds for any choice of `e₁` | none |
| 1.2 perfect prediction | `ψ = Y₁ = 0` under `P₀`, independent normals under `P₁` | `E₀e₀² = 0`, `E₁e₁² = 1`; `hnull` fails at `h = ψ` | sound | none |
| 2.1 Gaussian field laws (sample) | `K = (−1)`, `K = 0`, `Fin 1` | no law for `K=(−1)`; fallback `δ_m` is the law for `K = 0`; uniqueness from finite-dimensional laws | sound; supplier §1.2 states existence on `T → ℝ` | none |
| 2.2 finite dimension (sample) | `diag(1,0)` vs `I₂`; vs `((3,0), diag(5,0))`; vs `((0,1), diag(1,0))` | orthogonal; equivalent; disjoint supports | sound; instance of the cited §1.2, which covers degenerate laws | none |
| 2.3 Hellinger affinity (sample) | `N(0,1)/N(1,1)`; `N(.3,2)/N(−1,.5)`; `N(0,1)/N(0,4)`; products | `0.882497 = e^{−1/8}`; formula and quadrature `0.755352`; `0.894427`; products `0.941455, 0.941397`; `0.696, 0.502`; `1.6e−13` | sound; unequal variances not in the cited §1.1 | none |
| 2.4 dichotomy and separation | `G(0,(1))` vs `G(1,(0))`; `K₀ = K₁ = 0`, `m₀ ≠ m₁`; non-PSD `K` | left false, right `true ∧ false`; left false, right first clause false; reduces to `K = 0` | sound | none |
| 2.5 Hilbert–Schmidt criterion (sample) | `diag(1,0)` with `m₁ = (0,1)`; `K₀` non-PSD; both directions | `∫(x₁ − c x₀)² dG₁ = 1 + c²`; `J` empty forces equal Dirac laws; `hcomp` gives `I + B ≥ a` | sound; `hbasis₁` needed and sufficient for the mean | none |
| 2.6 mean shifts (sample) | `min(s,t)`, `m = 1`; `Fin 1`, `K = (1)`; uncountable `D` | coordinate at 0 is `0` vs `1`; `H = ℝ`; finite-subset norms bound gives `m ∈ H` | sound; `RKHS.kernel H s t 1` is real | none |
| 3.1 non-consistency | non-measurable `est`; one-sided `½(δ₀+δ₁)`, `δ₀` | subsequence lemma needs no measurability; `≪` holds on all sets | sound | none |
| 3.2 mean, rates, limit | `e^{−|t|}`; mixture; `e^{−|t|}(1+|t|)`; `e^{−|t|}+e^{−|t|^{3/2}}`; `n = 0` | `n(EU−1)`: −0.4837…−0.49998; `nVar`: 1.835…1.9998; `n²(Var−2/n)`: −1.652…−1.716; −1.25, −6.22; `√n(EU−1)`: 0.950, 0.984, 0.995; `U₀ = 0 = 0` | sound; variance formula rederived | none |
| 3.3 slopes | `D = 1` vs `D = 0` | `U_n → 1` and `→ 0`; `Var U_n ≤ 2(EU_n)²` at `D = 0` | sound given 3.2 | none |
| 4.1 spectral criterion (sample) | non-even `f`; `f₀ = 0` on a ball with `C < R`; `d = 0`; Matérn `d = 2, 4` | even parts satisfy the hypotheses; junk `x/0` harmless (restrict to `‖ω‖ > R`); `c² = 37.1` gives 0.184 per decade; `d = 4`: 168 per decade | consistent; truth in `d ≥ 2` not verified against a text | none |
| 4.2 exponential (sample) | `(1,1)` vs `(0.5,2)`; `(1,1)` vs `(1,2)`; `L = 0` | `(f₁−f₀)/f₀ = −3/(4+ω²)`; `D₀ = 1 ≠ 2`; one point: equivalent | sound given 3.3, 4.1 | none |
| 5.1 Stein's theorem (sample) | dyadic design, `n = 5, 33`; `ψ ∈ L²(μ₁)`; means differ | `1.00328, 1.0000075`; `1.0171, 1.00022`; `0.98794, 0.99979`; control `0.5085, 0.5001` | sound; tail of `B` and of the mean shift small uniformly | none |
| 5.2 universal kriging (sample) | ordinary kriging, `n = 5, 33`; non-PSD `K₀` | `1.00060, 1.0000020`; `1.0129, 1.00022`; control `0.5065, 0.5001`; non-PSD makes `E₀e₀² = 0`, vacuous | sound; reduces to 5.1 on the space of contrasts | none |
| 5.3 merging (sample) | `μ₁ = μ₀`; `⊗N(0,1)` vs `⊗N(0,2)`; versions of kernels | distance `0`; `tvDist = 2` (library value for singular probability laws); `μ₁∘πₙ ≪ μ₀∘πₙ` fixes versions | sound | none |
| 6.1 lattice predictor (sample) | exponential, `x = δ/2`, `δ = 0.5, 0.1`; `H = 1` with nonmeasurable `G` | `0.244670` (aliases to 300) vs `tanh = 0.244919`; `0.049908` vs `0.049958`; `H = 1`: both sides `0` | theorem sound; one Check false | R02 |
| 6.2 lattice theorem (sample) | exponential pair `δ = 0.5, 0.1`; spiked `f₁` above | `1.8454, 1.9945`; `0.5247, 0.5012`; `0.0224, 0.00026`; control `0.094, 0.087`; spiked: ratio ≥ 4/3 with `c = 1` | false as stated | R01 |
| 7.1 Zhang's theorem (sample) | `ν = ½`; `θ = 0`; leading coefficient | `φ_{1/2,1.3}(0.7) = e^{−0.538} = 0.58365`; `θ = 0` gives white noise; density coefficient `σ²/θ^{2ν}`; `(2.5)(2.4375) = 6.09` | consistent with supplier §4.1 | none |
| 7.2 non-consistency | `T = ∅`, finite, infinite | one-point space: `cₙ → σ²` for all `σ²` impossible; finite: nondegenerate, equivalent; infinite: level set | sound given 7.1 | none |
| 7.3 Matérn merging (sample) | finite `T`; unbounded `T` | finite: equivalent for all parameters; unbounded not covered by Lean (`hT`) | Lean sound; prose lacks hypotheses | C01 |
| 7.4 microergodic MLE | `n = 50, 200`; `Dₙ = ∅`; zero data | mean `1.95041, 1.98753`; sd `0.3921, 0.1990`; empty: hypothesis vacuous; maximiser unique `zᵀR⁻¹z/n` | sound given 7.1 | none |

- Source locators checked against the text: 0 (no cited text could be read legally).
- Library declarations opened at the pins: 12, among them `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean:62`, finitely supported vectors, so infinite index types are allowed), `IsGaussianProcess` (`Mathlib/Probability/Distributions/Gaussian/IsGaussianProcess/Def.lean:30`), `RKHS` and `RKHS.kernel` (`Mathlib/Analysis/InnerProductSpace/Reproducing.lean:63, 143`), `tvDist` (`Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean:62`), `TauCeti.Probability.multivariateGaussianPDFReal` (`TauCeti/Probability/Distributions/Gaussian/Density.lean:82`).
- Cross-roadmap citations resolved: 14 sections in 7 roadmaps (SecondOrderRandomFields §§1.1–1.4, 2.1, 4.1; MathematicalStatisticsNonparametric §1.1; MeansMajorizationAndDiscreteInequalities §2.4; StochasticCalculus §8.1 and Layer 8; StandardDistributions §5.3 on main; SpatialLinearPredictionAndLikelihood §§1.1, 1.2, 2.1, 2.2, 5.1 and BayesianInverseProblemsAndGaussianPriors §§1.2, 1.3 at their open heads); the 17 local copies agree verbatim with their owners' definitions.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at Mathlib 1b1ccf4 and Tau Ceti 2fd255d with `sorry` the only warning; 26 sorried theorems; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none. `#check @name` types compared with the README: two section binders dropped (`[Fintype ι]` from `designMatrix`, `[MeasurableSpace Ω]` from `halfQuadraticVariation`), neither needed by the definition.
- Automatic checks: one hit, the choice in `gaussianFieldLaw`, kept as N01.
- Overlap check: read SpatialLinearPredictionAndLikelihood, BayesianInverseProblemsAndGaussianPriors, PointProcessLikelihood, SecondOrderRandomFields (scope sections), searched GaussianMarkovRandomFieldsAndTheSPDELink, GaussianFieldsSupremaAndExcursions, MathematicalStatisticsNonparametric, MathematicalStatisticsFoundations; nothing shared. Ownership against open pull requests was checked by searching every open head for the objects (Gaussian field laws on path space, Feldman–Hájek, Kakutani, microergodicity, Cleveland's bound, Blackwell–Dubins merging).
- Source independence: 0 passages compared with 0 sources (none readable); largest share Stein 1999, about 27 of 42 parenthetical locators; contents not compared, the table of contents of Stein 1999 could not be read.
- Research link: Layers 2–5 and 7 state the equivalence criteria and asymptotic-optimality theorems of Stein (1999) and the fixed-domain results for Matérn models of Zhang (2004), the basis of current work on infill asymptotics of Gaussian-process likelihood; rests on the README's references, not on a text read.

## Not verifiable

- Every locator into Stein, *Interpolation of Spatial Data* (1999), including those of the sampled targets 1.2, 2.2, 2.5, 4.1, 4.2, 5.1, 5.3, 6.1, 6.2: Springer, paywalled; no legal copy found.
- Every locator into Zhang (2004), including 4.1, 7.1, 7.3: the publisher's page refuses access; no legal copy found.
- Every locator into Stein's Handbook chapter (2010), including 5.2: the publisher's page is on no recognised open host.
- Stein (2004), Theorem A.1, which the README flags as cited through Zhang: not read.
- The sampled targets 2.1, 2.3 and 2.6 carry no source locator; their mathematics was checked directly.

## Source issues

- none

## For the human reviewers

- Not tested: Stein 1999 has the largest share of the locators (about 27 of 42). Neither its text nor its table of contents could be read, so wording and arrangement were not compared with it, nor with Zhang 2004 or the Handbook chapter.
- Licence: the README's "Prior formalization" says parts of `Suggested.lean` have counterparts in `MSSS/Geostatistics/Equivalence.lean` of the repository lean-MSSS (Apache-2.0, by the pull request's author), with 1.1 under the same name; the repository was not opened.
- Sources: R01 may reflect a hypothesis of Stein's Theorems 9–10 (§3.8) dropped in the roadmap, or a gap in the source; someone with the book should compare.
