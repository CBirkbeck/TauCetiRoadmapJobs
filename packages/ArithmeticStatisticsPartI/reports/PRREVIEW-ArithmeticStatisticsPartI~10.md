# Review of ArithmeticStatisticsPartI (pull request #4629 at b1f845e)

**Verdict:** accepted

**Summary.** An incremental re-review of the one README line changed since `ff785d3`, and of the pull request's title and description against this head. The changed sentence of §0.4 now cites EllipticCurves §8.1 for existence and uniqueness of the minimal-pair equation and §8.2 for the height and bounded-height finiteness; both sections exist at this head and state what is used, so the earlier C01 is repaired. Accepted, with three small corrections and no format note, none blocking: the description's rule on single-section citations is not yet met in two untouched paragraphs of §0.4, and the earlier C02 and C03 stand unrepaired. Nothing is left for a human to decide.

## C01 — The description says citations naming a single section's object now name that section, but two paragraphs of §0.4 still cite such objects as bare "Layer 8"

The description states: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". It has no entry for this roadmap, and at this head the paragraph after the first unit of §0.4 (README line 701) says bounded-height finiteness on rational short models "fails (Layer 8)", which is the statement of EllipticCurves §8.2 alone, and the proof route (line 725) cites "Layer 8's shortEquationHeight" and "Layer 8's theorem" (both §8.2) and "Layer 8's `minimalPairModel_unique` and `exists_minimalPairModel`" (both §8.1). This README has only a Layer 0, so the reader must also infer whose Layer 8 is meant; the sentence repaired at line 699 now names EllipticCurves, these do not. Either repoint them ("EllipticCurves §8.2", "EllipticCurves §8.1's `minimalPairModel_unique` …"), or add an entry to the description saying that in ArithmeticStatisticsPartI only the first unit of §0.4 and the two citations in §0.1 and "Invariants height and eligible pairs" were repointed. The sentence "This construction imports Layer 8's predicate, height and finiteness" spans §§8.1–8.2 and can stay a layer citation, with the roadmap's name.

## C02 — The *Needs:* line of "Elliptic curves over q ordered by height" (README §0.4, line 727) lists no EllipticCurves section

Unrepaired from the previous review. The unit's statement now cites EllipticCurves §8.1 and §8.2 by id for its carrier, its height and its Northcott property, yet its *Needs:* line lists only §0.1, §0.3 and five Mathlib declarations; other units of this README do list the sections of other roadmaps they use. A reader who goes by the *Needs:* line misses this supplier. The repair is to add "EllipticCurves §§8.1–8.2" to that line.

## C03 — "(requested from Layer 8)" in the proof route of §0.4 (README line 725) is out of date

Unrepaired from the previous review. The parenthesis reads as if nobody yet states the finiteness of minimal-pair equations of bounded height. EllipticCurves §8.2 states it at this head with the same three conditions, and Tau Ceti at the pin proves `WeierstrassCurve.finite_minimalPairEquations_bounded_height` in `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`. The parenthesis would read "(EllipticCurves §8.2; in Tau Ceti `WeierstrassCurve.finite_minimalPairEquations_bounded_height`)".

## Previous findings

- The previous report (at `ff785d3`) raised no finding (no R-numbered remark). Its small corrections: C01 — repaired at line 699: "By EllipticCurves §8.1's `exists_minimalPairModel` and `minimalPairModel_unique`", "EllipticCurves §8.2's shortEquationHeight", "Northcott by §8.2's bounded-height finiteness" (the untouched paragraphs it mentioned are C01 above); C02 — not repaired (C02 above); C03 — not repaired (C03 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 line 699: bijection Carrier → `ℚ`-classes by EllipticCurves §8.1 | `(−16, 0)`, `(0, 64)`, `(−1, 0)`; rescaling `u = ±1` | `2⁴∣16, 2⁶∣0`: not minimal, reduces to `(−1,0)`; `(0,64)` → `(0,1)`; `u⁴ = u⁶ = 1` fixes the pair | §8.1 states existence and uniqueness of the equation; agrees | none |
| §0.4 line 699: `H = max{4|A|³, 27B²}` is §8.2's shortEquationHeight; Northcott by §8.2 | `(−1, 0)`; `(1, 1)`; rational `(−1, 1/4)` | `H = 4`; `H = max(4, 27) = 27`; rational: `max(4, 27/16) = 4 = 16384/2¹²` against 16384 for `(−16,16)` | §8.2 defines `max (4·|a₄|³) (27·a₆²)` and finiteness for minimal pair ∧ elliptic ∧ `≤ H`; agrees | none |
| §0.4 line 699: `4I³ − J² = −27(4A³+27B²)`, `27·H = 4·H′` (same sentence, unchanged) | `(A,B) = (1,1)` | `I = −3, J = −27`: `−108 − 729 = −837 = −27·31`; `H′ = max(27, 729/4) = 182.25`, `27·27 = 729 = 4·182.25` | true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `ff785d3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height (line 699) | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: `IsMinimalPairNF` (short form, no `ℓ` with `ℓ⁴ ∣ a₄`, `ℓ⁶ ∣ a₆`); `exists_minimalPairModel`, `minimalPairModel_unique` | section added to EllipticCurves by this pull request |
| same unit | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: `shortEquationHeight`, `naiveHeight`; finiteness of minimal-pair elliptic equations of bounded height | same |

- Source locators: none changed by the diff; the locators of the changed sentence ((48), (49), Theorem 1.7(a) of [1]) are unchanged text and stand as checked at `ff785d3`; no source was reopened this round. Of the seeded sample only §0.4 contains changed text.
- Library declarations opened at the pin: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean` (`shortEquationHeight`, `IsMinimalPairNF`, `exists_minimalPairModel`, `minimalPairModel_unique`, `naiveHeight`, `naiveHeight_variableChange`, `finite_minimalPairEquations_bounded_height`).
- Cross-roadmap citations resolved: the 2 above, in `TauCetiRoadmap/EllipticCurves/README.md` at this head (Layer 8 has sections 8.1–8.7, as the description's "8 → 7" says).
- Record: against the merge base the folder changes 6 lines of README (three citation sentences); no heading, layer or Lean declaration removed, added or retitled.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Overlaps: one other open pull request changes this roadmap (#5417) and merges cleanly; no dropped or revision-only id.
- Dependency check: `depcheck: 29 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else; the file is not in the diff.
- Pull request text: the title describes the pull request as a whole; "against `main` it changes 87 READMEs" matches the 87 READMEs in the diff against `main` (4 `Suggested.lean` files change besides, none in this folder); this folder gains or loses no section, headline, declaration or supplier; the one mismatch is C01.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; the change touches no ownership statement).

Source independence: changed passages only; 1 changed line, which alters three supplier-citation strings and no wording taken from a source; compared with EllipticCurves §§8.1–8.2 (the cited sections), nothing shared beyond declaration names. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

## Not verifiable

- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages.
- The description is quoted with a cut; what follows the cut was not checked.

## Source issues

- none

## For the human reviewers

- none
