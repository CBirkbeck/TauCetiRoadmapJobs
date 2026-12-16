# Review of AsymptoticExpansions (pull request #6706 at bc395f8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 129 changed lines since `2eed295`. The change adds two sections: 4.1a (holomorphy of the Laplace integral, its derivatives and the conjugation symmetry) and 13.6a (coefficient asymptotics of a function meromorphic on a disc). It also edits the sentences of 4.4, the dependencies, the completion list, the scope boundary and the supplier contracts that refer to them. Every statement and Check in the change was recomputed. The derivation of 4.1a from the four Tau Ceti lemmas it names was compiled at the pins, and DLMF §1.14(iii) and Flajolet–Sedgewick Theorem IV.10 were read at their locators. There is no finding and one format note, which does not block; nothing is left for a human to decide.

## N01 — 13.6a has no Lean form, although it can be stated at the pins and 13.6 beside it has one

This repeats the earlier offer, which the head has not taken up. A signature would settle how the clause "polynomial of degree `m_i − 1`" is read, and the order of the quantifiers (`M` is chosen after `r′`, the `Π_i` before both). The statement elaborates against Mathlib alone: a `Finset ℂ` of poles, `MeromorphicAt f w` with `meromorphicOrderAt f w < 0`, coefficients `iteratedDeriv n f 0 / n!`, and a family of `Polynomial ℂ` whose `natDegree` is the pole order minus one. It would go after `tendsto_circleLaurentCoeff_sub`. This is an offer only: the file's docstring says it is not exhaustive, and 13.6a is not among the headline theorems of the overview.

## Previous findings

