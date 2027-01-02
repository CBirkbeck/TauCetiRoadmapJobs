### 0.5 Galois conjugation of places and the space of places of an algebraic extension

Let `Ω` be an extension of `K` and `v` a place of `K`. Prove:

- For an automorphism `σ` of `Ω` over `K` and a place `w | v` of `Ω`, the absolute values
  `x ↦ a(σ⁻¹x)`, for `a` in `w`, form a place `σw` of `Ω`, and `σw | v`. This is a left action of
  the group of automorphisms of `Ω` over `K` on the places of `Ω` above `v`: `(στ)w = σ(τw)`.
- If `Ω/K` is Galois, of finite or infinite degree, its Galois group acts transitively on the
  places of `Ω` above `v`.
- For `Ω = L` finite over `K`, a place `w | v` of `L` and an automorphism `σ` of `L` over `K`, `σ`
  extends to an isomorphism of complete fields `L_w → L_(σw)` over `K_v`, isometric for a
  representative `a` of `w` and the representative `a ∘ σ⁻¹` of `σw`. So `n_w = n_(σw)`, with
  `n_w = [L_w : K_v]`.
- If `L/K` is finite Galois, `n_w = [L : K]/g_v` for every place `w | v` of `L`, where `g_v` is the
  number of places of `L` above `v`.
- If `Ω/K` is algebraic, the places of `Ω` above `v`, with the restriction maps, are the inverse
  limit of the finite nonempty sets of places above `v` of the finite subextensions `L` of `Ω/K`,
  `L` running over any cofinal family. With the inverse-limit topology they form a profinite
  space; the topology does not depend on the cofinal family, and the sets of places with a given
  restriction to such an `L` are a basis of compact open sets.

*Route.* (First statement.) `σ⁻¹` is a field automorphism, so `a ∘ σ⁻¹` is a nontrivial absolute
value; `b = a^c` gives `b ∘ σ⁻¹ = (a ∘ σ⁻¹)^c`, so the class does not depend on `a`; `σ` fixes `K`,
so the restriction to `K` is unchanged; and `a((στ)⁻¹x) = a(τ⁻¹(σ⁻¹x))` gives the left action.
(Transitivity.) `Ω` is algebraic over `K`. At a nonarchimedean `v` the places of `Ω` above `v`
correspond to the valuation rings of `Ω` lying over the valuation ring of `v`, the valuations
extending a valuation of rank one being of rank one, and Tau Ceti
`ValuationSubring.exists_algEquiv_smul_eq_of_comap_eq_of_isGalois` conjugates two of them by an
element of the Galois group. At an archimedean `v`, `K` has characteristic zero (§0.1) and the
completion of `Ω` at a place above `v` is `ℝ` or `ℂ`, as in the route of §0.3; so the places of `Ω`
above `v` are the embeddings `Ω → ℂ` over the embeddings of `K` defining `v`, up to complex
conjugation, and two embeddings of the normal extension `Ω` over one embedding of `K` differ by an
automorphism of `Ω` over `K`. In characteristic zero, with the representatives whose restriction
to `ℚ` is the real or a `p`-adic absolute value, this statement is Tau Ceti
`AbsoluteValue.Place.exists_smul_eq_of_under_eq`; for a finite Galois extension of function fields
and places trivial on the constants it is AlgebraicCurves §6.5. (Isometric extension.) `σ` is an
isometry from `(L, a)` to `(L, a ∘ σ⁻¹)`, hence uniformly continuous, and extends to the
completions; it fixes `K`, hence its closure `K_v` (§0.2), and `σ⁻¹` extends in the same way.
(Local degrees.) `L/K` is separable, so `L ⊗_K K_v` is reduced and `Σ_(w | v) n_w = [L : K]`: at a
locally compact `v`, in particular at every archimedean `v` (§0.3), by §0.4, and at any
nonarchimedean `v` by Tau Ceti `AbsoluteValue.sum_finrank_quotient_eq_finrank_quotient_mul_finrank`
for the tower `L/K/K`, through the bijection `AbsoluteValue.maximalSpectrumEquivLiesOver` between
the maximal ideals of `K_v ⊗_K L` and the absolute values of `L` above a representative of `v`. By
transitivity and the isometric extension the `g_v` local degrees are equal. (Space of places.) `Ω` is the
directed union of the `L`, and an absolute value on `Ω` is determined by its restrictions. In each
place of an `L` above `v` exactly one representative restricts to a fixed representative `a` of
`v`, so a compatible family of places glues to an absolute value on `Ω` extending `a`. The sets of
places above `v` are finite (§0.4 at a locally compact `v`; Tau Ceti
`AbsoluteValue.finite_setOf_liesOver` at a nonarchimedean `v`) and nonempty (§0.4, and at a
nonarchimedean `v` a maximal ideal of `K_v ⊗_K L` gives the absolute value Tau Ceti
`AbsoluteValue.extension` above `v`), so the inverse limit is a nonempty profinite space, and
cofinal families give the same limit.

(J. S. Milne, *Algebraic Number Theory*, course notes, version 3.08, 2020, Proposition 8.2, p. 136,
and Proposition 8.10 with its proof, p. 139, for number fields.)

**Checks.**

- `L = ℚ(i)` over `ℚ`. Above `5` there are two places, exchanged by complex conjugation, each with
  `n_w = 1 = 2/2`; above `3` and above `2` one place with `n_w = 2 = 2/1`; at the real place one
  complex place with `n_w = 2 = 2/1`.
- `L = ℚ(∛2)` over `ℚ` is not Galois. At the real place there are two places, the real one with
  `n_w = 1` and the complex one with `n_w = 2`; so local degrees along the places above `v` differ,
  and the fourth statement, which would give `3/2`, needs the Galois hypothesis.
- `Ω` an algebraic closure of `ℚ` and `v` the real place: the places of `Ω` above `v` are the
  embeddings `Ω → ℂ` up to complex conjugation, and for `L = ℚ(i)` the basic compact open set of
  places restricting to the complex place of `ℚ(i)` is all of them.
- The direction of the action. On `ℚ(i)` let `w₁` be the place above `5` at which `2 + i` has
  absolute value `1/5`. For complex conjugation `c`, `cw₁` takes the value `w₁(2 − i) = 1` at
  `2 + i` and `w₁(2 + i) = 1/5` at `2 − i`, so `c` exchanges the two places above `5`.

*Needs:* §§0.1–0.4; Tau Ceti `ValuationSubring.exists_algEquiv_smul_eq_of_comap_eq_of_isGalois`,
`AbsoluteValue.Place.exists_smul_eq_of_under_eq`,
`AbsoluteValue.sum_finrank_quotient_eq_finrank_quotient_mul_finrank`,
`AbsoluteValue.maximalSpectrumEquivLiesOver`, `AbsoluteValue.finite_setOf_liesOver`,
`AbsoluteValue.extension`.
