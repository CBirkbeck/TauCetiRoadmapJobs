# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `94f6fb5`: the folder is as the previous review accepted it, and this round read the pull request's title and full description, as they stand now, against this head. The new title count (154 = 129 declarations that become citations + 25 closed by the consumer) and the description's "51 README files and twelve Lean files" and "106 new units in 27 supplier roadmaps" agree with the change, and what the description says of this folder (§10.8, its sources, the new supplier, the overlap with LocalFactorsOfTwistsAndTypes §6.4) is right. No finding, no small correction, one format note carried from the previous review, not blocking. The second owner of the local converse theorem stays on record as a deferred finding; nothing is left for the human reviewers.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators in the README (106 lines). Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8, first Check (trivial and Steinberg representations of `GL₂` have equal `γ(s, · × χ, ψ)`), which the description's Sources and Overlap notes rest on | `χ` unramified, `a = χ(ϖ)`, `X = q^(−s)`, `ψ` of conductor `O`; then `q = 3`, `a = 1`, `s = 0` | trivial: `γ(s+½,χ)γ(s−½,χ)`; Steinberg: `ε·L(1−s)/L(s)` with `ε = −a q^(½)X`; quotient of the two is `1`. Numerically `(1−√3)/(1−3^(−3/2)) = −0.9066` and `−√3 · 0.4226/0.8075 = −0.9066` | equal, so genericity is needed, as the Check says | none |
| Title, "Close 154 declared supplier gaps" | `gap:` slugs of each changed README at the merge base `72435ad` and at this head | 154 (roadmap, slug) pairs present at the base and absent at the head, in 27 roadmaps; 0 added; description: 129 + 25 = 154 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `94f6fb5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.8 *Needs:* and supplier contracts (unchanged) | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes, on `main` (`d750872`): "3.7 Rodier's heredity of genericity (*rodier-heredity*)" | yes, as in the previous review | the README on `main` does not name this roadmap (0 occurrences), so the description's "cited for the first time" is right |
| §10.8 *Needs:* (unchanged) | EndoscopicTransferAndUnitaryTraceComparison §§6.1, 10.23, 10.26–10.30 | yes, at this head: headings 6.1, 10.23, 10.26, 10.27, 10.28, 10.29, 10.30 with the titles the *Needs:* line gives | yes, as in the previous review; that folder did not change since `94f6fb5` | none |
| description, Overlap note | LocalFactorsOfTwistsAndTypes §6.4 | yes, on `main`: "6.4 The local converse theorem" | yes, as in the previous review | D01 stands |

- Changed lines in the folder since `94f6fb5`: 0. Folder against `main`: `README.md` alone, 34 insertions and 7 deletions; headings added: §10.8 and "From TauCetiRoadmap.SmoothRepresentationsOfLocalGroupsPartII"; none removed; no Lean declaration added or removed; 11 layers at the merge base, none removed or retitled.
- Pull request's text against this head (the full description as it stands, 65,794 characters). Title: 154 = 129 + 25, as the description states, and as the slug count above gives. "51 README files and twelve Lean files": the change against `main` is 63 files, 51 `README.md` and 12 `Suggested.lean`, in 51 folders, nothing outside `TauCetiRoadmap/`. "106 new units in 27 supplier roadmaps": the New units list has 27 rows and its identifiers count to 106, with the row "AutomorphicLFunctionsAndLocalFactorsPartII: §10.8". Sources note: §10.8 cites HEN02 §1.9 (first Corollaire) for the statement, JL18 for the route when `n ≥ 2`, CHEN06 by locator alone; the README's §10.8 and References say the same, and the *Needs:* line of §10.2 names §10.8. New-supplier note: SmoothRepresentationsOfLocalGroupsPartII is named for this roadmap. Overlap note: characteristic 0, `n ≥ 1`, no central-character hypothesis and the Weil–Deligne form are what §10.8 states; Scope and ownership names §10.8. The description has no summary block; its generated blocks are the dependency and merge-order blocks, outside this check.
- Files changed outside the folder since `94f6fb5`: a merge of `main` and repairs in the pull request's other folders. None of the sections this README cites in the pull request's own folders changed (EndoscopicTransferAndUnitaryTraceComparison, SmoothRepresentationsOfLocalGroups and AutomorphicLFunctionsAndLocalFactors: 0 lines since `94f6fb5`). Against `main` the pull request changes only its 51 folders.
- Source locators checked against the text: 0; no passage changed, and the seeded targets lie in untouched text.
- Cross-roadmap citations resolved: 9 (SmoothRepresentationsOfLocalGroupsPartII §3.7 on `main`; EndoscopicTransferAndUnitaryTraceComparison §§6.1, 10.23, 10.26, 10.27, 10.28, 10.29, 10.30 at this head; LocalFactorsOfTwistsAndTypes §6.4 on `main`). The citation resolver lists nothing as found nowhere.
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 27 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (no owned object changed); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Two other open pull requests (#2772, #5417) change this folder and merge cleanly with this one. Ids this pull request adds to other suppliers that other open pull requests add too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4): the second to merge renumbers its addition and its citations; neither is in this folder. No id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: 0 passages compared, changed passages only, with 0 sources: the folder did not change; none shared. Largest share CFK, as in the previous review. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; nothing changed that cites them.
- The description's statements about the other folders (the per-roadmap paragraphs, the count of 28 consumer roadmaps, the split 129 + 25, the contracts that stay declared): read only for the counts above and for what bears on this folder; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
