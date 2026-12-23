# Review of ArithmeticTensorPrices (pull request #8033 at 20ddbb3)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 22 changed lines since `b7ac6c7`. The head is the one the previous review read, so I recomputed the added 3.6 (sums, shifts, Gaussian coefficients, transitivity and far terms for P-closeness) from 3.1, clause by clause, with its route and its three Checks, and compared it with the OAI file it names: it is sound and covers the use ArithmeticTensorProductFormulaPartIV 2.1 makes of it. One finding remains, in text the change does not touch: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; its repair is the merge order, not an edit. One small correction and two format notes, none blocking. The merge order and the ground for the scope are left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite, since a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 354), 4.2 (line 367) and 5.1 (line 396), and in the Dependencies of Layers 3 and 4 (lines 346 and 388). The tree of main (`9491941`) has no folder of that name; the roadmap is open as #6836. The added 3.6 needs only 3.1 and Mathlib, so the change adds no such edge: it is there at the merge base and at this head alike.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, which the merge order in the description already provides for (#6836 before #8033). I do not ask for the citations to be rewritten: Layers 3–12 use that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — The Conventions' list of sections that cite no published source does not name 3.6, so the sentence after it now says that ATG or ACT locates 3.6.

Line 28 reads "1.1–1.4, 3.1–3.3, 5.1–5.3, 6.1–6.2, 7.1, 7.3, 10.1, 11.1–11.3 and 12.1–12.3 cite no published source" and goes on "Elsewhere ATG or ACT locates a statement". The added 3.6 cites neither; it says itself that no published source is cited. A reader who trusts the Conventions looks for a locator that is not there. "3.1–3.3, 3.6" in line 28 would be right. A supplier addition may not change that line, so the correction belongs to the roadmap's next revision of its own text.

## N01 — The locator in 3.6 shortens the path of the OAI file, and the References entry for OAI26lib does not list its folder.

3.6 writes "HeckeWeil/Flats/Near.lean"; the other OAI locators of the README give the path from `lean/` (as in 3.1), and the References entry lists folders under Transcendence, ExtendedRiemannHypothesis and ABC only. "lean/OAI/NumberTheory/HeckeWeil/Flats/Near.lean" in 3.6 would let a reader find the file at once.

## N02 — The downstream consumers do not name ArithmeticTensorProductFormulaPartIV, for which 3.6 is added.

A sentence at the end of that list could name it and the sections it cites (1.3, 3.1, 3.6, 6.1 and 6.2); the rules for a supplier addition allow a sentence there.

## Previous findings

The previous review read this same head.

