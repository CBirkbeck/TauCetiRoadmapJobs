# Review of TwoWayAnovaAndBalancedDesigns (pull request #4347 at 12135b0)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (ownership of the notions of Latin square and of orthogonal Latin squares) is repaired by handing the notions to MathematicalStatisticsFoundations, 9.5, with a supplier contract, and the three small corrections are applied; no new problem was found in the 84 changed lines. There are no findings, no small corrections and one format note. Neither cited source (Oehlert 2000, Tukey 1949) could be read through a legal channel, so no locator is verified against the text; that, the single-textbook sourcing and the scope are left to the human reviewers.

## N01 — The proportional-frequency criterion of 1.1 still has no reference beyond the textbook

The new reference to Tukey (1949) covers the origin of the statistic of Layer 4. The criterion of 1.1 remains "Proved here" with a textbook cited for the balanced case only; a monograph locator for proportional frequencies, if the author has one to hand, would let a reader compare the statement. The route is complete without it.

## Previous findings

- R01 — repaired: "The notions of a Latin square and of orthogonal Latin squares belong to MathematicalStatisticsFoundations, 9.5"; `IsLatinSquare` and `AreOrthogonalSquares` are out of the owned list, and a `### From TauCetiRoadmap.MathematicalStatisticsFoundations` contract is added.
- C01 (small correction) — repaired: the `*Needs:*` line of 1.2 now lists "GaussianLinearModels, 4.1 (first target)"; the dated parenthesis is gone and the supplier contract states the target.
- C02 (small correction) — repaired: the Summary bullet now reads "with `a, b ≥ 2` (for a main effect, at least two levels of that factor) and `n > ab`", as 3.3 and 3.4 assume.
- C03 (small correction) — repaired: "the denominator of the statistic is `0/0`".
- N01 (format note) — partly taken up: Tukey (1949) is added to the References; see N01 above for the remainder.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 route, new citation of GaussianLinearModels 4.1 (first target) | text of 4.1 on main; a layout with an empty group | 4.1: subspace of dimension `k` = number of nonempty groups, `(P_L y)ᵢ = groupMean g y (g i)`; contract here says the same; no cycle (4.1 needs nothing of this roadmap) | agrees | none |
| Summary, interaction bullet (3.3, 3.4) | `a = 1`; `a ≥ 2, b = 1` | `a = 1`: interaction degree `0`, row statistic `0/0`, now excluded; `b = 1`, `a ≥ 2`: row `F` on `(a − 1, n − a)`, allowed by 3.4 (`a ≥ 2`, `n > ab`) | agrees with 3.3, 3.4 | none |
| 4.2, second Check | `y = [[1, 2], [3, 6]]`, `ν = 1` | mean `3`, `â = ∓3/2`, `b̂ = ∓1`; `R = 4·(1/2)² = 1`; `⟪w, y⟫ = (3/2)(1 − 2 − 3 + 6) = 3`, `‖w‖² = (9/2)·2 = 9`, `tukeySS = 9/9 = 1`; denominator `(1 − 1)/(1 − 1) = 0/0` | holds as reworded | none |
| 5.1 definitions against the contract's wording ("each symbol once in every row and column; each pair in exactly one cell") | `ZMod 3`: `i + j`, `i + 2j`; `(i, j) ↦ i`; `i + j` with itself | rows and columns of `i + j` bijective; `(i, j) ↦ i` has constant rows, not Latin (as the Check of 9.5); `(i + j, i + 2j)` has determinant `1`, bijective; `(L, L)` hits 3 of 9 pairs, not orthogonal | definitions are the standard notions of 9.5 on `R × C` | none |
| Scope: ownership after the change | owned list at this head; 9.5 and scope list of MathematicalStatisticsFoundations on main | owned: nine definitions, none of them the two Latin-square notions; 9.5 item "Latin squares of order `s` and their orthogonality" exists on main, with no Lean declaration of either name there | single owner | none |

The rows of the previous review for the untouched statements (1.1, 1.3, 2.1, 2.2, 3.1, 3.2, 4.1, the statement of 4.2, the statement of 5.1, the examples of Layers 2 and 3) stand as in the previous review, of `53224d8`.

