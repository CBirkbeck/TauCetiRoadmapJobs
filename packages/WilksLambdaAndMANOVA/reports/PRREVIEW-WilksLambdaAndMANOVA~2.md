# Review of WilksLambdaAndMANOVA (pull request #4351 at a67cc1f)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repaired Summary sentences were recomputed against 2.3, 2.4, 3.3, 3.4 and their Lean statements and agree with them. There is one small correction (the Summary's one-way clause still omits `p + k ≤ N`) and no format note; neither blocks. Marden's book, which carries ten of the eleven source locators, still could not be read through a legal copy, so its locators remain unverified and a human must decide on that source.

## C01 — The Summary's one-way clause omits `p + k ≤ N`, which 3.4 assumes and needs

The rewritten clause of the first headline (Summary, lines 18–19) reads: "in the one-way layout with `k ≥ 2` nonempty groups, a common mean and a positive definite scale it has the law `Λ(p, N − k, k − 1)`". It now lists its hypotheses itself, and the dimension condition is not among them; a reader who takes the clause alone, rather than as a case of the linear-model sentence before it (where `p + dim L ≤ N` is stated and `dim L = k`), gets a statement that fails. Instance: `p = 1`, `N = k = 3`, one observation per group: the within matrix is `0`, the between matrix is positive almost surely, so `Λ = 0` almost surely, while `Λ(1, 0, 2)` has the factor `Beta(0, 1)` and is the zero measure. Statement 3.4 and `hasLaw_wilksLambda_oneWay` carry `p + k ≤ N`, so no stated result is affected. The text that would be right: "with `k ≥ 2` nonempty groups, `p + k ≤ N`, a common mean and a positive definite scale".

## Previous findings

- R01 — repaired: "If `p = 1` then `(ν/q)(1 − Λ)/Λ` has law `F(q, ν)`; if `p = 2` then `((ν − 1)/q)(1 − √Λ)/√Λ` has law `F(2q, 2(ν − 1))` (both for `q ≥ 1` and `ν ≥ p`)"; agrees with 2.3 and 2.4.
- R02 — repaired: "whatever the positive definite scale and the mean; in the one-way layout with `k ≥ 2` nonempty groups, a common mean and a positive definite scale"; the `S = 0` instance is excluded. See C01 for the remaining dimension condition.
- C01 (previous) — repaired: the description now says "`import Mathlib` and three Tau Ceti modules", which is what the file imports.
- N01 — repaired: "The pinned Mathlib and Tau Ceti state no Wilks' law, no multivariate analysis of variance and no likelihood ratio of the multivariate linear model."
- N02 — repaired: the first section comment of `Suggested.lean` is `Layer 1: sums of squares and products`, the README's Layer 1 title.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary, case `p = 1` (cites 2.3) | `(1, 4, 2)`; derivation from `q = 1` case by `(p, ν, q) ↦ (q, ν + q − 1, 1)` | `Λ ~ Beta(2, 1)`, `E[(1−Λ)/Λ] = 1`, times `ν/q = 2` gives mean `2` = mean of `F(2, 4)`; coefficient `(ν+q−1−q+1)/q = ν/q`, law `F(q, ν)` | holds; equals 2.3 and Lean | none |
| Summary, case `p = 2` (cites 2.4) | `(2, 3, 1)`; derivation from `q = 2` case by `(p, ν, q) ↦ (q, ν + q − 2, 2)` | `Λ ~ Beta(1,1)` (mean `(3/4)(2/3) = 1/2`), `√Λ ~ Beta(2,1)`, `2·E[(1−√Λ)/√Λ] = 2` = mean of `F(2, 4)`; coefficient `(ν−1)/q`, law `F(2q, 2(ν−1))` | holds; equals 2.4 and Lean | none |
| Summary, same instance by the `q = 1` case | `(2, 3, 1)` | `((3−2+1)/2)(1−U)/U = (1−U)/U`, `U` uniform, law `F(2, 2)`; consistent with the row above | holds | none |
| Summary, ranges "`q ≥ 1` and `ν ≥ p`" | `p = 1`: `ν ≥ 1`; `p = 2`: `ν ≥ 2`; symmetry range | `F(q, ν)`, `F(2q, 2(ν−1))` have positive degrees; `q ≤ ν + q − p` iff `p ≤ ν` | probability laws on both sides | none |
| Summary, linear-model clause (cites 3.3) | `S = 0`, `p = 1`, `N = 3` | now excluded by "positive definite"; before: `Λ = 0` vs `Beta(1, 1/2)` | holds; equals 3.3 and Lean (`hS : S.PosDef`) | none |
| Summary, one-way clause (cites 3.4) | `p = 1`, `N = k = 3`; `p = 2`, `N = 3`, `k = 2` | `E = 0`, `Λ = 0` a.s. vs `Λ(1, 0, 2)` zero measure; `rank E ≤ 1`, `det E = 0` vs `Λ(2, 1, 1)` zero measure | fails without `p + k ≤ N`; 3.4 and Lean carry it | C01 |
| Scope, "pinned Mathlib and Tau Ceti state no Wilks' law" | case-insensitive search of both pinned trees for `wilks`, `manova` | no file matches in either | holds | none |

