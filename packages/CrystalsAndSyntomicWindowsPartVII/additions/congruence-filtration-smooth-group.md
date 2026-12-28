### 2.11 The congruence filtration of a smooth group scheme

Let `R` be a local noetherian ring that is `w`-adically complete for a nonunit `w`, and `G` a smooth
separated group scheme over `R` with unit section `e`, commutative or not and not assumed affine. Its
invariant differentials `ω_G = e^*Ω¹_{G/R}` (SchemeAndStackFoundations §3.8) form a finite free
`R`-module, `G` being smooth and `R` local, and `Lie(G) = Hom_R(ω_G, R)` is its tangent module at the
unit section. For an ideal `𝔦` of `R` let `G_𝔦 ⊂ G(R)` be the normal subgroup of points whose image in
`G(R/𝔦)` is the unit, and write `G_j = G_(w^j R)` for `j ≥ 1`. Prove:

- (i) reduction `G(R) → G(R/w^j)` is onto for every `j ≥ 1`;
- (ii) the `G_j` decrease and meet in the unit, and every sequence `(x_n)_(n ≥ 1)` in `G(R)` with
  `x_n⁻¹·x_(n+1) ∈ G_n` for all `n` has some `x ∈ G(R)` with `x_n⁻¹·x ∈ G_n` for all `n`; this clause
  holds for every separated group scheme over a local ring complete for a nonunit `w`, smooth or not;
- (iii) for `1 ≤ i ≤ j` there is an isomorphism of groups
  `G_j/G_(j+i) ≅ Lie(G) ⊗_R (w^j R)/(w^(j+i) R)`; when `R` is a discrete valuation ring with uniformiser
  `w` and residue field `k`, `G_j/G_(j+1) ≅ Lie(G_k) ⊗_k (w^j R)/(w^(j+1) R)`; and, for any local ring
  `R` and ideals `𝔧 ⊆ 𝔦 ≠ R` with `𝔦² ⊆ 𝔧` and `R` complete for the `𝔧`-adic topology,
  `G_𝔦/G_𝔧 ≅ Lie(G) ⊗_R 𝔦/𝔧`;
- (iv) if `G` is commutative, multiplication by every integer invertible in `R` is a bijection of `G_1`;
- (v) the isomorphisms of (iii) can be taken to be those induced by `x ↦ (x* − ε)|_(𝔦_e)` of the route
  below, and so taken they are natural: let `f : R → R′` be a local homomorphism to a local noetherian
  ring `R′` that is `w′`-adically complete for a nonunit `w′`, with `f(w) ∈ w′R′`, and
  `G′ = G ×_R R′`; then the transport `G(R) → G′(R′)` maps `G_j` into `G′_j`, and the induced map
  `G_j/G_(j+i) → G′_j/G′_(j+i)` corresponds to `ℓ ⊗ a ↦ ℓ′ ⊗ f(a)`, from
  `Lie(G) ⊗_R (w^j R)/(w^(j+i) R)` to `Lie(G′) ⊗_(R′) (w′^j R′)/(w′^(j+i) R′)`, where `ℓ ↦ ℓ′` is the
  base-change map `Lie(G) → Lie(G′)`; likewise in the ideal form of (iii), for a local homomorphism
  `f` with `f(𝔦) ⊆ 𝔦′` and `f(𝔧) ⊆ 𝔧′`.

