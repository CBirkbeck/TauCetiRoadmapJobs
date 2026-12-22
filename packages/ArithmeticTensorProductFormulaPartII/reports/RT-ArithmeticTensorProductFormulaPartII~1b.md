<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7935826326 -->
Red team round 1 pass b (claude) of 84fd5b4

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources, none shared; largest share OAI26lib, cited in all 38 locator blocks against 7 for OAI26RHE; contents compared with OAI26RHE (cited places in the order §3.2.1.2, §3.3.3, §§3.4.3–3.4.4, (4.83)) and with the folders of OAI26lib (Layers 6–9 lie in one folder, Layer 2 in none): independent. The Needs lines force 3 before 4 and 5, then 6, 7, 8 and 9.

**Research link:** The targets are the tensor-price inputs of OpenAI's 2026 formal programme on elliptic L-functions: zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups. OAI26RHE pp. 176–180 carries the pressure of linear signals and the measure ν_t. This rests on the README's Summary and on OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions": the OpenAI collection carries the prices, devices, one-row formula, doubling and widths, which meets the tests of publication, personal mathematics and fit. Field: probability, tensor inequalities, metric geometry. ν_1 = B_0 is derived here from three statements of that collection about its own two measures. No refereed source was found.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Busemann convexity is not a closed condition, so the route of 4.6 does not show that limits of distance tables satisfy the wire laws

   The last bullet of the route of 4.6 (README line 629) says that the members of the closed class "satisfy the laws by 4.2(b), which are closed conditions". The crossing inequality is closed. Busemann convexity is not: it is an implication whose hypothesis is a pair of equalities (z at fraction exactly t), and a limit can satisfy equalities that no term of the sequence satisfies. An implementer who follows the bullet will try to pass 4.2(b) to the closure by continuity and cannot. The hypothesis of 4.5(f) that the members satisfy both laws is then unproved, and with it 4.6(c), 6.6(j) and Layers 7 and 9.

   Witness, on the four points of the README's own Check in 4.2: p = (0, 0), p′ = (1, 1), m = (1, 0), m′ = (0, 1). Let d_n have the four sides equal to 1 and both diagonals d_n(p, p′) = d_n(m, m′) = 2 − 1/n.

   - For n ≥ 2 every triangle inequality between distinct points is strict (1 + 1 > 2 − 1/n and 1 + (2 − 1/n) > 1). So a point at fraction t between two distinct points is one of the two, with t = 0 or 1, and the law reduces to trivial cases. I enumerated all pairs of fraction triples: no violation at diagonals 3/2, 19/10 and 1999/1000.
   - The limit is the ℓ¹ square, with diagonals 2. There m and m′ are both at fraction 1/2 between p and p′, and the law asks 2 = d(m, m′) ≤ 0. The same enumeration finds 24 violations.

   The library does not argue by closedness. In RankCircuits/PriceGeometry/Assembly.lean, `knot_convex` applies the landscape estimate to prices whose points are only nearly at fraction t (an error η, eventually satisfied along the limit) and then lets the tables converge; `convex` and `laws` follow for every member of the closure. The filed text says this too (board issue 40700, §4, route of (b): both laws are carried to limits of distances, as (c) needs), and so does the last bullet of the route of 4.2 (line 535). The bullet in 4.6 contradicts it.

   Smallest repair, in two sentences.

   - In 4.2, after (b): "Both laws also hold for every limit of tables of pair distances of prices on a finite set of sites, where the fields, absolute values and widths may vary along the limit." The existing *Limits* bullet is its route, with the addition: "Busemann convexity is not a closed condition; the landscape estimate allows points nearly at fraction t, and this passes to the limit."
   - In 4.6, line 629: "its members satisfy the laws by the last clause of 4.2(b)."

   On the sequence above the repaired text is consistent: the d_n would have to be distance tables of prices, and the robust estimate shows that for large n they are not.

