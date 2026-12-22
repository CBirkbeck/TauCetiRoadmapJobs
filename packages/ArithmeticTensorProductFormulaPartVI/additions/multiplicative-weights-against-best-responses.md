### 2.3 Multiplicative weights against best responses

Let `R > 0` and `0 < ε ≤ 1`. Prove:

- **the multiplicative bound of Hedge** (`hedge_sum_le_mul_add`): for every payoff sequence `u`
  with values in `[0, R]`, the plays `p = (hedge (ε/R)).play u` satisfy, for every action `a` and
  every `T`, `Σ_{t<T} u t a ≤ (1 + ε) Σ_{t<T} ⟨p t, u t⟩ + (R/ε) log n`;
- **rows against best responses** (`exists_rows_sum_le_of_bestResponse`): let `M : Matrix ι κ ℝ`
  have entries in `[0, R]`, with `κ` finite and nonempty and `ι` any type of rows, and let `v > 0`.
  If every `q ∈ simplex κ` has a row `i` with `M i ⬝ᵥ q ≤ v`, then for every natural number `N` with
  `R log |κ| ≤ ε² v N` there are rows `i 1, …, i N` with `Σ_t M (i t) j ≤ (1 + 2ε) v N` for every
  column `j`. At `ε = 1`: every `N ≥ max(1, (R/v) log |κ|)` gives rows whose average in every
  column is at most `3v`.

The first bound is the potential argument of 1.2 with a linear bound in place of Hoeffding's
lemma. Put `η = ε/R` and `W_t = Σ_a exp (η S a)` with `S a = Σ_{s<t} u s a`, so `W_0 = n`. On
`[0, ε]` the exponential satisfies `exp y ≤ 1 + y + y² ≤ 1 + (1 + ε) y`, from `|exp y − 1 − y| ≤ y²`
for `|y| ≤ 1`. Applied at `y = η u t a`, it gives
`W_{t+1} ≤ W_t (1 + (1 + ε) η ⟨p t, u t⟩) ≤ W_t exp ((1 + ε) η ⟨p t, u t⟩)`, and
`exp (η S a) ≤ W_T` at `t = T`; taking logarithms and dividing by `η` gives the bound. For the
second, play Hedge on the columns against `u t = M (i t)`, choosing each row `i t` against
`q t = p t`, which lies in `simplex κ`, with `M (i t) ⬝ᵥ q t ≤ v`. The first bound gives
`Σ_t M (i t) j ≤ (1 + ε) v N + (R/ε) log |κ|`, and `(R/ε) log |κ| ≤ ε v N` by the choice of `N`.
(Proved here.)

**Checks.**

- `n = 1`: Hedge plays the one action, and the first bound reads `S ≤ (1 + ε) S` for `S ≥ 0`.
- The bound `ε ≤ 1` is used: at `ε = 1`, `y = 1` the linear bound reads `e ≈ 2.718 ≤ 3`, while at
  `ε = 2`, `y = 2` it would read `e² ≈ 7.389 ≤ 7`, which is false.
- The multiplicative bound is not the additive bound of 1.2: with `R/v = 1024` and `|κ| = 1023`,
  the second bound at `ε = 1` holds for `N ≥ 1024 · log 1023 ≈ 7097` rows, while the bound of 1.2,
  `v + R √(log |κ| / (2T))` for the average, falls to `3v` only for
  `T ≥ (R/v)² log |κ| / 8 ≈ 9.08 · 10⁵` rounds.
- One column: `log 1 = 0`, the row the hypothesis gives against the only point of the simplex,
  taken `N` times, has average at most `v`.

*Needs:* 1.1, 1.2; Mathlib `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp`.
