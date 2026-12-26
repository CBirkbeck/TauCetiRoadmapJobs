Triage (claude) of REPORT-ShimuraCompactifications~1 at 207f5c8
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ShimuraCompactifications/README.md`, Layer 0, §0.22
(*Formal series on a monoid with finite decompositions*) asks to define a new type
`TauCeti.AddMonoidPowerSeries R P` (suggested home `TauCeti/RingTheory/AddMonoidPowerSeries/Basic`):
all functions `P → R` for an additive commutative monoid `P` with `Finset.HasAntidiagonal P`, with
pointwise sum, antidiagonal convolution, unit `e_0`. It justifies the new definition by the sentence
that Mathlib has only the `tsum` convolution `DiscreteConvolution.addRingConvolution`, "proves no
associativity for it and puts no ring structure on these functions". The README is identical at the
commit the reporter read and at main (`git diff` of the file between the two is empty), and
`Suggested.lean` does not mention the type.

**What I checked in the pinned Mathlib** (`Mathlib/Algebra/TotalMonoidAlgebra/Defs.lean`, 568 lines,
at the Mathlib revision of `lake-manifest.json`; the file is in `Mathlib.lean`):

- `structure TotalAddMonoidAlgebra (R M) [Semiring R]` with constructor `ofCoeff` and field
  `coeff : M → R`, notation `R⟦M⟧`; `coeffEquiv : R⟦M⟧ ≃ (M → R)`, `ext`, `coeff_add`,
  `coeff_smul`, `single`. So the carrier is exactly "all functions `P → R`", as a one-field
  structure.
- Under `[Mul M] [HasMulAntidiagonal M]` (additively `[Add M] [Finset.HasAntidiagonal M]`, by
  `to_additive`): `instMul` with `coeff_mul : (x * y).coeff m = ∑ p ∈ antidiagonal m, x.coeff p.1 *
  y.coeff p.2`, the product of §0.22.
- `nonUnitalSemiring` (for a semigroup `M`) proves `mul_assoc`; `one` is `single 0 1`;
  `nonAssocSemiring` and `semiring` (for a monoid `M` with `DecidableEq M`) give a `Semiring R⟦M⟧`,
  all with `to_additive`. `singleOneRingHom : R →+* R⟦M⟧` is the constants, `single_mul_single` is
  `e_p e_q = e_{p+q}`.

So the sentence "Mathlib proves no associativity … and puts no ring structure on these functions" is
false at the pin for the structure `TotalAddMonoidAlgebra` (it remains true of the bare
`DiscreteConvolution.addRingConvolution`), and the type §0.22 asks to define is, as a semiring,
already Mathlib's. Under the binding principle that existing work is built on and never re-planned,
defining `TauCeti.AddMonoidPowerSeries` would duplicate it. No other roadmap on main or at an open
head mentions `AddMonoidPowerSeries`, `TotalAddMonoidAlgebra` or `TotalMonoidAlgebra`
(`roadmaps grep`), so nothing else depends on the old name.

**Where the reporter's account is inaccurate.** It says pinned Mathlib makes this "a `CommRing` for
commutative `R` and `P`". It does not: the strongest instance in the pinned file is `Semiring R⟦M⟧`
(a grep of the file for `Ring`/`Comm` instances finds no `Ring`, `CommSemiring`, `CommRing`,
`Module` or `Algebra` instance). I read the two files of the merged Tau Ceti commit `5f52f806`
(`TauCeti/Algebra/TotalMonoidAlgebra/Basic.lean`, `…/Inverse.lean`; newer than the Tau Ceti pin,
read as data): they add `module`, `algebra`, `lcoeff`, `ofMonoidAlgebraRingHom`/`ofMonoidAlgebra`,
`map`/`mapRingHom`, `constantCoeff`/`constantCoeffAlgHom`, `isUnit_iff_constantCoeff`, `isLocalRing`
(with additive versions), but also no `Ring`, `CommSemiring` or `CommRing` instance. So negation
and commutativity of the product are still owed by §0.22; the correction below says so. This does
not change the verdict: the report's substance (the carrier and its associative unital product are
in pinned Mathlib; the roadmap's name and its "no ring structure" sentence are stale) is verified.

**Taken from the reporter only:** that the cited commit is the merge of the linked pull request; I
did not open the Forgejo pull request itself, only the GitHub commit it names.

## Correction

Layer 0, §0.22 of `TauCetiRoadmap/ShimuraCompactifications/README.md` (the mathematics and every API
item stay; only the owner of the carrier and what remains to be built change):

1. **Opening paragraph.** Instead of defining `TauCeti.AddMonoidPowerSeries R P`, say that `R[[P]]`
   is Mathlib's `TotalAddMonoidAlgebra R P` (`Mathlib/Algebra/TotalMonoidAlgebra/Defs.lean`,
   notation `R⟦P⟧`): the one-field structure on functions `P → R` with `coeff`/`ofCoeff`, whose
   product is the antidiagonal sum (`TotalAddMonoidAlgebra.coeff_mul`) and which Mathlib makes a
   `Semiring` for an additive monoid `P` with `Finset.HasAntidiagonal P` and decidable equality.
   Replace "Mathlib proves no associativity for it and puts no ring structure on these functions"
   by: Mathlib's semiring structure stops there; §0.22 supplies what is missing, namely the `Ring`
   structure for a ring `R`, commutativity of the product (`CommSemiring`/`CommRing`) for
   commutative `R` and `P`, the `R`-module and `R`-algebra structures, and the module `N[[P]]` of
   functions `P → N` over it. The remark on `DiscreteConvolution.addRingConvolution` may stay as
   the statement that the product agrees with that convolution
   (`DiscreteConvolution.addRingConvolution_eq_sum_antidiagonal`). The comparison with
   `MvPowerSeries ι R` for `P = ι →₀ ℕ` becomes the `R`-algebra isomorphism given by
   `TotalAddMonoidAlgebra.coeffEquiv` (the carriers are no longer literally the same type).
2. **Suggested home.** The API extends Mathlib's type, so its home is under
   `TauCeti/Algebra/TotalMonoidAlgebra/` (statements in the `TotalAddMonoidAlgebra` namespace,
   multiplicative versions by `to_additive` where they make sense), not
   `TauCeti/RingTheory/AddMonoidPowerSeries/Basic`.
3. **API list.** Each item is restated on `TotalAddMonoidAlgebra R P`, none is dropped: `coeff`
   (the `R`-linear coefficient; `ext`, `coeff_mul`, the unit and constants are Mathlib's
   `TotalAddMonoidAlgebra.ext`, `coeff_mul`, `one_def`, `singleOneRingHom`), `ofAddMonoidAlgebra`,
   `constantCoeff`, `map`, `mapDomain`, `twist`, `semiInvariants`, `isUnit_iff`, `isLocalRing`,
   `isDomain`, `limit`, `adicCompletion`, `isNoetherianRing`, `toNovikovSeries`, `toHahnSeries`.
4. **Needs line of §0.22**, and the Mathlib inventory near the end of the README that lists the
   declarations used in 0.22–0.23: add Mathlib `TotalAddMonoidAlgebra` with
   `TotalAddMonoidAlgebra.coeff_mul` and its `Semiring` instance.
5. **Later mentions** (§0.23, §§8.58–8.59, the scope paragraph, the Tau Ceti comparison paragraph
   that says what 0.22 adds beyond `TauCeti.NovikovSeries`) refer to "the series ring of 0.22" or
   `R[[P]]` and need no change beyond the comparison paragraph noting that the carrier is Mathlib's.

A reviser should re-read the Tau Ceti files named above at the pin then current: if they are in the
pinned Tau Ceti, the items `coeff`, `ofAddMonoidAlgebra`, `constantCoeff`, `map`, `isUnit_iff` and
`isLocalRing` are to be cited as existing Tau Ceti declarations rather than planned.
