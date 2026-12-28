### 4.28 Smoothness of Hilbert schemes at a point and lifting over henselian pairs

Prove *hilbert_smooth_at_of_lifting* and *hilbert_henselian_lifting*.

- (a) Let `S` be a Noetherian scheme, `Y → S` projective with a relatively very ample invertible
  sheaf, `H` a Hilbert scheme of `Y` over `S` (§4.14), `h ∈ H` a point over `s ∈ S` with residue
  field `k = κ(h)`, and `Z ⊆ Y_k` the subscheme it classifies. Then `H → S` is smooth at `h` if, for
  every surjection `B → A` of Artinian local `O_(S,s)`-algebras with residue field `k` whose kernel is
  killed by the maximal ideal of `B`, every closed subscheme of `Y_A` flat over `A` with fibre `Z`
  is the base change of a closed subscheme of `Y_B` flat over `B`. This lifting condition holds when
  `Z → Y_k` is a regular immersion, `Y` is flat over `S` at the points of `Z` and `H¹(Z, N) = 0`, `N`
  the normal bundle, by §4.27(a).
- (b) Let `(R, I)` be a henselian pair with `R` Noetherian, `Y` projective over `R`, and `X₀ ⊆ Y ×_R
  R/I` a closed subscheme flat over `R/I` such that the lifting condition of (a) holds at the point
  of the Hilbert scheme given by the fibre of `X₀` over every point of `Spec R/I`. Then some closed
  subscheme `X ⊆ Y` flat over `R` has `X ×_R R/I = X₀`.

The route of (a): smoothness at a point of a morphism locally of finite type over a locally
Noetherian base is the lifting property along small extensions of Artinian local rings with the
residue field fixed (Stacks, Lemma 37.12.1 (02HX), part (4)), and the points of `H` over such an `A`
reducing to `h` are the closed subschemes of `Y_A` flat over `A` with fibre `Z` (§4.14); small
extensions reach every kernel killed by the maximal ideal, by filtering it. The route of (b): `X₀`
is proper and flat over the Noetherian `R/I`, so it has finitely many Hilbert polynomials and is an
`R/I`-point of a finite union `H′` of Hilbert schemes, projective over `R`; by (a) this point lies in
the smooth locus `W` of `H′ → Spec R`, which is open, smooth and separated over `R`; it lifts to an
`R`-point of `W` (§1.31, *Stacks.henselian_essSurj*; for `W` affine, §0.14,
*henselian_smooth_lifting*), and that point is `X`. Tau Ceti has the Hilbert functor of finite locally
free closed subschemes of an affine scheme (`TauCeti/AlgebraicGeometry/Hilbert/Affine/Representability.lean`).
*Needs:* §0.14, §1.31, §4.2, §4.14, §4.27.

**Checks.**
- `X₀ = Y ×_R R/I`: the lift is `Y`. `X₀` empty: the lift is empty.
- A point of `ℙ¹_k` over `k` (`S = Spec k`): `N = k`, `H¹ = 0`, and `H = ℙ¹` is smooth at it, as (a) says.
