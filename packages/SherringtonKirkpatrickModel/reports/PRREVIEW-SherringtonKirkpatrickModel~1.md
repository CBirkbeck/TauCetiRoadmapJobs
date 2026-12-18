# Review of SherringtonKirkpatrickModel (pull request #6866 at 9833f30)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: `Suggested.lean` has an instance whose body is `sorry`, and the cascade definitions and the cascade theorem are built on it. I found no error in the mathematics: every statement I could recompute or derive holds, including the headline theorems with a general law of the external field. There are two small corrections and one format note, none blocking. The two books that carry the locators are paywalled, so their theorem and equation numbers were not checked against the text; that and the author's own repository cited as a source of code are left to the human reviewers.

## R01 (P2) — The instance that `zetaPointsLaw ζ` is a probability measure has the body `sorry`, and the cascade definitions depend on it

An implementer cannot tell a statement to prove from a fact assumed: `cascadeLaw` is an infinite product over this instance, so `cascadeOverlapLaw` and the theorem `ghirlandaGuerra_cascadeOverlapLaw` of 4.5 all rest on an admitted instance (`Suggested.lean`, line 288). The file's rule is that no `def`, `abbrev`, `instance` or `opaque` has `sorry` as its body.

The claim itself is true for every real `ζ`: `{M : rankedPoints M n > c}` is, for `c ≥ 0`, the countable union over rational `t > c` of `{M : n < M [t, ∞)}`, because `t ↦ M [t, ∞)` is nonincreasing, and the two junk cases of the supremum (empty and unbounded) are countable conditions as well. So ranking is measurable and the image of the Poisson law is a probability measure.

The smallest change: state the measurability as a theorem and derive the instance from it. I elaborated this at the pins, with `sorry` the only warning:

```lean
theorem measurable_rankedPoints : Measurable rankedPoints :=
  sorry

instance (ζ : ℝ) : IsProbabilityMeasure (zetaPointsLaw ζ) :=
  (Measure.isProbabilityMeasure_map_iff measurable_rankedPoints.aemeasurable).2 inferInstance
```

The README already lists "ranking is measurable" in the first item of 4.1; name the theorem there.

## C01 — The value quoted at `N = 6` in the second Check of 2.7 is `1.139`, not `1.140`, and it is not an exact enumeration

A reader who recomputes the Check gets another third decimal and cannot tell whether the model or the number is off. For the Sherrington–Kirkpatrick model at `β = 0.4`, `h = 0`, `N = 6`, I summed over the 64 configurations exactly and averaged over the 15 Gaussian couplings by simulation: two runs of `10⁶` samples give `N ν(R_{1,2}²) = 1.13903` and `1.13900`, each with standard error `0.00007`. The value at `N = 10` agrees (`1.1566 ± 0.0009` against `1.157`), and so does the limit `1/(1 − β²) = 1.190`. The average over the disorder is a 15-dimensional Gaussian integral, so "exact enumeration" describes only the sum over configurations. Write `1.139`, and say how the average over the couplings was taken (README line 477).

## C02 — The Lean statement of 4.5 allows every sequence `q`, while 4.4 and 4.5 ask for `q_0 ≤ ⋯ ≤ q_r` in `[0, 1]`

`ghirlandaGuerra_cascadeOverlapLaw` takes `q : ℕ → ℝ` with no hypothesis, so the prose and the formal statement differ in generality. The wider statement is true: for a strictly increasing `q'`, the array `q_{α ∧ β}` is a function, entry by entry, of the array `q'_{α ∧ β}`, so the identities for `q'` with test functions composed with that function give the identities for `q`. Either say in 4.5 that the identities hold for every choice of the values `q_p` (the route then starts from an increasing choice), or add the monotonicity to the Lean signature.

## N01 — Several Tau Ceti declarations are cited without their namespace

