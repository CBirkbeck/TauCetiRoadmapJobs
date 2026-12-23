Triage (claude) of REPORT-CStarAlgebras~1 at 3a94d36
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/CStarAlgebras/README.md`, Layer 1, §1.7 "Multiplier
algebras and the strict topology (C1.7)", first bullet of **Checks** (README lines 346–349): for
`A = C₀((0,1])`, with `M(A) = C_b((0,1])`, "the bounded sequence `t ↦ tⁿ` converges strictly to
`0`, uniformly on each `[ε, 1]` and dominated near `0` by any `g ∈ C₀((0,1])`". The file is
unchanged between the commit the reporter read (`26c2db596c1e`) and main (`3a94d36`), so the anchor
is present verbatim. The strict topology of the section is the one given by the seminorms
`m ↦ ‖m a‖`, `‖a m‖` for `a ∈ A`; the same section identifies it on bounded sets of `C_b(X)` with
uniform convergence on compact subsets. There is no convention under which the sentence is true:
the space is `(0,1]` with the point `1` included, and `[ε, 1]` contains `1`.

**Checked by hand.**

- `tⁿ` equals `1` at `t = 1` for every `n`, so `sup_{[ε,1]} |tⁿ − 0| = 1` for all `n`: there is no
  uniform convergence to `0` on any `[ε, 1]`, and the sentence's own justification fails.
- No other strict limit exists. Take `g(t) = t ∈ C₀((0,1])`, which vanishes nowhere. If `tⁿ → f`
  strictly for some `f ∈ C_b((0,1])`, then `‖(tⁿ − f) g‖_∞ → 0`, hence `tⁿ → f(t)` pointwise at
  every `t`. The pointwise limit is `0` on `(0,1)` and `1` at `1`, which is not continuous at `1`.
  So `(tⁿ)` has no strict limit in `M(A)`. (Directly: `‖tⁿ g − 0‖_∞ ≥ |g(1)| = 1`.)
- The replacement sequence does what the check intends. For `f_n(t) = (1 − t)ⁿ`: `0 ≤ f_n ≤ 1`;
  on `[ε, 1]`, `sup f_n = (1 − ε)ⁿ → 0`; for `g ∈ C₀((0,1])` and `η > 0` pick `ε` with `|g| < η` on
  `(0, ε)`, then `‖f_n g‖_∞ ≤ max(η, ‖g‖(1 − ε)ⁿ)`, so `f_n → 0` strictly. But
  `‖f_n‖_∞ = sup_{t ∈ (0,1]} (1 − t)ⁿ = 1` for every `n` (let `t → 0⁺`), so `f_n` does not tend to
  `0` in norm; and since a norm limit would also be the strict limit, it has no norm limit at all.
- The rest of the bullet is right as written: `sin(1/t)` is bounded continuous and not in `C₀`; and
  `sin(nt)` has no pointwise limit at `t = π/4 ∈ [1/2, 1]` (value `0` for `n = 8k`, `1` for
  `n = 8k + 2`), hence no uniform limit on `[1/2, 1]` and no strict limit.

**Declarations read.** The three named declarations are newer than the pinned Tau Ceti (no
`MultiplierZeroAtInftyExample` in the pinned sources), so I read them, as data, in
`TauCeti/Examples/Analysis/CStarAlgebra/Multiplier/ZeroAtInfty.lean` at the Tau Ceti commit
`1bf05432d9f1` named in the issue (one of the files of pull request 65131). Their statements say
what the report claims, with no `sorry` in the file:

- `not_tendsto_strict_coordPow (m₀ : 𝓜ₛ(ℂ, C₀(Set.Ioc (0 : ℝ) 1, ℂ)))`: the strict-topology
  copies of the multipliers `coordPow n` (`t ↦ tⁿ` on `Set.Ioc 0 1`) do not tend to `m₀`, for any
  `m₀`.
- `tendsto_strict_oneSubPow`: the strict-topology copies of `oneSubPow n` (`t ↦ (1 − t)ⁿ`) tend to
  `0`.
- `not_tendsto_oneSubPow`: the same multipliers do not tend to `0` in the norm topology of the
  multiplier algebra (via `one_half_le_norm_oneSubPow : 1 / 2 ≤ ‖oneSubPow n‖`).

I did not elaborate these; the verdict rests on the hand argument above, with which they agree.
From the reporter I take only the pointer to the anchor and the choice of `(1 − t)ⁿ` as replacement.
`TauCetiRoadmap/CStarAlgebras/STATUS.md` and `PROGRESS.md` on main already record that the README's
claim is false and that `(1 − t)ⁿ` replaces it.

## Correction

One item changes: `TauCetiRoadmap/CStarAlgebras/README.md`, Layer 1, §1.7 (C1.7), **Checks**, first
bullet (`A = C₀((0,1])`). Keep `sin(1/t)` and the `sin(nt)` clause; replace the `tⁿ` clause so that
the bullet reads, in substance:

- `A = C₀((0,1])`: `M(A) = C_b((0,1])` contains `t ↦ sin(1/t)`; the bounded sequence
  `t ↦ (1 − t)ⁿ` converges strictly to `0`, uniformly on each `[ε, 1]` (where it is at most
  `(1 − ε)ⁿ`) and dominated near `0` by any `g ∈ C₀((0,1])`, but not in norm, since its sup norm
  is `1` for every `n`; whereas the bounded sequence `t ↦ tⁿ` has no strict limit, its pointwise
  limit being `0` on `(0,1)` and `1` at `1`, and the bounded sequence `t ↦ sin(nt)` has no uniform
  limit on `[1/2, 1]` and so converges strictly to nothing.

No statement of the **Formalize** paragraph of §1.7, no other layer and nothing in
`TauCetiRoadmap/CStarAlgebras/Suggested.lean` depends on the `tⁿ` clause (it occurs nowhere else in
the README or in `Suggested.lean`), so nothing else changes. Once the README is corrected, the
sentences of `STATUS.md` and `PROGRESS.md` that describe the README's claim as false can be
reworded to say the check is realised by the Tau Ceti example.
