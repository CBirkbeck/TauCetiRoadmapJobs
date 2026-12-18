# Review of AsymptoticExpansions (pull request #6706 at 9f2dad6)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged, line for line, since `f51d636`, so this round read the pull request's title and description against the head and made the scope check, which the earlier report did not record. There is no finding. One small correction (the description does not say that the existing §4.4 changes its `*Needs:*` line) and one format note (repeated), neither blocking; nothing is left for a human to decide.

## C01 — The description names the two new sections but not the change to the existing §4.4

The description's entry for this roadmap reads "Two sections each in AsymptoticExpansions (holomorphy of the Laplace integral; the meromorphic case)". Against `main` the README also changes an existing section: in 4.4 the sentence on holomorphy now refers to 4.1a, and its `*Needs:*` line drops Tau Ceti's `TauCeti.differentiable_intervalIntegral_mul_cexp_neg_mul` and `TauCeti.differentiableOn_integral_mul_cexp_neg_mul` and gains 4.1a (README, 4.4, the lines after "2.4.2–2.4.3" and the `*Needs:*` line). The description states such changes for the other roadmaps (the `*Needs:*` line of ComplexComparisonPartII §C3.2d.3, five lines in AlgebraicModuliForArithmeticGeometry), so a reader takes its silence here to mean that no existing section changed.

