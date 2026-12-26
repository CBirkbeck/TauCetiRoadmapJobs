### 1.7 Superdiagonal quotients over a multiplicatively closed subgroup

Let `R` be a commutative ring, `S ⊆ R` an additive subgroup with `S·S ⊆ S` (a subring, an ideal, or
`0`), `n ≥ 1` and `1 ≤ d ≤ n`. Prove that the matrices `g ∈ Uₙ₊₁(R)` with `g_ij ∈ S` whenever
`0 < j − i < d` form a subgroup `G_d(S)`; that for `g, h ∈ G_d(S)` and `i < j` with `j − i ≤ d`,
`(gh)_ij − g_ij − h_ij ∈ S`; and that `g ↦ (g_{i,i+d} mod S)_{0≤i≤n−d}` is a surjective homomorphism
`G_d(S) → ((R/S)^{n+1−d}, +)` with kernel `G_{d+1}(S)`. For `S = 0`, `G_d(0) = U^{d−1}` in the HW
indexing of 1.2, the homomorphism is a surjection `U^{d−1} → R^{n+1−d}` with kernel `U^d`, and
`d = 1` is the adjacent quotient of 1.3. Route: `(gh)_ij = g_ij + h_ij + Σ_{i<k<j} g_ik h_kj`, and
for `j − i ≤ d` both `k − i` and `j − k` lie strictly between `0` and `d`, so every product lies in
`S·S ⊆ S`; inverses by induction on the distance, from `g·g⁻¹ = 1`; the elementary matrices
`e_{i,i+d}(r)` lie in `G_d(S)` and give surjectivity.
*Needs:* 1.1, 1.3; Tau Ceti `TauCeti.upperUnitriangularGroup`,
`TauCeti.UpperUnitriangularGroup.superdiagonalSubgroup`,
`TauCeti.UpperUnitriangularGroup.adjacentHom`.

**Checks.**

- Multiplicative closure is needed. For the additive subgroup `S = ½ℤ` of `ℚ`, which is not closed
  under multiplication, `d = 2` and `g = h = e₀₁(½)e₁₂(½)` in `U₃(ℚ)`: both lie in `G₂(S)`, while
  `(gh)₀₂ − g₀₂ − h₀₂ = g₀₁h₁₂ = ¼ ∉ S`. And `e₀₁(½)` and `e₁₂(½)` lie in `G₃(S)`, their corner
  entries being `0`, while their product has corner `¼ ∉ S`, so `G₃(S)` is not closed under products.
- An ideal. For `S = 2ℤ ⊆ ℤ`, `d = 2` and `g = h = e₀₁(2)e₁₂(2)`: `g₀₂ = 4` and
  `(gh)₀₂ = 4 + 4 + 2·2 = 12`, which is `g₀₂ + h₀₂` modulo `2ℤ`.
- For `S = R` every `G_d(R)` is `Uₙ₊₁(R)` and the quotients are trivial; for `S = 0` and `d = 1` the
  map is the adjacent-entry map of 1.3.
