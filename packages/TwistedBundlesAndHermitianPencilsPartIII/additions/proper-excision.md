### F.2.8 Proper excision

**Proper excision.** Let `g : X′ → X` be a proper morphism of schemes and `Z ⊂ X` a closed
subscheme, with `i : Z → X`, `E = Z ×_X X′`, `i′ : E → X′` and `g_E : E → Z`. Suppose that `g`
restricts to a universal homeomorphism `g⁻¹(X ∖ Z) → X ∖ Z`, for instance an isomorphism (an
abstract blow-up square). For every `K` in `D⁺` of torsion abelian sheaves on `X_ét`, prove that the
square with corners `K`, `Rg_* g^*K`, `Ri_* i^*K` and `Ri_* Rg_E* g_E^* i^*K`, whose maps are the
adjunction units and the base-change identification `Rg_* Ri′_* i′^* g^*K = Ri_* Rg_E* g_E^* i^*K`,
is homotopy cartesian, naturally in `K` and in the square. Hence there is a long exact sequence
`⋯ → H^q(X, K) → H^q(Z, i^*K) ⊕ H^q(X′, g^*K) → H^q(E, K|_E) → H^(q+1)(X, K) → ⋯`, natural in `K`
and in the square. No noetherian, finite-presentation or invertibility hypothesis is imposed.
Route: check the square on stalks at a geometric point `x̄` of `X`. If `x̄` lies in `Z`, the map
`K → Ri_* i^*K` is a quasi-isomorphism on stalks, and so is `Rg_* g^*K → Ri_* Rg_E* g_E^* i^*K`,
since proper base change (§F.2.1) identifies both stalks with `RΓ(g⁻¹(x̄), g^*K)` on the geometric
fibre `g⁻¹(x̄)`, which lies in `E`. If `x̄` lies outside `Z`, the two corners supported on `Z` have
zero stalks, and `K_x̄ → (Rg_* g^*K)_x̄` is a quasi-isomorphism: proper base change identifies the
target with `RΓ(g⁻¹(x̄), g^*K)`, and `g⁻¹(x̄)` is universally homeomorphic to the spectrum of the
separably closed field of `x̄`, so topological invariance (§F.0.4) identifies `RΓ(g⁻¹(x̄), g^*K)`
with the complex `K_x̄`, in its own degrees: the fibre adds no higher direct images. In both cases
the square of stalks is homotopy cartesian. The case of a blow-up along a closed subscheme of
finite type is Stacks, Étale Cohomology, Lemmas 0EW5 and 0EW3. *Needs:* §§0.7, F.0.4 and F.2.1.

**Checks.**

- Over an algebraically closed field, for the normalisation `g : ℙ¹ → Y` of a nodal plane cubic,
  `Z` the node and `K = ℤ/n`, the fibre
  `E` is two points, and the sequence `0 → H⁰(Y) → H⁰(Z) ⊕ H⁰(ℙ¹) → H⁰(E) → H¹(Y) → H¹(Z) ⊕ H¹(ℙ¹) = 0`
  gives `H¹(Y; ℤ/n) ≅ ℤ/n`, the cokernel of `(a, b) ↦ (a − b, a − b)` on `(ℤ/n)²`.
- For `Z = ∅` the statement says that a proper universal homeomorphism induces isomorphisms on
  cohomology, which is topological invariance (§F.0.4).
- The hypothesis over `X ∖ Z` is needed: for `X = 𝔸¹`, `X′ = Z` the origin, `g` the inclusion and
  `K = ℤ/n` with `n > 1`, the preimage of `X ∖ Z` is empty, and a cartesian square would make
  `K → Ri_* i^*K` bijective, which fails on stalks at `1`, where they are `ℤ/n` and `0`.
