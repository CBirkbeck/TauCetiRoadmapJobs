# Review of RefinedMinimaxLowerBounds (pull request #3301 at b4f5f25)

**Verdict:** accepted

**Summary.** Accepted: no finding. All eight statements were recomputed (constants, degenerate cases, junk values, every Check) and agree with their routes, with the pinned declarations they cite and with the three sources that could be read; `Suggested.lean` elaborates with `sorry` as its only warning and no theorem closes in one tactic. There are one small correction (an inexact quotation of Mathlib's `minimaxRisk`, carried over from the previous review) and four format notes, none blocking. Left for humans: the five locators into Duchi's lecture notes could not be read from a legal copy, and whether this extension of MathematicalStatisticsNonparametric stands under its own title.

## C01 — The supplier contract quotes Mathlib's `minimaxRisk` with a composition that is not the one in the library

A reader who copies the quoted body gets an ill-typed term and cannot tell which composition the routes should unfold. In the Mathlib contract (README line 504) the body is given as `⨆ θ, ∫⁻ y, ℓ θ y ∂((κ ∘ₘ P) θ)`. At the pin, `ProbabilityTheory.minimaxRisk` in `Mathlib/Probability/Decision/Risk/Defs.lean` has `∂((κ ∘ₖ P) θ)`, the composition of kernels; `κ ∘ₘ ·` takes a measure and does not apply to the kernel `P`. The Conventions write the same risk correctly as `κ ∘ₘ P θ`. Replace `(κ ∘ₘ P) θ` by `(κ ∘ₖ P) θ` in the contract and say once that it equals `κ ∘ₘ P θ` (`Kernel.comp_apply`), which the routes use.

## N01 — "For `d`, `n ≥ 1`" in 3.1 reads as if `d ≥ 1` were assumed

In 3.1 (README line 317) the Lean statement has only `1 ≤ n`, and the Check `d = 0` treats `d` as unrestricted. "For every `d` and `n ≥ 1`" removes the ambiguity.

## N02 — The Lean section comment of Layer 3 has another title than the README

`Suggested.lean` line 126 has `Layer 3: consumers`; the README has `Layer 3: three models`.

## N03 — The second Check of 3.2 could give its value exactly

"About `0.5925`" (README line 389) is `16/27 = 0.59259…`, attained at `p = (1/3, 2/3)`: for `k = n = 2` the expected error is `2p(1 − p)(1 + |1 − 2p|)`. It is the same number as the `k = n = 3` value of the same bullet; giving the formula and the maximiser makes the Check recomputable.

## N04 — The section holding the copied `chiSqDiv` declares a variable nothing uses

`Suggested.lean` line 36 declares `Y` with its measurable space; `chiSqDiv` mentions only `X`.

## Questions for the author

- 2.1 is attributed to Yang and Barron through Duchi's notes only. Could it carry a locator into Yang–Barron (1999) itself, the refereed source, beside the notes? Neither text was read: the notes are not readable from a legal copy, and the README gives no locator into the article.

## Previous findings

- The previous review (of `200aa58`) had no finding. Of its remarks: C01 (the quoted body of `minimaxRisk`) is not repaired, "`∂((κ ∘ₘ P) θ)`" still stands at README line 504, and is repeated above; N01, N02 and N05 stand and are repeated as N01–N03; N03 (the partially qualified `mutualInfoUniform_le`) is repaired, the README now writes `TauCeti.mutualInfoUniform_le` and the declaration is Tau Ceti's; N04 is repaired in part, the second copied section is gone and the remaining one keeps an unused `Y` (N04 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `minimaxRisk_ge_of_mixtures` | point model, `Y = Bool`, `a = b = 1`; `a = 0`; Bernstein set; route | bound `½(1 − 0) = 1/2`, fair coin risk `1/2`; `a = 0`: `tvDist 0 P̄₁ = 1`, bound `δ/2` vs risk `0`; non-measurable: `1/2` vs `0` | holds; hypotheses needed | none |
| 1.2 `minimaxRisk_ge_of_listFano` | `M = 4` Diracs `N = 1`; identical laws `N = 2, 1`; `δ < 0`; `N = 0`; `M = 3, N = 2` | `δ(1 − 1.5) = −δ/2`; `0` and `δ/2` vs error `3/4`; `ofReal(−δ/2) > 0` vs loss `0`; `log 0 = 0` gives `δ`; `log 1.5 < log 2`, bound `≤ 0` | holds under `1 ≤ N < M`, `δ ≥ 0` | none |
| 1.2 against Duchi–Wainwright Cor 1, Cor 2 | source at line 71 (p. 2) and line 203 (p. 6) | source: `1 − (I + log 2)/log(|V|/N_t^max)` under `|V| − N_t^min > N_t^max`; README same bound, condition quoted | agrees | none |
| 1.2 implies `TauCeti.minimaxRisk_ge_of_fano` | pin statement | pin: `s²(1 − (M⁻¹∑KL + log 2)/log M)`; 1.2 with `δ = s²`, `N = 1`, `I ≤ M⁻¹∑KL` | implication holds | none |
| 1.3 `minimaxRisk_ge_of_chiSqDiv` | `M` singular laws, `Q` their mixture; Diracs with `Q = δ₂`; `M = 0` | `χⱼ = M − 1`, bound `δ(1 − 1/M − √((M−1)/M)) ≤ 0`; `toReal ∞ = 0` gives `δ/2`; `1/0 = 0` gives `δ` vs `0` | holds; hypotheses needed | none |
| 1.3 against Guntuboyina (12) | source at lines 484–501 | source: `1 − 1/N − N^(−1/2)·√(∑χ²/N) = 1 − 1/N − √(∑χ²)/N`; README the same | agrees | none |
| 1.4 `cubeMixture`, `minimaxRisk_ge_of_assouad_mixture` | constant `P`, Hamming loss; `m = 0, 1, 2`; `δ < 0` | bound `m/2`, uniform law risk `m/2`; `m = 1` equals 1.1 with `a = b = 1`; `m = 2`: two vertices, weight `1/2`; `δ < 0`: `ofReal(≤ 0) = 0` | holds | none |
| 1.4 implies `TauCeti.assouad` | pin statement | pin: `(card ι/2)·⨅(1 − tvDist/2)`; 1.4 with `δ = 1/2`: `½∑ⱼ(1 − tv(P₊ⱼ, P₋ⱼ)/2) ≥ (m/2)·min` | implication holds | none |
| 2.1 `mutualInfoUniform_pi_le_of_klCovering` | all laws equal `K = 1`; two Diracs `K = 2`; `Ber(1/2), Ber(1/4)`; `M = 0`; `K = 0`; `n = 0` | `0 ≤ 0`; `log 2 ≤ log 2`; `klBin(1/4,1/2) = 0.130812`, `I = (0.032269 + 0.035375)/2 = 0.033822`; `0 ≤ ofReal(nε²)`; vacuous for `M ≥ 1`; `0 ≤ log K` | holds, attained | none |
| 3.1 `gaussianMean_minimaxRisk` | `d = n = v = 1`; `d = 0`; `v = 0`; `n = 0`; route constants | `1/16 ≤ 1`; `0 = 0`; Dirac, `0`; `∞` vs `0`; `c = 4h² = v/n`, KL `= n(2h)²/(2v) = 1/2`, `tvDist ≤ 1`, `(c/8)·d·½ = dv/(16n)` | holds | N01 |
| 3.2 `categorical_minimaxRisk_l1` | `k = n = 2, 3`; `k = 1`; `η = 1/10, 1/4, 1/2`; odd `k` | `m ≥ k/4`, `η ≤ 1/4`, `δ = η/(2m)`, KL `≤ 4nη²/m = 1/2`, bound `η/4 ≥ √(k/n)/22.63`; `16/27`; `0` vs `>0`; `0.020067, 0.127706, 0.549306` | holds | N03 |
| 3.2 against Canonne, first proof of Thm 1 | source lines 33–63 (pp. 1–2) | source: `E‖p − p̃‖₁ ≤ √(k/n)` via binomial variance and Cauchy–Schwarz; README the same bound | agrees | none |
| 3.3 `uniformLocation_minimaxRisk` | `n = 1..4`; `n = 0`; route | variance of `min + max` is `2/((n+1)(n+2))`, risk `1/12, 1/24, 1/40, 1/60`; lower `1/32, 1/128, 1/288, 1/512`; affinity `1/2, 9/16, 125/216` | holds | none |
| Conventions, separation for squared metric loss | `2s`-separated points; cube vertices `±h` | balls disjoint, `δ = s²`; `d(y,a)² + d(y,b)² ≥ 2s²`; wrong sign costs `≥ h²`, `2δ = h²`; pairwise only: `s²/m` | holds | none |
| Layer 1 Example against `TauCeti.minimaxRisk_ge_of_tvDist` | pin statement | pin: `s²(1 − tvDist/2)/2`; 1.1: `s²(1 − tvDist/2)` | "twice the constant" holds | none |
| Contract `minimaxRisk` | body at the pin | README `(κ ∘ₘ P) θ`; pin `(κ ∘ₖ P) θ` | quotation inexact | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | MathematicalStatisticsNonparametric §1.2 | yes, on main | yes: `chiSqDiv P Q = ∫⁻ (dP/dQ)² dQ − 1` if `P ≪ Q`, else `∞`; body identical to the copy | copied under this roadmap's namespace |
| 3.1 | MathematicalStatisticsAsymptotic 7.5 | yes, on main | yes: `lintegral_multivariateGaussian_le_iSup_risk`; with `I = v⁻¹ • 1`, `A = 1`, `ℓ = ‖·‖²` it gives `dv ≤ sup risk` | a remark; not on the route |
| Scope | MathematicalStatisticsNonparametric, Layer 2 examples | yes, on main | yes: the normal-mean value `1/(16n)` | agrees with 3.1 at `d = 1` |

Downstream use: 3.2 (two-sided `ℓ¹` bound for a law on `k` points), 6 clauses: simplex → Tau Ceti `StdSimplex` with `Convexity.StdSimplex.instMeasurableSpace`; law → `TauCeti.Probability.categoricalMeasure`; sample → Mathlib `Measure.pi` with the Conventions' hypothesis; risk → Mathlib `minimaxRisk`; lower bound → 1.4; upper bound → route of 3.2 (Canonne).

Downstream use: minimax form of the global Fano method (second Example of Layer 2), 5 clauses: sample model → Conventions; covering by `K` laws → 2.1; disjoint success sets and `δ ≥ 0` → 1.2 with `N = 1`; `M ≥ 2` → monotonicity in the Example; risk → Mathlib `minimaxRisk`. Written against the pins as a 15-line statement outside the folder: it elaborates and needs no hypothesis the Example omits.

- Source locators checked against the text: 4 (Duchi–Wainwright Cor 1 p. 2 and Cor 2 p. 6; Guntuboyina Example II.5 inequality (12); Canonne first proof of Thm 1, pp. 1–2), all at the stated place; 5 locators into Duchi's notes not readable.
- Library declarations opened at the pin: 6 of Mathlib (`minimaxRisk`, `etvDist`/`tvDist`, `klDiv_comp_right_le`, `klDiv_map_le`, `multivariateGaussian`, `tvDist_comm`) and 27 of Tau Ceti (every name of the Tau Ceti contract, with `TauCeti.assouad`, `TauCeti.minimaxRisk_ge_of_fano`, `TauCeti.minimaxRisk_ge_of_tvDist`); each exists in the file the contract names with the stated hypotheses.
- Library duplication: neither Mathlib nor Tau Ceti at the pins has a chi-squared divergence between measures, a half-cube mixture, or any of the eight theorems; Tau Ceti's minimax files hold only the squared-metric-loss forms.
- Cross-roadmap citations resolved on main: 3 (table above); the six roadmaps named in the scope section are on main.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (8 theorems, 2 definitions with real bodies, no `set_option`); the elaborated types were compared with the README statements (casts of `k`, `n`, `d`, `M`, `N` are to `ℝ` before division; no section binder lost).
- One-tactic probe: each of the 8 theorems tried with `simp`, `rfl`, `infer_instance`, `exact zero_le _`, `exact le_rfl`, `positivity` on a copy of the file; none closes.
- Pull request text: title and description agree with the head (8 theorems, 2 definitions, `import Mathlib` and the two Tau Ceti modules, the Tau Ceti pin `f98bd9c3c`, the one copied definition); it adds a roadmap and says so.

Overlap check: read MathematicalStatisticsNonparametric, RenyiDivergenceAndPrivacy, MathematicalStatisticsHighDimensional (and the open HypothesisTestingExponents); shared object `chiSqDiv`: owner MathematicalStatisticsNonparametric 1.2, copied here under this roadmap's namespace and declared as a copy; the two-point, Fano and Assouad bounds for squared metric loss: owner MathematicalStatisticsNonparametric Layer 2 (proved in Tau Ceti), cited and not restated; nothing else shared.

Source independence: 9 passages compared with 3 sources (the four locators above, the remark on `ρ` and `N_t^max` in 1.2, the routes of 1.3 and 3.2, the docstrings of 1.2 and 1.3), none shared beyond formulas; the route of 1.3 (Cauchy–Schwarz) is not the source's (Jensen through its Theorem II.1); largest share Duchi's lecture notes, 5 of 10 locators; its text and table of contents could not be read, and its cited items (10.1.1, 8.5.2, 8.7.1, 8.7.2) are not in the order of the README's sections.

Research link: Layer 1 generalises the distance-based Fano inequality of Duchi–Wainwright (2013) and the chi-squared bound of Guntuboyina (2011); Layer 2 is the covering bound of Yang–Barron (1999); 3.2 is the rate in Canonne (2020). Rests on the README's references and the three texts read.

## Not verifiable

- Duchi, Thm 10.1.1, p. 258 (1.1): no legal copy readable; the course URL is not accepted as an author's page. The statement was verified by its route and by computation.
- Duchi, Lemma 8.5.2 and (8.5.2), pp. 195–196 (1.4): same text; verified by route and computation.
- Duchi, Prop 8.7.1, p. 206, and Cor 8.7.2, p. 207 (2.1): same text; verified by route and computation.
- Yang–Barron (1999): cited without a locator; not opened.
- The three outside Lean developments described in the scope section (Causalean, atlas-lean, lean-CKSD): not opened, so what the README says each proves was not checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Duchi's lecture notes carry 5 of the README's 10 source locators (1.1, 1.4, 2.1); no legal copy was readable, so wording and arrangement were not compared with them.
- **Licence.** The same notes are unpublished course notes cited by a dated version (December 6, 2023) and printed page (README References); whether such a source is acceptable for three targets is yours to decide.
- **Scope.** The roadmap extends Layers 1 and 2 of MathematicalStatisticsNonparametric (on main) under its own title rather than as a "Part II" of it; its summary and scope section say where that roadmap stops.
- **Licence.** The scope section describes three public Lean developments and says none is used; they were not opened, so `Suggested.lean` was not compared with them.
