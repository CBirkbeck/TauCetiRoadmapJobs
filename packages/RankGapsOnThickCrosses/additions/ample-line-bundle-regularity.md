### 1.8 Regularity for an ample line bundle, with uniform constants

Call `(X, L)` *polarised* if `X` is proper over a Noetherian ring and `L` is an ample line bundle on
`X` (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`). Line bundles are Tau Ceti's
`TauCeti.AlgebraicGeometry.InvertibleSheaf`, with integer powers
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow`, and cohomology is Tau Ceti's
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`.

Define `ProjectiveParameterSpaces.IsRegularAt`: an `O_X`-module `M` is *`L`-regular at `b ∈ ℤ`* if
`H^i(X, M ⊗ L^n) = 0` for all `i > 0` and all integers `n ≥ b`. There is no shift by the dimension.
Define `ProjectiveParameterSpaces.HasBound`: `M` *has bound `b`* if `M` and its dual
`M^∨ = Hom(M, O_X)`, the internal Hom into the structure sheaf, are both `L`-regular at `b`. Bounds
are used for vector bundles (finite locally free modules), where `M^∨` is the dual bundle (Tau Ceti
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`).

The API provides:

- Regularity is monotone: `L`-regular at `b` gives `L`-regular at every `b′ ≥ b`, and the same holds
  for bounds.
- The zero module is `L`-regular at every `b`, and isomorphic modules are regular at the same `b`.
- `M ⊗ L^t` is `L`-regular at `b − t` when `M` is `L`-regular at `b`.

Global generation of an `O_X`-module is the existence of a family of global sections generating it
(Mathlib `SheafOfModules.GeneratingSections`). Prove the following, with every constant depending
only on the polarised schemes and maps named before it, never on the module or its rank.

- (a) *Existence.* Every coherent `M` is `L`-regular at some `b`; this is Serre vanishing, Tau Ceti
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`.
  A least such `b` need not exist (for `M = 0`). Every vector bundle has a bound.
- (b) *Generation* (`ProjectiveParameterSpaces.exists_generatingSections_of_isRegularAt`). For
  `(X, L)` polarised there is `C ≥ 0` such that, for every coherent `M` that is `L`-regular at `b`,
  `M ⊗ L^t` is globally generated for all `t ≥ b + C`.
- (c) *Tensor rule* (`ProjectiveParameterSpaces.exists_isRegularAt_tensor`). For `(X, L)` polarised
  there is `C ≥ 0` such that `M ⊗ N` is `L`-regular at `a + b + C` whenever `M` is finite locally
  free and `L`-regular at `a` and `N` is coherent and `L`-regular at `b`. So the tensor product of
  vector bundles of bounds `a` and `b` has bound `a + b + C`.
- (d) *Pull-back rule* (`ProjectiveParameterSpaces.exists_isRegularAt_pullback`). For `(X, L)` and
  `(Y, K)` polarised, over possibly different Noetherian rings, there is `C ≥ 0` such that, for every
  morphism `f : Y → X` and every `q > 0` with `f^*L ≅ K^q`, and every finite locally free `M` on `X`
  that is `L`-regular at `b`, `f^*M` is `K`-regular at `q(b + C)`. The same holds for coherent `M`
  when `f` is flat.
- (e) *Push rule* (`ProjectiveParameterSpaces.exists_hasBound_pushforward`). Let `f : X → Y` be
  finite and flat, `(Y, K)` polarised, and `L` a line bundle on `X` with `f^*K ≅ L^r`, `r > 0`; then
  `X` is proper over the same ring, being finite over `Y`, and `L` is ample, since `L^r` is the
  pull-back of an ample line bundle along a finite morphism. There is `C ≥ 0` such that, for every
  finite locally free `M` on `X` with bound `r·d` for `L`, the direct image `f_*M` has bound `d + C`
  for `K`.

  *Iterates* (`ProjectiveParameterSpaces.exists_hasBound_pushforward_iterate`). For `(X, L)`
  polarised and a finite flat endomorphism `Q` of `X` with `Q^*L ≅ L^q` and `q ≥ 2`, one `C ≥ 0`
  serves all iterates: for every `n ≥ 0`, every finite locally free `M` with bound `q^n·d` has
  direct image `Q^n_*M` of bound `d + C`.
- (f) *Thickening rule.* For `(X, L)` polarised and a surjective closed immersion `i : Z → X`
  there is `C ≥ 0` such that a vector bundle `M` on `X` has bound `b + C` whenever `i^*M` has bound
  `b` for `i^*L`.
- (g) *Comparison.* On `ℙ^N_k` over a field with `L = O(1)`, a coherent module that is `m`-regular in
  the sense of `cmRegularity` (§1.5) is `L`-regular at `m − 1`, and one that is `L`-regular at `b` is
  `(b + N)`-regular in that sense.

`Suggested.lean` states (b)–(e) and the iterate rule as the five theorems named there, on Tau Ceti's
invertible sheaves, ampleness and cohomology.

For the proof:

- *Koszul step.* Ampleness and quasi-compactness give `d > 0` and sections `s_0, …, s_N` of `L^d`
  whose non-vanishing loci are affine and cover `X`. So quasi-coherent cohomology vanishes above
  degree `N` (Tau Ceti
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le`; `X` is
  separated).
