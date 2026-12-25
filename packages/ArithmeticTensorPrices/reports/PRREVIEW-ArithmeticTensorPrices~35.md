# Review of ArithmeticTensorPrices (pull request #7833 at 3e76491)
**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `23a8442`, the head the previous review read, and the section 11.4 this pull request adds stays sound as recomputed there. The one finding of that review remains and is not in the text this pull request adds: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier. There is one format note, not blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors at the merge base and at this head alike, among others on the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and in the Dependencies of Layers 3 and 4 (lines 324, 366). No folder of that name is in the tree of main (`bcb75a8`); the roadmap is open as #6836. The added 11.4 needs only 2.1, 8.3 and 11.1 of this roadmap, so the change adds no such edge; it inherits it.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, as its description's merge order already says. Rewriting the citations is not asked: Layers 6–7 are stated on that roadmap's upper price, so moving the notion down would plan it a second time, and a supplier addition may not alter the old lines.

## N01 — Two sentences of the Conventions (lines 28 and 29) do not account for the added 11.4.

Line 28 still reads "11.1–11.3 and 12.1–12.3 cite no published source" and ends "Elsewhere ATG or ACT locates a statement", which does not hold for 11.4; line 29 says of the Lean file that it holds the headline statements with their definitions "and nothing else is", while 11.4 says its definition is there for the consuming roadmaps although no headline uses it. 11.4 states both facts itself, so nothing is false at its own place. Writing "11.1–11.4" in line 28, and naming the definition of 11.4 as the exception in line 29, would do at the roadmap's next revision of its own text.

## Previous findings

- R01 — not repaired: SpectralPointsOfPlacedTensors is still absent from main (`bcb75a8`) and open as #6836; the needs lines 293, 332, 345, 374 and the Dependencies lines 324, 366 stand. R01 above.
- N01 — not repaired: line 28 still lists "11.1–11.3 and 12.1–12.3". N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4, infinite rates, README against Lean (cited by ArithmeticTensorProductFormulaPartIII 4.3) | ℚ(i), T = (1, 1): one complex place, n_w = 2/2 = 1 | ‖T‖_w = √2, a_w = 1/2, Σ n_w·a_w = 1/2 = arch(T); Lean: √2^(2/2) ≤ 2^(β_w) iff β_w ≥ 1/2 = n_w·a_w | README and Lean agree; with the ℚ(√2) Check (1/2 against 1/4) the weight is pinned | none |
| 11.4 ⇒ archimedean obstruction, weights | ℚ(i): Σ_w n_w = 1; ℚ(√2): 1/2 + 1/2 = 1 | conclusion −α·1 ≥ 0 against α > 0 | contradiction, as stated | none |
| Consumers line 908 | needs lines of ArithmeticTensorProductFormulaPartIII at this head | it cites ArithmeticTensorPrices §§2.1, 8.3, 9.2, 11.1 and 11.4; line 908 names 2.1, 8.3, 9.2, 11.1, 11.4 | equal | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from the tree of main at `bcb75a8`; open as #6836 | upward edge real, older than this change | R01 |

The rows for the statements the diff does not touch stand as in the previous review, of `23a8442`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 | only its own 2.1, 8.3, 11.1 (no other roadmap) | in this README | yes, as verified at `23a8442`; unchanged | none |

- Change since `23a8442`: 0 lines in the folder (`git diff --stat 23a8442 HEAD` shows only 4 added lines in `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, a folder with a review of its own). The seeded sample falls in no changed passage.
- Record kept: 12 layers at the merge base, none removed or retitled; one heading added (11.4); one Lean declaration added (`AdelicHeightInequality`), none removed or restated.
- Elaboration: `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean` gives ten `sorry` warnings and no other message; no `set_option`; no sorry'd data.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#533) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 128 roadmaps, 602 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD block)`. Supplier gaps: 0.
- Fingerprints: 13 transitions, 0 unclassified, 0 problems with the record; Layer 11 strengthened (it gains 11.4), 11.1–11.3 and their numbered steps editorial, changed only through the Dependencies paragraph, whose statements are identical at the merge base and at the head.
- Overlaps: #5447, #6810, #7134, #7654 and #8033 merge cleanly with this head; #7719 and #8262 conflict with it in this README, and the description states the order for both (#7719 before, #8262 after). No cited id is dropped. No file changes outside the four folders and the record file. `metadata.toml` has `core = true`.
- Pull request's text: read against this head; the sentences about this folder (11.4, its Dependencies and consumer lines, "Nothing else in those folders changes", the record's kinds) hold, and SpectralPointsOfPlacedTensors is named as a prerequisite not on main. Filed text: none found.
- Downstream use: not repeated (an incremental re-review); ArithmeticTensorProductFormulaPartIII 4.3 cites §§8.3, 11.1 and 11.4, each present and unchanged.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII (4.1, 4.3, 5.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites.

Source independence: changed passages only. No passage changed since `23a8442`, so none was compared anew; the 2 passages of 11.4 compared with 1 source (OAI26lib) in the previous review, none shared, stand. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra: transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings. Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 11.4 is the height condition of anchors in ArithmeticTensorProductFormulaPartIII. This rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 11.4 is the `height` field of its `Anchor` (HeckeWeil/T/Exact/Anchor.lean). Field: number theory. CBirkbeck matches no cited author (OpenAI, Banaszczyk, Weil, Cassels).

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836 (R01). This change adds no such citation and, as a supplier addition, cannot remove one. Whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 11.4 has no refereed source. Its counterpart in OAI26lib, the field `height` of `Anchor`, has the same shape with another error measure, which 11.4 states; decision 1 is applied on that reading.
