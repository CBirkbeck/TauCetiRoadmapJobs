# Review of ArithmeticTensorProductFormulaPartIX (pull request #8262 at 064e707)
**Verdict:** accepted

**Summary.** Accepted: this review raises no finding, and the two points deferred from the earlier review (the inputs of 2.2(c) from ArithmeticTensorProductFormulaPartV, and the shared id ArithmeticTensorPrices §8.6) stand on the board's record and are settled outside this folder. The mathematics recomputes: the sampled locators hold in the collection's library and in the three manuscripts, every Check I evaluated and the Hölder addition to ArithmeticTensorPrices give the stated values, the cited supplier sections state what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (5.4(e)(ii) asks a full tariff that its route does not use) and no format note. The order of this pull request relative to ArithmeticTensorProductFormulaPartV, and the statements written here with no declaration in the library, are left to the human reviewers.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — not repaired: deferred (D02)
- C02 — repaired. The description now reads "One prerequisite is neither on main nor in a pull request: ArithmeticTensorProductFormulaPartV" and "Every other roadmap the README names is a consumer, an end goal or named in a remark, not a prerequisite."
- N01 — repaired. ArithmeticTensorPrices now has, in its Layer 8 Dependencies, "8.6 uses 8.1, and Mathlib's Hölder inequality and the case of equality in Young's inequality", and, in its Downstream consumers, "ArithmeticTensorProductFormulaPartIX uses 2.2, 8.1–8.4, 8.6, 9.1 and 9.2 …". Both sentences are true of this README (its 4.1, 4.3, 5.3 and 6.2 and the definitions its Lean file restates) and name nothing else.
- The earlier question on 5.4(e)(ii) is settled by reading the library: see C01.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — 5.4(e)(ii) asks a full tariff, but neither its route nor the library's proof uses fullness

The Conventions (line 31) say that "the statements of Layer 5 other than 5.4(e)(ii) hold at every tariff", and 5.4(e)(ii) (line 499) is stated for a "full tariff C". A reader concludes that the exchanged strip inequality needs fullness, and an implementer would look for where it enters. It enters nowhere. The route written for (ii) is the strip clause of a good law with the two factors exchanged, through the invariance of volumes under an isomorphism and a bijection of rows (ArithmeticTensorProductFormula §7.1(b)), and 5.1 states that rule at every tariff. In the library the clause is proved the same way: the instance in T/Strip.lean takes the strip clause of the good law and the lemma corner_swap of T/Strip/Corner.lean, and neither carries a hypothesis on the tariff; only the statement of the class in T/VolAPI.lean (strip_left) has the instance argument that the tariff is full.