In the `*Needs:*` lines and under "From Tau Ceti": `integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`, `hasDerivAt_integral_multivariateGaussian_interpolate`, `poincareInequality_stdGaussian`, `IsPoissonRandomMeasure.map` and `IsPoissonRandomMeasure.exists_isMarkovKernel_marking_prod` are in `TauCeti.Probability`; `isPoissonRandomMeasure_poissonLaw`, `PoincareInequality.variance_le_of_lipschitzWith` and `LogSobolevInequality.measureReal_abs_sub_integral_ge_le_of_lipschitzWith` are in `MeasureTheory.Measure`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 covariance, Checks | `N = 1`; `N = 2`, `β = 1`; pairs `i < j` | `F_1 = log 2 + E log cosh h`; `F_2 = 0.797905`, bound `0.943147`; pair covariance `(β²/2)(N R² − 1)` | holds | none |
| 1.2–1.3 integration by parts, interpolation | `S = {1,2}`; constant `D`; `U = I`, `V = 0` | both sides `E[p − p²]`; coefficients `n² − 2n² − n + n(n+1) = 0`; `E log cosh(z/√2) = 0.2095 ≤ 0.25` | holds | none |
| 1.5 superadditivity | `ξ = x³`, `M = N`; `M = 0` in Lean | `D = 0` at `R' = −R''`; `D = 3N/4 > 0` at `(0, −1)`; `0 ≤ N F_N − N F_N` | holds; convexity needed | none |
| 2.1 replica-symmetric equation (sampled) | `β = 2`, `κ = δ_0`; `β = 0.4`, `h = 0.5`; `κ = δ_0`, `β ≤ 1`; derivative | `q = 0.53037`, values `1.693147`, `1.584786`; `q = 0.224090`, `0.851349`; only `q = 0`; `(β²/2)(q − E tanh²)` rederived | holds | none |
| 2.2 Guerra's replica-symmetric bound | `ξ = β²x²/2`; large `β` | remainder `(β²/4)(1 − q)²`; `4√(log 2) = 3.3302` | holds | none |
| 2.3 exponential moments (headline) | `N = 0`, `N = 1`; `β = 0`; random field | `1 ≤ (1 − 2t − 4β²)^(−1/2)`; `e^t` against `(1 − 2t)^(−1/2)`; variance `(1 − q²)/N`; derivative bound `2Nβ²` rederived with independent sites at `t = 0` | holds for general `κ` | none |
| 2.4 cavity | coefficients; increment | diagonal terms `n(n−1)/2 − n² + n(n+1)/2 = 0`; `β²(1−q)/2 − β²(1−q²)/4 = β²(1−q)²/4` | holds | none |
| 2.5 decorrelation | `n = 0, 2`; `h = 0` | `0 ≤ K·ν`; `E⟨σ_1σ_2⟩² = (Nν(R²) − 1)/(N − 1)`; factor `N^n/(N)_n ≤ n^n/n!` | holds for every mixture | none |
| 2.7 second moments | `β = 0`; `h = 0`, `β = 0.4`, `N = 6, 10` | `(1 − q²)/N`; limit `1.190`; simulated `1.1390 ± 0.0001`, `1.1566 ± 0.0009`; README `1.140`, `1.157` | formulas consistent; one digit off | C01 |
| 2.8 Almeida–Thouless | `β = 2`, `h → 0`; `β = 0.4`, `h = 0.5` | `β²(1 − 2q + r) = 1.36267`; `0.09889`; `d/dx E tanh² = β²(1 − 4q + 3r)` | holds | none |
| 3.2–3.3 Dovbysh–Sudakov, recovery (3.3 sampled) | identity array; `3 × 3` with `−1/2`; weights on `e_{2i}` against `e_i` | `x = 0`, `a = 1`; eigenvalues `3/2, 3/2, 0` but `E x_1·x_2 ≥ 0`; no unitary maps one to the other | holds; isometry of the span needed | none |
| 3.4 compactness (sampled) | `ξ = 0`, `h = 0` | `R → 0` off the diagonal, `G = δ_0`, `a_l = 1` | holds | none |
| 3.5 Ghirlanda–Guerra identities (sampled) | constant array; mixture of two constants; `n = 1` | both sides `ψ(c) E f`; variance of `ψ` forced to `0`; trivial | holds; agrees with arXiv:1112.1003 (1.1) on off-diagonal `f` | none |
| 3.6 continuity (sampled) | `Γ = δ_ρ`; `C_z = C_y = 0` | `log 2 + E log cosh(√C_z(1) z + h)`; `log 2 + E log cosh h` | holds | none |
| 4.1–4.2 Poisson points | tail; moments; Gaussian marks | `μ[t, ∞) = t^(−ζ)`; `ζ/(1 − ζ)`, `ζ/(ζ − a)`; `E X^ζ = 1`, shift `tζv` | holds | none |
| 4.1 instance | all real `ζ`; junk values of the supremum | measurability by rational thresholds; `ζ ≤ 0` gives the zero intensity | true, but admitted | R01 |
| 4.3 cascades (sampled) | `r = 1`; `ζ_0 ≥ ζ_1`; integrability down the levels | `PD(ζ_0)`; `E U^{ζ_0} = ∞`; concave power `ζ_l/ζ_{l+1}` | holds | none |
| 4.4–4.5 overlaps of leaves | `r = 1`; general `q`; `r = 0` | `E Σ v² = 1 − ζ`; `q_r − b = Σ q_p(ζ_p − ζ_{p−1})`; `E Σ v³ = (1 − ζ)(2 − ζ)/2`; constant array | holds; Lean wider than prose | C02 |
| 4.6 Chinese restaurant | seating rule | `(m − ζ)/n`, new block `kζ/n`, equal to `(α, θ) = (ζ, 0)` | holds | none |
| 5.1 positivity, self-overlap (sampled) | `n = 2`; `G = ½(δ_v + δ_{−v})` | factor `1 − μ(A)/n`; `P(A_3) ≥ μ(A)²`; `n − n(n−1)ε < 0` | holds | none |
| 5.3 duplication (sampled) | hypothesis `a* + ε < q*` | matches arXiv:1112.1003 Theorem 4; larger `ε` enlarges the event | holds | none |
| 5.4 ultrametricity (headline) | three groups of `m` | `|σ̄_j|² ≤ c + (q* − c)/m`; `b − a ≤ √q* (2(q* − c)/m)^(1/2)`; three points at `0, π/6, π/3` | holds | none |
| 5.5 one overlap determines the array (headline) | `n + 1 = 3`, equal thresholds | both directions of the equivalence under the largest threshold; `½a² + ½a` | holds | none |
| 5.6 existence, continuity (sampled) | `μ_k = (1 − 1/k)δ_0 + (1/k)δ_1` | diagonal `1` for each `k`, `0` in the limit | holds off the diagonal | none |
| 6.1 Parisi functional | `r = 2`, `ζ = (0,1,1)`; `β_1` only; `β = 2` | reduces to the bound of 2.2; `log 2 + E log cosh(h + β_1 z)`; `1.582611` against `1.584786` | holds; Lean recursion matches | none |
| 6.2 continuity (sampled) | point masses at `0`, `q`; `q = 0.3, 0.7`, `β = 2` | differences `0.0766`, `0.0881` inside `[−β²q²/4, β²q/2]`; entropy bound `v/2` | holds | none |
| 6.3–6.4 perturbation | variance; rates | `9 · (1/3) = 3`; `N^(1/2 − 2γ)`, `s^(−1/2)`; factor `s 2^(−p) x_p n Δ` | holds | none |
| 6.5 positivity at finite `N` (sampled) | `H = 0`; two opposite configurations | `P(R = −1) = ½` at `N = 1`; near `½` | statement consistent | none |
| 6.6 Guerra's bound (sampled, headline) | `ξ = β²x²/2`; `ξ = x³`; random field | `(β²/2)(a − b)²`; `(a − b)²(a + 2b)`; endpoint sums over sites conditionally on `h` | holds | none |
| 7.1–7.2 cavity representation, choice of `x^N` (7.2 sampled) | `p = 2`; `β_1` only; probability bound | `N/(N + 1)`; `A_N = F_{N+1}`; `ε/(2c + ε) ≥ ε/(3c)` | holds | none |
| 7.3 Parisi formula (headline) | `β_1` only; `β < 1/2`, `h = 0`; infimum bounded below | both sides `log 2 + E log cosh(h + β_1 z)`; `log 2 + β²/4`; `log 2 + E log cosh h` | holds; `⨅` is a real infimum | none |
| 8.1 differentiability (sampled) | `β_p = 0`; `β < 1/2` | derivative `0`; `β_2 (1 − 0)` | holds | none |
| 8.3 generic models (headline) | all `β_p ≠ 0`; Sherrington–Kirkpatrick; diagonal of the limit | Müntz condition on even and odd exponents; even span; diagonal `1` allowed by the definition of the identities | holds | none |
| 8.4 universality (sampled) | `N = 1`; Gaussian `m`; constant | `log 2` both; `0`; my bound `b³ E|x|³/√N ≤ 3 b³ E|x|³/√N`; `skMixture(√2 b)` has `ξ = b²x²` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumOptimization §1.1 | on main | yes | `spin`, `−1` on `true` |
| 1.1 | SimulatedAnnealing §3.1 | on main | yes | `gibbs U β ∝ exp(−βU)` |
| 1.4 | RandomMatrices §§2.1–2.2 | on main | yes | Efron–Stein; Gaussian inequalities with `C = 1`, `2 exp(−t²/(2CL²))` |
| 4.1 | SpatialPointProcessFoundations §§5.1–5.2, §5.4 | on main | yes | existence, Laplace functional, simplicity |
| 4.2 | SpatialPointProcessFoundations §§6.1–6.2 | on main | yes | mapping, marking |
| 4.6 | ExchangeablePartitions §3.1, §3.3 | on main | yes | seating `(m − α)/(n + θ)`; `PD(α, θ)`, `restaurant_paintbox` |
| 6.2 | RandomMatrices §2.2 | on main | yes | Gaussian logarithmic Sobolev inequality |