- The previous review, of the same text at another head, had no finding. Its one format note (13.6a has no Lean form) is not taken up and is repeated above as N01. This pull request's version of the folder is identical, line for line, to the one that review read.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a, holomorphy and the derivative formula | `q = 1`, `c = 0`, `z = 2`, `k = 0, 1, 2, 3` | `∫ t^k e^{−2t} dt = 1/2, 1/4, 1/4, 3/8`; `(−1)^k (1/z)^{(k)}(2) = 1/2, 1/4, 1/4, 3/8`; without `(−1)^k`, `k = 1` gives `−1/4` | holds; the Check's negative control is right | none |
| 4.1a, sharpness of the half-plane | `q = e^t`, `c = 1` | `Q(z) = 1/(z − 1)`: pole at `z = 1`, holomorphic exactly on `Re z > 1` | consistent, half-plane not improvable | none |
| 4.1a, derivation from Tau Ceti | compiled at the pins: the hypothesis "`e^{−σt} q` integrable on `(0,∞)` for real `σ > c`", `Q z = ∫` | `DifferentiableOn ℂ Q {c < Re}` and `HasLaplace ((−u)^k • q) z (iteratedDeriv k Q z)` close with no `sorry`; one application each | the route is correct as written | none |
| 4.1a, conjugation (Check 2) | `q = e^{it}`, `z = 1`; `q = 1`, `z = 1 + i` | `Q(1) = 1/(1 − i) = (1+i)/2`, `conj Q(1) = (1−i)/2 ≠ Q(1)`; for `q = 1`: `Q(1−i) = (1+i)/2 = conj Q(1+i)` | holds for real `q`, fails for `e^{it}`, as stated | none |
| 4.1a, "Mathlib has the case `q ≥ 0`" | `X t = −t`, `μ = q dt` on `(0,∞)` | `complexMGF X μ z = ∫ e^{−zt} q`; `integrableExpSet ⊇ (c,∞)`, which is open, so lies in the interior; `iteratedDeriv n = ∫ (−t)^n e^{−zt} q` | agrees with 4.1a | none |
| 4.1a against DLMF 1.14.18, 1.14.19, 1.14.23 | `|f| ≤ M e^{αt}`, piecewise continuous | then `e^{−σt} f` is integrable for every `σ > α`, so 4.1a applies with `c = α`; 1.14.23 says `(−1)^n d^n ℒf/ds^n = ℒ(t^n f)` | locators right; README hypothesis weaker than DLMF's | none |
| 4.4, "the holomorphy is that of 4.1a" | the hypothesis of 2.4.2: `e^{−ct} q` integrable | `|e^{−σt} q| ≤ |e^{−ct} q|` for `t > 0`, `σ > c`, so 4.1a applies with the same `c`; differentiability of `q` unused | covers the use; the statement of 4.4 is unchanged | none |
| Truncated-kernel contract: "case of bounded `q`, `c = 0` of 4.1a" | `|q| ≤ M`, measurable | `e^{−σt} q` is integrable for `σ > 0`; 4.1a gives holomorphy on `Re z > 0`; the integral over `Ici 0` equals the one over `Ioi 0` | true | none |
| 13.6a, Checks 1–2 | `(z − w)^{−1}`, `(z − w)^{−2}` | `−w^{−1}(1 − z/w)^{−1}` gives `f_n = −w^{−n−1}`; `w^{−2}(1 − z/w)^{−2}` gives `f_n = (n+1) w^{−n−2}`; `f = g`, so `M = 0` | as stated | none |
| 13.6a, Check 3 | `1/(1−z) + 1/(2−z)`, `r > 2` | principal parts `−1/(z−1)`, `−1/(z−2)`, so `c_{i,1} = −1`; `Π_1 = 1`, `Π_2 = 1/2`; `f_n = 1 + 2^{−n−1}`; 13.6 at `r = 1` gives `f_n − 1 = 2^{−n−1} = o(1)` | as stated | none |
| 13.6a, degree of `Π_i` | term `c (z − w)^{−j}` | coefficient of `z^n`: `(−1)^j c C(n+j−1, j−1) w^{−n−j}`, of degree `j − 1` in `n`; the top term `j = m_i` has `c ≠ 0` | degree exactly `m_i − 1` | none |
| 13.6a, degenerate `r′` and `K` | `f = 1/(1−z)`, `r = 3`, `r′ = 1/2`; `K = 0` | `f_n − Π(n) = 1 − 1 = 0 ≤ M 2^n`; with `K = 0` the statement is Cauchy's estimate | holds for every `r′ ∈ (0, r)` | none |
| 13.6a against Flajolet–Sedgewick Theorem IV.10 | source: meromorphic on `|z| ≤ R`, analytic on `|z| = R` and at `0`, error `O(R^{−n})` | given `r′ < r`, choose `R` with `max(r′, max|z_i|) < R < r`; then `O(R^{−n}) ⊆ O(r′^{−n})`; `Π_i` fixed by the principal parts | follows; degree clause identical; printed p. 258 | none |
| 13.6a, its comparison with 13.6 | `d = min|z_i|`, `g` the sum of the principal parts | `g` is holomorphic on `|z| < d`, and `f − g` is continuous on `|z| ≤ d`, so 13.6 gives `o(d^{−n})` | the sentence is right | none |
| 13.6a, statable at the pins (N01) | signature with `Finset ℂ`, `MeromorphicAt`, `meromorphicOrderAt`, `iteratedDeriv`, `Polynomial ℂ` | elaborates with `sorry` as the only warning | basis of N01 | offered |
| Headline: Watson's lemma (4.2), beside 4.1a | `q = (1 + t)^{−1}`, `x = 10` | `e^{10} E₁(10) ≈ 0.091563`; five terms `0.1 − 0.01 + 0.002 − 0.0006 + 0.00024 = 0.09164`; the error `7.7·10^{−5}` is below the next term `1.2·10^{−4}` | consistent; 4.1a gives holomorphy on `Re z > 0` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 13 Dependencies (changed paragraph) | ZerosOfLFunctions §1.2 | yes, "1.2 Stirling on the sector", on `main` | yes: Stirling for `log Γ` on sectors, for 13.5 | the citation is untouched |
| Scope, the boundary sentence (changed) | ZerosOfLFunctions; ContourIntegration | yes, both on `main` (ContourIntegration under `Completed/`) | yes | 4.1a and 13.6a cite only Tau Ceti and Mathlib |
| Contract "From ContourIntegration" (line added for 13.6a) | ContourIntegration, `TauCeti.Contour.exists_laurent_data_of_meromorphicAt` | yes: the roadmap treats principal parts through `meromorphicOrderAt`; the declaration is in `TauCeti/Analysis/Contour/MeromorphicLaurent.lean` | yes: the finite principal part with an analytic remainder | none |