Overlap check: read NestedAndSplitPlotDesigns, RandomEffectsAndVarianceComponents, AnalysisOfCovariance, BlockDesignAnalysisAndOptimality, WilksLambdaAndMANOVA (open, as in the previous review; the change touches none of the objects they share), GaussianLinearModels, MathematicalStatisticsFoundations, StandardDistributions (main); `groupMean`, `withinSS`, `betweenSS` and the one-factor projection formula: owner GaussianLinearModels 4.1 (cited); Latin squares and their orthogonality: owner MathematicalStatisticsFoundations 9.5 (now cited); factor, effect and interaction spaces, `interactionSS`, `tukeySS`, `squaresResidualSS`: owner this roadmap.

Dependency check output: `depcheck: 50 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers named in the changed lines are on main.

- Source locators checked against the text: 0 (neither text readable; see below). The change adds one reference (Tukey 1949) and no new locator into Oehlert.
- Cross-roadmap citations resolved on main for the changed passages: GaussianLinearModels 4.1 (first target, README of that roadmap, the bullet "The vectors constant on groups form a subspace `L` of dimension `k`"); MathematicalStatisticsFoundations 9.5 (item on Latin squares, its Check, and the scope list).
- Elaboration of `Suggested.lean` at the pins (file unchanged since `53224d8`): succeeds, 12 `sorry` warnings and nothing else; `import Mathlib` plus one Tau Ceti module; no `set_option`.
- Automatic checks at this head: all passed; nothing set aside.
- Pull-request text against the head: the Boundaries paragraph names MathematicalStatisticsFoundations 9.5 as owner of the notions and the 4.1 projection formula as used; the Sources paragraph lists Tukey (1949) as not read; counts (12 theorems, 14 definitions, 3 copied) agree; no change outside the folder.
- Changes outside the folder: none.

Source independence: changed passages only; 0 passages compared with 2 sources (neither text readable); largest share Oehlert, 16 of 16 locators; contents not compared with Oehlert; the diff adds, removes and reorders no layer, so the arrangement is as in the previous review (Layers 1 to 3 all cite §8.6, Layer 4 §9.2.4, Layer 5 §13.3.3 and §13.4: not one to one).

Research link: none found beyond the origin of one statistic. The README cites one textbook (Oehlert 2000) and Tukey (1949) for the statistic of Layer 4; it rests on GaussianLinearModels, and the open roadmaps RandomEffectsAndVarianceComponents, NestedAndSplitPlotDesigns and BlockDesignAnalysisAndOptimality cite Layers 1 to 3 (README and their READMEs).

## Not verifiable

- Tukey, Biometrics 5 (1949), 232–242: the DOI resolves to a paywalled page and the sources service found no legal copy; the new sentence of 4.2 that the statistic was introduced there for one observation per cell, and the bibliographic data, were not checked against the text (the description says the author did not read it either).
- Oehlert, §8.6 pp. 179–181, §9.2.4 pp. 217–218, §13.3.3 pp. 327–328, §13.4 pp. 343–344: the sources service again found no legal copy by author, title and year; as in the previous review.
- The wording comparison for the changed passages against these two texts, for the same reason.

## Source issues

- none

## For the human reviewers

- Not tested: the main source, Oehlert 2000, could not be read (the sources service finds no copy it accepts); all 16 locators, the wording and the arrangement are unchecked against it. Tukey (1949), added at this head, is paywalled and unread.
- Licence: the README links the book at a personal university page as "the author's edition"; the host could not be classified as the author's own page by the service.
- Scope: one textbook cited for balanced cases plus Tukey (1949) for the origin of one statistic; 8 of 12 targets are marked "Proved here" (1.1–1.3, 2.1, 3.1, 3.2, 4.1, 4.2). Subject: classical analysis of variance.
- Reuse: the README's "Prior formal work" names public formalisations with related declarations (google-deepmind/formal-papers `LatinSquare.IsLatinSquare`, `AreMutuallyOrthogonal`; facebookresearch/atlas-lean; StatLean); they were not opened to compare with `IsLatinSquare` and `AreOrthogonalSquares` here.
