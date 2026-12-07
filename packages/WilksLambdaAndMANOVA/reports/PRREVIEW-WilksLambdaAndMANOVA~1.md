# Review of WilksLambdaAndMANOVA (pull request #4351 at 9a93c38)

**Verdict:** needs changes

**Summary.** Changes are needed, in the opening Summary only: two of its sentences state headline theorems wrongly (the `p = 1`, `p = 2` cases "with `p` and `q` exchanged", and the linear-model law "whatever the scale"), while the layer statements 2.3, 2.4, 3.3, 3.4 and every Lean statement are right. All statements, Checks and Examples of the layers were recomputed and hold, including the zero-measure conventions for `ν < p`. There are one small correction and two format notes. Marden's book, which carries ten of the eleven source locators, could not be read through a legal copy, so its locators are unverified and a human must decide on that source.

## R01 (P2) — The Summary's sentence on the cases `p = 1` and `p = 2` is false as written: exchanging `p` and `q` alone does not give the right coefficient or degrees

A reader who takes the Summary at its word gets a wrong `F` law for the univariate case. The sentence (Summary, third headline, lines 25–26) reads: "the cases `p = 1` and `p = 2` are the same statements with `p` and `q` exchanged". Exchanging `p` and `q` in the `q = 1` statement gives, for `p = 1`, that `((ν − q + 1)/q)(1 − Λ)/Λ` has law `F(q, ν − q + 1)`. The true statement, as 2.3 has it, is `(ν/q)(1 − Λ)/Λ ~ F(q, ν)`. Instance: `p = 1`, `ν = 4`, `q = 2`, `Λ ~ Beta(2, 1)`, `E[(1 − Λ)/Λ] = 1`. Then `(ν/q)(1 − Λ)/Λ` has mean `2`, the mean of `F(2, 4)`; the exchanged statement would give `(3/2)(1 − Λ)/Λ`, of mean `3/2`, the law `F(2, 3)`, of mean `3`. The same happens for `p = 2`: 2.4 has coefficient `(ν − 1)/q` and law `F(2q, 2(ν − 1))`, while the bare exchange gives `(ν − q + 1)/q` and `F(2q, 2(ν − q + 1))`.

The exchange that works is the symmetry of the preceding sentence, `(p, ν, q) ↦ (q, ν + q − p, p)`. The smallest change is to state the two cases: "if `p = 1` then `(ν/q)(1 − Λ)/Λ` has law `F(q, ν)`; if `p = 2` then `((ν − 1)/q)(1 − √Λ)/√Λ` has law `F(2q, 2(ν − 1))`", or to say "obtained from these by the symmetry, which also replaces `ν` by `ν + q − p`".

## R02 (P2) — The Summary states the linear-model and one-way laws "whatever the scale" without positive definiteness, and they fail for a singular scale

The Summary's first paragraph introduces the rows as `N(μᵣ, S)` with no condition on `S`, and the Conventions admit every `S` (a Dirac mass when `S` is not positive semidefinite). The first headline then says (lines 16–19) that in the linear model "Wilks' statistic has the law `Λ(p, N − dim L, dim L − dim L₀)`, whatever the scale and the mean", and the one-way sentence has no hypothesis on `S` either. Statements 3.3 and 3.4 and their Lean forms assume `S` positive definite, and the hypothesis is needed: for `S = 0`, `p = 1`, `N = 3`, `L` the constants, `L₀ = 0`, mean `0`, the sample is `0` almost surely, `E = H = 0`, `Λ = 0/0 = 0`, while `Λ(1, 2, 1) = Beta(1, 1/2)` is a probability measure on `(0, 1)`. This is the roadmap's own Check "`S` singular fails" in 3.2.

The smallest change: "whatever the positive definite scale and the mean", and "a common mean and a positive definite scale" in the one-way clause.

## C01 — The description says `Suggested.lean` imports four Tau Ceti modules; the head imports three

The description's sentence "`Suggested.lean` elaborates at the pins with `import Mathlib` and four Tau Ceti modules" does not match the file, which imports `TauCeti.Analysis.Convex.FiniteMean`, `TauCeti.Probability.Distributions.FisherSnedecor.Basic` and `TauCeti.Probability.Distributions.Wishart.Basic`. The text that would be right: "and three Tau Ceti modules".

## N01 — The "Prior formal work" paragraph of Scope is dated

"Tau Ceti's current main, the roadmaps on main and the open roadmaps state no Wilks' law" (lines 536–537) describes the day of writing. Would read timelessly as "The pinned Mathlib and Tau Ceti state no Wilks' law, …"; the survey of main and of open roadmaps belongs in the description, where it already is.

## N02 — In `Suggested.lean` the targets of 1.2 and 1.3 stand under the heading "Definitions"

`withinSSCP_betweenSSCP_eq` and `exists_isGreatest_sampleLikelihood_div_eq` are Layer 1 theorems but sit under `/-! ## Definitions -/`, while Layers 2 and 3 have their own headings. A heading `Layer 1: sums of squares and products` before the one-way section would match the README.

## Questions for the author

