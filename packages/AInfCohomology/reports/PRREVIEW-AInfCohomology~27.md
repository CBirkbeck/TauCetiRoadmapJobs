# Review of AInfCohomology (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: the reviewed README and Lean file are unchanged since the previous accepted review. The 60 changed lines belong to generated progress and status files inherited from main; this pull request still makes only eleven supplier-citation refinements in this folder. There are no findings or small corrections; two earlier format notes on text untouched by the pull request remain nonblocking. Human final approval remains required.

## N01 — Untouched text: README References and §AI.3.4 use inconsistent capitalization of Scholze's source keys.

In `TauCetiRoadmap/AInfCohomology/README.md`, lines 1942 and 4437, `SCH18` contrasts with `Sch13`; `Sch18` would match. This earlier format note concerns text outside this pull request's changes.

## N02 — Untouched text: README §AI.3.4's strict-containment citation could also name its definition.

In `TauCetiRoadmap/AInfCohomology/README.md`, line 1942, “(SCH18, Lemma 3.5, p. 12)” could read “Definition 3.4 and Lemma 3.5, p. 12”: the definition gives the valuative condition and the lemma uses it. This earlier format note concerns text outside this pull request's changes.

## Previous findings

The review of `5ec944d` had no findings or small corrections.

- N01 — not repaired: README lines 1942 and 4437 still use `SCH18`; the passage is unchanged and remains a format note.
- N02 — not repaired: README line 1942 still cites Lemma 3.5 alone; the passage is unchanged and remains a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| AI.7.2's use of the Eilenberg–Mac Lane module comparison, cited at README line 3549 | R = ℤ, M = N = ℤ/p, p = 2 and 3 | Resolution tensor: [𝔽_p →⁰ 𝔽_p]; H⁻¹ = H⁰ = 𝔽_p. Spectral tensor: π₁ = π₀ = 𝔽_p, others zero. | Shift and derived tensor agree; ordinary tensor would omit π₁. | None |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

The two supplier sections named by the pull request's citation refinements were reopened in `TauCetiRoadmap/EnhancedDerivedSheaves/README.md`; both are unchanged since the previous review.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AI.7.2, lines 3549, 3563, 3585, 3605, 3676, 3768 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | Yes, line 1931 | Yes: Eilenberg–Mac Lane rings and symmetric monoidal module/derived comparison | Applies to every commutative ring; preserves derived tensor and shifts |
| AI.7.2, lines 3529, 3549, 3628, 3630; ownership/contracts, lines 4126, 4313 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | Yes, line 1947 | Yes: symmetric monoidal concrete/abstract spectra comparison, including rings and modules | Provides transport of the supplied finite norms and spectral homology inputs |

- Changes: 60 lines since `5ec944d`, all in PROGRESS.md and STATUS.md and identical to the merge base; README.md and Suggested.lean unchanged. Against `47be388`: eleven citation replacements, no targets, layers, headings or declarations removed.
- Source locators newly checked: 0; none of the fifteen seeded targets changed. Library declarations newly opened: 0; no Lean statement changed.
- Signatures: read all eleven supplied elaborated types and the Lean declarations; all six theorem signatures retain their hypotheses. The broader definitions of `mu` and `deRhamMap` do not drop theorem hypotheses.
- PR text and scope: the citation-refinement description and EnhancedDerivedSheaves entry agree with this folder. The totals of 91 READMEs and 15 Lean files match; every changed file is in the authorized inventory or the fingerprint record. The core key is present.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; none set aside. Independent Lean elaboration passed with six `sorry` warnings only.
- Dependency check output: `depcheck: 169 roadmaps, 1174 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: CrystallineCohomology, CohomologyComparisons, PrismaticCohomology and PrismaticCohomology Parts II–IV stand as read in the previous review; no ownership changes here. Reopened #6810's AInfCohomology README: it equals this pull request's merge-base README, so there is no competing edit to these citations. No cited id is reported dropped; the addition-id collisions in other folders belong to their own reviews.

Source independence: changed passages only: 0 passages compared with 0 sources, because neither reviewed file changed since `5ec944d`. Largest locator share remains CK as previously recorded, not recounted. Arrangement not compared again: no layer added, removed or reordered.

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
