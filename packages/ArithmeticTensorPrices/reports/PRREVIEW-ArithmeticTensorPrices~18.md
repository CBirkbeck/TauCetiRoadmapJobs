# Review of ArithmeticTensorPrices (pull request #7833 at 595a181)
**Verdict:** needs changes

**Summary.** An incremental re-review of 10 changed lines. They repair every small correction and format note of the previous review, and the mathematics of the new Check of 11.4 is right (computed below). One finding remains, and it is not in the text this pull request adds: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier. There are one small correction and two format notes, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors on 51 lines, at the merge base and at this head alike, among them the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and the Dependencies of Layers 3 and 4 (lines 324, 366). No folder of that name is in the tree of main (`d6212b7`), under `TauCetiRoadmap/` or `Completed/`; the roadmap is open as #6836. The added 11.4 needs only 2.1, 8.3 and 11.1, so this pull request adds no such edge; it inherits it.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, as its description now says. Rewriting the 51 citations is not asked, and Layers 6–7 are stated on that roadmap's upper price, so moving the notion down would plan it a second time.

## C01 — The new locator sentence of 11.4 says OAI26lib "states the predicate for exact prices"; the file states a neighbouring condition, with the error measured by the mass of a tariff, not by ‖·‖_v.

A reader who opens the file to compare finds another error measure and may take 11.4 for a mistranscription. In `Anchor` (OAI26lib, lean/OAI/NumberTheory/HeckeWeil/T/Exact/Anchor.lean, the field `height`, OAI26lib lines 31–39 of that file) the price is an exact price on layouts in a Euclidean space, the approximation error at v is the mass of a tariff of a coefficient family at a temperature t > 0, bounded by n·b_v, and the conclusion is `0 ≤ Σ_(v∈s) weight(v)·b_v`. The shape (finite s containing the infinite places, infinitely many n, a saving δ per copy, weighted sum of rates nonnegative) is that of 11.4; the norm bound ‖T^⊗n − Z_v‖_v ≤ 2^(n·a_v) is 11.4's own. The sentence was proposed by the previous review, which had not opened the file.

A wording that is true: "OAI26lib (HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor) states the corresponding condition for exact prices, with the error measured by the mass of a tariff instead of ‖·‖_v, as context only."

## N01 — The Conventions' list of sections that cite no published source (line 28) does not yet name 11.4.

11.4 now says so itself, but line 28 still ends "Elsewhere ATG or ACT locates a statement", which is not so for 11.4. Adding "11.4" after "11.1–11.3" in that list would do, at the roadmap's next revision.

## N02 — The path in the new locator omits a directory.

The file is `lean/OAI/NumberTheory/HeckeWeil/T/Exact/Anchor.lean` in openai/math; the README's key describes OAI26lib as the folder `lean/OAI`, under which `HeckeWeil/T/Exact/Anchor.lean` does not exist. Writing `NumberTheory/HeckeWeil/T/Exact/Anchor.lean` lets a reader find it.

## Previous findings

