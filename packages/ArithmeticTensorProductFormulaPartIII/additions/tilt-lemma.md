### 3.9 A tilt lemma for subadditive homogeneous functions

- **Tilt lemma** (`le_of_forall_sum_sub_le`). Let `G` be an abelian group and `f : G → ℝ`
  subadditive, `f (x + y) ≤ f x + f y`, and homogeneous for natural multiples,
  `f (n • x) = n * f x` for `n ∈ ℕ`; a sublinear function on a real vector space is the main
  case. If `x₁, …, x_m ∈ G` and `b ∈ ℝ` satisfy `∑ i, (f z - f (z - x i)) ≤ b` for every
  `z ∈ G`, then `f (x₁ + ⋯ + x_m) ≤ b`.
- For a sublinear `f` on a real vector space, the tilt `f_y z = inf_n (f (z + n • y) - n * f y)`
  used below is `lim_n n * (f (y + z / n) - f y)`, the directional derivative of `f` at `y` in
  the direction `z` (3.1).

*Proof route.* For `φ` subadditive and homogeneous for natural multiples, and `y ∈ G`, put
`φ_y z = inf_n (φ (z + n • y) - n * φ y)`. The sequence decreases in `n` by subadditivity and is
bounded below by `-φ (-z)`, so `φ_y` is finite. It is again subadditive and homogeneous for
natural multiples, `φ_y ≤ φ`, `φ_y y = φ y`, and `φ_y (z + y) = φ_y z + φ y` for every `z`; if
`φ` is additive along `w`, so is `φ_y`, with `φ_y w = φ w`. The slope premise passes to the tilt:
if `∑ i, (φ z - φ (z - x i)) ≤ b` for every `z`, evaluate it at `z + n • y`, where the terms
`n * φ y` cancel in each difference, and pass to the limit of the finite sum; so
`∑ i, (φ_y z - φ_y (z - x i)) ≤ b` for every `z`. With `u = x₁ + ⋯ + x_m`, tilt `f` along `u`,
then along `x₁`, …, `x_m` in turn. The result `g` satisfies `g ≤ f`, `g u = f u`, is additive
along `u` and every `x i`, and satisfies the slope premise with the same `b`. At `z = u`,
`g u - g (u - x i) = g (x i)`, so `∑ i, g (x i) ≤ b`, and additivity along the `x i` (with
`g 0 = 0`) gives `g u = ∑ i, g (x i)`. Hence `f u = g u ≤ b`. The differences of `f` do not
bound those of `g` term by term, so the premise must be carried through each tilt.

*Needs:* 3.1.

**Checks.**

- On `ℤ` with `f = |·|`: `x₁ = x₂ = 1` gives `∑ i, (|z| - |z - 1|) ≤ 2`, and `f 2 = 2`, with
  equality; `x₁ = 1`, `x₂ = -1` gives largest sum `0`, and `f 0 = 0`.
- *The lemma is sharp.* On `ℝ²` with the Euclidean norm, `x₁ = e₁` and `x₂ = e₂`: the premise
  holds with `b = √2`, since `‖z‖ - ‖z - e‖ ≤ ⟪e, z⟫ / ‖z‖` for `z ≠ 0` by convexity and the sum
  is `-2` at `z = 0`, and `f (e₁ + e₂) = √2`.
- *The premise passes to the tilt, not the differences.* In the same example the tilt along
  `u = (1, 1)` is the linear `g z = (z₁ + z₂) / √2`, which the later tilts leave unchanged, and
  `g e₁ + g e₂ = √2 ≤ b`; but `f u - f (u - e₁) = √2 - 1 ≈ 0.414214` is less than
  `g e₁ = 1/√2 ≈ 0.707107`.
- `m = 0`: the premise reads `0 ≤ b` and the conclusion `f 0 = 0 ≤ b`, since `f 0 = f (0 • 0) = 0`.
