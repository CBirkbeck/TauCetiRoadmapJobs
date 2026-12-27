module

public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs

/-!
# Restriction to synchronized intervals, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti, the roadmap's headline theorems that are statable there, each with `sorry`,
together with the few definitions they need.

Stated here:

* payloads over every ring (README 2.6(c)): for a ring `R` and finite types `I`, `K`, the map
  `(b, δ) ↦ [b, δ; 0, 1]` from the semidirect product `R^(I×K) ⋊ GL(I, R)` (`Payload`, for the
  action `payloadAction` of `GL(I, R)` by left multiplication) to `GL(I ⊔ K, R)` (`payloadMat`)
  is an injective homomorphism whose image is the set of invertible matrices with lower left block
  `0` and lower right block `1`: `payloadMat_mul_injective_range`. README 2.6(b), the payloads on
  `(I, K)` with integer entries, is its case `R = ℤ`.

Not statable at the pins:

* the bounds on the station field of an elliptic environment and the existence of a staff
  (README 3.8(a), (c′), (d′), (e′)) lack elliptic environments, their jobs and the Galois number
  fields `S_k` (EllipticCurveEnvironments), internal station fields with kits, `dg`, `rd` and
  `Ram` (RestrictionSpacesOfStations), and the bounded universe with its quotation, transfer,
  scales and the scale sequences (HyperfiniteLengthCategories and its Part II);
* the action of moves on actors by the imprimitive action of the wreath product, intertwining the
  shifts of registers (README 2.7(c)–(d)), lacks, beyond these, the cells of README Layer 1:
  racks, packets over the grids of EllipticCurveEnvironments, the radio and its block action;
* the testability of the lanes of a filing and the bound `|lanes|ₕ ≤ Cloud_640000000`
  (README 3.10(c)) lack internal types, internal cardinality and testable types
  (HyperfiniteLengthCategories), the sequences `Slack_i` and `Cloud_i`
  (HyperfiniteLengthCategoriesPartII), and filings, which carry environments and staffs;
* the equality `finish(stage(z)) = params(z)` (README 4.13) lacks, beyond these, station
  parameters (RestrictionSpacesOfStations) and soundstages with their finished parameters
  (InterpolationAtRetainedPlacesPartII).

The statement of the arrangement (README 4.14(b)) is a definition of this roadmap, a proposition
that RestrictionToSynchronizedIntervalsPartVIII proves; it lacks the same carriers, with docks
and stations (RestrictionToSynchronizedIntervals), rolling families and trials
(RestrictionSpacesOfStationsPartIII) and concerts (ExtractionOfGaussianFlags). None of these
carriers is in Mathlib or Tau Ceti at the pins, and this file imports no roadmap's file.
-/

@[expose] public section

namespace TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartII

open Matrix

/-- README 2.6(c): the action of `GL(I, R)` on the additive group `R^(I×K)` of `I × K` matrices
over a ring `R` by left multiplication, `g • δ = g·δ`, written multiplicatively so that it is an
action by automorphisms of `Multiplicative (Matrix I K R)`. -/
def payloadAction (I K R : Type*) [Ring R] [Fintype I] [DecidableEq I] :
    GL I R →* MulAut (Multiplicative (Matrix I K R)) where
  toFun g := AddEquiv.toMultiplicative
    { toFun := fun x => (g : Matrix I I R) * x
      invFun := fun x => (↑g⁻¹ : Matrix I I R) * x
      left_inv := fun x => by
        simp only
        rw [← Matrix.mul_assoc, Units.inv_mul, Matrix.one_mul]
      right_inv := fun x => by
        simp only
        rw [← Matrix.mul_assoc, Units.mul_inv, Matrix.one_mul]
      map_add' := fun x y => Matrix.mul_add _ _ _ }
  map_one' := by
    ext x
    simp
  map_mul' g h := by
    ext x
    simp [Matrix.mul_assoc]

/-- README 2.6(b)–(c): the *payloads* on `(I, K)` over a ring `R`, the semidirect product
`R^(I×K) ⋊ GL(I, R)` for left multiplication. An element `s` has the matrix part
`Multiplicative.toAdd s.left` (the delta) and the invertible part `s.right` (the bend); the law
is `s·t = (bend_s·bend_t, bend_s·delta_t + delta_s)`. -/
abbrev Payload (I K R : Type*) [Ring R] [Fintype I] [DecidableEq I] :=
  Multiplicative (Matrix I K R) ⋊[payloadAction I K R] GL I R

/-- README 2.6(b)–(c): the block upper triangular matrix `mat(s) = [bend, delta; 0, 1]` of a
payload `s`, as an element of `GL(I ⊔ K, R)`, with inverse `[bend⁻¹, −bend⁻¹·delta; 0, 1]`. -/
def payloadMat {I K R : Type*} [Ring R] [Fintype I] [DecidableEq I] [Fintype K] [DecidableEq K]
    (s : Payload I K R) : GL (I ⊕ K) R where
  val := fromBlocks (s.right : Matrix I I R) (Multiplicative.toAdd s.left) 0 1
  inv := fromBlocks (↑s.right⁻¹ : Matrix I I R)
    (-((↑s.right⁻¹ : Matrix I I R) * Multiplicative.toAdd s.left)) 0 1
  val_inv := by
    rw [fromBlocks_multiply]
    simp [← Matrix.mul_assoc, Units.mul_inv]
  inv_val := by
    rw [fromBlocks_multiply]
    simp [Units.inv_mul]

/-- README 2.6(c), payloads over every ring: for a ring `R` and finite types `I`, `K` with
decidable equality, `payloadMat` is multiplicative and injective, and its image is the set of
`M ∈ GL(I ⊔ K, R)` whose lower left block is `0` and whose lower right block is `1`. For
`R = ℤ` this is README 2.6(b); for one-point `I` and `K` it is Tau Ceti's
`TauCeti.GL2Mirabolic.affineGroupMulEquiv` for the mirabolic subgroup of `GL₂(R)`, and for
`I = Fin n` and one-point `K` it is, after reindexing `Fin n ⊕ Unit` as `Fin (n + 1)`, Tau Ceti's
`TauCeti.leftCornerGL` with `TauCeti.leftCornerGL_mul_leftCornerGL`, `TauCeti.leftCornerGL_inj`
and `TauCeti.range_uncurry_leftCornerGL`. The image is the subgroup
`TauCeti.columnRowFixingSubgroup R ∅ (Set.range Sum.inr)` of matrices fixing the standard rows
indexed by `K`; `TauCeti.affineGroup R I K` is the transposed family `[g, 0; u, 1]`. -/
theorem payloadMat_mul_injective_range {I K R : Type*} [Ring R] [Fintype I] [DecidableEq I]
    [Fintype K] [DecidableEq K] :
    (∀ s t : Payload I K R, payloadMat (s * t) = payloadMat s * payloadMat t) ∧
      Function.Injective (payloadMat : Payload I K R → GL (I ⊕ K) R) ∧
      Set.range (payloadMat : Payload I K R → GL (I ⊕ K) R) =
        {M : GL (I ⊕ K) R | (M : Matrix (I ⊕ K) (I ⊕ K) R).toBlocks₂₁ = 0 ∧
          (M : Matrix (I ⊕ K) (I ⊕ K) R).toBlocks₂₂ = 1} := by
  sorry

end TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartII
