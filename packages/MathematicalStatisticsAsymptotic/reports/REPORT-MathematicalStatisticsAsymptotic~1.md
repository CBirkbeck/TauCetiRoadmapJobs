Triage (claude) of REPORT-MathematicalStatisticsAsymptotic~1 at 8279169
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/MathematicalStatisticsAsymptotic/README.md`, Layer 1,
§ 1.1, fourth bullet (line 203 on main; the text is unchanged since the commit the reporter read):
if `Yᵢ → Z` in law and `Wᵢ → c` in probability for a constant `c`, then `(Yᵢ, Wᵢ) → (Z, c)` in law.
No measurability of `Wᵢ` is assumed. The bullet has no pin in
`TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean` (only the preceding bullet,
`TendstoInDistribution.of_tendstoInProbability_dist`, is pinned there), so the README text is the
whole statement.

**The definitions it is stated in** (read by me):

- `TendstoInProbability` in `Suggested.lean` (Layer 1 section) and in the pinned Tau Ceti
  (`TauCeti/MeasureTheory/Function/ConvergenceInMeasure.lean`, `TauCeti.TendstoInProbability`):
  `∀ ε > 0, Tendsto (fun i ↦ μ i {ω | ε ≤ dist (X i ω) c}) l (𝓝 0)`, with no measurability
  hypothesis; `μ i` of a non-measurable set is the outer measure. The roadmap's own Check in § 1.1
  ("`TendstoInProbability` needs no measurability") says this is intended and gives a
  non-measurable sequence that tends to `0` in probability.
- Mathlib's `MeasureTheory.TendstoInDistribution`
  (`Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`) is a structure whose first
  field is `forall_aemeasurable : ∀ i, AEMeasurable (X i) (μ i)`, and it takes
  `[OpensMeasurableSpace E]` on the target space.

So the conclusion `(Yᵢ, Wᵢ) → (Z, c)` in law contains "every `(Yᵢ, Wᵢ)` is a.e.-measurable", hence
(composing with the measurable second projection) "every `Wᵢ` is a.e.-measurable", which the
hypotheses do not give.

**Counterexample, checked by hand.** `Ω = Bool` with the σ-algebra `⊥` (measurable sets `∅` and
`univ`) and the measure with `μ univ = 1`; `E = F = ℝ`; `Yᵢ = Z = 0`;
`Wᵢ b = (i + 1)⁻¹` if `b = true` and `0` otherwise; `c = 0`; `l = atTop`.

- `Yᵢ → Z` in law: constants, the laws are all `δ₀`.
- `Wᵢ → 0` in probability: `dist (Wᵢ b) 0 ≤ (i + 1)⁻¹`, so for `ε > 0` the set
  `{ε ≤ dist (Wᵢ) 0}` is empty once `(i + 1)⁻¹ < ε`, and its measure is eventually `0`.
- `Wᵢ` is not a.e.-measurable: a `⊥`-measurable function is constant, and the only `μ`-null set is
  `∅` (the least measurable superset of `{true}` or of `{false}` is `univ`, of measure `1`), so an
  a.e.-measurable function is constant; `Wᵢ` takes two values.
- Hence `(Yᵢ, Wᵢ)` is not a.e.-measurable and `TendstoInDistribution` of the pairs fails at its
  first field.

The statement as written is therefore false in the roadmap's own conventions. The neighbouring
bullet (Thm 2.7(iv)) does state its measurability hypothesis ("with `Yᵢ` a.e.-measurable"), so the
omission in the joint form is not a declared convention; it is a missing hypothesis. Van der Vaart,
Thm 2.7(v), p. 10 is stated for random vectors, which are measurable by definition; the roadmap's
generalisation of convergence in probability to arbitrary maps is what makes the hypothesis
necessary.

**Second point (the space).** The bullet does not say on which spaces it holds. Convergence in law
on `E × F` needs `OpensMeasurableSpace (E × F)` for the product σ-algebra, which Mathlib provides
when one factor is second countable and does not provide for arbitrary Borel pseudometric spaces.
This is an imprecision of the bullet, not a falsity: I record it in the correction because a
restatement has to choose.

**Taken from the reporter, as data.** The declaration
`MeasureTheory.TendstoInDistribution.prodMk_of_tendstoInProbability` is newer than the pin; I read
its statement in the diff of TauCetiProject/TauCeti pull request 58231. It assumes
`[PseudoMetricSpace E] [MeasurableSpace E] [OpensMeasurableSpace E] [PseudoMetricSpace F]
[MeasurableSpace F] [OpensMeasurableSpace (E × F)]`, `hYZ : TendstoInDistribution Y l Z μ μ'`,
`hW : ∀ i, AEMeasurable (W i) (μ i)`, `hWc : TendstoInProbability μ W l c`, and concludes
`TendstoInDistribution (fun i ω ↦ (Y i ω, W i ω)) l (fun ω ↦ (Z ω, c)) μ μ'`. That is the roadmap's
bullet with exactly the two additions above. I did not elaborate it; the verdict rests on the
counterexample and the two definitions, not on this declaration.

## Correction

One item changes: `TauCetiRoadmap/MathematicalStatisticsAsymptotic/README.md`, Layer 1, § 1.1, the
bullet "Slutsky's lemma, joint form". It should read, in substance:

- **Slutsky's lemma, joint form** (`TendstoInDistribution.prodMk_of_tendstoInProbability`): let `E`
  and `F` be pseudometric spaces with σ-algebras for which the open sets of `E` and of `E × F`
  (product σ-algebra) are measurable, as when both are Borel and one is second countable. If
  `Yᵢ → Z` in law in `E` and `Wᵢ → c` in probability for a constant `c ∈ F`, with every `Wᵢ`
  a.e.-measurable, then `(Yᵢ, Wᵢ) → (Z, c)` in law in `E × F` (van der Vaart, Thm 2.7(v), p. 10).

A Check may be added to § 1.1 recording that the measurability of `Wᵢ` cannot be dropped: on
`Bool` with the trivial σ-algebra and total mass `1`, `Wᵢ = (i + 1)⁻¹ 1_{true}` tends to `0` in
probability and is not a.e.-measurable, so `(0, Wᵢ)` does not converge in law.

Nothing else needs to change: the bullet has no pin in
`TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean`, and the later uses of "Slutsky
(1.1)" (Layers 1.3, 5, 7, 8) apply it to statistics that are measurable, so they remain valid under
the added hypothesis. The proof route paragraph of § 1.1 is unaffected (the joint form follows from
the pinned Thm 2.7(iv) form applied to `(Yᵢ, c)` and `(Yᵢ, Wᵢ)`, whose distance is
`dist (Wᵢ) c`).
