# Review of ArithmeticStatisticsPartVI (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no findings, small corrections or format notes. The folder is unchanged since the accepted review of `ff00df2`; the current title and description accurately cover its three supplier-citation refinements against the base. The standing note on the source arrangement remains for human reviewers.

## Previous findings

The review of `ff00df2` had no R-numbered findings, small corrections or format notes; none remain to account for.

## Verified sound

No statement changed since `ff00df2`. This fresh computation tests the minimal-pair and height statement cited by the three changes against the merge base.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, line 35: minimal-pair height, citing EllipticCurves §§8.1–8.2 | Minimal (2,3); rescaled (32,192); singular (0,0) | H(2,3)=max(32,243)=243; H(32,192)=995328=2¹²·243; 4·2³+27·3²=275; at (0,0), both H and discriminant vanish | Both suppliers agree; (32,192) fails minimality since 16 divides 32 and 64 divides 192; (0,0) is excluded | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, line 35 | EllipticCurves §§8.1–8.2 | yes, README lines 2230–2307 at this head | yes: unique minimal-pair equation and its height | unchanged since `ff00df2` |
| Remarks, lines 729 and 751 | EllipticCurves §8.1 | yes, README lines 2230–2262 at this head | yes: minimal pairs representing rational isomorphism classes | unchanged since `ff00df2` |

- Incremental change: 0 lines; 25 Lean declarations and both library pins unchanged. Against the merge base, only three citation lines change; no heading, item, declaration or supplier is removed or added. Metadata retains `topic = "math.NT"` and `core = true`.
- Supplier update: ArithmeticStatisticsPartII §1.7 now writes `ArithmeticStatisticsPartI §0.4` explicitly in its needs; its mathematical statements and this folder's cited anchors are unchanged. EllipticCurves §§8.1–8.2 are unchanged.
- Dependency check: `depcheck: 179 roadmaps, 1087 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks supplied for this head: every check passed. Independently rerun targeted build passed; direct elaboration passed with ten `declaration uses sorry` warnings only. The build additionally emitted an advisory about the existing `import Mathlib`.
- Pull request text: “Citations elsewhere of a single section's title or object name that section” and “In the other changed READMEs only citations change” match all three edits here. No division or rewrite of this folder is claimed. The stated 91 READMEs, 15 Lean files and one classification file match the 107-file diff; all changed paths belong to the authorized folders or record.
- Source locators rechecked: 0; no changed statement or source falls in the seeded sample. No new library claim or Lean signature requires a padding probe.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV and ArithmeticStatisticsPartVII on main; also Parts I, II, III, VII and RankZeroOneBSDPartII at #6810. Owners remain Part I for families, Part II for orbit dictionaries, Part III for counts, Part V for field statistics, Part VII for probability models, and Part VI for Selmer averages and the cited forward low-rank inputs. EllipticCurves owns minimal pairs and their heights. The #6810 Part VI text differs only by retaining the base's three older citations; no conflicting target. The other five overlap entries concern ids in other reviewed folders, none cited here; the description names their renumbering requirement.

Source independence: changed passages only: 0 passages compared with 0 sources; no changed wording or reused material. Largest share remains Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links as recorded previously; contents not compared because no layer was added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

Scope: mainstream mathematics — number theory. Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242 and 587–621, both verified on the journal's pages, carry the 2- and 3-Selmer headlines and the notions; the 5-Selmer mean and Bhargava–Skinner are arXiv preprints resting on them; Bhargava–Gross–Wang's arXiv page says "to appear in JAMS".

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made; record classifications and the description's fingerprint totals were not judged or recomputed.
- The unchanged seeded source locators and the description's division counts for other folders were not re-reviewed in this incremental round.

## Source issues

- none

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