The filed text (board issue 40875, §5(e)(ii)) has the clause with a full tariff, so the clause stays as it is. The smallest change is one sentence after the route of (e): "(ii) is stated for full tariffs as the library's class states it; its route uses no fullness, and it holds at every tariff", with the sentence of the Conventions changed to match ("every statement of Layer 5 holds at every tariff; 5.4(e)(ii) is stated as the library states it").

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 loading | plan on one bit, command at 1, none at 0; library load_plan | M(a, 1) = 1 with the flag, 2 without; grid E/J⁴ positions; display map of E/J⁵ gates in load_plan | holds; matches the library | none |
| 1.5 diagonal step (headline) | r = 2, k = 1; library diagonal read line by line | 8k·r⁻¹⁰⁰⁰ ≤ r⁻⁹⁹⁰; r⁻⁵⁰⁰ + r⁻⁹⁹⁰ ≤ r⁻¹⁰⁰; 2k·r⁻⁹⁰⁰ < r⁻⁵⁰⁰; precisions r⁵E → r²E → 10rE → rE | holds; route equals the library's | none |
| 2.1 induction step | k = 0, 1, 2; library step and Part IV §8.1 | no scale of dimension 0; meeting needs k ≥ 1; step has 2 ≤ k and uses the feedback class at k ≥ 1 | holds; (a′) is this roadmap's | none |
| 2.2(c) flats (headline) | ℝ⁰, ℝ¹; library inductionAPI and api | zero price on a point; wire 0–3 on q letters costs 3·log₂ q; base Laws.plane ℚ, k = 0, 1 by isometric pull-back | holds given the classes | D01 |
| 2.3 flats on every E | ℝ² with V the first axis; F = {0}; E = 0 | ‖π(0) − π(3, 4)‖ = 3 ≤ 5; (0, 1), (3, 1): 3 = 3; c·flat along x₂ gives d = c unbounded | holds; bound D needed | none |
| 3.1 arithmetic statements (headline) | ℚ(√2), ℚ(i); Part III §15.1(a); Lean hypothesis | ℂ-family of ℚ(√2) not dense, completions dense; `1 ≤ Module.finrank ℝ E` in the Lean | README equals Lean | none |
| 4.1 dilation limits | A = ℚ, v = 3-adic, λ = 1, T = diag(1, 3), distance 1 | q(a) = log₂(1 + 3^(−1/a)) = 0.017702, 0.415037, 0.992097 at a = 1/4, 1, 100; limits 0 and 1; bound 1 | holds | none |
| 4.3 limit data | one site; ℤ → 𝔽₂ with the 3-adic tariff; library Quench | q ≡ 0 at one site; charge 3/a = −ln 3/a → −∞ with j(3) = 1; quoteLim = mass + end value of slope | holds | none |
| 4.4 reductions exist | ℚ, 3-adic norm, tariff of the 2-adic value; scalar c; library near, val_near | P↓(2̄) = 0 > −λ·ln 2 = P(2); inf q ≤ q(1); λ·ln c ≤ 0 iff c of value ≤ 1 | holds; norm hypothesis needed | none |
| 5.3 strip for one price | G = [[1, 0], [1, 1]], H = diag(2, 3); O, B or D empty; library backed | left ln 6 + ln 2 = ln 12, Gram volume 12; empty cases reduce to the product rule with equality | holds | none |
| 5.4 strip theorem (headline) | r = 1, s = {(1, 0)}; k = 0; empty rows in the Lean predicate | unit = 1 + 3·0 = 1; k = 0 forces no columns, both sides 0; ln(k + 2) ≥ ln 2 | holds | C01 on (e)(ii) |
| 5.4(e)(ii) | library strip_left, its instance, corner_swap | class statement has the fullness instance; the proof uses the strip clause and corner_swap, with no hypothesis on the tariff | holds at every tariff | C01 |
| 6.1 laws of a thermal family | point mass; library extension | average f(P₀); cone of a.e. nonnegative bounded functions, constants dominate, `riesz_extension` applied as stated | holds | none |
| 6.2 volumes | d = t = 1; grid d, t ∈ [0.05, 10]; w ≡ 0; library pf | 0.111572 ≤ 0.346574; largest left minus right on the grid −0.000057; statement identical to pf term by term | holds | none |
| 7.2 systems exist | ℚ(i); library make and systems | (BAP) at Site of dimension 3; goodness from compatible backings and stationarity; density used at infinite places | holds | none |
| 7.3 bundle | library API and api | nine classes: targets, systems, widths, scores, comparison, volumes, strip, reduction, fees, one term each | holds | none |
| 8.1 ATG | Def. 5.1, Prop. 5.7, Thm 5.8, Cor. 5.9, Cor. 8.5, §9, §15.4; OAI26RHE §3.2.2 | pp. 12, 15, 16, 16, 33, 34, 72–73 (Kleene on p. 73); p. 141 | hold | none |
| 8.3 | ACT Thm A.1; OAI26RHE Thm 3.27 | p. 6; p. 125; Part III §§16.1–16.2 name both | hold | none |
| 8.4 | OAI26RHE Defs 3.22, 3.28, 3.53, §§3.2.1.2, 3.10, Def. 3.151, Lem. 3.152, §4.47 | pp. 121, 125, 175, 126, 301, 304, 304, 462–463; Def. 3.28: limit r ↓ 0, lift-independent, P_res ≤ P | hold | none |
| ArithmeticTensorPrices §8.6 (addition) | (0,0),(0,0); (1,0),(0,1); w = 0; entries −∞; 200000 random families with w, w′ ≥ 0 | 2 = 2; 3 < 3.169925; 2 ≤ 2.584963; −∞ ≤ 0; no violation; normalised c′ exact to 10⁻¹⁴ | holds | D02 (id only) |

