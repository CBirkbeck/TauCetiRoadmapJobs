# Review of DefectOfValuedFields (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 2 changed lines since `00fcf61`, whose review had no findings. The one change in the folder is an import line of `Suggested.lean`, which the merge of main brought in (main renamed the Tau Ceti module of convex subgroups); the pull request's own text in this folder, the 29 lines of §4.2, is unchanged, and the file elaborates with `sorry` as its only warning. No findings; one small correction, on the description, and five format notes, none blocking, two of them on untouched text. Nothing is left for a human to decide.

## C01 — The description gives two ids for the section it adds to SchemeAndStackFoundations

A reader who looks for the three new signatures under the id the description first gives lands on another section. The description says “SchemeAndStackFoundations also gains the three signatures of its new §0.32 in `Suggested.lean`”, and two paragraphs later that the section “is §0.36 since the merge of main”. At this head `TauCetiRoadmap/SchemeAndStackFoundations/README.md` has §0.32 “Flat monomorphisms induce isomorphisms of local rings” (main's) and §0.36 “Idempotents of tensor products over a field and geometric connectedness” (the addition). The first sentence would be right as “the three signatures of its new §0.36”.

## N01 — The root-continuity pointer in §4.2 could name its supplier directly

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 842–843, “continuity of roots, §4.1” reaches the statement only through §4.1's own route; “LocalFieldsRamificationPartII §4.1”, which the Needs line already names, would point at it directly.

## N02 — The first Check of §4.2 uses a bar for two different closures

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 851–852, `ℚ̄` is an algebraic closure and `K̄` a topological one. The Conventions' `ℚᵃ`, or “the algebraic elements of ℚ_p” alone, would tell them apart.

## N03 — Untouched text: README §5.6 has indirect pointers within its Checks

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1088–1100, “the second assertion of the second bullet” would read more easily as “of §3.3's second bullet”. For a separate pull request.

## N04 — Untouched text: README §1.5 could test a nontrivial residual defect

Both Checks of §1.5 in `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, have residual defect `1`, so the wrong formula `d = d′` passes them too. A Check with residual defect greater than `1` would separate the two. For a separate pull request.

## N05 — The description names the id of every supplier addition except this one

The description gives the additions to ProfiniteCohomologyPartII, SchemeAndStackFoundations, TropicalAndBerkovichArithmetic and AdicSpacesPartII by id, and covers DefectOfValuedFields only by “a new section at the end of a layer in each”. Adding “DefectOfValuedFields §4.2 (relatively separably closed subfields of henselian fields), used in 5.4” would let a reader of this folder find the change without opening the diff.

## Previous findings

- none: the review of `00fcf61` had no findings (no R-numbered remark). Its format notes N01–N05 stand unrepaired at the same lines and are written again above; the README is identical.

## Verified sound

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| `not_isDependentArtinSchreier_iff` (uses `TauCeti.ConvexSubgroup`, the carrier of the changed import) | `Γ_K = ℤ`; `Γ_K = ℚ`; `2ℤ ⊆ ℤ` as candidate `H` | Right side needs proper convex `H` with `Γ_K/H` without least positive element | ℤ: only proper `H` is `⊥`; α = largest element below 1 has no β with α < β < 1, right side fails. ℚ: β = α^(1/2) works. `2ℤ` not order-connected (0 ≤ 1 ≤ 2), excluded | Consistent: no independent defect over a discrete value group | None |
| §4.2, second Check (cited by the description's supplier-addition sentence) | p = 3, 5 | `1 + p²` a square in `ℚ_p`, not in `ℚ` | 9 < 10 < 16; 25 < 26 < 36; `X² − (1+p²)` has residue root 1, derivative 2, a unit for odd p | Holds | None |

The rows for the untouched statements stand as in the previous review, of `00fcf61`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalFieldsRamificationPartII §4.1 | Yes, on main (heading “4.1 Krasner's lemma, continuity of roots and decompletion”) | Yes: continuity of roots for any valued field, as read in the previous review; the heading and id are unchanged on main | Re-resolved against main at this round |

- Change audit: the folder's diff since `00fcf61` is one line of `Suggested.lean`, the import `TauCeti.Algebra.Order.Group.ConvexSubgroup` replaced by `TauCeti.Algebra.Order.Group.ConvexSubgroup.Basic`; the folder's diff against main is the 29 README lines of §4.2 alone, so the import line is main's text, not the pull request's. No statement, section, target or source added.
- Library at the pin: `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean` exists and declares `TauCeti.ConvexSubgroup` (a subgroup of a partially ordered group whose carrier is order-connected); the old single-file module is now a directory (`Basic`, `Discrete`, `Rank`). The file's two uses of the carrier need only the structure and its membership.
- Lean: `Suggested.lean` elaborated at this head, 15 `sorry` warnings and nothing else; no declaration added, removed or restated.
- Pull request's text: title and description read against the head. For this folder: “a new section at the end of a layer” (§4.2 ends Layer 4: true); “Nothing else in those folders changes” (true: only the 29 lines against main); “Every addition is cited from the roadmap” (ResolutionInPositiveCharacteristicPartVI cites DefectOfValuedFields §4.2 in its §5.4 route, its Needs lines and its supplier contracts: true); the diff outside the six named folders is empty. One sentence contradicted by the head: C01.
- Citations: one external Needs citation of the pull request's section resolved on main; the lead `IsDefectlessField.isAlgebraicallyMaximal` is this roadmap's own theorem in `Suggested.lean`, not a missing library declaration.
- Seeded sample: of the sampled units only §4.2 is the pull request's text, unchanged since `00fcf61`; no sampled unit lies in or is cited by the changed line, so none was reviewed anew.
- Automatic checks: every check passed in the worker's run, including the targeted build and the supplier-gap check; the dependency check and the section check were run again, output below. Fingerprints: no unit of this folder changes fingerprint. `core = true` present.
- Filed text: none found.

```text
depcheck: 160 roadmaps, 1126 edges, 0 problem(s)
sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: as in the review of `00fcf61`, read LocalFieldsRamificationPartII, LocalUniformization and AxKochenErshov on main; nothing shared: LocalFieldsRamificationPartII owns root continuity, henselization and rank-one Krasner, DefectOfValuedFields owns arbitrary-height completions and §4.2, AxKochenErshov owns maximality and pseudo-Cauchy sequences. The overlap report at this head lists no dropped id of this folder; the one conflicting head (#9143) is ordered after this pull request in the description.

Source independence: changed passages only; the changed line is an import and holds no prose, so 0 passages compared with 0 sources this round; largest share K10a, 75 of 328 mentions, as counted in the earlier review; no layer added, removed or reordered, so the arrangement was not compared again.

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
