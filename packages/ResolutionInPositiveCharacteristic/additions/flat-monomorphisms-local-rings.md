### 0.32 Flat monomorphisms induce isomorphisms of local rings

Let `j : X → Z` be a flat monomorphism of schemes. Prove that for every `x ∈ X`, with `z = j(x)`, the
local homomorphism `𝒪_{Z,z} → 𝒪_{X,x}` is an isomorphism. Route: `Spec 𝒪_{X,x} → X` is a monomorphism,
since it factors through an affine open `V ∋ x` as the spectrum of a localization, a ring epimorphism,
followed by an open immersion. So `Spec 𝒪_{X,x} → Z` is a monomorphism; it factors through
`Spec 𝒪_{Z,z}`, so `Spec 𝒪_{X,x} → Spec 𝒪_{Z,z}` is a monomorphism. It is flat, surjective because a
flat local homomorphism of local rings is faithfully flat, and quasi-compact because its source is
affine, so it is an isomorphism (Mathlib's `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`).

*Needs:* Mathlib `AlgebraicGeometry.Flat`, `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`,
`AlgebraicGeometry.Scheme.Hom.stalkMap`.

**Checks.**
- The squaring map `𝔸¹_k → 𝔸¹_k`, `x ↦ x²`, is flat (free of rank two) and not a monomorphism; at the
  origin it gives `k[x]_{(x)} → k[x]_{(x)}`, `x ↦ x²`, which is not onto: `x = f(x²)/g(x²)` with
  `g ≠ 0` would give `x·g(x²) = f(x²)`, whose two sides have only odd and only even degrees.
- Open immersions and the spectrum of a localization of a ring are flat monomorphisms, with the
  identity on local rings.
- Flatness is needed: the closed point `Spec k → 𝔸¹_k` at the origin is a monomorphism, and
  `k[x]_{(x)} → k` is not injective.
