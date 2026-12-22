# Review of ArithmeticTensorPrices (pull request #7719 at d367250)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `c3f1592`. The text of this folder is the one the previous review read. I recomputed the laws, routes and Checks of the added 8.6 and 8.7 and found no error in the mathematics. One finding remains, on the direction of supply: ArithmeticTensorPrices is on main and takes SpectralPointsOfPlacedTensors, which is not on main, as a supplier, and 8.6 adds a citation of it. No text change is asked for it: it closes when that supplier merges. There are three small corrections and one format note, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; the new 8.6 adds a citation of it.

A reader of main who follows the needs of 8.6 cannot open the sections it cites, and a roadmap on main may consume only the libraries and roadmaps on main. The needs line of 8.6 (line 621) reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3". No folder of that name exists on main (at 79842ea) or at this head; it is only in open pull request #6836. There, §1.1 (grouping, with padding) and §1.3 (placed tensors and their grouped tensors) do state what 8.6 uses. The dependency check reports the same upward edge, at README lines 293, 324, 332, 345, 366 and 374, which main already had. The README names that roadmap on 51 lines at the merge base and on 52 here.

The smallest repair changes no text: this pull request merges after #6836, as the description's merge order already says. Removing the citation from 8.6 alone would leave the edge, since Layers 3–12 of main's README rest on that roadmap.

## C01 — 8.6 gives no locator, although ACT has one, so the Conventions sentence "Elsewhere ATG or ACT locates a statement" is untrue of it.

Line 28 lists the sections that cite no published source and says that ATG or ACT locates every other statement. 8.6 and 8.7 are not on the list, and neither cites ATG or ACT. For 8.6 there is a locator in the form 8.3, 8.4 and 9.2 already use: ACT Theorem A.1 (2) (p. 6). It gives the functional at an archimedean place on the plane, with the value λ·log|c| at a scalar, the direct-sum rule soft_(W(S)+λ/2), and the bound for moving a leg.

One sentence in 8.6 would do: "Locator: ACT Theorem A.1 (2) (p. 6), the functional at an archimedean place on the plane; the form for every set of sites and width function is stated here." For 8.7 I found no such statement in ACT, only an expansion at large width inside the text on p. 28, so its own sentence "No published source is cited" is right. Line 28 is old text that a supplier addition leaves alone; its list can take 8.7 at the roadmap's next revision.

## C02 — The empty-family Check of 8.7 calls w·log₂ v undefined at v = 0, where the Conventions give it the value −∞.

The Conventions ("Values in ℝ ∪ {−∞}") set log₂ 0 = −∞. In that notation w·log₂ v is −∞ for I = ∅, which is the supremum, so the Check (line 643) suggests a failure of (b) that does not occur. Nonemptiness is needed for v > 0 and for a real-valued logarithm. "The real expression w·log₂ v is undefined there" would be true, and it is how 7.4 of ArithmeticTensorProductFormula puts it.

## C03 — The description says that the pull request changes no file outside the new roadmap's folder, but it changes three.

A pull request that adds a roadmap may touch other folders only to add sections its suppliers lack, and those sections are reviewed too, so a reader who trusts the count of 0 would not look for them. The three files are the README of ArithmeticTensorPrices, and the README and `Suggested.lean` of MeanWidthAndCauchyFormulas. The paragraph "Supplier additions" of the same description names them correctly, so the two sentences disagree. "Outside the new folder, only the supplier additions named above change (three files)" would be right.

## N01 — The README's lists do not record the new sections.

- The downstream consumers (line 925) do not name ArithmeticTensorProductFormula, which uses 8.6 and 8.7 among other sections.
- The Dependencies of Layer 8 stop at 8.5.
- The contract for SpectralPointsOfPlacedTensors 1.1 does not mention 8.6.
- The Mathlib list lacks the five lemmas 8.7 cites.
- The OAI26lib reference lacks the folder lean/OAI/NumberTheory/HeckeWeil.

A sentence or entry at the end of each list would do.

## Previous findings

