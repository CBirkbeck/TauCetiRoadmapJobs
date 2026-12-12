### E5:abstract.6 Opposite symmetric monoidal structures, oplax left adjoints and internal duals

**The opposite symmetric monoidal structure and commutative coalgebras** (*oppositeSymmetricMonoidal*, *commutativeCoalgebras*). Let C be a symmetric monoidal ∞-category (E5:abstract.1). Prove that the symmetric monoidal structure of C determines one on `Cᵒᵖ`, the opposite structure, well defined up to contractible choice, whose tensor product and unit on objects are those of C: by the supplied straightening over `N(Fin_∗)` (E0.7), C is a commutative monoid `N(Fin_∗) → Cat∞`, and composing it with the involution of `Cat∞` that takes an ∞-category to its opposite gives the structure on `Cᵒᵖ`. The involution is constructed here as a functor of ∞-categories: on objects it is Mathlib's `SSet.opFunctor`, and on mapping anima it is the identification `Fun(C, D)^≃ ≃ Fun(Cᵒᵖ, Dᵒᵖ)^≃` read through the canonical homeomorphism `|K| ≅ |Kᵒᵖ|` of geometric realizations (HA Remark 2.4.2.7, p. 294). A symmetric monoidal functor `F : C → D` induces a symmetric monoidal functor `Fᵒᵖ : Cᵒᵖ → Dᵒᵖ`, compatibly with identities and composition. The ∞-category of commutative coalgebras of C is `CAlg(Cᵒᵖ)ᵒᵖ`, with *commutativeAlgebras* taken for this structure, the commutative analogue of the associative coalgebras `Alg(Cᵒᵖ)ᵒᵖ` of HA Remark 5.2.2.19, p. 828.

Provide *oppositeSymmetricMonoidal*, *oppositeSymmetricMonoidalFunctor* and *commutativeCoalgebras*.

**Checks.**

- For the cartesian structure on `Spaces`, the opposite structure on `Spacesᵒᵖ` is cocartesian, so the forgetful functor from commutative coalgebras of `Spaces` to `Spaces` is an equivalence, every anima being a coalgebra through its diagonal. For commutative algebras of `Spaces`, the commutative monoids in anima, the forgetful functor to `Spaces` is not an equivalence: the empty anima carries no commutative monoid structure, and a two-point set carries several.
- The unit of `Cᵒᵖ` is the unit of C, and the opposite of the opposite structure is the structure of C.

**Left adjoints of symmetric monoidal functors** (*oplaxLeftAdjoint*). Let `F : C → D` be a symmetric monoidal functor of symmetric monoidal ∞-categories with a left adjoint L. Then `Fᵒᵖ : Cᵒᵖ → Dᵒᵖ` is symmetric monoidal with right adjoint `Lᵒᵖ`. Prove that `Lᵒᵖ` is the underlying functor of the right adjoint of `Fᵒᵖ` relative to `N(Fin_∗)`, which is a lax symmetric monoidal functor `Dᵒᵖ → Cᵒᵖ` (*laxMonoidalFunctors*; HA Corollary 7.3.2.7, p. 1292). So `L : D → C` is an oplax symmetric monoidal functor: it comes with natural maps `L(x ⊗ y) → L(x) ⊗ L(y)` and `L(1) → 1`, the latter being the counit `L(F(1)) → 1` of the adjunction. Moreover L carries commutative coalgebras of D to commutative coalgebras of C; in particular `L(1)` is a commutative coalgebra of C.

Provide *oplaxLeftAdjoint* and *oplaxLeftAdjoint_coalgebras*.

**Checks.**

- For the identity functor, L is the identity and its structure maps are identities.
- For the diagonal `D∞(k) → D∞(k) × D∞(k)` of a field k, the left adjoint is the sum, and it takes the unit `(k, k)` to the coalgebra `k ⊕ k` whose counit is the fold `k ⊕ k → k` and whose comultiplication sends each basis vector `e_i` to `e_i ⊗ e_i`.

**Internal duals** (*internalDualLax*). Let C be a closed symmetric monoidal ∞-category, with internal Hom `[X, Y]` right adjoint to `− ⊗ X`. The duality pairing of C, whose objects are the triples `(X, Y, X ⊗ Y → 1)`, is a pairing of symmetric monoidal ∞-categories, and it is left representable by `[X, 1]`. Prove that `X ↦ [X, 1]` refines to a lax symmetric monoidal functor `Cᵒᵖ → C`, for the structure of *oppositeSymmetricMonoidal* on the source, whose structure maps `[X, 1] ⊗ [Y, 1] → [X ⊗ Y, 1]` are adjoint to the tensor product of the evaluations and are equivalences when X or Y is dualizable, that is, has a dual with evaluation and coevaluation maps satisfying the triangle identities in the homotopy category of C (HA Remark 5.2.2.25, p. 830, for pairings of E_k-monoidal ∞-categories, applied with k = ∞; HA Remarks 5.2.5.8 and 5.2.5.10, pp. 860–861, for monoidal ∞-categories). So `X ↦ [X, 1]` carries commutative coalgebras of C to commutative algebras of C, the counit of a coalgebra to the unit of its dual.

Provide *internalDualLax* and *internalDualLax_coalgebras*.

**Checks.**

- The coalgebra `k ⊕ k` of the previous Checks has as internal dual in `D∞(k)` the algebra `k × k` with the componentwise product, its unit dual to the fold.
- The functor is lax and not strong: in `D∞(k)` for a field k, with `X = Y = ⊕_ℕ k`, the structure map `(∏_ℕ k) ⊗_k (∏_ℕ k) → ∏_{ℕ×ℕ} k` is injective with image the matrices of finite rank, and misses the identity matrix.

*Needs:* E5:abstract.1 (*OMonoidalCategory*, *laxMonoidalFunctors*); E5:abstract.2 (*commutativeAlgebras*); E5:abstract.3 (the supplied relative adjunctions); E0.7 (the supplied general straightening); E0.5 (`Cat∞`); Mathlib `SSet.opFunctor`.
