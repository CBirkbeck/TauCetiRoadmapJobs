### 1.9 Negative vanishing on Cohen–Macaulay proper schemes

Prove `negativeVanishing`. Let `X` be proper over a field, Cohen–Macaulay of
pure dimension `e` (height plus coheight equals `e` at every point), and `L` ample. There is
`C ≥ 0`, depending only on `(X, L)`, such that every vector bundle `M` whose dual is `L`-regular at
`b` in the sense of §1.8 has `H^i(X, M ⊗ L^n) = 0` for all `i < e` and all `n ≤ −(b + C)`. `C`
depends neither on `M` nor on its rank.

Here Cohen–Macaulay of pure dimension `e` for Serre duality; ample `L`; `i < e` only, the top degree
being excluded.

For the proof, Serre duality (SchemeAndStackFoundations §2.20, `cm_serre_duality`) identifies
`H^i(M ⊗ L^n)` with the dual of `H^{e−i}(M^∨ ⊗ ω_X ⊗ L^{−n})`, with `e − i > 0`. The tensor rule of
§1.8 makes `M^∨ ⊗ ω_X` regular at `b + b(ω_X) + C_⊗`, where `b(ω_X)` is a regularity of the coherent
`ω_X`.

*Needs:* §1.8; SchemeAndStackFoundations §2.20.

**Checks.**

- On `ℙ²` with `L = O(1)` and `M = O`, `M^∨` is regular at `−2`, and `H⁰(O(n))`, `H¹(O(n))` vanish
  for `n ≤ −1`, as the statement requires for `C ≥ 3`. `H²(O(n)) ≠ 0` for `n ≤ −3`, so the bound
  `i < e` cannot be relaxed.
- On `ℙ¹` with `L = O(1)` and `M = O(a)`, the dual `O(−a)` is regular at `b = a − 1`, and
  `H⁰(O(a + n)) = 0` exactly for `n ≤ −a − 1 = −(b + 2)`: the constant `2` serves every `a`.