- R01 (the upward edge to SpectralPointsOfPlacedTensors): not repaired; line 621 is unchanged and the supplier is still not on main. It is R01 above.
- C01 (no locator in 8.6): not repaired; it is C01 above.
- C02 ("undefined" in the empty-family Check of 8.7): not repaired; line 643 is unchanged. It is C02 above.
- C03 (the description did not name the added sections): repaired; it now reads "`TauCetiRoadmap/ArithmeticTensorPrices` (§§8.6 and 8.7)".
- N01 (the lists): not repaired; it is N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6, laws and Check "ℓ² size" | ℝ, λ = 1, W = 0, (3, 4) as (3, 0), (0, 4) | soft_(1/2)(log₂3, log₂4) = 2.321928 = log₂5; width 0 gives log₂4 = 2 | holds | none |
| 8.6, Check "width is forced" | ℝ, one site, swap, H = (1/√2)[[1,1],[1,−1]] | F(e₁+e₂) = F(√2·e₁) = p + λ/2; soft_(λ/2)(p, p) = p + λ/2; width 0 gives p | holds | none |
| 8.6, wire route for moving a leg | λ = 2, W = 1, q = 3 | E_ab: 2·log₂3 = 3.169925; plus λ·log₂√3: 4.754888 = (W+λ)·log₂3; law asks 1.584963 | holds; the move is a law of its own | none |
| 8.6, contraction norm | ℝ usual, q = 2; ℝ with \|·\|^(1/2); 𝔽₂ trivial | 2/√2 = √2; integer search over diagonal entries −5…5 gives 1 ≤ √2; 𝔽₂: E₀₀ gives 1, I₂ gives 0 | holds | none |
| 8.6, \|·\|^λ | ℝ, λ = 2, 1 + 1 | 4 > 1 + 1 | not an absolute value, as stated | none |
| 8.6, non-example | e₁, e₂ at one site | entry size of the sum 0; law asks soft_(λ/2)(0, 0) = λ/2 | holds | none |
| 8.6, degenerate cases | q = 1; a = b; empty block family | raise ≤ W·0 = 0; W({a}) = 0; F(0) = −∞ = soft of the empty family | holds | none |
| 8.7(a) | q = (½, ½), c = (0, 2); q = (¼, ¾, 0), c(w) = (3+1/w, −1−1/w, 100) | 1.034630, 1.003466, 1.000347 → 1; 0.0701, 0.00555, 5.4e−5, 5.4e−7 → 0 | holds, also with a zero weight | none |
| 8.7(a), Check without weights | w = 100, 1000 | 101.003466 ≥ 100; 1001.000347 ≥ 1000 | diverges, as stated | none |
| 8.7(b), Check "Countable" | c_i = −i, w = 1 | v = 2, sup 1; {0,…,9}: log₂(2 − 2⁻⁹) = 0.998590 | holds | none |
| 8.7, Check "The empty family" | I = ∅, w = 1 | sup = −∞; Conventions give 1·log₂0 = −∞; Mathlib real logarithm gives 0 | (b) holds; the word "undefined" does not fit | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | SpectralPointsOfPlacedTensors §1.1 | at its open head ccb2323; not on main | yes: grouping along a map, padding as the injective case | R01 |
| 8.6 | SpectralPointsOfPlacedTensors §1.3 | at its open head ccb2323; not on main | yes: placed tensors, one format, products, T_x padded to a finite S | R01 |

- Change: 37 lines added, none removed; 8.6 and 8.7 stand after 8.5, at the end of Layer 8; no fingerprint of an old unit changes; `Suggested.lean` is unchanged.
- Locators read: ACT Section A1 and Theorem A.1 (pp. 5–7) and p. 28; OAI26lib HeckeWeil/T/Defs.lean `Tariff`, `Price` (lines 33–127), T/Volume/Gibbs.lean `expansion` (line 90), Prism/Ghz.lean `ghz_hasSum` (line 42).
- Seeded sample: 8.6 in full; 8.3 and 8.4, which it rests on, against ACT pp. 5–6. The other 12 sampled targets lie in untouched, unaffected text.
- Library: `convexOn_exp`, `ConvexOn.map_sum_le`, `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le` and `isLUB_hasSum` elaborated with `#check` at the pin; each has the form 8.7 uses.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else. Dependency check: one upward edge (R01). Section check: 0 findings. All other automatic checks pass, except the one set aside below.
- Downstream use: ArithmeticTensorProductFormula 2.5(e), 5 clauses: archimedean local prices with their laws → 8.6; soft_w → 8.1; width function → 8.4; placed and grouped tensors → SpectralPointsOfPlacedTensors §§1.1, 1.3; absolute value → Mathlib `AbsoluteValue`.
- Downstream use: ArithmeticTensorProductFormula 7.4(m), first two statements, 2 clauses: limit at large width → 8.7(a); countable supremum → 8.7(b), both read at c/ln 2.
- Filed text: none found.

Overlap check: searched the open roadmaps and main for archimedean local prices and for soft maxima at large width or over countable families, and read the matching passages of ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic, with SpectralPointsOfPlacedTensors 1.1 and 1.3; the previous review read RankTestsAndBlockApproximation, GaussianModelsFromPlanarPricesPartII, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank and GlobalFields. No second owner found: 8.6 and 8.7 are owned here. PlanarPricesInPositiveCharacteristic adds 9.4 to this roadmap, a different id.

Source independence: changed passages only. 6 passages (the definition, remark and Checks of 8.6; the statements, routes and Checks of 8.7) compared with 2 sources, ACT and OAI26lib; a scan for shared runs of six words, ATG included, found only a standard phrase for the Euclidean norm of the entries and a run of formula letters. Largest share in the changed passages: OAI26lib, 2 of 2 locators. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), and 8.6 is the archimedean case of ACT Theorem A.1 (2). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 8.6 is its HeckeWeil/T/Defs.lean `Price` with the archimedean flag, and 8.7 is Gibbs.lean `Prob.expansion` and Ghz.lean `ghz_hasSum`. Field: mathematics. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.

Automatic checks set aside as false positives: the rule against changes outside the reviewed folder, when run under this roadmap's name, flags the three files of ArithmeticTensorProductFormula. That is the roadmap this pull request adds as its own, and it has a review of its own.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 51 lines, and 8.6 (line 621) adds one more. The description's merge order puts that supplier first; whether to hold this pull request for it is yours to decide.
