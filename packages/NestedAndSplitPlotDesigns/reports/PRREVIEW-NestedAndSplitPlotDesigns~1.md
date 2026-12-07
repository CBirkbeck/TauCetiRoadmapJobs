# Review of NestedAndSplitPlotDesigns (pull request #4389 at c84d8cd)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1–4 was recomputed (exact rational arithmetic on the literal definitions, nine split-plot layouts, six nested layouts, 25 unbalanced nestings, a Huynh–Feldt covariance and an AR(1) negative control) and each agrees with the README and with `Suggested.lean`, which elaborates with `sorry` as its only warning. There are two small corrections and three format notes, none blocking. Left for a human: Oehlert's book, which carries all but one of the source locators, could not be read from a place the project accepts, so its pages, its wording and its table of contents were not compared; and the scope (textbook analysis of variance, no named downstream consumer).

## C01 — Two sentences of the description say more than the head does

A reader of the description expects the between-subject law of 4.1 with no condition on `S`, and expects the Student laws of 3.5 to go through the strata lemma; the head does neither.

The description says of 4.1 "with an arbitrary within-subject covariance `S` the between-subject `F` test is exact", and under the more-general statements "the between-subject law of 4.1 for every within-subject covariance". The head assumes `s = ∑ S_{j j'} > 0` (README 4.1, line 511; `0 < ∑ j, ∑ j', S j j'` in `hasLaw_repeatedMeasures`), and it is needed: with `s = 0` the subject means are almost surely constant and the ratio is `0/0`. The description also says "every exact law of Layers 2–4 cites the strata lemma (1.1) of the second"; 3.5 does not (its *Needs* line, 472–474, lists 3.1, 3.2 and GaussianLinearModels 3.5, and its route rebuilds the Gaussian representation itself).

Would read correctly as: "for every within-subject covariance `S` whose entries have a positive sum", and "the exact chi-squared and `F` laws of Layers 2–4 cite the strata lemma; the Student laws of 3.5 use GaussianLinearModels 3.5".

## C02 — In 2.1 the unbiasedness of `MS_E` for `σ²` does not need `c ≥ 2`

The statement "For `c, n ≥ 2`, `E[(MS_{B(A)} − MS_E)/n] = σB²` and `E MS_E = σ²`" (README line 174–175; the implication `2 ≤ c → 2 ≤ n → … ∧ …` in `isCenteredWithCovariance_nestedModel`) puts both conclusions under both hypotheses. The second holds for `n ≥ 2` alone: `E withinSS g Y = (N − |B|)σ²` and `N − |B| = ac(n − 1) > 0` as soon as `n ≥ 2`; for instance `a = 1`, `c = 1`, `n = 2` gives `N − |B| = 1` and `E MS_E = σ²`. An implementer who wants the error estimate in a design with one jar per brand cannot get it from the target as written. Would state `E MS_E = σ²` under `n ≥ 2` only, in the README and as its own implication in the Lean statement.

## N01 — Two supplier targets are written with a prefix that is not a namespace

In the supplier contracts (lines 691 and 698) the criterion of 1.1 and the interaction decomposition of 3.1 are written `TwoWayAnovaAndBalancedDesigns.effectSpace_isOrtho_iff` and `TwoWayAnovaAndBalancedDesigns.interactionSpace_finrank_and_norm_sq`, while the two neighbouring targets are bare names. The declarations are `effectSpace_isOrtho_iff` and `interactionSpace_finrank_and_norm_sq` in the namespace `TauCetiRoadmap.TwoWayAnovaAndBalancedDesigns`; a search for the dotted form finds nothing. Use the bare names, as for 1.2 and 1.3.

## N02 — The projection onto the nested space is GaussianLinearModels 1.4

The route of 1.1 derives `P_{nestedSpace f g} = P_{V_g} − P_{V_f}` and `dim = dim V_g − dim V_f` from Mathlib directly; GaussianLinearModels 1.4 (nested models, `L₀ ≤ L`, `K = L ⊓ L₀ᗮ`) states exactly this. Citing it in the route and on the *Needs* line would shorten the route; the statement is unaffected.

## N03 — "Tau Ceti's current main" is bound to a date

