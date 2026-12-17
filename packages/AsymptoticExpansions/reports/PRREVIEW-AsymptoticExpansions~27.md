# Review of AsymptoticExpansions (pull request #6706 at f51d636)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 129 changed lines since `2eed295`. The change adds 4.1a (holomorphy of the Laplace integral, its derivatives, the conjugation symmetry) and 13.6a (coefficient asymptotics of a function meromorphic on a disc), and rewrites the sentences of 4.4, the dependencies, the completion list, the scope boundary and the supplier contracts that refer to them. Every statement and Check of the change was recomputed, the derivation of 4.1a from the Tau Ceti lemmas it names was compiled at the pins, and DLMF §1.14(iii) and Flajolet–Sedgewick Theorem IV.10 were read at their locators. There is no finding; one format note, not blocking; nothing is left for a human to decide.

## N01 — 13.6a has no Lean form, although it is statable at the pins and 13.6 beside it has one

An offer, repeated from the earlier review. A signature would fix how "polynomial of degree `m_i − 1`" is read and the order of the quantifiers (the `Π_i` are chosen first, `M` after `r′`). It elaborates against Mathlib alone: a `Finset ℂ` of poles with `MeromorphicAt f w` and `meromorphicOrderAt f w < 0`, coefficients `iteratedDeriv n f 0 / n!`, a family of `Polynomial ℂ` with `natDegree` the pole order minus one. It would stand after `tendsto_circleLaurentCoeff_sub`. The file's docstring says it is not exhaustive and 13.6a is not a headline of the overview, so nothing is required.

## Previous findings

