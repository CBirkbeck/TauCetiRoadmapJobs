### 4.10 Multiplication by an invertible integer on a connected commutative group scheme

For a commutative group scheme `G` over `k` and an integer `n`, write `[n] : G → G` for
multiplication by `n`, the integer `n` of the endomorphism ring of `G` among commutative group
schemes over `k`, and let `n` be invertible in `k`. For `G` locally of finite type and connected,
prove `surjective_zsmul_id`: `[n]` is surjective; such a `G` is its own identity component, so it is
of finite type and geometrically connected (4.6). For `G` smooth over `k`, connected or not, prove
`etale_zsmul_id`: `[n]` is étale. For `G` locally of finite type and connected and `k`
algebraically closed, the group `G(k)` of `k`-points is `n`-divisible: every `k`-point of `G` is the
image under `[n]` of a `k`-point.

Route. On a smooth commutative group `H` over an algebraically closed field, the differential of
`[n]` at the unit is multiplication by `n` on the tangent space, which is invertible, so `[n]` is
étale at the unit; it is étale at every rational point `a`, since `[n]` composed with the
translation by `a` is the translation by `na` composed with `[n]`; and it is étale everywhere, the
locus where it is not étale being closed and every nonempty closed subset of `H` containing a
rational point. For `G` smooth, apply this to `G_k̄` for an algebraic closure `k̄` of `k`:
étaleness descends along the faithfully flat `Spec k̄ → Spec k`, which gives `etale_zsmul_id`.
Surjectivity may be checked after extension to `k̄`, since `G_k̄ → G` is surjective and commutes
with `[n]`, and `G_k̄` is connected (4.6). Over the perfect field `k̄`, `H = (G_k̄)_red` is a smooth
closed subgroup scheme with the same underlying space (`exists_reduced_subgroup`, 4.5), commutative
and connected, and `[n]` restricts to it. There `[n]` is étale, so its image is open, and a
homomorphism with open image onto a connected group scheme locally of finite type over an
algebraically closed field is surjective (Tau Ceti `TauCeti.GroupScheme.surjective_of_isOpen_range`).
As `H` and `G_k̄` have the same points, `[n]` is surjective on `G_k̄`. For `k` algebraically closed,
the fibre of the surjective `[n]` over a `k`-point is a nonempty `k`-scheme locally of finite type,
which has a `k`-point by Hilbert's Nullstellensatz. *Needs:* 4.5, 4.6; Tau Ceti
`TauCeti.GroupScheme.surjective_of_isOpen_range`, `CategoryTheory.CommGrp.instPreadditive`; Mathlib
`CommGrp`, `Surjective`, `Etale`, `Smooth`, `LocallyOfFiniteType`.

**Checks.**

- The invertibility of `n` is needed: in characteristic `p`, `[p]` is zero on `𝔾_a`, so it is not
  surjective.
- Connectedness is needed for surjectivity and not for étaleness: over a field of characteristic
  `≠ 2`, `[2]` on the constant group `ℤ/2` sends both points to the unit, so it is not surjective,
  while it maps each of the two copies of `Spec k` isomorphically onto the unit and is étale.
- Étaleness needs `n` invertible, not only surjectivity: in characteristic `p`, `[p]` on `𝔾_m` is a
  surjective homeomorphism and not étale, its differential being `0`, while `[n]` on `𝔾_m` is étale
  for `n` invertible, with kernel `μ_n`.
- Divisibility of points needs `k` algebraically closed: over `ℝ`, `[2]` on `𝔾_m` is surjective as a
  morphism, while `ℝ^×/(ℝ^×)²` has order `2`, `−1` not being a square.
- The group need not be reduced: on `μ_p` over `𝔽_p`, `[p + 1]` is the identity, since `t^p = 1`
  there, and for `n` prime to `p`, `[n]` is an automorphism of `μ_p`, while `H = (μ_p)_red` is the
  trivial group, on which `[n]` is surjective.
