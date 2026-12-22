<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7930927096 -->
Review (claude) of 669ea80

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources (the fifteen sampled sections and 5.1, 5.2, 6.3, 7.4 and 7.5), none shared; a search for nine consecutive common words found only formulas, binder lists and one phrase naming a theorem. Largest share OAI26lib, 38 of 45 locator lines; OAI26RHE has 7. Contents compared with OAI26RHE: independent, since its §§3.2 to 3.4 treat product formulas, functionals and arrays in another order. The library's folders Momentum, QPrice, PriceGeometry, ScoreSector and Bose match Layers 1, 3, 4, 5 and 6 to 9; the dependency lines 3.4 → 3.5 → 4.2, 4.6 → 6.6, 5.4 → 6.4, 7.4 and 8.2 → 9.1 force the order of Layers 3 to 9.

**Research link:** README motivation, Downstream consumers and OAI26RHE §3.4.4. The one-row formula and the measures ν_t and Λ serve the tensor-pressure method of OpenAI (2026) for zeros of L-functions of elliptic curves over ℚ and their ranks; the width formula ties prices to the first intrinsic volume. The line rests on the README and that manuscript.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions": it meets the published-mathematics, personal-mathematics and importance tests, since OAI26lib carries the central notions and headlines. OAI26RHE is an unrefereed 2026 preprint and OAI26lib a formal repository. The density 1.4(g), the Bose comparison and the finite-span clause are derived by standard analysis. The field is mathematics: probability and tensor geometry.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The determination of a measure by its hinge integrals is cited at a section that does not exist

   An implementer of the one-row formula 7.4(c) needs this theorem for the last step, μ = ν_T, and the README sends them to a place where nobody states or plans it. The *Needs:* line of 7.4 (line 1110) and the Dependencies of Layer 7 (line 1161) cite "InfinitelyDivisibleLawsAndTriangularArrays Layer 3 (its section on the determination of a measure by its hinge integrals, which ArithmeticTensorProductFormula adds)". The Summary (line 18), the ownership list (line 1338) and the supplier contract "§3.8, which ArithmeticTensorProductFormula adds" (lines 1487–1489) say the same.

   I read both roadmaps as they are now. On main, Layer 3 of `TauCetiRoadmap/InfinitelyDivisibleLawsAndTriangularArrays/README.md` ends at §3.7 (line 411), and the word "hinge" does not occur in that file. ArithmeticTensorProductFormula, on the board's main branch at commit e0070de7c, no longer makes the addition. Its `additions.json` now gives the result's supplier as ArithmeticTensorProductFormula itself, id 11.5, and it adds no unit to InfinitelyDivisibleLawsAndTriangularArrays. The theorem is clause (7) of its §11.5, line 1568 of its README. It covers s-finite Borel measures with no mass at 0 on a separable real Hilbert space, with equal hinge integrals that are integrable in a. The previous repair confirmed the citation at da2b619, an earlier state of that package.

   The smallest change is to cite ArithmeticTensorProductFormula §11.5(7) in the five places:
   - in 7.4's *Needs:* and in the Dependencies, replace the InfinitelyDivisibleLawsAndTriangularArrays item by `ArithmeticTensorProductFormula 11.5`, the form the README uses for that roadmap;
   - in the Summary, give the result to ArithmeticTensorProductFormula;
   - in the ownership list and the supplier contracts, move the entry to ArithmeticTensorProductFormula (§11.5(7), used in 7.4) and drop the section "From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays".

   Clause (7) covers the use. ν_T and the represented μ are s-finite with no mass at 0, E is finite-dimensional, and ∫_0^∞ hc(‖x‖, a/T) da = T·‖x‖²·π²/6 is finite. With the two dependency lines changed on a copy, the dependency check and the section check still report no problem.

