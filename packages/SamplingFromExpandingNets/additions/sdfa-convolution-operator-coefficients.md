### 2.5 Rank bounds for convolutions with linear-map coefficients

Let `K` be a field, `X` and `Z` finite-dimensional `K`-vector spaces, `f_i : X → Z` linear maps
indexed by a finite set, with delays `δ_i ∈ ℕ`, and `T ≥ 1`, `N ≥ T + max_i δ_i` (`max ∅ = 0`).
Define `opConv f δ T N`, the linear map `C : X^T → Z^N` sending `(x_r)_(r<T)` to the vector whose
coordinate `n` is the sum of the `f_i(x_r)` over the pairs `(r, i)` with `r + δ_i = n`: the
multiplication by `A = ∑_i f_i s^(δ_i)` on the polynomials `∑_r x_r s^r` of degree `< T` with
coefficients in `X`. For `λ ∈ K` put `A(λ) = ∑_i λ^(δ_i) f_i`, with `0⁰ = 1`.

- (i) *The bound at a point.* Prove `mul_finrank_map_le_finrank_map_opConv`: for every subspace
  `U ⊆ X` and every `λ ∈ K`, `T · dim A(λ)(U) ≤ dim C(U^T)`. So `T · dim (∑_i f_i)(U) ≤ dim C(U^T)`
  (`λ = 1`, the bound for consecutive times), and `T · dim f_j(U) ≤ dim C(U^T)` if `δ_j = 0` and
  `δ_i ≠ 0` for `i ≠ j` (`λ = 0`, the triangular bound). Moreover `T · ρ ≤ dim C(U^T)`, where `ρ` is
  the rank over the field `K(s)` of the family of the `A · u`, `u ∈ U` (polynomials in `s` with
  coefficients in `Z`); `ρ ≥ dim A(λ)(U)` for every `λ ∈ K`, with equality for some `λ` if `K` is
  infinite.
- (ii) *The bound by the transform.* Prove `finrank_map_opConv_le_sum`: let `N` be invertible in
  `K`, `v` an endomorphism of `Z` with `Φ_N(v) = 0` (`v^(N/2) = −1` if `N = 2^b`, `b ≥ 1`), `u` an
  endomorphism of `X` with `f_i ∘ u = v ∘ f_i` for every `i`, and `R(z) = ∑_i v^(z δ_i) ∘ f_i` for
  `0 ≤ z < N`. Then `dim C(U^T) ≤ ∑_z dim R(z)(U)` for every subspace `U` with `u(U) ⊆ U`. This
  holds also for cyclic times (coordinates `r + δ_i` read modulo `N`, `T ≤ N`, any delays), for
  which (i) can fail.
- (iii) *Modules of finite length.* The bound at `λ` in (i) and the bound (ii) hold for modules of
  finite length over a commutative ring, with length in place of `dim`, `λ` in the ring and, in
  (ii), `N x = 0` only for `x = 0` in `Z` in place of the invertibility of `N`.
- (iv) *The bound by values.* For `N` distinct points `λ_0, …, λ_(N−1)` of `K` (`N` invertible or
  not) and every subspace `U`, `dim C(U^T) ≤ ∑_(k<N) dim A(λ_k)(U)`. For `v = ζ · id` with `ζ ∈ K` a
  primitive `N`-th root of unity, `R(z) = A(ζ^z)` is the frequency response, and (ii) without
  cyclic times is a case of this bound.
- (v) *Comparisons.* For real `f_i`, `K = ℂ`, `v = exp(−2πi/N) · id`, `U = X`, `T = N` and cyclic
  times, ConvolutionLayersAdjointsAndSpectra §2.1 (its case `n′ = 1`, the kernel at `p` being the sum
  of the `f_i` with `δ_i ≡ −p`) block-diagonalises `C` with the blocks `R(z)`, so that (ii) is an
  equality there; for `X = Z = ℂ` this is the diagonalisation of 2.1.

