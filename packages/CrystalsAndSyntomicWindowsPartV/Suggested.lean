module

public import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import TauCeti.AlgebraicGeometry.AbelianVariety.Isogeny.Basic
public import TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace
public import TauCeti.AlgebraicGeometry.Frobenius.Basic

/-!
# Crystals and syntomic windows, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, with the few definitions they need.

Stated below: two theorems of commutative algebra, the general form of the determinant bound
whose local case the degree headline uses and the recognition on which the trace headline rests,
and the height-one headline for abelian varieties:

* The determinant over a maximal ideal (README 0.3): for a commutative ring `R`, a maximal ideal
  `𝔪` and a square matrix `M` of size `N` over `R`, `det M ∈ 𝔪 ^ (N − r)`, where `r` is the rank
  of the reduction of `M` modulo `𝔪` over the field `R/𝔪`. Stated as
  `det_mem_maximalIdeal_pow_of_rank`. The degree headline uses only its case of a local ring
  with maximal ideal `pR`, which Tau Ceti has as `Matrix.pow_finrank_residueKer_dvd_det`.
* Recognition by integer resultant tests (README 0.4): over a nonzero commutative ring `R` in
  which every nonzero integer is a non-zero-divisor, with a ring map `ι : ℤ_p → R` and an
  endomorphism `s` whose fixed elements come from `ℤ_p`, a monic `s`-fixed polynomial `P` is the
  image of a monic `Q ∈ ℚ[X]` of the same degree as soon as every nonzero `Res(Q, F)`, `F ∈ ℤ[X]`,
  is an integer dividing `Res(P, F)` in `R`. Stated as `eq_map_of_resultant_tests_of_fixed`.
* Height one (README 1.1 (b)), for abelian varieties: an isogeny `f : A → B` of abelian varieties
  over a field of characteristic `p` whose kernel is killed by Frobenius has degree
  `p ^ (dim ker Tan f)`, the degree being the rank of `f` at the origin of `B`. Stated as
  `isogeny_degree_eq_pow_of_frobenius_kills_kernel`. The structure theorem for finite group
  schemes of height one on which it rests belongs to FiniteFlatGroupsAndIntegralPadicHodgeTheory.

Not statable at the pins:

