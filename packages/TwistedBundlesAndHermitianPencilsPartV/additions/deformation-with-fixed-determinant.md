### 4.26 Deformation with fixed determinant

Let `Z ⊂ Z′` be a closed immersion defined by a quasi-coherent ideal `I` with `I² = 0`, so that `I`
is a quasi-coherent `O_Z`-module, `E` a vector bundle of constant rank `r ≥ 1` on `Z`, and `Λ′` a line
bundle on `Z′` with an isomorphism `λ : Λ′|_Z ≅ det E`. Write `End⁰(E)` for the kernel of the trace
`End(E) → O_Z`. Let `𝔘` be a cover of `Z′` by affine opens whose pairwise and triple intersections
are affine, and suppose that the Čech group `Ȟ²(𝔘, End⁰(E) ⊗_(O_Z) I)` vanishes (when every
nonempty finite intersection of members of `𝔘` is affine, as on a separated `Z′`, this group is
`H²(Z, End⁰(E) ⊗_(O_Z) I)`, §2.2). Prove *exists_lift_with_determinant*:
there are a vector bundle `E′` on `Z′`, an isomorphism `E′|_Z ≅ E` and an isomorphism
`det E′ ≅ Λ′` whose restriction to `Z` is `λ` under the first.

Route. This is the Čech route that §4.6 follows for line bundles, with the determinant held fixed.
Over an affine open `U = Spec B′` with `B = B′/I(U)`, a finite projective `B`-module lifts to a
finite projective `B′`-module (an idempotent matrix lifts along the nilpotent ideal `I(U)`), and a
lift is unique up to an isomorphism inducing any prescribed one modulo `I(U)` (lift the map by
projectivity; it is onto by Nakayama's lemma, and its kernel, a direct summand vanishing modulo
`I(U)`, is zero). So on each `U ∈ 𝔘`, `E|_(U∩Z)` lifts to a vector bundle on `U` whose determinant
is isomorphic to `Λ′|_U` by an isomorphism restricting to `λ`. On `U ∩ V` the two lifts are
isomorphic by isomorphisms restricting to the identity, which form a torsor under
`Γ(U ∩ V, End(E) ⊗ I)` acting by `g ↦ g·(1 + a)`, with `det(g·(1 + a)) = det g·(1 + tr a)` since
`I² = 0`. The trace `End(E) ⊗ I → I` is onto (`r ≥ 1`),
also on sections over the affine `U ∩ V`, so the gluings can be chosen of determinant `1` relative
to the identifications with `Λ′`. On a triple intersection the composite of three gluings is
`1 + d` with `d` a section of `End(E) ⊗ I` and `det(1 + d) = 1 + tr d = 1`, so `d` is a Čech
2-cocycle of `End⁰(E) ⊗ I`. Its class vanishes, so `d = ∂e` for a traceless cochain `e`, and the
gluings `g·(1 − e)`, of the same determinants, satisfy the cocycle condition and define `E′`; the
local identifications of determinants glue to `det E′ ≅ Λ′`.

*Needs:* §2.2, §4.1; Mathlib `Matrix.det`, `Matrix.trace`.

**Checks.**
- Over `k[τ]/(τ²)`, for `a = (3 5; 7 −3)`, of trace `0`, `det(1 + τa) = (1 + 3τ)(1 − 3τ) − 35τ² = 1`;
  for `a = (3 5; 7 4)`, of trace `7`, `det(1 + τa) = 1 + 7τ`. So a square-zero correction keeps the
  determinant exactly when it is traceless.
- For `r = 1`, `End⁰(E) = 0`, the hypothesis always holds, and `E′ = Λ′` is the lift.
