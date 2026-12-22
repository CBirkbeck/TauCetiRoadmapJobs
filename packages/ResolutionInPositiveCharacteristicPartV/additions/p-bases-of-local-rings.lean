/-- The map `(c_e) ↦ Σ_e c_e^p · x^e` of a family `x` in a commutative ring, on finitely supported
families indexed by the exponents `e` of finite support with `e_i < p` for every `i`
(README 0.27). -/
def TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.pMonomialSum (p : ℕ) {R : Type*}
    [CommRing R] {ι : Type*} (x : ι → R) (c : {e : ι →₀ ℕ // ∀ i, e i < p} →₀ R) : R :=
  c.sum fun e a ↦ a ^ p * e.1.prod fun i n ↦ x i ^ n

/-- A family is *p-independent* when its p-monomial map is injective (README 0.27). -/
def TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPIndependentFamily (p : ℕ) {R : Type*}
    [CommRing R] {ι : Type*} (x : ι → R) : Prop :=
  Function.Injective (TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.pMonomialSum p x)

/-- A family is *p-spanning* when its p-monomial map is surjective (README 0.27). -/
def TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPSpanningFamily (p : ℕ) {R : Type*}
    [CommRing R] {ι : Type*} (x : ι → R) : Prop :=
  Function.Surjective (TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.pMonomialSum p x)

/-- A family is a *p-basis* when its p-monomial map is bijective (README 0.27). -/
def TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasisFamily (p : ℕ) {R : Type*}
    [CommRing R] {ι : Type*} (x : ι → R) : Prop :=
  Function.Bijective (TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.pMonomialSum p x)

/-- **A ring with a p-basis is formally smooth over a perfect base** (README 0.27(a)): for a perfect
ring `k` of characteristic `p` and a `k`-algebra `R` with a p-basis, `R` is formally smooth over
`k`. -/
theorem TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.formallySmooth_of_isPBasisFamily
    (p : ℕ) [Fact p.Prime] (k : Type*) {R : Type*} [CommRing k] [CharP k p] [PerfectRing k p]
    [CommRing R] [Algebra k R] {ι : Type*} {x : ι → R}
    (hx : TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasisFamily p x) :
    Algebra.FormallySmooth k R := by
  sorry

/-- **p-basis members in the maximal ideal are parameters** (README 0.27(b)): in a local ring of
characteristic `p` with a p-basis, the classes in `𝔪/𝔪²` of the members of the p-basis lying in the
maximal ideal are linearly independent over the residue field. -/
theorem TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.linearIndependent_cotangent_of_isPBasisFamily
    (p : ℕ) [Fact p.Prime] {R : Type*} [CommRing R] [IsLocalRing R] [CharP R p] {ι : Type*}
    {x : ι → R} (hx : TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasisFamily p x) :
    LinearIndependent (IsLocalRing.ResidueField R)
      (fun i : {i // x i ∈ IsLocalRing.maximalIdeal R} ↦
        (IsLocalRing.maximalIdeal R).toCotangent ⟨x i, i.2⟩) := by
  sorry

/-- **Small p-spanning families of local rings** (README 0.27(c)): for a perfect field `k` of
characteristic `p` and a local `k`-algebra `R` essentially of finite type, a finite p-spanning
family with at most `trdeg_k R` members is a p-basis, and `R` is regular. -/
theorem TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.isPBasisFamily_of_isPSpanningFamily
    (p : ℕ) [Fact p.Prime] (k : Type*) {R : Type*} [Field k] [CharP k p] [PerfectField k]
    [CommRing R] [IsLocalRing R] [Algebra k R] [Algebra.EssFiniteType k R] {ι : Type*} [Finite ι]
    {x : ι → R} (hx : TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPSpanningFamily p x)
    (hcard : (Nat.card ι : Cardinal) ≤ Algebra.trdeg k R) :
    TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasisFamily p x ∧
      IsRegularLocalRing R := by
  sorry