Downstream use: 2.2(c) flats over ℚ on every ℝ^k, 5 clauses: k ∈ ℕ → ℕ; ℝ^k → Mathlib `EuclideanSpace ℝ (Fin k)`; dual-test price over ℚ → ArithmeticTensorPricesPartII §8.4; wire pseudometric → ArithmeticTensorPricesPartII §8.4(a) and ArithmeticTensorProductFormulaPartIII §2.1; route → 2.1, 1.5, ArithmeticTensorProductFormulaPartVII §11.1(i), ArithmeticTensorProductFormulaPartVIII §14.2(c), ArithmeticTensorPricesPartII §8.4(d), and ArithmeticTensorProductFormulaPartV §§6.4, 7.3, 10.1 (D01). Lean: not statable; dual-test prices are declared at no pin and not in ArithmeticTensorPricesPartII's Lean file (checked at its head).

Downstream use: 3.1, 6 clauses: number field K → Mathlib `NumberField`; dim E ≥ 1 → Mathlib `Module.finrank`; exact price → ArithmeticTensorProductFormula §2.3 (`IsExactPrice`); family dense at infinity → ArithmeticTensorProductFormulaPartIII §1.1 (`CoeffFamily.DenseAtInfinity`); thermal family → ArithmeticTensorProductFormulaPartIII §1.3(d) (`IsThermalFamily`); route → 2.2(c) and ArithmeticTensorProductFormulaPartIII §15.1(a). Lean: stated, and it elaborates; the width needs `[MeasurableSpace E] [BorelSpace E]`, a detail of representation.

Downstream use: 5.4(e)(i) strip theorem, 4 clauses: field K → Mathlib `Field`; nonarchimedean tariff → ArithmeticTensorProductFormula §2.1 (`Tariff`, `arch = false`); law on Site → ArithmeticTensorProductFormula §5.4(c) (`Law`); good → ArithmeticTensorProductFormula §5.4(c) (`Law.IsGood`, `SatisfiesStrip`); route → 5.2(b)(i), 5.3, 5.4(d), ArithmeticTensorProductFormula §4.4(h). Lean: stated.

