### 3.9 Completed cohomology with supports of a vector bundle on an affine curve, and its residue duality

Let `X` be a smooth projective geometrically irreducible curve over a field `k` with function field `K`, `S` a
nonempty finite set of closed points of `X`, `D = Σ_(x∈S) x`, and `j : U = X ∖ S → X` the open immersion; `U` is
affine, being a curve that is open and not closed in `X`, hence not proper (§3.1). Let `E` be a locally free
sheaf of finite rank on `X`. For `x ∈ S` let `K̂_x` be the completion of `K` at `x`, `m_x` the maximal ideal of
its valuation ring, `Ê_x = E_x ⊗ K̂_x` and `Λ_x ⊂ Ê_x` the completion of the stalk `E_x`. Prove:

- (i) `Γ(U, E) → ⊕_(x∈S) Ê_x` is injective with discrete image; the quotient
  `H¹_c(U, E) = (⊕_x Ê_x)/Γ(U, E)` is `H¹` of the fibre of `RΓ(U, E) → ⊕_x RΓ(Spec K̂_x, Ê_x)`, quasi-coherent
  coefficients on `Spec K̂_x`, whose other cohomology groups vanish, for Zariski and for étale cohomology; and
  `H¹_c(U, E) = lim_n H¹(X, E(−nD))`.
- (ii) Let `res_x : Ω_(K/k) → k` be the `k`-linear residue at `x` of the trace of JacobianChallenge §B.2, extended
  to `Ω_(K/k) ⊗ K̂_x` by continuity; it is `Tr_(κ(x)/k)` of the coefficient of `t⁻¹` for a uniformizer `t` when
  `κ(x)/k` is separable, and is given by no such formula at an inseparable point. The pairing
  `(a, ω) ↦ Σ_(x∈S) res_x⟨a_x, ω⟩` of `⊕_x Ê_x` with `Γ(U, E^∨ ⊗ Ω¹_(U/k))` vanishes on `Γ(U, E)` and induces a
  bijection from `H¹_c(U, E)` onto the full `k`-linear dual `Hom_k(Γ(U, E^∨ ⊗ Ω¹_(U/k)), k)`.
- (iii) If `k = 𝔽_q` and `f : 𝔽_p → ℚ/ℤ` is an injective additive map, `a ↦ f ∘ Tr_(𝔽_q/𝔽_p) ∘ ⟨a, ·⟩`, with
  `⟨a, ω⟩ = Σ_x res_x⟨a_x, ω⟩`, is a bijection from `H¹_c(U, E)` onto the additive maps
  `Γ(U, E^∨ ⊗ Ω¹_(U/k)) → ℚ/ℤ`; for `E = O_X` and a nowhere vanishing `ω₀ ∈ Γ(U, Ω¹_(U/k))`,
  `a ↦ (z ↦ f(Tr_(𝔽_q/𝔽_p) Σ_x res_x(a_x·z·ω₀)))` is a bijection from `H¹_c(U, O)` onto the additive maps
  `Γ(U, O) → ℚ/ℤ`.

