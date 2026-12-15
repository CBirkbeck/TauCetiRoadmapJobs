# Review of ArithmeticStatisticsPartVI (pull request #4629 at 2722446)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `5eb5121`, with no finding. The change repairs the previous small correction: the two remarks that cited EllipticCurves layer 8 for the minimal pair now cite EllipticCurves §8.1, which exists at this head and states the minimal-pair condition and its uniqueness. The title and description, read against this head, no longer misdescribe this folder: every citation of the divided layer 8 names a section. No small corrections and no format notes; the standing note on the arrangement is left for the human reviewers.

## Previous findings

The previous review (of `5eb5121`) had no finding (no R-numbered remark). Its one small correction:

- C01 (previous) — repaired: "minimal pairs (A, B) (Layer 0 / Tau Ceti EllipticCurves §8.1)" and "the unique minimal pair (A, B) (Layer 0, from Tau Ceti EllipticCurves §8.1)"; no citation of EllipticCurves layer 8 remains. The repair introduced no new problem.

## Verified sound

The diff changes one citation in each of two remarks (README lines 729 and 751); no statement, heading or Lean declaration changes. `Suggested.lean` is unchanged since `5eb5121`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Line 729: the count is over ℚ-classes, i.e. minimal pairs (cited to EllipticCurves §8.1) | (−1, 0), (−16, 0), (0, 64); all pairs with H < 28 | (−1,0) minimal; (−16,0): 2⁴ ∣ 16, 2⁶ ∣ 0, reduces to (−1,0); (0,64) → (0,1). H < 28: \|A\|,\|B\| ≤ 1, 9 pairs, 1 singular, 8 minimal | agrees with §8.1's predicate and Checks | none |
| Line 729: exponents of the additive case | p below, at and above X^{1/2} | p ≤ X^{1/2}: X^{1/2}/p ≤ X^{5/6}/p^{5/3} and 1 ≤ X^{5/6}/p^{5/3}; p ≥ X^{1/2}: X/p² ≤ X^{5/6}/p^{5/3}; equality at p = X^{1/2} | the stated bound O(X^{5/6}/p^{5/3}) holds in each range | none |
| Line 751: invariants (I, J) = (−3A, −27B) of the unique minimal pair (cited to §8.1) | (A, B) = (−1, 0), (1, 1) | (3, 0): 4I³ − J² = 108 = −27·(4·(−1)³); (−3, −27): −108 − 729 = −837 = −27·31; I ∈ 3ℤ, J ∈ 27ℤ | consistent; uniqueness is §8.1's (u = ±1 fixes (A, B)) | none |
| Lines 729, 751 against Lean `minimalShortPairs` | (1, 1), (−3, 2), (−16, 0) | (1,1): 4 + 27 = 31 ≠ 0, in; (−3,2): −108 + 108 = 0, out; (−16,0): 2⁴ ∣ 16 and 2⁶ ∣ 0, out | README and Lean agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5eb5121`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Remark after the count of curves with p² ∣ Δ (line 729) | EllipticCurves §8.1 | yes at this head ("8.1 The minimal-pair integral short equation") | yes: the predicate "no prime ℓ with ℓ⁴ ∣ a₄ and ℓ⁶ ∣ a₆" and one minimal-pair equation per ℚ-class | none |
| Remark on counting up to ℚ-isomorphism (line 751) | EllipticCurves §8.1 | yes at this head | yes: existence and uniqueness of the minimal-pair equation (the rescalings are u = ±1, which fix it) | none |

- Cross-roadmap citations resolved: 2 in the changed text (table above). No citation of EllipticCurves layer 8 remains in this README; its citations of EllipticCurves Layer 7, a layer this pull request does not divide, are untouched.
- Changes outside the folder that the changed sentences depend on: EllipticCurves' README changed since `5eb5121` in its summary, Layers 4 to 7 and the Tau Ceti contract (record lines and two supplier citations); §§8.1–8.2 are untouched.
- Library declarations opened at the pin, `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`: `WeierstrassCurve.IsMinimalPairNF`, `WeierstrassCurve.minimalPairModel_unique`; as §8.1 states.
- Dependency check: `depcheck: 32 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed, with the targeted build. Elaboration of `TauCetiRoadmap/ArithmeticStatisticsPartVI/Suggested.lean`: ten warnings, each `declaration uses sorry` (lines 138, 146, 155, 167, 178, 192, 202, 214, 261, 270); no error.
- Record: the README at the merge base and at this head differ in three lines (35, 729, 751), each a citation of EllipticCurves layer 8 now naming §8.1 or §§8.1–8.2; no layer, item, heading or declaration removed or renamed.
- Pull request text against this head: the title and the opening paragraph hold for this folder ("Citations elsewhere that name a single section's title or object now name that section": all three citations of the divided layer 8 do, so no entry for this folder is needed); "EllipticCurves: … 8 → 7" agrees (§§8.1–8.7); no layer of this roadmap is divided, no supplier added or dropped, no heading or declaration removed.
- Other open pull request on this roadmap: #5417; the two heads merge cleanly, so no order is needed.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartVII; nothing shared. The minimal pair is owned by EllipticCurves §8.1; this README cites it and does not restate it.

Source independence: changed passages only: 2 passages compared (README lines 729 and 751, two remarks citing Layer 0 and EllipticCurves §8.1, no external source), 0 sources, none shared; largest share Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links; contents not compared, since no layer is added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

## Not verifiable

- The seeded sample's fifteen sections (4.3 to 4.28) lie outside the changed and affected text; their locators were not re-read this round and stand as in the earlier reviews.
- The description as quoted for this review is cut in its list of folders; what follows the cut, and the entries of the other folders, were not checked here.
- The description's sentence "After merging main on 2026-12-08 the tree has 446 unresolved and 2 cycles before and after" is a count over the whole tree by a checker that is not in the tree; it was not recomputed, and it does not concern this folder.

## Source issues

- none

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
