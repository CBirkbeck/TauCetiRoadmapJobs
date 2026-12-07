# Review of AnalysisOfCovariance (pull request #4354 at 0c38d17)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity and dimension of Layer 1 was recomputed in exact arithmetic (the Checks, Oehlert's keyboarding data, Gregory's VO2 and soybean data, and 3000 random layouts with empty, singleton and constant-covariate groups), every law of Layer 3 was reduced by hand to GaussianLinearModels 3.5 or 3.6 on the stated subspaces, and the variance factor of 3.4 was rederived. There are two small corrections and three format notes, none blocking. For the humans: one of the two sources is a set of unpublished course slides, and 1.1, 1.2 and 3.4 rest on no cited source.

## C01 — Two facts that GaussianLinearModels states are restated in 1.2, 1.4 and 3.1 without a citation of it

An implementer reading 1.2 would prove again what the supplier already plans, and the scope section says the one-way layout is "not restated". The first bullet of 1.2 (line 134) gives `P_V y = (ȳ_{g(i)})ᵢ` and `‖y − P_V y‖² = withinSS g y`, and its route proves `dim V = k`; these are the first target of GaussianLinearModels 4.1 ("The vectors constant on groups form a subspace `L` of dimension `k`, with `(P_L y)ᵢ = groupMean g y (g i)`; so `withinSS g y = RSS(y)`"). The route of 1.4 (lines 234–238), reused in 3.1 and 3.3, derives `‖y − P_{L₁} y‖² = ‖y − P_L y‖² + ‖P_L y − P_{L₁} y‖²` and `P_L − P_{L₁} = P_K`, `K = L ⊓ L₁ᗮ`, which is the "Nested models" bullet of GaussianLinearModels 1.4.

The smallest change: cite GaussianLinearModels 4.1 at the bullet of 1.2 and GaussianLinearModels 1.4 in the routes of 1.4, 3.1 and 3.3, add both to the `*Needs:*` lines and to the supplier contracts, and, if the routes keep the derivations because the supplier states these in prose only, say so in one clause.

## C02 — The first theorem of 3.4 is stated in Lean for every `σ`, while Layer 3 opens with `σ ≠ 0`

A reader cannot tell from the README whether `σ = 0` is meant in `variance_adjustedContrast_randomCovariate`: the layer's standing line (line 370) says `σ ≠ 0`, the theorem (line 494) lists only `n > k + 2`, the second theorem adds `σ ≠ 0` explicitly, and the Lean signature has no such hypothesis. The statement is true at `σ = 0` (on `E_xx > 0` the adjusted contrast of `m(g(i)) + β xᵢ` is the constant `∑ⱼ cⱼ m(j)`, so both sides are `0`, and the raw contrast has variance `β² τ² ∑ⱼ cⱼ²/nⱼ`). Say in the theorem that `σ` is any real number.

## N01 — `*Needs:*` lines that omit what the route uses

The route of 3.2 takes `dim Lᗮ = n − k − 1` from 1.2 and Mathlib's `Submodule.finrank_add_finrank_orthogonal` and `finrank_euclideanSpace`, and the route of 3.3 argues "As in 1.4"; neither `*Needs:*` line lists these.

## N02 — 1.1, 1.2 and both theorems of 3.4 carry no source locator

Each is marked "Proved here" with a complete route, which supports it; a locator into the literature (for 1.1 the papers the name Frisch–Waugh–Lovell refers to, for the factor `(n − k − 1)/(n − k − 2)` of 3.4 a published statement) would let a reader place them. Offered, not required.

## N03 — `q` has two meanings

