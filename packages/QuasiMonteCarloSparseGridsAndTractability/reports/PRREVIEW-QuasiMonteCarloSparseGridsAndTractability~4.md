# Review of QuasiMonteCarloSparseGridsAndTractability (pull request #3238 at 2b356dc)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 20 lines changed since 79a7c2b: the previous review had no findings, its one format note is repaired, and the new sentence of 4.1 relating the compressive width of CompressedSensingRecovery to the minimal error was checked against both definitions and holds. One small correction (the description does not name the open roadmap the README now points to) and one format note (a pull-request number in the README), neither blocking. What is left to the human reviewers is unchanged: Dick–Kuo–Sloan and Novak–Woźniakowski could not be read legally.

## C01 — The description does not say that the README now points to CompressedSensingRecovery, a roadmap that is still an open pull request

The new sentence of 4.1 (lines 485–487) names "CompressedSensingRecovery 6.1", which is not on main, while the description still reads "Suppliers, open PRs: none. CombinatorialDiscrepancy (#2999) and MonteCarloMultilevelAndSDESchemes (#3236) are Scope boundaries, not suppliers". A reader of the description cannot tell that, if this roadmap merges first, 4.1 points for a time to a roadmap main does not have. Nothing is consumed (the pointer is commentary, and that roadmap cites 4.1 here as the owner of the general notion), so a clause suffices, for instance: "CompressedSensingRecovery (#3315) is related in 4.1 (its compressive width is the identity case of the minimal error) and is not consumed."

## N01 — A pull-request number stands in the README

In 4.1, line 486, "CompressedSensingRecovery 6.1 (#3315)": cross-roadmap citations name the roadmap and its section only, since the number means nothing once the pull request is merged. Drop "(#3315)".

## Previous findings

The previous report (of 79a7c2b) had no findings (no R01). Its one format note, against this head:

- N01 — repaired: "for `s ≥ 3` it is no smaller and strictly larger when a face of codimension at least `2` contributes (for `s = 3` it exceeds `V(f)` by `3` at `f = xyz` and equals it at `f = (1 − x)(1 − y)(1 − z)`)"; 1.3 and the Koksma–Hlawka item likewise say "no smaller".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `smoothVariation` against Caflisch's recursion (5.8) | `s = 3`: `f = xyz`, `f = (1−x)(1−y)(1−z)`; `s = 2`: `f = xy` | `V = 1 + 3 + 3 = 7`, recursion `1 + 3·(1 + 2·1) = 10`, excess `3`; restrictions to `xᵢ = 1` vanish, `1 = 1`; `1 + 2 = 3` both | holds | none |
| 1.2 "a face of codimension `k` is counted `k!` times" | `s = 3`, `u` of size 3, 2, 1 (`k = 0, 1, 2`) | recursion reaches the face by the orders of fixing its `k` coordinates: `1, 1, 2`; excess `(2! − 1)·∑_{\|u\|=1}` | holds | none |
| 1.3 `koksmaHlawka`, "recursive variation … no smaller" | Caflisch's bound against the roadmap's | `D* V_HK ≤ D* V_Caf`, so the stated inequality implies Caflisch's Theorem 5.1 | holds | none |
| 4.1 `minimalError` with `Λ^all`, `S = id`, `F = K`, against the compressive width | finite-dimensional `E`; `K = {x₀}`, `m = 0`; ℓ¹ ball of ℝ² in ℓ², `m = 0` | linear `A : E → ℝᵐ` = `m` continuous functionals, both infima of `sup_K ‖x − φ(Ax)‖` in `ℝ≥0∞`; `0 = 0` (constant `φ = x₀`); `1 = 1` | holds | C01, N01 |

The rows for untouched statements stand as in the previous review, of 79a7c2b.

