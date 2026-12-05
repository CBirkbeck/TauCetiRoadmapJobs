# FIX-RT-BreuilKisinModules~2: red-team round 2 repaired

Reviews settled: `RT-BreuilKisinModules~2a` (accepted, one small correction) and
`RT-BreuilKisinModules~2b` (two findings P2, one small correction, four format notes). The small
correction is the same in both passes and is settled once below. Files changed:
`packages/BreuilKisinModules/README.md` and `packages/BreuilKisinModules/sources.toml` (the Kisin 2006
locator `(1.1.1)` and its use in *Conventions*). `Suggested.lean`, `metadata.toml` and
`design/plan.json` are unchanged.

## RT-BreuilKisinModules~2b/F01 (P2) — applied

The finding holds. PadicHodgeTheory §0.5 fixes `log_K(p) = 0` for `B_st → B_dR`; PadicPeriodRings §4.1
leaves the branch a choice. Kisin's comparison uses the branch `log π = 0`: `ℓ_u ↦ log((u − π_n)/π_n + 1)`
in `Ŝ_n` (`Kisin2006` lines 162–177, his (1.1.1)), reduced by `ℓ_u ↦ 0` (line 262), and then
`ℓ_u ↦ log[π]` in `B⁺_st` with filtrations compared through `Ŝ_0 ⊂ B⁺_dR`, `u ↦ [π]` (lines 960–999),
so `log[π♭] ↦ log([π♭]/π)`; Liu 2018 sets `u := log([π]) ∈ B⁺_dR` (`Liu2018` line 140). With
`ι_β(log[π♭]) = log([π♭]/π) + β`, `ι_β = ι_0 ∘ exp(βN)`, so `Fil_β = exp(−βN)Fil_0`.

What changed: *Conventions* gains an item that pins the filtration of `K ⊗ B_st`, `D_K` and `B⁺_st` to
PadicPeriodRings §4.1's embedding with `log π = 0`, and compares it with PadicHodgeTheory §0.5's
branch (`exp(log_K(π)N)`). 6.3 moves `M_dR(T)` from `K ⊗ D_st(V)` into `(V ⊗ B_dR)^{G_K}`, and 3.2
gets a Check that forces the branch.

Every occurrence repaired: the Layer 3 introduction ("its monodromy and its filtration (the branch
`log π = 0`) are those of *Conventions*"); 3.1 (the comparison uses that filtration of `K ⊗ B⁺_st`);
3.2, a new last Check (Kummer lattice `T_π(−1)`, `K = ℚ_p`, `π = p(1 + p)`: `Fil¹ = ℚ_p·y₁` against
`ℚ_p·(y₁ − log(1+p)y₀)`, forced by `𝔐(T) = 𝔐(ℤ_p ⊕ ℤ_p(−1))`); 6.3 (independence stated in `D_st(V)`
and `D_dR(V)`; in `D_K` the lattices differ by `exp(−log(π/π′)N)`; route reduces modulo `Fil¹B⁺_dR`);
the *Needs* of 6.3 and the Layer 6 *Dependencies* (+ PadicPeriodRings §4.1); the PadicPeriodRings
contract; References and `sources.toml` (Kisin 2006 (1.1.1), `cited_for` + Conventions).

