# Review of TwoWayAnovaAndBalancedDesigns (pull request #4347 at 53224d8)

**Verdict:** needs changes

**Summary.** Needs changes, for one finding about ownership: the roadmap declares the notions of Latin square and of orthogonal Latin squares as owned here, while MathematicalStatisticsFoundations, 9.5, on main already owns them. The mathematics held up under recomputation: every number in the Checks and Examples was recomputed exactly, the routes of 1.1, 3.1, 4.1 and 4.2 were redone, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking. The one cited source (Oehlert) could not be read through a legal channel, so no locator was verified against the text; that and the single-textbook sourcing are left to the human reviewers.

## R01 (P2) — Latin squares and their orthogonality are declared as owned here, but MathematicalStatisticsFoundations, 9.5, on main already owns them

Two roadmaps then each define the same object, and an implementer of either has no rule for which definition the library gets. The paragraph "Owned here" of Scope and ownership (README lines 559–562) lists "Latin squares, orthogonal Latin squares and their exact analysis (Layer 5)" and says that `IsLatinSquare` and `AreOrthogonalSquares` "are owned here". On main, `TauCetiRoadmap/MathematicalStatisticsFoundations/README.md`, 9.5 (line 1498), has the item "Latin squares of order `s` and their orthogonality", with the `ZMod s` squares as its instances and a Check that separates a Latin from a non-Latin array, and its scope list (line 1701) names "simple random sampling and Latin squares" among the vocabulary it owns. The paragraph "Elsewhere" here (line 572) describes that item as being about the squares over `ZMod s` only, which understates it: the item is the notion and its orthogonality, the `ZMod s` family is its example. That roadmap's `Suggested.lean` declares neither notion, so there is no clash of Lean names; the clash is of ownership.

The smallest change: in "Owned here", keep "the exact analysis of Latin squares and of sets of mutually orthogonal Latin squares (Layer 5)" and `squaresResidualSS`, and take `IsLatinSquare` and `AreOrthogonalSquares` out of the owned list. In "Elsewhere" (and as a `### From TauCetiRoadmap.MathematicalStatisticsFoundations` contract), say that the notions are those of MathematicalStatisticsFoundations, 9.5, and that the two definitions in `Suggested.lean` are the same notions written on cells `R × C` with separate types of rows, columns and symbols, kept there only so that 5.1 can be stated. The definitions, the statement of 5.1 and its route need no change.

## C01 — The `*Needs:*` line of 1.2 omits GaussianLinearModels, 4.1, which its route and the Dependencies paragraph both use

The route of 1.2 starts from the dimension of the factor space and the formula `(P_{factorSpace f} y)ᵢ = ȳ_{f i}`, which is the first target of GaussianLinearModels, 4.1 ("the vectors constant on groups form a subspace `L` of dimension `k`, with `(P_L y)ᵢ = groupMean g y (g i)`"). The Dependencies paragraph of Layer 1 (line 192) says so; the `*Needs:*` line of 1.2 (line 139) lists only 1.1 and Mathlib. Adding "GaussianLinearModels, 4.1 (first target)" to that line makes the two agree. The parenthesis at lines 130–132, that the fact is "stated there in the README without a Lean statement or a route", describes the other roadmap as it is today and will go out of date; the route can keep its two-line argument without it.

## C02 — The Summary's interaction bullet drops the hypothesis `a, b ≥ 2` that 3.3 and 3.4 carry

The Summary (lines 24–25) says that "with `n > ab` the interaction and main-effect `F` statistics have exact noncentral `F` laws". For `a = 1` the interaction statistic is the constant `0` (the fourth Check of 3.1 gives `interactionSS = 0` and dimension `0`) and the row statistic is `0/0`; 3.3 assumes `a, b ≥ 2` and 3.4 assumes `a ≥ 2`. The other three bullets state their lower bounds. Adding "`a, b ≥ 2` (for a main effect, at least two levels of that factor)" brings the bullet in line with the layer.

## C03 — The second Check of 4.2 calls the statistic `0/0` where it is its denominator that is `0/0`

At lines 481–482, for `a = b = 2` with one observation per cell, `tukeySS = R = 1` on `y = [[1, 2], [3, 6]]` (recomputed: `â = ∓3/2`, `b̂ = ∓1`, `⟪w, y⟫ = 3`, `‖w‖² = 9`). The statistic is therefore `1 / (0/0)`: the mean square `(R − tukeySS)/(ν − 1)` is `0/0`, the numerator is not `0`. "its denominator is `0/0`" would be accurate.

## N01 — A primary reference for the two results stated beyond the textbook would help a reader

