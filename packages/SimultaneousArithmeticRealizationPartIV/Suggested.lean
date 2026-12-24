module

import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Card

/-!
# Simultaneous arithmetic realization, part IV: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`.
Of the four headline theorems of the README, one is statable at the pins and is stated below:

* dyadic splitting (README 3.8(f)), the combinatorial core of the tensorization of optimal scores:
  a real function on the finite subsets of a type that is at most `0` on the empty set, at most
  `a i + c i` on a singleton `{i}`, and splits along every subset `T` of a nonempty `S` at the cost
  `∑ i ∈ S, c i`, is at most `∑ i ∈ S, (a i + (d + 1) * c i)` on every `S` with at most `2 ^ d`
  elements.

The other three are not statable at the pins, and nothing is stated in their place:

* the tensorization of optimal scores (README 3.8(e)): for a theater that rolls, a series of
  receipts and at most `H` receipts of the series, every entry of their product receipt scores at
  most the sum of the awards of the factors plus their fees. It lacks theaters, shards, lifts,
  piles and rolling (SimultaneousArithmeticRealization §§2.7–2.9, SimultaneousArithmeticRealizationPartII
  §§2.3 and 2.5), which rest on kits, stations and their desks (PressureLawsAndTaggedPacketsPartIV
  §2.2), on decks of a flow with their entropy (PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2)
  and on the grids, shapes, rolls and scales of SimultaneousFeasibilityOfPrices §§1.1, 1.5 and 1.6;
  neither pinned library has a flow, a kit or a grid of that kind, and receipts, scores, awards and
  series (README 2.3, 2.7(a) and 3.8) are built on them.
* the ledger (README 3.10(d)): under the world rules, for a theater that rolls and is social, a
  supplier that honors coupons `d λ` (at most `H` of them) gives every entry of the invoice of the
  product coupon a score at most the sum of the values of the coupons plus their fees. Besides the
  carriers of the tensorization it lacks the world rules WAPI (PressureLawsAndTaggedPackets §2.1),
  catalogs, bundles and coupons (SimultaneousFeasibilityOfPrices §§1.1, 1.4 and 1.6), the costumes
  of an entry of an item (SimultaneousArithmeticRealizationPartIII §2.7) and the scopes of bills
  (README 3.10).
* the cap of piles and rolling as traffic (README 4.13(a) and (g)): every pile on a shape `a` has
  rate at most `vol a`, so a theater rolls exactly when its kit has traffic. It lacks piles, kits
  with their traffic (PressureLawsAndTaggedPacketsPartIV §2.2), the seats and rosters of the letter
  environment of a studio (ActivationOfProjectedProducts §§5.12 and 5.13) and the frames and tracks
  of SimultaneousArithmeticRealizationPartII §6.18.
-/

namespace TauCetiRoadmap.SimultaneousArithmeticRealizationPartIV

/-- **Dyadic splitting** (README 3.8(f)). Let `F` be a real function on the finite subsets of a
type `ι`, and `a c : ι → ℝ`. If `F ∅ ≤ 0`, `F {i} ≤ a i + c i` for every `i`, and
`F S ≤ F T + F (S \ T) + ∑ i ∈ S, c i` for every nonempty `S` and every `T ⊆ S`, then
`F S ≤ ∑ i ∈ S, (a i + (d + 1) * c i)` for every `d : ℕ` and every `S` with `#S ≤ 2 ^ d`. No sign
condition is put on `a` or `c`. The route is induction on `d`, splitting a nonempty `S` into a
subset `T` of `min (2 ^ d) #S` elements and its complement `S \ T`. With
`F S = f (∑ i ∈ S, g i)` for a subadditive `f` with `f 0 ≤ 0`, and `c = 0`, it gives Mathlib's
`Finset.le_sum_of_subadditive`. In the README, `F S` is the award of the product of the receipts
indexed by `S`, `a i` the award of the `i`-th receipt and `c i` its fee divided by `G`
(README 3.8(d)). -/
theorem le_sum_of_dyadic_split {ι : Type*} [DecidableEq ι] (F : Finset ι → ℝ) (a c : ι → ℝ)
    (h_empty : F ∅ ≤ 0) (h_single : ∀ i, F {i} ≤ a i + c i)
    (h_split : ∀ S : Finset ι, S.Nonempty → ∀ T ⊆ S, F S ≤ F T + F (S \ T) + ∑ i ∈ S, c i)
    (d : ℕ) (S : Finset ι) (hS : S.card ≤ 2 ^ d) :
    F S ≤ ∑ i ∈ S, (a i + ((d : ℝ) + 1) * c i) := by
  sorry

end TauCetiRoadmap.SimultaneousArithmeticRealizationPartIV