- Source locators checked against the text: 2 in the changed passages (Caf (5.8) and Theorem 5.1, Caf lines 877–894, p. 26: the definition is recursive over the restrictions to `xᵢ = 1`). DKS p. 176 and (3.15) (changed passages of 1.2 and 1.3, in the seeded sample) not readable.
- Cross-roadmap citation resolved: CompressedSensingRecovery 6.1 at its open head defines the compressive width as an infimum over linear `A : E → ℝᵐ` and arbitrary decoders, in `ℝ≥0∞`, and says that 4.1 here owns the general notion (its README, 6.1 and Scope).
- Library declarations opened: none new; the definitions `algorithmError` and `minimalError` of `Suggested.lean` (lines 398–405) were read against the new sentence.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 42 `sorry` warnings and no other warning or error. The diff changes no Lean statement, so no new one-tactic probe was due.
- Dependency check, against the merge order with this roadmap placed after its last supplier: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet, which is not a defect.
- Automatic checks: all passed except the rule against pull-request numbers in the README (N01). No file changed outside the folder.
- The pull request's title and description agree with this head (new roadmap, 42 theorems, 59 definitions, suppliers on main only) except for C01.

Overlap check: read CompressedSensingRecovery (open; 6.1, 6.2 and Scope), and, as in the previous review, MonteCarloMultilevelAndSDESchemes, RotationDiscrepancy, ScatteredDataKernelInterpolation, LowRankRandomizedAndTensorApproximation (open), KernelsAndSpectralMethods, MathematicalStatisticsNonparametric (main); the minimal error with linear information for a general solution operator, information complexity and tractability: this roadmap (CompressedSensingRecovery cites 4.1 for it); Gelfand and compressive widths of a set, with possibly discontinuous measurements, and their comparison: CompressedSensingRecovery, a variant whose difference both texts state; the one-dimensional star discrepancy: ProbabilisticAndMetricNumberTheory; the supremum form of the maximum mean discrepancy: KernelsAndSpectralMethods; approximation numbers: Tau Ceti; nothing owned twice.

Source independence: changed passages only; 3 passages compared with 1 source (Caf), none shared; largest share DKS, about 54 of 104 locators, text and contents not readable; no layer added, removed or reordered, so the arrangement stands as compared in the earlier reviews (contents compared with BG: independent).

Research link: Layers 3 and 5 state the weighted-space lattice-rule and tractability theory of Dick–Kuo–Sloan (2013), Novak–Woźniakowski (2001) and Sloan–Woźniakowski (2002); Layer 4 the linear-information tractability of Novak–Woźniakowski (2008); Layer 6 the estimates of Bungartz–Griebel (2004, read). Rests on the README's references and on BG.

## Not verifiable

- DKS (Dick–Kuo–Sloan, Acta Numerica 2013), p. 176 and (3.15), cited in the changed passages of 1.2 and 1.3: the publisher's page is not an open copy and no author's copy was found; the comparison with Caflisch's variation was computed instead.
- NW (Novak–Woźniakowski, EMS Tracts 6, 2008), (4.3)–(4.5), p. 90 and (4.49)–(4.50), p. 148, cited in the item of 4.1 the change extends: no legal copy found.
- As in the earlier reviews: the remaining DKS and NW locators, NW01 and SW02, and the necessity directions of 5.2.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Not tested: DKS, the source with the largest share (about 54 of 104 locators), and NW could not be read legally; wording and arrangement were compared only with BG and Caf (`TauCetiRoadmap/QuasiMonteCarloSparseGridsAndTractability/README.md`, References).
- Licence: the README (Prior formalization) names the author's lean-NASC repository (Apache-2.0 by the README). Its `NASC/MonteCarlo.lean` declares `starDiscrepancy` and `faceDerivative`, names `Suggested.lean` also uses, with different binders; the file carries no licence header.
- Scope: three of the six sources are survey articles (Acta Numerica 1998, 2004, 2013); the necessity halves of 5.2 are cited to two primary papers that are behind a paywall.
