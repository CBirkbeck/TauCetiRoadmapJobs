### P1.34 Teichmüller digits and the ideals `([a], p^k)`

**Teichmüller digits below `k` cut out the ideal `([a], p^k)`.** (*teichmuller-digit-ideals*) Let
`P` be a perfect ring of characteristic `p`. Every `x ∈ W(P)` is uniquely `x = Σ_{n≥0} p^n[x_n]`
with Teichmüller digits `x_n ∈ P`, `x_n = (x.coeff n)^{1/p^n}` (*witt-vectors-of-perfect-plus-ring*
(a)–(b), whose argument uses only the perfectness of the coefficient ring; Mathlib
`WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff`). For `a ∈ P` and `k ∈ ℕ`, the
elements `x` whose digits `x_0, …, x_{k−1}` all lie in `aP` form the ideal `([a], p^k)` of `W(P)`.
In particular `k = 0` gives the unit ideal, `a = 0` gives `p^k·W(P)`, and a unit `a` gives the unit
ideal. Route: two Witt vectors are congruent modulo `p^k` exactly when their digits below `k` agree,
because `W(P)` is `p`-torsion free with `W(P)/p = P` (*witt-vectors-of-perfect-plus-ring* (a));
the digits of `[a]u` are `a·u_n`, Teichmüller lifts being multiplicative, and those of `p^k v`
vanish below `k`, so the ideal lies in the set. Conversely, if `x_0 = a·u_0`, then
`x − [a][u_0] = p·x′` with `x′_n = x_{n+1}`; repeating `k` times writes `x` as `[a]·u + p^k·v`. `Suggested.lean` states the equivalence as
`Perfectoid.mem_span_teichmuller_pow_p_iff`, writing the digits `((frobeniusEquiv P p).symm ^ n) (x.coeff n)`.
*Needs:* P1.16 (*witt-vectors-of-perfect-plus-ring*); Mathlib `WittVector.teichmuller`,
`WittVector.coeff`, `frobeniusEquiv`, `WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff`.

**Checks.**

- Digits, not Witt coordinates: in `W(P)` for `P` the perfection of `𝔽_p[t]`, the element
  `x = p·[t^{1/p}]` has Witt coordinates `(0, t, 0, …)` and digits `(0, t^{1/p}, 0, …)`. For
  `a = t` and `k = 2` it does not lie in `([t], p²)`: from `x = [t]u + p²v` the zeroth digit gives
  `u_0 = 0`, and then the first digit `t^{1/p}` would be `t` times an element of `P`. A criterion on
  the coordinates `x.coeff n ∈ aP` would accept `x`.
- For `P = 𝔽_p`, `W(P) = ℤ_p` and the only `a` are `0` and units: the ideals are `p^kℤ_p` and
  `ℤ_p`.
