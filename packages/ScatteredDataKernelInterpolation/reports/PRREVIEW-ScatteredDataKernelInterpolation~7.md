# Review of ScatteredDataKernelInterpolation (pull request #3241 at 60845ee)

**Verdict:** accepted

**Summary.** Accepted. The change since the previous review rewrites the "Related work" sentence of "Prior formalization", and it now agrees with the pinned Mathlib: the reproducing-kernel file contains the structure on a complete submodule, and the Mercer operator and bilinear form are in no Mathlib file at the pin. No statement, locator or supplier changes; there are no findings, no small corrections and no format notes. No source text could be read legally, so the locators are left to the human reviewers.

## Previous findings

- C01 — repaired: lines 879–883 now read "Mathlib's `RKHS` (…), which includes the reproducing kernel Hilbert space structure on a complete submodule, and the proposals for Mathlib of the integral operator and bilinear form of Mercer's theorem, which are not in that file". Both halves hold at the pin; the repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.3 error bound `abs_sub_kernelInterpolant_le` (the changed paragraph cites "the error bound of 4.3" and "the native space") | `K(x,y) = e^{−(x−y)²}` on `ℝ`, `N = 2`, centres `0, 1`, `z = 1/2`; `f = k_z`; `f = k_z − proj_S k_z` | `A⁻¹k(z) = 0.4434·(1,1)`; `P(z)² = 1 − 0.8868 = 0.1132`, `P = 0.3364`. `f = k_z`: error `0.1132 ≤ 0.3364·1`. Residual: error `0.1132 = P·‖f‖ = 0.3364²`, equality | true, sharp | none |
| "Related work" sentence (changed) | the two Mathlib files it names, at the pin | `Reproducing.lean`: `class RKHS` line 63, header entry line 37, `instRKHSSubmodule` line 523 with `[CompleteSpace H₀]` line 521; "Mercer" in pinned Mathlib: 0 files; `RadialFunction.lean` exists | true | none |

The rows for the untouched statements stand as in the previous review, of `64b3ed1`.

- Source locators checked against the text: 0 (no text readable); the diff changes no locator and touches none of the sampled sections.
- Library declarations opened: `Mathlib/Analysis/InnerProductSpace/Reproducing.lean` lines 37, 63, 519–530; `Mathlib/Analysis/Normed/Group/RadialFunction.lean` (present); a case-insensitive search of the pinned Mathlib for "Mercer" (no file).
- Cross-roadmap citations resolved: none changed; the citation resolver reports none found nowhere, and no open pull request changes this roadmap or drops an id it cites.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the roadmap folder.
- Elaboration of `Suggested.lean`: exit 0, 32 `sorry` warnings and the output of the `#check` lines, no error and no other warning. The diff changes the README only, so the signatures stand as compared before.
- Pull request text against this head: the title and description still describe the head (a new roadmap; 53 declarations = 32 sorried theorems + 17 definitions + 2 proved sanity checks + 2 local copies; the suppliers as listed; lean-NASC as the README has it). The description does not mention the related Mathlib work, so the change leaves nothing unstated.
- Automatic checks: one hit, set aside (below).
- Headlines and padding: no declaration added or removed since `64b3ed1`.

Overlap check: read SecondOrderRandomFields, KernelsAndSpectralMethods, PositiveDefiniteSequencesAndToeplitzForms as in the previous reviews (the change touches no object they could share); the semidefinite Schoenberg and truncated-power theorems are owned by SecondOrderRandomFields §§3.1, 3.3, 3.4 and cited; the Gaussian and inverse multiquadric kernels by KernelsAndSpectralMethods §8.2 and cited; nothing else shared.

Source independence: changed passages only; 1 passage compared with 0 sources (the rewritten sentence describes Mathlib files, not a cited text, and none of the three texts could be read); largest share Wendland 2004, about 77 of 82 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the README's sources: Wendland (2004) for positive definite and compactly supported radial functions with native-space error and stability bounds; Fornberg–Flyer (2015) for radial basis function methods for PDEs. "Downstream consumers" names kernel quadrature, meshless collocation and Gaussian process regression. Rests on the README; no source text read.

## Not verifiable

- Every locator into Wendland (2004), Fornberg–Flyer (2015) and Plonka–Potts–Steidl–Tasche, including those of the sampled sections (1.1, 1.3, 1.4, 2.2–2.4, 3.1–3.3, 4.2, 4.3, 5.1, 5.4, 6.1, 6.3): the texts are behind the publishers' pages and no copy is held, as in the previous reviews.
- That the Mercer operator and bilinear form are proposed for Mathlib: only their absence from the pinned Mathlib was checked.

Automatic checks set aside as false positives: the section comment in `Suggested.lean` with no declaration under it heads the list of `#check` lines that pin library declarations, which is its purpose.

## Source issues

- none

## For the human reviewers

- **Not tested.** Wendland's 2004 monograph carries about 77 of the README's 82 page locators and could not be read: wording and arrangement were not compared with it, and no locator was checked, including the sentence of 5.2 on Theorems 3.14 and 11.8.
- **Licence.** The README names the author's own public formalisation lean-NASC (`NASC/SplinesAndKernels.lean`). Its error bound is an abstract feature-map statement; whether `Suggested.lean` reuses any of it under a compatible licence is yours to read.
- **Source errata.** The README (1.3) reports a misprint in Plonka–Potts–Steidl–Tasche, Remark 4.32 (`t^{d/2−1}` for `t^{d/2}`). The values it gives for the two exponents were recomputed in an earlier review (`4.1488`, `2.9768`), but the printed text was not seen.
