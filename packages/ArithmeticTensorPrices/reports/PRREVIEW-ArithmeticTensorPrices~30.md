# Review of ArithmeticTensorPrices (pull request #8262 at 8144dc5)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 7 lines changed since `064e707`: a sentence in 8.6 saying that it cites no published source, Young's inequality named in the route and on the needs line of 8.6, and an entry for the three Mathlib lemmas in the Mathlib contracts. All three are true as checked against 8.6 and against Mathlib at the pin, and they repair two of the earlier remarks; the mathematics of 8.6 is unchanged. The one finding stands, in text this pull request does not write: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; its repair is the merge order, not an edit of this folder. There are three small corrections and no format note, none blocking. The merge order is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 332), 4.2 (line 345) and 5.1 (line 374, "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1."), and in the Dependencies of Layers 3 and 4 (lines 324 and 366). The tree of main (`75aed8f`) has no folder of that name; the roadmap is open as #6836. The six lines are the same at the merge base (`cf28db7`) and at this head: neither 8.6 nor the lines added since adds such an edge.

The smallest repair changes no text in this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, which the merge order in the description already provides for (#6836 before #8262). I do not ask for the citations to be rewritten here: Layers 3–12 use that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — Another open pull request adds a different §8.6 to this roadmap, so the second to merge renumbers its addition and its citations.

At the head of #7719 (ArithmeticTensorProductFormula), this README's Layer 8 ends with §8.6 "Archimedean local prices" and §8.7 "Soft maxima at large width and countable families". The description says so and says that this addition becomes §8.8; nothing more is asked before that merge. When it happens, the lines of this folder that name the id follow as well: the Dependencies sentence "8.6 uses 8.1, …" (line 634), the consumer entry (line 910) and, since this head, "used in 8.6" in the Mathlib contracts (line 965).

## C02 — The sentence added to the Dependencies of Layer 8 changes the fingerprints of Layer 8 and of 8.1–8.5, and the pull request classifies none of them.

A change of a section's fingerprint is classified in the same pull request, in a new file under `goals/fingerprint-changes/`; this pull request still has no such file, so six units stand unclassified (Layer 8 and 8.1, 8.2, 8.3, 8.4, 8.5). The only change to them is the appended sentence "8.6 uses 8.1, and Mathlib's Hölder inequality and the case of equality in Young's inequality." (line 634), which changes nothing that 8.1–8.5 ask to be proved. The repair is the record file, written with `tauceti-roadmap fingerprints --pr 8262 --kinds FILE`, each kind chosen by reading the change.

## C03 — The description's account of the supplier addition no longer lists everything this folder gains.

The description says that the roadmap gains §8.6 "with a sentence for it in that layer's Dependencies and an entry for this roadmap in its Downstream consumers; nothing else in that folder changes". At this head the folder also gains an entry in `### From Mathlib` of the supplier contracts (line 965, the three lemmas of `Analysis/MeanInequalities.lean`, "used in 8.6"). Text that would be right: "… an entry for this roadmap in its Downstream consumers, and an entry for the Mathlib lemmas 8.6 uses in its Mathlib contracts; nothing else in that folder changes."

## Previous findings

- R01 — not repaired: "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 374) and the five other lines stand; SpectralPointsOfPlacedTensors is absent from main (`75aed8f`). Raised again as R01.
- C01 — repaired: 8.6 now ends its statement with "No published source is cited; the statement and its route are given here in full." (line 614), as 1.1 and 1.3 do; line 28 is untouched.
- C02 — partly repaired: the description states that the addition becomes §8.8 when #7719 merges; the collision of ids itself stands until then. Kept as C01.
- C03 — not repaired: the pull request has no file under `goals/fingerprint-changes/`; six units stand unclassified. Raised again as C02.
- N01 — repaired: "`Analysis/MeanInequalities.lean`: `Real.inner_le_Lp_mul_Lq_of_nonneg` … `Real.young_inequality_of_nonneg` … `Real.young_inequality_eq_iff_of_nonneg` …, used in 8.6" (line 965). The repair made the description incomplete (C03).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6 route, "Young's inequalities a_i·b_i ≤ a_i^p/p + b_i^q/q … (Mathlib `Real.young_inequality_of_nonneg` and `Real.young_inequality_eq_iff_of_nonneg`)" (line 616) | both declarations at the pin; a = 2, b = 1, p = q = 2; a = b = 1 | first: a·b ≤ a^p/p + b^q/q for a, b ≥ 0, conjugate p, q; second: equality ↔ a^p = b^q. 2 ≤ 2.5, 4 ≠ 1; 1 = 1/2 + 1/2, 1 = 1 | each name is cited for what it states | none |
| 8.6 route, Hölder step (`Real.inner_le_Lp_mul_Lq_of_nonneg`) on the Check c = (1, 0), c′ = (0, 1), w = w′ = 1 | a = (√2, 1), b = (1, √2), p = q = 2 | Σ a_i·b_i = 2√2 ≈ 2.828427; (Σ a_i²)^(1/2)·(Σ b_i²)^(1/2) = 3; after 2·log₂: 3 ≤ 3.169925 | holds, strict; vectors (2, 1), (1, 2) not proportional | none |
| 8.6, "No published source is cited; the statement and its route are given here in full." (line 614) | every citation in 8.6; Conventions line 28 | 8.6 cites 8.1 and three Mathlib lemmas, no ATG, ACT or other source; route covers w, w′ > 0, a zero vector, width 0 and the last clause | true | none |
| Needs line of 8.6 (line 618) | names used in the route | route: Hölder, Young, Young's equality, 8.1 (width 0, monotonicity, shift, homogeneity); needs: 8.1 and the same three lemmas | equal on both sides | none |
| Mathlib contracts, entry for `Analysis/MeanInequalities.lean` (line 965) | the three declarations in `Mathlib/Analysis/MeanInequalities.lean` at the pin | all three in namespace `Real`; Hölder over a `Finset` with f, g ≥ 0 on it and `HolderConjugate p q`; Young for a, b ≥ 0; equality ↔ a^p = b^q | glosses true; "used in 8.6" true | none |
| Id 8.6 | this README at the head of #7719 | there 8.6 Archimedean local prices, 8.7 large width; here 8.6 is Hölder | same id, different objects | C01 |
| Direction of supply | lines 293, 324, 332, 345, 366, 374 | SpectralPointsOfPlacedTensors: 0 folders on main at `75aed8f`; open as #6836 | upward edge real, inherited | R01 |

The rows for the statement of 8.6 (inequality, equality, normalised family, Checks) and for the Dependencies and consumer lines stand as in the previous review, of `064e707`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | no other roadmap (8.1 of this roadmap; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`) | 8.1 at line 525; the three lemmas in `Mathlib/Analysis/MeanInequalities.lean` at the pin | yes | none |

- Changed lines: 4 passages (one sentence at the end of the statement of 8.6; the route's parenthesis; the needs line of 8.6; one new list item at the end of `### From Mathlib`). The first three lie inside the unit this pull request adds; the fourth is a line of the supplier's own list of suppliers and carries no statement beyond a gloss of each lemma, no proof, instruction, gap, HTML comment or hidden text. No old line changed.
- Library declarations opened: 3, in `Mathlib/Analysis/MeanInequalities.lean` at the pin.
- Record kept: 12 layers at the merge base and at this head, none removed or retitled; one heading added by the pull request (8.6); `Suggested.lean` and `metadata.toml` unchanged since `064e707`. Fingerprints: 6 units changed, 0 classified (C02).
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#523) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 99 roadmaps, 421 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; no `set_option`.
- Pull request's text: the merge order lists #6836 and #7719 before this pull request; the paragraph on supplier additions omits the new Mathlib contract entry (C03). Outside this folder the change since `064e707` touches only `TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md` (its Conventions and the route of its 5.4), the pull request's own roadmap, in lines that do not cite this folder.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank, GlobalFields as in the previous review; the changed lines add no object; nothing shared. The id §8.6 is added by #7719 too (C01).

Source independence: changed passages only. The four changed passages cite no source and restate none (a sentence on sources, two Mathlib names, a contract entry), so 0 passages were shared with ATG, ACT or OAI26lib. Largest share of the README's locators: ATG. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 8.6 is the law of soft maxima that ArithmeticTensorProductFormulaPartIX 5.3 uses. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the roadmap's prices, carried by the OpenAI collection (ATG, ACT, OAI26lib). The added 8.6 is classical Hölder's inequality after a change of variables (Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`) and passes on its own. Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- The seeded sample (1.2, 1.4, 1.5, 2.3, 3.5, 4.1, 5.3, 6.2, 7.1, 7.3, 8.1, 8.2, 8.4, 8.5, 11.1) lies in text the diff does not touch; 8.1 was read only for the laws the route of 8.6 uses, and no source locator was checked again. The README flags no locator as unverified.
- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passages do not depend on them.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836, on six lines (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
