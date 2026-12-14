# Review of AsymptoticExpansions (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 129 changed lines since `72435ad`. The change is two added sections, 4.1a (holomorphy of the Laplace integral, with its derivatives and the conjugation) and 13.6a (coefficient asymptotics of a meromorphic function), with the sentences of 4.4, the dependencies, the scope and the supplier contracts that refer to them; every statement and Check in it was recomputed, the derivation of 4.1a from the four Tau Ceti declarations was proved in a probe at the pins, and both readable sources were opened at their locators. No finding; one format note, not blocking; nothing is left for a human to decide.

## N01 — 13.6a has no Lean form, although 13.6 beside it has one

13.6 is stated in `Suggested.lean` (`tendsto_circleLaurentCoeff_sub`), and PositivityOfDirichletSeriesWithKernels 6.6 (b) is declared a corollary of 13.6a, so a signature would fix the reading of "polynomial of degree `m_i − 1`" and of the quantifier order (`M` after `r′`). The statement is writable at the pins: a version with a `Finset ℂ` of poles, `MeromorphicAt f w` with `meromorphicOrderAt f w < 0`, the coefficients `iteratedDeriv n f 0 / n!` and a family of `Polynomial ℂ` of `natDegree` equal to the pole order minus one elaborates against Mathlib alone. It would go at the end of the Layer 13 block; this is an offer, and the file's docstring already says that it is not exhaustive.

## Previous findings

- none: the previous review, of `382c87f`, had no finding. The 1174 lines changed in the folder since that head come from `main` (the several-variable sections of Layers 5 and 6 and others); against the merge base the pull request's own change is the same two sections.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a, holomorphy and derivative formula | `q = 1`, `c = 0`, `z = 2`, `k = 0, 1, 2`; `q = e^t`, `c = 1`; `q = 0` | `∫ t^k e^{−2t} dt = 1/2, 1/4, 1/4`; `(−1)^k (1/z)^{(k)}(2) = 1/2, 1/4, 1/4`. `q = e^t`: `Q = 1/(z−1)`, pole at `1`, half-plane sharp | formula with `(−1)^k` holds; without it `k = 1` gives `−1/4 ≠ 1/4` | none |
| 4.1a, derivation from the four Tau Ceti declarations | probe at the pins: hypothesis "`e^{−σt}q` integrable on `(0,∞)` for real `σ > c`" and `Q z = ∫` | elaborates with no `sorry`: `DifferentiableOn ℂ Q {c < Re}` and `HasLaplace ((−u)^k • q) z (iteratedDeriv k Q z)`; each step one application, as the text says | proved | none |
| 4.1a, conjugation | `q = e^{it}`, `z = 1`; `q = 1`, `z = 1 + i` | `Q(1) = 1/(1−i) = (1+i)/2`, `conj Q(1) = (1−i)/2 ≠ Q(1)`. Real case: `Q(1−i) = (1+i)/2 = conj Q(1+i)` | symmetry holds for real `q`, fails for `e^{it}`, as the Check says; `integral_laplace_conj` conjugates kernel and parameter | none |
| 4.1a, Mathlib's case `q ≥ 0` | `X t = −t`, `μ = q dt` on `(0, ∞)` | `complexMGF X μ z = ∫ e^{−zt} q dt`; `iteratedDeriv n = ∫ (−t)^n e^{−zt} q dt`; `integrableExpSet ⊇ (c, ∞)` | agrees with 4.1a; both Mathlib declarations exist at the pin with these statements | none |
| 4.1a against DLMF 1.14.18–1.14.19, 1.14.23 | DLMF hypothesis `|f(t)| ≤ M e^{αt}`, piecewise continuous | then `e^{−σt} f` integrable for `σ > α`: 4.1a applies with `c = α`. DLMF 1.14.23: `(−1)^n d^n/ds^n ℒf = ℒ(t^n f)` | same formula, README hypothesis weaker; locators correct | none |
| 4.4, "the holomorphy is that of 4.1a" | hypothesis of 2.4.2: `e^{−ct} q` integrable | `|e^{−σt} q| ≤ |e^{−ct} q|` on `t > 0` for `σ > c`, so 4.1a applies with the same `c`; differentiability of `q` not used | citation covers the use | none |
| 13.6a, Checks 1–3 | `(z−w)^{−1}`; `(z−w)^{−2}`; `1/(1−z) + 1/(2−z)` | `−w^{−1}(1−z/w)^{−1}`: `f_n = −w^{−n−1}`. `w^{−2}(1−z/w)^{−2}`: `f_n = (n+1) w^{−n−2}`. Third: `c_{i,1} = −1` at `1` and `2`, `f_n = 1 + 2^{−n−1}` | all three as stated, `M = 0` | none |
| 13.6a, degree of `Π_i` and the wrong variants | general term `c (z − w)^{−j}` | coefficient `(−1)^j c · C(n+j−1, j−1) w^{−n−j}`: degree `j − 1` in `n`; top term `j = m_i` has `c ≠ 0` | degree exactly `m_i − 1`; "constant" excluded by Check 2, `z_i^{n}` for `z_i^{−n}` by Check 1 with `|w| ≠ 1` | none |
| 13.6a, degenerate cases | `K = 0`; `r′` below a pole (`f = 1/(1−z)`, `r = 3`, `r′ = 1/2`); `r′` on a pole's circle | `K = 0`: Cauchy's estimate. `r′ = 1/2`: `f_n − 1 = 0 ≤ M 2^n`. All poles stay in the main term, so no `r′` is exceptional | true for every `r′ ∈ (0, r)`, `M` depending on `r′` | none |
| 13.6a against Flajolet–Sedgewick, Theorem IV.10 | source: meromorphic on `|z| ≤ R`, analytic on `|z| = R` and at `0`, error `O(R^{−n})` | README: open disc, every `r′ < r`. Take `R ∈ (max(r′, max|z_i|), r)`: `O(R^{−n}) ≤ O(r′^{−n})` | follows from the source's statement; degree clause identical; printed p. 258 | none |
| 13.6a, comparison with 13.6 | `f = 1/(1−z) + 1/(2−z)` | 13.6 at `r = 1`, `g = 1/(1−z)`: `f_n − 1 = 2^{−n−1} = o(1)`; 13.6a on `r > 2`: error `0` | the sentence comparing the two is right | none |
| 13.6a, statable at the pins | signature with `Finset ℂ`, `MeromorphicAt`, `meromorphicOrderAt`, `iteratedDeriv`, `Polynomial ℂ` | elaborates (`sorry` the only warning) | basis of N01 | offered |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 13 Dependencies (changed paragraph) | ZerosOfLFunctions §1.2 | yes, "1.2 Stirling on the sector", at this head and on `main` | yes: Stirling for `log Γ` on sectors, used by 13.5 | the citation itself is untouched |
| Scope, the boundary sentence (changed) | ZerosOfLFunctions; ContourIntegration | yes; `TauCeti.Contour.residue` and `TauCeti.Contour.exists_laurent_data_of_meromorphicAt` exist at the pin | yes | 4.1a and 13.6a themselves cite only Tau Ceti and Mathlib |

