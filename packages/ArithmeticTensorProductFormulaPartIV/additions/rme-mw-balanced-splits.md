### 2.3 Multiplicative weights against best responses; balanced splits

Prove:

- (a) *Multiplicative weights against best responses* (`hedge_sum_le_mul_add`). Let `J` be finite
  and nonempty, `I` a set of rows, `R > 0`, `0 < ε ≤ 1`, and `M i j ∈ [0, R]` for `i ∈ I` and
  `j ∈ J`. For rows `row 0, row 1, …` let `q t = (hedge (ε/R)).play (fun s ↦ M (row s)) t`, the
  strategy of 1.2 at `η = ε/R` against the payoffs `M (row s)` of the times `s < t`. Then for
  every `N` and every `j ∈ J`,
  `Σ_{t<N} M (row t) j ≤ (1 + ε) Σ_{t<N} q t ⬝ᵥ M (row t) + (R/ε) log |J|`.
- (a′) *Few rows of small mean* (`exists_rows_mean_le`). With `J`, `R`, `ε` and `M` as in (a), let `v > 0`
  and suppose that every `q ∈ simplex J` has a row `i` with `q ⬝ᵥ M i ≤ v`. Then for every
  integer `N ≥ 1` with `N ≥ R log |J| / (ε² v)` there are rows `row 0, …, row (N − 1)` with
  `(1/N) Σ_{t<N} M (row t) j ≤ (1 + 2ε) v` for every `j ∈ J`. At `ε = 1` the mean is at most
  `3 v` once `N ≥ max 1 ((R/v) log |J|)`.
- (b) *Balanced splits* (`splitPotential`, `balancedSplit_le`). Let `𝒮` be a finite nonempty family
  of subsets of `{1, …, n}`, `0 < ε < 1`, and `c` a colouring of `1, …, n` by `{0, 1}`. Put
  `Φ j = Σ_{S ∈ 𝒮} Σ_{b ∈ {0,1}} Π_{i ∈ S, i ≤ j} (1 + ε (2 [c i = b] − 1))`. If every `c j`,
  `1 ≤ j ≤ n`, minimises `Φ j` given `c 1, …, c (j − 1)`, that is, `Φ j` does not decrease when
  `c j` alone is changed, then `Φ n ≤ 2 |𝒮|` and
  `#{i ∈ S : c i = b} ≤ (1/2 + ε) |S| + log (2 |𝒮|) / (2ε)` for every `S ∈ 𝒮` and `b ∈ {0, 1}`.

The proof of (a) puts `η = ε/R` and `W t = Σ_j exp (η Σ_{s<t} M (row s) j)`, so `W 0 = |J|`. As
`exp y ≤ 1 + y + y² ≤ 1 + (1 + ε) y` for `y ∈ [0, ε]` (`Real.abs_exp_sub_one_sub_id_le`), and
`η M (row t) j` lies there, `W (t + 1) = W t · Σ_j q t j exp (η M (row t) j)` is at most
`W t · (1 + (1 + ε) η q t ⬝ᵥ M (row t)) ≤ W t · exp ((1 + ε) η q t ⬝ᵥ M (row t))`
(`Real.add_one_le_exp`); each term of `W N` is at most `W N`, and taking logarithms gives (a).
For (a′), take each `row t` with `q t ⬝ᵥ M (row t) ≤ v`, which the hypothesis allows since `q t ∈ simplex J`; then
`Σ_{t<N} M (row t) j ≤ (1 + ε) v N + (R/ε) log |J| ≤ (1 + 2ε) v N`, the last step being the
bound on `N`. The proof of (b): `Φ 0 = 2 |𝒮|`, and the two choices of `c j` give values of `Φ j`
whose sum is `2 Φ (j − 1)`, so the minimum is at most `Φ (j − 1)`. Every term being positive,
`w log (1 + ε) + (|S| − w) log (1 − ε) ≤ log (2 |𝒮|)` for `w = #{i ∈ S : c i = b}`; divide by
`log ((1 + ε)/(1 − ε)) ≥ 2ε` and use `(1/2 + ε) log (1 + ε) + (1/2 − ε) log (1 − ε) ≥ 0`, a function
of `ε` that vanishes at `0` and has the derivative `log ((1 + ε)/(1 − ε)) + ε/(1 − ε²) ≥ 0`.

(a) is not a corollary of 1.2. At `η = ε/R`, `hedge_regret_le` bounds the regret by
`R log |J| / ε + ε R N / 8`, an additive term `ε R N / 8` where (a) has
`ε Σ_t q t ⬝ᵥ M (row t) ≤ ε v N`. For `v` much smaller than `R`, the mean `(1 + 2ε) v` follows
from 1.2, at its best learning rate, only once `N ≥ R² log |J| / (8 ε² v²)`, and from (a′) once
`N ≥ R log |J| / (ε² v)`.

**Checks.**

- `|J| = 1`: the bound of (a) reads `Σ_t M (row t) j ≤ (1 + ε) Σ_t M (row t) j`, true as `M ≥ 0`,
  and (a′) holds at every `N ≥ 1`, as `log 1 = 0`.
- `𝒮 = {{1, 2}}`, `ε = 1/2`: `Φ 1 = 2` under either colour of `1`. After `c 1 = 0`, the colour
  `c 2 = 1` gives `Φ 2 = 0.75 + 0.75 = 1.5` against `2.25 + 0.25 = 2.5` for `c 2 = 0`: a perfect
  split, with `#{i ∈ S : c i = b} = 1 ≤ 2 + log 2`.
- *The factor `1 + ε` in (a) is needed.* Let `J = {j₀, j₁}`, `R = 1`, `ε = 1/2` and
  `M (row t) = (1, 0)` for every `t`, so that `q t j₀ = exp (t/2) / (1 + exp (t/2))`. At `N = 5`
  the left side of (a) is `5` and `Σ_t q t ⬝ᵥ M (row t) ≈ 3.552`: the difference `≈ 1.448` exceeds
  `(R/ε) log |J| = 2 log 2 ≈ 1.386`, so the bound fails without the factor `1 + ε`, while with it
  the right side is `≈ 6.714`.

*Needs:* 1.2; Mathlib `Real.exp`, `Real.log`, `Real.abs_exp_sub_one_sub_id_le`,
`Real.add_one_le_exp`.