- R01 is not repaired: "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 396) and the five other lines stand, and SpectralPointsOfPlacedTensors is still absent from main (`9491941`). Raised again as R01.
- C01, N01 and N02 stand as they were (line 28, the locator of 3.6, the consumers' list); raised again under the same numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.6(a) sums | I = ∅; \|I\| = 1; three copies of 1/4, P = 2 | ∅: 0 − 0 = 0, clog 2 0 = 0. \|I\| = 1: clog = 0, P′ ≤ P. Three: error 3/4 ≤ 3·2^(−2) ≤ 2^0; not 1-close (3/4 > 1/2; g ≠ 0 gives ≥ 5/4) | true; loss 2 = ⌈log₂ 3⌉ sharp | none |
| 3.6(b) shifts | x = 17/4, y = 0, P = 2, i = 2, P′ = 0; i = −2, x = 4, P = 2, P′ = 0 | 17 = 2^0·17, e = 0. 2^(−2)·4 = 1 = 2^0·1. Without \|i\|: x = 3, P = 0, i = −2, P′ = 2: 3/4 − 4g never ≤ 1/4 | true; \|i\| needed | none |
| 3.6(c) Gaussian coefficients | a = 1 + i, x = 1/2, y = 0, P = 1 | k = 1, P′ = 0: \|(1+i)/2\| = 0.707 ≤ 1. At P′ = 1: 0.707 > 1/2, and g ≠ 0 gives ≥ 2 − 0.707 | true; loss k needed | none |
| 3.6(d) transitivity | P = Q = 1, R = 0; R = 1 on 0, 1/2, 1 | 2^(−1) + 2^(−1) = 1 = 2^0; 2^P g + 2^Q g′ multiple of 2^R. R = 1: Re(−1 − 2g) odd, modulus ≥ 1 > 1/2 | true; strictness needed | none |
| 3.6(e) far terms | a = 2, m = 1, P′ = 1; i = −2, 2, −1 | i = −2: 1/2 ≤ 1/2. i = 2: 8 = 2·4. i = −1 (outside): 1 is not 1-close to 0 | true; hypothesis needed | none |
| 3.6 Checks | as written | 1/4 ≤ 2^(−2); 3/4 > 1/4 and 4 − 3/4 = 13/4; ⌈log₂ 3⌉ = 2; −1/2 has modulus 1/2 ≤ 2^(−1); 1 = 2g + e forces \|e\| ≥ 1 | all three true | none |
| 3.6 route and needs line | `Nat.le_pow_clog` (needs 1 < b; b = 2), `Nat.clog_of_right_le_one` | \|I\|·2^(−P) ≤ 2^(clog − P) ≤ 2^(−P′); P + i ≥ P − \|i\| ≥ P′; 2^(i−P) ≤ 2^(\|i\|−P); 2^(−P) + 2^(−Q) ≤ 2·2^(−R−1) | route complete; needs line lists what it uses | none |
| 3.6 against OAI26lib | HeckeWeil/Flats/Near.lean at 25d68c0 | sum: n + clog 2 (card ι) ≤ m; shift: n + \|i\| ≤ m; mul_coeff: n + k ≤ m; trans: r < min m n; far: n + m ≤ \|i\|; all over ℚ with d ∈ ℤ | same hypotheses; README states the ℤ[i] form over ℂ | none |
| 3.1 (sampled; 3.6 rests on it) | x = 3/4, y = 0, P = 1; real x, y | 3/4 > 1/2, g ≠ 0 gives ≥ 5/4: not 1-close. Re(2^P g + e) = 2^P Re g + Re e, \|Re e\| ≤ \|e\| | definition and third bullet hold | none |
| ArithmeticTensorProductFormulaPartIV 2.1(ii)–(vi) from 3.6 | z = P, ℤ ⊂ ℤ[i] | its hypotheses equal those of (a)–(e); rational conclusion by 3.1's third bullet | 3.6 covers the use | none |
| R01, direction of supply | lines 293, 346, 354, 367, 388, 396 | SpectralPointsOfPlacedTensors absent from main at 9491941, open as #6836 | upward edge real, inherited | R01 |
| Conventions, line 28 | list of sections without a published source | 3.6 cites neither ATG nor ACT and is not listed | sentence out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | no other roadmap (3.1 of this roadmap; Mathlib `GaussianInt`, `Nat.clog`, `Nat.le_pow_clog`) | 3.1 here; the declarations at the pin | yes: the definition of P-closeness; x ≤ 2^(clog 2 x) | none |

- Record kept: 12 layers at the merge base and at this head; one heading added (3.6, after 3.5, before Layer 3's Examples), 22 insertions, no old line changed, no list line added. No other open head that changes this folder (#7654, #7719, #7833) adds a 3.6, and the README at the merge base names no 3.6.
- Source locators opened: 1 (OAI26lib, HeckeWeil/Flats/Near.lean at 25d68c0, in the authors' repository: `Near` and its five rules).
- Library declarations opened at the pin: `Nat.clog`, `Nat.clog_of_right_le_one`, `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `GaussianInt` (Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean). No roadmap on main and no open head states a calculus of P-closeness.
- Cross-roadmap citations resolved: ArithmeticTensorProductFormulaPartIV cites §§3.1 and 3.6 (its 2.1, its Dependencies and its contracts) for what they state.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#521) at README lines [293, 346, 354, 367, 388, 396]`, `depcheck: 86 roadmaps, 343 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean`, unchanged, gives ten `sorry` warnings and nothing else; no `set_option`. The change adds no declaration, so nothing is probed. No file changes outside the pull request's three folders; the added lines hold no HTML and no hidden characters; metadata `math.NT`, `core = true`.
- Fingerprints: no unit of this folder changes fingerprint. Pull request's text: no sentence about this folder is contradicted by the head; it names the folder as a supplier addition. The id RegretMinimizationAndEquilibria §2.3, added by #8020 and by this pull request, belongs to that folder's review.
- Filed text: none found.

Downstream use: not repeated (a review of a change). ArithmeticTensorProductFormulaPartIV 2.1(ii)–(vi), 5 clauses: sums → 3.6(a); shifts → 3.6(b); coefficients → 3.6(c); transitivity → 3.6(d); far terms → 3.6(e); the rational reading → 3.1, third bullet.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank, GlobalFields for the object of the change, a calculus of P-closeness; nothing shared (they use P-closeness through §3.1 only; ArithmeticTensorProductFormulaPartIV cites §3.6).

Source independence: changed passages only; 3 passages compared (the statements, the route and the Checks of 3.6) with 1 source (OAI26lib, Near.lean), none shared: the README states in prose over ℤ[i] what the file states as Lean code over ℚ. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 3.6 is the closeness calculus ArithmeticTensorProductFormulaPartIV 2.1 uses. Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the added 3.6: OAI26lib (openai/math, unrefereed) proves its rational forms (Near.sum, shift, mul_coeff, trans, far). Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passages do not depend on them.
- The seeded sample other than 3.1 (1.1–1.4, 2.1, 2.3, 2.5, 3.5, 5.1, 5.3, 7.1, 9.1, 10.1, 10.2, 12.1) lies in untouched text the change does not affect and was not checked again.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836 (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
- Scope: the added 3.6 has no refereed source; decision 1 was applied because OAI26lib states its rational forms (lean/OAI/NumberTheory/HeckeWeil/Flats/Near.lean).