In the Intervals bullet of 3.2 (line 434) `q` is a quantile; from 1.5 on it is the number of groups in which the covariate varies. Another letter in 3.2 would avoid the clash.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `starProjection_sup_eq_add` | `A = span(1,1,1)`, `B = span(0,1,2)`, `y = (1,1,4)`; `B ≤ A`; `A = B` | `r = (−1,0,1)`, `b = 3/2`, `P_A y + b r = (1/2, 2, 7/2)` = GLM 1.4 Check; `C = 0` gives `P_A`; `P_A + P_B = 2P_A ≠ P_A` | true | none |
| 1.2 dimension and slope | `x = (0,2,1,3)`; `(1,1,3,3)`; `(2,2,2,2)`; singletons; `ι` empty; 3000 random layouts | `E_xx = 4`, dim 3; `E_xx = 0`, dim 2 = k; empty: both sides of the iff false; rank of spanning set = `k + [E_xx > 0]` in all 3000 | true | none |
| 1.2 contrasts bullet | `x = (1,1,3,3)` and `(2,2,2,2)` | reparametrisations `(a + t x̄, b − t)` move `a(1) − a(2)` by `t(1 − 3) ≠ 0` and by `0` | true | none |
| 1.3 fit and RSS | toy `y = (1,3,5,4)`; keyboarding; 3000 layouts incl. `E_xx = 0` | `E_xy = 1`, `E_yy = 5/2`, `β̂ = 1/4`, RSS `9/4`, adjusted means `17/8`, `35/8`; keyboarding RSS `2528643/6152`; projection = formula in all | true | none |
| 1.3 `sum_sq_eq_ancovaRSS_iff` | `E_xx > 0`; `E_xx = 0` | Pythagoras in `L` plus slope uniqueness; at `E_xx = 0` the minimisers form a line, so the hypothesis is needed | true | none |
| 1.4 `adjustedTreatmentSS_eq` | toy; `x = (2,2,2,2)`, `(1,1,3,3)` with `y = (1,2,4,7)`; one group; 3000 layouts | `63/10 − 9/4 = 81/20 = 81/16 − 81/80`; `16`; `0`; `0`; both identities exact in all, incl. `T_xx = 0` and `E_xx = 0 < T_xx` | true | none |
| 1.5 `separateLines_finrank_and_rss` | keyboarding; toy; 3000 layouts with constant and singleton groups | `q = 3`, RSS′ `290.756`, difference `120.271`; toy RSS′ `0`, `n − k − q = 0`; rank `k + q` and RSS′ exact in all | true | none |
| 2.1 mean and variance | toy `c = (1,−1)`; keyboarding standard deviations | factor `1/2 + 1/2 + 1/4 = 5/4`; `√(51.378·V)` = `3.6406, 3.7223, 3.9434` (Oehlert `3.641, 3.722, 3.943`); `⟪a, μ⟫ = ∑ cⱼ(m(j) + β x̄)` | true | none |
| 3.1 treatment and covariate `F` | keyboarding; VO2; toy; `k = 1`; `n = k + 1`; `E_xx = 0` | `11.6373`, `24.7861`; `9.17877`, `40.7759`; `9/5`, `1/9`; `dim K = (k+1) − 2`, `dim M = n − k − 1`; degree `0` gives the zero measure at the pin | true | none |
| 3.1 bullet `λ = 0 ⇔ m` constant | `μ = m(g) + βx ∈ span{1, x}` with `x ∉ V` | `m(g) − c = (b − β)x` forces `b = β`, `m ≡ c` | true | none |
| 3.2 Student law | VO2 `c = (1,−1)`; `c = 0` | difference `5.44262`, `√(s² V_c) = 1.79645` (Gregory `−5.4426`, `1.7965`); `‖a‖² = V_c ≥ ∑cⱼ²/nⱼ > 0`; `c = 0` gives `0/0` | true | none |
| 3.3 equal slopes | keyboarding; soybean; `q < k`; `q = 1` | `1.240951` on `(2, 6)`; `2.49378` on `(2, 39)`; `dim K = (k+q) − (k+1)`; `E_xx = ∑ E_xx^(j) > 0` from `q ≥ 1` | true | none |
| 3.4 variance | `n = 12`, sizes `3,4,5`, `c = (1,−1,0)`, `σ = 1.3`, `β = 0.7`, `τ = 1.5`; `σ = 0`; `τ = 0`; `ν = 3, 4, 9` | `1.69·(7/12)·(8/7) = 1.1267`; raw `2.7925·7/12 = 1.6290`; ratio `0.69165`; `σ = 0`: `0 = 0`; `τ = 0`: `σ²‖w‖²` ≠ formula; `E[1/χ²] = 1, 1/2, 1/7` | true | C02 |
| 3.4 unconditional Student law | `E_xx = τ²‖P_{Vᗮ}X‖²`, `n − k ≥ 2` | chi-squared of positive degree has no atom, so `E_xx > 0` a.s.; centre `∑cⱼ(m(j) + βx̄) = ∑cⱼ m(j)` by `∑cⱼ = 0` | true | none |
| Factor threshold in 3.4 | `N = n − k` | `(1 − ρ²)(N − 1)/(N − 2) < 1 ⇔ ρ² > 1/(N − 1)` | true | none |

