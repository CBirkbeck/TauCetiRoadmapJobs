Triage (claude) of REPORT-RamificationOfCompleteDiscretelyValuedFields~1 at 194543e
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/RamificationOfCompleteDiscretelyValuedFields/README.md`
§4a.2 states the open-subgroup identity for "every embedding `ι` over `L`" of `AlgebraicClosure K`
in `AlgebraicClosure L`, and the docstring of
`comap_mapOfAlgebra_absoluteUpperRamificationGroup` in
`TauCetiRoadmap/RamificationOfCompleteDiscretelyValuedFields/Suggested.lean` says that "the algebra
and the two scalar-tower instances" express this, and that the image of `G_L` is therefore "the open
subgroup of `G_K` fixing `L`". The pin takes `(L : IntermediateField K (AlgebraicClosure K))`,
`[Algebra (AlgebraicClosure K) (AlgebraicClosure L)]`,
`[IsScalarTower K (AlgebraicClosure K) (AlgebraicClosure L)]` and
`[IsScalarTower L (AlgebraicClosure K) (AlgebraicClosure L)]`. The file is unchanged between the
commit the reporter read (`407368fd9f57`) and main (`194543e`).

**The pinned binder does not say "over `L`"; checked by me.** The binder
`[IsScalarTower L (AlgebraicClosure K) (AlgebraicClosure L)]` needs an instance of
`Algebra ↥L (AlgebraicClosure ↥L)`. Two pinned Mathlib instances apply:

- `AlgebraicClosure.instAlgebra` (`Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`,
  `Algebra R (AlgebraicClosure k)` from `[Algebra R k]`): the canonical structure, the one
  `Field.absoluteGaloisGroup L = AlgebraicClosure L ≃ₐ[L] AlgebraicClosure L` is built on
  (`Mathlib/FieldTheory/AbsoluteGaloisGroup.lean`);
- the unnamed instance `Algebra ↥S E` from `[Algebra L E]` for an intermediate field `S` of `L/K`
  (`Mathlib/FieldTheory/IntermediateField/Basic.lean`, after `isScalarTower_mid'`), which here, with
  the local `Algebra (AlgebraicClosure K) (AlgebraicClosure L)`, is the composite
  `L ⊆ AlgebraicClosure K → AlgebraicClosure L`.

Both have default priority. I read the instance-selection code of the pinned toolchain
(`Lean/Meta/SynthInstance.lean`, `getInstancesLazy` and the generator's `currInstanceIdx`;
`Lean/Meta/DiscrTree/Main.lean`, `getUnify`): candidates are collected with the wildcard branch of
each argument before the matching-key branch, stably sorted by priority, and tried from the end of
the array. The first explicit argument is a wildcard `R` for `AlgebraicClosure.instAlgebra` and the
key `Subtype` for the intermediate-field instance, so the latter is collected later and tried first,
and it succeeds through the local instance. Hence the binder elaborates with the composite
structure, for which the tower `L → AlgebraicClosure K → AlgebraicClosure L` commutes by
construction (it is an instance, `IsScalarTower.subalgebra'`-style). The hypothesis is therefore
automatic and places no condition relating `ι` to the canonical map `L → AlgebraicClosure L`.
This agrees with the reporter's account (their name `instAlgebraSubtypeMem` is the generated name of
that unnamed instance). I did not elaborate it: this brief gives no Lean command; the conclusion
rests on the source reading above, and on the reporter's merged proof having needed the restatement.

**Consequences, worked by hand.** Under the pin's hypotheses `ι` is any `K`-embedding. Writing `c`
for the canonical `L → AlgebraicClosure L`, `ι⁻¹ ∘ c` is a `K`-embedding of `L` in
`AlgebraicClosure K` with image a `K`-conjugate `L′` of `L`, and
`Field.absoluteGaloisGroup.mapOfAlgebra K L` has image the subgroup fixing `L′`, not `L`. So the
docstring's sentence "image the open subgroup of `G_K` fixing `L`" is not what the pin's hypotheses
give, and the pin is not the README statement. The identity itself very likely still holds as
pinned: with `O ∩ K` complete, `O` is the unique valuation subring over it, the decomposition group
at each finite level is the whole Galois group, `L′ ≤ M` because `M` is normal, and the fixing
subgroups of `L` and `L′` are conjugate in `Gal(M/K)`, with equal Herbrand functions. I did not
write that argument out in full and no verdict rests on it. So this is not a false statement; it is
a pin whose hypothesis does not encode the stated condition, which also puts two different
`Algebra L (AlgebraicClosure L)` structures in one statement.

