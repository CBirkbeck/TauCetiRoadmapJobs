Triage (claude) of REPORT-SpatialPointProcessFoundations~1 at fcc22ac
Verdict: confirmed

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/SpatialPointProcessFoundations/Suggested.lean`
(Layer 5, "5.3: the Mecke equation") the pin is

    theorem IsPoissonRandomMeasure.lintegral_mecke {P : Measure Ω} {N : Ω → Measure X}
        {Λ : Measure X} [SFinite Λ] (h : IsPoissonRandomMeasure P N Λ) {f : X → Measure X → ℝ≥0∞}
        (hf : Measurable (uncurry f)) :
        ∫⁻ ω, ∫⁻ x, f x (N ω) ∂N ω ∂P = ∫⁻ x, ∫⁻ ω, f x (N ω + Measure.dirac x) ∂P ∂Λ

and `TauCetiRoadmap/SpatialPointProcessFoundations/README.md` §5.3 states the same equation "for
s-finite `Λ`", citing [LP, Theorem 4.1, p. 27]. The file is unchanged between the commit the
reporter read (`c37ec4610da3`) and `fcc22ac` (only `STATUS.md` and `metadata.toml` of the roadmap
differ), so the anchor is current.

`IsPoissonRandomMeasure P N Λ` in the same file (the local copy of
`TauCeti.Probability.IsPoissonRandomMeasure`) has three clauses: `N` is measurable; counts on
finitely many disjoint measurable sets of finite `Λ`-mass are independent with Poisson laws; and
`N ω A = ∞` almost surely for each measurable `A` with `Λ A = ∞`. Each clause constrains `N(A)`
for one set (or finitely many sets) at a time and only almost surely. Nothing forces `N ω` to be a
countable sum of finite integer-valued measures, which is what the cited source's state space
imposes.

**The counterexample, checked by hand.** Let `S = ℕ → ℕ` with the product σ-algebra, `ν` the
product of Poisson(1) laws on `S`, `Ω = S`, `P = ν`, `X = ℕ ⊕ S`,
`Λ = ∑_k δ_k + ∞ · ν` and `N(ω) = ∑_k ω_k δ_k + ∞ · (ν + δ_ω)`.

- `Λ` is s-finite: `∑_k δ_k` is σ-finite and `∞ · ν` is a countable sum of copies of `ν`. It is not
  σ-finite, since `∞ · ν` takes only the values `0` and `∞` and is nonzero.
- `N` is measurable: for measurable `A = A₁ ⊔ A₂`,
  `N(ω)(A) = ∑_{k ∈ A₁} ω_k + ∞ · (ν(A₂) + 1_{A₂}(ω))`, a measurable function of `ω`.
- Finite clause: `Λ(A) < ∞` exactly when `A₁` is finite and `ν(A₂) = 0`. Then
  `P(ω ∈ A₂) = ν(A₂) = 0`, so almost surely `N(A) = ∑_{k ∈ A₁} ω_k`, which is Poisson of mean
  `|A₁| = Λ(A)`. For disjoint such sets the counts are almost surely equal to sums over disjoint
  sets of independent coordinates, hence independent.
- Infinite clause: `Λ(A) = ∞` exactly when `ν(A₂) > 0` or `A₁` is infinite. In the first case
  `N(ω)(A) = ∞` for every `ω`. In the second `∑_{k ∈ A₁} ω_k = ∞` almost surely by the second
  Borel–Cantelli lemma (`P(ω_k ≥ 1) = 1 - e⁻¹` for independent coordinates).

So `IsPoissonRandomMeasure P N Λ` holds with `[SFinite Λ]`. Take `f(x, μ) = 1` when `x = inr s`
and `μ{inl k} = s_k` for all `k`, and `0` otherwise; `uncurry f` is the indicator of a countable
intersection of measurable sets, so it is measurable.

- Left side: for fixed `ω`, `s ↦ f(inr s, N ω)` is the indicator of `{ω}`, and the `S`-part of
  `N ω` is `∞ · (ν + δ_ω)`, so the inner integral is `∞ · (ν{ω} + 1) = ∞` for every `ω`. The left
  side is `∞`.
- Right side: `f` vanishes on the `ℕ` summand. For `x = inr s`,
  `(N ω + δ_x){inl k} = ω_k`, so the inner integral is `P(ω = s) = ν{s} = 0` (a product of
  infinitely many factors each at most `e⁻¹`). The right side is `∫ 0 d(∞ · ν) = 0`.

`∞ ≠ 0`, so the pinned statement is false as written. This I checked myself; the reporter's
scratch Lean refutation is not committed and I did not rely on it.

**The source.** [LP, Theorem 4.1, p. 27] is stated for s-finite intensity, but for a point process
in that source's sense, whose values are countable sums of finite integer-valued measures. The
measure `∞ · (ν + δ_ω)` is not of that form (a finite integer-valued measure dominated by `∞ · ν`
with `ν` diffuse is zero), so the source is not contradicted; the roadmap's definition is wider
than the source's and the s-finite hypothesis does not transfer.

**The corrected statement.** Read as data in the diff of
https://github.com/TauCetiProject/TauCeti/pull/61409 (file
`TauCeti/Probability/PointProcess/Poisson/Mecke.lean`):
`TauCeti.Probability.IsPoissonRandomMeasure.lintegral_mecke` has the same conclusion and
hypotheses with `[SigmaFinite Λ]` in place of `[SFinite Λ]`, proved from the Campbell-measure
identity. For σ-finite `Λ` the roadmap already pins that the law of `N` is `poissonLaw Λ`
(`IsPoissonRandomMeasure.map_eq_poissonLaw`), so the σ-finite form is consistent with the rest of
Layer 5, whose other §5.3 items (multivariate Mecke equation, Mecke characterisation, factorial
moments, Janossy measures) already assume σ-finite `Λ`.

**Not checked.** `Suggested.lean` keeps `[SFinite Λ]` in two Layer 6 pins
(`IsPoissonRandomMeasure.isPoissonRandomMeasure_of_isMarking`, `IsPoissonRandomMeasure.thinning`),
with README §6.2 and §6.3 saying "s-finite intensity". The report does not concern them and I did
not test them against the same kind of example; whoever corrects §5.3 should look at them, since
the same definition is in play.

## Correction

Layer 5, §5.3, item **Mecke equation** (`IsPoissonRandomMeasure.lintegral_mecke`):

- `TauCetiRoadmap/SpatialPointProcessFoundations/Suggested.lean`: replace the instance hypothesis
  `[SFinite Λ]` by `[SigmaFinite Λ]` in `IsPoissonRandomMeasure.lintegral_mecke`; the conclusion
  and the other hypotheses stay.
- `TauCetiRoadmap/SpatialPointProcessFoundations/README.md` §5.3: state the Mecke equation
  `𝔼 ∫ f(x, N) N(dx) = ∫ 𝔼 f(x, N + δ_x) Λ(dx)` for σ-finite `Λ`, keeping the locator
  [LP, Theorem 4.1, p. 27], and add a note that the source's s-finite generality relies on its
  point processes taking values in countable sums of finite integer-valued measures, which
  `IsPoissonRandomMeasure` does not impose. A negative control fits the section's Checks: with
  `Λ = ∑_k δ_k + ∞ · ν` on `ℕ ⊕ (ℕ → ℕ)`, `ν` the product of Poisson(1) laws, and
  `N(ω) = ∑_k ω_k δ_k + ∞ · (ν + δ_ω)`, `N` is a Poisson random measure with s-finite intensity
  `Λ` for which the two sides of the equation are `∞` and `0`.

An s-finite form would need an extra hypothesis on `N` (for instance that almost every `N ω` is a
countable sum of finite integer-valued measures); that is a possible later strengthening, not part
of this correction. Layer 8's use of the Mecke equation is at a σ-finite (Lebesgue-multiple)
intensity and is unaffected.
