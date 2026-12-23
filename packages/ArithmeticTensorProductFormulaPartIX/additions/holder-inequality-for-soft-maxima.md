### 8.6 Hölder's inequality for soft maxima

Let w, w′ ≥ 0 and let c = (c_i) and c′ = (c′_i) be families in ℝ ∪ {−∞} on one finite index set, added entrywise with −∞ + x = −∞ for every x. Then

    soft_(w+w′)(c + c′) ≤ soft_w(c) + soft_(w′)(c′).

For w, w′ > 0, equality holds exactly when one of the vectors (2^(c_i/w))_i and (2^(c′_i/w′))_i, with 2^(−∞) = 0, is a nonnegative multiple of the other. In particular, for w, w′ > 0 and c not identically −∞, the family c′ with 2^(c′_i/w′) = 2^(c_i/w)/Σ_j 2^(c_j/w) has soft_(w′)(c′) = 0 and soft_(w+w′)(c + c′) = soft_w(c).

Route: for w, w′ > 0 put a_i = 2^(c_i/(w+w′)) and b_i = 2^(c′_i/(w+w′)), and apply Hölder's inequality with the exponents p = (w + w′)/w and q = (w + w′)/w′, for which 1/p + 1/q = 1 (Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`), to Σ_i a_i·b_i: here a_i^p = 2^(c_i/w) and b_i^q = 2^(c′_i/w′), and taking (w + w′)·log₂ of both sides gives the inequality. For the case of equality, normalise to Σ_i a_i^p = Σ_i b_i^q = 1 when neither vector is 0. Hölder's inequality is then the sum over i of Young's inequalities a_i·b_i ≤ a_i^p/p + b_i^q/q, and each is an equality exactly when a_i^p = b_i^q (Mathlib `Real.young_inequality_eq_iff_of_nonneg`). If one of the vectors is 0, both sides are −∞. For w = 0 or w′ = 0 the soft maximum at width 0 is the maximum, and the inequality follows from c_i + c′_i ≤ max_j c_j + c′_i by monotonicity and the shift law of 8.1. For the last clause, c′_i = w′·(c_i − soft_w(c))/w, so Σ_i 2^(c′_i/w′) = 1, and c_i + c′_i = ((w + w′)/w)·c_i − (w′/w)·soft_w(c). By the shift law and homogeneity of 8.1, soft_(w+w′)(c + c′) = ((w + w′)/w)·soft_w(c) − (w′/w)·soft_w(c) = soft_w(c).

*Needs:* 8.1; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`.

**Checks.**

- *Equality.* For c = c′ = (0, 0) and w = w′ = 1 the left side is soft₂(0, 0) = 2·log₂ 2 = 2 and the right side is 1 + 1 = 2; the vectors (1, 1) and (1, 1) are proportional.
- *Strict inequality.* For c = (1, 0), c′ = (0, 1) and w = w′ = 1 the left side is soft₂(1, 1) = 2·log₂(2·2^(1/2)) = 3 and the right side is 2·log₂ 3 ≈ 3.169925; the vectors (2, 1) and (1, 2) are not proportional.
- *Width 0.* For the same c and c′ with w = 0 and w′ = 1 the left side is soft₁(1, 1) = 2 and the right side is max(1, 0) + soft₁(0, 1) = 1 + log₂ 3 ≈ 2.584963.
- *The width of c′ counts.* Replacing soft_(w′)(c′) on the right by max_i c′_i fails: for c = c′ = (0, 0) and w = w′ = 1 the left side is 2, while soft₁(0, 0) + max(0, 0) = 1.
- *Entries −∞.* For c = (0, −∞), c′ = (−∞, 0) and w = w′ = 1 every entry of c + c′ is −∞, so the left side is −∞, while the right side is 0 + 0 = 0; the vectors (1, 0) and (0, 1) are not proportional.
