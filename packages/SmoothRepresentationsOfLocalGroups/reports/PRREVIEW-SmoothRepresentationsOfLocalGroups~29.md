# Review of SmoothRepresentationsOfLocalGroups (pull request #4856 at 1fc8d0f)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 97 lines changed since `7ca2867`. The change is the merge of main, which brought §SR.5.4 (inertial types and their K-types) with the generated progress and status files, and the renumbering of this pull request's two units of Layer SR.5 to §SR.5.5 (unitary principal series of GL_k) and §SR.5.6 (mirabolic restriction of cuspidal representations); no statement changed, and every citation of the two units, here and in GanGrossPrasadUnitaryGroups, follows the new numbers. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- none: the previous report (of `7ca2867`) raised no finding, small correction or format note; its two repaired points (the split case of SR.3.5 and the [GGP09] page locators) are untouched at this head.

## Verified sound

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.5.5 (was SR.5.4), as cited by the consumer sentence and by GanGrossPrasadUnitaryGroups §3.10 | k = 1; k = 2, χ₁ = χ₂; k = 2, χ = ν^{1/2} ⊗ ν^{−1/2} | k = 1: dim π_U = 1 = 1!. k = 2: dim π_U = 2 = 2!, both characters δ_B^{1/2}χ, nonsplit; nonunitary χ₁ = νχ₂ reducible. Consumer contract: k!, δ_B^{1/2}·wχ, Whittaker line | agree | none |
| SR.5.6 (was SR.5.5), as cited by GanGrossPrasadUnitaryGroups §2.4 | n = 1; n = 2 | n = 1: P₁ trivial, c-Ind = ℂ. n = 2: C_c^∞(F^×), codimension 0 for cuspidal, 2 for principal series. Consumer contract: last-row mirabolic, unnormalised c-Ind, characteristic zero | agree | none |
| Numbering of Layer SR.5 | units after SR.5.3 on main and at this head | main: SR.5.4 *inertial-k-types*. Head: SR.5.4 unchanged from main, then SR.5.5, SR.5.6, each the next free id, at the end of the layer before Examples | as the rule for additions requires | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `7ca2867`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.5.5 | ReductiveGroupsPartII RG2.4 | yes | yes | unchanged *Needs:* line; only the heading number changed |
| Downstream consumers (SR.5.5) | GanGrossPrasadUnitaryGroups §3.10 | yes | yes | its *Needs:* line and the Layer 3 dependencies cite §SR.5.5; its contract restates the unitary principal series with k! coinvariants |
| Downstream consumers (SR.5.6, SR.3.5) | GanGrossPrasadUnitaryGroups §2.4 | yes | yes | its route and *Needs:* line cite §SR.3.5 and §SR.5.6; its contract restates the mirabolic restriction |
| Downstream consumers (SR.5.4) | CompletedCohomologyAndLocalGlobalCompatibilityPartII §§6.2–6.3 | yes (main) | yes | main's row and section, unchanged by this pull request; that roadmap cites §SR.5.4 (*inertial-k-types*) |

- Renumbering: every occurrence of SR.5.4, SR.5.5 and SR.5.6 in the roadmaps at this head, on main and at the open heads was read: 8 in GanGrossPrasadUnitaryGroups (all to the new numbers, each matching the unit by its subject), 6 in CompletedCohomologyAndLocalGlobalCompatibilityPartII (all to main's SR.5.4), 5 in this README. No stale number; no link to a heading anchor of the two renumbered units.
- Record: against main the folder differs only in `README.md` (244 insertions, 5 deletions, the same five lines extended at their ends as before); no layer or item of main is removed or retitled, and §SR.5.4 is main's text line for line.
- Seeded sample: none of the 15 targets lies in a changed passage.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 39 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): 12 `sorry` warnings, no error. No declaration added or changed, so no signature was compared again.
- Changes outside the folder: only the other roadmap folders this pull request names as its own; nothing outside `TauCetiRoadmap/`.
- Pull request text, read in full against this head: it lists the four added units as §SR.3.5, §SR.4.6, §SR.5.5 and §SR.5.6, says that main now has §SR.5.4 and that GanGrossPrasadUnitaryGroups §3.10 cites §SR.5.5 and its §2.4 cites §SR.5.6, and names the corrected sentence of §SR.6.1; all as the head has it.
- Venues read on the publisher's archive: 2 (Cas80, BZ77, both on Numdam).

Overlap check: read LocalFactorsOfTwistsAndTypes (main), SmoothRepresentationsOfLocalGroupsPartII (main), LocallyAnalyticRepresentationsOfLocalGroups (main); owners as in the earlier reviews, and the renumbering shares nothing with them. The unit that another pull request added as §SR.5.4 is now on main, and this pull request's units take the next ids after it, so no id of this roadmap has two adders.

Source independence: changed passages only; the change alters two heading numbers and one consumers sentence and adds no prose of this pull request's own, so 0 passages compared with 0 sources this round; largest share Ber92, as in the earlier reviews; no layer added, removed or reordered, so contents not compared.

Research link: SR.5.6 is the Gelfand–Kazhdan restriction theorem and SR.3.5 the choice of auxiliary cuspidal data that Gan, Gross and Prasad (2009, §15) use for uniqueness of Bessel models; SR.4.6 is Macdonald's formula as proved by Casselman (1980), used by Harris (2012) and Zhang (2014). Rests on the README's references and on those texts.

Scope: mainstream mathematics — the four added units state results of Casselman (Compositio Math. 40, 1980) and Bernstein–Zelevinsky (Ann. Sci. ENS 10, 1977), both verified on Numdam, and of Gan–Gross–Prasad, Harris and Emerton–Helm, read as arXiv preprints; Zhang, J. Amer. Math. Soc. 27 (2014), per the README. No cited author is the pull request's author.

## Not verifiable

- [AKY] §1.2, §2.3 and Lemma 2.9, the locators of *highest-derivative-adapter*: not opened; the target is untouched.
- The journal versions of [GGP09], [Harris] and [EH]: their arXiv pages carry no journal reference, and the publishers' pages were not opened; the README cites the arXiv versions it reads.

## Source issues

- none

## For the human reviewers

- none
