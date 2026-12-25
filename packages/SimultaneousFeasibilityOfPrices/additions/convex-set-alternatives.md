### 1.5 Alternatives for convex sets

- **Separation from the open negative orthant** (`exists_simplex_dotProduct_nonneg`). Let `ι` be a
  finite nonempty type and `s ⊆ ι → ℝ` a convex set containing no `x` with `x i < 0` for every
  `i`. Then some probability vector `p` (`0 ≤ p i` for every `i`, and `∑ i, p i = 1`) has
  `0 ≤ p ⬝ᵥ x` for every `x ∈ s`.
- **Strict separation from the closed negative orthant** (`exists_simplex_dotProduct_pos`). Let
  `ι` be a finite nonempty type and `K ⊆ ι → ℝ` a compact convex set containing no `x` with
  `x i ≤ 0` for every `i`. Then some probability vector `p` has `0 < p ⬝ᵥ x` for every `x ∈ K`.
- For a real matrix `A` with rows indexed by `ι`, apply the first headline to the range of
  `x ↦ A *ᵥ x`, at `x` and at `-x`: if no `A *ᵥ x` has every coordinate negative, some
  probability vector `p` has `Aᵀ *ᵥ p = 0`. This is one direction of Gordan's alternative of 1.4,
  and the second headline is its strict form for compact sets.

*Proof route.* First headline: if `s` is empty, any probability vector works, and one exists as
`ι` is nonempty. Otherwise the open orthant `N = {x | ∀ i, x i < 0}` is open, convex and disjoint
from `s`, and `geometric_hahn_banach_open` gives a continuous linear `f` and a real `u` with
`f < u` on `N` and `u ≤ f` on `s`. The closure of `N` is `{x | ∀ i, x i ≤ 0}`, on which `f ≤ u`
by continuity; at `0` this gives `0 ≤ u`. Put `g i = f (Pi.single i 1)`. If some `g i < 0`, then
`a = (u + 1) / g i` is negative, `a • Pi.single i 1` lies in the closed orthant, and `f` takes
the value `u + 1 > u` there; so every `g i ≥ 0`, and `f x = ∑ i, g i * x i`. If all `g i` were
`0`, then `f = 0`, so `0 < u` at the point `fun _ => -1` of `N`, against `u ≤ f x = 0` for
`x ∈ s`. Hence `∑ i, g i > 0`, and `p = g / ∑ i, g i` has `p ⬝ᵥ x = f x / ∑ i, g i ≥ 0` on `s`.
Second headline: if `K` is empty, any probability vector works. Otherwise apply
`geometric_hahn_banach_compact_closed` to `K` and the closed convex set
`Q = {x | ∀ i, x i ≤ 0}`: a continuous linear `f` and reals `u < v` with `f < u` on `K` and
`v < f` on `Q`. As `0 ∈ Q`, `v < 0`. Put `h = -f`, so `h > -u > -v > 0` on `K` and `h < -v` on
`Q`. As `Q` is closed under multiplication by positive reals, `h ≤ 0` on `Q`, and at
`-Pi.single i 1` this gives `h (Pi.single i 1) ≥ 0`; these coordinates do not all vanish, since
`h > 0` on `K`. Normalising them gives `p` with `p ⬝ᵥ x = h x / ∑ i, h (Pi.single i 1) > 0` on
`K`.

*Needs:* Mathlib `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`.

**Checks.**

- A point on the boundary: for `s = {(-1, 0)}` in `ℝ²`, the first headline gives `p = (0, 1)`,
  with `p ⬝ᵥ x = 0`; no probability vector does better, since `p ⬝ᵥ x = -p₁ ≤ 0`. The second
  headline does not apply, `(-1, 0)` having no positive coordinate.
- Convexity cannot be dropped: `{(-2, 1), (1, -2)}` contains no point with both coordinates
  negative, but `-2 p₁ + p₂ ≥ 0` and `p₁ - 2 p₂ ≥ 0` give `p₂ ≥ 2 p₁ ≥ 4 p₂`, so `p = 0`, which
  is not a probability vector; the midpoint `(-1/2, -1/2)` of the two points lies in the open
  orthant.
- `ι` must be nonempty: for empty `ι` the space `ι → ℝ` is a point, which has every coordinate
  negative vacuously, so `s` is empty; and no `p` has `∑ i, p i = 1`, the empty sum being `0`.
- The strict form, computed: the segment `K` from `(2, -1)` to `(-1, 2)` meets `x₁ ≤ 0` only at
  parameters `t ≥ 2/3` and `x₂ ≤ 0` only at `t ≤ 1/3`, so it avoids the closed orthant. For
  `p = (a, 1 - a)` the values at the ends are `3a - 1` and `2 - 3a`, so `p` is positive on `K`
  exactly when `1/3 < a < 2/3`; at `a = 1/3` the value at `(2, -1)` is `0`, so a vector with the
  property of the first headline need not be strict.
- Compactness cannot be dropped in the strict form: the convex set
  `{x | 0 < x₁} ∪ {(0, x₂) | 1 ≤ x₂}` avoids the closed orthant, but `p = (a, 1 - a)` is positive
  at `(0, 1)` only for `a < 1` and at every `(1, x₂)` only for `a = 1`; the first headline still
  gives `p = (1, 0)`.