In "Prior formal work" (line 612) the sentence about "Tau Ceti's current main" will not be checkable by a later reader; "the pinned Tau Ceti" alone is timeless.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `factorSpace_le_iff_and_nestedSpace` | README six-point Check; 25 random unbalanced nestings, `N ≤ 9`; non-nested `f=(0,0,1,1)`, `g=(0,1,1,2)`; `ι` empty | Check: nestedSS 6, betweenSS g 12, betweenSS f 6, withinSS 28, total 40 = 6+6+28. Random: `tr(P_g−P_f) = m_g−m_f`, `yᵀ(P_g−P_f)y = nestedSS = betweenSS g − betweenSS f` exactly. Non-nested: `P_g P_f ≠ P_f` | holds | none |
| 2.1 `isCenteredWithCovariance_nestedModel` | `(a,c,n)` = (1,1,1), (1,2,3), (2,1,2), (2,2,1), (2,3,2), (3,2,2), shuffled; unbalanced 3-point Check; `A` empty | `∑1_b1_bᵀ = n P_g`, `∑1_a1_aᵀ = cn P_f`; traces against `(I, nP_g, cnP_f)`: `(a−1)(1,n,cn)`, `(|B|−a)(1,n,0)`, `(N−|B|)(1,0,0)`. Unbalanced: `C·1 = (2,3,3)`, `𝟙` not an eigenvector | holds | C02 |
| 2.2 `hasLaw_pi_sumsOfSquares_nestedModel` | `a=1`, `c=1`, `n=1` (degree 0); carrots `a=3,c=4,n=2` | weights `τA,τA,τB,σ² > 0` for `σ≠0`; degree 0 gives `chiSquaredMeasure 0 = dirac 0` and SS = 0; carrots: degrees 2, 9, 12, EMS `σ²+2σB²+8σA²` | holds | none |
| 3.1 `splitPlotStrata_isOrtho_and_finrank` | `(a,n,b)` = (1,1,1), (1,2,1), (2,1,2), (2,2,1), (1,1,3), (2,2,3), (3,2,2), (2,3,2), (2,2,4), `t` shuffled | dims e.g. (2,2,3): 1,1,2,2,2,4; (3,2,2): 1,2,3,1,2,3; products `S_kS_l = 0`, sum `= I`, `P_W = S₀+S₁+S₂`, `P_cells = S₀+S₁+S₃+S₄`; six squared projections equal the six formulas | holds | none |
| 3.2 `isCenteredWithCovariance_splitPlotModel` | same nine layouts | `∑1_p1_pᵀ = b P_W` exactly; hence `σ²I + bση²P_W = τ₁(S₀+S₁+S₂) + σ²(S₃+S₄+S₅)`; `μ ∈ V_cells ⟂ S₂, S₅` | holds | none |
| 3.3 `hasLaw_pi_sumsOfSquares_splitPlot` | `a=1`, `b=1`, `n=1`; wrong-denominator Check | `a=1`: interactionSS μ = 0, degree 0; `n=1`: degrees `a·0` and `a·0·(b−1)`; Check: `τ₁/σ² = 1+4·1.69 = 7.76`, `P(F(2,27) > 3.354/7.76) = (1+0.8644/27)^(−13.5) = 0.6535` | holds | none |
| 3.4 `variance_splitPlotComparisons` | nine layouts, random integer `c`, `d`, `a₀`, `j₀` | `(wᵀw, wᵀJ_W w)` = `(∑c²/(bn), ∑c²/n)`, `(∑d²/(an), (∑d)²/(an))`, `(∑c²/n, ∑c²/n)`, `(∑d²/n, (∑d)²/n)`; `tr(I−P_cells) = tr((I−P_cells)J_W) = ab(n−1)`; withinSS = nestedSS + subplotErrorSS. Ex. 16.5 arithmetic: 10.3125, 2.1736, 0.602, 1.311 | holds | none |
| 3.5 `hasLaw_studentT_splitPlotContrast` | `v ∈ S₁` against `S₂`; `v ∈ S₃⊕S₄` against `S₅`; `a=1`; fixed-subplot-level comparison | `Var⟪v,Y⟫ = τ₁‖v‖²` resp. `σ²‖v‖²`, same weight as the denominator stratum, so it cancels; `a=1`: `E_A = 0`, vacuous; `w₃` has `P_A w₃ ≠ 0` and `w₃ − P_A w₃ ≠ 0` for `b ≥ 2` | holds | none |
| 4.1 `hasLaw_repeatedMeasures` | `S = 6I + k1ᵀ + 1kᵀ`, `k=(0,…,b−1)`, `b = 2,3,4`; AR(1) `ρ=1/2`; compound symmetry; `s = 0` | `R C R = 6(S₃+S₄+S₅)`, `P_W C P_W = (s/b)P_W` exactly, `C` does not commute with `S₃`; AR(1), `b=3,4`: `R C R` not scalar on `V_Wᗮ`, differences 1, 3/2, 1; CS: `κ=σ²`, `s/b=τ₁` | holds | C01 |

Downstream use: split-plot `F` tests (3.3; from the Summary), 6 clauses: layout `t`, balance → hypotheses of 3.1; strata and dimensions → 3.1; covariance in strata form → 3.2; product chi-squared law → RandomEffectsAndVarianceComponents 1.1 (`hasLaw_pi_norm_sq_starProjection_div`, at its open head); ratio → Tau Ceti `hasLaw_noncentralF_of_noncentralChiSquared`; laws → Tau Ceti `noncentralChiSquaredMeasure`, `noncentralFMeasure`.
Downstream use: repeated-measures tests (4.1; from the Summary), 5 clauses: Gaussian law with mean and block covariance → hypotheses `hμ`, `hcov` on Mathlib `IsGaussian`, `covarianceBilin`; `s > 0` / Huynh–Feldt with `κ > 0` → hypotheses; strata → 3.1; chi-squared laws of `QY`, `RY` → RandomEffectsAndVarianceComponents 1.1; ratios → Tau Ceti as above.
Downstream use: nested `F` tests (2.2; from the Summary), 4 clauses: nesting and balance → 1.1 and hypotheses; covariance → 2.1; laws → RandomEffectsAndVarianceComponents 1.1; ratios → Tau Ceti `hasLaw_noncentralF_of_noncentralChiSquared`, `hasLaw_fisherSnedecor_of_chiSquared`.

