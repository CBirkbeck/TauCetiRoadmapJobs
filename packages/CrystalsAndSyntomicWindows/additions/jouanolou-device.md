### 4.27 Jouanolou's device: affine torsors under vector bundles

Let `X` be a scheme with invertible sheaves `L_0, …, L_m` and global sections `s_j ∈ Γ(X, L_j)` such
that every non-vanishing locus `X_{s_j}` is affine and the `X_{s_j}` cover `X`. This holds for a
quasi-compact scheme with an ample invertible sheaf `L`, with the `L_j` powers of `L`, and so for a
scheme quasi-projective over an affine scheme. Put `E = L_0 ⊕ ⋯ ⊕ L_m`, let `s : O_X → E` be the map
with components `s_j`, and let `F` be its cokernel. Prove *jouanolou_device*:

- `F` is finite locally free of rank `m`: over `X_{s_j}`, `s` is split by the projection to `L_j`
  followed by the inverse of `s_j : O → L_j`;
- the functor on `X`-schemes sending `T` to the set of `O_T`-linear maps `λ : E_T → O_T` with
  `λ ∘ s_T = 1` is represented by the closed subscheme `X̃` of the relative spectrum `Spec_X(Sym E)` cut
  out by `s = 1`, and `π : X̃ → X` is a torsor under the vector group whose points over `T` are the
  linear maps `F_T → O_T`: two such `λ` differ by a map vanishing on the image of `s`;
- over `X_{s_j}`, on an open subset where every `L_i` is trivial, `π` is isomorphic to the projection
  `U × 𝔸^m → U`, the condition `λ ∘ s = 1` determining the component of `λ` on `L_j` from the others;
  so `π` is affine, smooth and surjective;
- `X̃` is affine;
- every morphism `g : T → X` from an affine scheme `T` lifts to `X̃`.

Route. With `λ_j` the component of the universal `λ` on `L_j`, the functions `f_j = λ_j(s_j)` on `X̃`
sum to `1`. Where `f_j` is invertible, `s_j` does not vanish, so the basic open set of `f_j` lies in
`π⁻¹(X_{s_j})`, which is affine because `π` is affine and `X_{s_j}` is affine; it is a basic open set
of that affine scheme, hence affine, and `X̃` is affine by Mathlib's
`AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen`. For a morphism
`g` from an affine scheme, `g^*X̃` is a torsor under the vector group of the finite locally free
sheaf `g^*F^∨`, trivial on an open cover; its class lies in the first cohomology of the quasi-coherent
sheaf `g^*F^∨` on the affine scheme `T`, and is trivial exactly when the torsor has a section (§2.3, the
class of a torsor in the first cohomology); that cohomology vanishes (§2.6, the vanishing of the higher
cohomology of a quasi-coherent module on an affine scheme), so it has a section. The device
is Jouanolou's (Jouanolou 1973, *Une suite exacte de Mayer–Vietoris en K-théorie algébrique*, LNM 341,
Lemme 1.5); the form for a family of sections with affine non-vanishing loci is Thomason's (Asok 2009,
*The Jouanolou–Thomason homotopy lemma*, Proposition 4.3 and Remark 4.4).

*Needs:* §0.1, §0.2, §2.3, §2.6; Mathlib `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen`,
`AlgebraicGeometry.IsAffineOpen`.

**Checks.**
- `X = Spec A`, `m = 0`, `L_0 = O`, `s_0 = 1`: `F = 0` and `X̃ = X`.
- `X = ℙ^m_A`, `L_j = O(1)`, `s_j = x_j`: `X̃` is the scheme of pairs `(x, λ)` with `Σ_j λ_j x_j = 1`,
  the complement of the incidence divisor in `ℙ^m_A × (ℙ^m_A)^∨`, with fibres `𝔸^m` over `ℙ^m_A`.
- The covering condition is needed: on `X = ℙ¹_A` with the single section `x_0` of `O(1)`, the condition
  `λ(x_0) = 1` has solutions only where `x_0` does not vanish, so `π` is the inclusion of `𝔸¹_A`, which is
  not onto for `A ≠ 0`.