- The previous review had no finding. Its one format note (13.6a has no Lean form) is not taken up and is repeated as N01. The folder is unchanged, line for line, since the head that review read.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a, derivative formula and sign | `q = 1`, `c = 0`, `z = 2`, `k = 0..3` | `∫ t^k e^{−2t} dt = 1/2, 1/4, 1/4, 3/8`; `(−1)^k (1/z)^{(k)}(2) = 1/2, 1/4, 1/4, 3/8`; without the sign, `k = 1` gives `−1/4` | holds; Check 1 right | none |
| 4.1a, half-plane | `q = e^t`, `c = 1` | `Q = 1/(z − 1)`, pole at `1`; holomorphic exactly on `Re z > 1` | consistent | none |
| 4.1a, route through Tau Ceti | compiled: hypothesis "`e^{−σt} q` integrable on `(0,∞)` for real `σ > c`", `Q z = ∫` | `DifferentiableOn ℂ Q {c < Re}` and `HasLaplace ((−u)^k • q) z (iteratedDeriv k Q z)` proved with no `sorry`, each lemma applied once | route correct as written | none |
| 4.1a, conjugation (Check 2) | `q = e^{it}`, `z = 1`; `q = 1`, `z = 1 + i` | `Q(1) = (1+i)/2`, `conj Q(1) = (1−i)/2`, differ; for `q = 1`: `Q(1−i) = (1+i)/2 = conj Q(1+i)` | as stated | none |
| 4.1a, "Mathlib has the case `q ≥ 0`" | `X t = −t`, `μ = q dt` on `(0,∞)` | `complexMGF X μ z = ∫ e^{−zt} q`; `integrableExpSet ⊇ (c,∞)`, open; `iteratedDeriv n = ∫ (−t)^n e^{−zt} q` | agrees | none |
| 4.1a against DLMF 1.14.18–19, 1.14.23 | `\|f\| ≤ M e^{αt}`, piecewise continuous | `e^{−σt} f` integrable for `σ > α`, so 4.1a applies with `c = α`; 1.14.23: `(−1)^n d^n ℒf/ds^n = ℒ(t^n f)` | locators right; README hypothesis weaker | none |
| 4.4, "the holomorphy is that of 4.1a" | hypothesis of 2.4.2: `e^{−ct} q` integrable | `\|e^{−σt} q\| ≤ \|e^{−ct} q\|` for `t > 0`, `σ > c`; 4.1a applies with the same `c` | covers the use; 4.4's statement unchanged | none |
| Contract: bounded `q`, `c = 0` is a case of 4.1a | `\|q\| ≤ M`, measurable | `e^{−σt} q` integrable for `σ > 0`; `∫_{Ici 0} = ∫_{Ioi 0}` | true | none |
| 13.6a, Checks 1–2 | `(z−w)^{−1}`, `(z−w)^{−2}` | `−w^{−1}(1−z/w)^{−1}`: `f_n = −w^{−n−1}`; `w^{−2}(1−z/w)^{−2}`: `f_n = (n+1) w^{−n−2}`; `f = g`, `M = 0` | as stated | none |
| 13.6a, Check 3 | `1/(1−z) + 1/(2−z)`, `r > 2` | principal parts `−1/(z−1)`, `−1/(z−2)`; `Π_1 = 1`, `Π_2 = 1/2`; `f_n = 1 + 2^{−n−1}`; 13.6 at `r = 1`: `f_n − 1 = 2^{−n−1} = o(1)` | as stated; agrees with Check 2 of 13.6 | none |
| 13.6a, degree of `Π_i` | term `c (z−w)^{−j}` | coefficient of `z^n`: `(−1)^j c C(n+j−1, j−1) w^{−n−j}`, degree `j − 1` in `n`; top `j = m_i` has `c ≠ 0` | degree exactly `m_i − 1` | none |
| 13.6a, degenerate cases | `f = 1/(1−z)`, `r = 3`, `r′ = 1/2`; `K = 0` | `f_n − Π(n) = 0 ≤ M 2^n`; `K = 0` is Cauchy's estimate | holds | none |
| 13.6a against Flajolet–Sedgewick IV.10 | source: meromorphic on `\|z\| ≤ R`, analytic on `\|z\| = R` and at `0`, error `O(R^{−n})` | given `r′ < r` take `max(r′, max\|z_i\|) < R < r`; `O(R^{−n}) ⊆ O(r′^{−n})` | follows; degree clause the same; printed p. 258 | none |
| 13.6a, comparison with 13.6 | `d = min\|z_i\|`, `g` the principal parts | `f − g` continuous on `\|z\| ≤ d`, so 13.6 gives `o(d^{−n})` | sentence right | none |
| 13.6a statable (N01) | signature over `Finset ℂ`, `meromorphicOrderAt`, `Polynomial ℂ` | elaborates, `sorry` the only warning | basis of N01 | offered |
| Headline beside the change: Watson's lemma 4.2 | `q = (1+t)^{−1}`, `x = 10` | `e^{10} E₁(10) ≈ 0.091563`; five terms `0.09164`; error `7.7·10^{−5}` below next term `1.2·10^{−4}` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 13 Dependencies (changed paragraph) | ZerosOfLFunctions §1.2 | yes, on `main` | yes: Stirling on sectors, for 13.5 | citation itself untouched |
| Scope, boundary sentence (changed) | ZerosOfLFunctions; ContourIntegration | yes, both on `main` | yes | 4.1a and 13.6a cite only Tau Ceti and Mathlib |
| Contract "From ContourIntegration" (line added for 13.6a) | ContourIntegration, `TauCeti.Contour.exists_laurent_data_of_meromorphicAt` | yes, `TauCeti/Analysis/Contour/MeromorphicLaurent.lean` | yes: finite principal part with analytic remainder near the point | none |

