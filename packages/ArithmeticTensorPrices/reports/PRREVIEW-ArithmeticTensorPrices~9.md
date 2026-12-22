# Review of ArithmeticTensorPrices (pull request #7719 at 901d7f4)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `c3f1592`. I checked the two added sections, 8.6 "Archimedean local prices" and 8.7 "Soft maxima at large width and countable families", in full: the laws, the routes and every Check, with computed values. I also checked the two sections of SpectralPointsOfPlacedTensors that 8.6 cites and the consumer's use of both sections. The mathematics is correct. The one finding concerns the direction of supply: ArithmeticTensorPrices is on main but takes SpectralPointsOfPlacedTensors, which is not on main, as a supplier, and 8.6 adds a citation of it. There are three small corrections (a locator for 8.6, one word in a Check of 8.7, the description) and one format note, none of them blocking. The merge order is left for the human reviewers to decide.

## R01 (P2) — ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; the new 8.6 adds a citation of it.

A reader of main who follows the needs of 8.6 cannot open the sections it cites. A roadmap on main may consume only the libraries and roadmaps on main. The needs line of 8.6 (line 621) reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3". The check of supplier direction at this head reports one upward edge, from ArithmeticTensorPrices (on main) to SpectralPointsOfPlacedTensors, at README lines 293, 324, 332, 345, 366 and 374. I confirmed the edge: `TauCetiRoadmap/SpectralPointsOfPlacedTensors/` exists neither on main, Completed included, nor at this head. It exists only at the head of its open pull request, where §1.1 (grouping, with padding as the injective case) and §1.3 (placed tensors and their grouped tensors) state what 8.6 uses. The README names that roadmap on 51 lines at the merge base and on 52 at this head. 8.7 cites no roadmap.

The smallest repair changes no text: this pull request merges after SpectralPointsOfPlacedTensors reaches main, and the description's merge order already puts it first. Dropping the citation from 8.6 would not remove the edge, because main's README names that roadmap in the Conventions, in Layers 3–12 and in its supplier contracts.

## C01 — 8.6 gives no locator, so the Conventions sentence "Elsewhere ATG or ACT locates a statement" is not true of it, although ACT does locate it.

Line 28 lists the sections that cite no published source and says of all the others that ATG or ACT locates their statement. 8.6 and 8.7 are not on that list, and neither cites ATG or ACT. For 8.6 a locator exists, in a form the README already uses in 8.3, 8.4 and 9.2. ACT Theorem A.1 (2) (p. 6) gives the functional at an archimedean place on the plane, in natural logarithms. Its laws are: the value λ·log|c| at a scalar, additivity on products, the direct-sum rule soft_(W(S)+λ/2), the value (W(S)+λ/2)·log q of D_S(q), and an increase of at most the distance times log q when a leg moves. That is 8.6 for the mean-width diversity, and its value of D_S(q) agrees with the value of E_ab(q) that 8.6 derives. A sentence in 8.6 would do: "Locator: ACT Theorem A.1 (2) (p. 6), the functional at an archimedean place on the plane; the form for every set of sites and width function is stated here." For 8.7, neither ATG nor ACT states (a) or (b) as a result: ACT p. 28 expands a soft sum at large width only inside a proof. There the section's own sentence "No published source is cited" is accurate. The supplier-addition rules keep line 28 as it is, so its list waits for the next revision of the roadmap.

## C02 — The empty-family Check of 8.7 calls w·log₂ v "undefined" at v = 0, but the README's own convention gives it the value −∞.

The Conventions ("Values in ℝ ∪ {−∞}") set log₂ 0 = −∞, so at I = ∅ the expression w·log₂ v is −∞, which is the supremum. The Check at line 643 then reads as if (b) failed for I = ∅ in the README's own notation. Nonemptiness is needed for the conclusion v > 0, and for a real-valued logarithm such as Mathlib's, which is 0 at 0. Writing "The real expression w·log₂ v is undefined there", as the consumer's 7.4 does, makes the sentence true.

## C03 — The description says the pull request adds "new sections at the end of a layer" to ArithmeticTensorPrices but does not name them.

A reviewer of a roadmap on main needs to know which sections a pull request adds, and the title names only the new roadmap. This text would describe the change: "Supplier additions: `TauCetiRoadmap/ArithmeticTensorPrices` (§8.6 Archimedean local prices and §8.7 Soft maxima at large width and countable families, at the end of Layer 8; nothing else in that folder changes)".

## N01 — The README's bookkeeping lists do not record the new sections.

- The downstream consumers (line 925) name only ArithmeticTensorPricesPartII, although ArithmeticTensorProductFormula now uses 8.1–8.7 and 9.1–9.2.
- The contract for SpectralPointsOfPlacedTensors 1.1 (line 996) lists its uses without 8.6.
- The Mathlib list (line 979) lacks the five lemmas that 8.7 cites.
- The OAI26lib reference (line 1038) lists its folders without lean/OAI/NumberTheory/HeckeWeil.

