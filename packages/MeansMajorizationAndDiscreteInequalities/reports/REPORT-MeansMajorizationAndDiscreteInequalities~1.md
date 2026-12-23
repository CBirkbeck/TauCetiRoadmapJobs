Triage (claude) of REPORT-MeansMajorizationAndDiscreteInequalities~1 at 06c4e71
Verdict: confirmed

## Evidence

The pinned statement is not false: with `[Nonempty ι]` it is a true theorem. What is wrong is
narrower than the report's kind `false-statement` says: the pin and the README target carry a
hypothesis that the statement does not need, against the roadmap's own convention, and one README
sentence describes the empirical measure inaccurately. That is "right in substance but imprecise",
so the verdict is confirmed, with the correction below. The roadmap folder is unchanged between the
commit the reporter read (`e71f844d8a9b`) and main (`06c4e71`) except for `PROGRESS.md` and
`STATUS.md`, so the anchor reads the same at both.

What the roadmap asserts (read in place).

- `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/Suggested.lean`, Layer 6, pin
  `majorizes_iff_convexOrderLE [Nonempty ι] (x y : ι → ℝ)`: `Majorizes x y` iff
  `ConvexOrderLE` of the two `TauCeti.Probability.empiricalFiniteMeasure` laws, for a `Fintype ι`.
- `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md` §6.2: "For nonempty `ι` and
  `x, y : ι → ℝ`, ...", and "The empirical law is Tau Ceti's
  `TauCeti.Probability.empiricalFiniteMeasure`, the uniform probability measure on the family."
- The same README, Conventions, "Finite index types": "Statements valid for an empty type are
  stated without `Nonempty`; where a maximum or minimum of the entries appears, `[Nonempty ι]` is
  a hypothesis". Neither side of 6.2 contains a maximum or minimum of the entries, so by the
  roadmap's own rule the hypothesis belongs there only if the empty case fails. Keeping it is
  therefore not a free choice of the roadmap.

The empty case, checked by hand against the definitions in the pin and in the pinned Tau Ceti.

- `Majorizes x y` (structure in `Suggested.lean`, Layer 4): field `sum` is
  `∑ j, x j = ∑ j, y j`, which is `0 = 0` over an empty `ι`; field `sums` is quantified over
  `Fin (Fintype.card ι) = Fin 0`, which is empty. So `Majorizes x y` holds for every `x, y` on an
  empty `ι`.
- `TauCeti.Probability.empiricalFiniteMeasure` (pinned Tau Ceti,
  `TauCeti/Probability/Process/EmpiricalMeasure.lean`) is defined for any `Fintype κ` as
  `∑ i, (card κ)⁻¹ • δ_(x i)` with no `Nonempty` argument; the pinned simp lemma
  `empiricalFiniteMeasure_of_isEmpty` states it is `0` for an empty family, and the module and
  definition docstrings say the same. `IsProbabilityMeasure` and `mass = 1` are stated there only
  under `[Nonempty κ]`.
- `ConvexOrderLE μ ν` (definition in `Suggested.lean`, Layer 6) is
  `Integrable id μ ∧ Integrable id ν ∧ ∀ φ convex, integrable under both, ∫ φ dμ ≤ ∫ φ dν`, with
  no probability-measure hypothesis. For `μ = ν = 0`: every function is integrable for the zero
  measure, and both integrals are `0`, so `ConvexOrderLE 0 0` holds.
- Hence for empty `ι` both sides of the equivalence are true and the equivalence holds. For
  nonempty `ι` it is the pinned statement. So the statement holds for every `Fintype ι`.
- The README's proof route does not use nonemptiness either: its two inputs,
  `majorizes_iff_forall_convexOn` (4.3) and `convexOrderLE_iff_stopLoss` /
  `ConvexOrderLE.integrable_and_integral_le` (6.1), are pinned without `[Nonempty ι]` (6.1 asks for
  probability measures, which is where a nonempty-only route would need a case split; the empty
  case is the two lines above).

Taken from the reporter and not checked by me: that the linked Tau Ceti pull request proves the
statement without the instance. I did not read the merged proof and did not elaborate anything; the
verdict rests on the hand argument above, which is independent of it.

Not part of the defect: the pin's other uses of `[Nonempty ι]` (`tendsto_powerMean_atTop_atBot`,
`quasiArithMean_mem_Icc`) state `Finset.univ.sup'` / `inf'` and need it.

## Correction

Layer 6, item 6.2, in two files; nothing is deleted and no other item changes.

- `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/Suggested.lean`: state
  `majorizes_iff_convexOrderLE` without the instance argument `[Nonempty ι]`, i.e. for
  `(x y : ι → ℝ)` over the section's `[Fintype ι]`, with the conclusion unchanged.
- `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md` §6.2, Target: drop "For
  nonempty `ι`", so that the target reads for every finite index type `ι` and `x, y : ι → ℝ`.
  Replace the description of `TauCeti.Probability.empiricalFiniteMeasure` as "the uniform
  probability measure on the family" by an accurate one: it is the normalised counting measure
  `(card ι)⁻¹ ∑ i δ_(x i)` of the family, a probability measure when `ι` is nonempty and the zero
  measure when `ι` is empty.
- Same section, Proof route: add that for empty `ι` both sides hold trivially (empty sums and no
  index `k` on the majorization side; both laws are the zero measure on the convex-order side), and
  that the stated route through `TauCeti.Probability.integral_empiricalFiniteMeasure` and 4.3 is
  the nonempty case, where the laws are probability measures as 6.1 requires.
