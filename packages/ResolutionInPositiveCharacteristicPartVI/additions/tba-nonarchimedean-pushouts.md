### 0.33 Nonarchimedean contractive pushouts

Prove *nonarchimedean contractive pushouts*. Let `f : A → B` and `g : A → C` be contractive maps of
commutative seminormed rings with |1|≤1; no completeness, separation or ultrametric inequality is
asked of `A`, `B` or `C`. The product seminorm `|z| = inf max_i |b_i|·|c_i|` over the decompositions
`z = Σ_i b_i ⊗ c_i` (AdicSpacesPartII §R0.5; over the commutative ring `A`, Tau Ceti's
`TauCeti.Huber.BanachModule.productSeminorm`) is submultiplicative on `B ⊗_A C`, with |1 ⊗ 1|≤1, so
that `B ⊗_A C` is a seminormed commutative ring with |1|≤1 (§0.12). Let `P` be its separated
completion, with `i(b) = b ⊗ 1` and `j(c) = 1 ⊗ c`.

- (a) `P` is a pushout in the category of complete ultrametric normed commutative rings with |1|≤1
  and contractive maps: every pair of contractive `a : B → X`, `b : C → X` into such a ring with
  `a∘f = b∘g` factors as `a = l∘i`, `b = l∘j` through exactly one contractive `l : P → X`.
- (b) A cocone `(P′, i′, j′)` of contractive maps into a complete ultrametric normed commutative ring
  is such a pushout exactly when `b ⊗ c ↦ i′(b)j′(c)` is isometric from `B ⊗_A C`, with the product
  seminorm, and has dense image.
- (c) Every point of `M(P)` is ultrametric, and the map from `M(P)` to the fibre product over `M(A)`
  of the subsets of ultrametric points of `M(B)` and of `M(C)` is surjective. If moreover |n·1|≤1
  for every integer `n` in `B` (or in `C`), for instance when `B` is ultrametric, restriction to
  `B ⊗_A C` identifies `M(P)` with the spectrum of the ℓ¹ completed tensor product of §0.16, and the
  map from `M(P)` to the fibre product of `M(B)` and `M(C)` over `M(A)` is surjective.

For the proof, submultiplicativity: for a second tensor `w = Σ_k b′_k ⊗ c′_k`, the product
`zw = Σ_(i,k) b_i b′_k ⊗ c_i c′_k` has terms with `|b_i b′_k|·|c_i c′_k| ≤ |b_i|·|c_i|·|b′_k|·|c′_k|`.
(a): in an ultrametric `X`, `|Σ_i a(b_i)b(c_i)| ≤ max_i |b_i|·|c_i|`, so the map induced on
`B ⊗_A C` is bounded by the product seminorm and extends to the separated completion; uniqueness by
density. (b): an isometry with dense image extends to an isometric isomorphism of the completions,
which identifies `P′` with `P`. (c): a point `x` of `M(P)` has `x(n·1) ≤ |n·(1 ⊗ 1)| ≤ 1`, the tensor
`n·(1 ⊗ 1)` being a sum of terms `±1 ⊗ 1`; a multiplicative seminorm that is at most `1` on the
integers is ultrametric, as the absolute value it induces on the fraction field of the quotient by
its kernel (§0.15) is (Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one`); so `x`, `x∘i`
and `x∘j` are ultrametric. Conversely, let `y ∈ M(B)` and `z ∈ M(C)` be ultrametric with the same
image in `M(A)`. §0.16 gives a point `x` of the ℓ¹ completed tensor product with `x∘i = y` and
`x∘j = z`; then `x(n·1) = y(n·1) ≤ 1`, so `x` is ultrametric and
`x(Σ_i b_i ⊗ c_i) ≤ max_i y(b_i)·z(c_i) ≤ max_i |b_i|·|c_i|`: `x` is bounded by the product seminorm,
a point of `M(P)` over `(y, z)`. Under the hypothesis on `B`, every point `x` of the ℓ¹ spectrum has
`x(n·1) ≤ |n·1_B|·|1_C| ≤ 1`, as `n·1 = (n·1_B) ⊗ 1_C`, and the same argument places it in `M(P)`;
conversely `M(P)` lies in the ℓ¹ spectrum, the product seminorm being at most the ℓ¹ seminorm. Then
every point `y` of `M(B)` has `y(n·1) ≤ |n·1| ≤ 1`, and a point `z` of `M(C)` with the image of `y`
in `M(A)` has `z(n·1) = y(n·1)`, so both are ultrametric, and the first part gives the surjectivity.

*Needs:* §0.1; [0.12 Seminormed Banach rings](#012-seminormed-banach-rings); §0.15; §0.16;
AdicSpacesPartII §R0.5; Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm`; Mathlib
`UniformSpace.Completion`, `TensorProduct`,
`isUltrametricDist_iff_forall_norm_natCast_le_one`.

**Checks.**

- For `A = B = C` ultrametric, `B ⊗_A C = A` with its own seminorm, and `P` is the separated
  completion of `A`. For `A = B = C = ℤ` with the usual absolute value, `|n|_π = 1` for every `n ≠ 0`
  (write `n` as a sum of terms `±1 ⊗ 1`), so `P` is `ℤ` with the trivial absolute value, not the
  ℓ¹ pushout `ℤ` of §0.16 with the usual one: the two universal properties are taken in different
  categories.
- The ultrametric points in (c) are needed. In the same example `M(P)` consists of the
  multiplicative seminorms on `ℤ` that are at most `1` on every integer, the ultrametric points of
  `M(ℤ)`. The usual absolute value is a point of the ℓ¹ spectrum and of the fibre product of `M(ℤ)`
  with itself over `M(ℤ)`, but not of `M(P)`: its value `2` at `2` exceeds `|2|_π = 1`. Here
  `|2·1| = 2` in `B = ℤ`, so the hypothesis of the second clause of (c) fails.
- Density is needed in (b). For `A = B = C = K` a complete nonarchimedean field, the diagonal
  `K → K × K` (maximum norm) is isometric but not dense, and `K × K` is not a pushout: its two
  projections agree after both coprojections and differ.
