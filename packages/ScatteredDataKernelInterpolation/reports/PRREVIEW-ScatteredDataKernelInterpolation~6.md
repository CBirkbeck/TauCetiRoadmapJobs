# Review of ScatteredDataKernelInterpolation (pull request #3241 at 64b3ed1)

**Verdict:** accepted

**Summary.** Accepted. The change since the previous review rewrites one sentence of "Prior formalization" so that it no longer names Mathlib pull-request numbers; no statement, locator or supplier changes. One small correction, not blocking: the rewritten sentence calls the submodule constructor work "extending" Mathlib's reproducing-kernel file, though that file already contains it at the pin, while the Mercer material it names beside it is not in the pinned Mathlib. No source text could be read legally, so the locators are left to the human reviewers.

## C01 — The submodule constructor is already in the Mathlib file the sentence says it extends

In "Prior formalization" (README lines 879–882) the related work is "Mathlib's `RKHS` (`Mathlib/Analysis/InnerProductSpace/Reproducing.lean`) and the Mathlib work extending that file (a submodule constructor, and the integral operator and bilinear form of Mercer's theorem)". A reader cannot tell from this what is in the pinned Mathlib and what is not, and the two items differ. At the pin, that file already has the constructor: its header lists "`RKHS.RKHSSubmodule`: a complete submodule of an RKHS is again an RKHS" (line 37) and the instance `instRKHSSubmodule` with `kerFun_submodule` and `kernel_submodule` stands at lines 519–537. The Mercer material is not there: a search of the pinned Mathlib for "Mercer" finds no file.

The smallest change: name the constructor as part of the file ("Mathlib's `RKHS`, with its instance on a complete submodule") and say of the Mercer operator and bilinear form that they are proposed for Mathlib and not in it at the pin.

## Previous findings

- N01 — partly repaired: lines 879–882 now read "the Mathlib work extending that file (a submodule constructor, and the integral operator and bilinear form of Mercer's theorem)", no pull-request numbers; "commit 8efdbf7" (line 872) stays, and is not raised again: it pins the "without `sorry`" claim. The repair's wording is C01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.3 error bound `abs_sub_kernelInterpolant_le` (cited by the changed paragraph: "the native space", "the error bound of 4.3") | `K(x,y) = e^{−(x−y)²}` on `ℝ`, `N = 1`, `x₁ = 0`; `f = k₀`; `f = k₁`, `z = 1`; `N = 0` | `P(z)² = 1 − e^{−2z²}`, `P(0) = 0`; `f = k₀`: `s(z) = e^{−z²} = f(z)`, error `0`; `f = k₁`: `|1 − e^{−2}| = 0.8647 ≤ P(1)·1 = 0.9299`; `N = 0`: `S = ⊥`, `s = 0`, `|f(z)| ≤ ‖k_z‖‖f‖` | true | none |
| "Related work" sentence (changed) | the two Mathlib files it names, at the pin | `Reproducing.lean` exists, `class RKHS` at line 63, `instRKHSSubmodule` at 519–525; `RadialFunction.lean` exists ("Radial functions", `Function.radialPart`); "Mercer": 0 files | imprecise | C01 |

The rows for the untouched statements stand as in the previous review, of `28bd002`.

- Source locators checked against the text: 0 (no text readable); the diff changes no locator and touches none of the sampled sections.
- Library declarations opened: `Mathlib/Analysis/InnerProductSpace/Reproducing.lean` lines 37, 63, 519–537; `Mathlib/Analysis/Normed/Group/RadialFunction.lean` lines 11–21.
- Cross-roadmap citations resolved: none changed; the citation resolver reports none found nowhere, and no open pull request changes this roadmap or drops an id it cites.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 32 `sorry` warnings and the output of the `#check` lines, no error. The diff changes the README only, so the signatures stand as compared before.
- Pull request text against this head: title and description still describe the head (a new roadmap; 53 declarations = 32 sorried theorems + 17 definitions + 2 proved sanity checks + 2 local copies; the suppliers as listed); the description never mentioned the related Mathlib work, so the change leaves nothing unstated.
- Automatic checks: one hit, set aside (below).
- Headlines and padding: no declaration added or removed since `28bd002`.

Overlap check: read SecondOrderRandomFields, KernelsAndSpectralMethods, PositiveDefiniteSequencesAndToeplitzForms as in the previous reviews (the change touches no object they could share); the semidefinite Schoenberg and truncated-power theorems are owned by SecondOrderRandomFields §§3.1, 3.3, 3.4 and cited; the Gaussian and inverse multiquadric kernels by KernelsAndSpectralMethods §8.2 and cited; nothing else shared.

Source independence: changed passages only; 1 passage compared with 0 sources (the rewritten sentence describes Mathlib files, not a cited text, and none of the three texts could be read); largest share Wendland 2004, about 77 of 82 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the README's sources: Wendland (2004) for positive definite and compactly supported radial functions with native-space error and stability bounds; Fornberg–Flyer (2015) for radial basis function methods for PDEs. "Downstream consumers" names kernel quadrature, meshless collocation and Gaussian process regression. Rests on the README; no source text read.

## Not verifiable

- Every locator into Wendland (2004), Fornberg–Flyer (2015) and Plonka–Potts–Steidl–Tasche, including those of the sampled sections (1.1, 1.2, 1.4, 2.1, 2.2, 3.2, 3.3, 4.1–4.3, 5.1–5.3, 6.2, 6.3): the texts are behind the publishers' pages and no copy is held, as in the previous reviews.
- That the Mercer operator and bilinear form are proposed in open Mathlib pull requests: only their absence from the pinned Mathlib was checked.

Automatic checks set aside as false positives: the section comment in `Suggested.lean` with no declaration under it heads the list of `#check` lines that pin library declarations, which is its purpose.

## Source issues

- none

## For the human reviewers

- **Not tested.** Wendland's 2004 monograph carries about 77 of the README's 82 page locators and could not be read: wording and arrangement were not compared with it, and no locator was checked, including the sentence of 5.2 on Theorems 3.14 and 11.8.
- **Licence.** The README names the author's own public formalisation lean-NASC (`NASC/SplinesAndKernels.lean`). Its error bound is an abstract feature-map statement; whether `Suggested.lean` reuses any of it under a compatible licence is yours to read.
- **Source errata.** The README (1.3) reports a misprint in Plonka–Potts–Steidl–Tasche, Remark 4.32 (`t^{d/2−1}` for `t^{d/2}`). The values it gives for the two exponents were recomputed in an earlier review (`4.1488`, `2.9768`), but the printed text was not seen.
