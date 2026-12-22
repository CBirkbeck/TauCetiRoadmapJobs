<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7935860915 -->
Red team round 1 pass a (claude) of 84fd5b4

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published mathematics: ν_1 = B_0 (2.1(a)) and the density of Λ (1.4(g)), both Summary headlines, are derived in the README and stated in no Lean file read; no refereed source is cited. Maintainers' decision 1 covers the other headlines and the notions, carried by OAI26lib (openai/math, unrefereed). The field is mathematics (probability, metric geometry, tensors); lowest rung: Mathlib's `stdGaussian`.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 2 sources (1.1, 1.2, 1.3, 3.3, 3.4, 4.2, 4.6, 5.1, 6.2, 7.4, 8.2, 9.2), none shared; a search of the whole README for runs of eight words shared with the manuscript or the RankCircuits files found only formulas, one heading and set phrases; largest share OAI26lib, 38 of 45 locator assignments; it has no table of contents, and its folders do not map one to one onto the layers (one folder serves most of Layers 6–9, none serves Layer 2). The needs lines force 3 before 4 and 5, these before 6, then 7, 8 and 9: independent.

**Research link:** The README places these targets as inputs to OpenAI's 2026 programme on elliptic L-functions (zeros on the central line, rank and order of vanishing, finiteness of Tate–Shafarevich groups). OAI26RHE Definitions 3.54–3.59 and OAI26lib RankCircuits/Bose/Assembly.lean carry the one-row formula and the flat width. Rests on the README and both sources.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: two headline clauses, ν_1 = B_0 and the density of Λ, are stated in no Lean file read and no refereed source. The mathematics holds on every instance computed below. The Lean statements say what the README says, and every cross-roadmap citation states what is used, including the two sections added to StandardDistributions. There are two small corrections and two format notes, none blocking.

## C01 — The needs lines of 1.4, 2.1 and 8.2 omit earlier sections that their routes use.

An implementer who schedules a section from its needs line would start these three without all their inputs.

- 2.1 (line 291) lists §§1.4 and 1.5. The second route of (c) uses 1.3(b), and route (e) uses the mixtures M_E of 1.1. The filed text needs the whole of its §1 there.
- 1.4 (line 197) lists §§1.1 and 1.3. The route of (c) computes with Θ, which 1.2 defines.
- 8.2 (line 1195) lists §§3.3, 6.4, 6.7 and 8.1. Its first step writes one model as another "times a binary label" and adds their prices, which is price(D·E) = price(D) + price(E), 6.3(a). Its two comparisons of digits compare devices by the rules of 6.3 and keep degree 0 of a second score, 5.2(d) (OAI26lib RankCircuits/Bose/Digit.lean, thick_eq, thick_le, thin_le).

Smallest repair: "§§1.1, 1.3, 1.4 and 1.5" in 2.1, "§§1.1, 1.2 and 1.3" in 1.4, and "§§3.3, 5.2, 6.3, 6.4, 6.7 and 8.1" in 8.2, with the same ids in the Dependencies paragraphs of Layers 1, 2 and 8. All the added sections are earlier. With the three needs lines changed on a copy, the section check still reports nothing.

## C02 — The Check of 4.3 does not say which ultrafilter it uses, and for a principal one it shows nothing.

The Check "The bound is needed" (line 568) takes P_i = i·P_0 and says that P_i(wire_ab(2)) = i·ln 2 has no limit. The limits in (e) are along an ultrafilter u on the index set, and the Check names neither. If u is principal at i = 1, then d_i(a, b) ≤ 1 for u-almost all i, so the hypothesis of (e) holds and the limit is ln 2. Also, 4.1(a) gives a price i·P_0 only for i > 0. Adding "for integers i ≥ 1, along a nonprincipal ultrafilter" makes the Check a counterexample: i·ln 2 then tends to +∞, outside ℝ ∪ {−∞}.

