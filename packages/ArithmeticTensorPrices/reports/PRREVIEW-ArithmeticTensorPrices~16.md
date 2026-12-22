# Review of ArithmeticTensorPrices (pull request #7833 at c84b58a)
**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `28e3d98` (0 lines), so every remark of the previous review stands as it was. One finding remains, and it is not in the text this pull request adds: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier. The added 11.4 and its Lean definition stand as verified before, and the file elaborates with `sorry` as the only warning. There are four small corrections and two format notes, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors on 51 lines, at the merge base and at this head alike, among them the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and the Dependencies of Layers 3 and 4 (lines 324, 366). No folder of that name is in the tree of main (`0511a23`), under `TauCetiRoadmap/` or `Completed/`; the roadmap is open as #6836. The added 11.4 needs only 2.1, 8.3 and 11.1, so this pull request adds no such edge; it inherits it.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main. Rewriting the 51 citations is not asked, and Layers 6–7 are stated on that roadmap's upper price, so moving the notion down would plan it a second time.

## C01 — 11.4 cites no source, so the Conventions' sentence that ATG or ACT locates every statement outside its list (line 28) is untrue of it.

Line 28 lists the sections that cite no published source and adds "Elsewhere ATG or ACT locates a statement". 11.4 is not in that list and cites neither. ArithmeticTensorProductFormulaPartIII 4.1 gives a locator for the same predicate: OAI26lib HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor.

One sentence in 11.4 would do, in the form 11.1 uses: "No published source is cited; OAI26lib (HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor) states the predicate for exact prices, as context only." Line 28 can take 11.4 into its list at the roadmap's next revision.

## C02 — Scope and ownership still says that implications among the predicates of Layer 11 are not in this roadmap, while 11.4 proves two.

Line 932 lists "implications among the predicates of Layers 11 and 12" under "Not in this roadmap, and treated in ArithmeticTensorPricesPartII". 11.4 proves here that the adelic height inequality implies both predicates of 11.1, so a reader planning from the Scope section looks for them in the wrong roadmap.

A clause in 11.4 keeps the text consistent: "These two implications are proved here; the other implications among the predicates of 11.1 and 12.1 are those Scope and ownership leaves to ArithmeticTensorPricesPartII."

## C03 — The Check "The added infinite rate" (line 814) is over ℚ, where the one infinite place has weight 1, so it cannot tell the rate a_w from the Lean rate β_w = n_w·a_w.

Over ℚ, a_∞ = log₂‖T‖_∞ and arch(T) = 1·log₂‖T‖_∞ are equal by definition, so the Check passes even when the rate is weighted by mistake, which is the slip the Lean normalisation invites.

A version that can fail: over ℚ(√2), T = (1, 1) has ‖T‖_w = √2 at both real places, each of weight 1/2. The rates a_w = 1/2 give Σ_w n_w·a_w = 1/2 = arch(T); rates already multiplied by the weights, a_w = 1/4, give 1/4. The consumer's Checks in ArithmeticTensorProductFormulaPartIII 1.3, 4.3 and 12.1 now have this separating form; this one does not yet.

## C04 — The description's list of prerequisites not on main omits SpectralPointsOfPlacedTensors.

The description says "Prerequisites not on main: ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic", for "the roadmaps the README cites by name and section, and what they in turn need". ArithmeticTensorPrices, which it lists as a supplier on main, needs SpectralPointsOfPlacedTensors (R01), which is not on main. Adding that name to the sentence, with the clause "which ArithmeticTensorPrices, on main, cites", records the order R01 asks for.

## N01 — The README's lists do not record 11.4.

The Dependencies of Layer 11 (line 822) stop at 11.3, and the downstream consumers (line 906 on) do not name ArithmeticTensorProductFormulaPartIII, which cites §§2.1, 8.3, 11.1 and 11.4. A sentence at the end of each list would do.

## N02 — `AdelicHeightInequality` is a definition that no statement of the Lean file uses.

