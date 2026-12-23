Triage (claude) of REPORT-ParabolicAndSpectralGalerkinMethods~2 at 45ea228
Verdict: rejected

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ParabolicAndSpectralGalerkinMethods/Suggested.lean`,
section 4.2 (the folder differs between `d2ef35186625` and `45ea228` only in `PROGRESS.md`,
`STATUS.md` and `metadata.toml`; `Suggested.lean` and `README.md` are unchanged). The roadmap pins
its own definition `IsDGStep A k g U₀ c`, for `c : Fin q → S`: for every `l : Fin q` and `ψ : S` the
tested identity of Thomée (12.4), p. 204, holds on `[0, 1]`, written with the total interval
integral. The anchor `existsUnique_isDGStep` then states, for `S` finite-dimensional, `A` symmetric
with `0 ≤ ⟪A x, x⟫`, `0 ≤ k`, `g` interval integrable on `[0, 1]`, any `U₀` and any `q : ℕ`, that
there is exactly one `c : Fin q → S` with `IsDGStep A k g U₀ c`. README 4.2 says the same.

**The pinned statement is true for every `q`, against the pinned definition** (checked by hand):

- `q = 0`. `Fin 0 → S` has exactly one element and the predicate, a statement over `l : Fin 0`,
  holds for it. So `∃!` holds. The report itself says this ("the pinned `IsDGStep` holds vacuously
  … and the empty coefficient vector is unique"). This is the Galerkin problem in the zero trial
  space; it is degenerate, not false.
- `q ≥ 1`. Under `hg`, each moment `τ ↦ ⟪g τ, ψ⟫ τ^l` is interval integrable (a continuous linear
  functional of `g` times a function continuous on `[0, 1]`), so no junk value of the integral is
  met and the predicate is the square linear system in `c` (`q · dim S` equations and unknowns) of
  Thomée, p. 205. It suffices that the homogeneous system (`g = 0`, `U₀ = 0`) has only the zero
  solution. Decomposing along an orthonormal eigenbasis of the symmetric `A` (eigenvalues `λ ≥ 0`),
  each component is a real polynomial `U` of degree `< q` with
  `∫₀¹ (U' + z U) τ^l + [l = 0] U(0) = 0` for `l < q`, `z = kλ ≥ 0`. Testing with `U` itself gives
  `½ U(1)² + ½ U(0)² + z ∫₀¹ U² = 0`, so `U(0) = U(1) = 0`, and `U = 0` if `z > 0`. If `z = 0`,
  the equations with `1 ≤ l < q` say `U'` (degree `≤ q − 2`) is orthogonal to `τ · p` for every
  `p` of degree `≤ q − 2`; taking `p = U'` gives `∫₀¹ τ U'² = 0`, so `U' = 0`, and `U` is the
  constant `U(1) = 0`. Hence uniqueness, and existence by finite dimension.

So no hypothesis is missing: the statement needs neither `0 < q` nor further integrability beyond
`hg`. The kind `missing-hypothesis` does not apply.

**Where the mismatch comes from.** The pinned Tau Ceti of this checkout has no `IsDGStep` (grep of
the pinned sources: no hit). Read as data, the diff of TauCeti #58165 (one file,
`TauCeti/NumericalAnalysis/Parabolic/DGStep.lean`) proves `existsUnique_isDGStep` with an extra
argument `(hq : 0 < q)` for a library predicate that, by the reporter's account, was given the
conjuncts `0 < q` and integrability of the tested load moments in TauCeti #56338. With those
conjuncts inside the predicate nothing satisfies it at `q = 0`, so the roadmap's signature is
unprovable *for that library predicate*, not for the roadmap's. The divergence was introduced on the
library side, after the first report on this predicate
(`packages/ParabolicAndSpectralGalerkinMethods/reports/REPORT-ParabolicAndSpectralGalerkinMethods~1.md`)
was rejected with the note that this would happen.

**Why this is not a roadmap defect.** Carrying side conditions as theorem hypotheses (`hg` here;
`1 ≤ q`, `2 ≤ q` in 4.3; the degree bound inside `IsDGHeatStep` for the reduction) rather than as
fields of the predicate is a choice the roadmap may make, and every pin that uses `IsDGStep` is true
as stated. The requested change would replace a true, more general statement by a weaker one in
order to match a library definition that departs from the pin. The reconciliation belongs in the
library: for `0 < q` and `hg` the library predicate and the roadmap's are equivalent (the extra
conjuncts hold automatically), so the roadmap's statement follows from the merged theorem for
`q ≥ 1` and from the vacuous case for `q = 0` once the predicate is stated as pinned.
