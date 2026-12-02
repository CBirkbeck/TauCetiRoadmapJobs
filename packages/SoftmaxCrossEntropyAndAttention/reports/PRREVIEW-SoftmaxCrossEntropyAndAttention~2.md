# Review of SoftmaxCrossEntropyAndAttention (pull request #3419 at 14c5051)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 42 README lines changed since b63601c, and all three small corrections and both format notes of the previous review are repaired without a new problem; the new sentence equating `maxAbsRowSum` with Mathlib's sup-norm operator norm was confirmed by elaboration, and the new citations of StatisticalLearningTheory 1.3 and StructuredBlockOperators Layer 5 were read at their texts. There is one small correction (the description's Boundaries paragraph does not yet name the two boundaries the README now draws) and no format note, none blocking. For a human, as before: the Goodfellow–Bengio–Courville locators could not be read, the credited outside Lean repositories were not opened, and the sharp constant of 1.3 rests on a 2025 preprint.

## C01 — The description's Boundaries paragraph omits the two boundaries this head adds to Scope

A reader of the description learns the neighbours from its Boundaries paragraph, which says the entropy-plus-divergence identity is Tau Ceti's and lists HopfieldNetworks, ReinforcementLearningConvergence and EquivariantLayersAndConvolutionalNetworks as the open neighbours "whose boundaries are drawn in Scope". At this head 1.5 and Scope also name StatisticalLearningTheory 1.3 as the owner of the finite identity and of the lower bound by the entropy, and Scope draws the boundary with StructuredBlockOperators (its Layer 5); neither roadmap appears in the description.

Two clauses would bring it up to date: after the Tau Ceti clause, "the finite entropy-plus-divergence identity and the bound by the entropy are StatisticalLearningTheory 1.3 (on main), cited, not restated"; and among the open neighbours, "StructuredBlockOperators (row-wise softmax under block structure and certified approximate attention; this roadmap owns the softmax map and its Lipschitz constants)". "Builds on: Mathlib only" stays true: no `*Needs:*` line changed.

## Previous findings

- C01 — repaired: 1.5 now says "The finite identity … and the lower bound by the entropy are StatisticalLearningTheory 1.3 (its logarithmic-loss identity), applied with `q = softmax z`"; Scope's Tau Ceti bullet says the same.
- C02 — repaired: Conventions says `‖W‖∞` "equals Mathlib's `‖W‖₊` for the scoped instance `Matrix.linftyOpNormedAddCommGroup` (by `Matrix.linfty_opNNNorm_def`)"; a matrix-norm bullet is added under From Mathlib.
- C03 — repaired: Scope has a StructuredBlockOperators bullet: "This roadmap owns the softmax map, its Jacobian and its Lipschitz constants (1.1–1.3 …)"; block structure, operation counts and certified approximate attention are left to it.
- N01 — repaired: the four neighbours are named without "the open roadmap".
- N02 — repaired: 2.4 now reads "which is at most `log N`".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: `maxAbsRowSum W = ‖W‖₊` for `Matrix.linftyOpNormedAddCommGroup` | general `W : Matrix (Fin m) (Fin n) ℝ`, elaborated; row `(1, 1)` | `rw [Matrix.linfty_opNNNorm_def]; rfl` closes under `open scoped Matrix.Norms.Operator`; both sides `2` | holds; the bodies agree term for term |
| 2.4: `φ⁻¹(N − 1) ≤ log N` with `φ(c) = c e^{c+1}` | `N = 1, 2, 3, 10, 1000` | `φ(log N) = e N log N`: `0, 3.77, 8.96, 62.6, 18777` against `N − 1`: `0, 1, 2, 9, 999` | holds for every `N ≥ 1` (`e N log N ≥ N − 1`, equality only at `N = 1`) |
| 1.5 / Scope: finite identity is StatisticalLearningTheory 1.3 with `q = softmax z` | hypothesis `q_j > 0` wherever `p_j > 0`; `y` with a zero coordinate | `softmax(z)_j > 0` for all `j`, so the hypothesis holds for every `y`; terms with `y_j = 0` vanish on both sides | citation applies as written |
| Scope: StructuredBlockOperators can take its stability bound from 1.3 | its Layer 5 item on stable softmax under bounded logits | 1.3 gives constant `1/2` for sup and Euclidean norms with no bound on the logits, so it implies any bounded-logit bound with constant `≥ 1/2` | consistent |
| 2.5 (cites `maxAbsRowSum`) | signature re-elaborated | `maxAbsRowSum : Matrix p q ℝ → ℝ≥0` with `[Fintype p] [Fintype q]`; statement unchanged | unchanged since b63601c |

