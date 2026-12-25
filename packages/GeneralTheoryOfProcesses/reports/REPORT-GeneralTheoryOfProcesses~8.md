Triage (claude) of REPORT-GeneralTheoryOfProcesses~8 at 8a9057b
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, §4.4, target 2
("Admissible settings"): for admissible `S`, "pull-out: for a bounded real
`S.measurableSpace`-measurable `Z`, `Z Y` is a projection of `Z X` (`IsProjection.mul_left`)". The
only hypotheses in force at that point are "For admissible `S`" and, implicitly, that `Y` is a
projection of `X`. The sentence "For `P` finite: ..." begins after the pull-out, and the conventions
of the README (§ "Probability space and filtration") say `P` is "assumed finite
(`[IsFiniteMeasure P]`) where a statement needs it", so no finiteness is in force for the pull-out;
neither is integrability of `X` (target 1 states it explicitly for additivity, target 2 for
`isProjection_self` and the characterization, so its absence here is not a standing convention).
`TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean` does not pin the pull-out; it pins the
definitions `ProjectionSetting`, `IsProjection` and `ProjectionSetting.IsAdmissible`, which I used
below.

**The statement as written is false; counterexample checked by hand against the pinned
definitions.** Mathlib's `MeasureTheory.condExp` (pinned,
`Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean`) is `0` unless the trimmed
measure is σ-finite and the function is integrable.

Take `ι` a one-point order (so `⊥` is its point), `Ω = ℕ` with the σ-algebra of all subsets, `P`
the counting measure, `E = ℝ`. Let `S.times` be all maps `Ω → WithTop ι`, `S.measurableSpace` all
subsets of `ι × Ω`, and `S.past τ` the sets that contain `{τ = ⊤}` or are disjoint from it (a
σ-algebra: the unions of blocks of the partition into `{τ = ⊤}` and the singletons of `{τ ≠ ⊤}`).

- Admissible (fields of `ProjectionSetting.IsAdmissible` in `Suggested.lean`): `IsSectionClass`
  holds because every map is measurable and `S.times` is everything; `le_generateFrom` holds because
  `stochIco σ ⊤` with `σ = ⊥` on `A` and `⊤` off `A` is `ι × A`, so every set is a generator;
  `past_le` is trivial; `Prod.snd '' (stochGraph τ ∩ B) ⊆ {τ ≠ ⊤}` is disjoint from `{τ = ⊤}`, hence
  in `S.past τ`; `piecewise_top_mem` is trivial.
- `Y = 0` is a projection of `X = 1`: for `τ` with `A = {τ ≠ ⊤}`, the variable is `1_A`. If `A` is
  infinite, `1_A` is not integrable. If `A` is finite, `Aᶜ` is nonempty and infinite and every set
  of `S.past τ` meeting `Aᶜ` contains it, so no countable cover by sets of finite measure exists and
  the trimmed measure is not σ-finite. Either way the conditional expectation is `0 = Y_τ 1_A`.
- With `Z t ω = 1_{ω = 0}` (bounded, measurable): `Z Y = 0`, `Z X = Z`. At `τ = ⊥` constant,
  `{τ = ⊤} = ∅`, so `S.past τ` is all subsets, the counting measure on `ℕ` is σ-finite, `Z_τ` is
  integrable and already measurable, so the conditional expectation is `Z_τ`, which is `1 ≠ 0` at
  `ω = 0`, a point of positive mass. So `Z Y` is not a projection of `Z X`.

**The two corrections, each checked.**

- *`X` integrable at the times of `S`, any `P`.* If the trimmed measure at `τ` is not σ-finite both
  sides are `0`; otherwise this is the pull-out of conditional expectation for the bounded
  `S.past τ`-measurable `Z_τ 1_{τ < ∞}` (first item of target 2). This is the statement of
  `MeasureTheory.IsProjection.smul_left_of_norm_le`, read as data in
  `TauCeti/Probability/Process/Projection/Basic.lean` at `d72700c` (newer than the pin): hypotheses
  `IsProjection S P X Y`, `S.IsCompatible`, `Z` strongly measurable for `S.measurableSpace`,
  `‖Z t ω‖ ≤ C`, and integrability of `1_{τ ≠ ⊤} X_τ` for every `τ ∈ S.times`; conclusion
  `IsProjection S P (Z • X) (Z • Y)`, for `E` a Banach space.
- *`P` finite, no integrability of `X`.* I checked the reporter's sketch and it needs one more step
  than stated, because admissibility gives no relation between `S.past τ` and the past of a
  restriction of `τ`. If `X_τ 1_{τ<∞}` is integrable, argue as above. If not, `Y_τ 1_{τ<∞} = 0`
  a.e., so the left side is `0`; the right side is `0` unless `Z_τ X_τ 1_{τ<∞}` is integrable. In
  that case put `B_n = {|Z_τ| ≥ 1/n, τ < ∞} ∈ S.past τ`; `X_τ 1_{B_n}` is integrable. For
  `C ∈ S.past τ`, the restriction of `τ` to `B_n ∩ C` is in `S.times`, and integrating the
  projection identity at it (possible since `P` is finite) gives `∫_{B_n ∩ C} X_τ = ∫_{B_n ∩ C} Y_τ
  = 0`. Hence `E[X_τ 1_{B_n} | S.past τ] = 0`, so `E[Z_τ X_τ 1_{B_n} | S.past τ] = 0` by pull-out,
  and dominated convergence (`n → ∞`, dominated by `|Z_τ X_τ| 1_{τ<∞}`) gives
  `E[Z_τ X_τ 1_{τ<∞} | S.past τ] = 0`. So the statement is true for finite `P`. This version is not
  in Tau Ceti at `d72700c`.

Taken from the reporter: the idea of the counterexample and of the two corrections. Checked by me:
every admissibility field, both conditional expectations, the pinned `condExp` definition, the
statement of the merged lemma, and the finite-`P` proof (completed as above).

## Correction

`TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, layer 4, §4.4, target 2: the pull-out item
needs a hypothesis. It should read, in substance:

> pull-out: for a bounded real `S.measurableSpace`-measurable `Z` and `Y` a projection of `X`,
> `Z Y` is a projection of `Z X`, provided the values of `X` at the times of `S` are integrable
> (`X_τ 1_{τ < ∞}` integrable for every `τ ∈ S.times`), or `P` is finite.

The first alternative holds for every measure and is what Tau Ceti now has
(`MeasureTheory.IsProjection.smul_left_of_norm_le`, with `IsProjection.smul_left` for unbounded `Z`
when `Z X` is also integrable at the times of `S`); the roadmap's name `IsProjection.mul_left`
should be aligned with these. The second alternative (finite `P`, no integrability) is a separate
true statement, not yet proved in Tau Ceti; if kept, it should be listed as its own item under the
existing "For `P` finite:" clause of target 2.

Items affected by the same change:

- §4.4, target 6: the specializations "`IsPredictableProjection` ... `.mul_left`, and the optional
  versions" inherit the hypothesis (integrability of `X` at predictable, respectively stopping,
  times, or `P` finite) and the name.
- `TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean`: no change; the pull-out is not pinned
  there.