2. **F02** (P2) The tap rule for multiplicative maps in 6.3(c) needs f(1) = 1

   Clause 6.3(c), line 867, states f(tap(s, b, x)) ≡ tap(s, b, f(x)) "for a multiplicative map f of A into a commutative K-algebra". A map that only satisfies f(xy) = f(x)f(y) falls under those words, and for it the rule is false.

   Take A = K, the map f : K → K × K, f(c) = (c, 0), and x = 0. It is multiplicative, with f(1) = (1, 0). The word n = 0 of f(tap(s, b, 0)) has value f(0⁰) = f(1) = (1, 0), and every other word has value (0, 0). The word n = 0 of tap(s, b, f(0)) has value (0, 0)⁰ = (1, 1). Let the reader R have one word, score 0 and value the second projection. Then bill(R, f(tap(s, b, 0))) is the price of the zero tensor, −∞. By 5.2(a), bill(R, tap(s, b, f(0))) is at least ln v(1) + 0 = 0. So the two devices are not equivalent.

   The library has the hypothesis: `tap_map` in RankCircuits/Bose/Tap.lean (lines 40–44 of the cached text) asks for `MonoidHomClass`, and its proof is `map_pow`, which uses f(1) = 1 at n = 0. The smallest change is "for a multiplicative map f with f(1) = 1 of A into a commutative K-algebra". The counterexample is then excluded, and f(xⁿ) = f(x)ⁿ holds for every n ≥ 0. The filed text (board issue 40700, §6(c)) has the same wording, so this corrects a filed statement.

**Summary.** Changes are needed, for two findings that small edits repair. The one-row formula cites a section that its supplier no longer adds to InfinitelyDivisibleLawsAndTriangularArrays; the result now stands in ArithmeticTensorProductFormula §11.5 as clause (7). One device rule of 6.3(c) is false for a multiplicative map that does not send 1 to 1. Both findings of the previous round are repaired. The ten headline signatures elaborate with `sorry` as the only warning. There is one small correction and no format note.

## C01 — The bound on the support of a layout in 3.1 is meant for nonempty sets

Section 3.1 allows the empty set as the underlying set of a layout and then says that for finite X "the support has at most log₂|X| sites" (line 321). At X = ∅ the bound reads log₂ 0. The cited section, ArithmeticTensorProductFormula §2.2(b), now makes the claim for nonempty X only and treats the empty layout apart. Writing "for finite nonempty X the support has at most log₂|X| sites, and for X = ∅ it is empty" agrees with it.

## Verified sound

The review covered the README, both supplier units, `Suggested.lean`, the metadata, the source manifest and the nine numbered sections of the filed text. The pins are those of the content repository at c3f1592. The library was read as text at its commit 25d68c0.

### Previous findings

| previous finding | repaired passage | disposition |
| --- | --- | --- |
| F01, two owners of the CN inequality for classes | 4.5, line 607: "Proof: cited, ArithmeticTensorPricesPartII §6.2, step 2 of its route … No other proof is planned here"; line 1328: "ArithmeticTensorPricesPartII owns it" | repaired. Step 2 of that route, at 571f6d5, concludes the inequality "which then holds for d", for every member and every fraction t, under the hypotheses that 4.5(f) lists |
| F02, the one-tap example without its hypothesis | Layer 6 Examples, line 1021: "If p has lower score than r, or p = r, model(r, {p}) is the hinge cost" | repaired; it agrees with `model_wire`, whose hypothesis is the same disjunction |

The repair also added the condition in the 6.8 Check (line 1016), the 7.2 remark (line 1066), the Layer 7 example (line 1157), the 8.2 Check (line 1206) and the Layer 8 example (line 1212). I recomputed each below. I looked for the same missing condition elsewhere: 6.4(f), 7.2(a), 7.4's Check and the worked example already have it.

### Adversarial computations

