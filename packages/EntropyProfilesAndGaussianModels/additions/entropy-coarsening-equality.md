### 1.4 The equality case of relabelling

Prove `labelEntropy_comp_le_and_eq_iff`: let `μ` be a probability measure, `X : Ω → A` a
measurable label into a finite type and `g : A → C` any map into a finite type. Then

`H(g ∘ X) ≤ H(X)`,

with equality if and only if `g` is injective on the set of values `a` with `μ (X = a) > 0`.
Relabelling (1.1) is the case where `g` is injective on the values of `X`; here injectivity is
needed only on the values of positive probability.

Route: write `p_a = μ (X = a)`. The label `a ↦ (a, g a)` is injective, so relabelling (1.1) gives
`H(X) = H(X, g ∘ X)`, and the chain rule gives `H(X) = H(g ∘ X) + H(X | g ∘ X)`. Every term of the
conditional entropy is `p_(a,c) log (p_c / p_(a,c))` with `p_c = μ (g ∘ X = c)`. It vanishes unless
`c = g a`, and then it is `p_a log (p_(g a) / p_a) ≥ 0`, since `p_a ≤ p_(g a)`. This gives the
inequality. Equality forces every term to vanish, so `p_a = p_(g a)` whenever `p_a > 0`: the fibre
of `g a` carries no mass outside `a`, and `g` is injective on the values of positive probability.
Conversely, under that injectivity every term vanishes.

**Checks.**
- For a fair bit `X` and `g` constant, `H(g ∘ X) = 0 < log 2 = H(X)`: relabelling can lose entropy.
- For `X` uniform on `{0, 1}` inside `A = {0, 1, 2}` and `g` merging `1` and `2`, `g` is injective
  on `{0, 1}`, the values of positive probability, and both sides are `log 2`. So injectivity on
  all of `A` is not needed for equality.
- For `X` uniform on three values and `g` merging two of them,
  `H(g ∘ X) = log 3 − (2/3) log 2 ≈ 0.6365 < log 3 ≈ 1.0986`.

*Needs:* 1.1 (relabelling by a map injective on the values of the label, nonnegativity of
conditional entropy);
ProbabilisticAndMetricNumberTheory §5.1a (the chain rule).
