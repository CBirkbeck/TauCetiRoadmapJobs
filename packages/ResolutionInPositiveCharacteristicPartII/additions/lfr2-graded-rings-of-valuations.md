**5.7 Graded rings of valuations.**
Let `A` be a commutative ring and `v` a valuation of `A`, written additively, as for rational ranks
in the Conventions: `v : A → Γ ∪ {∞}` for a linearly ordered abelian group `Γ`, with
`v(ab) = v(a) + v(b)` and `v(a + b) ≥ min(v(a), v(b))`; its support `{v = ∞}` may be a nonzero prime.
The *graded ring* of `v` is `gr_v A = ⊕_(γ ∈ Γ) {v ≥ γ}/{v > γ}`, with the product induced by that of
`A`. The *initial form* `in_γ(a)` is the class of `a` in degree `γ` when `v(a) = γ`, and `0`
otherwise; the *principal symbol* of `a` is `sym(a) = in_(v(a))(a)`, and `0` on the support
(Teissier, *Valuations, deformations, and toric geometry*, arXiv:math/0303200, 2003, §2.3, for the
graded ring and initial forms). Prove:

- (a) *The graded ring.* `gr_v A` is a `Γ`-graded domain, and it is the graded ring of the valuation
  that `v` induces on the domain `A/supp v`. `sym` is multiplicative; the homogeneous elements are the
  symbols, and they span `gr_v A`. For `a`, `b` of the same finite value `γ`, `in_γ(a) = in_γ(b)`
  exactly when `v(a − b) > γ`. For a subfield `k ⊆ A` on which `v` is trivial, `gr_v A` is a
  `k`-algebra through its degree `0`, and:
  - the symbols of a family `(a_i)` are linearly independent over `k` exactly when every `a_i` has
    finite value and `v(Σ c_i a_i) = min_i v(c_i a_i)` for all `c_i ∈ k`, not all zero;
  - if the symbols of `x_1, …, x_n` are algebraically independent over `k`, so are the `x_i`, and the
    value of a polynomial over `k` in them is the least value of its monomials;
  - for a field `K` with a valuation `v`: the degree-`0` part of `gr_v K` is the residue field `κ_v`,
    each nonzero homogeneous piece is a line over `κ_v`, and the symbols of nonzero `x_1, …, x_n` are
    algebraically independent over `κ_v` exactly when `v(x_1), …, v(x_n)` are linearly independent
    over `ℤ`. With the previous clause, this gives the case of `algebraicIndependent_of_valuation_independent`
    of §5.3 over a trivially valued field.
- (b) *Gauss valuations.* Let `M` be a commutative monoid with unique sums (Mathlib `UniqueSums`; for
  instance `ℕ^σ`, `ℤ^σ`, or any cancellative torsion-free commutative monoid) and `γ : M → Γ`
  additive. On the monoid algebra `A[M]`, with basis `χ^m`, the map
  `v_γ(Σ_m a_m·χ^m) = min_m (v(a_m) + γ(m))` is a valuation. It equals `v` on `A`, has
  `v_γ(χ^m) = γ(m)`, and has zero support when `v` has. It is minimal: every valuation `w` of `A[M]`
  with `w ≥ v` on `A` and `w(χ^m) ≥ γ(m)` for every `m` satisfies `w ≥ v_γ`. It is monotone in `v` and
  in `γ`, and it commutes with order-preserving homomorphisms of value groups and with pulling back
  along ring maps into `A`. Hence, for an `A`-algebra `B` with a valuation `w ≥ v` on `A` and elements
  `x_1, …, x_n` with `w(x_i) ≥ γ_i`, `w(P(x)) ≥ v_γ(P)` for every polynomial `P` over `A`, with
  `γ(e) = Σ e_i·γ_i` on `ℕ^n`. For `M = ℕ` this is Tau Ceti's `Valuation.gauss`, written
  multiplicatively, with its maximality `Valuation.le_gauss_iff`; for `M = ℕ`, `γ = 0` and `A` a
  field, it is the Gauss valuation of ClassicalAdicEtaleCohomology §5.3. *Graded domains:* if a
  domain `A` is graded by a commutative monoid `M` and `χ : M → Γ` is additive and injective, then
  `f = Σ_d f_d ↦ min{χ(d) : f_d ≠ 0}` is a valuation of `A` with zero support, hence of `Frac A`; the
  component of `f` of least `χ`-value is multiplicative in `f`; and every valuation `w` of `A` with
  `w(f) ≥ χ(d)` for every homogeneous `f` of degree `d` is at least this valuation on `A`.
- (c) *The graded inequality.* For a subfield `k ⊆ A` on which `v` is trivial,
  `trdeg_k gr_v A ≤ trdeg_k A` in `ℕ ∪ {∞}`, the transcendence degree of a ring being the largest
  number of its elements algebraically independent over `k`, which for a domain is that of its fraction
  field; when the support is nonzero, independent elements of `A/supp v` lift to independent elements
  of `A`, so the inequality for the valuation induced on `A/supp v` gives it for `A`.
  - For a ring map `A → B` and a valuation `w` of `B` restricting to `v`, `gr_w B` is a
    `gr_v A`-algebra. If `v` has zero support, so that `A → B` and `gr_v A → gr_w B` are injective,
    then `trdeg_(gr_v A) gr_w B ≤ trdeg_A B`; so `trdeg_k gr_w B = trdeg_k gr_v A` when `B` is algebraic
    over `A`, for instance a localisation of `A`.
  - For a field `K ⊇ k` with `v` trivial on `k`, `trdeg_(κ_v) gr_v K` is the rational rank `rr(Γ_v)`,
    so `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v`; for `A = K` the inequality above is then the
    Abhyankar inequality of §5.3 over the trivially valued `k` (Teissier 2003, Proposition 3.5, for
    finite rational rank).
  - If `w` is a coarsening of `v` (`v(a) ≤ v(b)` implies `w(a) ≤ w(b)`, and `w` has the support of
    `v`), then `trdeg_k gr_v A ≤ trdeg_k gr_w A`.
  - If `K/k` is finitely generated and `trdeg_k gr_v K = trdeg_k K`, then `Γ_v` is free of finite
    rank, `κ_v` is finitely generated over `k`, `gr_v K` is generated over `κ_v` by the symbols of
    `t_i` and `t_i⁻¹` for any `t_i` whose values form a basis of `Γ_v`, and the fraction field of
    `gr_v K` is finitely generated over `k`.

