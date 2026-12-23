# Review of ArithmeticTensorPrices (pull request #8033 at a9f7484)
**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since the head the previous review read (`20ddbb3`); the one commit since then changes a sentence of ArithmeticTensorProductFormulaPartIV's Summary. The added 3.6 (the calculus of P-closeness) stands as verified, and the sentence changed in the other folder still describes it correctly. The one finding of the previous review remains, in text this pull request does not touch: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; its repair is the merge order, not an edit. One small correction and two format notes are carried, none blocking. The merge order and the ground for the scope are left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite, since a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 354), 4.2 (line 367) and 5.1 (line 396), and in the Dependencies of Layers 3 and 4 (lines 346 and 388). The tree of main (`b2e227f`) has no folder of that name; the roadmap is open as #6836. The added 3.6 needs only 3.1 and Mathlib, so the change adds no such edge: it is there at the merge base (`b7ac6c7`) and at this head alike.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, which the merge order in the description already provides for (#6836 before #8033). I do not ask for the citations to be rewritten: Layers 3–12 use that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — The Conventions' list of sections that cite no published source does not name 3.6, so the sentence after it says that ATG or ACT locates 3.6.

Line 28 reads "1.1–1.4, 3.1–3.3, 5.1–5.3, 6.1–6.2, 7.1, 7.3, 10.1, 11.1–11.3 and 12.1–12.3 cite no published source" and goes on "Elsewhere ATG or ACT locates a statement". The added 3.6 cites neither; it says itself that no published source is cited. "3.1–3.3, 3.6" in line 28 would be right. A supplier addition may not change that line, so the correction belongs to the roadmap's next revision of its own text.

## N01 — The locator in 3.6 shortens the path of the OAI file, and the References entry for OAI26lib does not list its folder.

3.6 (line 328) writes "HeckeWeil/Flats/Near.lean"; the other OAI locators of the README give the path from `lean/`. "lean/OAI/NumberTheory/HeckeWeil/Flats/Near.lean" would let a reader find the file at once.

## N02 — The downstream consumers do not name ArithmeticTensorProductFormulaPartIV, for which 3.6 is added.

A sentence at the end of that list could name it and the sections it cites (1.3, 3.1, 3.6, 6.1 and 6.2); the rules for a supplier addition allow a sentence there.

## Previous findings

- R01 — not repaired: "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 396) and the five other lines stand; SpectralPointsOfPlacedTensors is still absent from main (`b2e227f`). Raised again as R01.
- C01 — not repaired: line 28 still lists "3.1–3.3" without 3.6. Raised again as C01.
- N01 — not repaired: line 328 still reads "HeckeWeil/Flats/Near.lean". Raised again as N01.
- N02 — not repaired: the consumers' list does not name ArithmeticTensorProductFormulaPartIV. Raised again as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.6(a) sums (cited by the changed Summary sentence of ArithmeticTensorProductFormulaPartIV) | two copies of 1/2, P = 1, P′ = 0; same at P′ = 1 | each 1/2 ≤ 2^(−1); ⌈log₂ 2⌉ = 1, P′ = 0: 1 = 2^0·1 + 0. At P′ = 1: 1 = 2g + e forces \|e\| ≥ 1 > 1/2 | true; loss 1 needed | none |
| 3.6(b), (c) shifts and products, as that sentence names them | x = 1/2, y = 0, P = 1: i = −1, P′ = 0; a = 2, k = 1, P′ = 0 and P′ = 1 | (b): 1/4 ≤ 2^0. (c): 2·(1/2) = 1 = 2^0·1 + 0; at P′ = 1, \|1 − 2g\| ≥ 1 > 1/2 | true; loss k needed in (c) | none |
| R01, direction of supply | lines 293, 346, 354, 367, 388, 396 | SpectralPointsOfPlacedTensors absent from main at b2e227f, open as #6836 | upward edge real, inherited | R01 |
| Conventions, line 28 | list of sections without a published source | 3.6 cites neither ATG nor ACT and is not listed | sentence out of date | C01 |

The rows of the previous review, of `20ddbb3`, for 3.6(a)–(e), its Checks, its route, its comparison with OAI26lib, and 3.1 stand as they are: the folder's text is byte for byte the same.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | no other roadmap (3.1 of this roadmap; Mathlib `GaussianInt`, `Nat.clog`, `Nat.le_pow_clog`) | 3.1 here; the declarations at the pin | yes: the definition of P-closeness; x ≤ 2^(clog 2 x) | none |

- Change since `20ddbb3`: 0 lines in this folder; outside it, one sentence of ArithmeticTensorProductFormulaPartIV's Summary ("rests on five roadmaps" → "rests mainly on five roadmaps"), whose clause on this roadmap ("P-closeness of complex numbers with its calculus of sums, shifts and products") agrees with 3.1 and 3.6(a)–(c).
- Record kept: 12 layers at the merge base (`b7ac6c7`) and at this head; 22 insertions against main, one heading added (3.6), no old line changed.
- Cross-roadmap citations resolved: ArithmeticTensorProductFormulaPartIV cites §§3.1, 3.6, 1.3, 6.1 and 6.2 of this roadmap (its 2.1, 2.2, 10.4, Dependencies and contracts); each section exists at this head.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#521) at README lines [293, 346, 354, 367, 388, 396]`, `depcheck: 86 roadmaps, 343 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean`, unchanged, gives ten `sorry` warnings and nothing else; no `set_option`. No file changes outside the pull request's three folders; metadata `math.NT`, `core = true`.
- Fingerprints: no unit of this folder changes fingerprint. Pull request's text: no sentence about this folder is contradicted by the head; it names the folder as a supplier addition and lists #6836 before this pull request. The overlap facts are as before: five other open pull requests change this folder and merge cleanly with this one, in the order the description states; RegretMinimizationAndEquilibria §2.3, added by #8020 and by this pull request, belongs to that folder's review.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank, GlobalFields for the object of the change, a calculus of P-closeness; nothing shared (as in the previous review; no change since bears on it).

Source independence: changed passages only; no passage of this folder changed since `20ddbb3`, where 3 passages of 3.6 were compared with 1 source (OAI26lib, Near.lean), none shared. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 3.6 is the closeness calculus ArithmeticTensorProductFormulaPartIV 2.1 uses. Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the added 3.6: OAI26lib (openai/math, unrefereed) proves its rational forms (Near.sum, shift, mul_coeff, trans, far). Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passages do not depend on them.
- The seeded sample (1.3, 1.5, 2.3, 2.4, 3.5, 4.2, 5.2, 7.2, 7.3, 8.2, 8.4, 9.3, 10.1, 10.2, 11.2) lies in untouched text the change does not affect and was not checked again.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836 (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 3.6 has no refereed source; decision 1 was applied because OAI26lib states its rational forms (lean/OAI/NumberTheory/HeckeWeil/Flats/Near.lean).
