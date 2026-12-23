Triage (claude) of REPORT-TemperleyLieb~1 at 5006ff2
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/TemperleyLieb/README.md` §8.1 (Layer 8, "Monoidal
extension along `Mat_` and `Karoubi` (reusable infrastructure)") takes `C` monoidal preadditive, `D`
monoidal preadditive with finite biproducts, and `F : C ⥤ D` additive and strong monoidal, and asks
for a strong monoidal structure on "Mathlib's `CategoryTheory.Mat_.lift F`", with
`CategoryTheory.Mat_.embeddingLiftIso F` monoidal. The item places no condition on the universes of
`C` and `D`, and it is labelled reusable infrastructure. The anchor is still on main at `5006ff2`
(the README text of §8.1 is the one the reporter read). `Suggested.lean` pins nothing about `Mat_`,
so the README sentence is the only statement.

What I checked myself, in the pinned libraries.

- Mathlib `Mathlib/CategoryTheory/Preadditive/Mat.lean`: the file declares
  `universe w v₁ v₂ u₁ u₂` and `variable (C : Type u₁) [Category.{v₁} C] [Preadditive C]`; before
  `lift` it declares `variable {D : Type u₁} [Category.{v₁} D] [Preadditive D]` and
  `variable [HasFiniteBiproducts D]`. `Mat_.lift (F : C ⥤ D) [Functor.Additive F] : Mat_ C ⥤ D` and
  `Mat_.embeddingLiftIso` are declared under these variables, so both exist only when the objects of
  `C` and `D` lie in one universe `u₁` and their morphisms in one universe `v₁`. For `C` and `D` in
  different universes the term `Mat_.lift F` does not elaborate. The same file says so of its last
  section ("otherwise there are universe issues that I haven't attempted to sort out").
- So §8.1 as written is not a statement about every `F : C ⥤ D` satisfying its hypotheses: read
  literally with the named Mathlib declarations, it carries the unstated hypothesis that `C` and `D`
  share both universe levels. A roadmap states the general library result, and nothing in the
  mathematics needs the restriction (the extension is `X ↦ ⨁ᵢ F(Xᵢ)` with matrix action on
  morphisms, which makes sense for any universes). The Karoubi half of the same item is not
  affected: Mathlib's `CategoryTheory.Idempotents.karoubiUniversal` is declared for
  `{C D E : Type*} [Category* C] [Category* D] [Category* E]`
  (`Mathlib/CategoryTheory/Idempotents/FunctorExtension.lean`), with independent universes.
- Pinned Tau Ceti `TauCeti/CategoryTheory/Preadditive/Mat.lean` already has the general form:
  under `variable {C E : Type*} [Category* C] [Preadditive C] [Category* E] [Preadditive E]
  [HasFiniteBiproducts E]`, `CategoryTheory.Functor.liftToBiproducts (F : C ⥤ E) [F.Additive] :
  Mat_ C ⥤ E` with the same object and morphism formulas as `Mat_.lift`, its docstring stating
  that it is the version of `Mat_.lift` with independent object and morphism universes;
  `CategoryTheory.Functor.embeddingLiftToBiproductsIso F : Mat_.embedding C ⋙ F.liftToBiproducts ≅ F`;
  and `CategoryTheory.Functor.liftToBiproductsUnique`, the universe-polymorphic form of
  `Mat_.liftUnique`. Tau Ceti's `CategoryTheory.Mat_.instMonoidalCategory` is declared for
  `{C : Type u} [Category.{v} C]`, with no constraint tying `C` to a target.

What I take from the reporter, read as data in TauCeti pull request 65736 (merged; newer than the
pin). Its diff declares, under `variable {C E : Type*} [Category* C] [Preadditive C] [Category* E]
[Preadditive E]` with `[MonoidalCategory C]`, `[MonoidalCategory E] [F.Monoidal]`,
`[MonoidalPreadditive E]`, `[MonoidalPreadditive C]`:
`instance liftToBiproductsMonoidal : F.liftToBiproducts.Monoidal` and
`instance : NatTrans.IsMonoidal F.embeddingLiftToBiproductsIso.hom`. These are the two `Mat_`
assertions of §8.1 with the hypotheses §8.1 states and no universe condition. I read the
declarations' statements in the diff; I did not elaborate them. The pull request's description says
the Karoubi extension and the recognition criterion of §8.1 are not included, which agrees with the
diff.

Conclusion: the item is right in substance and wrong in the declaration it names. The named Mathlib
declarations restrict the statement to equal universes, which the item neither states nor intends.
Kind `missing-hypothesis` is accurate in that sense; the correction is to name the general
extension, not to add the hypothesis.

## Correction

Layer 8, §8.1 of `TauCetiRoadmap/TemperleyLieb/README.md`, first assertion. It should say: for `C`
monoidal preadditive, `D` monoidal preadditive with finite biproducts, in arbitrary and independent
universes, and `F : C ⥤ D` additive and strong monoidal, the extension of `F` to `Mat_ C` by finite
biproducts, Tau Ceti's `CategoryTheory.Functor.liftToBiproducts F` (which agrees with Mathlib's
`CategoryTheory.Mat_.lift F` in formula, and replaces it because Mathlib's declaration requires `C`
and `D` to have the same object universe and the same morphism universe), carries a strong monoidal
structure for `CategoryTheory.Mat_.instMonoidalCategory`, and
`CategoryTheory.Functor.embeddingLiftToBiproductsIso F` is a monoidal natural isomorphism from the
composite with `CategoryTheory.Mat_.embeddingMonoidal` to `F`. The rest of §8.1 (the Karoubi
extension along `CategoryTheory.Idempotents.karoubiUniversal`, linearity, the recognition
criterion) stands as written, with "the composite extension `Karoubi (Mat_ C) ⥤ D`" understood as
built from `liftToBiproducts`.

Items this changes, all in `TauCetiRoadmap/TemperleyLieb/README.md`:

- Layer 8, §8.1, body: replace `CategoryTheory.Mat_.lift F` and
  `CategoryTheory.Mat_.embeddingLiftIso F` by `CategoryTheory.Functor.liftToBiproducts F` and
  `CategoryTheory.Functor.embeddingLiftToBiproductsIso F`, described as Tau Ceti's, as above.
- Layer 8, §8.1, *Needs:* move the two names out of the Mathlib list: the Tau Ceti list gains
  `CategoryTheory.Functor.liftToBiproducts` and `CategoryTheory.Functor.embeddingLiftToBiproductsIso`
  (and may cite `CategoryTheory.Functor.liftToBiproductsUnique` for comparison with any other
  additive extension); the Mathlib list loses `CategoryTheory.Mat_.lift` and
  `CategoryTheory.Mat_.embeddingLiftIso`.
- The Mathlib inventory near the end of the README that lists `CategoryTheory.Mat_` "with
  `CategoryTheory.Mat_.embedding`, `CategoryTheory.Mat_.lift` and
  `CategoryTheory.Mat_.embeddingLiftIso`": keep `CategoryTheory.Mat_` and
  `CategoryTheory.Mat_.embedding`; the lift and its restriction isomorphism belong in the Tau Ceti
  inventory (the entry listing `CategoryTheory.Mat_.instMonoidalCategory` and
  `CategoryTheory.Mat_.embeddingMonoidal`) under their Tau Ceti names.

The `Mat_` half of §8.1 so restated is what TauCeti pull request 65736 proves
(`CategoryTheory.Functor.liftToBiproductsMonoidal` and the `NatTrans.IsMonoidal` instance for
`embeddingLiftToBiproductsIso`); the item is restated, not removed, and its Karoubi half and
recognition criterion remain open.