4.2 (exactness of Tukey's test) and the proportional-frequency criterion of 1.1 are marked "Proved here", and the only reference is a textbook cited for the balanced cases. If the author has them to hand, the original paper for Tukey's test and a monograph treatment of proportional frequencies, each with a locator, would let a reader compare the statements; the routes as written are complete without them.

## Questions for the author

- Do the Oehlert locators (§8.6 pp. 179–181 with Display 8.3, §9.2.4 pp. 217–218, §13.3.3 pp. 327–328, §13.4 pp. 343–344) carry the printed page numbers of the author's edition? The text could not be obtained through a legal channel during this review, so none of them was checked.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 criterion | counts `[[1,2],[2,4]]`; `[[2,0],[1,1]]`; one level; `n = 0` | `1·9=3·3`, `2·9=3·6`, `4·9=6·6`; `⟪u₀,u'₁⟫ = −1/2`, `0·4 ≠ 2·1`; both sides true at `n = 0` | holds | none |
| 1.2 projection and dimension | Latin `3×3`, order 5 with 4 factors, `K` empty, `n = 0` | `1+3·2 = 7`; `1+4·4 = 17`; rank 5 for `3×3` rows+columns by Gram–Schmidt; `n = 0`: `0 ≠ 1`, excluded by `Nonempty` | holds | C01 |
| 1.3 sums of squares | Latin `3×3` data; counts `[[2,1],[1,2]]` | `ȳ=101/9`; `128/9, 98/9, 50/9`, residual `152/9`, total `428/9`; non-proportional: `33/2 − 27/2 − 49/6 = −31/6` | holds | none |
| 2.1 joint law | `K` empty; one-level factor; residual degree | `χ²(n−1)`; degree `0`, noncentrality `0` is Dirac at `0` (Tau Ceti `noncentralChiSquaredMeasure_zero_degree`); `ν = dim Lᗮ ≥ 0` | holds | none |
| 2.2 `F` of one factor | `y=[[1,2],[3,6]]`; `m_k = 1`; `ν = 0` (2×2 plus `ZMod 2` square) | `9, 4, 1`, `ν = 1`, statistic `9` (agrees with GaussianLinearModels 4.4); `4−1−3 = 0` excluded by `hν` | holds | none |
| 3.1 interaction | `2×2×2` data; counts `[[1,2],[2,4]]` random data; `a = 1` | `13/4; 9/2, 9/2, 25/2, 6`, total `55/2`; unbalanced proportional: difference form `4` = squared form `4`; `a=1`: `0` | holds | none |
| 3.2 joint law | `n = ab`; `n = 0` | error degree `0`, Dirac at `0`; `n = 0` excluded by `Nonempty` | holds | none |
| 3.3 interaction `F` | `2×2×2` data; `a = 1` | `(25/2)/(6/4) = 25/3` on `(1, 4)`; `a = 1` gives degree `0`, excluded by `ha` | holds | C02 |
| 3.4 main-effect `F` | `2×2×2` data; counts `[[1,2],[2,4]]`, means `[[0,3],[3,0]]` | `(9/2)/(6/4) = 3`; weighted row means `2, 1`, grand `4/3`, `betweenSS f μ = 3·4/9 + 6·1/9 = 2` | holds | C02 |
| 4.1 regression form | `3×3` data; unbalanced `[[1,2],[2,4]]`; `2×2`; non-proportional `[[2,1],[1,2]]` | `R=64/9`, `⟪w,y⟫=2396/81`, `tukeySS=358801/51012` = Gram–Schmidt reduction; `4 = 4`; `1 = 1`; non-proportional: `1/12 ≠ 32/3` | holds; hypothesis needed | none |
| 4.2 Tukey law | route redone; `3×3` data; `ν = 1` | `e ∈ M`, `χ²(1)` and `χ²(ν−1)` independent given `X`; `439/5668`, statistic `358801/1317 ≈ 272.4`; `ν=1`: `1/(0/0)` | holds | C03 |
| 5.1 Latin squares | `s=3, κ=1`; `R, C` empty; `s=3, κ=2`; orders 4, 5 | `(50/9/2)/(152/9/2) = 25/76`, `ν = 2`; empty: statistic `0`, law not Dirac, excluded by `Nonempty R`; `ν = 0`; `3`; `4` | holds | R01 |
| Layer 2 example (noncentrality) | proportional weights | `μ̄_a − μ̄ = α(a) − ᾱ` since other factors average out | holds | none |
| Layer 3 example | `a=2, b=3, r=2` | `3·2·2 = 12`, `2·2·2 = 8`, `2·4 = 8` | holds | none |
| Definitions copied from GaussianLinearModels 4.1 | text comparison | `groupMean`, `withinSS`, `betweenSS` identical to main's `Suggested.lean` | agree | none |

Downstream use: 3.3 (interaction `F` law; from the Summary and the open consumers RandomEffectsAndVarianceComponents and NestedAndSplitPlotDesigns), 8 clauses: `Z` standard Gaussian → Mathlib `HasLaw`, `stdGaussian`; factors → maps; proportional → 1.1 `IsProportional`; cell means `m` → hypothesis; `σ ≠ 0` → hypothesis; `a, b ≥ 2`, `n > ab` → image cardinalities; `interactionSS` → 3.1; `withinSS` → GaussianLinearModels 4.1; law → Tau Ceti `noncentralFMeasure`. Stated in Lean.

Downstream use: 4.2 (Tukey), 7 clauses: Gaussian → Mathlib; proportional → 1.1; additive mean → hypothesis; `a, b ≥ 2`, `ν ≥ 2` → hypotheses; `tukeySS` → Layer 4 definition; `R` → 1.3; law → Tau Ceti `fisherSnedecorMeasure`. Stated in Lean.

Downstream use: 5.1 (Latin squares), 7 clauses: Latin, orthogonal → 5.1 definitions (ownership: R01); `κ + 2 ≤ s`, `R` nonempty → hypotheses; additive mean → hypothesis; `betweenSS` → GaussianLinearModels 4.1; `squaresResidualSS` → 5.1; law → Tau Ceti `noncentralFMeasure`. Stated in Lean.

Overlap check: read NestedAndSplitPlotDesigns, RandomEffectsAndVarianceComponents, AnalysisOfCovariance, BlockDesignAnalysisAndOptimality, WilksLambdaAndMANOVA (open), GaussianLinearModels, MathematicalStatisticsFoundations, StandardDistributions (main); `factorSpace`, `effectSpace`, `interactionSpace`, `interactionSS`: owner this roadmap (the open ones copy and cite it); `groupMean`, `withinSS`, `betweenSS`, the one-factor projection formula: owner GaussianLinearModels 4.1 (cited); Latin squares and orthogonality: owner MathematicalStatisticsFoundations 9.5 (R01).

Dependency check output: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators checked against the text: 0 of 16 (text not available; see below).
- Library declarations opened at the pin: 22 (7 Tau Ceti in `TauCeti/Probability/Distributions/`, 15 Mathlib), all present with the stated content and files; `fisherSnedecorMeasure` and `noncentralFMeasure` are the zero measure unless both degrees are positive, as the Conventions say.
- Cross-roadmap citations resolved on main: GaussianLinearModels 1.4, 2.2, 3.2 (`hasLaw_pi_norm_sq_starProjection_add_stdGaussian`), 3.6 (`hasLaw_noncentralF_variance_ratio`), 4.1, 4.4 (its first Check gives the same `9, 4, 1`); MathematicalStatisticsFoundations 9.5.
- Numbers recomputed with exact rationals: every Check and Example of Layers 1 to 5 (all agree).
- Elaboration of `Suggested.lean` at the pins: succeeds, 12 `sorry` warnings and nothing else; no `set_option`, single `import Mathlib` plus one Tau Ceti module.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions) on all 12 theorems: none closes; no padding found.
- Elaborated types of all 26 declarations compared with the README: binders reported as dropped (`Fintype`, `DecidableEq` on `factorSpace`, `additiveSpace`, `interactionSpace`) are not needed by those definitions' types or bodies; no hypothesis lost.
- Pull-request text against the head: title, counts (12 theorems, 14 definitions, 3 copied), targets and boundaries agree; no change outside the folder.

Source independence: 0 passages compared with 1 source (text not readable); largest share Oehlert, 16 of 16 locators; contents not compared with Oehlert: by the README's own locators Layers 1 to 3 all cite §8.6, Layer 4 §9.2.4 and Layer 5 §13.3.3 and §13.4, so the layers are not in one-to-one correspondence with its sections, and the order 1 → 2 → 3, 4, 5 is forced by the `*Needs:*` lines.

Research link: none found. The README cites one textbook (Oehlert 2000) and names no research result; it rests on GaussianLinearModels, and the open roadmaps RandomEffectsAndVarianceComponents, NestedAndSplitPlotDesigns and BlockDesignAnalysisAndOptimality cite Layers 1 to 3 (their READMEs).

## Not verifiable

- Oehlert, §8.6 pp. 179–181 (Display 8.3), §9.2.4 pp. 217–218, §13.3.3 pp. 327–328, §13.4 pp. 343–344: the sources service refused the URL given in the References (not shown to be an author's page) and found no other legal copy by author, title and year; no other place was tried.
- The wording comparison and the comparison with the table of contents, for the same reason.
- The public Lean repositories named under "Prior formal work" were not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the only source, Oehlert 2000, could not be read (sources service refused the URL in the README's References); all 16 locators, the wording and the arrangement are unchecked against it.
- Licence: the README links the book at a personal university page as "the author's edition"; the host could not be classified as the author's own page by the service.
- Scope: the single source is a textbook cited for balanced cases; 8 of 12 targets are marked "Proved here" (1.1–1.3, 2.1, 3.1, 3.2, 4.1, 4.2) and no research article is cited. Subject: classical analysis of variance.
- Reuse: README lines 587–607 name public formalisations with related declarations (google-deepmind/formal-papers `LatinSquare.IsLatinSquare`, `AreMutuallyOrthogonal`; facebookresearch/atlas-lean; StatLean); they were not opened to compare with `IsLatinSquare` and `AreOrthogonalSquares` here.
