Triage (claude) of REPORT-RiskMeasures~2 at 45ea228
Verdict: confirmed

## Evidence

What the roadmap asserts (`TauCetiRoadmap/RiskMeasures/README.md` at `45ea228`; the file is
unchanged since the commit the reporter read, its only commit being the one that added the roadmap):

- Conventions, "Laws of positions": for a position that is not almost everywhere measurable,
  `P.map X` is the zero measure.
- 3.1, Checks, "Measurability is needed" (the anchor): on two points with the trivial σ-algebra,
  `X = (0, 1)` is not measurable, `P.map X = 0`, the upper quantile of the zero measure at `t < 1`
  is `0`, and `VaR_t(X + m) = 0 ≠ −m`.
- 4.2, Checks, last sentence: "Measurability is needed as in 3.1, since `P.map X = 0` gives
  `AVaR_t = 0`."

What I checked myself in the pinned libraries:

- Pinned Mathlib, `Mathlib/MeasureTheory/Measure/Map.lean`, `MeasureTheory.Measure.map`: the
  definition has three branches. If `AEMeasurable f μ` it is the pushforward of the measurable
  modification; otherwise it is `0` if `μ = 0`, and otherwise `dirac Classical.ofNonempty`. The
  same file states `map_of_not_aemeasurable_of_ne_zero`: for `¬AEMeasurable f μ` and `μ ≠ 0`,
  `μ.map f = dirac Classical.ofNonempty`. So for a probability measure `P` (never `0`) and a
  position that is not almost everywhere measurable, `P.map X` is a Dirac measure at an unspecified
  real, not the zero measure. The three README sentences above are false for the pinned Mathlib.
- The example itself is sound as a non-measurable position: with the trivial σ-algebra and `P` a
  probability measure, the only null set is `∅`, so almost everywhere measurable means measurable,
  and neither `X = (0, 1)` nor `X + m` is measurable.
- The conclusion of the check survives with the corrected value. Write `c` for the real
  `Classical.ofNonempty`. It does not depend on the map, so `P.map X = P.map (X + m) = dirac c`.
  Pinned Tau Ceti, `TauCeti/Probability/Distributions/Dirac.lean`,
  `MeasureTheory.Measure.upperQuantile_dirac`: `(dirac a).upperQuantile t = a` for `0 ≤ t < 1`.
  With `valueAtRisk μ t = -μ.upperQuantile t` (`TauCetiRoadmap/RiskMeasures/Suggested.lean`) this
  gives `VaR_t(X + m) = VaR_t(X) = −c` for `0 < t < 1`, which is not `VaR_t(X) − m` when `m ≠ 0`.
  Likewise `averageValueAtRisk (dirac c) t = t⁻¹ ∫_{(0,t)} (−c) ds = −c` for `0 < t < 1`, the same
  for `X` and `X + m`, so the 4.2 check also survives with `−c` in place of `0`.
- No stated target is affected: `valueAtRisk_monotone_cash_homogeneous` and
  `averageValueAtRisk_coherent` in `TauCetiRoadmap/RiskMeasures/Suggested.lean` carry
  `AEMeasurable X P` on every clause, and no route in the README uses the junk value. The error is
  confined to one convention sentence and two Checks bullets.
- The 2.1 check that a Bochner integral of the non-measurable `X = (1, 2)` is `0` is a different
  junk value (the integral, not `Measure.map`) and is not touched by this report.

Taken from the reporter: only the pointer to the three-branch definition, which I read in the
pinned source as above. I did not need the linked Tau Ceti pull request.

## Correction

All in `TauCetiRoadmap/RiskMeasures/README.md`; `Suggested.lean` needs no change.

- **Conventions, "Laws of positions".** Replace the junk-value sentence: for a position that is
  not almost everywhere measurable, Mathlib's `P.map X` is a junk value, namely the zero measure
  when `P = 0` and otherwise the Dirac measure at a real number chosen by `Classical.ofNonempty`,
  the same real for every such position; for a probability measure it is this Dirac measure. The
  statements assume `AEMeasurable X P` where it matters (unchanged).
- **Layer 3, 3.1, Checks, "Measurability is needed".** Restate: with the trivial σ-algebra on two
  points, `X = (0, 1)` and `X + m` are not almost everywhere measurable, so `P.map X` and
  `P.map (X + m)` are the same Dirac measure `δ_c` (`c` the junk real above); by Tau Ceti's
  `MeasureTheory.Measure.upperQuantile_dirac` its upper quantile at `0 < t < 1` is `c`, so
  `VaR_t(X + m) = VaR_t(X) = −c`, which differs from `VaR_t(X) − m` for every `m ≠ 0`.
- **Layer 4, 4.2, Checks, last sentence.** Restate: measurability is needed as in 3.1, since for
  a position that is not almost everywhere measurable the law is the same Dirac measure `δ_c` for
  `X` and for `X + m`, giving `AVaR_t(X + m) = AVaR_t(X) = −c` for `0 < t < 1`.