The supplier-addition rules allow a sentence at the end of each of these lists.

## Previous findings

- R01 of the previous review (the upward edge to SpectralPointsOfPlacedTensors): not repaired. Line 293 still reads "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)", and the folder is still absent on main (0ba940e). It is written again as R01 above, now with the citation 8.6 adds at line 621.
- N01 and N02 of the previous review (the notation (ℤ/17) × 3ℤ, lines 121 and 126, and the trimming example, line 452): format notes on untouched text of main's README that this change does not affect. Both are unchanged and are not repeated here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6 laws, Check "ℓ² size" | K = ℝ, λ = 1, W = 0; T = (3, 4) at one site as (3, 0), (0, 4) | soft_(1/2)(log₂3, log₂4) = ½·log₂25 = 2.321928 = log₂‖T‖₂; width 0 would give 2 | holds | none |
| 8.6 Check "width W(S)+λ/2 is forced" | ℝ, one site; swap of e₁, e₂; H = (1/√2)[[1,1],[1,−1]], H² = I | e₁+e₂ = √2·H·e₁ and e₁ = (1/√2)·H·(e₁+e₂) give F(e₁+e₂) = p + λ/2 = soft_(λ/2)(p, p); width 0 gives p | holds | none |
| 8.6 derived values | scalar 1; column e_j and row e_jᵀ, both of norm 1 | F(1) = 2F(1) ⇒ 0; F(e_j) = 0; E_ab(q) = soft_(W+λ/2)(0,…,0) = (W+λ/2)·log₂ q; ACT p. 6: (W(S)+λ/2)·log q | holds | C01 |
| 8.6 remark: norm of the covector equating two indices | q = 2: ℝ usual; 𝔽₂ trivial; a nonarchimedean \|·\| | ℝ: 2/√2 = √2 (random search 1.41396 ≤ 1.41421); 𝔽₂: max ratio 1 over 15 nonzero x; nonarch: ≤ max\|x_ii\| ≤ ‖x‖₂, e₀₀ gives 1 | holds | none |
| 8.6 remark: wire route | E_ab(q) plus the covector | (W+λ/2)·log₂q + (λ/2)·log₂q = (W+λ)·log₂q > W·log₂q for q ≥ 2 | holds; the moving law is needed as a law | none |
| 8.6 remark: \|·\|^λ need not be an absolute value | ℝ, λ = 2, 1 + 1 | \|2\|² = 4 > \|1\|² + \|1\|² = 2 | holds | none |
| 8.6 non-example (entry size) | e₁, e₂ at one site, nonarchimedean \|·\| | entry size of e₁+e₂ = 0; soft_(λ/2)(0, 0) = λ/2 | holds | none |
| 8.6 degenerate: moving law at q = 1, ℓ² size | q = 1; W = 0 | raise ≤ W·log₂1 = 0; ℓ² entries unchanged by a move | holds | none |
| 8.7(a) and its Check | q = (½, ½), c = (0, 2); q = (1, 0) | w = 10: 1.034630; 100: 1.003466; 1000: 1.000347 → 1; q = (1, 0): exactly c₁ at every w | holds | none |
| 8.7(a) route and Check without weights | y = c(w)/w, t = y·ln 2; w = 100 | lower Σq_i·c_i(w); upper c_i(w) + c_i(w)²·ln2/w by \|eᵗ−1−t\| ≤ t²; 100·log₂(1 + 2^0.02) = 101.0035 ≥ w | holds | none |
| 8.7(b) and Check "Countable" | c_i = −i, w = 1; I = {0}, c₀ = 5, w = 2 | v = 2, sup = 1, F = {0,…,9}: 0.998590; v = 2^2.5, 2·log₂v = 5 = soft of one entry | holds | none |
| 8.7 Check "The empty family" | I = ∅, w = 1 | sup = −∞; Conventions log₂0 = −∞ give w·log₂v = −∞; Mathlib `Real.logb 0 = 0` gives 0 | (b) holds; "undefined" conflicts with Conventions | C02 |
| Conventions "Sources" (line 28) against 8.6, 8.7 | the list of sections citing no source | 8.6, 8.7 off the list; neither cites ATG or ACT; ACT Thm A.1 (2) p. 6 locates 8.6 | sentence untrue of them | C01 |
| 8.6 needs SpectralPointsOfPlacedTensors §§1.1, 1.3 | main 0ba940e; open head ccb2323 | folder absent on main and Completed; §§1.1, 1.3 present at the open head | upward edge | R01 |
| Consumer: ArithmeticTensorProductFormula 7.4 reads 8.7 in nats | c ↦ c/ln 2 | 2^((c/ln2)/w) = e^(c/w); ln2·w·log₂S = w·ln S | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | SpectralPointsOfPlacedTensors §1.1 | yes, at its open head (ccb2323); not on main | yes: grouping along maps of party types, padding as the injective case | R01 |
| 8.6 | SpectralPointsOfPlacedTensors §1.3 | yes, at its open head; not on main | yes: placed tensors, grouped tensor T_x padded to any finite S | R01 |
| ArithmeticTensorProductFormula 2.5 (consumer) | ArithmeticTensorPrices §8.6 | yes, this head | yes: all six laws, the ℓ² operator norm, any \|·\|, λ, W, X | none |
| ArithmeticTensorProductFormula 7.4 (consumer) | ArithmeticTensorPrices §8.7 | yes, this head | yes: (a) and (b) in bits; the nats conversion checked | none |