- *Generation (b).* The Koszul complex of `(s_i) : (L^{−d})^{N+1} → O_X` is exact. Twisting it by
  `M ⊗ L^t` and splitting it into short exact sequences shows that
  `H⁰(L^d) ⊗ H⁰(M ⊗ L^t) → H⁰(M ⊗ L^{t+d})` is onto once `t ≥ b + (N + 1)d`. Global generation
  for very large `t` (Serre) then descends one step of `d` at a time, dividing by `s_i` on the
  non-vanishing locus of `s_i`.
- *Regular resolutions.* Let `X` be proper over the Noetherian ring `A`. Fix `C₀ ≥ 0` at least the
  constant of (b) and at least `(N + 1)d`. A coherent `M` that is regular at `a` is the quotient of
  a finite sum of line bundles `L^{−c}` with `a + C₀ ≤ c ≤ a + C₀ + d − 1`: for each such `c`, the
  `A`-module `H⁰(X, M ⊗ L^c)` is finite (SchemeAndStackFoundations §2.6), and a finite set of its
  generators as an `A`-module gives maps `L^{−c} → M`. These sections generate the sheaf
  `M ⊗ L^c` by (b), since `c ≥ a + C₀`. Since the multiplication maps
  `H⁰(L^d) ⊗_A H⁰(M ⊗ L^t) → H⁰(M ⊗ L^{t+d})` of the Koszul step are onto for `t ≥ a + C₀`, these
  generators and their products with sections of powers of `L^d` span `H⁰(M ⊗ L^n)` over `A` for
  every `n ≥ a + C₀`. So the kernel `K` is coherent and regular at `a + C″` for a constant `C″`
  that makes every `L^{n−c}` occurring acyclic: the long exact sequence gives
  `H^i(K ⊗ L^n) ≅ H^{i−1}(M ⊗ L^n) = 0` for `i ≥ 2`, and `H¹(K ⊗ L^n)` is the cokernel of the map
  on `H⁰`, which is onto. `K` is locally free when `M` is. Iterating gives, for every length `ℓ`,
  a resolution of length `ℓ` by sums of line bundles `L^{−c}` whose twists and kernels are
  controlled by constants depending on `(X, L)` and `ℓ` only.
- *Tensor (c) and pull-back (d).* Take a resolution of length larger than the cohomological
  dimension bounds of `X` and `Y`. Tensor it with `N`, which keeps it exact because `M` and the
  kernels are locally free, or pull it back along `f`, which keeps it exact because the kernels are
  locally free or, for coherent `M`, because `f` is flat. Then shift dimensions, using the
  cohomological dimension bound and the regularity of the line bundles `L^{−c} ⊗ N` or
  `f^*L^{−c} = K^{−qc}`: for `n ≥ q(b + C)` every `K^{n−qc}` occurring has no higher cohomology, as
  `q ≥ 1`. No constant depends on `f` or `q`.
- *Push (e).* `H^i(Y, f_*M ⊗ K^n) = H^i(X, M ⊗ L^{rn})` by the projection formula and the affine
  comparison (SchemeAndStackFoundations §0.32), so `f_*M` is regular at `d`. For the dual,
  `(f_*M)^∨ = f_*(M^∨ ⊗ ω_f)` (SchemeAndStackFoundations §0.32). The tensor rule bounds
  `M^∨ ⊗ ω_f` by `rd + b(ω_f) + C`, using that `M^∨` is locally free, which gives `d + C(f)`. For
  iterates, put `c = C(Q)` (`r = q`) and induct on `n`, starting from `Q^0_*M = M`. If `M` has bound
  `q^{n+1}·d`, the induction hypothesis, applied with `qd` in place of `d`, gives `Q^n_*M` the bound
  `qd + 2c`, which is at most `q(d + c)` since `q ≥ 2`. One more push by `Q` gives
  `Q^{n+1}_*M = Q_*(Q^n_*M)` the bound `d + 2c`. So `2c` serves every iterate. Only vector bundles
  are pushed, and no dualizing module of an iterate is used.