The rows for the untouched statements stand as in the previous review, of b63601c; `Suggested.lean` did not change.

- Source locators checked against the text: none new (the diff adds no source locator; the Kim–Papamakarios–Mnih Lemma F.2 citation beside the edited sentence of 2.4 is unchanged).
- Library declarations opened at the pin: 2 (`Matrix.linftyOpNormedAddCommGroup`, `Mathlib/Analysis/Matrix/Normed.lean:252`; `Matrix.linfty_opNNNorm_def`, same file, line 294), and the equality with `maxAbsRowSum` checked by elaborating a proof of it.
- Cross-roadmap citations resolved: 6 in the changed passages (StatisticalLearningTheory 1.3 on main, README line 218; StructuredBlockOperators Layer 5 at its open head, lines 167–177; HopfieldNetworks, ReinforcementLearningConvergence, EquivariantLayersAndConvolutionalNetworks, NewtonTypeMethodsAndAlgorithmicDifferentiation unchanged in substance).
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning; the file is unchanged since b63601c.
- Automatic checks: all passed at this head; dependency check output `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the folder.
- Pull-request text: title agrees with the head; the description is right except for C01.
- Overlap check: read StructuredBlockOperators, StatisticalLearningTheory, NormalizationLayersAndScaleInvariance, PolicyGradientMethods, HopfieldNetworks (the last three as in the previous review); finite entropy-plus-divergence identity: StatisticalLearningTheory 1.3 (now cited); the softmax map and its Lipschitz constants: this roadmap, with the boundary to StructuredBlockOperators Layer 5 now stated in Scope; tabular softmax: PolicyGradientMethods 3.1 (cited).

Source independence: changed passages only; 5 changed passages compared with 2 texts (StatisticalLearningTheory 1.3, StructuredBlockOperators Layer 5), none shared beyond standard names; largest share Kim–Papamakarios–Mnih, 9 of 19 citations in the layers, as before; no layer added, removed or reordered, so the contents comparison stands: independent. Goodfellow–Bengio–Courville could not be read.

Research link: 1.3 is Nair (2025), Theorem 1 and Proposition 2, sharpening Gao–Pavel (2018), Proposition 4; 2.3–2.5 are Theorems 3.1 and 3.2 of Kim–Papamakarios–Mnih (ICML 2021), which that paper uses for invertible residual self-attention. Rests on the sources read.

## Not verifiable

- Goodfellow–Bengio–Courville, §3.13 (3.51) pp. 72–73, §6.2.1.1 p. 175, §6.2.2.3 (6.30) p. 181: as in the previous review, the book's site is in no licence class of the sources service and no cached copy exists; the facts cited were checked by computation, the page numbers were not.
- The credited outside Lean repositories (lean4-mlir, atlas-lean, math-proof/lemma, SpinGlass, cslib-frontier): not opened.

## Source issues

- none

## For the human reviewers

- Scope: the subject is the analysis of machine-learning layers; the sharp constant of 1.3 rests on Nair, arXiv:2510.23012v1 (October 2025), an unrefereed preprint; Layer 2 rests on Kim–Papamakarios–Mnih (ICML 2021). The mathematics of 1.3 was rederived independently in the previous review.
- Licence: Scope credits five public Lean repositories (lean4-mlir, BSD-3-Clause, by the pull request's author; atlas-lean; math-proof/lemma; SpinGlass; cslib-frontier). None was opened, so `Suggested.lean` was not compared with them.
- Not tested: Goodfellow–Bengio–Courville (2 of 19 layer citations) could not be read; its wording was not compared with README 1.4 and 1.5.