2. **F02** (P2) The route of 4.6 passes insertion to the closure by 4.3(e), which does not apply when the field and the absolute value vary

   The third bullet of the same route (README line 628) says that the class "allows insertion by 4.4(d), passed to the closure through 4.3(e)". The class consists of the tables of all prices over all fields. A sequence in it has fields K_n and absolute values v_n that change with n, and the class is closed under positive multiples precisely because r·P is a price for the different absolute value v^r (4.1(a)). But 4.3(e) (line 551) takes prices "on S at widths W_i for v": one field, one absolute value, one set of sites. For varying K_n the values P_n(L, T) are not even defined on a common set of tensors T, so there is no limit price. The step has no support as written, and the Needs line of 4.6 lists §4.3 for it alone.

   What is needed is weaker and elementary. Let d be a limit of tables d_n on a finite I. By 4.4(d) each d_n extends to a table e_n on I ⊔ {∗} with ∗ at fraction t between a and b. Then e_n(∗, x) ≤ t·d_n(a, b) + d_n(a, x) is bounded, so a subsequence of the e_n converges entry by entry. The limit lies in the closure and restricts to d, and the two equalities for ∗ pass to the limit. The library does this in `insert_cl` of RankCircuits/PriceGeometry/Assembly.lean: it takes an ultrafilter limit of the tables in a compact interval, and does not use `compact`, the library's form of 4.3(e).

   Smallest repair: replace the bullet by "it allows insertion by 4.4(d); for a limit of tables, the extended tables on I ⊔ {∗} are bounded, and a convergent subsequence has a limit with the same two fractions", and drop 4.3 from the Needs line of 4.6 (line 635). In the Dependencies of Layer 4 (line 656), "4.6 needs 4.1–4.5" becomes "4.6 needs 4.1, 4.2, 4.4 and 4.5". 4.3 itself stays, as 4.4 uses it for a fixed v.

**Summary.** Two findings, both in the route of 4.6 (the CN inequality for prices): one step rests on a false statement, and one cites a section that does not cover it. The stated theorem 4.6(c) stands and both repairs are short. No stated result, Check or Lean declaration was found false. Two small corrections and two format notes do not block.

## C01 — Three Needs lines omit a section that their text uses

The order of work is read from these lines, and none of the added edges makes a cycle.

- 3.3 (line 405) needs only §3.1, but the definition of a crude price takes "(1) and (2) of 3.2" (line 379). Add 3.2 there and in the Dependencies of Layer 3 (line 491).
- 8.2 (line 1195) applies 3.3(ii), a statement on crude prices, to the price P. That passage is 3.5(v), as the Check of 5.2 says at line 728. Add 3.5 there and in the Dependencies of Layer 8 (line 1217), or cite ArithmeticTensorPrices §9.2(b) for the label.
- 2.1 (line 291) uses the definitions of 1.1 in (e). Its second route of (c), and its Check on the limit density, use 1.3(b). Add 1.1 and 1.3 there and in the Dependencies of Layer 2 (line 309).

## C02 — In the route of 4.3, law (1) is not a closed condition, and the bound that saves it is not named

Line 556 says that the laws are closed conditions. Law (1) asks that P(L, T) is not −∞ for T ≠ 0, and real values can tend to −∞ (for example the values −i). The bound "through the pair distances" is an upper bound. The lower bound is the entry bound P_i(L, T) ≥ ln max_x v(T(x)) of ArithmeticTensorPrices §9.1, uniform in i because v is fixed. Adding "law (1) survives by the entry bound of ArithmeticTensorPrices §9.1", with that section on the Needs line, completes the step.

## N01 — Scope and ownership describes the publication state of another roadmap

Line 1329 says that ArithmeticTensorPricesPartII "is an open new roadmap, not on main, so it cannot receive an addition". The sentence becomes false when that roadmap is merged. "As a statement it belongs in ArithmeticTensorPricesPartII Layer 6, after §6.2; it is stated here for 4.6 and the later parts" says what a reader needs.

## N02 — Seventeen names of the Lean file do not occur in the README

They are `gaussianScaleMixture`, `radialMixing`, `inverseMixing`, `Site`, `boseDensity`, `prodData`, `IsSupportedIn`, `logCharge`, `labelData`, `labelTensor`, `IsLocalMap`, `SectorTrial`, `modelData`, `modelScore`, `modelTensor`, `billedPair` and `IsGood`. The paragraph *Lean statements* (lines 1366–1376) names the other definitions; one more sentence there would list these.

## Questions for the author