- *Thickening (f).* Filter `M` by `I^jM`, where `I` is the nilpotent ideal of `Z`. The graded pieces
  are `i^*M ⊗ I^j/I^{j+1}` on `Z`, which are bounded by the tensor rule on `(Z, i^*L)`; do the same
  for `M^∨`.
- *Comparison (g).* Castelnuovo's lemma in Nitsure's form (Nitsure, Lemma 2.1(b), p. 10) gives
  `H^i(F(r)) = 0` for `r ≥ m − i`. Conversely, regularity at `b` gives the vanishing of
  `H^i(F(b + N − i))` for `1 ≤ i ≤ N`, and `H^i = 0` for `i > N`.

*Needs:* §1.5 (`cmRegularity`); SchemeAndStackFoundations §2.6; SchemeAndStackFoundations Layer 0
(its section on direct images along finite locally free morphisms); Mathlib
`SheafOfModules.GeneratingSections`, `AlgebraicGeometry.Scheme.Modules.pullback`,
`AlgebraicGeometry.Scheme.Modules.pushforward`; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback`,
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le`.

**Checks.**

- On `ℙ¹_k` with `L = O(1)`, `O(−1)` is `L`-regular at `0` but not at `−1`, since
  `H¹(O(−2)) = k ≠ 0`, while it is `1`-regular in the sense of `cmRegularity`. The plausible
  identification "`L`-regular at `b` iff `b`-regular" fails by the shift of (g).
- *A bound needs the dual.* On `ℙ¹_k` with `L = O(1)`, `O(a)` is `L`-regular at `b` iff
  `b ≥ −a − 1`, and `O(−a)` iff `b ≥ a − 1`. For `a = 5` the least bound is `4`, while `O(5)` alone
  is regular at `−6`. Negative vanishing (§1.9, with `e = 1`, `i = 0`) asks `H⁰(O(a + n)) = 0`,
  which holds exactly for `n ≤ −a − 1`. Measured by the regularity `a − 1` of the dual, this is
  `n ≤ −(b + 2)` for every `a`, with the one constant `2`; measured by the regularity `−a − 1` of
  `O(a)` alone, as the plausible definition "a bound is a regularity of `M`" would have it, it is
  `n ≤ −(b + 2a + 2)`, and no constant serves every `a`.
- *Twists of a regular resolution.* On `ℙ¹_k` with `L = O(1)`, take `d = 2` with the sections
  `x², y²` of `O(2)` (`N = 1`), and `C₀ = 4 = (N + 1)d`. `M = O` is regular at `a = 0`; its
  resolution takes the sections of `O(4)` and of `O(5)`, five summands `O(−4)` and six summands
  `O(−5)`, so `c` runs over `4 ≤ c ≤ 5 = a + C₀ + d − 1`. The range `a ≤ c ≤ a + C₀` would omit
  the summands `O(−5)`.
- *Generators of the module, not of the sheaf.* In the same case, `x⁴, y⁴` generate the sheaf
  `O(4)` and `x⁵, y⁵` generate `O(5)`. Their products with sections of powers of `O(2)` span in
  degree 4 only `x⁴, y⁴` (dimension 2, while `h⁰(O(4)) = 5`), and in degree 6 only `x⁶`, `x⁵y`,
  `x⁴y²`, `x²y⁴`, `xy⁵`, `y⁶` (dimension 6, while `h⁰(O(6)) = 7`; `x³y³` is missed). For the
  kernel `K` of `O(−4)² ⊕ O(−5)² → O` this gives `H¹(K ⊗ O(6)) = k`. Generators of `H⁰` as a
  `k`-module, five and six monomials, span every degree from 4 on.
- On `ℙ¹_k`, `k` perfect of characteristic 2, with absolute Frobenius `F` (`F^*O(1) = O(2)`,
  `r = 2`), `O(1)` is regular at `−2 = 2·(−1)`, and `F_*O(1) ≅ O ⊕ O` (rank 2, `χ = 2`, and
  `H¹(F_*O(1) ⊗ O(−1)) = H¹(O(−1)) = 0`), which is regular at `−1`, as the first step of the route
  of (e) predicts. Over the imperfect field `𝔽₂(s)` the absolute Frobenius has rank `2·[k : k²] = 4`
  and `F_*O(1)` has rank 4.
