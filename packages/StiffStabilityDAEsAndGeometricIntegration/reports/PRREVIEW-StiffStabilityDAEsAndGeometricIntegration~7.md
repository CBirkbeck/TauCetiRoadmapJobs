# Review of StiffStabilityDAEsAndGeometricIntegration (pull request #3321 at 5111e0d)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review replaces the module-system header of `Suggested.lean` (`module`, `public import`, `@[expose] public section`) by the plain `import Mathlib` followed by the three `TauCeti.*` modules, which is the format note of the previous review; no statement, definition or README line changed. The file elaborates under the new header with the same 45 `sorry` warnings and nothing else, and the description still describes the head. There is no finding, no small correction and no format note. As before, no source could be read legally, so the locators, the largest-share source and the author's prior formalization are left to the human reviewers.

## Previous findings

The previous review, of `ee43bad`, had no finding (no R-numbered remark); its format note at this head:

- N01 (module-system header) — repaired: `Suggested.lean` lines 1–4 are `import Mathlib` and three `import TauCeti.…` lines; the `@[expose] public section` line is gone; the file elaborates unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.2 `exp_strang_sub_exp_isBigO` (elaborated under the changed header; cites the Tau Ceti and Mathlib imports) | random integer 3×3 `A`, `B`, exact rational arithmetic, `t = 1/20, 1/40, 1/80` | stated `D`: errors `3.9e-6, 1.2e-7, 3.6e-9` (ratio ≈ 32 = 2⁵); with `−[B,[B,A]]/12`: `2.8e-3, 3.4e-4, 4.2e-5` (ratio 8) | `O(t⁵)` holds with the stated sign; the wrong sign gives only `O(t³)` | none |
| 9.1 `strangStep_neg_strangStep` (the one proved declaration; its proof must survive the header change) | elaboration at this head | proof by `Flow.map_add`, `neg_add_cancel`, `Flow.map_zero_apply` closes; `t/2 + (−t/2) = 0` in each of the three factors | proved, no error | none |
| The header itself: declarations visible and unchanged | all 124 declarations, 45 `sorry` theorems | before: 45 `sorry` warnings (previous review); now: 45 `sorry` warnings, 0 errors, 0 other warnings; the closing `#check` lines print the cited Tau Ceti and Mathlib signatures | same file content under plain imports | none |

The rows for the untouched statements stand as in the previous review, of `ee43bad`.

- Source locators checked against the text: 0 (no source readable; the changed lines carry no locator, and no target of the seeded sample falls in them).
- Library declarations opened: the three imported modules `TauCeti.Analysis.Semigroups.GrowthBound`, `TauCeti.Geometry.Symplectic.Hamiltonian.Flow`, `TauCeti.Dynamics.Flow.OfLipschitz` resolve at the pin (the file elaborates and its `#check` lines print `StronglyContinuousSemigroup.HasGrowthBound`, `flowOfLipschitz`, `SymplecticForm.hamiltonianVectorField`).
- Cross-roadmap citations resolved for the changed passages: none (the change touches no citation).
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 45 `sorry` warnings and no other warning or error; no `set_option`, no `lemma`, a single `import Mathlib`.
- Description against the head: "importing `Mathlib` and three `TauCeti.*` modules", 46 theorems (45 `sorry`, one proved), the supplier lists and the "Depends on" block agree with the head; the header change needs no mention; nothing changed outside the folder.
- Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, OneStepMethodsForODEs, LinearMultistepMethods, ExponentialIntegrators, RungeKuttaOrderTheoryAndBSeries, MatrixFunctionsAndMatrixEquations, ParabolicAndSpectralGalerkinMethods, FiniteDifferenceStabilityAndMethodOfLines (scopes as in the previous reviews; the change does not bear on them); algebraic and AN-stability: owner NonlinearStabilityOfTimeSteppingSchemes, cited; Padé polynomials of `e^z` and their normalized uniqueness: owner MatrixFunctionsAndMatrixEquations, cited; nothing else shared. No layer was added, removed or reordered; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the four could be read legally; the changed lines are import lines and carry no source wording); largest share HW, 52 of 82 locators; contents not compared again (no layer added, removed or reordered), and HW's table of contents was not read.

Research link: Layers 1–3 state the order-star theorem of Wanner, Hairer and Nørsett (1978) and the algebraic stability theory of Burrage–Butcher; Layer 6 is Hochbruck–Ostermann (2010), Theorem 2.14; Layer 8 is the backward error analysis of Benettin–Giorgilli as given in Hairer–Lubich–Wanner (2006). Rests on the README's attributions.

## Not verifiable

- Every locator into Kunkel–Mehrmann (2024): the DOI resolves to the publisher's landing page, which is not an open copy; no other copy was sought.
- Every locator into Hairer–Wanner (1996) and Hairer–Lubich–Wanner (2006): the DOIs belong to a paywalled publisher.
- Every locator into Hochbruck–Ostermann (2010): the DOI resolves to a publisher landing page that is not an open copy.
- The four corrections to the sources that the description announces (HLW Theorems IV.3.3 and IX.7.6, HW Theorems IV.12.11 and VI.2.1): what the sources print could not be read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hairer–Wanner II has the largest share of the locators (52 of 82); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three sources.
- **Licence.** `README.md`, section "Prior formalization", names lean-NASC (Apache-2.0) by the pull request's author, covering 3.1, 4.1 and 9.2; whether declarations of `Suggested.lean` are adapted from it was not compared.
