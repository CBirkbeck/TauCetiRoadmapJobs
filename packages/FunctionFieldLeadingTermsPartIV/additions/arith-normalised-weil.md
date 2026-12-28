### 4.8. Weil's theorems in the arithmetic normalisation

Let `X₀` be smooth and projective of pure dimension `d` over a finite field `k` with `q` elements, `Ω` an algebraically closed field containing `k`, `ℓ` a prime invertible in `k`, `X = X₀ ⊗_k Ω`, and `g : X → X` the base change of the identity of `X₀` along `Spec τ`, where `τ(a) = a^q` is the arithmetic Frobenius of `Ω`. Then `Σ_i (−1)^i tr(g^* | Hⁱ(X, ℚ_ℓ)) = #X₀(k)/q^d`, and every eigenvalue of `g^*` on `Hⁱ(X, ℚ_ℓ)` is algebraic with every complex conjugate of absolute value `q^(−i/2)`.

Prove it from §4.3. The cohomology of `X₀` over the algebraic closure `k̄` of `k` in `Ω` maps isomorphically onto that of `X`, compatibly with `g^*`, by invariance under extension of separably closed fields (EtaleCohomologyFoundations §F.2.2), so take `Ω = k̄`. Let `Φ` be the `k̄`-linear `q`-power Frobenius of `X`. Then `g ∘ Φ = Φ ∘ g` is the absolute `q`-power Frobenius of `X`, which acts as the identity on cohomology (EtaleCohomologyFoundations §§F.10.2 and F.10.2b), so `g^*` is the inverse of the geometric Frobenius `Φ^*`. By §4.3 its eigenvalues on `Hⁱ` are the inverses of Weil `q`-numbers of weight `i`. Poincaré duality pairs `Hⁱ` with `H^(2d−i)` into `H^(2d) = ℚ_ℓ(−d)`, on which `Φ^*` is multiplication by `q^d` (EtaleCohomologyFoundations §§F.5 and F.6), so `tr(g^* | Hⁱ) = q^(−d)·tr(Φ^* | H^(2d−i))`. Summing with signs, the alternating trace of `g^*` is `q^(−d)` times that of `Φ^*`, which is `#X₀(k)` by the trace formula (InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3).

#### Checks
- For `X₀ = ℙ¹_k`, `g^*` is `1` on `H⁰` and `1/q` on `H² = ℚ_ℓ(−1)`, and the alternating trace is `1 + 1/q = #ℙ¹(k)/q`. With the geometric Frobenius `Φ^*` in place of `g^*` it would be `1 + q = #ℙ¹(k)`, not divided by `q^d`.

- For an elliptic curve `E₀` over `𝔽_p` with `#E₀(𝔽_p) = p + 1 − a` and Weil numbers `α`, `β`, the eigenvalues of `g^*` on `H¹` are `1/α`, `1/β`, of absolute value `p^(−1/2)`, and `1 − (1/α + 1/β) + 1/p = (p + 1 − a)/p`.

*Needs:* §4.3, EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b, InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3.
