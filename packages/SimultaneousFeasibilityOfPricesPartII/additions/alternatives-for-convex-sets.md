### 1.5 Alternatives for convex sets

- A convex set that avoids the open negative orthant is separated from it by a probability vector.
  Let `ι` be a finite nonempty type and `s ⊆ ι → ℝ` a convex set containing no `x` with `x i < 0`
  for every `i`. Then some `p : ι → ℝ` with `0 ≤ p i` for every `i` and `∑ i, p i = 1` has
  `0 ≤ ∑ i, p i * x i` for every `x ∈ s`. For `s` the range of a linear map `A`, it gives a
  probability vector `p` with `Aᵀ p = 0` whenever no `A x` has every coordinate negative (apply it
  to `x` and `-x`), one direction of Gordan's alternative of 1.4.

*Proof route.* If `s` is empty, every probability vector works. Otherwise apply
`geometric_hahn_banach_open` to the open convex set `N = {x | ∀ i, x i < 0}`, which is disjoint from
`s`: it gives a continuous linear `f` and a real `u` with `f x < u` on `N` and `u ≤ f x` on `s`. By
continuity `f ≤ u` on the closure `{x | ∀ i, x i ≤ 0}` of `N`, so `0 = f 0 ≤ u`. Put
`g i = f (Pi.single i 1)`. Each `g i ≥ 0`: if `g i < 0`, then `a = (u + 1) / g i < 0`, the point
`a • Pi.single i 1` lies in the closure, and `f` takes the value `u + 1 > u` there. So
`f x = ∑ i, g i * x i`, and `∑ i, g i > 0`, since otherwise `f = 0` and `0 = f (fun _ => -1) < u ≤ f x = 0`
for `x ∈ s`. Then `p = g / ∑ i, g i` is a probability vector with `∑ i, p i * x i = f x / ∑ i, g i ≥ 0`
on `s`.

*Needs:* Mathlib `geometric_hahn_banach_open`.

**Checks.**

- A boundary point: `s = {(-1, 0)}` in `ℝ²` gives `p = (0, 1)`, with `∑ i, p i * x i = 0`, and no
  probability vector gives a positive value there, since the sum is `-p₁ ≤ 0`.
- Convexity is needed: `{(-2, 1), (1, -2)}` avoids the open negative orthant, but `-2 p₁ + p₂ ≥ 0`
  and `p₁ - 2 p₂ ≥ 0` force `p₂ ≥ 2 p₁ ≥ 4 p₂`, so `p = 0`; its convex hull contains
  `(-1/2, -1/2)`.
- Nonemptiness of `ι` is needed: for empty `ι` the space is one point, which has every coordinate
  negative vacuously, so `s` is empty, and no `p` has `∑ i, p i = 1`.