## N01 — Seventeen definitions of the Lean file are not named in the README.

The paragraph "Lean statements" (lines 1366–1376) names the others. Missing are `gaussianScaleMixture`, `radialMixing`, `inverseMixing`, `Site`, `boseDensity`, `prodData`, `IsSupportedIn`, `logCharge`, `labelData`, `labelTensor`, `IsLocalMap`, `SectorTrial`, `modelData`, `modelScore`, `modelTensor`, `billedPair` and `IsGood`. One more sentence there would do.

## N02 — The Summary describes the roadmap as a restatement of its source.

Line 3 says this roadmap is one of ten parts "restating the formal library behind the tensor chapter" of the manuscript. The layers are ordered by what the final theorems need, so the Summary could say that. One option: "… the second of ten parts, after ArithmeticTensorProductFormula, on the tensor geometry used in a machine-written manuscript …".

## Verified sound

**Counts.**
- All 44 declarations of `Suggested.lean` read (10 theorems, 34 definitions), with their elaborated types; none has lost a hypothesis.
- All 38 README sections read, with their Checks, Examples, Dependencies and Summary, and both supplier units.
- Every library declaration named in the 38 Locators lines was looked up in its file at the cited commit, and found, apart from the file listed under Not verifiable. The theorem statements of Layers 1 and 3–9 were compared with the README.
- All manuscript locators were opened, at printed pages 127, 130, 158, 176–180 and 384.
- The Mathlib and Tau Ceti theorem and definition names of the supplier contracts were looked up at the pins.

