# Review of ClassicalGroups (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 31 lines changed since `855180d` found no finding. Those lines arrive by the merge of `main` (the sharpened needs of §§2.1 and 2.3, the matching Dependencies, reading-order and contract sentences, and one renamed import); the citation of SchurWeyl §8.1 resolves, the three Tau Ceti declarations named for §2.1 exist at the pin with hypotheses that `ℂ` meets, and `Suggested.lean` elaborates. Two small corrections, both about text that is the same on `main` (Tau Ceti names and a file path that the pin does not have), and no format note; a note on the source manifest is left for the human reviewers.

## C01 — README §4.2 and the Tau Ceti contract name three character theorems that the pinned Tau Ceti does not have.

Carried from the previous review, unchanged. The *Needs* line of §4.2 (line 818) and the *From Tau Ceti* contract (lines 1939–1943) name `TauCeti.char_weylFDRepOfShape_diagramOf_diagonal_eq_sum_spechtChar`, `TauCeti.char_weylFDRepOfShape_diagonal_of_colLen_le_one` and `TauCeti.char_weylFDRepOfShape_diagonal_of_rowLen_le_one`; none occurs in the pinned Tau Ceti, so an implementer who follows the contract finds nothing. The pin has `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar` (`TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/SchurWeyl.lean`), apparently the first under a new name, and no one-row or one-column special case. The text is the same on `main`; a separate pull request could name the pinned declaration and describe the two special cases in prose if they are meant as targets.

## C02 — The file given for the commutation of the two actions on the tensor power is not in the pinned Tau Ceti.

In the scope paragraph, the sentence on what §2.1 consumes (line 1912) places `TauCeti.commute_permTensorAction_tensorPowerRep` in `TauCeti/RepresentationTheory/ClassicalGroups/TensorPower.lean`, and line 1929 cites the same file. At the pin that file does not exist: the declaration is in `TauCeti/RepresentationTheory/ClassicalGroups/TensorPower/Basic.lean`. The declaration itself and the two centralizer equalities are where the sentence says otherwise (`TauCeti/RepresentationTheory/Symmetric/TensorAction/GeneralLinear.lean`). The sentence is `main`'s, merged into this branch; replacing `TensorPower.lean` by `TensorPower/Basic.lean` in both places repairs it, here or in a separate pull request.

## Previous findings

- The previous review (at `855180d`) had no finding. Its C01 (the description did not name ClassicalGroups) is repaired: the description now says that ClassicalGroups gains §§6.6a and 6.6b, loses or renumbers no section, gains no supplier and keeps its `Suggested.lean`, which the head confirms against `main`. Its C02 stands and is C01 above.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §2.1 commutants, by the pinned centralizer equalities | `(n,d) = (1,2)`, `(2,2)` over `ℂ` | `(1,2)`: both images `ℂ` in `End = ℂ`; `(2,2)`: image of `ℂ[S₂]` dim 2, commutant `9+1 = 10 = dim Sym²(End ℂ²)`; its commutant dim 2 | holds; pin needs `Field`, `Infinite`, `d! ≠ 0`, all true for `ℂ` | none |
| §2.3 decomposition, needing SchurWeyl §8.1 | `(n,d) = (1,2)`, `(2,2)`, `(2,3)` | `1 = 1·1 + 0·1`; `4 = 3·1 + 1·1`; `8 = 4·1 + 2·2 + 0·1` | holds; §8.1's restriction `ℓ(μ) ≤ n` equals this sum since the Schur functor vanishes beyond height `n` | none |
| Section order between the two roadmaps | edges read at this head | ClassicalGroups §2.2 → SchurWeyl §8.1 → ClassicalGroups §2.3; ClassicalGroups §§2.2, 3.1, 3.3 → SchurWeyl §8.4; no ClassicalGroups section needs §8.4 | no cycle of sections | none |

