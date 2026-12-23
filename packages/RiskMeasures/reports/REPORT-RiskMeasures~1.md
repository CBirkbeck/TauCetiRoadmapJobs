Triage (claude) of REPORT-RiskMeasures~1 at 45ea228
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/RiskMeasures/README.md`, Conventions, "Laws of
positions" (lines 81–84): for a probability measure `P` and a position `X` that is not almost
everywhere measurable, "`P.map X` is the zero measure (a junk value)". The same claim is used
twice more: in the Checks of 3.1 (lines 368–370: "`P.map X = 0`, the upper quantile of the zero
measure at `t < 1` is `0`, and `VaR_t(X + m) = 0 ≠ −m`") and in the Checks of 4.2 (line 482:
"since `P.map X = 0` gives `AVaR_t = 0`"). The README on main is unchanged since the commit the
reporter read (its only commit is the one that added the roadmap), so the anchor is present as
quoted.

What I checked myself, in the pinned Mathlib (`Mathlib/MeasureTheory/Measure/Map.lean`):

- The definition of `MeasureTheory.Measure.map f μ` has three branches: `mapₗ (hf.mk f) μ` if
  `AEMeasurable f μ`; otherwise `0` if `μ = 0`; otherwise `dirac Classical.ofNonempty`, with the
  `Nonempty β` instance obtained from `nonempty_of_not_aemeasurable`.
- `Measure.map_of_not_aemeasurable_of_ne_zero` states exactly this: for `¬AEMeasurable f μ` and
  `μ ≠ 0`, `μ.map f = dirac Classical.ofNonempty`.

A probability measure is nonzero, so in the setting of the convention (`P` a probability measure)
the zero branch never applies: the junk law is a Dirac mass at a point `c'` of `ℝ` chosen by
`Classical.ofNonempty`, a probability measure, not the zero measure. The README's sentence is
false for every `P` it speaks about.

The two Checks worked by hand with the correct junk value (definitions: `valueAtRisk μ t =
−μ.upperQuantile t`, Tau Ceti's `upperQuantile μ t = sInf {x | t < cdf μ x}`,
`averageValueAtRisk μ t = t⁻¹ ∫_(0,t) valueAtRisk μ s ds`, as in the README and
`TauCetiRoadmap/RiskMeasures/Suggested.lean`):

- The example itself stands. On two points with the trivial σ-algebra and a probability measure
  `P`, the only null set is empty, so an almost everywhere measurable function is a constant;
  `X = (0, 1)` and `X + m` are both not almost everywhere measurable.
- Both laws are the same measure `dirac c'`: the chosen point depends only on the type `ℝ`
  (the `Nonempty ℝ` instances are proofs, so the two terms agree by proof irrelevance).
- The distribution function of `dirac c'` is `0` below `c'` and `1` from `c'` on, so for
  `0 < t < 1` the set `{x | t < F(x)}` is `[c', ∞)` and the upper quantile is `c'`. Hence
  `VaR_t(X + m) = VaR_t(X) = −c'`, not `0`, and this differs from `VaR_t(X) − m` exactly when
  `m ≠ 0`. Likewise `AVaR_t(X + m) = AVaR_t(X) = t⁻¹ · t · (−c') = −c'`.

So the conclusion of both Checks (measurability is needed for cash invariance) remains true, but
the values they compute (`P.map X = 0`, upper quantile `0`, `VaR = 0`, `AVaR_t = 0`) are wrong.

Scope of the damage. No theorem statement depends on the claim: `Suggested.lean` states
`valueAtRisk_monotone_cash_homogeneous` and `averageValueAtRisk_coherent` under
`AEMeasurable X P`, and the README states 3.1 and 4.2 "on almost everywhere measurable
positions". The error is in one convention sentence and two necessity checks.

Taken from the reporter: only the pointer to the Mathlib definition and the form of the
corrected example, both of which I verified above. I did not need the linked pull request.

## Correction

All in `TauCetiRoadmap/RiskMeasures/README.md`; `Suggested.lean` needs no change.

1. Conventions, "Laws of positions". Replace the junk-value sentence by: for a position that is
   not almost everywhere measurable, `P.map X` is a junk value, which for a probability measure
   `P` (indeed for any nonzero `P`) is the Dirac mass at a point of `ℝ` chosen by
   `Classical.ofNonempty` (Mathlib `Measure.map_of_not_aemeasurable_of_ne_zero`), the same law
   for every such position; it is the zero measure only when `P = 0`. The statements assume
   `AEMeasurable X P` where it matters (unchanged).

2. Layer 3, 3.1, Checks, "Measurability is needed". Restate as: with the trivial σ-algebra on
   two points, `X = (0, 1)` and `X + m` are not almost everywhere measurable, so both have the
   same junk law `δ_{c'}`; its upper quantile at `0 < t < 1` is `c'`, hence
   `VaR_t(X + m) = VaR_t(X) = −c' ≠ VaR_t(X) − m` for `m ≠ 0`.

3. Layer 4, 4.2, Checks, last sentence. Restate as: measurability is needed as in 3.1, since the
   junk law `δ_{c'}` is shared by `X` and `X + m` and gives `AVaR_t(X + m) = AVaR_t(X) = −c'`.