Route. (i) `Γ(U, E) ∩ ⊕_x m_x^n Λ_x = H⁰(X, E(−nD))`, which is `0` for `n` large; `H^i(U, E) = 0` and
`H^i(Spec K̂_x, Ê_x) = 0` for `i > 0` (affine schemes, §2.6, Zariski and étale cohomology agreeing by §2.10).
On `X`, `0 → E(−nD) → j_*j^*E → ⊕_x (Ê_x/m_x^n Λ_x at x) → 0` is exact (`K` is dense in `K̂_x`), and
`H¹(X, j_*j^*E) = H¹(U, E) = 0` (`j` is affine), so the connecting map gives
`H¹(X, E(−nD)) = ⊕_x Ê_x/(Γ(U, E) + ⊕_x m_x^n Λ_x)`; `Γ(U, E)` being discrete, hence closed, in the complete
`⊕_x Ê_x`, `H¹_c(U, E)` is the inverse limit over `n`. (ii) For `ω ∈ H⁰(X, E^∨ ⊗ Ω¹(nD)) = Hom(E(−nD), Ω¹)`, the
connecting maps carry the class of `a` to that of the principal part `⟨a, ω⟩` in `H¹(X, Ω¹)`, of trace
`Σ_x res_x⟨a_x, ω⟩` (JacobianChallenge §B.2, the trace on repartition classes); the residue theorem
(JacobianChallenge §B.2; Tate 1968, Section 3, Theorem 3 and its Corollary, p. 155; Tau Ceti
`TauCeti.finsum_repartitionDualComponent_eq_zero`) gives the vanishing on `Γ(U, E)`; Serre duality through the
trace (JacobianChallenge §B.2; Tate 1968, Section 4, Theorem 5 and its Corollary, pp. 158–159; Tau Ceti
`TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`) makes `H¹(X, E(−nD))` dual to
`H⁰(X, E^∨ ⊗ Ω¹(nD))`, compatibly with the maps in `n`; these spaces form an increasing union equal to
`Γ(U, E^∨ ⊗ Ω¹)`, and the inverse limit of the duals of an increasing union is the dual of the union.
(iii) `Hom_(𝔽_p)(V, 𝔽_p) ≅ Hom_k(V, k)` by composition with `Tr_(𝔽_q/𝔽_p)`, `𝔽_q/𝔽_p` being separable, and
every additive map from an `𝔽_p`-vector space to `ℚ/ℤ` lands in the elements killed by `p`, which `f` maps
`𝔽_p` onto; for `E = O_X`, `z ↦ z·ω₀` identifies `Γ(U, O)` with `Γ(U, Ω¹_(U/k))`, `Ω¹_(U/k)` being free on `ω₀`.
*Needs:* §2.6, §2.10, §3.1; JacobianChallenge §B.2; Tau Ceti `TauCeti.finsum_repartitionDualComponent_eq_zero`,
`TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`.

`H¹_c(U, E)` is formed with the completions, not with the henselisations, and the pairing is a pairing of
`k`-vector spaces, not the adelic residue character of a global function field.

**Checks.**
- `X = ℙ¹_k`, `S = {∞}`, `E = O`: `U = 𝔸¹`, `Γ(U, O) = k[t]`, `K̂_∞ = k((1/t))`, and
  `H¹_c(𝔸¹, O) = k((1/t))/k[t]`, with representatives the series in `(1/t)·k[[1/t]]`. With `ω₀ = dt`, nowhere
  vanishing on `𝔸¹`, and `u = 1/t`, `t^(−m′−1)·t^m·dt = −u^(m′−m−1)·du`, whose residue at `∞` is `−1` for
  `m′ = m` and `0` otherwise: the classes of the `t^(−m−1)` are dual to the `t^m·dt` up to sign.
- `X = ℙ¹_k`, `S = {0, ∞}`, `E = O`, `ω₀ = dt/t`: `Γ(U, O) = k[t, t⁻¹]`, and for `a = (a_0, a_∞)` the pairing
  with `z·dt/t` is the constant coefficient of `z·a_0` minus that of `z·a_∞`, the second read in `u = 1/t`,
  since `dt/t = −du/u` at `∞`. For `a = (1, 0)` and `z = 1` it is `1`, while the image `(1, 1)` of the global
  section `1` pairs to `1 − 1 = 0` with `z = 1`, as (ii) requires; without the sign of `dt/t = −du/u` it would
  pair to `2`.
- The completions are needed: with henselisations in place of completions the quotient is a proper subgroup and
  the map to the full dual is not onto; for `k` countable (finite, say) the full dual of `k[t]` is `k^ℕ`, which
  is uncountable, while `K^h_∞/k[t]` is countable, the henselisation being algebraic over `k(t)`.
- `S` must be nonempty: for `S = ∅`, `U = X` is proper, the quotient is `0`, and the dual of the finite-dimensional
  `H⁰(X, E^∨ ⊗ Ω¹)`, which is `H¹(X, E)` by Serre duality, need not vanish (for `X` of genus `g ≥ 1` and `E = O`
  it has dimension `g`).
