### 4.3 Krasner's lemma in closed-subfield form

Let `F` be a normed field (Mathlib `NormedField`: a field with an absolute value `|·|`, archimedean
or not, the trivial absolute value allowed), with the topology of its norm, `B` a field with a ring
map `B → F`, and `x ∈ F` algebraic and separable over `B`. Prove: there is `ε > 0` such that every
closed subfield `S` of `F` that contains the image of `B` and some `y` with `|y − x| < ε` contains
`x`. One `ε` serves for every such `S`. In particular this holds for every nontrivially normed field
`F` (Mathlib `NontriviallyNormedField`). Route: let `P` be the
minimal polynomial of `x` over `B` and `b, c ∈ B[X]` with `b·P′ + c·P = 1` (`P` is separable). The
Newton map `N(w) = w − b(w)·P(w)` has coefficients in the image of `B`, fixes `x`, and its derivative
`1 − b′·P − b·P′` vanishes at `x`, so `N(x + h) − x = h²·Q(h)` for a polynomial `Q` over `F`, and
`|N(w) − x| ≤ K·|w − x|²` for `|w − x| ≤ 1`, with `K` the sum of the absolute values of the
coefficients of `Q`. With `ε = 1/(2K + 2)`, which is at most `1` and has `K·ε < 1/2`, the iterates
of `N` from `y ∈ S` stay in the field `S`, each at most half as far from `x` as the one before, and
converge to `x`; `S` is closed.

The statement is made for absolute values: for a valued field of greater height it applies through a
coarsening of height one, when there is one, whose absolute value defines the same topology and so
the same closed subfields. For an ultrametric `F` it also follows from Krasner's lemma over a henselian
field (§4.1), applied over the closure of `S` in the completion of `F`, which is complete of height
at most one, hence henselian, and meets `F` in `S`, the conjugates of `x` over it being among the roots of `P`;
the form here asks nothing of `B`, of completeness or of the kind of absolute value, and gives one `ε`
for all `S`. Mathlib's Krasner lemma (`IsKrasner`, with the instance `IsKrasner.of_completeSpace`)
asks a complete, nontrivially normed, ultrametric base and bounds the distance by the other conjugates.

*Needs:* Mathlib `NormedField`, `NontriviallyNormedField`, `IsSeparable`, `minpoly`,
`Polynomial.Separable`, `IsClosed`.

**Checks.**
- Closedness is needed. For `B = ℚ`, `F = ℚ_7` and `x = √2 ∈ ℚ_7` (`3² ≡ 2` modulo `7`), the subfield
  `ℚ` contains rationals arbitrarily close to `x` and does not contain `x`; it is not closed, and its
  closure `ℚ_7` contains `x`.
- The trivial absolute value. If `|·|` is trivial, `|y − x| < ε ≤ 1` forces `y = x`, so `x ∈ S`.
- An archimedean absolute value. For `F = ℂ`, `B = ℚ` and `x = i`, the closed subfields containing `ℚ`
  are `ℝ` and `ℂ`; every real `y` has `|y − i| ≥ 1`, so for `ε ≤ 1` only `S = ℂ` qualifies, and it
  contains `i`.
