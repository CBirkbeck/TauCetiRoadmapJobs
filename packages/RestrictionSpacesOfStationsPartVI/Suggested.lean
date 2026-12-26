module

public import Mathlib.LinearAlgebra.Prod
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Restriction spaces of stations, part VI: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti where they are statable there, and none
of them is (below).

Stated here instead: the two facts of linear algebra of README 3.12, in their module forms 3.12(f)
and 3.12(g), the only targets of the roadmap that the pins can state. They are not headline
theorems: in a length category (3.12(d), (e)) they drive the tide argument (3.16(a)) and the fifth
clause of the lens page (5.29).

Not statable at the pins, and so not stated:

* *Regatta* (README 1.4 and 5.31(a)–(c)): for every boat with the fairness hypothesis, the pressed
  plates satisfy the nine pages and the gauge law and their air satisfies the air page. It needs
  boats and the fairness hypothesis (this roadmap, 1.1–1.2), plain plates, printings, the pages,
  the gauge law and airs (RestrictionSpacesOfStationsPartII), lands, pens and berths
  (RestrictionSpacesOfStationsPartV), internal types and legality (HyperfiniteLengthCategories),
  scales and the residue field R_G (HyperfiniteLengthCategoriesPartII), length categories at a
  scale (HyperfiniteLengthCategoriesPartIII) and the class PrismAPI
  (PressureLawsAndTaggedPacketsPartIII); none of these carriers is in the pinned Mathlib or Tau Ceti.
* *Drawing* (README 2.11(a)), *dimension is volume* (README 2.6(b), (c)) and *free hulls*
  (README 5.24(a)): they need stages, fits and models over lands, and the hulls of a slot, which
  rest on the same carriers.
-/

namespace TauCetiRoadmap.RestrictionSpacesOfStationsPartVI

/-- **The range of a pairing is a fibre product** (README 3.12(f)). Let `f : X → Y`,
`g : X → Z`, `a : Y → V` and `b : Z → V` be linear maps of modules over a ring with
`a ∘ f = b ∘ g`, `f` surjective and `ker b ≤ g (ker f)`. Then the range of `⟨f, g⟩ : X → Y × Z`
is the kernel of `(y, z) ↦ a y - b z`, the fibre product of `a` and `b`. -/
theorem range_prod_eq_ker_coprod_neg {R X Y Z V : Type*} [Ring R] [AddCommGroup X] [Module R X]
    [AddCommGroup Y] [Module R Y] [AddCommGroup Z] [Module R Z] [AddCommGroup V] [Module R V]
    (f : X →ₗ[R] Y) (g : X →ₗ[R] Z) (a : Y →ₗ[R] V) (b : Z →ₗ[R] V)
    (hcomm : a ∘ₗ f = b ∘ₗ g) (hf : Function.Surjective f)
    (hker : LinearMap.ker b ≤ (LinearMap.ker f).map g) :
    LinearMap.range (f.prod g) = LinearMap.ker (a.coprod (-b)) := by
  sorry

/-- **A retraction bounds the cokernel of a composite** (README 3.12(g)). Let `K` be a division
ring, `Y` a finite-dimensional vector space over `K`, and `f : X → Z`, `g : Y → Z`,
`a : X → X`, `b : Y → Y`, `i : X → Y`, `r : Y → X` linear maps with `r ∘ i = id`,
`r ∘ b = a ∘ r`, `g ∘ i = f` and `g ∘ b` surjective. Then
`dim Z + dim X ≤ dim Y + rank (f ∘ a)`. (`X` and `Z` are then finite-dimensional too, as `i` is
injective and `g ∘ b` is onto.) -/
theorem finrank_add_finrank_le_of_retract {K X Y Z : Type*} [DivisionRing K] [AddCommGroup X]
    [Module K X] [AddCommGroup Y] [Module K Y] [AddCommGroup Z] [Module K Z]
    [FiniteDimensional K Y]
    (f : X →ₗ[K] Z) (g : Y →ₗ[K] Z) (a : X →ₗ[K] X) (b : Y →ₗ[K] Y) (i : X →ₗ[K] Y)
    (r : Y →ₗ[K] X) (hri : r ∘ₗ i = LinearMap.id) (hrb : r ∘ₗ b = a ∘ₗ r) (hgi : g ∘ₗ i = f)
    (hgb : Function.Surjective (g ∘ₗ b)) :
    Module.finrank K Z + Module.finrank K X ≤
      Module.finrank K Y + Module.finrank K (LinearMap.range (f ∘ₗ a)) := by
  sorry

end TauCetiRoadmap.RestrictionSpacesOfStationsPartVI
