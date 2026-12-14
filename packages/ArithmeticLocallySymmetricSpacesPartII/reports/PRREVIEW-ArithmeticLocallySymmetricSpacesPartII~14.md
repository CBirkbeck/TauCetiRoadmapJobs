# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at a7e3662)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `dee488e`, so this round reads the pull request's title and description, which did change (45 closed declarations instead of 47, two of sections on `main` instead of four, seven Lean files instead of four), against this head. There is no finding, no small correction and no format note: accepted. The title's count, the description's counts and every sentence about this folder agree with the head. Nothing is left for a human to decide.

## Previous findings

- none: the previous report had no finding, no small correction and no format note, and the folder is the same, line for line, as the head it read.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| NoncommutativeAndEquivariantIwasawa §1.15 (skew rank), as the description's table gives it to this roadmap | R = ℤ, M = ℤ² ⊕ ℤ/5; 0 → ℤ² → M → ℤ/5 → 0; M = R^a | rank M = 2 = 2 + 0; ℤ/5 has rank 0 and is killed by 5; rank a | the properties §§1.3, 2.1, 3.4 use hold | none |
| NoncommutativeAndEquivariantIwasawa §0.19 named case, as the description's table gives it | p = 5, m = 2 (dimension 6): trivial module ℚ_p; A itself | grade 6, δ = 6 − 6 = 0, dimension 1; grade 0, δ = 6, dimension ∞ | both directions agree | none |
| Title: "Close 45 declared supplier gaps" | gap slugs per consumer README at the merge base `0d4c554` and at this head | removed 12 + 2 + 13 + 1 + 3 + 4 + 8 + 2 = 45 over 8 consumers (the last keeps 5 of 7); none added | agrees with the title and with "Citations in 8 consumer roadmaps" | none |
| Description: "25 of the new units, 2 of sections that `main` already had, 1 … in the pinned Tau Ceti, and 17 … consumers now state themselves" | the 45 slugs sorted by where the description sends each | new units 2 + 2 + 10 + 2 + 3 + 5 + 1 = 25; on `main` 1 + 1 = 2; Tau Ceti 1; consumer 3 + 1 + 2 + 1 + 10 = 17; total 45 | agrees | none |
| Description: "35 new units in 16 supplier roadmaps" | numbered headings added per supplier README between the merge base and this head; rows of the table of new units | 1 + 3 + 3 + 2 + 4 + 2 + 1 + 1 + 1 + 6 + 1 + 1 + 1 + 1 + 6 + 1 = 35 in 16 READMEs; 16 rows summing to 35 | agrees | none |
| Description: "README files (24) and seven Lean files" | files the pull request changes against the merge base | 24 `README.md`, 7 `Suggested.lean`, nothing else and nothing outside `TauCetiRoadmap/` | agrees | none |
| Description: "ArithmeticKTheoryPartII's remaining ten"; "EllipticCurveModularityPartII's declaration on ModularCurvesPartII" | slugs of those READMEs at the merge base | 12 at the base, 2 closed elsewhere (IntegralIwasawaTheory §12.7, SchemeKTheoryOperations §6.14), 10 left; 1 at the base, 0 at the head | agrees | none |

The rows for the statements of this folder stand as in the previous review, of `dee488e`; the diff changes none.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§1.3, 2.1, 3.4 | NoncommutativeAndEquivariantIwasawa §1.15 | yes, added by this pull request | yes: finite, additive, zero exactly on torsion, a on R^a | section unchanged since `dee488e`; its consumer line names these sections |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes: the named case is this G and A | section unchanged since `dee488e` |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | as in the previous review |

- Folder against the previous head: 0 changed lines in `README.md` and `Suggested.lean`. NoncommutativeAndEquivariantIwasawa's README changed since `dee488e` in five needs lines of §§0.12, F.3, F.4, 4.0 and 4.3 (citations of DerivedModuleAlgebra and ImaginaryQuadraticClassNumber), none in §0.19, §1.15 or the consumer line for this roadmap. No target of the seeded sample falls in a changed passage, and the README flags no locator as unverified.
- Pull-request text against this head, as far as the quoted copy runs (it is cut inside the Notes for review; what follows was not read this round): the title's 45; "thirteen in all" (13 slugs at the base, 0 at the head); "35 new units in 16 supplier roadmaps"; "README files (24) and seven Lean files"; the table of 13 declarations that stay (13 rows); "8 more declarations … seven keep their token" (4 + 2 + 1 + 1); the row giving §§0.19 and 1.15 to this roadmap. All hold. Of the Lean sentences: the three removed theorems (`exists_cm_lines_with_ideal_product` with its two definitions, `realCyclotomic_isCMField`, `odd_involution_descent`) are the only declarations removed, GL2ModularityLifting's file now has no `sorry`, four `sorry` lines leave IntegralIwasawaTheory's file, and the Tau Ceti theorems named for them and for `gap:character-prime-multiplicity` exist at the pin (`TauCeti/NumberTheory/NumberField/Cyclotomic/SkewCMLine.lean`, `TauCeti/RepresentationTheory/Character/OddInvolution.lean`, `TauCeti/RingTheory/Iwasawa/RootMultiplicity.lean`, `TauCeti/RingTheory/Iwasawa/LambdaInvariant.lean`). "Fifteen existing sentences of suppliers" agrees with its own breakdown (6 + 3 + 6); the sentences were not recounted in the suppliers' diffs.
- Revision record: from the merge base to this head the folder changes 35 lines of `README.md` (18 insertions, 17 deletions), each replacing a gap token or contract by the citation of §1.15 or §0.19; no heading, layer or Lean declaration is removed, added or retitled; the README holds no gap token and no "must provide" contract.
- Dependency check: `depcheck: 29 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94).
- Changes outside this folder lie only in the other folders the pull request owns.

Overlap check: read CompletedCohomologyPartII, LocallyAnalyticDistributionsPartII and AutomorphyLiftingBeyondTaylorWiles as in the previous review; nothing changed in this folder, so no new object. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19; skew rank: owner NoncommutativeAndEquivariantIwasawa §1.15. One other open pull request changes this folder (the marking of core roadmaps) and merges cleanly with this one; none drops an id cited here. The section id that two open pull requests both add to SmoothRepresentationsOfLocalGroups is not cited by this folder. Nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- The part of the description after the point where the quoted copy is cut (inside the Notes for review): outside this round's check.
- The description's count of fifteen corrected supplier sentences: consistent with its own breakdown, not recounted against the suppliers' diffs, which have reviews of their own.

## Source issues

- none

## For the human reviewers

- none
