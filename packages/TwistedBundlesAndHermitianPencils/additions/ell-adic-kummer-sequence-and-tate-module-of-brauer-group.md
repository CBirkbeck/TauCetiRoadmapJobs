### 2.26 The ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer group

Let `X` be a scheme, and write `c₁ : Pic(X) → H²(X_ét, μ_n)` for the first map of §2.22's
`brauer_kummer_sequence` (`n` invertible on `X`), the Kummer boundary composed with §2.11's
`hilbert90`. For integers `m, n ≥ 1` with `mn` invertible on `X`, prove *kummer_transition*: the
maps `μ_(mn) → μ_n`, `ζ ↦ ζ^m`, `𝔾_m → 𝔾_m`, `u ↦ u^m`, and the identity of `𝔾_m` form a morphism
from the Kummer sequence of §2.11 for `mn` to the one for `n`, which sends `c₁(L) ∈ H²(X_ét, μ_(mn))`
to `c₁(L) ∈ H²(X_ét, μ_n)` and induces on `brauer_kummer_sequence` the projection
`Pic(X)/mn → Pic(X)/n` and multiplication by `m` from `Br′(X)[mn]` to `Br′(X)[n]`; and the inclusion
`μ_n ⊂ μ_(mn)`, the identity of `𝔾_m` and `u ↦ u^m` form a morphism the other way, which sends
`c₁(L) ∈ H²(X_ét, μ_n)` to `m·c₁(L) ∈ H²(X_ét, μ_(mn))` and induces the inclusion of `Br′(X)[n]` in
`Br′(X)[mn]`.

Now let `ℓ` be a prime invertible on `X`. Put `H^i(X, ℤ_ℓ(1)) := lim_n H^i(X_ét, μ_(ℓⁿ))`, the plain
inverse limit along the maps induced by `ζ ↦ ζ^ℓ`, a module over Mathlib's `PadicInt`, and
`H^i(X, ℚ_ℓ(1)) := ℚ_ℓ ⊗ H^i(X, ℤ_ℓ(1))` with `ℚ_ℓ` Mathlib's `Padic`. By *kummer_transition* the
classes `c₁(L)` at the levels `ℓⁿ` form an element `c₁(L)` of `H²(X, ℤ_ℓ(1))`. Let `T_ℓ Br′(X)` be
`lim_n Br′(X)[ℓⁿ]` along multiplication by `ℓ`, Tau Ceti's `TauCeti.TateModule`, a torsion-free
`ℤ_ℓ`-module (`TauCeti.TateModule.instIsTorsionFreePadicInt`), `V_ℓ Br′(X) := ℚ_ℓ ⊗ T_ℓ Br′(X)`, and
`κ : H²(X, ℤ_ℓ(1)) → T_ℓ Br′(X)` the map sending `(x_n)` to the family of the images of the `x_n` in
`Br′(X)[ℓⁿ]`.

- Prove *ellAdic_kummer_sequence*: the sequence
  `0 → lim_n Pic(X)/ℓⁿ → H²(X, ℤ_ℓ(1)) → T_ℓ Br′(X) → 0`, with first map induced by `c₁` and second
  map `κ`, is exact. So `κ` and `ℚ_ℓ ⊗ κ` are surjective
  and vanish on `c₁(Pic(X))`.
- Prove *ellAdic_tower_strict*: for all `i ≥ 0` and `m ≥ 0`, the kernel of the projection
  `H^i(X, ℤ_ℓ(1)) → H^i(X_ét, μ_(ℓᵐ))` is `ℓᵐ·H^i(X, ℤ_ℓ(1))`. So `H^i(X, ℤ_ℓ(1))` is `ℓ`-adically
  separated and complete, and `H^i(X, ℤ_ℓ(1))/ℓᵐ` embeds in `H^i(X_ét, μ_(ℓᵐ))`. If
  `H^i(X_ét, μ_ℓ)` is finite, every `H^i(X_ét, μ_(ℓᵐ))` is finite and `H^i(X, ℤ_ℓ(1))` is a finitely
  generated `ℤ_ℓ`-module.
