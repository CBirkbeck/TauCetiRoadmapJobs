### 6.19 Iterated Frobenius and Verschiebung

For `G` and `S` as in 6.18 and `n ≥ 1`, let `F_n : G → G^(pⁿ)` be the `n`-fold relative Frobenius, the
composite of the relative Frobenius maps of `G, G^(p), …, G^(pⁿ⁻¹)`, and `V_n : G^(pⁿ) → G` the composite
of the Verschiebung maps of `G^(pⁿ⁻¹), …, G^(p), G` (6.18), each twist being again commutative, flat and
of finite presentation over `S`. Prove that `V_n ∘ F_n = [pⁿ]_G` and `F_n ∘ V_n = [pⁿ]_(G^(pⁿ))`, naturally
in `G` and compatibly with base change; and that for `G` smooth of relative dimension `g`, `F_n` is finite
locally free of degree `p^(ng)` and an epimorphism of fppf sheaves, and `V_n` is the only homomorphism
with `V_n ∘ F_n = [pⁿ]_G`. The proof is induction on `n`: with `F′` and `V′` the `(n − 1)`-fold maps of
`G^(p)`, `F_n = F′ ∘ F_1` and `V_n = V_1 ∘ V′`, so `V_n ∘ F_n = V_1 ∘ [pⁿ⁻¹] ∘ F_1 = V_1 ∘ F_1 ∘ [pⁿ⁻¹] = [pⁿ]`
and `F_n ∘ V_n = F′ ∘ [p] ∘ V′ = [p] ∘ F′ ∘ V′ = [pⁿ]`, homomorphisms commuting with multiplication by
integers; ranks multiply along composites of finite locally free maps, each twist being smooth of
relative dimension `g`; a finite locally free surjection is an fppf epimorphism, which gives uniqueness.
Tau Ceti has `F_n` as a homomorphism of commutative group schemes
(`AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom`) and the degree `p^g` of `F_1`
(`AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`). *Needs:* 6.18;
Tau Ceti `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom`,
`AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`.

**Checks.**

- For `G_m`, `F_n` is `z ↦ z^(pⁿ)` onto `G_m^(pⁿ) = G_m`, `V_n = id`, and `V_n ∘ F_n = [pⁿ]`.
- For `G_a`, `V_n = 0` and `[pⁿ] = 0`.
- For a supersingular elliptic curve, `F_n` and `V_n` have degree `pⁿ` and `[pⁿ]` has degree `p^(2n)`.
- For `α_p` over `𝔽_p`, `F_1 = 0 = [p]`, so every homomorphism `V` has `V ∘ F_1 = [p]`: uniqueness needs
  smoothness.
