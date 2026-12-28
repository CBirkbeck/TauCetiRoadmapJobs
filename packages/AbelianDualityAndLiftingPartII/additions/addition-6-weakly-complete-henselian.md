### RD.3.56 Rings weakly complete over a subring are henselian along `p`

**Lemma.** Let `p ∈ ℕ` and let `A` be a ring weakly complete over a subring at `p` (AdicSpacesPartIV
§F1.19). Then `(A, pA)` is a henselian pair; consequently every homomorphism from a smooth
`A`-algebra to `A/pA` over `A` lifts to a homomorphism to `A` (SchemeAndStackFoundations §0.14).

*Hypotheses.* `p` is any natural number and `A` need not be finitely generated over anything nor
Noetherian; for `A = S†` with `S` finitely generated over a complete discrete valuation ring of
residue characteristic `p`, with uniformiser `p`, this is the henselian property of RD.3.38(1).

*Proof sketch.*

1. A ring weakly complete over a subring at `p` is weakly complete over the image of `ℤ`, every
   sequence of linear growth over the image of `ℤ` having linear growth over the subring; and `p`
   lies in its Jacobson radical (AdicSpacesPartIV §F1.19(a)). By the root criterion for henselian
   pairs (Tau Ceti `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`) it
   suffices that every `f = Tⁿ(T − 1) + Σ_(i ≤ n) aᵢTⁱ` with `n ≥ 1` and `aᵢ = p bᵢ` has a root in
   `1 + pA`.
2. Put `T = 1 + pU`. Then `f = p·(c + (1 + pd)U + p g(U))`, where `c` and `d` are integer polynomials
   in the `bᵢ` and `g` has degree at most `n + 1` in `U`, no term of degree below `2`, and coefficients
   that are integer polynomials in `p` and the `bᵢ` of degree at most `1` in the `bᵢ`.
3. Replace `p` by a variable `P`. The equation `U = −c − P(dU + g(U))` has a unique solution
   `Σ_m P^m u_m` in power series in `P` over `ℤ[b]`, with `u_m` of degree at most `(n + 1)m + 1` in
   the `bᵢ`: `u₀ = −c` has degree `1`, and `u_(m+1)` is a sum of `d·u_m` and of products of the part of
   a coefficient of `g` of degree at most `1` in the `bᵢ` with at most `n + 1` of the `u_j`, of
   indices adding up to at most `m`, so of degree at most `1 + (n + 1)m + (n + 1)`.
4. So the elements `u_m(b)` of `A` form a sequence of linear growth over the image of `ℤ` (with `s`
   the products of at most `n + 1` of the `bᵢ`, and `1`), it has a sum `U ∈ A`, and `U` satisfies the
   equation at `P = p` modulo every power of `p`, hence exactly because `⋂ pⁿA = 0`. Then `1 + pU`
   is a root of `f` in `1 + pA`.

*Needs:* AdicSpacesPartIV §F1.19 *weak completeness relative to a subring*; SchemeAndStackFoundations §0.14; Tau Ceti `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`.

**Checks.**

- `n = 1`, `f = T(T − 1) + p b₀ + p b₁ T`: with `T = 1 + pU`, `f = p[(b₀ + b₁) + (1 + p b₁)U + pU²]`, so
  `c = b₀ + b₁`, `d = b₁`, `g = U²`; `u₀ = −c` and `u₁ = dc − c²` has degree `2 ≤ (n + 1)·1 + 1 = 3`.
- Weak completeness cannot be weakened to `p` lying in the Jacobson radical: `5` lies in the Jacobson
  radical of `ℤ_(5)`, but `T² + 1` has the simple root `2` modulo `5` and no root in `ℤ_(5)`, so
  `(ℤ_(5), 5ℤ_(5))` is not henselian.
