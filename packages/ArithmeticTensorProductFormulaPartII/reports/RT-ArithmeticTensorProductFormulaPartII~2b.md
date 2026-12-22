<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7940875122 -->
Red team round 2 pass b (claude) of 52c9ebc

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources, none shared beyond formulas and the phrase "sector price of a scored tensor"; largest share OAI26lib, cited in all 38 locator blocks against 7 for OAI26RHE; contents compared with OAI26RHE (cited places in the order §3.2.1.2, §3.3.3, §§3.4.3–3.4.4, (4.83)) and with the folders of OAI26lib (Layers 6–9 lie in one folder, Layer 2 in none): independent. The Needs lines force 3 before 4 and 5, then 6, 7, 8 and 9.

**Research link:** The targets are the tensor-price inputs of OpenAI's 2026 formal programme on elliptic L-functions: zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups. OAI26RHE pp. 176–180 carries the pressure of linear signals and the measure ν_t. This rests on the README's Summary and on OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions": the OpenAI collection carries the prices, devices, one-row formula, doubling and widths, which meets the tests of publication, personal mathematics and fit. Field: probability, tensor inequalities, metric geometry. ν_1 = B_0 is derived here from three statements of that collection about its own two measures. No refereed source was found.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The CN inequality for classes of pseudometrics, 4.5(f), is now also stated by ArithmeticTensorProductFormulaPartIII §6.1(a), so the clause has two statements and no single owner

   An implementer who meets the clause in either roadmap cannot tell which statement the library is to carry, and the later parts are told to cite 4.5(f) here while the open roadmap that precedes them cites its own copy.

   4.5 (README lines 600–618) states: for a class 𝒞 of pseudometrics as in ArithmeticTensorPricesPartII §6.2, a member d on I and o at fraction t between x and y, d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² for every z. Scope and ownership (lines 1335 and 1341) says that ArithmeticTensorPricesPartII owns it and that 4.5 states it here because it belongs after §6.2 of that roadmap.

   ArithmeticTensorProductFormulaPartIII, at the head of its open pull request, has a section "6.1 The CN inequality for classes of wire pseudometrics" (its README line 424). Its clause (a) has the same four hypotheses on 𝒞, the same fraction convention d(o, x) = t·d(x, y), d(o, y) = (1 − t)·d(x, y), and the same inequality. It gives the same route (step 2 of ArithmeticTensorPricesPartII §6.2), the same library locator (Family.cat) and the same remark that the clause belongs after §6.2. Its Scope lists "6.1, the CN inequality, beside ArithmeticTensorPricesPartII §6.2" among the sections it owns that belong beside a section of another roadmap (its line 1053). That roadmap was opened after round 1, so neither earlier pass could see it.

   The two texts were written independently, each by the rule that a statement belonging to a roadmap that is still a pull request is stated where it is needed. The first step of that rule is to cite a roadmap that already states it, and one now does. ArithmeticTensorProductFormulaPartIII cites no section of this roadmap on any Needs line (it names this roadmap twice, in prose, as "the later part"), so citing it from here creates no cycle.

   Smallest repair, in this package: keep 4.5 with its label (f), and turn its statement into the citation "the CN inequality for classes of pseudometrics, ArithmeticTensorProductFormulaPartIII §6.1(a)", with the proof still cited from ArithmeticTensorPricesPartII §6.2, step 2. Add ArithmeticTensorProductFormulaPartIII §6.1 to the Needs lines of 4.5 and to the supplier contracts, and change the two sentences of Scope and ownership (lines 1335 and 1341) to name that section. The route of 4.6 is unchanged: it applies the clause on {a, b, m, z}, and the cited clause has exactly the hypotheses it uses. The three Checks of 4.5 remain true of the cited clause (Euclidean equality 1 = 1, tripod 1 ≤ 3, ℓ∞ excluded by 4 ≤ 0). If the author holds instead that this roadmap is the owner, the README must say why, and ArithmeticTensorProductFormulaPartIII §6.1 must then become a citation of 4.5(f); that change lies outside this package.

