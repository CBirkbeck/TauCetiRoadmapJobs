# Review of GaussianTailsAndOrthantProbabilities (pull request #3194 at a3f79b9)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of both layers was recomputed on this head (the comparison lemma and its three applications, the Mills-ratio and hazard theorems, Owen's line formula, Plackett's identity, the Fréchet endpoints, Sheppard's formula by the new route through Tau Ceti's hyperplane formula, the trivariate formula at two singular matrices, the equicorrelated orthant), every source locator was read at its place, and every cited library declaration was opened at the pins. There are two small corrections (a locator into Gasull–Utzet, carried over from the previous review, and the owner of Slepian's lemma left unnamed) and three format notes, none blocking. Two points about the sources are left for the human reviewers.

## C01 — "Section 5" of Gasull–Utzet is item 5 of Subsection 3.4 in the version on arXiv

The Chernoff-type Example of Layer 1 (README line 152) and the References entry (line 496) cite "Gasull and Utzet, Section 5" for the bound `1 − Φ(x) < e^(−x²/2)/2` and its optimality. In arXiv:1307.3433v1, the copy that can be read from an open repository, the paper has three sections and an appendix; the Chernoff-type bounds are the fifth numbered item of Subsection 3.4 (GU13 lines 805–823), where the bound is derived from the decrease of the Mills ratio and called optimal with a reference to Chang et al. A reader who looks for a Section 5 finds none. This remark was made on the previous head and the two passages are unchanged. Corollary 2(i) (GU13 line 85) and Theorem 9 (line 396, Subsection 3.2, with the attribution to Sampford and Shenton at line 54) are as cited.

Would you cite "Subsection 3.4, item 5" and give arXiv:1307.3433 as the preprint, or confirm the numbering of the copy you read?

## C02 — The scope paragraph leaves Slepian's lemma without its owner, which is on main

"Not treated here: Slepian's inequality for Gaussian vectors in general dimension" (README line 424) tells the reader that the statement lies outside this roadmap but not where it is. GaussianComparisonInequalities, on main, states it as §2.1 (its `slepian`: equal variances, dominated increments, one threshold `τ` for all coordinates), and the README's parenthesis "in dimension two with equal thresholds it gives the non-strict monotonicity in `ρ`" is exactly that statement at `n = 2`, so the comparison with 2.3 is already correct. Naming the roadmap and section there ("GaussianComparisonInequalities §2.1") would complete it; the interpolation formula two bullets above is that roadmap's §1.1 and could be named the same way beside the Tau Ceti declaration.

## N01 — Tau Ceti already has the derivative of `−log(1 − cdf)` used in the route of 1.2

The log-concavity step of 1.2 (README line 135) differentiates `log Q` by hand. The pinned Tau Ceti has `TauCeti.Probability.hasDerivAt_neg_log_one_sub_cdf` (`TauCeti/Probability/Hazard.lean`); it could be named on the *Needs* line of 1.2. Carried over from the previous review.

## N02 — The Layer 2 section comment in the Lean file drops "and trivariate"

`Suggested.lean` line 48 reads "Layer 2: bivariate normal probabilities"; the README's layer title is "bivariate and trivariate normal probabilities", and 2.5 and 2.6 stand under it. Carried over from the previous review.

## N03 — The Dümbgen equation numbers are those of v3 only

The README pins arXiv:1012.2063v3, and (2), (3), (9) are right there (Due10 v3 lines 42, 59, 124). The arXiv now serves a v4 in which Gordon's bounds are (3), the Komatu–Birnbaum bounds are (4) and the derivative identity is unnumbered (Section 2.1), so a reader who follows the bare arXiv number finds other equations. A half-sentence "numbering of v3" in the References entry would prevent that.

## Verified sound

