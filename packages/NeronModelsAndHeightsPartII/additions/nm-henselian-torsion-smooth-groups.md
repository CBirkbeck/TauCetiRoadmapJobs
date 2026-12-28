### 5.8 Torsion of a smooth commutative group over a henselian local ring

Let `R` be a henselian local ring with residue field `k`, `G` a smooth commutative group scheme over
`R` and `n` a positive integer invertible in `R`. Prove that reduction `G(R)[n] → G(k)[n]` is
bijective; hence, for every prime `ℓ` invertible in `R`, reduction induces isomorphisms
`TauCeti.TateModule ℓ (G(R)) ≅ TauCeti.TateModule ℓ (G(k))` and `V_ℓ G(R) ≅ V_ℓ G(k)`. No properness and no discrete
valuation is assumed; 5.0a is the case of an abelian scheme over a henselian discrete valuation ring,
with its Galois equivariance.

Route. Multiplication `[n]` acts on the invariant differentials `ω_G` by `n`, an isomorphism, and
`Ω¹_(G/R)` is the pull-back of `ω_G` (SchemeAndStackFoundations §3.8), so `[n]^*Ω¹_(G/R) → Ω¹_(G/R)` is
an isomorphism; `[n]` is therefore formally étale and locally of finite presentation, hence étale
(SchemeAndStackFoundations §4.1). Its kernel `G[n]`, the base change of `[n]` along the zero section,
is étale over `R`, with `G[n](R) = G(R)[n]` and `G[n](k) = G(k)[n]`. A `k`-point of `G[n]` lies in an
affine open `Spec B` with `B` étale over `R`, and the `R`-algebra maps `B → k` lift uniquely to
`B → R` (SchemeAndStackFoundations §0.14, the section property of henselian local rings): this gives
surjectivity, and two sections with the same reduction both factor through that affine open, `Spec R`
being local, so they agree. The isomorphisms on Tate modules follow level by level, compatibly with
the transition maps.
*Needs:* SchemeAndStackFoundations §§0.14, 3.8 and 4.1; Tau Ceti `TauCeti.TateModule`.

**Checks.**

- `𝔾_m` over `ℤ_3` with `n = 2`: `μ_2(ℤ_3) = {±1}` maps bijectively to `μ_2(𝔽_3) = {1, 2}`.
- (non-example) `𝔾_m` over `ℤ_2` with `n = 2`: `{±1}` maps to the one element `1` of `𝔽_2^×`, and
  `𝔾_a` over `ℤ_p` with `n = p` has `𝔾_a(ℤ_p)[p] = 0` while `𝔾_a(𝔽_p)[p] = 𝔽_p`: invertibility of `n`
  is needed.
- Over the henselian, non-reduced `𝔽_3[ε]/(ε²)` with `n = 2`, `𝔾_a` has zero `2`-torsion on both sides.
