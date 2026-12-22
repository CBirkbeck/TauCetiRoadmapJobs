### 4.26 The embedding of a blow-up by generators of its centre

Let `X` be a scheme, `I ⊆ 𝒪_X` a quasi-coherent ideal of finite type, `b : X′ → X` the blow-up of `I`
with exceptional divisor `E` (so `𝒪(−E) = I·𝒪_{X′}`), `H` an invertible sheaf on `X` and
`t_0, …, t_n ∈ Γ(X, H)` sections generating the subsheaf `I·H ⊆ H`. Prove that the `t_i` define a
closed immersion `X′ → ℙ^n_X` over `X` along which `𝒪(1)` restricts to `b^*H ⊗ 𝒪(−E)`. Prove moreover:
if `X` is smooth over a field `k` of relative dimension `m ≥ 1` at a `k`-rational point `x` and `I` is
the ideal of the reduced point `x`, then `X′` is smooth over `k` of relative dimension `m` along `E`,
and `E` is isomorphic to `ℙ^{m−1}_k` with `𝒪(−E)|_E ≅ 𝒪(1)`.

For the first statement, `X′` is the relative Proj of the Rees algebra `⊕_j I^j`, whose `𝒪(1)` is
`𝒪(−E)` (StableReduction §4.1). The `t_i` lie in the degree-one piece `I·H` of the twisted Rees
algebra `⊕_j I^j ⊗ H^{⊗j}` (with `I^j ⊗ H^{⊗j} = I^j·H^{⊗j}` inside `H^{⊗j}`, `H` being invertible),
not in the degree-one piece `I` of `⊕_j I^j`. The two algebras have the same relative Proj: where
`H` has a generator `e`, sending `a ⊗ e^j` to `a` is a graded isomorphism of the twisted algebra onto
`⊕_j I^j`; replacing `e` by `w·e` for a unit `w` composes it with multiplication by `w^{−j}` in
degree `j`, which induces the identity on relative Proj and multiplies the sections of `𝒪(1)` by
`w^{−1}`. So the local isomorphisms glue over `X`, and `𝒪(1)` of the twisted algebra is
`𝒪(−E) ⊗ b^*H`. The `t_i` generate the twisted algebra, so the graded map to it from the symmetric
algebra on `𝒪_X^{n+1}` sending the basis to the `t_i` is onto in every positive degree and gives the
closed immersion (§0.3). For the second statement, étale coordinates (§0.8) give an open `V ∋ x` and
an étale `g : V → 𝔸^m_k` with `g(x) = 0`; after shrinking `V`, `g⁻¹(0)` is the reduced point `x`, so
`I` is generated on `V` by the pulled-back coordinates. Blowing up commutes with flat base change
(Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`), so `b⁻¹(V)` is
étale over the blow-up of `𝔸^m_k` at the origin, which is covered by the `m` charts
`Spec k[t_j, t_i/t_j (i ≠ j)]`, each an affine `m`-space over `k` (on a chart the new coordinates
give an étale map to affine space, Tau Ceti `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap`);
and `E` is the fibre over the origin of that blow-up, `ℙ^{m−1}_k`. The charts of `b⁻¹(V)` are étale
over affine `m`-space, not affine spaces over the charts of `X`. For `m ≥ 2` the morphism `b` itself
is not smooth: its fibre dimension is `m − 1` along `E` and `0` off `E`; for `m = 1`, `I` is
invertible and `b` is an isomorphism. For `m = 2` the second statement is Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` with
`AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`.

*Needs:* §§0.3, 0.8 and 4.11; StableReduction §4.1; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.isProjective_blowupToBase`,
`AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`,
`TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap`.

**Checks.**
- For `X = 𝔸²_k`, `I` the ideal of the origin, `H = 𝒪` and `t = (x, y)`, `X′ ⊂ 𝔸² × ℙ¹` is
  `{x·T_1 = y·T_0}` and `𝒪(1)` restricts to `𝒪(−E)`.
- The twist by `H` is needed: on `ℙ²_k` blown up at a point, with `H = 𝒪(1)` and the two linear forms
  through the point, which are sections of `I·H = I(1)` while `I` itself has no nonzero global
  section, `𝒪(1)` restricts to `b^*𝒪(1) ⊗ 𝒪(−E)`, the pencil of lines through the point; `𝒪(1)` of
  the untwisted Rees algebra restricts to `𝒪(−E)`.
- The blow-up of `𝔸²_k` at the origin is smooth over `k` (its chart `(u, t) ↦ (u, ut)` is an affine
  plane), but `b` is not: the fibres of that chart over `(0, 0)`, `(1, 0)` and `(0, 1)` are a line, a
  point and empty.
- For `X = 𝔸¹_k` and `I = (t)` the Rees algebra is `k[t][U]` with `U ↦ t` in degree one, its relative
  Proj is `𝔸¹_k`, `b` is the identity and `E` is the reduced point `ℙ⁰_k`.
- For `X = Spec k[t, t⁻¹]`, `I = (t − 1)` and the generator `t − 1`, `b` is the identity and `X′` is
  étale over `𝔸¹_k` through `t − 1`, but no nonempty open subscheme of `X′` is an affine line over `k`:
  `t` is a nonconstant unit on it, and the units of `k[s]` are constants.
