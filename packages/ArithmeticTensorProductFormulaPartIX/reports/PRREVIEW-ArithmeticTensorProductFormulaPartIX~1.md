# Review of ArithmeticTensorProductFormulaPartIX (pull request #8262 at 8c735ef)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The headline 2.2(c), flats over ℚ in every dimension, takes three of its inputs from ArithmeticTensorProductFormulaPartV, which is neither in the repository nor in an open pull request, and the *Needs:* line of 2.2 no longer lists them, so nothing holds this pull request behind that roadmap; this re-raises a point the board had settled, because the reason given then (Part V not yet placed in the merge order) no longer holds. The mathematics I recomputed stands: the sampled locators hold in the collection's library and manuscripts, every Check I evaluated and the Hölder addition to ArithmeticTensorPrices recompute, the restated definitions agree with the suppliers' Lean files, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, and the order of this pull request relative to Part V is left to the human reviewers.

## R01 (P2) — The route of the headline 2.2(c) takes three inputs from ArithmeticTensorProductFormulaPartV, which is in neither the repository nor an open pull request, and the *Needs:* line of 2.2 does not list them

Re-raised: F01

2.2(c) is the result that Layer 3, Layer 7 and ArithmeticTensorProductFormulaPartX rest on. Its route takes the barrier class (B) from ArithmeticTensorProductFormulaPartV §10.1, and the instances behind (F) and (S) from that roadmap's §6.4(e) (meshes) and §7.3(iii) (valid frames): see the route (lines 206–209), the paragraph at line 219 ("(c) takes them as the route above names them and is stated given them, as its Status says"), the Status line (225) and the supplier contracts (818–822). The *Needs:* line of 2.2 (line 221) and the Layer 2 Dependencies (line 262) list none of the three, and the merge order and the section check read only those lines. So nothing ties this pull request to Part V: if it merges first, the repository holds a headline whose route cites three sections no reader can open. The filed text (board issue 40875, §2, its Needs) lists Part V §10 among the needs of the induction.

How I know: ArithmeticTensorProductFormulaPartV is not on main and is not among the open roadmap pull requests. It exists only as a design on the board, whose §§6.4(e), 7.3(iii) and 10.1 do state what 2.2 uses (meshes where ℝ^k carries no flat, valid frames, and no trip at any scale of dimension k given (F_k)). The section check run on this README reports 0 findings and does not list Part V among the roadmaps it read. The earlier repair marked this point not actionable in the package, because placing Part V before this roadmap in the merge order was the maintainers' decision. That decision has since been taken: the board's merge order now lists ArithmeticTensorProductFormulaPartV directly after ArithmeticTensorProductFormulaPartVIII and ahead of Part VII and this roadmap, and its design is accepted. What remains is a matter of sequencing, so the reason no longer holds.

Smallest change: once Part V's pull request is open, add `ArithmeticTensorProductFormulaPartV §§6.4, 7.3 and 10.1` to the *Needs:* line of 2.2 and to the Layer 2 Dependencies. Nothing else in the README changes, because the route, the Status and the contracts already cite these with signs. Until then this pull request waits behind Part V (see C02 for the description).

## C01 — ArithmeticTensorPrices §8.6 is the id of two additions

