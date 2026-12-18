# Review of ArithmeticStatisticsPartVI (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `d6ad8f0`, with no finding, no small correction and no format note. The folder is unchanged, so this round read the pull request's title and description, as they stand now, against this head: nothing they say about this folder or about the tree is contradicted, and the counts the description quotes for this head, with the three new lines of the comparison with the merge base, were recomputed and agree. The standing note on the arrangement is left for the human reviewers.

## Previous findings

The previous review (of `d6ad8f0`) had no finding (no R-numbered remark), no small correction and no format note; there is nothing to account for.

## Verified sound

The folder's files are identical at `d6ad8f0` and at this head; no statement, heading or Lean declaration changes. The row below is for a statement the pull request's change to this folder (against its base) cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, line 35: the family of minimal pairs ordered by H = max(4\|A\|³, 27B²), cited to EllipticCurves §§8.1–8.2 | (A, B) = (0, 1), (−2, 1), (81, 729), (0, 0) | H(0,1) = max(0, 27) = 27, 4·0 + 27 = 27 ≠ 0; H(−2,1) = max(32, 27) = 32, 4·(−8) + 27 = −5 ≠ 0; (81,729): 3⁴ ∣ 81 and 3⁶ ∣ 729, not minimal; (0,0): 4·0 + 27·0 = 0, singular | agrees with §8.1's minimal-pair predicate and §8.2's height of that equation | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 35) | EllipticCurves §§8.1–8.2 | yes at this head ("8.1 The minimal-pair integral short equation", "8.2 The height of a curve over `ℚ`") | yes: the minimal-pair predicate with one equation per ℚ-class, and the height of that equation | unchanged since `d6ad8f0` |
| Remarks at lines 729 and 751 | EllipticCurves §8.1 | yes at this head | yes, as in the previous review | unchanged since `d6ad8f0` |

- Change since `d6ad8f0`: 0 lines in the folder. The READMEs of the suppliers it cites (EllipticCurves, ArithmeticStatisticsPartI to III) are unchanged since `d6ad8f0` too, and so are the library pins. The three files changed outside the folder (DiamondsAndVStacksPartII's README, EllipticCurveModularity's README and `Suggested.lean`) belong to folders of this pull request with reviews of their own; this roadmap cites neither.
- Pull request text against this head, for this folder: the folder's change against the base is three citations of EllipticCurves layer 8 (lines 35, 729, 751) that now name §8.1 or §§8.1–8.2, which is what "Citations elsewhere that name a single section's title or object now name that section" says; "EllipticCurves: … 8 → 7" agrees with §§8.1–8.7 at this head. No layer of this roadmap is divided, no supplier is added or dropped, no heading or declaration is removed, and the description claims none of these for it; the title describes the pull request as a whole and is not contradicted here.
- Pull request text against this head, for the tree: the section checker run on every roadmap at this head prints 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED and 1800 SLUG lines, as the description says; the ten unsectioned layers are EllipticCurves Layer 5, TensorGroupActionsAndEquivariantization Layer 4 and eight layers of VertexOperatorAlgebrasAndTensorCategories, as it says. Run against the merge base `05dde72` it prints, apart from SLUG lines, exactly one CYCLE line (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2), one UNRESOLVED line (DiamondsAndVStacksPartII's citation of AdicSpacesPartIV §R4.10) and one NO-NEEDS line (IntegralLattices 7A), as it says; AdicSpacesPartIV §R4.10 is a heading of that README on main and is absent at the merge base, as it says. The last merge of main is dated 2026-12-16, and 91 READMEs differ from the merge base. No line of either output concerns this folder.
- Dependency check: `depcheck: 43 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed, with the targeted build. Elaboration of `TauCetiRoadmap/ArithmeticStatisticsPartVI/Suggested.lean`: ten warnings, each `declaration uses sorry` (lines 138, 146, 155, 167, 178, 192, 202, 214, 261, 270); no error.
- Record: the README at the merge base and at this head differ in three lines (35, 729, 751); no layer, item, heading or declaration removed or renamed.
- Other open pull request on this roadmap: #5417; the two heads merge cleanly, so no order is needed. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartVII; nothing shared. The minimal pair and its height are owned by EllipticCurves §§8.1–8.2; this README cites them and does not restate them.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `d6ad8f0`), none shared; largest share Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links; contents not compared, since no layer is added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

Scope: mainstream mathematics — number theory. Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242 and 587–621, both verified on the journal's pages, carry the 2- and 3-Selmer headlines and the notions; the 5-Selmer mean and Bhargava–Skinner are arXiv preprints resting on them; Bhargava–Gross–Wang's arXiv page says "to appear in JAMS".

## Not verifiable

- The seeded sample's fifteen sections (4.2 to 4.28) lie outside the changed text, which is empty this round; their locators were not re-read and stand as in the earlier reviews.
- The description as quoted for this review is cut inside its entry for KloostermanMomentsAndPotentialAutomorphy; what follows the cut, and the entries of the other folders, were not checked here.
- The description's counts for the tree of the merge base (9, 702, 70, 1423, 49 and 1800) were not recomputed; they do not concern this folder.

## Source issues

- none

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