The rows for the untouched statements (1.1–1.3, 2.1–2.4, 3.1–3.4, the conventions of `wilksMeasure`) stand as in the previous review, of `9a93c38`; the diff changes no statement of a layer and no Lean statement.

- Source locators checked against the text: 0 new (the diff adds or changes no locator); Witkovský (17) stands as checked before; 10 Marden locators unread.
- Library declarations opened at the pins: `fisherSnedecorMeasure_of_not_pos`, `fisherSnedecorMeasure_eq_map` (`TauCeti/Probability/Distributions/FisherSnedecor/Basic.lean`), `map_mul_prod_betaMeasure` (`TauCeti/Probability/Distributions/Beta/Product.lean`), which 2.3 uses for the cases the Summary now states.
- Cross-roadmap citations resolved: none added or changed by the diff; the citation resolver reports no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 47 roadmaps, 215 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with ten `sorry` warnings and nothing else; the only Lean change is a section comment, so the elaborated types are those compared in the previous review.
- The automatic checks all passed on this head.
- Pull request text read against this head: no sentence contradicted (three Tau Ceti modules; ten theorems and ten definitions; QuadraticFormsAndMultivariateTests declared as the open supplier).

Overlap check: read QuadraticFormsAndMultivariateTests, NoncentralQuadraticFormsAndGeneralizedCochran, TwoWayAnovaAndBalancedDesigns, AnalysisOfCovariance (open), GaussianLinearModels, StandardDistributions (main); nothing shared. As in the previous review: the scatter law `W(n − 1, S)` is owned by QuadraticFormsAndMultivariateTests 3.1 and the one-way decomposition for `p = 1` by GaussianLinearModels 4.1; the diff changes no ownership statement and no layer.

Source independence: changed passages only; 3 passages compared with 1 source (Witkovsky2018: the two rewritten Summary bullets and the Scope paragraph on prior formal work), none shared; largest share Marden2015, 10 of 11 locators; its text and table of contents could not be read, so wording and contents were not compared with it. The diff adds, removes or reorders no layer.

Research link: The headline targets are the exact null law of Wilks' Λ, `∏ Beta((n − j + 1)/2, q/2)`, which Witkovský (2018, §3) takes as the starting point for likelihood-ratio tests and MANOVA and for the exact and asymptotic work he cites (Schatzoff 1966, Pillai–Gupta 1969, Fujikoshi–Ulyanov 2006); rests on Witkovsky2018, read.

## Not verifiable

- Every Marden locator (Lemma 3.1 and Corollary 3.1; (7.37), (7.38), (7.45), (7.47)–(7.50); Exercises 7.6.6, 7.6.7, 9.6.7–9.6.9; Lemma 9.1, (9.15); (9.48)–(9.49); Section 7.2.5): as in the previous review, no legal copy was readable (the URL the README gives was not accepted as the author's page); not looked for again.
- The three declarations of google-deepmind/formal-papers named in Scope and what they prove: an outside repository, not at the pins; not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Marden, *Multivariate Statistics: Old School* (2015), has 10 of the README's 11 source locators; no legal copy could be read, so its locators, wording and table of contents were not checked.
- **Licence / scope.** The same book is cited only by a URL on `istics.net` (README, References); the host could not be classified as the author's page, and no publisher is given. The other source is an arXiv preprint.
- **Licence.** Scope (README, the paragraph "Prior formal work") names `PaperLib/Probability/RandomMatrix/StiefelBetaOverlap.lean` of google-deepmind/formal-papers as proving special cases; `Suggested.lean` was not compared with that file.
