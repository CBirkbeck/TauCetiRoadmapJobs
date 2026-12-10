# Review of LocalUniformization (pull request #4741 at 0e132ae)

**Verdict:** accepted

**Summary.** Accepted: the 19 changed lines repair the three small corrections of the previous review, and the supplier contract for ResolutionOfSingularitiesCharacteristicZero §§7.7 and 7.15 now agrees with those sections as they stand at this head, hypotheses included. There are no findings; one small correction (the description still lists DefectOfValuedFields as a supplier in an open pull request, while it is on main) and one format note carried from before, neither blocking. For the human reviewers: §6.2 rests on a section that this pull request adds to a roadmap on main, which has its own review.

## C01 — The description lists DefectOfValuedFields among the suppliers still in open pull requests, but it is on main.

A reader planning the merge would wait for a pull request that has already merged. The dependencies paragraph says "The suppliers still in open pull requests are DefectOfValuedFields and IntegralClosureOfIdealsAndReductionsPartII, which must merge first"; `TauCetiRoadmap/DefectOfValuedFields/` is on main (at ce63b91), and the description's own task list below already ticks it. IntegralClosureOfIdealsAndReductionsPartII is not on main, so that half stands.

Text that would be right: "The suppliers on main are LocalFieldsRamificationPartII, GroebnerGeometry, DefectOfValuedFields, ResolutionOfSingularitiesCharacteristicZero (its §7.15 is added by this pull request), AdicCoefficientsAndComparisonsPartII and SchemeAndStackFoundations. The supplier still in an open pull request is IntegralClosureOfIdealsAndReductionsPartII, which must merge first (merge order below)."

## N01 — §1.2 could record that `α ↦ val_{y,α}(f)` is continuous on `ℝ_{≥0}^d`.

Carried from the previous two reviews, unchanged and optional: Jonsson–Mustaţă, Proposition 3.1 states this continuity, the consumers named for §1.2 use it, and it follows from the stated formula (a minimum of finitely many linear functions of `α`).

## Previous findings

The previous review, of 30f8cdc, had no finding (no R-numbered point); its small corrections and format note are accounted for here.

- C01 (description silent on the supplier's folder) — repaired: the title names "ResolutionOfSingularitiesCharacteristicZero: new §7.15" and a paragraph describes the revision; its claims (README only, one consumer sentence, one contract paragraph, nothing removed or renumbered) match the 24 added lines.
- C02 (contract attributed §6.2's input to §7.7) — repaired: the sentence is gone, the T08 locators sit on the §7.15 entry (lines 1480–1483), and the `*Needs:*` line of §6.2 (line 1076) lists §§7.5, 7.15 only; §7.7 stays for §6.3.
- C03 (§7.15 entry dropped "nonzero") — repaired: the entry reads "a coherent ideal `J`, nonzero at every generic point"; the §7.7 entry gained the same hypothesis, which §7.7 has.
- N01 — not taken up (optional); written again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Contract entry for §7.15 (lines 1480–1483) against the supplier's §7.15 | `J = 0` on `A¹_ℚ`; `J = (x², xy)` on `A²_ℚ`; unit ideal | `J = 0`: no blow-up along a nowhere dense centre makes it invertible, excluded by "nonzero"; `(x², xy)`: blow-up of origin gives `(x²)` and `(uy²)`, support SNC, contains `E`, centre in `V(J) = V(x)`; unit: `π = id` | entry agrees with supplier | none |
| Contract entry for §7.7 (lines 1475–1478) against the supplier's §7.7 | hypothesis compared clause by clause | supplier: reduced Noetherian quasi-excellent ℚ-scheme, `J` nonzero at the generic point of every component, projective birational modification, regular source, SNC reduced support; entry: the same | agrees | none |
| §6.2 logarithmic form, `*Needs:*` without §7.7 | route re-read at lines 1067–1074 | route applies §7.5 (resolution `X₂`), §7.15 (to `X₂`, `J`), §3.2 and stacks 080B (1); no step uses §7.7; `J ≠ 0` since `X₂` integral and `D ∪ Y₂` nowhere dense | `*Needs:*` line complete | none |
| §6.2 logarithmic form against §7.15 as restated at this head | `A²_ℚ`, `D = V(xy(x−y))` | origin is the only point off the strictly monomial locus; chart `y = xt`: `J·O = (x³t(1−t))`, three transversal components at distinct points of `E`; centre image `{0} ⊂ V(J)` | holds | none |

The rows for the statements the change does not touch stand as in the previous review, of 30f8cdc.

- Source locators read at the text: 4, all T08, the ones the changed contract entry carries: Theorem 1.1 (iii) (T08 line 88), Definition 2.2.6 (line 513), Definition 2.2.10 (iii) (line 558), Lemma 4.2.4 (line 1262: regular scheme, normal crossings divisor, sequence of blow-ups with regular stages ending strict). They support the entry as written.
- Cross-roadmap citations resolved: ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7 (on main and at this head) and §7.15 (at this head, `TauCetiRoadmap/ResolutionOfSingularitiesCharacteristicZero/README.md` line 1141). §7.15 was rewritten since 30f8cdc (two inputs stated and proved first); its main statement keeps every clause §6.2 uses.
- Remaining mentions of §7.7 in this README: §6.3 route and `*Needs:*` (lines 1099, 1103), Layer 6 dependencies (line 1160), scope paragraph (line 1328), contract (line 1475); all consistent with §6.3 using it.
- Description checked against the head: title, summary block, the revision paragraph, the dependencies paragraph, the validation sentence. Changes outside the two folders: none (`git diff --stat origin/main...HEAD` shows three files in this folder and 24 added lines in the supplier's README). One sentence out of date (C01).
- Dependency check: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head; none set aside.
- Elaboration: `Suggested.lean` (unchanged since 30f8cdc) gives 11 warnings, all `sorry`, no error.
- Overlap check: read DefectOfValuedFields, AdicCoefficientsAndComparisonsPartII, NashBlowups (as in the previous review; the change adds no object); principalization by blow-ups over the ideal is owned by ResolutionOfSingularitiesCharacteristicZero §7.15 and cited here, not restated.

Source independence: changed passages only: 3 passages (the `*Needs:*` line of §6.2, the §7.7 contract entry, the §7.15 contract entry) compared with 1 source (T08), none shared; largest share KK05, 17 of 122 locator mentions, as in the previous review; contents not compared again (no layer added, removed or reordered).

Research link: Layers 5 and 7 state Knaf–Kuhlmann (2005), Cutkosky (2022) and the height-one reductions of Novacoski–Spivakovsky (2014) and Temkin (2024), current approaches to local uniformization in positive characteristic; §1.2 is the monomial valuation of Jonsson–Mustaţă (2012) and Mustaţă–Nicaise (2015). Rests on the README and the sources read.

## Not verifiable

- Z44r Theorem U1 (cited in §6.2): recorded as uncertified, cited by locator only; not opened.
- Journal numbering of T08: locators were checked against the arXiv version in hand.
- The description's sentence on AI assistance (number of review and red-team rounds): not checked.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** §6.2 rests on ResolutionOfSingularitiesCharacteristicZero §7.15, which this pull request adds to a roadmap on main (`TauCetiRoadmap/ResolutionOfSingularitiesCharacteristicZero/README.md`, line 1141); that folder has its own review, and this acceptance presupposes it.