So the module docstring's "with the few definitions they need" no longer describes the file. A clause in 11.4 saying that the predicate is stated in Lean for its consumers would keep the record straight.

## Previous findings

- R01 — not repaired: SpectralPointsOfPlacedTensors is still absent from main and the 51 lines that name it stand (needs lines 293, 332, 345, 374; Dependencies 324, 366). R01 above.
- C01 — not repaired: line 28 still reads "Elsewhere ATG or ACT locates a statement", and 11.4 has no locator. C01 above.
- C02 — not repaired: line 932 still lists "implications among the predicates of Layers 11 and 12" as not in this roadmap. C02 above.
- C03 — not repaired: the Check of 11.4 still reads "Over ℚ, T = (1, 1) on two sites has ‖T‖_∞ = √2". C03 above.
- N01 — not repaired: the Dependencies of Layer 11 stop at 11.3. N01 above.
- N02 — not repaired: no statement of the Lean file uses the definition. N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1, product formula with weights (cited by the Checks that changed in ArithmeticTensorProductFormulaPartIII 1.3 and 12.1) | ℚ(i), x = 2 + i: complex place (weight 1), place 2 + i over 5 (weight 1/2) | 1·log₂√5 = 1.160964; (1/2)·log₂(1/5) = −1.160964; sum 0; unweighted sum −1.160964 ≠ 0 | holds; the weights matter | none |
| 2.1, integer inequality | same x, s = ∅ and s = {2 + i} | infinite sum 1.160964 ≥ 0; s = {2 + i}: −1.160964 ≥ −1.160964, equality | holds | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from the tree of main at `0511a23`; 51 lines name it at merge base and head | upward edge real, older than this change | R01 |

The rows for the untouched statements (11.4, its two implications, its Checks, `AdelicHeightInequality`) stand as in the previous review, of `28e3d98`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this folder changed) | 11.4's needs line cites only its own 2.1, 8.3, 11.1; through the Conventions, SpectralPointsOfPlacedTensors §§1.1–1.4 | at its open head only; not on main | yes | R01 |

- Change since `28e3d98`: 0 lines in this folder; outside it, two Checks of ArithmeticTensorProductFormulaPartIII (1.3 and 12.1), which cite no id of this folder and rest on 2.1 as computed above.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and no other message; no `set_option`.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#519) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 80 roadmaps, 293 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`.
- Against main the folder gains 39 lines (11.4 and its declaration) and removes none; twelve layers kept; no unit's fingerprint changes; `metadata.toml` has `core = true`; no file changes outside the four folders the pull request names.
- Overlaps: four other open pull requests change this folder (#5447, #7134, #7654, #7719) and each merges cleanly with this one; no cited id is dropped, no added id is shared.
- Seeded sample: the fifteen sampled targets lie in untouched text; none falls in a changed passage.
- Pull request's text: read against this head; one omission (C04); no sentence about this folder is contradicted.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII (4.1, 4.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites.

Source independence: changed passages only. No passage of the folder changed since `28e3d98`, so none was compared; the previous comparison (7 passages of 11.4 with ATG and ACT, none shared) stands. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra: transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings. Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 11.4 is the height condition of anchors in ArithmeticTensorProductFormulaPartIII. This rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 11.4 is the `height` field of its `Anchor` (HeckeWeil/T/Exact/Anchor.lean). Field: number theory. CBirkbeck matches no cited author (OpenAI, Banaszczyk, Weil, Cassels).

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.
- The OAI26lib file HeckeWeil/T/Exact/Anchor.lean could not be opened: the text held for OAI26lib does not contain it. C01 gives its locator as ArithmeticTensorProductFormulaPartIII 4.1 states it, and the Scope line rests on that locator.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 51 lines (R01). This change adds no such citation and cannot remove them as a supplier addition. Whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 11.4 has no refereed source; its locator in OAI26lib (HeckeWeil/T/Exact/Anchor.lean) was not opened in this review, so decision 1 is applied on ArithmeticTensorProductFormulaPartIII 4.1's word for it.
