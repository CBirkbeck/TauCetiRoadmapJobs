# Review of FreeGroupsAndLimitGroups (pull request #2221 at 5cfe8df)

**Verdict:** needs changes

**Summary.** An incremental re-review of the one line changed since `62ac341`: the added import is correct and the file elaborates. The merge of `main` that this head carries moves the Tau Ceti pin from `2fd255d` to `f98bd9c`, and that makes one sentence of the module docstring false: the pin now has the carriers for regular NTQ systems and complete lifts, so the implicit function theorem of §11.6 is statable and is not stated (one finding). The same pin now proves five of the thirteen stated headlines and has the carriers the file defines for itself; with two stale sets of library pointers and the description's pins, that gives four small corrections and no format note. The description's six questions and the status of §10.9 remain for the human reviewers.

## R01 (P2) — The implicit function theorem for regular NTQ systems (§11.6) is statable at the pins, and the module docstring says that it is not

The module docstring of `Suggested.lean` lists §11.6 under "Not statable at the pins" with the reason "there is no carrier for NTQ systems and their towers". At the Tau Ceti pin of this head (`f98bd9c`, which the merge of `main` brings) that is false, so the roadmap's final headline, the one the README overview ends with, is missing from its acceptance test for a reason that no longer holds.

The pin has `TauCeti.LimitGroup.NTQ.System G Y` with `System.equations` (TauCeti/GroupTheory/LimitGroup/NTQ/Basic.lean), `TauCeti.LimitGroup.NTQ.System.IsRegular` (NTQ/Regular.lean: every level empty or a regular standard quadratic equation in all the variables of the level, which is README §11.6's "every level a regular standard quadratic equation or empty" and IFT Definition 43), and `TauCeti.GroupAlgGeom.Lift.IsCompatible` and `Lift.HasCompleteLift` (GroupAlgGeom/Lift/Basic.lean). None of these files exists at `2fd255d`. The following elaborates against the pin with `sorry` as its only warning:

```lean
theorem hasCompleteLift_of_isRegular {r : ℕ} (hr : 2 ≤ r) {X : Type}
    (U : TauCeti.LimitGroup.NTQ.System (FreeGroup (Fin r)) X) (hU : U.IsRegular)
    {Y : Type*} [Finite Y] (T : Set (GX (FreeGroup (Fin r)) (X ⊕ Y))) (hT : T.Finite)
    (hcompat : Lift.IsCompatible (MonoidHom.id _) U.equations T) :
    Lift.HasCompleteLift (MonoidHom.id _) U.equations T := by
  sorry
```

The smallest change: state §11.6 in this form under Layer 11 (importing `TauCeti.GroupTheory.LimitGroup.NTQ.Regular` and `TauCeti.GroupTheory.GroupAlgGeom.Lift.Basic`) and delete the third bullet of "Not statable at the pins". No theorem of the pin concludes `HasCompleteLift` for a regular quadratic equation or a regular system, so the statement is a target, not a duplicate.

## C01 — Five of the thirteen stated headlines are proved by the pinned Tau Ceti, although the docstring says that such theorems are not restated

The docstring says "Headline theorems that the pinned Tau Ceti already proves are not restated". Since the pin moved, each of the following closes in one step from a library theorem (checked by elaborating the five proofs against the pin), so as targets they ask an implementer for nothing:

- `fg_inf` (§2.10) is `Subgroup.FG.inf_of_isFreeGroup` (TauCeti/GroupTheory/FreeGroup/Howson.lean);
- `rank_sub_one_eq_index_mul` (§2.11) is `Subgroup.rank_sub_one_eq_index_mul_natCard_sub_one` at `α = Fin n` (FreeGroup/Schreier.lean), by `simpa`;
- `coordGroup_iso_iff_wordMap_iso` (§5.12 (4)) is `TauCeti.GroupAlgGeom.coordGroup_iso_iff_wordMap_iso`, the same statement word for word (GroupAlgGeom/WordMap.lean);
- `merzljakov` (§§7.10–7.11) is `FreeGroup.exists_formalSolution_of_skolem` with the letters `0 ≠ 1` of `Fin n` (FreeGroup/Merzljakov/FormalSolution.lean, whose closing example is this statement);
- `isFullyResiduallyFree_centralizerExt` (§8.6) is `TauCeti.LimitGroup.isFullyResiduallyFree_centralizerExt` with `IsAdmissibleCentralizerStep.ne_one` (LimitGroup/CentralizerExtension/Discrimination.lean); the library theorem needs only `u ≠ 1` and no nonabelian hypothesis.

The repair that keeps the record: move the five into the docstring's list of theorems the pin proves, drop their `sorry` statements, and name the declaration in each README item on an `*In Tau Ceti:*` line; the README statements stay as they are. The description's count of headlines changes with it.

## C02 — The definitions the file makes for its headlines now duplicate carriers of the pin

`Suggested.lean` keeps definitions only where a headline needs them, and at `2fd255d` it did. At `f98bd9c` the pin has `TauCeti.IsFreelyIndecomposable` and `TauCeti.GrushkoDecomposition` (TauCeti/GroupTheory/Coprod/FreelyIndecomposable/Basic.lean), `TauCeti.LyndonLength` with `LyndonLength.IsFree` (LyndonLength/Basic.lean), `TauCeti.GroupAlgGeom.Lift.IsCompatible`, `Lift.HasLift` and `Lift.HasCompleteLift`, and `TauCeti.GroupAlgGeom.Quadratic.Standard.IsRegular` (GroupAlgGeom/Quadratic/Regular.lean). An implementer who proves `exists_isGrushkoDecomposition`, `exists_free_lyndonLength` or the two theorems of §11.5 on the file's own copies must then compare each copy with the library's notion. Stating these headlines on the library's carriers, as R01 does for §11.6, removes the fourteen local definitions or most of them; where a local form is kept on purpose (the explicit atoms of §6.5, say), a clause in its docstring saying how it relates to the library's would do.

## C03 — Several pointers into the library describe the pin `2fd255d`, not the pin of this head

A reader who follows them finds nothing, or finds the declaration elsewhere.

- The docstring names `TauCeti.GroupAlgGeom.isEquationallyNoetherian_of_freeGroupBasis` for "free groups of countable rank". The pin has no such declaration; it has `TauCeti.GroupAlgGeom.isEquationallyNoetherian_of_isFreeGroup` (TauCeti/GroupTheory/GroupAlgGeom/Linear.lean), for free groups of any rank.
- The docstring's reason for §10.7, "there is no carrier for JSJ trees, their deformation spaces or `Hom`-diagrams", is out of date in its last item: the pin has `TauCeti.LimitGroup.MRDiagram` with `IsComplete`, `HasProperQuotients` and `HasLimitGroups` (LimitGroup/MRDiagram). Its modular groups are data of the diagram, so §10.7 as the README states it, with the JSJ modular groups of §10.6, still lacks that carrier; the reason should say so.
- In `### From Tau Ceti`, `CoordGroup`, `CoordGroup.coeff`, `CoordGroup.homOfMapsToWordMap_mk` and `CoordGroup.gHom_ext` are placed in TauCeti/GroupTheory/GroupAlgGeom/AlgebraicSet.lean. At the pin they are in GroupAlgGeom/CoordGroup.lean, which `AlgebraicSet.lean` no longer imports (the reason for the import this change adds); `V` is still in `AlgebraicSet.lean`.
- The headings `### From Mathlib (commit 1b1ccf4)` and `### From Tau Ceti (commit 2fd255d)`, the phrase "at the pinned commit `2fd255d`" in the word-map bullet and the Mathlib commit in the [LEAN] reference name the earlier pins; the manifest has Mathlib `9a422c5` and Tau Ceti `f98bd9c`.
- The bullet on `Subgroup.rank_le_one_add_index_mul_rank_sub_one` says that Layer 2 asks for the exact equality; the pin now proves it (C01).

## C04 — The description names the earlier pins and treats #4770 as open

"the pins Mathlib `1b1ccf4`, Tau Ceti `2fd255d`" and the Checks line "`lake build TauCetiRoadmap.FreeGroupsAndLimitGroups.Suggested` succeeds at Mathlib `1b1ccf4` and Tau Ceti `2fd255d`" describe an earlier head: this head contains `main` with the pin bump, and the file is elaborated at Mathlib `9a422c5` and Tau Ceti `f98bd9c`. "Nine other open pull requests change this folder" and the two sentences on #4770 are out of date as well: #4770 is in `main` and in this branch, and eight open pull requests besides #2205 change the folder. The text should also say that the merge of `main` required the import of `TauCeti.GroupTheory.GroupAlgGeom.CoordGroup`, and, once R01 and C01 are applied, give the new list of stated headlines.

## Previous findings

- none — the previous report, of `62ac341`, accepted with no finding, no small correction and no format note; its five bullets on the review before it were all "repaired", and the README is unchanged since.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Added import `TauCeti.GroupTheory.GroupAlgGeom.CoordGroup` | imports of `AlgebraicSet.lean` at the pin | `AlgebraicSet.lean` imports no `CoordGroup`; `CoordGroup`, `coeff` are defined in `CoordGroup.lean` | import needed; file elaborates | none |
| §11.6 on the pin's carriers | probe statement of R01 | elaborates; only warning `sorry`; `System.IsRegular` = each level empty or regular quadratic in all its variables | statable, absent | R01 |
| `fg_inf` | `exact Subgroup.FG.inf_of_isFreeGroup hH hK` | no error | proved at the pin | C01 |
| `rank_sub_one_eq_index_mul` | `simpa using H.rank_sub_one_eq_index_mul_natCard_sub_one` | no error (`Nat.card (Fin n) = n`) | proved at the pin | C01 |
| `coordGroup_iso_iff_wordMap_iso` | `TauCeti.GroupAlgGeom.coordGroup_iso_iff_wordMap_iso ι S T` | no error; statements identical | proved at the pin | C01 |
| `merzljakov` | `exists_formalSolution_of_skolem` with `a = 0`, `b = 1` in `Fin n`, `2 ≤ n` | no error | proved at the pin | C01 |
| `isFullyResiduallyFree_centralizerExt` | library theorem with `hadmissible.ne_one` | no error; `hnonabelian` unused | proved at the pin, more generally | C01 |
| Docstring: equationally Noetherian free groups | search of the pin for the named declaration | `…_of_freeGroupBasis`: 0 hits at `f98bd9c`, present at `2fd255d`; `…_of_isFreeGroup` present | pointer stale | C03 |

The rows for the untouched statements stand as in the previous review, of `62ac341`.

- Source locators checked against the text: none this round (the diff changes no README passage; the seeded sample does not fall in the changed line).
- Library declarations opened at the pin `f98bd9c`: 14 (`NTQ.System`, `System.equations`, `System.IsRegular`, `Lift.IsCompatible`, `Lift.HasLift`, `Lift.HasCompleteLift`, `Quadratic.Standard.IsRegular`, `MRDiagram`, the five theorems of C01, `isEquationallyNoetherian_of_isFreeGroup`); presence at `2fd255d` tested for each file.
- README file pointers: all 12 `TauCeti/…` and `Mathlib/…` paths exist at the pins; four declarations are in a different file from the one named (C03).
- Cross-roadmap citations resolved: none in the changed passage.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings (lines 43, 49, 58, 81, 88, 110, 131, 147, 165, 172, 205, 296, 307), nothing else. Probe of the five proofs and the §11.6 statement: one unused-variable warning and one `sorry`.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`. `git diff --stat origin/main...HEAD` shows the two files of the folder only.
- Overlap check: read SurfaceTopology, GraphsOfSpaces, AutomorphismsOfFreeGroups, RandomGraphs, SequentCalculusAndCutElimination; nothing shared. No id cited here is dropped by an open pull request and no id of this roadmap is dropped; #2205 and eight tree-wide revisions change the folder, with the order stated in the description.
- Source independence: changed passages only; the change is one import line, so 0 passages compared with 0 sources; largest share IFT, 59 of about 390 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the headlines are Makanin's decidability of equations (1982, 1984), Merzljakov's theorem, the Kharlampovich–Myasnikov and Sela theory of limit groups and Makanin–Razborov diagrams (1998, 2001), and the implicit function theorem of Kharlampovich–Myasnikov (2005), prerequisites of their work on Tarski's problems; README overview and IFT §1.

## Not verifiable

- The description's statement that the eight tree-wide revisions (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) carry one copy of this README and conflict with this head only in the §2.1 API list: their heads were not among the materials of this review.
- The description's statements about open Tau Ceti pull requests and Lean counterexamples compiled there: not among the materials of this review.
- Whether the pin's `Quadratic.Standard.IsRegular` and `Lift.HasLift` agree with the file's `IsRegularOrientable`, `IsRegularNonorientable` and `HasLift` on every input: not proved here; C02 rests only on both existing.

## Source issues

- none

## For the human reviewers

- **Scope.** README §10.9 says that no listed source proves its statements: JSJ Theorem 3.23 and KM06 Theorem 32 state decidability over a limit group without proof and attribute it to an unpublished 2002 preprint.
- **Open questions.** The description ends with six questions for the maintainers (§§6.5, 7.1, 7.2, 7.10, 10.9, 11.4) and lists five corrections to §§7.4, 7.5, 7.10 and 10.1a that it does not make.
