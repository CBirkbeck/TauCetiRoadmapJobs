# Review of ArithmeticTensorPrices (pull request #7833 at 28e3d98)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 39 changed lines since `8ad636a`. The change is the supplier addition 11.4 (the adelic height inequality) and its Lean definition `AdelicHeightInequality`; its definition, its two implications, its two Checks and the Lean signature were recomputed and stand, and the file elaborates with `sorry` as the only warning. One finding remains, and it is not in the added text: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier. There are three small corrections and two format notes, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors on 51 lines, at the merge base and at this head alike, among them the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and the Dependencies of Layers 3 and 4 (lines 324, 366). No folder of that name is in the tree of main (`ae22b0d`); the roadmap is open as #6836. The added 11.4 needs only 2.1, 8.3 and 11.1, so the change adds no such edge, but it reads its tensors and their powers through the Conventions, which take them from SpectralPointsOfPlacedTensors 1.1–1.4.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main. The description's paragraph on prerequisites not on main lists three roadmaps and not this one; one clause there naming SpectralPointsOfPlacedTensors as a prerequisite of the revised ArithmeticTensorPrices would record the order. Rewriting the 51 citations is not asked.

## C01 — 11.4 cites no source, so the Conventions' sentence that ATG or ACT locates every statement outside its list (line 28) is untrue of it.

Line 28 lists the sections that cite no published source and adds "Elsewhere ATG or ACT locates a statement". 11.4 is not in that list and cites neither. ArithmeticTensorProductFormulaPartIII 4.1 gives a locator for the same predicate: OAI26lib HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor.

One sentence in 11.4 would do, in the form 11.1 uses: "No published source is cited; OAI26lib (HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor) states the predicate for exact prices, as context only." Line 28 can take 11.4 into its list at the roadmap's next revision.

## C02 — Scope and ownership still says that implications among the predicates of Layer 11 are not in this roadmap, while 11.4 proves two.

Line 932 lists "implications among the predicates of Layers 11 and 12" under "Not in this roadmap, and treated in ArithmeticTensorPricesPartII". 11.4 proves here that the adelic height inequality implies both predicates of 11.1, so a reader planning from the Scope section looks for them in the wrong roadmap.

A clause in 11.4 keeps the text consistent: "These two implications are proved here; the other implications among the predicates of 11.1 and 12.1 are those Scope and ownership leaves to ArithmeticTensorPricesPartII." Line 932 can follow at the next revision.

## C03 — The Check "The added infinite rate" (line 814) is over ℚ, where the one infinite place has weight 1, so it cannot tell the rate a_w from the Lean rate β_w = n_w·a_w.

Over ℚ, a_∞ = log₂‖T‖_∞ and arch(T) = 1·log₂‖T‖_∞ are equal by definition, so the Check passes even when the rate is weighted by mistake, which is the slip the Lean normalisation invites.

A version that can fail: over ℚ(√2), T = (1, 1) has ‖T‖_w = √2 at both real places, each of weight 1/2. The rates a_w = 1/2 give Σ_w n_w·a_w = 1/2 = arch(T); rates already multiplied by the weights, a_w = 1/4, give 1/4. The consumer's Check in ArithmeticTensorProductFormulaPartIII 4.3 already has this form.

## N01 — The README's lists do not record 11.4.

The Dependencies of Layer 11 (line 822) stop at 11.3, and the downstream consumers (line 906 on) do not name ArithmeticTensorProductFormulaPartIII, which cites §§2.1, 8.3, 9.2, 11.1 and 11.4. A sentence at the end of each list would do.

## N02 — `AdelicHeightInequality` is a definition that no statement of the Lean file uses.

So the module docstring's "with the few definitions they need" and the Conventions' statement that the Lean file holds the headline statements with the definitions they need, and nothing else, no longer describe the file. A clause in 11.4 saying that the predicate is stated in Lean for its consumers would keep the record straight.

## Previous findings

