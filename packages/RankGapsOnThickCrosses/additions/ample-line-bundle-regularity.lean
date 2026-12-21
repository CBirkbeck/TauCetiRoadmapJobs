import TauCeti.AlgebraicGeometry.Cohomology.Basic
import TauCeti.AlgebraicGeometry.LineBundle.Ample
import TauCeti.AlgebraicGeometry.LineBundle.Power
import TauCeti.AlgebraicGeometry.LineBundle.Pullback
import TauCeti.AlgebraicGeometry.VectorBundle.Dual.Basic

/-- An `𝒪_X`-module `M` is *`L`-regular at `b`* if `H^i(X, M ⊗ L^n) = 0` for all `i > 0` and all
integers `n ≥ b`. There is no shift by the dimension: on `ℙ^N` over a field with `L = 𝒪(1)`, a
Castelnuovo–Mumford `m`-regular module is `L`-regular at `m − 1` (README §1.8). -/
def TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt.{u}
    {X : AlgebraicGeometry.Scheme.{u}} (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X)
    (M : X.Modules) (b : ℤ) : Prop :=
  ∀ i : ℕ, 0 < i → ∀ n : ℤ, b ≤ n →
    Subsingleton (TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology
      (CategoryTheory.MonoidalCategoryStruct.tensorObj M (L.tensorZPow n).obj) i)

/-- An `𝒪_X`-module `M` *has bound `b`* for `L` if `M` and its dual `𝓗om(M, 𝒪_X)` are both
`L`-regular at `b`. It is used for vector bundles, where the dual is the dual vector bundle
(README §1.8). -/
def TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.HasBound.{u}
    {X : AlgebraicGeometry.Scheme.{u}} (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X)
    (M : X.Modules) (b : ℤ) : Prop :=
  TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt L M b ∧
    TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt L
      ((CategoryTheory.ihom M).obj (CategoryTheory.MonoidalCategoryStruct.tensorUnit X.Modules)) b

/-- **Uniform regularity: generation** (README §1.8(b)). Let `X` be proper over a Noetherian ring
and `L` an ample line bundle on `X`. There is `C ≥ 0` such that, for every coherent `𝒪_X`-module
`M` that is `L`-regular at `b`, the twist `M ⊗ L^t` is globally generated for every `t ≥ b + C`. -/
theorem TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.exists_generatingSections_of_isRegularAt.{u}
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X : AlgebraicGeometry.Scheme.{u}} (π : X ⟶ AlgebraicGeometry.Spec (CommRingCat.of R))
    [AlgebraicGeometry.IsProper π] (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X)
    (hL : (TauCeti.AlgebraicGeometry.LineBundleClass.mk L).IsAmple) :
    ∃ C : ℕ, ∀ (M : X.Modules) [M.IsQuasicoherent] [M.IsFiniteType] (b : ℤ),
      TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt
          L M b → ∀ t : ℤ, b + C ≤ t →
        Nonempty (SheafOfModules.GeneratingSections
          (CategoryTheory.MonoidalCategoryStruct.tensorObj M (L.tensorZPow t).obj)) := by
  sorry

/-- **Uniform regularity: the tensor rule** (README §1.8(c)). Let `X` be proper over a Noetherian
ring and `L` an ample line bundle on `X`. There is `C ≥ 0` such that, for every finite locally
free `M` that is `L`-regular at `a` and every coherent `N` that is `L`-regular at `b`, the tensor
product `M ⊗ N` is `L`-regular at `a + b + C`. -/
theorem TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.exists_isRegularAt_tensor.{u}
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X : AlgebraicGeometry.Scheme.{u}} (π : X ⟶ AlgebraicGeometry.Spec (CommRingCat.of R))
    [AlgebraicGeometry.IsProper π] (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X)
    (hL : (TauCeti.AlgebraicGeometry.LineBundleClass.mk L).IsAmple) :
    ∃ C : ℕ, ∀ (M N : X.Modules), AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree X M →
      ∀ [N.IsQuasicoherent] [N.IsFiniteType] (a b : ℤ),
        TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt
            L M a →
          TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt
            L N b →
          TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt
            L (CategoryTheory.MonoidalCategoryStruct.tensorObj M N) (a + b + C) := by
  sorry