**Statements, with the values computed.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 ρ_t, ρ_∞, ν_t, Λ; `radialMixing`, `inverseMixing`, `gaussianScaleMixture`, `nuMeasure`, `lambdaMeasure` | t = x = 1; t ≤ 0; E = 0 | ρ_1((1, ∞)) = 2Σe^(−n²/2) = 1.506628 = 2Θ(1/√(2π)); max(2/t, 0) = 0; all measures 0 | true | none |
| 1.2 theta defect | x = 1/2, 1, 2 | D = 0.999986, 0.913565, 0.499993, decreasing; 1 − D(1/2) = 1.395·10⁻⁵ ≤ 0.135335; antitone step at n = 1, x = 2: A/2 = 6.283 ≥ 6 | true | none |
| 1.3(b); `exists_lambdaMeasure_eq_nuMeasure_add` | t = x = 1; dim 0 | 1.506628 + 1.000000 = 2.506628 = √(2π); masses 0 ≤ 1/t | true | needs unchanged |
| 1.4(c), (d), (g); `lambdaMeasure_eq_withDensity` | n = 1, 2, 3; a = 1/t | densities 1/x², 1/(2‖x‖³), 1/(π‖x‖⁴); tail for n = 3: 4/s = √(2π)·1.595769/s; tails (2/t)Θ(x/(at√(2π))) = a·(2/(at))Θ(…) | true | C01 (needs) |
| 1.5(e), (f); `integral_hinge_nuMeasure` | a = t = ‖x‖ = 1; x = 0 | 1/(e − 1) = 0.581977 against 1 for Λ; hinge 0.458675; at x = 0 both sides are 0 in Lean's conventions | true | none |
| 2.1; `nuMeasure_one_eq_boseMeasure`, `boseDensity` | t = 2, ‖x‖ = 1; half-space a = 1 | β(1/2)/16 = 0.318229 ≤ 1/π = 0.318310; projected density 1/(4 sinh²(r/2)) on both sides | true | C01 (needs) |
| 3.1; `IsLayout`, `prodData`, `IsPureKernel`, `IsBlockFamily`, `labelData`, `labelTensor` | X = ∅; no sites; {0,1}^ℕ | ∅ allowed; with no sites X has at most one point; support ℕ | true | none |
| 3.2(b); `IsPrice`, `softMax` | entry size; usual absolute value on ℚ; empty family | soft_0 = max; kernel (1, 1) has max-norm operator norm 2 > 1, so v must be nonarchimedean; empty family gives −∞ on both sides | true | none |
| 3.3; `IsCrudePrice`, `crudeWidth`, `logCharge` | ℓ¹ size; m = 1, 2; flag off, one site; c = 0 | w_P = 1, Δ_s(X) ↦ ln\|X\|; j·ln 2 ≤ 2 ln m at m = 2: 0.693 ≤ 1.386; width 1 ≠ 0 at a singleton; −∞ on both sides | true | none |
| 3.4(iii), (iv); `crudePrice_fold`, `crudePrice_direct` | ℓ¹ size, two unit entries; empty family | overlapping with opposite signs: −∞ ≤ ln 2; block family: ln 2 = ln 2; empty: −∞ = −∞ | true | none |
| 3.5(v), (vi) | k = 0; k = 2, 3-adic and usual; two sites | \|1 + 1\|² = 4 > 2, so v must be nonarchimedean; E_ab(2) ↦ g·ln 2 = soft_g(0, 0) | true | none |
| 4.1 | constant map, matrix (1,1),(0,1); tensor 3 at \|·\|₃ | ln 2 against 0; −1.098612 | true | none |
| 4.2, 4.3, 4.4 | ℓ¹ square; i·P_0; t_i = 0 | midpoint distance 2 against the bound 0; i·ln 2 unbounded; d(a_i, i) = 0 | true | C02 (Check) |
| 4.5(f), 4.6(c); `price_dist_sq_le_of_between` | plane, tripod, ℓ∞; t = 0, 1 | 1 = 1; 1 ≤ 3; 4 against 0 (excluded); equality at the ends | true | none |
| 5.1, 5.2; `SectorTrial`, `sectorPrice` | T = 0; one letter; bijective local map | −∞; ln v(c) + w(x); a bijective local map of layouts is a product of bijections of classes, so its inverse is local and equality holds | true | none |
| 5.3 | n = 0; infinite value times zero tensor; I = ∅ | 0 = 0·P^sec; −∞ + ∞ = −∞; −∞ | true | none |
| 5.4(g), (h) | X = {0,1}, w = (0, 3), D = 1 and 0; X = ℕ, c = D = 1; a = 0 or b = 0 | 3.048587 and 3; 0.458675; 0·(±∞) = 0 is consistent | true | none |
| 6.1–6.3; `modelData`, `modelScore`, `modelTensor` | f(c) = (c, 0), x = 0; tap power rule n = kq + j; Taylor shift | −∞ against ≥ 0, so f(1) = 1 is needed; error (a − b)j ≤ \|a − b\|k; scores agree: w − bm + b(m − e) = w − be | true | none |
| 6.4(f), 6.8; `modelPrice`, `IsGood` | one tap (D, c) = (2, 1); two taps; equal scores | 1.865504; bound 3.731009; restriction to N letters gives D·ln N → ∞, so goodness is needed | true | none |
| 6.5(g), (h) | empty sets; Euclidean profiles | 0 ≤ model(r, {q}); max(r,H,G) + max(q,F) ≤ max(r,H,F,q) + max(q,F,G) pointwise | true | none |
| 6.6, 6.7; `billedPair`, `thermalValue` | t = 0; score −1 at t against −2 at 2t | equality; −1/t = −2/(2t) | true | none |
| 7.1–7.3 | F = {r}; gain of F ∪ (F + u₀) | hc(‖y₀‖, −b₀/T) on both sides; gain = gain_F + (⟨y₀, k⟩ + b₀)⁺ pointwise | true | none |
| 7.4; `profileGain`, `thermalValue_eq_integral_profileGain` | one tap; F = ∅; integrability in a | 0.458675 on both sides; 0; π²/6 = 1.644934 | true | none |
| 7.5(e) | the three Checks | 0.917350 = 0.917350; 0 ≤ 0.458675; 1.865504 > 0.917350 | true | none |
| 8.1, 8.2; `IsDoubling`, `isDoubling_thermalValue` | one tap, D = c₀ = t = 1; F = {r}; 25 random sets of 2–3 taps in ℝ² at t = 0.3, 1, 4, by the one-row formula | −0.219070 within 1/2; c = (score r − b)/2; both one-sided bounds held, least slack 0.135; the library's proof gives this c | true | C01 (needs) |
| 9.1, 9.2; `gaussianWidth`, `width_image_eq_gaussianWidth` | {0,1,2} on a line; two points; F_2 with b = −2 | √(2π)·2/√(2π) = 2; ‖x − y‖; sums 0 and 2\|s\|, so c = \|s\| | true | none |
| StandardDistributions 11.6 | point mass at c; ρ_∞; a = −1; f(0) | P(c\|Z\| > a); 1/a; needs \|a\|; homogeneity forces f(0) = 0 | true | none |
| StandardDistributions 3.11 | b = 1, a = 1; b = 0 | e^(−1)/2 = 0.183940; total mass 1 against 0 | true | none |