- Source locators checked against the text: 14 in Oehlert (§17.1 pp. 455–456 and 459–460, Table 17.1 p. 456, Listing 17.1 pp. 458–459, §17.2, §17.3 pp. 463–464, Listing 17.3 p. 464) and 13 in Gregory (slides 3, 8, 11, 14–17, 19–21, 24, 26, 30, 35, 37); every printed number the README quotes was recomputed from the data.
- Library declarations opened at the pin: 20 Mathlib (all those of the supplier contracts; `Submodule.starProjection_singleton`, `starProjection_minimal`, `Measure.prod_apply`, the three `stdGaussian` lemmas by `#check`) and 9 Tau Ceti (`noncentralFMeasure` and its zero-degree branch, `noncentralFMeasure_zero_noncentrality`, `studentTMeasure`, `noncentralTMeasure_zero_noncentrality`, the three chi-squared lemmas, the two projection laws). No projection-of-a-sum identity, group mean or covariance-analysis statement exists in either.
- Cross-roadmap citations resolved on main: GaussianLinearModels 1.4 (first Check), 2.1, 2.2, 3.5, 3.6, 4.1, 4.3 and the two Lean signatures; ImportanceSamplingAndVarianceReduction 3.1, 3.2. The four copied definitions agree with the supplier's character for character.
- Outside formalisations credited: 10 declaration names in 7 files of 5 repositories found at the named commits.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (13). `#check` of all 29 declarations compared with the README: `parallelLinesSpace` and `separateLinesSpace` do not carry `[Fintype ι]` and `IsCenteredWithCovariance` does not carry `[FiniteDimensional ℝ F]`; none of their types needs it, nothing changed. One-tactic probe (`simp`) closes none of the 13 theorems.
- Downstream use: adjusted-treatment `F` test (3.1), 6 clauses: layout and `k` → Conventions, GaussianLinearModels 4.1 definitions; `E_xx > 0` → 1.2; statistic → 1.3, 1.4; subspaces and dimensions → 1.1, 1.2; law → GaussianLinearModels 3.6; `noncentralFMeasure` → Tau Ceti.
- Downstream use: Student law of an adjusted contrast (3.2), 5 clauses: contrast and factor → 2.1; `s²` → 1.3; `a ≠ 0`, `a ⟂ Lᗮ` → 2.1; law → GaussianLinearModels 3.5; `studentTMeasure` → Tau Ceti. Variance factor (3.4), 4 clauses: product law → Mathlib `stdGaussian`, `Measure.prod`; conditional moments → 2.1; `E[1/χ²]` → Tau Ceti `integral_rpow_chiSquaredMeasure`; independence → Tau Ceti projection laws.

Overlap check: read TwoWayAnovaAndBalancedDesigns, NestedAndSplitPlotDesigns, RandomEffectsAndVarianceComponents (open), GaussianLinearModels (main), and searched MathematicalStatisticsFoundations and RandomProjectionsAndSketching (main) for covariates and covariance analysis, with no occurrence; the projection onto group-constant vectors and the nested-model identity are owned by GaussianLinearModels (4.1, 1.4) and used here (C01); TwoWayAnovaAndBalancedDesigns 4.1 applies the one-regressor case of 1.1 to its own vector and owns nothing of 1.1; nothing else shared.

Source independence: 27 locators and 7 further passages compared with 2 sources, none shared beyond one marked five-word quotation; largest share Oehlert, 18 of 33 mentions; contents compared with Oehlert Chapter 17 (§§17.1–17.4): independent (Layer 1 draws on §17.1 and §17.3 together, Layers 2 and 3 have no counterpart sections).

Research link: none found. The targets are the classical analysis-of-covariance tests of textbook statistics (Oehlert 2000, Chapter 17; Gregory's 2026 course slides); the README names no downstream consumer and no research paper. Rests on the README.

## Not verifiable

- Gregory, slides 19–21: the displayed formulas are partly lost in the character recognition of the slides; the titles, the `t` degrees `N − a − 1` and the definition of `E_xx` are legible and agree with 2.1 and 3.2, the variance formula itself was checked only through the printed standard error `1.7965`.
- The description's statement that nothing further exists in outside Lean repositories: only the named files were opened.
- Ownership against open pull requests was checked by searching all open heads for the objects (partitioned projection, covariance analysis, adjusted means), not by reading every roadmap.

## Source issues

- **Misprint** in oehlert2000 at Listing 17.3, p. 464: the source says the second analysis-of-variance table has `F = 57.62884` for the covariate line; it should be `53.62884`, as in the first table with the same mean squares (`2598.8/48.459`); affects nothing.

## For the human reviewers

- Scope: the sources are one textbook (Oehlert 2000, Chapter 17) and one set of unpublished course slides (Gregory, 2026); both state the results without proofs, and 1.1, 1.2, the case `q < k` of 3.3, and 3.4 cite no source (README routes only).
- Scope: `README.md`, Scope and ownership, lists several covariates as "Not treated" with no owner; the roadmap is the one-covariate case.
- Licence: Gregory's slides were read from the author's course page at people.stat.sc.edu; they carry no stated licence. The README reproduces no table from either source, only a dozen printed values beside its own computations.
