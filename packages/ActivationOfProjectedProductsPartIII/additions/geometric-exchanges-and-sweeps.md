### 3.5 Exchanges of geometric variables and stationary sweeps

Let `ι` be a finite set and `X_l`, `l ∈ ι`, independent geometric variables on `ℕ` with
`P(X_l = n) = (1 − ρ_l) ρ_l^n` and `0 ≤ ρ_l < 1`: the law of `X_l` is Mathlib's
`geometricMeasure` with success probability `1 − ρ_l`, and the joint law is their product on
`ι → ℕ`. For distinct `i, j, k ∈ ι` define `geometricExchange i j k` on states `z : ι → ℕ`: with
`μ = min(z i, z j)` it sets `z i ↦ z i − μ + z k`, `z j ↦ z j − μ + z k` and `z k ↦ μ`, and keeps
the other coordinates.

Prove `geometricExchange_involutive_map_pi`: if `ρ_k = ρ_i ρ_j`, the exchange at `(i, j, k)` is an
involution of `ι → ℕ` and preserves the joint law of the `X_l`; so every finite composition of such
exchanges is a bijection of the states preserving it. For three variables this says that
`(x, y, z) ↦ (x − μ + z, y − μ + z, μ)`, `μ = min(x, y)`, preserves the law of independent
geometric `(X, Y, Z)` with `ρ_Z = ρ_X ρ_Y`; for ratios in `(0, 1)` this equality in law is
T. Seppäläinen, *Lecture notes on the corner growth model*, 2009, Lemma 2.3, p. 11, in the form of
the increments of last-passage times with boundary weights. Then prove the two consequences below.

- *Sweeps.* Let `v_0, …, v_(l−1)`, `h_0, …, h_(m−1)` and `b_ik` (`i < l`, `k < m`) be distinct
  indices. If `ρ(h_k) = ρ(v_i) ρ(b_ik)` for all `i, k`, the composition of the exchanges at
  `(v_i, b_ik, h_k)`, over the rounds `k = 0, …, m − 1` and inside each round over
  `i = 0, …, l − 1`, preserves the joint law; if `ρ(b_ik) = ρ(v_i) ρ(h_k)` for all `i, k`, so does
  the composition, in the same order, of the exchanges at `(v_i, h_k, b_ik)`. In both cases the
  final values at the `v_i` are independent geometric variables with the parameters `ρ(v_i)`.
- *Heights.* For a state `z`, `P ∈ ℤ`, and `ε = 1` for the first sweep and `ε = −1` for the
  second, put `L(k, 0) = P + ε Σ_(k′<k) z(h_k′)` and `L(k, i + 1) = L(k, i) − w_k(v_i)`, where
  `w_k` is the state after the rounds `k′ < k`. For the first sweep
  `L(k + 1, i + 1) = min(L(k, i), L(k, i + 1) + z(b_ik))`; for the second
  `L(k + 1, i + 1) = min(L(k + 1, i), L(k, i + 1)) − z(b_ik)`, so that `G = −L` satisfies
  `G(k + 1, i + 1) = max(G(k + 1, i), G(k, i + 1)) + z(b_ik)`, the recursion of last-passage
  times with the weights `z(b_ik)` and the boundary increments `z(h_k)` and `z(v_i)` (Seppäläinen,
  loc. cit., (2.19)–(2.21), pp. 10–11). In both cases `L(m, l) = P + ε Σ_k z(h_k) − Σ_i w_m(v_i)`.

This is the output property of a geometric queue in the form of sweeps, at the level of the
states; it is a recursion of last-passage times, not Lindley's recursion of a queue.

Route. The exchange preserves `z i + z k` and `z j + z k`, and its new minimum of the coordinates
`i, j` is `z k`, so applying it twice gives back `z`. The mass of a state is a constant times
`ρ_i^(z i) ρ_j^(z j) (ρ_i ρ_j)^(z k) = ρ_i^(z i + z k) ρ_j^(z j + z k)` in the three coordinates,
which the exchange keeps; a bijection of the countable set `ι → ℕ` that keeps the point masses keeps
the law. The sweeps are compositions of exchanges whose rate conditions are the hypotheses. For the
heights, the exchange at the cell `(i, k)` changes `ε` times the value at `h_k` by the drop of the
value at `v_i`, and the value at `b_ik` is still `z(b_ik)` when that exchange is made; summing along
a round gives `L(k + 1, i) = L(k, i) + ε (the value at h_k before the cell (i, k))`, and the value
after the cell is `min(w_k(v_i), z(b_ik))` for the first sweep and
`(value at h_k) − min(w_k(v_i), value at h_k) + z(b_ik)` for the second, which gives the two
recursions; `L(m, ·)` telescopes.

**Checks.**
- With `ρ = (1/2, 1/2, 1/4)` at `(i, j, k)`, the state `(2, 0, 1)` goes to `(3, 1, 0)`, and both
  have mass `3/256` in these three coordinates; with `ρ = (1/2, 1/2, 1/2)`, where the rate
  condition fails, the two masses are `1/64` and `1/128`.
- For `l = m = 1` and the first sweep, `L(1, 1) = P − z(v_0) + min(z(v_0), z(b_00))`, which is
  `min(L(0, 0), L(0, 1) + z(b_00))`; for the second, `L(1, 1) = P − max(z(v_0), z(h_0)) − z(b_00)`,
  the last-passage value of one cell.
- With `ρ_i = ρ_k = 0` the condition holds for every `ρ_j`: every state of positive mass has
  `z i = z k = 0` and is fixed, and the exchange maps the null states among themselves.

*Needs:* Mathlib `geometricMeasure`, `Measure.pi`, `Measure.map`.
