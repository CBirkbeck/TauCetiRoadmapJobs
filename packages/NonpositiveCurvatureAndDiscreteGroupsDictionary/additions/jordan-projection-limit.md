### 5.8 The Jordan projection as asymptotic displacement

Let `G` be connected with semisimple Lie algebra `𝔤₀` and carry a LieGroups Layer 9
`CartanInvolution` datum with `K = G^Θ`, and let `𝔞` and `Σ⁺` be as in §2.6, so that `X = G ⧸ K`
carries the vector-valued distance `d_𝔞` of §5.5 and every `g ∈ G` has the Jordan projection
`λ(g)` of §2.6. Prove the **spectral radius formula**: for every `g ∈ G`,
`d_𝔞(o, gⁿ·o)/n → λ(g)` as `n → ∞`. In particular `|λ(g)|_o = lim_{n→∞} d(o, gⁿ·o)/n`, since
`|d_𝔞(x, y)|_o = d(x, y)` (§5.5). Route: by §§5.2 and 5.3, `X` is `G`-equivariantly isometric,
through `Ad`, to `X_{𝔤₀} = Int(𝔤₀)/K_θ`, and the isometry carries `d_𝔞` to the vector-valued
distance of `Int(𝔤₀)`; `λ(g)` depends only on `Ad(g)` (§2.6). So it suffices to take
`G = Int(𝔤₀)`, the identity component of the group of real points of the adjoint group of `𝔤₀`,
where the formula is Quint's (*Divergence exponentielle des sous-groupes discrets en rang
supérieur*, Comment. Math. Helv. 77 (2002), §II.2.5, the spectral radius formula, for the groups
of real points of connected reductive groups).

**Checks.**

- For `g = diag(2, 1, 1/2) ∈ SL₃(ℝ)`, `gⁿ` lies in `A⁺` for `n ≥ 0`, so
  `d_𝔞(o, gⁿ·o) = n·diag(log 2, 0, −log 2)` and the sequence is constant after division by `n`.
- For the unipotent `u = [[1, 1], [0, 1]]` of `SL₂(ℝ)`, `uⁿ = [[1, n], [0, 1]]` has singular values
  `σ₁ ≥ σ₂` with `σ₁σ₂ = 1` and `σ₁² + σ₂² = n² + 2`, so `σ₁ = (n + √(n² + 4))/2` and
  `d_𝔞(o, uⁿ·o) = diag(log σ₁, −log σ₁)`; its gap `2 log σ₁ = 2 log n + o(1)` grows sublinearly, and
  the limit is `0 = λ(u)`.
- For `g = [[2, 1], [0, 1/2]]`, `d_𝔞(o, g·o) = diag(log σ, −log σ)` with `σ ≈ 2.248`, not
  `λ(g) = diag(log 2, −log 2)`; but `gⁿ = [[2ⁿ, (2/3)(2ⁿ − 2⁻ⁿ)], [0, 2⁻ⁿ]]` has largest singular
  value `2ⁿ√13/3` up to a factor tending to `1`, so `d_𝔞(o, gⁿ·o)/n → diag(log 2, −log 2)`: the
  limit, not the first term, is the Jordan projection.

*Needs:* §2.6, §5.2, §5.3, §5.5; LieGroups Layer 9.
