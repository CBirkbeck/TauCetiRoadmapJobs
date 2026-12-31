Triage (claude) of REPORT-HadamardProductsAndDFiniteSeries~1 at 407368f
Verdict: confirmed

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`, Layer 2
(2.3), `isRational_toMvPowerSeries_iff` says, for a field `K`, an index `i : σ` and `f : K⟦X⟧`, that
`f.toMvPowerSeries i` is rational in several variables (`Q * F = P`, `Q ≠ 0`) iff
`Sequences.IsRational f`. That predicate is not imported: the file defines it itself, under the
heading "Copied from ClassicalArithmeticCompletion §2.26", as
`∃ P Q : Polynomial K, Q.coeff 0 ≠ 0 ∧ f * Q = P`. The same body is the definition in
`TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` (Layer 2, `Sequences.IsRational`) and
in §2.26 of that roadmap's README. The files of the roadmap are unchanged between `3c5c0564d90c` and
`407368f` except `STATUS.md` and `PROGRESS.md`, so the anchor is still on main as quoted.

What I checked myself.

- The pinned Tau Ceti (`9843f4f` in `lake-manifest.json`) has neither `Sequences.IsRational` nor
  `PowerSeries.IsRational`: there is no `TauCeti/RingTheory/PowerSeries/Rational.lean` and no
  `namespace Sequences` in the pinned tree. Against the pin the copy is therefore the only way the
  statement could be written, and the statement is mathematically correct as it stands.
- On Tau Ceti main, `TauCeti/RingTheory/PowerSeries/Rational.lean` (added by TauCeti#70493) defines
  `PowerSeries.IsRational f` over a commutative ring `R` as
  `∃ P Q : R[X], IsUnit (Q.coeff 0) ∧ f * (Q : R⟦X⟧) = P`. Over a field `IsUnit (Q.coeff 0)` is
  `Q.coeff 0 ≠ 0`, so this is the predicate of ClassicalArithmeticCompletion §2.26 with the same
  order of factors and the same witnesses: the two are equivalent by unfolding, with no mathematics
  in between. A code search of Tau Ceti main finds no `Sequences.IsRational`.
- The file `TauCeti/RingTheory/MvPowerSeries/Rational.lean` at the merged commit `4f0bcf8` (read
  as data) states
  `MvPowerSeries.isRational_toMvPowerSeries_iff (i : σ) {f : PowerSeries R} :
  IsRational (f.toMvPowerSeries i) ↔ PowerSeries.IsRational f` for a noetherian commutative ring
  `R`, where `MvPowerSeries.IsRational` asks for a denominator in
  `nonZeroDivisors (MvPolynomial σ R)`; `MvPowerSeries.isRational_iff_exists_ne_zero` in the same
  file turns that into `Q ≠ 0` over a domain. A field is a noetherian domain, so this theorem
  specialises to the roadmap's 2.3 item with `PowerSeries.IsRational` in place of
  `Sequences.IsRational`. I read the statements, not the proofs.
- The roadmap's own `STATUS.md` and `PROGRESS.md` on main already record that Tau Ceti built
  `PowerSeries.IsRational` as "its own predicate, not the ClassicalArithmeticCompletion
  `Sequences.IsRational` that the README names", and that 2.1, 2.2, 3.1 and 4.1 were proved
  against it.

Conclusion. The statement is right in substance; the name is stale. The one-variable rationality
predicate that the library now carries is `PowerSeries.IsRational`, and no declaration
`Sequences.IsRational` exists or is being built in Tau Ceti, so a pin that reaches TauCeti#70493
leaves the roadmap with a local copy of a predicate the library owns under another name. This is
the kind `stale-name` as reported.

Taken from the reporter, not re-proved: that the converse direction of the merged theorem needs
the noetherian hypothesis (the counterexample over `ℤ + Xℚ[X]`); it does not bear on the field
case the roadmap states.

Two limits on the report's account. First, the anchor is not the only place: every item of the
roadmap stated with `Sequences.IsRational` has the same stale name (listed below), and the name
originates in ClassicalArithmeticCompletion §2.26, which still plans it. Second, the correction
cannot be applied to `Suggested.lean` at the present pin, because `PowerSeries.IsRational` is
newer than the pinned Tau Ceti; it needs a pin that contains TauCeti#70493.

## Correction

One-variable rationality in this roadmap should be the library predicate `PowerSeries.IsRational`
(`TauCeti/RingTheory/PowerSeries/Rational.lean`: `f * Q = P` with `Q(0)` a unit, over a commutative
ring; over a field, `Q(0) ≠ 0`), not a copy of `Sequences.IsRational`.

`TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`, once the Tau Ceti pin contains
`TauCeti/RingTheory/PowerSeries/Rational.lean`:

- Remove the section "Copied from ClassicalArithmeticCompletion §2.26" (the local
  `Sequences.IsRational`) and import `TauCeti.RingTheory.PowerSeries.Rational`.
- Layer 2 (2.3), `isRational_toMvPowerSeries_iff`: restate as
  `IsRational (f.toMvPowerSeries i) ↔ _root_.PowerSeries.IsRational f` (the `_root_` is needed
  because the file opens its own `PowerSeries` namespace). The item is kept, not deleted; it is
  closed by `MvPowerSeries.isRational_toMvPowerSeries_iff` of Tau Ceti.
- The same replacement in the other items that use the predicate: Layer 2 (2.1) the two
  characterisations at the head of the `Sequences` block (any nonzero denominator; finite
  dimension of the span of shifts), `Sequences.IsRational.map`, `Sequences.IsRational.rescale`;
  (2.2) `Sequences.IsRational.hadamard`; Layer 3 (3.1) `Sequences.IsRational.isAlgebraic`;
  Layer 4 (4.1) `Sequences.IsRational.isAlgebraic_hadamard`; Layer 3 (3.2)
  `algDegree_eq_one_iff`; and the module docstring that lists these names. Their library names
  are in the `PowerSeries.IsRational` namespace (`PowerSeries.IsRational.map`, `.rescale`,
  `.hadamard`, `.isAlgebraic`, `PowerSeries.isRational_iff_exists_ne_zero`,
  `PowerSeries.isRational_iff_finite_span_shifts`).

`TauCetiRoadmap/HadamardProductsAndDFiniteSeries/README.md`: in the conventions ("Rational
series"), Layer 2 (2.1, 2.2, 2.3), Layer 3 (3.1, 3.2) and Layer 4 (4.1), name the one-variable
predicate `PowerSeries.IsRational` and say that over a field it is the predicate of
ClassicalArithmeticCompletion §2.26 (`Q(0) ≠ 0`). The citation of §2.26 stays for what that
section supplies beyond the predicate (the subring, inversion, the rational-function and
linear-recurrence characterisations).

Outside this roadmap, for the person correcting it to weigh:
`TauCetiRoadmap/ClassicalArithmeticCompletion` §2.26 (README and `Suggested.lean`, Layer 2) is
where `Sequences.IsRational` is planned; the same predicate now exists in Tau Ceti as
`PowerSeries.IsRational`, so that section has the same stale name at its source.