- Source locators checked against the text: 19 files of OAI26lib at commit 25d68c0 (Fl/Diag/Close.lean and Machine.lean, Fl/Induction.lean, Fl/Proof.lean, Fl/Spec.lean, T/Cool/Slope.lean, Far.lean and Limit.lean, T/Reduction.lean, T/ReductionAPI.lean, T/Strip.lean, T/Strip/Corner.lean, T/VolAPI.lean, T/Apply/Prob.lean, T/Bridge/PF.lean, T/System.lean, T/Proof.lean, T/API.lean, T/Arithmetic.lean); 7 ATG, 12 OAI26RHE and 1 ACT locators with printed pages.
- Library declarations opened at the pin: 14 Mathlib (`riesz_extension`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.support`, `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, `Submodule.starProjection_norm_le`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `FiniteDimensional.completeSpace`, `IsCompact.inter_iInter_nonempty`, `Real.cosh_le_exp_half_sq`, `ConvexOn.monotoneOn_slope_gt`, `NormedField.valuation`, `IsLocalRing.residue`, `Rat.castHom`) and 2 Tau Ceti (`TauCeti.softMaximum`, whose file has no Hölder inequality; `TauCeti.GlobalNumberFields.Place`).
- Cross-roadmap citations resolved: 168 *Needs:* items, each to a heading on main, in this pull request or at the head of the open pull request that adds its roadmap; 48 of the 85 distinct sections read at the clauses used, the others by heading and cited clause labels.
- Automatic checks, run here: `depcheck: 95 roadmaps, 410 edges, 0 problem(s)`; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line); every check of the worker passed at this head.
- Elaboration: `lake env lean` on Suggested.lean gives 10 warnings, all `declaration uses sorry`; a copy with each `sorry` replaced by one tactic (rfl, trivial, infer_instance, simp, simp_all, an anonymous constructor) closes none of the ten theorems. The four definitions whose elaborated type lacks `[Field A]` (`pad`, `groupAlong`, `placeAlong`, `mapCoeff`) only reshape coefficients and need no field.
- Restated definitions compared mechanically with the Lean files of ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartIII at their heads: 26 and 27 identical; the others differ only in binder names and universe levels (the laws of a price are split in two structures in Part III).
- Filed text: 8 sections compared (board issue 40875, §§1–8); departures: none. 2.1(a′), 2.3, 4.4(iii) and 5.1 are additions beside the filed statements; the filed additions to ArithmeticTensorPricesPartII §1.3 and ArithmeticTensorPrices §8.1 are 4.1 here and ArithmeticTensorPrices §8.6 (stated for w, w′ ≥ 0, the filed case w, w′ > 0 with its equality clause inside it); the filed need of Part V §10 in §2 is carried in prose only (D01).
- `metadata.toml`: topic math.NT with `core = true`, right for a number-theory roadmap. Duplication: no other roadmap, on main or open, states a Hölder inequality for soft maxima, backings, the reductions or the strip inequality; ArithmeticTensorProductFormula §5.4 names the strip theorem as planned for a later part.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, text read | Scales |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.1 | open head | yes, heading and cited clause labels | Encodings and gate counts |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.3 | open head | yes, text read | Cost rules |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, text read | Pages, sockets and taggable workers |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.2 | open head | yes, text read | Commands and plans |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open head | yes, text read | Solutions and inputs |
| 1.2 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, text read | Scales |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, text read | Pages, sockets and taggable workers |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes, text read | Prepared networks and unlanings |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.1 | open head | yes, text read | Fast functions |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.2 | open head | yes, text read | Socket and rail views; the return rail |
| 1.3 | BooleanCircuitsAndBitArithmetic §1.5 | open head | yes, text read | Derivations |
| 1.3 | BooleanCircuitsAndBitArithmetic §3.1 | open head | yes, text read | The unique solution |
| 1.3 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, text read | Scales |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | open head | yes, heading and cited clause labels | Encodings and gate counts |
| 1.3 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes, text read | Prepared networks and unlanings |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.2 | open head | yes, heading and cited clause labels | Sign sums, permutation calls and tagged function |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | open head | yes, text read | Cost rules |
| 1.4 | ArithmeticTensorProductFormulaPartIV §4.2 | open head | yes, heading and cited clause labels | Stable sorting, forward fill and batched lookup |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, text read | Pages, sockets and taggable workers |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.2 | open head | yes, text read | Commands and plans |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes, text read | Prepared networks and unlanings |
| 1.4 | ArithmeticTensorProductFormulaPartIV §7.1 | open head | yes, text read | Fast functions |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.3 | open head | yes, heading and cited clause labels | The bitonic merge |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.4 | open head | yes, heading and cited clause labels | The bitonic sorting network |
| 1.4 | BooleanCircuitsAndBitArithmetic §10.1 | open head | yes, heading and cited clause labels | Batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, text read | Scales |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes, text read | Largeness |
| 1.5 | ArithmeticTensorProductFormulaPartIV §2.1 | open head | yes, text read | Closeness of rationals and integer coefficients |
| 1.5 | ArithmeticTensorProductFormulaPartIV §5.1 | open head | yes, text read | Paid functions |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, text read | Pages, sockets and taggable workers |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.2 | open head | yes, text read | Commands and plans |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.4 | open head | yes, text read | The compression property |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.2 | open head | yes, text read | Socket and rail views; the return rail |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.3 | open head | yes, text read | Acceleration |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.4 | open head | yes, text read | Trips |
| 1.5 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes, text read | The four classes |
| 2.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes, text read | Flats and their pull-backs |
| 2.1 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes, text read | Largeness |
| 2.1 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes, text read | The four classes |
| 2.2 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes, text read | Flats and their pull-backs |
| 2.2 | ArithmeticTensorProductFormulaPartIII §7.2 | open head | yes, text read | Anchors from flats |
| 2.2 | ArithmeticTensorProductFormulaPartIII §14.1 | open head | yes, text read | Thermal families from an anchor |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes, text read | Dual-test prices |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open head | yes, heading and cited clause labels | The inputs at m |
| 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes, text read | Largeness |
| 2.2 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes, text read | The four classes |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.4 | open head | yes, heading and cited clause labels | Exact deployment |
| 2.2 | ArithmeticTensorProductFormulaPartIV §10.4 | open head | yes, heading and cited clause labels | The stamp class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVI §3.8 | open head | yes, heading and cited clause labels | Sound moves and strategies |
| 2.2 | ArithmeticTensorProductFormulaPartVI §7.4 | open head | yes, text read | Strategies from meshes |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | open head | yes, text read | The library's form |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §6.3 | open head | yes, heading and cited clause labels | The pairing class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §7.5 | open head | yes, heading and cited clause labels | The radix class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §8.2 | open head | yes, text read | Catalyst boxes and the box class |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §10.2 | open head | yes, text read | The box theorem |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head | yes, text read | The speed class |
| 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes, text read | Flats and their pull-backs |
| 2.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes, text read | Dual-test prices |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | open head | yes, text read | Dual-test prices give price systems |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, text read | Coefficient fields and three families |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, text read | Thermal families and the two statements |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.1 | open head | yes, text read | Given a flat on E |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.2 | open head | yes, text read | The statements (AP) and (BAP) |
| 4.1 | ArithmeticTensorProductFormula §1.3 | open head | yes, text read | Laws of the Gaussian width |
| 4.1 | ArithmeticTensorPrices §8.1 | main | yes, text read | Soft maxima |
| 4.1 | ArithmeticTensorPrices §8.4 | main | yes, heading and cited clause labels | Width functions and local prices |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes, text read | Simple tensors and the entry bound |
| 4.1 | ArithmeticTensorPrices §9.2 | main | yes, text read | Sums, labels, wires and moving legs |
| 4.1 | ArithmeticTensorPricesPartII §1.1 | open head | yes, text read | Joint convexity |
| 4.1 | ArithmeticTensorPricesPartII §1.2 | open head | yes, heading and cited clause labels | Translation invariance and subadditivity |
| 4.1 | ArithmeticTensorPricesPartII §1.3 | open head | yes, text read | Tangent prices and residue prices |
| 4.2 | ArithmeticTensorProductFormula §2.1 | open head | yes, heading and cited clause labels | Tariffs |
| 4.2 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause labels | Prices at a tariff |
| 4.2 | ArithmeticTensorProductFormula §3.1 | open head | yes, heading and cited clause labels | Views |
| 4.2 | ArithmeticTensorProductFormula §3.2 | open head | yes, heading and cited clause labels | Scores, boxes and expansions |
| 4.2 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause labels | Scored prices, scored norms and tolls |
| 4.2 | ArithmeticTensorProductFormula §5.1 | open head | yes, heading and cited clause labels | Generators |
| 4.2 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause labels | Hub prices and the volume per row |
| 4.2 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 4.3 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause labels | Prices at a tariff |
| 4.3 | ArithmeticTensorProductFormula §2.4 | open head | yes, text read | Prices at nonarchimedean tariffs |
| 4.3 | ArithmeticTensorProductFormula §4.1 | open head | yes, text read | Finiteness, constants, atoms and reindexing |
| 4.3 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 4.3 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 4.3 | ArithmeticTensorPrices §8.1 | main | yes, text read | Soft maxima |
| 4.4 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause labels | Scored prices, scored norms and tolls |
| 4.4 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause labels | Faces, cuts, products, scalars and shifts |
| 4.4 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause labels | Hub prices and the volume per row |
| 4.4 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 4.4 | ArithmeticTensorProductFormula §7.1 | open head | yes, text read | The limit, normalisations, determinants, shifts  |
| 5.1 | ArithmeticTensorProductFormula §4.1 | open head | yes, text read | Finiteness, constants, atoms and reindexing |
| 5.1 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause labels | Faces, cuts, products, scalars and shifts |
| 5.1 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause labels | Sums and copies |
| 5.1 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 5.1 | ArithmeticTensorProductFormula §4.5 | open head | yes, heading and cited clause labels | Bounds, local matrices, expansions and homogenei |
| 5.1 | ArithmeticTensorProductFormula §7.1 | open head | yes, text read | The limit, normalisations, determinants, shifts  |
| 5.1 | ArithmeticTensorProductFormula §7.2 | open head | yes, heading and cited clause labels | Labels, faces and comparison |
| 5.2 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause labels | Prices at a tariff |
| 5.2 | ArithmeticTensorProductFormula §3.2 | open head | yes, heading and cited clause labels | Scores, boxes and expansions |
| 5.2 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause labels | Faces, cuts, products, scalars and shifts |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, text read | Coefficient fields and three families |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes, text read | Costs and compatible prices |
| 5.3 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause labels | Scored prices, scored norms and tolls |
| 5.3 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause labels | Sums and copies |
| 5.3 | ArithmeticTensorProductFormula §5.1 | open head | yes, heading and cited clause labels | Generators |
| 5.3 | ArithmeticTensorProductFormula §5.2 | open head | yes, heading and cited clause labels | Tagged sums and concatenations |
| 5.3 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause labels | Hub prices and the volume per row |
| 5.3 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 5.3 | ArithmeticTensorProductFormula §7.1 | open head | yes, text read | The limit, normalisations, determinants, shifts  |
| 5.3 | ArithmeticTensorProductFormula §7.2 | open head | yes, heading and cited clause labels | Labels, faces and comparison |
| 5.3 | ArithmeticTensorPrices §8.1 | main | yes, text read | Soft maxima |
| 5.3 | ArithmeticTensorPrices §8.6 | this pull request | yes, text read | Hölder's inequality for soft maxima |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes, text read | The entropic regularizer and Hedge |
| 5.4 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 5.4 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 5.4 | ArithmeticTensorProductFormula §7.1 | open head | yes, text read | The limit, normalisations, determinants, shifts  |
| 6.1 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 6.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, text read | Thermal families and the two statements |
| 6.2 | ArithmeticTensorProductFormula §1.3 | open head | yes, text read | Laws of the Gaussian width |
| 6.2 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause labels | Scored prices, scored norms and tolls |
| 6.2 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause labels | Sums and copies |
| 6.2 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 6.2 | ArithmeticTensorProductFormula §4.5 | open head | yes, heading and cited clause labels | Bounds, local matrices, expansions and homogenei |
| 6.2 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause labels | Hub prices and the volume per row |
| 6.2 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 6.2 | ArithmeticTensorProductFormula §6.2 | open head | yes, heading and cited clause labels | Rules of comparison |
| 6.2 | ArithmeticTensorProductFormula §7.1 | open head | yes, text read | The limit, normalisations, determinants, shifts  |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, text read | Coefficient fields and three families |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes, text read | Costs and compatible prices |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, text read | Thermal families and the two statements |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes, text read | Independence of the field |
| 6.2 | LargeDeviations §6.1 | main | yes, text read | Finite alphabets |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes, text read | Walsh characters |
| 7.1 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause labels | Scored prices, scored norms and tolls |
| 7.1 | ArithmeticTensorProductFormula §5.1 | open head | yes, heading and cited clause labels | Generators |
| 7.1 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause labels | Hub prices and the volume per row |
| 7.1 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, text read | Coefficient fields and three families |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, text read | Thermal families and the two statements |
| 7.2 | ArithmeticTensorProductFormula §7.3 | open head | yes, heading and cited clause labels | Translation, convexity, frames, collapse and hom |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, text read | Coefficient fields and three families |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes, text read | Costs and compatible prices |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, text read | Thermal families and the two statements |
| 7.3 | ArithmeticTensorProductFormula §1.3 | open head | yes, text read | Laws of the Gaussian width |
| 7.3 | ArithmeticTensorProductFormula §4.1 | open head | yes, text read | Finiteness, constants, atoms and reindexing |
| 7.3 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause labels | Faces, cuts, products, scalars and shifts |
| 7.3 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause labels | Sums and copies |
| 7.3 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 7.3 | ArithmeticTensorProductFormula §4.5 | open head | yes, heading and cited clause labels | Bounds, local matrices, expansions and homogenei |
| 7.3 | ArithmeticTensorProductFormula §4.6 | open head | yes, heading and cited clause labels | The scored price as a limit |
| 7.3 | ArithmeticTensorProductFormula §6.2 | open head | yes, heading and cited clause labels | Rules of comparison |
| 7.3 | ArithmeticTensorProductFormula §7.1 | open head | yes, text read | The limit, normalisations, determinants, shifts  |
| 7.3 | ArithmeticTensorProductFormula §7.2 | open head | yes, heading and cited clause labels | Labels, faces and comparison |
| 7.3 | ArithmeticTensorProductFormula §7.3 | open head | yes, heading and cited clause labels | Translation, convexity, frames, collapse and hom |
| 7.3 | ArithmeticTensorProductFormula §7.4 | open head | yes, heading and cited clause labels | Soft maxima at large width and countable soft ma |
| 7.3 | ArithmeticTensorProductFormula §7.5 | open head | yes, heading and cited clause labels | Tagged sums |
| 7.3 | ArithmeticTensorProductFormula §8.1 | open head | yes, heading and cited clause labels | Fees of products, wires and concatenations |
| 7.3 | ArithmeticTensorProductFormula §8.2 | open head | yes, heading and cited clause labels | Fees of partitions |
| 8.1 | ArithmeticTensorProductFormulaPartIV §5.2 | open head | yes, heading and cited clause labels | Soundness of payments against exact prices |
| 8.1 | ArithmeticTensorPricesPartII §8.4 | open head | yes, text read | Dual-test prices |
| 8.2 | ArithmeticTensorProductFormula §2.2 | open head | yes, heading and cited clause labels | Layouts and local matrices |
| 8.2 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause labels | Prices at a tariff |
| 8.2 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause labels | Sums and copies |
| 8.2 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 8.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, text read | Thermal families and the two statements |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.1 | open head | yes, heading and cited clause labels | Adelic comparison |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.2 | open head | yes, heading and cited clause labels | The Euclidean product formula of the manuscript  |
| 2.2 (route, not on *Needs:*) | ArithmeticTensorProductFormulaPartV §6.4 | neither on main nor in an open pull request | not read here | meshes where a flat fails: D01 |
| 2.2 (route, not on *Needs:*) | ArithmeticTensorProductFormulaPartV §7.3 | neither on main nor in an open pull request | not read here | valid frames, the orientation class: D01 |
| 2.2 (route, not on *Needs:*) | ArithmeticTensorProductFormulaPartV §10.1 | neither on main nor in an open pull request | not read here | the barrier class: D01 |

Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII and ArithmeticTensorProductFormula (open, by vocabulary; ArithmeticTensorProductFormulaPartII by its scope paragraph on flats), ArithmeticTensorPrices (main) and ArithmeticTensorProductFormulaPartIII (by results); nothing shared: Part IV §8.1 and Part I §5.4 name this roadmap as the owner of the diagonal step, the induction and the strip theorem, and Part III states the arithmetic statements only given flats. The one shared id, ArithmeticTensorPrices §8.6, is D02.

