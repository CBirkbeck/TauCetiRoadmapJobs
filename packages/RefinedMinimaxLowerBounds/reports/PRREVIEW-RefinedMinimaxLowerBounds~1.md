# Review of RefinedMinimaxLowerBounds (pull request #3301 at 80c321e)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1–3 was recomputed (constants, proof routes, all Checks and Examples) and none failed; the Lean file elaborates with `sorry` as its only warning and agrees with the README. There is one small correction and five format notes, none blocking. Left for humans: the five locators into Duchi's lecture notes could not be read from a legal copy, so they are unverified and the wording and arrangement were not compared with that text.

## C01 — The supplier contract quotes Mathlib's `minimaxRisk` with a composition that is not the one in the library

A reader who copies the quoted body gets an ill-typed term, and cannot tell which composition the routes should unfold. In the Mathlib contract (README lines 489–491) the body is given as `⨆ θ, ∫⁻ y, ℓ θ y ∂((κ ∘ₘ P) θ)`. At the pin, `Mathlib/Probability/Decision/Risk/Defs.lean` line 60–61 has `∂((κ ∘ₖ P) θ)`, the composition of kernels; `κ ∘ₘ P` takes a measure on the right and does not apply to the kernel `P`. The Conventions write the same risk correctly as `κ ∘ₘ P θ`. Replace `(κ ∘ₘ P) θ` by `(κ ∘ₖ P) θ` in the contract, and say once that it equals `κ ∘ₘ P θ`, which the routes use.

## N01 — "For `d`, `n ≥ 1`" in 3.1 reads as if `d ≥ 1` were assumed

In 3.1 (README line 309) the Lean statement has only `1 ≤ n`, and the Check `d = 0` treats `d` as unrestricted. Writing "for every `d`, for `n ≥ 1`" removes the ambiguity.

## N02 — The Lean section comment of Layer 3 has another title than the README

`Suggested.lean` line 141 has `Layer 3: consumers`; the README has `Layer 3: three models`.

## N03 — One Nonparametric name is written with a partial namespace

`MathematicalStatisticsNonparametric.mutualInfoUniform_le` (README lines 138, 266, 279, 535) is neither the bare name used for every other declaration of that roadmap nor its full name `TauCetiRoadmap.MathematicalStatisticsNonparametric.mutualInfoUniform_le`. One style throughout would help a reader searching for it.

## N04 — The section holding the two copied definitions of 2.4 declares variables nothing uses

`Suggested.lean` lines 45–46 keep `Y` with `[PseudoMetricSpace Y] [MeasurableSpace Y] [BorelSpace Y]`; neither `uniformMixture` nor `mutualInfoUniform` mentions `Y`, and the elaborated types do not carry them. The first copied section has an unused `Y` as well.

## N05 — The second Check of 3.2 could give its value exactly

"About `0.5925`" (README line 380) is `16/27 = 0.59259…`, attained at `p = (1/3, 2/3)`: for `k = n = 2` the expected error is `2p(1 − p)(1 + |1 − 2p|)`, which is `4p(1 − p)²` for `p ≤ 1/2`. It is the same number as the `k = n = 3` value in the same bullet; saying so, with the maximiser, makes the Check recomputable.

## Questions for the author