**Summary.** Both findings of round 1 are repaired, and the repairs agree with the library file they describe; no repair introduced an error. No stated result, Check or Lean declaration was found false in this pass. One new finding: since round 1 the roadmap ArithmeticTensorProductFormulaPartIII has been opened as a pull request of the roadmap repository, and its §6.1(a) states the same theorem as 4.5(f) here, so the clause now has two statements and no single owner. Two small corrections and one format note do not block.

## Round 1, finding by finding

**Pass b, F01 (P2), Busemann convexity is not a closed condition: repaired.**
- 4.2(b) now has a second sentence (README line 523): "Both laws hold also for every function on S × S that is a limit, entry by entry along an ultrafilter, of pair distances of prices on S, where the field, the nonarchimedean absolute value and the width function may change along the limit."
- The *Limits* bullet of the route of 4.2 (lines 535–539) says that the hypothesis of Busemann convexity is a pair of equalities and gives the robust landscape estimate instead. The last bullet of the route of 4.6 (line 634) now reads "its members satisfy the laws by the second sentence of 4.2(b), on limits of tables".
- Checked against OAI26lib RankCircuits/PriceGeometry/Assembly.lean: `knot_convex` takes d in the closure of the price tables, bounds the wire values by those of the limit plus ε/2, obtains η from `landscape` and applies it to prices whose legs are `Near` fraction t; `convex` treats t = 0 and t = 1 by the triangle inequality; `laws` passes the crossing inequality to the closure as an inequality between limits. The README's description matches each step.
- The new Check of 4.2 (line 552) was recomputed. With sides 1 and diagonals 2 − 1/n, the triangle inequalities among three distinct points are 1 + 1 > 2 − 1/n and 1 + (2 − 1/n) > 1, strict for every n ≥ 1 (at n = 1 all six distances are 1). So a point at fraction t between a ≠ b is a (t = 0) or b (t = 1), and the law reduces to d(a, a′) ≤ d(a, a′), d(b, b′) ≤ d(b, b′) and, when a = b and a′ = b′, d(a, a′) ≤ (1 − t)·d(a, a′) + t·d(a, a′). At the limit, 2 = d(m, m′) ≤ 0 fails. The Check is true.

**Pass b, F02 (P2), insertion passed to the closure by 4.3(e): repaired.**
- The third bullet of the route of 4.6 (line 633) now extends each d_n by 4.4(d), bounds e_n(∗, x) ≤ t·d_n(a, b) + d_n(a, x), and takes a convergent subsequence. The Needs line of 4.6 (line 640) is "§§4.1, 4.2, 4.4 and 4.5", and the Dependencies of Layer 4 (line 661) agree.
- Checked against `insert_cl` in the same file: it bounds g(x, y) by the triangle inequality through a and takes an ultrafilter limit in a compact interval; it does not use the compactness of prices. On a finite set a sequence suffices, as the README has it.
- Instance: Euclidean plane, a = (0, 0), b = (2, 0), t = 1/2, x = (0, 2): e(∗, x) = √5 ≈ 2.236 ≤ 1 + 2.

**Small corrections and notes of round 1: all applied.**
- Needs lines: 1.4 reads "§§1.1, 1.2 and 1.3" (line 197), 2.1 "§§1.1, 1.3, 1.4 and 1.5" (line 291), 3.3 "§§3.1 and 3.2" (line 405), 8.2 "§§3.3, 3.5, 5.2, 6.3, 6.4, 6.7 and 8.1" (line 1201). All added sections are earlier ones.
- The Check of 4.3 (line 573) takes integers i ≥ 1 and a nonprincipal ultrafilter. Its claim that i·P_0 is a price "for the same absolute value" holds: 4.1(a) gives v^i, and a power of the trivial absolute value is trivial.
- The route of 4.3 (line 561) derives the entry bound P_i(L, T) ≥ ln max_x v(T(x)) from laws (1)–(4). The derivation is right: 1_(x = x₀) is the product over the finite support of the indicators of x ~_a x₀, so restriction to one entry is a pure kernel with entries 0 and 1.
- The seventeen Lean names are listed (line 1382); the Summary and the sentence on ArithmeticTensorPricesPartII in Scope and ownership are reworded (lines 3 and 1335).

