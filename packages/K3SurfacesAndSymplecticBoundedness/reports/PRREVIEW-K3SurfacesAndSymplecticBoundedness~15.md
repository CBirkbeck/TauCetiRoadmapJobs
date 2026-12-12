# Review of K3SurfacesAndSymplecticBoundedness (pull request #5319 at c13d719)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 34 lines changed in the folder since `89f0f58`, all in `Suggested.lean`, together with a reading of the pull request's title and description against this head. The file now states its headlines on Tau Ceti's `IsK3` and `differentialForms` instead of local copies; the two are definitionally the former ones, the file elaborates, and no statement changes meaning. There are no findings, one small correction (a note of the description about other open pull requests is out of date) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The description's note on open pull requests that rewrite the Layer 6 Dependencies paragraph of this README no longer describes any open pull request

The note "Open pull requests that rewrite the same line of K3SurfacesAndSymplecticBoundedness" says that #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each rewrite the Layer 6 Dependencies paragraph ("AdicSpacesPartIII F0.3 becomes F0.6 and R2.10 becomes R2.1"), keep `gap:mathieu-permutation-model` in it and conflict with this pull request there. A reader planning the merges would look for seven conflicts that do not exist. At the open heads of 12 December 2026: `main` already has F0.6 and R2.1 in that paragraph (no F0.3 or R2.10 remains in the README on `main`); #4186, #4189, #4349, #4355 and #4396 carry no K3SurfacesAndSymplecticBoundedness folder; #4628 and #4629 carry one README, which differs from `main`'s in twelve lines (110, 222, 236, 304, 393, 658, 678, 693, 797, 839, 885, 902 of `main`'s text), none of them in a hunk this pull request changes and none in the Layer 6 Dependencies paragraph, and their conflicts with this pull request are in the BelyiMaps and DirectSummandsAndBigCohenMacaulay READMEs only. The description's own merge-order block already lists, for this folder, only #4628, #2772 and #5417.

The smallest change is to replace the note by one sentence: "No open pull request conflicts with this one in the README of K3SurfacesAndSymplecticBoundedness; #2772, #4628, #4629 and #5417 change other lines of it and merge cleanly there."

## N01 — Lines of a text extraction stand beside the printed locators

Not repaired from the two previous reports (the README did not change): the SporadicOrders contract (line 1434) still has "mukai (0.2), lines 59–63" and "mukai line 756", and §6.10 (line 919) "mukai lines 70, 76, 102; huybrechts lines 12268–12283"; 123 lines of the README carry such a reference. They resolve only in one extraction of each text; the printed locators beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `89f0f58`) had no findings. Of its remarks: C01 repaired (the local `def differentialForms` and `def IsK3` are gone; the file has `open TauCeti.AlgebraicGeometry (IsK3 differentialForms)` and its docstring says "none is restated here"); N01 not repaired, written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `IsK3` in every headline is now `TauCeti.AlgebraicGeometry.IsK3` (§1.1) | probe copy: `example : @IsK3 = @TauCeti.AlgebraicGeometry.IsK3 := rfl`; the five fields against the five former conjuncts; empty scheme | `rfl` elaborates. Fields in `K3Surface/Basic.lean`: smooth of relative dimension 2, proper, geometrically integral, `Nonempty (Ω² ≅ O)`, `Subsingleton H¹(O)`; `isK3_iff` gives the conjunction. Empty X: `not_isK3_of_isEmpty`. | Same predicate as the README's §1.1 | none |
| `differentialForms` is now `TauCeti.AlgebraicGeometry.differentialForms` | `rfl` probe; body at the pin; p = 0, 1, p > 2 | Body in `Modules/Differentials/Forms/Basic.lean`: p-th `SheafOfModules.exteriorPower` of `X.relativeDifferentials R` for the structure morphism f, identical to the deleted body (R a commutative ring, here the field k). p=0: O; p=1: Ω; p>2 on a K3: zero. | Same sheaf | none |
| `IsK3.hodgeNumbers` (§2.4) on the opened names | (p,q) = (0,0), (3,0), (1,1) against pinned lemmas | (0,0): 1, and `IsK3.finrank_cohomology_zero_unit_eq_one` gives 1 through `differentialFormsZeroIso`; (3,q): 0, and `IsK3.isZero_differentialForms` gives a zero sheaf; (1,1): 20 = 24 − 4. | Consistent with the library's own consequences | none |
| `isK3_quartic` (§1.6) concluding Tau Ceti's `IsK3` | F = 0; t = 0; t = 1 | F=0: Proj is ℙ³, relative dimension 3, excluded by the hypothesis. χ(O)=1−0+1=2=2·0+2; χ(O(1))=4=2+2. | Agrees with README §1.6 | none |
| `IsK3.mukaiMathieuBound`, `IsK3.tameMathieuEmbedding` (§§6.10–6.11): hypothesis `hX` against `symplecticAut` API | `#check @TauCeti.AlgebraicGeometry.IsK3.mem_symplecticAut_iff_of_ne_zero` in the probe | Its first explicit hypothesis is `IsK3 k (X ↘ Spec k)`, the type of `hX` in both headlines; no conversion is now needed. Binders present: `[CharZero k]`, `[IsAlgClosed k]`, `[Finite ↥G]`, `hG`, `hp`, `htame`. | Carrier mismatch of the previous C01 is gone | none |
| Docstring: "The two definitions below"; §1.2 "proved at the pin as `TauCeti.AlgebraicGeometry.isK3_fieldExtension_iff`" | count of `def`; the declaration at the pin | Definitions in the file: `quarticIdeal`, `geometricPicardRank` (2). `isK3_fieldExtension_iff` is in `TauCeti/AlgebraicGeometry/K3Surface/BaseChange.lean`: `IsK3 K (pullback.snd f …) ↔ IsK3 k f`. | True | none |
| `IsK3.projective` (§1.3), one-tactic probe after the change of carrier | `infer_instance`; `simp [hX]` | Both fail (no instance; `simp` makes no progress). | Not padding | none |

