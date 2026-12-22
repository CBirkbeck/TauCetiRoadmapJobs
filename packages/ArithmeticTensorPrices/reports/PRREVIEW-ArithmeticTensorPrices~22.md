# Review of ArithmeticTensorPrices (pull request #7833 at 23a8442)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 43 changed lines since `8ad636a`. The added section 11.4 (the adelic height inequality), its two derivations of the predicates of 11.1, its two Checks, its Lean definition `AdelicHeightInequality` and the two added list lines were recomputed and are sound; the head is the one the previous review read, and its small correction stays repaired. One finding remains, not in the text this pull request adds: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier. There is one format note, not blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors at the merge base and at this head alike, among others on the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and in the Dependencies of Layers 3 and 4 (lines 324, 366). No folder of that name is in the tree of main (`d6212b7`); the roadmap is open as #6836. The added 11.4 needs only 2.1, 8.3 and 11.1 of this roadmap, so the change adds no such edge; it inherits it.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, as its description's merge order already says. Rewriting the citations is not asked: Layers 6–7 are stated on that roadmap's upper price, so moving the notion down would plan it a second time, and a supplier addition may not alter the old lines.

## N01 — The Conventions' list of sections that cite no published source (line 28) does not name 11.4.

11.4 says so itself, but line 28 still reads "11.1–11.3 and 12.1–12.3 cite no published source" and ends "Elsewhere ATG or ACT locates a statement", which does not hold for 11.4. Writing "11.1–11.4" there would do, at the roadmap's next revision of its own text.

## Previous findings

- R01 — not repaired: SpectralPointsOfPlacedTensors is still absent from main (`d6212b7`); the needs lines 293, 332, 345, 374 and the Dependencies lines 324, 366 stand. R01 above.
- N01 — not repaired: line 28 still lists "11.1–11.3 and 12.1–12.3". N01 above.
- The small correction and the second format note of the review before that stay repaired: 11.4 reads "states the corresponding condition for exact prices as context only, with the error at v measured by the mass of a tariff at a temperature t > 0", with the locator "file lean/OAI/NumberTheory/HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4 ⇒ height inequality of 11.1 | s = s₀ ∪ infinite places, Z_w = 0, a_w = log₂‖T‖_w | H(0) = −∞ ≤ n(H(T) − δ) by 8.3; ‖T^⊗n‖_w = ‖T‖_w^n = 2^(n·a_w); sum = Σ_(s₀) n_v·a_v + arch(T) | conclusion of 11.1 with bound 0 | none |
| 11.4 ⇒ archimedean obstruction at (α, γ) | s = infinite places, Z_w = Z, a_w = −α, δ = γ | ‖E‖_w ≤ 2^(−αn) for all n, so infinitely many; Σ_w n_w·(−α) = −α < 0 against ≥ 0 | contradiction, as stated | none |
| weights of infinite places sum to 1 | ℚ(√2): 1/2 + 1/2; ℚ(i): 2/2 | 1; 1 | agrees with Conventions | none |
| Check "Z_v = 0 is consistent" | T = (2, 2) over ℚ, s = {2, ∞} | a₂ = −1, a_∞ = log₂ √8 = 3/2; sum 1/2 ≥ 0; entry 2: −1 + 1 = 0 ≥ 0 | true, uses 2.1 for s containing the infinite places | none |
| Check "The added infinite rates" | ℚ(√2), T = (1, 1) | ‖T‖_w = √2, a_w = 1/2, Σ n_w·a_w = 1/2 = arch(T); weighted reading a_w = 1/4 gives 1/4 | true, separates the two readings | none |
| Lean `AdelicHeightInequality`, infinite place | n_w = 1/2, norm √2, k = 1 | README: √2 ≤ 2^(a_w) iff a_w ≥ 1/2; Lean: √2^(1/2) ≤ 2^(β_w) iff β_w ≥ 1/4 = n_w·a_w | same condition; norm 0 gives 0 ≤ on both sides | none |
| Lean `AdelicHeightInequality`, finite place and conclusion | `normAbs` = \|·\|_v^(n_v) | README \|y\|_v ≤ 2^(n·a_v) iff `normAbs` ≤ 2^(k·β_v); conclusion Σ β_v = Σ n_v·a_v ≥ 0 | README and Lean agree; `s` must hold every `Sum.inr w` | none |
| Lean binders | elaborated type | `{K} [Field K] [NumberField K] {X} [DecidableEq X] H S T : Prop`, all in its own signature; body real, no `sorry` | no section binder lost | none |
| 11.4, locator sentence | OAI26lib `Anchor.height` (line 31–39 of its extraction) | source: mass of `(k v).tariff ht` ≤ n·b_v, `0 ≤ Σ v.weight * b v`, s contains every infinite place; README: same shape, error by ‖·‖_v | sentence true: condition corresponds, measures differ | none |
| 8.3 (cited by 11.4; in the sample) | ACT Theorem A.1 (1)–(2), page 6 of the file | source: additive on products, λ·log\|c\|_v on scalars, restrictions do not increase; README rules of a flexible price | locator holds | none |
| Dependencies line 822, added sentence | 11.4's needs line | "11.4 uses 2.1, 8.3 and 11.1" against "*Needs:* 2.1, 8.3, 11.1" | equal | none |
| Consumers line 908 | ArithmeticTensorProductFormulaPartIII needs lines | PartIII cites ArithmeticTensorPrices §2.1 (5.3), §§8.3, 11.1 and 11.4 (4.3); the line also names 9.2 | true as a usage line | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from the tree of main at `d6212b7` | upward edge real, older than this change | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 | only its own 2.1, 8.3, 11.1 (no other roadmap) | in this README | yes: the inequality for algebraic integers, flexible prices with value −∞ at 0, the two predicates | none |

