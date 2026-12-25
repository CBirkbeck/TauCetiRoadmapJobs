Triage (claude) of REPORT-RandomSums~1 at ba12804
Verdict: confirmed

## Evidence

**What the roadmap asserts.** At `ba12804`, `TauCetiRoadmap/RandomSums/Suggested.lean` lines 127–132 read

    theorem delete_symmetric_noise (μ : Measure Ω) [IsProbabilityMeasure μ] (Y Z : Ω → X)
        (hY : AEStronglyMeasurable Y μ) (hZ : AEStronglyMeasurable Z μ) (hi : IndepFun Y Z μ)
        (hs : IdentDistrib (fun ω ↦ -Z ω) Z μ μ) (p : ℝ≥0∞) (hp : 1 ≤ p) :
        eLpNorm Y p μ ≤ eLpNorm (fun ω ↦ Y ω + Z ω) p μ

The ambient declarations are `variable {𝕜 : Type*} [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜]`
and `variable {X : Type*} [NormedAddCommGroup X] [NormedSpace 𝕜 X]` (lines 54–55), and, inside
`section Symmetry`, `variable [MeasurableSpace X] [BorelSpace X]` (line 109). The statement names
`X` and `Ω` but never `𝕜` (the symmetry hypothesis `hs` is written with negation, not with
`SymmetricLaw 𝕜`). Lean includes an instance variable in a theorem only when everything it depends
on is included, so `[NormedSpace 𝕜 X]` and the instances on `𝕜` are dropped. The pinned statement
is therefore over an arbitrary `NormedAddCommGroup X` with its Borel σ-algebra, with no scalar
action. (This is read from the file and Lean's variable-inclusion rule; I did not elaborate the
file, since this brief gives no Lean command.) The neighbouring targets do not share the defect:
`contraction_except_one` names `𝕜` through `SymmetricLaw 𝕜`, and
`complex_contraction_except_one` carries its own `[NormedSpace ℂ E]`.

**The pinned statement is false.** Checked by hand. Take `X = ℤ/2ℤ` with ‖0‖ = 0, ‖1‖ = 1.
This is a normed additive commutative group: ‖−x‖ = ‖x‖ since −x = x; the triangle inequality's
only non-trivial case is ‖1+1‖ = 0 ≤ 2; ‖x‖ = 0 only at x = 0; the metric is discrete, so the Borel
σ-algebra is the full one. On any probability space carrying a fair coin, let `Y` be the constant 1
and `Z` uniform on `X`. Both are measurable with finite range, hence strongly measurable; a constant
is independent of every variable; `−Z = Z` pointwise, so `hs` holds. `Y + Z` is uniform on `X`, so
‖Y+Z‖ is 0 or 1 with probability 1/2 each. For every finite p ≥ 1,

    ‖Y‖ₚ = 1,   ‖Y+Z‖ₚ = (1/2)^(1/p) < 1,

so the conclusion fails for all 1 ≤ p < ∞ (at p = 1 the values are 1 and 1/2, as the reporter
says; at p = ∞ both sides equal 1). All hypotheses of the pinned statement hold.

**The README is not wrong.** `TauCetiRoadmap/RandomSums/README.md` §1.1 states the deletion
‖Y‖ₚ ≤ ‖Y+Z‖ₚ in the setting of random vectors in a normed space over the real or complex field,
with the argument that Y+Z and Y−Z have the same law. That argument is correct there: by
independence and sign symmetry of Z the pairs (Y, Z) and (Y, −Z) have the same joint law, hence
‖Y−Z‖ₚ = ‖Y+Z‖ₚ; and Y = ½((Y+Z) + (Y−Z)), so Minkowski for p ≥ 1 (p = ∞ included) gives
‖Y‖ₚ ≤ ½‖Y+Z‖ₚ + ½‖Y−Z‖ₚ = ‖Y+Z‖ₚ. The halving step is exactly what the counterexample lacks.
The defect is confined to the Lean signature, which fails to carry the vector-space structure the
README assumes.

**From the reporter, as data.** The linked commit `e7a97ba` of `TauCetiProject/TauCeti` adds
`ProbabilityTheory.IndepFun.eLpNorm_le_eLpNorm_add` in
`TauCeti/Probability/Independence/Sign.lean`, stated under
`[SeminormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]` and a finite
measure, with conclusion `eLpNorm Y p μ ≤ eLpNorm (Y + Z) p μ`. I read the added signatures in the
commit diff only; it is newer than the pin and I did not check its proof. The verdict rests on the
counterexample and the proof sketch above, not on that declaration.

## Correction

One item changes: layer §1.1 "Independent symmetric summands", file
`TauCetiRoadmap/RandomSums/Suggested.lean`, theorem `delete_symmetric_noise`.

The target should be stated for a real normed space: add an explicit `[NormedSpace ℝ X]` binder to
the theorem's own signature (after `(Y Z : Ω → X)` or before `(μ : Measure Ω)`), leaving every
hypothesis and the conclusion as they are. In words: for independent strongly measurable `Y`, `Z`
with values in a real normed space, `Z` equal in law to `−Z`, and 1 ≤ p ≤ ∞, the Lᵖ norm of `Y`
is at most that of `Y + Z`. A complex normed space is covered through its underlying real
structure, so the real binder is the general form; making the statement mention `𝕜` instead would
also restore the hypothesis but would add an unused field parameter.

`TauCetiRoadmap/RandomSums/README.md` §1.1 needs no change of substance; its deletion sentence
already concerns normed vector spaces. No other target in §1.1 is affected.
