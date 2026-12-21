### 1.10 Detection of cohomology on thickenings

Let `X` be proper over a field, Cohen–Macaulay of pure dimension `e`, `L` ample, and `t` a section of
`L` that is a nonzerodivisor in every local ring. For `m ≥ 1` let `X_m = {t^m = 0}`. Let `P` be a
vector bundle on `X` and `σ` a section of `P` whose value in the fibre `P(x)` is nonzero at every
point `x`. Prove:

- (a) `thickeningDetection`. For every `b ∈ ℤ` and every integer `i < e`
  there is `m₀`, depending only on `X`, `L`, `t`, `P`, `σ`, `b` and `i`, with the following property.
  For every `m ≥ m₀` and every vector bundle `M` on `X` that has bound `b` (§1.8) and satisfies
  `H^i(X, M) = 0`, multiplication by `σ`, `H^i(X_m, M|_{X_m}) → H^i(X_m, (P ⊗ M)|_{X_m})`, is
  injective.
- (b) *Sections of a line bundle.* Let `s_1, …, s_r` be sections of a line bundle `N` on `X` with no
  common zero. Then (a) applies to `P = N^{⊕r}` and `σ = (s_1, …, s_r)`: for `m ≥ m₀`, a class of
  `H^i(X_m, M|_{X_m})` that every `s_j` sends to 0 in `H^i(X_m, (M ⊗ N)|_{X_m})` is 0.
- (c) *A finite flat cover.* Let `g : Y → X` be finite, flat and surjective, `Y_m = g^{−1}(X_m)` and
  `g_m : Y_m → X_m` the base change. Then (a) applies to `P = g_*O_Y` and `σ = 1`: for `m ≥ m₀`,
  pull-back `H^i(X_m, M|_{X_m}) → H^i(Y_m, g_m^*(M|_{X_m}))` is injective.

In each case `m₀` is chosen before `M`.

For the proof:

- `σ` gives `O_X → P` with a left inverse at every stalk, since a vector of a free module over a
  local ring that is nonzero modulo the maximal ideal has a unit coordinate. So its cokernel `R` is
  a vector bundle, and `0 → M → P ⊗ M → R ⊗ M → 0` is exact and locally split, also on `X_m`.
- `R^∨` has a bound `b_R` (§1.8(a)), so the dual `R^∨ ⊗ M^∨` of `R ⊗ M` is regular at
  `b + b_R + C_⊗` (§1.8(c)), a value that does not depend on `M`. By §1.9, as `i < e`,
  `H^i(X, R ⊗ M ⊗ L^{−m}) = 0` for all large `m`. The sequence
  `0 → R ⊗ M ⊗ L^{−m} → R ⊗ M → (R ⊗ M)|_{X_m} → 0` (multiplication by `t^m`,
  SchemeAndStackFoundations §2.28) then makes restriction
  `H^{i−1}(X, R ⊗ M) → H^{i−1}(X_m, (R ⊗ M)|_{X_m})` surjective.
- `H^{i−1}(X, P ⊗ M) → H^{i−1}(X, R ⊗ M)` is surjective because `H^i(X, M) = 0`. Its composite with
  restriction to `X_m` is therefore surjective, and it factors through
  `H^{i−1}(X_m, (P ⊗ M)|_{X_m})`. So `H^{i−1}(X_m, (P ⊗ M)|_{X_m}) → H^{i−1}(X_m, (R ⊗ M)|_{X_m})` is
  surjective, the connecting map into `H^i(X_m, M|_{X_m})` is zero, and (a) follows.
- (b) At every point some `s_j` generates `N`, so `σ` is nonzero in the fibre.
- (c) `g_*O_Y` is a vector bundle whose fibre at `x` is the ring of the nonempty fibre `Y_x`, so
  `1 ≠ 0` there (SchemeAndStackFoundations §0.32). By base change and the projection formula,
  `(g_*O_Y ⊗ M)|_{X_m} = g_{m*}g_m^*(M|_{X_m})`, whose cohomology is that of `g_m^*(M|_{X_m})` because
  `g_m` is affine (SchemeAndStackFoundations §0.32). Through these identifications multiplication by
  `1` is pull-back.

*Needs:* §§1.8 and 1.9; SchemeAndStackFoundations Layer 0 (its section on direct images along finite
locally free morphisms); SchemeAndStackFoundations Layer 2 (its section on divisor sequences).

**Checks.**

- *Detection is not vanishing.* On `ℙ²` over a field, with `L = O(1)`, `t = x`, `M = O` and
  `i = 1`, `H¹(ℙ², O) = 0`, while `H¹(O_{X_4}) ≅ H²(O(−4))` has dimension 3. Multiplication by a
  linear form `ℓ` into `H¹(O_{X_4}(1)) ≅ H²(O(−3))`, of dimension 1, is Serre dual to
  `ℓ : H⁰(O) → H⁰(O(1))`. For `x`, `y`, `w` the three maps are jointly dual to the surjection
  `(a, b, c) ↦ ax + by + cw`, so they are jointly injective, here already for `m = 4`. The section
  `y` alone has zeros, and multiplication by it, from dimension 3 to dimension 1, is not injective.
- *The cover must be surjective.* The empty scheme over `ℙ²` is finite and flat, and pull-back to it
  kills `H¹(O_{X_4})`, of dimension 3.