- none

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes | yes | same image, same restriction to E ∖ {0} |
| 1.1 | StandardDistributions Layer 11 (§11.6) | in this package's addition | yes | (a)–(d) |
| 1.3 | StandardDistributions Layer 11 (§11.6) | addition | yes | (a) |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ(t·U) = Λ(U)/t |
| 1.4 | StandardDistributions Layer 11 (§11.6) | addition | yes | (b), (c), (d) |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | mass 1/c for unit x |
| 1.5 | StandardDistributions §3.1 | yes, main | yes | cdf of the Laplace law |
| 1.5 | StandardDistributions Layer 3 (§3.11) | addition | yes | (b), with b ≠ 0 and x ≠ 0 |
| 1.5 | StandardDistributions Layer 11 (§11.6) | addition | yes | (a) |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes | yes | β, B_q, F_(q,s), β* |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes | yes | (a), (b), (c) |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes | yes | (f) at a > 0, (g) |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes | yes | (6), s-finite μ |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | (b), empty X allowed |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | push-forward |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | charge, c_C = 0, maximum norm with the flag off |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | (c), any S and W |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes | yes | (d), its first four clauses |
| 3.2 | ArithmeticTensorPrices §8.1 | yes, main | yes | soft maxima in bits |
| 3.2 | ArithmeticTensorPrices §8.2 | yes, main | yes | block families |
| 3.2 | ArithmeticTensorPrices §8.3 | yes, main | yes | flexible prices |
| 3.2 | ArithmeticTensorPrices §8.4 | yes, main | yes | width functions, local prices |
| 3.4 | LargeDeviations §6.1 | yes, main | yes | type-class sizes are in its route, and follow from the lemma at uniform μ |
| 3.5 | ArithmeticTensorPrices §9.2 | yes, main | yes | (a), (b) |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes | yes | definition and (a) |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes | trivial absolute value, width w_p |
| 4.1 | ArithmeticTensorPrices §9.2 | yes, main | yes | (b), (d) |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws, as definitions and plan |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes | yes | |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes | yes | step 2 of its route, same weights and fraction convention |
| 4.5 | CATZeroSpaces §1.1 | yes, main | yes | the case t = 1/2 |
| 4.5 | CATZeroSpaces §6.2 | yes, main | yes | |
| 5.2 | LargeDeviations §6.1 | yes, main | yes | as in 3.4 |
| 5.3 | ArithmeticTensorPrices §9.2 | yes, main | yes | (a) |
| 5.4 | ArithmeticTensorPrices §9.2 | yes, main | yes | (c) |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes | yes | (m), second statement |
| 5.4 | LargeDeviations §6.1 | yes, main | yes | as in 3.4 |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | legs of dimension ≥ 2 at fraction t |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes | yes | (7); its integrability in a is checked in 7.4 |
| 8.2 | ArithmeticInterpolationDeterminants §1.1 | yes, main | yes | |
| 8.2 | ArithmeticInterpolationDeterminants §1.3 | yes, main | yes | over every commutative ring, so over ℤ |
| 9.1 | ArithmeticTensorProductFormula §1.1 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §1.3 | yes | yes | (a) |
| 9.1 | StandardDistributions Layer 11 (§11.6) | addition | yes | (d) |
| 9.2 | ArithmeticTensorProductFormula §1.2 | yes | yes | (c), first clause, V the span |
| 9.2 | ArithmeticTensorProductFormula §1.3 | yes | yes | (a) |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | |

## Dependency and section checks

