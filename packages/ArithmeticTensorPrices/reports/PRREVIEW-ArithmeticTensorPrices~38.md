# Review of ArithmeticTensorPrices (pull request #7833 at 3e76491)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 43 changed lines since `8ad636a`. The added section 11.4, its Lean definition, the sentence added to the Dependencies of Layer 11 and the consumer line were recomputed and are sound. The one finding is not in the text this pull request adds: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier. There is one format note, not blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors at the merge base and at this head alike, among others on the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and in the Dependencies of Layers 3 and 4 (lines 324, 366). The tree of main (`c53e2c5`) has no folder of that name; the roadmap is open as #6836. The added 11.4 needs only 2.1, 8.3 and 11.1 of this roadmap, so the change adds no such edge; it inherits it.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, as its description's merge order already says. Rewriting the citations is not asked: Layers 6–7 are stated on that roadmap's upper price, so moving the notion down would plan it a second time, and a supplier addition may not alter the old lines.

## N01 — Untouched text: two sentences of the Conventions (README lines 28 and 29) do not account for the added 11.4.

Line 28 lists "11.1–11.3 and 12.1–12.3" as the sections of Layers 11–12 that cite no published source and ends "Elsewhere ATG or ACT locates a statement", which does not describe 11.4; line 29 says of the Lean file that it holds the headline statements with their definitions "and nothing else is", while 11.4 says its definition is there for the consuming roadmaps although no headline uses it. 11.4 states both facts at its own place, so nothing there is false. Writing "11.1–11.4" in line 28 and naming the definition of 11.4 as the exception in line 29 would do at the roadmap's next revision of its own text; a supplier addition leaves those lines alone.

## Previous findings

- R01 — not repaired: SpectralPointsOfPlacedTensors is still absent from main (`c53e2c5`) and open as #6836; lines 293, 324, 332, 345, 366, 374 stand. R01 above.
- N01 — not repaired: line 28 still lists "11.1–11.3 and 12.1–12.3". N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4 ⇒ height inequality of 11.1 | Z_w = 0 at infinite w, a_w = log₂‖T‖_w | H(0) = −∞ ≤ n(H(T) − δ); ‖T^⊗n‖_w = ‖T‖_w^n = 2^(n·a_w); Σ_w n_w·a_w = arch(T) | conclusion is Σ_(s₀) n_v·a_v + arch(T) ≥ 0 | none |
| 11.4 ⇒ archimedean obstruction | failure at (α, γ); ℚ(√2): n_w = 1/2, 1/2; ℚ(i): n_w = 1 | s = infinite places, a_w = −α, δ = γ: Σ_w n_w·(−α) = −α | −α ≥ 0 against α > 0 | none |
| 11.4 Check, Z_v = 0 | K = ℚ, T = (2), s = {∞}; s = {∞, 2} | log₂ 2 = 1 ≥ 0; 1 + (−1) = 0 ≥ 0 | holds; equality when s holds every place where the entry is not a unit | none |
| 11.4 Check, infinite rates | ℚ(√2), T = (1, 1) | ‖T‖_w = √2, a_w = 1/2: 2·(1/2)·(1/2) = 1/2 = arch(T); a_w = 1/4 gives 1/4 | separates rate of ‖·‖_w from weighted rate | none |
| `AdelicHeightInequality` against 11.4 | finite v; ℚ(i) complex w, T = (1, 1) | normAbs = \|·\|_v^(n_v): ≤ 2^(k·n_v·a_v); √2^(2/2) ≤ 2^(β_w) iff β_w ≥ 1/2 = n_w·a_w; conclusion Σ β_v | agrees with β_v = n_v·a_v | none |
| Dependencies sentence, line 822 | needs line of 11.4 | "2.1, 8.3, 11.1" on both | equal | none |
| Consumer line 908 | needs lines of ArithmeticTensorProductFormulaPartIII at this head | it cites §§2.1, 8.3, 9.2, 11.1, 11.4; the line names the same five | equal | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from main at `c53e2c5`; open as #6836 | upward edge real, older than this change | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 | no other roadmap: its own 2.1, 8.3, 11.1 | in this README | yes: 2.1 the weights and the inequality for algebraic integers, 8.3 flexible prices, 11.1 the two predicates | none |

- Source locator: OAI26lib, `lean/OAI/NumberTheory/HeckeWeil/T/Exact/Anchor.lean`, field `height` of `Anchor` (OAI26lib line 31 of that file's text): finite set of places containing the infinite ones, error measured by a tariff's mass, conclusion a weighted sum ≥ 0, as 11.4 describes it. The seeded sample falls in no changed passage.
- Record kept: 12 layers at the merge base, none removed or retitled; one heading added (11.4), one Lean declaration added, none removed or restated; old text unchanged but for the sentence appended to line 822.
- Elaboration of `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean`: ten `sorry` warnings, no other message; no `set_option`; the added definition has a real body.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#533) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 130 roadmaps, 616 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD block)`. No supplier gap.
- Fingerprints: 13 transitions, 0 unclassified; Layer 11 strengthened (it gains 11.4); 11.1–11.3 and their numbered steps editorial, changed only through the Dependencies paragraph, their statements identical at the merge base and the head.
- Duplication and overlaps: no other roadmap, open or on main, and neither pinned library states 11.4; #7719 and #8262 conflict with this head in this README and the description states the order for both; no cited id is dropped; nothing changes outside the four folders and the record file; `metadata.toml` has `core = true`.
- Pull request's text: the sentences about this folder (11.4, its Dependencies and consumer lines, "Nothing else in those folders changes", the record's kinds) hold at this head, and SpectralPointsOfPlacedTensors is named as a prerequisite not on main.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII (4.1, 4.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites.

Source independence: changed passages only: 2 passages of 11.4 (the definition, the sentence on the source's error measure) compared with 1 source (OAI26lib), none shared; contents not compared, since no layer is added, removed or reordered.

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
