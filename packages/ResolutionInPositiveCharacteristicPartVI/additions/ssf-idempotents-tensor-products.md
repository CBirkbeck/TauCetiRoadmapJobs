### 0.32 Idempotents of tensor products over a field and geometric connectedness

For a field `K` and a commutative `K`-algebra `S`, let `S_s` be the set of elements of `S`
separable over `K`, that is algebraic over `K` with separable minimal polynomial. Prove
*separable_elements_subalgebra*: `S_s` is a `K`-subalgebra of `S`. Prove
*idempotent_mem_separable_tensor*: for every commutative `K`-algebra `T`, every idempotent of
`S ⊗_K T` lies in the image of `S_s ⊗_K T`. Prove *geometrically_connected_of_separably_closed*: if
`S ≠ 0` and `S_s = K` (`K` is separably closed in `S`), the idempotents of `S ⊗_K T` are the `1 ⊗ t`,
`t` an idempotent of `T`, and the morphism `Spec S → Spec K` is geometrically connected (Mathlib
`AlgebraicGeometry.GeometricallyConnected`; Stacks, Definition 10.48.3 (037T)), that is,
`S ⊗_K Ω` is nonzero with no idempotent but `0` and `1` for every field `Ω ⊇ K`. These hold in
every characteristic.

The routes: for separable `x` and `y`, `K[x, y]` is a quotient of the étale `K[x] ⊗_K K[y]`, which
gives the subalgebra. For the third statement, first let `L/K` be finite Galois: the conjugates of an
idempotent of `S ⊗_K L` generate a Galois-stable `L`-subalgebra spanned by orthogonal idempotents,
which descends to an étale `K`-subalgebra of `S`, inside `S_s = K`, so the idempotent is `0` or `1`.
For `κ/K` finite, an idempotent of `S ⊗_K κ` equals its `q`-th power for `q` a power of the
characteristic exponent, which lies in `S ⊗_K κ′`, `κ′` the separable closure of `K` in `κ`, inside
some finite Galois `L`. For a field `Ω ⊇ K`, an idempotent `e` of `S ⊗_K Ω` lies in `S ⊗_K R` for a
finitely generated `K`-algebra `R ⊆ Ω`, a domain; `Spec(S ⊗_K R) → Spec R` is open (Mathlib
`PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`), and were `e ≠ 0, 1`, the images
of `D(e)` and `D(1 − e)`, nonempty and open in the irreducible `Spec R`, would share a closed point
`m` (`R` is a Jacobson ring, Mathlib `IsJacobsonRing`), making `e` nontrivial in `S ⊗_K R/m` with
`R/m` finite over `K`. So `S` is geometrically connected; `Spec(S ⊗_K T) → Spec T` is open and
onto with connected fibres, so its clopen subsets are preimages, which gives the idempotents. For the
second statement, an idempotent lies in `S′ ⊗_K T` for a finitely generated subalgebra `S′`, whose
separable elements form a finite product of finite separable field extensions `K_i` of `K`; `S′` is
the product of algebras `S′_i ≠ 0` with `K_i` separably closed in them, and `S′ ⊗_K T` is the
product of the `S′_i ⊗_(K_i) (K_i ⊗_K T)`, to which the third statement applies.

*Needs:* Mathlib `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`,
`IsJacobsonRing`, `Algebra.Etale`, `IsGalois`, `TensorProduct`, `IsIdempotentElem`,
`AlgebraicGeometry.GeometricallyConnected`.

**Checks.**
- Separable closedness is needed. For `K = ℚ` and `S = T = ℚ(i)`, `e = (1 ⊗ 1 − i ⊗ i)/2`
  satisfies `e² = (1 ⊗ 1 − 2 i ⊗ i + 1 ⊗ 1)/4 = e` and is not of the form `1 ⊗ t`; it lies in
  `S_s ⊗ T`, as `S_s = S`.
- Nilpotents and inseparable elements are invisible. For `S = K[x]/(x²)`, and for `K = 𝔽_p(t)` and
  `S = K(t^(1/p))`, `S_s = K` and `S` is geometrically connected; in the second case
  `S ⊗_K S ≅ S[X]/((X − t^(1/p))^p)` is local.
- `S ≠ 0` is needed. For `S = 0`, `S ⊗_K T = 0` has the single idempotent `0 = 1 ⊗ 0`, but
  `Spec 0` is empty, and the empty space is not connected.
- Comparisons: Stacks, Lemmas 10.48.2 (037S) (geometric connectedness is tested on finite separable
  extensions) and 10.48.6 (037W) (a geometrically connected algebra induces a bijection on
  idempotents); Tau Ceti `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one` is the case of an
  algebraically closed `K`.
