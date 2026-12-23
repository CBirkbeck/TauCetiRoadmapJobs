# Review of ArithmeticTensorPrices (pull request #8033 at 20ddbb3)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 22 changed lines since `b7ac6c7`. I recomputed the added 3.6 (sums, shifts, Gaussian coefficients, transitivity and far terms for P-closeness) clause by clause, with its route and its three Checks, against 3.1 and against the OAI files it points to. It is sound, and it covers the use ArithmeticTensorProductFormulaPartIV 2.1 makes of it. One finding remains, and it is not in the added text: the roadmap is on main and still names SpectralPointsOfPlacedTensors, which is not on main, as a supplier. The repair is the merge order, not an edit. There is one small correction and there are two format notes, none of them blocking. The merge order and the ground for the scope are left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite. A roadmap on main may consume only Mathlib, Tau Ceti and other roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 354), 4.2 (line 367) and 5.1 (line 396), for instance "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." in 5.1. It is also cited in the Dependencies of Layers 3 and 4 (lines 346, 388). No folder of that name is in the tree of main (`1707d8f`); the roadmap is open as #6836. The added 3.6 needs only 3.1 and Mathlib, so the change adds no such edge. The edge is inherited: it is there at the merge base and at this head alike.

The smallest repair changes no text of this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main. The merge order in the description already provides for that (#6836 before #8033). I do not ask for the citations to be rewritten. The Conventions and Layers 3–12 use that roadmap's placed tensors, restriction calculus, prices and crossing tensor, so moving them down would plan them a second time. A supplier addition may not alter the old lines anyway.

## C01 — The Conventions' list of the sections that cite no published source does not name 3.6, and the sentence after it now implies that ATG or ACT locates 3.6.

Line 28 reads "1.1–1.4, 3.1–3.3, 5.1–5.3, 6.1–6.2, 7.1, 7.3, 10.1, 11.1–11.3 and 12.1–12.3 cite no published source". It goes on: "Elsewhere ATG or ACT locates a statement". The added 3.6 cites neither ATG nor ACT; it says itself that no published source is cited, and gives OAI26lib as context. A reader who trusts the Conventions would look for an ATG or ACT locator that is not there. Writing "3.1–3.3, 3.6" in line 28 would fix it. The rules for a supplier addition do not let this pull request change that line, so the fix belongs to the roadmap's next revision of its own text.

## N01 — The locator in 3.6 shortens the path of the OAI file, and the References entry for OAI26lib does not list its folder.

3.6 writes "HeckeWeil/Flats/Near.lean". The README's other OAI locators give the path from `lean/` (for instance "folder lean/OAI/NumberTheory/Transcendence/Arith" in 1.1), and the References entry lists only folders under Transcendence, ExtendedRiemannHypothesis and ABC. Writing "lean/OAI/NumberTheory/HeckeWeil/Flats/Near.lean" in 3.6 would let a reader find the file at once.

## N02 — The downstream consumers do not name ArithmeticTensorProductFormulaPartIV, the roadmap 3.6 is written for.

A sentence at the end of that list could name it and the sections it cites (1.3(a), 3.1, 3.6, 6.1 and 6.2). That would record why 3.6 is here, and the rules for a supplier addition allow a sentence there.

## Previous findings

The previous review read pull request #7833 (head 23a8442), which also revises this folder.

- R01 is not repaired. SpectralPointsOfPlacedTensors is still absent from main (`1707d8f`). The needs lines and Dependencies that cite it stand, now at lines 293, 346, 354, 367, 388 and 396 (moved down by the 22 added lines). See R01 above.
- N01 does not apply at this head. It asked line 28 to name 11.4, which #7833 adds and this head lacks. Line 28 reads as it does at the merge base. Its point comes back for 3.6 as C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.6(a) sums | I = ∅; \|I\| = 1; \|I\| = 3, P = 2, x_i = 1/4, y_i = 0 | ∅: 0 vs 0, clog 0 = 0. \|I\| = 1: clog 1 = 0, monotonicity. \|I\| = 3: P′ = 0, \|3/4\| ≤ 1; not 1-close (3/4 > 1/2, else ≥ 5/4) | true; loss ⌈log₂ 3⌉ = 2 sharp here | none |
| 3.6(b) shifts | x = 17/4, P = 2, i = 2, P′ = 0; signed variant x = 3, P = 0, i = −2, P′ = 2 | 17/4 = 4·1 + 1/4; 4·17/4 = 17 = 1·17, so 0-close. Variant: 3/4 = 4g + e with \|e\| ≤ 1/4 has no solution | true; \|i\| needed, signed i fails | none |
| 3.6(c) Gaussian coefficients | a = 1 + i, x = 1/2, y = 0, P = 1 | k = 1, P′ = 0: \|(1 + i)/2\| ≈ 0.707 ≤ 1. With k = 0, P′ = 1: 0.707 > 1/2, and g ≠ 0 gives ≥ 1.29 | true; bound \|a\| ≤ 2^k needed | none |
| 3.6(d) transitivity | P = Q = 1, R = 0; R = 1 (its Check) | 2^(−1) + 2^(−1) = 1 = 2^0. For 0, 1/2, 1: \|−1 − 2g\| ≥ 1 > 1/2 | true; strict R < min(P, Q) needed | none |
| 3.6(e) far terms | m = 1, a = 2, P′ = 1, i ∈ {−2, 2, −1} | i = −2: 1/2 ≤ 1/2. i = 2: 8 = 2·4. i = −1 (outside the hypothesis): 1, odd real part, not 1-close | true; hypothesis needed | none |
| 3.6 Checks | as written | 1/4 ≤ 2^(−2); 3/4 against g ≠ 0: ≥ 13/4; ⌈log₂ 3⌉ = 2 (2 < 3 ≤ 4); 1/2 ≤ 1/2; 1 is not 1-close | all three true | none |
| 3.6 route and needs line | `Nat.le_pow_clog` (1 < b), `Nat.clog_of_right_le_one` | \|I\|·2^(−P) ≤ 2^(clog − P) ≤ 2^(−P′); P + i ≥ P − \|i\| ≥ P′; clog b n = 0 for n ≤ 1 | route complete; the needs line lists what it uses | none |
| 3.6 against OAI26lib | Near.lean at 25d68c0; Tropical/Simulation.lean at d8a83e9 | Near.sum n + clog ≤ m; shift n + \|i\| ≤ m; mul_coeff n + k ≤ m; trans r < min; far n + m ≤ \|i\|; Close over ℂ with Gaussian a | same hypotheses; README gives the ℤ[i] form | none |
| 3.1 (sample; 3.6 rests on it) | P = 1, x = 3/4, y = 0; real case | 3/4 > 1/2, and g ≠ 0 gives ≥ 5/4, so not 1-close. Re(2^P g + e) = 2^P Re g + Re e, \|Re e\| ≤ \|e\| | definition and third bullet hold; agree with OAI Near and Close | none |
| ArithmeticTensorProductFormulaPartIV 2.1(ii)–(vi) from 3.6(a)–(e) | z = P, ℤ ⊂ ℤ[i] | hypotheses z′ + ⌈log₂\|I\|⌉ ≤ z, z′ + \|i\| ≤ z, z′ + k ≤ z, r < min(m, n), \|i\| ≥ n + m equal those of (a)–(e) | 3.6 covers the use, read back through 3.1's third bullet | none |
| R01, direction of supply | lines 293, 346, 354, 367, 388, 396 | SpectralPointsOfPlacedTensors absent from main at 1707d8f, open as #6836; 3.6 cites only 3.1 and Mathlib | upward edge real, inherited | R01 |
| Conventions, line 28 | the list of sections with no published source | 3.6 cites neither ATG nor ACT and is not in the list | sentence out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | no other roadmap (3.1 of this roadmap; Mathlib `GaussianInt`, `Nat.clog`, `Nat.le_pow_clog`) | 3.1 here; the Mathlib declarations at the pin | yes: the definition of P-closeness; clog with x ≤ 2^(clog 2 x) for base 2 | none |

- Record kept: 12 layers at the merge base and at this head, none removed or retitled. One heading is added (3.6, after 3.5 and before Layer 3's Examples); 22 insertions, no old line changed. 3.6 is named nowhere in the README at the merge base, and no other open head that changes this folder (#7654, #7719, #7833) adds a 3.6.
- Source locators opened: 3 OAI26lib files: HeckeWeil/Flats/Near.lean at 25d68c0 (read whole), Transcendence/Tensor/Tropical/Simulation.lean at d8a83e9 (`Close` and its lemmas) and Transcendence/Tensor/Robust/Spec.lean (3.1's pointer).
- Library declarations opened at the pin: Mathlib `Nat.clog`, `Nat.clog_of_right_le_one` and `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), and `GaussianInt` (Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean). The pinned Tau Ceti has no P-closeness.
- Cross-roadmap citations resolved: ArithmeticTensorProductFormulaPartIV 2.1 and its contract bullet cite §§3.1 and 3.6 for what they state. No roadmap on main and no open head states a closeness calculus.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#521) at README lines [293, 346, 354, 367, 388, 396]`, `depcheck: 85 roadmaps, 338 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` is unchanged and gives ten `sorry` warnings and nothing else; no `set_option`. The change adds no declaration, so there is nothing to probe. No file changes outside this pull request's three folders. The added lines hold no hidden characters and no HTML. The metadata is `math.NT` with `core = true`.
- Fingerprints: no unit of this folder changes fingerprint, so no record file is needed. Pull request's text: read against this head; no sentence about this folder is contradicted and no change is left unstated. The shared id in the overlap report, RegretMinimizationAndEquilibria §2.3 (#8020 and #8033), belongs to another folder of this pull request and is left to that folder's review.
- Filed text: none found.

Downstream use: not repeated (a review of a change). ArithmeticTensorProductFormulaPartIV 2.1(ii)–(vi), 5 clauses: sums → 3.6(a); shifts → 3.6(b); integer coefficients → 3.6(c); transitivity → 3.6(d); far terms → 3.6(e); the reading back for rationals → 3.1, third bullet.

Overlap check: for the object of the change, a calculus of P-closeness, I searched ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank and GlobalFields. Nothing is shared: ArithmeticTensorPricesPartII uses P-closeness through §3.1 only, and ArithmeticTensorProductFormulaPartIV, in this pull request, cites §3.6 for its rational closeness.

Source independence: changed passages only. 3 passages compared (the statements (a)–(e), the route and the Checks of 3.6) with 1 source (OAI26lib: Near.lean and Tropical/Simulation.lean), none shared. The README states in prose, over ℤ[i], what those files state as Lean code over ℚ and ℂ. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors over valuation rings); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 3.6 is the closeness calculus ArithmeticTensorProductFormulaPartIV 2.1 uses. Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the added 3.6: OAI26lib (openai/math, unrefereed) proves its rational forms (Near.sum, shift, mul_coeff, trans, far) and the complex sum, transitivity and product rules (Tropical `Close`). Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passages do not depend on them.
- Not checked: the seeded sample other than 3.1 (1.1, 1.3, 2.5, 5.2, 5.3, 7.1, 7.2, 8.4, 10.1, 11.1–11.3, 12.1, 12.2). It lies in untouched text that the change does not affect.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836 (R01). This change adds no such citation and, as a supplier addition, cannot remove one. Whether to hold this pull request until #6836 merges is for you to decide.
- Scope: the added 3.6 has no refereed source. I applied decision 1 because OAI26lib states its rational forms (HeckeWeil/Flats/Near.lean) and the complex sum, transitivity and product rules (Tensor/Tropical/Simulation.lean).
