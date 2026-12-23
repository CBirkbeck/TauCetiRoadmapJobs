# Review of ArithmeticTensorPrices (pull request #8262 at 064e707)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 4 lines changed since `8c735ef`: a sentence for 8.6 in the Dependencies of Layer 8 and an entry for ArithmeticTensorProductFormulaPartIX in the Downstream consumers. Both are true as checked against 8.6 and against that roadmap's README at this head, and the mathematics of 8.6 is unchanged. The one finding stands, in text this pull request does not write: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; its repair is the merge order, not an edit of this folder. There are three small corrections and one format note, none blocking. The merge order is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 332), 4.2 (line 345) and 5.1 (line 374, "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1."), and in the Dependencies of Layers 3 and 4 (lines 324 and 366). The tree of main (`0a29998`) has no folder of that name; the roadmap is open as #6836. The six lines are the same at the merge base (`cf28db7`) and at this head: neither 8.6 nor the two lines added since adds such an edge.

The smallest repair changes no text in this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, which the merge order in the description already provides for (#6836 before #8262). I do not ask for the citations to be rewritten here: Layers 3–12 use that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — The Conventions' "Sources" line (line 28) misdescribes 8.6: it says that ATG or ACT locates every statement outside its list, and 8.6 cites neither.

Line 28 lists the sections that "cite no published source" (1.1–1.4, 3.1–3.3, …, 12.1–12.3) and goes on "Elsewhere ATG or ACT locates a statement". 8.6 (line 608) cites no source: its statement and route come from 8.1 and Mathlib's Hölder and Young inequalities. A supplier addition may not change line 28. The smallest repair inside the new section is one sentence in 8.6, as 1.1 and 1.3 have: "No published source is cited; the statement and its route are given here in full."

## C02 — Another open pull request adds a different §8.6 to this roadmap, so the second to merge renumbers its addition and its citations.

At the head of #7719 (ArithmeticTensorProductFormula), this README's Layer 8 ends with §8.6 "Archimedean local prices" and §8.7 "Soft maxima at large width and countable families". The description now says so and says that this addition becomes §8.8; nothing more is asked before that merge. When it happens, the new lines of this folder follow as well: the Dependencies sentence "8.6 uses 8.1, …" (line 634) and "8.1–8.4, 8.6, 9.1 and 9.2 … the Hölder inequality of 8.6" in the Downstream consumers (line 910).

## C03 — The sentence added to the Dependencies of Layer 8 changes the fingerprints of Layer 8 and of 8.1–8.5, and the pull request classifies none of them.

A change of a section's fingerprint is classified in the same pull request, in a new file under `goals/fingerprint-changes/`; this pull request has no such file, so six units stand unclassified (Layer 8 and 8.1, 8.2, 8.3, 8.4, 8.5; at `8c735ef` no unit had changed). The only change to them is the appended sentence "8.6 uses 8.1, and Mathlib's Hölder inequality and the case of equality in Young's inequality." (line 634), which changes nothing that 8.1–8.5 ask to be proved. The repair is the record file, written with `tauceti-roadmap fingerprints --pr 8262 --kinds FILE`, each kind chosen by reading the change.

## N01 — The Mathlib contracts do not record what 8.6 consumes.

`### From Mathlib` (line 952) does not name `Real.inner_le_Lp_mul_Lq_of_nonneg` and `Real.young_inequality_eq_iff_of_nonneg` (both in `Mathlib/Analysis/MeanInequalities.lean`), which the needs line of 8.6 cites. An entry "used in 8.6" would complete the list; the Dependencies and the consumers now record 8.6.

## Previous findings

- R01 — not repaired: "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 374) and the five other lines stand; SpectralPointsOfPlacedTensors is absent from main (`0a29998`). Raised again as R01.
- C01 — not repaired: 8.6 still carries no sentence on its sources, and line 28 reads "Elsewhere ATG or ACT locates a statement". Raised again as C01.
- C02 — partly repaired: the description now states "when it merges this addition becomes §8.8 and this roadmap's citations of it follow"; the collision of ids itself stands until #7719 merges. Kept as C02.
- N01 — partly repaired: line 634 now ends "8.6 uses 8.1, and Mathlib's Hölder inequality and the case of equality in Young's inequality", and line 910 names the consumer; the Mathlib contracts still lack the two lemmas. Kept as N01. The repair introduced C03.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Dependencies, "8.6 uses 8.1, and Mathlib's Hölder inequality and … Young's inequality" (line 634) | needs line of 8.6 (line 618); route of 8.6 | needs: 8.1 + `Real.inner_le_Lp_mul_Lq_of_nonneg` + `Real.young_inequality_eq_iff_of_nonneg`; route uses width 0 = max, monotonicity, shift, homogeneity (all 8.1) | sentence true, complete | none |
| Consumers, "ArithmeticTensorProductFormulaPartIX uses 2.2, 8.1–8.4, 8.6, 9.1 and 9.2" (line 910) | every citation of this roadmap in that README (25 occurrences) | sections cited there: §2.2, §8.1, §§8.1–8.4, §8.4, §8.6, §9.1, §9.2(c); none other | list equal on both sides | none |
| Consumers, "its 4.1 reads the local prices of 8.4 with the laws of 9.1 and 9.2" | PartIX 4.1 needs line and statement (lines 303–314) | cites §8.4, §9.1 (all legs at one site: log₂ max v(T_x)), §9.2(c) (moving a leg ≤ W({a,b})·log₂ q); 9.1 and 9.2(c) here state exactly these | true | none |
| Consumers, "its 6.2 the weights of 2.2" | PartIX 6.2 needs line (line 563); 2.2 here; K = ℚ(i), p = 5 | cites §2.2; 2.2: Σ_(w|v) n_w = n_v; two places above 5 of weight 1/2 each, sum 1 | true | none |
| Consumers, "its strip for one price, 5.3, the Hölder inequality of 8.6" | PartIX 5.3 needs line (line 484), Dependencies (line 523) | cites §§8.1 and 8.6; 8.6 at c = c′ = (0, 0), w = w′ = 1: 2 = 1 + 1; at c = (1, 0), c′ = (0, 1): 3 ≤ 2·log₂ 3 ≈ 3.169925 | true | none |
| Id 8.6 | this README at #7719's head | 8.6 Archimedean local prices, 8.7 large width; here 8.6 is Hölder | same id, different objects | C02 |
| Conventions, line 28 | "Elsewhere ATG or ACT locates a statement" | 8.6 cites neither and is not in the list | out of date | C01 |
| Direction of supply | lines 293, 324, 332, 345, 366, 374 | SpectralPointsOfPlacedTensors: 0 folders on main at `0a29998`; open as #6836 | upward edge real, inherited | R01 |

The rows for 8.6 itself (inequality, equality, normalised family, route, Checks, Mathlib lemmas) stand as in the previous review, of `8c735ef`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 and the changed Dependencies line of Layer 8 | no other roadmap (8.1 of this roadmap; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`) | 8.1 at line 525; both lemmas in `Mathlib/Analysis/MeanInequalities.lean` at the pin | yes | none |

- Changed lines: 2 passages (line 634, a sentence appended at the end of an old line of a Dependencies paragraph; line 910, a new paragraph in the Downstream consumers). Both lie inside the supplier's own lists; neither carries a statement, a proof, an instruction, a gap, an HTML comment or hidden text.
- Cross-roadmap citations resolved: 25 occurrences of this roadmap in `TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md` at this head, against line 910; its contract list `### From TauCetiRoadmap.ArithmeticTensorPrices` names the same sections.
- Library declarations opened: 2 (`Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, `Mathlib/Analysis/MeanInequalities.lean`).
- Record kept: 12 layers at the merge base and at this head, none removed or retitled; one heading added (8.6); `Suggested.lean` and `metadata.toml` (`math.NT`, `core = true`) unchanged. Fingerprints: 6 units changed, 0 classified (C03).
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#523) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 98 roadmaps, 419 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; no `set_option`.
- Pull request's text: the paragraph on supplier additions ("gains §8.6 … with a sentence for it in that layer's Dependencies and an entry for this roadmap in its Downstream consumers; nothing else in that folder changes") agrees with the head; the merge order lists #6836 and #7719 before this pull request. No file changes outside this folder and the pull request's own ArithmeticTensorProductFormulaPartIX.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank, GlobalFields as in the previous review; the changed lines add no object; nothing shared. The id §8.6 is added by #7719 too (C02).

Source independence: changed passages only. The two added passages are list lines of this roadmap's own (a Dependencies sentence and a consumer entry); they cite no source and restate none, so 0 passages were shared with ATG, ACT or OAI26lib. Largest share of the README's locators: ATG. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 8.6 is the law of soft maxima that ArithmeticTensorProductFormulaPartIX 5.3 uses. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the roadmap's prices, carried by the OpenAI collection (ATG, ACT, OAI26lib). The added 8.6 is classical Hölder's inequality after a change of variables (Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`) and passes on its own. Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- The seeded sample (1.3, 1.4, 1.5, 2.1, 2.2, 3.1, 3.3, 4.2, 5.3, 6.1, 7.3, 9.1, 9.3, 10.2, 11.1) lies in text the diff does not touch; 2.2 and 9.1 were read only for what the new consumer entry says of them, and no source locator was checked again. The README flags no locator as unverified.
- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passages do not depend on them.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836, on six lines (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
