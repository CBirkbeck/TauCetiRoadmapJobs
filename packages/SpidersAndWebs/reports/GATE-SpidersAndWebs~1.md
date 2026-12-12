# GATE-SpidersAndWebs~1: answers to human review of the SpidersAndWebs roadmap

Head `2d3fda1`, unchanged: this round makes no edits and no commit. The comment answered is
CBirkbeck's comment-7555558025 (the note after the pin bump). It makes two points.

## H01 (CBirkbeck) — already satisfied: TauCetiRoadmap/SpidersAndWebs/Suggested.lean line 2, and the From Tau Ceti contract in README.md line 1061

The head already imports `TauCeti.CategoryTheory.Monoidal.Envelope.Quotient.Basic` at
`TauCetiRoadmap/SpidersAndWebs/Suggested.lean` line 2. Commit `f69020e` ("merge main and follow
moved imports") replaced `import TauCeti.CategoryTheory.Monoidal.Envelope.Quotient`, and main was
merged in before it (`131db62`). The same move is followed in the README: the `### From Tau Ceti`
contract cites `CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean` (line 1061, changed in
`2d3fda1`). The old path `TauCeti/CategoryTheory/Monoidal/Envelope/Quotient.lean` does not exist at
the Tau Ceti pin `f98bd9c`; the new one does.

## H02 (CBirkbeck) — already satisfied: `lake build TauCetiRoadmap.SpidersAndWebs.Suggested` elaborates every statement at the head against the new pins

No declaration used in the statements was renamed. The build at the head succeeds, and its only
warnings are the four `sorry`s (lines 82, 88, 117, 140) and the module-system note. Current
`origin/main` (`d39b787`) has the same `lake-manifest.json` and `lean-toolchain` as the head, so
merging it again does not change the pins. For the README, every Tau Ceti declaration and file
named in the supplier contract and in the `*Needs:*` lines was checked at pin `f98bd9c`, and all
exist:

- `TauCeti.MorphismIdeal` and `TauCeti.MorphismIdeal.lift` (`abbrev lift`, line 349), with
  `CategoryTheory.Functor.kerIdeal`, all in `CategoryTheory/Preadditive/MorphismIdeal/Basic.lean`;
- `TauCeti.MonoidalIdeal`, `TauCeti.MonoidalQuotient` and `TauCeti.toMonoidalQuotient`, in
  `CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean`;
- `TauCeti.PivotalCategory` (`Pivotal/Basic.lean`) and `TauCeti.PivotalCategory.instMulAction`
  (`Pivotal/Torsor.lean`);
- `TauCeti.FiniteHopfModuleCat` and `TauCeti.FiniteHopfModuleCat.unitEvalNatIso`, in
  `Algebra/Category/FiniteHopfModuleCat/`;
- `TauCeti.qInt`, `TauCeti.qInt_add_inv_eq_laurentEval` and `TauCeti.laurentQuantumInteger`, in
  `QuantumGroups/QuantumInteger/`;
- `TauCeti.CellularBasis`, in `Algebra/Cellular/Basic.lean`.

## Elaborated signatures

`Suggested.lean` is unchanged this round, so no new `#check @name` file was elaborated. The
elaborated types in the job's `signatures.md`, computed at this head, were compared with README
§§0.2, 0.4, 1.1 and 1.4. The five leads it flags as "dropped binder" are not defects:

- `tensorIdealSpan` is defined as the infimum of all `TauCeti.MonoidalIdeal`s that contain `S`. It
  needs no `MonoidalPreadditive C`.
- `subset_tensorIdealSpan` and `tensorIdealSpan_le` are proved, and they omit that binder on
  purpose (the `omit … in` lines 67 and 73).
- `tensorIdealSpan_le_kerIdeal_iff` and `tensorIdealSpan_hom_eq` keep
  `[MonoidalPreadditive C]` in their elaborated types.
- The flag on `[Category.{v} C]` comes from how universe names are printed. The elaborated type has
  `Category.{u_1, u_2} C`.

Nothing changed.

## Adversarial pass

This round adds or changes no statement. Only the five declarations of §0.2 take their carriers
from the moved module, so their checks were redone against the new pin.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `tensorIdealSpan_le_kerIdeal_iff` | `C = D = (Ab, ⊕)`, which is preadditive but not `MonoidalPreadditive`; `F = 𝟭`; `S = {0 : A ⟶ B}` with `A, B, W ≠ 0` | `F` kills `S`, but `W ◁ 0 = 𝟙_W ⊕ 0 ≠ 0` lies in the span. So without `[MonoidalPreadditive C]` the reverse direction fails | the binder is needed and is present in the elaborated type | none |
| same, `D` not `MonoidalPreadditive` | `C` monoidal preadditive, `F` additive and strong monoidal | `FW ◁ 0 = μ ≫ F(W ◁ 0) ≫ μ⁻¹ = 0`. So `F.kerIdeal` is closed under whiskering and contains the span | holds without a hypothesis on `D` | none |
| `tensorIdealSpan_hom_eq` | `S = ∅` | LHS = the zero ideal (a monoidal ideal under `MonoidalPreadditive C`); RHS = `closure ∅ = {0}` | equal | none |
| `tensorIdealSpan_hom_eq` | `S = {𝟙_A}` | LHS = the morphisms that factor through some `W ⊗ A ⊗ W'`; RHS = sums of `a ≫ (W ◁ 𝟙_A ▷ W') ≫ b = a ≫ b` | equal | none |
| `subset_tensorIdealSpan`, `tensorIdealSpan_le` | proved at the head | build succeeds | true | none |

## Ownership and overlaps

The roadmap is not on main (a new roadmap, not a second copy). The overlaps tool lists no open
pull request that changes it and no dropped id. This round adds no construction, so no ownership
question arises.

## Build

`lake build TauCetiRoadmap.SpidersAndWebs.Suggested`: `Build completed successfully (18382 jobs).`
The warnings are `declaration uses 'sorry'` at lines 82, 88, 117 and 140, and the module-system
note on `import Mathlib`.

## Gate

    gate SpidersAndWebs: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
      depcheck: NOT IN ORDER: SpidersAndWebs (insert it after its last supplier)

The only failure is `depcheck` "NOT IN ORDER". SpidersAndWebs is a new roadmap at the design stage
and is not yet in the merge order, which is not a defect before intake. Every supplier it names is
on main: QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity, TemperleyLieb, Foams,
DiagrammaticCoherence, PivotalSpherical and TypeAHeckeAlgebras. The `import Mathlib` note is about
form only.

## Dependency check

    NOT IN ORDER: SpidersAndWebs (insert it after its last supplier)
    depcheck: 35 roadmaps, 155 edges, 1 problem(s)

There is no UPWARD line and no CYCLE line.