Here h(D, c) = −D·ln(1 − e^(−c/D)) for D, c > 0, and h(0, c) = 0. Integrals against ν_t on a line were computed by quadrature with the density (2t·sinh(|k|/(2t)))^(−2).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2(a) functional equation | x = 1/2, 1, 2 | 1/x − 2Θ(x) and 1 − (2/x)Θ(1/x): 0.999986, 0.913565, 0.499993, equal at each x | holds | none |
| 1.2(a) monotone, small x | 600 steps of 0.01 from 0.05; x = 1/2 | D never increases; 1 − D(1/2) = 1.394937·10⁻⁵ ≤ e⁻² = 0.135335 | holds | none |
| 1.2 antitone step | A = πn²x² at n = 1, x = 2 | A/2 = 6.283 ≥ 2x + n + 1 = 6; 4x = 8 ≤ e³ = 20.09 | the three bounds hold at the extreme case | none |
| 1.3(b), Lean decomposition | t = x = 1 | 1.506628 + 1.000000 = 2.506628 = √(2π) | tails add up | none |
| 1.4(g), Lean density | n = 1, 2, 3 | constants 1, 0.5, 0.318310 = 1, 1/2, 1/π | Gamma factor right | none |
| 1.5(f), Lean hinge | t = a = ‖x‖ = 1; x = 0 | quadrature 0.458675, formula 0.458675; 0 and 0 | holds | none |
| 2.1(a), (b), Lean Bose | t = 2, r = 1; half-space at a = 1 | 2⁻⁴β(1/2) = 0.318229 ≤ 1/π = 0.318310; 1/(e − 1) = 0.581977 | consistent | none |
| 3.1 support bound | X = {0, 1}; X = ∅ | at most 1 site; log₂ 0 | meant for nonempty X | C01 |
| 3.1 push-forward | two binary sites merged to c | c sees both letters: 4 classes = atom_c({0, 1}²) | holds | none |
| 3.2(b) | entry size at the 3-adic value, block family (3, 0), (0, 1) at one site | soft₀(−ln 3, 0) = 0 = ln max | law (5) at width 0 | none |
| 3.2 non-example | usual value on ℚ, kernel (1, 1) | entries at most 1, operator norm 2 | nonarchimedean v is needed | none |
| 3.3(i), (ii) | ℓ¹ price, flag off | w_P({a}) = ln 2/ln 2 = 1 ≠ 0; m terms of value ≤ b sum to ≤ b + ln m, route constant 2 | flag-on clause needs its flag | none |
| 3.4(iii), (iv), Lean fold and direct | ℓ¹ price: T, −T; blocks e₀, e₁ | −∞ ≤ ln 2; ln 2 = soft₁(0, 0) | inequality strict, equality on blocks | none |
| 3.5(v) | 3-adic value, k = 2, 0, −1 | \|3\|² = 1/9 nonarchimedean; k = 0 trivial value; k = −1 would give value 3 to 3 | k ≥ 0 is needed | none |
| 3.5(v), last clause | usual value, k = 2 | \|1 + 1\|² = 4 > 2 | needs v nonarchimedean | none |
| 4.1(a) | cut price g = 1, matrix (1, 1; 0, 1), sites merged | ln 2 = 0.693147 before, ln 1 = 0 after | pull-back is the entry size | none |
| 4.5(f) | x = (0, 0), y = (2, 0), o = (1, 0), z = (1, 1), t = 1/2; unit tripod | 1 ≤ 1; 1 ≤ 3 | same in both roadmaps | none |
| 4.5, 4.6 control, Lean CN | ℓ∞ points (0, 0), (2, 0), (1, 1), (1, −1) | 4 ≤ 0 fails | excluded, as the Check says | none |
| 5.4(g) | w = (0, 3), D = 1 and D = 0; w(n) = −n, D = 1 | ln(1 + e³) = 3.048587; 3; 0.458675 | all clauses agree | none |
| 5.4(h) combinations | a = b = 0, T ≠ 0, P° ≤ 0, w ≤ 0 | left ≤ 0; right 0·x + 0·y = 0 | extended-real convention is right | none |
| 6.3(c) multiplicative map | f(c) = (c, 0), x = 0, second projection | −∞ against a value ≥ 0 | false without f(1) = 1 | R02 |
| 6.3(c) with f(1) = 1 | n = 0 and n ≥ 1 | f(x⁰) = 1 = f(x)⁰; f(xⁿ) = f(x)ⁿ | holds | R02 |
| 6.3(c) recovery rule | n = kq + j, 0 ≤ j < k | defect (a − b)j ≤ \|a − b\|·k | holds | none |
| 6.4(f) | D = 2, gap 1; row added; both scores + 7 | 1.865504; unchanged; score change 7(Σd − e) = 0 on the support | holds | none |
| 6.5(g) | r = (0, 0), q = (1, −1), G = {(2, −2)}, F = H = ∅ | h(2, 2) = 0.917350 ≤ h(1, 1) + h(1, 1) = 0.917350 | equality, so no constant is lost | none |
| 6.5(g) on a line | 12 random sets, by the formula of 7.4 | left never exceeds right | holds | none |
| 6.5(h), third clause | F = G = H = ∅, s = r, z = 0, R one word of value 1 | 0 + 0 ≤ 0 + 0 + 0 | holds | none |
| 6.8 Check, one tap | p of lower score, D = 2, gap 1; p = r | 1.865504 = 1.865504; 0 = 0 | the added condition is right | none |
| Layer 6 example | r = (a, 0), p = (a, −1); p = (a, 1) | sup(−n) = 0 = h(0, 1); the second is excluded, its model being sup n = ∞ | repaired | none |
| 7.2(a) and remark | D = gap = T = 1; gap 2, T = 2 | 0.458675 both | billing divides the gap by T | none |
| 7.3(b) | F = {(0, 0), (1, −1)} and {(0, 0), (−1, −1)}, shift (1, −1), T = 1 | quadrature 0.917350 both; right side 0.917350 both | holds | none |
| 7.4(d), Lean one-row | one tap, D = gap = T = 1; F = ∅ | 0.458675 = 0.458675; 0 = 0 | holds | none |
| 7.4, integrability in a | T = ‖x‖ = 1 | π²/6 = 1.644934 | hypothesis of the determination is met | R01 (citation) |
| 7.5(e) | endpoints (1, −1), (3, −3), midpoint (2, −2); score −1 instead | 0.917350 = 0.917350; 1.865504 > 0.917350 | score condition needed | none |
| 8.2, Lean doubling | taps (1, −1), (−1, −1); t = 1/2, 1, 3 | defects −0.75977, −0.43814, −0.15973; bounds 2, 1, 0.33333 | holds | none |
| 8.2 | taps (1, −1), (−2, −0.5), (3, −2); t = 1/2, 1, 3 | −1.07075, −0.57962, −0.20328; bounds 3.5, 1.75, 0.58333 | holds | none |
| 8.2 | taps (0, −1), (2, −0.1); t = 1/2, 1, 3 | −0.04935, −0.02474, −0.00849; bounds 1.1, 0.55, 0.18333 | holds | none |
| 8.2 determinant | m = n = 1, nodes 0, −1 | det(1, 0; 1, −1) = −1 = (−1)^(mn) | holds | none |
| 9.1(a) | s = {0, 1, 2}, caps at t = 1, 10, 100 | 0.948154, 1.336919, 1.381301, tending to 2·ln 2 = 1.386294, each within 1/t | holds | none |
| 9.2(b), Lean width | {0, 1, 2}; 3-4-5 triangle; one point | 2; 6; 0 | agree with first intrinsic volume | none |
| unit 11.6(b), (d) | ρ = δ₁, a = −1; ρ = δ_c, f = \|·\| | Gaussian to itself; 2(1 − Φ(a/c)) | \|a\| is needed | none |
| unit 3.11 | b = 1, a = 1; b = 0 | e⁻¹/2 = 0.183940; masses 1 and 0 | b ≠ 0 is needed | none |