- Record kept: 12 layers at the merge base, none removed or retitled; one heading added (11.4, after 11.3 and before the layer's Examples); no old line changed except line 822, which grows by one sentence at its end.
- Source locators opened: 2 (OAI26lib, HeckeWeil/T/Exact/Anchor.lean, read whole; ACT Theorem A.1). Library and roadmap declarations opened: `HeightInequality`, `HasArchObstruction`, `archNorm`, `arch`, `IsFlexiblePrice` in `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean`.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and no other message; no `set_option`; the added declaration is a definition with a real body, so the one-tactic probe has nothing to try.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#520) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 83 roadmaps, 326 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`.
- Fingerprints: 13 transitions; Layer 11 strengthened (it gains 11.4), 11.1–11.3 and their numbered steps editorial, changed only through the Dependencies paragraph: read at the merge base and at the head, their statements are identical. No file changes outside the four folders and the record file.
- Overlaps: #5447, #7134 and #7654 merge cleanly with this head; #7719 conflicts with it in this README, and the description states the order (#7719 first). No cited id is dropped, no added id is shared.
- Pull request's text: read against this head; no sentence about this folder is contradicted and no change is left unstated. Filed text: none found.
- Downstream use: not repeated (a review of a change); the statement 11.4 exists for, ArithmeticTensorProductFormulaPartIII 4.3(i), cites §§8.3, 11.1 and 11.4, each of which states what it uses.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII (4.1, 4.3, 5.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites.

Source independence: changed passages only. 2 passages compared with 1 source (the definition and the locator sentence of 11.4 against the docstring and fields of `Anchor` in OAI26lib), none shared. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra: transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings. Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 11.4 is the height condition of anchors in ArithmeticTensorProductFormulaPartIII. This rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 11.4 is the `height` field of its `Anchor` (HeckeWeil/T/Exact/Anchor.lean). Field: number theory. CBirkbeck matches no cited author (OpenAI, Banaszczyk, Weil, Cassels).

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passages do not depend on them.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836 (R01). This change adds no such citation and, as a supplier addition, cannot remove one. Whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 11.4 has no refereed source. Its counterpart in OAI26lib, the field `height` of `Anchor`, has the same shape with another error measure, which 11.4 states; decision 1 is applied on that reading.
