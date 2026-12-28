### 1.9 Frobenius polynomials of smooth connected commutative groups

Let `G` be a smooth commutative group scheme over `K`, separated and of finite type, geometrically
connected, of dimension `d`. For a finite extension `L` of `K` of degree `r`, the group `G(L)` of
`L`-points is finite, and its order depends only on `r` (the argument of 1.2: any two extensions of
degree `r` are `K`-isomorphic), written `#G(𝔽_{q^r})`. Geometric Frobenius is the inverse of the arithmetic Frobenius `x ↦ x^q`
of `K^{sep}`, acting on `G(K^{sep})` through points. This section is stated with geometric Frobenius,
acting on `V_ℓ G` for every such `G`; it is an exception to the Frobenius row of the Conventions,
which admits geometric Frobenius only as `π_A⁻¹` on `V_ℓ A` in 2.1. The Frobenius `π_A` of the
Conventions is arithmetic: on `V_ℓ A` of an abelian variety `A` of
dimension `g` geometric Frobenius acts as `π_A⁻¹` (WeightsInEtaleCohomology §2.1), so the polynomial
below is `q^(−g)` times the reverse of `P_A`, as (c) says. Prove:

- (a) there is exactly one monic `P^geom_G ∈ ℚ[X]`, the *geometric Frobenius polynomial* of `G`, with
  `P^geom_G(0) ≠ 0`, every complex root of absolute value at most `q^(−1/2)`, and
  `∏_α (1 − α^r) = #G(𝔽_{q^r})/q^(rd)` for every `r ≥ 1`, the product running over the complex roots
  with multiplicity;
- (b) for every prime `ℓ ≠ p`, `G(K^{sep})[ℓ]` is finite, `V_ℓ G = ℚ_ℓ ⊗ TauCeti.TateModule ℓ (G(K^{sep}))` is
  finite-dimensional, and `P^geom_G` is the characteristic polynomial of geometric Frobenius on `V_ℓ G`;
- (c) for `G = A` an abelian variety of dimension `g`, `P^geom_A` has degree `2g`, `P^geom_A(0) = q^(−g)`,
  and `P^geom_A(X) = q^(−g)·X^(2g)·P_A(1/X)`: its roots are the inverses `α_i⁻¹` of the roots of `P_A`;
- (d) for an exact sequence `0 → G′ → G → G″ → 0` of such groups, `P^geom_G = P^geom_(G′)·P^geom_(G″)`.

Route. Uniqueness: by the root bound the series `Σ_(m≥1) p_(rm)/m`, with `p_j = Σ_α α^j` the power sums,
converges absolutely and equals `−Σ_α log(1 − α^r)`, which is real (the roots of a rational polynomial
are stable under conjugation) and is minus the real logarithm of the positive count
`#G(𝔽_{q^r})/q^(rd)`; Möbius inversion, `p_r = Σ_(m≥1) μ(m)·f(rm)/m` with `f(r) = Σ_(m≥1) p_(rm)/m`,
recovers every power sum from the counts, hence the multiset of nonzero roots, and `P^geom_G(0) ≠ 0`
excludes the root `0`. Existence, (b) and (d): over the perfect field `K`, `G` is an extension
`0 → T × U → G → B → 0` of an abelian variety `B` by the product of a torus `T` and a smooth connected
unipotent group `U` (NeronModelsAndSemistableAbelianVarieties §2.3, for every smooth connected
commutative group over a perfect field). In an exact sequence `0 → G′ → G → G″ → 0` with `G′`
connected, `G(𝔽_{q^r}) → G″(𝔽_{q^r})` is onto, each fibre being a `G′`-torsor, trivial by Lang's theorem
(ReductiveGroupsPartII §RG2.3.7 (b) and (c); Tau Ceti `TauCeti.GroupScheme.surjective_langMap`), so the
counts multiply; and `G′(K^{sep})` is divisible by `ℓ`, so `0 → V_ℓ G′ → V_ℓ G → V_ℓ G″ → 0` is exact
and the characteristic polynomials multiply. `U` is an affine space as a `K`-scheme
(AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3), so `#U(𝔽_{q^r}) = q^(r·dim U)`, and `U(K^{sep})`
is a `p`-group, so `V_ℓ U = 0`: `P^geom_U = 1`. For `T`, with the action `φ` of arithmetic Frobenius on
its cocharacters `X_*(T)`, `#T(𝔽_{q^r}) = det(q^r − φ^r | X_*(T) ⊗ ℚ)` (the order of a torus over a
finite field, AdelicAlgebraicGroups §2.4) and `V_ℓ T = X_*(T) ⊗ ℚ_ℓ(1)`, so both give the roots `ζ/q`
for the eigenvalues `ζ` of `φ`, roots of unity. For `B`, 1.2 gives `#B(𝔽_{q^r}) = ∏(1 − α_i^r)`, and
`∏(1 − α_i^(−r)) = #B(𝔽_{q^r})/q^(rg)` because `∏ α_i = q^g` and the number `2g` of roots is even;
geometric Frobenius acts on `V_ℓ B` as `π_B⁻¹`, with eigenvalues `α_i⁻¹` of absolute value `q^(−1/2)`
(WeightsInEtaleCohomology §2.1); this also gives (c).
*Needs:* 1.2; NeronModelsAndSemistableAbelianVarieties §2.3; ReductiveGroupsPartII §RG2.3.7;
AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3; AdelicAlgebraicGroups §2.4;
WeightsInEtaleCohomology §2.1; Tau Ceti `TauCeti.GroupScheme.surjective_langMap`, `TauCeti.TateModule`; Mathlib
`FiniteField.algEquivExtension`.

**Checks.**

- `𝔾_m`: `#𝔾_m(𝔽_{q^r})/q^r = 1 − q^(−r)`, so `P^geom = X − 1/q`; the arithmetic polynomial `X − q` has
  the root `q` with `q² > 1/q`, so the root bound excludes the arithmetic convention.
- `𝔾_a` and the trivial group have every normalized count `1` and `P^geom = 1`.
- For an elliptic curve with `#E(K) = q + 1 − a`, `P^geom_E = X² − (a/q)X + 1/q = q⁻¹·X²·P_E(1/X)`,
  with `P_E = T² − aT + q`.
- (non-example) The constant group `ℤ/2` (smooth, not geometrically connected) has every count `2`,
  while `∏(1 − α^r) → 1` as `r → ∞` when every `|α| < 1`: no polynomial has these counts, so geometric
  connectedness is needed.
