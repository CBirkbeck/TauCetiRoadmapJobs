Triage (claude) of REPORT-StochasticDifferentialEquationsWithJumps~1 at 0c7c5a9
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/StochasticDifferentialEquationsWithJumps/README.md`
§1.4 (unchanged between `a8a9c5e66f15` and `0c7c5a9`; only `STATUS.md` and `PROGRESS.md` differ)
states, for predictable `W` with `E ∫_{(0,t] × E} |W| dΛ < ∞` for every `t`, that the process
`t ↦ ∫_{(0,t] × E} W dN − ∫_{(0,t] × E} W dΛ` itself is a martingale. No completeness of `ℱ` is
assumed: §1.4 does not state it (§§1.2 and 1.3 do, in words), and the Conventions assume it only
for "existence theorems" and for the theorems using SemimartingaleIntegration, which do not include
§1.4. The pin `martingale_compensatedSum_and_ae_eq` in
`TauCetiRoadmap/StochasticDifferentialEquationsWithJumps/Suggested.lean` has `[SigmaFinite ν]` only,
no `[ℱ.IsComplete P]`, and its first conjunct is Mathlib's `Martingale`, which I read at the pin
(`Mathlib/Probability/Martingale/Basic.lean`): `StronglyAdapted ℱ f ∧ …`, so adaptedness of the
process at every sample point is part of the claim.

**The counterexample, checked by hand against the roadmap's own definitions.** Take `Ω = E = ℝ`
with the Borel sets, `P = δ_0`, `ν = 0` (σ-finite), `ℱ_t` the Borel σ-algebra for every `t`, `V ⊆ ℝ`
not Borel, `N(0) = 0` and `N(ω) = ∑_{x ∈ V} δ_{(1, x)}` for `ω ≠ 0`, and `W(s, ω, z) = 1_{z = ω}`.

- `IsFilteredPoissonRandomMeasure ℱ P N ν` of `Suggested.lean` holds. The pinned
  `TauCeti.Probability.IsPoissonRandomMeasure` (read in
  `TauCeti/Probability/PointProcess/Poisson/Basic.lean`) asks for `Measurable N`, independent
  Poisson counts on sets of finite intensity, and almost surely infinite counts on sets of infinite
  intensity; it asks nothing of `N ω` at each single `ω` (no σ-finiteness, no integer values). For
  every measurable `A`, `ω ↦ N ω A` is constant on `{0}ᶜ` and `0` at `0`, hence Borel, so `N` is
  measurable and `measurable_count_past` holds. `N = 0` `P`-almost surely, so all counts are almost
  surely `0`, which is the Poisson law of parameter `0 = Λ(A)`; there is no set of infinite
  intensity. Under a Dirac mass every event has probability `0` or `1`, so every two σ-algebras are
  independent, which gives the count independence and `indep_count_future`.
- `W` is predictable: for the constant filtration the sets `ℝ≥0 × F`, `F` Borel, are predictable
  (the union of `{0} × F` and the `(0, n] × F`), so `(s, ω, z) ↦ ω` is measurable for the product
  σ-algebra and `W` is the indicator of the preimage of the diagonal of `ℝ × ℝ`, a Borel set.
- The hypothesis `hL1` holds: `Λ = 0`, so the integral is `0`.
- At `t = 1` and `ω ≠ 0`, `∫_{(0,1] × E} W(·, ω, ·) dN(ω) = N(ω)((0,1] × {ω}) = 1_V(ω)` (the
  indicator of a measurable set of mass at most `1` is integrable), and at `ω = 0` it is `0`; the
  `Λ`-integral is `0`. The compensated sum at time `1` is the indicator of `V \ {0}`, which is not
  Borel. So the process is not adapted, hence not a martingale, and the first conjunct of the pin
  is false for these data. The pin as stated is unprovable.

The sentence of the route "adapted because counts of the past are" is the step that fails: counts
of measurable sets are measurable, but the integral of a jointly measurable `W` against `N ω` is a
measurable function of `ω` only where `N` is an s-finite kernel, which holds on an event of
probability `1` and may fail on its null complement.

**Taken from the reporter, read as data.** In the linked pull request at its merge commit
`1b77b7d0692e` I read `TauCeti/Examples/Probability/PointProcess/CompensatedSum.lean`: the
declaration `TauCeti.Examples.PoissonCompensatedSum.exists_not_stronglyAdapted_setIntegral_sub_setIntegral`
states exactly the construction above (with `V` from a cardinality argument) and concludes
`¬ StronglyAdapted`; and `TauCeti/Probability/PointProcess/Poisson/Compensated/Sum.lean`, which
states `martingale_setIntegral_sub_setIntegral` with `[ℱ.IsComplete P]` and
`exists_martingale_indist_setIntegral_sub_setIntegral` without it (the compensated sum is
indistinguishable from a martingale). These are newer than the pin; I did not compile them and the
verdict does not rest on them. The library's `IsFilteredPoissonRandomMeasure` there is its own
declaration, not the one of `Suggested.lean`; the hand check above is against the roadmap's.

**That the correction is true.** With `ℱ` complete: let `C_n` be measurable sets of finite
`Λ`-measure covering `ℝ≥0 × E`. The event `R_t` that `N` is finite on every `C_n ∩ ([0,t] × E)`
lies in `ℱ_t` (counts of the past) and has probability `1`. On `R_t` the restriction of `N` to
`[0, t] × E` is an s-finite kernel for `ℱ_t`, and `W` on `(0, t] × Ω × E` is measurable for
`ℬ ⊗ ℱ_t ⊗ ℰ` (predictable implies progressive), so `ω ↦ ∫_{(0,t] × E} W dN` agrees on `R_t` with
an `ℱ_t`-measurable function; completeness makes it `ℱ_t`-measurable. The `Λ`-term is
`ℱ_t`-measurable by Fubini without completeness. Integrability and the conditional expectations
are as in the route (§1.1) and do not use adaptedness at every point. Without completeness the same
argument gives a martingale indistinguishable from the compensated sum (set it to `0` off `R_t`
in the `N`-term). The second conjunct (indistinguishability from every compensated integral) is
an almost sure statement and is not affected.

**Consumers.** §1.4 is used by §1.6 and §3.3. Both pins (`IsJumpItoProcess.ito_formula`,
`martingale_sub_integral_jumpGenerator`) already carry `[ℱ.IsComplete P]`, and §3.3 assumes the
usual conditions, so adding completeness to §1.4 costs them nothing.

## Correction

Layer 1, §1.4, in `TauCetiRoadmap/StochasticDifferentialEquationsWithJumps/README.md`:

- Theorem `martingale_compensatedSum_and_ae_eq`: let `W` be predictable with
  `E ∫_{(0,t] × E} |W| dΛ < ∞` for every `t`. Then every compensated integral of `W` is
  indistinguishable from the compensated sum `t ↦ ∫_{(0,t] × E} W dN − ∫_{(0,t] × E} W dΛ`; and if
  `ℱ` is complete, the compensated sum is a martingale. Add a bullet: for any `ℱ`, the compensated
  sum is indistinguishable from a martingale (it is almost surely càdlàg, integrable at each time,
  and has the martingale conditional expectations; only adaptedness at every sample point needs
  completeness).
- Checks: add that completeness is needed, with the example above (`ν = 0`, `Ω = ℝ`, `P = δ_0`,
  `N = ∑_{x ∈ V} δ_{(1, x)}` off the sample point `0` for a non-Borel `V`, `W = 1_{z = ω}`; the
  compensated sum at time `1` is `1_{V \ {0}}`).
- Route, martingale part: replace "adapted because counts of the past are" by: on the
  `ℱ_t`-measurable event of probability `1` where `N` is finite on each of countably many sets of
  finite intensity inside `[0, t] × E`, `N` restricted to `[0, t] × E` is an s-finite kernel for
  `ℱ_t` and the integral of the `ℱ_t`-jointly measurable `W` is `ℱ_t`-measurable; completeness of
  `ℱ` extends this over the null complement.
- Conventions, first bullet: the scope of completeness ("existence theorems assume `ℱ` complete")
  should also name the martingale statement of §1.4.

`TauCetiRoadmap/StochasticDifferentialEquationsWithJumps/Suggested.lean`: add `[ℱ.IsComplete P]`
to `martingale_compensatedSum_and_ae_eq` (as the pins of §§1.2 and 1.3 have), and say so in its
docstring. The second conjunct then holds a fortiori; if it is wanted without completeness, split
the pin into the martingale statement with `[ℱ.IsComplete P]` and the indistinguishability
statement without it.

`STATUS.md` of the roadmap, the §1.4 entry ("show that `∫ W dN − ∫ W ds dν` is a martingale"),
should carry the same hypothesis.
