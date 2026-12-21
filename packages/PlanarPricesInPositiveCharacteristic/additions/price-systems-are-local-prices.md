### 9.4 Price systems as local prices

Let K be a field and H a price system on a pseudometric space (X, d) over K (SpectralPointsOfPlacedTensors 5.1), with shared-bit price δ. Then δ is a width function on X with δ({a, b}) = d(a, b) for a ≠ b, and the function F equal to H on nonzero placed tensors over K with sites in X and to −∞ at zero tensors is a local price for the trivial absolute value of K at the width δ. This is the converse of 9.3(b): applied to F, 9.3(b) returns H, since d_δ(a, b) = δ({a, b}) = d(a, b).

*Needs:* 8.1–8.4, 9.3; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1.

Route:

1. *Width function.* δ(S) = H_S(Δ_S(2)) is nonnegative for nonempty S, a price being nonnegative on nonzero tensors (SpectralPointsOfPlacedTensors 4.1); δ({a}) = 0, and δ({a, b}) = d(a, b) for a ≠ b (SpectralPointsOfPlacedTensors 5.1).
2. *Flexible price.* F is −∞ exactly at zero tensors. F(T ⊗ U) = F(T) + F(U): a product of placed tensors is zero exactly when a factor is, and otherwise H is additive on it, products of placed tensors grouping to Kronecker products up to ≈ (SpectralPointsOfPlacedTensors 1.3). For c ≠ 0, cT ≈ T, so F(cT) = F(T) = log₂ 1 + F(T). The valuation ring of the trivial absolute value is K (8.3), so F must be monotone under all restrictions; it is, as a restriction of a zero tensor is zero and H is monotone on nonzero tensors. Padding does not change F, by condition (i) of SpectralPointsOfPlacedTensors 5.1, the padding of a zero tensor being zero.
3. *Block families are direct sums.* Let T₁, …, T_m be a block family on a nonempty finite S ⊆ X (8.2), read on the grouped tensors on S. At each site of S the indices used by the members are disjoint, so the 0/1 matrix sending an index used by T_i to its copy in the i-th summand, and an index used by no member to 0, maps Σ_i T_i onto ⊕_i T_i: a nonzero coordinate of the sum is a coordinate of exactly one member, and all its indices go to that member's summand. The converse restriction is SpectralPointsOfPlacedTensors 1.4(c). So Σ_i T_i ≈ ⊕_i T_i on S.
4. *The direct-sum law.* If S has at least two points and δ(S) > 0, then H_S = δ(S)·log₂ Φ on nonzero tensors for a spectral point Φ on S (SpectralPointsOfPlacedTensors 4.2), and Φ is additive under ⊕ and 0 at zero tensors. So 2^(F(Σ_i T_i)/δ(S)) = Φ(⊕_i T_i) = Σ_i 2^(F(T_i)/δ(S)), a zero member contributing 2^(−∞) = 0, which says F(Σ_i T_i) = soft_(δ(S))(F(T₁), …, F(T_m)) (8.1); when every member is zero both sides are −∞. If δ(S) = 0 or S is a single point, H vanishes on nonzero tensors on S (SpectralPointsOfPlacedTensors 4.2 and 5.1), and the law is soft₀, the maximum: the sum is nonzero exactly when some member is.

**Checks.**

- *The value −∞ at zero is needed.* On two points at distance g > 0, with the value 0 at zero tensors, the block family E_ab(2), 0 would ask g = soft_g(g, 0) = g·log₂(2 + 1) ≈ 1.585·g; with −∞ it asks g = soft_g(g, −∞) = g.
- *Distance 0.* On two points at distance 0 the only price system is zero (SpectralPointsOfPlacedTensors 5.1), δ = 0, and the law is the maximum: the block family e₀ ⊗ e₀, e₁ ⊗ e₁ sums to E_ab(2), of value 0 = max(0, 0).
- *A label is a block family.* For the price system of the cut price of 8.4 across {a} on S = {a, b, c} (9.3(b)), δ(S) = g, and Δ_S(2) is the sum of the block family e₀ ⊗ e₀ ⊗ e₀, e₁ ⊗ e₁ ⊗ e₁ of value 0; the law gives soft_g(0, 0) = g = δ(S), the value of Δ_S(2) by definition.
