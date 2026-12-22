### 3.3 Unbalanced random bipartite expanders

Let n, m, K ≥ 1 and r ≥ 2 be integers with K ≤ n, and A a real number with 1 ≤ A < r − 1, such that e^(1+A)·A^(r−A)·n·K^(r−A−1) ≤ m^(r−A)/3. The sample space is the set of tuples M : [r] → ([n] → [m]) with the uniform distribution, as in 3.1 with the right part enlarged to [m]; the multigraph of M is the left-regular bipartite multigraph E(i, ℓ) = M(ℓ)(i) of 2.1, and probabilities are proportions of tuples, not of distinct multigraphs. Then at least half of the tuples give a multigraph with expansion A up to size K in the sense of 2.1, and in particular one does (`unbalanced_bipartite_expanders_exist`).

Route. First AK < m, as (AK)^(r−A) ≤ A^(r−A)·n·K^(r−A−1) < m^(r−A). If some S with 1 ≤ |S| = s ≤ K has |N(S)| < A·s, then |N(S)| ≤ t = ⌈As⌉ − 1, so the r·s edges of S × [r] end inside some set T of t right vertices, and t < As ≤ AK < m. For fixed S and T this happens for a proportion (t/m)^(rs) ≤ (As/m)^(rs) of the tuples (none when t = 0), the r·s values M(ℓ)(i) being independent and uniform on [m]. With C(n, s) ≤ (en/s)^s and C(m, t) ≤ (em/t)^t ≤ (em/(As))^(As) (the function t ↦ (em/t)^t increases for 0 < t ≤ m), the union bound over s, S and T gives at most Σ_(1≤s≤K) [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s ≤ Σ_(s≥1) 3^(−s) = 1/2, using s ≤ K and r − A − 1 > 0.

*Needs:* 2.1; 3.1; Mathlib `Nat.choose_le_pow_div`, `Real.exp`.

Checks.

- For n = K = 1, m = 16, r = 4 and A = 2 the hypothesis reads 4e³ ≈ 80.3 ≤ 256/3 ≈ 85.3, and the union bound gives 80.3/256 ≈ 0.314; the true proportion of failures, all four edges at one right vertex, is 16/16^4 = 2^(−12).
- The statement of 3.1 (m = n, K = n/(e³r⁴), A = r − 2, proportion 2/3) is not a case of this section: at m = n and A = r − 2 the hypothesis here asks K ≤ n/(3e^(r−1)·(r − 2)²), which is smaller than n/(e³r⁴) for large r. Both sections stand.
