# Review of IsotropicConvexBodies (pull request #5737 at f920a59)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The only change since the last review is the deduction of the convergence of gradients in 5.3, which is now stated for arbitrary subgradients at a point of differentiability of the limit and referred to [Roc, Theorem 24.5]; the statement is true and it is the one that fits the hypotheses of 5.3. The description of the pull request now agrees with the head. There is no finding and no small correction; one format note is carried over, and the two points for the human reviewers stand.

## N01 — Several targets still have no locator finer than a chapter or a whole paper

As in the two previous reviews: Borell's lemma and the reverse Hölder inequality (1.3), the bounds of 1.4, 2.1–2.2, Hensley's theorem (3.1) and 8.2 carry only the layer's source line, and [AKM], [Bor75], [Fra], [Hen], [MP] and [PW] are cited without a theorem number or page. A theorem number at each claim would let a reader check the hypotheses.

## Previous findings

The previous report had no finding (R); its other remarks are accounted for here.

- C01 — repaired: the description now reads "ConvexAnalysisAndDuality (§2.2, the one-sided polar, §§3.2–3.3, §4.3)" and "builds against the current pin with eleven `sorry`"; the file has eleven admitted theorems and imports no roadmap module.
- N01 — not repaired: the targets named there still carry only a chapter or a whole paper (N01 of this report; a format note, not blocking).
- Question on [Roc, Theorem 25.7] — answered: 5.3 now reads "every choice of subgradients `y_l ∈ ∂ψ_l(x)` converges to `∇ψ(x)` … [Roc, Theorem 24.5]", which needs no differentiability of the `ψ_l`.

## Verified sound

Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.3, subgradients converge at a point of differentiability of `ψ` | `ψ_l = |x|/l + x²/2 → x²/2` at `x = 0`; `ψ_l = √(x² + 1/l) → |x|` at `x = 0` and `x = 1`; general argument | `∂ψ_l(0) = [−1/l, 1/l] → {0} = {ψ′(0)}`; at `0` the limit is not differentiable, clause silent (`ψ_l′(0) = 0 ∈ [−1,1]`); at `1`: `1/√(1+1/l) → 1`; limit points of bounded `y_l` satisfy `ψ(z) ≥ ψ(x) + ⟪y, z − x⟫` | true; nonempty `∂ψ_l(x)` since `ψ_l` finite; "whenever these exist" correct | none |
| 5.3, the parenthetical statement referred to [Roc, Theorem 24.5] | constant sequence `ψ_l = |x|` at `x = 0`; `ψ_l = |x − 1/l|` at `x = 0` | `∂ψ_l(0) = [−1,1] ⊂ ∂ψ(0) + εB`; `∂ψ_l(0) = {−1} ⊂ [−1,1] + εB`: containment, not convergence of sets, which is what the README says | true as worded ("eventually lies in any neighbourhood") | none |

The rows of the previous review, of `d8d7872`, for the untouched statements stand.

The changed section (5.3) cites no other roadmap: its *Needs:* line is §5.2 alone, so there is no row of supplier citations for this change.

- Source locators checked against the text: 0 of 1 new ([Roc, Theorem 24.5] could not be opened; see Not verifiable). The statement it is cited for was proved directly (rows above): pointwise convergence of finite convex functions is locally uniform, so subgradients at `x` are eventually bounded, and every limit point is a subgradient of `ψ` at `x`.
- Library declarations opened at the pin: none needed; the diff changes no Lean statement and no library claim.
- Cross-roadmap citations resolved: none in the changed passage; the README's citations all resolve on main (none found nowhere).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11 declarations); the file is unchanged since `d8d7872`.
- Automatic checks: all pass at this head; the bare `import Mathlib` is not raised. Nothing outside the folder changes.
- Pull request text: title and description read against this head; the two sentences of the previous C01 are corrected, and the 7-line change alters nothing they describe.
- Overlap check: read MarkovDiffusionOperators, LogConcaveFunctionalInequalities, GaussianIsoperimetryAndClusters; nothing shared.
- The seeded sample does not fall in the changed passage (5.3 is not among its targets); the README flags no locator as unverified.

Source independence: changed passages only; 1 passage (the sentence of 5.3) set against its 1 source, [Roc], whose text could not be read; the sentence states a fact of a dozen words in the roadmap's notation; largest share CK, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again. The table of contents of BGVV could not be read.

Research link: the sharp thin-shell inequality is Chen–Klartag (arXiv 2026, [CK]); the slicing theorem follows by Eldan–Klartag (2011) and was first proved by Klartag–Lehec (2024) after Guan; the central limit theorem for convex bodies is Klartag (2007); README summary and [CK] §1, [KL25] §1.

## Not verifiable

- [Roc, Theorem 24.5] (5.3): Princeton University Press book, no open copy; the theorem number was not opened. The statement the README attaches to it was verified by direct proof and on examples.
- [BGVV], [AKM] and the other paywalled sources listed in the earlier reviews: unchanged.

## Source issues

- none

## For the human reviewers

- **Scope.** The first headline theorem and Layer 6 rest on [CK] (arXiv:2607.23307, 2026), an unrefereed preprint whose AI-use statement says a language model produced the initial proof, verified and rewritten by its authors. The subject itself is mainstream.
- **Not tested.** [BGVV], which the summary names for the background of Layers 1–3, could not be read; wording and arrangement were compared with the open sources only.