### Sources and locators

All fifteen sampled targets were read at their declarations, with the variable blocks. Paths are relative to lean/OAI/NumberTheory.

| target | read | result |
| --- | --- | --- |
| 1.2 | RankCircuits/Momentum/Theta.lean, whole file | each clause and each step of the antitone argument is there |
| 3.1 | Transcendence/Tensor/Layout.lean: Layout, map, supp, Pure, shared | gluing is conditional on an element; layouts of any type |
| 3.2 | ExtendedRiemannHypothesis/Price/Defs.lean: soft, IsBlock, FlexPrice, Price | laws and support condition agree; the comparison is the README's own |
| 3.3 | RankCircuits/QPrice/Defs.lean, Crude.lean, Width.lean, Bounds.lean | the constant 2·max(c_s, 0)/ln 2 is the library's |
| 3.5 | RankCircuits/QPrice/Nonarch.lean, whole file | `toPrice`, `ofPrice` with 0 ≤ k, `exists_target` agree |
| 4.1 | RankCircuits/PriceGeometry/Basic.lean | pull-back width, powers and extension widths on nonempty sets agree |
| 4.5 | Transcendence/Tensor/WireGeometry/Defs.lean (Family), Comparison.lean (Family.cat) | same class, same fraction convention |
| 4.6 | PriceGeometry/Assembly.lean (family, geometry), Interface.lean; OAI26RHE §3.3.3, p. 158 | the class of all tables, closed up, over all fields |
| 5.4 | RankCircuits/ScoreSector/Wire.lean, Move.lean | finiteness of the support and of the classes at the moved points agree |
| 6.4 | RankCircuits/Bose/Basic.lean, Model.lean | hypotheses agree |
| 6.5 | Bose/Mask.lean, Basic.lean (model_increment); OAI26RHE p. 178 | the three mask clauses agree, unions and order included |
| 7.2 | Bose/Flat.lean | rules agree, pseudometric generality included |
| 7.3 | Bose/Extrusion.lean; OAI26RHE Definition 3.59, p. 180 | r ∈ F and negative shift score kept |
| 8.2 | Bose/Doubling.lean, Digit.lean, Assembly.lean (doubling), Jet.lean (reconstruction) | the proof gives exactly the constant stated, for any lower bound b |
| 9.1 | Bose/Width.lean, Echo.lean, Assembly.lean (Air.width_limit); GWidth.lean | the uniform constant and the route agree |

