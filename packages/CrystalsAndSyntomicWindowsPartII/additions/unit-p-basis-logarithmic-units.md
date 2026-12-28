### 2.5 The logarithmic sequence of units over a ring with a unit `p`-basis

* **Statements:** Let `p` be a prime and `R` a ring with `p = 0` in `R` and a unit `t` such that
  every `x ∈ R` is `Σ_(i<p) c_i^p t^i` for exactly one `(c_0, …, c_(p−1)) ∈ R^p`; equivalently, `R` is
  reduced and `1, t, …, t^(p−1)` form a basis of `R` over its subring `R^p` of `p`-th powers. No
  finiteness is assumed: `R` need not be of finite type, nor Noetherian, over anything. Put
  `πx = c_0` and `δx = Σ_(i<p) i·c_i^p t^i`.
  1. `x ↦ x^p` is injective and `π(x^p) = x`; `δ` is a derivation with `δt = t`; `δ^p = δ`; `δx = 0` if
     and only if `x` is a `p`-th power; and `δ^(p−1)x = x − (πx)^p`.
  2. `R = R^p[X]/(X^p − t^p)` over `R^p`, and `d` vanishes on `R^p`, so `Ω^1_(R/𝔽_p)` is free on `dt/t`
     and every `1`-form is closed. Under `a ↦ a·dt/t`, the form `da/a` of a unit `a` is `a⁻¹δa`, and
     `π` is the Cartier operator: `b·dt/t − (πb)^p·dt/t` is exact (it is `d(δ^(p−2)b)`, and `db` for
     `p = 2`), so the inverse Cartier homomorphism of §2.2(1) (here `S = Spec 𝔽_p`) sends
     `(πb)·dt/t` to the class of `b·dt/t`.
  3. The sequence `R^× → R^× → R → R`, with the maps `a ↦ a^p`, `a ↦ a⁻¹δa` and `π − 1`, is a complex;
     `a ↦ a^p` is injective, and `a⁻¹δa = 0` if and only if `a` is a `p`-th power.
  4. If every finitely generated projective `R`-module of rank one is free, then every `b ∈ R` with
     `πb = b` is `a⁻¹δa` for a unit `a`; for general `R` every such `b` has this form Zariski-locally on
     `Spec R`. This is the analogue, with no smoothness, of the equivalence of §2.3(2) for the closed
     form `b·dt/t`; for `R` local it is PCurvature §2.3 applied to `D = t⁻¹δ`, `x = t` and `a = −t⁻¹b`.
  5. If every equation `x^p − x = c` with `c ∈ R` has a root in `R`, then `π − 1` is onto; in particular
     it is onto when `R` is a strictly henselian local ring.

  Route. The two forms of the hypothesis agree: as `p = 0` in `R`, `R` is reduced exactly when
  `x ↦ x^p` is injective, so a basis `1, t, …, t^(p−1)` over `R^p` of a reduced `R` has coefficients
  with unique `p`-th roots; conversely, uniqueness applied to `x^p·1 = y^p·1` gives injectivity of
  `x ↦ x^p`, and applied to the expansions of `0` the linear independence. (1): the uniqueness of the
  expansion gives injectivity and `π(x^p) = x`; `δ` is additive, and Leibniz is checked on the products
  `c^p t^i · e^p t^j = (ce)^p t^(i+j)`, written as `(cet)^p t^(i+j−p)` when `i + j ≥ p`, with
  `i + j − p = i + j` in `𝔽_p`; since `i^p = i` and `i^(p−1) = 1` for `0 < i < p`, `δ^p = δ`, `δx = 0`
  exactly when `c_i = 0` for `i ≠ 0`, and `δ^(p−1)x = Σ_(i≠0) c_i^p t^i`. (3): a `p`-th root of a unit
  is a unit. For `b = a⁻¹δa`, the operator `δ − b` is `x ↦ a·δ(a⁻¹x)`, whose `p`-th power
  is `x ↦ a·δ^p(a⁻¹x)`, that is `δ − b` again; the rank-one formula of PCurvature §1.4 gives
  `(δ − b)^p = δ^p − b^p − δ^(p−1)(b)`, hence `b = b^p + δ^(p−1)b = b^p + b − (πb)^p`, so `(πb)^p = b^p`
  and `πb = b`. (4): `∇x = δx − bx` is additive and `R^p`-linear, and PCurvature §1.4 gives
  `∇^p = δ − b^p − (b − (πb)^p) = ∇`. As `X^p − X = Π_(i∈𝔽_p)(X − i)`, `R` is the direct sum of the
  `M_i = ker(∇ − i)`, and `t·M_i = M_(i+1)` because `∇(tx) = tx + t·∇x`; so `R = ⊕_(i<p) t^i M_0` over
  `R^p`, `M_0` is a direct summand of the free `R^p`-module `R` of rank `p`, and `R` is the sum of `p`
  copies of `M_0`, so `M_0` is finitely generated projective of rank one over `R^p ≅ R`. If
  `M_0 = R^p·a`, then `R = R·a`, `a` is a unit and `δa = ba`. Every localisation of `R` has the same
  expansions for the image of `t` (`x/m = x·m^(p−1)/m^p`, and a relation is cleared by the `p`-th power
  of a denominator), which gives the Zariski-local form. In the local case, `D^p = 0` by Hochschild's
  formula (PCurvature §0.3), as `D^(p−1)(t⁻¹) = −t^(−p)` and `δ^p = δ`, and
  `t^p·(a^p + D^(p−1)a) = (πb)^p − b^p`. (5): if `x^p − x = −c` and `b = x^p`, then
  `πb − b = x − x^p = c`; over a strictly henselian local ring `X^p − X + c` is separable with a root in
  the separably closed residue field, which lifts.

*Needs:* §2.2; PCurvature §§0.3, 1.4 and 2.3.

**Checks.**

- On `R = 𝔽_p[T, T⁻¹]` with `t = T`, `π(Σ x_j T^j) = Σ x_(pj) T^j` and the units `c·T^n` give
  `a⁻¹δa = n ∈ 𝔽_p`; `πb = b` forces `b ∈ 𝔽_p`, as (4) requires. The constant coefficient of `πb − b`
  is always `0`, so `π − 1` misses `1` here: the roots asked in (5) are needed.
- On `R = 𝔽_2[ε]/(ε²)` with the unit `t = 1 + ε`, the subring of squares is `𝔽_2` and `1, t` is a basis
  of `R` over it, but `R` is not reduced: `0 = 0²·1 + 0²·t = ε²·1 + 0²·t` are two expansions, and
  `1² = t² = 1` with `1 ≠ t`, so the hypothesis fails and the first map of (3) is not injective. A basis
  over the subring of `p`-th powers without reducedness is not the hypothesis.
