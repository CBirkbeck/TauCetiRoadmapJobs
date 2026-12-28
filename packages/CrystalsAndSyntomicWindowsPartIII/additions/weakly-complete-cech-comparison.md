### F1.19 algebraic and weakly complete Čech cochains on projective schemes over dagger-finite rings

**Algebraic and weakly complete Čech cochains on projective schemes over dagger-finite rings.**
(*weakly-complete-cech-comparison*) Let `p` be a natural number (not necessarily prime). A sequence
`(x_n)` in a ring `A` has *linear growth* if some finite `s ⊆ A` makes every `x_n` a `ℤ`-linear
combination of products of at most `n + 1` elements of `s`; `a ∈ A` is a *sum* of it if
`a ≡ x_0 + p x_1 + ⋯ + p^(n−1) x_(n−1)` modulo `pⁿA` for every `n`. `A` is *weakly complete at `p`* if
`⋂_n pⁿA = 0` and every sequence of linear growth has a sum. The *dagger ring* `A†`, the weak completion
of `A` at `p` relative to `ℤ` (a ring, not a dagger algebra in the sense of *dagger-algebra*), is the
subring of `∏_n A/pⁿA` formed by the reductions of the partial sums of the sequences of linear growth;
for `A` finitely generated over `ℤ` it is the degree-growth weak completion of *weak-completion* over `ℤ` with
parameter `p` (Tau Ceti's `TauCeti.Dagger.weakCompletion`, which assumes nothing of the base or the
parameter), the degree-growth condition in a finite generating family being linear growth with `s` the
monomials of bounded degree. A ring is *dagger-finite at `p`* if it is a quotient of `B†` for a ring `B`
of finite type over `ℤ`. Let `ι` be a finite set, `ℙ^ι` the projective space over `ℤ` with homogeneous
coordinates indexed by `ι` and its standard charts, and `g : X → ℙ^ι` a morphism of schemes; a point
`x : Spec T → X` *lies in the chart `i`* if `g∘x` factors through it. For a class `𝒯` of rings, a *local
function* assigns to every `T` in `𝒯`, every `x ∈ X(T)` and every `i` with `x` in the chart `i` an
element `b(x; i) ∈ T`, and a *chart 1-cocycle* assigns `c(x; i, j) ∈ T` to every `x` lying in the charts
`i` and `j`, both naturally in `T` (the value at `x∘Spec φ` is `φ` of the value at `x`), with
`c(x; i, k) = c(x; i, j) + c(x; j, k)`; a local function is *compatible* if `b(x; i) = b(x; j)` whenever
both are defined. Prove the clauses (i) and (iii) below; the companion clause (ii), for all rings, is
the library's and is recorded after them.

- (i) Let `R` be dagger-finite at `p` (`p` need not be prime, nor a nonzerodivisor of `R`),
  `π : X → Spec R`, and suppose `(π, g) : X → Spec R × ℙ^ι` is a closed immersion. Every compatible
  local function for the rings weakly complete at `p` agrees on them with a compatible local function
  for all rings, and every chart 1-cocycle for the rings weakly complete at `p` is
  `c(x; i, j) = a(x; i, j) + b(x; j) − b(x; i)` with `a` a chart 1-cocycle for all rings and `b` a local
  function for the rings weakly complete at `p`.
- (iii) In the setting of (i), cover `X` by the preimages of the charts, whose nonempty finite
  intersections `U_S` are affine. For every quasi-coherent `O_X`-module `F`, the Čech complex of `F`,
  with terms the products of the modules `F(U_S)`, maps to the complex with terms the products of the
  modules `O(U_S)† ⊗ F(U_S)` (tensor products over `O(U_S)`), and this map is a quasi-isomorphism: it is
  bijective on cohomology in every degree.

