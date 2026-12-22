### 3.6 Calculus of P-closeness

Let P, P′, Q, R, k and m be integers ≥ 0, x, y and z complex numbers, and I a finite set; ⌈log₂ n⌉ is Mathlib `Nat.clog` 2 n, which is 0 for n ≤ 1.

- (a) *Sums.* If x_i is P-close to y_i for every i ∈ I and P′ + ⌈log₂|I|⌉ ≤ P, then Σ_i x_i is P′-close to Σ_i y_i.
- (b) *Shifts.* If x is P-close to y, i ∈ ℤ and P′ + |i| ≤ P, then 2^i·x is P′-close to 2^i·y.
- (c) *Gaussian coefficients.* If x is P-close to y, a is a Gaussian integer with |a| ≤ 2^k and P′ + k ≤ P, then a·x is P′-close to a·y.
- (d) *Transitivity.* If x is P-close to y, y is Q-close to z and R < min(P, Q), then x is R-close to z.
- (e) *Far terms.* If a is a Gaussian integer with |a| ≤ 2^m, i ∈ ℤ and |i| ≥ P′ + m, then 2^i·a is P′-close to 0.

No published source is cited; OAI26lib (HeckeWeil/Flats/Near.lean, Near.sum, Near.shift, Near.mul_coeff, Near.trans and Near.far) has the rational forms, as context only.

*Needs:* 3.1; Mathlib `GaussianInt`, `Nat.clog`, `Nat.le_pow_clog`.

Routes: write each difference as 2^P·g + e as in 3.1. The multiples of 2^P are multiples of 2^(P′), as P′ ≤ P; in (b) the multiple 2^(P+i)·g is one of 2^(P′), as P + i ≥ P′, and in (d) those of 2^P and of 2^Q are multiples of 2^R. The errors are bounded by |I|·2^(−P) ≤ 2^(−P′) in (a), as |I| ≤ 2^⌈log₂|I|⌉ (`Nat.le_pow_clog`), by 2^(i−P) ≤ 2^(−P′) in (b), by 2^(k−P) ≤ 2^(−P′) in (c), and by 2^(−P) + 2^(−Q) ≤ 2^(−R) in (d). In (e), 2^i·a is a multiple of 2^(P′) when i ≥ 0, and has absolute value at most 2^(m+i) ≤ 2^(−P′) when i < 0.

**Checks.**

- *The loss in (a).* Each of three copies of 1/4 is 2-close to 0, while 3/4 is not: g = 0 leaves 3/4 > 1/4, and g ≠ 0 leaves at least 4 − 3/4. (a) gives 0-closeness, as ⌈log₂ 3⌉ = 2.
- *The strict inequality in (d).* 0 is 1-close to 1/2 and 1/2 is 1-close to 1, while 0 is not 1-close to 1: the real part of −1 − 2g is odd, so |−1 − 2g| ≥ 1 > 1/2 for every Gaussian integer g.
- *The hypothesis of (e).* At m = 0 and P′ = 1, (e) asks |i| ≥ 1: 2^(−1)·1 = 1/2 is 1-close to 0, while at i = 0, outside the hypothesis, 2^0·1 = 1 is not.
