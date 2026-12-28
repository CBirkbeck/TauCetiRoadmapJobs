# Review of AInfCohomology (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `ff00df2`, and the revised title and description accurately describe its citation changes. There are no findings or small corrections; the two earlier format notes on text untouched by this pull request remain nonblocking. Human final approval remains required.

## N01 — Untouched text: README References and §AI.3.4 use inconsistent capitalization of Scholze's source keys.

In `TauCetiRoadmap/AInfCohomology/README.md`, lines 1942 and 4437, `SCH18` contrasts with `Sch13`; `Sch18` would match. Carried from the previous review; this is outside this pull request's changes.

## N02 — Untouched text: README §AI.3.4's strict-containment citation could also name its definition.

In `TauCetiRoadmap/AInfCohomology/README.md`, line 1942, “(SCH18, Lemma 3.5, p. 12)” could read “Definition 3.4 and Lemma 3.5, p. 12”: the definition gives the valuative condition and the lemma uses it. Carried from the previous review; this is outside this pull request's changes.

## Previous findings

The review of `ff00df2` had no findings or small corrections.

- N01 — not repaired: README lines 1942 and 4437 still use `SCH18`; the passage is unchanged and remains a format note.
- N02 — not repaired: README line 1942 still cites Lemma 3.5 alone; the passage is unchanged and remains a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| AI.7.2 finite Tate construction, whose transport citation the PR narrows (README line 3529) | Trivial `C₂` and `C₃` actions on `Hℚ` | Orbits and fixed points: `Hℚ`; norms: multiplication by 2 and 3, inverse 1/2 and 1/3; both Tate cofibres: 0. | Agrees with the rational Check and monoidal transport. | None |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

No section changed since that review. The two supplier sections named by the PR's eleven citation changes against the merge base were reopened:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AI.7.2, lines 3549, 3563, 3585, 3605, 3676, 3768 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | Yes, line 1931 | Yes: Eilenberg–Mac Lane rings and the monoidal module/derived equivalence | Supplier unchanged since `ff00df2` |
| AI.7.2, lines 3529, 3549, 3628, 3630; ownership/contracts, lines 4126, 4313 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | Yes, line 1947 | Yes: monoidal concrete/abstract spectra comparison, including rings and modules | Supplier unchanged since `ff00df2` |

- Scope of change: 0 lines since `ff00df2`; against `b25317f`, 11 citation replacements, no targets, headings, layers, sources or Lean declarations changed.
- Source locators newly checked: 0; all 15 seeded targets are unchanged since the previous review. Library declarations newly opened: 0.
- Signatures: read all 11 supplied elaborated types; the six theorem signatures retain the standing hypotheses. Broader types of `mu` and `deRhamMap` do not remove theorem hypotheses.
- PR text: the citation-narrowing sentence and EnhancedDerivedSheaves entry match this folder; the stated total of 91 READMEs and 15 Lean files matches the diff. No change outside the authorized folder inventory and fingerprint record.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; none set aside. Independent elaboration passed with six `sorry` warnings only.
- Dependency check output: `depcheck: 170 roadmaps, 1028 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: CrystallineCohomology, CohomologyComparisons, PrismaticCohomology and PrismaticCohomology Parts II–IV stand as read in the previous review; no ownership changes here. Reopened #6810's AInfCohomology README: it equals this PR's merge-base README, so there is no competing edit to these citations. No cited id is reported dropped; collisions in other folders belong to those folders' reviews.

Source independence: changed passages only: 0 passages compared with 0 sources because neither reviewed file changed since `ff00df2`. Largest locator share remains CK as previously recorded, not recounted. Arrangement not compared again: no layer added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7 is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

Scope: mainstream mathematics — Bhatt–Morrow–Scholze, Publ. Math. IHÉS 128 (2018) (venue read in BMS2's bibliography) and 129 (2019) (Numdam item page); Česnavičius–Koshikawa, Compos. Math. 155 (2019) (arXiv journal reference). No cited manuscript is the pull request author's. The lowest rung states `ker θ` on Mathlib's Witt vectors.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the fingerprint report could not be made; the record's kinds and the description's classification totals were not independently verified.
- Previously recorded edition limits remain: the Nikolaus–Scholze page numbers at README line 3549 and the published BMS2 §2.3 page were not checked against those editions.
- The fifteen unchanged seeded targets were not reviewed anew in this incremental round.

## Source issues

- none

## For the human reviewers

- none
