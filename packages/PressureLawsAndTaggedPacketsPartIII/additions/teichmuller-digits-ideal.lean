/-- **Teichmüller digits below `k` cut out `([a], p^k)`** (README P1.34). For a perfect ring `P`
of characteristic `p`, `a ∈ P` and `k ∈ ℕ`, a Witt vector `x` lies in the ideal `([a], p^k)` of
`W(P)` exactly when its Teichmüller digits `x_n = (x.coeff n)^(1/p^n)`, `n < k`, lie in `aP`. -/
theorem TauCetiRoadmap.PerfectoidSpaces.Perfectoid.mem_span_teichmuller_pow_p_iff
    (p : ℕ) [Fact p.Prime] {P : Type*} [CommRing P] [CharP P p] [PerfectRing P p] (a : P)
    (k : ℕ) (x : WittVector p P) :
    x ∈ Ideal.span {WittVector.teichmuller p a, (p : WittVector p P) ^ k} ↔
      ∀ n < k, ((frobeniusEquiv P p).symm ^ n) (x.coeff n) ∈ Ideal.span {a} :=
  sorry

