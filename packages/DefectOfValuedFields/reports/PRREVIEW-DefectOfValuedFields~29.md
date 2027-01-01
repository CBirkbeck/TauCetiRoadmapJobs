# Review of DefectOfValuedFields (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `9d8259e`, whose review had no findings; this round read the pull request's title and description against the head. The folder's change against main is still the 29 README lines of §4.2, the file elaborates with `sorry` as its only warning, and the description's one contradicted sentence (two ids for the SchemeAndStackFoundations addition) is repaired. No findings and no small corrections; five format notes, none blocking, two of them on untouched text. Nothing is left for a human to decide.

## N01 — The root-continuity pointer in §4.2 could name its supplier directly

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 842–843, “continuity of roots, §4.1” reaches the statement only through §4.1's own route; “LocalFieldsRamificationPartII §4.1”, which the Needs line already names, would point at it directly.

## N02 — The first Check of §4.2 uses a bar for two different closures

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 851–852, `ℚ̄` is an algebraic closure and `K̄` a topological one. The Conventions' `ℚᵃ`, or “the algebraic elements of ℚ_p” alone, would tell them apart.

## N03 — Untouched text: README §5.6 has indirect pointers within its Checks

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, line 1088, “the second assertion of the second bullet” would read more easily as “of §3.3's second bullet”. For a separate pull request.

## N04 — Untouched text: README §1.5 could test a nontrivial residual defect

Both Checks of §1.5 in `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, have residual defect `1`, so the wrong formula `d = d′` passes them too. A Check with residual defect greater than `1` would separate the two. For a separate pull request.

## N05 — The description names the id of every supplier addition except this one

The description gives the additions to ProfiniteCohomologyPartII (§1.7), SchemeAndStackFoundations (§0.36), TropicalAndBerkovichArithmetic (§0.33) and AdicSpacesPartII (§R0.23) by id, and covers DefectOfValuedFields only by “a new section at the end of a layer in each”. Adding “DefectOfValuedFields §4.2 (relatively separably closed subfields of henselian fields), used in 5.4” would let a reader of this folder find the change without opening the diff.

## Previous findings

- none: the previous review of `9d8259e` had no findings (no R-numbered remark). Its small correction C01 is repaired: the description now reads “the three signatures of its new §0.36” and gives no second id; the head has §0.36 “Idempotents of tensor products over a field and geometric connectedness”. Its format notes N01–N05 stand at the same lines and are written again above.

## Verified sound

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §4.2, second Check (the section the description's supplier-addition sentence covers) | p = 7; p = 2 as the excluded case | For odd p, `1 + p²` is a square in `ℚ_p`, not in `ℚ` | p = 7: 49 < 50 < 64, residue root 1, derivative 2 a unit. p = 2: 5 ≡ 5 mod 8, not a 2-adic square | Holds; “p odd” is needed | None |
| §4.2, first Check | `M = ℚ_p`, `K` = algebraic elements | `K` henselian, closure `ℚ_p` | `ℚ ⊆ K` is dense in `ℚ_p`, so closure is `ℚ_p`; an element of `ℚ_p` algebraic over `K` is algebraic over `ℚ`, so in `K` | Holds | None |

The rows for the untouched statements stand as in the previous review, of `9d8259e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalFieldsRamificationPartII §4.1 | Yes, on main (heading “4.1 Krasner's lemma, continuity of roots and decompletion”) | Yes: continuity of roots and Krasner's lemma, as read in the earlier review; heading and id unchanged on main | Re-resolved against main at this round |

- Change audit: the folder's diff since `9d8259e` is empty; against main it is the 29 README lines of §4.2 alone. No statement, section, target or source added; no layer or item of the README at the merge base removed or retitled.
- Pull request's text, read against the head for this folder: “a new section at the end of a layer in each” (§4.2 ends Layer 4, before `### Examples`: true); “Nothing else in those folders changes” (true here); “Every addition is cited from the roadmap” (ResolutionInPositiveCharacteristicPartVI cites DefectOfValuedFields §4.2 in step 2 of its §5.4 route, in its Needs lines and under `### From TauCetiRoadmap.DefectOfValuedFields`: true); the shared-folder order for this folder names #9181, #9143 and #9170; the diff outside the six named folders is empty. No sentence contradicted.
- Lean: `Suggested.lean` elaborated at this head, 15 `sorry` warnings and nothing else; no declaration added, removed or restated.
- Citations: one external Needs citation of the pull request's section resolved on main; the lead `IsDefectlessField.isAlgebraicallyMaximal` is this roadmap's own theorem in `Suggested.lean`, not a missing library declaration.
- Seeded sample: no sampled unit lies in a changed passage (there is none), so none was reviewed anew.
- Automatic checks: every check passed in the worker's run, including the targeted build and the supplier-gap check; the dependency check and the section check were run again, output below. Fingerprints: no unit of this folder changes fingerprint. `core = true` present.
- Filed text: none found.

```text
depcheck: 160 roadmaps, 1126 edges, 0 problem(s)
sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: as in the previous review, read LocalFieldsRamificationPartII, LocalUniformization and AxKochenErshov on main; nothing shared: LocalFieldsRamificationPartII owns root continuity, henselization and rank-one Krasner, DefectOfValuedFields owns arbitrary-height completions and §4.2, AxKochenErshov owns maximality and pseudo-Cauchy sequences. The overlap report at this head lists no dropped id of this folder and no second adder of §4.2; the one conflicting head (#9143) is ordered after this pull request in the description.

Source independence: changed passages only; the folder did not change, so 0 passages compared with 0 sources this round; largest share K10a, 75 of 328 mentions, as counted in the earlier review; no layer added, removed or reordered, so the arrangement was not compared again.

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
