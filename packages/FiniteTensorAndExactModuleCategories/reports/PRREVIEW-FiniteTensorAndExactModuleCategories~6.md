# Review of FiniteTensorAndExactModuleCategories (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `eb02585`. The change breaks the *Needs:* paragraph of §3.1 in two, so that the remark on §3.2, the requirement on the rigid action adjunctions and the [EGNO] §7.9 locators stand in a paragraph of their own; the only change of wording is "does not" becoming "does not use Layer 2". I checked the moved sentences against EGNO §7.9–§7.10 and DSPS Proposition 2.15 to Corollary 2.26, against the Lean statement of §3.1, and on a non-exact module category: they are true as written. Accepted: no findings, no small corrections, no format notes, and nothing left for a human to decide.

## Previous findings

- None: the previous review of this folder, at this same head, raised no finding.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1, new paragraph: the representability used in 3.2 does not use Layer 2 | `Vec_k` acting on finite modules over `A = k[ε]/(ε²)`; `m = n = k` | `Hom(X⋅k, k) = Hom_k(X, Hom_A(k,k))`, represented by `Hom_A(k,k) = k`; `k` not projective, so `M` is not exact | representable with no exactness of `M` | none |
| 3.1, kept sentence: only the exact-module conclusions use Layer 2 | same `M`; `[k,-] = Hom_A(k,-)` on `A → k → 0` | `Hom_A(k,A) = k·ε` (dim 1) maps to 0 in `Hom_A(k,k)` (dim 1): not surjective | `[k,-]` not right exact when `M` is not exact; EGNO Cor. 7.9.6 assumes exactness | none |
| 3.1: rigid action adjunctions for right-exact-in-`C` data, without 3.3 | same action, `X = k²`, `m = n = k` | `Hom(X⋅m, n)`: dim 2; `Hom(m, X*⋅n)`: dim 2; EGNO (7.5) and DSPS Lemma 2.25 use rigidity of `C` only | holds without exactness in `M` | none |
| 3.2 (cites the core part of 3.1) | same `M`; `m = A`, then `m = k` | `m = A`: `[A,-]` forgetful, exact, `[A,A] = A`, modules over it = `M`. `m = k`: `[k,k] = k`, modules = `Vec`, 1 simple with no self-extension, `M` has one | hypothesis (i) needed; projective generator satisfies both | none |
| 3.3 (cites 3.1–3.2) | same action | `X⋅m = m^{dim X}`: exact in `X` and in `m`; DSPS Cor. 2.26 assumes right exactness in `C` only | README = source = `action_exact_of_rightExact` | none |
| Lean `internalHom_representable` (3.1) | elaborated type read | hypotheses: two `IsFiniteLinear`, `hlin`, `hrex`; no `IsExactModule`, no `IsFiniteLinearAction` | agrees with the changed sentence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | no other roadmap (0.3, Layer 1, Layer 2 of this one) | n/a | n/a | the changed section has no cross-roadmap citation |

- Source locators checked against the text, 12: EGNO opening of §7.9, Remark 7.9.1, Definition 7.9.2, Lemma 7.9.4, Corollaries 7.9.5–7.9.6, Proposition 7.9.7 (printed pp. 147–148; EGNO lines 7387–7461), Theorem 7.10.1 and Corollary 7.10.5 (pp. 150–152; EGNO lines 7559–7634); DSPS Proposition 2.15, Remark 2.16, Theorem 2.24, Lemma 2.25, Corollary 2.26 (DSPS lines 498–515, 563–575, 612–650). All support the text. Of the seeded targets, 3.1–3.3 fall in changed or affected text; 0.1–2.2 are untouched and unaffected.
- Record: the README at the merge base and at this head have the same 4 layers and the same headings; the diff touches one paragraph of §3.1 and no Lean line.
- Cross-roadmap citations resolved, 4 roadmaps: TensorMoritaAndCentres (§§3.2, 2.2 and others) and ConcreteFusionCategories (§§3.1–3.2) cite ids that keep their subject; TensorFibreFunctorsAndReconstruction and BraidedFusionAndModularData cite §§0.4–0.5 only.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else. The four elaborated theorem types each carry both `Category` instances, so no binder was lost.
- No file outside the pull request's nine roadmap folders changes.
- Downstream use: reconstruction `M ≌ RightMod_C([m,m])`, 5 clauses: finite tensor `C` → `IsFiniteLinear` and the rigid, linear, simple-unit instances; finite module `M` → `IsFiniteLinear`, `MonoidalLeftAction`; `[m,-]` → 3.1, `internalHom_representable`; right modules over `[m,m]` with the `C`-action → 1.2, no carrier at the pins, as the module docstring says; the two hypotheses → 3.2.
- Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData; each consumes this roadmap's sections by citation, nothing shared. The one other open pull request touching the folder merges cleanly with this head, and the description states that the two have no fixed order.

Source independence: changed passages only; 2 passages compared with 2 sources (EGNO opening of §7.9; DSPS Remark 2.16), none shared; largest share EGNO, 21 of 27 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: Layers 2–3 are the exact module categories and internal-Hom reconstruction of Etingof–Ostrik and Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015, ch. 7), in the weaker-hypothesis form of Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

## Not verifiable

- None: both sources were read at every locator the change touches.

## Source issues

- none

## For the human reviewers

- none