- Source locators checked against the text: 1 of about 18 (Bilodeau, §4, Comment 3, p. 6 of arXiv v1; Bilodeau2021 line 214 of the v1 text); the Oehlert locators could not be read.
- Library declarations opened at the pins: 23 Mathlib (all found under the cited names and files, e.g. `Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection` in `Mathlib/Analysis/InnerProductSpace/Projection/Submodule.lean`, `Submodule.finrank_add_finrank_orthogonal` in `Projection/FiniteDimensional.lean`) and 8 Tau Ceti (`noncentralChiSquaredMeasure`, zero measure for negative degree only; `chiSquaredMeasure_zero`, the Dirac mass; `noncentralFMeasure` and `fisherSnedecorMeasure`, zero unless both degrees positive; `studentTMeasure_of_nonpos`; the three `hasLaw` and zero-noncentrality lemmas with the hypotheses the README quotes).
- Cross-roadmap citations resolved: GaussianLinearModels 2.1, 2.2, 3.2, 3.5, 3.6, 4.1 on main; TwoWayAnovaAndBalancedDesigns 1.1, 1.2, 1.3, 3.1 and RandomEffectsAndVarianceComponents 1.1, 2.1 at their open heads; the ten copied definitions agree with their owners' text.
- Dependency check: 51 roadmaps, 247 edges, 0 problems; no upward or cyclic edge. The two open suppliers add new roadmap folders and do not cite this roadmap.
- Elaboration of `TauCetiRoadmap/NestedAndSplitPlotDesigns/Suggested.lean`: nine `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the nine theorems closes. Elaborated types compared with the README statements: the seven dropped binders are unused instance arguments of definitions (`DecidableEq`, `Fintype`, `FiniteDimensional`), no hypothesis of a statement is lost.
- The worker's automatic checks all passed on this head; no change outside the roadmap folder.

Overlap check: read RandomEffectsAndVarianceComponents, TwoWayAnovaAndBalancedDesigns, AnalysisOfCovariance, BlockDesignAnalysisAndOptimality, NoncentralQuadraticFormsAndGeneralizedCochran, GaussianLinearModels, StandardDistributions, RandomProjectionsAndSketching; nothing shared (none mentions nested factors, split plots, whole plots or repeated measures; GaussianLinearModels 1.4 owns the subspace fact of N02, which this roadmap does not state as a target).

Source independence: 1 passage compared with 1 source (Bilodeau, v1 and v3), none shared; largest share Oehlert, about 17 of 18 locators; Oehlert's text and table of contents could not be read, so wording and arrangement were not compared with it. By the README's own locators the four layers draw on §12.1, §12.7, §16.1–16.3 and §16.6, with 3.4 mixing §12.7 and §16.3.

Research link: none found beyond Bilodeau (arXiv 2021, §4 Comment 3 and §5), who names the split-plot model as an application of his method; the README names no downstream consumer and no research result that uses these laws. Rests on the README and on Bilodeau's text.

## Not verifiable

- Oehlert, *A First Course in Design and Analysis of Experiments*: every locator of 1.1, 2.1, 2.2, 3.1–3.5 and 4.1 (§12.1 pp. 279–283, Displays 12.1, 12.2; §12.7 pp. 298–303, Displays 12.6, 12.7, Table 12.1; §16.3 Examples 16.1, 16.5, pp. 419–427; §16.6 pp. 439–440), the quotation from p. 281, and the printed values of Example 16.5. The sources service refused the URL given in the README (it does not name the author by surname) and found no other legal copy; the text has been requested from the operator.
- The simulated p-values and rejection rates in the Checks of 2.2, 3.3, 3.5 and 4.1 (not re-simulated; the rejection probability 0.653 of 3.3 was recomputed in closed form).

## Source issues

- none

## For the human reviewers

- **Not tested.** Oehlert (about 17 of 18 locators) could not be read: its pages, wording and table of contents were not compared with README Layers 1–4. Every statement is marked "Proved here" and was recomputed independently.
- **Licence.** The README cites Oehlert from `users.stat.umn.edu/~gary/book/fcdae.pdf` (References, line 713); the sources service could not classify that host as the author's own page.
- **Scope.** The headline theorems are classical textbook analysis of variance (nested, split-plot, repeated measures); the main source is a textbook that states them without proof, and the README names no downstream consumer or current research that uses them.
