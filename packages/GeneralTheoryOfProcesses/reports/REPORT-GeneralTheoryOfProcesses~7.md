Triage (claude) of REPORT-GeneralTheoryOfProcesses~7 at 777bd5b
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 0, §0.3,
target 6, last sentence: "`μ.restrict s = μ` when the variation vanishes off `s`", with the name
`VectorMeasure.restrict_eq_self_of_variation_compl`. Target 6 is stated for "any measurable space";
the sentence puts no hypothesis on `s`, and neither the target nor the Conventions say that an
unqualified set is measurable (the Conventions instead ask for each statement with the fewest
assumptions). `Suggested.lean` does not pin this statement. The README is identical at the
reporter's commit `e671cef11136` and at main `777bd5b` (empty diff of the file).

**The pinned definitions, read by me.**

- `MeasureTheory.VectorMeasure.restrict` (pinned Mathlib,
  `Mathlib/MeasureTheory/VectorMeasure/Operations.lean`) is defined by cases on `MeasurableSet i`
  and is `0` otherwise; `restrict_not_measurable : ¬MeasurableSet i → v.restrict i = 0` is a
  theorem there.
- `MeasureTheory.VectorMeasure.variation` (pinned Mathlib,
  `Mathlib/MeasureTheory/VectorMeasure/Variation/Defs.lean`) is a `Measure X`, so "the variation
  vanishes off `s`", i.e. `μ.variation sᶜ = 0`, is a meaningful hypothesis for a nonmeasurable `s`
  (the outer-measure value of `sᶜ`).

**Counterexample, worked by hand.** Let `X = [0, 1]` with the Borel σ-algebra and `μ` Lebesgue
measure regarded as a real vector measure; its variation is Lebesgue measure. Let `N` be a
non-Borel subset of the Cantor set `C` (there are `2^𝔠` subsets of `C` and only `𝔠` Borel sets),
and `s = Nᶜ`. Then `s` is not measurable, `μ.variation sᶜ = μ.variation N ≤ μ.variation C = 0`, so
the hypothesis holds; but `μ.restrict s = 0` by `restrict_not_measurable`, while
`μ univ = 1 ≠ 0`. So the statement as written is false at the generality the sentence gives. This
is the reporter's example; I verified each step against the definitions above.

**With `s` measurable the statement holds.** For measurable `t`,
`μ.restrict s t = μ (t ∩ s) = μ (t \ sᶜ) = μ t`, the last step because `sᶜ` is measurable of zero
variation (pinned Tau Ceti: `MeasureTheory.VectorMeasure.apply_sdiff_of_variation_eq_zero`,
`TauCeti/MeasureTheory/VectorMeasure/Variation/Basic.lean`, which needs both sets measurable). The
converse also holds for measurable `s`: the variation of `μ.restrict s` is the restriction of the
variation, which gives `sᶜ` measure `0`.

**The replacing declaration, read in the linked pull request as data** (newer than the pin):
`MeasureTheory.VectorMeasure.restrict_eq_self_iff_variation_compl_eq_zero {s : Set X}
(hs : MeasurableSet s) : μ.restrict s = μ ↔ μ.variation sᶜ = 0`, in
`TauCeti/MeasureTheory/VectorMeasure/Variation/Basic.lean`, proved without `sorry` along the lines
above. It carries the measurability hypothesis and gives the roadmap's implication as its reverse
direction.

**Scope.** The reporter's account also lists two other omissions in target 6 (integrability
against `μ.withDensity v B`, and associativity of the integral). They are outside this job's
anchor and are not judged here.

## Correction

`TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 0, §0.3, target 6, last sentence:
restate the restriction clause with the measurability of `s`, for instance

> for a measurable set `s`, `μ.restrict s = μ` if and only if the variation of `μ` vanishes on the
> complement of `s`
> (`MeasureTheory.VectorMeasure.restrict_eq_self_iff_variation_compl_eq_zero`)

replacing the name `VectorMeasure.restrict_eq_self_of_variation_compl`. A remark that Mathlib's
restriction to a nonmeasurable set is `0`, so the hypothesis cannot be dropped, may be added. The
clause `‖ν s‖ ≤ (ν.variation s).toReal` (`norm_apply_le_toReal_variation`) in the same sentence is
not affected. No change to `Suggested.lean`, which does not state this item.