- R01 — not repaired: SpectralPointsOfPlacedTensors is still absent from main (`d6212b7`) and the 51 lines that name it stand (needs lines 293, 332, 345, 374; Dependencies 324, 366). R01 above.
- C01 — repaired: 11.4 now reads "No published source is cited; OAI26lib (HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor) states the predicate for exact prices, as context only." Its wording: C01 above; line 28: N01 above.
- C02 — repaired: 11.4 now reads "These two implications are proved here; the other implications among the predicates of 11.1 and 12.1 are those Scope and ownership leaves to ArithmeticTensorPricesPartII."
- C03 — repaired: the Check is over ℚ(√2), "‖T‖_w = √2 at both real places w, each of weight n_w = 1/2", and separates a_w = 1/2 from the weighted 1/4 (values below).
- C04 — repaired: the description lists "SpectralPointsOfPlacedTensors, which ArithmeticTensorPrices, on main, cites" among the prerequisites not on main, and #6836 in its task list.
- N01 — repaired: the Dependencies of Layer 11 end "11.4 uses 2.1, 8.3 and 11.1", and the downstream consumers name ArithmeticTensorProductFormulaPartIII with 2.1, 8.3, 9.2, 11.1 and 11.4.
- N02 — repaired: 11.4 says the definition is "stated in the Lean file for the roadmaps that consume 11.4, although no headline statement of this roadmap uses it".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4, Check "The added infinite rates" (changed) | K = ℚ(√2), T = (1, 1): two real places, n_w = 1/2 each | ‖T‖_w = √2 at both; a_w = 1/2; Σ n_w·a_w = 1/4 + 1/4 = 1/2; arch(T) = 2·(1/2)·(1/2) = 1/2; weighted reading a_w = 1/4 gives 1/4 ≠ 1/2 | true, and it separates | none |
| 11.4, the same Check against `AdelicHeightInequality` | same T, Z = 0, power k | Lean bound at w: (√2^k)^(1/2) = 2^(k/4) = 2^(k·β_w) with β_w = 1/4; conclusion Σβ_w = 1/2 = Σ n_w·a_w | README and Lean agree | none |
| 11.4, first implication (cited by the changed sentence "These two implications are proved here") | ℚ(√2), T = (1, 1), s₀ = ∅ | Z_w = 0, a_w = log₂‖T‖_w = 1/2; conclusion 0 + arch(T) = 1/2 ≥ 0, the height inequality of 11.1 with empty s₀ | holds | none |
| 11.4, second implication | α > 0, s the infinite places of ℚ(√2) | a_w = −α at both; Σ n_w·a_w = −α/2 − α/2 = −α < 0, contradicting the conclusion | holds | none |
| 11.4, locator sentence (changed) | OAI26lib `Anchor.height` | source: tariff mass ≤ n·b_v, conclusion Σ weight·b_v ≥ 0; README: ‖·‖_v ≤ 2^(n·a_v), Σ n_v·a_v ≥ 0 | same shape, different error measure | C01 |
| Layer 11 Dependencies, added sentence | needs line of 11.4 | "2.1, 8.3, 11.1" on both | agree | none |
| Downstream consumers, added line | citations of this roadmap in ArithmeticTensorProductFormulaPartIII | §§2.1, 8.3, 9.2, 11.1, 11.4 cited there; the line lists the same five | agree | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from the tree of main at `d6212b7`; 51 lines name it at merge base and head | upward edge real, older than this change | R01 |

The rows for the untouched statements stand as in the previous review, of `c84b58a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 | only its own 2.1, 8.3, 11.1 (no other roadmap) | in this README | yes | none |
| Layer 11 Dependencies (line changed by an appended sentence) | SpectralPointsOfPlacedTensors 8.1, for 11.3, in the untouched part of the line | at its open head (heading "8.1 W of a finite point set"); not on main | yes, as before | R01 |

- Change since `c84b58a`: 10 lines of the README (6 insertions, 4 deletions), all in 11.4, the Dependencies of Layer 11 and the downstream consumers; `Suggested.lean` unchanged.
- Source locator opened: OAI26lib, lean/OAI/NumberTheory/HeckeWeil/T/Exact/Anchor.lean at commit `25d68c0`, the structure `Anchor` (41 lines, read whole).
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and no other message; no `set_option`.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#520) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 80 roadmaps, 294 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`.
- Fingerprints: 13 transitions; Layer 11 strengthened (it gains 11.4), 11.1–11.3 and their numbered steps editorial. Against main the folder has 42 insertions and one deletion, the Dependencies line, which gains only the sentence for 11.4, so the twelve editorial kinds are right. No file changes outside the four folders and the record file.
- Overlaps: #5447, #7134 and #7654 merge cleanly with this head; #7719 now conflicts with it in this README, and the description states the order (#7719 before this pull request). No cited id is dropped, no added id is shared.
- Seeded sample: of the fifteen sampled targets only 11.4 falls in a changed passage; its changed sentences are in the table above.
- Pull request's text: read against this head; no sentence about this folder is contradicted and no change is left unstated. Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII (4.1, 4.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites.

Source independence: changed passages only. 4 passages compared with 1 source (the new locator sentence, the scope sentence, the Lean-file clause and the new Check of 11.4, against the docstring and fields of `Anchor` in OAI26lib), none shared. Contents not compared: no layer is added, removed or reordered.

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

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 51 lines (R01). This change adds no such citation and cannot remove them as a supplier addition. Whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 11.4 has no refereed source. Its counterpart in OAI26lib, the field `height` of `Anchor`, was opened in this review: it has the same shape with another error measure (C01); decision 1 is applied on that reading.
