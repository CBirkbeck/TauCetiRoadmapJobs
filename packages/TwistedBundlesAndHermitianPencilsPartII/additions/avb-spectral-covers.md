### 4.3 Spectral covers, characteristic polynomials and a local isomorphism criterion

Let `S` be a scheme, `L` an invertible sheaf on `S` with total space `V(L) = Spec_S Sym(L^∨)`, the
linear scheme of `L^∨` (§4.1), whose `T`-points over `S` are the sections of the pulled-back sheaf
(Tau Ceti's `TauCeti.AlgebraicGeometry.totalSpaceHomIso`), `π : V(L) → S` its projection and
`t ∈ Γ(V(L), π^*L)` the tautological section. Let `d ≥ 0` and
`P = T^d + Σ_{i<d} a_i T^i` with `a_i ∈ Γ(S, L^{⊗(d−i)})`; for `q : T → S` and `v ∈ Γ(T, q^*L)` write
`P(v) = v^d + Σ_{i<d} q^*a_i · v^i ∈ Γ(T, q^*L^{⊗d})`. Prove the following.

- (a) The zero scheme `X_P ⊆ V(L)` of the section `P(t)` of `π^*L^{⊗d}` represents the functor
  `T ↦ {(q, v) : q : T → S, v ∈ Γ(T, q^*L), P(v) = 0}` on schemes over `S`; its formation commutes
  with every base change `S′ → S`; and `X_P → S` is finite locally free of rank `d`. Where `L` has a
  generator `e` on an affine open `Spec R`, write `a_i = b_i e^{d−i}` with `b_i ∈ R`; over `Spec R`,
  `X_P` is `Spec R[T]/(P_e)` for the monic `P_e = T^d + Σ_{i<d} b_i T^i`, with `t = T·e`, free over `R`
  with basis `1, T, …, T^{d−1}` (Mathlib's `AdjoinRoot.powerBasis'`). For `L = 𝒪_S` on
  `S = Spec R` this local model is Tau Ceti's zero scheme of a polynomial on the affine line,
  `Polynomial.zeroSchemeIsoAdjoinRoot`, finite over `Spec R` by
  `Polynomial.Monic.isFinite_zeroIdealSheaf` and of constant rank `d` for nontrivial `R` by
  `Polynomial.Monic.finrank_zeroIdealSheaf`.
- (b) Let `p : X → S` be finite locally free of rank `d` and `u ∈ Γ(X, p^*L)`. Multiplication by `u` is
  a homomorphism `p_*𝒪_X → p_*𝒪_X ⊗ L`; where `L` has a generator `e` and `p_*𝒪_X` a basis, the
  characteristic polynomial `T^d + Σ_{i<d} c_i T^i` of the matrix of multiplication by `u/e` gives
  `a_i = c_i e^{d−i}`, which is independent of the basis and of `e` (replacing `e` by `w·e` for a unit
  `w` multiplies `c_i` by `w^{−(d−i)}`). These glue to the *characteristic polynomial* `P_u` of `u`,
  of the form above, and `P_u(u) = 0` (Cayley–Hamilton, Mathlib's `Matrix.aeval_self_charpoly`,
  applied to the section `1`). By (a) the pair `(p, u)` gives an `S`-morphism `X → X_{P_u}`
  pulling `t` back to `u`. Its formation commutes with base change.
- (c) Let `q : Y → S` and `ν : X → Y` be morphisms with `q` and `q∘ν` finite locally free of the same
  rank `d`, `u ∈ Γ(Y, q^*L)`, `s ∈ S`, `K ⊇ κ(s)` a field and `x_1, …, x_d : Spec K → X` points over
  `s` at which the values of `ν^*u`, read after a generator of `L` at `s`, are pairwise distinct.
  Then there is an open `V ∋ s` such that `ν` is an isomorphism over `q⁻¹(V)`. The case `Y = X_{P_u}`
  with `ν` the morphism of (b) is included.

For (c), trivialise `L` near `s` by `e` and put `f = u/e`. The map `φ : q_*𝒪_Y → (q∘ν)_*𝒪_X` of
finite locally free `𝒪_S`-algebras of rank `d`, tensored with `K`, sends `1, f, …, f^{d−1}` to
elements whose values at `x_1, …, x_d` form the Vandermonde matrix of the distinct values (Mathlib's
`Matrix.det_vandermonde`), so evaluation at the `x_i` is a surjection, hence a bijection, of the
`d`-dimensional `K`-algebra `(q∘ν)_*𝒪_X ⊗ K` onto `K^d`, and `φ ⊗ K` is surjective; by faithful
flatness of `K` over `κ(s)` and Nakayama's lemma `φ` is surjective over a neighbourhood of `s`, and a
surjection of locally free modules of the same finite rank is an isomorphism. `X` and `Y` being
affine over `S`, `ν` is an isomorphism over that neighbourhood.
*Needs:* §§4.1 and 4.2; Tau Ceti `TauCeti.AlgebraicGeometry.totalSpace`,
`TauCeti.AlgebraicGeometry.totalSpaceHomIso`, `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf` (the zero scheme of a section of an
invertible sheaf), `Polynomial.zeroSchemeIsoAdjoinRoot`, `Polynomial.Monic.isFinite_zeroIdealSheaf`,
`Polynomial.Monic.finrank_zeroIdealSheaf`; Mathlib `AdjoinRoot.powerBasis'`,
`Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`.

**Checks.**
- Over `Spec k` the polynomial `T²` gives `X_{T²} = Spec k[T]/(T²)`, finite of rank 2 with a single
  point and not reduced: the zero scheme is not its reduced subscheme.
- For `X = Spec(k × k) → Spec k`, `L = 𝒪` and `u = (α, β)`, the characteristic polynomial is
  `(T − α)(T − β) = T² − (α + β)T + αβ`. For `α = β` it is `(T − α)²`, of degree 2, while the minimal
  polynomial `T − α` has degree 1: `P_u` is not the minimal polynomial.
- Scaling: if `e` is replaced by `w·e`, then `u/e` becomes `w^{−1}·u/e` and `c_i` becomes
  `w^{−(d−i)}c_i`; multiplying `c_i` by `w^{−i}` instead would not glue.
- The distinct values in (c) are needed: over `Spec k` let `Y = X = Spec k[T]/(T²)`, `u = T` and `ν`
  given by `T ↦ 0`. Both are finite locally free of rank 2 over `k`, `ν` is not an isomorphism, and
  `ν^*u = 0` takes one value at the single point.