## C01 — The list of downstream consumers describes one roadmap otherwise than its text, and five roadmaps that do not exist

A reader who follows the list finds nothing behind most of its entries.

- Line 1305 says that ArithmeticTensorProductFormulaPartIII "uses Layers 3 and 4". At the head of its open pull request it cites no section of this roadmap. Its Layer 3 states the recognition of the direct-sum law for books at every tariff itself, and remarks that at a nonarchimedean tariff this is the folding and direct-sum law of the crude prices of "the later part ArithmeticTensorProductFormulaPartII". Its §6.1 states the CN clause itself (S01).
- Lines 1306–1319 say in the present tense what ArithmeticTensorProductFormulaPartV, PartVI and PartX and PressureLawsAndTaggedPacketsPartII and PartIV "use", and that Part V "extends" 4.5(f). None of the five is on main, an open pull request or a package on the board. The same holds for "belong to the later parts of the family, Parts III–X" (line 1368), and for "later parts of its family state" and "construct the prices they need" in the Summary (lines 3 and 16). The base roadmap writes "are planned to state" in the corresponding sentence.

Would the author say "planned" for the five, and describe Part III by what it does at its head: it states its own form of folding at every tariff and compares it with 3.4 here?

## C02 — The remark of 3.4 that the tree has three cases of folding, all at the trivial absolute value, and that the general statement is "stated here and nowhere else", is out of date

Lines 446–451 list SpectralPointsOfPlacedTensors §§4.2 and 4.4, ArithmeticTensorPricesPartII §9.0 and PlanarPricesInPositiveCharacteristic §1.4, and then say that at every absolute value, charge and flag (iii) and (iv) are stated nowhere else. ArithmeticTensorProductFormulaPartIII §3.2(i), with its §3.3(ii), now states Split and Fold from a crude bound for books at every tariff, with nontrivial absolute values included. Where the two meet (a nonarchimedean absolute value, the flag of crude prices on, charge equal to the scale), it is the same law, as that section itself says.

Neither statement contains the other. The crude prices here allow the flag off (ℓ¹ row sums) at any absolute value, which no tariff has; the tariffs there allow the archimedean flag with ℓ² operator norms and the correction c_C, which no crude price has. One sentence would do: name ArithmeticTensorProductFormulaPartIII §§3.2 and 3.3 as a fourth case, at every tariff, and say which combinations of absolute value, charge and flag only 3.4 covers. The same line belongs in "Cases elsewhere in the tree" (line 1363).

## N01 — The unit added as StandardDistributions §3.11 states a relation among laws, which is the stated subject of that roadmap's Layer 4

Layer 4 of StandardDistributions opens by saying that it relates the scalar families of Layers 1–3 as pushforwards of product measures or as mixtures, and its §4.4 has the Laplace law as a difference of exponentials. Clause (a) of the new unit is such an identity. The filed text asks for the addition at §3.1, and the unit's needs are all met in Layer 3, so the placement stands as filed; a reviewer of the supplier may prefer the end of Layer 4.

## Questions for the author

- none

## Supplier citations