**Headlines and padding.** The headline theorems are 1.3(b), 1.5(f), 2.1(a), 1.4(g), 3.4(iii) and (iv), 7.4(d) for one price, 9.2(b) and 8.2; the Lean file adds 4.6(c). All are stated, and none is forced through a stand-in. No theorem of the file follows by one tactic from its definitions or the pinned library.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes | yes | same image, same restriction |
| 1.1 | StandardDistributions Layer 11 (added §11.6) | yes, in this package | yes | (a)–(d) |
| 1.3 | StandardDistributions Layer 11 (added §11.6) | yes, in this package | yes | additivity |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ(t·U) = Λ(U)/t |
| 1.4 | StandardDistributions Layer 11 (added §11.6) | yes, in this package | yes | (b), (c), (d) |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | half-space mass 1/c |
| 1.5 | StandardDistributions §3.1 | yes | yes | tails at location 0 |
| 1.5 | StandardDistributions Layer 3 (added §3.11) | yes, in this package | yes | (b), with b ≠ 0 and x ≠ 0 |
| 1.5 | StandardDistributions Layer 11 (added §11.6) | yes, in this package | yes | countable additivity |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes | yes | β, B_q, σ_q, F_(q,s) |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes | yes | (a)–(c) |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes | yes | (f), (g) |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes | yes | (6) |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | (b); finite X there |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | push-forward, any X |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | flag off gives c_C = 0 |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | six laws |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes | yes | (d): dictionary, and law (6) from the others |
| 3.2 | ArithmeticTensorPrices §§8.1, 8.2, 8.3 and 8.4 | yes | yes | bits there, nats here |
| 3.4 | LargeDeviations §6.1 | yes | yes | type-class sizes and the number of types are in its route |
| 3.5 | ArithmeticTensorPrices §9.2 | yes | yes | (a), (b) |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes | yes | definition of dual-test prices |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes | local price at w_p |
| 4.1 | ArithmeticTensorPrices §9.2 | yes | yes | (b), (d) |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws; its proof is not quoted, as 4.2 says |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the laws in the hypothesis |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes | yes, in step 2 of its route | same hypotheses, same fraction convention |
| 4.5 | CATZeroSpaces §§1.1 and 6.2 | yes | yes | CN at midpoints; normed spaces |
| 5.2 | LargeDeviations §6.1 | yes | yes | as in 3.4 |
| 5.3 | ArithmeticTensorPrices §9.2 | yes | yes | (a) |
| 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes | yes | (m), nonempty countable families |
| 5.4 | LargeDeviations §6.1 | yes | yes | as in 3.4 |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | every nonarchimedean v, every width |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes | yes | (7), with integrability in a |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1 and 1.3 | yes | yes | determinant (−1)^(mn) at nodes 0, −1 |
| 9.1 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes | yes | w and w = W |
| 9.1 | StandardDistributions Layer 11 (added §11.6) | yes, in this package | yes | (d) |
| 9.2 | ArithmeticTensorProductFormula §§1.2 and 1.3 | yes | yes | (c), every finite-dimensional V ⊇ s |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | W |