Route. (i): a point over the local ring `R/w^j` factors through an affine open neighbourhood `Spec B`
of the image of its closed point (Mathlib's `AlgebraicGeometry.SpecToEquivOfLocalRing`), where it is an
`R`-algebra map out of the smooth, hence formally smooth, `R`-algebra `B`, and Mathlib's
`Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` lifts it to `R`. (ii): the points of a
compatible sequence have one closed point and factor through one affine open `Spec B` around it; their
`R`-algebra maps `B → R/w^n` are compatible and glue to `B → R` because `R` is `w`-adically complete,
and separatedness makes the glued point independent of the open; the intersection of the `G_j` is the
unit because `R` is `w`-adically Hausdorff and a point of the separated `G` is determined by its images
modulo every `w^n` on such an open. (iii): let `𝔦_e` be the ideal of the unit section in the local ring
`O_(G,e)` of `G` at the unit of the closed fibre, so that `O_(G,e) = R·1 + 𝔦_e`. The conormal sequence
of `R → O_(G,e) → R`, split because `R` is formally smooth over itself (Mathlib's
`KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange` and
`Algebra.FormallySmooth.iff_split_injection`), identifies `𝔦_e/𝔦_e²` with `ω_G`, finite free with dual
`Lie(G)`. For `x ∈ G_j` let `x* : O_(G,e) → R` be its comorphism and `ε` that of the unit; then
`x ↦ (x* − ε)|_(𝔦_e)`, read modulo `w^(j+i)`, is a homomorphism from `G_j` to the `R`-linear maps
`𝔦_e/𝔦_e² → (w^j R)/(w^(j+i) R)`, because the comultiplication is `t ↦ t ⊗ 1 + 1 ⊗ t` modulo the
product of the ideals of the two unit sections and `(w^j)² ⊆ (w^(j+i))` for `i ≤ j`; its kernel is
`G_(j+i)`, as `O_(G,e) = R·1 + 𝔦_e`; it is onto by (i), such a linear map being an `R/w^(j+i)`-point that
is the unit modulo `w^j`; and `Hom_R(𝔦_e/𝔦_e², M) = Lie(G) ⊗_R M` because `𝔦_e/𝔦_e²` is finite free. The
discrete valuation case follows from the base change of `ω_G` along `R → k` (Kähler differentials commute
with base change, Mathlib's `KaehlerDifferential.tensorKaehlerEquiv`, and so do pull-backs of finite free
modules and their duals). The ideal form is the same argument with `𝔦`, `𝔧` in place of `(w^j)`,
`(w^(j+i))`. (iv): `n` is bijective on the quotients `G_j/G_(j+1) ≅ Lie(G) ⊗_R (w^j R)/(w^(j+1) R)`, an
`R`-module on which `n` is a unit, hence on `G_1` by (ii): injectivity from separatedness, surjectivity
by correcting depth by depth and taking the limit. (v): `f` is local, so the unit `e′` of the closed
fibre of `G′` lies over `e` and `O_(G,e) → O_(G′,e′)` carries `𝔦_e` into `𝔦_(e′)`, inducing
`𝔦_e/𝔦_e² ⊗_R R′ ≅ 𝔦_(e′)/𝔦_(e′)²` (both are the invariant differentials, which commute with base
change); for `x ∈ G_j` with transport `x′`, `x′*` and `ε′` restrict along that map to `f ∘ x*` and
`f ∘ ε`, so `(x′* − ε′)|_(𝔦_(e′))` is the `R′`-linear extension of `f ∘ (x* − ε)|_(𝔦_e)`, which is the
stated map under `Hom(𝔦_e/𝔦_e², −) = Lie(G) ⊗ −`. *Needs:* SchemeAndStackFoundations §3.8; Mathlib
`AlgebraicGeometry.SpecToEquivOfLocalRing`, `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`,
`KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange`,
`Algebra.FormallySmooth.iff_split_injection`, `KaehlerDifferential.tensorKaehlerEquiv`,
`IsAdicComplete`.

Neighbours, each of another generality and used by no route: ReductiveGroupsPartII §RG2.0.3
(congruence subgroups of a smooth affine group over the integers of a nonarchimedean local field, with
successive quotients
`Lie(G_κ) ⊗ 𝔪ⁿ/𝔪ⁿ⁺¹`) and its §RG2.3.7 (reduction is onto on the points of a smooth affine model); Tau
Ceti's `TauCeti.HopfAlgebra.congruenceQuotientEquiv` (the affine case of the ideal form of (iii)); and
HeightsRationalPointsAndObstructions §1.15b (for a smooth separated commutative group of finite type
over a complete discrete valuation ring, étale coordinates at the identity identify the points trivial
modulo `𝔪^r`, `r ≥ 1`, with `(𝔪^r)^g` under a commutative formal group law).

**Checks.**

- For an elliptic curve over a complete discrete valuation ring with perfect residue field, `G_1` of the
  Néron model is the kernel of reduction `E₁(K)` of 2.6 (Tau Ceti `kerReduction`).
- For `G = 𝔾_m` over `ℤ_p` and `w = p`, `G_j = 1 + p^jℤ_p`, and `G_j/G_(j+1) ≅ p^jℤ_p/p^(j+1)ℤ_p ≅ 𝔽_p`
  through `1 + p^j a ↦ a`; the comultiplication `t ↦ t ⊗ 1 + 1 ⊗ t + t ⊗ t` of `t = x − 1` is additive
  modulo the product of the unit ideals, as (iii) uses.
- For the constant group `ℤ/2`, `Lie = 0` and every `G_j` is trivial while `G(R) = ℤ/2`: (iii) says
  nothing about `G(R)/G_1`, which is not a congruence quotient.
- (iv) fails for `n` not invertible: for `𝔾_m` over `ℤ_2`, `−1 ∈ G_1` and `(−1)² = 1`, so squaring is
  not injective on `G_1`.
- The route of (iii) uses `i ≤ j`: for `𝔾_a` over `ℤ_p` the map `x ↦ x` modulo `p³` is additive on
  `G_1 = pℤ_p`, but for `𝔾_m` and `p` odd `(1 + pa)(1 + pb) = 1 + p(a + b) + p²ab`, so `x ↦ x − 1` modulo
  `p³` (the case `j = 1`, `i = 2`) is not a homomorphism on `G_1`. For `p` odd the two sides of (iii)
  at `j = 1`, `i = 2` are still isomorphic, both cyclic of order `p²`; for `p = 2` the statement itself
  fails there: `G_1/G_3 = (1 + 2ℤ_2)/(1 + 8ℤ_2) ≅ (ℤ/8)^×` has every element of order at most `2`, while
  `Lie ⊗ (2)/(8) ≅ ℤ/4`. So the hypothesis `i ≤ j` of (iii) is needed.