**The corrected statement, read in the merged commit (as data).** In
`TauCeti/RingTheory/DiscreteValuationRing/Herbrand/OpenSubgroup.lean` of commit `2d8e0203`,
`ValuationSubring.comap_mapOfAlgebra_absoluteUpperRamificationGroup` takes `L` as a field with
`[Algebra K L] [Algebra L (AlgebraicClosure K)] [IsScalarTower K L (AlgebraicClosure K)]
[Algebra (AlgebraicClosure K) (AlgebraicClosure L)]
[IsScalarTower L (AlgebraicClosure K) (AlgebraicClosure L)]`, `hO'` as in the pin, and
`hLM : (IsScalarTower.toAlgHom K L (AlgebraicClosure K)).fieldRange ≤ M.toIntermediateField`; the
conclusion has the pin's shape. For an abstract field `L` the only instance of
`Algebra L (AlgebraicClosure L)` is the canonical one, so there the tower binder does say that `ι`
is over `L`. The declaration is newer than the pin (the pinned Tau Ceti has
`absoluteUpperRamificationGroup` but not this theorem).

**Not errors.** The reporter's two further changes (`HenselianRing` for `IsAdicComplete`, dropping
`hu : -1 ≤ u`) are generalisations; the pin's `IsAdicComplete` and `hu` are choices the roadmap may
make and are not part of this verdict. The README §4a.2 text is correct as written.

## Correction

Only `TauCetiRoadmap/RamificationOfCompleteDiscretelyValuedFields/Suggested.lean`, Layer 4a, the
§4a.2 pin `comap_mapOfAlgebra_absoluteUpperRamificationGroup` (statement and docstring); README
§4a.2 keeps its wording.

- Take `L` as a field of its own, `(L : Type*) [Field L] [Algebra K L]
  [Algebra L (AlgebraicClosure K)] [IsScalarTower K L (AlgebraicClosure K)]`, in place of
  `(L : IntermediateField K (AlgebraicClosure K))`. Keep
  `[Algebra (AlgebraicClosure K) (AlgebraicClosure L)]`,
  `[IsScalarTower K (AlgebraicClosure K) (AlgebraicClosure L)]` (needed by
  `Field.absoluteGaloisGroup.mapOfAlgebra K L`; it follows from the other towers, and as a
  proposition it is harmless to assume) and
  `[IsScalarTower L (AlgebraicClosure K) (AlgebraicClosure L)]`, which for such an `L` is taken
  against the canonical `Algebra L (AlgebraicClosure L)` and is the condition "`ι` is over `L`".
- Replace `hLM : L ≤ M.toIntermediateField` by
  `hLM : (IsScalarTower.toAlgHom K L (AlgebraicClosure K)).fieldRange ≤ M.toIntermediateField`, and
  in the conclusion take the fixing subgroup of `IntermediateField.restrict hLM` for that range, as
  now. `O`, its three instances, `O'`, `hO'`, `M`, `u` and the right-hand side are unchanged.
- Docstring: say that `L` is a field with a `K`-embedding in `AlgebraicClosure K` whose image lies
  in the finite Galois `M`, that an intermediate field is the special case with its inclusion, and
  that the image of `G_L` is the subgroup of `G_K` fixing the image of `L`. Optionally note that the
  identity holds for every real `u` and over a henselian base, as Tau Ceti's
  `ValuationSubring.comap_mapOfAlgebra_absoluteUpperRamificationGroup` proves; the pin may keep
  `IsAdicComplete` and `hu`.
- The corrected pin must be elaborated against the pins before it is merged, and the person
  correcting should confirm there (for instance by `inferInstance`) that with `L` an intermediate
  field the old tower binder was automatic.
