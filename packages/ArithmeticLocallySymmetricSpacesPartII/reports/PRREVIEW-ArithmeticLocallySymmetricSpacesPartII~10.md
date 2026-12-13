# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at 17a0a45)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d686040`, so this round reads the pull request's title and description, which did change, against this head. There is no finding, no small correction and no format note: accepted. The title's count, the description's counts and every sentence about this folder agree with the head. Nothing is left for a human to decide.

## Previous findings

- none: the previous report had no finding, no small correction and no format note, and the folder is the same, line for line, as the head it read.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| NoncommutativeAndEquivariantIwasawa §1.15 (skew rank), as the description's table gives it to this roadmap | R = ℤ, 0 → ℤ → ℤ → ℤ/3 → 0 (multiplication by 3); M = R^a | rank 1 = 1 + 0; ℤ/3 has rank 0 and is killed by 3; rank a | the four properties §§1.3, 2.1, 3.4 use hold | none |
| NoncommutativeAndEquivariantIwasawa §0.19 named case, as the description's table and note give it | p = 3, m = 1: trivial module ℚ_p; A itself | grade 3, δ = 3 − 3 = 0, dimension 1; grade 0, δ = 3, dimension ∞ | both directions agree; L_G = p·sl₂(ℤ_p), n = 0, H = G; 3 ∤ 2 is very good for A₁ | none |
| Title: "Close 37 declared supplier gaps" | pairs (consumer README, gap slug) at the merge base and at this head | 37 slugs removed, none added: 2 + 2 + 13 + 3 + 3 + 4 + 8 + 2 over 8 consumers | agrees with the title and with "Citations in 8 consumer roadmaps" | none |
| Description: "25 of the new units, 4 of sections that `main` already had, 1 … in the pinned Tau Ceti, and 7 … consumers now state themselves" | the 37 slugs sorted by where the description sends each | new units 2 + 2 + 10 + 2 + 3 + 5 + 1 = 25; on `main` 2 + 1 + 1 = 4; Tau Ceti 1; consumer 3 + 1 + 1 + 2 = 7; total 37 | agrees | none |
| Description: "35 new units in 16 supplier roadmaps" | new unit headings per supplier README between the merge base and this head; rows of the table of new units | 1 + 3 + 3 + 2 + 4 + 2 + 1 + 1 + 1 + 6 + 1 + 1 + 1 + 1 + 6 + 1 = 35 in 16 READMEs; 16 rows summing to 35 | agrees | none |

The rows for the statements of this folder stand as in the previous review, of `d686040`; the diff changes none.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§1.3, 2.1, 3.4 | NoncommutativeAndEquivariantIwasawa §1.15 | yes, added by this pull request | yes | left noetherian domain, finitely generated left modules: finite, additive, zero exactly on torsion, a on R^a; unchanged since `d686040` |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes | the named case is this G and A; unchanged since `d686040` |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | as in the previous review |

- Folder against the previous head: 0 changed lines in `README.md` and `Suggested.lean`; the supplier NoncommutativeAndEquivariantIwasawa is also unchanged since `d686040`. Of the seeded sample no target falls in a changed passage, and the README flags no locator as unverified.
- Pull-request text against this head, read in full (the live description, past the point where the quoted copy is cut): the title's 37; "35 new units in 16 supplier roadmaps"; "README files (24) and four Lean files" (the diff against the merge base has 24 READMEs and the four `Suggested.lean` files the description names); the table of 14 declarations that stay (14 rows); "8 more declarations … seven keep their token" (4 + 2 + 1 kept, 1 closed on `main`); the row giving §§0.19 and 1.15 to this roadmap; the note that §0.19 is stated for split semisimple Lie algebra and very good p, with this roadmap's group as its named case, and rests on Ardakov–Wadsley §10.12 and Lemma 10.13; "Every cited roadmap is on `main`". All hold.
- Supplier sections read at this head: NoncommutativeAndEquivariantIwasawa §0.19 (definition, theorem, source line, proof steps 1–5, needs, Checks) and §1.15 (definition and its five properties), with its consumer line naming §§1.3, 2.1, 3.4 and §2.7 of this roadmap.
- Revision record: from the merge base to this head the folder changes 35 lines of `README.md` (18 insertions, 17 deletions), each replacing a gap token or contract by the citation of §1.15 or §0.19; no heading, layer or Lean declaration is removed, added or retitled; the README holds no gap token and no contract of the form "must provide".
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94).
- Other open pull requests: the pull request the description names as still open (#4856) is open, and the one it names as on `main` (#4811) is merged.
- Changes outside this folder lie only in the other folders the pull request owns; since `d686040` they are in ArithmeticKTheoryPartII, EllipticCurveModularityTotallyReal and GL2ModularityLifting, none of which this roadmap cites.

Overlap check: read CompletedCohomologyPartII, LocallyAnalyticDistributionsPartII and AutomorphyLiftingBeyondTaylorWiles as in the previous review; nothing changed in this folder, so no new object. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19; skew rank: owner NoncommutativeAndEquivariantIwasawa §1.15. One other open pull request changes this folder (the marking of core roadmaps) and merges cleanly with this one; none drops an id cited here. The section id that two open pull requests both add to SmoothRepresentationsOfLocalGroups is not cited by this folder. Nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