```text
depcheck: 74 roadmaps, 267 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against daa34787d2ff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The only citations found nowhere else are StandardDistributions §§3.11 and 11.6, the two additions of this package.

## The adversarial pass: README statements

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | tail of ρ_1 at 1; t ≤ 0; dim 0 | 1.506628 < √(2π) = 2.506628; ofReal(2/t) = 0; all measures 0 | true | none |
| 1.2(a) | x = 1/2, 1, 2; derivative step at x = 2, n = 1 | D = 0.999986, 0.913565, 0.499993; 1 − D(1/2) = 1.395·10⁻⁵ ≤ 0.135335; A/2 = 2π ≈ 6.283 ≥ 2x + n + 1 = 6 | true | none |
| 1.3(b) | t = x = 1; dim 0 | 1.506628 + 1.000000 = 2.506628; mass 0 ≤ 1/t | true | none |
| 1.4(c), (d) | mixing scale a; n = 3 | a·(2/(at)) = 2/t; √(2π)·2√(2/π) = 4 = 4/s at s = 1 | true | none |
| 1.4(g) | n = 1, 2, 3, 4 by quadrature | 1.000000, 0.500000, 0.318310, 0.238732 on both sides | true | none |
| 1.5(e), (f) | t = a = ‖x‖ = 1; x = 0 | 0.581977 against 1; 0.458675; both sides 0 | true | none |
| 2.1(a)–(e) | density at t = 2, ‖x‖ = 1; q = 1 | 0.318229 < 0.318310; B_1 = 0 and ν_1 = ν_1 | true | none |
| 3.1 | X = ∅; {0,1}^ℕ; merged sites | layout; infinite support; atom_c | true | none |
| 3.2(b) | entry size, W = 0; usual \|·\| on ℚ | five laws hold; operator norm 2 with entries 1 | nonarchimedean v needed | none |
| 3.3(i), (ii) | ℓ¹ size on ℚ, m = 1 and m ≥ 2; one site | b + ln m ≤ b + 2·ln m; w_P = 1 at singletons with the flag off | true | none |
| 3.4(iii), (iv) | empty family; ℓ¹; entry size | −∞ = −∞; triangle inequality, equality on blocks; maximum | true | none |
| 3.5(v), (vi) | k = 0 with v nontrivial; k = 2, usual \|·\|; two sites | rescaling gives (4) at k = 0; 4 > 2; g·ln 2 = soft_g(0, 0) | true | none |
| 4.1(a) | constant f, rows (1,1), (0,1) | ln 2 for the cut price, 0 for the pull-back | true | none |
| 4.2(b) | ℓ¹ square; perturbed squares | 24 violations; 0 violations | true for a price; not closed | R01 |
| 4.3(e) | d_i = i; law (1) in the limit | i·ln 2 unbounded; −i → −∞ excluded by the entry bound | true | C02 |
| 4.4(d) | t_i = 0; a_i = b_i | d_Q(a_i, i) = 0; both distances 0 | true | none |
| 4.5(f) | Euclidean; tripod; ℓ∞ | 1 = 1; 1 ≤ 3; 4 ≤ 0 false | true, ℓ∞ excluded | none |
| 4.6(c) | t = 0, 1; the class in the route | d(a,z)² ≤ d(a,z)²; hypotheses of 4.5(f) at limits | true, route defective | R01, R02 |
| 5.1 | {0,1}², score x₁·x₂ | 1 ≠ 0, not a score | true | none |
| 5.2(a)–(d) | T = 0; one letter; bijective local f on a product of classes | −∞; ln v(c) + w(x); f bijective on the classes at each site, so its inverse is local | true | none |
| 5.3(e), (f) | T ⊗ U with U = 0; I = ∅; w = (0, 3) | −∞ + ∞ = −∞; −∞; ln(1 + e³) = 3.048587 | true | none |
| 5.4(g), (h) | D = 0; geometric series; a = b = 0 | sup w; 0.458675; at T ≠ 0 the hypotheses give P° ≤ 0 and w ≤ 0, so left ≤ 0 = right; at T = 0 left is −∞ | true | none |
| 6.3(a)–(e) | f(c) = (c, 0) at x = 0; remainder 0 ≤ r < k in the power rule; shift by z | −∞ against 0 without f(1) = 1; \|a − b\|·r ≤ \|a − b\|·k; score −be = −b(e + j) + bj | true | none |
| 6.4(f), 6.8 | F = ∅, {r}; equal scores at D > 0 | 0, 0; ≥ D·ln N for all N | true, goodness needed | none |
| 6.5(g), (h) | F = H = ∅, G = {g}: hc(D₁+D₂, c₁+c₂) ≤ hc(D₁, c₁) + hc(D₂, c₂) | 100000 random samples, least slack −6·10⁻¹⁸ (rounding) | consistent | none |
| 6.6(i), (j) | t = 0, m = p | equality; δ = d(p, m) allowed | true | none |
| 7.2(a), 7.3(b) | F = {r}; gains of F ∪ (F + u₀) | gain_F + (⟨y₀,k⟩ + b₀)⁺, integral U_r(F) + hc(‖y₀‖, −b₀/T) | true | none |
| 7.4(c), (d) | one tap at unit values; dim 0 | 0.458675 = 0.458675; 0 = 0 | true | none |
| 7.5(e) | ray; strict case; score raised | 0.917350 = 0.229338 + 0.688013; 0 ≤ 0.458675; 1.865504 > 0.917350 | true, hypothesis needed | none |
| 7.5, limit step | m⁻ = s − eg, m⁺ = s + g | (1 − e)(s − eg) + e(s + g) = s + e²g > s | true | none |
| 8.1, 8.2 | one tap D = c₀ = t = 1; 30000 random sets of 1–4 taps on ℝ through 7.4 | −0.219070, within 1/2; \|defect\| − c/t ≤ −2.8·10⁻⁵ throughout | constant c confirmed on samples | none |
| 8.2, Hermite | d = 0, 1, 2 | (m, n) = (1,0), (1,1), (2,1); determinants 1, −1, 1 | true | none |
| 9.1, 9.2 | {0,1,2} on a line; V = 0; c for F₂ | 2 = 2; 0; max(0, 2\|s\|)/2 = \|s\| | true | none |
| §11.6 (addition) | a = −1; a = 1 with ρ_∞ | point mass moves to −1 without \|a\|; mass 1 | true | none |
| §3.11 (addition) | b = 0; b = 1, a = 1 | total mass 1 against 0; e⁻¹/2 = 0.183940 | true | none |

## The adversarial pass: declarations of Suggested.lean

There are no `variable` lines, so every binder is in the declaration's own signature. The elaborated types of all 44 were compared with the README.

| declarations | context | instances and values | result |
| --- | --- | --- | --- |
| `gaussianScaleMixture`, `radialMixing`, `inverseMixing`, `nuMeasure`, `lambdaMeasure` | E finite-dimensional, `MeasurableSpace` | t ≤ 0: `ofReal (2/t)` = 0, measure 0 | as README 1.1 |
| `exists_lambdaMeasure_eq_nuMeasure_add` | `BorelSpace`, 0 < t | dim 0: δ = 0 | true |
| `lambdaMeasure_eq_withDensity` | 0 < finrank | n = 1: Γ(1)·π⁰·‖x‖⁻²; at x = 0 the real power is 0 | true |
| `integral_hinge_nuMeasure` | 0 < a, 0 < t | x = 0: 0 = 0·(−log 0) = 0 | true |
| `Site`, `boseDensity`, `boseMeasure`, `nuMeasure_one_eq_boseMeasure` | none | β(0) = 0 by division by 0; β(1/2)/16 = 0.318229 | true |
| `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `PriceFn` | lowest universe | X = ∅ is a layout; support test by `L a = ⊤` | as README 3.1 |
| `softMax`, `logCharge` | `Fintype I` | empty family ⊥; w = 0 the supremum; r = 0 gives ⊥ | as Conventions |
| `IsCrudePrice`, `labelData`, `labelTensor`, `crudeWidth` | `Field K` | satisfied by the ℓ¹ size on ℚ, width ln 2/ln 2 = 1 | as README 3.3 |
| `crudePrice_fold`, `crudePrice_direct` | s nonempty, layout supported in s | empty I: ⊥ = ⊥; ℓ¹: triangle inequality, equality on blocks | true |
| `IsPrice` | nonarchimedean field in the structure | satisfied by the entry size at W = 0 | as README 3.2(b) |
| `price_dist_sq_le_of_between` | t ∈ [0, 1] | t = 0: equal sides; a = m: W{a} = 0 | true |
| `IsLocalMap`, `SectorTrial`, `sectorPrice` | I finite and nonempty, A finite | T = 0: empty supremum ⊥ | as README 5.1 |
| `modelData`, `modelScore`, `modelTensor`, `modelPrice`, `billedPair`, `thermalValue`, `IsGood` | F a `Finset` | two pairs at one site: that site sees both indices; F = ∅: price 0 | as README 6.2, 6.7 |
| `profileGain`, `thermalValue_eq_integral_profileGain` | `IsGood`, 0 < T, E : Type | F = ∅: 0 = 0; one tap: 0.458675 on both sides | true |
| `IsDoubling`, `isDoubling_thermalValue` | b a lower bound on `insert r F` | F = {r}: 0 ≤ c/t with c = (score r − b)/2 ≥ 0 | true |
| `gaussianWidth`, `width_image_eq_gaussianWidth` | s nonempty | s = {x}: W{σ x} = 0 = 0; {0, 1, 2}: 2 = 2 | true |

