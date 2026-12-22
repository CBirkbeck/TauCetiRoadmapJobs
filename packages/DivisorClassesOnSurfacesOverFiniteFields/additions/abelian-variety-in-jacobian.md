### E.8 Abelian varieties in Jacobians of curves

Let `A` be an abelian variety of dimension `g ≥ 1` over an infinite field `k`. Prove that there is a
smooth projective geometrically connected curve `Γ ⊂ A^∨` through `0`, a complete intersection of
`g − 1` members of a very ample linear system on `A^∨` (for `g = 1`, `Γ = A^∨`), such that the
restriction of line bundles `A ≅ Pic⁰(A^∨) → Pic⁰(Γ) = Jac(Γ)` (E.4 for the first map, D.8 for the
Jacobian) is a closed immersion of abelian varieties.

Route. *The curve.* Take `H` a large multiple of a very ample divisor on `A^∨`, so large that
`Hⁱ(A^∨, O(jH)) = 0` for every `i > 0` and `j ≥ 1` (Serre vanishing, SchemeAndStackFoundations §2.6),
and let `Γ` be the intersection of `g − 1` general members of `|H|` through `0`. Write `H = H₀ + H₁`
with `H₀` very ample and `H₁` a positive multiple of `H₀`. Away from `0`, `Γ` is smooth by Bertini's
theorem over the infinite field `k` (SchemeAndStackFoundations §4.13), applied on `A^∨ ∖ {0}` to the
sections of `O(H)` vanishing at `0`: they contain the products `s₀s₁` of a section `s₀` of `O(H₀)`
vanishing at `0` and a section `s₁` of `O(H₁)`, which give the pair of the morphism defined by the `s₀`,
defined away from `0`, and the embedding defined by `O(H₁)`, followed by the Segre embedding, an
immersion of `A^∨ ∖ {0}`. At `0`, `Γ` is smooth of dimension one, since `g − 1` general sections of
`O(H)` vanishing at `0` have linearly independent differentials there, those differentials filling the
cotangent space at `0` as `H` is very ample. Both conditions are open and nonempty on the space of
`(g − 1)`-tuples of sections vanishing at `0`, which has `k`-points in their intersection as `k` is
infinite. So `Γ` is a smooth curve; this is the curve of the
classical proof that `A^∨` is a quotient of the Jacobian of `Γ` (Milne, *Jacobian Varieties*, Theorem
10.1 and its proof, pp. 198–200). *Vanishing on twists.* Work over an algebraic closure of `k`. For an
ample `L` on `A^∨`, the homomorphism `φ_L : x ↦ t_x^*L ⊗ L⁻¹` from `A^∨` to `Pic⁰(A^∨)` (E.5) has
finite kernel: on the reduced identity component `B` of its kernel, an abelian subvariety, `L|_B` is
invariant under all translations of `B`, so algebraically equivalent to zero on `B` (E.3), and ample,
which forces `B = 0` (on a curve in `B` its degree would be both zero and positive); as source and
target have dimension `g` (E.3, E.4), `φ_L` is onto. With `L = O(jH)` and `j ≥ 1`, every
`M ∈ Pic⁰(A^∨)` has `M⁻¹ ≅ t_x^*O(jH) ⊗ O(−jH)` for a point `x`, so
`M(−jH) ≅ t_x^*O(−jH)` has the cohomology of `O(−jH)`, which by Serre duality
(SchemeAndStackFoundations §2.20; the canonical bundle of `A^∨` is trivial, its cotangent bundle being
free) is dual to that of `O(jH)` in the complementary degree: `Hⁱ(A^∨, M(−jH)) = 0` for `i < g`.
*Cohomology of the restriction.* The Koszul complex of the `g − 1` equations of `Γ`, tensored with `M`,
resolves the kernel `N` of `M → M|_Γ` by the sums `K_j` of copies of `M(−jH)`, `1 ≤ j ≤ g − 1`, with
`K_j` in homological degree `j − 1`; so `Hᵃ(N)` is built from the groups `H^(a + j − 1)(K_j)`, all zero
for `a ≤ 1` because `a + j − 1 ≤ g − 1`. Hence `H⁰(N) = H¹(N) = 0`, and restriction to `Γ` is bijective
on `H⁰(M)` and injective on `H¹(M)`. *The kernel of the restriction map.* For `M = O`: `H⁰(Γ, O_Γ)` is
one-dimensional, so `Γ` is geometrically connected, and restriction `H¹(A^∨, O) → H¹(Γ, O_Γ)`, the
tangent map of `Pic⁰(A^∨) → Jac(Γ)` at `0`, is injective. For a geometric point `M` of the kernel,
`M|_Γ ≅ O_Γ`, so `H⁰(A^∨, M)` is one-dimensional; the divisor of a nonzero section is effective and
algebraically equivalent to zero, so its degree against `H^(g−1)` is zero and it is zero, and `M ≅ O`.
The kernel is then a finite group scheme with one geometric point and zero tangent space, hence
trivial, and a proper homomorphism with trivial kernel is a monomorphism and a closed immersion
(OpenAI, *The Tate conjecture for divisors in positive characteristic*, 2026, Proposition 13.2 and its
proof, p. 62). *Needs:* D.8, E.1, E.2, E.3, E.4, E.5; SchemeAndStackFoundations §§2.6, 2.20 and 4.13.

**Checks.**
- For `g = 1` the curve is `A^∨` and the map is the biduality isomorphism `A ≅ Pic⁰(A^∨)`.
- For `A = E₁ × E₂` a product of elliptic curves, `Γ` is a member of a very ample linear system on the
  abelian surface `E₁^∨ × E₂^∨`, which lies in no `ℙ³`, so `h⁰ = Γ²/2 ≥ 5` and `Γ² ≥ 10`; by adjunction
  `Γ` has genus `1 + Γ²/2 ≥ 6`, so `A` is a proper abelian subvariety of `Jac(Γ)`, not all of it.
