### 1.5 Fourier–Motzkin elimination

- **Elimination along a finite-dimensional factor** (`exists_nonneg_combination_projection_eq`).
  Let `A` be a real vector space, `B` a finite-dimensional real vector space and `F₁, …, Fₙ`
  linear forms on `A × B`. There are finitely many linear forms `G₁, …, Gᵣ` on `A × B`, each a
  combination of the `Fᵢ` with coefficients `≥ 0` and each vanishing on `{0} × B`, such that
  `{x | ∃ y ∈ B, ∀ i, Fᵢ (x, y) ≤ 0} = {x | ∀ j, Gⱼ (x, 0) ≤ 0}`. When `A` is a topological
  vector space and the `Fᵢ` are continuous, so are the `Gⱼ`, being combinations of them.
- Images and sums. Call a subset of a real vector space a polyhedral cone when it is
  `{z | ∀ i, Fᵢ z ≤ 0}` for finitely many linear forms `Fᵢ`. The image of a polyhedral cone of a
  finite-dimensional real space under a linear map to a finite-dimensional real space, and the
  sum of two polyhedral cones of a finite-dimensional real space, are polyhedral cones.
- The affine form. For reals `b₁, …, bₙ`, the set `{x | ∃ y ∈ B, ∀ i, Fᵢ (x, y) ≤ bᵢ}` is
  `{x | ∀ j, Gⱼ (x, 0) ≤ cⱼ}` for finitely many pairs `(Gⱼ, cⱼ)`, each a combination with
  coefficients `≥ 0` of the pairs `(Fᵢ, bᵢ)`, with every `Gⱼ` vanishing on `{0} × B`.

*Proof route.* Eliminate one coordinate of `B` at a time along a basis (`Module.finBasis`). For a
free parameter `t` along a vector `b`, keep the `Fᵢ` with `Fᵢ (0, b) = 0` and add, for each pair
with `Fᵢ (0, b) < 0 < Fⱼ (0, b)`, the form `Fⱼ (0, b) • Fᵢ - Fᵢ (0, b) • Fⱼ`, which has
coefficients `≥ 0` and vanishes at `(0, b)`: the row `Fᵢ (x + t • b) ≤ 0` is a lower bound on `t`
when `Fᵢ (0, b) < 0` and an upper bound when `Fᵢ (0, b) > 0`, and a `t` exists exactly when every
lower bound is at most every upper bound. This is two eliminations of a nonnegative parameter,
along `b` and along `-b`, each Tau Ceti's scalar step `TauCeti.exists_nonneg_mul_le_iff` applied
at each point `z` to the rows `aᵢ * t ≤ dᵢ`, where `aᵢ` is the value of the `i`-th form at
`(0, b)`, respectively at `(0, -b)`, and `dᵢ` is minus its value at `z`; it asks for no topology
on `A`. For continuous rows on a topological vector space the same step is the
explicit presentation `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`. The
forms kept at a later step are combinations of those of an earlier one, so they still vanish at
the earlier basis vectors, and at the end on `{0} × B`. Images: the image of `C` under `L` is the
projection of `{(y, x) | x ∈ C, y - L x = 0}` along the `x`-factor; sums: `C + D` is the
projection of `{(z, x, y) | x ∈ C, y ∈ D, z - x - y = 0}` along `(x, y)`, an equation being two
inequalities. The affine form is the headline for the cone
`{((x, t), y) | ∀ i, Fᵢ (x, y) - bᵢ * t ≤ 0}` of `(A × ℝ) × B`, read at `t = 1`. In finite
dimension the images and sums also follow from Tau Ceti's Minkowski–Weyl theorem for cones,
`PointedCone.fg_iff_dualFG`, with Mathlib's `Submodule.FG.map`; the headline holds for a factor
`A` of any dimension and gives the combinations explicitly.

*Needs:* Mathlib `Module.finBasis`; Tau Ceti `TauCeti.exists_nonneg_mul_le_iff`.

**Checks.**

- For `A = B = ℝ`, `F₁ (x, y) = y - x` and `F₂ (x, y) = -y`, the projection
  `{x | ∃ y, 0 ≤ y ≤ x}` is `{x ≥ 0}`; the one resultant is `F₁ + F₂ = -x`, with coefficients
  `1, 1 ≥ 0`, vanishing on `{0} × ℝ`.
- Negative control for the resultants: keeping only the rows with `Fᵢ (0, b) = 0` gives no row in
  the previous example, hence all of `ℝ`; the resultant `-x` is what cuts the projection down to
  `[0, ∞)`.
- For `B = 0` the projection is the cone itself and the `Fᵢ` serve as the `Gⱼ`; for `n = 0` both
  sides are all of `A`.
