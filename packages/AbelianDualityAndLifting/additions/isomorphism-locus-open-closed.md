### A1.10 The isomorphism locus of a homomorphism

Prove isomorphismLocus. Let `A, B` be abelian schemes over a scheme `S` and `f : A → B` a homomorphism,
and let `U_f ⊆ S` be the set of points `s` at which the fibre `f_s : A_s → B_s` over the residue field
`κ(s)` is an isomorphism. (1) `U_f` is open, and `f` is an isomorphism over `U_f`: its base change along
every morphism `T → S` with image in `U_f` is an isomorphism. (2) `U_f` is also closed; so over a
connected base `f` is an isomorphism as soon as one fibre `f_s` is. No Noetherian hypothesis, no
reducedness and no equality of relative dimensions is assumed. The proof of (1): the kernel `K` of `f`
is a closed subgroup scheme of `A`, proper over `S`. The quasi-finite locus of `K → S` is open (Mathlib
`AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt`), so the set `U₀` of points over which `K` is
quasi-finite, the complement of the image of its closed complement under the proper `K → S`, is open,
and `K` is finite over `U₀` (Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`).
Its algebra is a finite `O_(U₀)`-module split by the zero section, so by Nakayama's lemma the set
`U ⊆ U₀` where its fibre rank is `1` is open, and over `U` the zero section of `K` is an isomorphism;
there `f` is a proper monomorphism, hence a closed immersion (EGA IV₄, Corollaire 18.12.6, p. 182). On
the open `U′ ⊆ U` where the relative dimensions of `A` and `B` agree (A1.1), each `f_s` is a closed
immersion of smooth connected schemes of the same dimension, hence an isomorphism; conversely a point
with `f_s` an isomorphism has trivial `K_s` and equal dimensions, so it lies in `U′`, and `U′ = U_f`.
Over `U_f`, `f` is finite and of finite presentation and `A` is flat, so `f` is flat by the fibrewise
criterion (Tau Ceti `AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι`) and an isomorphism
(EGA IV₄, Corollaire 17.9.5, p. 80). The proof of (2): for `S` locally Noetherian, a specialisation
`s′ ⇝ s` with `s′ ∈ U_f` is realised by a morphism `Spec R → S` from a discrete valuation ring (Stacks,
Lemma 28.5.10, Tag 054F); over `Spec R` the inverse of `f` on the generic fibre extends to a
homomorphism (A1.8 (2)), and both composites are the identity by the uniqueness there, so `f_s` becomes
an isomorphism after a field extension and is one (Mathlib
`AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`). An open subset of
a locally Noetherian scheme that is stable under specialisation is closed: on a Noetherian affine open,
a point of its closure specialises the generic point of one of the finitely many irreducible components
of the open subset. A general base reduces to a Noetherian one by Noetherian approximation
(SchemeAndStackFoundations §0.9), `A`, `B` and `f` being of finite presentation and `U_f` the preimage of
the corresponding locus, since being an isomorphism on a fibre is insensitive to field extension. The
same locus is the set of points `s` over which the fibre of `B` lies in Tau Ceti's iso locus
`AlgebraicGeometry.Scheme.Hom.isoLocus` of the scheme morphism of `f`. `Suggested.lean` states (1) and
(2) as `AbelianScheme.isClopen_setOf_isIso_baseChange`. *Needs:* A1.1, A1.8; SchemeAndStackFoundations
§0.9; Mathlib `AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt`,
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`,
`AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι`, `AlgebraicGeometry.Scheme.Hom.isoLocus`.

**Checks.**

- For `f = id`, `U_f = S`.
- For `f = [n]` with `n ≠ ±1` on an abelian scheme of positive relative dimension, `U_f = ∅`; on the
  abelian scheme `S` of relative dimension `0`, `U_f = S` for every `n`, `n = p` included.
- On `S = Spec k ⊔ Spec k` with `A = B` an elliptic curve on the first copy and the identity scheme on
  the second, `[2]` has `U_f` the second copy: open and closed, neither empty nor `S`.
- Properness is needed for (2): multiplication by `p` on `𝔾_a` over `ℤ_(p)` is an isomorphism exactly
  on the generic fibre, an open set that is not closed.
