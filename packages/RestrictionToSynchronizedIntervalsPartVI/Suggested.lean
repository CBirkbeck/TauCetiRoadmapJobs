module

public import Mathlib.RingTheory.Ideal.Quotient.Defs
public import Mathlib.RingTheory.Spectrum.Maximal.Defs
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# Restriction to synchronized intervals, part VI: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`.

Stated here (README §1.4):

* `exists_isUnit_add_eq_of_semilocal`: in a commutative ring with finitely many maximal ideals,
  none of whose residue fields has exactly two elements, every element is a sum of two units
  (1.4(a′));
* `exists_isUnit_add_eq_of_finite`: in a finite commutative ring in which `2` is a unit, every
  element is a sum of two units (1.4(a)), which follows from 1.4(a′).

Not statable at the pins. The four binding headlines of the roadmap and suffix saturation are
statements about plates (their slots, primes of the menu, double-bar and hot slots, airs and
flights), synchronized cuts of the lane wire, scales and residue fields `R_G` of internal types,
and length categories with a rolling action. Neither Mathlib nor Tau Ceti has these carriers at
the pins, so nothing is stated in their place:

* integral local families keep the double-bar slot binding (1.9(d)): lacks plates, local families
  at a prime of the menu, the family `fly₂` of an air and the binding `K₂(U)`;
* local covariance of the slot bindings under permitted flights (1.11(d)): lacks hot slots,
  lattice modes, flights and the bindings `K_m(U)`;
* the length of the lens binding (2.15(e)): lacks lens maps, pairings of slots and the dimension
  of a length category;
* the power cost (2.16(d)): lacks the powers `powY` on hot slots, the leakage `D` and the fare of
  an exponent;
* suffix saturation of free bars (2.12(b)): lacks length categories with a rolling action at
  every time of `R_G` and their free bars.

The README's other statements on rings, number fields, finite sets and abelian groups (1.4(b)–(c),
1.8(a) and the first sentence of 1.9(c)) are steps towards the headlines and are stated in the
README only.
-/

public section

namespace TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI

/-- **Sums of two units in semilocal rings** (README 1.4(a′)). In a commutative ring with finitely
many maximal ideals, none of whose residue fields has exactly two elements, every element is a sum
of two units. For semilocal rings, the absence of a factor ring with two elements is among the
conditions equivalent to every element being a sum of two units (Vaserstein, Compositio
Mathematica 74 (1990), Introduction, p. 158). The route: choose in each residue field a class
other than `0` and the class of `a`, and lift by the Chinese remainder theorem. -/
theorem exists_isUnit_add_eq_of_semilocal (R : Type*) [CommRing R]
    [Finite (MaximalSpectrum R)]
    (hres : ∀ m : MaximalSpectrum R, Nat.card (R ⧸ m.asIdeal) ≠ 2) (a : R) :
    ∃ u v : R, IsUnit u ∧ IsUnit v ∧ u + v = a := by
  sorry

/-- **Sums of two units in finite rings** (README 1.4(a)). In a finite commutative ring in which
`2` is a unit, every element is a sum of two units. It follows from 1.4(a′): a finite ring is
Artinian and so has finitely many maximal ideals, and a residue field in which `2` is a unit has
more than two elements. -/
theorem exists_isUnit_add_eq_of_finite (R : Type*) [CommRing R] [Finite R]
    (h2 : IsUnit (2 : R)) (a : R) :
    ∃ u v : R, IsUnit u ∧ IsUnit v ∧ u + v = a := by
  sorry

end TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI

end
