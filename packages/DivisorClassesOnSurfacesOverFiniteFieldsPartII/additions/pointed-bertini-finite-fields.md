### 4.26 Bertini theorems through a rational point and over finite fields

Let `X` be a smooth, projective, geometrically connected variety over a field `k` with a rational point
`x`, of dimension `dim X ≥ 1`, and `L` a very ample invertible sheaf on `X`. Prove *pointed_bertini*
(p): if `k` is infinite and `n ≥ 2`, let `V ⊆ H⁰(X, L^n)` be the span of the products `l·m`, `l` a section
of `L` vanishing at `x` and `m` a section of `L^(n−1)`; for `s` in a dense open subset of `V` the zero
scheme of `s` is smooth over `k` of pure dimension `dim X − 1` and contains `x`. Prove
*bertini_taylor_conditions* (q), Poonen's Bertini theorem with Taylor conditions (Poonen 2004, *Bertini
theorems over finite fields*, arXiv:math/0204002v1, Theorem 1.2, p. 2): let `k = 𝔽_q`, `S_d` the forms of degree `d` in `N + 1` variables and, for a set `P` of forms,
`μ(P) = lim_(d→∞) #(P ∩ S_d)/#S_d` when the limit exists; for a quasi-projective `U` over `𝔽_q` let
`ζ_U(s) = ∏_P (1 − q^(−s·deg P))⁻¹`, the product over the closed points of `U`. If `Y ⊆ P^N` is
quasi-projective, `Z ⊂ P^N` is a finite subscheme with `U = Y − (Z ∩ Y)` smooth of dimension `m ≥ 0`, and
`T ⊆ H⁰(Z, O_Z)`, then the set of forms `f` with `H_f ∩ U` smooth of dimension `m − 1` and `f|_Z ∈ T` has
`μ = (#T/#H⁰(Z, O_Z))·ζ_U(m + 1)⁻¹`, where `H_f` is the hypersurface `f = 0` and `f|_Z` restricts to each
component of `Z` the quotient of `f` by the `d`-th power of the first coordinate not vanishing there.
Prove *pointed_bertini_finite* (p′): if `k` is finite, then for every sufficiently large `n` some section
of `L^n` vanishing at `x` has zero scheme smooth over `k` of pure dimension `dim X − 1`.

Route of (p): `V` generates `L^n` off `x`. Let `W₁` be the space of sections of `L` vanishing at `x` and
`W₂ = H⁰(X, L^(n−1))`, so that `V` is the image of `W₁ ⊗ W₂`. On `X ∖ {x}` the morphism `V` defines to
projective space, followed by the linear embedding dual to the surjection of `W₁ ⊗ W₂` onto `V`, is
`z ↦` (the evaluation at `z` of the sections in `W₁`, the image of `z` under the embedding by `L^(n−1)`)
followed by the Segre embedding; this is an immersion, as the graph of its first component followed by a
base change of an immersion and by a closed immersion, so the morphism `V` defines is an immersion; so
for `s` in a dense open subset of `V` the zero scheme is smooth off `x` (`bertini_smoothness` of §4.13
for the smooth quasi-projective `X ∖ {x}`). It is smooth at `x` exactly when the image of `s` in
`(m_x/m_x²) ⊗ L^n(x)` is nonzero, a nonempty open condition (a section of `L` with nonzero differential
at `x` times a section of `L^(n−1)` not vanishing at `x`); `k` being infinite, the two dense opens share a
rational point, and its zero scheme, a Cartier divisor on the integral `X`, has pure dimension
`dim X − 1`. Route of (q): Poonen's closed-point sieve: the conditions at the points of degree below `r` are finitely many Taylor conditions,
of density the product of the local densities (Poonen 2004, Lemma 2.2, p. 4), and the points of medium and of
high degree contribute densities tending to `0` (Poonen 2004, Lemmas 2.4 and 2.6, pp. 5–6). Route of (p′): embed
`X` in `P^N` by `L` and apply (q) with `Y = X`, `Z` the first-order neighbourhood of `x` in `P^N` and `T`
the jets that vanish at `x` with differential nonzero on the tangent space of `X` at `x`, a nonempty set
as `dim X ≥ 1`; the density is positive, so such forms exist in every sufficiently large degree, and their
zero schemes on `X` are smooth off `x` and smooth of dimension `dim X − 1` at `x`.

*Needs:* §4.13.

**Checks.**
- For `X = P¹` and `n = 2`, `V` is the space of forms of degree `2` vanishing at `x`, of dimension `2`,
  and its general member is `x` plus one other point, smooth of dimension `0`.
- For `Z = ∅` and `T = {0}`, (q) is the density `ζ_U(m + 1)⁻¹` of smooth hypersurface sections (Poonen 2004,
  Theorem 1.1, p. 2).
- For `Y = P¹ ⊆ P¹` and `Z` the first-order neighbourhood of a rational point `x`, `#H⁰(Z, O_Z) = q²`, the
  jets vanishing at `x` with nonzero derivative number `q − 1` and `ζ_(𝔸¹)(2)⁻¹ = 1 − q⁻¹`, so (q) gives
  density `(q − 1)²/q³`, the product of `1/q` for vanishing at `x`, `1 − 1/q` for a simple zero there and
  `1 − 1/q` for squarefreeness on `𝔸¹`.
- In (p′), for `X ⊆ P^N`, `#H⁰(Z, O_Z) = q^(N+1)` and `#T = q^N − q^(N − dim X)`, positive as
  `dim X ≥ 1`; for `dim X = 0` the set `T` would be empty.
- Over a finite field one degree does not serve every `X`: for every `N ≥ 2` and `d ≥ 1` there is a smooth
  projective hypersurface `X ⊂ P^N` over `𝔽_q` that no form of degree between `1` and `d` cuts in a
  smooth scheme of dimension `N − 2` (Poonen 2004, Theorem 3.1, p. 9), which is why (p′) asks `n` large.