The rows for untouched statements stand as in the previous review, of `89f0f58`.

No changed passage cites another roadmap (the diff changes the import header, two sentences of the module docstring, one `open` line, and removes two definitions), so there is no table of supplier citations this round. The README did not change; its sentence on `Suggested.lean` in the Summary and the *In Tau Ceti:* line of §1.1 remain true of this head.

- Seeded sample: none of the fifteen sampled sections lies in a changed passage (the README is unchanged since `89f0f58`); no source locator was due this round.
- Library declarations opened at the pin (Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`): `IsK3`, `isK3_iff`, `IsK3.isIntegral`, `IsK3.isZero_differentialForms`, `IsK3.finrank_cohomology_zero_unit_eq_one`, `not_isK3_of_isEmpty` (`K3Surface/Basic.lean`); `differentialForms`, `differentialFormsZeroIso`, `differentialFormsOneIso`, `differentialFormsIsoDet` (`Modules/Differentials/Forms/Basic.lean`); `isK3_fieldExtension_iff` (`K3Surface/BaseChange.lean`); `symplecticAut`, `IsK3.mem_symplecticAut_iff_of_ne_zero` (`K3Surface/Symplectic.lean`).
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else (14 theorems, 2 definitions, no `set_option`, no sorried data). `#check @` of `IsK3.projective`, `isK3_quartic`, `IsK3.noVectorFields`, `IsK3.hodgeNumbers`, `IsK3.mukaiMathieuBound`, `IsK3.tameMathieuEmbedding` in a probe copy: every binder present, types as in the README.
- Dependency check output: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on the folder; notes only on the bare `import Mathlib` (not raised) and the twenty inherited gap declarations (D01). The README at this head has 20 distinct gap tokens and none for the Mathieu permutation model, which `main` has four times.
- Changes outside the folder: none beyond the nine folders named as the pull request's own (the diff against the base, those folders and this one excluded, is empty).
- Record: no layer, section or item of the README on the base is removed or retitled; the three Lean declarations removed against the base (`differentialForms`, `IsK3`, `isK3_fieldExtension_iff`) are ones the pinned Tau Ceti has, and §§1.1 and 1.2 name them on their *In Tau Ceti:* lines.
- Description against the head: the note on this roadmap matches (two headlines added, one restatement and the two local copies dropped, headlines on Tau Ceti's `IsK3`, `differentialForms` and `symplecticAut`, *In Tau Ceti:* lines on §§1.1, 1.2, 5.1, 20 gap declarations kept, the SporadicOrders contract naming `TauCeti.Sporadic.M24`, `TauCeti.Sporadic.M24.isPretransitive`, `TauCeti.Sporadic.card_M24`); the note on other open pull requests is C01.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness, EnriquesSurfaces (main); the change moves two definitions to their Tau Ceti owner and adds no object; the M₂₃ stabilizer is owned by SporadicOrders §1.3, the M₂₄ model, `IsK3`, `differentialForms` and `symplecticAut` by Tau Ceti; nothing shared. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; the 2 rewritten docstring sentences name library declarations and cite no source, so 0 passages were due for comparison with a source and none is shared; largest share huybrechts, as on main; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 state the bounds on finite symplectic groups of K3 surfaces of Mukai (1988) in characteristic zero and Dolgachev–Keum (2004) in positive characteristic, with Keum (2012) on orders of automorphisms; Layers 7–8 follow the polarized moduli of Rizov (2005). Rests on the README Summary and References and on mukai (0.3), dolgachev-keum Theorem 4.7.

## Not verifiable

- none

Automatic checks set aside as false positives: a rerun of the check on changes outside the folder flags the README or Lean file of BelyiMaps, DGAInfinity, DeformationAndDerivedPatchingAlgebraPartII, DerivedModuleAlgebra, DirectSummandsAndBigCohenMacaulay, ProfiniteCohomologyPartII, QWittVectors and SporadicOrders as not being supplier additions; these folders are the pull request's own and each has its own review.

## Source issues

- none

## For the human reviewers

- none
