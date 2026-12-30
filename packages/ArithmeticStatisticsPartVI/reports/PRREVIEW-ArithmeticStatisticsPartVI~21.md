# Review of ArithmeticStatisticsPartVI (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no findings, small corrections or format notes. Since the review of `5ec944d` the folder changed only in its generated `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main`; the README, `Suggested.lean` and `metadata.toml` are unchanged, and the pull request's own change to this folder remains three supplier citations narrowed to EllipticCurves §§8.1–8.2. The standing note on the source arrangement remains for the human reviewers.

## Previous findings

The review of `5ec944d` had no R-numbered findings, small corrections or format notes; none remain to account for.

## Verified sound

The diff since `5ec944d` changes no statement. This row recomputes the statement that the pull request's three changed citation lines rest on.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, line 35: minimal pair and height H = max(4\|A\|³, 27B²), citing EllipticCurves §§8.1–8.2 | Minimal (2,3); rescaled (32,192) = (2⁴·2, 2⁶·3); singular (0,0) | H(2,3)=max(32,243)=243; H(32,192)=995328=2¹²·243; 4·2³+27·3²=275≠0; 32 mod 16=0 and 192 mod 64=0; at (0,0) H=0 and 4A³+27B²=0 | README and supplier agree: (32,192) fails minimality at ℓ=2, so one representative per class; (0,0) excluded | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, line 35 | EllipticCurves §§8.1–8.2 | yes, headings at README lines 2230 and 2264 at this head | yes: the minimal-pair predicate (no ℓ with ℓ⁴ ∣ a₄ and ℓ⁶ ∣ a₆) and the height max(4\|a₄\|³, 27a₆²) of the unique minimal-pair equation | supplier README unchanged since `5ec944d` |
| Remarks, lines 729 and 751 | EllipticCurves §8.1 | yes, README line 2230 at this head | yes: minimal pairs as representatives of ℚ-isomorphism classes | supplier README unchanged since `5ec944d` |

- Incremental change: 50 lines, all in `STATUS.md` (generated status and coverage blocks) and `PROGRESS.md` (one appended generated report); `README.md`, `Suggested.lean` and `metadata.toml` (`topic = "math.NT"`, `core = true`) have no diff since `5ec944d`. No section, target, source, layer or Lean declaration is added, removed or changed. Against the merge base the folder's change is still the three citation lines.
- Suppliers since `5ec944d`: the READMEs of EllipticCurves, ArithmeticStatisticsPartI and ArithmeticStatisticsPartII have no diff; only their generated status and progress files changed.
- Dependency check: `depcheck: 169 roadmaps, 1187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks supplied for this head: every check passed. Direct elaboration of `Suggested.lean` rerun: `declaration uses sorry` warnings only, no error.
- Pull request text: “Citations elsewhere of a single section's title or object name that section” and “In the other changed READMEs only citations change” still describe this folder's three edits; no division or rewrite of this folder is claimed. The diff against `main` is 107 files: READMEs and `Suggested.lean` files of roadmap folders, and the one fingerprint-change record.
- Source locators rechecked: 0; no changed statement or source falls in the seeded sample. No Lean signature changed, so no padding probe was owed. Library declarations opened: 0.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII and ArithmeticStatisticsPartVII as listed; nothing shared beyond the ownership recorded in the previous review (Part I families, Part II orbit dictionaries, Part III counts, Part VII probability models, Part VI Selmer averages; EllipticCurves owns minimal pairs and their heights). The other open pull request that changes this roadmap merges cleanly with this one. The two ids added twice (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8) are in other reviewed folders, are not cited here, and the description states the renumbering.

Source independence: changed passages only: 0 passages compared with 0 sources; the diff adds no roadmap prose and no reused material. Largest share remains Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links as recorded previously; contents not compared because no layer was added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

Scope: mainstream mathematics — number theory. Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242 and 587–621, both verified on the journal's pages, carry the 2- and 3-Selmer headlines and the notions; the 5-Selmer mean and Bhargava–Skinner are arXiv preprints resting on them; Bhargava–Gross–Wang's arXiv page says "to appear in JAMS".

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made; the kinds given in the pull request's fingerprint-change record and the description's fingerprint totals were not judged or recomputed.
- The unchanged seeded source locators and the description's division counts for other folders were not re-reviewed in this incremental round.
- The generated `STATUS.md` and `PROGRESS.md` text that the merge of `main` brought in is not the pull request's and was not checked against the library.

## Source issues

- none

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