Downstream use: the Parisi formula (7.3), 4 clauses: mixture `ξ` → 1.1 `Mixture`; field law with `E|h| < ∞` → 1.1 `disorderLaw`, `Integrable id κ`; `F_N` → 1.1 `freeEnergy`; `inf_ζ 𝒫(ζ)` → 6.1 `OrderParameter`, `parisiFunctional`. Stated in Lean as `tendsto_freeEnergy`.
Downstream use: ultrametricity (5.4), 3 clauses: random measure on the unit ball of a separable Hilbert space → Mathlib `Kernel`, 3.1 `gramLaw`; the identities → 3.5 `GhirlandaGuerra`; the inequality almost surely → `GhirlandaGuerra.ae_min_le`.
Downstream use: the high-temperature bound (2.3), 4 clauses: `0 ≤ β`, `2t + 4β² < 1` → hypotheses; `q` → 2.1 `rsOverlap`; `ν` of two replicas → 1.1 `replicaMean`; the mixture → `skMixture`. Stated as `replicaMean_exp_overlap_sub_sq_le`.

- Source locators checked against the text: none in the two books (paywalled). Statements of 3.2–3.3, 3.5, 5.2–5.4, 6.1, 6.3, 8.3 and 8.4 compared with arXiv:0905.1524, arXiv:1112.1003 and arXiv:1211.1094.
- Library declarations opened at the pins: 17 of Tau Ceti and 28 of Mathlib, all present (`Matrix.PosSemidef.hadamard` is in `Mathlib/Analysis/Matrix/Order.lean`).
- Cross-roadmap citations resolved: 7 of 7 on main. Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (22 of them). Elaborated types of all 58 declarations compared with the README; the theorems of Layer 5 keep `CompleteSpace`, `SecondCountableTopology` and `BorelSpace`.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on a copy: none of the 22 admitted declarations closes. No padding.
- Headline theorems: all five of the overview are stated in Lean.
- Duplication: no declaration on the Sherrington–Kirkpatrick model, the Parisi functional, the Ghirlanda–Guerra identities, cascades or the Dovbysh–Sudakov representation at the pins; no other roadmap, on main or open, plans them.