- Change: 37 added lines (§§8.6, 8.7 at the end of Layer 8) and 0 removed. No layer or item of the merge-base README is removed or retitled, Suggested.lean is unchanged, and no fingerprint changes. Run under the consumer's name, the gate accepts the placement and numbering of the addition.
- Source locators checked: ACT Section A1 and Theorem A.1 (1)–(2), pp. 5–6 (the locators of 8.1, 8.4 and 9.2 confirmed; A.1 (2) locates 8.6), and ACT p. 28 (large-width expansion inside a proof). OAI26lib: T/Defs.lean `Tariff`, `Tariff.c` = λ/2 with the flag on, `Price` (OAI26lib T/Defs.lean lines 33–127); Volume/Gibbs.lean `Prob.expansion` (OAI26lib Gibbs.lean lines 90–105); Prism/Ghz.lean `ghz_hasSum` (OAI26lib Ghz.lean lines 42–72).
- Seeded sample: 8.6 was checked in full, and 8.4 was re-read as its supplier (locator confirmed). The other 13 sampled targets are untouched and unaffected, and the previous reviews' treatment of them stands.
- Library declarations opened at the pin and elaborated with `#check`: Mathlib `convexOn_exp`, `ConvexOn.map_sum_le`, `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le`, `isLUB_hasSum`, `AbsoluteValue`. Searched for 8.7: Mathlib `deriv_cgf` (Probability/Moments/MGFAnalytic.lean) gives only the constant case of 8.7(a), through a derivative; Tau Ceti SoftMaximum.lean has no limit or tsum lemma.
- Cross-roadmap citations resolved: 2 from the added sections, and 4 consumer citations into 8.1, 8.4, 8.6 and 8.7.
- Checks: `lake env lean` of Suggested.lean exits 0 with ten `sorry` warnings only. The dependency check shows one UPWARD line (R01), and the section check shows 0 findings. The full gate under this roadmap's name shows that same edge plus three paths outside the folder, set aside below.
- Downstream use: ArithmeticTensorProductFormula 2.5(e), 7 clauses: absolute value → Mathlib `AbsoluteValue`; λ > 0 and the ℓ² operator norm → 8.6; width function → 8.4; placed and grouped tensors → SpectralPointsOfPlacedTensors §§1.1, 1.3; soft_w → 8.1; block family → 8.2; the six laws → 8.6.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors, RankTestsAndBlockApproximation and GaussianModelsFromPlanarPricesPartII (open), and LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank and GlobalFields (main). None states archimedean local prices or the large-width and countable soft-maximum limits, so 8.6 and 8.7 are owned here. GaussianModelsFromPlanarPricesPartII's "soft value soft_ℓ" is a different, ℓ-adic object. ArithmeticTensorPricesPartII lists "archimedean local functionals" as owned by no roadmap. 8.6 now defines their class, though not their existence, which concerns that roadmap's next revision. PlanarPricesInPositiveCharacteristic adds 9.4 here: a different id, and its order against this pull request is stated in the description.

Dependency check output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#518) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 73 roadmaps, 263 edges, 1 problem(s)

Section check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
    sections: 0 finding(s) against c3f1592440b9 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only. I compared 6 passages (the definition of 8.6, its remark, its Checks, the statements of 8.7, its routes and its Checks) with 2 sources: ACT pp. 5–6 and 28, and OAI26lib T/Defs.lean, Volume/Gibbs.lean and Prism/Ghz.lean. I also scanned them for shared 6-word runs against those texts and ATG. Nothing is shared beyond formula fragments and the standard phrase "the Euclidean norm of the entries". The largest share in the changed passages is OAI26lib, 2 of 2 locators. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), and 8.6 is the archimedean case of ACT Theorem A.1 (2). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 8.6 is its HeckeWeil/T/Defs.lean `Price` with the archimedean flag, and 8.7 is Gibbs.lean `Prob.expansion` and Ghz.lean `ghz_hasSum`. Field: mathematics. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 remain uncertified (settled), and no changed passage depends on them.

Automatic checks set aside as false positives: the rule that a pull request changes no file outside the reviewed roadmap's folder (so that every changed file falls under some review), applied under this roadmap's name, flags the three files of ArithmeticTensorProductFormula. That is the roadmap this pull request adds as its own, with a review of its own; applied under that roadmap's name, the same rules pass and accept the change to this folder as a supplier addition.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, which is still an open pull request, on 51 lines, and this change adds one more (8.6, line 621). Whether this pull request may merge before that supplier is yours to decide; the description's merge order puts the supplier first.