- 2.1 is attributed to Yang and Barron through Duchi's notes only. Could it carry a locator into Yang–Barron (1999) itself, the refereed source, beside the notes? I could not check either text: the notes were not readable from a legal copy, and the article was not fetched because the README gives no locator into it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Le Cam, two mixtures | route; `a=b=1` coin; `a=0`; Bernstein set; `δ≤0` | route: `½·2δ·ρ(X)=δ(1−tv/2)`; coin: `1/2` vs minimax `1/2`; `a=0`: `etvDist 0 ν = 1`, `δ/2` vs `0`; Bernstein: `1/2` vs `0` | holds; hypotheses needed | none |
| 1.2 distance-based Fano | route; `M=4` Dirac `N=1`; `M=4` equal `N=2`, `N=1`; `δ<0`; `N=0` | `klBin(ā,b̄) ≥ ā log(M/N) − log 2`, `b̄ ≤ N/M`; `1−(log4+log2)/log4=−1/2`; `0`; `1/2 ≤ 3/4`; `ofReal(−δ/2)>0` vs `0`; `log 0 = 0` gives `δ` | holds; `δ≥0`, `1≤N` justified | none |
| 1.2 against its source | Duchi–Wainwright Cor 1, Cor 2 | source: `1 − (I+log 2)/log(|V|/N_max)` under `|V| − N_min > N_max`; README: same bound under `1 ≤ N < M` | consistent, README weaker hypothesis proved by its route | none |
| 1.2 implies Nonparametric 2.6 Fano | `N=1`, open balls radius `s`, `δ=s²` | `I ≤ M⁻¹∑ klDiv(P_j‖Q)`, `log M>0`: `s²(1−(I+log2)/log M) ≥` the 2.6 bound | holds | none |
| 1.3 chi-squared Fano | route; singular laws; `Q=δ₂`; `M=0`; `M=1` | `∑a ≤ 1+√(∑χ)`; `χ_j=M−1`, bound `δ(1−1/M−√((M−1)/M)) ≤ 0`; junk `toReal ∞ = 0` gives `δ/2`; `M=0` gives `δ`; `M=1`: `−δ√χ ≤ 0` | holds; hypotheses needed | none |
| 1.3 against its source | Guntuboyina (12) | source: `1 − 1/N − (1/√N)√(∑χ²/N)` = `1 − 1/N − √(∑χ²)/N`; sharp form has factor `(N−1)/N³ ≤ 1/N²` | agrees | none |
| 1.4 Assouad, half-cube mixtures | route; constant laws; `m=0`; `δ<0`; `m=2` mixture | `j`-th term `½((κ∘P₊)(A)+(κ∘P₋)(Aᶜ)) ≥ ½(1−tv/2)`, total `δ∑(1−tv/2)`; sharp: `m/2 = m/2`; empty sum `0`; `ofReal(neg)=0`; weights `½+½=1` (not `¼+¼`) | holds | none |
| 1.4 implies Nonparametric 2.5 | `Y` the cube, `v=id`, `ℓ=hammingDist`, `δ=1/2` | `½∑_j(1−tv(P₊ⱼ,P₋ⱼ)/2) ≥ (m/2)·min` over neighbours by convexity | holds | none |
| Conventions: separations of a squared metric loss | `d ≥ 2s`; cube vertices `±h` | sum `≥ (2s)²/2 = 2s²`, so `δ=s²`; sign decoding: `(y_c ∓ h)² ≥ h²`, `2δ=h²`; nearest vertex: `2δ=s²/m` | true | none |
| Layer 1 Example | two points | `s²(1−tv/2)` vs Nonparametric 2.2 `s²(1−tv/2)/2` | twice, as claimed | none |
| 2.1 covering bound | route; `M=0`; `K=0`; `n=0`; `K=1` equal laws; two Diracs; Ber(1/2), Ber(1/4) | `klDiv(μ‖Q̄) ≤ klDiv(μ‖Qⁿ_k)+log K`; `0⁻¹·0=0`; hypothesis false for `M≥1`; `0≤log K`; `0≤0`; `log 2 = log 2`; `klBin(¼,½)=0.13081`, `I=0.03382` | holds | none |
| Layer 2 Example (minimax form) | `N=1`, `M≥2` | `x ↦ 1−(x+log 2)/log M` decreasing, substitution valid | holds | none |
| 3.1 Gaussian mean | `h²=v/(4n)`; `v=0`; `d=0`; `n=0`; `d=n=v=1` | neighbours: `klDiv = n·(v/n)/(2v) = 1/2`, `tv ≤ 1`; `(4h²/8)·d·½ = dv/(16n)`; upper `dv/n`; `0`; `0=0`; `∞` vs `0`; `1/16 ≤ 1` | holds | N01 |
| 3.1 remark on exactness | Asymptotic 7.5, `I=v⁻¹•1`, `A=1`, `ℓ=‖·‖²` | `∫‖x‖² dN(0, v•1) = dv ≤ sup_h` risk; loss symmetric with convex sublevels | holds for `n=1`, `v>0` | none |
| 3.2 discrete law in `ℓ¹` | `m=⌊k/2⌋`; odd `k`; `k=1`; `k>n`; Checks | `η²=m/(8n)`, `η ≤ 1/4`; loss gap `η/m`; `klDiv=(η/m)log((1+η)/(1−η)) ≤ 4η²/m`, samples `1/2`; bound `η/4 ≥ √(k/n)/(16√2)`; `0.02007, 0.12771, 0.54931`; `16/27` | holds; `k≥2`, `k≤n` needed (risk `≤ 2`) | N05 |
| 3.2 upper bound against its source | Canonne, first proof of Thm 1 | source: `E d_TV ≤ ½√(k/n)`; README: `ℓ¹ ≤ √(k/n)` | agrees | none |
| 3.3 uniform location | `n=1..4`; `n=0` | `Var(min+max)=2/((n+1)(n+2))`, risk `1/12,1/24,1/40,1/60`; `δ=h²/4`, affinity `(1−1/(2n))ⁿ = 1/2, 9/16, 125/216`; lower `1/32,1/128,1/288,1/512`; `(n+1)(n+2) ≤ 16n²`; `n=0`: `∞` vs `1/4` | holds | none |
| Supplier contract for `minimaxRisk` | body at the pin | README: `(κ ∘ₘ P) θ`; pin: `(κ ∘ₖ P) θ` | quotation inexact | C01 |
| `cubeMixture`, copied definitions | `m=2`; bodies against Nonparametric | mass `1`; `chiSqDiv`, `uniformMixture`, `mutualInfoUniform` bodies identical to Nonparametric's | determined | none |