Source independence: 11 passages compared with 3 sources (8.1 against ATG Theorem 5.8 with the paragraph after it and Section 15.4; 8.4 against OAI26RHE Definitions 3.22 and 3.28; the opening of Layer 1, 4.2, 4.3, 5.3, 6.1 and 7.1 against the docstrings and statements of Close.lean, ReductionAPI.lean, Limit.lean, Corner.lean, Prob.lean and System.lean), none copied; the longest shared runs are 6 to 8 words, in reported assertions of a manuscript ("the same convexity, distance and width"); largest share OAI26lib, 22 of 26 locator lines; contents compared with ATG (Sections 6–8 and 9–15 against Layers 1–2): independent. The library is a file tree with no order of chapters, and the order of the layers is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

Research link: Layers 1–2 close the induction on the dimension of a flat that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 removes the flat from the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both unrefereed; rests on the README and those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: openai/math at 25d68c0 carries 1.5, 2.2(c), 3.1 and 5.4 (files opened); 2.3 is derived here from 2.2(c). Field: mathematics, number theory. Authors: OpenAI; no match with the pull request's author.

## Not verifiable

- Library files not opened in this review: Fl/Diag/Program.lean, Plant.lean, Dispatch.lean, Trial.lean and the files behind 1.3; the files of T/Strip other than Corner.lean, of T/Bridge other than PF.lean and of T/Apply other than Prob.lean; T/Cool/Side.lean, Price.lean and Law.lean; T/Score/Dominates.lean; T/Backing/Make.lean. The routes of 1.2–1.4, 5.3 (its seven steps) and 6.2 (its five steps) were read as outlines only.
- The consumers named in 7.3 (BSD/RADCOM/Join/Part02.lean and Part03.lean, C02/Sep/CrossUpper.lean) were not opened, so the sentence on which classes they take from the bundle is unchecked.
- ArithmeticTensorProductFormulaPartV is neither on main nor in an open pull request; its three sections were not read here (D01).
- The targeted Lake build was not rerun; `lake env lean` on the file was.

## Source issues

- none

## For the human reviewers

- Sequencing (D01): the route of 2.2(c) cites ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii) and 10.1 (README lines 206–209, 219, 225); that roadmap is neither on main nor in an open pull request, and the *Needs:* line of 2.2 does not list it.
- Statements written here with no declaration in the collection's library: 2.1(a′), 2.3, 4.4(iii) and 3.1 for every number field (README lines 184, 246, 272, 379); the nearest printed form of 2.3 is ATG Corollary 5.9 (p. 16), for modular spectral functionals.
- End goals: the Summary (line 3) names zeros on Re s = 1, rank equal to order at s = 1 and finiteness of Ш as reached by the unrefereed collection from named inputs.
- Licence: the four sources lie in one repository recorded in the manifest as Apache-2.0 with an unfilled copyright line; not re-checked here.
