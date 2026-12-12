# Review of AsymptoticExpansions (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 49 lines changed since `61d121e`. The one finding of the previous review is repaired: 4.1a keeps its statement and now says that the pinned Tau Ceti proves it, naming the four declarations, and the three sentences that called the library's coverage "the bounded case" are corrected; each claim of 4.1a was derived again from those declarations against the pin. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "Tau Ceti proves 4.1a in `TauCeti/Analysis/LaplaceTransform/Basic.lean`, the holomorphy and the derivatives for kernels with values in any complex normed space"; the route by induction and its *Needs:* are gone; Layer 4 Dependencies and the Tau Ceti contract name that file.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a, derivation the README now gives (hypothesis at `σ = Re z`, then the four declarations) | `q : ℝ → ℂ` with `e^{−σt}q` integrable on `(0, ∞)` for `σ > c`; probe elaborated at the pin of this head | exit 0, no error, no `sorry`: `HasLaplace q z (Q z)` for `Re z > c`; `DifferentiableOn ℂ Q {c < Re}`; `HasLaplace ((−u)^k • q) z (iteratedDeriv k Q z)` | all three steps are one application each, as the text says | none |
| 4.1a, sign of the library's derivative against the README's formula | `q = 1`, `c = 0`, `z = 2`, `k = 1, 2` | library: `∫(−t)^k e^{−2t} dt = −1/4, 1/4`; README: `(−1)^k k! 2^{−k−1} = −1/4, 1/4`; `(1/z)^{(k)}` at 2: `−1/4, 1/4` | "integrability of `(−t)^k e^{−zt} q(t)` with integral `Q^{(k)}(z)`" agrees with the stated `(−1)^k ∫ t^k …` | none |
| 4.1a, conjugation through `TauCeti.integral_laplace_conj` | `q(t) = e^{it}`, `z = 1` (non-real kernel); `q = 1`, `z = 1 + i` | library: `∫e^{−t}e^{−it} = (1−i)/2 = conj((1+i)/2)`; README Check: `Q(1) = (1+i)/2 ≠ conj Q(1)`. Real `q = 1`: `Q(1−i) = (1+i)/2 = conj Q(1+i)` | the declaration conjugates kernel and parameter; for real `q` it is the README's symmetry, and the Check's failure for `e^{it}` is consistent | none |
| 4.1a, "kernels with values in any complex normed space" | binders of the four declarations at the pin | `[NormedAddCommGroup E] [NormedSpace ℂ E]`, no `CompleteSpace`; `integral_laplace_conj` for `f : ℝ → ℂ`, any measure | the sentence is exact (conjugation is scalar only, and the text claims the general codomain for holomorphy and derivatives only) | none |
| 4.1a, Mathlib's case `q ≥ 0` | `X t = −t`, `μ = q dt` on `(0, ∞)` | `complexMGF X μ z = ∫ e^{zX} dμ = ∫ e^{−zt} q dt = Q(z)`; `integrableExpSet ⊇ (c, ∞)`; `iteratedDeriv n = ∫ X^n e^{zX} dμ = ∫ (−t)^n e^{−zt} q dt` | matches; both Mathlib declarations exist at the pin with these statements | none |
| 4.4 (cites 4.1a) | hypothesis `e^{−ct}q` integrable, holomorphy on `Re z > c` | integrability at `c` gives it for every `σ > c` (`|e^{−σt}q| ≤ |e^{−ct}q|` on `t > 0`), so 4.1a applies with the same `c` | the citation covers the use | none |

The rows for untouched statements stand as in the previous review, of `61d121e`.

No changed section cites another roadmap (4.1a now cites only Tau Ceti and Mathlib), so there is no table of supplier citations.

- Change since the previous review: 49 lines, all in `TauCetiRoadmap/AsymptoticExpansions/README.md` (the paragraph after the statement of 4.1a, its removed *Needs:* line, the Layer 4 Dependencies, two entries under "From Tau Ceti"); `Suggested.lean` unchanged; the pins of Mathlib and Tau Ceti unchanged. The seeded sample falls in no changed passage.
- Library declarations opened at the pin: 5 in `TauCeti/Analysis/LaplaceTransform/Basic.lean` (`HasLaplace`, `HasLaplace.integrableOn_of_re_le`, `differentiableOn_of_hasLaplace_re_gt`, `hasLaplace_neg_pow_smul_iteratedDeriv`, `integral_laplace_conj`), each read with its binders, and 2 in Mathlib (`ProbabilityTheory.differentiableOn_complexMGF`, `ProbabilityTheory.iteratedDeriv_complexMGF`) by `#check`. The contract's descriptions of the four theorems and of `HasLaplace` (default measure `volume.restrict (Ioi 0)`, integrable with integral `z`) agree with the definitions.
- Cross-roadmap citations of the changed text: PositivityOfDirichletSeriesWithKernels 6.1 and its contract cite §4.1a for the holomorphy, the derivative formula and the conjugation; the head's 4.1a still states all three under the same hypothesis. The `*In Tau Ceti:*` line stands on one line.
- Record: against the merge base the head adds 4.1a and 13.6a (116 insertions, 14 deletions in the README) and removes no layer, item, id or heading.
- Automatic checks: all passed for this folder. Dependency check output: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` exits 0 with 39 `sorry` warnings and nothing else.
- Pull request text: the description says that PositivityOfDirichletSeriesWithKernels "gains a supplier contract with AsymptoticExpansions, for two sections added there: §4.1a … and §13.6a", which the head bears out, and its merge-order block lists the two other open pull requests that change this roadmap. Every file the pull request changes lies in a roadmap folder it owns.
- Overlaps: the two other open pull requests that change this roadmap merge cleanly with this head; no id cited here is dropped by an open pull request, and this pull request drops none.

Overlap check: read SpecialFunctionsParabolicCylinder, SpecialFunctionsAiry, SpecialFunctionsBessel, SpecialFunctionsGamma (main) and TurningPointsAndUniformAiryExpansions (open), as in the previous reviews; nothing shared. The one object the changed text touches, the holomorphy of the Laplace integral, is now attributed to Tau Ceti, which proves it.

Source independence: changed passages only; 2 passages (the paragraph of 4.1a, the contract entry for `TauCeti/Analysis/LaplaceTransform/Basic.lean`) compared with 1 text, the docstrings of that library file, none shared; largest share DLMF Chapter 2, as in the previous reviews; arrangement not compared, since no layer is added, removed or reordered. Widder (1941) could not be read.

Research link: Watson's lemma, Laplace's method and Darboux's method (Olver 1974; Wong 1989; DLMF Chapter 2) are the methods the special-function roadmaps consume; 4.1a (Widder 1941) and 13.6a (Flajolet–Sedgewick 2009, Theorem IV.10) are used by PositivityOfDirichletSeriesWithKernels 6.1 and 6.6. Rests on the README's references and consumers and on flajoletSedgewick2009.

## Not verifiable

- Widder (1941), Chapter II, cited by 4.1a and scope item 4: no legal copy was found. The statement was checked by computation and against the Tau Ceti proof at the pin.

## Source issues

- none

## For the human reviewers

- none
