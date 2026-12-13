# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at dee488e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `17a0a45`, so this round reads the pull request's title and description, which did change (47 closed declarations instead of 37, with ArithmeticKTheoryPartII's ten now stated in that roadmap), against this head. There is no finding, no small correction and no format note: accepted. The title's count, the description's counts and every sentence about this folder agree with the head. Nothing is left for a human to decide.

## Previous findings

- none: the previous report had no finding, no small correction and no format note, and the folder is the same, line for line, as the head it read.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| NoncommutativeAndEquivariantIwasawa §1.15 (skew rank), as the description's table gives it to this roadmap | R = ℤ, M = ℤ² ⊕ ℤ/5; 0 → ℤ² → M → ℤ/5 → 0; M = R^a | rank M = 2 = 2 + 0; ℤ/5 has rank 0 and is killed by 5; rank a | the properties §§1.3, 2.1, 3.4 use hold | none |
| NoncommutativeAndEquivariantIwasawa §0.19 named case, as the description's table gives it | p = 5, m = 2 (dimension 6): trivial module ℚ_p; A itself | grade 6, δ = 6 − 6 = 0, dimension 1; grade 0, δ = 6, dimension ∞ | both directions agree | none |
| Title: "Close 47 declared supplier gaps" | gap slugs per consumer README at the merge base and at this head | removed 12 + 2 + 13 + 3 + 3 + 4 + 8 + 2 = 47 over 8 consumers; none added | agrees with the title and with "Citations in 8 consumer roadmaps" | none |
| Description: "25 of the new units, 4 of sections that `main` already had, 1 … in the pinned Tau Ceti, and 17 … consumers now state themselves" | the 47 slugs sorted by where the description sends each | new units 2 + 2 + 10 + 2 + 3 + 5 + 1 = 25; on `main` 2 + 1 + 1 = 4; Tau Ceti 1; consumer 3 + 1 + 2 + 1 + 10 = 17; total 47 | agrees | none |
| Description: "35 new units in 16 supplier roadmaps" | new unit headings per supplier README between the merge base and this head; rows of the table of new units | 1 + 3 + 3 + 2 + 4 + 2 + 1 + 1 + 1 + 6 + 1 + 1 + 1 + 1 + 6 + 1 = 35 in 16 READMEs; 16 rows summing to 35 | agrees | none |
| Description: "ArithmeticKTheoryPartII's remaining ten", "None of the nine roadmaps they were declared on" | that README's contracts at the merge base; its new headings at this head | 12 slugs at the base, 2 closed elsewhere (§12.7 of IntegralIwasawaTheory, §6.14 of SchemeKTheoryOperations), 10 left on 9 roadmaps; 10 new sections §§0.6, 0.7, 4.6, 4.7, 5.5, 7.8–7.10, 8.7, 8.8 | agrees | none |

The rows for the statements of this folder stand as in the previous review, of `17a0a45`; the diff changes none.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§1.3, 2.1, 3.4 | NoncommutativeAndEquivariantIwasawa §1.15 | yes, added by this pull request | yes | unchanged since `17a0a45`; its consumer line names these sections |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes | the named case is this G and A; unchanged since `17a0a45` |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | as in the previous review |

- Folder against the previous head: 0 changed lines in `README.md` and `Suggested.lean`; NoncommutativeAndEquivariantIwasawa is unchanged since `17a0a45` too. No target of the seeded sample falls in a changed passage, and the README flags no locator as unverified.
- Pull-request text against this head, as far as the quoted copy runs (it is cut inside the Notes for review; what follows was not read this round): the title's 47; "thirteen in all" for CompletedCohomologyAndLocalGlobalCompatibilityPartII (13 slugs at the base, 0 at the head); "35 new units in 16 supplier roadmaps"; "README files (24) and four Lean files" (the diff against the merge base has 24 READMEs and 4 `Suggested.lean` files); the table of 13 declarations that stay (13 rows); "8 more declarations … seven keep their token"; the row giving §§0.19 and 1.15 to this roadmap; CohomologyOfGroups and InverseGaloisAndArithmeticFundamentalGroups as new suppliers of ArithmeticKTheoryPartII (both `### From` headings are added); the inputs named for EllipticCurveModularityTotallyReal §2.4 (R17.5.13, R17.5.8, R17.5.10, GL2ModularityLifting §5.3, Wiles' Theorem 1.4.1, PotentialAutomorphyInfrastructure §2.3 all occur in that section) and its §2.2 alternative (b). All hold. "Nine existing sentences of suppliers" agrees with the note's own enumeration (1 + 1 + 1 + 1 + 3 + 2); the sentences were not recounted in the suppliers' diffs.
- Revision record: from the merge base to this head the folder changes 35 lines of `README.md` (18 insertions, 17 deletions), each replacing a gap token or contract by the citation of §1.15 or §0.19; no heading, layer or Lean declaration is removed, added or retitled; the README holds no gap token and no "must provide" contract.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94).
- Changes outside this folder lie only in the other folders the pull request owns; since `17a0a45` they are in ArithmeticKTheoryPartII and EllipticCurveModularityTotallyReal, neither of which this roadmap cites.

Overlap check: read CompletedCohomologyPartII, LocallyAnalyticDistributionsPartII and AutomorphyLiftingBeyondTaylorWiles as in the previous review; nothing changed in this folder, so no new object. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19; skew rank: owner NoncommutativeAndEquivariantIwasawa §1.15. One other open pull request changes this folder (the marking of core roadmaps) and merges cleanly with this one; none drops an id cited here. The section id that two open pull requests both add to SmoothRepresentationsOfLocalGroups is not cited by this folder. Nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- The part of the description after the point where the quoted copy is cut (the end of the Notes for review): outside this round's check.

## Source issues

- none

## For the human reviewers

- none
