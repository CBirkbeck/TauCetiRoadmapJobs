### 6.16 Connected Néron localization over an open of a curve over a finite field

Let `B` be a smooth projective geometrically connected curve over a finite field with function field
`K`, `U ⊆ B` a dense open subscheme, `A` an abelian variety over `K`, `M/U` its marked Néron model (1.2,
1.9), `G = M⁰` its open identity model (2.1), `Φ_v` the component group of the fibre of `M` at a closed
point `v` of `U` (2.2), and `j : Spec K → U` the generic point; `H¹` is étale cohomology of the sheaves of
points, `K_v` the completion of `K` at a place `v`, and `Ш(A/K)` the group of classes of `H¹(K, A)` trivial
in `H¹(K_v, A)` at every place of `K`, the places being the closed points of `B`. Prove, as 6.4b does over a
number ring:

- (a) the image of `H¹(U, G) → H¹(K, A)` is `L_U(A)`, the group of classes trivial in `H¹(K_v, A)` for every
  closed point `v` of `U`;
- (b) the kernel of `H¹(U, G) → H¹(K, A)` is the cokernel of `A(K) → ⊕_v Φ_v(κ(v))`, so that
  `0 → G(U) → A(K) → ⊕_v Φ_v(κ(v)) → H¹(U, G) → L_U(A) → 0` is exact;
- (c) `Ш(A/K)` is the subgroup of `L_U(A)` of classes trivial in `H¹(K_v, A)` for every closed point `v` of
  `B` outside `U`;
- (d) if `A` extends to an abelian scheme over `U`, that abelian scheme is `M` (1.8), `M = G`, every `Φ_v`
  is `0`, and `H¹(U, G) → H¹(K, A)` is injective and maps the classes trivial in `H¹(K_v, A)` for every
  `v ∉ U` bijectively onto `Ш(A/K)`.

By the Néron mapping property `M = j_*A` on the étale site of `U`. The localization description over a
Dedekind scheme of finite type over `ℤ` (Layer 6, its section of that title), applied to `U`, gives that
`H¹(U, M) → H¹(K, A)` is injective and maps the classes trivial at every `Spec κ(v)`, `v ∈ U`, bijectively
onto `L_U(A)`; a class is trivial at `Spec κ(v)` if and only if its restriction to `Spec O^h_v` is `0` (the
cohomology of henselian local rings with arbitrary coefficients, SchemeAndStackFoundations Layer 2).
`H¹(O^h_v, G) = 0`: a `G`-torsor over the henselian `O^h_v` is an algebraic space
(SchemeAndStackFoundations §1.15), smooth over `O^h_v`; its closed fibre is a torsor under the smooth
connected `G_v` over the finite field `κ(v)` and has a rational point by Lang's theorem
(ReductiveGroupsPartII §RG2.3.7; AbelianSchemesAndArithmeticModuliPartII §F5.1 for an abelian variety), and
the point lifts (SchemeAndStackFoundations §0.14). The component sequence `0 → G → M → ⊕_v (i_v)_*Φ_v → 0`,
built over `U` as 6.4b builds it over a number ring (`G` is an open subgroup scheme of `M`, 2.1, and the
quotient is supported at the finitely many `v` with `Φ_v ≠ 0`), gives the kernel of `H¹(U, G) → H¹(U, M)`
as the cokernel of `M(U) = A(K) → ⊕_v Φ_v(κ(v))` and the exactness of
`H¹(U, G) → H¹(U, M) → ⊕_v H¹(κ(v), Φ_v)`; over `O^h_v`, with `H¹(O^h_v, G) = 0`, it gives that
`H¹(O^h_v, M) → H¹(κ(v), Φ_v)` is injective. So a class of `H¹(U, M)` is trivial at every `Spec κ(v)` if and
only if its image in `⊕_v H¹(κ(v), Φ_v)` is `0`, if and only if it comes from `H¹(U, G)`: (a) and (b). (c)
unwinds the definition of `Ш(A/K)`; (d) is (a)–(c) with every `Φ_v = 0` (1.10 for the restriction to `U`).
Sources: for `U = B`, Milne, *Arithmetic Duality Theorems*, III, Proposition 9.2, p. 295, with its proof,
pp. 295–296; for an abelian scheme over an open subscheme (clause (d)), II, Lemma 5.5 and (5.5.1),
pp. 201–202; the local component
calculation, I, Proposition 3.8, p. 46. *Needs:* 1.2, 1.8, 1.9, 1.10, 2.1, 2.2 and 6.4b; Layer 6 (its
section on the localization description over a Dedekind scheme of finite type over `ℤ`);
ReductiveGroupsPartII §RG2.3.7; AbelianSchemesAndArithmeticModuliPartII §F5.1; SchemeAndStackFoundations
§§0.14 and 1.15; SchemeAndStackFoundations Layer 2 (its section on cohomology of henselian local rings
with arbitrary coefficients).

**Checks.**

- For `U = B = ℙ¹_k` and the constant `A = E₀ ⊗ K` of an elliptic curve `E₀` over `k`, `M = E₀ × B` is an
  abelian scheme, every `Φ_v` is `0`, and `H¹(B, G) ≅ Ш(A/K) = 0`. For `A = 0` every group is `0`.
- The identity component is needed in (b): with `M` in place of `G`, `H¹(U, M) → H¹(K, A)` is injective
  (`M = j_*A`), so the cokernel of `A(K) → ⊕_v Φ_v(κ(v))` appears only for `G`.
- The restriction in (d) to classes trivial outside `U` is needed: for `K = 𝔽_3(T)`, `U = ℙ¹ ∖ {0, ∞}` and
  the constant `A = E₀ ⊗ K` with `E₀ : y² = x³ − x`, the point `(0, 0)` spans a constant subgroup
  `H ≅ ℤ/2 ≅ μ₂`, and the `H`-torsor `z² = T` over `U` pushed into `G = E₀ × U` is a class of `H¹(U, G)` whose
  image in `H¹(K_0, A)`, `K_0 = 𝔽_3((T))` with ring of integers `O_0 = 𝔽_3[[T]]`, is not `0`: the Kummer
  class of `T` has odd valuation, while the classes coming from `(E₀/H)(K_0) = (E₀/H)(O_0)` are unramified,
  `E₀ → E₀/H` being finite étale. So the image of `H¹(U, G)` is `L_U(A)`, larger than `Ш(A/K) = 0`.