- Source locators checked against the text: 5 (DuchiWainwright2013 lines 71–74 and 203–211; Guntuboyina2011 lines 484–501; Canonne2020 lines 24–32 and 42–63); 5 not readable (Duchi's notes).
- Library declarations opened at the pins: 16 (among them `minimaxRisk` Risk/Defs.lean:60, `etvDist`/`tvDist` TotalVariation/Defs.lean:53, 62, `etvDist_zero_left` :94, `tvDist_comm` :217, `klDiv_comp_right_le` DataProcessing.lean:185, `klDiv_map_le` :159, `multivariateGaussian` Multivariate.lean:166, `lintegral_add_left` Add.lean:320, `integral_mul_le_Lp_mul_Lq_of_nonneg` Bochner/Basic.lean:1232; Tau Ceti `etvDist_sq_le_two_mul_klDiv` Pinsker.lean:149, `klDiv_compProd_right` ChainRule.lean:125, `klDiv_eq_sum_klFun_singleton` Finite.lean:41, `etvDist_eq_two_mul_iSup_sub` TotalVariation.lean:74, `categoricalMeasure` Categorical.lean:75, `klDiv_smul_add_smul_le` Convex.lean:102).
- Cross-roadmap citations resolved on main: 13 (Nonparametric 1.2, 1.3, 1.4, 2.2, 2.4, 2.5, 2.6 with `klBin`, `ofReal_klBin_le_klDiv`, `klDiv_pi`, `klDiv_multivariateGaussian`, `iInf_test_eq_one_sub_tvDist`, `one_sub_tvDist_eq_integral_min`, `mutualInfoUniform_le`, `minimaxRisk_ge_of_tvDist`, `minimaxRisk_ge_of_assouad`; Asymptotic 7.5 `lintegral_multivariateGaussian_le_iSup_risk`; the scope's HighDimensional, StatisticalLearningTheory 7.5, bandit and Foundations attributions).
- Duplication by object: the pinned Mathlib and Tau Ceti have no chi-squared divergence, uniform mixture, mutual information, Le Cam, Fano or Assouad statement; no roadmap on main or open states the mixture, list, chi-squared or covering forms, or the three models.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 362 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (8 theorems); elaborated types compared with the README statement by statement, no binder lost, all casts land in `ℝ`. One-tactic probe (`simp`, `rfl`, `positivity`) closes none of the 8.
- Headlines: all eight README targets (1.1–1.4, 2.1, 3.1–3.3) are stated; the docstring's claim that none is unstatable is right. No padding.
- Pull request text: title and description agree with the head (new roadmap, 8 theorems, 4 definitions, suppliers as listed); the change is confined to the roadmap folder.

Overlap check: read MathematicalStatisticsNonparametric (Layers 1–2 and its consumer contract), MathematicalStatisticsHighDimensional (minimax sections), RenyiDivergenceAndPrivacy (searched, no minimax bound), HypothesisTestingExponents, GenerativeAdversarialObjectives, GaussianChannelsAndWaterFilling, SequentialAnalysis (scope sections); shared objects `chiSqDiv`, `uniformMixture`, `mutualInfoUniform`: owner MathematicalStatisticsNonparametric (1.2, 2.4), copied here under this roadmap's namespace only to make the headlines statable and declared as copies; nothing else shared.

Source independence: 8 passages compared with 3 sources (DuchiWainwright2013, Guntuboyina2011, Canonne2020), none shared; largest share Duchi's lecture notes, 5 of 10 locators; its text and table of contents could not be read, so wording and contents were not compared with it. By locator numbers alone the README's order (10.1, then 8.5, then 8.7, with two articles between) is not a run of its sections.

Research link: Layer 1 generalises the distance-based Fano inequality of Duchi–Wainwright (2013) and the f-divergence bounds of Guntuboyina (2011); Layer 2 is the covering bound of Yang–Barron (1999); 3.2 is the rate in Canonne (2020). Rests on the README's references and the three texts read.

## Not verifiable

- Duchi, Thm 10.1.1, p. 258 (1.1): no legal copy readable; the course URL is not accepted as an author's page.
- Duchi, Lemma 8.5.2 and (8.5.2), pp. 195–196 (1.4): same text.
- Duchi, Prop 8.7.1, p. 206, and Cor 8.7.2, p. 207 (2.1): same text. The three statements were verified by computation, not against the notes.
- Yang–Barron (1999): cited without a locator; not opened.
- The three outside Lean developments described in the scope section (Causalean, atlas-lean, lean-CKSD): not opened, so the account of what they prove and the absence of reuse were not checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Duchi's lecture notes carry 5 of the README's 10 source locators (1.1, 1.4, 2.1); no legal copy was readable, so wording and arrangement were not compared with them. A request for the text is recorded.
- **Licence.** The same notes are unpublished course notes cited by a dated version (December 6, 2023) and printed page (README References); whether such a source is acceptable for three targets is yours to decide.
- **Scope.** The roadmap extends Layers 1 and 2 of MathematicalStatisticsNonparametric (on main) under its own title rather than as a "Part II" of it; its summary and scope section say where that roadmap stops.
- **Licence.** The scope section describes three public Lean developments and says none is used; they were not opened, so `Suggested.lean` was not compared with them.
