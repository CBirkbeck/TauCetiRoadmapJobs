# Review of ArithmeticStatisticsPartVI (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `2722446`, with no finding, no small correction and no format note. The folder is unchanged, so this round read the pull request's title and description against this head: nothing they say about this folder or about the tree is contradicted, and the counts the description quotes for this head were recomputed and agree. The standing note on the arrangement is left for the human reviewers.

## Previous findings

The previous review (of `2722446`) had no finding (no R-numbered remark), no small correction and no format note; there is nothing to account for.

## Verified sound

The folder's files are identical at `2722446` and at this head; no statement, heading or Lean declaration changes. The row below is for a statement the pull request's change to this folder (against its base) cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, line 35: the family of minimal pairs ordered by H = max(4\|A\|³, 27B²), cited to EllipticCurves §§8.1–8.2 | (A, B) = (−1, 0), (1, 1), (−16, 0), (−3, 2) | H(−1,0) = max(4, 0) = 4; H(1,1) = max(4, 27) = 27, and (I, J) = (−3, −27) gives H_IJ = max(27, 729/4) = 729/4, 27·27 = 4·729/4; (−16,0): 2⁴ ∣ 16, 2⁶ ∣ 0, not minimal; (−3,2): −4·(−27) − 27·4 = 0, singular | agrees with §8.1's predicate, §8.2's `shortEquationHeight` and the Lean `minimalShortPairs` | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `2722446`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 35) | EllipticCurves §§8.1–8.2 | yes at this head ("8.1 The minimal-pair integral short equation", "8.2 The height of a curve over `ℚ`") | yes: the minimal-pair predicate with one equation per ℚ-class, and the height max(4·\|a₄\|³, 27·a₆²) of that equation | unchanged since `2722446` |
| Remarks at lines 729 and 751 | EllipticCurves §8.1 | yes at this head | yes, as in the previous review | unchanged since `2722446` |

- Change since `2722446`: 0 lines in the folder. The suppliers' READMEs this folder cites (EllipticCurves, ArithmeticStatisticsPartI to III, HeightsRationalPointsAndObstructions) are unchanged since `2722446` too; EllipticCurves changed only in its generated progress and status files. The library pins are unchanged.
- Pull request text against this head, for this folder: the folder's change against the base is three citations of EllipticCurves layer 8 that now name §8.1 or §§8.1–8.2, which is what "Citations elsewhere that name a single section's title or object now name that section" says; "EllipticCurves: … 8 → 7" agrees with §§8.1–8.7 at this head; the citations of EllipticCurves Layer 7 and of the range "Layers 1, 4–8" are layer citations of layers or ranges the sentence leaves as they are. No layer of this roadmap is divided, no supplier is added or dropped, no heading or declaration is removed, and the description claims none of these for it.
- Pull request text against this head, for the tree: the section checker run with `--all` at this head prints 10 CYCLE, 701 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED and 1800 SLUG lines, as the description says; the ten unsectioned layers are EllipticCurves Layer 5, TensorGroupActionsAndEquivariantization Layer 4 and eight layers of VertexOperatorAlgebrasAndTensorCategories, as it says; no line of the output concerns this folder. The merge base is `05dde72`, the last merge of main is dated 2026-12-16, and 91 READMEs differ from the merge base, as it says. 49 − 10 = 39 agrees with "Thirty-nine layers".
- Module docstring of `Suggested.lean` against the pins (the modular comparison data are called not statable): the pinned Tau Ceti has `WeierstrassCurve.IsNewformOf` (`TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.lean`), which matches Fourier coefficients at almost all primes; it has no root number of an elliptic curve and no isogeny from a quotient of J₀(N), so the docstring's reason stands.
- Dependency check: `depcheck: 40 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed, with the targeted build. Elaboration of `TauCetiRoadmap/ArithmeticStatisticsPartVI/Suggested.lean`: ten warnings, each `declaration uses sorry` (lines 138, 146, 155, 167, 178, 192, 202, 214, 261, 270); no error.
- Record: the README at the merge base and at this head differ in three lines (35, 729, 751); no layer, item, heading or declaration removed or renamed.
- Other open pull request on this roadmap: #5417; the two heads merge cleanly, so no order is needed. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartVII; nothing shared. The minimal pair and its height are owned by EllipticCurves §§8.1–8.2; this README cites them and does not restate them.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `2722446`), none shared; largest share Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links; contents not compared, since no layer is added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

Scope: mainstream mathematics — number theory. Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242 and 587–621, both verified on the journal's pages, carry the 2- and 3-Selmer headlines and the notions; the 5-Selmer mean and Bhargava–Skinner are arXiv preprints resting on them; Bhargava–Gross–Wang's arXiv page says "to appear in JAMS".

Scope tests, with evidence. The field: the headline targets are theorems of number theory (average sizes of Selmer groups, average ranks, rational points on hyperelliptic curves). Published mathematics: as in the line above; the preprints (References 31, 32, 112) use only the notions the two Annals articles state. Personal mathematics: the cited authors (Bhargava, Shankar, Skinner, Gross, Wang, Poonen, Rains and others) do not match the pull request's author, and the README cites no manuscript or repository of the author's. Importance and fit: the targets are the Bhargava–Shankar line of arithmetic statistics; the lowest rung is the pinned Tau Ceti's classical 2-descent Selmer group, on which ten headline statements already elaborate.

## Not verifiable

- The seeded sample's fifteen sections (4.1 to 4.27) lie outside the changed text, which is empty this round; their locators were not re-read and stand as in the earlier reviews.
- The description as quoted for this review is cut inside its entry for PadicHodgeTheory; what follows the cut, and the entries of the other folders, were not checked here.
- The description's counts for the tree of the merge base (9, 702, 70, 1423, 49 and 1800) and the result of the checker's comparison with the merge base (one new CYCLE line, one new NO-NEEDS line) were not recomputed; they do not concern this folder.
- The journal versions of Bhargava–Skinner (Reference 112) and Bhargava–Gross–Wang (Reference 110) were not read on a publisher's page: the arXiv page of the first lists no journal, and the journal's page of the second refused the request.

## Source issues

- none

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
