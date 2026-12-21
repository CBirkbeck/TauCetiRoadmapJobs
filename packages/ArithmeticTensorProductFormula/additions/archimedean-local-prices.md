### 8.6 Archimedean local prices

Let K be a field, |·| an absolute value on K, which may be archimedean, λ > 0 a scale and W a width function on a set X of sites (8.4). For a placed tensor T, ‖T‖₂ = (Σ_x |T_x|²)^(1/2) is the Euclidean norm of the entries of its grouped tensor on a finite set of sites containing the placement; padding does not change it. For a finite set S of sites, c ∈ K and matrices A_s over K, one at each s ∈ S, acting on the grouped legs at s, ‖c·⊗_(s∈S) A_s‖ is the operator norm of c·⊗_(s∈S) A_s for these norms, with log₂ 0 = −∞. An archimedean local price at (|·|, λ, W) assigns to every placed tensor T over K with sites in X a value F(T) ∈ ℝ ∪ {−∞} such that:

- F(T) = −∞ exactly when T = 0;
- F(T ⊗ U) = F(T) + F(U) for products of placed tensors;
- F(cT) = λ·log₂|c| + F(T) for c ∈ K;
- F(U) ≤ F(T) + λ·log₂‖c·⊗_(s∈S) A_s‖ whenever U_y = c·(⊗_(s∈S) A_s)·T_x on a finite set S of sites containing both placements;
- F(T₁ + ⋯ + T_m) = soft_(W(S)+λ/2)(F(T₁), …, F(T_m)) for every block family T₁, …, T_m on every nonempty finite S ⊆ X (8.2);
- moving a leg of dimension q from a site a to a site b raises F by at most W({a, b})·log₂ q.

The scale λ is kept apart from |·| because |·|^λ need not be an absolute value when |·| is archimedean and λ > 1. Even for a nonarchimedean |·| this is not the notion of a local price for |·|^λ (8.4): the Euclidean norms replace the maximum of the entries, and the width of the direct-sum law is raised by λ/2. In the last law the moved leg is not paid for through a wire, as in 9.2(c): contracting with the covector that equates two indices has operator norm at most √q for the Euclidean norms, by the triangle inequality and the Cauchy–Schwarz inequality (the identity matrix attains √q over ℝ or ℂ with the usual absolute value; for q ≥ 1 and a nonarchimedean |·| the norm is 1), and E_ab(q) has value (W({a, b}) + λ/2)·log₂ q here, so that route bounds the move only by (W({a, b}) + λ)·log₂ q. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/HeckeWeil/T, file Defs.lean) has the laws of prices with an archimedean flag, as context only.

*Needs:* 8.1, 8.2, 8.4; SpectralPointsOfPlacedTensors §§1.1 and 1.3; Mathlib `AbsoluteValue`.

**Checks.**

- *The ℓ² size.* F(T) = λ·log₂‖T‖₂ is an archimedean local price at (|·|, λ, 0) for every absolute value |·| on K, and 0 is a width function. Indeed ‖T ⊗ U‖₂ = ‖T‖₂·‖U‖₂, ‖cT‖₂ = |c|·‖T‖₂, and ‖U‖₂ ≤ ‖c·⊗_s A_s‖·‖T‖₂ when U = c·(⊗_s A_s)·T. The members of a block family have disjoint supports, so ‖Σ_i T_i‖₂² = Σ_i ‖T_i‖₂², which is the direct-sum law at width λ/2. Moving a leg does not change the entries.
- *The width W(S) + λ/2 is forced.* For T = (3, 4) at one site, read as the block family (3, 0), (0, 4), the ℓ² size gives soft_(λ/2)(λ·log₂ 3, λ·log₂ 4) = (λ/2)·log₂(9 + 16) = λ·log₂ 5. At width 0 the law would give λ·log₂ 4. Over ℝ with the usual absolute value, at one site, the permutation of e₁ and e₂ and the matrix (1/√2)·[[1, 1], [1, −1]] have operator norm 1, as have their inverses, so every archimedean local price has F(e₁) = F(e₂) = p and F(e₁ + e₂) = F(√2·e₁) = p + λ/2. The direct-sum law at width W(S) + λ/2 = λ/2 gives the same value, while the law at width W(S) = 0 would give p, so no function would satisfy it.
- *The contraction norm depends on |·|.* On K^(q×q) with q = 2, the covector x ↦ x₀₀ + x₁₁ has operator norm √2 over ℝ with the usual absolute value: the identity matrix has value 2 and Euclidean norm √2. Over 𝔽₂ with the trivial absolute value its operator norm is 1: every value has absolute value at most 1, every x ≠ 0 has ‖x‖₂ ≥ 1, the unit matrix at (0, 0) gives ratio 1, and the identity matrix gives ratio 0.
- *Non-example.* The entry size λ·log₂ max_x |T_x| is a local price for |·|^λ at width 0 when |·| is nonarchimedean (8.4, Checks), but not an archimedean local price: the block family e₁, e₂ at one site has entry size 0 and sum of entry size 0, while the direct-sum law asks soft_(λ/2)(0, 0) = λ/2.
