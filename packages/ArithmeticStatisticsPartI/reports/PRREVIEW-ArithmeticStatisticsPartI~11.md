# Review of ArithmeticStatisticsPartI (pull request #4629 at 58e8cbd)

**Verdict:** accepted

**Summary.** An incremental re-review of the six README lines of §0.4 changed since `b1f845e`, and of the pull request's title and description against this head. The three small corrections of the previous review are repaired: every citation in §0.4 of a single EllipticCurves section now names §8.1 or §8.2, the *Needs:* line lists EllipticCurves §§8.1–8.2, and the out-of-date parenthesis in the proof route is replaced by a true statement about the pinned Tau Ceti theorem. Accepted, with one small correction (the description does not mention that one sentence of a proof route was rewritten) and no format note; nothing is left for a human to decide.

## C01 — The description says text is moved and not rewritten outside the *Needs:* paragraphs, and has no entry for the one proof-route sentence of §0.4 that this head rewrites

The description states: "Text is moved, not rewritten, except the *Needs:* paragraphs", and that citations naming a single section's object now name that section. That covers the repointed citations of §0.4 and its new *Needs:* item. It does not cover the proof route of "Elliptic curves over q ordered by height" (README line 725), where "(requested from Layer 8)" has become "(in Tau Ceti it follows from `WeierstrassCurve.finite_minimalPairEquations_bounded_height`, which states the finiteness without the ellipticity condition)": a new statement about the library, not a repointed citation. Other roadmaps with such a change have an entry ("Two passages are also corrected"); this one has none. An entry would read: "ArithmeticStatisticsPartI: no layer is divided. Its citations of EllipticCurves Layer 8 in §0.1, §0.4 and "Invariants height and eligible pairs" name §8.1 and §8.2, and the *Needs:* paragraph of the height-ordered family of §0.4 lists §§8.1–8.2. One passage is also corrected: the proof route of that unit names the Tau Ceti theorem that gives the bounded-height finiteness, in place of "requested from Layer 8"."

## Previous findings

- The previous report (at `b1f845e`) raised no finding (no R-numbered remark). Its small corrections: C01 — repaired: lines 701–725 now read "EllipticCurves §8.1's minimal pair", "fails (EllipticCurves §8.2)", "EllipticCurves §8.1's `minimalPairModel_unique` and `exists_minimalPairModel`"; the one layer citation kept ("EllipticCurves Layer 8's predicate, height and finiteness") spans §§8.1–8.2. C02 — repaired: the *Needs:* line (727) lists "EllipticCurves §§8.1–8.2". C03 — repaired: the parenthesis names the Tau Ceti theorem and says how it differs (no ellipticity condition), which the pin confirms.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 line 725: the finiteness of `{W | IsMinimalPairNF W ∧ (W.baseChange ℚ).IsElliptic ∧ shortEquationHeight W ≤ X}` follows from Tau Ceti's theorem, stated without ellipticity | `X = 4`; `X = 27` | `X = 4`: `4|A|³ ≤ 4`, `27B² ≤ 4` give `A ∈ {−1,0,1}`, `B = 0`; elliptic ones `(±1, 0)`, `4A³ = ±4 ≠ 0`. `X = 27`: adds `B = ±1`, `(0, ±1)`, `(±1, ±1)` | README's set ⊆ library's set `{IsMinimalPairNF W ∧ max (4·|a₄|³) (27·|a₆|²) ≤ H}`; subset of a finite set | none |
| §0.4 line 701: bounded-height finiteness fails on rational short models (EllipticCurves §8.2) | `(A,B) = (−16,16)` rescaled by `u = 2, 3` | `u = 2`: `(−1, 1/4)`, `max(4, 27/16) = 4 = 16384/2¹²`; `u = 3`: `16384/3¹² ≈ 0.031`; heights tend to 0 | §8.2 states exactly this, with the same `u`-scaling; agrees | none |
| §0.4 lines 703, 721, 723: predicate, uniqueness and existence are §8.1's | `(−16, 0)`, `(0, 64)` | `2⁴ ∣ 16`, `2⁶ ∣ 0`: not minimal, reduces to `(−1, 0)`; `(0, 64) → (0, 1)` | §8.1 names `exists_minimalPairModel`, `minimalPairModel_unique`; agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `b1f845e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height (lines 701, 703, 721, 723, 725) | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: the minimal-pair predicate, `exists_minimalPairModel`, `minimalPairModel_unique` | section of this pull request's EllipticCurves |
| same unit (lines 701, 725, 727) | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: `shortEquationHeight = max (4·|a₄|³) (27·a₆²)`; the displayed finiteness with the three conditions; failure on rational models | same |
| same unit (line 701) | EllipticCurves Layer 8 (predicate, height, finiteness) | yes, sections 8.1–8.7 | yes, through §§8.1–8.2 | a layer citation spanning two sections |

- Source locators: none changed by the diff and none reopened; the changed lines carry no source locator. Of the seeded sample only §0.4 contains changed text, and its locators ((48), (49), Theorem 1.7 of [1]) are unchanged.
- Library declarations opened at the pin: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`: `WeierstrassCurve.finite_minimalPairEquations_bounded_height` (the set `{W | IsMinimalPairNF W ∧ max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2) ≤ H}`, no ellipticity), `shortEquationHeight`, `IsMinimalPairNF`.
- Cross-roadmap citations resolved: the 3 above, in `TauCetiRoadmap/EllipticCurves/README.md` at this head.
- Record: against the merge base the folder changes 18 lines of README (9 in, 9 out), all citation sentences of §0.1, §0.4 and "Invariants height and eligible pairs"; no heading, layer or Lean declaration removed, added or retitled.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Overlaps: one other open pull request changes this roadmap (#5417) and merges cleanly; no dropped or revision-only id.
- Dependency check: `depcheck: 26 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else; the file is not in the diff.
- Pull request text: the title describes the pull request as a whole; the description (read in full on the pull request, 41,399 characters) has no entry for this roadmap beyond the list of folders; the folder gains or loses no section, headline, declaration or supplier (EllipticCurves was already one); the one mismatch is C01.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; the change touches no ownership statement).

Source independence: changed passages only; 6 changed lines, which alter supplier-citation strings and one sentence about a Tau Ceti declaration, no wording taken from a source; compared with EllipticCurves §§8.1–8.2 and the Tau Ceti module's docstring, nothing shared beyond declaration names. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

## Not verifiable

- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages.

## Source issues

- none

## For the human reviewers

- none
