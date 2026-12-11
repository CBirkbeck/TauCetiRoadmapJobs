# Review of RealZerosOfRandomPolynomials (pull request #5439 at c97e4c4)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated formula was recomputed (the Gram identities, the
Kac quarters, `C₁`, the Shub–Smale density and its total, the Wishart constant, the power-series
kernels) and every source locator was read at its place; the supplier's Kac–Rice theorem states
what each route uses. There are two small corrections (a measurability step of the routes for
systems that is only written for one variable, and two source locators that name the wrong
section) and one format note, none blocking. Two points are left for the human reviewers.

## C01 — The measurability step that 1.2 and 3.2 borrow from 1.1 is one-dimensional

The route of 1.2 says "proceed as in 1.1, on closed boxes `T ⊆ U` and then on Borel sets", and 3.2
repeats it. In 1.1 the passage to Borel sets rests on the count in an interval being the limit of
"the numbers of sign changes of `f` along dyadic grids" (route of 1.1, line 124), which gives the
almost everywhere measurability of the count. A system of `m ≥ 2` equations has no sign changes to
count, so an implementer following the text has no argument for the measurability of
`ω ↦ #{t ∈ B : f t ω = 0}` on a box in `ℝ^m`, and the π-λ step has nothing to start from.

The smallest change is one sentence in the route of 1.2: for `m ≥ 2` the count in a closed box is
almost surely the increasing limit of the number of closed dyadic subcubes that contain a zero (the
limit used in the lower bound of GaussianFieldsSupremaAndExcursions §5.4); "the cube `Q` contains a
zero" is the event `min_Q ‖f‖ = 0`, measurable because the paths are continuous, and almost surely
no zero lies on a face of the grid, since a compact piece of a hyperplane has volume `0` and so
mean count `0` by the formula on boxes. The statements of 1.2 and 3.2 are not affected.

## C02 — Two locators into Edelman–Kostlan name the wrong section for the page given

In 5.2 (line 447) the sentence on omitted convergence proofs is cited as "Edelman–Kostlan, §3.2,
p. 10". Page 10 is right, but the remark stands in the text after Theorem 3.1, before §3.1; §3.2
begins on p. 12 (EdelmanKostlan1995 lines 442–443 and 539). Write "the remark after Theorem 3.1,
p. 10". In 1.2 (line 154), "§4.4 and Theorem 7.1, p. 27" reads as if §4.4 were on p. 27; it is on
pp. 17–18 (EdelmanKostlan1995 line 800). Write "§4.4, pp. 17–18, and Theorem 7.1, p. 27".

## N01 — The last sentence of the prior-formalization paragraph is undated

