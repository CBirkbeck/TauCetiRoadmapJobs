### 8.5 Valuation p-bases of function fields over a perfect field

Let `(K, V)` be a valued field of characteristic `p > 0`. A finite family `x` of `K` is a *valuation
p-basis* for `V` (`IsValuationPBasis`) when it is a p-basis of `K` (DerivedDeRhamCohomology §0.23)
whose p-monomials `x^e`, `0 ≤ e_i < p`, form a valuation basis of `K` over `K^p` (§0.3):
`v(Σ_e c_e^p·x^e) = min_e v(c_e^p·x^e)` for all `c_e ∈ K`. For a valuation of height one this is the
valuation p-basis of PadicDifferentialEquationsAndRigidCohomology §RD.0.48. When `[K : K^p]` is finite,
`K` has a valuation p-basis exactly when `[K : K^p] = (Γ_K : pΓ_K)·[κ_K : κ_K^p]`: one way by §0.3; for
the other, elements whose values give a basis of `Γ_K/pΓ_K` over `𝔽_p`, with units of `V` whose residues
form a p-basis of `κ_K`, form a valuation p-basis, as in the route of (b) below. By §2.5 that equality
says that `K` is inseparably defectless.

Now let `k` be a perfect field of characteristic `p`, `K/k` finitely generated with `n = trdeg(K/k)`,
and `V ⊇ k` a valuation subring of `K`, so that `(K, V)/(k, trivial)` is a valued function field.
Prove:

- (a) `[K : K^p] = p^n ≥ (Γ_K : pΓ_K)·[κ_K : κ_K^p]`.
- (b) (`exists_isValuationPBasis_iff`) `K` has a valuation p-basis for `V` exactly when
  `(K, V)/(k, trivial)` is without transcendence defect (§8.1); then every valuation p-basis has `n`
  elements.
- (c) If `x` is a valuation p-basis and `a_i ∈ K` are nonzero, then `(a_1^p·x_1, …, a_N^p·x_N)` is one
  too. So a valuation p-basis can be chosen inside any subring of `K` whose fraction field is `K`.

So (b) says that a valued function field over a trivially valued perfect field is inseparably
defectless exactly when it is without transcendence defect; its "if" is also the inseparable case of
§8.2 over the defectless field `k`, with which (b) is compared.

Route: (a) a p-basis has `n` elements (DerivedDeRhamCohomology Layer 0, its section on p-bases of
fields: Jacobians, Hasse–Schmidt lifts and transcendence bases, clause (c)); the inequality is the
fundamental inequality §1.1 for the purely inseparable `K/K^p`, with the unique prolongation of `V`,
whose value group is `pΓ_K` and whose residue field is `κ_K^p`. (b), ⇐: by §8.1, `Γ_K ≅ ℤ^ρ` and `κ_K`
is finitely generated over `k` of transcendence degree `τ`, with `ρ + τ = n`; take `x_1, …, x_ρ` with
values a `ℤ`-basis of `Γ_K`, and units `y_1, …, y_τ` of `V` whose residues form a p-basis of `κ_K`,
which has `τ` members by the same clause (c) for `κ_K/k`. The p-monomials in `(x, y)` have values
distinct modulo `pΓ_K`, and for equal values residues linearly independent over `κ_K^p`, so they are
valuation independent over `K^p` (§0.3); there are `p^n = [K : K^p]` of them, so they are a valuation
basis and `(x, y)` is a valuation p-basis. (b), ⇒: a valuation basis of `K/K^p` gives
`[K : K^p] = e·f` (§0.3), with `e = (Γ_K : pΓ_K)` and `f = [κ_K : κ_K^p]`; `e ≤ p^{rr Γ_K}`, because
`Γ_K/pΓ_K` has `𝔽_p`-dimension at most the rational rank of the torsion-free `Γ_K`; and
`f ≤ p^{trdeg(κ_K/k)}`, because the degree over the `p`-th powers does not grow along algebraic
extensions and `k` is perfect. So `p^n ≤ p^{rr + trdeg} ≤ p^n` by the Abhyankar inequality
(LocalFieldsRamificationPartII §5.3), and equality holds; the count is that of (a). (c) The
p-monomials change by factors in `K^p`, which preserves both conditions; write `x_i = r_i/s_i` with
`r_i`, `s_i` in the subring and take `a_i = s_i`.

*Needs:* §§0.3, 1.1, 2.5, 8.1; LocalFieldsRamificationPartII §5.3; DerivedDeRhamCohomology §0.23 and
DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and
transcendence bases); Mathlib `Algebra.trdeg`, `Algebra.EssFiniteType`.

**Checks.**
- `k(t)` with the `t`-adic valuation: `(t)` is a valuation p-basis. With the trivial valuation, `(t)`
  is one too, since `1, t, …, t^{p−1}` form a basis of `κ` over `κ^p`.
- Let `φ ∈ 𝔽_p[[t]]` be transcendental over `𝔽_p(t)`, and give `K = 𝔽_p(s, t)` the valuation
  `f ↦ ord_t f(φ, t)`. Then `(Γ : pΓ)·[κ : κ^p] = p·1 < p² = [K : K^p]`, so `K` has no valuation
  p-basis; its transcendence defect is `2 − (1 + 0) = 1`.
- Perfectness is needed: over the imperfect `k = 𝔽_p(s)`, the trivial valuation on `K = k` has the
  valuation p-basis `{s}`, with one element, while `n = 0`.