**Supplier additions.** Neither statement is in StandardDistributions, whose §11.1 has a probability as mixing law, nor among the Laplace, multivariate t and Gaussian-mixture files of the pinned Tau Ceti. The ids 3.11 and 11.6 are the next free ones in their layers. Both units derive their statements from what their needs lines cite, and they cite no source.

**Ownership.** The base roadmap assigns ν_t, crude prices, sector prices, devices, the one-row formula, doubling and widths on a flat to this roadmap. A search of the open roadmaps and of main for crude prices, sector prices, the doubling estimate and hinge integrals found no other owner.

**Dependency check.** `depcheck: 74 roadmaps, 267 edges, 0 problem(s)`; no UPWARD or CYCLE line.

**Section check.** `sections: 0 finding(s)`, with the suppliers not on main read at the heads of their open pull requests.

Filed text: 9 sections compared; departures: none. (Board issue 40700. The unital hypothesis of 6.3(c) and the citation of ArithmeticTensorProductFormula §11.5(7) for the hinge determination are corrections or moves recorded in earlier repairs, checked and right. The CN statement filed as an addition to ArithmeticTensorPricesPartII is stated in 4.5, since that roadmap is not on main.)

Source independence: 12 passages compared with 2 sources (1.1, 1.2, 1.3, 3.3, 3.4, 4.2, 4.6, 5.1, 6.2, 7.4, 8.2, 9.2), none shared; a search of the whole README for runs of eight words shared with the manuscript or the RankCircuits files found only formulas, one heading and set phrases; largest share OAI26lib, 38 of 45 locator assignments; it has no table of contents, and its folders do not map one to one onto the layers (one folder serves most of Layers 6–9, none serves Layer 2). The needs lines force 3 before 4 and 5, these before 6, then 7, 8 and 9: independent.

Research link: The README places these targets as inputs to OpenAI's 2026 programme on elliptic L-functions (zeros on the central line, rank and order of vanishing, finiteness of Tate–Shafarevich groups). OAI26RHE Definitions 3.54–3.59 and OAI26lib RankCircuits/Bose/Assembly.lean carry the one-row formula and the flat width. Rests on the README and both sources.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: ν_1 = B_0 (2.1(a)) and the density of Λ (1.4(g)), both Summary headlines, are derived in the README and stated in no Lean file read; no refereed source is cited. Maintainers' decision 1 covers the other headlines and the notions, carried by OAI26lib (openai/math, unrefereed). The field is mathematics (probability, metric geometry, tensors); lowest rung: Mathlib's `stdGaussian`.

## Not verifiable

- The list file RankCircuits/ScoreSector.lean, cited in 5.4, was not in the texts available; the ScoreSector files holding the statements of 5.1–5.4 were read.
- The library was read as text and not built, so no claim is made that its proofs are complete.
- The detailed proofs behind the T2 routes of Layers 3–7 were checked at their statements and against the outlines, not line by line.

## Source issues

- none

## For the human reviewers

- Scope: the headline clauses ν_1 = B_0 (2.1(a)) and the density of Λ (1.4(g)) are derived in the README from library statements; no Lean file read states them and no refereed source is cited.
- Licence: `Suggested.lean` shares the names `Site`, `IsPrice` and `modelScore` with OAI26lib (openai/math, Apache-2.0), and one line of `radialMixing` matches RankCircuits/Momentum/Defs.lean; no theorem statement matches line for line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "84fd5b48a90b335e6deb939609c66cc30af1cf35", "job": "RT-ArithmeticTensorProductFormulaPartII~1a", "model": "claude-opus-5-6", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
