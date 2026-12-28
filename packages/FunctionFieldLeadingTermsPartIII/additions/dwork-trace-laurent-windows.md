### RD.6.100 Dwork's trace formula for Laurent polynomials on windows

**Theorem.** Let `R` be a commutative ring, `q > 1` and `n ≥ 1` integers, `c ∈ ℕ`, `I` a finite set and `U` an `I × I` matrix of Laurent polynomials in `T = (T_1, …, T_n)` over `R` all of whose exponents lie in `[−c, c]^n`; write `U_ij(k)` for the coefficient of `T^k`, `k ∈ ℤ^n`, in the entry `U_ij`. Let `ψ` be the `R`-linear map of `R[T, T⁻¹]` with `ψ(T^k) = T^(k/q)` when `q` divides every component of `k` and `ψ(T^k) = 0` otherwise, extended to vectors coordinatewise, and let `θ(w) = ψ(U·w)` on `R[T, T⁻¹]^I`. Then `θ(σ(a)·w) = a·θ(w)` for every Laurent polynomial `a`, where `σ` substitutes `T_l ↦ T_l^q`: `θ` satisfies the identity that defines a Dwork operator (§RD.6.6), here on Laurent polynomials over an arbitrary commutative ring. Moreover:

- (a) for `M ∈ ℕ` with `c < (q − 1)·M`, in particular for every `M > c`, `θ` maps the span `W_M` of the `T^a·e_i` (`i ∈ I`, `a ∈ ℤ^n` with every `|a_l| < M`) into itself;
- (b) if moreover `d > 0` and `(u_s)` is a finite family of `n`-tuples of units of `R` such that, for every `k ∈ ℤ^n`, `Σ_s u_s^k` equals `(q^d − 1)^n` when `q^d − 1` divides every component of `k` and `0` otherwise (with `u^k = u_1^(k_1)⋯u_n^(k_n)`), then `(q^d − 1)^n·tr(θ^d | W_M) = Σ_s tr(U(u_s^(q^(d−1)))⋯U(u_s^q)·U(u_s))`, where `U(u)` is the matrix of values of the entries at `T = u` and `u^j = (u_1^j, …, u_n^j)`.

*Hypotheses.*

- `R` is any commutative ring; no topology, valuation or completeness enters, and `W_M` is a free `R`-module of rank `#I·(2M − 1)^n`.
- `c < (q − 1)·M` is used in (b) to put every cyclic sequence of the proof inside the window; at `c = (q − 1)·M` statement (b) fails (Checks).
- The family `(u_s)` is any family with the stated power sums. If `(t_j)` is a finite family of units of `R` whose `k`-th power sum is `q^d − 1` or `0` according as `q^d − 1` divides `k` or not, the `n`-tuples of its members form such a family, the power sum of `(t_(j_1), …, t_(j_n))^k` being the product of the `n` power sums of the `t_j` at `k_1, …, k_n`.

*Proof sketch.*

1. The identity for `σ`: `ψ(T^(q·m)·T^k) = T^m·ψ(T^k)` for all `m, k ∈ ℤ^n`, so `ψ(σ(a)·f) = a·ψ(f)` and `θ(σ(a)·w) = ψ(σ(a)·U·w) = a·θ(w)`.
2. The matrix of `θ`: `θ(T^b·e_j) = Σ_(i, a) U_ij(q·a − b)·T^a·e_i`. If `|q·a − b| ≤ c` and `|b| ≤ M − 1` componentwise, then `q·|a_l| ≤ c + M − 1 < q·M`, so `|a_l| < M`; this is (a).
3. Expanding the trace, `tr(θ^d | W_M)` is the sum, over cyclic sequences `(i_r, a_r)`, `r` modulo `d`, of indices of the window, of `∏_r U_(i_r i_(r+1))(k_r)` with `k_r = q·a_r − a_(r+1)`. Expanding the right side of (b), the product of the entries of `U(u_s^(q^(d−1−r)))` along a cycle `(i_r)` is the sum over tuples `(k_r)` in `[−c, c]^n` of `∏_r U_(i_r i_(r+1))(k_r)·u_s^N` with `N = Σ_r k_r·q^(d−1−r)`, so the right side is the sum over cycles and tuples of that product times `Σ_s u_s^N`.
4. For `k_r = q·a_r − a_(r+1)` the sum telescopes: `N = (q^d − 1)·a_0`. Conversely, a tuple `(k_r)` with `q^d − 1` dividing every component of `N` comes from exactly one cyclic sequence: `a_0 = N/(q^d − 1)` and `a_(r+1) = q·a_r − k_r`, which closes up because `a_d = q^d·a_0 − N = a_0`. Rotating the indices, `a_r = (Σ_j k_(r+j)·q^(d−1−j))/(q^d − 1)`, so `|a_r| ≤ c·(1 + q + ⋯ + q^(d−1))/(q^d − 1) = c/(q − 1) < M` componentwise, and the sequence lies in the window. Tuples whose `N` is not divisible contribute `0`, and the others contribute `(q^d − 1)^n` times the term of their cyclic sequence; this is (b).

*Needs:* §RD.6.6 *Dwork operators*; Mathlib `AddMonoidAlgebra`; Mathlib `Matrix.trace`.

**Checks.**

- `n = 1`, `q = 2`, `d = 2`, `U = T` (so `c = 1`) and `M = 2`: `θ` fixes `T`, sends `T⁻¹` to `1` and `1` to `0`, so `tr(θ² | W_2) = 1`; over `ℤ[ω]` with `ω` a primitive cube root of unity, the family `1, ω, ω²` has power sums `3` or `0`, and the right side is `Σ_s u_s²·u_s = Σ_s u_s³ = 3 = (4 − 1)·1`.
- The window condition is sharp: for `n = 1`, `q = 2`, `d = 1`, `U = T` and `M = 1 = c = (q − 1)·M`, the window is `{0}`, `θ(1) = ψ(T) = 0`, so the left side of (b) is `1·0 = 0`, while the family `(1)` has every power sum `1 = q − 1` and the right side is `tr U(1) = 1`. The cyclic sequence with `k_0 = 1` has `a_0 = 1 = M`, outside the window.
- Two variables: for `n = 2`, `q = 2`, `d = 1`, `U = 1` (`c = 0`) and any `M ≥ 1`, `θ = ψ` fixes only `T^0` among the monomials of `W_M` (`ψ(T^a)` is `T^(a/2)` or `0`, and `a/2 = a` only for `a = 0`), so `tr(θ | W_M) = 1`; with the single pair `(1, 1)`, whose power sums are `1 = (q − 1)^2`, the right side is `tr U(1, 1) = 1`.
- In one variable over `R = W(𝔽_(p^d))` with `q = p`, the Teichmüller lifts of the elements of `𝔽_(p^d)^×` form such a family (their `j`-th power sum is `p^d − 1` or `0`), and (b) is the form of Dwork's trace formula on a window of Laurent polynomials.
