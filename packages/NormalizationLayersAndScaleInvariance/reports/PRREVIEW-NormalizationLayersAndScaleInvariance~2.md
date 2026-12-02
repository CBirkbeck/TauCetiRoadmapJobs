# Review of NormalizationLayersAndScaleInvariance (pull request #3418 at 685b68f)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 32 lines changed since `d2382c1`; the four remarks of the previous review (two small corrections, two format notes) are all repaired, and the new identification of the empirical mean with `TauCeti.finiteMean` was elaborated against the pins and holds, including at `n = 0`. One small correction remains, about the pull request's description, and no format note; it does not block. Whether closed-form calculus of normalization layers is in the project's scope is left to the human reviewers.

## C01 — The description's "Builds on" sentence names Mathlib only, while the README now has a Tau Ceti supplier contract

A reader of the description would not learn that the roadmap now cites the library's mean. The description says "**Builds on:** Mathlib's Fréchet derivatives and gradients, orthogonal projections …"; the head adds `### From Tau Ceti` (README lines 474–481), naming `TauCeti.finiteMean`, `TauCeti.finiteMean_eq_inv_smul_sum`, `TauCeti.finiteMean_of_isEmpty` and `TauCeti.sum_sub_finiteMean`, and 1.1 identifies `empiricalMean` with that mean. Adding one clause would make it right, for example: "and Tau Ceti's `TauCeti.finiteMean`, with which the empirical mean of 1.1 agrees (the Lean file still imports Mathlib only)". The sentence "`Suggested.lean` elaborates against the pins with `import Mathlib` only" remains true.

## Previous findings

The previous review, of `d2382c1`, had no finding (no R-numbered remark). Its small corrections and format notes at this head:

- C01 (previous) — repaired: 1.1 now says the mean "is Tau Ceti's `TauCeti.finiteMean ℝ (fun i ↦ x i)`" and a `### From Tau Ceti` contract names the four declarations; all four exist at the pin and the identification elaborates.
- C02 (previous) — repaired: "Sharma, §1, p. 2, Eqs. (1.2) and (1.3)" in 1.3 (line 113) and in the References (line 499); the source has both equations on its page 2.
- N01 (previous) — repaired: Scope and ownership names NewtonTypeMethodsAndAlgorithmicDifferentiation and EquivariantLayersAndConvolutionalNetworks without "open".
- N02 (previous) — repaired: 2.2 and 2.3 now read "The case `ε ≠ 0` is not in the cited source; its route is the one given here."

No repair introduced a new problem in the folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1: `empiricalMean x = TauCeti.finiteMean ℝ (fun i ↦ x i)` | `x = (0,2)`; `n = 0`; general `n` elaborated | `(0+2)/2 = 1 = 2⁻¹·2`; `0/0 = 0` and `finiteMean_of_isEmpty` gives `0`; `rw [finiteMean_eq_inv_smul_sum]; simp [div_eq_inv_mul]` closes | same object | none |
| Contract: `TauCeti.sum_sub_finiteMean` is the step "coordinate sum `0`" of 1.2, 1.3 | `x = (0,1,3)`; general elaborated | `μ = 4/3`, `(−4/3) + (−1/3) + 5/3 = 0`; `exact TauCeti.sum_sub_finiteMean _` on the coordinates of `x` closes | true | none |
| 1.3: Sharma (1.2), (1.3) at p. 2 | `(0,0,3)`, `j = 3`; `(0,1,3)`, `j = 3` | `σ² = 2 = (2/3)·0 + (1/2)·2²`; `σ² = 14/9 = (2/3)(1/4) + (1/2)(25/9)`; bound `(xⱼ−μ)² ≤ (n−1)σ²`: `4 ≤ 4`, `25/9 ≤ 28/9` | identity and locator agree with the README | none |
| 2.2, 2.3 parentheticals | — | wording only; statements unchanged in README and Lean | no statement touched | none |

The rows for all other statements stand as in the previous review, of `d2382c1`.

- Source locators checked against the text: 1 (Sharma, arXiv:1704.06292v1, lines 17–38: §1 with Eqs. (1.1)–(1.3) is on page 2).
- Library declarations opened at the pin: `TauCeti.finiteMean` (`TauCeti/Analysis/Convex/FiniteMean.lean` line 50), `TauCeti.finiteMean_eq_inv_smul_sum` (line 56), `TauCeti.finiteMean_of_isEmpty` (line 62), `TauCeti.sum_sub_finiteMean` (line 76); a separate probe importing that module elaborated the three uses above without error.
- Cross-roadmap citations resolved: the two reworded bullets cite NewtonTypeMethodsAndAlgorithmicDifferentiation (Layers 7–8) and EquivariantLayersAndConvolutionalNetworks, neither as a supplier; unchanged apart from dropping "open".
- Elaboration: `Suggested.lean` (unchanged since `d2382c1`) elaborates with `sorry` as the only warning (10).
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- No file outside the roadmap folder is changed; no layer was added, removed or reordered.

Overlap check: read SoftmaxCrossEntropyAndAttention, ConvolutionLayersAdjointsAndSpectra, RobustnessCertificates; nothing shared. ConvolutionLayersAdjointsAndSpectra hands normalization to this roadmap in its Scope and ownership; SoftmaxCrossEntropyAndAttention lists layer normalization as not treated; RobustnessCertificates has no normalization layer.

Source independence: changed passages only; 4 passages compared with 1 source (Sharma), none shared; largest share unchanged (Arora–Li–Lyu, Ioffe–Szegedy and Santurkar et al., 5 each of 26 citations); arrangement not compared again, since no layer was added, removed or reordered.

Research link: Layer 2 sharpens Santurkar–Tsipras–Ilyas–Madry (2018), Theorem 4.1, to an identity and extends Kim–Papamakarios–Mnih (2021), Appendix N; Layer 3 is the mechanism of Arora–Li–Lyu (2018), Lemma 2.4 and Theorem 2.5, whose convergence rates build on it. Rests on the README and on the papers read.

## Not verifiable

- The credited formalizations (brettkoonce/lean4-mlir, PerAlexandersson/RealRooted, TUMcps/CORALean) were not opened: their declaration names, statements and licences are taken on the author's word.
- Samuelson (1968) was not read; the README cites it only through Sharma's attribution.

## Source issues

- **Misprint** in Sharma, arXiv:1704.06292v1, at §1, p. 2, before Eq. (1.2): the source says the mean of the remaining sample is one n-th of the sum over the other indices, summing the fixed term; it should be the sum of the other `n − 1` values divided by `n − 1`; affects nothing.

(The two issues in Ioffe–Szegedy and Kim–Papamakarios–Mnih recorded by the previous review stand; they were not re-read in this round.)

## For the human reviewers

- **Scope.** The headline results are closed-form calculus for two explicit maps on `ℝⁿ` and a Pythagoras identity for gradient descent; the sources are machine-learning conference papers (ICML, NeurIPS, ICLR) and arXiv texts. Whether this is in scope is yours to decide.
- **Scope.** Sharma (arXiv:1704.06292v1, stat.OT) is an unrefereed note; it is used only for the classical Samuelson inequality (J. Amer. Statist. Assoc. 1968), which the README also names.
- **Licence.** The README credits the author's own Lean project (lean4-mlir, stated BSD-3-Clause) and RealRooted (stated Apache-2.0); neither repository was opened, so reuse and licences were not checked.