For `F = O_X` the terms of (iii) are the rings `O(U_S)` and their dagger rings, and (i) is what (iii)
gives there in degrees `0` and `1`, where only the surjectivity on cohomology is used. The companion
statement (ii) for all rings is the library's: for every ring `R` and every morphism `g : Spec R → ℙ^ι`,
every compatible local function for all rings is `x ↦ x^*(r)` for one `r ∈ R`, and every chart
1-cocycle for all rings is `b(x; j) − b(x; i)` for a local function `b` for all rings; this is the sheaf
property and the vanishing of the first cohomology of the structure sheaf of an affine scheme, computed
on the chart cover (Tau Ceti `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`, for a
cover whose finite intersections are affine, and
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`).

A route. *Facts on dagger rings.* `A†/pⁿA† = A/pⁿA` (removing a finite head of a sequence of linear
growth leaves one, so the tail of a sum is divisible by `pⁿ` in `A†`), `A†` is weakly complete at `p`,
and every ring map from `A` to a ring weakly complete at `p` extends in exactly one way to `A†`: the
image of a sequence of linear growth has linear growth, its sum gives the extension, and the target is
`p`-adically separated (for `A` finitely generated over `ℤ`, Tau Ceti
`TauCeti.Dagger.weakCompletion.quotientPowEquiv` and `TauCeti.Dagger.weakCompletion.algHom_ext`). For
`p` prime and `B` of finite type over `ℤ`, writing each coefficient in `ℤ_p` by its digits identifies
`B†` with the weak completion `(B ⊗ ℤ_p)†` of *weak-completion* over `O_K = ℤ_p`, which is noetherian
with `p` in its Jacobson radical (*weak-completion-presentation* (b) and (d)); its ideals are then
`p`-adically closed, so its quotients are weakly complete. If `R` is a quotient of `B†` and `C` is
generated over `R` by a finite set `Y`, the image `D` of the extension `(B[Y])† → C†` of `B[Y] → C†` is
weakly complete, as a quotient of `(B[Y])†`, and contains the images of `Y` and of `R` (the two extensions
of `B → C†` to `B†` agree); the extension `C† → D` of `C → D`, followed by `D ⊆ C†`, is the identity of
`C†` by uniqueness, so `C† = D` is a quotient of `(B[Y])†`, dagger-finite at `p`, hence noetherian with
weakly complete quotients;
for the other values of `p` the same holds with noetherianity of `B†` obtained from the faithful
flatness of the `p`-adic completion of `B` over it. *Reduction to the chart rings.* On an affine `U_S`
the natural functions of points over all rings are the elements of `O(U_S)`, and those over the rings
weakly complete at `p` are the elements of `O(U_S)†` (the extension property at
`O(U_S) → O(U_S)†`), so local functions and chart 1-cocycles are Čech cochains of the two complexes of
(iii) for `F = O_X`, an order on `ι` being chosen. For every `F`, the quasi-isomorphism is the acyclicity
of the total complex of the two-term complexes `F(U_S) → O(U_S)† ⊗ F(U_S)` over the nonempty `S`. Each
`O(U_S)` is a quotient of the ring `C_S` of the corresponding chart intersection of `ℙ^ι` over `R`, and
for a surjection `A → B` with kernel `I` and `A†` noetherian, `B† = A† ⊗_A B`: the quotient `A†/IA†` is
weakly complete and has the extension property of `B†` (for `A` finitely generated over `ℤ`, Tau Ceti
`TauCeti.Dagger.weakCompletion.quotientAlgEquiv`). So `O(U_S)† ⊗ F(U_S)` is `C_S† ⊗ F(U_S)`, the tensor
product over `C_S`, and the question is one about a quasi-coherent module on `ℙ^ι` over `R`, given by
modules over the rings `C_S` whose restriction maps are localisations, tensored chart by chart with the
dagger rings `C_S†`; the acyclicity is proved for every such module and applied to the one given by
`F`. *Resolution by negative twists.* Such a module is a quotient of a direct sum of negative twists
`O(−m)`, `m > 0` (Stacks Tag 01Q3, condition (5), for the ample `O(1)`; for modules of finite type Tau
Ceti `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`), so it is resolved by such
sums. The short exact sequences stay exact after the tensor products because `A → A†` is flat for `A` of
finite type over a dagger-finite ring: `A` and `A†` are noetherian and the `p`-adic completion of `A`,
which is that of `A†`, is flat over `A` (Mathlib `AdicCompletion.flat_of_isNoetherian`) and faithfully
flat over `A†`, `p` lying in the Jacobson radical of `A†` (Tau Ceti
`AdicCompletion.faithfullyFlat_of_le_jacobson`). A descending induction on the cohomological degree
starts above the number of charts. *Negative twists.* For `O(−m)` the monomials of the chart rings are
divided into those with a nonnegative exponent in a chosen variable, one piece for each variable, and
the finitely many with all exponents negative; the projectors onto the pieces respect the growth
condition and extend to the dagger rings; each piece of the first kind is contracted by a Čech homotopy
in its variable, and on the last piece, of finite rank over `R`, the comparison is an isomorphism (the
algebraic computation is Tau Ceti's `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology` and
`TauCeti.SymmetricAlgebra.LaurentCech.topHomologyIso`). The comparison of coherent cohomology of a
proper scheme over a complete nonarchimedean field with that of its dagger analytification
(*dagger-analytification*, F1.8) is another statement, over a field, with another proof, through rigid
analytification; the Čech exactness in the route of *weak-formal-scheme* (a) is its affine relative over
a complete discrete valuation ring.

*Needs:* §F1.5 (*weak-completion*, *weak-completion-presentation*); Mathlib
`AdicCompletion.flat_of_isNoetherian`, `Module.Flat`; Tau Ceti `TauCeti.Dagger.weakCompletion`,
`TauCeti.Dagger.weakCompletion.quotientPowEquiv`, `TauCeti.Dagger.weakCompletion.algHom_ext`,
`TauCeti.Dagger.weakCompletion.quotientAlgEquiv`, `AdicCompletion.faithfullyFlat_of_le_jacobson`,
`AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`,
`AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`,
`TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`,
`TauCeti.SymmetricAlgebra.LaurentCech.topHomologyIso`.

**Checks.**

- `ι` a single point: `ℙ^ι = Spec ℤ` and `X = Spec R′` is closed in `Spec R`, with one chart; both
  complexes sit in degree `0`, as `R′` and `R′†`, and `R′ → R′†` is bijective because `R′`, a quotient of
  the dagger-finite `R`, is weakly complete. So (iii) holds with nothing to prove.
- `X = ℙ¹_R`, `F = O_X`: the weakly complete complex `R[t]† × R[t⁻¹]† → R[t, t⁻¹]†` has kernel the
  constants `R` and is onto, by the projectors onto nonnegative and negative exponents, matching the
  algebraic `H⁰ = R` and `H¹ = 0`.
- At `p = 0` every ring is weakly complete (`0ⁿA = 0` for `n ≥ 1`, and `x_0` is a sum of every
  sequence) and `A† = A`, so the two complexes of (iii) agree, and (i) says that local functions and
  chart 1-cocycles for all rings are those for all rings.
- At `p = 1` only the zero ring is weakly complete (`⋂ 1ⁿA = A`), every `A†` is `0`, and a dagger-finite
  ring is `0`; then `X` is empty and both complexes are `0`.
