### E.8 Abelian varieties in Jacobians of curves

Let `A` be an abelian variety of dimension `g ≥ 1` over an infinite field `k`. Prove that there is a
smooth projective geometrically connected curve `Γ ⊂ A^∨` through `0`, a complete intersection of
`g − 1` members of a very ample linear system on `A^∨` (for `g = 1`, `Γ = A^∨`), such that the
restriction of line bundles `A ≅ Pic⁰(A^∨) → Pic⁰(Γ) = Jac(Γ)` (E.4 for the first map, D.8 for the
Jacobian) is a closed immersion of abelian varieties. Route: cut `Γ` out by `g − 1` general members
through `0` of a high multiple `|H|` of a very ample linear system, by Bertini's theorem over the
infinite field `k` (SchemeAndStackFoundations §4.13); this is the curve of the classical proof that
`A^∨` is a quotient of the Jacobian of `Γ` (Milne, *Jacobian Varieties*, Theorem 10.1 and its proof,
pp. 198–200). For every `M` in `Pic⁰` of `A^∨` over an algebraic closure of `k` and every `j ≥ 1`,
`M(−jH)` is a translate of `O(−jH)` (E.1, E.3), so by Serre duality and Serre vanishing
(SchemeAndStackFoundations §§2.6 and 2.20) it has no cohomology in degrees below `g`; the Koszul
resolution of `O_Γ` then shows that restriction to `Γ` is bijective on `H⁰(M)` and injective on
`H¹(M)`. For `M = O` this makes `Γ` geometrically connected and the map to `Jac(Γ)` injective on
tangent spaces, which are `H¹(A^∨, O)` and `H¹(Γ, O)`. If `M|_Γ` is trivial, `M` has a nonzero section,
whose divisor is effective and numerically trivial, hence zero, so `M ≅ O`. A homomorphism of abelian
varieties that is injective on geometric points and on tangent spaces has trivial kernel and is a
closed immersion (OpenAI, *The Tate conjecture for divisors in positive characteristic*, 2026,
Proposition 13.2, proof, p. 62). *Needs:* D.8, E.1, E.2, E.3, E.4; SchemeAndStackFoundations §§2.6,
2.20 and 4.13.

**Checks.**
- For `g = 1` the curve is `A^∨` and the map is the biduality isomorphism `A ≅ Pic⁰(A^∨)`.
- For `A = E₁ × E₂` a product of elliptic curves, `Γ` is a member of a very ample linear system on the
  abelian surface `E₁^∨ × E₂^∨`, which lies in no `ℙ³`, so `h⁰ = Γ²/2 ≥ 5` and `Γ² ≥ 10`; by adjunction
  `Γ` has genus `1 + Γ²/2 ≥ 6`, so `A` is a proper abelian subvariety of `Jac(Γ)`, not all of it.
