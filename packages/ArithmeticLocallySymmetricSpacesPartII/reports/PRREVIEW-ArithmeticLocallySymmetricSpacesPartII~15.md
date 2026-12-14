# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a7e3662`, so this round reads the pull request's title and description, which did change (fourteen corrected supplier sentences instead of fifteen, eight Lean files instead of seven, a new sentence on `AnticyclotomicLocalUnits/Suggested.lean`), against this head. There is no finding, no small correction and no format note: accepted. The title's count, the description's counts and every sentence about this folder agree with the head. Nothing is left for a human to decide.

## Previous findings

- none: the previous report had no finding, no small correction and no format note, and the folder is the same, line for line, as the head it read.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| NoncommutativeAndEquivariantIwasawa §1.15 (skew rank), cited by §§1.3, 2.1, 3.4 | R = ℤ, M = ℤ³ ⊕ ℤ/7; 0 → ℤ³ → M → ℤ/7 → 0; M = R^a | rank M = 3 = 3 + 0; ℤ/7 has rank 0 and is killed by 7; rank a | the four properties used hold | none |
| NoncommutativeAndEquivariantIwasawa §0.19 named case, cited by §2.7 | p = 3, m = 1 (dimension 3): trivial module ℚ_p; A itself | grade 3, δ = 3 − 3 = 0, dimension 1; grade 0, δ = 3, dimension ∞ | both directions agree | none |
| Title: "Close 45 declared supplier gaps" | gap slugs per consumer README at the merge base `72435ad` and at this head | removed 12 + 2 + 13 + 1 + 3 + 4 + 8 + 2 = 45 over 8 consumers (the last keeps 1 of 3); none added | agrees with the title and with "Citations in 8 consumer roadmaps" | none |
| Description: "35 new units in 16 supplier roadmaps" | numbered unit headings added per supplier README between the merge base and this head; rows of the table of new units | 1 + 3 + 3 + 2 + 4 + 2 + 1 + 1 + 1 + 6 + 1 + 1 + 1 + 1 + 6 + 1 = 35 in 16 READMEs; 16 rows summing to 35 | agrees | none |
| Description: "README files (24) and eight Lean files" | files the pull request changes against the merge base | 24 `README.md`, 8 `Suggested.lean`, nothing else and nothing outside `TauCetiRoadmap/` | agrees | none |
| Description: "thirteen in all"; "remaining ten"; "declaration on ModularCurvesPartII" | slugs of those READMEs at the merge base and the head | 13 → 0; 12 → 0, of which 2 closed in suppliers and 10 stated in the roadmap (10 new sections §§0.6–8.8); 1 → 0 | agrees | none |
| Description: "Fourteen existing sentences of suppliers are corrected" | its own breakdown | 6 + 1 + 1 + 6 = 14 | consistent with itself | none |
| Description: `AnticyclotomicLocalUnits/Suggested.lean` no longer states `exists_auxiliaryQuadraticField` | the file's diff; the pinned declaration; README §4.1 | one theorem removed, none left; `TauCeti.NumberField.exists_auxiliaryQuadraticField` (`TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.lean`) states 2 = P·Q with P ≠ Q, (p) prime, p ∤ class number, for p ≠ 2; README §4.1 names it | agrees | none |

The rows for the statements of this folder stand as in the previous review, of `a7e3662`; the diff changes none.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§1.3, 2.1, 3.4 | NoncommutativeAndEquivariantIwasawa §1.15 | yes, added by this pull request | yes: finite, additive, zero exactly on torsion, a on R^a | section and supplier unit unchanged since `a7e3662` |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes: the named case is this G and A | unchanged since `a7e3662` |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | as in the previous review |

- Folder against the previous head: 0 changed lines in `README.md` and `Suggested.lean`. NoncommutativeAndEquivariantIwasawa's folder is also unchanged since `a7e3662`; its consumer line names §§1.3, 2.1, 3.4 and 2.7 of this roadmap. No target of the seeded sample falls in a changed passage, and the README flags no locator as unverified.
- Pull-request text against this head, as far as the quoted copy runs (it is cut inside the paragraph after the table of declarations that stay; what follows was not read): the title's 45; "thirteen in all"; "35 new units in 16 supplier roadmaps"; "README files (24) and eight Lean files"; the table of 13 declarations that stay (13 rows); the row giving §§0.19 and 1.15 to this roadmap. All hold. Declarations removed from Lean files against the merge base: `exists_auxiliaryQuadraticField`, `exists_cm_lines_with_ideal_product` with `conjugateFractionalIdeal` and `IsSkewCMLine`, `realCyclotomic_isCMField`, `odd_involution_descent`; no other, as the description says.
- Library declarations opened at the pin: 1 (`TauCeti.NumberField.exists_auxiliaryQuadraticField`); the others named in the description were opened in the previous review and the pin has not moved for them.
- Revision record: from the merge base to this head the folder changes 35 lines of `README.md` (18 insertions, 17 deletions), each replacing a gap token or contract by the citation of §1.15 or §0.19; no heading, layer or Lean declaration is removed, added or retitled; the README holds no gap token and no "must provide" contract.
- Dependency check: `depcheck: 25 roadmaps, 108 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94).
- Changes outside this folder against the merge base lie only in the other 23 folders the pull request owns.

Overlap check: read CompletedCohomologyPartII, LocallyAnalyticDistributionsPartII and AutomorphyLiftingBeyondTaylorWiles as in the previous review; nothing changed in this folder, so no new object. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19; skew rank: owner NoncommutativeAndEquivariantIwasawa §1.15. One other open pull request changes this folder (the marking of core roadmaps) and merges cleanly with this one; none drops an id cited here. The section id that two open pull requests both add to SmoothRepresentationsOfLocalGroups is not cited by this folder. Nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- The part of the description after the point where the quoted copy is cut: outside this round's check.
- The description's count of fourteen corrected supplier sentences: consistent with its own breakdown, not recounted against the suppliers' diffs, which have reviews of their own.
- "The eight files build": none of the eight is this folder's; only this folder's `Suggested.lean` was elaborated here.

## Source issues

- none

## For the human reviewers

- none
