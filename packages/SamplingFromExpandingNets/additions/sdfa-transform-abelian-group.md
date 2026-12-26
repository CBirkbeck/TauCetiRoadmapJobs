### 1.3 The transform with values in an abelian group

Let `N ≥ 1`, `Φ_N` the `N`-th cyclotomic polynomial, `A` an abelian group and `ζ` an endomorphism
of `A` with `Φ_N(ζ) = 0`. Then `ζ^N = 1`, so `ζ` is an automorphism, `ζ^m` depends only on `m`
modulo `N`, and `z ↦ ζ^z` is an action of `ℤ/N`; for `N = 2^b` with `b ≥ 1` the condition reads
`ζ^(N/2) = −1`. Define `dftEnd ζ`, the transform of functions `x : ℤ/N → A`, by
`dftEnd ζ x (z) = ∑_t ζ^(z t)(x(t))`, the exponent `z t` computed in `ℤ/N`. Prove `dftEnd_dftEnd`:

- (i) `∑_(z ∈ ℤ/N) ζ^(z a) = 0` for every integer `a` not divisible by `N`. For `N > 1`, `A` an
  integral domain and `ζ` the multiplication by a primitive `N`-th root of unity of `A` (a root of
  `Φ_N`, Mathlib `IsPrimitiveRoot.isRoot_cyclotomic`), the case `a = 1` is Mathlib's
  `IsPrimitiveRoot.geom_sum_eq_zero`.
- (ii) With `ζ⁻¹ = ζ^(N − 1)`, `dftEnd ζ⁻¹ ∘ dftEnd ζ` and `dftEnd ζ ∘ dftEnd ζ⁻¹` are both
  multiplication by `N`. The transform `dftEnd ζ` is injective if and only if `N x = 0` implies
  `x = 0` in `A`, and bijective if and only if multiplication by `N` is bijective on `A`.

Moreover:

- (iii) For a finite abelian group `Γ` of exponent dividing `N` and `Γ* = Hom(Γ, ℤ/N)`:
  `∑_(g ∈ Γ) ζ^(χ(g)) = 0` for `χ ≠ 0`, `∑_(χ ∈ Γ*) ζ^(χ(g)) = 0` for `g ≠ 0`, and the map
  `x ↦ (χ ↦ ∑_g ζ^(χ(g))(x(g)))` followed by `y ↦ (g ↦ ∑_χ ζ^(−χ(g))(y(χ)))` is multiplication by
  `|Γ*| = |Γ|`. For `N = p` prime, `Γ = W` a finite-dimensional vector space over the field of `p`
  elements (so that `Γ*` is its dual) and `ζ` the multiplication by `ψ(1)` on a commutative ring
  `Λ`, where `ψ` is a nondegenerate additive character of FourierDeligneTransform §0.1 (which gives
  `Φ_p(ψ(1)) = 0`), `ζ^(χ(g))` is the multiplication by `ψ(χ(g))`: the first map is the finite
  Fourier transform `𝔉_ψ` of FourierDeligneTransform §0.2, the second is `𝔉_(ψ⁻¹)`, and the
  composite is the inversion stated there, read through `𝔉_(ψ⁻¹) t = (𝔉_ψ t) ∘ [−1]`. The
  hypothesis here is weaker: on `Λ = ℤ/p`, `ζ = 1` has `Φ_p(1) = p = 0`, while `ψ(1) − 1 = 0` is not
  a unit.
- (iv) For an `R`-module `A` and an `R`-linear `ζ` the transforms are `R`-linear. For a complex
  vector space `A` and `ζ` the multiplication by `exp(−2πi/N)`, `dftEnd ζ` is Mathlib's `ZMod.dft`,
  and (ii) is equivalent to its inversion `ZMod.dft_dft`, `𝓕(𝓕f)(j) = N f(−j)`, since `dftEnd ζ⁻¹`
  is `dftEnd ζ` followed by `z ↦ −z`.

Route: `ζ^N = 1` because `Φ_N` divides `X^N − 1` (`Polynomial.cyclotomic.dvd_X_pow_sub_one`),
evaluated at `ζ` in the commutative subring of `End(A)` that `ζ` generates. (i) Put
`k = gcd(a, N)`, `d = N/k > 1`, `o = a/k`, prime to `d`, and `τ = ζ^k`, so that `τ^d = 1` and
`ζ^(z a) = τ^(z o)`: the sum is `(N/d) ∑_(j<d) τ^(o j) = (N/d) ∑_(j<d) τ^j = (N/d) Ψ(ζ)` with
`Ψ = ∑_(j<d) X^(k j)`. By `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd`,
`(X^k − 1) Ψ = X^N − 1` and `Ψ` is the product of the `Φ_m` over the divisors `m` of `N` that do
not divide `k`; `N` is one of them, so `Φ_N` divides `Ψ` in `ℤ[X]` and `Ψ(ζ) = 0`. (ii) The
coefficient of `x(v)` in `dftEnd ζ⁻¹ (dftEnd ζ x)(t)` is `∑_z ζ^(z (v − t))`: `N` for `v = t`, and
`0` otherwise by (i); likewise for the other composite. If `N x₀ = 0` with `x₀ ≠ 0`, the constant
function `x₀` has transform `0` (`N x₀` at `z = 0`, and `0` elsewhere by (i)); since `dftEnd ζ⁻¹`
is `dftEnd ζ` followed by `z ↦ −z`, both are bijective exactly when multiplication by `N` is. (iii)
A nonzero homomorphism to `ℤ/N` from `Γ`, or from `Γ*` (evaluation at `g ≠ 0`, as `Γ*` separates
the points of `Γ`), has an image of some order `d > 1` and fibres of one size, so its sum is a
multiple of `Ψ(ζ)` with `k = N/d`, which is `0` as in (i); the composite is computed as in (ii).

**Checks.**
- `N = 2`: `ζ = −1` on `ℤ` has `Φ_2(ζ) = ζ + 1 = 0`; `dftEnd ζ x = (x₀ + x₁, x₀ − x₁)` and its
  square is multiplication by `2`. It is injective on `ℤ^2` but not onto, its image being
  `{(m, n) : m ≡ n mod 2}`, as (ii) says since `2` is not bijective on `ℤ`. On `A = ℤ/2`,
  `ζ = 1 = −1` has `Φ_2(ζ) = 2 = 0`, and the constant function `1` has transform `0`.
- *`ζ^(N/2) = −1` does not suffice for `N = 6`.* `ζ = −1` on `ℤ` has `ζ³ = −1` but
  `Φ_6(ζ) = ζ² − ζ + 1 = 3`, and `∑_(z<6) ζ^(2z) = 6 ≠ 0` with `a = 2` not divisible by `6`.
- `N = 1`: `Φ_1 = X − 1` forces `ζ = 1`, the transform is the identity of `A`, and (i) is empty.

*Needs:* Mathlib `Polynomial.cyclotomic`, `Polynomial.aeval`, `Polynomial.cyclotomic.dvd_X_pow_sub_one`,
`Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd`, `ZMod.dft`, `ZMod.dft_dft`,
`ZMod.stdAddChar`.
