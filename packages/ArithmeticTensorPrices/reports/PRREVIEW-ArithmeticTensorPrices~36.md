# Review of ArithmeticTensorPrices (pull request #8033 at 807a35d)
**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `a9f7484` (0 lines), so the pull request's change to it is still the one added section, 3.6 (the calculus of P-closeness), whose statements were recomputed in the previous review and stand. The one finding of that review remains: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier; its repair is the merge order, not an edit of this folder. One small correction and two format notes are carried over, none blocking. The merge order and the ground for the scope are left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 354), 4.2 (line 367) and 5.1 (line 396), "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1.", and in the Dependencies of Layers 3 and 4 (lines 346 and 388). The tree of main (`290ff31`) has no folder of that name; the roadmap is open as #6836. The added 3.6 needs only 3.1 and Mathlib, so the change adds no such edge: the six lines are the same at the merge base (`b7ac6c7`) and at this head.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, which the merge order in the description already provides for (#6836 before #8033). I do not ask for the citations to be rewritten here: Layers 3–12 use that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — Untouched text: README, Conventions, "Sources" (line 28): the list of sections that cite no published source does not name 3.6, so the next sentence says that ATG or ACT locates 3.6.

Line 28 reads "1.1–1.4, 3.1–3.3, 5.1–5.3, 6.1–6.2, 7.1, 7.3, 10.1, 11.1–11.3 and 12.1–12.3 cite no published source" and goes on "Elsewhere ATG or ACT locates a statement". The added 3.6 cites neither and says so itself. "3.1–3.3, 3.6" would be right. A supplier addition may not change that line, so the correction belongs to the roadmap's next revision of its own text.

## N01 — The locator in 3.6 shortens the path of the OAI file.

3.6 (line 328) writes "HeckeWeil/Flats/Near.lean"; the other OAI locators of this README give the path from `lean/` (3.1 writes "folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust"). The full path from `lean/` would let a reader find the file at once.

## N02 — The downstream consumers do not name ArithmeticTensorProductFormulaPartIV, for which 3.6 is added.

A sentence at the end of that list (line 908 onwards) could name it and the sections it cites (1.3, 3.1, 3.6 and 6.1); the rules for a supplier addition allow a sentence there.

## Previous findings

- R01 — not repaired: "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 396) and the five other lines stand; SpectralPointsOfPlacedTensors is still absent from main (`290ff31`). Raised again as R01.
- C01 — not repaired: line 28 still lists "3.1–3.3" without 3.6. Raised again as C01.
- N01 — not repaired: line 328 still reads "HeckeWeil/Flats/Near.lean". Raised again as N01.
- N02 — not repaired: the consumers' list does not name ArithmeticTensorProductFormulaPartIV. Raised again as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.6(a) sums (cited by ArithmeticTensorProductFormulaPartIV 2.1) | two copies of 1/2 at P = 1, P′ = 0 and P′ = 1; three copies of 1/4 at P = 2, P′ = 0 | 1/2 + 1/2 = 1 = 2^0·1, error 0 ≤ 1; at P′ = 1, \|1 − 2g\| ≥ 1 > 1/2. 3/4: ⌈log₂ 3⌉ = 2, \|3/4\| ≤ 2^0 | true; the loss ⌈log₂\|I\|⌉ is needed | none |
| 3.6(d) transitivity | 0, 1/2, 1 at P = Q = 1; R = 0 and R = 1 | R = 0: 1 = 2^0·1. R = 1: real part of −1 − 2g odd, so \|−1 − 2g\| ≥ 1 > 1/2 | true; strictness needed | none |
| R01, direction of supply | lines 293, 346, 354, 367, 388, 396 | SpectralPointsOfPlacedTensors absent from main at `290ff31`, open as #6836 | upward edge real, inherited | R01 |
| Conventions, line 28 | list of sections without a published source | 3.6 cites neither ATG nor ACT and is not in the list | sentence out of date | C01 |

The diff since `a9f7484` changes no statement; the rows for the other statements (3.6(b), (c), (e), the Checks, the ⌈log₂ n⌉ convention, 3.1) stand as in the previous review, of `a9f7484`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | no other roadmap (3.1 of this roadmap; Mathlib `GaussianInt`, `Nat.clog`, `Nat.le_pow_clog`) | 3.1 at line 235 | yes: the definition of P-closeness | none |

- Change since `a9f7484`: 0 lines in the folder (`git diff --stat a9f7484 HEAD` shows one inserted line, in the README of RegretMinimizationAndEquilibria, which has a review of its own). Change against the merge base `b7ac6c7`: 22 insertions, the section 3.6, no old line changed; 12 layers at both ends.
- Cross-roadmap citations resolved: ArithmeticTensorProductFormulaPartIV cites §§1.3, 3.1, 3.6 and 6.1 of this roadmap (its lines 31, 108, 110, 138, 160, 760); each exists at this head.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#533) at README lines [293, 346, 354, 367, 388, 396]`, `depcheck: 130 roadmaps, 616 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else; no `set_option`. The file is unchanged by the pull request.
- Outside the pull request's three folders nothing changes; metadata `math.NT`, `core = true`. No unit of the folder changes fingerprint.
- Pull request's text: no sentence about this folder is contradicted by the head; it names the folder as a supplier addition ("new sections at the end of a layer") and lists #6836 before this pull request. Seven other open pull requests change this folder (#5447, #6810, #7134, #7654, #7719, #7833, #8262) and merge cleanly with this one; the description gives the order for all but #6810, with which no order is needed. RegretMinimizationAndEquilibria §2.3, added by #8020 and by this pull request, belongs to that folder's review (the second to merge renumbers its addition and its citations).
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank, GlobalFields for the object of the change, a calculus of P-closeness; nothing shared.

Source independence: changed passages only; none changed since `a9f7484`. 3.6 cites no published source and its statements and route are derived from 3.1; its one locator (OAI26lib, Near.lean) names a file whose text was not available to this review, so 0 passages were compared with it. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 3.6 is the closeness calculus ArithmeticTensorProductFormulaPartIV 2.1 uses. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the added 3.6: OAI26lib (openai/math, unrefereed) proves its rational forms (Near.sum, shift, mul_coeff, trans, far). Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- OAI26lib, HeckeWeil/Flats/Near.lean: the text of the library available to this review does not include that file, so the five declaration names in 3.6 were not opened. 3.6 uses it as context only; no statement rests on it.
- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passage does not depend on them.
- The seeded sample (1.2, 1.3, 1.4, 2.1, 2.4, 3.1, 3.5, 5.1, 5.3, 7.1, 7.3, 9.2, 10.2, 11.3, 12.1) lies in text that did not change since `a9f7484` and was not checked again.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836 (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 3.6 has no refereed source; decision 1 was applied because the README says OAI26lib has its rational forms (HeckeWeil/Flats/Near.lean), a file this review could not open.
