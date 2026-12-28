### 5.9 The local Euler polynomial through the identity component

Let `K` be a nonarchimedean local field with ring of integers `R`, residue field `k` of cardinality
`q`, `A` an abelian variety over `K` with Néron model `N` over `R`, `N⁰` its identity component (2.1)
and `ℓ ≠ char k`. Prove that reduction identifies `V_ℓ A(K^sep)^(I)` with `V_ℓ N⁰_k(k̄)`, equivariantly
for the decomposition group, which acts on the special-fibre side through `Gal(k̄/k)`, and that the
local Euler polynomial `P_v(A, T)` of ArithmeticGaloisRepresentations §6.3 **Local Euler factors** is
`det(1 − qT·Frob_q | V_ℓ N⁰_k(k̄))`, with `Frob_q` geometric Frobenius. No semistability is
assumed: the formula holds for every reduction type, and the integrality and independence of `ℓ`
of 5.6 are not used.

Route. Let `R^sh` be the strict henselisation of `R`, with fraction field `K^sh`, the maximal
unramified extension, and residue field `k̄` (`k` is finite, hence perfect). Galois descent on the
torsion of order prime to `char K` gives `A[ℓ^n](K^sep)^I = A[ℓ^n](K^sh)`, so
`V_ℓ A(K^sep)^I = V_ℓ A(K^sh)`. The base change of `N` to `R^sh` is the Néron model of `A_(K^sh)`
(1.10), so `A(K^sh) = N(R^sh)` by the mapping property (1.1). Reduction `N(R^sh)[ℓ^n] → N_k(k̄)[ℓ^n]` is
bijective (5.8, `R^sh` being henselian), and `N⁰_k(k̄)` has finite index in `N_k(k̄)`, the quotient
being the component group (2.2), so `V_ℓ N⁰_k(k̄) = V_ℓ N_k(k̄)`. These maps commute with the
decomposition group. Finally `H¹_ℓ(A) = Hom(V_ℓ A, ℚ_ℓ)` (ArithmeticGaloisRepresentations §6.3), and a
polarization defined over `K` with the dual pairing identifies it with `V_ℓ A(−1)` equivariantly
(AbelianSchemesAndArithmeticModuli §A4.1, the dual and polarized pairings); such a polarization exists,
as `A` is projective over `K` (AbelianSchemesAndArithmeticModuli §A2.8 (1)) and an ample `L` on `A` gives
the polarization `φ_L` (AbelianSchemesAndArithmeticModuli §A2.5). Inertia acts trivially on
`ℚ_ℓ(−1)` and geometric Frobenius acts on it by `q`, so
`(H¹_ℓ)^I ≅ V_ℓ A(K^sep)^I ⊗ ℚ_ℓ(−1)` with `Frob_q` acting as `q` times its action on the first factor,
which gives the formula.
*Needs:* 1.1, 1.10, 2.1, 2.2, 5.8; ArithmeticGaloisRepresentations §6.3 **Local Euler factors**;
AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.1.

**Checks.**

- Split multiplicative reduction: `N⁰_k = 𝔾_m`, geometric Frobenius acts on `V_ℓ 𝔾_m(k̄) = ℚ_ℓ(1)` by
  `1/q`, and `det(1 − qT·q⁻¹) = 1 − T`, the factor of 5.6.
- Nonsplit multiplicative reduction: `N⁰_k` is the norm-one torus of the quadratic extension of `k`,
  geometric Frobenius acts by `−1/q`, and the factor is `1 + T`; additive reduction: `N⁰_k` is
  unipotent, `V_ℓ = 0` and the factor is `1`.
- Good elliptic reduction with `#E(k) = q + 1 − a`: the eigenvalues `α⁻¹`, `ᾱ⁻¹` of geometric Frobenius on
  `V_ℓ E(k̄)` give `(1 − qα⁻¹T)(1 − qᾱ⁻¹T) = (1 − ᾱT)(1 − αT) = 1 − aT + qT²`, the factor of 5.0c.
- (non-example) Without the factor `q`, split multiplicative reduction would give `1 − T/q`, which is
  not the factor `1 − T` of 5.6.