Every roadmap citation on a Needs line was resolved again at this head: on main, or at the head of the open pull request that adds the roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes | yes | same image and same restriction to E ∖ {0} |
| 1.1 | StandardDistributions Layer 11 (§11.6) | addition of this package | yes | (a)–(d) |
| 1.3 | StandardDistributions Layer 11 (§11.6) | addition | yes | (a) |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ(t·U) = Λ(U)/t |
| 1.4 | StandardDistributions Layer 11 (§11.6) | addition | yes | (b), (c), (d) |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | mass 1/c for a unit vector |
| 1.5 | StandardDistributions §3.1 | yes, main | yes | cdf at b > 0; scale ≤ 0 gives the zero measure |
| 1.5 | StandardDistributions Layer 3 (§3.11) | addition | yes | (b), with b ≠ 0 and x ≠ 0 |
| 1.5 | StandardDistributions Layer 11 (§11.6) | addition | yes | (a), countable sums |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes | yes | β, β_q, B_q, β*, σ_q, F_(q,s) |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes | yes | (a), (b) at s = 1/t, (c) |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes | yes | (f) at a > 0, (g) |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes | yes | (6): s-finite, no mass at 0, all x and a > 0 |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | (b); X = ∅ allowed |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | push-forward, any X |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | flag off: c_C = 0, maximum norm |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | six laws, any S and W |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes | yes | (d), first four clauses |
| 3.2 | ArithmeticTensorPrices §§8.1, 8.2, 8.3 and 8.4 | yes, main | yes | bits there, nats here |
| 3.4 | LargeDeviations §6.1 | yes, main | yes, in its route | the count of types, at most (n + 2)^(card α), and the multinomial size of a type class are steps of its route; its stated target is the probability bound |
| 3.5 | ArithmeticTensorPrices §9.2 | yes, main | yes | (a), (b) |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes | yes | the definition |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes | local price for the trivial absolute value at w_p |
| 4.1 | ArithmeticTensorPrices §9.2 | yes, main | yes | (b), (d) |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws as stated there |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes | yes | |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes | yes, in step 2 of its route | same weights and fraction convention; see S01 for the second statement of the clause |
| 4.5 | CATZeroSpaces §1.1 | yes, main | yes | t = 1/2 |
| 4.5 | CATZeroSpaces §6.2 | yes, main | yes | parallelogram law |
| 5.2 | LargeDeviations §6.1 | yes, main | yes, in its route | as in 3.4 |
| 5.3 | ArithmeticTensorPrices §9.2 | yes, main | yes | (a) |
| 5.4 | ArithmeticTensorPrices §9.2 | yes, main | yes | (c) |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes | yes | (m), second statement |
| 5.4 | LargeDeviations §6.1 | yes, main | yes, in its route | as in 3.4 |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | legs of dimension ≥ 2 at fraction t |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes | yes | (7); 7.4 checks integrability in a |
| 8.2 | ArithmeticInterpolationDeterminants §1.1 | yes, main | yes | |
| 8.2 | ArithmeticInterpolationDeterminants §1.3 | yes, main | yes | over every commutative ring; (−1)^(mn) at the nodes 0 and −1 |
| 9.1 | ArithmeticTensorProductFormula §1.1 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §1.3 | yes | yes | (a) |
| 9.1 | StandardDistributions Layer 11 (§11.6) | addition | yes | (d) |
| 9.2 | ArithmeticTensorProductFormula §1.2 | yes | yes | (c), first clause |
| 9.2 | ArithmeticTensorProductFormula §1.3 | yes | yes | (a) |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | |

Comparisons, not needs, also resolved: ArithmeticTensorPricesPartII §§8.4(c), 8.4(d) and 9.0; PlanarPricesInPositiveCharacteristic §5.2; SpectralPointsOfPlacedTensors §§4.2, 4.4 and 8.3 (its five laws are monotonicity, intersecting submodularity, joint convexity, the pair values and the triangle bound, as 9.2 says); ArithmeticTensorPrices §9.1; ThetaSeries Layer 1.

## Dependency and section checks

