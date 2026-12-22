<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7940066377 -->
Red team round 2 pass a (claude) of 52c9ebc

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the Summary headlines ν_1 = B_0 (2.1(a)) and the density of Λ (1.4(g)) are derived in the README and stated in neither source read; no refereed source was found. Maintainers' decision 1 covers the other headlines and all notions, which OAI26lib (openai/math, a Lean development, unrefereed) carries; OAI26RHE is an unrefereed preprint of the same repository. Field: mathematics (probability, metric geometry, tensors). Lowest rung: Mathlib's `stdGaussian`.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 2 sources (1.1, 1.5, 3.3, 4.6, 5.1, 6.2, 7.4, 8.2, 9.2 against OAI26RHE; the Lean definitions against six files of OAI26lib), no sentence shared, the longest common run being six words of a definition; largest share OAI26lib, cited in all 38 locator lines against 7 for OAI26RHE; OAI26lib has no table of contents, and the cited places of OAI26RHE run §3.2.1.2 (Layers 3 and 9), §3.3.3 (Layer 4), §§3.4.3–3.4.4 (Layers 5, 6, 1, 7), (4.83) (Layer 8): independent. The needs lines force 3 before 4 and 5, then 6, 7, 8 and 9.

**Research link:** The targets are the tensor-price inputs of OpenAI's 2026 formal programme on elliptic L-functions (zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups). OAI26RHE Definitions 3.54–3.59 and OAI26lib RankCircuits/Bose carry the one-row formula, doubling and the flat width. Rests on the README's Summary and both sources.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: two Summary headlines, ν_1 = B_0 and the density of Λ, are derived in the README; no source read states them, and none is refereed. Both findings of round 1 are repaired at this head, and so are its four small corrections and four format notes; no repair introduced an error. The full pass was run again: every statement and Check with numbers was recomputed, the ten Lean theorems were compared with the README and with the library statements they restate, and every cross-roadmap citation was opened. No stated result, Check, route step or Lean declaration was found false. Accepted; two small corrections and two format notes, none blocking.

## Round 1: each earlier remark at this head

| earlier remark | at this head | witness |
| --- | --- | --- |
| pass b, F01 (P2): Busemann convexity is not a closed condition, so the route of 4.6 did not give the wire laws for limits | repaired | 4.2(b) has the second sentence "Both laws hold also for every function on S × S that is a limit, entry by entry along an ultrafilter, of pair distances of prices on S, where the field, the nonarchimedean absolute value and the width function may change along the limit" (line 523). The *Limits* bullet says "Busemann convexity is not a closed condition" and gives the estimate with legs "at fraction t up to η" (lines 535–539). The route of 4.6 reads "its members satisfy the laws by the second sentence of 4.2(b), on limits of tables" (line 634). |
| pass b, F02 (P2): 4.6 passed insertion to the closure by 4.3(e), which fixes one field and one absolute value | repaired | Line 633: "extend each d_n by 4.4(d) to a table e_n on I ⊔ {∗} … Then e_n(∗, x) ≤ t·d_n(a, b) + d_n(a, x) is bounded in n, so a subsequence of the e_n converges entry by entry". The needs line of 4.6 is "§§4.1, 4.2, 4.4 and 4.5" (line 640), and the Dependencies say "4.6 needs 4.1, 4.2, 4.4 and 4.5" (line 661). |
| passes a and b, C01: needs lines of 1.4, 2.1, 3.3 and 8.2 | repaired | 1.4: "§§1.1, 1.2 and 1.3" (line 197). 2.1: "§§1.1, 1.3, 1.4 and 1.5" (line 291). 3.3: "§§3.1 and 3.2" (line 405). 8.2: "§§3.3, 3.5, 5.2, 6.3, 6.4, 6.7 and 8.1" (line 1201). The four Dependencies paragraphs agree (lines 250, 309, 491, 1223). |
| pass a, C02: the Check of 4.3 named no ultrafilter | repaired | Line 573: "for integers i ≥ 1 … Along a nonprincipal ultrafilter u on the integers i ≥ 1, no C bounds d_i(a, b) for u-almost all i, and P_i(wire_ab(2)) = i·ln 2 tends to +∞ … Along the principal ultrafilter at one i the bound holds". |
| pass b, C02: law (1) in the route of 4.3 | repaired | Line 561: "Values of nonzero tensors are bounded below by the entry bound P_i(L, T) ≥ ln max_x v(T(x)), the same for every i since v is fixed", with its derivation from laws (1)–(4). |
| pass a N01, pass b N02: seventeen Lean names absent from the README | repaired | The last sentence of *Lean statements* (line 1382) names all seventeen; every declaration of the Lean file now occurs in the README in code font. |
| pass a, N02: the Summary called the roadmap a restatement | repaired | Line 3: "on the tensor geometry that a machine-written manuscript … and its formal library use". |
| pass b, N01: publication state of another roadmap | repaired | Line 1335 no longer says that roadmap is open; it reads "As a statement it belongs in ArithmeticTensorPricesPartII Layer 6, after §6.2". |