This pull request adds ArithmeticTensorPrices §8.6, "Hölder's inequality for soft maxima". The open ArithmeticTensorProductFormula pull request (#7719) adds its own §8.6, "Archimedean local prices", with §8.7 after it, to the same Layer 8. The second to merge renumbers its addition and its citations. The generated merge-order block of the description lists #7719 as a revision whose numbering this README cites. It does not: the README cites only its own §8.6. If #7719 merges first, this unit becomes §8.8, and the citations at README lines 32, 472, 484, 523, 748 and 858 follow it.

## C02 — The description calls every roadmap it does not list a consumer, but one of them is a prerequisite

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." ArithmeticTensorProductFormulaPartV is named in the README as the source of three inputs of 2.2(c), with its own entry under the supplier contracts (line 818). It is a prerequisite, and it is neither on main nor in the merge-order list. A sentence that would be right: "… everything else named in the README is a consumer, except ArithmeticTensorProductFormulaPartV, a prerequisite of 2.2(c) that is not yet a pull request."

## N01 — The addition to ArithmeticTensorPrices leaves that roadmap's Layer 8 Dependencies and its Downstream consumers without a line for it

The Layer 8 Dependencies paragraph of ArithmeticTensorPrices lists 8.1–8.5 one by one and now omits 8.6, and its Downstream consumers do not name this roadmap. Would add a sentence "8.6 uses 8.1 and Mathlib's Hölder and Young inequalities" and a consumer entry naming 5.3 here.

## Questions for the author

- 5.4(e)(ii) asks for a full tariff, and the Conventions (line 31) single it out as the one clause of Layer 5 that does. Yet its route uses only ArithmeticTensorProductFormula §7.1(b), which 5.1 states at every tariff. Is fullness used elsewhere on the library's route (T/VolAPI.lean, `strip_left`, asks `[C.Full]`), or does the clause hold at every tariff? I did not open T/Strip/Corner.lean (`corner_swap`) to settle it.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 loading | plan on one input bit, command m at 1, none at 0; library `load_plan` | M(a, 1) = 1 with the flag, 2 without; rows E/H/J⁴ = ⌊E/(H·J⁴)⌋; display map of E/J⁵ gates | holds, matches `load_plan` | none |
| 1.3 compilation | φ ≡ 1; rule b = ¬b; b(v, l) = b(v, l + δ) with δ of order 2; `compile` | 2^(H·\|Γ\|) guesses against \|coeff\| ≤ 2^(6E·s⁴⁰⁰); 0 and 2-per-orbit solutions; \|R\|, \|Γ\| ≤ E/H·s³⁶⁰ | holds; bound on Γ needed | none |
| 1.4 test network | f with no instruction; `test_graph` | ω_f = 0, so g(υ, x) = ε_υ(x); library: eval = echoAll + machine(software, weight f) | holds | none |
| 1.5 diagonal step (headline) | r = 2, k = 1 in the payment and precision Checks | 8k·r⁻¹⁰⁰⁰ ≤ r⁻⁹⁹⁰ (8 ≤ 1024); r⁻⁵⁰⁰ + r⁻⁹⁹⁰ ≤ r⁻¹⁰⁰; 2k·r⁻⁹⁰⁰ < r⁻⁵⁰⁰ | true | none |
| 2.1 induction step | k = 0; library `step` | no scale of dimension 0, so Large₀ holds for every predicate; `step` uses each class at k with 1 ≤ k | holds | none |
| 2.2(c) flats (headline) | ℝ⁰; ℝ¹ along x ↦ (x₁, 0) and x ↦ (2x₁, 0); `Flats/Spec.lean`, `Flats/Proof.lean` | d = 0 on a point; wire between 0 and 3 on q letters costs 3·log₂ q; 2\|a − b\| is no flat; API: ∃ p over ℚ, p.d = dist | statement holds; Part V inputs outside the repository | R01 |
| 2.3 | ℝ² with V the first axis; F = {0} | ‖π(0) − π(3, 4)‖ = 3 ≤ 5; (0, 1), (3, 1): 3 = 3; c·flat along x₂ gives d = c, unbounded | holds; bound D needed | none |
| 3.1 arithmetic statements (headline) | ℚ(√2), ℚ(i); dim E = 0; `#check` | ℚ(√2): ι(K) ⊂ ℝ, so the ℂ-family is not dense, completions are; ℚ(i): dense; `1 ≤ finrank ℝ E` | holds; Lean equals README | none |
| 4.1 dilation limits | A = ℚ, \|·\|₃, λ = 1, T = diag(1, 3), ‖x‖ = 1 | q(a) = log₂(1 + 3^(−1/a)) = 0.017702, 0.415037, 0.992097 at a = 1/4, 1, 100; limits 0 and 1; bound 1 | holds | none |
| 4.2 reductions (definitions) | trivial norm; ‖x‖ > 1 | O = K, κ = K, x̄ = x, and P↓ = P↑ = P for exact P; junk x̄ = 0 excluded by ‖T_x‖ ≤ 1 | consistent | none |
| 4.4 reductions exist | ℚ with the 3-adic norm and a tariff of \|·\|₂; scalars c | P↓(2̄) = 0 > P(2) = −λ·ln 2, so (i) needs abv = norm; λ·ln\|c\| ≤ 0 exactly when \|c\| ≤ 1 | holds; hypotheses needed | none |
| 5.1 rules at every tariff | ℝ with the flag on, T = (3, 4); wire_a; `Volume/Transport.lean`, `Score/Base.lean` | soft_(λ/2)(λ ln 3, λ ln 4) = 1.609438·λ = λ ln 5, maximum 1.386294·λ; v(wire_a) = 0; no `C.Full` hypothesis | holds | none |
| 5.2 backings | A = c ≠ 0 a scalar; A the identity; `Backing` | both sides charge\|e(c)\| + P(T); Q(identity) ≥ 0 by ArithmeticTensorPrices §9.1; library bound identical | holds | none |
| 5.3 strip for one price | G = [[1, 0], [1, 1]], H = diag(2, 3); O = D = ∅ | left side ln 6 + ln 2 = 2.484907 = ln 12; Gram volume of the three rows 12; product rule, error ≥ 0 | holds | none |
| 5.4 strip theorem (headline) | r = 1, s = {(1, 0)}; factor swap; `Strip.lean` | unit = 1 + 3·0 = 1; rows H×(I⊔O) ⊔ P×I ↔ I×(H⊔P) ⊔ O×H; StripAPI instance from backings | holds | none |
| 6.1 laws of a thermal family | point mass at P₀; `Apply/Prob.lean` | ⟨f⟩ = f(P₀), support {P₀}; Riesz extension on bounded functions, cone of a.e. nonnegative ones | holds | none |
| 6.2 coupon above 2 | d = t = 1; grid d, t ∈ [0.05, 10] | 0.111572 ≤ 0.346574; largest left minus right on the grid −0.000057; via ln cosh y ≤ y²/2 | holds | none |
| 7.1 systems | one-element layout, scalar c; `System.lean` | t·ln\|c\|_v ≤ 0 exactly when \|c\|_v ≤ 1; fields good, upper_fin, upper_inf, pf, realized match the clauses | holds | none |
| 8.1 ATG locators | Def 5.1, Prop 5.7, Thm 5.8, Cor 5.9, Cor 8.5, §9, §15.4; OAI26RHE §3.2.2 | pp. 12, 15, 16, 16, 33, 34, 72–73 (Kleene on p. 73); §3.2.2 (p. 141) takes d-flats from Thm 5.8 | hold | none |
| 8.3 | ACT Thm A.1; OAI26RHE Thm 3.27 | p. 6 and p. 125; Part III §§16.1–16.2 exist at its head | hold | none |
| 8.4 | OAI26RHE Defs 3.22, 3.28, 3.53, §§3.2.1.2, 3.10, Def 3.151, Lem 3.152, §4.47 | pp. 121, 125, 175, 126, 301, 304, 304, 462; Def 3.28: limit r ↓ 0, lift-independent, P_res ≤ P | hold | none |
| ArithmeticTensorPrices §8.6 (addition) | (0,0),(0,0); (1,0),(0,1); w = 0; entries −∞; 100000 random families | 2 = 2; 3 < 3.169925; 2 ≤ 2.584963; −∞ ≤ 0; no violation; normalised c′ exact every time | holds | C01 (id only) |

Downstream use: 2.2(c) flats over ℚ on every ℝ^k, 5 clauses: k ∈ ℕ → ℕ; ℝ^k → Mathlib `EuclideanSpace ℝ (Fin k)`; dual-test price over ℚ → ArithmeticTensorPricesPartII §8.4; wire pseudometric → ArithmeticTensorPricesPartII §8.4(a), ArithmeticTensorProductFormulaPartIII §2.1; route → 2.1, 1.5, ArithmeticTensorProductFormulaPartVII §11.1(i), ArithmeticTensorProductFormulaPartVIII §14.2(c), ArithmeticTensorPricesPartII §8.4(d), and ArithmeticTensorProductFormulaPartV §§6.4, 7.3, 10.1 (board design only: R01). Lean: not statable, dual-test prices exist at no pin nor in ArithmeticTensorPricesPartII's Lean file (checked).

Downstream use: 3.1, 6 clauses: number field K → Mathlib `NumberField`; dim E ≥ 1 → Mathlib `Module.finrank`; exact price → ArithmeticTensorProductFormula §2.3 (`IsExactPrice`); family dense at infinity → ArithmeticTensorProductFormulaPartIII §1.1 (`CoeffFamily.DenseAtInfinity`); thermal family → ArithmeticTensorProductFormulaPartIII §1.3(d) (`IsThermalFamily`); route → 2.2(c) and ArithmeticTensorProductFormulaPartIII §15.1(a). Lean: stated; the probe needed only `[MeasurableSpace E] [BorelSpace E]` for the width, a representation detail.

Downstream use: 5.4(e)(i) strip theorem, 4 clauses: field K → Mathlib `Field`; nonarchimedean tariff → ArithmeticTensorProductFormula §2.1 (`Tariff`, `arch = false`); law on Site → ArithmeticTensorProductFormula §5.4(c) (`Law`); good → ArithmeticTensorProductFormula §§5.1, 5.4(c) (`Law.IsGood`, `SatisfiesStrip`); route → 5.2(b)(i), 5.3, 5.4(d), ArithmeticTensorProductFormula §4.4(h). Lean: stated.

- Source locators checked against the text: 37 library files of OAI26lib at commit 25d68c0 (the sampled sections' files), 7 ATG, 12 OAI26RHE and 1 ACT locators, with printed pages.
- Library declarations opened at the pin: 13 Mathlib (among them `riesz_extension`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, `Submodule.starProjection_norm_le`, `IsCompact.inter_iInter_nonempty`, `Real.cosh_le_exp_half_sq`) and 6 Tau Ceti (`TauCeti.CoordTensor`, `Matrix.kroneckerPi`, `TauCeti.GlobalNumberFields.Place`, `NumberField.FinitePlace.relativeAbsValue`, `NumberField.FinitePlace.localDegree`, `TauCeti.softMaximum`, which has no Hölder inequality).
- Cross-roadmap citations resolved: 131 section ids in the text and 168 *Needs:* items, all at the open heads or on main; 42 cited clause labels found; Part V's three only at its board design.
- Automatic checks, run here: `depcheck: 95 roadmaps, 413 edges, 0 problem(s)`; `sections: 0 finding(s)` (Part V not among the roadmaps read); every check of the worker passed.
- Elaboration: `lake env lean` on Suggested.lean gives 10 warnings, all `declaration uses sorry`; `#check` of the ten theorems matches the README; the one-tactic probe (rfl, trivial, infer_instance, simp, aesop) closes none.
- Restated definitions compared with the Lean files of ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartIII at their heads: identical up to the name of the field variable.
- Filed text: 8 sections compared (board issue 40875, §§1–8); departures: none; 2.2(b) carries the hypothesis its filed Status names, and the filed citation of Part V §10 on §2's needs is carried in prose only (R01).
- `metadata.toml`: topic math.NT with `core = true`, correct for a number-theory roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, heading and cited clause | Scales |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.1 | open head | yes, heading and cited clause | Encodings and gate counts |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.3 | open head | yes, heading and cited clause | Cost rules |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, heading and cited clause | Pages, sockets and taggable workers |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.2 | open head | yes, heading and cited clause | Commands and plans |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open head | yes, heading and cited clause | Solutions and inputs |
| 1.2 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, heading and cited clause | Scales |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, heading and cited clause | Pages, sockets and taggable workers |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes, heading and cited clause | Prepared networks and unlanings |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.1 | open head | yes, heading and cited clause | Fast functions |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.2 | open head | yes, heading and cited clause | Socket and rail views; the return rail |
| 1.3 | BooleanCircuitsAndBitArithmetic §1.5 | open head | yes, heading and cited clause | Derivations |
| 1.3 | BooleanCircuitsAndBitArithmetic §3.1 | open head | yes, heading and cited clause | The unique solution |
| 1.3 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, heading and cited clause | Scales |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | open head | yes, heading and cited clause | Encodings and gate counts |
| 1.3 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes, heading and cited clause | Prepared networks and unlanings |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.2 | open head | yes, heading and cited clause | Sign sums, permutation calls and tagged funct |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | open head | yes, heading and cited clause | Cost rules |
| 1.4 | ArithmeticTensorProductFormulaPartIV §4.2 | open head | yes, heading and cited clause | Stable sorting, forward fill and batched look |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, heading and cited clause | Pages, sockets and taggable workers |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.2 | open head | yes, heading and cited clause | Commands and plans |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes, heading and cited clause | Prepared networks and unlanings |
| 1.4 | ArithmeticTensorProductFormulaPartIV §7.1 | open head | yes, heading and cited clause | Fast functions |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.3 | open head | yes, heading and cited clause | The bitonic merge |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.4 | open head | yes, heading and cited clause | The bitonic sorting network |
| 1.4 | BooleanCircuitsAndBitArithmetic §10.1 | open head | yes, heading and cited clause | Batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes, heading and cited clause | Scales |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes, heading and cited clause | Largeness |
| 1.5 | ArithmeticTensorProductFormulaPartIV §2.1 | open head | yes, heading and cited clause | Closeness of rationals and integer coefficien |
| 1.5 | ArithmeticTensorProductFormulaPartIV §5.1 | open head | yes, heading and cited clause | Paid functions |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes, heading and cited clause | Pages, sockets and taggable workers |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.2 | open head | yes, heading and cited clause | Commands and plans |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.4 | open head | yes, heading and cited clause | The compression property |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.2 | open head | yes, heading and cited clause | Socket and rail views; the return rail |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.3 | open head | yes, heading and cited clause | Acceleration |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.4 | open head | yes, heading and cited clause | Trips |
| 1.5 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes, text read | The four classes |
| 2.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes, heading and cited clause | Flats and their pull-backs |
| 2.1 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes, heading and cited clause | Largeness |
| 2.1 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes, text read | The four classes |
| 2.2 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes, heading and cited clause | Flats and their pull-backs |
| 2.2 | ArithmeticTensorProductFormulaPartIII §7.2 | open head | yes, heading and cited clause | Anchors from flats |
| 2.2 | ArithmeticTensorProductFormulaPartIII §14.1 | open head | yes, heading and cited clause | Thermal families from an anchor |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes, text read | Dual-test prices |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open head | yes, heading and cited clause | The inputs at m |
| 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes, heading and cited clause | Largeness |
| 2.2 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes, text read | The four classes |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.4 | open head | yes, heading and cited clause | Exact deployment |
| 2.2 | ArithmeticTensorProductFormulaPartIV §10.4 | open head | yes, heading and cited clause | The stamp class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVI §3.8 | open head | yes, heading and cited clause | Sound moves and strategies |
| 2.2 | ArithmeticTensorProductFormulaPartVI §7.4 | open head | yes, heading and cited clause | Strategies from meshes |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | open head | yes, text read | The library's form |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §6.3 | open head | yes, heading and cited clause | The pairing class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §7.5 | open head | yes, heading and cited clause | The radix class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §8.2 | open head | yes, heading and cited clause | Catalyst boxes and the box class |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §10.2 | open head | yes, heading and cited clause | The box theorem |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head | yes, text read | The speed class |
| 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes, heading and cited clause | Flats and their pull-backs |
| 2.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes, text read | Dual-test prices |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | open head | yes, heading and cited clause | Dual-test prices give price systems |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, heading and cited clause | Coefficient fields and three families |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, heading and cited clause | Thermal families and the two statements |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.1 | open head | yes, text read | Given a flat on E |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.2 | open head | yes, heading and cited clause | The statements (AP) and (BAP) |
| 4.1 | ArithmeticTensorProductFormula §1.3 | open head | yes, heading and cited clause | Laws of the Gaussian width |
| 4.1 | ArithmeticTensorPrices §8.1 | main | yes, text read | Soft maxima |
| 4.1 | ArithmeticTensorPrices §8.4 | main | yes, heading and cited clause | Width functions and local prices |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes, text read | Simple tensors and the entry bound |
| 4.1 | ArithmeticTensorPrices §9.2 | main | yes, text read | Sums, labels, wires and moving legs |
| 4.1 | ArithmeticTensorPricesPartII §1.1 | open head | yes, text read | Joint convexity |
| 4.1 | ArithmeticTensorPricesPartII §1.2 | open head | yes, heading and cited clause | Translation invariance and subadditivity |
| 4.1 | ArithmeticTensorPricesPartII §1.3 | open head | yes, text read | Tangent prices and residue prices |
| 4.2 | ArithmeticTensorProductFormula §2.1 | open head | yes, text read | Tariffs |
| 4.2 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause | Prices at a tariff |
| 4.2 | ArithmeticTensorProductFormula §3.1 | open head | yes, text read | Views |
| 4.2 | ArithmeticTensorProductFormula §3.2 | open head | yes, heading and cited clause | Scores, boxes and expansions |
| 4.2 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause | Scored prices, scored norms and tolls |
| 4.2 | ArithmeticTensorProductFormula §5.1 | open head | yes, text read | Generators |
| 4.2 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause | Hub prices and the volume per row |
| 4.2 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 4.3 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause | Prices at a tariff |
| 4.3 | ArithmeticTensorProductFormula §2.4 | open head | yes, heading and cited clause | Prices at nonarchimedean tariffs |
| 4.3 | ArithmeticTensorProductFormula §4.1 | open head | yes, heading and cited clause | Finiteness, constants, atoms and reindexing |
| 4.3 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 4.3 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 4.3 | ArithmeticTensorPrices §8.1 | main | yes, text read | Soft maxima |
| 4.4 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause | Scored prices, scored norms and tolls |
| 4.4 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause | Faces, cuts, products, scalars and shifts |
| 4.4 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause | Hub prices and the volume per row |
| 4.4 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 4.4 | ArithmeticTensorProductFormula §7.1 | open head | yes, heading and cited clause | The limit, normalisations, determinants, shif |
| 5.1 | ArithmeticTensorProductFormula §4.1 | open head | yes, heading and cited clause | Finiteness, constants, atoms and reindexing |
| 5.1 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause | Faces, cuts, products, scalars and shifts |
| 5.1 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause | Sums and copies |
| 5.1 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 5.1 | ArithmeticTensorProductFormula §4.5 | open head | yes, heading and cited clause | Bounds, local matrices, expansions and homoge |
| 5.1 | ArithmeticTensorProductFormula §7.1 | open head | yes, heading and cited clause | The limit, normalisations, determinants, shif |
| 5.1 | ArithmeticTensorProductFormula §7.2 | open head | yes, heading and cited clause | Labels, faces and comparison |
| 5.2 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause | Prices at a tariff |
| 5.2 | ArithmeticTensorProductFormula §3.2 | open head | yes, heading and cited clause | Scores, boxes and expansions |
| 5.2 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause | Faces, cuts, products, scalars and shifts |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, heading and cited clause | Coefficient fields and three families |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes, heading and cited clause | Costs and compatible prices |
| 5.3 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause | Scored prices, scored norms and tolls |
| 5.3 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause | Sums and copies |
| 5.3 | ArithmeticTensorProductFormula §5.1 | open head | yes, text read | Generators |
| 5.3 | ArithmeticTensorProductFormula §5.2 | open head | yes, heading and cited clause | Tagged sums and concatenations |
| 5.3 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause | Hub prices and the volume per row |
| 5.3 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 5.3 | ArithmeticTensorProductFormula §7.1 | open head | yes, heading and cited clause | The limit, normalisations, determinants, shif |
| 5.3 | ArithmeticTensorProductFormula §7.2 | open head | yes, heading and cited clause | Labels, faces and comparison |
| 5.3 | ArithmeticTensorPrices §8.1 | main | yes, text read | Soft maxima |
| 5.3 | ArithmeticTensorPrices §8.6 | this pull request | yes, text read | Hölder's inequality for soft maxima |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes, text read | The entropic regularizer and Hedge |
| 5.4 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 5.4 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 5.4 | ArithmeticTensorProductFormula §7.1 | open head | yes, heading and cited clause | The limit, normalisations, determinants, shif |
| 6.1 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 6.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, heading and cited clause | Thermal families and the two statements |
| 6.2 | ArithmeticTensorProductFormula §1.3 | open head | yes, heading and cited clause | Laws of the Gaussian width |
| 6.2 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause | Scored prices, scored norms and tolls |
| 6.2 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause | Sums and copies |
| 6.2 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 6.2 | ArithmeticTensorProductFormula §4.5 | open head | yes, heading and cited clause | Bounds, local matrices, expansions and homoge |
| 6.2 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause | Hub prices and the volume per row |
| 6.2 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 6.2 | ArithmeticTensorProductFormula §6.2 | open head | yes, heading and cited clause | Rules of comparison |
| 6.2 | ArithmeticTensorProductFormula §7.1 | open head | yes, heading and cited clause | The limit, normalisations, determinants, shif |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, heading and cited clause | Coefficient fields and three families |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes, heading and cited clause | Costs and compatible prices |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, heading and cited clause | Thermal families and the two statements |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes, text read | Independence of the field |
| 6.2 | LargeDeviations §6.1 | main | yes, text read | Finite alphabets |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes, heading and cited clause | Walsh characters |
| 7.1 | ArithmeticTensorProductFormula §3.3 | open head | yes, heading and cited clause | Scored prices, scored norms and tolls |
| 7.1 | ArithmeticTensorProductFormula §5.1 | open head | yes, text read | Generators |
| 7.1 | ArithmeticTensorProductFormula §5.3 | open head | yes, heading and cited clause | Hub prices and the volume per row |
| 7.1 | ArithmeticTensorProductFormula §5.4 | open head | yes, text read | Laws, tilings and good laws |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, heading and cited clause | Coefficient fields and three families |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, heading and cited clause | Thermal families and the two statements |
| 7.2 | ArithmeticTensorProductFormula §7.3 | open head | yes, heading and cited clause | Translation, convexity, frames, collapse and  |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes, heading and cited clause | Coefficient fields and three families |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes, heading and cited clause | Costs and compatible prices |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, heading and cited clause | Thermal families and the two statements |
| 7.3 | ArithmeticTensorProductFormula §1.3 | open head | yes, heading and cited clause | Laws of the Gaussian width |
| 7.3 | ArithmeticTensorProductFormula §4.1 | open head | yes, heading and cited clause | Finiteness, constants, atoms and reindexing |
| 7.3 | ArithmeticTensorProductFormula §4.2 | open head | yes, heading and cited clause | Faces, cuts, products, scalars and shifts |
| 7.3 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause | Sums and copies |
| 7.3 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 7.3 | ArithmeticTensorProductFormula §4.5 | open head | yes, heading and cited clause | Bounds, local matrices, expansions and homoge |
| 7.3 | ArithmeticTensorProductFormula §4.6 | open head | yes, heading and cited clause | The scored price as a limit |
| 7.3 | ArithmeticTensorProductFormula §6.2 | open head | yes, heading and cited clause | Rules of comparison |
| 7.3 | ArithmeticTensorProductFormula §7.1 | open head | yes, heading and cited clause | The limit, normalisations, determinants, shif |
| 7.3 | ArithmeticTensorProductFormula §7.2 | open head | yes, heading and cited clause | Labels, faces and comparison |
| 7.3 | ArithmeticTensorProductFormula §7.3 | open head | yes, heading and cited clause | Translation, convexity, frames, collapse and  |
| 7.3 | ArithmeticTensorProductFormula §7.4 | open head | yes, heading and cited clause | Soft maxima at large width and countable soft |
| 7.3 | ArithmeticTensorProductFormula §7.5 | open head | yes, heading and cited clause | Tagged sums |
| 7.3 | ArithmeticTensorProductFormula §8.1 | open head | yes, heading and cited clause | Fees of products, wires and concatenations |
| 7.3 | ArithmeticTensorProductFormula §8.2 | open head | yes, heading and cited clause | Fees of partitions |
| 8.1 | ArithmeticTensorProductFormulaPartIV §5.2 | open head | yes, heading and cited clause | Soundness of payments against exact prices |
| 8.1 | ArithmeticTensorPricesPartII §8.4 | open head | yes, text read | Dual-test prices |
| 8.2 | ArithmeticTensorProductFormula §2.2 | open head | yes, heading and cited clause | Layouts and local matrices |
| 8.2 | ArithmeticTensorProductFormula §2.3 | open head | yes, heading and cited clause | Prices at a tariff |
| 8.2 | ArithmeticTensorProductFormula §4.3 | open head | yes, heading and cited clause | Sums and copies |
| 8.2 | ArithmeticTensorProductFormula §4.4 | open head | yes, text read | Relocation, convexity and translation |
| 8.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes, heading and cited clause | Thermal families and the two statements |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.1 | open head | yes, heading and cited clause | Adelic comparison |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.2 | open head | yes, heading and cited clause | The Euclidean product formula of the manuscri |
| 2.2 (route, not on *Needs:*) | ArithmeticTensorProductFormulaPartV §6.4 | board design only | yes, cited clause | not in the repository: R01 |
| 2.2 (route, not on *Needs:*) | ArithmeticTensorProductFormulaPartV §7.3 | board design only | yes, cited clause | not in the repository: R01 |
| 2.2 (route, not on *Needs:*) | ArithmeticTensorProductFormulaPartV §10.1 | board design only | yes, text read | not in the repository: R01 |

Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartII (open, by vocabulary), ArithmeticTensorPrices (main), and ArithmeticTensorProductFormulaPartIII (by results), with Parts VI and VII besides; nothing shared: each names this roadmap as the owner of the diagonal step, the induction, the reductions and the strip theorem (ArithmeticTensorProductFormula §5.4 calls the strip theorem planned for a later part); the one shared id, ArithmeticTensorPrices §8.6, is C01.

Source independence: 10 passages compared with 3 sources (8.1 against ATG Theorem 5.8, its account of Sections 9–15 and Section 15.4, and against OAI26RHE Section 3.2.2; 8.2 against OAI26RHE Theorem 3.5; 8.4 against its Definitions 3.22 and 3.28; 1.1, 1.4, 5.2, 6.1 and 7.1 against the docstrings of Machine.lean, Dispatch.lean, Backing/Defs.lean, Apply/Prob.lean and System.lean), none copied; longest shared runs of 7 to 10 words, in reported statements the mathematics fixes ("jointly convex in the positions of the legs"; the statement of ATG Theorem 5.8); largest share OAI26lib, 22 of 26 locator lines; contents compared with ATG (Part III, Sections 9–15, against Layers 1–2): independent. The library is a file tree with no order of chapters, and the order of the layers is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

Research link: Layers 1–2 close the induction on the dimension of a flat that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 removes the flat from the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both unrefereed; rests on the README and those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: openai/math at 25d68c0 carries 1.5, 2.2(c), 3.1 and 5.4 (files opened); 2.3 is derived here from 2.2(c). Field: mathematics, number theory. Authors: OpenAI; no match with the pull request's author.

## Not verifiable

- The library files behind the outlines of 5.3 (T/Strip), 6.2 (T/Bridge apart from System.lean's `pf`) and the full proofs of 1.2 and 4.3 were not opened; those routes were read as outlines only.
- ArithmeticTensorProductFormulaPartV was read only as its design on the board; its sections are not in the repository.
- The targeted Lake build was not rerun; `lake env lean` on the file was.

## Source issues

- none

## For the human reviewers

- Sequencing (R01): whether this pull request waits for ArithmeticTensorProductFormulaPartV, which exists only as an accepted design on the board, placed ahead of this roadmap in the merge order (README lines 209, 219, 225).
- Statements written here with no declaration in the collection's library: 2.3, 2.1(a′), 4.4(iii) and 3.1 for every number field (README lines 246, 272); the nearest printed form of 2.3 is ATG Corollary 5.9 (p. 16), for modular spectral functionals.
- End goals: the Summary (line 3) names zeros on Re s = 1, rank equal to order at s = 1 and finiteness of Ш as reached by the unrefereed collection from named inputs; the end-goal roadmaps mention the family only in prose.
- Licence: the four sources lie in one repository recorded in the manifest as Apache-2.0 with an unfilled copyright line; not re-checked here.
