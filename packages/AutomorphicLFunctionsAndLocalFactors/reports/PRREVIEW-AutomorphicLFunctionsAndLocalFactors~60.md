# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of 57 changed lines since `05a3627`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, which the merge of main brought in and which are now identical to main's; `README.md` and `Suggested.lean` are unchanged. The pull request's sentences about this roadmap still agree with the head, and the count "51 README files and twelve Lean files" is still exact. No finding and no small correction; one carried format note. One deferred point stands, and one question stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 of its own. The second to merge renumbers its addition and its citations. The two pull requests also conflict in this README, so one is rebased on the other before either merges. (Carried.)

## Deferred findings

- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- none: the previous report, of `05a3627`, had no finding and no small correction. Its format note N01 and its question are carried above; the part of N01 about SmoothRepresentationsOfLocalGroups §SR.5.4 is dropped, since no second adder of that id is listed at the open heads now.

## Verified sound

No section of `README.md` changed since `05a3627`, so there is no changed section citing another roadmap and no new row for the table of supplier citations (`| section | cites | found | states what is used? | note |`); the rows of the earlier reviews stand.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample; the diff changes no statement) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | with `|a|^(ns)`: `3·5·2^(2·1) = 60`; with `|a|^s`: `3·5·2 = 30`; source has `|a|^{ns}` in both the Mellin integral and the section (CogdellColumbia lines 264–267, 279–282) | true; §1.1.3 is on printed pp. 4–5, with `Re(s)>1` and η a unitary idele class character, as the README states | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `05a3627`.

- The folder's change since `05a3627`: `PROGRESS.md` (7 lines added) and `STATUS.md` (35 added, 15 removed), both generated; against main the folder differs in `README.md` alone (356 insertions, 11 deletions, as before), so the two generated files are main's own. No heading removed, 15 added, no Lean declaration touched, no layer removed, retitled or added against the merge base `05dde72`.
- The pull request's text against this head: its sentences about this roadmap (the characteristic-zero exception for §§AL.3.1.4, AL.3.3.9, AL.3.3.11 and AL.4.2.5–AL.4.2.6; the MetaplecticAutomorphicForms row naming §§AL.0.3.1, AL.0.5, AL.0.6.1; AL.0.6.1 in place of AL.3.10.1; AL.3.1.1 and the genericity clause of AL.3.3.11) describe an unchanged README and stand as checked at `05a3627`. "51 README files and twelve Lean files": 51 and 12 against the merge base, none outside `TauCetiRoadmap/`. The title's 174 equals the description's 132 + 42.
- Cross-roadmap citations of the README: all resolve on main or at the open heads after the merge of main (none found nowhere); the ids AL.3.9.7 and the D02 lines were opened at this head.
- Source locators read against the text: 1 (CogdellColumbia §1.1.3, printed pp. 4–5).
- Dependency check: `depcheck: 38 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- Deferred findings: the prefix range "§§F.0–F.6" still stands in the old lines D02 names (the README is unchanged).
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous review; nothing shared beyond what that review records (no line of the README changed). No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none.

Source independence: changed passages only; the changed passages are generated status text identical to main's and cite no source; the 1 sampled passage (the Check of AL.3.5.1) compared with 1 source (CogdellColumbia), nothing shared beyond the formula; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The description is longer than the part quoted to this review: what follows the cut, including the list of new units by supplier and any paragraph on the order with #3027, was not read.
- The totals of the title and description for the whole pull request (174 declarations, 106 new units in 27 suppliers, 28 consumers) were not recounted beyond their internal sum; this folder's share (15 new units) agrees with them. The sentences about the other folders were read only where they name this roadmap's sections; each folder has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