* Degree against determinant (README 1.1 (e), (f)): for a local reduction `π : R → k` at `p` onto
  a field (which then has characteristic `p`), a model over `π` of a universal vector extension of
  an abelian variety `A` over `k` and a comparison of the crystal at `π`, the degree of every
  isogeny `f : A → A` divides the determinant of its comparison matrix, given the image and degree
  theorems for isogenies and the injectivity of the lift of Verschiebung. Neither library has
  commutative groups given by their points over a base with universal vector extensions with
  coordinates, models of them over a reduction of a weakly complete dagger-finite ring, or the
  packages and comparisons of the crystal. The degree of an isogeny is at the pins (Mathlib's
  rank `Scheme.Hom.finrank` at the origin, Tau Ceti's `TauCeti.GroupScheme.degree`).
* Traces from matrix realisations (README 2.2 (f), (b)): for an abelian variety `G` of dimension
  `g` over a field with `q` elements, a ring homomorphism `ρ : End G → M_2g(R)` with
  `deg f ∣ det ρ(f)` for every isogeny `f`, and `v` acting on geometric points as `q` times the
  geometric Frobenius with `s`-fixed characteristic polynomial, the characteristic polynomial of
  `ρ(v)` is the image of `q^(2g) P_G(X/q)`, given the Frobenius-polynomial hypothesis, the
  determinant identity on Tate modules and the isogeny theorems. Not statable: neither library has
  the Frobenius polynomial `P_G` of a commutative group over a finite field, nor therefore the
  Frobenius-polynomial hypothesis, which is a statement about it; the conclusion is a statement
  about `P_G`.
* The crystalline trace identity (README 2.2 (e), (g)): for an abelian scheme `A` over
  `Spec 𝔽_p[T, T⁻¹]` with a model of its universal vector extension over the weak completion `GW`
  of `ℤ[T, T⁻¹]`, a crystal theory and a field `k` with `p^d` elements,
  `p^d · Σ_(x ∈ 𝔾(k)) tr(A_x) = Σ_(a ∈ k^×) trace(e_a(V) ⋯ e_(a^(p^(d−1)))(V))`. Not statable: the
  crystal theories, models, universal vector extensions and Frobenius traces it speaks of are
  absent at the pins (Tau Ceti has the weak completion `TauCeti.Dagger.weakCompletion` and Mathlib
  the Witt vectors and Teichmüller lifts, which are all of its ring data).
* Height one in its generality (README 1.1 (b)): an isogeny `f` of commutative groups over a field
  of characteristic `p` whose kernel is killed by Frobenius has degree `p ^ (dim ker Tan f)`. Not
  statable beyond abelian varieties: the pins have the degree (`TauCeti.GroupScheme.degree`, the
  rank of the kernel) and the Zariski tangent space at a point of any scheme, but no tangent map
  at the identity, linear over the base field, for a homomorphism of commutative group schemes
  over a field; they have one for homomorphisms of abelian varieties
  (`AbelianVariety.tangentSpaceMap`), and for natural transformations of representable functors
  of points, which are not tied to group schemes over `Spec k` or their degree.
-/

@[expose] public section

namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartV

universe u

open Polynomial

/-! ## Layer 0: Determinants modulo a maximal ideal and recognition by resultant tests -/

/-- **The determinant lies in the power of a maximal ideal given by the corank** (README 0.3).
For a commutative ring `R`, a maximal ideal `𝔪` and a square matrix `M` over `R` indexed by a
finite type of cardinality `N`, `det M ∈ 𝔪 ^ (N − r)`, where `r` is the rank of the reduction of
`M` modulo `𝔪`, a matrix over the field `R/𝔪`. For a local ring whose maximal ideal is generated by
`ϖ` this is Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det`; here `R` need not be local and `𝔪`
need not be principal. -/
theorem det_mem_maximalIdeal_pow_of_rank {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    [DecidableEq n] (𝔪 : Ideal R) [𝔪.IsMaximal] (M : Matrix n n R) :
    M.det ∈ 𝔪 ^ (Fintype.card n - (M.map (Ideal.Quotient.mk 𝔪)).rank) := by
  sorry

/-- **Recognition of a polynomial over a ring with a Frobenius-like endomorphism by integer
resultant tests** (README 0.4). Let `p` be a prime, `R` a nonzero commutative ring in which every
nonzero integer is a non-zero-divisor, `ι : ℤ_p → R` a ring map and `s` a ring endomorphism of `R`
whose fixed elements all lie in the image of `ι`. Let `P ∈ R[X]` be monic and fixed by `s`
coefficientwise, and `Q ∈ ℚ[X]` monic of the same degree, such that for every `F ∈ ℤ[X]` with
`Res(Q, F) ≠ 0` the rational number `Res(Q, F)` is an integer `n` and `n` divides `Res(P, F)` in
`R` (resultants at the natural degrees, `F` mapped to `ℚ[X]` and `R[X]`). Then `Q` has coefficients
in `ℤ_p` and `P` is its image under `ι`: there is `Q₀ ∈ ℤ_p[X]` with image `Q` in `ℚ_p[X]` and
image `P` under `ι`. In particular `P` maps to `Q` under every ring map from `R` to a `ℚ`-algebra.
The formal library's form (OAI26lib, `FrobeniusPolynomials/Recover.lean`, `frobenius_recovery`)
assumes `R` a domain and `s`, `ι` and the ring map injective. -/
theorem eq_map_of_resultant_tests_of_fixed {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R]
    [Nontrivial R] (hR : ∀ n : ℤ, n ≠ 0 → (n : R) ∈ nonZeroDivisors R)
    (ι : ℤ_[p] →+* R) (s : R →+* R) (hs : ∀ x : R, s x = x → x ∈ ι.range)
    {P : R[X]} (hP : P.Monic) (hsP : P.map s = P) {Q : ℚ[X]} (hQ : Q.Monic)
    (hdeg : P.natDegree = Q.natDegree)
    (htest : ∀ F : ℤ[X], Q.resultant (F.map (Int.castRingHom ℚ)) ≠ 0 →
      ∃ n : ℤ, (n : ℚ) = Q.resultant (F.map (Int.castRingHom ℚ)) ∧
        (n : R) ∣ P.resultant (F.map (Int.castRingHom R))) :
    (∃ Q₀ : ℤ_[p][X], Q₀.map (algebraMap ℤ_[p] ℚ_[p]) = Q.map (algebraMap ℚ ℚ_[p]) ∧
        Q₀.map ι = P) ∧
      ∀ (S : Type*) [CommRing S] [Algebra ℚ S] (j : R →+* S),
        P.map j = Q.map (algebraMap ℚ S) := by
  sorry

/-! ## Layer 1: Degrees of isogenies against determinants on the crystal -/

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry in
/-- **The degree of an isogeny whose kernel is killed by Frobenius** (README 1.1 (b), for
abelian varieties). Let `K` be a field of characteristic `p` and `f : A → B` an isogeny of abelian
varieties over `K` such that for every scheme `T` on which `p` vanishes, every point
`t : T → Spec K` and every point `x : T → A` over `t` with `f ∘ x` the zero point of `B` over `t`,
the pullback of `x` along the absolute Frobenius of `T` is the zero point of `A` over the
pullback of `t`. Then the degree of `f`, the rank of `f` at the origin of `B` (as
AbelianDualityAndLifting §2.3 defines it), is `p ^ (dim_K ker Tan f)`, `Tan f` the tangent map at
the identity. Quantifying over schemes `T` is equivalent to quantifying over affine ones, the
condition being local on `T`. The route goes through the structure of finite group schemes of
height one (Demazure, *Lectures on p-divisible groups*, Chapter II, §5; Stix, *A course on finite
flat group schemes and p-divisible groups*, Proposition 48). -/
theorem isogeny_degree_eq_pow_of_frobenius_kills_kernel {K : Type u} [Field K] (p : ℕ)
    [Fact p.Prime] [CharP K p] {A B : AbelianVariety K} (f : A ⟶ B)
    (hf : AbelianVariety.IsIsogeny f)
    (hker : ∀ (T : Scheme.{u}) (hT : (p : Γ(T, ⊤)) = 0) (t : T ⟶ Spec (.of K))
      (x : T ⟶ A.toScheme), x ≫ A.toOver.hom = t →
      x ≫ AbelianVariety.Hom.toSchemeHom f = t ≫ B.zeroSection →
      T.frobenius p hT ≫ x = T.frobenius p hT ≫ t ≫ A.zeroSection) :
    (AbelianVariety.Hom.toSchemeHom f).finrank B.zeroPoint =
      p ^ Module.finrank K (LinearMap.ker (AbelianVariety.tangentSpaceMap f)) := by
  sorry

end TauCetiRoadmap.CrystalsAndSyntomicWindowsPartV
