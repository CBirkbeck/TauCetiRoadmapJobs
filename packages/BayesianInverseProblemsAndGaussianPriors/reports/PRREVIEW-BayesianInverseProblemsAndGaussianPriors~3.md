# Review of BayesianInverseProblemsAndGaussianPriors (pull request #3261 at 6b515c1)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (Mercer's theorem is now cited from RandomMatrices §8.3 and only a variant is kept; Douglas's lemma and Kakutani's dichotomy are targets with routes), and no statement tested, in the README or in `Suggested.lean`, came out false. There are two small corrections and one format note, none blocking. For the human reviewers: Sullivan's book, Lord–Powell–Shardlow and Da Prato–Zabczyk could not be read (29 of 62 locators), and the Lean was not compared with the author's earlier repository.

## C01 — The identification with Mathlib's `condDistrib` and `posterior` in 3.2 needs a standard Borel space of unknowns

The last conclusion of "Additive noise" (3.2, lines 468–471) says the posterior kernel is "equal almost everywhere to Mathlib's `condDistrib` and `posterior`", while the unknown lives in an arbitrary measurable space `X` (Conventions, line 127; `bayes_additiveNoise` assumes only `[MeasurableSpace X]`). At the pin neither object exists at that generality: `condDistrib` is declared under `[StandardBorelSpace Ω] [Nonempty Ω]` for the space of the conditioned variable (Mathlib `Probability/Kernel/CondDistrib.lean`, lines 54 and 64), and `posterior` under the same two hypotheses on the parameter space (`Probability/Kernel/Posterior.lean`, lines 66 and 70). The disintegration, which is what the Lean statement proves, holds for every `X`.

The smallest change: "…so it is a version of the conditional law of `u` given `y`; when `X` is a nonempty standard Borel space it equals Mathlib's `condDistrib` and `posterior` almost everywhere."

## C02 — `hilbertSchmidtEnergy` is declared in `HilbertSchmidt/Basic.lean`, not in `HilbertSchmidt/Columns.lean`

The supplier contract "Operator ideals" (lines 792–793) places both `ContinuousLinearMap.hilbertSchmidtEnergy` and `isCompactOperator_of_hilbertSchmidtEnergy_ne_top` in `TauCeti/Analysis/InnerProductSpace/HilbertSchmidt/Columns.lean`. At the pin the definition is at `TauCeti/Analysis/InnerProductSpace/HilbertSchmidt/Basic.lean`, line 89; only the compactness theorem is in `Columns.lean` (line 257). Name `Basic.lean` for the definition.

## N01 — The library pins of `Suggested.lean` are `example := @…` terms with docstrings

About twenty lines such as `example := @ProbabilityTheory.IsGaussian.ext` pin library declarations; `#check @…` is the form used for that elsewhere, and it shows the pinned type in the output.

## Questions for the author

