# Review of BernoulliBoundsForClassGroupEigenspaces (pull request #6707 at 1b74149)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BernoulliBoundsForClassGroupEigenspaces/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `d76762b`, which this round spent on the pull request's title and description. Both agree with the head: the line on 14.1, the line on the module docstring and "No section is added, renumbered or relabelled" each describe the folder's change against `main` (20 lines, no heading and no Lean declaration added or removed). There is no finding, no small correction and no format note. One earlier small correction is deferred to a change in UniformWildKernelBounds, and two facts are left for the human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- The previous review raised no finding (no R01).
- C01 — not repaired: deferred (D01)

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 14.1 as the description states it ("for forms with complex multiplication the vanishing assumes the hypotheses of KatoEulerSystems §7.9 … the downstream instance is without CM and admissible") | `e = 3`: `k = 7`, `r = 3`; `f` with CM | `1 ≤ 3 ≤ 6`, `3 ≠ 7/2`; §7.9 on `main` calls a CM form admissible by definition and assumes §4.4's degree-two vanishing and §7.2's elliptic-unit bound for each CM twist | Description, 14.1 and §7.9 agree |
| `log_log_card_torsion_groupHomology_GL_le` (headline (2); untouched) | `L = ℚ`, `N = 1`, `m = 1` | `GL₁(ℤ) = {±1}`, `H₁ = ℤ/2`, `log log 2 ≈ −0.37`; right side `c₂·2·1·1·log 2 ≥ 0` | Holds for `c₂ ≥ 0`; elaborated type as in the previous review |

The rows of the previous review, of `d76762b`, stand for every other statement: the folder is unchanged.

No section of the folder changed since `d76762b`, so there is no new supplier citation to tabulate; the four citations of 14.1 tabulated in the previous review were resolved again on `main` (KatoEulerSystems §§4.4, 7.2, 7.9 at its lines 1664, 2632, 2900; that roadmap is not changed by this pull request).

- Pull request text against the head, sentence by sentence: the 14.1 line and the docstring line (this folder) agree with the diff against `main`; the other bullets were read against the whole diff (15 files, 66 insertions, 49 deletions) and each names a change that is there, including the five corrected `*Needs:*` lines (DiamondsAndVStacks D2.7, ThetaKernelsForUnitaryDualPairs 5.7c, ThetaLiftsForDefiniteUnitaryGroups 6.12, SeesawForThetaChains 6.2c, DiscreteSeriesCoefficientsAndAutomorphicMetrics 10.1). The description states that the pull request revises roadmaps on `main` and that #3027 also changes this folder, with no fixed order.
- Change since `d76762b`: three READMEs of other folders the pull request names as its own (7 insertions, 5 deletions); none cites or is cited by this folder's sections.
- Changes outside the folders the pull request names as its own: none. Headings and Lean declarations removed or added in this folder against `main`: none; all 7 layers of the merge base are kept with their titles.
- Elaboration of `Suggested.lean`: one warning, the `sorry` at line 79.
- Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` gets no remark.
- Overlaps: #3027 changes this README as well and the heads conflict; the description names it and says which rule orders the two. No id cited here is dropped by an open pull request, and this pull request drops none.
- The seeded sample falls in no changed passage (the folder has none); 14.1 was re-read against KatoEulerSystems §7.9.

Overlap check: read UniformWildKernelBounds, HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching (as listed) and KatoEulerSystems §7.9; no change in the folder, no object added; the vanishing of `H¹_f(K, V_λ(f)(r))` is owned here (14.1), the finiteness of `Sel(K, T)` by KatoEulerSystems §7.9; nothing shared.

Source independence: changed passages only; the folder has no changed passage since `d76762b`, so 0 passages were compared this round (the previous review compared the 7 passages of the change against `main` with Kato 2004, none shared); largest share [FormalProof]; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 9 continues Soulé's perfect-form bounds for torsion in K-theory of rings of integers (Soulé 1999; Bayer-Fluckiger, Emery, Houriet 2014); Layer 14 deduces vanishing of Bloch–Kato groups from Kato's finiteness of Selmer groups of modular forms (Kato 2004, Theorem 14.2). Basis: the README and Kato's text.

Scope: mainstream mathematics — the check is of what the pull request adds to a roadmap on `main`: a correction of 14.1 and no target. 14.1 is Kato's Theorem 14.2 (Astérisque 295, 2004, p. 235), read on Numdam in the previous review; other venues as the README gives them, not re-verified.

## Not verifiable

- The [FormalProof] declarations named in 14.1 were not opened; nothing in this round touches them.
- The description's list of the other parts of #3027 (three pull-request numbers) was not checked: those pull requests are not among the files given to this review.

## Source issues

- none

## For the human reviewers

- Kato 2004, Theorem 14.2 (p. 235) assumes neither admissibility nor anything extra for forms with complex multiplication (that case is completed in his §15); 14.1 assumes both, following KatoEulerSystems §7.9.
- Not tested: [FormalProof], the source with the largest share of locators, was not compared; the pull request's change to this folder cites none of it.