- Does Marden's Exercise 7.6.7 cover the case `p = 1` (as 2.3 says) or the case `q = 1`? The text could not be read, so the locator was not checked.
- Where is Marden's book published or hosted by its author in a form that names him? The link in References was not accepted as an author's page, which is what stopped the verification of ten locators.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 ratio, additivity, invariance | `p = 1`, `E = H = 2`; `E = H = 0`; congruence by `C` with `det(E + H) = 0` | `2/4 = 1/2`; `0/0 = 0`; both sides `0` after congruence | holds | none |
| 1.2 one-way decomposition | README's five rows; empty `ι`; unused label | within `[[55/6, 13/2], [13/2, 37/2]]`; between `(6/5) d dᵀ = [[5/6, 3/2], [3/2, 27/10]]`, `d = (−5/6, −3/2)`; empty: all `0` | holds | none |
| 1.3 likelihood ratio | `p = 1`, `N = 2`, `Y = (0, 2)`; `p = 0`; `E = 0` | maxima `(2π)⁻¹e⁻¹`, `(4π)⁻¹e⁻¹`, ratio `1/2 = Λ^1`; `p = 0`: `1 = 1`; `E = 0`: unbounded | holds | none |
| 2.1 Mellin transform | `(1,4,2)`, `(3,5,2)` at `s = 1`; `ν < p`; `p = 0`; `q = 0` | `2/3`; `(5/7)(2/3)(3/5) = 2/7`; `0 = x/0 = 0`; `1 = 1`; `q = 0`: `0 ≠ 1` | holds; `q ≥ 1` needed | none |
| 2.2 symmetry | `Λ(3,7,4)` vs `Λ(4,8,3)`; `ν < p` incl. `ν + q < p`; `p = 0` | means `7/33` and `7/33`; both zero (factor `Beta(0, ·)` at index `ν + q − p`, truncated to `0`); `δ₁ ≠ 0` | holds; `p, q ≥ 1` needed | none |
| 2.3 `F` laws, `q = 1` or `p = 1` | `(2,3,1)`; `ν < p`; `ν = 0`; `q = 0`; `p = 0` | `Beta(1,1)`, mean `1/2 = (3/4)(2/3)`; zero both sides in each range; `p = 0`: `δ₀ ≠ 0` | holds | none |
| 2.4 `F` laws, `p = 2` or `q = 2` | `(3,5,2)`; `p = q = 2`; `ν ≤ 1`; `q = 0`; powers of 2 in duplication | `√Λ ~ Beta(3,3)`, `E B² = 12/42 = 2/7`; both `F(4, 2(ν−1))`, coefficient `(ν−1)/2`; zero both sides; exponents cancel | holds | none |
| 3.1 Cochran for matrices | `N = 1`, `p = 1`, `μ = 1`, `S = 0`; `S` not PSD; `dim K = 0`; sizes `3, 2, 4` | matrix `1` vs `δ₀` (mean condition needed); Dirac both sides; `0` vs `W(0, S) = δ₀`; `W(6, S)`, `W(2, S)` | holds | none |
| 3.2 Wilks' theorem | index match with Witkovský (17); `q = 0`; `(2,1,1)`; `S = 0`; `p = 0`; `p = 1` | `(n − j + 1)/2`, `j = i + 1`, equals `(ν − i)/2`; `1` vs zero measure; `0` vs zero measure; `0` vs probability law; `δ₁ = δ₁`; `Beta(ν/2, q/2)` | holds | none |
| 3.3 linear model | `N = 3`, `L₀ = ⟨e₁⟩`, `L = ⟨e₂, e₃⟩` (not nested); `S = 0` | `Beta(1/2, 1)`, mean `1/3`, vs `Beta(1/2, 1/2)`, mean `1/2`; `S = 0`: `Λ = 0` vs `Beta(1, 1/2)` | holds with `L₀ ≤ L`, `S ≻ 0` | R02 (Summary only) |
| 3.4 one-way | `N = 9`, `k = 3`, `p = 3`; `k = 1`; two-group data | `Λ(3,6,2)`, `(4/3)(1−√Λ)/√Λ ~ F(6, 8)`, `E Λ = 5/14`; `1` vs zero; `det E = 382/3`, `det(E+H) = 148`, `Λ = 191/222`, `31/191` | holds | none |
| Summary, cases `p = 1`, `p = 2` | `(1, 4, 2)` | true: `2(1−Λ)/Λ`, mean `2`, `F(2,4)`; exchanged: `(3/2)(1−Λ)/Λ`, mean `3/2`, vs `F(2,3)`, mean `3` | false as written | R01 |
| `wilksMeasure` zero for `ν < p` | `ν = 0`, `p = 4`, `q = 4` | factors `Beta(0,2) = 0`, `Beta(−3/2, 2)` infinite; total mass `0 · ∞ = 0` | zero measure | none |
| Two-group Example vs supplier 3.2 | `n₁ = 2`, `n₂ = 3` | `y = (6/5)^(1/2) d ~ N(0, S)`; `(m − p + 1)/p = 1`; both statistics `31/191` | agrees | none |

