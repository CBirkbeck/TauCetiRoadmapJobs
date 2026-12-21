module

public import Mathlib.Algebra.Category.ModuleCat.Sheaf.Generators
public import Mathlib.AlgebraicGeometry.Morphisms.Finite
public import Mathlib.AlgebraicGeometry.Morphisms.Flat
public import Mathlib.AlgebraicGeometry.Morphisms.Proper
public import TauCeti.AlgebraicGeometry.Cohomology.Basic
public import TauCeti.AlgebraicGeometry.LineBundle.Ample
public import TauCeti.AlgebraicGeometry.LineBundle.Power
public import TauCeti.AlgebraicGeometry.LineBundle.Pullback
public import TauCeti.AlgebraicGeometry.VectorBundle.Dual.Basic

/-!
# Rank gaps on thick crosses, part I: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the
pinned Mathlib and Tau Ceti, the headline theorems of the roadmap that are statable there, each
with `sorry`, together with the two definitions their statements need: regularity of an
`𝒪_X`-module for a line bundle (`IsRegularAt`) and the bound of a vector bundle (`HasBound`),
README §0.4.

The stated headline is **uniform regularity** (README §0.4(b)–(e)): on a scheme proper over a
Noetherian ring with an ample line bundle, global generation, tensor products, pull-backs and
direct images along finite flat morphisms move regularity bounds by constants that depend only on
the polarised schemes and maps, never on the module or its rank; and for a finite flat
endomorphism `Q` with `Q^*L ≅ L^q`, `q ≥ 2`, one constant serves every iterate of `Q`. Global
generation of an `𝒪_X`-module is the existence of Mathlib's `SheafOfModules.GeneratingSections`,
and the dual of a module is its internal Hom into `𝒪_X`, which for a finite locally free module is
Tau Ceti's `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`.

The following headline theorems are not statable at the pinned libraries.

* *The bridge* (README §2.7): the twisted lines of curvature `g` with `n`-th power 1 form a
  `μ_n`-banded gerbe whose class is `[g] ∈ H²(X, μ_n)`; twisted bundles of charge `g^a` are
  equivalent to the locally free twisted modules of weight `a mod n` on it; and `g` is a curvature
  at the generic point of an integral `X` exactly when its Brauer class vanishes there. Its
  carriers are the rings of unit cochains `Γ(X, G^{i+1}(𝒪_X))` of the Godement resolution of the
  structure sheaf on the small étale site, built over all geometric points with algebraically
  closed fields (README §§0.3, 2.1), which neither library constructs (Tau Ceti's Godement
  resolution lives on topological spaces), and twisted modules of a weight on a banded gerbe
  (HeightsRationalPointsAndObstructions §2.6a), which neither library has.
* *The rank-one threshold* (README §5.1) and the barrier (README §5.2): their statements are
  about twisted bundles of opposite charges `g`, `g⁻¹`, that is invertible matrices over the
  Godement cochain ring `C¹(X)` above, and about generic lines of `g`, and need that ring.
* *Regular alphabets* (README §4.2): its statement needs boards (README §§1.2–1.3, with the
  morphism `[y : w]` from the curve to the projective line and tilts carrying specified
  isomorphisms of line bundles), levels of the Godement cochain model (README §2.8), and batches
  of twisted classes (README §2.9), none of which has a carrier at the pins.
-/

@[expose] public section

namespace TauCetiRoadmap.RankGapsOnThickCrosses

noncomputable section

open CategoryTheory MonoidalCategory MonoidalClosed AlgebraicGeometry
open TauCeti.AlgebraicGeometry TauCeti.AlgebraicGeometry.Scheme.Modules

universe u

/-! ## Layer 0: General inputs: direct images, Godement cochains, regularity, Frobenius -/

/-- An `𝒪_X`-module `M` is *`L`-regular at `b`* if `H^i(X, M ⊗ L^n) = 0` for all `i > 0` and all
integers `n ≥ b`. There is no shift by the dimension: on `ℙ^N` over a field with `L = 𝒪(1)`, a
Castelnuovo–Mumford `m`-regular module is `L`-regular at `m − 1` (README §0.4). -/
def IsRegularAt {X : Scheme.{u}} (L : InvertibleSheaf X) (M : X.Modules) (b : ℤ) : Prop :=
  ∀ i : ℕ, 0 < i → ∀ n : ℤ, b ≤ n → Subsingleton (Cohomology (M ⊗ (L.tensorZPow n).obj) i)

/-- An `𝒪_X`-module `M` *has bound `b`* for `L` if `M` and its dual `𝓗om(M, 𝒪_X)` are both
`L`-regular at `b`. It is used for vector bundles, where the dual is the dual vector bundle
(README §0.4). -/
def HasBound {X : Scheme.{u}} (L : InvertibleSheaf X) (M : X.Modules) (b : ℤ) : Prop :=
  IsRegularAt L M b ∧ IsRegularAt L ((ihom M).obj (𝟙_ X.Modules)) b

/-- **Uniform regularity: generation** (README §0.4(b)). Let `X` be proper over a Noetherian ring
and `L` an ample line bundle on `X`. There is `C ≥ 0` such that, for every coherent `𝒪_X`-module
`M` that is `L`-regular at `b`, the twist `M ⊗ L^t` is globally generated for every `t ≥ b + C`. -/
theorem exists_generatingSections_of_isRegularAt {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X : Scheme.{u}} (π : X ⟶ Spec (.of R)) [IsProper π]
    (L : InvertibleSheaf X) (hL : (LineBundleClass.mk L).IsAmple) :
    ∃ C : ℕ, ∀ (M : X.Modules) [M.IsQuasicoherent] [M.IsFiniteType] (b : ℤ),
      IsRegularAt L M b → ∀ t : ℤ, b + C ≤ t →
        Nonempty (SheafOfModules.GeneratingSections (M ⊗ (L.tensorZPow t).obj)) := by
  sorry

