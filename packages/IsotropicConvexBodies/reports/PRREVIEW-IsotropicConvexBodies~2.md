# Review of IsotropicConvexBodies (pull request #5737 at d8d7872)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review is repaired: the thin-shell bound for convex bodies (6.5) and the central limit theorem with the rate `n^{−1/3}` (8.4) are now stated in `Suggested.lean`, they elaborate, and they agree with the README. The new route for the functional Santaló inequality in 5.2 was read in Lehec's note and is what the README says it is. There is one small correction (two sentences of the pull request description describe the earlier head), one format note carried over, and one question for the author about a new locator into Rockafellar's book; the two points for the human reviewers stand.

## C01 — Two sentences of the pull request description describe the earlier head

The description says that the roadmap consumes "ConvexAnalysisAndDuality (§2.2 `convexPolar`, which `Suggested.lean` imports, …)" and that the file "builds against the current pin with nine `sorry`". At this head `Suggested.lean` imports no roadmap module: `polar` has its own body, `{y | ∀ x ∈ K, ⟪x, y⟫ ≤ 1}`, and only its docstring points to ConvexAnalysisAndDuality §2.2. The file has eleven admitted theorems, the two added being `thinShellVar_le_of_convexBody` and `exists_clt_rpow`. A reader of the description would look for an import that is not there and miss that two headline statements were added.

Write "ConvexAnalysisAndDuality (§2.2, the one-sided polar, §§3.2–3.3, §4.3)" and "eleven `sorry`".

## N01 — Several targets still have no locator finer than a chapter or a whole paper

As in the previous review: Borell's lemma and the reverse Hölder inequality (1.3), the bounds of 1.4, 2.1–2.2, Hensley's theorem (3.1) and 8.2 carry only the layer's source line, and [AKM], [Bor75], [Fra], [Hen], [MP] and [PW] are cited without a theorem number or page. A theorem number at each claim would let a reader check the hypotheses.

## Questions for the author

- In 5.3 (line 456) the convergence of gradients is referred to [Roc, Theorem 25.7]. As I remember that theorem, it assumes that the limit and every function of the sequence are differentiable on the whole open convex set, whereas 5.3 has finite convex `ψ_l` and asks for convergence only at the points where `ψ` is differentiable; the statement that covers this is, I believe, Theorem 24.5 of the same book (subgradients of the `ψ_l` at `x` end up within `ε` of `∂ψ(x)`). Is Theorem 24.5 the one meant? I could not open the book (no open copy), so this is a question and not a remark; the deduction itself is correct.

## Previous findings

- R01 — repaired: `thinShellVar_le_of_convexBody` (nonempty interior, isotropic uniform measure, bound `4 * n * (n + 1) ^ 2 / ((n + 3) * (n + 4))` in `ℝ`) and `exists_clt_rpow` are stated, listed in the module docstring and in milestones 1 and 3.
- C01 — repaired: 7.4 now reads "stated there with `sup_μ (thinShellVar μ / n)^{1/2}` in place of `σ̲_n`".
- C02 — repaired: 4.1 now reads "by the first inequality, §6.4 proves it with `C = √8`".
- C03 — repaired: the summary reads "with the background on log-concave measures and isotropic position of [BGVV, Chapters 2–3]"; the description follows.
- C04 — repaired: 5.3 separates the gradient clause, "Deduce, by convexity (…) that then `∇ψ_l → ∇ψ`", with its own reference (see the question on its theorem number).
- N01 — repaired: the import of the other roadmap's module is gone and `polar` has a body; the description still mentions the import (C01 of this report).
- N02 — not repaired: the targets named there still carry only a chapter or a whole paper (N01 of this report).
- N03 — repaired: the doubled comma is gone, "No other roadmap consumes the results of this one", and the summary says "the notes of Klartag and Lehec [KLn]".
- Question on the Santaló inequality — answered: 5.2 gives the route of [Leh, Theorems 2 and 4, Lemma 5] and drops MeanWidthAndCauchyFormulas §2.2 from its *Needs:* line.

## Verified sound

