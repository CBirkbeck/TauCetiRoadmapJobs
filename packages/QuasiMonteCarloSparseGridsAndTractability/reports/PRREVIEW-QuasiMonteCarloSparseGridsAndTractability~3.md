# Review of QuasiMonteCarloSparseGridsAndTractability (pull request #3238 at 79a7c2b)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 36 lines changed since 7e76ac4: the previous review had no findings, and its three small corrections and two format notes are all repaired, with no new problem in the repairs. The equivalence of 4.4 without `λ₂ > 0` was recomputed in the newly admitted cases and holds. One format note on wording, not blocking. What is left to the human reviewers is unchanged: Dick–Kuo–Sloan and Novak–Woźniakowski could not be read legally.

## N01 — "is larger for `s ≥ 3`" in 1.2 and 1.3 means "is at least as large"

In 1.2 (line 184) and 1.3 (line 216), Caflisch's recursive variation exceeds `V(f)` by the terms of the faces of codimension at least 2, counted `k! − 1` further times; for `s = 3` the difference is `∑_{|u| = 1} ∫ |∂f(y_u; 1)| dy_u`, which is `3` for `f = xyz` and `0` for `f = (1 − x)(1 − y)(1 − z)`. "Is no smaller, and strictly larger when such a face contributes" would be exact.

## Previous findings

The previous report (of 7e76ac4) had no findings (no R01). Its small corrections and format notes, against this head:

- C01 — repaired: "cf. [Caf, (5.8), p. 26]. Caflisch's variation is recursive (the full mixed derivative plus the variations of the restrictions to each face `xᵢ = 1`)"; 1.3 and the Koksma–Hlawka item likewise cite with "cf." (wording: N01).
- C02 — repaired: `h₁ : 0 < lam 1` is gone from `tensorComplexity_tractable_iff`; the README says "The source also assumes `λ₂ > 0`; it only excludes the trivial case `λ₂ = 0`".
- C03 — repaired: the description reads "QuadratureRulesAndPeanoKernels and ImportanceSamplingAndVarianceReduction (both on main) are Scope boundaries as well" and "59 definitions".
- N01 — repaired: "[BG, Lemma 3.7, (3.66), p. 175]".
- N02 — repaired: `c_λ = 2ζ(2λ)/(2π²)^λ` is in a code span.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.4 `tensorComplexity_tractable_iff`, without `λ₂ > 0` | `lam = (c, 0, 0, …)`, `0 ≤ c < 1`; `lam ≡ 0`; `lam j = (j+1)⁻²/2` | count `≤ 1` for `d ≥ 1`: both notions with `C = 1`, `p = 0`; decay with `C = 1`, any `r`; count `0`; `(∑ λⱼ^τ)^d ε^{−2τ}`, `∑ λⱼ^τ ≤ 1` for large `τ` | holds | none |
| 4.4 README sentence on `λ₂ = 0` | antitone, nonnegative, `lam 1 = 0` | `lam j = 0` for `j ≥ 1`; only the multi-index `(0, …, 0)` can have product `c^d > ε²` | holds | none |
| 1.2 `smoothVariation` against Caflisch (5.8) | `f = xyz`; `s = 2`, `f = xy`; `f = (1−x)(1−y)(1−z)` | faces `1 + 3 + 3 = 7`, recursion `1 + 3·3 = 10 = 7 + 3·(2! − 1)`; `3 = 3`; `1 = 1` | holds | N01 |
| 1.3 `koksmaHlawka`, "cf. [Caf, Theorem 5.1]" | Caflisch's bound with the larger variation | `D* V_HK ≤ D* V_Caf`, so the roadmap's inequality implies Caflisch's | holds | none |
| 6.3 route, Lemma 3.7 page | author's copy p. 29 against the journal's first page 147 | `29 + 146 = 175` | holds | none |

The rows for untouched statements stand as in the previous review, of 7e76ac4.

- Source locators checked against the text: 3 in the changed passages (Caf (5.8) and Theorem 5.1 at Caf lines 877–894, p. 26; BG Lemma 3.7 and (3.66) at BG lines 1300–1313, printed p. 175). NW Theorem 5.5, p. 177 (changed passage of 4.4) not readable.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 42 `sorry` warnings and no other warning or error.
- One-tactic probe of the changed theorem `tensorComplexity_tractable_iff`: `simp`, `rfl`, `infer_instance`, `norm_num` and `simp` with the three definitions unfolded all fail; its elaborated type has the binders `Antitone lam`, `∀ j, 0 ≤ lam j`, `lam 0 < 1`, as the README states.
- Cross-roadmap citation resolved: the new link to QuadratureRulesAndPeanoKernels points to a roadmap on main, whose scope leaves multidimensional and quasi-Monte Carlo rules out (its README line 449).
- Dependency check, against the merge order with this roadmap placed after its last supplier: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet, which is not a defect.
- The automatic checks passed on this head; no file changed outside the folder.
- The pull request's title and description agree with this head (new roadmap, 42 theorems, 59 definitions, suppliers on main only).

Overlap check: read MonteCarloMultilevelAndSDESchemes, RotationDiscrepancy, ScatteredDataKernelInterpolation, LowRankRandomizedAndTensorApproximation (open), KernelsAndSpectralMethods, MathematicalStatisticsNonparametric (main), as in the previous review; the change touches no owned object; the one-dimensional star discrepancy and Koksma's inequality: ProbabilisticAndMetricNumberTheory; the supremum form of the maximum mean discrepancy: KernelsAndSpectralMethods; approximation numbers: Tau Ceti; the multidimensional star discrepancy, Koksma–Hlawka, low-discrepancy points and sparse grids: this roadmap; nothing owned twice.

Source independence: changed passages only; 4 passages compared with 2 sources (Caf and BG), none shared; largest share DKS, about 54 of 104 locators, text and contents not readable; no layer added, removed or reordered, so the arrangement stands as compared in the previous review (contents compared with BG: independent).

Research link: Layers 3 and 5 state the weighted-space lattice-rule and tractability theory of Dick–Kuo–Sloan (2013), Novak–Woźniakowski (2001) and Sloan–Woźniakowski (2002); Layer 4 the linear-information tractability of Novak–Woźniakowski (2008); Layer 6 the estimates of Bungartz–Griebel (2004, read). Rests on the README's references and on BG.

## Not verifiable

- NW (Novak–Woźniakowski, EMS Tracts 6, 2008), Theorem 5.5, p. 177, cited in the changed item of 4.4, and that it assumes `λ₂ > 0`: no legal copy found; the statement without the hypothesis was checked by computation instead.
- DKS (Dick–Kuo–Sloan, Acta Numerica 2013), p. 176 and (3.15), cited in the changed passages of 1.2 and 1.3: the publisher's page is not an open copy and no author's copy was found.
- As in the previous review: the remaining DKS and NW locators, NW01 and SW02, and the necessity directions of 5.2.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Not tested: DKS, the source with the largest share (about 54 of 104 locators), and NW could not be read legally; wording and arrangement were compared only with BG and Caf (`TauCetiRoadmap/QuasiMonteCarloSparseGridsAndTractability/README.md`, References).
- Licence: the README (Prior formalization) names the author's lean-NASC repository (Apache-2.0 by the README). Its `NASC/MonteCarlo.lean` declares `starDiscrepancy` and `faceDerivative`, names `Suggested.lean` also uses, with different binders; the file carries no licence header.
- Scope: three of the six sources are survey articles (Acta Numerica 1998, 2004, 2013); the necessity halves of 5.2 are cited to two primary papers that are behind a paywall.
