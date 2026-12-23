Triage (claude) of REPORT-MeansMajorizationAndDiscreteInequalities~2 at aa5f008
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md`,
Layer 6, section 6.2, target `majorizes_iff_convexOrderLE`: "For nonempty `ι` and
`x, y : ι → ℝ`, `x ≺ y` exactly when the empirical law of `x` is below that of `y` in the convex
order", the empirical law being `TauCeti.Probability.empiricalFiniteMeasure`, described as "the
uniform probability measure on the family". The pin in
`TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/Suggested.lean` carries `[Nonempty ι]`.
The anchor is unchanged on main.

The statement as written is true, not false: it is the restriction to nonempty `ι` of a statement
that holds for every `Fintype`. The defect is the hypothesis, which is not needed and which the
roadmap's own rule forbids. Checked myself:

- The roadmap's Conventions, "Finite index types": "Statements valid for an empty type are stated
  without `Nonempty`; where a maximum or minimum of the entries appears, `[Nonempty ι]` is a
  hypothesis". Target 6.2 mentions no maximum or minimum of the entries, so the rule applies to it
  as soon as the statement holds for empty `ι`.
- Empty case, left side. With the definitions of `Suggested.lean` (`Majorizes` is a structure with
  `sum : ∑ j, a j = ∑ j, b j` and `sums : ∀ i : Fin (Fintype.card ι), maxSubsetSum i a ≤
  maxSubsetSum i b`): for empty `ι` both sums are empty, so `0 = 0`, and `Fin 0` has no element,
  so `sums` is vacuous. `Majorizes x y` holds.
- Empty case, right side. In the pinned Tau Ceti,
  `TauCeti/Probability/Process/EmpiricalMeasure.lean`, `empiricalFiniteMeasure` is defined for any
  `Fintype κ` as the sum over `κ` of `(card κ)⁻¹ • dirac (x i)`, with no `Nonempty` assumption,
  and `empiricalFiniteMeasure_of_isEmpty` states that it is `0` for an empty family.
  `ConvexOrderLE μ ν` in `Suggested.lean` is `Integrable id μ ∧ Integrable id ν ∧ ∀ φ convex,
  integrable under both, ∫ φ dμ ≤ ∫ φ dν`, for arbitrary measures (no probability assumption in
  the definition). For `μ = ν = 0` every function is integrable and every integral is `0`, so
  `ConvexOrderLE 0 0` holds. Both sides are true, so the equivalence holds for empty `ι`.
- Nonempty case: the route of 6.2 is unaffected.
  `TauCeti.Probability.integral_empiricalFiniteMeasure` at the pin also has no `Nonempty`
  hypothesis (for an empty family it reads `0 = 0⁻¹ • 0`).
- The README's gloss "the uniform probability measure on the family" is inaccurate for the object
  it names: the pinned docstring of `empiricalFiniteMeasure` says it is a probability measure for
  a nonempty index type and the zero measure for an empty family. The same gloss appears in the
  supplier list ("the uniform empirical law of a finite family"), which is harmless as worded.

Taken from the reporter, read as data: the merged Tau Ceti commit `aa61651` (pull request 19627,
file `TauCeti/Probability/StochasticOrder/Empirical.lean`) states
`majorizes_iff_convexOrderLE (x y : ι → ℝ)` without `[Nonempty ι]` and proves it by a case split
on `isEmpty_or_nonempty ι`, the empty case by `simp`. This agrees with the hand check above; the
verdict rests on the hand check and the pinned definitions, not on the commit.

The report's kind `false-statement` is not literally apt (nothing false is asserted about
nonempty `ι`); the substance, a superfluous hypothesis contrary to the roadmap's convention and
an inaccurate description of the empirical law, is right.

## Correction

Layer 6, section 6.2, `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md`,
target `majorizes_iff_convexOrderLE`: state it for every finite index type. For `x, y : ι → ℝ`
on a `Fintype` `ι`, `x ≺ y` exactly when the empirical law of `x` is below that of `y` in the
convex order. Describe the empirical law as Tau Ceti's
`TauCeti.Probability.empiricalFiniteMeasure`, the normalised sum of point masses
`(card ι)⁻¹ ∑ δ_(x i)`: the uniform probability measure on the family when `ι` is nonempty, the
zero measure when `ι` is empty (where both sides of the equivalence hold trivially). The proof
route gains one sentence: the empty case is immediate, and for nonempty `ι` the positive factor
`(card ι)⁻¹` cancels before applying 4.3's `majorizes_iff_forall_convexOn`. The citation of
Marshall–Olkin–Arnold, 4.B.3 and 4.B.4, and the *Needs* line stay as they are.

`TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/Suggested.lean`, pin
`majorizes_iff_convexOrderLE`: drop the instance argument `[Nonempty ι]`; the rest of the
statement is unchanged:
`theorem majorizes_iff_convexOrderLE (x y : ι → ℝ) : Majorizes x y ↔ ConvexOrderLE
(TauCeti.Probability.empiricalFiniteMeasure x : Measure ℝ)
(TauCeti.Probability.empiricalFiniteMeasure y : Measure ℝ)`.

No other item changes. The sentence of 6.1 "It is used for probability measures" can stay: the
definition of `ConvexOrderLE` is for arbitrary measures, and the empty-index case of 6.2 is the
one place where it is applied to the zero measure; a half-sentence saying so in 6.2 suffices.