Dependency check: `depcheck: 25 roadmaps, 102 edges, 0 problem(s)`; no UPWARD or CYCLE line.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `thinShellVar_le_of_convexBody` (6.5) | `n = 0`; `n = 1`, `K = [−√3, √3]`; `k = n + 1` in the cone formula; `simp` probe | `0 ≤ 0`; `𝔼X⁴ − 1 = 9/5 − 1 = 4/5` vs `4·1·4/(4·5) = 4/5`; `4k²(k−1)/((k+2)(k+3))` at `k = n+1` is the Lean bound; `simp` makes no progress | true, equality at `n = 1`; real division (casts `↑n`); not padding | none |
| `exists_clt_rpow` (8.4) | `ε = 3n^{−1/3}`; `n = 1`; exponent | `8/(ε²n) = (8/9)n^{−1/3} < ε`; small `n`: set empty once `C ≥ n^{1/3}` since the distance is `≤ 1`; `-(1:ℝ)/3` elaborates to `-1/3`; `simp` leaves the goal | agrees with README 8.4; constants precede `n`; not padding | none |
| `polar` (7.3) | body against ConvexAnalysisAndDuality §2.2; cube | `{y | ∀ x ∈ K, ⟪x, y⟫ ≤ 1}` is `convexPolar B C` for `B` the inner product; polar of `[−1,1]ⁿ` is the cross-polytope, `4ⁿ/n!` | same set as before the change | none |
| 5.2 functional Santaló | `f = e^{−ψ}`, `g = e^{−ψ*}`; Gaussian; dimension 1 in Lemma 5 | `f(x)g(y) ≤ e^{−⟪x,y⟫}` by Fenchel–Young, so [Leh, Theorem 2] applies with barycenter of `f` at `0`; `(2π)^{n/2}·(2π)^{n/2} = (2π)ⁿ`; `(∫₀^∞ e^{−u²/2})² = π/2` | statement and route match the source | none |
| 4.1 thin-shell conjecture | chain with 6.4 | `σ_μ² ≤ thinShellVar μ / n ≤ 8n/n = 8`, so `σ_n ≤ √8` | sentence true | none |
| 7.4 parenthesis on [KLn, Theorem 84] | the two quantities on the Gaussian and by 4.1 | KLn's `σ_n` is `sup √(Var‖X‖²/n)`; `σ̲_μ ≤ (thinShellVar μ/n)^{1/2}`, so the README's statement is the stronger one | parenthesis now correct | none |
| 5.3 gradient clause | `ψ_l(x) = |x|/l + x²/2` on `ℝ`, limit `x²/2`, at `x = 0` | `∂ψ_l(0) = [−1/l, 1/l] → {0} = {ψ′(0)}`; in general a limit of subgradients of `ψ_l` at `x` is a subgradient of `ψ` | deduction true; theorem number not opened | question |

The rows of the previous review, of `60ce3e9`, for the untouched statements stand.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | OptimalTransport §2.4 | yes | yes: strong Kantorovich duality | |
| 5.2 | OptimalTransport §5.5 | yes | yes: Brenier's theorem | |
| 5.2 | ConvexAnalysisAndDuality §§3.2–3.3 | yes | yes: subgradients, differentiability | |
| 7.3 | ConvexAnalysisAndDuality §2.2 | yes | yes: `convexPolar`, one-sided | |
| 7.3 | MeanWidthAndCauchyFormulas §2.2 | yes | yes: the Rogers–Shephard inequality | still used in 7.3; dropped from 5.2 only |

- Source locators checked against the text: 3 new ([Leh, Theorem 2], [Leh, Theorem 4], [Leh, Lemma 5]; Leh lines 51–59, 83–104, 144–159, 165–225), all match; the published pages 55–58 are given on its first page. [KLn, Theorem 84] as read in the previous review.
- Library declarations opened at the pin: `TauCeti.Real.hasPrekopaLeindler_volume` (`TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.lean`), the one-dimensional inequality that Lemma 5 of [Leh] needs.
- Cross-roadmap citations resolved on main: 5 of 5 in the changed sections (table above).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11); the elaborated types of the two new theorems and of `polar` were compared with README 6.5, 8.4 and 7.3; `simp` closes neither new theorem.
- Automatic checks: all pass; the bare `import Mathlib` is not raised. Nothing outside the folder changes.
- Duplication by object: the functional Santaló inequality and the Blaschke–Santaló inequality searched in every README on main and at the open heads: stated nowhere else.
- Overlap check: read MarkovDiffusionOperators, LogConcaveFunctionalInequalities, GaussianIsoperimetryAndClusters; nothing shared.
- The seeded sample falls in the changed passages only at 7.3 (a comma) and 7.4 (the parenthesis, row above).

Source independence: changed passages only; 4 passages compared with 2 sources (Leh, KLn), none shared; largest share CK, as in the previous review (the change adds one [Leh] and one [Roc] citation and no [CK] one); no layer was added, removed or reordered, so the contents were not compared again. The table of contents of BGVV could not be read.

Research link: the sharp thin-shell inequality is Chen–Klartag (arXiv 2026, [CK]); the slicing theorem follows by Eldan–Klartag (2011) and was first proved by Klartag–Lehec (2024) after Guan; the central limit theorem for convex bodies is Klartag (2007); README summary and [CK] §1, [KL25] §1.

## Not verifiable

- [Roc, Theorem 25.7] (5.3): Princeton University Press book, no open copy; the theorem number was not opened (question above).
- [BGVV], [AKM] and the other paywalled sources listed in the previous review: unchanged.

## Source issues

- none

## For the human reviewers

- **Scope.** The first headline theorem and Layer 6 rest on [CK] (arXiv:2607.23307, 2026), an unrefereed preprint whose AI-use statement says a language model produced the initial proof, verified and rewritten by its authors. The subject itself is mainstream.
- **Not tested.** [BGVV], which the summary names for the background of Layers 1–3, could not be read; wording and arrangement were compared with the open sources only.
