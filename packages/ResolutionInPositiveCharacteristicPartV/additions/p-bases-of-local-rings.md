### 0.27 p-bases of local rings and regularity over a perfect field

Let `R` be a commutative ring in which `p = 0`, and `x = (x_i)_(i ∈ ι)` a family in `R`. For exponents
`e : ι → {0, …, p − 1}` of finite support write `x^e = ∏ x_i^(e_i)`. The family is *p-independent*,
*p-spanning* or a *p-basis* (`DerivedDeRham.IsPIndependentFamily`, `DerivedDeRham.IsPSpanningFamily`,
`DerivedDeRham.IsPBasisFamily`) when the map `(c_e) ↦ Σ_e c_e^p·x^e` (`DerivedDeRham.pMonomialSum`), on
finitely supported families `(c_e)` of elements of `R`, is injective, surjective or bijective. For a field
and a finite family this is the p-basis of §0.23, which is Tau Ceti `TauCeti.IsPBasis`
(`TauCeti.isPBasis_iff_fintype` for a finite family): Frobenius is injective on a field, so bijectivity
of the map is linear independence and spanning of the p-monomials over the `p`-th powers. The inverse of
the map of a p-basis gives the *Cartier coefficients* `c_e`, which are additive and satisfy
`c_e(a^p·r) = a·c_e(r)`. Prove:

- (a) `DerivedDeRham.formallySmooth_of_isPBasisFamily`: a ring with a p-basis is formally smooth over
  every perfect ring of characteristic `p` of which it is an algebra;
- (b) `DerivedDeRham.linearIndependent_cotangent_of_isPBasisFamily`: in a local ring with a p-basis, the
  members of the p-basis lying in the maximal ideal `𝔪` are part of a regular system of parameters:
  their classes in `𝔪/𝔪²` are linearly independent over the residue field;
- (c) for a perfect field `k` of characteristic `p` and a local `k`-algebra `R` essentially of finite type,
  with residue field `κ`, the `k`-derivations of `R` into `κ` form a space of dimension
  `embdim R + trdeg_k κ`, and `R` is regular exactly when this dimension is at most `trdeg_k R`; and
  (`DerivedDeRham.isPBasisFamily_of_isPSpanningFamily`) a finite p-spanning family with at most
  `trdeg_k R` members is a p-basis, and then `R` is regular.

Route: (a) lift through square-zero extensions: the `p`-th power of a lift does not depend on the lift,
so `r ↦ Σ_e ĉ_e(r)^p·y^e` is a ring map for arbitrary lifts `y_i` of the images of the `x_i`, where
`ĉ_e(r)` is any lift of the image of `c_e(r)`; on the image of the perfect base it is the structure map,
since `c_0(a) = a^(1/p)` there. (b) Derivations into the residue field may be prescribed freely on a
p-basis, by the Leibniz rule on the p-monomials, and they kill `𝔪²`; the derivation dual to a member in
`𝔪` separates its class. (c) The second fundamental sequence `0 → 𝔪/𝔪² → Ω_(R/k) ⊗ κ → Ω_(κ/k) → 0` is
exact on the left because `κ` is formally smooth over the perfect `k`, and `dim_κ Ω_(κ/k) = trdeg_k κ`, a
separating transcendence basis of `κ` over `k` being a p-basis (§0.23); and `trdeg_k R = dim R + trdeg_k κ`.
For the last, `R` need not be a domain: if a nonzero polynomial vanished on an algebraically independent
family modulo each of the finitely many minimal primes `𝔮` of `R`, their product would take a nilpotent
value on it, and a power of the product would vanish on it. So `trdeg_k R` is the largest `trdeg_k(R/𝔮)`,
and for the local domain `R/𝔮`, with residue field `κ`, `trdeg_k(R/𝔮) = dim(R/𝔮) + trdeg_k κ` is the local
dimension formula of a finitely generated `k`-algebra at a prime; the largest `dim(R/𝔮)` is `dim R`.
A derivation kills `p`-th powers, so it is determined by its values on a p-spanning family; at most
`trdeg_k R` members bound the dimension by `trdeg_k R`, so `R` is regular. Then `R` is a domain, and,
being regular, formally smooth over `k`, so `Ω_(R/k)` is free of rank `trdeg_k R`. The differentials of
the family generate it, so they form a basis of `Ω_(R/k)`, hence of the differentials of its fraction
field `L`, so the family is a p-basis of `L` (§0.23) and is p-independent in `R ⊆ L`.

*Needs:* §0.23; Mathlib `Algebra.FormallySmooth`, `IsRegularLocalRing`, `Ideal.toCotangent`,
`Algebra.EssFiniteType`, `Derivation`, `KaehlerDifferential`, `Algebra.trdeg`,
`Algebra.FormallySmooth.of_perfectField`, `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`;
Tau Ceti `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype`,
`KaehlerDifferential.kerCotangentToTensor_injective_of_formallySmooth`,
`Ideal.ringKrullDim_quotient_eq_toNat_trdeg_residueField`,
`PrimeSpectrum.topologicalKrullDimAt_eq_ringKrullDim_localization_add_toNat_trdeg_residueField`,
`TauCeti.formallySmooth_of_isRegularLocalRing`.

**Checks.**

- For `k` perfect and `R = k[t]_(t)`, `{t}` p-spans `R`, `1 = trdeg_k R`, and `t ∈ 𝔪` is a parameter.
- For the local ring `R` of `k[t², t³]` at the origin, the `k`-derivations into `κ = k` form a space of
  dimension `2 > 1 = trdeg_k R`, so `R` is not regular and no single element p-spans `R`.
- The base must be perfect in (a): `𝔽_p(s^(1/p))` has the p-basis `{s^(1/p)}` but is not formally smooth
  over `𝔽_p(s)`, being purely inseparable.
- A nonreduced ring has no p-basis: in `k[η]/(η²)` the map `c ↦ c^p` kills `η`, so the map
  `(c_e) ↦ Σ_e c_e^p·x^e` is never injective.
