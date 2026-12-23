Triage (claude) of REPORT-AlmostPeriodicityAndBohrSets~1 at 1203429
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, Layer 0,
§0.1 (line 186), lists among the items to prove "the transfer identity
`∫ (f ⋆ₘ[μ] g) * h = ∫ f * (h ⋆ₘ[μ] ǧ)` with `ǧ y = g y⁻¹`", with no hypothesis on `f, g, h`. The
neighbouring items do carry theirs (associativity "for integrable `f, g, h`", the integral of a
convolution "for integrable `f, g`"), so the bullet reads as unconditional. The setting is fixed by
Conventions: `f g : G → ℂ`, `mconvolution f g μ x = ∫ y, f y * g (y⁻¹ * x) ∂μ` as a Bochner
integral (the same definition is in `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/Suggested.lean`),
and `μ` σ-finite, left, right and inversion invariant, with `Measure.count` on a countable group
named as a model case. The README is unchanged between the commit the reporter read and main (only
`metadata.toml` differs), so the anchor is the current text. `Suggested.lean` does not pin the
transfer identity, so no Lean statement there is affected.

**Counterexample, checked by hand.** `G = ℤ` (written additively) with the counting measure
satisfies every standing hypothesis. Take `f = h = 1_ℕ` (indicator of `{0, 1, 2, …}`) and
`g = δ₀ − δ₁`.

- `(f ⋆ g)(x) = Σ_y f(y) g(x − y) = f(x) − f(x − 1)`. The sum has at most two nonzero terms, so it
  is a genuine Bochner integral. Its value is `1` at `x = 0` and `0` for `x ≥ 1` and for `x < 0`:
  `f ⋆ g = δ₀`. Hence `∫ (f ⋆ g) * h = h(0) = 1`.
- `ǧ(y) = g(−y) = δ₀ − δ₋₁`, so `(h ⋆ ǧ)(y) = Σ_z h(z) ǧ(y − z) = h(y) − h(y + 1)`, again a finite
  sum. It is `0` for `y ≥ 0`, `−1` at `y = −1`, and `0` for `y ≤ −2`. Since `f` vanishes off `ℕ`,
  `f * (h ⋆ ǧ) = 0` and `∫ f * (h ⋆ ǧ) = 0`.

So the left side is `1` and the right side is `0`: the identity as written is false. Every
integral that occurs is of an integrable function, so the failure does not even rest on the
"Bochner integral of a non-integrable function is `0`" convention; it is the failure of Fubini for
`(x, y) ↦ f(y) g(x − y) h(x)`, which has absolute value `1` on the infinite set
`{x = y ≥ 0} ∪ {x = y + 1, y ≥ 0}` and is not integrable on `G × G`.

**The corrected statement, checked.** With the multiplicative conventions, both sides unfold to
the two iterated integrals of `F(x, y) = f y * g (y⁻¹ * x) * h x`:
`∫ (f ⋆ g)(x) h(x) dx = ∫∫ F dy dx` and, since `ǧ (z⁻¹ * y) = g (y⁻¹ * z)`,
`∫ f(y) (h ⋆ ǧ)(y) dy = ∫∫ F dx dy`. They agree when `F` is integrable for `μ.prod μ` (Fubini,
Mathlib `MeasureTheory.integral_integral_swap`); no invariance of `μ` is used. For integrable
`f, g` and essentially bounded a.e. strongly measurable `h`, `F` is integrable: `|F| ≤ C |f y|
|g (y⁻¹ * x)|` and the latter has integral `C ‖f‖₁ ‖g‖₁` by left invariance.

**From the reporter (read as data in the diff of the linked pull request, newer than the pin).**
`MeasureTheory.integral_mconvolution_mul` there states exactly this, with the hypothesis
`Integrable (fun p : G × G ↦ f p.2 * g (p.2⁻¹ * p.1) * h p.1) (μ.prod ν)`, and
`MeasureTheory.Integrable.mconvolution_integrand_mul` supplies it from `Integrable f`,
`Integrable g`, `AEStronglyMeasurable h` and an a.e. bound `‖h x‖ ≤ C`. I read both statements; I
did not elaborate them (the pull request is reported merged). The pinned Tau Ceti has no
`mconvolution` declaration outside an unrelated use in
`TauCeti/MeasureTheory/Group/Convolution/Power.lean`.

**Second item of the account (same subsection, not the anchor).** §0.1 also says "Prove agreement
with: Mathlib's `mlconvolution` on nonnegative real functions" without hypothesis. Mathlib's
`MeasureTheory.mlconvolution f g μ x` is `∫⁻ y, f y * g (y⁻¹ * x) ∂μ`
(`Mathlib/Analysis/LConvolution.lean`). On `ℤ` with the counting measure and `f = g = 1`, the
integrand `y ↦ 1` is not integrable, so `(1 ⋆ₘ 1)(x) = 0` and `ENNReal.ofReal` of it is `0`, while
the lower integral is `∞`. Checked by hand; the unhypothesised agreement is false. The pull
request's `MeasureTheory.ofReal_mconvolution_apply` assumes the integrand `y ↦ f y * g (y⁻¹ * x)`
integrable at the point `x` (and a.e. nonnegativity of the two factors), which is the right
condition: for a nonnegative integrable function `ofReal (∫ φ) = ∫⁻ ofReal φ`.

Nothing in the reporter's text asks for anything outside this job.

## Correction

Both changes are to Layer 0, §0.1 "Convolution" of
`TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`; the items stay, restated with their
hypotheses. `Suggested.lean` needs no change.

1. Transfer identity (third bullet of "Prove:"). Restate as: the transfer identity
   `∫ (f ⋆ₘ[μ] g) * h = ∫ f * (h ⋆ₘ[μ] ǧ)` with `ǧ y = g y⁻¹`, whenever
   `(x, y) ↦ f y * g (y⁻¹ * x) * h x` is integrable for `μ.prod μ`; and that this holds in
   particular for integrable `f, g` and essentially bounded, a.e. strongly measurable `h`. A
   check worth adding to **Checks**: on `ℤ` with the counting measure, `f = h = 1_ℕ`,
   `g = δ₀ − δ₁` gives left side `1` and right side `0`, so the hypothesis cannot be dropped.

2. Agreement with `mlconvolution` (first bullet of "Prove agreement with:"). Restate as: for real
   `f, g` that are nonnegative (almost everywhere suffices) and every `x` at which
   `y ↦ f y * g (y⁻¹ * x)` is `μ`-integrable,
   `ENNReal.ofReal ((f ⋆ₘ[μ] g) x) = ((ENNReal.ofReal ∘ f) ⋆ₘₗ[μ] (ENNReal.ofReal ∘ g)) x`.
   Without the integrability the left side is `0` while the right side is `∞` (`f = g = 1` on `ℤ`
   with the counting measure). Since Conventions define `mconvolution` for `ℂ`-valued functions
   and this item is about real ones, the definition should be stated for a scalar field covering
   both (the pull request uses `RCLike 𝕜`), or the item should say the real functions are read
   in `ℂ`.
