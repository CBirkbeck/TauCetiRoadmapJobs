# Review of ArithmeticStatisticsPartVI (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence, the convention that fixes the elliptic family and its height, now cites EllipticCurves §8.2 instead of EllipticCurves Layer 8. That section exists at this head, is the same Layer 8 text cut into sections, and states the height used, so there is no finding. One small correction, not blocking: the citation could also name §8.1, which holds the minimal-pair condition the same sentence relies on. There are no format notes, and nothing is left for the human reviewers beyond the standing note on the arrangement.

## C01 — The narrowed citation covers the height but not the minimal-pair representative the same sentence relies on

The changed sentence in Conventions (README line 35) states two things before its parenthesis. The first is the minimal-pair condition, "no prime ℓ with ℓ⁴ | A and ℓ⁶ | B (one representative of each ℚ-isomorphism class)". The second is the ordering by `max(4|A|³, 27B²)`. Both are then cited together as "Tau Ceti EllipticCurves §8.2". At this head, the minimal-pair predicate and the existence and uniqueness of the minimal-pair equation (`exists_minimalPairModel`, `minimalPairModel_unique`) are EllipticCurves §8.1. §8.2 holds the height, its invariance under ℚ-isomorphism and bounded-height finiteness. A reader who follows the link for the one-representative claim reaches it only through §8.2's *Needs:* line. Under the description's own rule, a citation that names two sections' objects should name both or stay a layer citation. A fix would be "Tau Ceti EllipticCurves §§8.1–8.2", or keeping "Layer 8".

## Verified sound

Previous review (of this folder when it was added): no findings; nothing to repair. This review covers the one changed sentence (README line 35), the untouched passages that cite EllipticCurves Layer 8 or a section this pull request alters, and the pull request's text. The diff changes no statement and no Lean declaration.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Line 35 family: nonsingular minimal pairs | (A,B) = (−1,0), y² = x³ − x | 4A³+27B² = −4 ≠ 0; no ℓ⁴ ∣ 1; H = max(4, 0) = 4; matches EllipticCurves §8.2 Check (4) | agrees | none |
| Line 35: one representative per ℚ-class, B = 0 edge | (−16,0), the u = 2 rescaling of (−1,0) | 2⁴ ∣ 16, 2⁶ ∣ 0, so excluded; H(−16,0) = 4·4096 = 16384 = 4·2¹² | agrees | none |
| Line 35: A = 0 edge | (0,64) and (0,1) | (0,64) excluded (2⁴ ∣ 0, 2⁶ ∣ 64); (0,1) kept, H = 27, 4·0+27 = 27 ≠ 0 | agrees | none |
| Line 35: uniqueness of the representative | u = r/s in lowest terms with (u⁴A, u⁶B) integral and minimal | s⁴ ∣ A and s⁶ ∣ B force s = 1; by symmetry r = ±1; u⁴ = u⁶ = 1 | agrees (§8.1, `minimalPairModel_unique`) | none |
| Line 35: nonsingularity clause | (−3,2): y² = (x−1)²(x+2) | 4·(−27)+27·4 = 0, so excluded; Lean `minimalShortPairs`: −4·(−27) − 27·4 = 0, so excluded | agrees | none |
| Line 35 height and Conventions `27H_E = 4H_IJ` | (−1,0) → (I,J) = (3,0); (0,1) → (0,−27) | H_IJ = 27, 27·4 = 4·27; H_IJ = 729/4, 4·729/4 = 729 = 27·27 | agrees | none |
| Line 35 height against Lean `shortPairSublevel` and Tau Ceti `shortEquationHeight` | (−1,0) | Lean: max(4·1, 0) = 4 < X; Tau Ceti `max (4·natAbs a₄³) (27·natAbs a₆²)` = 4 | agrees | none |
| EllipticCurves §8.2, as cited | Layer 8 at `66d1f26` against this head | 198 → 229 lines; added only the seven `#### 8.n` headings, *Needs:* lines and two refined citations (§4.5b.4, §4.5a.3) | text moved, not rewritten | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, line 35 (elliptic family, its height) | EllipticCurves §8.2 | yes at this head (EllipticCurves heading "8.2 The height of a curve over `ℚ`"); not on main, where Layer 8 has no numbered sections; added by this pull request | the height, isomorphism invariance and finiteness, yes; the minimal-pair condition and uniqueness are §8.1, reached through §8.2's *Needs:* | C01 |