The rows for untouched statements stand as in the previous review, of `855180d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | SchurWeyl §8.1 | yes, "The simultaneous decomposition" | yes: the `Sₙ × GL`-equivariant equivalence `schurWeylDecomposition`, every `d` and `n` | §8.1 needs ClassicalGroups §2.2 only |
| Layer 2 Dependencies | SchurWeyl §8.1; SchurWeyl Layer 2 | yes | yes | same edge as §2.3; Layer 2 owns the Young symmetrizers |
| Reading order (Layers 2–3) | SchurWeyl §8.1; SchurWeyl Layer 2 | yes | yes | §8.1 consumes the §2.2 image, §2.3 consumes §8.1 |
| *From SchurWeyl* contract | SchurWeyl §8.1, Layers 0–2, 7 | yes | yes | no return dependency: §8.1's Schur image is the Tau Ceti carrier |

- Source locators checked: none fall in the changed passages (no locator is added or changed); of the seeded sample only §2.3 is touched, in its *Needs* line.
- Library declarations opened at the pin: `TauCeti.commute_permTensorAction_tensorPowerRep` (`TauCeti/RepresentationTheory/ClassicalGroups/TensorPower/Basic.lean`); `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom` and `TauCeti.centralizer_range_permTensorAction_eq_range_tensorPowerRep_asAlgebraHom` (`TauCeti/RepresentationTheory/Symmetric/TensorAction/GeneralLinear.lean`); the module `TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Block.Succ` exists.
- Cross-roadmap citations resolved: 4 (table above), against SchurWeyl at this head, where the pull request also adds its §8.4.
- Record: against `main` the folder differs by the two added sections §§6.6a–6.6b only (104 insertions, 3 changed lines); no layer or item removed or renumbered; `Suggested.lean` equals `main`'s.
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 163 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`: 11 warnings `declaration uses sorry`, nothing else. The only change to the file is the import path, so no statement changed and the one-tactic probe had nothing new to test.

Overlap check: read SchurWeyl, TensorProductCombinatorics, LieHighestWeight; nothing shared. The Schur-functor image is owned here (§2.2) and the simultaneous decomposition by SchurWeyl §8.1, each citing the other's section; another open pull request conflicts with this one in other folders only, not in this folder.

Source independence: changed passages only. 5 passages (§2.1 and its needs, the §2.3 needs, the Layer 2 Dependencies, the reading-order sentence, the scope and contract sentences) compared with 0 sources: they cite no source and are bookkeeping in the roadmap's own words; no layer added, removed or reordered, so contents not compared: independent. Howe–Umeda 1991 could not be read (as before).

Research link: §§6.6a–6.6b are the Capelli identity (Capelli 1887; Howe–Umeda 1991; Caracciolo–Sokal–Sportiello 2009) and the images in `U(gl_n)` of the Yangian's quantum minors (Molev–Nazarov–Olshanski 1996; Molev 2003), whose coefficients are the Capelli generators of Molev's Gelfand–Tsetlin bases (2002). Rests on the README's References and the three open texts read.

## Not verifiable

- Howe–Umeda 1991, formula (1.12), p. 568: paywalled and not read; unchanged since the previous review, where the identity was checked against Caracciolo–Sokal–Sportiello, Corollary 1.3, and by computation.
- Capelli 1887 (Math. Ann. 29, 331–338): not opened; cited for attribution only.

Automatic checks set aside as false positives: the citation resolver lists ten Layer 6A names (`DiagonalOvergroups.determinantEqual` and nine more) as found nowhere, although the roadmap's own `Suggested.lean` declares each; it does not read that file.

## Source issues

- none

## For the human reviewers

- The decision that the family's published theorems live in general roadmaps was applied: TensorInductionAndFiniteGroupInputs 9.1 (a), (c), (d) and IntegralWeylModulesOfGeneralLinearGroups 3.1 cite §§6.6b and 6.6a, which state them. ClassicalGroups loses nothing.
- The board's source manifest for ClassicalGroups records only molev2002 and milne2022; the five works §§6.6a–6.6b cite are not recorded, and Howe–Umeda 1991 is paywalled and was not read.
