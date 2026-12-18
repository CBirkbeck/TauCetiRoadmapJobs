# Review of ConvolutionLayersAdjointsAndSpectra (pull request #7134 at 78f175a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `5cf9e1b`. Accepted: no finding. The change rewrites two sentences of one bullet of Scope and ownership (it drops the name NormalizationLayersAndScaleInvariance, which is not on `main`, and the words "open roadmap(s)"); both rewritten sentences were checked against the two roadmaps they describe as they stand on `main` and at this head, and the description's row for this roadmap agrees with the diff. One small correction, on untouched text and not blocking; no format note; nothing new is left for a human to decide.

## C01 — Untouched text: README, Scope and ownership (lines 555–556): the product of `AddMonoidAlgebra` is not single-channel

The paragraph before the list of neighbouring roadmaps ends "the product of `AddMonoidAlgebra` is single-channel and unstrided". At the pin `AddMonoidAlgebra R M` asks only `[Semiring R]` (`Mathlib/Algebra/MonoidAlgebra/Defs.lean`), so with `R` the `C × C` real matrices and `M = ZMod n × ZMod n'` its product `(f * g)(x) = Σ_(a + b = x) f(a) g(b)` is a convolution of matrix-valued kernels, with `C` channels in and out. The ownership is unaffected (no stride, no padding, no `O ≠ C`, no symbol or operator norm in Mathlib). This pull request did not write the sentence and need not change it; for a later revision: "the product of `AddMonoidAlgebra` has coefficients in one semiring (square matrices at most) and is unstrided and unpadded".

## Previous findings

The previous review (of an earlier pull request, on this folder's text before it reached `main`) had no finding. Its one small correction, on the sentence "the product of `AddMonoidAlgebra` is single-channel and unstrided", is not repaired; the sentence is untouched by this change and unaffected by it, and is C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence: the finite-group remark of EquivariantLayersAndConvolutionalNetworks includes, after reversing the kernel, the circular cross-correlation of Layer 2 | `H = K = 1`, `G = ℤ/n × ℤ/n'` written additively; `n = 2, n' = 1` | remark: `(f ⋆ χ)(x) = Σ_y f(x − y) χ(y)`; with `χ(y) = k(−y)`: `Σ_a k(a) f(x + a)`, the one-channel correlation; `n = 2`: `(f⋆χ)(0) = k(0)f(0) + k(1)f(1)` both sides | true | none |
| Changed sentence: that roadmap composes valid one-dimensional convolutions without padding or biases, states no target for the remark, has no adjoint, spectrum, operator norm or pooling | its README on `main` and at this head (identical: the pull request does not change that folder) | Conventions: `Σ_(j < k) w_j x_(s i + j)`, "no padding", bias-free realization; remark: "No target is made of it here"; the words adjoint, spectrum, operator norm, pool occur 0 times | true | none |
| Changed sentence: SoftmaxCrossEntropyAndAttention treats softmax and attention layers and shares no object | its README at this head (this pull request changes one clause of it) | summary: softmax Jacobian, cross-entropy, attention; convolution and pooling occur 0 times; "layer normalization" only under "Not treated here" | true; dropping "normalization" is right | none |
| Scope sentence on `AddMonoidAlgebra` (untouched) | `R = Matrix (Fin 2) (Fin 2) ℝ`, `M = ZMod 2` | `(f*g)(0) = f(0)g(0) + f(1)g(1)` with `2 × 2` matrix products: two channels in, two out | "single-channel" inaccurate | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (neighbour bullet) | EquivariantLayersAndConvolutionalNetworks (conventions; remark on group convolutions on finite groups) | yes, on `main` | yes; nothing is used as a supplier | a comparison, not a `*Needs:*` citation |
| Scope and ownership (neighbour bullet) | SoftmaxCrossEntropyAndAttention | yes, on `main` | yes; nothing is used | a comparison only |

- Source locators checked against the text: 0; the changed passage carries no locator and no sampled target lies in or depends on it.
- Library declarations opened at the pin: `AddMonoidAlgebra` (`Mathlib/Algebra/MonoidAlgebra/Defs.lean`, `structure AddMonoidAlgebra (R M : Type*) [Semiring R]`).
- Cross-roadmap names resolved: EquivariantLayersAndConvolutionalNetworks, SoftmaxCrossEntropyAndAttention, Neuromanifolds, NewtonTypeMethodsAndAlgorithmicDifferentiation are on `main`; NormalizationLayersAndScaleInvariance is neither on `main` nor in an open pull request, and the head no longer names it anywhere in the folder.
- Record: no heading, layer, item or Lean declaration removed, added or retitled against the merge base; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, 11 `sorry` warnings, nothing else.
- Pull request text: the title and the row for this roadmap agree with the diff ("no longer called an open roadmap", the Softmax sentence as quoted); "none was a supplier, a *Needs:* entry or a Lean declaration" holds for this folder. The other nine folders the pull request changes are the pull request's own and are reviewed separately; nothing else is changed outside them.
- Overlap check: read SoftmaxCrossEntropyAndAttention, EquivariantLayersAndConvolutionalNetworks, RobustnessCertificates, LaxEquivalenceAndFiniteDifferenceSchemes; nothing shared (no ownership statement changes; no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 2 passages compared (the two rewritten sentences), none shared with a source: they describe two other roadmaps and cite no source. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layer 2 is the main theorem of Sedghi–Gupta–Long (ICLR 2019), on the singular values of convolutional layers, used for operator-norm regularization; 4.2 is the one-layer case of the almost-everywhere correctness of backpropagation of Bolte–Pauwels (2020) and Bertoin et al. (2021). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check of a revision passes without more. Headline sources as the README lists them (venues not opened again this round): Sedghi–Gupta–Long, ICLR 2019; Goodfellow–Bengio–Courville, MIT Press 2016; Bertoin et al., NeurIPS 2021.

## Not verifiable

- Nothing in the changed passage. The source locators of the untouched layers were not opened in this review of the change.

## Source issues

- none

## For the human reviewers

- none