- Links: 27 distinct cross-roadmap anchors (ArithmeticStatisticsPartI, PartII, PartIII, PartV, AnalyticNumberTheoryPartII) and 132 internal anchors resolve at this head, at `66d1f26` and at main `ded20da`.
- Prose citations of EllipticCurves (Layers 1, 1–2, 4, 4–5, 5, 7, 8; lines 621, 729, 751, 831, 915–941, 1055, 1848, 2201, 2329, 2468–2491): every layer heading exists at this head; layer citations reach the new sections.
- Tau Ceti at the pin, `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`: `shortEquationHeight`, `IsMinimalPairNF`, `MinimalPairModel`, `exists_minimalPairModel`, `minimalPairModel_unique`, `naiveHeight`, `naiveHeight_eq`, `naiveHeight_variableChange`, `finite_minimalPairEquations_bounded_height` opened; definitions as §§8.1–8.2 state.
- Dependency check: `depcheck: 35 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Gate rerun at this head: every content counter 0. The check for changes outside the roadmap folder flags the other 86 READMEs, which are this pull request's own folders (set aside below). The worker's gate, with the targeted build, passed.
- Elaboration of `TauCetiRoadmap/ArithmeticStatisticsPartVI/Suggested.lean`: ten warnings, each `declaration uses sorry` (lines 138, 146, 155, 167, 178, 192, 202, 214, 261, 270); no error, no other warning; unchanged since `66d1f26`.
- Pull request text: the title and the description's sentence "Citations elsewhere that name a single section's title or object now name that section" describe this folder's change. "Against `main` it changes 87 READMEs" agrees (87 files, all `README.md`). The EllipticCurves entry "8 → 7" agrees (§§8.1–8.7). No supplier is added or dropped here, and no section or declaration is removed.
- Other open pull request on this roadmap: #5417 carries this README unchanged from main, so it does not conflict here. The overlap report says both merge cleanly. Downstream-use check: not rerun (review of the change).

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartVII; nothing shared. The minimal pair and its height belong to EllipticCurves §§8.1–8.2 and the family-height adapter to ArithmeticStatisticsPartI §0.4. This README and PartII/PartVII cite both and restate neither.

Source independence: changed passages only: 1 passage compared (README line 35, a convention citing only Layer 0 and EllipticCurves §8.2, no external source), 0 sources, none shared; largest share Reference 1 (Bhargava–Shankar, binary quartic forms), 68 of 173 reference links; contents not compared, since no layer was added, removed or reordered.

Research link: the headline theorems are the main theorems of Bhargava–Shankar on binary quartic forms (average 2-Selmer size 3, average rank ≤ 3/2; Reference 1, 2013 version) and ternary cubic forms (Reference 30), Bhargava–Skinner on rank one (Reference 112) and Bhargava–Gross–Wang on odd-degree points (Reference 110); README summary and References.

## Not verifiable

- The seeded sample's fifteen sections (4.3 to 4.28) lie outside the changed and affected text; their locators were not re-read this round and stand as in the earlier reviews.
- The description's per-roadmap section counts other than EllipticCurves Layer 8 belong to the other folders' reviews and were not checked here.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, rerun by hand without the list of this pull request's folders, counts the 86 other READMEs the pull request changes as changes outside the folder. Each is one of its own roadmap folders with its own review.

## Source issues

- none (no source was opened this round).

## For the human reviewers

- **Not tested.** No report of this folder records a comparison of the README's arrangement with Reference 1 (Bhargava–Shankar, 68 of 173 reference links): each incremental round compared changed passages only.
