# Review of K3SurfacesAndSymplecticBoundedness (pull request #5319 at 35182ab)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `c13d719` (0 lines), together with a reading of the pull request's title and description as they stand now against this head. The description's note on other open pull requests that change this roadmap, which the previous report found out of date, has been rewritten and is now true of every open head it names. There are no findings and no small corrections; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — Lines of a text extraction stand beside the printed locators

Not repaired from the three previous reports (the README did not change): the SporadicOrders contract (line 1434) still has "mukai (0.2), lines 59–63" and "mukai line 756", §6.10 (line 919) "mukai lines 70, 76, 102; huybrechts lines 12268–12283", and §6.11 (line 933) "dolgachev-keum lines 785, 862, 1566". They resolve only in one extraction of each text; the printed locators beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `c13d719`) had no findings. Of its remarks: C01 repaired (the description now reads "None of them conflicts with this pull request in that folder. #2772 changes one row of its References, and #4628 and #4629 the same twelve lines of its layers"); N01 not repaired, written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "None of them conflicts with this pull request in that folder" (#2772, #4628, #4629, #5417) | trial merge of this head with each of the four heads; per-folder diff of each against its merge base | #2772: README 1 line (line 1491, References). #4628 and #4629: README 12 lines each, identical text (lines 110–902); this head's hunks are at 23, 60, 74, 80, 460, 919–951, 1241, 1427–1432. #5417: `metadata.toml` +1. All four auto-merge in this folder. | True | none |
| Description: `IsK3.mukaiMathieuBound` "isomorphic to a subgroup of M₂₃, the stabilizer of the letter 0 … at least five orbits … order at most 960" (§6.10) | the Lean statement at lines 284–293; trivial G; order arithmetic | Lean: H ≤ image of `MulAction.stabilizer M24 0`, `G ≃* H`, `5 ≤` orbit count on `Fin 24`, `Nat.card G ≤ 960`. G=1: H=1 has 24 orbits ≥ 5, 1 ≤ 960. 244823040/24 = 10200960 ≥ 960. | Description, README §6.10 and Lean agree | none |
| Description: `IsK3.tameMathieuEmbedding` is "the first sentence of §6.11", order prime to p | Lean lines 301–309 against README line 933 | Lean: `[IsAlgClosed k]`, `ringChar k ≠ 0`, `¬ ringChar k ∣ Nat.card G`, conclusion the M₂₃ embedding only, no orbit count and no 960 bound. README: embedding and \|G\| ≤ 10200960 in the first sentence, 960 only outside the Artin-invariant-1 branch. | Agree | none |
| Description: "drops its `sorry` restatement of `isK3_fieldExtension_iff` … its own copies of `IsK3` and `differentialForms`"; "two more headlines" | declarations removed and added against the base | Removed: `differentialForms`, `IsK3`, `isK3_fieldExtension_iff` (3). Added: `IsK3.mukaiMathieuBound`, `IsK3.tameMathieuEmbedding` (2). File: 14 theorems, 2 definitions. | True | none |
| Description: "§§1.1, 1.2 and 5.1 *In Tau Ceti:* lines … lists `symplecticAut` among its Tau Ceti contracts … 20 gap declarations it keeps" | README lines 60, 80, 460, 1241; count of distinct gap tokens | Three *In Tau Ceti:* lines, under §§1.1, 1.2, 5.1. `symplecticAut` entry at line 1241. 20 distinct tokens; the Mathieu-permutation token occurs 0 times (4 on the base). | True | none |
| Description: the SporadicOrders contract names `TauCeti.Sporadic.M24`, `TauCeti.Sporadic.M24.isPretransitive`, `TauCeti.Sporadic.card_M24`; §1.3 is the only SporadicOrders section consumed as a target | the three names at the pin; SporadicOrders §1.3 at this head | `M24` and `isPretransitive` in `Mathieu/TwentyFour/PermutationModel.lean`, `card_M24 : Nat.card M24 = 244823040` in `Order.lean`. §1.3 (heading "The stabilizer of a letter in `M24` and its fixed letters") states the stabilizer order 10200960 = 2⁷·3²·5·7·11·23. | True | none |
| Description: "Ten README files" and the four `Suggested.lean` files it names | files changed against the base | 14 files: 10 READMEs, and `Suggested.lean` of BelyiMaps, K3SurfacesAndSymplecticBoundedness, QWittVectors, SporadicOrders; each of the four is described. | True | none |

The rows for untouched statements stand as in the previous review, of `c13d719`.

No passage of the folder changed, so no changed section cites another roadmap and there is no table of supplier citations this round. The two citations of SporadicOrders §1.3 (the *Needs:* lines of §§6.10 and 6.11, reviewed in earlier rounds) still resolve: the section is in the SporadicOrders README at this head, and SporadicOrders is on `main`.

- Seeded sample: none of the fifteen sampled sections lies in a changed passage (the folder is unchanged since `c13d719`); no source locator was due this round.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.Sporadic.M24`, `TauCeti.Sporadic.M24.isPretransitive` (`GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.lean`), `TauCeti.Sporadic.card_M24` (`Order.lean`, same directory).
- Cross-roadmap citations resolved: SporadicOrders §§1.1–1.3 at this head (3 sections); its downstream-consumers entry names this roadmap's §§6.10 and 6.11.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else (no `set_option`, no sorried data).
- Dependency check output: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on the folder; notes only on the bare `import Mathlib` (not raised) and the twenty inherited gap declarations (D01).
- Changes outside the folder: none beyond the nine folders named as the pull request's own (the diff against the base, those folders and this one excluded, is empty).
- Record: no layer, section or item of the README on the base is removed or retitled (8 layers at the merge base, 8 at the head); one heading added, "From TauCetiRoadmap.SporadicOrders".
- Title and description against the head: every sentence about this roadmap was checked (rows above); none is contradicted, and the changes a reader must know of are stated (a revision of a roadmap on `main`; three Lean declarations dropped and two added; SporadicOrders added as a supplier; no section removed or renumbered). The part of the description read here ends inside the generated merge-order block.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness, EnriquesSurfaces (main); the folder did not change, so no object was added; the M₂₃ stabilizer is owned by SporadicOrders §1.3, the M₂₄ model, `IsK3`, `differentialForms` and `symplecticAut` by Tau Ceti; nothing shared. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were due for comparison with a source and none is shared; largest share huybrechts, as on main; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 state the bounds on finite symplectic groups of K3 surfaces of Mukai (1988) in characteristic zero and Dolgachev–Keum (2004) in positive characteristic, with Keum (2012) on orders of automorphisms; Layers 7–8 follow the polarized moduli of Rizov (2005). Rests on the README Summary and References and on mukai (0.3), dolgachev-keum Theorem 4.7.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
