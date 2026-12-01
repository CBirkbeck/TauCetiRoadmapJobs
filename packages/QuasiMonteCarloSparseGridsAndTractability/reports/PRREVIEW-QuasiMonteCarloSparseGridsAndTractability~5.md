# Review of QuasiMonteCarloSparseGridsAndTractability (pull request #3238 at f26c85b)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 4 lines changed since 2b356dc: the previous review had no findings, and its small correction and its format note are both repaired (the pull-request number is gone from 4.1, and the description now names CompressedSensingRecovery as related and not consumed). No finding, no small correction and no format note. What is left to the human reviewers is unchanged: Dick–Kuo–Sloan and Novak–Woźniakowski could not be read legally.

## Previous findings

The previous report (of 2b356dc) had no findings (no R01). Its small correction and its format note, against this head:

- C01 — repaired: the description now reads "CompressedSensingRecovery (#3315) is related in §4.1 (its compressive width is the identity case of the minimal error) and is not consumed."
- N01 — repaired: "CompressedSensingRecovery 6.1 is the minimal error with `Λ^all` for the identity map of a finite-dimensional space, with its set K as `F`" (4.1, lines 485–487); no pull-request number remains in the README or the Lean file.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1 `minimalError` with `Λ^all`, `S = id`, `F = K`, against the compressive width of CompressedSensingRecovery 6.1 (the sentence the diff rewraps) | `K = {x₀}`, `m = 0`; ℓ¹ ball of ℝ² in ℓ², `m = 0` and `m = 1` | `0 = 0` (`φ = x₀`); `1 = 1` (centre 0); `m = 1`: `1/√2` both, attained at `A = x₁ + x₂`, and `min ‖x‖₂` on the ℓ¹ sphere is `1/√2` | holds | none |

The diff changes no statement; the rows for untouched statements stand as in the previous review, of 2b356dc.

- Source locators checked against the text: none in the changed passage (the two lines carry no locator; the NW locators of the same item were not readable, as before).
- Cross-roadmap citation resolved: CompressedSensingRecovery 6.1 at its open head still defines the compressive width as an infimum over linear `A : E → ℝᵐ` and arbitrary decoders and cites 4.1 here for the general notion (its README, 6.1, 6.2 and Scope).
- Library declarations opened: none new; `algorithmError` and `minimalError` (`TauCetiRoadmap/QuasiMonteCarloSparseGridsAndTractability/Suggested.lean`, lines 398–405) read against the sentence.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 42 `sorry` warnings and no other warning or error. The diff changes no Lean statement, so no new one-tactic probe was due.
- Dependency check, with this roadmap placed after its last supplier: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. No file changed outside the folder.
- The pull request's title and description agree with this head: new roadmap, 42 theorems with `sorry`, 59 definitions, suppliers on main only, CompressedSensingRecovery related and not consumed.

Overlap check: read CompressedSensingRecovery (open; 6.1, 6.2 and Scope), and, as in the previous reviews, MonteCarloMultilevelAndSDESchemes, RotationDiscrepancy, ScatteredDataKernelInterpolation, LowRankRandomizedAndTensorApproximation (open), KernelsAndSpectralMethods, MathematicalStatisticsNonparametric (main); the minimal error with linear information for a general solution operator, information complexity and tractability: this roadmap (CompressedSensingRecovery cites 4.1 for it); Gelfand and compressive widths of a set and their comparison: CompressedSensingRecovery, a variant whose difference both texts state; the one-dimensional star discrepancy: ProbabilisticAndMetricNumberTheory; the supremum form of the maximum mean discrepancy: KernelsAndSpectralMethods; approximation numbers: Tau Ceti; nothing owned twice.

Source independence: changed passages only; 1 passage compared (the reworded sentence of 4.1, the roadmap's own, with no source locator), none shared; largest share DKS, about 54 of 104 locators, text and contents not readable; no layer added, removed or reordered, so the arrangement stands as compared in the earlier reviews (contents compared with BG: independent).

Research link: Layers 3 and 5 state the weighted-space lattice-rule and tractability theory of Dick–Kuo–Sloan (2013), Novak–Woźniakowski (2001) and Sloan–Woźniakowski (2002); Layer 4 the linear-information tractability of Novak–Woźniakowski (2008); Layer 6 the estimates of Bungartz–Griebel (2004, read). Rests on the README's references and on BG.

## Not verifiable

- NW (Novak–Woźniakowski, EMS Tracts 6, 2008), (4.3)–(4.5), p. 90 and (4.49)–(4.50), p. 148, cited in the item of 4.1 whose last sentence the change rewraps: no legal copy found.
- As in the earlier reviews: the DKS and remaining NW locators, NW01 and SW02, and the necessity directions of 5.2.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Not tested: DKS, the source with the largest share (about 54 of 104 locators), and NW could not be read legally; wording and arrangement were compared only with BG and Caf (`TauCetiRoadmap/QuasiMonteCarloSparseGridsAndTractability/README.md`, References).
- Licence: the README (Prior formalization) names the author's lean-NASC repository (Apache-2.0 by the README). Its `NASC/MonteCarlo.lean` declares `starDiscrepancy` and `faceDerivative`, names `Suggested.lean` also uses, with different binders; the file carries no licence header.
- Scope: three of the six sources are survey articles (Acta Numerica 1998, 2004, 2013); the necessity halves of 5.2 are cited to two primary papers that are behind a paywall.