- Prove *ellAdic_kummer_kernel*: if `H²(X, ℤ_ℓ(1))` is a finitely generated `ℤ_ℓ`-module and `S` is
  the `ℤ_ℓ`-span of `c₁(Pic(X))`, then `ker κ = S`; `S` is saturated, `H²(X, ℤ_ℓ(1))/S` being
  torsion-free, so an element of `H²(X, ℤ_ℓ(1))` lies in `S` if and only if its image in
  `H²(X, ℚ_ℓ(1))` lies in the `ℚ_ℓ`-span `N(X)` of `c₁(Pic(X))`; the kernel of `ℚ_ℓ ⊗ κ` is `N(X)`,
  and `ℚ_ℓ ⊗ κ` induces an isomorphism `H²(X, ℚ_ℓ(1))/N(X) ≅ V_ℓ Br′(X)`; and `T_ℓ Br′(X)` is a free
  `ℤ_ℓ`-module of rank `dim H²(X, ℚ_ℓ(1)) − dim N(X)`.

Route. *kummer_transition* is the naturality of the long exact cohomology sequence for the two
morphisms of short exact sequences, whose squares commute since `(u^m)^n = u^(mn)` and `ζ^m` lies in
`μ_n` for `ζ ∈ μ_(mn)`. On the quotient term `𝔾_m`, whose `H¹` is `Pic(X)` and the source of `c₁`,
the first morphism is the identity and the second is `u ↦ u^m`, which is multiplication by `m` on
`Pic(X)`; on the middle term, whose `H²` receives `H²(X_ét, μ_n)`, the first is `u ↦ u^m`, which is
multiplication by `m` on `Br′(X)`, and the second is the identity. One lemma on inverse limits
serves the next two statements: for an `ℕ`-indexed inverse system of exact sequences
`A_n → B_n → C_n → 0` of abelian groups in which the images of the `A_n` in the `B_n` form a system
with surjective transition maps, `lim B_n → lim C_n` is surjective, because the preimages of a
compatible family `(c_n)` are cosets of those images, the transition maps carry each coset onto the
next, and a compatible family of elements is chosen by recursion on `n`. For
*ellAdic_kummer_sequence*, take the limit of `brauer_kummer_sequence` along *kummer_transition* with
`m = ℓ`: the transition maps are the projections of the `Pic(X)/ℓⁿ`, which are surjective, and
multiplication by `ℓ` on the `Br′(X)[ℓⁿ]`, whose limit is `T_ℓ Br′(X)`; exactness on the left and in
the middle is the left exactness of the limit. For *ellAdic_tower_strict*, let `x = (x_n)` with
`x_m = 0`. For each `n` the sequence `0 → μ_(ℓⁿ) → μ_(ℓⁿ⁺ᵐ) → μ_(ℓᵐ) → 0` (inclusion, then
`ζ ↦ ζ^(ℓⁿ)`) is exact, and its right map induces the transition from level `n + m` to level `m`; so
`x_(n+m)` lies in the image of `H^i(X_ét, μ_(ℓⁿ))`, and the elements with image `x_(n+m)` form a
coset of the image of the boundary map from `H^(i−1)(X_ét, μ_(ℓᵐ))`. The maps `ζ ↦ ζ^ℓ` on the first
two terms and the identity on the third form a morphism from the sequence at `n + 1` to the sequence
at `n`, so the transition maps carry these boundary images onto one another. By the lemma there is a
compatible family `(w_n)` of such elements, and `w = (w_n)` satisfies `ℓᵐ·w = x`, because `ℓᵐ` on
`μ_(ℓⁿ⁺ᵐ)` is the transition to `μ_(ℓⁿ)` followed by the inclusion. Separatedness and completeness
follow. Finiteness of the levels follows from the exact sequences `0 → μ_ℓ → μ_(ℓᵐ) → μ_(ℓᵐ⁻¹) → 0`
by induction on `m`. Then `M = H^i(X, ℤ_ℓ(1))` has `M/ℓM` finite; lift generators of `M/ℓM` to
`x_1, …, x_d ∈ M`, so that `M = Σ ℤ_ℓ x_j + ℓᵐM` for every `m`; for `y ∈ M` the sets of coefficient
vectors in `(ℤ/ℓᵐ)^d` that represent `y` modulo `ℓᵐM` form an inverse system of nonempty finite
sets, whose limit is nonempty, and a point of it writes `y` as a `ℤ_ℓ`-combination of the `x_j` by
separatedness. For *ellAdic_kummer_kernel*, `ker κ` is the image `I` of `lim_n Pic(X)/ℓⁿ`, a
`ℤ_ℓ`-submodule containing `S`. For `a = (a_n)` in that limit choose `L_n ∈ Pic(X)` representing
`a_n`; the image of `a` and `c₁(L_n)` agree in `H²(X_ét, μ_(ℓⁿ))`, so by *ellAdic_tower_strict* they
differ by an element of `ℓⁿ·H²(X, ℤ_ℓ(1))`. So `I` lies in `⋂_n (S + ℓⁿ·H²(X, ℤ_ℓ(1)))`, which is
`S` by the Krull intersection theorem for the finitely generated module `H²(X, ℤ_ℓ(1))/S` over the
noetherian local ring `ℤ_ℓ` (Mathlib `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`). Saturation
follows, `κ` embedding `H²(X, ℤ_ℓ(1))/S` in the torsion-free `T_ℓ Br′(X)`; the rational statements
follow by the exactness of `ℚ_ℓ ⊗ −`; and `T_ℓ Br′(X) ≅ H²(X, ℤ_ℓ(1))/S` is finitely generated and
torsion-free over the principal ideal domain `ℤ_ℓ`, hence free of the stated rank.

