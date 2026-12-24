### 1.8 Determinant bounds with weights

Let `R` be an ultrametric normed commutative ring with `‖1‖ = 1`, `ι` a finite index set,
`M : Matrix ι ι R` and `a, b : ι → ℝ` nonnegative with `‖M i j‖ ≤ a i · b j` for all `i, j`.
Prove that `‖det M‖ ≤ ∏_i a i · b i`. Route: in the Leibniz formula each term
`sign π · ∏_i M (π i) i` has norm at most `∏_i a (π i) · b i = ∏_i a i · b i`, the sign having
norm `‖±1‖ = 1`, and the ultrametric inequality bounds the sum by its largest term; the empty
matrix has determinant `1`, of norm `‖1‖ = 1`. With `b ≡ 1`, and with `a ≡ 1`, this is the row and
the column bound of §1.1; for a nonarchimedean absolute value on a commutative ring those two forms
are Tau Ceti `Matrix.abv_det_le_prod_of_le` and `Matrix.abv_det_le_prod_of_le'`, proved by the
same route. With `a i = σ^(w i)` and `b j = σ^(−w' j)` for `0 < σ < 1` and real
weights `w, w'`, it bounds the principal minor on a finite set `S` of a matrix `N` with
`‖N i j‖ ≤ σ^max(w i − w' j, 0)` by `σ^(Σ_{i∈S} (w i − w' i))`, since `σ^max(t, 0) ≤ σ^t`: this is
the two-sided bound that §1.1 calls for, the finite form of the two-sided matrix estimates of §4.4.
*Needs:* Mathlib `Matrix.det_apply`.

**Checks.**
- Over `ℚ_p`, `M = [[1, 1], [p, 2p]]` with `a = (1, 1/p)` and `b = (1, 1)` satisfies the
  hypothesis, also for `p = 2`, where `‖4‖ = 1/4 ≤ 1/2`; its determinant `p` has norm
  `1/p = ∏_i a i · b i`, so the bound is attained.
- The ultrametric hypothesis is needed: over `ℝ` with the usual absolute value,
  `M = [[1, 1], [−1, 1]]` with `a = b = (1, 1)` has determinant `2 > 1`.
