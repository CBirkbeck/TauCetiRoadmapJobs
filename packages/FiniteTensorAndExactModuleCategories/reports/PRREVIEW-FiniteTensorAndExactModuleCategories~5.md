# Review of FiniteTensorAndExactModuleCategories (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `eb02585`. The change splits the *Needs:* paragraph of §3.1. The remark that the representability used in §3.2 does not need Layer 2, the requirement that the rigid action adjunctions be stated without §3.3, and the [EGNO] §7.9 locators now form a paragraph of their own. The words are unchanged apart from "does not" becoming "does not use Layer 2", which keeps the meaning. That meaning is correct: EGNO §7.9 and DSPS Proposition 2.15 with Remark 2.16 get the representability from the action being right exact in `C`, with no exactness of the module category. The `Suggested.lean` statement for §3.1 has no such hypothesis either. Accepted: there are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- None. The previous review of this folder raised no finding, so this head has nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 (changed paragraph): core representability does not use Layer 2 | `C = Vec_k`, `M` = finite `A`-modules, `A = k[ε]/(ε²)` (not exact); `m = n = k` | `Hom_M(X⋅k, k) = Hom_k(X, Hom_A(k,k)) = Hom_k(X, k)`, represented by `[k,k] = k`, dimension 1, while `k` is not projective | representable without exactness, as the sentence says | none |
| 3.1: only the exact-module internal-Hom conclusions use Layer 2 | same `M`; `[k,-] = Hom_A(k,-)` on `0→k→A→k→0` | `Hom_A(k,A) = k·(1↦ε)`, and composing with `A→k` sends it to 0; `Hom_A(k,k) = k` is not reached, so `[k,-]` is not right exact | exactness of `[m,-]` (EGNO Cor. 7.9.6) needs Layer 2 | none |
| 3.1: rigid action adjunctions without 3.3 | action of `Vec_k` on any finite `M`, `X = k²` | `Hom(X⋅m, n) = Hom(m,n)² = Hom(m, X*⋅n)`; DSPS Lemma 2.25 uses this with only rigidity and the right exactness in `C` | no exactness in `M` needed | none |
| 3.2: reconstruction with its two hypotheses (cites 3.1) | same `M`; `m = A` and `m = k` | `m = A`: `[A,-]` = forgetful, exact; `[A,A] = A`, right `A`-modules = `M`. `m = k`: `[k,-]` not right exact; `[k,k] = k`, right `k`-modules = `Vec` ≄ `M` | hypothesis (i) is needed and holds for the projective generator | none |
| 3.3: right exact in `C` implies exact (cites 3.1–3.2) | `Vec_k` acting on finite `k[ε]/(ε²)`-modules | `X⋅m = m^{dim X}`, exact in `X` and in `m`; DSPS Cor. 2.26 assumes right exactness in `C` only, as `hrex` does | README = Lean = source | none |
| Lean `internalHom_representable` (3.1) | elaborated type | hypotheses `IsFiniteLinear` for `C` and `M`, linearity, `hrex`; no `IsExactModule` | agrees with the changed sentence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | none outside this roadmap (0.3, Layer 1, Layer 2) | n/a | n/a | the changed section has no cross-roadmap citation |

- Source locators checked against the text: EGNO opening of §7.9 (printed p. 147), Remark 7.9.1, Definition 7.9.2, Lemma 7.9.4 (pp. 147–148), Corollary 7.9.6, Proposition 7.9.7 (p. 148), Theorem 7.10.1 (pp. 150–151), Corollary 7.10.5 (p. 152), Definition 7.3.1 (EGNO lines 6802, 7387–7467, 7557–7634). DSPS Proposition 2.15, Remark 2.16, Theorems 2.18 and 2.24, Lemma 2.25, Corollary 2.26 (DSPS lines 498–522, 563–650). All found, and all support the text. The seeded targets 0.1–2.2 lie in untouched text that the change does not affect.
- The README at the merge base and at this head have the same 4 layers and 15 sections, with no heading changed. The folder on `main` today equals the merge base. The other open pull request that touches this roadmap leaves its README identical to `main`'s, and the description gives the order of the two.
- Consumers on `main` that cite §3.1 or §3.2 (TensorMoritaAndCentres, ConcreteFusionCategories) still find the same ids and subjects.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`, with no UPWARD or CYCLE line. With the paragraph split, §3.1's *Needs:* names only 0.3, Layer 1 and Layer 2, and none of these needs Layer 3.
- Automatic checks: all passed. Elaboration of `Suggested.lean` gave four `sorry` warnings (lines 66, 72, 82, 90) and nothing else. The four "dropped binder" leads are false: each elaborated type carries both `Category` instances.
- Downstream use (one statement, because this is a review of a change): reconstruction `M ≌ RightMod_C([m,m])`, 5 clauses: finite tensor `C` → `IsFiniteLinear` with rigid, monoidal-linear, simple unit; finite module `M` → `IsFiniteLinear`, `MonoidalLeftAction`; `[m,-]` → 3.1, `internalHom_representable`; right modules over `[m,m]` → 1.2 via `Cᴹᵒᵖ` (Conventions), not statable at the pins as the docstring says; two hypotheses → 3.2.
- Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories and BraidedFusionAndModularData. Each consumes this roadmap's §§0.1–0.5, 1.2, 2.2 and 3.1–3.2 by citation, so this roadmap is the owner and nothing is shared.

Source independence: changed passages only; 2 passages compared with 2 sources (EGNO opening of §7.9, p. 147; DSPS Proposition 2.15 and Remark 2.16), none shared beyond the word "representability"; largest share EGNO, 21 of 27 bracketed source citations; contents not compared again (no layer added, removed or reordered).

Research link: Layers 2–3 are the exact module categories and internal-Hom reconstruction of Etingof–Ostrik and Ostrik, as presented in Etingof–Gelaki–Nikshych–Ostrik (2015, ch. 7). They come with the weaker-hypothesis form of Douglas–Schommer-Pries–Snyder (arXiv 1406.4204), which that paper uses to build the balanced tensor product. They are prerequisites of tensor Morita theory. Rests on the README's sources, both read.

## Not verifiable

- None. EGNO (from an author's page) and DSPS (arXiv) were read at every locator the change touches.

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand without the list of this pull request's own folders, flagged the eight other roadmap folders this pull request revises; they belong to the pull request, and the worker's own run passed.

## Source issues

- none

## For the human reviewers

- none
