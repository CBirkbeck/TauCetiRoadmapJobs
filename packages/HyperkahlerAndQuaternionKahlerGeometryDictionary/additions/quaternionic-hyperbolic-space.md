### 5.8 Quaternionic hyperbolic space

Fix `m ≥ 1`. Regard `ℍ^{m+1}` as a right `ℍ`-module, with the quaternionic Hermitian form
`⟨z, w⟩ = z̄₀w₀ − Σ_{l=1}^m z̄_l w_l` of signature `(1, m)`, which is right-linear in `w`, and Gram
matrix `J = diag(1, −1, …, −1)`. Let `Sp(m, 1) = {g ∈ GL_{m+1}(ℍ) | g*Jg = J}` be the group of
`ℍ`-linear maps preserving the form. Prove: `Sp(m, 1)` is a closed subgroup of `GL_{m+1}(ℍ)` stable
under `g ↦ (g*)⁻¹`, connected, with centre `{±1}`, with `K̃ = Sp(1) × Sp(m)` (block diagonal) the
fixed group of `Θ(g) = (g*)⁻¹` and its maximal compact subgroup, and `K̃ × 𝔭 → Sp(m, 1)` a
diffeomorphism (LieGroups Layer 9's matrix model, realified through `ℍ^{m+1} ≅ ℝ^{4m+4}`). With
`θ(X) = −X*` (§0.4, for `𝔰𝔭(m, 1)`), `𝔭 = {Y_v | v ∈ ℍ^m}` with `Y_v = [[0, v*], [v, 0]]`, and
`(a, A) ∈ Sp(1) × Sp(m)` acts on `𝔭` by `Y_v ↦ Y_{Ava⁻¹}`.

The **ball model.** Let `ℍ𝔹^m` be the set of lines `zℍ` in `ℍ^{m+1}` with `⟨z, z⟩ > 0`, and
`zℍ ↦ (z₁z₀⁻¹, …, z_m z₀⁻¹)` its chart, a bijection onto the open unit ball of `ℍ^m`, whose smooth
structure `ℍ𝔹^m` takes. Prove that `g·zℍ = (gz)ℍ` is a transitive action of `Sp(m, 1)` with kernel
`{±1}`, by the maps `x ↦ (Ax + b)(cx + d)⁻¹` in the chart for `g = [[d, c], [b, A]]` (`d ∈ ℍ`, `c` a
row, `b` a column, `A` an `m × m` block); that the stabilizer of `o = [1 : 0 : … : 0]` is `K̃`, with
`(a, A)` acting by `x ↦ Axa⁻¹`; and that the orbit map is an `Sp(m, 1)`-equivariant diffeomorphism
`X = Sp(m, 1)/K̃ ≅ ℍ𝔹^m` whose differential at `o` sends `dπ_1(Y_v)` to `v`. Define the Riemannian
metric `g_ℍ𝔹 = |dx|²/(1 − |x|²) + |⟨x, dx⟩|²/(1 − |x|²)²` at `x`, where `⟨x, dx⟩ = Σ_l x̄_l dx_l`.
Its own symbol marks its normalisation: on `ℂ^m ⊂ ℍ^m` it restricts to `½·g_𝔹` for the metric
`g_𝔹` of §5.7, so that complex lines have curvature `−4` where those of `g_𝔹` have `−2`. Prove that
`g_ℍ𝔹` is `Sp(m, 1)`-invariant and that the orbit map carries the Killing metric of §5.3 to
`8(m + 2)·g_ℍ𝔹`: the Killing form of `𝔰𝔭(m, 1)` is `B(X, Y) = 4(m + 2) Re tr(XY)`, and
`Re tr(Y_v²) = 2|v|²`. By §5.3 every `Sp(m, 1)`-invariant Riemannian metric on `ℍ𝔹^m` is a constant
multiple of `g_ℍ𝔹`.

**Curvature.** Prove that for `v, w ∈ ℍ^m` orthonormal for `g_ℍ𝔹` at `o` (so `|v| = |w| = 1` and
`Re(v*w) = 0`) the plane they span has sectional curvature `−1 − 3|v*w|²`. Route: by §5.3 the
Killing metric has curvature `B([Y, Z], [Y, Z])` on a Killing-orthonormal pair, and
`[Y_v, Y_w] = diag(v*w − w*v, vw* − wv*)` gives `−(1 + 3|v*w|²)/(8(m + 2))` for `Y_v, Y_w` scaled to
Killing length `1`; multiply by `8(m + 2)`. So the sectional curvature of `g_ℍ𝔹` lies in `[−4, −1]`,
equal to `−4` exactly on the planes `span(v, vq)` with `q` a unit imaginary quaternion and to `−1`
exactly on the planes `span(v, w)` with `w ⊥ vℍ`; and `Ric = −½B|𝔭 = −4(m + 2)·g_ℍ𝔹` (§5.3), the
orthonormal planes through a unit `v` being the three planes `span(v, vq)` and `4m − 4` planes
`span(v, w)` with `w ⊥ vℍ`.

**Checks.**

- `m = 1`: `|⟨x, dx⟩|² = |x|²|dx|²`, so `g_ℍ𝔹 = |dx|²/(1 − |x|²)²`, a quarter of the
  curvature-`−1` ball metric `4|dx|²/(1 − |x|²)²`: real hyperbolic `4`-space of curvature `−4`,
  as `−1 − 3|v*w|² = −4` for every orthonormal pair in `ℍ`. The Killing metric `24·g_ℍ𝔹` has
  curvature `−1/6`, matching §5.3's `SO₀(4, 1)/SO(4)` with `B = 3 tr(XY)` and curvature
  `−1/(2·3)`, through `𝔰𝔭(1, 1) ≅ 𝔰𝔬(4, 1)`; the Ricci value is `−12 = 3·(−4)`.
- `m = 2`, `v = e₁`, `w = e₂`: `v*w = 0`, curvature `−1`; `w = e₁i`: `v*w = i`, curvature `−4`;
  `Ric = −(3·4 + 4·1) = −16 = −4(2 + 2)`.
- The conformally flat metric `|dx|²/(1 − |x|²)²` is a quarter of the real hyperbolic ball metric
  for every `m`, of constant curvature `−4`; for `m ≥ 2` it has no plane of curvature `−1`, so it
  is no multiple of `g_ℍ𝔹` and not `Sp(m, 1)`-invariant. At `x ≠ 0`, `g_ℍ𝔹` gives `u = xλ` (`λ ∈ ℍ`) the
  squared length `|u|²/(1 − |x|²)²` and `u` with `⟨x, u⟩ = 0` the squared length
  `|u|²/(1 − |x|²)`, so for `m ≥ 2` it is conformal to `|dx|²` at no `x ≠ 0`.

*Needs:* §0.4, §5.2, §5.3, §5.7; LieGroups Layer 9.