- 4.2 (lines 543–545) says that Sullivan's Proposition 5.12 carries the constant `2` with his unhalved distance, so that it is weaker than the bound here by `√2`. I could not read the book. Is the constant there `2` and not `√2`? If it is `√2`, his statement equals this one and the sentence should say so.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `sqrt_hilbertSchmidt` | `diag(2, ½)`; Brownian; `C = 0`; `I` in infinite dimension | energy of `√C` `5/2` = trace, of `C` `17/4`; `∑ λⱼ = 0.5000`; `0 = 0`; not summable | true | none |
| 1.2 `douglas_factorization` | `A = diag(1,0)`, `B = I`; `A = I`, `B = diag(1,0)`; `diag(1/k)`, `diag(1/k²)` on `ℓ²`; `A = 0` | `S = A`; bound fails at `e₂` (`1` vs `0`); `z = (1,1,…) ∉ ℓ²`; uniqueness needs range in `(ker B)ᗮ` | true | none |
| 1.2 `infinitePi_kakutani` | `N(0,1)` vs `N(hₙ,1)`; `δ₀` vs `½(δ₀+δ₁)`; route identity | `sqH = 2(1 − e^{−h²/8})`; single term `2 − √2 = 0.5858`, neither equivalent nor singular; `∫(√Mₘ−√Mₙ)² = 2(1−∏aₖ)` | true; equivalence of factors needed | none |
| 1.2 dichotomy and criterion | `diag(1,0)` vs `diag(4,0)`; `diag(1,0)` vs `diag(0,1)`; two Diracs; ratios `1+i^{−1/2}`; `tₖ = −1` | `S = diag(2,0)`, `SS*−P = diag(3,0)`; ranges differ; `S = P = 0`, `m₁ = m₂`; `∑ i⁻¹ = ∞`; excluded since `S` is onto `(ker R₁)ᗮ` | true; agrees with St Theorem 6.13 | none |
| 1.3 shifts | Brownian `h = t`, `h = 1`; Dirac | `⟪h,bⱼ⟫²/aⱼ = 2/((j+½)π)²` summable; `= 2` for all `j`; only `h = 0` | true | none |
| 1.3 diagonal | St Example 6.17; finite index set | `∑ (kπ)⁻⁴ = 0.0111111 = 1/90`; sums always finite | true | none |
| 1.3 dilations | `c = 0, 2, −1`; noncentred | `δ₀` singular; `(c²−1)² = 9` per term; `−1` preserves; `c = −1` fails without centring | true | none |
| 2.1 truncation | Brownian `J = 5, 20, 80`; `u = (Z,0)`, `φ₁ = 5e₁` | tails `0.02020, 0.00507, 0.00127`; unrestricted sum `625`, restricted `0` | true | none |
| 2.1 Gaussian coefficients | `u = (Z, Z²−1)`; no positive eigenvalue | variances `(1,2)`, covariance `0`, dependent; empty family independent | true | none |
| 2.2 `covarianceFunction_spec` | `x` with `U(·,x) ∉ L²(P)` | null set by Tonelli; `c(x,y)² ≤ v(x)v(y)`, `∫∫ ≤ (E‖u−m‖²)²` | true | none |
| 2.2 `mercer` | `[0,1] ∪ {2}` Lebesgue; empty `K`; `μ = 0`; `νᵢ = 0` | series `0` but `c(2,2) = 1`; empty basis; excluded by full support; zero terms ignore `gᵢ` | true; full support needed | none |
| 2.2 uniform convergence | Brownian at `x = 1`; every-`x` identity | sup error `0.04040, 0.01013, 0.00253` = twice the tails; `E[(U(x)−m(x))γᵢ] = νᵢgᵢ(x)` by continuity and full support | true | none |
| 3.1 definitions | `μ₀ = δ₀`, `Φ = y²`; `Z = ∞` | `Z = e^{−y²}`, posterior `δ₀`; zero measure | as stated | none |
| 3.2 additive noise | `N(0,1)` prior and noise; `ρ = \|z\|⁻²`; `\|z\|^{−1/2}e^{−\|z\|}`; `c` not measurable | `Z = 0.70711, 0.55070, 0.001365`; `Z = ∞` on `(0,1)`; `Z(0) ∝ ∫\|u\|⁻¹ = ∞`; measurability of `μʸ(A)` uses `Φ` only | true | C01 (commentary) |
| 3.2 Gaussian noise | `Φ ≥ 0`; `κ` empty | `Z ≤ 1`; `Z = 1` | true | none |
| 4.1 normalizability | `Φ = −u²/4`, `−u²` under `N(0,1)`; nonmeasurable norm | `Z = √2`; `Z = ∞`; upper bound by monotonicity of `∫⁻` | true | none |
| 4.2 expectations | `N(0,1)` vs `N(a,1)`, `f = id` | ratios `0.99998, 0.98098, 0.84214, 0.55034`; St and LSZ constant `2·d_Hell = √(2·sqH)` | true | none |
| 4.2 data dependence | posteriors `N(y/2,½)`; jump potential; without (ii) | `0.00125, 0.12117, 1.26424 ≤ 0.00125, 0.125, 2`; `N(0,1) → N(0,½)`; `Z(y) ≥ ∫exp(−Φ(u;0) − r e^{ε‖u‖²+C}) > 0` | true | none |
| 4.3 Gaussian potential | `G = id`; `G = e^{u²}` | `M(0.01) = 1.4560`, `ln 3 > 0.09`; (iv) fails for `ε < 1` | true | none |
| 5.1 minimizers | `Φ = −x²`; `ℓ²`, `J = id`; `X` incomplete | `I = −h²/2`; `I(eₙ) = n⁻²`, infimum `0` not attained; limit identified by functionals, no completeness used | true | none |
| 5.2 modes | `N(0,1)`, `Φ = (y−u)²/2`; zero measure; density altered at a point | minimum at `y/2`; every point a mode of `0` (excluded: posterior is a probability); maximum moves to `5` | definition determines its object | none |
| 5.3 linear Gaussian | scalar; `C = 0`; `κ` empty; `Γ` singular | `K = ½`, `P⁺ = ½`; `δ_{m₀}`; posterior = prior, `P⁺ = C`; junk inverse gives the prior | true | none |
| 5.3 MAP and Tikhonov | scalar `a = 1.7`, `c = 0.7`, `γ = 0.3`; `ι` empty; Hilbert form | both sides `0.512269`; `u = 0 = K y`; `α = 1` with RegularizationOfLinearIllPosedProblems §4.1's functional `‖Kx−y‖² + α‖x‖²` | true | none |

