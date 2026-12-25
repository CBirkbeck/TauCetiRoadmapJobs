### 0.33 Nonarchimedean contractive pushouts

Prove *nonarchimedean contractive pushouts*. Let `f : A → B` and `g : A → C` be contractive maps of
commutative seminormed rings with |1|≤1; no completeness, separation or ultrametric inequality is
asked of `A`, `B` or `C`. Let `P` be the separated completion of `B ⊗_A C` for the product seminorm
`|z| = inf max_i |b_i|·|c_i|` over the decompositions `z = Σ_i b_i ⊗ c_i` (AdicSpacesPartII §R0.5),
with `i(b) = b ⊗ 1` and `j(c) = 1 ⊗ c`.

- (a) `P` is a pushout in the category of complete ultrametric normed commutative rings with |1|≤1
  and contractive maps: every pair of contractive `a : B → X`, `b : C → X` into such a ring with
  `a∘f = b∘g` factors as `a = l∘i`, `b = l∘j` through exactly one contractive `l : P → X`.
- (b) A cocone `(P′, i′, j′)` of contractive maps into a complete ultrametric normed commutative ring
  is such a pushout exactly when `b ⊗ c ↦ i′(b)j′(c)` is isometric from `B ⊗_A C`, with the product
  seminorm, and has dense image.
- (c) `M(P)` is the spectrum of the ℓ¹ completed tensor product of §0.16, so the map from `M(P)` to
  the fibre product of `M(B)` and `M(C)` over `M(A)` is surjective.

For the proof, (a): in an ultrametric `X`, `|Σ_i a(b_i)b(c_i)| ≤ max_i |b_i|·|c_i|`, so the map
induced on `B ⊗_A C` is bounded by the product seminorm and extends to the separated completion;
uniqueness by density. (b): an isometry with dense image extends to an isometric isomorphism of the
completions, which identifies `P′` with `P`. (c): a multiplicative seminorm bounded by the ℓ¹
seminorm takes values at most |1|≤1 on the integers, hence is ultrametric and bounded by the product
seminorm, which is itself at most the ℓ¹ seminorm; so the two completions have the same spectrum,
and §0.16 gives the surjectivity.

*Needs:* §0.1; [0.12 Seminormed Banach rings](#012-seminormed-banach-rings); §0.16;
AdicSpacesPartII §R0.5; Mathlib `UniformSpace.Completion`, `TensorProduct`.

**Checks.**

- For `A = B = C` ultrametric, `B ⊗_A C = A` with its own seminorm, and `P` is the separated
  completion of `A`. For `A = B = C = ℤ` with the usual absolute value, `|n|_π = 1` for every `n ≠ 0`
  (write `n` as a sum of terms `±1 ⊗ 1`), so `P` is `ℤ` with the trivial absolute value, not the
  ℓ¹ pushout `ℤ` of §0.16 with the usual one: the two universal properties are taken in different
  categories.
- Density is needed in (b). For `A = B = C = K` a complete nonarchimedean field, the diagonal
  `K → K × K` (maximum norm) is isometric but not dense, and `K × K` is not a pushout: its two
  projections agree after both coprojections and differ.