Overlap check: read CurieWeissModel, HopfieldModelThermodynamics, ConstructiveFieldTheoryPhi4, GaussianComparisonInequalities, ExchangeablePartitions; nothing shared (the interpolation formula for a test function stays with GaussianComparisonInequalities §1.1, `PD(α, θ)` with ExchangeablePartitions §3.3, and 4.6 compares). The open roadmaps were searched at their heads by object; none has these objects.

Source independence: 9 passages compared with 3 sources (arXiv:0905.1524, arXiv:1112.1003, arXiv:1211.1094), none shared; largest share P, 47 of 71 locators; contents of P and of T not compared: neither book nor its table of contents could be read.

Research link: Layers 3–5 are Panchenko's ultrametricity theorem (2013), Layers 6–7 Guerra's bound and Panchenko's proof of the Parisi formula for mixed `p`-spin models, Layer 2 Talagrand's high-temperature theory (2011); from the README's references and from arXiv:1112.1003 and arXiv:1211.1094, which I read.

Scope: mainstream mathematics — Panchenko, The Sherrington–Kirkpatrick Model, Springer Monographs in Mathematics, Springer, 2013; Talagrand, Mean Field Models for Spin Glasses, Springer, 2011; ultrametricity also in Annals of Mathematics 177 (2013), 383–393. Venues verified from the Crossref records of the three DOIs.

## Not verifiable

- Every locator into P (Panchenko's book) and T (Talagrand's volume I): both are paywalled Springer books and no legal copy was found. This covers the sampled targets 2.1, 3.3, 3.4, 3.6, 4.3, 5.6, 6.2, 6.5, 6.6, 7.2, 8.1 and 8.4, and the book numbers in 3.5, 5.1 and 5.3.
- The remark in 5.5 that the step at (P, (2.116)) fails when two overlaps are equal: the book could not be opened. The route the README gives instead is correct.
- The formula for `C²` in 2.7 (T, (1.262)) and the range "all `x ≥ 0`" in the third item of 2.8 (T, Proposition 1.9.5): only the cases `β = 0` and `h = 0` could be recomputed.

Automatic checks set aside as false positives: the scan for TeX-only syntax reports subscripts in three formulas (1.3 and two in 2.4) that stand inside inline code spans continued over a line end.

## Source issues

- **Error** in Panchenko, *On the Dovbysh–Sudakov representation result* (arXiv:0905.1524v1) at Lemma 4, p. 8: the source says two measures on `ℓ²` with the same array law differ by a unitary operator of `ℓ²`; it should be a linear isometry between the closed spans of their supports (weights on `e_{2i}` against the same weights on `e_i`); affects a stated result.

## For the human reviewers

- Licence: the README section "Related formal work" names the repository `anhhuyalex/LML` (Apache-2.0), owned by the pull request's author, as "a source of code". I did not open it or compare `Suggested.lean` with it.
- Not tested: P has 47 of the 71 locators and T the rest; both books are paywalled, so wording and arrangement were compared only with three open papers of Panchenko, not with the books.
