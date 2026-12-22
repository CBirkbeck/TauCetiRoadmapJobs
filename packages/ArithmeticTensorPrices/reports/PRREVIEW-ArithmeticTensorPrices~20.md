# Review of ArithmeticTensorPrices (pull request #7833 at 23a8442)
**Verdict:** needs changes

**Summary.** An incremental re-review of 2 changed lines, one sentence of 11.4. The sentence is now true: it was read against the cited file of OAI26lib and the three files that define the mass of a tariff, and it repairs the small correction and one format note of the previous review. One finding remains, carried unchanged and not in the text this pull request adds: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier. There is one format note, not blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors on 51 lines, at the merge base and at this head alike, among them the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and the Dependencies of Layers 3 and 4 (lines 324, 366). No folder of that name is in the tree of main (`d6212b7`); the roadmap is open as #6836. The added 11.4 needs only 2.1, 8.3 and 11.1, so this pull request adds no such edge; it inherits it.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, as its description says. Rewriting the 51 citations is not asked, and Layers 6–7 are stated on that roadmap's upper price, so moving the notion down would plan it a second time.

## N01 — The Conventions' list of sections that cite no published source (line 28) does not yet name 11.4.

11.4 says so itself, but line 28 still reads "11.1–11.3 and 12.1–12.3 cite no published source" and ends "Elsewhere ATG or ACT locates a statement", which is not so for 11.4. Writing "11.1–11.4" there would do, at the roadmap's next revision.

## Previous findings

- R01 — not repaired: SpectralPointsOfPlacedTensors is still absent from main (`d6212b7`) and the 51 lines that name it stand (needs lines 293, 332, 345, 374; Dependencies 324, 366). R01 above.
- C01 — repaired: 11.4 now reads "states the corresponding condition for exact prices as context only, with the error at v measured by the mass of a tariff at a temperature t > 0, t·ln of the Euclidean or the maximum norm of the entries, instead of by ‖·‖_v."
- N01 — not repaired: line 28 still lists "11.1–11.3 and 12.1–12.3" as the sections of Layers 11–12 with no published source. N01 above.
- N02 — repaired: the locator is now "file lean/OAI/NumberTheory/HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor", the file's path in openai/math.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4, locator sentence (changed): "mass of a tariff at a temperature t > 0, t·ln of the Euclidean or the maximum norm of the entries" | OAI26lib: `Anchor.height`, `Coeff.tariff`, `Tariff.charge`, `Tariff.magnitude`, `Tariff.F`, `Tariff.mass` | source: `lam := t`; charge r = lam·ln r (−∞ at 0); magnitude = √Σ at an infinite place, sup otherwise; mass = charge(F). README: t·ln of Euclidean or maximum norm | agree | none |
| the same sentence, infinite place | entries (1, 1), temperature t | source mass: t·ln √2 = (t/2)·ln 2; README reading: t·ln of the Euclidean norm √2, the same | agree | none |
| the same sentence, finite place p | entries (p, 1) | source mass: t·ln max(|p|_p, |1|_p) = t·ln 1 = 0; README reading: t·ln of the maximum norm 1 = 0 | agree | none |
| the same sentence, "instead of by ‖·‖_v" | bound of the source against 11.4's | source: mass ≤ n·b_v, conclusion 0 ≤ Σ weight(v)·b_v; 11.4: ‖T^⊗n − Z_v‖_v ≤ 2^(n·a_v), Σ n_v·a_v ≥ 0 | same shape, error measures differ, as the sentence says | none |
| the same sentence, locator | path in openai/math at commit `25d68c0` | README: lean/OAI/NumberTheory/HeckeWeil/T/Exact/Anchor.lean; file found there, 37 lines, structure `Anchor` with fields `subadd` and `height` | resolves | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from the tree of main at `d6212b7`; 51 lines name it at merge base and head | upward edge real, older than this change | R01 |

The rows for the untouched statements stand as in the previous review, of `595a181`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 (one sentence changed) | only its own 2.1, 8.3, 11.1 (no other roadmap) | in this README | yes | none |

- Change since `595a181`: one line of the README replaced (the last sentence of the first paragraph of 11.4); `Suggested.lean` unchanged; no statement, needs line or Check changed.
- Source locators opened: 1 (OAI26lib, HeckeWeil/T/Exact/Anchor.lean, read whole), with the definitions it rests on in HeckeWeil/T/Defs.lean (`Tariff`, `charge`, `magnitude`, `F`, `Coeff`, `Coeff.tariff`), HeckeWeil/T/Norm/Mass.lean (`mass`) and HeckeWeil/T/Basic/Norm.lean (`charge_of_ne`), all at commit `25d68c0`.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and no other message; no `set_option`.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#520) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 81 roadmaps, 300 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`.
- Fingerprints: 13 transitions, as in the previous review; Layer 11 strengthened (it gains 11.4), 11.1–11.3 and their numbered steps editorial, changed only through the Dependencies paragraph. The changed sentence is inside the new 11.4, so no kind moves. No file changes outside the four folders and the record file.
- Overlaps: #5447, #7134 and #7654 merge cleanly with this head; #7719 conflicts with it in this README, and the description states the order (#7719 before this pull request). No cited id is dropped, no added id is shared.
- Seeded sample: of the fifteen sampled targets only 11.4 falls in the changed passage; its changed sentence is in the table above.
- Pull request's text: read against this head; no sentence about this folder is contradicted and no change is left unstated. Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII (4.1, 4.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites.

Source independence: changed passages only. 1 passage compared with 1 source (the new locator sentence of 11.4 against the docstring and fields of `Anchor` and the docstrings of `Tariff.magnitude` and `Tariff.F` in OAI26lib), none shared. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra: transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings. Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 11.4 is the height condition of anchors in ArithmeticTensorProductFormulaPartIII. This rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 11.4 is the `height` field of its `Anchor` (HeckeWeil/T/Exact/Anchor.lean). Field: number theory. CBirkbeck matches no cited author (OpenAI, Banaszczyk, Weil, Cassels).

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passage does not depend on them.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 51 lines (R01). This change adds no such citation and cannot remove them as a supplier addition. Whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 11.4 has no refereed source. Its counterpart in OAI26lib, the field `height` of `Anchor`, has the same shape with another error measure, which 11.4 now states; decision 1 is applied on that reading.