- Source locators checked against the text: 4 (DLMF 1.14.18, 1.14.19, 1.14.23, dlmf114 lines 899–971 and 1129–1131; Flajolet–Sedgewick Theorem IV.10 and proof (i), flajolet-sedgewick lines 13485–13518, printed page 258). Of the seeded sample only 4.1a lies in the change; 13.6 is untouched and was read as the context of 13.6a (its second Check agrees with Check 3 of 13.6a).
- Library declarations opened at the pins: Tau Ceti `HasLaplace`, `HasLaplace.integrableOn_of_re_le`, `differentiableOn_of_hasLaplace_re_gt`, `hasLaplace_neg_pow_smul_iteratedDeriv`, `integral_laplace_conj` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`; `NormedSpace ℂ E`, no completeness); the three of `Truncated.lean`; `Contour.exists_laurent_data_of_meromorphicAt`. Mathlib `complexMGF`, `differentiableOn_complexMGF`, `iteratedDeriv_complexMGF`, `norm_cauchyPowerSeries_le`, `deriv_zpow`. Each contract description agrees with its declaration.
- Ownership: AnalyticCombinatoricsSingularityAnalysis (main) says Theorem IV.10 is "not restated" there and points its pole case to §13.6 here; LaplaceTransformConditionalConvergenceAndAbscissae (main) owns the improper transform and takes the absolutely convergent one from Tau Ceti. On `main` the holomorphy on `Re z > c` was already a clause of 4.4 here; 4.1a states it on its own and names the declarations.
- Consumers: PositivityOfDirichletSeriesWithKernels 6.1 and 6.6, at the head of the open pull request this one is split from, cite §4.1a and §13.6a for what they state. That pull request's copy of this folder is identical to this head; the other open pull request touching the folder merges cleanly.
- Record: against the merge base no layer, item, id or heading is removed; two headings are added; `Suggested.lean` is unchanged; the folder on current `main` equals the merge base.
- Dependency check output: `depcheck: 38 roadmaps, 145 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` exits 0, 48 `sorry` warnings and the output of its `#check` lines, nothing else. No declaration is added or changed, so the 64 elaborated types were not compared again one by one. No `set_option`, no sorry'd data.
- Pull request text: "Two sections each in AsymptoticExpansions (holomorphy of the Laplace integral; the meromorphic case)" is this folder's whole change; no supplier is added or dropped for it; nothing outside the pull request's own folders changes.

Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae, AnalyticCombinatoricsSingularityAnalysis and TurningPointsAndUniformAiryExpansions (main) and PositivityOfDirichletSeriesWithKernels (open); SpecialFunctionsParabolicCylinder, SpecialFunctionsAiry, SpecialFunctionsBessel, SpecialFunctionsGamma and SpecialFunctionsStruve are touched by the open pull request in their metadata only and state neither new object; nothing shared. The half-plane holomorphy of the absolutely convergent transform and Theorem IV.10 are owned here.

Source independence: changed passages only; 6 passages (the statements of 4.1a and 13.6a, the route of 13.6a, the "Tau Ceti proves" paragraph, the two added contract entries) compared with 4 texts (DLMF §1.14(iii), Flajolet–Sedgewick §IV.5.2 with proof (i), the docstrings of Tau Ceti's `LaplaceTransform/Basic.lean` and Mathlib's `ComplexMGF.lean`), none shared beyond what the mathematics forces; largest share DLMF Chapter 2, 74 of 88 DLMF locator mentions and most of all locators; contents not compared, since the change adds, removes or reorders no layer. Widder (1941) could not be read.

Research link: 4.1a is the analyticity of the Laplace integral (Widder 1941; DLMF §1.14(iii)); 13.6a is the meromorphic coefficient theorem of Flajolet–Sedgewick (2009), Theorem IV.10. PositivityOfDirichletSeriesWithKernels 6.1 and 6.6, in the open Riemann-hypothesis family, are their corollaries. Rests on the README's references and that roadmap's README at its open head.

## Not verifiable

- Widder (1941), Chapter II, cited by 4.1a and item 4 of the completion list: the sources service found no legal copy. The statement was checked by computation, against DLMF 1.14.18–1.14.23, and against the Tau Ceti proof at the pin.

Automatic checks set aside as false positives: the scan for TeX syntax reports sub- and superscripts in three display formulas of 5.9 and 6.4 (untouched text); each stands in a fenced code block indented under a list item, and the scan does not recognise a fence that is not at the margin.

## Source issues

- none

## For the human reviewers

- none