I also read the statements behind 1.1, 1.5, 3.4, 4.3, 5.1, 5.2, 6.2, 6.3, 7.4, 7.5, 8.1 and 9.2. Definitions 3.54 to 3.59 are on printed pages 176 to 180 as cited, and equation (4.83) is on page 384.

### Library declarations opened at the pins

`Mathlib/MeasureTheory/Integral/Gamma.lean:46` (`integral_rpow_mul_exp_neg_mul_rpow`), `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:125` and `:143` (`stdGaussian_map`, `stdGaussian_eq_map_pi_orthonormalBasis`), `Mathlib/Probability/Distributions/Gaussian/Real.lean:225`, `Mathlib/MeasureTheory/Measure/Prod.lean:556` (`prod_sum_right`), `Mathlib/MeasureTheory/Measure/Restrict.lean:491`, `Mathlib/Analysis/Convex/Cone/Extension.lean:144` (`riesz_extension`), `Mathlib/Analysis/LocallyConvex/Separation.lean:198`, `Mathlib/MeasureTheory/Integral/Layercake.lean:494`, `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259`, `Mathlib/Analysis/InnerProductSpace/OfNorm.lean:206`; `TauCeti/Probability/Distributions/Laplace/Basic.lean:232` and `:702`, `TauCeti/Topology/MetricSpace/CATZero.lean:101`, `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51`. None states a headline of this package.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation and ArithmeticTensorPrices. Local prices, soft maxima and their laws: ArithmeticTensorPrices. Placement convexity, wire laws, dual-test prices and the CN inequality for classes: ArithmeticTensorPricesPartII, cited here. Dual-test prices as local prices: PlanarPricesInPositiveCharacteristic, cited here. RankTestsAndBlockApproximation shares only the word "layout". Searches of main and of every open roadmap pull request for crude prices, sector prices, the one-row formula, the doubling estimate and Gaussian scale mixtures found no second owner; the hits on scale mixtures are finite or probability mixtures and kernels.

