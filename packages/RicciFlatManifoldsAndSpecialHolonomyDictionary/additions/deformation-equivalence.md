### 1.5 Families of compact complex manifolds and deformation equivalence

A *family of compact complex manifolds* over a connected complex manifold B is a proper surjective
holomorphic submersion `π : 𝒳 → B` from a complex manifold 𝒳 (Mathlib `IsProperMap`); its fibres
`X_b = π⁻¹(b)` are compact complex submanifolds of 𝒳, as regular holomorphic zero sets (1.2), of
complex dimension `dim 𝒳 − dim B`. Compact complex manifolds X and X′ are *deformation equivalent*
when there are a finite chain `X = X₀, X₁, …, X_k = X′` of compact complex manifolds and families
`π_i : 𝒳_i → B_i`, i = 1, …, k, over connected complex manifolds, with `X_(i−1)` and `X_i` each
biholomorphic to a fibre of `π_i`. The fibres need not be projective or Kähler. Prove:

- Deformation equivalence is an equivalence relation on compact complex manifolds, and
  biholomorphic manifolds are deformation equivalent: the product `X × B → B` with any connected B
  is a family, a chain read backwards is a chain, and two chains concatenate.
- Any two fibres of a family are diffeomorphic: the underlying smooth map of π is a proper surjective
  submersion onto the connected manifold B, hence a locally trivial fibre bundle with model fibre
  one of its fibres, by Ehresmann's fibration theorem (SmoothBundlesConnections B1.5). So
  deformation equivalent manifolds are diffeomorphic, and have the same complex dimension and the
  same Betti numbers.

**Checks.**

- Elliptic curves: `ℤ²` acts freely and properly on `ℂ × ℍ`, ℍ the upper half-plane, by
  `(m, n)·(z, τ) = (z + m + nτ, τ)`, and the quotient `𝒳 → ℍ` is a family whose fibre over τ is the
  complex torus `ℂ/(ℤ + τℤ)`. Any two complex tori of dimension one are therefore deformation
  equivalent, although `ℂ/(ℤ + iℤ)` and `ℂ/(ℤ + e^(2πi/3)ℤ)` are not biholomorphic (their
  automorphism groups fixing 0 have orders 4 and 6).
- The projective line and an elliptic curve are compact complex curves that are not deformation
  equivalent: their first Betti numbers are 0 and 2, so they are not diffeomorphic.
- Properness cannot be dropped from the definition of a family: the projection
  `ℂ² ∖ {0} → ℂ`, `(z, w) ↦ z`, is a surjective holomorphic submersion onto a connected base whose
  fibre over 0 is `ℂ ∖ {0}` and over every other point ℂ, which are not diffeomorphic.

*Needs:* 1.2 (holomorphic submanifolds as regular holomorphic zero sets); SmoothBundlesConnections
B1.5 (Ehresmann's fibration theorem for proper surjective submersions onto a connected base);
Mathlib `IsProperMap`.