- Previous findings: R01 repaired (2.2, "Not owned here" and the supplier contracts cite RandomMatrices §8.3; `mercer` is stated as the real, full-support, arbitrary-eigenbasis variant); R02 repaired (`douglas_factorization` and `infinitePi_kakutani` are targets with routes; the proof of the criterion is located through St §6.8 and Su §2.9 in Da Prato–Zabczyk); C01, C02, C03, N01, N02, N03 all repaired.
- Source locators checked against the text: 31 of 31 citations into St, all correct (printed page = PDF page + 449; St lines 421–434, 608–625, 673, 925–1008, 2379–2505, 2526, 2811–2988, 3684–3870, 4382, 4465, 4508, 4530); 2 into LSZ by number (LSZ lines 888 and 3205, arXiv v1).
- Library declarations opened at the pins: 17 (Mathlib `covarianceOperator`, `covarianceOperator_inner`, `isPositive_covarianceOperator`, `IsGaussian.ext`, `IsGaussian.exists_integrable_exp_sq`, `multivariateGaussian`, `Measure.infinitePi`, `condDistrib`, `posterior`; Tau Ceti `factorThru`, `factorThru_comp`, `nuclearENorm`, `nuclearENorm_ne_top_iff_summable`, `singularValue`, `hilbertSchmidtEnergy`, `isCompactOperator_of_hilbertSchmidtEnergy_ne_top`, `exists_hilbertBasis_forall_hasEigenvector`, `multivariateGaussian_eq_withDensity`). No Douglas, Kakutani, Feldman–Hájek, Hellinger, Karhunen–Loève or Mercer declaration at either pin.
- Cross-roadmap citations resolved: MathematicalStatisticsNonparametric §1.1 and §§8.1–8.4, KalmanFiltering §1.1, §1.5, §2.2 and §3.1, RandomMatrices §8.3, StochasticCalculus §8.1 (main); RegularizationOfLinearIllPosedProblems §4.1 (open, a new roadmap, named in the description). The eight copied definitions agree with their owners' `Suggested.lean`.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with 25 `sorry` warnings and nothing else. The elaborated types of the 40 declarations were compared with the README; the dropped section binders are unused instances on five definitions, and no statement loses a hypothesis.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a copy: none of the 25 statements closes. No sorried data, no `set_option`.
- Pull-request text: counts (25 statements, 15 definitions, 8 copies), suppliers, the open dependency and the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d) agree with the head.

Overlap check: read RegularizationOfLinearIllPosedProblems, MonteCarloMultilevelAndSDESchemes, KalmanLQGAndSeparation, GaussianChannelsAndWaterFilling, ConjugatePriorsAndPosteriorUpdates, MathematicalStatisticsNonparametric, KalmanFiltering, MathematicalStatisticsSemiparametric (the third list is empty); the Tikhonov operator: RegularizationOfLinearIllPosedProblems; the Kalman gain, update and conditional law: KalmanFiltering; Hellinger distance, covariance, eigen-expansions, Karhunen–Loève moments: MathematicalStatisticsNonparametric; outside the lists, Mercer's theorem: RandomMatrices, and the Banach-space Cameron–Martin translation theorem: StochasticCalculus. Feldman–Hájek, Kakutani's dichotomy, Douglas's lemma, the function-space posterior and MAP estimators have no other owner on main or in the open roadmaps; the scalar normal–normal update of ConjugatePriorsAndPosteriorUpdates §1.4 is another object (Mathlib's posterior kernel, one dimension).

Source independence: 14 passages compared with 2 sources (St, LSZ), none shared; largest share St, 31 of 62 locators; contents compared with St (sections 2 to 6): independent, since Layer 1 draws on §6, Layer 3 on §2.4 and §6, Layer 4 on §4 and §2.4, Layer 5 on §5.3 and §2.3, and Layer 2 on other sources. Su (22 locators) and LPS (7) could not be read.

Research link: Layers 3–5 are the well-posedness and MAP theory of Stuart (2010), Theorems 4.1, 4.2 and 5.4; Layer 1 is the Feldman–Hájek theory (proved in Da Prato and Zabczyk, 1992) that function-space sampling and data assimilation (Law, Stuart and Zygalakis, 2015) rest on. Rests on St, read, and on the README's "Downstream consumers".

## Not verifiable

- [Su] Sullivan, *Introduction to Uncertainty Quantification*: paywalled, cited by locator only; none of its 22 locators was checked, nor the README's remarks on its statements (the Hellinger constant, the single Lipschitz constant, the support hypothesis in Mercer's theorem).
- [LPS] Lord, Powell and Shardlow: no legal copy; none of its 7 locators was checked.
- [DPZ] Da Prato and Zabczyk: not read; the README cites it only as the place of the proof of the Feldman–Hájek criterion. The statement was checked against St Theorem 6.13 and by the instances in the table.
- [LSZ] printed pages 17 and 65 of the Springer edition: only the arXiv version was read, where Lemma 1.30 and §3.3 carry the same numbers.

## Source issues

- none

## For the human reviewers

- **Not tested.** Su (22 of 62 locators), LPS (7) and DPZ could not be read: their wording and contents were not compared with Layers 1, 2 and 4. St, with the largest share (31), was read at every locator.
- **Licence.** The README's "Prior formalization" names the author's own repository lean-NASC (stated there as Apache-2.0, commit 92a6dba) as stating targets of all five layers; `Suggested.lean` was not compared with it.