Headline theorems of the README: 1.3(b), 1.5(f), 2.1(a), 1.4(g), 3.4(iii) and (iv), 4.6(c), 7.4(d), 8.2 and 9.2(b). All are stated in the file. None is forced through a stand-in, and none is missing. None of the ten theorems follows from one library lemma, and every definition serves a headline, so nothing is padding.

## Verified sound

- Declarations read: 44 (10 theorems). Targets read: the 38 numbered sections of the README with all their clauses, and the two supplier additions. Checks read: 70 in the README and 5 in the additions; those with numbers were recomputed, and none is false.
- Locators verified: 13 in OAI26RHE (§3.2.1.2 at pp. 127 and 130, §3.3.3 at p. 158, Definitions 3.54–3.59, the three paragraphs of pp. 178–180, equation (4.83) at p. 384). In OAI26lib, nine files were opened at the cited commit and the names the README cites in them were found: PriceGeometry/Assembly and Compact, Bose/FlatMix, Flat, Formula and Assembly, Momentum/Defect, QPrice/Nonarch, ScoreSector/Defs.
- The explicit constant c of 8.2 is the one in the library's proof (OAI26lib line 46), and the limit step of 7.5 is that of `mix_eq`.
- Sibling citations checked: 47, in the table above.
- Library declarations named in the supplier contracts were found at the pins, among them `ProbabilityTheory.stdGaussian_map`, `MeasureTheory.Measure.prod_sum_right`, `RealRMK.rieszMeasure` and `TauCeti.IsGeodesicSegment.dist_sq_le`. The last has the weights used in 4.5.
- Supplier additions: ids 3.11 and 11.6 are the next free ones, neither statement is in StandardDistributions, and no scale mixture with an infinite mixing measure was found in the open roadmaps or on main. Both units are in the supplier's generality, their derivations are visible in their routes, and they carry no record line and no gap.
- Ownership: the CN clause 4.5(f) is cited from its owner with its proof; Λ, the Bose measure and the determination by hinge integrals are cited, not planned again. The closest roadmaps are suppliers or comparisons.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number in the README or the docstrings. The change is confined to the package folder.