Route: (i) Write `x = ∑_r y_r (s − λ)^r` and `A = ∑_e B_e (s − λ)^e`, `B_0 = A(λ)`: passing from the
coefficients in powers of `s` to those in powers of `s − λ` is an automorphism of `X^T`, and of
`Z^N`, with scalar entries, which preserves `U^T`. If `y_r = 0` for `r < m`, the coefficient of
`(s − λ)^m` in `A · x` is `A(λ)(y_m)`. Let `W_m` be the image under `C` of the `x` with all
`y_r ∈ U` and `y_r = 0` for `r < m`: that coefficient maps `W_m` onto `A(λ)(U)` and vanishes on
`W_(m+1)`, so `dim W_m ≥ dim W_(m+1) + dim A(λ)(U)` (`LinearMap.finrank_range_add_finrank_ker`), with
`W_0 = C(U^T)` and `W_T = 0`. For `ρ`: if `A · u_1, …, A · u_ρ` (`u_k ∈ U`) are independent over
`K(s)`, the `T ρ` elements `s^r (A · u_k)`, `r < T`, of `C(U^T)` are independent over `K`; and the
minors of the matrix of the `A · u_b` (bases `(u_b)` of `U` and of `Z`) are polynomials whose values
at `λ` are the minors of the matrix of the `A(λ)(u_b)`, a nonzero polynomial having finitely many
roots (`Polynomial.card_roots'`). (ii) With `dftEnd v` of 1.3 on `Z^(ℤ/N)`:
`dftEnd v (C x)(z) = ∑_r ∑_i v^(z (r + δ_i))(f_i(x_r)) = R(z)(∑_r u^(z r)(x_r))`, which lies in
`R(z)(U)`, and `dftEnd v` is injective by 1.3(ii), `N` being invertible; for cyclic times the same
computation holds as `v^N = 1`. (iii) The routes of the bound at `λ` and of (ii) use only the
additivity of `dim` on short exact sequences, which length has (`Module.length_eq_add_of_exact`),
and 1.3(ii). (iv) A polynomial of degree `< N` with coefficients in `Z` that vanishes at `N`
distinct points is `0` (`Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`, coordinatewise),
and the value of `A · x` at `λ_k` is `A(λ_k)(x(λ_k))`, which lies in `A(λ_k)(U)`.

**Checks.**
- *`λ = 1`, computed.* `X = Z = K` of characteristic `≠ 2`, `f_0 = f_1 = 1` with delays `0` and `1`,
  `T = 2`, `N = 3`: `C(x_0, x_1) = (x_0, x_0 + x_1, x_1)` has rank `2`, and `A(1) = 2` gives
  `T · dim A(1)(K) = 2`.
- *`ρ` can exceed every value.* Over the field of `p` elements, `A = s^p − s` (`X = Z = K`) has
  `A(λ) = 0` for every `λ` in the field, while `ρ = 1` and `dim C(K^T) = T`.
- *Cyclic times break (i).* `X = Z = K`, `f = 1` and `−1` at delays `0` and `1`, `N = T = 2`,
  `λ = 0`: the cyclic map is `(x_0, x_1) ↦ (x_0 − x_1, x_1 − x_0)`, of rank `1 < T · dim A(0)(K) = 2`.
- *`v^(N/2) = −1` alone breaks (ii).* `N = 6` in a field of characteristic not `2` or `3`,
  `v = −1`, `u = −1`, `f = 1` and `−1` at delays `0` and `2`, `T = 4`: `C` is multiplication by
  `1 − s²`, injective, so `dim C(K^4) = 4`, while every `R(z) = 1 − (−1)^(2z) = 0`; here `v³ = −1`
  but `Φ_6(v) = 3`.
- *The bound by values.* For `A = 1 + s`, `T = 2` and `N = 3` distinct points, at most one of them
  is `−1`, so `∑_k dim A(λ_k)(K) ≥ 2 = dim C(K^2)`.

*Needs:* 1.3; Mathlib `LinearMap.pi`, `Submodule.pi`, `LinearMap.finrank_range_add_finrank_ker`,
`Module.length`, `Module.length_eq_add_of_exact`, `Polynomial.card_roots'`,
`Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`.