- Source locators checked against the text: 4 (DLMF 1.14.18, 1.14.19, 1.14.23; Flajolet–Sedgewick Theorem IV.10 with its printed page 258 and the first proof). The seeded sample falls in the change at 4.1a only.
- Library declarations opened at the pins: `TauCeti.HasLaplace`, `TauCeti.HasLaplace.integrableOn_of_re_le`, `TauCeti.differentiableOn_of_hasLaplace_re_gt`, `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv`, `TauCeti.integral_laplace_conj` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`; no `CompleteSpace` binder on the three vector-valued ones); the three of `TauCeti/Analysis/LaplaceTransform/Truncated.lean`; `TauCeti.Contour.exists_laurent_data_of_meromorphicAt` (`TauCeti/Analysis/Contour/MeromorphicLaurent.lean`); `TauCeti.circleLaurentCoeff`; Mathlib `norm_cauchyPowerSeries_le`, `deriv_zpow`, `ProbabilityTheory.differentiableOn_complexMGF`, `ProbabilityTheory.iteratedDeriv_complexMGF`. Every contract description agrees with the declaration.
- Cross-roadmap citations resolved: PositivityOfDirichletSeriesWithKernels 6.1 and 6.6 cite §4.1a and §13.6a for what those sections state; AnalyticCombinatoricsSingularityAnalysis (on `main`) says it does not restate Theorem IV.10 and hands the pole case to §13.6 here, so 13.6a has no second owner; LaplaceTransformConditionalConvergenceAndAbscissae (open) treats conditional convergence and leaves absolutely convergent integrals to this roadmap.
- Record: against the merge base the head adds two headings (4.1a, 13.6a) and removes no layer, item, id or heading; `Suggested.lean` is unchanged.
- Dependency check output: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` exits 0 with 48 `sorry` warnings and no other warning or error. No declaration is added or changed, so the comparison of elaborated types with the README has nothing new to compare.
- Pull request text: the description says PositivityOfDirichletSeriesWithKernels "gains a supplier contract with AsymptoticExpansions, for two sections added there: §4.1a … and §13.6a", which is the whole change of this folder; its list of shared folders names the other open pull request that changes this roadmap, and the two merge cleanly. Every file the pull request changes lies in a roadmap folder it owns. The one id two open pull requests both add lies in AutomorphicLFunctionsAndLocalFactors and is left to that folder's review.

Overlap check: read SpecialFunctionsParabolicCylinder, SpecialFunctionsAiry, SpecialFunctionsBessel (main), LaplaceTransformConditionalConvergenceAndAbscissae and TurningPointsAndUniformAiryExpansions (open), and AnalyticCombinatoricsSingularityAnalysis (main) for 13.6a; nothing shared. The holomorphy of the absolutely convergent Laplace integral is Tau Ceti's, cited by 4.1a; the meromorphic coefficient theorem is owned here.

Source independence: changed passages only; 5 passages (the statements of 4.1a and 13.6a, the route of 13.6a, the two contract entries) compared with 4 texts (DLMF §1.14(iii), Flajolet–Sedgewick §IV.5.2, the docstrings of the Tau Ceti Laplace file and of Mathlib's `ComplexMGF.lean`), none shared; largest share DLMF Chapter 2; arrangement not compared, since no layer is added, removed or reordered. Widder (1941) could not be read.

Research link: Watson's lemma, Laplace's method and Darboux's method (Olver 1974; Wong 1989; DLMF Chapter 2) are consumed by the special-function roadmaps; 4.1a (Widder 1941) and 13.6a (Flajolet–Sedgewick 2009, Theorem IV.10) are used by PositivityOfDirichletSeriesWithKernels 6.1 and 6.6. Rests on the README's references and consumers and on the Flajolet–Sedgewick text.

## Not verifiable

- Widder (1941), Chapter II, cited by 4.1a and scope item 4: no legal copy was found. The statement was checked by computation, against DLMF 1.14.18–1.14.23 and against the Tau Ceti proof at the pin.

Automatic checks set aside as false positives: the TeX scan reports sub- and superscripts in three display formulas of 5.9 and 6.4; each stands in a fenced code block indented under a list item, which is where a formula belongs, and the scan does not recognise a fence that is not at the margin.

## Source issues

- none

## For the human reviewers

- none
