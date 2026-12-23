### 5.3 The flat strip for two flats

Prove `flat_strip_of_flats`: let `X` be a CAT(0) pseudometric space, `E` a finite-dimensional
real inner product space and `f, g : E → X` isometric embeddings with `x ↦ d(f x, g x)` bounded.
Then `d(f(x + z), g(y + z)) = d(f x, g y)` for all `x, y, z ∈ E`; some `o ∈ E` minimises
`y ↦ d(f 0, g y)`; and for every such `o`, with `D = d(f 0, g o)`,
`d(f x, g(o + y))² = D² + ‖x − y‖²` for all `x, y ∈ E`. So after the translation `y ↦ o + y` of
`g` the two flats are at the distances of `E × {0}` and `E × {D}` in `E × ℝ`. For `E = ℝ` this is
the conclusion of 5.2, here on a pseudometric space. (Proved here.)

Prove `flat_strip_of_flats_of_inequalities`, the same three conclusions for maps into any set `S`
with a symmetric real function `d` satisfying the triangle inequality, under hypotheses read only
at the points of the two flats: let `f, g : E → S` satisfy `d(f x, f y) = d(g x, g y) = ‖x − y‖`,
let `x ↦ d(f x, g x)` be bounded, and suppose that for all `x, x′, y, y′ ∈ E` and `t ∈ [0, 1]`

- (H1) `d(f((1 − t)x + t x′), g((1 − t)y + t y′)) ≤ (1 − t) d(f x, g y) + t d(f x′, g y′)`;
- (H2) `d(f x, g((1 − t)y + t y′))² ≤ (1 − t) d(f x, g y)² + t d(f x, g y′)² − t(1 − t) ‖y − y′‖²`;

and that (H3) `d(p, r)² + d(q, s)² ≤ d(p, q)² + d(q, r)² + d(r, s)² + d(s, p)²` for all `p, q, r, s`
in the union of the images of `f` and `g`. (Proved here.)

Route. In a CAT(0) pseudometric space the hypotheses of the second statement hold. The curves
`t ↦ f((1 − t)x + t x′)` and `t ↦ g((1 − t)y + t y′)` are geodesic segments
(`TauCeti.isGeodesicSegment_lineMap` and `TauCeti.IsGeodesicSegment.comp_isometry`), so (H1) is
Busemann convexity (2.1), (H2) is the CN inequality along a geodesic segment
(`TauCeti.IsGeodesicSegment.dist_sq_le`), and (H3) is the quadrilateral inequality (1.3, direction
⇒). For the second statement, let `B` bound `d(f x, g x)`; `d` is nonnegative, since
`d(p, p) ≤ 2 d(p, p)` and `d(p, p) ≤ 2 d(p, q)`.

- *Translation invariance.* For `t ∈ (0, 1]` put `v = z/t`. (H1) between `(f x, g y)` and
  `(f(x + v), g(y + v))` gives `d(f(x + z), g(y + z)) ≤ (1 − t) d(f x, g y) + t (B + ‖x − y‖)`,
  bounding `d(f(x + v), g(y + v))` through `g(x + v)`. Let `t → 0`, and apply the result to `−z`.
- *A nearest point.* `y ↦ d(f 0, g y)` is `1`-Lipschitz, and off the closed ball of radius `2B` it
  is at least `‖y‖ − B > B ≥ d(f 0, g 0)`. The ball is compact (`ProperSpace`), so the function
  has a minimum `o` on it (`IsCompact.exists_isMinOn`), which is a minimum on `E`.
- *The lower bound.* By translation invariance it suffices that `D² + ‖o − a‖² ≤ d(f 0, g a)²` for
  every `a`. (H2) at `f 0` along the segment from `o` to `a`, with minimality, gives
  `D² ≤ (1 − t) D² + t d(f 0, g a)² − t(1 − t) ‖o − a‖²`; divide by `t` and let `t → 0`.
- *Equality.* By translation invariance `d(f z, g(o + z)) = D` for every `z`, so (H3) at
  `f x, f y, g(o + y), g(o + x)` bounds the sum of the squares of the two diagonals
  `d(f x, g(o + y))` and `d(f y, g(o + x))` by `2D² + 2‖x − y‖²`, while each of them is at least
  `D² + ‖x − y‖²` by the lower bound.

**Checks.**

- In `ℝ²`, `f x = (x, 0)` and `g y = (y + 0.3, 0.8)` give `o = −0.3`, `D = 0.8` and
  `d(f x, g(o + y))² = 0.64 + (x − y)²`.
- The bound on `d(f x, g x)` is needed: in `ℝ²`, `f x = (x, 0)` and `g x = (0, x)` have
  `d(f z, g z) = √2 |z|`, while `d(f 0, g 0) = 0`, so translation invariance fails.
- (H1) alone is not enough: in `ℝ²` with the `ℓ∞` distance, `f x = (x, 0)` and
  `g y = (y, 1)` are isometric embeddings at distance `1`, and (H1) holds, since
  `d(f a, g b) = max(|a − b|, 1)` and `u ↦ max(|u|, 1)` is convex. Every `o` with `|o| ≤ 1`
  minimises `y ↦ d(f 0, g y)`, with `D = 1`, and at `o = 0`, `d(f 1, g 0)² = 1` is not
  `D² + 1 = 2`. (H2) fails at `x = y = 0`, `y′ = 1`, `t = 1/2`: `d(f 0, g(1/2))² = 1 > 3/4`; and
  (H3) fails at `f 0, g 1, g 2, f 1`, whose squared diagonals sum to `4 + 1 = 5` while the four
  squared sides sum to `4`.

*Needs:* 1.3 (quadrilateral inequality), 2.1; Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le`,
`TauCeti.isGeodesicSegment_lineMap`, `TauCeti.IsGeodesicSegment.comp_isometry`; Mathlib
`ProperSpace`, `IsCompact.exists_isMinOn`.