*Needs:* §2.11, §2.22; Mathlib `CategoryTheory.Sheaf.H`, `PadicInt`, `Padic`,
`Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`; Tau Ceti `TauCeti.TateModule`,
`TauCeti.TateModule.instIsTorsionFreePadicInt`.

**Checks.**
- The transition maps go down the tower: on `Spec ℝ` with `ℓ = 2`, `H²(Spec ℝ, μ_(2ⁿ)) ≅ Br′(ℝ)[2ⁿ]`
  is `ℤ/2` for `n ≥ 1`, `Pic` being `0`, and the transition induces multiplication by `2` from
  `Br′(ℝ)[2ⁿ⁺¹]` to `Br′(ℝ)[2ⁿ]`, which is zero; so `H²(Spec ℝ, ℤ_2(1)) = 0 = T_2 Br′(ℝ)`, and the
  limit is the group at no level `n ≥ 1`.
- The inclusion is not a transition map: on `ℙ¹` over an algebraically closed field of
  characteristic `≠ ℓ`, `μ_ℓ ⊂ μ_(ℓ²)` sends `c₁(O(1))` to `ℓ·c₁(O(1))`, while `ζ ↦ ζ^ℓ` sends
  `c₁(O(1))` to `c₁(O(1))`. The colimit along the inclusions, `H²(ℙ¹, ℚ_ℓ/ℤ_ℓ(1)) = ℚ_ℓ/ℤ_ℓ`, is a
  torsion group, where the limit is `ℤ_ℓ`.
- The finiteness hypothesis of *ellAdic_tower_strict* is needed for finite generation: for
  `X = Spec ℂ(t)` and `i = 1`, `H¹(X_ét, μ_ℓ) = ℂ(t)^×/ℓ` is infinite, and `lim_n ℂ(t)^×/ℓⁿ`
  contains a free `ℤ_ℓ`-module of infinite rank, one generator for each `t − a` with `a ∈ ℂ`.
- Finite generation is needed in *ellAdic_kummer_kernel*: for `X = ⊔_(i∈ℕ) ℙ¹_ℂ`,
  `Pic(X) = ∏_ℕ ℤ`, `Br′(X) = 0` and `H²(X, ℤ_ℓ(1)) = lim_n Pic(X)/ℓⁿ = ∏_ℕ ℤ_ℓ = ker κ`, while
  every element of `S` has its coordinates in a finitely generated subgroup of `ℤ_ℓ`, and `ℤ_ℓ` has
  infinite rank over `ℤ`.
