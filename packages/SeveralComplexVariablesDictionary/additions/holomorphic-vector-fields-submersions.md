### C-1.6 Holomorphic vector fields and holomorphic submersions of complex spaces

On a finite-dimensional complex manifold `Y`, a Mathlib manifold modelled on `𝓘(ℂ, E)` with `E` a
finite-dimensional complex normed space, define a *holomorphic vector field* as a section `V` of the
tangent bundle (whose fibres `TangentSpace 𝓘(ℂ, E) y = E` are the holomorphic tangent spaces) that is
holomorphic as a map from `Y` to the total space. With Mathlib's
`VectorField.mlieBracket`, so that `[V, W] f = V(W f) − W(V f)`, they form a complex Lie algebra
`𝔛_𝒪(Y)`; give it the compact-open topology of maps from `Y` to the tangent bundle, which in charts is
locally uniform convergence of the components. On a reduced complex space `Y` of §C-1.1 (its stalks
are reduced rings, so that its sections are continuous functions), define a holomorphic vector field
as a `ℂ`-linear derivation `V : O_Y → O_Y` of the structure sheaf, `V(fg) = f V(g) + g V(f)` on local
sections, with the bracket of derivations, and give the Lie algebra `𝔛_𝒪(Y)` of these the coarsest
topology for which `V ↦ V(f)` is continuous into the sections over `U` with locally uniform
convergence, for every open `U ⊆ Y` and every `f ∈ O_Y(U)`. (Kusakabe, *Oka properties of complements
of holomorphically convex sets*, Ann. of Math. 199 (2024), arXiv:2005.08247v2, §1, the paragraph after
Theorem 1.2, and Forstnerič–Kutzschebauch, *The first thirty years of Andersén–Lempert theory*, Anal.
Math. 48 (2022), arXiv:2111.08802v2, §1, use these Lie algebras and this topology.)

Define a holomorphic map `π : Y → B` of reduced complex spaces to be a *holomorphic submersion* when
every point of `Y` has an open neighbourhood `U` such that `π(U)` is open in `B` and there is an
isomorphism of complex spaces from `U` onto `π(U) × D` over `π(U)`, for some open `D ⊆ ℂᵏ`, the product
being the fibre product of §C-1.1 over the point. A holomorphic vector field `V` on `Y` is *vertical*
for `π` when it annihilates `π^*O_B`: `V(f ∘ π) = 0` for every local section `f` of `O_B`. (Kusakabe,
Definition 2.1, the paragraph after Definition 2.2 and Definition 3.1, uses holomorphic submersions
between complex spaces and states their Oka property and fibred density property.) Prove:

- on a finite-dimensional complex manifold `Y`, sending a holomorphic section `V` of the tangent
  bundle to the derivation `f ↦ df(V)` of Tau Ceti's `TauCeti.holomorphicStructureSheaf` is a
  bijection onto the `ℂ`-linear derivations of `O_Y`, which carries `VectorField.mlieBracket` to the
  bracket of derivations and is a homeomorphism for the two topologies above;
- on a finite-dimensional complex manifold the bracket is jointly continuous for the compact-open
  topology, by the Cauchy estimates in charts, so `𝔛_𝒪(Y)` is a topological Lie algebra; on a reduced
  complex space the vertical fields of a holomorphic submersion form a Lie subalgebra of `𝔛_𝒪(Y)`
  that is closed, as the intersection of the kernels of the continuous maps `V ↦ V(f ∘ π)`;
- for finite-dimensional complex manifolds `Y` and `B`, `π` is a holomorphic submersion exactly when
  it is a submersion in the sense of Mathlib's `Manifold.IsSubmersion` for the complex models, that
  is, when its complex differential is surjective at every point: the forward direction
  differentiates the local product, and the converse is the holomorphic implicit function theorem of
  ComplexKahlerGeometry §1.2.

*Needs:* §C-1.1 (`ComplexAnalyticSpace`, reduced spaces, open subspaces and fibre products);
ComplexKahlerGeometry §1.2 (holomorphic implicit maps); Mathlib `VectorField.mlieBracket`,
`ContinuousMap.compactOpen`, `Manifold.IsSubmersion`; Tau Ceti `TauCeti.holomorphicStructureSheaf`.

**Checks.**

- On `ℂ`, `[∂_z, z ∂_z] = ∂_z`, `[z ∂_z, z² ∂_z] = z² ∂_z` and `[∂_z, z² ∂_z] = 2z ∂_z`, so `∂_z`,
  `z ∂_z` and `z² ∂_z` span a copy of `𝔰𝔩₂`; the opposite sign convention for the bracket would give
  `[∂_z, z ∂_z] = −∂_z`.
- The projection `(z₁, z₂) ↦ z₂` of `ℂ²` is a holomorphic submersion, with vertical fields the
  `f(z₁, z₂) ∂_{z₁}`; the map `z ↦ z²` of `ℂ` is not a submersion at `0`, where its differential
  vanishes, and no neighbourhood of `0` is a product over its image, the fibres near `0` having two
  points and the fibre over `0` one.
- On the reduced cusp `{y² = x³}` the field `2x ∂_x + 3y ∂_y` of `ℂ²` sends `y² − x³` to
  `6(y² − x³)`, so it preserves the ideal and induces a derivation of the structure sheaf of the
  cusp, vanishing at the singular point; the field `∂_x` sends `y² − x³` to `−3x²`, outside the ideal,
  and induces no derivation.
- Finite dimension cannot be dropped from the first bullet: on the Banach space `c₀` of null
  sequences, whose dual is `ℓ¹`, the element `v = (1, 1, 1, …)` of `ℓ^∞ = (ℓ¹)*` gives the derivation
  `f ↦ (x ↦ v(Df(x)))` of the holomorphic functions, which is `f ↦ df(V)` for no vector field `V`: on
  a continuous linear `f = ℓ` it would give `v(ℓ) = ℓ(V(x))` for every `ℓ ∈ ℓ¹`, so `v` would be the
  image in `ℓ^∞` of `V(x) ∈ c₀`, which `(1, 1, 1, …)` is not.
