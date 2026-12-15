module

public import Mathlib.AlgebraicGeometry.Morphisms.Smooth
public import TauCeti.AlgebraicGeometry.Blowup.IdealSheaf
public import TauCeti.AlgebraicGeometry.Morphisms.IsoLocus
public import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Cartier.Inverse

/-!
# The minimal model program, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together with
the two notions they need: `ℚ`-factoriality (README 0.1) and small morphisms (README 1.1).

Stated here, from the headline on the Atiyah flop (README 2.4): the two blow-ups of the threefold
node along its planes are smooth over the field and small over the node
(`smooth_and_isSmall_blowup_plane`), and the node is not `ℚ`-factorial (`not_isQFactorial_node`).

Not statable at the pins:

* *Log pullbacks* (README 0.3): the pins have no dualizing complexes, no upper shriek functor and no
  canonical sheaf of a normal scheme, so neither `K_X` nor `K_Y` nor the log pullback can be
  formed.
* *The rest of the Atiyah flop* (README 2.4): crepancy needs the canonical divisor of the singular
  node, which the pins lack. The degree `F·ℓ = −1` needs the fibre over the vertex as a scheme over
  the field together with the class of the exceptional ideal on it, which would be an ad hoc
  encoding of one example rather than the README's notion. The flop relation needs `D`-flips, that
  is relative ampleness of `ℝ`-Cartier strict transforms, which the pins lack.
* *A run with scaling* (README 4.2): the pins have no extremal contractions of a pair, no runs of
  the program and no Mori fibre spaces.
* *Cox sheaves* (README 5.1): the pins have no sheaf of algebras graded by the class group and no
  quotient of such a sheaf by a homogeneous ideal sheaf.
-/

@[expose] public noncomputable section

open AlgebraicGeometry CategoryTheory Order MvPolynomial

namespace TauCetiRoadmap.MinimalModelProgramDictionary

universe u

/-! ## Layer 0: Divisors, canonical divisors and singularities of pairs -/

/-- An integral Noetherian scheme `X` is `ℚ`-factorial when every Weil divisor is
`ℚ`-Cartier: some positive multiple of it is the Weil divisor of a Cartier divisor (README 0.1). -/
def IsQFactorial (X : Scheme.{u}) [IsIntegral X] [IsNoetherian X] : Prop :=
  ∀ D : TauCeti.AlgebraicGeometry.SchemeWeilDivisor X, ∃ m : ℕ, 0 < m ∧
    m • D ∈ (TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom (X := X)).range

/-! ## Layer 1: Birational maps, contractions and cones -/

/-- A morphism `f : Y ⟶ X` is small when every point of its exceptional locus, the complement of
the preimage of the largest open of `X` over which `f` is an isomorphism, has codimension at
least two (README 1.1). -/
def IsSmall {X Y : Scheme.{u}} (f : Y ⟶ X) : Prop :=
  ∀ y : Y, f.base y ∉ f.isoLocus → 2 ≤ coheight y

/-! ## Layer 2: Elementary birational operations -/

/-- The coordinate ring `k[x, y, z, w]/(xy − zw)` of the threefold node `Z = V(xy − zw)`, with the
variables `0, 1, 2, 3` standing for `x, y, z, w` (README 2.4). -/
abbrev nodeRing (k : Type u) [Field k] : Type u :=
  MvPolynomial (Fin 4) k ⧸ Ideal.span {(X 0 * X 1 - X 2 * X 3 : MvPolynomial (Fin 4) k)}

/-- The ideal sheaf on the threefold node `Z` of the plane `V(x, t)`, where `t` is the image of
the variable `j`; the blow-ups of the planes `V(x, z)` (`j = 2`) and `V(x, w)` (`j = 3`) are the
two small resolutions of the Atiyah flop (README 2.4). -/
def planeIdealSheaf (k : Type u) [Field k] (j : Fin 4) :
    (Spec (.of (nodeRing k))).IdealSheafData :=
  Scheme.IdealSheafData.ofIdealTop
    ((Ideal.span {Ideal.Quotient.mk _ (X 0), Ideal.Quotient.mk _ (X j)} : Ideal (nodeRing k)).map
      (Scheme.ΓSpecIso (.of (nodeRing k))).inv.hom)

/-- **The Atiyah flop, its two resolutions** (README 2.4 (i)). Over any field `k`, the blow-ups
`X = Bl_(x,z) Z` and `X⁺ = Bl_(x,w) Z` of the threefold node `Z = V(xy − zw) ⊂ 𝔸⁴_k` are smooth
over `k` and small over `Z`. -/
theorem smooth_and_isSmall_blowup_plane (k : Type u) [Field k] (j : Fin 4)
    (hj : j = 2 ∨ j = 3) :
    Smooth ((planeIdealSheaf k j).blowupToBase ≫
        Spec.map (CommRingCat.ofHom (algebraMap k (nodeRing k)))) ∧
      IsSmall (planeIdealSheaf k j).blowupToBase := by
  sorry

/-- **The threefold node is not `ℚ`-factorial** (README 0.1 and 2.4 (v)). For a field `k`, some
Weil divisor of `Z = V(xy − zw) ⊂ 𝔸⁴_k` has no positive multiple that is Cartier; the README's
witness is the plane `V(x, z)`. The instance argument records that `k[x, y, z, w]/(xy − zw)` is a
domain, which holds because `xy − zw` is irreducible, so that the Weil divisors of `Z` are
defined. -/
theorem not_isQFactorial_node (k : Type u) [Field k] [IsDomain (nodeRing k)] :
    ¬ IsQFactorial (Spec (.of (nodeRing k))) := by
  sorry

end TauCetiRoadmap.MinimalModelProgramDictionary