Filed text: 9 sections compared; departures: none. The change of 6.3(c), f(1) = 1, is recorded as `corrected: F02` and is right (the instance K → K × K above). The filed addition to InfinitelyDivisibleLawsAndTriangularArrays §3.2 is followed to ArithmeticTensorProductFormula §11.5(7), where that text now stands.

Source independence: 16 passages compared with 2 sources, none shared; largest share OAI26lib, cited in all 38 locator blocks against 7 for OAI26RHE; contents compared with OAI26RHE (cited places in the order §3.2.1.2, §3.3.3, §§3.4.3–3.4.4, (4.83)) and with the folders of OAI26lib (Layers 6–9 lie in one folder, Layer 2 in none): independent. The Needs lines force 3 before 4 and 5, then 6, 7, 8 and 9.

Research link: The targets are the tensor-price inputs of OpenAI's 2026 formal programme on elliptic L-functions: zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups. OAI26RHE pp. 176–180 carries the pressure of linear signals and the measure ν_t. This rests on the README's Summary and on OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions": the OpenAI collection carries the prices, devices, one-row formula, doubling and widths, which meets the tests of publication, personal mathematics and fit. Field: probability, tensor inequalities, metric geometry. ν_1 = B_0 is derived here from three statements of that collection about its own two measures. No refereed source was found.

## Not verifiable

- The T2 statements of Layers 3–8 rest on library proofs. Only the nine files above were read; Cut, Crossing, Landscape, Slant, Splice, Controls, Grid, Insert, Slice, Mono, Refine, Product, Sum, Wire, Move, Tap, Row, Mask, Motion, Extrusion, Profile, Linearize, Represent, Digit, Jet and JetMove were not opened, and nothing was built.
- The constant c of 8.2 was tested numerically on the line only, not in higher dimension.
- No Lean was run in this pass; the elaborated signatures supplied with the head were read instead.

## Source issues

- none

## For the human reviewers

- Licence: `SectorTrial` and `sectorPrice` in Suggested.lean have the fields I, A, M, word and the supremum of `Trial` and `sector` in openai/math, RankCircuits/ScoreSector/Defs.lean (Apache-2.0); names and docstrings differ.
- Licence: `thermalValue`, `billedPair` and `IsGood` have the bodies of `thermal`, `billPair` and `Good` in openai/math, RankCircuits/Bose/Flat.lean (Apache-2.0), under other names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "84fd5b48a90b335e6deb939609c66cc30af1cf35", "job": "RT-ArithmeticTensorProductFormulaPartII~1b", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