- R01 — not repaired: SpectralPointsOfPlacedTensors is still absent from main and the 51 lines that name it stand (needs lines 293, 332, 345, 374; Dependencies 324, 366). It is R01 above.
- C01 — not repaired: line 28 still reads "Elsewhere ATG or ACT locates a statement", and 11.4 has no locator. C01 above.
- C02 — not repaired: line 932 still lists "implications among the predicates of Layers 11 and 12" as not in this roadmap. C02 above.
- C03 — not repaired: the Check of 11.4 still reads "Over ℚ, T = (1, 1) on two sites has ‖T‖_∞ = √2". C03 above.
- N01 — not repaired: the Dependencies of Layer 11 stop at 11.3. N01 above.
- N02 — not repaired: no statement of the Lean file uses the definition. N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4, definition | ℚ, T = 3 on one site, H = 0 on nonzero tensors and −∞ at 0; s = {∞, 3}, {∞}, {∞, 5} | δ > 0 forces Z_v = 0 for n ≥ 1; a_∞ ≥ 1.585, a_3 ≥ −1.585, a_5 ≥ 0; least sums 0, 1.585, 1.585 | holds, equality at {∞, 3} | none |
| 11.4 ⇒ height inequality of 11.1 | Z_w = 0 at infinite w; H(0) = −∞ (8.3) | −∞ ≤ n(H(T) − δ); ‖T^⊗n‖_w = ‖T‖_w^n; Σ_w n_w·log₂‖T‖_w = arch(T) | holds | none |
| 11.4 ⇒ archimedean obstruction | ℚ(√2): weights 1/2, 1/2; ℚ(i): weight 1 | ‖T^⊗n − Z‖_w = ‖E‖_w ≤ 2^(−αn); Σ_w n_w·(−α) = −α in both; contradicts α > 0 | holds | none |
| Check "Z_v = 0 is consistent" | ℚ, T = (2, 2), s = {∞, 2} | a_∞ = 1.5, a_2 = −1; sum 0.5 ≥ 0; entry 2 gives 1 − 1 = 0 | true | none |
| Check "The added infinite rate" | ℚ and ℚ(√2), T = (1, 1) | ℚ: a_∞ = 0.5 = arch(T); ℚ(√2): Σ n_w·a_w = 0.5, weighted variant 0.25 | true; over ℚ it cannot separate the variant | C03 |
| `AdelicHeightInequality` against 11.4 | finite branch `normAbs` = \|·\|_v^(n_v); infinite branch `archNorm`^(n_w) | \|y\|_v ≤ 2^(n·a_v) ⇔ `normAbs` ≤ 2^(n·β_v); ‖·‖_w ≤ 2^(n·a_w) ⇔ ‖·‖_w^(n_w) ≤ 2^(n·β_w), n_w > 0; Σβ_v = Σ n_v·a_v | same predicate; binders K, X, H, S, T all in the signature | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from the tree of main; 51 lines name it at merge base and head | upward edge real, older than this change | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 | SpectralPointsOfPlacedTensors §§1.1–1.4, through the Conventions (placed tensors and their powers); its needs line cites only its own 2.1, 8.3, 11.1 | at its open head only; not on main | yes: placed tensors and their products | R01 |

- Against main the folder gains 39 lines (11.4 and its declaration) and removes none; twelve layers kept; the numbering of 11.1–11.3 is untouched; no file changes outside the four folders the pull request names; `metadata.toml` has `core = true`; no unit's fingerprint changes.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and no other message; no `set_option`; the added definition has a real body and no sorried data.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#519) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 80 roadmaps, 293 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`.
- Duplication: a search of the open roadmaps and main for the adelic height inequality finds it only in this pull request (11.4 here; ArithmeticTensorProductFormulaPartIII 4.1 for functions on layouts, 4.3(i) citing §11.4). Consumer citations of §§2.1, 8.3, 9.2, 11.1 and 11.4 resolve at this head.
- Overlaps: four other open pull requests change this folder (#5447, #7134, #7654, #7719) and each merges cleanly with this one; no cited id is dropped, no added id is shared.
- Seeded sample: the fifteen sampled targets lie in untouched text that the change does not affect; none falls in a changed passage.
- Pull request's text: title and prose read against this head; no sentence about this folder is contradicted (11.4 and `AdelicHeightInequality` are named as the addition).
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII (4.1, 4.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites.

Source independence: changed passages only. 7 passages of 11.4 compared with 2 sources (ATG, ACT), none shared; 11.4 carries no source locator. Contents not compared: no layer is added, removed or reordered.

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

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 51 lines (R01). This change adds no such citation. #7134, also open, changes this folder to remove references to roadmaps not on main. Whether to hold this pull request is yours to decide.
- Scope: the added 11.4 has no refereed source; its locator in OAI26lib (HeckeWeil/T/Exact/Anchor.lean) was not opened in this review, so decision 1 is applied on ArithmeticTensorProductFormulaPartIII 4.1's word for it.
