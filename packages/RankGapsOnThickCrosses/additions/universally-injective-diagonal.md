### 0.33 The diagonal of a universally injective morphism

Let `f : X → Y` be separated, locally of finite type and universally injective. Prove
*diagonal_isThickening_of_universallyInjective*: the diagonal `X → X ×_Y X` is a closed immersion
that is surjective (Mathlib `AlgebraicGeometry.universallyInjective_eq_diagonal`), its ideal is of
finite type and therefore locally nilpotent, and it is nilpotent when `X ×_Y X` is noetherian. Prove
the two consequences:

- for `f` finite and universally injective and `M` quasi-coherent on `X`, `f^*f_*M` is the direct
  image along the first projection `X ×_Y X → X` of the pull-back of `M` along the second (base
  change for the affine `f`, §0.32), a module on a thickening of the diagonal;
- a section `j : S → P` of a separated, locally of finite type, universally injective morphism
  `P → S` is a surjective closed immersion with locally nilpotent ideal.

Route: the diagonal of a separated morphism is a closed immersion; it is surjective by Mathlib's
criterion; it is a section of a projection that is locally of finite type, so its ideal is of finite
type; and a finitely generated ideal contained in the nilradical is locally nilpotent. The section
`j` is the base change of the diagonal of `P → S` along `(j ∘ p, id)`.

*Needs:* §§0.23 and 0.32; Mathlib `AlgebraicGeometry.universallyInjective_eq_diagonal`.

**Checks.**
- For `t ↦ t^p` on `𝔸¹` over a field of characteristic `p`, `X ×_Y X = Spec k[t, u]/((u − t)^p)`,
  and the diagonal ideal `(u − t)` has nilpotency order exactly `p`.
- For `Spec k ⊔ Spec k → Spec k`, which is not universally injective, the diagonal is open and
  closed but not surjective.
- The section `Spec k → Spec k[ε]/(ε²)` of the structure morphism `Spec k[ε]/(ε²) → Spec k` has
  ideal `(ε)`, of square zero; it is not an isomorphism (lengths `1` and `2`).