The repaired text was tested for new errors.

- *The new Check of 4.2 (line 552).* For d_n with sides 1 and diagonals 2 − 1/n: at n = 1 all six distances are 1; the triangle sums are 1 + 1 against 2 − 1/n and 1 + (2 − 1/n) against 1, strict for every n ≥ 1. So a point at a fraction between two distinct points is an endpoint, and the law has only trivial instances. At the limit d(m, m′) = 2 against (1/2)·0 + (1/2)·0 = 0. The last sentence follows from the second sentence of (b): were infinitely many d_n price tables, an ultrafilter on those n would make the ℓ¹ square satisfy the law.
- *The entry bound in 4.3.* The restriction to one entry x₀ is the kernel Π_a 1[x ~_a x₀] over the support, which is pure and has entries 0 and 1; the scalar 1 has value 0 since P(1) = P(1 ⊗ 1) = 2P(1) is finite. At the 3-adic entry size and T = (3, 9) both sides are −ln 3.
- *Insertion in the closure, 4.6.* e_n(∗, x) ≤ e_n(∗, a) + e_n(a, x) = t·d_n(a, b) + d_n(a, x). In the plane with a = (0, 0), b = (2, 0), t = 1/2, x = (0, 2): √5 ≈ 2.236 ≤ 1 + 2.
- *Positive multiples in 4.6.* r·d is the table of r·P, a price for v^r (4.1(a)): r·soft_W(x) = soft_(rW)(r·x), and r·ln v = ln v^r.

## C01 — The later parts are named as existing consumers and owners, and seven of them, with two parts of PressureLawsAndTaggedPackets, exist nowhere yet