A sentence would do, for instance: "In AsymptoticExpansions, the existing §4.4 now takes the holomorphy of the transform from the new §4.1a, in place of the two truncated-transform lemmas of Tau Ceti its `*Needs:*` line named; its statement is unchanged." The rest of what the description says of this folder agrees with the head: 45 = 31 + 3 + 3 + 2 + 2 + 2 + 1 + 1 sections in eight roadmaps, 18 files, six `Suggested.lean` files changed (this folder's is not one of them), no supplier roadmap added or dropped here.

## N01 — 13.6a has no Lean form, although it is statable at the pins and 13.6 beside it has one

An offer, repeated from the earlier reviews and not taken up. A signature would fix how "polynomial of degree `m_i − 1`" is read and the order of the quantifiers (the `Π_i` first, `M` after `r′`). It elaborates against Mathlib alone (a `Finset ℂ` of poles with `MeromorphicAt`, coefficients `iteratedDeriv n f 0 / n!`, a family of `Polynomial ℂ`). 13.6a is not a headline of the overview, so nothing is required.

## Previous findings

- The previous review, of `f51d636`, had no finding. Its format note (13.6a has no Lean form) is not taken up and is repeated as N01. The folder has not changed since.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a, derivative formula (cited by the description's "holomorphy of the Laplace integral") | `q(t) = t`, `c = 0`, `z = 2`, `k = 1, 2` | `Q = z^{−2}`; `Q′(2) = −1/4`, `−∫ t² e^{−2t} dt = −2/8 = −1/4`; `Q″(2) = 3/8`, `∫ t³ e^{−2t} dt = 6/16 = 3/8` | holds, sign included | none |
| 4.4, holomorphy "is that of 4.1a" (C01) | hypothesis of 2.4.2: `e^{−ct} q` integrable | for `σ > c`, `t > 0`: `\|e^{−σt} q\| ≤ \|e^{−ct} q\|`, so 4.1a applies with the same `c`; the two dropped lemmas cover only bounded `q` | covers the use; 4.4's statement unchanged | none |
| 13.6a (the description's "the meromorphic case") | `f = 1/((1−z)(2−z))`, `r > 2` | `f = 1/(1−z) − 1/(2−z)`; principal parts `−1/(z−1)`, `+1/(z−2)`; `Π_1 = 1`, `Π_2 = −1/2`; `f_n = 1 − 2^{−n−1}`; `M = 0` | holds | none |
| 13.6a, nonzero remainder | `f = 1/(1−z) + 1/(3−z)`, `r = 2` | one pole in the disc, `Π_1 = 1`; `f_n − 1 = 3^{−n−1} ≤ (1/3) r′^{−n}` for every `r′ < 2` | holds with `M = 1/3` | none |
| 13.6a against Flajolet–Sedgewick IV.10 | source: meromorphic on `\|z\| ≤ R`, analytic on `\|z\| = R` and at `0`, error `O(R^{−n})` | given `r′ < r` take `max(r′, max\|z_i\|) < R < r`; `R^{−n} ≤ r′^{−n}`; degree clause identical | follows | none |

The rows of the previous review for the untouched statements stand as in that review, of `f51d636`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 13 Dependencies | ZerosOfLFunctions §1.2 | yes, on `main` ("1.2 Stirling on the sector") | yes, for 13.5 | no section changed since `f51d636`; resolved again |

- The folder at this head against `f51d636`: 0 changed lines. Against the merge base: 115 insertions and 14 deletions in `README.md` only, two headings added (4.1a, 13.6a), none removed, no layer removed or retitled; the folder on current `main` equals the merge base.
- Source locators read again: Flajolet–Sedgewick Theorem IV.10 (FlajoletSedgewick2009 lines 13485–13493; copyright page, lines 23–29: Cambridge University Press 2009). DLMF 1.14.18–1.14.23 stand as read in the previous review.
- Library declarations opened at the pins (unchanged since `f51d636`): `TauCeti.HasLaplace.integrableOn_of_re_le`, `TauCeti.differentiableOn_of_hasLaplace_re_gt`, `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv`, `TauCeti.integral_laplace_conj` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`); `TauCeti.Contour.exists_laurent_data_of_meromorphicAt` (`TauCeti/Analysis/Contour/MeromorphicLaurent.lean`); Mathlib `ProbabilityTheory.differentiableOn_complexMGF`, `ProbabilityTheory.iteratedDeriv_complexMGF`, `norm_cauchyPowerSeries_le`, `deriv_zpow`. All present with the hypotheses the README describes.
- Dependency check output: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` exits 0; 48 `sorry` warnings and the output of its `#check` lines, nothing else. No `set_option`, no sorry'd data. No declaration changed, so the elaborated types were not compared again.
- Other open work: the pull request this one is split from changes the folder too; its conflicts with this head lie in other folders. No id this README cites is dropped by an open pull request, and this pull request drops no id.
- The pull request's text: checked sentence by sentence for this folder; the result is C01.

Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae, AnalyticCombinatoricsSingularityAnalysis and TurningPointsAndUniformAiryExpansions (main) and PositivityOfDirichletSeriesWithKernels (open), as in the previous review; nothing shared. AnalyticCombinatoricsSingularityAnalysis still points its pole case to §13.6 here.

Source independence: changed passages only; none changed since `f51d636`, so none compared this round (the previous review compared 6 passages with 4 texts, none shared); largest share DLMF Chapter 2; contents not compared, since no layer is added, removed or reordered. Widder (1941) could not be read.

Research link: 4.1a is the analyticity of the Laplace integral (Widder 1941; DLMF §1.14(iii)); 13.6a is the meromorphic coefficient theorem of Flajolet–Sedgewick (2009), Theorem IV.10. PositivityOfDirichletSeriesWithKernels 6.1 and 6.6, in the open Riemann-hypothesis family, are their corollaries. Rests on the README's references and that roadmap's README at its open head.

Scope: mainstream mathematics — classical asymptotic analysis. The two added targets are stated in Flajolet–Sedgewick, Analytic Combinatorics (Cambridge University Press 2009; copyright page read) and NIST DLMF §1.14(iii) (read at dlmf.nist.gov), with Widder (Princeton University Press 1941, as the README gives it; not read). No cited work is the author's own; Tau Ceti already proves 4.1a.

## Not verifiable

- Widder (1941), Chapter II, cited by 4.1a: no legal copy was found in the earlier rounds; 4.1a stands on DLMF 1.14.18–1.14.23, the computation above and the Tau Ceti proof at the pin.
- The venues of the roadmap's other references (Olver 1974, Wong 1989, Hörmander 1983 and the rest) were not opened this round: they carry no target the change adds.

Automatic checks set aside as false positives: the scan for TeX syntax reports sub- and superscripts in three display formulas of 5.9 and 6.4 (untouched text); each stands in a fenced code block indented under a list item, and the scan does not recognise a fence that is not at the margin.

## Source issues

- none

## For the human reviewers

- none
