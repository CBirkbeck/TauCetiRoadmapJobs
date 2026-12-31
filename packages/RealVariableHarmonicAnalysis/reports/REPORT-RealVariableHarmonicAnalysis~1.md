Triage (claude) of REPORT-RealVariableHarmonicAnalysis~1 at 724398b
Verdict: confirmed

## Evidence

What the roadmap asserts. The anchor is the Coifman–Rochberg bullet of §5.3 in
`TauCetiRoadmap/RealVariableHarmonicAnalysis/README.md` (lines 786–789 at `724398b`; the file is
unchanged since the commit the reporter read): for `f ∈ L¹_loc(μ)` with `Mf < ∞` almost everywhere
and `0 ≤ δ < 1`, `(Mf)^δ ∈ A₁` with `[(Mf)^δ]_{A₁} ≤ C(D)/(1 − δ)`. The roadmap's own conventions
decide what `∈ A₁` means: the "Weights" convention (line 99) says a weight is a locally integrable
`w ≥ 0` with `w > 0` almost everywhere, and §5.1 (line 711) defines `w ∈ A₁` for such a weight by
`Mw ≤ [w]_{A₁} w` almost everywhere. So the bullet asserts in particular that `(Mf)^δ` is positive
almost everywhere.

Counterexample, checked by hand. `f = 0` satisfies both hypotheses (`f ∈ L¹_loc(μ)`, `Mf = 0 < ∞`).
For `0 < δ < 1`, `(Mf)^δ ≡ 0`, which is not a weight in the roadmap's sense when `μ ≠ 0`, hence not
in `A₁`. The same holds for any `f` that vanishes almost everywhere. The failure is not an artefact
of the pinned Lean definition: it follows from the README's own convention. It is also not a
harmless convention, since §5.1's first bullet gives `[w]_{A_p} ≥ 1` and `A₁ ⊆ A_p`, and the dual
weight `w^{1−p′}` is infinite for `w ≡ 0`; §6.3 uses `A₁` weights as factors `w₀w₁^{1−p}`.

The missing hypothesis is the only one. If `f` is not almost everywhere zero, there is a ball `B₀`
with `∫_{B₀} |f| dμ > 0`; every point `x` lies in a ball `B ⊇ B₀` (balls centred at a point of
`B₀` exhaust `X`), of finite positive measure, so `Mf(x) ≥ ⨍_B |f| dμ > 0` for every `x`, with `M`
the uncentered maximal function of §1.2. With `Mf < ∞` almost everywhere, `(Mf)^δ` is then positive
and finite almost everywhere, and the inequality `M((Mf)^δ) ≤ C(D)(1 − δ)^{−1}(Mf)^δ` of the
bullet's sketch (which holds for every `f`, zero included, and gives local integrability of
`(Mf)^δ` through the Kolmogorov step) makes it an `A₁` weight. For `δ = 0` the function is the
constant `1` under the convention `0⁰ = 1`, so the extra hypothesis is needed only for `δ > 0`.

Pinned library. `MeasureTheory.Measure.IsMuckenhouptA1` in the pinned Tau Ceti
(`TauCeti/MeasureTheory/Measure/Muckenhoupt/Basic.lean`) has the field
`ae_pos : ∀ᵐ x ∂μ, 0 < w x`, which I read; it agrees with the README's convention, and the
trichotomy `ae_eq_zero_or_ae_eq_top_or_isMuckenhouptA1` in the same file separates the case
`w = 0` almost everywhere from `A₁`. The declaration the reporter names,
`TauCeti.IsDoubling.isMuckenhouptA1_rpow_uncenteredMaximalFunction`, is not in the pinned Tau Ceti
(no match in the pinned sources); I did not read it in the linked pull request and the verdict does
not rest on it. From the reporter I take only the pointer to the bullet. `Suggested.lean` does not
pin the Coifman–Rochberg statement (it is mentioned only in the header list of unpinned results,
line 56), so no Lean statement needs changing.

## Correction

One item changes: the Coifman–Rochberg bullet of §5.3 (Layer 5) in
`TauCetiRoadmap/RealVariableHarmonicAnalysis/README.md`. It should read, in substance:

- **Coifman–Rochberg.** Let `f ∈ L¹_loc(μ)` with `Mf < ∞` almost everywhere and `0 ≤ δ < 1`. Then
  `M((Mf)^δ) ≤ C(D)(1 − δ)^{−1} (Mf)^δ` almost everywhere, with no further hypothesis. If moreover
  `f` is not almost everywhere zero, then `Mf > 0` everywhere, `(Mf)^δ` is a weight, and
  `(Mf)^δ ∈ A₁` with `[(Mf)^δ]_{A₁} ≤ C(D)/(1 − δ)`.

The proof sketch (splitting `f` on a ball `B` into `f1_{3B}` and the rest, Kolmogorov's inequality,
near-constancy on `B`) and the *Needs* line stay as they are. Nothing else in §5.3, the conventions
or `Suggested.lean` changes.
