module

public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Global and local registers: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the README that are statable at the
pins, with the one definition they need.

Stated here (README 1.1, levels of cardinality): the level of cardinality of a type, `HasLevel`,
written with the beth numbers; the closure of a level under dependent sums (`HasLevel.sigma`,
which contains the binary sums and products of README 1.1(b)) and lists (`HasLevel.list`); the
step from level `n` to level `n + 1` for sets of subsets and function types (`HasLevel.set`,
`HasLevel.arrow`); and the levels of `ℂ_p` (`hasLevel_padicComplex`, README 1.1(c)).

Not statable at the pins:

* *The alphabets* (README 1.1(e)): the identity `#Alphabet_n = ℶ_n` needs the alphabets of
  HyperfiniteLengthCategories §1.1(a), which are not in Mathlib or Tau Ceti; `HasLevel` is
  therefore written with `ℶ_n`, the form that README 1.1(e) shows equal to the family's
  `#α ≤ #Alphabet_n`.
* *The levels of `A_inf`* (README 1.1(c), (f)): the ring of two-sided ghost sequences of
  PressureLawsAndTaggedPackets §1.4 is not at the pins.
* *Existence of price readers* (README 1.4): palettes, extras, tables with Blanket, capped
  heights, the tickets, Holds and the inventory contract of SimultaneousFeasibilityOfPrices
  §§1.1–1.7, the tests of PressureLawsAndTaggedPackets §1.6, and the oracle tickets and worlds of
  HyperfiniteLengthCategoriesPartV §1.1 are absent.
* *Evaluation against good worlds* (README 2.6(d), (e)): it lacks inputs (internal frames,
  scales and their residue fields, HyperfiniteLengthCategories Layer 2 and
  HyperfiniteLengthCategoriesPartII §§1.2, 2.6), bounded internal readers and observers with a
  fullness (HyperfiniteLengthCategoriesPartV §§1.2, 1.4).
* *The register signature* (README 3.8): it lacks internal shapes of moderate volume, legality,
  and knobs, coherence and signatures at a scale (HyperfiniteLengthCategories Layer 4,
  HyperfiniteLengthCategoriesPartIII §1.2).

The delivery class of README 5.15 is a definition over all of these carriers; its construction
belongs to GlobalAndLocalRegistersPartV.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.GlobalAndLocalRegisters

universe u v

/-! ## Layer 1: levels of cardinality and price readers -/

/-- README 1.1: a type `α` has *level of cardinality* `n` when it has at most `ℶ_n` elements,
`ℶ_0 = ℵ₀` and `ℶ_(n+1) = 2^ℶ_n`. By README 1.1(e) this is the family's condition
`#α ≤ #Alphabet_n` for the iterated power sets `Alphabet_n` of `ℕ` (HyperfiniteLengthCategories
§1.1(a)). Level `0` is countability. OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space`). -/
def HasLevel (α : Type u) (n : ℕ) : Prop :=
  Cardinal.mk α ≤ Cardinal.beth n

/-- README 1.1(b): if the index type `α` and every fibre `β a` have level `n`, so does the
dependent sum `Σ a, β a`; with two-element and constant index families this gives the sums
`α ⊕ β` and products `α × β`. OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space.sigma`). -/
theorem HasLevel.sigma {α : Type u} {β : α → Type v} {n : ℕ} (hα : HasLevel α n)
    (hβ : ∀ a, HasLevel (β a) n) : HasLevel (Σ a, β a) n := by
  sorry

/-- README 1.1(b): if `α` has level `n`, so does `List α`; the bound uses `ℵ₀ ≤ ℶ_n`.
OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space.list`). -/
theorem HasLevel.list {α : Type u} {n : ℕ} (h : HasLevel α n) : HasLevel (List α) n := by
  sorry

/-- README 1.1(b): if `α` has level `n`, then `Set α` has level `n + 1`.
OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space.set`). -/
theorem HasLevel.set {α : Type u} {n : ℕ} (h : HasLevel α n) : HasLevel (Set α) (n + 1) := by
  sorry

/-- README 1.1(b): if `α` and `β` have level `n`, then `α → β` has level `n + 1`.
OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space.arrow`). -/
theorem HasLevel.arrow {α : Type u} {β : Type v} {n : ℕ} (hα : HasLevel α n)
    (hβ : HasLevel β n) : HasLevel (α → β) (n + 1) := by
  sorry

/-- README 1.1(c): for every prime `p`, the field `ℂ_p` of `p`-adic complex numbers has every
level `n ≥ 1`; it has `𝔠 = ℶ_1` elements (DeligneWeightsAndPurity §0.20(v)).
OAI26lib, EllipticRank/FQ/GhostSpace.lean (`Space.cp`). -/
theorem hasLevel_padicComplex (p : ℕ) [Fact p.Prime] {n : ℕ} (hn : 1 ≤ n) :
    HasLevel (PadicComplex p) n := by
  sorry

end TauCetiRoadmap.GlobalAndLocalRegisters
