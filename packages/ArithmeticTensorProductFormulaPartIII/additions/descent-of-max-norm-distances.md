### 1.5 Descent of max-norm distances

Target: let F be a field with a nonarchimedean absolute value |·|, K a field, ι : K → F a ring
map, X a finite set and T, U_1, …, U_m ∈ K^X. Prove that every a ∈ F^m has some b ∈ K^m with
`max_x |ι(T − Σ_i b_i·U_i)_x| ≤ max_x |(ι(T) − Σ_i a_i·ι(U_i))_x|`: the max-norm distance from
a K-rational vector to the span of K-rational vectors does not drop when the coefficients range
over F. Neither completeness of F nor discreteness of its value group is assumed, and F need not
be finite-dimensional over K. Route: elimination at an entry of largest absolute value. Let W be
the K-span of the U_i and ‖y‖ = max_x |y_x| for y ∈ F^X. Pick u_1 ≠ 0 in W and x_1 with
|ι(u_1)_(x_1)| largest, scaled so that u_1(x_1) = 1; by the ultrametric inequality,
‖c·ι(u_1) + y‖ = max(|c|, ‖y‖) for every c ∈ F and every y ∈ F^X with y_(x_1) = 0. Repeating in
{w ∈ W : w(x_1) = 0} gives u_1, …, u_r spanning W with pivots x_k, u_k(x_k) = 1, |ι(u_k)| ≤ 1
and u_k(x_j) = 0 for j < k. Subtract from T the K-combination Σ_k β_k·u_k that clears the
pivots in order, T′ = T − Σ_k β_k·u_k. One pivot at a time, the equality above gives
‖ι(T′) − Σ_k γ_k·ι(u_k)‖ ≥ ‖ι(T′)‖ for all γ ∈ F^r, and every ι(T) − Σ_i a_i·ι(U_i) is of
this form; so b with Σ_i b_i·U_i = Σ_k β_k·u_k works. *Needs:* Mathlib `IsNonarchimedean`,
`AbsoluteValue`.

**Checks.**

- Over ℚ → ℚ_3 with X of two points, T = (1, 0) and U_1 = (3, 1): a_1 = 1/3 leaves the residual
  (0, −1/3), of max-norm 3, and b_1 = 0 leaves (1, 0), of max-norm 1 ≤ 3.
- *K must be a field.* For ℤ → ℚ_p, T = (1) and U_1 = (p), a_1 = 1/p leaves the residual 0,
  while |1 − b·p|_p = 1 for every b ∈ ℤ.
