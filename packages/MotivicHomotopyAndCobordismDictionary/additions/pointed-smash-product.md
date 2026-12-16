### E5:presentability.7 Pointed objects and the smash product

**Pointed objects of a presentable category** (*pointedObjects*, *plusAdjunction*, *pointedObjects_tensor*). For a presentable ∞-category C with a terminal object ∗, the ∞-category C_∗ of pointed objects is the full subcategory of `Fun(Δ¹, C)` spanned by the arrows whose source is terminal; equivalently it is the coslice under a terminal object, Tau Ceti `SSet.coslice`. It is pointed, with zero object the identity of ∗. The forgetful functor C_∗ → C, which remembers the target, has a left adjoint X ↦ X₊ = X ⊔ ∗, pointed by the summand ∗. There is an equivalence C ⊗ `Spaces_∗` ≃ C_∗ under which `id_C ⊗ (−)₊` corresponds to C → C_∗, X ↦ X₊; in particular C_∗ is presentable. The pair (`Spaces_∗`, S⁰) is an idempotent object of *PrL*, and the presentable ∞-categories on which it acts are exactly the pointed ones, so C ↦ C_∗ is left adjoint to the inclusion of pointed presentable ∞-categories into *PrL*, and C → C_∗ is an equivalence when C is pointed. (HA Example 4.8.1.21, p. 715; Proposition 4.8.2.11, p. 720.)

Provide *pointedObjects*, *plusAdjunction* (the left adjoint `(−)₊` of the forgetful functor, with its unit) and *pointedObjects_tensor* (the equivalence with C ⊗ `Spaces_∗`, compatible with `(−)₊`).

**Checks.**

- For C = `Spaces`, `C_∗` is `Spaces_∗` and `∗₊ = S⁰` has two points.
- For pointed C the forgetful functor `C_∗ → C` is an equivalence and `X₊ ≃ X`, the base point being the zero map `0 → X`.
- The source must be terminal. For C = `Spaces`, the ∞-category of objects under S⁰ is not pointed: its initial object, the identity of S⁰, and its terminal object, S⁰ → ∗, are not equivalent, since a map from S⁰ → ∗ to the identity under S⁰ would factor the identity of S⁰ through a point.

*Needs:* §E0.3; §E0.4; §E3.2 (*adjointFunctorTheorem*); §E5:presentability.2 (*PrL*, *presentableTensor*); Tau Ceti `SSet.coslice`.

**The smash product and its universal property** (*smashProduct*, *smashProduct_universal*, *smashExtension_cofibre*). Let C be a presentably symmetric monoidal ∞-category, a commutative algebra in *PrL*, so that its tensor product preserves small colimits separately in each variable. Then C_∗ carries a presentably symmetric monoidal structure, the smash product ∧ induced by C, for which `(−)₊ : C → C_∗` is symmetric monoidal; its unit is 1₊, which is ∗ ⊔ ∗ when the tensor product of C is cartesian. For every pointed presentably symmetric monoidal D, composition with `(−)₊` is an equivalence from the ∞-category of colimit-preserving symmetric monoidal functors C_∗ → D to that of colimit-preserving symmetric monoidal functors C → D. The extension F̃ of a colimit-preserving F : C → D to C_∗ sends a pointed object u : ∗ → X to the cofibre of F(u) : F(∗) → F(X). When C is already pointed, the smash product is the tensor product of C. (Robalo Corollary 5.4 and Remark 5.5, p. 99.)

Provide *smashProduct*, *smashProduct_universal* (the equivalence of functor ∞-categories given by composition with `(−)₊`) and *smashExtension_cofibre* (the cofibre formula for the extension).

**Checks.**

- For C = `Spaces` with the cartesian product, `X₊ ∧ Y₊ ≃ (X × Y)₊` and the unit is `S⁰`. For finite sets X and Y with a and b points, `X₊ ∧ Y₊` has ab + 1 points; for a = 2 and b = 3 it has 7.
- The forgetful functor `Spaces_∗ → Spaces` is not symmetric monoidal: `S⁰ ∧ S⁰ ≃ S⁰` has two points, while `S⁰ × S⁰` has four.
- The cofibre formula for F = `(−)₊ : Spaces → Spaces_∗` sends u : ∗ → X to the cofibre of `S⁰ → X₊`, which collapses the image of S⁰, the point u and the added point, and returns X pointed by u. So the extension of `(−)₊` is the identity of `Spaces_∗`, as the universal property requires.

*Proof route.* By *pointedObjects_tensor* and idempotence of (`Spaces_∗`, S⁰), the functor `− ⊗ Spaces_∗` is a symmetric monoidal localization of *PrL* onto the pointed presentable ∞-categories (§E5:abstract.3). A symmetric monoidal left adjoint carries commutative algebras to commutative algebras and stays left adjoint on them (§E5:abstract.2), which gives the smash product, the symmetric monoidal `(−)₊ = id_C ⊗ (−)₊` and the universal property. For the cofibre formula, in C_∗ the pointed object u : ∗ → X is the pushout of `X₊ ← ∗₊ → ∗` along `u₊` and the map to the zero object, as one checks on underlying objects; F̃ preserves this pushout and sends Y₊ to F(Y).

*Needs:* *pointedObjects*; *plusAdjunction*; *pointedObjects_tensor*; §E5:abstract.2 (*commutativeAlgebras*); §E5:abstract.3 (monoidal localizations); §E5:presentability.2 (*PrL*, *presentableTensor*).
