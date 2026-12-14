# Review of PadicLocalLanglandsForGL2Qp (pull request #5289 at 97d1f97)

**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since `b9c2d6d`, so the round reads the pull request's title and description against this head. Accepted with no finding: the title's count of 55 is the sum of the description's bullets, and every sentence of the description about this roadmap (the two reworded sentences of §0.2, the new §§4.12, 6.12 and 6.13 and the roadmaps they are written for, the files changed) agrees with the head. No small correction, no format note, and nothing is left for a human to decide.

## Previous findings

- The previous review had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Title: "Close 55 declared supplier gaps" | Sum of the description's bullets | 35 citations + 2 + 4 + 6 + 4 + 1 + 2 + 1 stated or settled in their consumers = 55; title says 55 | Agree | none |
| Description: "35 new units in 12 supplier roadmaps" | The table of new units | 11+6+3+3+2+1+2+1+1+3+1+1 = 35 units in 12 rows; this roadmap's row: §4.12, §6.12, §6.13 | Agree | none |
| Description: files changed | Diff of the head against its merge base | 24 `README.md` and 6 `Suggested.lean` (the five of the "Files changed" paragraph and AutomorphicCongruences', named in the next sentence); all in the 24 roadmap folders of the pull request | Agree | none |
| Description: the sentence on this roadmap's §0.2 | Folder diff against the merge base | 69 insertions, 2 deletions; the 2 deleted lines are the two sentences of §0.2, now "every field `K` as in the first paragraph of this section"; no "p-adic field" left in the README | Agree | none |
| Description: §4.12 for LocalGaloisDeformationRingsPartII, §6.12 for AutomorphicCongruences, §6.13 for ModpRepresentationsOfGL2OverLocalFields | The consumers at this head | LocalGaloisDeformationRingsPartII §§0.5, 4.3 *Needs:* and contracts cite §4.12; AutomorphicCongruences §§3.1, 3.5, 3.7, 3.8 cite §6.12; ModpRepresentationsOfGL2OverLocalFields §1.4 cites §6.13, §5.7 cites §4.12 | Agree, and agree with the README's two consumer sentences | none |
| §6.13 Check (cited by the description's bullet on ModpRepresentationsOfGL2OverLocalFields): `Ext¹_{G,1}(1,1) = Hom(ℚ_p^×/(ℚ_p^×)², k)` | `p` odd; `p = 2` | `p` odd: group of order 4, exponent 2, 2 invertible in `k`, so 0. `p = 2`: `ℚ₂^×/(ℚ₂^×)²` of order 8, so dimension 3. Finite in both | Consistent with (iii) | none |

The rows for the untouched statements stand as in the previous review, of `b9c2d6d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no changed section) | — | — | — | the folder is unchanged since `b9c2d6d`; the three supplier citations of §0.2 stand as tabulated there |

- Source locators checked against the text: none this round; no passage of the folder changed and no target of the seeded sample lies in changed text.
- Cross-roadmap citations resolved: the consumer citations of §§4.12, 6.12 and 6.13 in three roadmaps of this pull request at this head (8 sections); AutomorphicCongruences changed since `b9c2d6d` and its four citations of §6.12 are still in §§3.1, 3.5, 3.7 and 3.8.
- Record: against the merge base no heading, layer, item or Lean declaration is removed or retitled; five headings added (§4.12, §6.12, §6.13, two reference entries).
- Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 108 and 147), nothing else. The worker's automatic checks all passed.
- Changes outside the folder: none outside the 24 roadmap folders of this pull request.
- No gap token and no supplier contract in this README. The two declarations other roadmaps keep against this one (`ext1-finite-length-into-compact-induction`, `fixed-radius-divisibility`) still stand in their consumers.
- The part of the description beyond the cut of the quoted text (inside the table of declarations that are not closed) was not read.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, LocalGaloisDeformationRings and ModpRepresentationsOfGL2OverLocalFields as in the previous review; nothing shared. One other open pull request changes this folder and merges cleanly with this head.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources this round, none shared; largest share COLMEZ10, 32 of 160 reference links. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: §4.12 gives the explicit tame case of Henniart's inertial local Langlands correspondence as used by Le–Le Hung–Levin (2019) and Breuil–Herzig–Hu–Morra–Schraen (2023); §6.12 the type modules by which Paškūnas (2015, 2016) proves Breuil–Mézard for generic `ρ̄`; the roadmap builds Colmez's (2010) correspondence. Rests on the README's summary and LLHL19 §2.3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
