### 5.6 Compact objects form a thick subcategory

Let `T` be a pretriangulated category with small coproducts, indexed by types in the universe of
its morphisms. Call `X` compact, as in §5.5, when the canonical map `⨁_i Hom(X, Y_i) →
Hom(X, ⨁_i Y_i)` of abelian groups is bijective for every small family `(Y_i)`. Prove that the
compact objects form a thick subcategory of `T` (Neeman, *The connection between the K-theory
localization theorem of Thomason, Trobaugh and Yao and the smashing subcategories of Bousfield and
Ravenel*, Ann. Sci. Éc. Norm. Supér. 25 (1992), Def 0.2, p. 548): they contain `0`, are closed
under isomorphisms, under `X ↦ X[1]` and `X ↦ X[−1]`, under extensions (if two vertices of a
distinguished triangle are compact, so is the third) and under direct summands. For the shifts,
`[n]` is an equivalence, so it commutes with coproducts and `Hom(X[n], ⨁_i Y_i) ≅
Hom(X, ⨁_i Y_i[−n])`. For a distinguished triangle `X → Y → Z → X[1]` with `X` and `Y` compact,
the five-term exact sequences `Hom(Y[1], W) → Hom(X[1], W) → Hom(Z, W) → Hom(Y, W) → Hom(X, W)`
for `W = Y_i`, summed over `i`, map by the canonical maps to the one for `W = ⨁_i Y_i` (a direct
sum of exact sequences of abelian groups is exact), and the five lemma gives bijectivity at `Z`
from bijectivity at the four outer terms; the other two positions follow by rotating the triangle.
For summands, if `X` is a retract of a compact `Y`, the canonical map for `X` is a retract of the
canonical map for `Y`, by naturality in the first variable, and a retract of a bijection is a
bijection.
*Needs:* §5.5; Mathlib `CategoryTheory.Pretriangulated`, `CategoryTheory.Limits.HasCoproducts`,
`CategoryTheory.preadditiveCoyoneda`, `ObjectProperty.IsTriangulated`,
`ObjectProperty.IsStableUnderRetracts`.

**Checks.**
- For `C` the one-object DG category of a field `k` (§5.5's Check), `k` is compact in `D(C)`, and
  so is the cone of `0 : k → k`, which is `k ⊕ k[1]`; the coproduct `⨁_n k` over `n ∈ ℕ` is not
  compact, so the compact objects are closed under finite sums but not under infinite ones.
- In the derived category of abelian groups, the triangle `ℤ → ℤ → ℤ/p → ℤ[1]`, with first map
  multiplication by `p`, makes `ℤ/p` compact. Directly: `Hom(ℤ/p, ⨁_n ℤ/p)` over `n ∈ ℕ` is
  `Hom` of abelian groups out of the finitely generated group `ℤ/p`, which lands in finitely many
  summands, so it is `⨁_n ℤ/p`, as the five-lemma argument predicts.
- The abelian-group reading of `Hom(X, −)` is the one that makes sense: read as a functor to sets
  sending coproducts to disjoint unions, no object would be compact, since for the empty family
  the coproduct is `0` and `Hom(X, 0)` is a point, not the empty set.