```text
depcheck: 76 roadmaps, 273 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against b8c187ef6f48 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The only citations found nowhere else are StandardDistributions §§3.11 and 11.6, the two additions of this package. ArithmeticTensorProductFormulaPartIII is not in the merge order; its Needs lines cite nothing of this roadmap.

## The adversarial pass: README statements

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | t = x = 1; t ≤ 0; dim 0 | ρ_1((1, ∞)) = 2Σe^(−n²/2) = 1.506628 < √(2π) = 2.506628; max(2/t, 0) = 0; all measures 0 | true | none |
| 1.2(a) | x = 1/2, 1, 2; the antitone step at x = 2, n = 1 | D = 0.999986, 0.913565, 0.499993; 1 − D(1/2) = 1.395·10⁻⁵ ≤ e⁻² = 0.135335; A/2 = 2π = 6.283 ≥ 2x + n + 1 = 6; 4x ≤ e^(1+x) is 8 ≤ 20.1 | true | none |
| 1.3(b) | t = x = 1; dim 0 | 1.506628 + D(1/√(2π)) = 1.506628 + 1.000000 = 2.506628; mass 0 ≤ 1/t | true | none |
| 1.4(c) | half-space of the image, any a | q is unchanged, and a·q/(at(1 − q)) = q/(t(1 − q)) | true | none |
| 1.4(d), (g) | n = 1, 2, 3, 4 | 1, Γ(3/2)/√π = 0.5, 1/π = 0.318310, Γ(5/2)π^(−3/2) = 0.238732; tail at n = 3: √(2π)·1.595769 = 4 | true | none |
| 1.5(e), (f) | t = a = ‖x‖ = 1; x = 0 | 1/(e − 1) = 0.581977 against 1; hinge 0.458675; both sides 0 | true | none |
| 2.1(a)–(e) | projection of ν_1 to a line; t = 2, ‖x‖ = 1; q = 1 | −(d/da)(1/(4 sinh²(a/2)))/(2πa) = cosh(a/2)/(8πa·sinh³(a/2)) = β(a); β(1/2)/16 = 0.318229 < 0.318310; B_1 = 0 | true | none |
| 3.1 | X = ∅; push-forward along a constant map | layout; atom at the image point | true | none |
| 3.2(b) | entry size; usual absolute value on ℚ; one-entry restriction | five laws hold at W = 0; operator norm 2 with entries 1; the indicator of x₀ is a product over the support | true, nonarchimedean v needed | none |
| 3.3(i), (ii) | ℓ¹ size on ℚ; m = 2; flag off and flag on at one site, usual absolute value | c = 1 ≤ 2; j·ln 2 = 0.693 ≤ 2·ln 2; flag off forces w_P({a}) = k (kernels (1/2, 1/2) and (1, 1)); flag on forces w_P({a}) = 0 and k = 0 | true | none |
| 3.4(iii), (iv) | scalars c_i = 1 on the one-point layout, m terms; empty family; width 0 | k·ln m ≤ w·ln m holds since w = k (flag off) or k = 0 (flag on); −∞ = −∞; maximum | true | C02 (remark) |
| 3.5(v), (vi) | k = 0 with v nontrivial; k < 0; k = 2, usual absolute value; two sites | rescaling the factors gives law (4); k < 0 forces v trivial; 4 > 2; g·ln 2 = soft_g(0, 0) | true | none |
| 4.1(a) | constant f; r·P at r = 1/2; extension along a non-injective f | entry size, ln 2 against 0; soft_(rW)(r·x) = r·soft_W(x); grouped label ≈ label of dimension 2 | true | none |
| 4.2(b) | ℓ¹ square; d_n with diagonals 2 − 1/n, n = 1, 2, large | 2 ≤ 0 fails; all cases of the law trivial for d_n; quadrilateral inequality 2(2 − 1/n)² ≤ 4 fails for n ≥ 2, consistent with 4.6 | true | none |
| 4.3(e) | i·P_0 along a nonprincipal and a principal ultrafilter; entry bound | i·ln 2 → +∞; limit 3·ln 2 at i = 3; ln(1/3) = −1.098612 on both sides for the entry size | true | none |
| 4.4(d) | t_i = 0; a_i = b_i | d_Q(a_i, i) = 0; both distances 0 | true | none |
| 4.5(f) | plane; tripod; ℓ∞; the Tau Ceti inequality | 1 = 1; 1 ≤ 3; 4 ≤ 0 false; same weights as `TauCeti.IsGeodesicSegment.dist_sq_le` | true | S01 (ownership) |
| 4.6(c) | t = 0, 1; a = b; route on the closure | d(a, z)² ≤ d(a, z)²; d(m, z) ≤ d(a, z) by the triangle inequality; closure, pull-backs, multiples, insertion and laws each checked against the library term | true | none |
| 5.1, 5.2 | {0, 1}² with score x₁·x₂; T = 0; one letter; local bijection | 1 ≠ 0; −∞; ln v(c) + w(x); a local bijection of layouts is a product of bijections of classes | true | none |
| 5.3(e), (f) | n = 0; T ⊗ 0 with infinite value; I = ∅; w = (0, 3) | 0 = 0; −∞ + ∞ = −∞; −∞; ln(1 + e³) = 3.048587 | true | none |
| 5.4(g), (h) | D = 0; a = b; geometric series | sup w; D = W({a}) = 0; −ln(1 − e⁻¹) = 0.458675 | true | none |
| 6.3(a)–(e) | f(c) = (c, 0), x = 0; power rule n = kq + j | −∞ against ≥ 0; a·j ≤ b·j + abs(a − b)·k | true | none |
| 6.4(f), 6.8 | F = ∅; one tap (2, 1); two taps; equal scores at D > 0; shift of scores | 0; 1.865504; 3.731009; ≥ D·ln N for all N; the two scores agree on the support and 5.2(d) gives both inequalities | true | none |
| 6.5(g), (h) | empty sets; Euclidean profiles A = max(r, H), B = max(q, F), G | 0 ≤ model(r, {q}); max(A, G) + B ≤ max(A, B) + max(B, G) in both cases G ≤ A and G > A | true | none |
| 6.6, 6.7 | t = 0, m = p; billing | equality; −1/t = −2/(2t) | true | none |
| 7.2(a), 7.3(b) | F = {r}; gain of F ∪ (F + u₀); the bound of the route at fraction t | hc(‖y₀‖, −b₀/T); gain_F + (⟨y₀, k⟩ + b₀)⁺; hc(‖y₀‖/t, −b₀/(tT)) = (1/t)·hc(‖y₀‖, −b₀/T) | true | none |
| 7.4(c), (d) | one tap at unit values; dim 0; integrability in a | 0.458675 on both sides; 0 = 0; π²/6 = 1.644934 | true | none |
| 7.5(e) | ray; strict case; raised score; the limit step | 0.917350 = 0.229338 + 0.688013; 0 ≤ 0.458675; 1.865504 > 0.917350; (1 − e)(s − eg) + e(s + g) = s + e²g | true | none |
| 8.1, 8.2 | one tap D = c₀ = t = 1; 100000 values of y in (0, 20); F = {r}; determinant | 0.932752 − 0.458675 − 0.693147 = −0.219070, within 1/2; abs(ln((1 + e^(−y/2))/2)) ≤ y/4 always; c = (score r − b)/2 ≥ 0; (−1)^(mn) | true | none |
| 9.1, 9.2 | {0, 1, 2}; triangle; F_2 at b = −2; dim 0 | 2 = 2; half the perimeter; sums 0 and 2·card s, so c = card s; 0 = 0 | true | none |
| §11.6 (addition) | point mass at c; ρ_∞ with f = ⟨x, ·⟩⁺; a = −1; f(0) | P(c·abs Z > a); √(2π)·(1/√(2π))/a = 1/a; needs abs a; f(0) = r·f(0) forces 0 | true | none |
| §3.11 (addition) | b = 1, a = 1 by quadrature; b = 0 | 0.183940 = e⁻¹/2 = 0.183940; total mass 1 against 0 | true | N01 (placement) |

## The adversarial pass: declarations of Suggested.lean

The file has no `variable` line: every binder is in the declaration's own signature. The elaborated types supplied with this head (44 declarations, none with a lost binder) were compared with the README; no Lean was run in this pass.

| declarations | section and context | instances and values | result |
| --- | --- | --- | --- |
| `gaussianScaleMixture`, `radialMixing`, `inverseMixing`, `nuMeasure`, `lambdaMeasure` | Layer 1; E finite-dimensional with a `MeasurableSpace` | t ≤ 0: `ENNReal.ofReal (2 / t)` = 0 (2/0 = 0); the index n + 1 ≥ 1; u = 1 gives radius 0, a null set | as README 1.1 |
| `exists_lambdaMeasure_eq_nuMeasure_add` | Layer 1; `BorelSpace`, 0 < t | dim 0: both measures 0, δ = 0 | true; not the formula for ∂_t, as its docstring says |
| `lambdaMeasure_eq_withDensity` | Layer 1; 0 < finrank | n = 1: Γ(1)·π⁰·‖x‖⁻²; n = 3: 1/(π‖x‖⁴); at x = 0 a null set | true |
| `integral_hinge_nuMeasure` | Layer 1; 0 < a, 0 < t | x = 0: integrand 0, right side 0·(…) = 0 | true |
| `Site`, `boseDensity`, `boseMeasure`, `nuMeasure_one_eq_boseMeasure` | Layer 2; no hypotheses | β as in ArithmeticTensorProductFormula §9.1; β(1) = 0.317084 = Σn²e⁻ⁿ/(2π) | true |
| `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `PriceFn` | Layer 3; lowest universe | X = ∅ is a layout; no sites forces at most one point; a kernel constant in y is pure | as README 3.1 |
| `softMax`, `logCharge` | Layer 3; `Fintype I` | empty family ⊥ at every width; w = 0 the supremum; r = 0 gives ⊥ | as Conventions |
| `IsCrudePrice`, `labelData`, `labelTensor`, `crudeWidth` | Layer 3; `Field K`, any absolute value | the ℓ¹ size on ℚ satisfies it with flag off, width 1 | as README 3.3 |
| `crudePrice_fold`, `crudePrice_direct` | Layer 3; s nonempty, layout of a finite type supported in s | I empty: ⊥ ≤ ⊥ and ⊥ = ⊥; X empty: ⊥ on both sides; ℓ¹: triangle inequality, equality on blocks | true |
| `IsPrice` | Layer 3; the nonarchimedean hypothesis and the two conditions on W are fields | the entry size at W = 0 satisfies it; W(s) is fixed by P through the label, W(s)·ln 2 = P(Δ_s(2)) | as README 3.2(b) |
| `price_dist_sq_le_of_between` | Layer 4; t ∈ [0, 1] | t = 0: equal sides; a = b: `{a, b}` = `{a}`, W = 0, conclusion by the triangle inequality | true |
| `IsLocalMap`, `SectorTrial`, `sectorPrice` | Layer 5; I finite and nonempty, A finite with a layout | T = 0: empty supremum ⊥; P is evaluated only at layouts of finite types | as README 5.1 |
| `modelData`, `modelScore`, `modelTensor`, `modelPrice`, `billedPair`, `thermalValue`, `IsGood` | Layer 6; F a `Finset` | two pairs at one site: that site sees both indices; billing a non-injective σ can merge pairs, as the README's set of billed pairs does; F = ∅: price 0 | as README 6.2, 6.7 |
| `profileGain`, `thermalValue_eq_integral_profileGain` | Layer 7; `IsGood`, 0 < T, E : Type | F = ∅: 0 = 0; one tap: 0.458675 on both sides; dim 0: 0 = 0 | true |
| `IsDoubling`, `isDoubling_thermalValue` | Layer 8; b a lower bound on `insert r F` | F = {r}: 0 ≤ c/t; the sums run over F, as in the library's proof | true |
| `gaussianWidth`, `width_image_eq_gaussianWidth` | Layer 9; s nonempty | s = {x}: 0 = 0; {0, 1, 2}: 2 = 2 | true |

