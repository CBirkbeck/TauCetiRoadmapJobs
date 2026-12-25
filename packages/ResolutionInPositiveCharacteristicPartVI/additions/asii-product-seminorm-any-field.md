### R0.23 the product seminorm over an arbitrary nonarchimedean field

**The product seminorm over a nonarchimedean field.** (*product-seminorm-nonarchimedean-field*)
Let `K` be a field with a nonarchimedean absolute value, possibly trivial and not necessarily
complete, and let `V`, `W` be ultrametric seminormed `K`-vector spaces with `‖av‖ = |a|·‖v‖`. On
`V ⊗_K W` let `|·|_π` be the product seminorm `|z|_π = inf max_i ‖v_i‖·‖w_i‖` over the
decompositions `z = Σ_i v_i ⊗ w_i` (R0.5; Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm`,
which is ultrametric over every commutative ring by
`TauCeti.Huber.BanachModule.isNonarchimedean_productSeminorm`). Prove:

(a) (*projection lemma*) for a subspace `E ⊆ V` and finitely many `v_1, …, v_k ∈ V` there is a
`K`-linear projection `π` of `V` onto `E` with `‖π(v_i)‖ ≤ ‖v_i‖` for every `i`;
(b) `|·|_π` is a cross seminorm: `|v ⊗ w|_π = ‖v‖·‖w‖` for all `v ∈ V`, `w ∈ W`;
(c) for isometric `K`-linear injections `f : V → V′` and `g : W → W′` into ultrametric seminormed
`K`-spaces of the same kind, `f ⊗ g` is isometric for the product seminorms;
(d) if `K` is complete (the trivial absolute value allowed) and `V`, `W` are normed, `|·|_π` is a
norm on `V ⊗_K W`.

These extend the cross norm and the injectivity of *banach-completed-tensor-field-exactness*
(R0.18) and Tau Ceti's `TauCeti.Huber.BanachModule.productSeminorm_tmul` and
`TauCeti.Huber.BanachModule.productSeminorm_eq_zero_iff`, which ask for a complete nontrivially
normed `K`.

*Proof sketch.* (a) Induction on `k`. If some `v_i ∉ E`, take a linear form `λ` vanishing on `E` and
not at that `v_i`, and `j` minimising `‖v_i‖/|λ(v_i)|` among the `i` with `λ(v_i) ≠ 0`; the map
`u ↦ u − λ(u)λ(v_j)⁻¹v_j` fixes `E`, kills `v_j` and increases no `‖v_i‖`, by the ultrametric
inequality; compose with the projection that induction gives for the other images. (b) The
inequality `≤` is `TauCeti.Huber.BanachModule.productSeminorm_tmul_le`. For `v ≠ 0` and
`v ⊗ w = Σ_i v_i ⊗ w_i` with every `‖v_i‖·‖w_i‖ < r`, project onto `Kv` by (a): `π(v_i) = c_i v` with
`|c_i|·‖v‖ ≤ ‖v_i‖`, and applying `π ⊗ id` gives `w = Σ_i c_i w_i`, so `‖v‖·‖w‖ < r`; for `‖v‖ = 0`
both sides vanish. (c) The inequality `≤` holds for contractive maps; for the converse project the
factors of a decomposition of `(f ⊗ g)(z)` onto the images by (a). (d) By (c) reduce to
finite-dimensional subspaces; over a complete `K` they have `t`-orthogonal bases for every `t < 1`
(Tau Ceti `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`), and the coefficients of `z` in
the product basis are bounded by `t⁻²·|z|_π` after weighting by the norms of the basis vectors.

*Needs:* R0.5; R0.18; Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm`,
`TauCeti.Huber.BanachModule.isNonarchimedean_productSeminorm`,
`TauCeti.Huber.BanachModule.productSeminorm_tmul_le`,
`TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`; Mathlib `TensorProduct`, `Module.Dual`.

**Checks.**

- Completeness is needed in (d). For `K = ℚ` with the `p`-adic absolute value and `V = W = ℚ_p`,
  take `a ∈ ℚ_p ∖ ℚ`: `z = a ⊗ 1 − 1 ⊗ a` is nonzero, as `1` and `a` are linearly independent over
  `ℚ`, but `z = (a − a_m) ⊗ 1 − 1 ⊗ (a − a_m)` for rationals `a_m → a`, so `|z|_π ≤ |a − a_m|_p → 0`.
- A trivially normed field. Over `𝔽_p` with the trivial absolute value and `V = W = 𝔽_p` normed by
  `‖x‖ = 2` for `x ≠ 0`, every decomposition of `1 ⊗ 1` has a nonzero term, so
  `|1 ⊗ 1|_π = 4 = ‖1‖·‖1‖`, as (b) says.