/-- **Uniform regularity: the pull-back rule** (README §1.8(d)). Let `X` and `Y` be proper over
Noetherian rings, with ample line bundles `L` on `X` and `K` on `Y`. There is `C ≥ 0` such that,
for every morphism `g : Y ⟶ X` and every `q > 0` with `g^*L ≅ K^q`, and every finite locally free
`M` on `X` that is `L`-regular at `b`, the pull-back `g^*M` is `K`-regular at `q·(b + C)`. -/
theorem TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.exists_isRegularAt_pullback.{u}
    {R S : Type u} [CommRing R] [IsNoetherianRing R] [CommRing S] [IsNoetherianRing S]
    {X Y : AlgebraicGeometry.Scheme.{u}}
    (πX : X ⟶ AlgebraicGeometry.Spec (CommRingCat.of R)) [AlgebraicGeometry.IsProper πX]
    (πY : Y ⟶ AlgebraicGeometry.Spec (CommRingCat.of S)) [AlgebraicGeometry.IsProper πY]
    (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X)
    (hL : (TauCeti.AlgebraicGeometry.LineBundleClass.mk L).IsAmple)
    (K : TauCeti.AlgebraicGeometry.InvertibleSheaf Y)
    (hK : (TauCeti.AlgebraicGeometry.LineBundleClass.mk K).IsAmple) :
    ∃ C : ℕ, ∀ (g : Y ⟶ X) (q : ℕ), 0 < q →
      Nonempty (((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback g).obj L).obj ≅
        (K.tensorZPow q).obj) →
      ∀ (M : X.Modules), AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree X M → ∀ b : ℤ,
        TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt
            L M b →
          TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.IsRegularAt
            K ((AlgebraicGeometry.Scheme.Modules.pullback g).obj M) (q * (b + C)) := by
  sorry

/-- **Uniform regularity: the push rule** (README §1.8(e)). Let `f : X ⟶ Y` be finite and flat,
`Y` proper over a Noetherian ring with an ample line bundle `K`, and `L` a line bundle on `X` with
`f^*K ≅ L^r`, `r > 0`. There is `C ≥ 0` such that, for every finite locally free `M` on `X` with
bound `r·d` for `L`, the direct image `f_*M` has bound `d + C` for `K`. -/
theorem TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.exists_hasBound_pushforward.{u}
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X Y : AlgebraicGeometry.Scheme.{u}} (f : X ⟶ Y) [AlgebraicGeometry.IsFinite f]
    [AlgebraicGeometry.Flat f]
    (πY : Y ⟶ AlgebraicGeometry.Spec (CommRingCat.of R)) [AlgebraicGeometry.IsProper πY]
    (K : TauCeti.AlgebraicGeometry.InvertibleSheaf Y)
    (hK : (TauCeti.AlgebraicGeometry.LineBundleClass.mk K).IsAmple)
    (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X) (r : ℕ) (hr : 0 < r)
    (e : ((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback f).obj K).obj ≅
      (L.tensorZPow r).obj) :
    ∃ C : ℕ, ∀ (M : X.Modules), AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree X M →
      ∀ d : ℤ,
        TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.HasBound
            L M (r * d) →
          TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.HasBound
            K ((AlgebraicGeometry.Scheme.Modules.pushforward f).obj M) (d + C) := by
  sorry

/-- **Uniform regularity: iterates of a finite flat endomorphism** (README §1.8(e)). Let `X` be
proper over a Noetherian ring, `L` an ample line bundle on `X`, and `Q : X ⟶ X` finite and flat
with `Q^*L ≅ L^q`, `q ≥ 2`. There is one `C ≥ 0` such that, for every `n`, every finite locally
free `M` with bound `q^n·d` for `L` has direct image `(Q^n)_*M` of bound `d + C`. -/
theorem TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.exists_hasBound_pushforward_iterate.{u}
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X : AlgebraicGeometry.Scheme.{u}} (π : X ⟶ AlgebraicGeometry.Spec (CommRingCat.of R))
    [AlgebraicGeometry.IsProper π] (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X)
    (hL : (TauCeti.AlgebraicGeometry.LineBundleClass.mk L).IsAmple)
    (Q : X ⟶ X) [AlgebraicGeometry.IsFinite Q] [AlgebraicGeometry.Flat Q] (q : ℕ) (hq : 2 ≤ q)
    (e : ((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback Q).obj L).obj ≅
      (L.tensorZPow q).obj) :
    ∃ C : ℕ, ∀ (n : ℕ) (M : X.Modules), AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree X M →
      ∀ d : ℤ,
        TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.HasBound
            L M (q ^ n * d) →
          TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.HasBound
            L ((AlgebraicGeometry.Scheme.Modules.pushforward Q).obj^[n] M) (d + C) := by
  sorry