### Supplier citations

Read on main, at the open heads 571f6d5 (ArithmeticTensorPricesPartII), 4300cfd (PressureLawsAndTaggedPackets), 36ed10d (PlanarPricesInPositiveCharacteristic) and ccb2323 (SpectralPointsOfPlacedTensors), and at board commit e0070de7c for ArithmeticTensorProductFormula, called "the base" below. This settles what the previous round could not check for the base.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.4, 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ, scaling, unit half-spaces |
| 1.1, 1.3, 1.4, 1.5, 9.1 | StandardDistributions Layer 11, §11.6 | unit of this package | yes | next free id after §11.5 |
| 1.5 | StandardDistributions §3.1 | yes | yes | Laplace law |
| 1.5 | StandardDistributions Layer 3, §3.11 | unit of this package | yes | next free id after §3.10 |
| 2.1 | base §9.1 | yes | yes | β, β*, B_q, F_(q,s), Z_q |
| 2.1 | base §9.3 | yes | yes | (a) to (d) |
| 2.1 | base §9.5 | yes | yes | (f), (g) |
| 2.1 | base §11.5 | yes | yes | clause (6) |
| 3.1 | base §2.2 | yes | yes | (b); nonempty X for the support bound, C01 |
| 3.1 | base §3.1 | yes | yes | push-forward of views |
| 3.2 | base §2.1 | yes | yes | charge, operator norm |
| 3.2 | base §2.3 | yes | yes | the six laws |
| 3.2 | base §2.4 | yes | yes | first four clauses of (d) |
| 3.2 | ArithmeticTensorPrices §§8.1–8.4 | yes | yes | in bits |
| 3.4, 5.2, 5.4 | LargeDeviations §6.1 | yes | yes | method of types |
| 3.5, 4.1, 5.3, 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | (a) to (d) |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual-test prices |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes | local price at w_p |
| 4.2, 4.5 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two wire laws |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes | yes | class, and step 2 of the route |
| 4.5 | CATZeroSpaces §§1.1 and 6.2 | yes | yes | CN comparison, normed spaces |
| 5.4 | base §7.4 | yes | yes | (m), countable soft maximum |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | joint convexity |
| 7.4 | InfinitelyDivisibleLawsAndTriangularArrays Layer 3, §3.8 | **no** | no | R01; the statement is base §11.5(7) |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1 and 1.3 | yes | yes | determinant over every commutative ring |
| 9.1 | base §1.1 | yes | yes | Gaussian width |
| 9.1, 9.2 | base §1.3 | yes | yes | (a) |
| 9.2 | base §1.2 | yes | yes | (c) |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | first intrinsic volume |
| unit 3.11 | StandardDistributions §3.1 | yes | yes | zero measure at scale ≤ 0 |

The two units suit their layers and are stated for general mixing measures and scales. They state no gap and make no claim of finished work. Their Mathlib and Tau Ceti inputs exist.

The dependency check and the section check printed:

