# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `7ca2867`: the folder is as the previous review accepted it, and this round read the pull request's title and full description, as they stand now, against this head. What they say of this folder is right: the new §10.8 with its sources (HEN02 §1.9, JL18, CHEN06), the new supplier SmoothRepresentationsOfLocalGroupsPartII, the overlap with LocalFactorsOfTwistsAndTypes §6.4, and the counts (149 declarations, 106 units in 27 suppliers, 51 README files and eight Lean files). No finding, no small correction, one format note carried from the previous review, not blocking. The second owner of the local converse theorem stays on record as a deferred finding; nothing is left for the human reviewers.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators in the README. Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8, local converse theorem for generic `GL_n`, case `n = 1` (the description's "adds `n = 1`") | unramified `μ` with `q = 3`, `ψ` of conductor `O` (`ε = 1`), at `s = 0`: `μ(ϖ) = 1`, `2`, `1/2` | `γ(0,μ,ψ) = (1 − μ(ϖ))/(1 − μ(ϖ)⁻¹/3)`: `0`; `−1/(5/6) = −6/5`; `(1/2)/(1/3) = 3/2` | three distinct values; the zero at `q^s = μ(ϖ)` recovers `μ(ϖ)`, so twists of rank `max(1, n − 1) = 1` separate characters | none |
| §10.8 against LocalFactorsOfTwistsAndTypes §6.4 (the description's Overlap note) | hypotheses read side by side | §6.4: every nonarchimedean `F`, `n ≥ 2`, equal central characters, ranks `≤ n − 1` (and `≤ ⌊n/2⌋`); §10.8: characteristic 0, `n ≥ 1`, no central-character hypothesis, ranks `≤ max(1, n − 1)`, Weil–Deligne form | the note's description of both is exact; in characteristic 0 §6.4 is a case of §10.8 | none |

The rows for the untouched statements stand as in the previous review, of `7ca2867`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.8 *Needs:* and supplier contracts (unchanged) | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes, on `main`: "3.7 Rodier's heredity of genericity (*rodier-heredity*)" | yes, as in the previous review | the README on `main` does not name this roadmap (0 occurrences), so the description's "cited for the first time" is right |
| §10.8 *Needs:* (unchanged) | EndoscopicTransferAndUnitaryTraceComparison §§10.27, 10.29, 10.30 | yes, at this head: headings 10.27, 10.29 and 10.30 with the titles the *Needs:* line gives | yes, as in the previous review; that folder did not change since `7ca2867` | none |
| description, Overlap note | LocalFactorsOfTwistsAndTypes §6.4 | yes, on `main`: "6.4 The local converse theorem" | yes: hypotheses as in the table above | D01 stands |

- Changed lines in the folder since `7ca2867`: 0. Folder against `main`: `README.md` alone, 34 insertions and 7 deletions; headings added: §10.8 and "From TauCetiRoadmap.SmoothRepresentationsOfLocalGroupsPartII"; none removed; no Lean declaration added or removed; 11 layers at the merge base, none removed or retitled.
- Pull request's text against this head (the full description as it stands, 65,120 characters). Title: 149 = 128 declarations that become citations + 21 closed by the consumer, as the description states. "51 README files and eight Lean files": the change is 59 files, 51 `README.md` and 8 `Suggested.lean`, in 51 folders, nothing outside `TauCetiRoadmap/`. "106 new units in 27 supplier roadmaps": the New units list has 27 rows and its identifiers count to 106, with the row "AutomorphicLFunctionsAndLocalFactorsPartII: §10.8". Sources note: §10.8 cites HEN02 §1.9 (first Corollaire) for the statement, JL18 for the route when `n ≥ 2`, CHEN06 by locator alone; the README's §10.8 and References say the same. New-supplier note: SmoothRepresentationsOfLocalGroupsPartII is named for this roadmap. Overlap note: as in the tables above; Scope and ownership names §10.8. The description has no summary block; its generated blocks are the dependency and merge-order blocks, outside this check.
- Files changed outside the folder since `7ca2867`: the READMEs of AutomorphicSpectralTheory (6 lines, citation ids of AutomorphicLFunctionsAndLocalFactors; no heading changed) and GanGrossPrasadUnitaryGroups (which this README does not cite); both are the pull request's own folders. No section this README cites changed.
- Source locators checked against the text: 0; no passage changed, and the seeded targets lie in untouched text.
- Cross-roadmap citations resolved: 5 (SmoothRepresentationsOfLocalGroupsPartII §3.7 on `main`; EndoscopicTransferAndUnitaryTraceComparison §§10.27, 10.29, 10.30 at this head; LocalFactorsOfTwistsAndTypes §6.4 on `main`).
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 24 roadmaps, 111 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (no owned object changed); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred; the open revision #3027 of AutomorphicLFunctionsAndLocalFactors plans a further statement of it, as the description's merge-order notes say); nothing else shared. Two other open pull requests (#2772, #5417) change this folder and merge cleanly with this one. Ids this pull request adds to other suppliers that other open pull requests add too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4): the second to merge renumbers its addition and its citations; none is in this folder. No id this README cites is dropped by an open pull request.

Source independence: 0 passages compared, changed passages only, with 0 sources: the folder did not change; none shared. Largest share CFK, as in the previous review. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; nothing changed that cites them.
- The description's statements about the other folders (the per-roadmap paragraphs, the count of 28 consumer roadmaps, the contracts that stay declared): read only for the counts above and for what bears on this folder; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
