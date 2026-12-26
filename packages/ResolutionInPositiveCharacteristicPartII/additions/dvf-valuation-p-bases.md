### 2.7 Valuation p-bases

Let `(K, V)` be a valued field of characteristic `p > 1`, with value group `Γ` and residue field `κ`,
and give `Kᵖ` the restricted valuation. A finite family `x_1, …, x_m` of `K` has
*valuation-independent p-monomials* when its `pᵐ` p-monomials `xᵉ = ∏ x_i^(e_i)`, `0 ≤ e_i < p`, are
valuation independent over `Kᵖ` (§0.3): `v(Σ_e c_eᵖ·xᵉ) = min_e v(c_eᵖ·xᵉ)` for all `c_e ∈ K`. When `[K : Kᵖ] = pⁿ` is finite, a p-basis
`x_1, …, x_n` of `K` (DerivedDeRhamCohomology §0.23) with valuation-independent p-monomials is a
*valuation p-basis*: its p-monomials form a valuation basis of `K` over `Kᵖ` (§0.3). On a field of
height one this is the valuation p-basis of PadicDifferentialEquationsAndRigidCohomology §RD.0.48 for
a finite set. Write `gr_v K` and `sym` for the graded ring and the principal symbols of
LocalFieldsRamificationPartII §5.7, in which the symbols of `x_1, …, x_m` are *p-independent* when
`Σ_e C_eᵖ·sym(x)ᵉ = 0`, with `C_e ∈ gr_v K`, only for every `C_e = 0`. Prove:

- (a) For nonzero `x_1, …, x_m`, the p-monomials are valuation independent exactly when the symbols of
  the `x_i` are p-independent in `gr_v K`, and then the `x_i` are p-independent in `K`. For units this
  says that their residues are p-independent in the residue field `κ`.
- (b) If the values of `t_1, …, t_ρ` form a basis of `Γ/pΓ` over `𝔽_p` and `u_1, …, u_τ` are units
  whose residues form a p-basis of `κ`, then the family `(t, u)` is p-independent with
  valuation-independent p-monomials: the p-basis form of the standard valuation basis of §0.3. So,
  when `[K : Kᵖ] = pⁿ`, the largest `m` in (a) is `log_p((Γ : pΓ)·[κ : κᵖ]) ≤ n`.
- (c) If `[K : Kᵖ] = pⁿ` is finite, `K` has a valuation p-basis exactly when
  `[K : Kᵖ] = (Γ : pΓ)·[κ : κᵖ]`, that is, by §2.5, exactly when `K` is inseparably defectless. Then
  every family as in (b) is a valuation p-basis, and a valuation p-basis can be chosen with all
  entries in any subring `A` with fraction field `K`.
- (d) Let `V = W ∘ V̄` be a composite, with `W` a coarsening whose value group `Γ_W` is free of finite
  rank on the values of `t_1, …, t_ρ`. If `u_1, …, u_τ` are units of `W` whose residues have
  valuation-independent p-monomials for `V̄` on `κ_W`, then `(t, u)` has valuation-independent
  p-monomials for `V`.

Route: (a) Split each `C_e` into homogeneous components; `C ↦ Cᵖ` is additive in characteristic `p`,
and for fixed `e` the components of `C_eᵖ·sym(x)ᵉ` lie in distinct degrees, `Γ` being torsion-free. So a
relation among the symbols splits into relations, one for each degree `δ`, with homogeneous `C_e` and
all terms of degree `δ`; lifting each `C_e` to `c_e ∈ K` with `sym(c_e) = C_e`, such a relation says that
`v(Σ_e c_eᵖ·xᵉ) > δ = min_e v(c_eᵖ·xᵉ)`. For units, each homogeneous piece of `gr_v K` is a line over
`κ` (LocalFieldsRamificationPartII §5.7(a)), so a relation of degree `δ` is a nonzero element of that
line times a relation in `κ`. (b) The terms `c^p·tᵃ·uᵇ` with distinct `a` have values in distinct
cosets of `pΓ`, and for fixed `a` the residues of the `uᵇ` are linearly independent over `κᵖ`; there are
`p^(ρ+τ) = (Γ : pΓ)·[κ : κᵖ]` monomials. Conversely, among `pᵐ` valuation-independent p-monomials, those
whose values lie in one coset of `pΓ` become, after division by a `p`-th power of that value, units with
residues linearly independent over `κᵖ`. (c) A valuation p-basis gives `pⁿ ≤ (Γ : pΓ)·[κ : κᵖ] ≤ pⁿ` by
(b), and conversely a family as in (b) has `n` members when equality holds, so it is a p-basis.
Multiplying an entry by a nonzero `p`-th power preserves valuation independence of the p-monomials,
the factor passing into the coefficients, so an entry `a/b` with `a, b ∈ A` may be replaced by
`a·b^(p−1)`. (d) Terms with distinct `t`-exponents have `W`-values in distinct cosets of `pΓ_W`, and a
term of larger `W`-value has larger `V`-value, `Γ_V̄` being convex in `Γ_V`. Among the terms of least
`W`-value, with one `t`-exponent `a`, divide by `dᵖ·tᵃ` with `v_W(d)` their common `W`-value of the
coefficients; the remaining combination of the `uᵇ` has `W`-unit coefficients, and its `V`-value is the
`V̄`-value of its residue, which is the least `V̄`-value of the residues of its terms.

*Needs:* §§0.3 and 2.5; LocalFieldsRamificationPartII §5.7; DerivedDeRhamCohomology §0.23; Tau Ceti
`TauCeti.IsPBasis`.

**Checks.**
- `𝔽_p(t)` with the `t`-adic valuation: `[K : Kᵖ] = p = [ℤ : pℤ]·1`, and `t` is a valuation p-basis
  (the values `p·v(c_e) + e`, `0 ≤ e < p`, of the terms are distinct modulo `p`, so they never
  cancel), while `1 + t` is a p-basis that is not: `(1 + t) − 1 = t` has value `1 > 0`.
- `𝔽_p(t, s)` with `s` as in the Conventions: `[K : Kᵖ] = p² > p = [Γ : pΓ]·[κ : κᵖ]`, so it has no
  valuation p-basis, as it is not inseparably defectless (§2.5).
- For `𝔽_p(s, t)` with the lexicographic valuation with values `(1, 0)` at `s` and `(0, 1)` at `t`,
  `(s, t)` is a valuation p-basis by (b): `Γ/pΓ = (ℤ/p)²` with basis the two values, and `κ = 𝔽_p` is
  perfect.