Previous review (head 1c5d845): no finding to repair. Its small correction C01 and format notes N01, N02 are not taken up on this head and are repeated above as C01, N01, N02.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.0 `R′ = xR − 1`, `R″ = (1 + x²)R − x`; comparison lemma | quotient rule by hand; `g′` expanded; `x = 0` | `R(0) = 1.2533141 = √(π/2)`; `R′(0) = −1`; `R″(0) = 1.25331`; `R` terms cancel in `g′`; `R e^(−x²/2) = √(2π) Q` | holds | none |
| 1.0 (a), (b), (c) | `x = −8, −3, −1, 0, 0.5, 1, 3, 8, 20`; algebra of (b), (c) by hand | `x = 1`: `1/x − R = 0.3443`, `R − x/(1+x²) = 0.1557`, `R − (√(x²+4) − x)/2 = 0.03765`; `x = 20`: `1.2e−4`, `6.1e−7`, `3.0e−7`; `xu−1−u′ = −2/(1+x²)²`, `−(1−h′)/h²` | holds | none |
| 1.1 strict decrease and convexity on `ℝ` | same nine points | `R′`: `−677.0` (−3), `−1` (0), `−0.0862` (3), `−0.00248` (20); `R″`: `2256.35`, `1.2533`, `0.0459`, `2.46e−4` | holds | none |
| 1.2 `λ′ = λ(λ − x) ∈ (0, 1)`; strict log-concavity | same points; finite difference of `λ` | `λ(λ−x)` against difference quotient: `0.73151959` both (0.5); `4.04e−14` (−8); `0.6366198 = 2/π` (0); `0.99753674` (20); `(log Φ)″(3) = −0.01333` | holds | none |
| 2.0 representation; `corrMatrix2`; density | `L Lᵀ` for `L = !![1,0;ρ,s]`; completing the square | `L Lᵀ = !![1,ρ;ρ,1]`; `x² + (k−ρx)²/s² = (x² − 2ρkx + k²)/s²`; `φ(x)φ(a) = s·φ₂` | holds | none |
| 2.1 Owen on `k = 0` | `(h, ρ) = (0, ½), (1.3, −0.7), (−0.4, 0.9), (2, 0.3), (0.7, 0)`; `ρ = 1` | quadrature `0.408183327`, formula `0.408183327` at `(1.3, −0.7)`; sign variant `0.4950`; `(0, ½)`: `⅓` both, variant `⅙`; `ρ = 1`, `h = 0`: `½` against `¼` | holds; hypothesis needed | none |
| 2.2 Plackett | `(h, k, ρ) = (0,0,0.3), (1,−0.5,0.6), (−1.2,0.8,−0.4)`; `∂a/∂r` by hand | central difference `0.0468855`, density `0.0468855` at `(1,−0.5,0.6)`; `0.1668397` both at `(0,0,0.3)`; `0.0795275` both at the third | holds | none |
| 2.3 endpoints and strict increase | `(h, k) = (0,0), (−1,0), (0.5,1.2), (1,−0.3), (−2,−1)`; `ρ = ±0.99999` and five interior values | `(0.5,1.2)`: `0.57639` against `Φ(h)+Φ(k)−1 = 0.57639`, `0.69146` against `Φ(0.5)`; `(−1,0)`: `0` and `0.15866 = Φ(−1)`; increasing at all five pairs | holds | none |
| 2.4 Sheppard, route through the hyperplane formula | `ρ = 0, ±½, 0.9, −0.99, ±1, 2`; `½ − arccos(ρ)/(2π)` | `ρ = 0.9`: `0.42821685` both; `−0.99`: `0.02252671` both; `ρ = −1`: `½ − π/(2π) = 0`; `ρ = 2`: left `0`, right `½` | holds; hypothesis needed | none |
| 2.5 trivariate orthant | `I`; singular `(½, ½, −½)`; singular rank 2 `(0, 1/√2, 1/√2)`; generic `(0.3, −0.6, 0.2)`; non-unit diagonal | simulation / formula: `0.1250 / 0.1250`; `0.1670 / 0.1667`; `0.2488 / 0.2500`; `0.1136 / 0.1141`; `!![4,1,0;1,1,0;0,0,1]`: `0.1672` against formula `¼` | holds; unit diagonal needed | none |
| 2.6 equicorrelated orthant | `n = 0, 1, 2, 3, 4, 6`; `L Lᵀ` by hand | `n = 0`: whole space, `1`; simulation `0.5006, 0.3318, 0.2487, 0.1998, 0.1434` against `½, ⅓, ¼, ⅕, 1/7`; 2.5 at all `½`: `⅛ + ⅛ = ¼` | holds | none |
| Examples of Layer 2 | sign correlation; positive quadrant dependence | `4(¼ + arcsin ρ/(2π)) − 1 = (2/π) arcsin ρ`; `ρ = ½`: `⅓`, the value in MathematicalStatisticsNonparametric §4.2; `Φ₂(h,k;0) = Φ(h)Φ(k)`: `0.611896` both | holds | none |
| Scope: DLMF 7.8.2 and 7.8.5 imply Gordon and Birnbaum–Komatu | `R(x) = √2·M(x/√2)` | lower bound becomes `2/(x + √(x²+4))`; `x M < (x²+1)/(2x²+3) < ½` gives `R < 1/x`; `2/(x+√(x²+4)) > x/(1+x²)` since `(2+x²)² > x⁴+4x²` | holds | none |
| Scope: Slepian "with equal thresholds" (C02) | GaussianComparisonInequalities §2.1 at `n = 2` | one threshold `τ`; `P(X₀ ≥ τ or X₁ ≥ τ)` decreasing in `ρ`, so `Φ₂(τ, τ; ρ)` nondecreasing | sentence true; owner unnamed | C02 |
| C01 locator | arXiv:1307.3433v1 section list | sections 1–3 and an appendix; Chernoff item at GU13 lines 805–823, inside 3.4 | locator differs | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | SteinsMethodForNormalApproximation §2.1 | yes, on main | yes: its route and *Needs* consume `millsRatio_bounds` | no *Needs* line of this roadmap cites another roadmap |
| Scope and ownership | MathematicalStatisticsNonparametric §4.2 | yes, on main | yes: the Check with `τ = (2/π) arcsin ρ = 1/3` at `ρ = 1/2` | derived by the sign-correlation Example |
| Scope and ownership | StandardDistributions §8.2 | yes, on main | yes: `Real.owensT` and its values, derivatives and symmetries | |

