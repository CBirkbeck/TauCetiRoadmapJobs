# Review of ArithmeticStatisticsPartVI (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 1 changed line since `7bbc75a`, with no finding, no small correction and no format note. The one line is `core = true` in `metadata.toml`, which arrived with the merge of `main` (it is `main`'s text, from #5417) and is right for a number-theory roadmap; the README and `Suggested.lean` are unchanged. The description's statements about this folder and the counts it gives for this head were checked again and agree. The standing note on the arrangement is left for the human reviewers.

## Previous findings

The previous review (of `7bbc75a`) had no finding (no R-numbered remark), no small correction and no format note; there is nothing to account for.

## Verified sound

`README.md` and `Suggested.lean` are identical at `7bbc75a` and at this head; no statement, heading or Lean declaration changes. The row below is for a statement the pull request's change to this folder (against its merge base `b25317f`) cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, line 35: minimal pairs ordered by H = max(4\|A\|³, 27B²), cited to EllipticCurves §§8.1–8.2 | (A, B) = (1, 1), (−1, 0), (−3, 2), (16, 64) | (1,1): H = max(4, 27) = 27, 4 + 27 = 31 ≠ 0; (−1,0): H = max(4, 0) = 4, −4 ≠ 0; (−3,2): −108 + 108 = 0, singular; (16,64): 2⁴ ∣ 16, 2⁶ ∣ 64, not minimal | agrees with §8.1's minimal-pair predicate and §8.2's height | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 35) | EllipticCurves §§8.1–8.2 | yes at this head ("8.1 The minimal-pair integral short equation", "8.2 The height of a curve over `ℚ`") | yes: the minimal-pair predicate with one equation per ℚ-class, and the height of that equation | unchanged since `7bbc75a` |
| Remarks at lines 729 and 751 | EllipticCurves §8.1 | yes at this head | yes, as in the previous review | unchanged since `7bbc75a` |

- Change since `7bbc75a`: 1 line in the folder, `core = true` in `metadata.toml`. The file reads the same at the merge base `b25317f`, so the line is `main`'s; the roadmap is number theory (`topic = "math.NT"`, Selmer averages of elliptic curves), a core area, and the key is not `core = false`.
- Suppliers since `7bbc75a`: EllipticCurves' README is unchanged. ArithmeticStatisticsPartII's README changed through the merge of `main` (its covariants now cite GenusOneCurvesAndJacobians §1.7, and a §1.17 is added); the headings this README links to (Layer 1, §§1.6, 1.7, 1.12, 1.14, 1.16 and "Supporting descent and integral realization") are all present at this head. The library pins are unchanged.
- Pull request text against this head, for this folder: the folder's change against the merge base is three citations of EllipticCurves Layer 8 (lines 35, 729, 751) that now name §8.1 or §§8.1–8.2, which is what "Citations elsewhere of a single section's title or object name that section" says; "EllipticCurves: … 8 → 7" agrees with §§8.1–8.7. No layer of this roadmap is divided, no supplier added or dropped, no heading or declaration removed, and the description claims none of these for it.
- Pull request text against this head, for the tree: `git diff origin/main...HEAD` lists 107 files: 91 `README.md`, 15 `Suggested.lean` and the classification file, as the description says; all lie in folders the pull request's own reviews cover. The repository's fingerprint script, run at this head against `b25317f`, prints "2468 sections of 86 roadmaps change fingerprint: 2420 editorial, 48 strengthened, 0 unclassified; 0 problems with the record files", the description's figures; the record has 48 `[[section]]` entries, all `strengthened`, and 85 `[[roadmap]]` entries, all `editorial` (this folder: one roadmap entry, 35 sections).
- Dependency check: `depcheck: 109 roadmaps, 514 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, with the targeted build. Elaboration of `TauCetiRoadmap/ArithmeticStatisticsPartVI/Suggested.lean`: ten warnings, each `declaration uses sorry` (lines 138, 146, 155, 167, 178, 192, 202, 214, 261, 270); no error.
- Record: the README at the merge base and at this head differ in three lines (35, 729, 751); no layer, item, heading or declaration removed or renamed.
- Overlaps: no other open pull request changes this roadmap now (#5417 has merged); no id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap. The ids two open pull requests both add (ReductiveGroups 3A.8, SchemeAndStackFoundations §§0.32–0.34) are in other folders, are not cited here, and are stated in the description.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV, ArithmeticStatisticsPartVII; nothing shared. Part III owns Layer 2 (orbit counts and sieves) and names Parts IV–VIII as consumers; Part VII cites this roadmap's §§4.10 and 4.12 as a consumer. The minimal pair and its height are owned by EllipticCurves §§8.1–8.2; this README cites them and does not restate them.

Source independence: changed passages only: 0 passages compared with 0 sources (the one changed line is a metadata key), none shared; largest share Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links; contents not compared, since no layer is added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

Scope: mainstream mathematics — number theory. Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242 and 587–621, both verified on the journal's pages, carry the 2- and 3-Selmer headlines and the notions; the 5-Selmer mean and Bhargava–Skinner are arXiv preprints resting on them; Bhargava–Gross–Wang's arXiv page says "to appear in JAMS".

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made at this head. The kinds the pull request's record gives were not judged here; only the totals the description quotes were recomputed with the repository's script (above).
- The seeded sample's fifteen sections (4.5 to 4.27) lie outside the changed text, which is one metadata line this round; their locators were not re-read and stand as in the earlier reviews.
- The description's count of layers divided (thirty-nine) and of unsectioned layers left (twelve), and its entries for the other folders, were not recomputed; they do not concern this folder.

## Source issues

- none

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
