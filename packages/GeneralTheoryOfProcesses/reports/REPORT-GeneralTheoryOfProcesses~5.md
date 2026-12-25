Triage (claude) of REPORT-GeneralTheoryOfProcesses~5 at d92c37e
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 0, §0.3,
target 6 ("Vector measures with density (any measurable space, `B : E →L[ℝ] F →L[ℝ] G`)"), second
clause: "a function `g` with `‖g‖ ‖v‖` integrable against the variation of `μ` is integrable
against `μ.withDensity v B`", named `VectorMeasure.integrable_withDensity_of_integrable_norm_mul`.
The clause is present with the same wording on main `d92c37e`. Neither the target nor the
Conventions puts a measurability hypothesis on `g`: the Conventions fix the index and the
probability space and say only how measurability of processes is expressed. `Suggested.lean` does
not state this clause (its only use of `withDensity` of a vector measure is in a Stieltjes
statement). The name occurs nowhere else in the roadmaps on main.

**The pinned definitions (read in the pinned Mathlib).** In
`Mathlib/MeasureTheory/VectorMeasure/Integral.lean`, `VectorMeasure.Integrable μ f` abbreviates
`MeasureTheory.Integrable f μ.variation`, which includes a.e. strong measurability of `f` for
`μ.variation`. In `Mathlib/MeasureTheory/VectorMeasure/WithDensityVec.lean`, `μ.withDensity f B` is
`s ↦ ∫ᵛ x in s, f x ∂[B; μ]` when `f` is integrable against `μ`, and `0` otherwise. So the
conclusion of the clause contains the a.e. strong measurability of `g` for the variation of
`μ.withDensity v B`, while the hypothesis is a condition on the real function `‖g‖ ‖v‖` only, which
does not see the measurability of `g`.

**The counterexample, checked by hand.** Let `X = [0, 1]` with its Borel σ-algebra, `μ` Lebesgue
measure as a signed measure (`F = ℝ`), `E = G = ℝ`, `B` the multiplication, `v = 1`. Then `μ` is
its own variation, `v` is integrable (finite measure), and `μ.withDensity v B s = ∫ over s of 1 dμ
= μ s` for measurable `s`, so `μ.withDensity v B = μ`, with variation Lebesgue measure. Let `V` be
a subset of `[0, 1]` which is not Lebesgue measurable and `g = 1` on `V`, `g = -1` off `V`. Then
`‖g‖ ‖v‖ = 1`, which is integrable against the variation of `μ`. If `g` were integrable against
`μ`, it would be almost everywhere equal to a Borel function `h`, and `V` would differ from the
Borel set `{h = 1}` by a subset of a null set, hence be Lebesgue measurable. So `g` is not
integrable against `μ.withDensity v B`: the clause as written is false.

**The corrected statement is true, checked by hand.** Assume `g` a.e. strongly measurable for
`|μ|.withDensity ‖v‖ₑ` and `‖g‖ ‖v‖` integrable against `|μ|`. If `v` is not integrable against
`μ`, then `μ.withDensity v B = 0` and every function is integrable against it. If `v` is
integrable, `‖v‖ₑ` is a.e. measurable for `|μ|`, so the lower integral of `‖g‖ₑ` against
`|μ|.withDensity ‖v‖ₑ` is that of `‖g‖ₑ ‖v‖ₑ` against `|μ|`, which is finite: `g` is integrable
against `|μ|.withDensity ‖v‖ₑ`. The first clause of target 6 bounds the variation of
`μ.withDensity v B` by `‖B‖₊` times this measure, and integrability (measurability included)
passes to a measure dominated by a finite multiple. The added hypothesis follows from a.e. strong
measurability of `g` for `|μ|`, since `|μ|.withDensity ‖v‖ₑ` is absolutely continuous with respect
to `|μ|`.

**From the reporter (read as data in the diff of TauCeti pull request 66060; newer than the pin,
not re-elaborated).** `MeasureTheory.VectorMeasure.integrable_withDensity_of_integrable_norm_mul`
is stated there with the two hypotheses
`AEStronglyMeasurable f (μ.variation.withDensity fun x => ‖g x‖ₑ)` and
`Integrable (fun x => ‖f x‖ * ‖g x‖) μ.variation`, and conclusion
`(μ.withDensity g B).Integrable f`, with no completeness assumption and no hypothesis on the
density; its proof is the two-case argument above, through
`MeasureTheory.VectorMeasure.integrable_withDensity_of_integrable_withDensity_eNorm` (integrability
against `|μ|.withDensity ‖g‖ₑ` suffices) and `MeasureTheory.integrable_withDensity_eNorm_iff`. This
agrees with what I derived; the verdict rests on the counterexample and the pinned definitions,
not on the name.

The reporter's account also concerns two other clauses of target 6 (associativity of the integral,
and `μ.restrict s = μ`). They are not this job's anchor and are not judged here.

## Correction

`TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 0, §0.3, target 6, second clause.
Restate it with the measurability of `g`:

> a function `g` which is a.e. strongly measurable for the measure with density `‖v‖ₑ` against the
> variation of `μ` (in particular one a.e. strongly measurable for the variation of `μ`), and with
> `‖g‖ ‖v‖` integrable against the variation of `μ`, is integrable against `μ.withDensity v B`;
> more directly, a function integrable against the measure with density `‖v‖ₑ` against the
> variation of `μ` is integrable against `μ.withDensity v B`
> (`VectorMeasure.integrable_withDensity_of_integrable_norm_mul`,
> `VectorMeasure.integrable_withDensity_of_integrable_withDensity_eNorm`).

The name `VectorMeasure.integrable_withDensity_of_integrable_norm_mul` is kept; the second name is
optional and records the form from which the first follows. No hypothesis on `v`, on `B` or on
completeness is needed for this clause. No other item changes for this report: `Suggested.lean`
does not state the clause, and the first clause of target 6 (the bound on the variation) is what
the corrected statement uses. Where the Route or later sections of the README apply this clause to
a function `g`, that function must be a.e. strongly measurable for the variation of `μ`; the
person correcting the roadmap should check each such use when editing.