Headline theorems of the README: 1.3(b), 1.4(g), 1.5(f), 2.1(a), 3.4(iii) and (iv), 7.4(d) for one price, 8.2 and 9.2(b); the file also states 4.6(c). All are stated, none through a stand-in, and the module docstring says that none is unstatable. None of the ten theorems follows from one library lemma, and every definition serves a headline: nothing is padding.

## Verified sound

- Declarations read: 44 (10 theorems, 34 definitions). Targets read: the 38 numbered sections of the README with all their clauses, Checks, Examples and Dependencies, and the two supplier units. Checks tested: all of the README and the five of the additions; every one with a number was recomputed, and none is false.
- Locators verified in OAI26RHE: 13 (the two paragraphs of §3.2.1.2 at pp. 127 and 130, §3.3.3 at p. 158, Definitions 3.54–3.59 at pp. 176–180, the three named paragraphs at pp. 178–180, equation (4.83) at p. 384). The manuscript's ν_t has the factor 2/t, as its projected density (1/t²)·Σ n·e^(−n·abs(r)/t) shows.
- OAI26lib files opened at the cited commit, with the cited declarations found: RankCircuits/PriceGeometry/Assembly.lean, RankCircuits/Bose/Assembly.lean, Doubling.lean and Flat.lean, RankCircuits/QPrice/Defs.lean, RankCircuits/ScoreSector/Defs.lean, RankCircuits/Momentum/Defs.lean. The constant c of 8.2 is the one the library's proof takes (OAI26lib line 46), for any lower bound b.
- Library names: all 45 Mathlib and Tau Ceti names in the README and the two additions were found at the pins. `TauCeti.softMaximum` is real-valued at inverse temperature β on `EuclideanSpace`, so `softMax` in `WithBot ℝ` is no copy of it. The pinned Tau Ceti has no Gaussian scale mixture with a general mixing measure and no Laplace law as a Gaussian mixture.
- Sibling citations checked: 44 rows above, and 9 comparisons.
- Supplier additions: ids 3.11 and 11.6 are the next free ones in their layers and are mentioned nowhere in StandardDistributions; both units have the form of the layer's last unit, a needs line, no record line, no source line and no gap, and each statement follows from its route.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number or machine path in the README, the Lean file or the additions. The change is confined to the package folder.
- Ownership against open work: searched by object. ArithmeticTensorProductFormulaPartIII shares the CN clause (S01) and a neighbouring form of folding (C02); its `Suggested.lean` uses another namespace, so no fully qualified name is declared twice. It states nothing on ν_t, sector prices, devices, the one-row formula or doubling.

