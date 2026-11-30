# Review of RungeKuttaOrderTheoryAndBSeries (pull request #3240 at 10cb792)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 14 lines changed since `de81f64`, which turn three roadmap names in the Scope section into links and change no statement. The previous report had no findings; its one small correction, on the description, is repaired. There are no findings, no small corrections and no format notes. As before, none of the five cited books could be read legally; that and the relation to the author's earlier repository are left to the human reviewers.

## Previous findings

The previous report (of `de81f64`) had no findings (no R-numbered remark). Its small correction:

- C01 — repaired: the description now reads "QuadratureRulesAndPeanoKernels (main; Richardson extrapolation for quadrature), LinearMultistepMethods (main), ExponentialIntegrators (main; …)", and the README links the three in Scope and ownership (lines 716–726).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 8.3 `isBigO_extrapolation` (cited by the changed boundary "Layer 8 extrapolates one-step methods, not quadrature rules") | `n = (1, 2)`, `p = 1`, `k = 2`, explicit Euler on `y' = y`; `n = (1, 2, 3)` weights | `w = (−1, 2)`: `2(1 + H/2)² − (1 + H) = 1 + H + H²/2`, defect `H³/6 + …`, `O(H^(p+k))`; `(1/2, −4, 9/2)`: sums `1`, `1/2 − 2 + 3/2 = 0`, `1/2 − 1 + 1/2 = 0` | true; agrees with the Checks of 8.3 |
| Scope and ownership, the three linked boundaries | targets of the links on main | `TauCetiRoadmap/QuadratureRulesAndPeanoKernels`, `TauCetiRoadmap/LinearMultistepMethods`, `TauCetiRoadmap/ExponentialIntegrators` each have a `README.md` on main (`5131b48`); the Quadrature README has its one Richardson step at line 225 | links resolve on main; the wording of the boundaries is unchanged |

The rows for the untouched statements stand as in the previous review, of `de81f64`.

- Source locators checked against the text: 0; the changed passages carry no locator, and no target of the seeded sample falls in them.
- Library declarations opened at the pin: none new; the changed passages name no declaration.
- Cross-roadmap citations in the changed passages: 3 resolved on main (QuadratureRulesAndPeanoKernels, LinearMultistepMethods, ExponentialIntegrators); WellQuasiOrdersAndKruskal is still an open new roadmap and stays unlinked. Nothing is consumed from any of the four.
- Automatic checks: all passed when run again on this head; dependency check `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged and elaborates with `sorry` as the only warning (43); no `set_option`, no sorry'd data, the single import of Mathlib. The diff changes no Lean statement, so no one-tactic probe and no signature comparison was due.
- Pull-request text read against the head: the three roadmaps are marked "(main)", WellQuasiOrdersAndKruskal "(open)", the count of 43 `sorry` and the supplier list agree with the head. No file outside the folder is changed.

Overlap check: read LinearMultistepMethods, DiffusionODESamplerGuarantee, ExponentialIntegrators, OneStepMethodsForODEs, AdaptiveTimeSteppingForODEs as in the previous review; nothing shared. The changed passages add no object of this roadmap's own; NonlinearStabilityOfTimeSteppingSchemes, new in the list of closest open roadmaps, was not read, since the change does not bear on it.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed lines cite no source and none of the five cited books could be read legally; largest share HNW, 44 of 105 citations; contents not compared with HNW's text, and the diff adds, removes or reorders no layer.

Research link: the order conditions and barriers are Butcher's (1964, 1965, 1985), the error expansion Gragg's (1964); B-series, collocation and the Butcher group are the tools of geometric integration and backward error analysis (Hairer–Lubich–Wanner 2006; Butcher 2021). Rests on the README's citations and its Downstream consumers section.

## Not verifiable

- HNW (Hairer–Nørsett–Wanner 1993), HLW (Hairer–Lubich–Wanner 2006), HW (Hairer–Wanner 1996), Butcher 2016, Butcher 2021: every locator, as in the previous reviews; the publishers' pages are paywalled and no legal copy was found.
- The proofs of the second and third barriers (Butcher 1965, 1985), cited in 5.2 without locators.

## Source issues

- none

## For the human reviewers

- Not tested: HNW has the largest share of the citations (44 of 105) and its text and table of contents could not be read; the wording and arrangement checks were not made against it or the other four books.
- Licence: the README (Prior formalization) says the author's repository lean-NASC, `NASC/InitialValueProblems.lean`, states five of these targets; whether `Suggested.lean` reuses its declarations, and under what licence, was not checked.
