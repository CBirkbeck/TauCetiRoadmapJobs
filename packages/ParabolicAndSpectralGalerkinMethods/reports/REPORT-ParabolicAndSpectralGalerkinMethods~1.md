Triage (claude) of REPORT-ParabolicAndSpectralGalerkinMethods~1 at 13ba3b9
Verdict: rejected

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ParabolicAndSpectralGalerkinMethods/Suggested.lean`
(section 4.2; unchanged between `8576291aec95` and `13ba3b9`, where only `PROGRESS.md`, `STATUS.md`
and `metadata.toml` differ) defines `IsDGStep A k g U₀ c`, for `c : Fin q → S`, as: for every
`l : Fin q` and `ψ : S`, the tested identity of Thomée (12.4) on `[0, 1]` holds, written with
Mathlib's total interval integral. `IsDGStep` is a definition, not an assertion. The assertions that
use it are four pins: `existsUnique_isDGStep`, `isDGStep_of_isDGHeatStep`, `exists_dg_error_sq_le`
and `exists_dg_nodal_superconvergence` (the last two through `IsDGSolution`). README 4.2 describes
the predicate as the step "tested against `τ^l ψ`, `l < q`, `ψ ∈ S`", which is what the Lean says.

**The reporter's two observations are correct as facts about the definition** (checked by hand):

- `q = 0`: the quantifier is over `Fin 0`, so the unique `c : Fin 0 → S` satisfies the predicate for
  every `A`, `k`, `g`, `U₀`, and `dgPoly c 1 = 0`.
- `q = 1`, `g τ = τ⁻¹ • x` with `x ≠ 0`: for `ψ` with `⟪x, ψ⟫ ≠ 0` the moment `τ ↦ τ⁻¹ ⟪x, ψ⟫` is not
  interval integrable on `[0, 1]`, so the right side is `k * 0` and the predicate reduces to the
  homogeneous step.

**Neither makes a roadmap statement false.** I checked each pin against the definition as written:

- `existsUnique_isDGStep` (any `q : ℕ`, `hg : IntervalIntegrable g volume 0 1`). At `q = 0` the type
  `Fin 0 → S` has exactly one element and it satisfies the predicate, so `∃!` holds. This is the
  Galerkin problem in the zero trial space, whose unique solution is `0`; it is degenerate, not
  wrong. For `q ≥ 1`, `hg` makes every tested moment `τ ↦ ⟪g τ, ψ⟫ τ^l` interval integrable (a
  continuous linear functional of `g` times a function continuous on `[0, 1]`), so the junk value of
  the integral is never met and the statement is the `q × q` block system of Thomée, p. 205. The
  singular load of the report violates `hg`.
- `isDGStep_of_isDGHeatStep`: `g = 0`, and `IsDGHeatStep q (k * lam) P` contains
  `P.natDegree < q`, which forces `q ≥ 1`. The reporter states that they proved it with the original
  signature.
- `exists_dg_error_sq_le` (`1 ≤ q`) and `exists_dg_nodal_superconvergence` (`2 ≤ q`): `u` is
  `ContDiff ℝ q` with `q ≥ 1` and `f t = deriv u t + A (u t)` for `t ≥ 0`; the step loads are
  `τ ↦ f ((n + τ) * k)` with `n ≥ 0`, `k > 0`, `τ ∈ [0, 1]`, so they are continuous on the interval
  of integration and every moment is integrable. Neither degenerate case is reachable.

So the cases named in the report are a junk-value convention of a total integral and an empty
trial space. The roadmap excludes them by hypotheses on the theorems (`hg`, `1 ≤ q`, `2 ≤ q`, the
degree bound inside `IsDGHeatStep`) rather than by fields of the predicate, as it does for
`IsDGHeatStep` itself, whose integrals are equally total. Where a side condition is carried, in the
definition or in the theorems, is a choice the roadmap may make; no item of README 4.2 or 4.3 says
anything untrue, and the kind `false-statement` does not apply to a definition whose every use is
true as stated.

**Taken from the reporter, read as data.** The linked pull request (TauCeti #56338, one new file
`TauCeti/NumericalAnalysis/Parabolic/DGStep.lean`) is described by its author as strengthening the
predicate with `0 < q` and interval integrability of the tested moments. I did not need its content
for the verdict. One consequence is worth recording for whoever closes the issue, although it is a
matter for the library and not a defect of the roadmap: with that strengthened predicate the pin
`existsUnique_isDGStep` is no longer provable in the roadmap's signature, since at `q = 0` no `c`
satisfies a predicate that contains `0 < q`. The reporter says as much ("must require `0 < q`").
The roadmap's own form keeps the pin true for every `q`; a library predicate that differs from the
pinned definition should be reconciled on the library side (the roadmap's predicate plus lemmas
under `0 < q` and integrability), not by restating the roadmap.
