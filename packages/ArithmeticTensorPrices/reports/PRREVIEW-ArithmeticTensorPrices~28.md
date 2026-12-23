# Review of ArithmeticTensorPrices (pull request #8262 at 8c735ef)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 20 changed lines since `cf28db7`. The change is one added section, 8.6 (Hölder's inequality for soft maxima); this head is the one the previous review read, so nothing has been repaired since. I recomputed its inequality, its case of equality, its normalised family, its route and its five Checks: all are correct, the section rests only on 8.1 and two Mathlib lemmas that exist at the pin, and no library or roadmap states it already. One finding remains, in text this pull request does not write: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; its repair is the merge order, not an edit of this folder. There are two small corrections and one format note, none blocking. The merge order is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of 3.4, 4.1, 4.2 and 5.1 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. SpectralPointsOfPlacedTensors is cited on the needs lines of 3.4 (line 293), 4.1 (line 332), 4.2 (line 345) and 5.1 (line 374, "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1."), and in the Dependencies of Layers 3 and 4 (lines 324 and 366). The tree of main (`a13636c`) has no file under that name; the roadmap is open as #6836. The added 8.6 needs only 8.1 and Mathlib, so the change adds no such edge: the six lines are the same at the merge base (`cf28db7`) and at this head.

The smallest repair changes no text in this folder: this pull request merges after SpectralPointsOfPlacedTensors reaches main, which the merge order in the description already provides for (#6836 before #8262). I do not ask for the citations to be rewritten here: Layers 3–12 use that roadmap's placed tensors, restrictions and prices, so stating them here would plan them a second time, and a supplier addition may not alter old lines.

## C01 — The Conventions' "Sources" line (line 28) now misdescribes 8.6: it says that ATG or ACT locates every statement outside its list, and 8.6 cites neither.

Line 28 lists the sections that "cite no published source" (1.1–1.4, 3.1–3.3, …, 12.1–12.3) and goes on "Elsewhere ATG or ACT locates a statement". The added 8.6 cites no source: its statement and route come from 8.1 and Mathlib's Hölder and Young inequalities. A supplier addition may not change line 28. The smallest repair inside the new section is one sentence in 8.6, as 1.1 and 1.3 have: "No published source is cited; the statement and its route are given here in full." Adding 8.6 to the list on line 28 belongs to the roadmap's next revision of its own text.

## C02 — Another open pull request adds a different §8.6 to this roadmap, so the second to merge renumbers its addition and its citations.

At the head of #7719 (ArithmeticTensorProductFormula), this README's Layer 8 ends with §8.6 "Archimedean local prices" and §8.7 "Soft maxima at large width and countable families", both different objects from the Hölder inequality here. The description's merge order puts #7719 before this pull request, which makes this one the second to merge. Its section then takes the next free id (§8.8 once #7719's two sections are on main), and the lines of ArithmeticTensorProductFormulaPartIX that cite ArithmeticTensorPrices §8.6 (among them 472, 748 and 858) must follow it.

## N01 — The lists do not record 8.6.

The `### From Mathlib` contracts do not name `Real.inner_le_Lp_mul_Lq_of_nonneg` and `Real.young_inequality_eq_iff_of_nonneg`, the Dependencies of Layer 8 (line 634) stop at 8.5, and the downstream consumers do not name ArithmeticTensorProductFormulaPartIX. An entry in each list would let a reader find what 8.6 consumes and who uses it.

## Previous findings

The previous review read this same head; nothing has changed since.

- R01: not repaired. "*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1." (5.1, line 374) and the five other lines stand, and SpectralPointsOfPlacedTensors is still absent from main (`a13636c`). Raised again as R01.
- C01, C02, N01: unchanged; repeated above under the same numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6 inequality, w, w′ > 0 | c = (1, 0), c′ = (0, 1), w = w′ = 1; empty index set; c ≡ −∞ | soft₂(1, 1) = 2·1.5 = 3 vs 2·log₂ 3 ≈ 3.169925; ∅: −∞ vs −∞; c ≡ −∞: −∞ vs −∞ + soft(c′) = −∞ | true | none |
| 8.6 inequality, a width 0 | w = 0, w′ = 1, same c, c′; w = w′ = 0; w = 0, c ≡ −∞ | soft₁(1, 1) = 2 vs 1 + log₂ 3 ≈ 2.584963; max(1, 1) = 1 vs 1 + 1 = 2; −∞ vs −∞ | true | none |
| 8.6 equality iff proportional | c = c′ = (0, 0), w = w′ = 1; c = (1, 0), w = 1, c′ = (2, 0), w′ = 2; c = (0, −∞), c′ = (−∞, 0); c ≡ −∞ | 2 = 2, (1,1)∥(1,1); soft₃(3, 0) = 3·log₂ 3 = log₂ 3 + 2·log₂ 3, (2,1)∥(2,1); −∞ < 0, (1,0)∦(0,1); −∞ = −∞, 0 = 0·vector | true in both directions | none |
| 8.6 normalised family | c = (1, 0), w = w′ = 1 | Σ = 3, c′ = (1 − log₂ 3, −log₂ 3); soft₁(c′) = log₂(2/3 + 1/3) = 0; soft₂(c + c′) = 2·log₂(3/√3) = log₂ 3 = soft₁(c) | true; c ≢ −∞ needed for Σ > 0, as stated | none |
| Route: exponents and Hölder | general w, w′ > 0 | 1/p + 1/q = w/(w+w′) + w′/(w+w′) = 1; a_i^p = 2^(c_i/w), b_i^q = 2^(c′_i/w′); ((w+w′)/p)·log₂ Σ a_i^p = soft_w(c) | consistent | none |
| Route: equality by Young | normalised Σ a_i^p = Σ b_i^q = 1 | Hölder's right side 1 = Σ (a_i^p/p + b_i^q/q); equality iff a_i^p = b_i^q for all i | consistent | none |
| Route: last clause | general; c = (1, 0), w = w′ = 1 | c′_i = w′(c_i − soft_w c)/w; homogeneity at λ = (w+w′)/w, then shift: 2·log₂ 3 − log₂ 3 = log₂ 3 | consistent | none |
| Check, the width of c′ counts | c = c′ = (0, 0), w = w′ = 1 | left 2; soft₁(0, 0) + max(0, 0) = 1 + 0 = 1 < 2 | Check true; separates the variant | none |
| Mathlib lemmas cited | `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg` | Σ f·g ≤ (Σ f^p)^(1/p)·(Σ g^q)^(1/q) for f, g ≥ 0 on a finset; a·b = a^p/p + b^q/q ↔ a^p = b^q for a, b ≥ 0 | cover the use | none |
| Conventions, line 28 | "Elsewhere ATG or ACT locates a statement" | 8.6 cites neither and is not in the list | out of date | C01 |
| Id 8.6 | this README at #7719's head | 8.6 Archimedean local prices, 8.7 large width; here 8.6 is Hölder | same id, different objects | C02 |
| Direction of supply | lines 293, 324, 332, 345, 366, 374 | SpectralPointsOfPlacedTensors: 0 files on main at `a13636c`; open as #6836 | upward edge real, inherited | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | no other roadmap (8.1 of this roadmap; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`) | 8.1 at line 525; both lemmas in `Mathlib/Analysis/MeanInequalities.lean`, namespace `Real`, at the pin | yes: width 0 is the maximum, monotonicity, shift law and homogeneity (8.1); Hölder for nonnegative finite sums; Young's case of equality | none |

- Downstream use: ArithmeticTensorProductFormulaPartIX 5.3, step 1 (a label read on part of a configuration), 3 clauses: soft maxima, shift and homogeneity → 8.1; the inequality → 8.6; equality at the normalised family of soft maximum 0 → 8.6, last clause.
- Supplier addition: 8.6 follows 8.5, the last unit of Layer 8, before its Examples, as a `###` heading with the next free id. It adds 20 lines, changes no old line, adds no list line, no HTML comment and no hidden character, has a needs line and no record line, and cites no source. `Suggested.lean` and `metadata.toml` (`math.NT`, `core = true`) are unchanged; 8.6 is not a headline and needs no declaration.
- Duplication: no Hölder inequality for soft maxima in Mathlib or Tau Ceti at the pins (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean` has no such statement); in the roadmaps on main and at the open heads it appears only here and in its consumer.
- Record kept: 12 layers at the merge base and at this head, none retitled; one heading added; no unit of the folder changes fingerprint.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#524) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 96 roadmaps, 415 edges, 1 problem(s)`. Section check: `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; no `set_option`.
- Pull request's text: "Supplier additions: `TauCetiRoadmap/ArithmeticTensorPrices` (new sections at the end of a layer, …)" agrees with the head; the merge order lists #6836 and #7719 before this pull request. No file changes outside this folder and the pull request's own ArithmeticTensorProductFormulaPartIX.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank, GlobalFields for the object of the change, Hölder's inequality for soft maxima; nothing shared.

Source independence: changed passages only. 8.6 (statement, route, five Checks) cites no published source and derives everything from 8.1 and Mathlib. ATG and ACT were searched for a Hölder inequality on soft maxima and have none (ACT's mentions of Hölder concern Hölder maps), so 0 passages were shared. Largest share of the README's locators: ATG. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, adelic covering, elementary divisors). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 8.6 is the law of soft maxima that ArithmeticTensorProductFormulaPartIX 5.3 uses. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the roadmap's prices, carried by the OpenAI collection (ATG, ACT, OAI26lib). The added 8.6 is classical Hölder's inequality after a change of variables (Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`) and passes on its own. Field: number theory. CBirkbeck matches no cited author.

## Not verifiable

- The seeded sample (2.1, 2.3, 3.2, 3.5, 4.1, 4.2, 5.2, 6.1, 6.2, 7.2, 8.3, 9.1, 10.2, 12.2, 12.3) lies in untouched text that the change does not affect, and was not checked again. The README flags no locator as unverified.
- Ban93, Weil1974 and Cassels1967 are settled as uncertified; the changed passage does not depend on them.

Automatic checks set aside as false positives: none. The dependency check's failure is real (R01).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices, on main, cites SpectralPointsOfPlacedTensors, still open as #6836, on six lines (R01). This change adds no such citation and, as a supplier addition, cannot remove one; whether to hold this pull request until #6836 merges is yours to decide.