"No public Lean development found proves Kac's formula, …" (Scope and ownership, line 573) reports a
search at one moment, while the sentences before it are pinned by commit hashes. Would read
timelessly as "At these commits neither repository proves …".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `zeroGram`, `zeroIntensity`, `lintegral_encard_zeros_eq` | random line `(1, t)`, random cosine, `φ₀ = 1`, `ι = ∅`, `S = 0` | line: Gram `1`, `∫ = 1`; cosine: `1/π`, `2` per period; constant: Gram `0`, excluded; empty or zero `S`: `U = ∅`, `0 = 0` | true | none |
| 1.1 route against supplier §5.4 | each hypothesis of the supplier's Lean signature | `dimH ∅ = 0 ≤ 0`; `μH[0](∂T) = 2`; `x·abs(ln x) ≤ 1/e` gives the modulus; `p_t(0)·E abs(A) = √Gram/(π q)` | matches | none |
| 1.2 `fubiniStudyPullback`, `lintegral_encard_commonZeros_eq` | `m = 0`, `m = 1`, affine `(1, x, y)` | `m = 0`: `π^{−1/2}Γ(1/2) = 1`; `m = 1`: `G = Gram/q²`, gives 1.1; affine: `det G = (1+r²)^{−3}`, `(2π)⁻¹ ∫ (1+r²)^{−3/2} = 1` | true | C01 (route only) |
| 1.2 Wishart constant | `m = 1, 2, 3, 4`; pinned hypotheses at `n = p = m`, `q = 1/2` | `0.797885`, `1`, `1.595769`, `3`; `m − 1 < m`, `−1/2 < 1/2`; ratio of `Γₘ` telescopes to `Γ((m+1)/2)/Γ(1/2)` | true | none |
| 2.1 `kacIntensity`, `kac_formula` | `n = 0, 1, 2, 3, 4, 5`; `t = ±1`; five `t` against literal Gram | `n = 0`: `0`; `t = ±1`: junk `0 − 0`; quarters `0.25`, `0.3242559`, `0.3731899`, `0.4101219`, `0.4398993`; Gram vs formula `< 4·10⁻¹⁵`; `π²ρ(1)² = n(n+2)/12` | true | none |
| 2.2 `kacConstant`, `tendsto_kac_sub_log` | quadrature; `n = 10, 100, 1000, 10⁴`; route identities | `C₁ = 0.6257358072`; differences `0.684401`, `0.632047`, `0.626372`, `0.625799`; minus `C₁ + 2/(nπ)`: `−5.0·10⁻³`, `−5.5·10⁻⁵`, `−5.6·10⁻⁷`, `−6.9·10⁻⁹`; partial fractions and both majorants rederived | true | none |
| 3.1 `kostlan_expected_zeros` | `n = 0, 1`, general `n` | `q = (1+t²)ⁿ`, `q(v,w) = nt(1+t²)^{n−1}`, `q(w,w) = n(1+nt²)(1+t²)^{n−2}`, Gram `n(1+t²)^{2n−2}`; `n = 0`: `0 = 0`; total `√n` | true | none |
| 3.2 `MultiIndex`, `kostlanWeight`, `shub_smale_expected_zeros` | `m = 0`, some `d i = 0`, `m = 1`, radial integral `m = 1, 2, 3` | kernel `(1+⟨s,t⟩)^d`; `det M = (1+r²)^{−(m+1)}`; `m = 0`: `1 = 1`; `d i = 0`: `0 = 0`; integrals `π`, `2π`, `π²` | true | C01 (route only) |
| 3.2 against Azaïs–Wschebor (13) | constants `K_m`, `L_m` | `(2π)^{−m/2} L_m = π^{−(m+1)/2} Γ((m+1)/2)`; `h = 1/(1+x)`, `q_i = d_i/(1+x)` | same density | none |
| 4.1 `trigSum_expected_zeros` | all `ν k σ k = 0`; `K = 0`; Dunnage `n = 1, 2, 3` | `q(v,v) = ∑σ²`, `q(v,w) = 0`, `q(w,w) = ∑ν²σ²`; degenerate: `⊤·0 = 0`; `K = 0` excluded; `2`, `3.16228`, `4.32049` | true | none |
| 5.1 `isGaussianProcess_of_ae_tendsto` | constants `1/N → 0`; `(1 − 1/N)ξ` | Dirac limit is `IsGaussian` at the pin; covariances converge; route: variance from `abs φ`, mean from tightness | true | none |
| 5.2 `randomPowerSeries_isGaussianProcess` | `R = 0`, `c k = 1`, `c k = 1/k!`, `c k = 0` | `R = 0`: all three conjuncts vacuous or empty index; kernels `1/(1−st)`, `e^{st}`; `abs(st)^k ≤ max(s², t²)^k` gives summability | true | C02 (locator) |
| 5.3 `powerSeries_expected_zeros` | `[−1/2, 1/2]`, `x = y` | `∂ₛ∂ₜK = (1+st)/(1−st)³`; Gram `(1−t²)^{−4}`; intensity `1/(π(1−t²))`; `log 9/(2π) = 0.3496992`; point: `log 1 = 0` | true | none |
| 5.4 `entireSeries_expected_zeros` | kernel `e^{st}` | `∂ₛ∂ₜK = (1+st)e^{st}`; Gram `e^{2t²}`; intensity `1/π` | true | none |
| Conventions (junk values, laws) | `multivariateGaussian` off PSD, `stdGaussian`, `Eucl 0` | pin: Dirac mass off PSD; `multivariateGaussian 0 1 = stdGaussian`; point of volume `1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GaussianFieldsSupremaAndExcursions §5.4 | yes, on main | yes | `lintegral_encard_levelSet_gaussian`; each hypothesis matched to the route |
| 1.2 | GaussianFieldsSupremaAndExcursions §5.4 | yes | yes | `n = m`, `D = m²`, `Φ` injective, `K = 0` |
| 3.2 | GaussianFieldsSupremaAndExcursions §5.4 | yes | yes | as 1.2, rows of different scale |
| 5.3 | GaussianFieldsSupremaAndExcursions §5.4 | yes | yes | `n = D = 1`, cutoff for the global `C¹` hypothesis |
| 5.4 | GaussianFieldsSupremaAndExcursions §5.4 | yes | yes | as 5.3 |
| Conventions | GaussianFieldsSupremaAndExcursions, Conventions and §6.3 | yes | yes | `Eucl`, `coordDeriv`: bodies identical to the supplier's |
| Scope | ArithmeticStatisticsPartVI (fixed number of real roots) | yes | yes | "Support real roots", Dembo–Poonen–Shao–Zeitouni |
| Scope | HeightsRationalPointsAndObstructions (uniform coefficients) | yes | yes | qualitative unboundedness in probability |
| Scope | RandomMatrices, RealRootCountingAndIsolation | yes | yes | neighbours only, nothing consumed |

- Source locators checked against the text: 17 in Edelman–Kostlan (Lemma 2.1; Theorems 2.1, 2.2, 3.1, 7.1; (2), (3), (7); §§2.4, 3.1.2, 3.2.1, 3.2.2, 3.2.3, 3.2.4, 4.4, 5, 7.2), 3 in Azaïs–Wschebor (Theorems 3, 4, §5.1); 2 imprecise (C02).
- Library declarations opened at the pin: 23 of Mathlib (among them `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean` `multivariateGaussian_zero_one`, `Mathlib/LinearAlgebra/Matrix/PosDef.lean` `PosSemidef.diagonal`, `Mathlib/MeasureTheory/Measure/LevyConvergence.lean` `isTightMeasureSet_of_tendsto_charFun`) and 7 of Tau Ceti (`Wishart/Determinant.lean`, `Wishart/Agreement.lean`, `Gaussian/IsGaussianProcess.lean`, `SymmetricPower/Form.lean`); all exist under the names given.
- Cross-roadmap citations resolved: 9 (table above). Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `infer_instance`, `simp`) on a copy: none of the 11 theorems closes.
- Elaborated types of the 20 declarations compared with the README statements: no binder lost, generality equal.
- Headline theorems (Edelman–Kostlan formulas, Kac's formula, its asymptotics, Kostlan's `√n`, Shub–Smale): all stated in `Suggested.lean`.
- Downstream use: Kac's formula and asymptotics, 5 clauses: coefficient law → Mathlib `stdGaussian`; count and mean → `Set.encard`, `∫⁻` (supplier's conventions); intensity → 2.1 `kacIntensity`; constant → 2.2 `kacConstant`; Kac–Rice input → GaussianFieldsSupremaAndExcursions §5.4 through 1.1.
- Downstream use: Shub–Smale theorem, 5 clauses: index set → 3.2 `MultiIndex`; variances → 3.2 `kostlanWeight` (Mathlib `Nat.multinomial`); independence → Mathlib `iIndepFun`; determinant mean → Tau Ceti Wishart moments; Kac–Rice input → supplier §5.4.

Overlap check: read GaussianFieldsSupremaAndExcursions, SeriesOfIndependentRandomVariables, KalmanFiltering, CharacterizationsOfTheNormalLaw, QuadraticFormsAndMultivariateTests, WilksLambdaAndMANOVA; nothing shared (the Kac–Rice formulas are GaussianFieldsSupremaAndExcursions' and are cited; StochasticCalculus uses an `L²` closure of Gaussian spans inside a route and states no target that 5.1 repeats).

Source independence: 12 passages compared with 2 sources, none shared beyond formulas; largest share EdelmanKostlan1995, 21 of 23 locators; contents compared with EdelmanKostlan1995: independent (Layer 1 ↔ Theorems 3.1 and 7.1, Layer 2 ↔ §§2.3–2.5, Layer 3 ↔ §§3.1.2 and 7.2, Layer 4 ↔ §3.2.4, Layer 5 ↔ §§3.2.1 and 3.2.3 plus two results of its own; neither order nor grouping is the source's).

Research link: the headline targets are Kac's formula and the general density of Edelman–Kostlan (1995), with their asymptotic constant, and the Shub–Smale count as reproved by Azaïs–Wschebor (2005) through the Rice formula, the method used here; rests on the README's references and both texts as read.

## Not verifiable

- The declaration names, files and commits of google-deepmind/formal-papers and formal-papers-2022 in the prior-formalization paragraph: outside the pinned libraries, not opened.
- Adler–Taylor, Corollary 11.2.2, named in the references through the supplier: not opened; the supplier's statement was read instead.

## Source issues

- **Misprint** in EdelmanKostlan1995 at Theorem 7.1, p. 27: the source says `v` is "any differentiable from `ℝ^m` to `ℝ^{n+1}`", with the noun missing; it should be "any differentiable function"; affects nothing.
- **Misprint** in EdelmanKostlan1995 at §3.2.4, p. 14: the example of an infinite root density writes the frequencies as `v_k = k`; it should be `ν_k = k`, the frequencies of the sum; affects nothing.

## For the human reviewers

- Licence: the README (Scope and ownership, prior formalization) names google-deepmind/formal-papers as proving the interval case of 1.1 and says nothing is copied; the Lean file was not compared with that repository.
- Licence: Azaïs–Wschebor was read in the 2004 copy on M. Wschebor's publication page at `cmat.edu.uy`, and the README cites its pages, not those of the journal (Found. Comput. Math. 5, 125–144).
