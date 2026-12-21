### 5.11 Semilinear systems over a field with finite fixed field

Let `σ` be an automorphism of a field `k` whose fixed field `{c ∈ k : σ(c) = c}` is finite, and `C_i`
(`i ∈ ι`) `σ`-semilinear endomorphisms of a finite-dimensional `k`-vector space `E`, so that
`C_i(c·v) = σ(c)·C_i(v)`. Call a subspace `W ⊆ E` *saturated* when `W = {v ∈ E : C_i(v) ∈ W for all i}`.
Prove:

- (a) for finite-dimensional `E` and `F` with `σ`-semilinear operators `C_i` on `E` and `D_i` on `F`
  (`i ∈ ι`), where the `D_i` have joint kernel `0`, the `k`-linear maps `f : E → F` with
  `f ∘ C_i = D_i ∘ f` for every `i` are finitely many;
- (b) `finite_saturated_subspaces`: the saturated subspaces of `E` are finitely many;
- (c) `exists_finite_cover_of_chains`: for `ι` finite, one finite set of subspaces of `E` contains every
  chain `S` of subspaces each of whose members is `{v : C_i(v) ∈ r(i) for all i}` for some members `r(i)`
  of `S`.

It sits beside the Frobenius-fixed vectors of §5.6, which it does not change. Route: (a) take a basis
`f_1, …, f_m` of the span of the solutions made of solutions; for a solution `f = Σ_l c_l·f_l`, the
equations `D_i ∘ f = f ∘ C_i` give `D_i(Σ_l a_l·f_l(v)) = 0` for every `i` and `v`, with
`a_l = c_l − σ⁻¹(c_l)`, so the joint kernel condition forces `a_l = 0`: the coordinates of a solution lie
in the finite fixed field. (b) Induction on `dim E`. A saturated `W` is stable (`C_i(W) ⊆ W`), and the
operators it induces on `E/W` have joint kernel `0`. Fix a maximal proper stable subspace `U` (`0` is
stable). A saturated `W ⊆ U` is saturated in `U`. Otherwise `W + U = E` by maximality, `W ∩ U` is
saturated in `U`, and `W` is the kernel of the composite `E → E/W ≅ U/(W ∩ U)`, which intertwines the `C_i`
with the operators induced on `U/(W ∩ U)`; by induction `W ∩ U` takes finitely many values, and (a)
leaves finitely many maps for each. (c) The members of a chain have distinct dimensions, so there are at
most `1 + dim E` of them. Place each member in the factor of `E^(1 + dim E)` indexed by its dimension, put
`E` in the unused factors, and record for each member and each `i` the factor holding `r(i)`; the product
is then saturated for the `σ`-semilinear operators sending `(v_0, v_1, …)` to `C_i(v_j)` placed in the
recorded factor. As `ι` is finite there are finitely many records, and (b) bounds the products for each.

*Needs:* Mathlib `LinearMap` (semilinear maps `→ₛₗ[σ]`), `FiniteDimensional`, `Module.finrank`,
`Submodule`.

**Checks.**
- Let `σ` be the Frobenius of `𝔽̄_p` acting coordinatewise on `E = 𝔽̄_p²`, with the single operator
  `C(x, y) = (x^p, y^p)`. For the line `W` spanned by `(1, a)`, `{v : C(v) ∈ W}` is the line spanned by
  `(1, a^(1/p))`, which equals `W` exactly when `a ∈ 𝔽_p`. So exactly `p + 3` subspaces are saturated:
  `0`, `E`, and the `p + 1` lines defined over `𝔽_p` (`5` for `p = 2`, `6` for `p = 3`).
- Finiteness of the fixed field is needed: with `σ = id` over an infinite field and `C = id`, every
  subspace is saturated.
- The joint kernel condition is needed in (a): with `C = 0` and `D = 0`, every linear map `E → F` is a
  solution.
- With no operators (`ι` empty), the condition reads `W = E`, so `E` is the only saturated subspace.
