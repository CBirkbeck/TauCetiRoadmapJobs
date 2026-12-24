### 3.15 Pointed curve sections and finite restriction of Picard varieties

In this section `F` is an arbitrary field, not tied to the discrete valuation ring of this layer, and `X`
is a smooth, projective, geometrically connected variety over `F` of dimension `d` with a rational point
`x`. (a) If `F` is infinite, there are a smooth, projective, geometrically connected curve `C` over `F`,
`y ∈ C(F)` and `u : C → X` with `u(y) = x` and `u^* : H¹(X, O_X) → H¹(C, O_C)` injective; for `d ≥ 2` and
`L` very ample on `X` there is `n₀` such that, for every `n ≥ n₀`, `C` can be cut out of `X` by `d − 1`
successive hypersurface sections through `x`, each the zero scheme of a section of `L^n` on the previous
one. (a′) The first clause of (a) holds over every field `F`. (b) If `F` is infinite, for every
`(C, y, u)` as in the first clause of (a) the homomorphism `Pic⁰_{X/F} → Pic⁰_{C/F}` induced by `u` is
finite. (b′) The conclusion of (b) holds over every field `F`; (b) is its case of infinite `F`. This is
the pointed counterpart of the Bertini quotient `JacobianIsogenyFactor` of 3.10.

Route of (a), by induction on `d`: for `d = 0`, `X = Spec F`, `C = P¹_F` and `u` constant; for `d = 1`,
`C = X`. For `d ≥ 2`, `X` is Cohen–Macaulay of pure dimension `d`, so `Hⁱ(X, L^(−a))` is dual to
`H^(d−i)(X, ω_X ⊗ L^a)` (SchemeAndStackFoundations §2.20), and there is `m₀` with `Hⁱ(X, L^(−a)) = 0` for
all `i < d` and `a ≥ m₀` (SchemeAndStackFoundations §2.6, `ample_serre_vanishing`); call this `N(m₀)` for
`(X, L)`. For `n ≥ max(2, m₀)` the pointed Bertini theorem (SchemeAndStackFoundations §4.26 (p)) gives
`Y ∋ x`, the zero scheme of a section of `L^n`, smooth and projective of pure dimension `d − 1`. The
sequence `0 → L^(−n) → O_X → O_Y → 0` with `H¹(X, L^(−n)) = 0` makes `H⁰(X, O_X) → H⁰(Y, O_Y)` onto, so
`H⁰(Y, O_Y) = F`, also after extension to an algebraic closure (SchemeAndStackFoundations §2.6), and `Y`
is geometrically connected; it makes `H¹(X, O_X) → H¹(Y, O_Y)` injective. The sequences
`0 → L^(−a−n) → L^(−a) → L^(−a)|_Y → 0` give `N(m₀)` for `(Y, L|_Y)`, since `Hⁱ(Y, L^(−a))` lies between
`Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, both zero for `i + 1 < d` and `a ≥ m₀`; induct with the same
`L`, `n` and `m₀`, so `n₀ = max(2, m₀)`. Route of (a′): over a finite field the same induction, each step
using SchemeAndStackFoundations §4.26 (p′) with a degree `n_j ≥ max(2, m₀)` large enough for the previous
section; `N(m₀)` passes down as before. Route of (b′): `Pic_{X/F}` and `Pic_{C/F}` exist with their
identity components (AlgebraicModuliForArithmeticGeometryPartII §2.1, GroupSchemesOverABase §4.6), and
`u` induces a homomorphism `g` between the identity components; `Pic⁰_{X/F}` is proper
(AlgebraicModuliForArithmeticGeometryPartII §2.13 (i)). The tangent space of `Pic_{X/F}` at `0` is the
kernel of `Pic X[ε] → Pic X` (AlgebraicModuliForArithmeticGeometry §7.6.1a), identified with
`H¹(X, O_X)` `F`-linearly and naturally in `u` by the units sequence (SchemeAndStackFoundations §§2.3 and
2.11; the torsor form is SchemeAndStackFoundations §4.6, and AlgebraicModuliForArithmeticGeometry §7.3
for proper `X`), so the tangent map of `g` at `0` is `u^*` on `H¹`, injective. Hence `g` is unramified at
`0` (SchemeAndStackFoundations §0.11); its base change `g_F̄` to an algebraic closure `F̄` of `F` is
unramified at every point by translations, so locally quasi-finite (SchemeAndStackFoundations §0.11), and
proper, hence finite (Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`); and `g` is
finite, its base change along the surjective, flat and quasi-compact morphism from the base change of
`Pic⁰_{C/F}` to `F̄` onto `Pic⁰_{C/F}` being `g_F̄` (Tau Ceti
`AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`). *Needs:*
SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6 and 4.26; AlgebraicModuliForArithmeticGeometry
§§7.3 and 7.6.1a; AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.13; GroupSchemesOverABase §4.6;
Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`; Tau Ceti
`AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`.

**Checks.**

- `d = 1` gives `C = X` and `u = id`; for `X = P²` every line through `x` works, `H¹(X, O_X) = 0`.
- For `X = E₁ × E₂`, a product of elliptic curves, and the curve `E₁ × {0}` through `0`, `u^*` on `H¹`
  goes from dimension `2` to dimension `1`, and `Pic⁰_{X/F} → Pic⁰_{C/F}` is the projection
  `E₁^∨ × E₂^∨ → E₁^∨`, not finite: (b) needs the injectivity of (a).
- The sections must be taken through `x`: containing `x` is one linear condition on the sections of
  `L^n`, so a general hypersurface section misses `x` and gives no `y` with `u(y) = x`.
