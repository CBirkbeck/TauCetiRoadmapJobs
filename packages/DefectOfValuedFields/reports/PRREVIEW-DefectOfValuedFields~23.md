# Review of DefectOfValuedFields (pull request #9165 at 00fcf61)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of a folder that has not changed since `973b775` (0 changed lines), whose review had no findings. This round read the pull request's title and description against the head: nothing they say about this folder is contradicted, and the one addition (§4.2, at the end of Layer 4) is stated, cited by the new roadmap and ordered against the other pull requests that change the folder. No findings and no small corrections; five format notes, none blocking, two of them on untouched text. Nothing is left for a human to decide.

## N01 — The root-continuity pointer in §4.2 could name its supplier directly

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 842–843, “continuity of roots, §4.1” reaches the statement only through §4.1's own route; “LocalFieldsRamificationPartII §4.1”, which the Needs line already names, would point at it directly.

## N02 — The first Check of §4.2 uses a bar for two different closures

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 851–852, `ℚ̄` is an algebraic closure and `K̄` a topological one. The Conventions' `ℚᵃ`, or “the algebraic elements of ℚ_p” alone, would tell them apart.

## N03 — Untouched text: README §5.6 has indirect pointers within its Checks

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1088–1100, “the second assertion of the second bullet” would read more easily as “of §3.3's second bullet”. For a separate pull request.

## N04 — Untouched text: README §1.5 could test a nontrivial residual defect

Both Checks of §1.5 in `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, have residual defect `1`, so the wrong formula `d = d′` passes them too. A Check with residual defect greater than `1` would separate the two. For a separate pull request.

## N05 — The description names the id of every supplier addition except this one

The description gives ProfiniteCohomologyPartII §1.7, SchemeAndStackFoundations §0.32, TropicalAndBerkovichArithmetic §0.33 and AdicSpacesPartII §R0.23 by id, and covers DefectOfValuedFields only by “a new section at the end of a layer in each”. Adding “DefectOfValuedFields §4.2 (relatively separably closed subfields of henselian fields), used in 5.4” would let a reader of this folder find the change without opening the diff.

## Previous findings

- none: the review of `973b775` had no findings (no R-numbered remark). Its format notes N01–N04 stand unrepaired at the same lines and are written again above; the folder's text is identical.

## Verified sound

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §4.2, second Check (the statement the description's supplier-addition sentence cites) | p = 5, 7; p = 2 excluded | `1 + p²` a square in `ℚ_p`, not in `ℚ` | 25 < 26 < 36; 49 < 50 < 64; `X² − (1+p²)` has residue root 1, derivative 2, a unit for odd p | Holds | None |
| §4.2, contrapositive on a fresh instance | K = 𝔽_p(t) in M = 𝔽_p((t)), t-adic | K not henselian, so not separably closed in M | `y^p − y = t` has residue root 0, derivative −1; root −(t + t^p + t^(p²) + …) lies in M, is separable over K, and is not rational | Consistent | None |
| §4.2 as consumed (ResolutionInPositiveCharacteristicPartVI §5.4, step 2, and its supplier contract) | The contract's wording against §4.2 | K henselian, K̄ henselian and separably closed in M, any height | §4.2 states exactly these three conclusions for henselian M of any height | Covered | None |

The rows of the previous review for the statements of §4.2 and the untouched sections stand as in that review, of `973b775`: no line of the folder differs.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalFieldsRamificationPartII §4.1 | Yes, on main (heading “4.1 Krasner's lemma, continuity of roots and decompletion”) | Yes: continuity of roots for any valued field, no height hypothesis, with the threshold `ε_{f,g}` and `kras(f)` | Re-resolved against main at this round |

- Change audit: `git diff 973b775 HEAD` on the folder is empty; against the merge base `8afd7be` the folder has 29 insertions, 0 deletions, one added heading (§4.2), no layer removed, retitled or added; main still has only §4.1 in Layer 4; `core = true` present.
- Pull request's text: title and description read against the head. Checked for this folder: the addition is “a new section at the end of a layer” (§4.2 ends Layer 4: true); “Nothing else in those folders changes” (true: only the 29 lines); “Every addition is cited from the roadmap” (ResolutionInPositiveCharacteristicPartVI cites §4.2 in its §5.4 route, its Needs lines and its supplier contracts: true); “the outside-folder diff has 0 path(s)” (the diff outside the six named folders is empty: true); “adds nothing to DerivedDeRhamCohomology itself” (true); the shared-folder order for this folder names #9170, #9181 and #9143, the last being the one whose head conflicts.
- Citations: one external Needs citation resolved on main; three consumer citations of §4.2 read at this head; the lead `IsDefectlessField.isAlgebraicallyMaximal` is this roadmap's own theorem in `Suggested.lean`, not a missing library declaration.
- Seeded sample: every sampled unit is untouched since `973b775` and none is cited by a changed passage, so none was reviewed anew.
- Lean: `Suggested.lean` elaborated at this head, 15 `sorry` warnings and nothing else; no declaration added, removed or restated by the pull request.
- Automatic checks: every check passed in the worker's run, including the targeted build and the supplier-gap check; the dependency check and the section check were run again, output below.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

```text
depcheck: 168 roadmaps, 941 edges, 0 problem(s)
sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: as in the review of `973b775`, read LocalFieldsRamificationPartII (main and its open revisions), LocalUniformization, GaloisCharacterizationOfPadicallyClosedFields and AxKochenErshov on main; nothing shared: LocalFieldsRamificationPartII owns root continuity, henselization and rank-one Krasner, DefectOfValuedFields owns arbitrary-height completions and §4.2, AxKochenErshov owns maximality and pseudo-Cauchy sequences. The overlap report at this head lists no dropped id; the one conflicting head (#9143) is ordered after this pull request in the description.

Source independence: changed passages only; no passage changed since `973b775`, so 0 passages compared with 0 sources this round; largest share K10a, 75 of 328 mentions, as counted in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The README connects defectlessness, stability and inertial generation to local uniformization; Knaf–Kuhlmann (2005), abstract, states its defectless-base hypothesis. Kuhlmann–Rzepka (2023), abstract, connects prime-degree defect classification with deeply ramified fields. The new section's henselianity descent is used in K10a's proof of Lemma 4.13.

Scope: mainstream mathematics — Kuhlmann's refereed papers carry the headline targets: K10a, Illinois J. Math. 54 (2010), verified on Project Euclid; KR23, Trans. Amer. Math. Soc. 376 (2023), verified on the AMS listing. The added §4.2's first assertion is used in K10a (proof of Lemma 4.13), and its route derives the rest from §4.1.

## Filed text

Filed text: none found.

## Not verifiable

- Warner89 Theorem 32.19 is settled as uncertified; no changed passage depends on it.
- The description's statements about the mathematics of the other five folders are outside this folder's review.

## Source issues

- none

## For the human reviewers

- none
