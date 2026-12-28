### A6.44 One-sided integer resultant tests for a p-adic polynomial

Prove the one-sided form of polynomialsFromAdicValues. Let `p` be a prime and `P = ∏(X − a_i)` and
`Q = ∏(X − b_i)` monic of the same degree over `ℚ_p`, with roots in an algebraic closure. If
`|∏_i F(a_i)|_p ≤ |∏_i F(b_i)|_p` for every `F ∈ ℤ[T]` with `∏_i F(b_i) ≠ 0`, then `P = Q`. The two products
are the resultants `Res(P, F)` and `Res(Q, F)` at the natural degrees, by `Polynomial.resultant_eq_prod_eval`
after base change to `PadicAlgCl p`. The hypothesis extends to every `F ∈ ℤ[T]`: `∏_i (F(b_i) + p^N)` vanishes
for at most `deg Q` values of `N`, so the tests `F + p^N` apply for `N` large, and both products are continuous
as `p^N → 0`. If `deg Q > 0`, choose `c = p^e` with `cQ ∈ ℤ_p[X]` and integer polynomials `F_N` of the same
degree converging coefficientwise to `cQ`: then `∏_i F_N(b_i) → ∏_i cQ(b_i) = 0`, so `∏_i cQ(a_i) = 0` by the
extended hypothesis and continuity, and `P` and `Q` have a common root. Its minimal polynomial `d` over `ℚ_p`
divides both, `P = d·P₁` and `Q = d·Q₁` with `P₁`, `Q₁` monic of the same degree. As
`Res(d·P₁, F) = Res(d, F)·Res(P₁, F)` (`Polynomial.resultant_mul_left`), and likewise for `Q`, cancelling
`|Res(d, F)|_p ≠ 0` gives the hypothesis for `(P₁, Q₁)` at every `F` with `Res(Q, F) ≠ 0`; the extension
step gives it at every `F`, and induction on the degree gives `P₁ = Q₁`. The first lemma of A6.9 assumes
equality of the absolute values for every test, and Tau Ceti's
`Polynomial.Monic.eq_of_forall_valuation_resultant_eq` compares valuations of monic polynomials over `ℤ_p`
against monic integer tests; neither gives the one-sided form. *Needs:* A6.9; Mathlib `Padic`, `PadicAlgCl`,
`Polynomial.resultant`, `Polynomial.resultant_mul_left`, `Polynomial.resultant_eq_prod_eval`, `minpoly`.

**Checks.**

- In degree `0`, `P = Q = 1` and every product is empty.
- For `P = X + p` and `Q = X`, the test `F = T + p²` gives `|∏ F(a_i)|_p = |p² − p|_p = p⁻¹` and
  `|∏ F(b_i)|_p = |p²|_p = p⁻²`: the hypothesis fails, as `P ≠ Q` requires.
- For `P = X` and `Q = X − 1`, the test `F = T − 1 + p` gives `|p − 1|_p = 1 > p⁻¹ = |p|_p`, also for `p = 2`.
