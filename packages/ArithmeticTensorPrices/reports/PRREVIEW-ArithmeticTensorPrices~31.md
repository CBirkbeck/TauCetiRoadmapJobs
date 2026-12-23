# Review of ArithmeticTensorPrices (pull request #8262 at 8144dc5)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 25 changed lines since `cf28db7`. The added §8.6 (Hölder's inequality for soft maxima, its case of equality, the normalised family, five Checks) and the three added list lines were recomputed and read against Mathlib at the pin and against the consumer; all are true, and the mathematics of 8.6 needs no change. One finding stands, in text this pull request does not write: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; its repair is the merge order, not an edit of this folder. There are three small corrections and no format note, none blocking. The merge order is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 332), 4.2 (line 345) and 5.1 (line 374, "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1."), and in the Dependencies of Layers 3 and 4 (lines 324 and 366). The tree of main has no folder of that name; the roadmap is open as #6836. The six lines are the same at the merge base (`cf28db7`) and at this head: the added 8.6 needs only 8.1 and three Mathlib lemmas, and no added list line names that roadmap.

The smallest repair changes no text in this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, which the merge order in the description already provides for (#6836 before #8262). I do not ask for the citations to be rewritten here: Layers 3–12 are stated on that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — Another open pull request adds a different §8.6 to this roadmap, so the second to merge renumbers its addition and its citations.

At the head of #7719 (ArithmeticTensorProductFormula), this README's Layer 8 ends with §8.6 "Archimedean local prices" and §8.7 "Soft maxima at large width and countable families". The description says so and says that this addition becomes §8.8; nothing more is asked before that merge. When it happens, the lines of this folder that name the id follow as well: the Dependencies sentence "8.6 uses 8.1, …" (line 634), the consumer entry (line 910) and "used in 8.6" in the Mathlib contracts (line 965).

## C02 — The sentence added to the Dependencies of Layer 8 changes the fingerprints of Layer 8 and of 8.1–8.5, and the pull request classifies none of them.

A change of a section's fingerprint is classified in the same pull request, in a new file under `goals/fingerprint-changes/`; this pull request has no such file, so six units stand unclassified (Layer 8 and 8.1, 8.2, 8.3, 8.4, 8.5). The only change to them is the appended sentence "8.6 uses 8.1, and Mathlib's Hölder inequality and the case of equality in Young's inequality." (line 634), which changes nothing that 8.1–8.5 ask to be proved. The repair is the record file, written with `tauceti-roadmap fingerprints --pr 8262 --kinds FILE`, each kind chosen by reading the change.

## C03 — The description's account of the supplier addition does not list everything this folder gains.

The description says that the roadmap gains §8.6 "with a sentence for it in that layer's Dependencies and an entry for this roadmap in its Downstream consumers; nothing else in that folder changes". At this head the folder also gains an entry in `### From Mathlib` of the supplier contracts (line 965, the three lemmas of `Analysis/MeanInequalities.lean`, "used in 8.6"). Text that would be right: "… an entry for this roadmap in its Downstream consumers, and an entry for the Mathlib lemmas 8.6 uses in its Mathlib contracts; nothing else in that folder changes."

## Previous findings

The previous review read this same head; nothing has changed since.

- R01 — not repaired: "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 374) and the five other lines stand; SpectralPointsOfPlacedTensors is absent from main. Raised again as R01.
- C01 — not repaired, and not repairable before #7719 merges: "### 8.6 Hölder's inequality for soft maxima" (line 608) against "### 8.6 Archimedean local prices" at the head of #7719. Kept as C01.
- C02 — not repaired: the pull request has no file under `goals/fingerprint-changes/`. Kept as C02.
- C03 — not repaired: the description still reads "nothing else in that folder changes". Kept as C03.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6 inequality, w, w′ > 0 | Hölder with p = (w+w′)/w, q = (w+w′)/w′; 100 000 random families, 1–4 entries, widths in {0} ∪ [0.1, 3] | (w+w′)·log₂ of Hölder gives w·log₂ Σ 2^(c_i/w) + w′·log₂ Σ 2^(c′_i/w′); smallest gap right − left: −1.8·10⁻¹⁵ (rounding) | holds | none |
| 8.6 Check, equality | c = c′ = (0, 0), w = w′ = 1 | left soft₂(0, 0) = 2; right 1 + 1 = 2; vectors (1, 1), (1, 1) | equal, proportional | none |
| 8.6 Check, strict | c = (1, 0), c′ = (0, 1), w = w′ = 1 | left soft₂(1, 1) = 3; right 2·log₂ 3 = 3.169925; vectors (2, 1), (1, 2) | strict, not proportional | none |
| 8.6 Check, width 0 | same c, c′; w = 0, w′ = 1 | left soft₁(1, 1) = 2; right 1 + log₂ 3 = 2.584963 | holds | none |
| 8.6 Check, width of c′ counts | c = c′ = (0, 0), w = w′ = 1, max in place of soft_(w′) | left 2; soft₁(0, 0) + max(0, 0) = 1 | variant fails, as said | none |
| 8.6 Check, entries −∞ | c = (0, −∞), c′ = (−∞, 0), w = w′ = 1 | left −∞; right 0 + 0 = 0; vectors (1, 0), (0, 1) | strict, not proportional | none |
| 8.6 equality clause | a zero vector; empty index set; proportional and non-proportional pairs above | zero vector: left −∞, right −∞ + x = −∞, and 0 is the multiple 0 of the other; empty: −∞ = −∞ | iff holds on each | none |
| 8.6 normalised family | w = 0.7, w′ = 1.9, c = (0.3, −2, 1.1) | soft_(w′)(c′) = 0.000000; soft_(w+w′)(c + c′) = 1.509002; soft_w(c) = 1.509002 | equal | none |
| 8.6 at width 0 | w = w′ = 0; w = 0 with every c_i = −∞ | max(c + c′) ≤ max c + max c′; all −∞: left −∞ | holds | none |
| 8.6 route, Mathlib names | the three declarations at the pin | Hölder: Σ f·g ≤ (Σ f^p)^(1/p)·(Σ g^q)^(1/q), f, g ≥ 0 on a `Finset`, `HolderConjugate p q`; Young: a·b ≤ a^p/p + b^q/q; equality ↔ a^p = b^q | each cited for what it states | none |
| 8.1 (sampled; cited by 8.6), locator ACT Section A1 (p. 6) | ACT line 264–268, printed page 6 | source: soft_w(a_j) = w·log Σ e^(a_j/w) for w > 0, soft₀ = max; README: same with log₂, "with natural logarithms" noted | locator holds | none |
| Dependencies sentence (line 634) | needs line of 8.6 (line 618) | both: 8.1, Hölder, Young and its equality | true | none |
| Consumer entry (line 910) | every citation of this roadmap in the ArithmeticTensorProductFormulaPartIX README | §2.2 in its 6.2; §§8.4, 9.1, 9.2 in its 4.1; §§8.1–8.4 in its scope; §8.6 in its 5.3; no other section cited | true; names only sections used | none |
| Mathlib contracts entry (line 965) | `Mathlib/Analysis/MeanInequalities.lean` at the pin | all three in namespace `Real`, in that file | glosses true | none |
| Id 8.6 | this README at the head of #7719 | there 8.6 Archimedean local prices, 8.7 large width; here 8.6 is Hölder | same id, different objects | C01 |
| Direction of supply | lines 293, 324, 332, 345, 366, 374 | SpectralPointsOfPlacedTensors: 0 folders on main; open as #6836 | upward edge real, inherited | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | no other roadmap (8.1 of this roadmap; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`) | 8.1 at line 525 (monotonicity, shift law, homogeneity, width 0 as maximum); the three lemmas in `Mathlib/Analysis/MeanInequalities.lean` at the pin | yes | none |

- Source locators checked against the text: 1 (8.1, ACT Section A1, printed p. 6). 8.6 cites no source; its derivation from 8.1 and the three lemmas is written out in its route.
- Library declarations opened: 3, in `Mathlib/Analysis/MeanInequalities.lean` at the pin; the Tau Ceti soft-maximum file (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`) has no Hölder-type law in the two arguments, and no roadmap on main or open states 8.6 (searched for Hölder with soft maxima: only this pull request).
- Added section: at the end of Layer 8, after 8.5 and before Examples, id 8.6 the next free one on main; a heading like 8.5; no record line; stated for arbitrary widths and families, not for the consumer's case. Added list lines: 3, each naming only what 8.6 needs or which roadmap uses it; no statement, proof, instruction, gap or hidden text.
- Record kept: 12 layers at the merge base and at this head, none removed or retitled; `Suggested.lean` and `metadata.toml` unchanged. Fingerprints: 6 units changed, 0 classified (C02).
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#523) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 101 roadmaps, 432 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; no `set_option`. The change adds no Lean declaration; 8.6 is a law of 8.1 like those 8.1 lists, none of which the file states.
- Pull request's text: the paragraph on supplier additions omits the Mathlib contract entry (C03); outside this folder the pull request changes only `TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/`, its own roadmap.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, GlobalFields, BilinearComplexityAndBorderRank; nothing shared. The id §8.6 is added by #7719 too, for another object (C01); #7833 conflicts with this head in the same README, and the description's shared-folder order (#7719 → #7833 → #8033 → this pull request) states which is rebased on which.

Source independence: changed passages only. 5 passages compared (the statement, route and Checks of 8.6, and the three list lines) with ATG and ACT; none shared: 8.6 cites no source and ACT Section A1 states no such inequality in these words. Largest share of the README's locators: ATG. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 8.6 is the law of soft maxima that ArithmeticTensorProductFormulaPartIX 5.3 uses. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the roadmap's prices, carried by the OpenAI collection (ATG, ACT, OAI26lib). The added 8.6 is classical Hölder's inequality after a change of variables (Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`) and passes on its own. Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- Of the seeded sample, 1.3, 2.2, 2.3, 4.1, 5.2, 6.1, 7.3, 8.3, 9.1, 9.3, 10.1, 11.1, 11.2 and 12.2 lie in text the change neither touches nor affects; their locators were not checked in this review of the change. The README flags no locator as unverified.
- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passages do not depend on them.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836, on six lines (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
