### 3.10 Simultaneously nonspecial twists

Prove *exists_nonspecial_twist*: let `Z` be a smooth proper geometrically connected curve of genus `g`
over an algebraically closed field `k`, `L_1, …, L_ν` line bundles on `Z` and `δ ∈ ℤ` with
`deg L_i + δ ≥ g − 1` for every `i`. Then some line bundle `A` of degree `δ` has
`H¹(Z, L_i ⊗ A) = 0` for every `i`.

Route. Start from a line bundle `A` of degree `e ≥ δ` with `deg L_i + e > 2g − 2` for every `i`, so
that every `H¹(L_i ⊗ A)` vanishes (§3.2, `lineBundle_degree_bounds`). While `e > δ`, every
`L_i ⊗ A` has degree `≥ g` and `H¹ = 0`, so `h⁰(L_i ⊗ A) = deg(L_i ⊗ A) + 1 − g ≥ 1` (Riemann–Roch,
§3.3) and its base locus is finite. `Z` has infinitely many closed points, so some closed point `P`
lies in none of these base loci. In the long exact sequence of
`0 → L_i ⊗ A(−P) → L_i ⊗ A → κ(P) → 0` the map `H⁰(L_i ⊗ A) → κ(P)` is onto, so
`H¹(L_i ⊗ A(−P)) = 0` for every `i`. Replace `A` by `A(−P)`, of degree `e − 1`, and repeat down to
degree `δ`. For one line bundle (`ν = 1`) and a separably closed `k`, this step is Tau Ceti
`TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_groundField_twist_step` (a twist with `h⁰ > 0` and
`H¹ = 0` is replaced by one with `h⁰` one less and `H¹ = 0`), and its iteration
`TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_groundField_nonspecial_twist` reaches `h⁰ = 1` and
`H¹ = 0`, so a twist of degree `g − deg L_1` by Riemann–Roch; what this section adds is one point
`P` outside the base loci of all the `L_i ⊗ A` at once, and the stop at the prescribed degree `δ`.

*Needs:* §3.2, §3.3; Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf.eulerDegree`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`.

**Checks.**
- On an elliptic curve (`g = 1`) with `L_1 = O` and `δ = 0`, `A = O(P − Q)` with `P ≠ Q` has
  `H¹(A) = 0`, as `A` is a nontrivial line bundle of degree `0`, while `A = O` has `H¹(O) ≅ k`; so
  `A` must be chosen.
- *The bound is sharp.* If `deg L_i + δ = g − 2`, then `χ(L_i ⊗ A) = −1` for every `A` of degree `δ`,
  so `H¹(L_i ⊗ A) ≠ 0`.
