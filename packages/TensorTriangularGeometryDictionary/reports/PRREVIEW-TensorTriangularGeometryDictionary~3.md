# Review of TensorTriangularGeometryDictionary (pull request #6567 at 311e255)

**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap folder is unchanged since the head the previous review accepted; the one change of the pull request since then, three lines in the From Mathlib contract of DGAInfinity for §5.6, is true at the pin. The title and description were read against this head: one small correction (a validation clause says nothing outside the folder changes, while the description itself lists the DGAInfinity addition), and one format note carried over, neither blocking. Two points remain for the human reviewers.

## C01 — The description's validation paragraph says the diff outside the folder is empty, and the pull request changes `TauCetiRoadmap/DGAInfinity/README.md`

A reader who checks the description against the diff finds the validation paragraph saying that the diff outside the roadmap folder "has 0 path(s)", two paragraphs below "Supplier additions: `TauCetiRoadmap/DGAInfinity` gains §5.6 …", and cannot tell which of the two describes the change. Against the base the pull request changes four files, one of them `TauCetiRoadmap/DGAInfinity/README.md` (46 lines added: §5.6, a Downstream consumers entry, a From Mathlib line and a References entry).

The clause would be right as: "outside the roadmap folder the diff changes only `TauCetiRoadmap/DGAInfinity/README.md`, where it adds §5.6 and the three list entries named above".

## N01 — The route of 8.1(v) states the Koszul vanishing criterion for one element and uses it for an ideal

Carried from the previous review, the text being unchanged. In 8.1(v) (README line 1161) "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z)" is used for z//a with a finitely generated; adding "by induction on the generators of a" would say how.

## Previous findings

- The previous report (of `19fc396`) has no R-numbered finding.
- N01 (format note) — not repaired: README line 1161 still reads "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z), so by (ii) z is L_V-local exactly when z//a = 0"; written again above as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| DGAInfinity §5.6 (cited by 5.1(i)), with its new From Mathlib line | empty family; X = 0 as a retract; D(k), cone of 0 : k → k | ⨁_∅ Hom(X, Y_i) = 0 = Hom(X, 0) as abelian groups, bijective; 0 is a retract of every compact Y and Hom(0, −) = 0; cone is k ⊕ k[1], Hom into ⨁_n k is ⨁_n k in degrees 0 and −1 | holds | none |
| From Mathlib line of DGAInfinity: "`preadditiveCoyoneda` (sending X to Hom(X, −) as a functor to abelian groups)" | the declaration at the pin | `CategoryTheory.preadditiveCoyoneda : Cᵒᵖ ⥤ C ⥤ AddCommGrpCat`, object map `Y ↦ (X ⟶ Y)` | as described | none |
| Description: "conflicts with #5319 in one place only" | three-way merge of `TauCetiRoadmap/DGAInfinity/README.md` at the true merge base with #5319 (6addf30) | one conflict hunk, after the McKaySkewGroup entry of Downstream consumers (this entry against a ProfiniteCohomologyPartII entry); §5.6 itself merges | as described | none |
| Description: the other pull requests of its shared-folder list | same merge with #6552 (3e1c2d3), #5417 (fc54031), #3364 (b26555b) | 0 conflict hunks each | consistent | none |

The rows of the previous review, of `19fc396`, stand for every statement of the folder: none changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1(i) | DGAInfinity §5.6 | yes, added by this pull request | yes: thickness of the compact objects, with its proof | its From Mathlib line now names the three declarations its *Needs:* line uses |

- Changed lines read in full: 3, in `TauCetiRoadmap/DGAInfinity/README.md` (From Mathlib). The roadmap folder has 0 changed lines since `19fc396`.
- Library declarations opened at the pin: 3, all present under the names the new line gives: `CategoryTheory.Limits.HasCoproducts` (`Mathlib/CategoryTheory/Limits/Shapes/Products.lean`), `CategoryTheory.preadditiveCoyoneda` (`Mathlib/CategoryTheory/Preadditive/Yoneda/Basic.lean`), `CategoryTheory.ObjectProperty.IsStableUnderRetracts` (`Mathlib/CategoryTheory/ObjectProperty/Retract.lean`).
- Description against the head: the summary block and each prose paragraph were compared with the README Summary, 3.1, 3.2, 4.1, 5.3, 8.1(iii), the supplier contracts and `Suggested.lean`'s docstring; the DGAInfinity paragraph with the diff against the base (§5.6, Downstream consumers, From Mathlib, References: exactly those four places); the Dependencies paragraph with the README's citations of LocalizationOfDGCategories (§0.3 in the Conventions, 3.1, 8.1; §5.1 in 4.1's Check) and with main (the other nine roadmaps named are there). One sentence is contradicted (C01).
- Cross-roadmap citations resolved again: LocalizationOfDGCategories §§0.3, 3.3, 5.1 at the head of #3788, which is the head the previous review read (db5c3e3); the tool lists no citation or Lean name found nowhere.
- `Suggested.lean` elaborates with four `sorry` warnings and nothing else. The automatic checks all pass on this head.
- Dependency check output: `depcheck: 35 roadmaps, 137 edges, 0 problem(s)`. Outside this folder and DGAInfinity the diff against the base is empty.
- Seeded sample: none of its sections lies in a changed passage; the locators stand as checked at `19fc396`.

Overlap check: read LocalizationOfDGCategories (open), GeneralAlgebraicKTheoryPartII and ChromaticHomotopyTheory (main); the graded centre and tensor-free central localization are owned by LocalizationOfDGCategories §§0.3, 5.1 and cited; finite chromatic localizations by GeneralAlgebraicKTheoryPartII §§4.5–4.6 and cited; the telescope separation by ChromaticHomotopyTheory, Part II; nothing has two owners.
Source independence: changed passages only: the 3 added lines name library declarations and cite no source; nothing to compare. As in the previous review: largest share Balmer2010, 28 of about 246 locators; contents compared with Balmer2010: independent.
Research link: the README's sources state their main theorems in this vocabulary: stratification of spectral Mackey functors (Barthel–Heard–Sanders 2023), Quillen stratification (Barthel–Castellana–Heard–Naumann–Pol 2025), permutation modules (Balmer–Gallauer 2025), isotropic points (Vishik 2024), cosupport (Barthel–Castellana–Heard–Sanders 2023). Rests on the README's Downstream consumers and those texts.

## Not verifiable

- HoveyPalmieriStrickland1997 (Thm 2.1.3(d), Thm 3.3.3, Appendix A): recorded as uncertified; each use is also carried by a source that was read.
- LocalizationOfDGCategories §§0.3, 3.3, 5.1 were read at the current head of #3788 and can change before it merges.
- The description's merge-order chain before #3788 (#2270, #5273) is generated and was not checked.

## Source issues

- **Gap** in Balmer2010 at Prop 4.2, p. 14: the source says locality is equivalent to the condition that a ⊗ b = 0 forces a or b ⊗-nilpotent; it should assume K ≠ 0, since for K = 0 the condition holds and the empty spectrum is not local; affects nothing.

## For the human reviewers

- 3.1(iii), 8.1 and a Check of 4.1 rest on LocalizationOfDGCategories, which exists only in another author's open pull request #3788; the description says #3788 must merge first.
- The pull request adds §5.6, a Downstream consumers entry, a From Mathlib line and a References entry to `TauCetiRoadmap/DGAInfinity/README.md`; its mathematics was checked here, its owner may want to see it.
- HoveyPalmieriStrickland1997 is cited without a certified copy (`TauCetiRoadmap/TensorTriangularGeometryDictionary/README.md` lines 886, 966, 1668); every use is doubled by a source that was read.
