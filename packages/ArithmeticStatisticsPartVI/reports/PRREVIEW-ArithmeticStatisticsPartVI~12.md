# Review of ArithmeticStatisticsPartVI (pull request #4629 at 5eb5121)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `ff785d3`, with no finding. The one change is the repair of the previous small correction: the convention fixing the elliptic family and its height now cites EllipticCurves §§8.1–8.2, and both sections exist at this head and state what the sentence uses. One small correction, not blocking, on the pull request's description (two layer citations of this README that name the object of a single section are not listed as kept); no format notes. The standing note on the arrangement is left for the human reviewers.

## C01 — The description says citations naming one section's object now name that section, but two citations of this README still name EllipticCurves layer 8 for the minimal pair and no entry says so

The description's opening paragraph says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise; the rest stay layer citations". It has no entry for ArithmeticStatisticsPartVI. At this head the Conventions sentence (README line 35) cites EllipticCurves §§8.1–8.2, but the remark after the count of curves (line 729, "minimal pairs (A, B) (Layer 0 / Tau Ceti EllipticCurves layer 8)") and the one on counting up to ℚ-isomorphism (line 751, "the unique minimal pair (A, B) (Layer 0, from Tau Ceti EllipticCurves layer 8)") cite the layer for the minimal pair and its uniqueness, which are the object of the single section §8.1 ("The minimal-pair integral short equation"). The citations are valid, since a layer citation reaches its sections; only the description is inexact for this folder, where other folders' entries list exactly such kept layer citations.

Either would be right: an entry such as "ArithmeticStatisticsPartVI: no layer is divided. The Conventions cite EllipticCurves §§8.1–8.2 for the minimal pair and its height; the layer citations after the curve count and in the count up to ℚ-isomorphism, which name the minimal pair of §8.1, are unchanged", or "EllipticCurves §8.1" on lines 729 and 751.

## Previous findings

The previous review (of `ff785d3`) had no finding (no R-numbered remark). Its one small correction:

- C01 (previous) — repaired: "ordered by H(`E_{A,B}`) = max(4|A|³, 27B²) (Layer 0 and Tau Ceti EllipticCurves §§8.1–8.2)"; §8.1 holds the minimal-pair condition and uniqueness, §8.2 the height. The repair introduced no new problem.

## Verified sound

The diff changes one citation in one sentence of Conventions (README line 35); no statement, heading or Lean declaration changes. `Suggested.lean` is unchanged since `ff785d3` and identical to the merge base's.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Line 35: minimal-pair condition (cited to EllipticCurves §8.1) | (A,B) = (81, 729) and (1, 1) | 3⁴ ∣ 81 and 3⁶ ∣ 729, excluded; (1,1) kept, 4+27 = 31 ≠ 0; (81,729) = (3⁴·1, 3⁶·1) | agrees with §8.1 predicate and pin `IsMinimalPairNF` | none |
| Line 35: height (cited to §8.2) | (1, 1), (81, 729), (0, −432) | H(1,1) = max(4, 27) = 27; H(81,729) = max(2125764, 14348907) = 27·3¹²; (0,−432): 64 ∤ 432, 729 ∤ 432, minimal, H = 27·186624 = 5038848 | agrees with §8.2 (`max(4·|a₄|³, 27·a₆²)`, scaling by u¹²) | none |
| Line 35: one representative per class (§8.1 uniqueness) | u = r/s in lowest terms on a minimal pair | s⁴ ∣ A and s⁶ ∣ B force s = 1, likewise r = 1; u = ±1 fixes (A, B) | agrees with §8.1's third Check | none |
| Line 35 against Lean `minimalShortPairs`, `shortPairSublevel` | (1, 1), (−3, 2) | (1,1): −4−27 = −31 ≠ 0, in; (−3,2): 108−108 = 0, out on both sides; sublevel max(4·1, 27·1) = 27 | README and Lean agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ff785d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, line 35 (elliptic family and its height) | EllipticCurves §8.1 | yes at this head ("8.1 The minimal-pair integral short equation") | yes: the predicate "no prime ℓ with ℓ⁴ ∣ a₄ and ℓ⁶ ∣ a₆", existence and uniqueness of the minimal-pair equation | none |
| Conventions, line 35 (elliptic family and its height) | EllipticCurves §8.2 | yes at this head ("8.2 The height of a curve over `ℚ`") | yes: `max(4·|a₄|³, 27·a₆²)` on the minimal-pair equation, ℚ-isomorphism invariance, bounded-height finiteness | none |

- Cross-roadmap citations resolved: 2 in the changed text (table above); the two links of the same sentence resolve (ArithmeticStatisticsPartI heading "0.2 Local specifications and acceptable weights"; this README's "Height moments in an arithmetic family").
- Changes outside the folder that the changed sentence depends on: EllipticCurves changed since `ff785d3` only in *Needs:* lines of Layers 1, 3, 4, 4.5a, 4.5b and §8.7 (section ids and namespaces of Mathlib names); §§8.1–8.2 are untouched.
- Library declarations opened at the pin, `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`: `shortEquationHeight`, `IsMinimalPairNF` (body `W.IsShortNF ∧ ∀ ℓ, ℓ.Prime → ¬ (ℓ⁴ ∣ a₄ ∧ ℓ⁶ ∣ a₆)`); as §§8.1–8.2 state.
- Dependency check: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed, with the targeted build. Elaboration of `TauCetiRoadmap/ArithmeticStatisticsPartVI/Suggested.lean`: ten warnings, each `declaration uses sorry` (lines 138, 146, 155, 167, 178, 192, 202, 214, 261, 270); no error.
- Record: the README at the merge base `66d1f26` and at this head differ in line 35 only; no layer, item, heading or declaration removed or renamed.
- Pull request text against this head: "against `main` it changes 87 READMEs" agrees (91 files: 87 `README.md`, 4 `Suggested.lean`); "EllipticCurves: … 8 → 7" agrees (§§8.1–8.7); no supplier added or dropped in this folder; the roadmap is revised, not added, by one sentence. One inexact sentence: C01.
- Other open pull request on this roadmap: #5417; the two heads merge cleanly, so no order is needed.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartVII; nothing shared. The minimal pair and its height are owned by EllipticCurves §§8.1–8.2 and the curve-family height by ArithmeticStatisticsPartI §0.4; this README cites both and restates neither.

Source independence: changed passages only: 1 passage compared (README line 35, a convention citing Layer 0 and EllipticCurves §§8.1–8.2, no external source), 0 sources, none shared; largest share Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links; contents not compared, since no layer is added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank at most 3/2; Reference 1) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); rests on the README's summary and References.

## Not verifiable

- The seeded sample's fifteen sections (4.2 to 4.28) lie outside the changed and affected text; their locators were not re-read this round and stand as in the earlier reviews.
- The description as quoted for this review is cut in its list of shared folders; what follows the cut, and the per-roadmap entries of the other folders, were not checked here.

## Source issues

- none

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