Filed text: 9 sections compared; departures: none. (Board issue 40700. §6(c) is carried as `corrected: F02`, with f(1) = 1, and the instance K → K × K confirms the correction. The filed addition to InfinitelyDivisibleLawsAndTriangularArrays §3.2 is followed to ArithmeticTensorProductFormula §11.5(7), where that text now stands. The filed addition to ArithmeticTensorPricesPartII §6.2 is stated in 4.5; under the repair of S01 it is carried as a citation.)

Source independence: 13 passages compared with 2 sources, none shared beyond formulas and the phrase "sector price of a scored tensor"; largest share OAI26lib, cited in all 38 locator blocks against 7 for OAI26RHE; contents compared with OAI26RHE (cited places in the order §3.2.1.2, §3.3.3, §§3.4.3–3.4.4, (4.83)) and with the folders of OAI26lib (Layers 6–9 lie in one folder, Layer 2 in none): independent. The Needs lines force 3 before 4 and 5, then 6, 7, 8 and 9.

Research link: The targets are the tensor-price inputs of OpenAI's 2026 formal programme on elliptic L-functions: zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups. OAI26RHE pp. 176–180 carries the pressure of linear signals and the measure ν_t. This rests on the README's Summary and on OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions": the OpenAI collection carries the prices, devices, one-row formula, doubling and widths, which meets the tests of publication, personal mathematics and fit. Field: probability, tensor inequalities, metric geometry. ν_1 = B_0 is derived here from three statements of that collection about its own two measures. No refereed source was found.

## Not verifiable

- The T2 statements of Layers 3–8 rest on library proofs. Seven files were opened in this pass; the others named in the Locators lines were not, and nothing was built.
- No Lean was run in this pass; the elaborated signatures supplied with the head were read instead.
- The sentence of 9.2 that no roadmap states intersecting submodularity and the triangle bound for prices at a nontrivial absolute value is a negative about the whole tree; the closest roadmaps were searched and none does.

## Source issues

- none

## For the human reviewers

- Licence: `gaussianScaleMixture`, `radialMixing`, `SectorTrial`, `sectorPrice`, `billedPair`, `thermalValue`, `IsGood` and `IsDoubling` in `Suggested.lean` have the bodies of `blend`, `radialLaw`, `Trial`, `sector`, `billPair`, `thermal`, `Good` and `Doubles` in openai/math (Apache-2.0), under other names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "52c9ebc0093fc29f84aba88ba0c1f1606987faef", "job": "RT-ArithmeticTensorProductFormulaPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