- Source locators checked against the text: 4 (DLMF 1.14.18, 1.14.19 and 1.14.23, read in the extraction from the DLMF page for §1.14; Flajolet–Sedgewick Theorem IV.10 with printed page 258 and proof (i), read in the text from Flajolet's own page, lines 13485–13518 of its extraction). Of the seeded sample only 13.6a falls in the change. 4.5 cites 4.4, whose statement is unchanged, so it is unaffected.
- Library declarations opened at the pins. Tau Ceti `TauCeti/Analysis/LaplaceTransform/Basic.lean`: `HasLaplace` (l. 94), `HasLaplace.integrableOn_of_re_le` (l. 434), `differentiableOn_of_hasLaplace_re_gt` (l. 564), `hasLaplace_neg_pow_smul_iteratedDeriv` (l. 573), `integral_laplace_conj` (l. 305); all need only `NormedSpace ℂ E` and no completeness. `Truncated.lean` l. 57, 117, 166. `TauCeti/Analysis/Contour/MeromorphicLaurent.lean` l. 280. `circleLaurentCoeff` (`Laurent/Basic.lean` l. 48). Mathlib: `complexMGF` (`ComplexMGF.lean` l. 72), `differentiableOn_complexMGF` (l. 177), `iteratedDeriv_complexMGF` (l. 223), `integrableExpSet` (`IntegrableExpMul.lean` l. 114), `norm_cauchyPowerSeries_le` (`CircleIntegral.lean` l. 653), `deriv_zpow` (`Deriv/ZPow.lean` l. 82). Every contract description agrees with its declaration.
- Ownership. The holomorphy of the absolutely convergent transform has no other roadmap owner. LaplaceTransformConditionalConvergenceAndAbscissae (main) owns only the improper transform and calls the absolute version Tau Ceti's. ArithmeticDirichletSeriesPartII §0.1 owns `HasLaplace` with its algebraic API, not holomorphy. AbelianAndTauberianTheoremsForLaplaceIntegrals (main) and two open pull requests cite the Tau Ceti lemma directly. On `main`, the holomorphy on `Re z > c` was already a clause of this roadmap's 4.4. 4.1a states that clause on its own, in the generality Tau Ceti proves, and names the declarations: a completed item that keeps its statement and gives no second owner. Theorem IV.10 is declined by AnalyticCombinatoricsSingularityAnalysis (main, its "Not owned here"), which hands the pole case to 13.6 here.
- Consumers: PositivityOfDirichletSeriesWithKernels 6.1 and 6.6, at the head of the open pull request that this one is split from, cite §4.1a and §13.6a for what those sections state. That pull request carries this folder's README identically, and the other open pull request that touches the folder leaves the README as on `main`, so neither conflicts with this one here.
- Record: against the merge base the head removes no layer, item, id or heading and adds two headings. The 14 deleted lines are a route sentence of 4.4, its `*Needs:*` line, a dependency line, two completion items, the boundary sentence and one contract sentence, each rewritten. `Suggested.lean` is unchanged, and the folder on current `main` equals the merge base.
- Dependency check output: `depcheck: 37 roadmaps, 145 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` exits 0 with 48 `sorry` warnings and no other diagnostic. No declaration is added or changed (the Lean file is identical to the merge base), so the elaborated types of its 64 declarations were not rechecked one by one. Probes: the 4.1a derivation, with the conjugation, elaborates with no `sorry`; the 13.6a signature elaborates.
- Pull request text: "Two sections each in AsymptoticExpansions (holomorphy of the Laplace integral; the meromorphic case)" is the whole change of this folder. "Every citation resolves on main or in this part" holds for it. No file outside the pull request's own folders changes.

Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae, SpecialFunctionsParabolicCylinder and SpecialFunctionsAiry (main, by vocabulary); SpecialFunctionsBessel, SpecialFunctionsGamma and SpecialFunctionsStruve (touched by an open metadata pull request); TurningPointsAndUniformAiryExpansions (main); and PositivityOfDirichletSeriesWithKernels (open), plus AnalyticCombinatoricsSingularityAnalysis and ArithmeticDirichletSeriesPartII for the two new objects. Nothing is shared. The half-plane holomorphy of the absolute transform and Theorem IV.10 are owned here; the improper transform is LaplaceTransformConditionalConvergenceAndAbscissae's.

Source independence: changed passages only. 6 passages (the statements of 4.1a and 13.6a, the route of 13.6a, the "Tau Ceti proves" paragraph of 4.1a, and the two added contract entries) were compared with 4 texts: DLMF §1.14(iii), Flajolet–Sedgewick §IV.5.2 with its proof (i), and the docstrings of Tau Ceti's `LaplaceTransform/Basic.lean` and of Mathlib's `ComplexMGF.lean`. No wording is shared beyond phrases the mathematics forces. The largest share of the README's locators is DLMF Chapter 2, about 103 of 174 source mentions. The arrangement was not compared, since the change adds, removes or reorders no layer. Widder (1941) could not be read.

Research link: 4.1a is the analyticity of the Laplace integral (Widder 1941; DLMF §1.14(iii)), and 13.6a the meromorphic coefficient theorem of analytic combinatorics (Flajolet–Sedgewick 2009, Theorem IV.10). PositivityOfDirichletSeriesWithKernels 6.1 and 6.6, in the open Riemann-hypothesis family, are their corollaries. This rests on the README's references and that roadmap's README at its open head.

## Not verifiable

- Widder (1941), Chapter II, cited by 4.1a and by item 4 of the completion list: the sources service found no legal copy. The statement was checked instead by computation, against DLMF 1.14.18–1.14.23, and against the Tau Ceti proof at the pin.

Automatic checks set aside as false positives: the scan for TeX syntax reports sub- and superscripts in three display formulas of 5.9 and 6.4 (untouched text). Each stands in a fenced code block indented under a list item, and the scan does not recognise a fence that is not at the margin.

## Source issues

- none

## For the human reviewers

- none