A reader who looks up a consumer named in *Downstream consumers* (lines 1305–1319), or an owner named in *Scope and ownership* (line 1368), finds a text for ArithmeticTensorProductFormulaPartIII only, which is a package on the board. ArithmeticTensorProductFormulaPartIV to PartX, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIV are neither on main, nor open pull requests, nor packages on the board (the merge order, the list of open pull requests and the board's package folders were searched for each name). The README says in the present tense that Part X "uses" 3.1(a), 4.2(b) and so on, and that flats, anchors, the press and stars "belong to the later parts of the family, Parts III–X".

No statement of this roadmap depends on these sentences. The smallest change is one word and one clause: "the planned parts" where the list begins, and, at line 1368, "are outside this roadmap; the planned Parts III–X of the family are to own them". The clause letters stay as they are.

## C02 — Two routes name an input from another roadmap that their needs lines do not list

The order of work is read from the needs lines.

- The route of 4.2 (line 531) takes "the exterior decomposition of a doubled wire, the tool of the route of ArithmeticTensorPricesPartII §1.1". The needs line of 4.2 (line 541) and the Dependencies of Layer 4 list §6.1 of that roadmap only.
- The route of 4.4 (lines 580–582) works with flexible prices, which are ArithmeticTensorPrices §8.3. The needs line of 4.4 (line 586) lists §§3.5, 4.1 and 4.3; §8.3 reaches it only through 3.2.

Adding "ArithmeticTensorPricesPartII §§1.1 and 6.1" to 4.2 and "ArithmeticTensorPrices §8.3" to 4.4, in the needs lines and the Dependencies paragraph, would do. Both suppliers are earlier in the merge order, and the section check stays clean since neither edge points back.

## N01 — The citations of the two added sections still describe the addition

Five needs lines cite "StandardDistributions Layer 11 (its section on …, which this roadmap adds)" or "Layer 3 (…)" (lines 90, 161, 197, 230, 1240), the prose says "which this roadmap adds" at each use, and the supplier contracts (lines 1453–1492) restate both units with their routes and Checks. Once the units stand in StandardDistributions, the plain citations "StandardDistributions §11.6" and "StandardDistributions §3.11" say the same, and the restated units can shrink to one line each.

## N02 — A suggested extra Check for 2.1(a)

The Bose density β(r) = cosh(r/2)/(8π·r·sinh³(r/2)) can be tested directly against 1.5(e): for a radial density on ℝ³ the half-space mass m(a) satisfies m″(a) = 2π·a·β(a), and m(a) = 1/(e^a − 1) gives m″(a) = cosh(a/2)/(4·sinh³(a/2)). A wrong constant in β (4π for 8π) fails it.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.4, 1.5 | PressureLawsAndTaggedPackets §1.2 | yes, open head | yes | Λ_E as the image under (g, r) ↦ (√(2π)/r)·g off 0; σ-finite, isometry invariant, Λ(t·U) = Λ(U)/t, unit half-space mass 1/c |
| 1.1, 1.3, 1.4, 1.5, 9.1 | StandardDistributions §11.6 (added by this package) | the unit is in the package; Layer 11 on main ends at §11.5 | yes | (a) additivity, (b) dilations with \|a\|, (c) absolute continuity, (d) tails; 11.6 is the next free id and is mentioned nowhere on main |
| 1.5 | StandardDistributions §3.11 (added by this package) | the unit is in the package; Layer 3 on main ends at §3.10 | yes | (b) with b = t/n ≠ 0 and x ≠ 0; 3.11 is the next free id and is mentioned nowhere on main |
| 1.5 | StandardDistributions §3.1 | yes, main | yes | Laplace law, zero measure at scale ≤ 0, cdf at b > 0 |
| 1.2 (remark) | ThetaSeries Layer 1 | yes, main | yes | Poisson summation for a lattice; a comparison, not a need |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes, open head | yes | β, β_q, B_q, β*, σ_q, F_(q,s), Z_q; β is the density of the Lean file |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes, open head | yes | (a) 0 ≤ σ_q ≤ β*, σ_0(s, ·) → β*; (b) image of F_(q,s) under x ↦ s·x is s·B_q; (c) splitting |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes, open head | yes | (f) hinge integrals ‖u‖·ln Z_q(a/‖u‖); (g) Z_0(a) = 1/(1 − e^(−a)) |
| 2.1, 7.4 | ArithmeticTensorProductFormula §11.5 | yes, open head | yes | (6) for B_0 on Site; (7) on a separable real Hilbert space, with integrability in a, which 7.4 supplies |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes, open head | yes | (b) layouts with gluing for nonempty X, products, atoms, local matrices |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes, open head | yes | views and the push-forward |
| 3.2 | ArithmeticTensorProductFormula §§2.1, 2.3 and 2.4 | yes, open head | yes | tariff (v, flag off, 1): charge = ln, c_C = 0, maximum norm; six laws; law (6) from the other five and the dictionary in 2.4(d) |
| 3.2 | ArithmeticTensorPrices §§8.1, 8.2, 8.3 and 8.4 | yes, main | yes | soft maxima, block families, flexible prices, width functions and local prices |
| 3.4, 5.2, 5.4 | LargeDeviations §6.1 | yes, main | yes | the method of types on a finite alphabet, with the size of a type class |
| 3.5, 4.1, 5.3, 5.4 | ArithmeticTensorPrices §9.2 | yes, main | yes | (a) sum bound, (b) labels and wires, (c) moving a leg, (d) d_W is a pseudometric |
| 3.5, 4.3, 4.4, 4.6 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | dual-test prices; (c) compactness and insertion; (d) a price on ℝ² with Euclidean wires in characteristic 0 |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, open head | yes | p with −∞ at 0 is a local price for the trivial absolute value at w_p |
| 3.4 (comparison) | SpectralPointsOfPlacedTensors §§4.2 and 4.4; ArithmeticTensorPricesPartII §9.0 | yes, open heads | yes | comparisons only |
| 4.2, 4.5 | ArithmeticTensorPricesPartII §6.1 | yes, open head | yes | Busemann convexity and the crossing inequality, as defined there |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes, open head | yes | step 2 of its route concludes e(o, z)² ≤ (1 − t)·e(x, z)² + t·e(y, z)² − t(1 − t)·e(x, y)² for o at fraction t, with d(o, x) = t·d(x, y) as here |
| 4.5 | CATZeroSpaces §§1.1 and 6.2 | yes, main | yes | the CN inequality at midpoints; a normed CAT(0) space has the parallelogram identity |
| 4.3 (prose) | ArithmeticTensorPrices §9.1 | yes, main | yes | the entry bound, in bits; derived in the route, so no need |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes, open head | yes | countable soft maxima |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes, open head | yes | joint convexity of a local price in the placement at every nonarchimedean v |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1 and 1.3 | yes, main | yes | Hermite jets; the confluent Vandermonde determinant over a commutative ring, which is (−1)^(mn) at the nodes 0 and −1 |
| 9.1, 9.2 | ArithmeticTensorProductFormula §§1.1, 1.2 and 1.3 | yes, open head | yes | Gaussian width; its formula in every real inner product space; w = W |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes, open head | yes | W of a finite point set |
| 9.2 (comparison) | SpectralPointsOfPlacedTensors §8.3; PlanarPricesInPositiveCharacteristic §5.2 | yes, open heads | yes | the five laws are monotone, intersecting submodular, joint convexity, pair distances, triangle bound, as the README says |
| 6.2, 7.4 (comparison) | ArithmeticTensorProductFormula §3.3, Layers 10 and 11, §11.7 | yes, open head | yes | comparisons only |

Library declarations of the supplier contracts and of the two units were opened at the pins: twenty-one Mathlib theorems and definitions (among them `ProbabilityTheory.stdGaussian_map` for linear isometry equivalences, `Real.tsum_exp_neg_mul_int_sq`, `integral_rpow_mul_exp_neg_mul_rpow` with value b^(−(q+1)/p)·(1/p)·Γ((q+1)/p), `MeasureTheory.Measure.prod_sum_right`, `MeasureTheory.Measure.addHaar_smul`, `MeasureTheory.Measure.ext_of_charFun`, `RealRMK.rieszMeasure`, `riesz_extension`, `Polynomial.taylor`, `Filter.limUnder`) and the Tau Ceti names `TauCeti.softMaximum`, `TauCeti.IsGeodesicSegment.dist_sq_le` (weights (1 − t), t and t(1 − t), as in 4.5), `TauCeti.Probability.laplaceMeasure`, `TauCeti.Probability.charFun_laplaceMeasure` (for b > 0) and `TauCeti.Probability.laplaceMeasure_of_nonpos`.

## Dependency and section checks

```text
depcheck: 75 roadmaps, 269 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 6fda4a6790f5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order. No needs line or Dependencies paragraph lists another roadmap's sections after a singular opener, and none uses a shorthand for another roadmap.

## The adversarial pass: README statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 tails of ρ_t, ρ_∞ | t = x = 1; t ≤ 0; dim 0 | 2·Σ e^(−n²/2) = 1.506628; √(2π) = 2.506628; ρ_t = 0; every measure 0 | true | none |
| 1.2(a) D | x = 1/2, 1, 2; the bound at y = 2; A/2 ≥ 2x + n + 1 at x = 2, n = 1 | 0.999986, 0.913565, 0.499993; 2y·Θ(y) = 1.39·10⁻⁵ ≤ e⁻² = 0.135335; 2π = 6.283 ≥ 6 | true | none |
| 1.2 derivative step | n-th term of D on [2, ∞) | (1/x²)·(4x·A·e^(−A) − 2^(−n)), and 4x·A·e^(−A) ≤ e^(1+x−A/2) ≤ e^(−x−n) | true | none |
| 1.3(b) | t = x = 1; dim 0; dim ≥ 1 | 1.506628 + 1.000000 = 2.506628; masses 0 ≤ 1/t; mass 1/t | true | none |
| 1.4(c) | half-space of a·ν_(at) against the image of ν_t | both q/(t(1 − q)) with q = e^(−c/(at‖x‖)) | true | none |
| 1.4(d), (g) | n = 1, 2, 3; general n | densities 1/x², 1/(2‖x‖³), 1/(π‖x‖⁴); the tail at s from the density and from √(2π)·E‖g‖/s: 2/s, π/s and 4/s on both sides; in general 2√π·Γ((n+1)/2)/(Γ(n/2)·s) on both sides | true | none |
| 1.4(g) route | the inner integral | (2π)^(−n)·(1/2)·Γ((n+1)/2)·(4π/‖x‖²)^((n+1)/2) = Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)) | true | none |
| 1.5(e), (f) | t = a = ‖x‖ = 1; x = 0; the derivative in u | 0.581977 against 1; 0.458675; both 0; −q/(t(1 − q)) | true | none |
| 1.5 manuscript density | derivative of 1/(t(e^(a/t) − 1)) | −e^(a/t)/(t²(e^(a/t) − 1)²) = −(2t·sinh(a/(2t)))^(−2) | true | none |
| 2.1(a) | β against 1.5(e) by m″(a) = 2π·a·β(a) | cosh(a/2)/(4·sinh³(a/2)) on both sides | true | N02 |
| 2.1(b), (c) | t = 2, ‖x‖ = 1; n = 3 in 1.4(g) | 2⁻⁴·β(1/2) = 0.318229 < 1/π = 0.318310; 1/(π‖x‖⁴) | true | none |
| 3.1 layouts | X = ∅; {0, 1}^ℕ on ℕ; merging two sites | support ∅; a layout with support ℕ; the atom at c | true | none |
| 3.2(b) | entry size, 3-adic; ℚ with the usual absolute value | laws hold at width 0; the all-ones kernel has entries 1 and norm 2 | true | none |
| 3.3(i), (ii) | ℓ¹ crude price; m = 2, 3; flag on at an archimedean v | c = 1 ≤ 2; j·ln 2 ≤ 2·ln m (0.693 ≤ 1.386; 1.386 ≤ 2.197); the laws force k = 0 and P ≡ 0 on nonzero tensors is one, so the class is not empty | true | none |
| 3.4(iii), (iv) | ℓ¹; entry size; empty family; a zero member | triangle inequality with equality on disjoint supports; maximum; −∞ on both sides; ignored on both sides | true | none |
| 3.5(v) | k = 0; k < 0; k = 2 on ℚ₃ and on ℚ | scaling by the largest entry gives law (4) at the trivial v′; v^k is no absolute value unless v is trivial, so the hypothesis fails; \|·\|₃² is one, \|1 + 1\|² = 4 > 2 is not | true | none |
| 4.1(a) | constant f; non-injective f in an extension; r = 1/2 | pull-back is the entry size, ln 2 against 0 on the cut price; W′(f(s)) = W(s) forces d = 0 on fibres; (1/2)·P at W/2 | true | none |
| 4.2(b) | ℓ¹ square; the d_n of its Check | d(z, z′) = 2 > 0; convex for every n, limit not | true | none |
| 4.3(e) | i·P_0 along a nonprincipal and a principal ultrafilter | +∞; 3·ln 2 at i = 3 | true | none |
| 4.5(f), 4.6(c) | plane; tripod; ℓ∞; a = b; t = 0; z = m | 1 = 1; 1 ≤ 3; 4 > 0 excluded; d(m, z) ≤ d(a, z); same; 0 = t(1 − t)·D²·(t + (1 − t) − 1) | true | none |
| 5.1 scores | X = {0, 1}², w = x₁·x₂ | 0 + 1 ≠ 0 + 0 | true | none |
| 5.2(a), (d) | one letter; X = {0, 1} at one site, d(x) = x, T = (1, 1) | ln v(c) + w(x); U = e₀ has w(0) ≤ P^sec(T) | true | none |
| 5.4(g) | D = 1, w = (0, 3); D = 0; ℕ with c = D = 1 | ln(1 + e³) = 3.048587, the Gibbs supremum over types; 3; 0.458675 | true | none |
| 6.3(c) | n = kq + j in the fifth rule; f(c) = (c, 0) | score defect (a − b)·j ≤ \|a − b\|·k; −∞ against ≥ 0 | true | none |
| 6.5(g) | pointwise in gains, with A = max(π_r, M_H), B = max(π_q, M_F), C = M_G | max(A, C) + B ≤ max(A, B) + max(B, C) in both cases C ≤ A and C > A | consistent with 7.4 | none |
| 6.6(i), (j) | Euclidean sites, m = (1 − t)p + tq | gains are convex; (1 − t)t² + t(1 − t)² − t(1 − t) = 0 | consistent | none |
| 6.8 | F = G = ∅; two taps at D = 2, c = 1; p of the score of r | 0 ≤ 0; 3.731009; D·ln N → ∞ | true | none |
| 7.2(a), 7.3(b) | F = {r}; the formula of 7.4 | hc(‖y₀‖, −b₀/T); gain of F ∪ (F + u₀) = gain of F + (⟨y₀, k⟩ + b₀)⁺ | consistent | none |
| 7.4(c), (d) | F = ∅; one tap; two taps ±1 on ℝ; taps at 1 and 2; dim 0 | 0; 0.458675; 2·hc(1, 1) = 0.917350 = the bound of 6.8; hc(2, 1/T); 0 | true | none |
| 7.5(e) | the three Checks; the limit step | 0.917350 = 0.229338 + 0.688013; 0 ≤ 0.458675; 1.865504 > 0.917350; (1 − e)(s − e·g) + e(s + g) = s + e²·g | true | none |
| 8.1, 8.2 | one tap; two taps ±1; taps at 1 and 2; F = ∅, {r} | D·ln((1 + e^(−y/2))/2), within c₀/(4t); within 1/(2t) ≤ 1/t; within 1/(4t) ≤ 1/t; 0 ≤ c/t | true | none |
| 8.2 Hermite | d even and odd | m + n = d + 1; determinant (−1 − 0)^(mn) = ±1 | true | none |
| 9.1(a), 9.2(b), (c) | two points; {0, 1, 2}; a triangle; the constant of F_2 | ‖x − y‖; 2; half the perimeter; c = \|s\| | true | none |
| StandardDistributions §11.6 | point mass at c on ℝ; ρ_∞; a = −1 | 2(1 − Φ(a/c)); 1/a; \|a\| needed | true | none |
| StandardDistributions §3.11 | b = 1, a = 1; b = 0 | e⁻¹/2 = 0.183940; point mass against the zero measure | true | none |

## The adversarial pass: declarations of Suggested.lean

All declarations lie in `namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartII`, under `open MeasureTheory ProbabilityTheory Real` and `open scoped Classical RealInnerProductSpace`. The file has no `variable` line, so every binder is in the declaration's own signature. The sections are `Measures`, `Bose`, `Prices`, `Sector`, `Models`; the rest stand at the top level of the namespace.

| declaration | section; instance context | instance tried | values | result |
| --- | --- | --- | --- | --- |
| `gaussianScaleMixture`, `radialMixing`, `inverseMixing`, `nuMeasure`, `lambdaMeasure` | Measures; E finite-dimensional inner product space with a measurable space | t = 0; t < 0; u = 1; tail of `inverseMixing` at x | `ofReal (2/0) = 0`; 0; R = 0 on a null set; √(2π)/x | README 1.1; bodies agree with the library's `blend`, `radialLaw`, `ν`, and with Λ after composing the two images |
| `exists_lambdaMeasure_eq_nuMeasure_add` | Measures; adds `BorelSpace E`, 0 < t | dim 0; dim ≥ 1 | 0 = 0 + 0; δ of mass 1/t | true; README 1.3(b) |
| `lambdaMeasure_eq_withDensity` | Measures; 0 < finrank | n = 1, 3; x = 0 | 1/x², 1/(π‖x‖⁴); the value at 0 is on a null set | true; README 1.4(g) |
| `integral_hinge_nuMeasure` | Measures; a, t > 0 | x = 0 | a/(t·0) = 0, log(1 − 1) = 0, 0 = 0 | true; README 1.5(f) |
| `Site`, `boseDensity`, `boseMeasure`, `nuMeasure_one_eq_boseMeasure` | Bose; no binders | r = 0; half-space mass | 1/0 = 0 as β(0) = 0 there; 1/(e^a − 1) | true; README 2.1(a) |
| `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `PriceFn` | Prices; ι, X, K of the lowest universe | X = ∅; ι = ∅ with two points | a layout; not a layout | README 3.1 |
| `softMax`, `logCharge` | Prices | w = 0; all entries ⊥; I empty; r = 0 | maximum; ⊥; ⊥; ⊥ for every k | Conventions, 3.3 |
| `IsCrudePrice`, `labelData`, `labelTensor`, `crudeWidth` | Prices; `Field K`, any `AbsoluteValue K ℝ` | ℓ¹ with the flag off | width 1 at every nonempty s | README 3.3; fields agree with the library's `QPrice` |
| `crudePrice_fold`, `crudePrice_direct` | Prices; s nonempty, L a layout supported in s, I a `Fintype` | ℓ¹; I empty; block family with a zero member | ln Σ‖T_i‖; ⊥ on both sides; ignored | true; README 3.4(iii), (iv) |
| `IsPrice` | Prices; includes `IsNonarchimedean v` and the two conditions on W | entry size at W = 0 | all five laws | README 3.2(b); fields agree with the library's `Price` |
| `price_dist_sq_le_of_between` | top level; `IsPrice v W P`, t ∈ [0, 1] | a = b; z = m | d(m, z)² ≤ d(a, z)²; 0 ≤ 0 | true; README 4.6(c) |
| `IsLocalMap`, `SectorTrial`, `sectorPrice` | Sector; `Field K` | no flat trial with a nonzero row | ⊥ | README 5.1; agrees with the library's `Trial` and `sector` |
| `modelData`, `modelScore`, `modelTensor`, `modelPrice`, `billedPair`, `thermalValue`, `IsGood` | Models | one tap at the site of r; r ∈ F | sup_n (−c·n) = 0; a coordinate d_r at the site of r | README 6.2, 6.7 |
| `profileGain` | top level; inner product space | F = ∅ | 0 | README 7.1 |
| `thermalValue_eq_integral_profileGain` | top level; E : Type, finite-dimensional, Borel; 0 < T; `IsGood r F` | F = ∅; one tap | 0 = 0; hc(D, c/T) | true; README 7.4(d); the library's `thermal_formula` has the same hypotheses |
| `IsDoubling`, `isDoubling_thermalValue` | top level; `IsGood r F`, b ≤ every score of `insert r F` | F = ∅; one tap | c = 0, 0 ≤ 0; c₀/(4t) ≤ c₀/(2t) | true; README 8.2; the constant is that of the library's proof |
| `gaussianWidth`, `width_image_eq_gaussianWidth` | top level; s nonempty | singleton; two points | 0 = W({σ x}); ‖x − y‖ | true; README 9.2(b) |

The ten theorems are the README's headline statements, none follows by one tactic from a definition or a library lemma, and no headline that is statable is absent. The elaborated types supplied with the head (44 declarations) were compared with the README statements; no Lean was run in this pass.

## Verified sound

- Declarations read: 44 (10 theorems, 34 definitions and structures). Targets read: 38 numbered sections with every clause, and the two units added to StandardDistributions. Checks tested: 71 in the README and 5 in the additions; every one with a number was recomputed and none is false, vacuous or a restatement of its definition.
- Locators verified: 13 places in OAI26RHE (§3.2.1.2 at pp. 127 and 130, §3.3.3 at p. 158, Definitions 3.54–3.59 at pp. 176–180, the three named paragraphs at pp. 178–180, equation (4.83) at p. 384; OAI26RHE lines 6478, 6620, 8124, 9063, 9086, 9102, 9135, 9169, 9193, 9218, 9246, 9260, 19626). In OAI26lib at the cited commit, thirteen files were opened at the declarations the README names: Bose/Assembly (doubling, Air.width_limit, width_formula), Bose/Formula (Heat.formula, Air.formula, thermal_formula, model_formula), Bose/Flat (billPair, thermal, Good, Air, Heat, U), Bose/FlatMix (U_mix), Bose/Extrusion (extrusion), Bose/Model (model), Bose/Tap (tap_map, for monoid homomorphisms, which agrees with the clause f(1) = 1), QPrice/Defs (ColumnBound, QPrice, width, dist), QPrice/Direct (fold, direct), Momentum/Defs (all seven names), Momentum/Tails (ν_halfspace), ScoreSector/Defs (Trial, Flat, payoff, sector) and ExtendedRiemannHypothesis/Price/Defs (soft, IsBlock, FlexPrice, Price).
- Sibling citations checked: 29 rows above, covering every needs line; 26 library declarations at the pins (21 of Mathlib, 5 of Tau Ceti); the carriers `AbsoluteValue`, `IsNonarchimedean`, `WithBot`, `EReal`, `Polynomial`, `Ultrafilter` and the measure operations are those the Lean file itself uses.
- Supplier additions: both units carry a title, the statement, a route from which the statement follows, a needs line and Checks; no source, no record line, no gap. Neither statement is in StandardDistributions, in another roadmap, in Mathlib or in Tau Ceti: main has the Laplace law as a difference of exponentials (its §4.4) and the scale mixture of its §11.1 with a probability as mixing law; an open roadmap on identifiability of mixtures has normal variance mixtures with a finite mixing measure, for another statement. The filed text places the Laplace statement with §3.1, and the unit stands at the end of that layer.
- Ownership: Λ, the Bose measures, layouts, prices at a tariff, the determination by hinge integrals, the wire laws and the CN clause are cited from their owners. A search of main and the open roadmaps for crude prices, sector prices and scale mixtures with an infinite mixing measure found no second owner. No declaration of the Lean file has the fully qualified name of a declaration in another roadmap's file.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number, no line number of a source or of a library file in the README or the docstrings. Every section has a needs line, a locator line and a status. The change is confined to the package folder.

Filed text: 9 sections compared; departures: none. The clause f(1) = 1 in 6.3(c) is `corrected: F02` of an earlier repair and is right. The filed addition on hinge integrals is followed to ArithmeticTensorProductFormula §11.5(7), where that text now stands; the filed citations of PlanarPricesInPositiveCharacteristic §4 are followed to its §§1.4 and 5.2. The second sentence of 4.2(b), 1.4(g), 9.2(c) and 7.5(e) are additions, each true on the instances above.

Source independence: 9 passages compared with 2 sources (1.1, 1.5, 3.3, 4.6, 5.1, 6.2, 7.4, 8.2, 9.2 against OAI26RHE; the Lean definitions against six files of OAI26lib), no sentence shared, the longest common run being six words of a definition; largest share OAI26lib, cited in all 38 locator lines against 7 for OAI26RHE; OAI26lib has no table of contents, and the cited places of OAI26RHE run §3.2.1.2 (Layers 3 and 9), §3.3.3 (Layer 4), §§3.4.3–3.4.4 (Layers 5, 6, 1, 7), (4.83) (Layer 8): independent. The needs lines force 3 before 4 and 5, then 6, 7, 8 and 9.

Research link: The targets are the tensor-price inputs of OpenAI's 2026 formal programme on elliptic L-functions (zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups). OAI26RHE Definitions 3.54–3.59 and OAI26lib RankCircuits/Bose carry the one-row formula, doubling and the flat width. Rests on the README's Summary and both sources.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the Summary headlines ν_1 = B_0 (2.1(a)) and the density of Λ (1.4(g)) are derived in the README and stated in neither source read; no refereed source was found. Maintainers' decision 1 covers the other headlines and all notions, which OAI26lib (openai/math, a Lean development, unrefereed) carries; OAI26RHE is an unrefereed preprint of the same repository. Field: mathematics (probability, metric geometry, tensors). Lowest rung: Mathlib's `stdGaussian`.

## Not verifiable

- The library was read as text and not built; no claim is made that its proofs are complete.
- The T2 routes of Layers 3–8 were checked at their statements and against the outlines. The files Cut, Crossing, Landscape, Slant, Splice, Controls, Grid, Insert, Compact, Slice, Refine, Product, Sum, Move, Row, Mask, Profile, Linearize, Represent, Digit, Jet and JetMove were not opened in this pass.
- The doubling constant of 8.2 was tested on the line only.
- That no roadmap states intersecting submodularity or the triangle bound for prices at a nontrivial absolute value (9.2, Comparisons) was checked by a search of main and the open heads for the first law only.

## Source issues

- none

## For the human reviewers

- Scope: ν_1 = B_0 (2.1(a)) and the density of Λ (1.4(g)), both Summary headlines, are derived in the README from statements of OAI26lib; no file of it read states them, and no refereed source is cited.
- Licence: the bodies of `gaussianScaleMixture`, `radialMixing`, `thermalValue`, `billedPair`, `IsGood`, `SectorTrial` and `sectorPrice`, and the fields of `IsCrudePrice` and `IsPrice`, agree with openai/math (Apache-2.0): RankCircuits/Momentum/Defs.lean, Bose/Flat.lean, ScoreSector/Defs.lean, QPrice/Defs.lean, ExtendedRiemannHypothesis/Price/Defs.lean; names and docstrings differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "52c9ebc0093fc29f84aba88ba0c1f1606987faef", "job": "RT-ArithmeticTensorProductFormulaPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