- Source locators checked against the text: 1 of 11 (Witkovský (17), `Witkovsky2018` lines 295–308: degrees `n ≥ p`, factors `Beta((n − j + 1)/2, q/2)`, `j = 1..p`); 10 Marden locators unread.
- Library declarations opened at the pins: 18 Mathlib and 27 Tau Ceti names of the supplier contracts, all found in the files the README names; definitions read: `betaMeasure`, `multivariateGaussian`, `fisherSnedecorMeasure`, `fisherSnedecorMap`, `wishartGram`, `wishartGramMeasure`, `finiteMean`, `Measure.ext_of_mgf`.
- Cross-roadmap citations resolved: GaussianLinearModels 1.4, 3.2, 3.7, 4.1; MathematicalStatisticsFoundations 9.5; StandardDistributions Layer 6; DiscriminantAnalysisAndLogisticRegression 2.1 (all on main); QuadraticFormsAndMultivariateTests 3.1, 3.2 (`hasLaw_noncentralF_inner_inv_wishartGram`), 3.3 (open, same author).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with ten `sorry` warnings and nothing else. Elaborated types compared with the README statements: no hypothesis lost (the two dropped `[Fintype ι]` binders, on `groupSpace` and `gaussianModel`, are not used by their types).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the ten theorems closes. `wilksMeasure 0 3 2 = Measure.dirac 1` closes by `simp`, confirming the `p = 0` convention.
- The automatic checks all passed on this head.
- Downstream use: Wilks' theorem (Summary, 3.2), 6 clauses: independent `W`, `B` → `IndepFun`; laws → Tau Ceti `wishartGramMeasure`; `S ≻ 0` → `Matrix.PosDef`; `p ≤ ν`, `q ≥ 1` → hypotheses; ratio → `wilksLambda` (1.1); law → `wilksMeasure` (Conventions).
- Downstream use: Wilks' test in the linear model and one-way layout (Summary, 3.3, 3.4), 7 clauses: sample law → Mathlib `Measure.pi`, `multivariateGaussian`; `L₀ ≤ L`, mean columns in `L₀` → hypotheses; `E`, `H` → `projectedSSCP` (1.1), `withinSSCP`, `betweenSSCP` (1.2); degrees → `finrank`, `Finset.card` with exactness hypotheses; law → `wilksMeasure`.
- Downstream use: likelihood ratio (Summary, 1.3), 4 clauses: likelihood → `sampleLikelihood`; models → `gaussianModel`; maxima → `IsGreatest`; ratio → `wilksLambda` with real power `N/2`.

Overlap check: read QuadraticFormsAndMultivariateTests, NoncentralQuadraticFormsAndGeneralizedCochran, TwoWayAnovaAndBalancedDesigns, AnalysisOfCovariance (open), GaussianLinearModels, StandardDistributions (main); nothing shared. The scatter law `W(n − 1, S)` is owned by QuadraticFormsAndMultivariateTests 3.1 and the one-way decomposition for `p = 1` by GaussianLinearModels 4.1; 3.1 and 1.2 here are their matrix generalisations and say so in Scope. QuadraticFormsAndMultivariateTests lists Wilks' Λ as not treated.

Source independence: 5 passages compared with 1 source (Witkovsky2018: the Summary's definition of Wilks' law, the Conventions entry, the statement of 3.2, the docstrings of `wilksMeasure` and `hasLaw_wilksLambda_wilksMeasure`), none shared; largest share Marden2015, 10 of 11 locators; its text and table of contents could not be read, so wording and contents were not compared with it. On the locators alone the layers do not follow its chapters (Layer 1 cites Chapters 7 and 9, Layer 3 Chapters 3, 9 and 7; Layer 2 cites it once).

Research link: The headline targets are the exact null law of Wilks' Λ, `∏ Beta((n − j + 1)/2, q/2)`, which Witkovský (2018, §3) takes as the starting point for likelihood-ratio tests and MANOVA and for the exact and asymptotic work he cites (Schatzoff 1966, Pillai–Gupta 1969, Fujikoshi–Ulyanov 2006); rests on Witkovsky2018, read.

## Not verifiable

- Every Marden locator (Lemma 3.1 and Corollary 3.1; (7.37), (7.38), (7.45), (7.47)–(7.50); Exercises 7.6.6, 7.6.7, 9.6.7–9.6.9; Lemma 9.1, (9.15); (9.48)–(9.49); Section 7.2.5): the sources service refused the URL the README gives (the host is not recognised as the author's page) and found no other legal copy.
- The three declarations of google-deepmind/formal-papers named in Scope and what they prove: an outside repository, not at the pins; not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Marden, *Multivariate Statistics: Old School* (2015), has 10 of the README's 11 source locators; no legal copy could be read, so its locators, wording and table of contents were not checked.
- **Licence / scope.** The same book is cited only by a URL on `istics.net` (README, References); the host could not be classified as the author's page, and no publisher is given. The other source is an arXiv preprint.
- **Licence.** Scope (README lines 541–549) names `PaperLib/Probability/RandomMatrix/StiefelBetaOverlap.lean` of google-deepmind/formal-papers as proving special cases; `Suggested.lean` was not compared with that file.