```text
depcheck: 71 roadmaps, 264 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against c3f1592440b9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward edge and no cycle. The tools do not see R01, because the cited layer exists and only its section does not. The order 6.4, 6.5, 6.8, then 6.6 and 6.7, and the order 7.2, 7.5, 7.3, 7.4 have no cycle.

### Lean file

`lake env lean` on `packages/ArithmeticTensorProductFormulaPartII/Suggested.lean` exits 0 with ten warnings, all `declaration uses sorry`. On copies, each of the ten theorems was tried with `simp`, `rfl`, `infer_instance`, `trivial`, `simp_all`, `aesop` and `exact?`; none closed. So there is no padding. The elaborated types of the 44 declarations agree with the README, and no binder is lost. Every backticked name the README presents as its own is declared.

The headlines and their statements are: finite defect (`exists_lambdaMeasure_eq_nuMeasure_add`), density (`lambdaMeasure_eq_withDensity`), hinge formula (`integral_hinge_nuMeasure`), ν_1 = B_0 (`nuMeasure_one_eq_boseMeasure`), folding and block sums (`crudePrice_fold`, `crudePrice_direct`), CN (`price_dist_sq_le_of_between`), one-row formula (`thermalValue_eq_integral_profileGain`), doubling (`isDoubling_thermalValue`) and width (`width_image_eq_gaussianWidth`). No statable headline is absent.

Downstream use: one-row formula for one price, 7 clauses: price at a width → 3.2(b), `IsPrice`; placement of the whole of E → 4.1, hypothesis on σ; good pairs → 6.2, `IsGood`; thermal value → 6.7, `thermalValue`; finiteness → 6.8; gain and ν_T → 7.1 and 1.1; identification of the measure → base §11.5(7), cited at the wrong place (R01).

Downstream use: width along an air, 5 clauses: ultrafilter and prices → 7.1; convergence of distances → 7.1; uniform error → 8.2; Gaussian width → base §1.1, `gaussianWidth`; limit → 9.1. The statement for airs was also written against the file's definitions and elaborates, with no hypothesis beyond those of the README.

Downstream use: CN inequality for prices, 4 clauses: pair distance → 3.2(b); point at a fraction → opening of Layer 4; class of tables → 4.1 to 4.4; inequality for the class → 4.5, from ArithmeticTensorPricesPartII §6.2.

Filed text: 9 sections compared; departures: none. R01 updates the place of a filed addition (board issue 40700, §2) that the board has since placed in ArithmeticTensorProductFormula §11.5(7). R02 corrects a filed statement (§6(c)). The status of 4.5(f) as cited from its owner is a citation of the owner, and its statement is carried in full. The Summary carries the filed end goals.

Source independence: 20 passages compared with 2 sources (the fifteen sampled sections and 5.1, 5.2, 6.3, 7.4 and 7.5), none shared; a search for nine consecutive common words found only formulas, binder lists and one phrase naming a theorem. Largest share OAI26lib, 38 of 45 locator lines; OAI26RHE has 7. Contents compared with OAI26RHE: independent, since its §§3.2 to 3.4 treat product formulas, functionals and arrays in another order. The library's folders Momentum, QPrice, PriceGeometry, ScoreSector and Bose match Layers 1, 3, 4, 5 and 6 to 9; the dependency lines 3.4 → 3.5 → 4.2, 4.6 → 6.6, 5.4 → 6.4, 7.4 and 8.2 → 9.1 force the order of Layers 3 to 9.

Research link: README motivation, Downstream consumers and OAI26RHE §3.4.4. The one-row formula and the measures ν_t and Λ serve the tensor-pressure method of OpenAI (2026) for zeros of L-functions of elliptic curves over ℚ and their ranks; the width formula ties prices to the first intrinsic volume. The line rests on the README and that manuscript.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions": it meets the published-mathematics, personal-mathematics and importance tests, since OAI26lib carries the central notions and headlines. OAI26RHE is an unrefereed 2026 preprint and OAI26lib a formal repository. The density 1.4(g), the Bose comparison and the finite-span clause are derived by standard analysis. The field is mathematics: probability and tensor geometry.

## Not verifiable

- The library was read as text and not built, so its proofs are not certified here, nor is the absence of `sorry` in them.
- The three end results named in the Summary are stated by other roadmaps and were not examined.

## Source issues

- none

## For the human reviewers

- **Licence.** Several definition bodies in `Suggested.lean` (`gaussianScaleMixture`, `radialMixing`, `sectorPrice`, `thermalValue`) closely match `blend`, `radialLaw`, `sector` and `thermal` in openai/math, lean/OAI/NumberTheory/RankCircuits. The manifest records that repository as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "669ea8032fcc24c8cb1f791931b535e50b9ad82c", "job": "REV-PKG-ArithmeticTensorProductFormulaPartII~3", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
