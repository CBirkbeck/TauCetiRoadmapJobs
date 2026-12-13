# Review of ArithmeticStatisticsPartVI (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The folder is unchanged since the head the previous review read; the one changed sentence, the convention fixing the elliptic family and its height, cites EllipticCurves §8.2, which exists at this head and states the height used, so there is no finding. One small correction, carried over and not blocking: the citation should also name §8.1, which holds the minimal-pair condition the same sentence relies on. No format notes; the standing note on the arrangement is left for the human reviewers.

## C01 — The citation of EllipticCurves §8.2 covers the height but not the minimal-pair representative the same sentence states

Not repaired since the previous review (the folder did not change). The changed sentence in Conventions (README line 35) states, before its parenthesis, both the minimal-pair condition, "no prime ℓ with ℓ⁴ | A and ℓ⁶ | B (one representative of each ℚ-isomorphism class)", and the ordering by `max(4|A|³, 27B²)`, and cites the two together as "Tau Ceti EllipticCurves §8.2". At this head the minimal-pair predicate and the existence and uniqueness of the minimal-pair equation are EllipticCurves §8.1 ("The minimal-pair integral short equation", with `exists_minimalPairModel` and `minimalPairModel_unique`); §8.2 ("The height of a curve over `ℚ`") holds the height, its invariance and bounded-height finiteness, and reaches §8.1 only through its *Needs:* line. A reader who follows the citation for the one-representative claim does not find it stated there.

The smallest change is "Tau Ceti EllipticCurves §§8.1–8.2"; keeping "Layer 8", as the untouched lines 729 and 751 do for the same object, would also be right.

## Verified sound

Previous review: no findings; its one small correction (C01) is not repaired and is carried above. The diff changes no statement, no heading and no Lean declaration; the review covers the changed sentence, the untouched passages that cite EllipticCurves Layer 8, and the pull request's text.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Line 35 family: nonsingular minimal pairs | (A,B) = (−1,0) | 4A³+27B² = −4 ≠ 0; no ℓ⁴ ∣ 1; H = max(4·1, 0) = 4, the value of EllipticCurves §8.2's first Check | agrees | none |
| Line 35: one representative per class, B = 0 edge | (−16,0) = rescaling of (−1,0) by u = 2 | 2⁴ ∣ 16 and 2⁶ ∣ 0, excluded; H(−16,0) = 4·4096 = 16384 = 4·2¹² | agrees with §8.1 Check | none |
| Line 35: A = 0 edge | (0,64), (0,1) | (0,64) excluded (2⁴ ∣ 0, 2⁶ ∣ 64); (0,1) kept, 27 ≠ 0, H = 27 | agrees | none |
| Line 35: uniqueness | u = r/s lowest terms, (u⁴A, u⁶B) integral and minimal | s⁴ ∣ A, s⁶ ∣ B force s = 1; symmetric for r; u = ±1, u⁴ = u⁶ = 1 | agrees (§8.1) | C01 |
| Line 35: nonsingularity against Lean `minimalShortPairs` | (−3,2) | README: 4·(−27)+27·4 = 0, excluded; Lean: −4·(−27) − 27·4 = 0, excluded | agrees | none |
| Line 35 height against Lean `shortPairSublevel` and Tau Ceti `shortEquationHeight` | (−1,0), (0,1) | Lean max(4·|−1|³, 0) = 4; pin `max (4·natAbs a₄³) (27·natAbs a₆²)` = 4; (0,1): 27 on both | agrees | none |
| Bare rational model is not a carrier (why §8.2 needs §8.1) | (−1, 1/4), u = 2 from (−16,16) | max(4, 27/16) = 4 = 16384/2¹² against 16384 | agrees with §8.2 Check | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, line 35 (elliptic family and its height) | EllipticCurves §8.2 | yes at this head (heading "8.2 The height of a curve over `ℚ`"); Layer 8 on main has no numbered sections, they are added by this pull request | the height, its ℚ-isomorphism invariance and bounded-height finiteness: yes; the minimal-pair condition and uniqueness are §8.1, reached through §8.2's *Needs:* | C01 |

- Cross-roadmap citations resolved: 1 in the changed text (above); the two links of the same sentence (ArithmeticStatisticsPartI §0.2 heading "0.2 Local specifications and acceptable weights"; this README's "Height moments in an arithmetic family") resolve at this head.
- Untouched citations of EllipticCurves Layer 8 (lines 729, 751, 2468): the layer heading and its seven sections §§8.1–8.7 exist at this head; layer citations reach them.
- Library declarations opened at the pin, `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`: `shortEquationHeight` (body `max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2)`), `IsMinimalPairNF`, `finite_minimalPairEquations_bounded_height`; as §§8.1–8.2 state.
- Dependency check: `depcheck: 35 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed, with the targeted build. Elaboration of `TauCetiRoadmap/ArithmeticStatisticsPartVI/Suggested.lean`: ten warnings, each `declaration uses sorry` (lines 138, 146, 155, 167, 178, 192, 202, 214, 261, 270); no error. The file is identical to the merge base's.
- Record: README at `66d1f26` against this head differs in line 35 only; no layer, item, heading or declaration removed or renamed.
- Pull request text: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change; "against `main` it changes 87 READMEs" agrees (87 files, all `README.md`); "EllipticCurves: … 8 → 7" agrees (§§8.1–8.7). No supplier added or dropped here.
- Other open pull request on this roadmap: #5417; the two heads merge cleanly. Downstream-use check: not rerun (review of the change).

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartVII; nothing shared. The minimal pair and its height are owned by EllipticCurves §§8.1–8.2 and the curve-family height by ArithmeticStatisticsPartI §0.4; this README cites both and restates neither.

Source independence: changed passages only: 1 passage compared (README line 35, a convention citing Layer 0 and EllipticCurves §8.2, no external source), 0 sources, none shared; largest share Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links; contents not compared, since no layer is added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

## Not verifiable

- The seeded sample's fifteen sections (4.1 to 4.28) lie outside the changed and affected text; their locators were not re-read this round and stand as in the earlier reviews.
- The description's per-roadmap section counts other than EllipticCurves Layer 8 belong to the other folders' reviews and were not checked here.

## Source issues

- none (no source was opened this round).

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
