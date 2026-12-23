# Review of ArithmeticTensorPrices (pull request #8262 at 8c735ef)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 20 changed lines since `cf28db7`. The change is one added section, 8.6 (Hölder's inequality for soft maxima). Its inequality, its case of equality, its normalised family, its route and its five Checks were recomputed and are correct, it rests only on 8.1 and two Mathlib lemmas that exist at the pin, and no library or roadmap states it already. One finding remains, in text this pull request does not write: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier. Its repair is the merge order, not an edit of this folder. There are two small corrections (the Conventions' list of sources no longer covers 8.6; another open pull request adds a different §8.6 to this roadmap) and one format note, none blocking. The merge order is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 332), 4.2 (line 345) and 5.1 (line 374, "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1."), and in the Dependencies of Layers 3 and 4 (lines 324 and 366). The tree of main (`e8bfaad`) has no folder of that name and never had one; the roadmap is open as #6836. The added 8.6 needs only 8.1 and Mathlib, so the change adds no such edge: the six lines are the same at the merge base (`cf28db7`) and at this head.

The smallest repair changes no text in this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main. The merge order in the description already provides for this (#6836 before #8262). I do not ask for the citations to be rewritten here. Layers 3–12 use that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — The Conventions' "Sources" line (line 28) now misdescribes 8.6: it says that ATG or ACT locates every section outside its list, and 8.6 cites neither.

Line 28 lists the sections that "cite no published source" (1.1–1.4, 3.1–3.3, …, 12.1–12.3) and goes on "Elsewhere ATG or ACT locates a statement". The added 8.6 cites no source at all: its statement and route come from 8.1 and Mathlib's Hölder and Young inequalities. A supplier addition may not change line 28. The smallest repair inside the new section is one sentence in 8.6, as 1.1 and 1.3 have: "No published source is cited; the statement and its route are given here in full." Adding 8.6 to the list on line 28 belongs to the roadmap's next revision of its own text.

## C02 — Another open pull request adds a different §8.6 to this roadmap, so the second to merge renumbers its addition and its citations.

At the head of #7719 (ArithmeticTensorProductFormula), this README's Layer 8 ends with §8.6 "Archimedean local prices" and §8.7 "Soft maxima at large width and countable families", both different objects from the Hölder inequality here. The description's merge order puts #7719 before this pull request, which makes this one the second to merge. Its section then takes the next free id (§8.8 once #7719's two sections are on main), and the six lines of ArithmeticTensorProductFormulaPartIX that cite ArithmeticTensorPrices §8.6 (32, 472, 484, 523, 748, 858) must follow it.

## N01 — The lists do not record 8.6.

The `### From Mathlib` contracts do not name `Real.inner_le_Lp_mul_Lq_of_nonneg` and `Real.young_inequality_eq_iff_of_nonneg`, and the downstream consumers do not name ArithmeticTensorProductFormulaPartIX, which cites §§2.2, 8.1–8.4, 8.6, 9.1 and 9.2. An entry in each list (and, if wanted, a sentence at the end of the Dependencies of Layer 8 saying that 8.6 uses 8.1 and those two lemmas) would let a reader find what 8.6 consumes and who uses it.

## Previous findings

The previous review read the head of another pull request (#8033), which adds §3.6 to this roadmap; §3.6 is not in this head.

- R01: not repaired. "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 374) and the five other lines stand, and SpectralPointsOfPlacedTensors is still absent from main (`e8bfaad`). Raised again as R01.
- C01 (line 28 did not list 3.6), N01 (the locator in 3.6) and N02 (consumers did not name ArithmeticTensorProductFormulaPartIV): these concern §3.6, which this head does not contain, so they are not raised here. C01 and N01 above make the same points for 8.6.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6 inequality, w, w′ > 0 | c = (1, 0), c′ = (0, 1), w = w′ = 1; empty index set; c ≡ −∞ | soft₂(1, 1) = 3 vs 2·log₂ 3 ≈ 3.169925; ∅: −∞ vs −∞; c ≡ −∞: −∞ vs −∞ | true | none |
| 8.6 inequality, a width 0 | w = 0, w′ = 1, same c, c′; w = w′ = 0; w = 0, c = (0, −∞), c′ = (−∞, 5) | soft₁(1, 1) = 2 vs 1 + log₂ 3 ≈ 2.584963; max(1, 1) = 1 vs 1 + 1 = 2; −∞ vs 0 + 5 = 5 | true; max c = −∞ makes both sides −∞ (outside the real shift law, trivial) | none |
| 8.6 equality iff proportional | c = c′ = (0, 0), w = w′ = 1; c = (1, 0), w = 1, c′ = (2, 0), w′ = 2; c = c′ = (0, −∞); c = (0, −∞), c′ = (−∞, 0) | 2 = 2, (1,1)∥(1,1); soft₃(3, 0) = 3·log₂ 3 ≈ 4.754888 = log₂ 3 + 2·log₂ 3, (2,1)∥(2,1); 0 = 0; −∞ < 0, (1,0)∦(0,1) | true in both directions | none |
| 8.6 normalised family | c = (1, 0), w = w′ = 1 | Σ = 3, c′ = (1 − log₂ 3, −log₂ 3); soft₁(c′) = log₂ 1 = 0; soft₂(c + c′) = 2·log₂(2/√3 + 1/√3) = log₂ 3 = soft₁(c) | true; needs c ≢ −∞ for Σ > 0, as stated | none |
| Route: exponents and Hölder | general w, w′ > 0 | 1/p + 1/q = (w + w′)/(w + w′) = 1, p, q > 1; a_i^p = 2^(c_i/w), b_i^q = 2^(c′_i/w′); (w + w′)·log₂ turns Hölder into 8.6 | consistent | none |
| Route: last clause | c = (1, 0), w = w′ = 1 | c′_i = w′(c_i − soft_w c)/w = (1 − log₂ 3, −log₂ 3), as above; homogeneity at λ = 2 then shift: 2·log₂ 3 − log₂ 3 = log₂ 3 | consistent | none |
| Check, the width of c′ counts | c = c′ = (0, 0), w = w′ = 1 | left 2; soft₁(0, 0) + max(0, 0) = 1 + 0 = 1 < 2 | Check true; separates the variant | none |
| Mathlib lemmas cited | `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg` | Σ f·g ≤ (Σ f^p)^(1/p)·(Σ g^q)^(1/q) for f, g ≥ 0; a·b = a^p/p + b^q/q ↔ a^p = b^q for a, b ≥ 0 | cover the use | none |
| Conventions, line 28 | sections said to cite no source; "Elsewhere ATG or ACT locates" | 8.6 cites neither and is not listed | out of date | C01 |
| Id 8.6 | this README at #7719's head | 8.6 Archimedean local prices, 8.7 large width; here 8.6 is Hölder | same id, different objects | C02 |
| Direction of supply | lines 293, 324, 332, 345, 366, 374 | SpectralPointsOfPlacedTensors absent from main at `e8bfaad`, never on main; open as #6836 | upward edge real, inherited | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | no other roadmap (8.1 of this roadmap; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`) | 8.1 at line 525; both lemmas in `Mathlib/Analysis/MeanInequalities.lean`, namespace `Real`, at the pin | yes: width 0 is the maximum, monotonicity, shift law and homogeneity (8.1); Hölder for nonnegative finite sums; Young's case of equality | none |

- Downstream use: ArithmeticTensorProductFormulaPartIX 5.3, step 1 (a label read on part of a configuration earns the difference of widths without error), 3 clauses: soft maxima, shift and homogeneity → 8.1; the inequality soft_(w+w′)(c + c′) ≤ soft_w(c) + soft_(w′)(c′) → 8.6; equality at the normalised family of soft maximum 0 → 8.6, last clause (the consumer's nats are bits rescaled by ln 2, by 8.1's homogeneity).
- Supplier addition: 8.6 follows 8.5, the last unit of Layer 8, before its Examples, as a `###` heading with the next free id (no "8.6" in the README at the merge base). It adds 20 lines, changes no old line, adds no list line and no hidden character, has a needs line and no record line, and cites no source. `Suggested.lean` and `metadata.toml` (`math.NT`, `core = true`) are unchanged; 8.6 is not a headline, so it needs no declaration.
- Duplication: no Hölder inequality for log-sum-exp in Mathlib or Tau Ceti at the pins (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean` and `SumExp.lean` have the bounds, the shift and derivatives only; no `convexOn_log_sum_exp` at either pin). In the roadmaps on main and at the open heads it appears only here and in its consumer. ArithmeticTensorProductFormulaPartIII 3.3 (at its open head) mentions the special case c′ = 0 in a comparison paragraph, not as a target.
- Record kept: 12 layers at the merge base and at this head, none retitled; one heading added.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#524) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 96 roadmaps, 415 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`. Supplier gaps: 0. Text scanners: 0 hits.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; no `set_option`. No unit of the folder changes fingerprint.
- Pull request's text: "Supplier additions: `TauCetiRoadmap/ArithmeticTensorPrices` (new sections at the end of a layer, …; nothing else in those folders changes)" agrees with the head. The merge order lists #6836 and #7719 before this pull request. Of the five other open pull requests that change this folder, #7719 conflicts with this one (C02); the rest merge cleanly.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank, GlobalFields for the object of the change, Hölder's inequality for soft maxima; nothing shared.

Source independence: changed passages only. 8.6 (statement, route, five Checks) cites no published source and derives everything from 8.1 and Mathlib. ATG and ACT were searched for a Hölder inequality on soft maxima and have none (ACT's mentions of Hölder concern Hölder maps), so 0 passages were shared. Largest share of the README's source mentions: ATG, 14 of 34 (OAI26lib, context only, 23 more). Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 8.6 is the law of soft maxima that ArithmeticTensorProductFormulaPartIX 5.3 uses for the strip inequality. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the roadmap's prices, carried by the OpenAI collection (ATG, ACT, OAI26lib). The added 8.6 is classical Hölder's inequality after a change of variables (Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`) and passes on its own. Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- The seeded sample (1.1, 2.1, 2.2, 2.3, 2.5, 3.3, 4.2, 5.2, 7.1, 8.4, 9.2, 9.3, 10.1, 11.2, 12.2) lies in untouched text that the change does not affect, and was not checked again. The README flags no locator as unverified.
- OAI26lib: the cached text of the library does not include the Soft.lean file that ArithmeticTensorProductFormulaPartIX names for its step. 8.6 does not cite it, and no statement here rests on it.
- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passage does not depend on them.

Automatic checks set aside as false positives: none of the worker's. The dependency check's failure is real (R01). When I ran the automatic checks myself, the rule that a pull request changes nothing outside the roadmap folder under review (so that each change is reviewed where it belongs) also listed the three files of ArithmeticTensorProductFormulaPartIX. That folder is a roadmap this pull request adds as its own, so those files are no change outside the folder.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836, on six lines (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