Other places that use the filtration of `D_st(V)`, checked: 1.2 uses only the jump multiplicities of
`D*_st`, which `exp(βN)` keeps. 2.2 and the *Examples* of Layer 2 use `D_dR(V) = (V ⊗ B_dR)^{G_K}` or
crystalline `V` (`N = 0`). 3.3 (b)–(d), 5.3 (iii), 5.5 and 6.1–6.2 use no `B_dR`-filtration of
`D_st`. None of these needs a change. No supplier gap is needed: PadicPeriodRings §4.1, a general-base
section, supplies the embedding for any chosen branch and its change under a change of branch
(content `TauCetiRoadmap/PadicPeriodRings/README.md`, §4.1, "A chosen logarithm branch fixes the
injective `B_st→B_dR` and its pullback filtration. State its transformation under a change of
branch").

## RT-BreuilKisinModules~2b/F02 (P2) — applied

The finding holds. `W(C♭) ⊗ T̂(M̂)` was the wrong target: for the unit module the map is
`A_inf → W(C♭)`, whose cokernel is not zero and is killed by no power of `μ`. 5.3, route, step (i):
`W(R) ⊗_{R̂} (R̂ ⊗_φ M̂) ↪ W(C♭) ⊗ T̂(M̂)` → `A_inf ⊗_{R̂} (R̂ ⊗_φ M̂) ↪ A_inf ⊗ T̂(M̂)`. The new text adds
the inclusions behind the cokernel bound: `μ^h(A_inf ⊗ T) ⊆ M₁(T) ⊆ A_inf ⊗ T`, which is 1.3 (c) with
`φ` applied. `φ(𝔱) = μ·φ(λ₀)` (5.2, *Checks*), so `φ(𝔱)^h` and `μ^h` differ by a unit. This is the
form that 6.2 already uses ("over `A_inf`"). No other statement in the README claims a cokernel inside
`W(C♭) ⊗ T`: I searched every `W(C♭) ⊗` and every `cokernel`.

## RT-BreuilKisinModules~2b/N04 (format note) — disputed

The note says that `Suggested.lean` files on main begin with `import Mathlib` and asks for the
`module` line to be dropped "for uniformity". Its premise is false. Of the 1015 `Suggested.lean` files
under `TauCetiRoadmap/` on main, 430 begin with the line `module`. The file elaborates with the header
(Checks below), and the brief's import rule concerns `import` lines only, so no change was made.

## Small corrections and format notes applied

- RT-BreuilKisinModules~2a/C01, RT-BreuilKisinModules~2b/C01 (the same correction): the route of
  3.2 (a) had `E·(1 ⊗ φ)(N x) = (c₀p/φ(λ))·N_∇((1 ⊗ φ)(x))` and now has `(E(0)/φ(λ))·N_∇((1 ⊗ φ)(x))`.
  Checked against `Liu2008` lines 389 (`c₀ = E(0)/p`) and 463–472 ((3.2.2)), and recomputed on
  `x = s ⊗ m` (table below). `c₀` occurs nowhere else in the package.
- RT-BreuilKisinModules~2b/N01: 4.7, route (a) now reads "Koshikawa's exactification
  (PrismaticCohomologyPartIV §8.0a) of `(W⟦u, v⟧, ℕ²) → (𝒪_K, ℕ)` along the sum map `ℕ² → ℕ`, with
  monoid `M₂`". §8.0a states `P^ex = (h^gp)^{−1}(Q)` and sources it to Koshikawa's appendix, so the
  credit stays. §8.0a was added to the *Needs* line of 4.7, to the Layer 4 *Dependencies* and to the
  PrismaticCohomologyPartIV contract.
- RT-BreuilKisinModules~2b/N02: in *Conventions* (*Lattices*), "An `𝒪`-lattice for a finite extension
  `E/ℚ_p`" became "For a finite extension `F/ℚ_p` with ring of integers `𝒪_F`, an `𝒪_F`-lattice …".
  The only other `F` in the README is defined locally in a Check of 6.1.
- RT-BreuilKisinModules~2b/N03: 6.1 now defines `log[ν]` as the logarithm of PadicHodgeTheory §0.5 on
  `(𝒪_C♭)^×` (the series on `1 + 𝔪_C♭`, zero on the lifts of `k̄^×`), so that
  `log[π♭] = log[ν] + log[π′♭]`. The second Check of 6.1 adds "`log[ν] = 0` and `𝒮̃ = 𝒮`" after Liu's
  Remark 2.2.2 (1), which itself asserts only `S_{π,π′} = S_π = S_{π′}` (`Liu2018` lines 223–224).
  PadicHodgeTheory §0.5 was added to the *Needs* line of 6.1, to the Layer 6 *Dependencies* and to the
  contract.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 route, transversality identity | `x = s ⊗ m`; `T = ℤ_p`, `m = 1` | LHS `E·N(s)φ(m) + (pE/φ(λ))sφ(N_∇m)`; RHS `(E(0)/φ(λ))(λN(s)φ(m) + (pE/E(0))sφ(N_∇m))`, equal since `E(0)λ/φ(λ) = E`; for `m = 1` both `E·N(s)`; with the supplier's `c₀ = E(0)` RHS is `p·E·N(s)` | true with `E(0)` | C01 |
| *Conventions*, branch relation | `ℓ = log[π♭]`, `ℓ²`; `π = p`; `N = 0` | `ι_β(ℓ) = ι_0(ℓ) + β = ι_0(exp(βN)ℓ)`; `ι_β(ℓ²) = (ι_0ℓ + β)²` and `exp(βN)ℓ² = ℓ² + 2βℓ + β²`; `π = p`: `β = log_K(p) = 0`; `N = 0`: `exp(βN) = 1` | true | F01 |
| *Conventions*, value of `β` | `π^e = p·w`, `w ∈ 𝒪_K^×` | `λ_st(π♭) = (λ_st(p♭) + λ((π♭)^e/p♭))/e ↦ (log([p♭]/p) + log([w♭]/w) + log w)/e = log([π♭]/π) + log(w)/e`, and `log_K(π) = log(w)/e` | true | F01 |
| 3.2, new Check, invariance of `y₁` | `g ∈ G_K` | `g(y₁) = f₀(log[π♭] + c(g)t) − χ^{−1}(f₁ + c(g)f₀)χt = y₁`; `N(y₁) = f₀ = y₀`; `φ(y₁) = py₁`, `φ(y₀) = y₀` | true | added |
| 3.2, new Check, filtrations | branch `log π = 0`; branch `log p = 0`; `p = 2, 3` | `ι_0(y₁) = f₀ log([π♭]/π) − f₁t ∈ Fil¹`; `ι_p(y₁ − βy₀) ∈ Fil¹`, `β = log(1+p)`; `v₃(log 4) = 1`, `log 3 = log(−3)` with `v₂ = 2`; `φ(y₁ − βy₀) = py₁ − βy₀ ∉ ℚ_p(y₁ − βy₀)` | lines differ, only `ℚ_p·y₁` is `φ`-stable | added |
| 3.2, new Check, forcing argument | `ℤ_p ⊕ ℤ_p(−1)` | `D_st = ℚ_p·1 ⊕ ℚ_p(ε^∨ ⊗ t)`, `Fil¹ = ℚ_p(ε^∨ ⊗ t)`, the eigenline `φ = p`; `𝔐(T_π(−1)) = (𝔖{1} ⊕ 𝔖) ⊗ 𝔖{−1} = 𝔖 ⊕ 𝔖{−1}` | true | added |
| 3.2, new Check, automorphisms | `(φ, N)`-automorphisms of `D`, `K₀ = ℚ_p` | `y₁ ↦ by₁ + cy₀` with `φ`: `c = pc ⟹ c = 0`; `N`: `a = b`; scalars only, so the two filtered modules are not isomorphic | true | none |
| 3.3, 5.5 Checks against the new basis | `τ`, `c(τ) = 1` | `s(y₁) = y₁ − log[π♭]y₀ = −f₁ ⊗ t`; `(τ − 1)s(y₁) = −t·f₀ = −t·s(y₀)`, the `t`-coefficient `−s(y₀)` of 5.5 | consistent | none |
| 6.3, change of uniformiser | `π′ = π`; change of roots only; `π = [ν̄]π′`; `π = p(1+p)`, `π′ = p` | `ι_{π′}(log[π♭]) = log([π′♭]/π′) + log([ν]/ν^♯) + log(ν^♯) = log([π♭]/π) + log(π/π′)`; `c = 0, 0, log(ν̄) = 0`, `log(1+p) ≠ 0` | relation `ι_{π′} = ι_π ∘ exp(cN)` true; agrees with both Checks of 6.1 | F01 |
| 5.3 (i), cokernel | unit, `h = 0`; `ℤ_p(−1)`, `h = 1` | `A_inf → A_inf`, cokernel `0`; with `W(C♭)`: `W(C♭)/A_inf ≠ 0`; `M₁ = μ(A_inf ⊗ T)`, cokernel `A_inf/μ` killed by `μ ~ φ(𝔱)` | true over `A_inf` | F02 |
| 6.1, `log[ν]` | `ν = ε^{−a}`; `ν = ν̄ ∈ k^×`; additivity | `λ(ε^{−a}) = −a t`; `λ(ν̄) = 0`; `λ_st(ε^aπ♭) = at + λ_st(π♭)`, so `log[π♭] − log[π′♭] = −at = log[ν]` | true | N03 |
| 4.7 (a), exactification | `ℕ² → ℕ`, `(a, b) ↦ a + b` | `P^ex = {(m, n) ∈ ℤ² : m + n ≥ 0} = M₂`, generated by `(1,0), (0,1), (±1, ∓1)` (4.7, *Checks*) | true | N01 |

## Checks

- `lake env lean packages/BreuilKisinModules/Suggested.lean`, run from the content checkout: exit 0,
  no output. The file declares nothing (one module docstring and an empty namespace), so the
  `#check @name` comparison has nothing to check, and no elaborated type changed. `Suggested.lean` is
  unchanged in this round.
- Dependency check, output:

      depcheck: 50 roadmaps, 247 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The repair adds no supplier. PadicPeriodRings §4.1 and
  PadicHodgeTheory §0.5 were already cited. PrismaticCohomologyPartIV §8.0a belongs to a supplier that
  was already cited and is on main.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- Ownership: the repair adds no construction. The branch-dependent embedding belongs to
  PadicPeriodRings §4.1 and is cited there. Exactification belongs to PrismaticCohomologyPartIV §8.0a
  and the logarithm on `(𝒪_C♭)^×` to PadicHodgeTheory §0.5. All three were read on main at their
  sections.

## For the maintainer

- No section id, layer id, target or Lean name changed. Other roadmaps cite no name of this one that
  changed.
- The question that pass b leaves for the author concerns FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §R07.4.13 (a), which matches Kisin's bijection to the semistable equivalence of
  PadicLocalLanglandsForGL2Qp §0.2 without naming a branch. By the computation in F01 that statement
  holds with the branch `log π = 0`. This README cites only §R07.4.13 (b), which concerns the
  `𝔖`-module alone and is independent of the branch. Naming the branch there is that roadmap's
  revision, not this package's.
- The source issues that pass b reports in Liu 2018 (Remark 2.2.2 (1), §2.3, §2.2) were already
  covered by the text: 6.1, *Checks* and 3.1, *Checks*. Nothing changed for them.
- No text from either review asked for anything beyond the roadmap's mathematics.