- Source locators checked against the text: 15 (Dümbgen v3 (2), (3) with the Birnbaum and Komatu attribution, Gordon's bounds, (9); Gasull–Utzet Corollary 2(i), Theorem 9 with its domain `x ≥ 0`, the Chernoff item; Koch–Lapidoth Proposition 2 with `|ρ| < 1` and (11), Proposition 3 with `det K > 0` and (12), references [10] and [14]; Meyer (2.2)–(2.3) p. 2, (2.5), the ordering and (2.10) p. 3, (3.10), (3.11), (3.14) p. 6; DLMF 7.8.2–7.8.5).
- Library declarations opened at the pins: 34 (22 of Tau Ceti, 12 of Mathlib), all present with the hypotheses the README states. Tau Ceti: `one_sub_cdf_gaussianReal_lt_gaussianPDFReal_div` (`r > 0`), `mul_gaussianPDFReal_le_one_add_sq_mul_one_sub_cdf` (every `r`, non-strict), `one_sub_cdf_gaussianReal_lt_exp_div_two`, `monotone_cdf_div_gaussianPDFReal` (monotone, not strict), `measureReal_stdGaussian_inner_neg_and_inner_nonneg` and `measureReal_stdGaussian_sign_inner_ne` (unit vectors, finite dimension), `gaussianReal_zero_Ioi_zero` (`v ≠ 0`), `map_affine_multivariateGaussian` (rectangular `L`, positive semidefinite `S`), `continuous_multivariateGaussian`, `IsGaussian.map_neg_eq_self`, the skew-normal integral, `hasDerivAt_integral_multivariateGaussian_interpolate` (`C²` with bounded second derivative, so it does not give 2.2). Mathlib: the twelve lemmas of the supplier list.
- Duplication by object: no Mills-ratio monotonicity or convexity, Gaussian hazard bound, strict log-concavity of `Φ`, bivariate distribution function, Plackett, quadrant or orthant statement in the pinned Mathlib or Tau Ceti, in a roadmap on main or at an open head; the non-strict neighbours are named in the scope section.
- Overlap check: read GaussianComparisonInequalities (main; owns Slepian's lemma with one threshold and the interpolation formula, see C02), CopulasAndDependenceBounds (open; Fréchet–Hoeffding bounds for general laws, leaves concordance measures and elliptical copulas untreated), StandardDistributions and SteinsMethodForNormalApproximation (main); nothing shared: Owen's `T` and the tail bounds on `x ≥ 0` are cited to their owners, and 2.3 gives the Gaussian endpoint values, not the general bounds.
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (8 warnings); the 13 elaborated signatures agree with the README statement by statement (coordinates are `x.ofLp i`, no binder lost); the one-tactic probe (`rfl`, `simp` and `norm_num` with the five definitions unfolded, `infer_instance`) closes none of the 8 theorems. All 8 headline theorems (1.1, 1.2, 2.1–2.6) are stated; none is unstatable and the docstring names none.
- Downstream use: Sheppard's quadrant value as used for Kendall's `τ` (Layer 2 Example; MathematicalStatisticsNonparametric §4.2), 4 clauses: the law → Mathlib `multivariateGaussian` with `corrMatrix2` (2.0); `|ρ| ≤ 1` → hypothesis of 2.4; the quadrant → set of 2.4; the value → 2.4. Downstream use: strict log-concavity of `Φ` and `1 − Φ` on `ℝ` (scope paragraph on whole-line tails), 3 clauses: `Φ` → Mathlib `cdf (gaussianReal 0 1)`; positivity of `Φ`, `1 − Φ` → Tau Ceti `cdf_gaussianReal_pos`, `cdf_gaussianReal_lt_one`; concavity → 1.2. Downstream use: trivariate orthant value, 3 clauses: positive semidefinite `C` with unit diagonal → hypotheses of 2.5; pair laws → `map_affine_multivariateGaussian`; value → 2.5.
- Automatic checks: all passed. The pull request's title and description agree with the head (8 theorems, 5 definitions, both imports, the route of 2.4 through the library's Sheppard formula).

Source independence: 20 passages compared with 5 sources, none shared; largest share Meyer (arXiv:0912.2816v1), 6 of 14 locators; contents compared with Meyer (sections 1–7): independent, Layer 2 takes 2.1 from Meyer's Section 3 and 2.2–2.4 from Section 2, and 2.5–2.6 are not in it.

Research link: Layer 1 extends to the whole line the Mills-ratio results surveyed by Dümbgen (2010) and Gasull–Utzet (2014); Layer 2's orthant values are the base points of the expansions of Koch–Lapidoth (2010) and the normal-copula facts of Meyer (2009). Rests on the README's sources, read here.

## Not verifiable

- Gasull–Utzet at the README's preprint address and in the published article: not read; arXiv:1307.3433v1 was read instead, so the section numbering of those two copies is unconfirmed (C01).
- Sheppard (1900), Stieltjes (1889), Plackett (1954), Owen (1956), David (1953), Birnbaum, Komatu, Sampford, Shenton: not read; the README names them only as its secondary sources attribute them, without locators, and those attributions were confirmed in the secondary sources.

## Source issues

- none

## For the human reviewers

- **Scope.** The six theorems of Layer 2 are classical (1889–1956); the README gives no locator into a primary or textbook source for them, only into two arXiv texts (Meyer 2009; Koch–Lapidoth 2010) and its own proofs.
- **Licence.** The README's address for the Gasull–Utzet preprint (References, line 495) is a university repository, `ddd.uab.cat`; the same paper is arXiv:1307.3433.