/-- **Uniform regularity: the tensor rule** (README §0.4(c)). Let `X` be proper over a Noetherian
ring and `L` an ample line bundle on `X`. There is `C ≥ 0` such that, for every finite locally
free `M` that is `L`-regular at `a` and every coherent `N` that is `L`-regular at `b`, the tensor
product `M ⊗ N` is `L`-regular at `a + b + C`. -/
theorem exists_isRegularAt_tensor {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X : Scheme.{u}} (π : X ⟶ Spec (.of R)) [IsProper π]
    (L : InvertibleSheaf X) (hL : (LineBundleClass.mk L).IsAmple) :
    ∃ C : ℕ, ∀ (M N : X.Modules), Scheme.Modules.isFiniteLocallyFree X M →
      ∀ [N.IsQuasicoherent] [N.IsFiniteType] (a b : ℤ),
        IsRegularAt L M a → IsRegularAt L N b → IsRegularAt L (M ⊗ N) (a + b + C) := by
  sorry

/-- **Uniform regularity: the pull-back rule** (README §0.4(d)). Let `X` and `Y` be proper over
Noetherian rings, with ample line bundles `L` on `X` and `K` on `Y`. There is `C ≥ 0` such that,
for every morphism `g : Y ⟶ X` and every `q > 0` with `g^*L ≅ K^q`, and every finite locally free
`M` on `X` that is `L`-regular at `b`, the pull-back `g^*M` is `K`-regular at `q·(b + C)`. -/
theorem exists_isRegularAt_pullback {R S : Type u} [CommRing R] [IsNoetherianRing R]
    [CommRing S] [IsNoetherianRing S]
    {X Y : Scheme.{u}} (πX : X ⟶ Spec (.of R)) [IsProper πX] (πY : Y ⟶ Spec (.of S)) [IsProper πY]
    (L : InvertibleSheaf X) (hL : (LineBundleClass.mk L).IsAmple)
    (K : InvertibleSheaf Y) (hK : (LineBundleClass.mk K).IsAmple) :
    ∃ C : ℕ, ∀ (g : Y ⟶ X) (q : ℕ), 0 < q →
      Nonempty (((InvertibleSheaf.pullback g).obj L).obj ≅ (K.tensorZPow q).obj) →
      ∀ (M : X.Modules), Scheme.Modules.isFiniteLocallyFree X M → ∀ b : ℤ,
        IsRegularAt L M b → IsRegularAt K ((Scheme.Modules.pullback g).obj M) (q * (b + C)) := by
  sorry

/-- **Uniform regularity: the push rule** (README §0.4(e)). Let `f : X ⟶ Y` be finite and flat,
`Y` proper over a Noetherian ring with an ample line bundle `K`, and `L` a line bundle on `X` with
`f^*K ≅ L^r`, `r > 0`. There is `C ≥ 0` such that, for every finite locally free `M` on `X` with
bound `r·d` for `L`, the direct image `f_*M` has bound `d + C` for `K`. -/
theorem exists_hasBound_pushforward {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X Y : Scheme.{u}} (f : X ⟶ Y) [IsFinite f] [Flat f]
    (πY : Y ⟶ Spec (.of R)) [IsProper πY]
    (K : InvertibleSheaf Y) (hK : (LineBundleClass.mk K).IsAmple)
    (L : InvertibleSheaf X) (r : ℕ) (hr : 0 < r)
    (e : ((InvertibleSheaf.pullback f).obj K).obj ≅ (L.tensorZPow r).obj) :
    ∃ C : ℕ, ∀ (M : X.Modules), Scheme.Modules.isFiniteLocallyFree X M → ∀ d : ℤ,
      HasBound L M (r * d) → HasBound K ((Scheme.Modules.pushforward f).obj M) (d + C) := by
  sorry

/-- **Uniform regularity: iterates of a finite flat endomorphism** (README §0.4(e), used in
§3.1(iv)). Let `X` be proper over a Noetherian ring, `L` an ample line bundle on `X`, and
`Q : X ⟶ X` finite and flat with `Q^*L ≅ L^q`, `q ≥ 2`. There is one `C ≥ 0` such that, for every
`n`, every finite locally free `M` with bound `q^n·d` for `L` has direct image `(Q^n)_*M` of bound
`d + C`. -/
theorem exists_hasBound_pushforward_iterate {R : Type u} [CommRing R] [IsNoetherianRing R]
    {X : Scheme.{u}} (π : X ⟶ Spec (.of R)) [IsProper π]
    (L : InvertibleSheaf X) (hL : (LineBundleClass.mk L).IsAmple)
    (Q : X ⟶ X) [IsFinite Q] [Flat Q] (q : ℕ) (hq : 2 ≤ q)
    (e : ((InvertibleSheaf.pullback Q).obj L).obj ≅ (L.tensorZPow q).obj) :
    ∃ C : ℕ, ∀ (n : ℕ) (M : X.Modules), Scheme.Modules.isFiniteLocallyFree X M → ∀ d : ℤ,
      HasBound L M (q ^ n * d) →
        HasBound L ((Scheme.Modules.pushforward Q).obj^[n] M) (d + C) := by
  sorry

end

end TauCetiRoadmap.RankGapsOnThickCrosses