Route: (a) The support lies in every `{v > γ}`, so passing to `A/supp v` changes nothing, and in the
domain `A/supp v` a product of symbols is the symbol of the product; the component of least degree
of a product of two nonzero elements of `gr_v A` is the product of their components of least degree,
`Γ` being totally ordered. For a combination `Σ c_i a_i`, the initial form in the least value `γ` of
its terms is the combination of the symbols of the terms of value `γ`. Algebraically independent
symbols make the symbols of distinct monomials linearly independent, and the previous clause applies.
For a field, `sym(a)/sym(b) = sym(a/b)` lies in degree `0`, so each nonzero piece is a line; monomials
in symbols of `ℤ`-independent degrees lie in distinct degrees, and a `ℤ`-relation `Σ n_i v(x_i) = 0`
puts two distinct monomials in one degree, where they are proportional over `κ_v`. (b) For `f` and `g`
outside the support, let `S_f`, `S_g` be the exponents at which the minima are attained; unique sums
give `m ∈ S_f` and `n ∈ S_g` such that `m + n` is the sum of no other pair from `S_f × S_g`, so the
coefficient of `χ^(m+n)` in `fg` is `f_m·g_n` plus terms of larger value. Minimality is the ultrametric
inequality for `w`, and the graded-domain clause is the same argument, the least component being
unique because `χ` is injective. (c) Homogeneous elements generate `gr_v A`, so a transcendence basis
of `gr_v A` over `k` can be taken among symbols, and (a) lifts it. Over `A → B`, a polynomial relation
over `A` among elements whose symbols are algebraically independent over `gr_v A` gives, in its least
value, a relation among the symbols. For a field, `gr_v K` is the localisation of the graded ring of
the valuation ring of `v` at its nonzero homogeneous elements, and Teissier's Proposition 3.5 for that
valuation ring, whose residue field is `κ_v`, gives `rr(Γ_v)` when the rational rank is finite; when it
is infinite, (a) gives algebraically independent symbols in every finite number. Additivity of
transcendence degree in `k ⊆ κ_v ⊆ Frac(gr_v K)` gives the formula. For a coarsening `w`, `v` induces on
the domain `gr_w A` a valuation `v̄`, with `v̄(in(a)) = v(a)` on homogeneous elements and `v̄` of a sum
the value of its component of least `w`-degree; `gr_v A` is the graded ring of `v̄`, which is trivial
on `k`, and the first inequality applies to `gr_w A`. In the finitely generated case, take
`x_1, …, x_ρ` whose values are a basis of `ℚ ⊗ Γ_v` and units `y_1, …, y_τ` whose residues are a
transcendence basis of `κ_v/k`. By (a) these `ρ + τ = trdeg_k K` elements are algebraically
independent, so `K` is finite over `K₀ = k(x, y)`, whose value group is `⊕ ℤ·v(x_i)` and whose residue
field is `k(ȳ)`. Elements of `K` with values in distinct cosets of that value group, and units whose
residues are linearly independent over `k(ȳ)`, are linearly independent over `K₀`, as in the route of
§5.3; so the value group of `K₀` has finite index in `Γ_v`, and `κ_v` is finite over `k(ȳ)`.

*Needs:* §5.3; Mathlib `AddMonoidAlgebra`, `UniqueSums`, `Algebra.trdeg`, `AlgebraicIndependent`;
Tau Ceti `Valuation.gauss`, `Valuation.le_gauss_iff`.

**Checks.**
- For `k(t)` with the `t`-adic valuation, `gr_v k(t) = k[τ, τ⁻¹]` with `τ` the symbol of `t`, in
  degree `1`, and `trdeg_k = 1 = rr(ℤ) + 0`. For the trivial valuation, `gr_v k(t) = k(t)` in degree
  `0`, and `1 = 0 + 1`. For the lexicographic valuation of `k(s, t)` with values `(1, 0)` and `(0, 1)`,
  `2 = 2 + 0`.
- The inequality can be strict: for `k = ℚ` and `K = ℚ(t, e^t)` with the valuation induced by
  `ℚ((t))`, the value group is `ℤ` and the residue field `ℚ`, so `trdeg_ℚ gr_v K = 1 < 2 = trdeg_ℚ K`.
- *Unique sums are needed.* For `M = ℤ/2`, the only additive `γ` is `0`, and over a field `A` with
  the trivial valuation `v_0(1 + χ) = v_0(1 − χ) = 0` while `(1 + χ)(1 − χ) = 1 − χ² = 0`: `v_0` is not
  multiplicative on `A[ℤ/2]`.
- *Symbols see cancellation.* For the `t`-adic valuation of `k[t]`, `in_0(1) = in_0(1 + t)`, as
  `v((1 + t) − 1) = 1 > 0`.
