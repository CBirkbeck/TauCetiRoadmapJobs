# Review of ArithmeticTensorProductFormulaPartII (pull request #7877 at b5ce270)
**Verdict:** accepted

**Summary.** Accepted: a second full pass at the same head finds no finding. Every sampled section agrees with the manuscript and the library at its locator, every recomputed value agrees with the text, the Lean statements say what the README says, and each supplier citation resolves to a section that states what is used. There are two small corrections (a quantifier lost in 2.1(d), and a scope sentence whose "Its" points at the wrong roadmap) and one format note, none blocking. One licence question is left for a human.

## C01 — 2.1(d) does not say which q its second identity is for

Clause (d) of 2.1 (line 265) reads "For integers q ≥ 1, B_q + ν_(1/q) = ν_1. For s > 0, F_(q,s) + ν_(1/(qs)) = ν_(1/s)." In the second sentence q is free, and at q = 0 the index 1/(qs) has no meaning. The identity it rests on, ArithmeticTensorProductFormula §9.3(c), is for q ≥ 1 and s > 0, and the route of (d) uses it only there. A wording that is right: "For integers q ≥ 1 and s > 0, F_(q,s) + ν_(1/(qs)) = ν_(1/s)."

## C02 — In the scope section, "Its sector prices and devices" names objects that ArithmeticTensorProductFormula does not have

Under *Relations to ArithmeticTensorProductFormula* (line 1387) the first bullet uses "its" for that roadmap, so the second, "Its sector prices and devices restate a second development of the library that parallels its Layers 3, 4, 10 and 11", reads as if that roadmap had sector prices and devices. It has scored prices over boxes of views (its §3.3) and features, taps and masks at the Gaussian width (its Layers 10 and 11); the sector prices and devices are 5.1 and 6.1–6.2 here. A wording that is right: "The sector prices and devices here (5.1, 6.2) restate a second development of the library that parallels its Layers 3, 4, 10 and 11."

## N01 — Two Checks use later sections that their *Needs* lines do not list

The first Check of 1.1 (line 95) uses Θ "as in 1.2", and the Check of 5.3 (line 772) uses 5.4(g). Marking each as used by the Check only would do.

## Verified sound

Earlier remarks (the head is unchanged since the previous review, which had no finding): its remark on 2.1(d) stands as C01 ("For s > 0, F_(q,s) + ν_(1/(qs)) = ν_(1/s)", not repaired); its remark on "Its sector prices and devices" stands as C02 (not repaired); its format note stands as N01. Its remark that StandardDistributions §3.11 would sit better in Layer 4 is not repeated: the filed text, §1, board issue 40700, files that statement as an addition to StandardDistributions §3.1, which is Layer 3, and the section is carried there as filed.

Adversarial pass (values recomputed in this review):

| statement | instances tried | this side | other side | result |
|---|---|---|---|---|
| 1.1 ν_t, Λ, ρ_t, ρ_∞ (sampled) | tail of ρ_1 at x = 1; manuscript mixing tail; dim 0 | 2Θ(1/√(2π)) = 1.506628; 2∫e^(−x²s²/2)ds = √(2π)/x | README 1.506628; ρ_∞ tail √(2π)/x; all measures 0 | holds; library Defs.lean (radialLaw, blend, ν, Λ) same bodies |
| 1.2(a) theta defect | x = 1/2, 1, 2; functional equation at 1 | D = 0.999986, 0.913565, 0.499993; 1 − 2Θ(1) = 0.913565 | 1 − D(1/2) = 1.395e−5 ≤ e^(−2) = 0.135335 | holds; route inequalities rechecked (A/2 ≥ 2x + n + 1 at n = 1, x = 2: 6.28 ≥ 6) |
| 1.3(b) `exists_lambdaMeasure_eq_nuMeasure_add` | t = x = 1 tails; dim 0 | 1.506628 + D(1/√(2π)) = 1.506628 + 1.000000 | √(2π) = 2.506628; dim 0 both sides 0 ≤ 1/t | holds; library Λ_eq, defect_univ_le |
| 1.4(g) `lambdaMeasure_eq_withDensity` | n = 1, 2, 3, 4 at ‖x‖ = 1.3, r-integral by quadrature | 0.591716, 0.227583, 0.111449, 0.064298 | Γ((n+1)/2)π^(−(n−1)/2)‖x‖^(−n−1): same to 9 digits | holds; constant (2π)^(−n)·½Γ·(4π)^((n+1)/2) reduces as stated |
| 1.5(e), (f) `integral_hinge_nuMeasure` (sampled) | t = 0.7, a = 1.1, ‖x‖ = 1.9; x = 0 | mass 1.110343 by the series; layer-cake integral 1.092617 | q/(t(1−q)) = 1.110343; −‖x‖ln(1−q) = 1.092617; x = 0: both 0 | holds; library ν_halfspace, integral_hinge_ν same statement |
| 2.1(a) `nuMeasure_one_eq_boseMeasure` (sampled) | constant of β via m″(1); density at t = 2 | cosh(½)/(4sinh³(½)) = 1.992295; 2^(−4)β(½) = 0.318229 | 2π·β(1) = 1.992295; β*(1) = 0.318310 above | holds; hinge integrals agree with ATPF §9.5(f), (g) |
| 2.1(d) (C01) | q = 0 in the second sentence | 1/(qs) undefined | ATPF §9.3(c): q ≥ 1, s > 0 | wording |
| 3.2 prices at a width (sampled) | entry size; kernel (1,1) over ℚ | max-norm laws hold at W = 0 | usual absolute value: operator norm 2 with entries 1 | holds; `IsPrice` = library Price (ultra, five laws) |
| 3.3 crude prices | ℓ¹ over ℚ, flag off; m ≥ 2 | w_P({a}) = 1; least j has j·ln 2 ≤ 2 ln m | true constant 1 ≤ route's 2 | holds; `IsCrudePrice` = library QPrice field by field |
| 3.4 `crudePrice_fold`, `crudePrice_direct` (sampled) | ℓ¹ price; entry size; empty family; s ⊋ support | triangle inequality; disjoint supports add; −∞ = −∞ | w_P monotone in s (sum out a coordinate: kernel meets both bounds) | holds; library fold, direct same hypotheses |
| 3.5(v) | k = 0; usual absolute value and k = 2 | v′ trivial, kernels rescale by largest entry | abs(1 + 1)² = 4 > 2 | holds |
| 4.1 pull-backs, powers (sampled) | constant f; r·P | atom at a: P = ln max v; r·soft_W = soft_(rW)(r·) | cut price ln 2 against ln 1 = 0 | holds; library pull, Extends.width, Extends.d |
| 4.2 wire laws | ℓ¹ square; d_n with diagonals 2 − 1/n | two midpoints at distance 2 > 0 | every triangle strict in d_n, limit is the ℓ¹ square | holds; convention = ATPII §6.1 and library Between |
| 4.4 insertion (sampled) | t_i = 0; I one point | d_Q(a_i, i) = 0 | library insert_many: any type I, t in [0, 1] | holds |
| 4.5/4.6 `price_dist_sq_le_of_between` (sampled) | Euclid; tripod; ℓ∞; a = b | 1; 1; 4; d(m,z)² | 1; 3; 0 (excluded); d(a,z)² by the triangle inequality | holds; = library Geometry.cat, same Between |
| 5.3 products and sums (sampled) | wire X = {0,1}, w = (0,3), D = 1; n = 0 | soft_1(0, 3) = 3.048587 | 5.4(g) value 3.048587; 0·∞ = 0 | holds; library sector_tmul, sector_sum_le_soft, sector_le_soft_entry |
| 5.4(g) wires | D = c = 1 on ℕ; D = 0; X = ∅ | −ln(1 − e^(−1)) = 0.458675; sup = 0; −∞ | hc(1,1) = 0.458675; hc(0,c) = 0 | holds |
| 6.1 pairs, books, devices (sampled) | Pair, Fits, profile, Book, tap, row | as README | library Book.lean, Device.lean (score is a field) | holds |
| 6.3 rules of devices (sampled) | k-recover rule; f(c) = (c, 0) | a(n mod k) ≤ b(n mod k) + abs(a−b)·k | f(1) ≠ 1: bills −∞ against ≥ 0; library tap_map asks a monoid hom | holds |
| 6.5 increments and masks (sampled) | F = G = H = ∅; q = r | 0 ≤ model(r,{q}) | subadditivity of 6.8 follows | holds; library universal, mask_bill_ge, mask_bill_free, mask_bill_le, model_increment |
| 6.8 bound | score gap 0 at D > 0 | restriction to N letters: D·ln N → ∞ | bound asks goodness | holds; library model_bound same hypothesis |
| 7.2 rules of U (sampled) | one tap D = c = T = 1; p = r | hc(1,1) = 0.458675; hc(0,0) = 0 | library U_wire, U_increment (F ∪ {q} ⊆ H) | holds |
| 7.4(d) `thermalValue_eq_integral_profileGain` | one tap; F = ∅; dim 0; ∫hc da | hc(‖x‖, a/T); 0; 0; T‖x‖²π²/6 = 1.644934 | 1.5(f); gain 0; ν_T = 0 | holds; = library thermal_formula |
| 7.5(e) | ray (1,−1), (3,−3), (2,−2); score raised | hc(2,2) = 0.917350; hc(2,1) = 1.865504 | ½hc(1,1) + ½hc(3,3) = 0.917350 | equality; violation exceeds |
| 8.2 `isDoubling_thermalValue` (sampled) | one tap D = c₀ = t = 1; taps ±1 on ℝ, W = 2, t = 0.1, 1, 10; F = ∅ | −0.219070; −1.373, −0.438, −0.0494; 0 | c/t = 0.5; 10, 1, 0.1; 0 | holds; library proof gives exactly this c for any lower bound b |
| 9.1, 9.2 `width_image_eq_gaussianWidth` (sampled) | {x,y}; {0,1,2}; uniform c for F_2 | ‖x−y‖; √(2π)·2∫g⁺dγ = 2; c = card s | hypothesis; W = 2; ∫κ(ρ)dΛ = w ln 2 | holds; = library width_formula |
| StandardDistributions §3.11 | tail at a = 1; b = 0 | mixture integral 0.183940 | e^(−1)/2 = 0.183940; point mass against zero measure | holds |
| StandardDistributions §11.6 | ρ = δ_1, a = −1; ρ_∞ with f = ⟨x,·⟩⁺ | image of N(0,1) is itself; mass 1/a | needs the absolute value of a; PLTP §1.2 unit half-space | holds |
| Scope bullet (C02) | referent of "Its" | ATPF: scored prices, features | sector prices are 5.1 here | wording |

Supplier citations of the sections (every section is new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes, open head | yes | Λ_E by the same image; σ-finite, isometries, scaling, unit half-spaces |
| 1.1 | StandardDistributions §11.6 | yes, this pull request | yes | (a)–(d) |
| 1.3 | StandardDistributions §11.6 | yes | yes | (a) |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ(t·U) = Λ(U)/t |
| 1.4 | StandardDistributions §11.6 | yes | yes | (b), (c), (d) |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ({⟨x,·⟩ > c}) = 1/c |
| 1.5 | StandardDistributions §3.1 | yes, main | yes | the Laplace law |
| 1.5 | StandardDistributions §3.11 | yes, this pull request | yes | (b) at b = t/n, x ≠ 0 |
| 1.5 | StandardDistributions §11.6 | yes | yes | countable additivity |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes, open head | yes | β, β*, B_q, F_(q,s), σ_q, Z_q |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes | yes | (a), (b), (c) |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes | yes | (f), (g) |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes | yes | (6), with its step 2 |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | (b) |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | (a), push-forward |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | charge, c_C, norms |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | (c), six laws |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes | yes | (d) |
| 3.2 | ArithmeticTensorPrices §§8.1–8.4 | yes, main | yes | soft maxima, block families, flexible and local prices |
| 3.4 | LargeDeviations §6.1 | yes, main | yes | types, their number and class sizes |
| 3.5 | ArithmeticTensorPrices §9.2 | yes | yes | (a), (b) |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | dual-test prices |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, open head | yes | local price at w_p, trivial absolute value |
| 4.1 | ArithmeticTensorPrices §9.2 | yes | yes | (b), (d) |
| 4.2 | ArithmeticTensorPricesPartII §1.1 | yes | yes | route step 3, as a tool |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws, same fraction convention |
| 4.4 | ArithmeticTensorPrices §8.3 | yes | yes | flexible prices |
| 4.5 | ArithmeticTensorProductFormulaPartIII §6.1 | yes, open head | yes | (a), fraction t, every member |
| 4.5 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes | yes | class hypotheses; route step 2 |
| 4.5 | CATZeroSpaces §§1.1, 6.2 | yes, main | yes | CN at midpoints; normed case |
| 5.2 | LargeDeviations §6.1 | yes | yes | types |
| 5.3 | ArithmeticTensorPrices §9.2 | yes | yes | (a) |
| 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes | yes | (m), countable soft maximum |
| 5.4 | LargeDeviations §6.1 | yes | yes | types |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | joint convexity at nonarchimedean v, same fractions |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes | yes | (7) |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1, 1.3 | yes, main | yes | determinant (−1)^(mn) at nodes 0, −1 |
| 9.1 | ArithmeticTensorProductFormula §§1.1, 1.3 | yes | yes | w; w = W |
| 9.1 | StandardDistributions §11.6 | yes | yes | (d) |
| 9.2 | ArithmeticTensorProductFormula §§1.2, 1.3 | yes | yes | 1.2(c) for every finite-dimensional V ⊇ S |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes, open head | yes | first intrinsic volume |

- Source locators checked against the text: OAI26RHE at 11 places by printed page (127, 130, 158, 176, 177, 178, 179, 180, 384; running heads agree, for example OAI26RHE lines 6435, 9132, 19603); OAI26lib at commit 25d68c0 in 22 files, statements compared for 1.1, 1.3, 1.5, 3.1–3.4, 4.1, 4.2, 4.4, 4.6, 5.3, 6.1–6.3, 6.5, 6.7, 6.8, 7.1, 7.2, 7.4, 8.2, 9.2.
- Library declarations opened at the pins: the 25 Mathlib names of the supplier contracts and of the two new StandardDistributions sections all elaborate under `#check`; Tau Ceti `TauCeti.Probability.laplaceMeasure`, `charFun_laplaceMeasure`, `laplaceMeasure_of_nonpos` (Probability/Distributions/Laplace/Basic.lean), `TauCeti.IsGeodesicSegment.dist_sq_le` (Topology/MetricSpace/CATZero.lean), `TauCeti.softMaximum`.
- Cross-roadmap citations resolved: 42 rows above, against main and the open heads of ArithmeticTensorProductFormula, PressureLawsAndTaggedPackets, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartIII, SpectralPointsOfPlacedTensors and PlanarPricesInPositiveCharacteristic.
- Automatic checks: all passed. Rerun here: `depcheck: 79 roadmaps, 291 edges, 0 problem(s)`; `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on Suggested.lean gives the 10 `sorry` warnings and nothing else; `#check @` of all 44 declarations shows every binder the README statement needs; the one-tactic probe (rfl, simp, norm_num, decide, infer_instance) closes none of the 10 theorems.
- Supplier addition: StandardDistributions gains §3.11 after §3.10 and §11.6 after §11.5, 79 added lines, no old line changed; no record line, no source line; both statements follow from the route written in them; Mathlib and Tau Ceti have neither, nor does another roadmap (IdentifiabilityOfFiniteMixtures §5.2 and KernelsAndSpectralMethods §8.2 state other facts about mixtures).
- Filed text: 9 sections compared; departures: none. 6.3(c) is carried with f(1) = 1 as `corrected: F02`, checked here on f(c) = (c, 0). The filed addition on hinge integrals is followed to ArithmeticTensorProductFormula §11.5(7) and the filed CN addition to ArithmeticTensorProductFormulaPartIII §6.1(a), where those texts now stand; the filed citation of ThetaSeries Layer 1 is carried as the remark of 1.2. Beyond the filed text: 1.4(g), 7.5(e) as a clause of its own, 9.2(c), further Checks.
- metadata.toml: topic math.PR, `core = true`; nothing changes outside the folder except the supplier addition.

Downstream use: one-row formula for one price (7.4(d)), 7 clauses: E → Mathlib; P → 3.2(b) `IsPrice`; σ with W({σx, σy}) = ‖x − y‖ → 4.1; F good for r → 6.2 `IsGood`; thermal value → 6.7 `thermalValue` (6.2 `modelPrice`, 5.1 `sectorPrice`); gain → 7.1 `profileGain`; ν_T → 1.1 `nuMeasure`.

Downstream use: width on a flat (9.2(b)), 5 clauses: E → Mathlib; P → 3.2(b) `IsPrice`; σ → as above; W(σ(s)) → `Finset.image`; w(s) → ArithmeticTensorProductFormula §1.1, restated as `gaussianWidth`.

Downstream use: folding and direct sums (3.4), 5 clauses: crude price → 3.3(c) `IsCrudePrice`; s nonempty finite → `Finset`; L supported in s → 3.1 `IsLayout`, `IsSupportedIn`; block family → 3.1 `IsBlockFamily`; soft_(w_P(s)) → Conventions `softMax`, 3.3 `crudeWidth`.

Overlap check: read ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, ArithmeticTensorPrices; shared: the Gaussian width, the Bose measure, layouts and prices at a tariff (owner ArithmeticTensorProductFormula, cited), Λ (owner PressureLawsAndTaggedPackets, cited), the CN inequality for classes (owner ArithmeticTensorProductFormulaPartIII, cited); folding for crude prices here and recognition for books in ArithmeticTensorProductFormulaPartIII §§3.2(i), 3.3(ii) assume different laws and are compared in 3.4; RankTestsAndBlockApproximation shares nothing.

Source independence: 14 passages compared with 2 sources (OAI26RHE at Definitions 3.54 and 3.57, the paragraphs on the direct-sum rule, the increment, one row and one tap, the width on a flat, and (4.83); OAI26lib docstrings of blend, radialLaw, Λ, IsBlock, FlexPrice, QPrice, width against the Lean docstrings and 1.1, 3.1–3.3), no sentence shared beyond formulas; largest share OAI26lib, 38 of 38 locator lines (OAI26RHE in 7); OAI26lib has no table of contents and the layers do not follow its folders; OAI26RHE's places run pp. 127, 130, 158, 176–180, 384 against Layers 3, 9, 4, 5–7 and 1, 8: independent.

Research link: The headline targets are the measure and tensor-price inputs of OpenAI's 2026 formal programme (OAI26RHE, OAI26lib) towards zeros of elliptic L-functions on the central line, rank equal to analytic order, and finiteness of Ш; OAI26RHE Definitions 3.54–3.59 (pp. 176–180) carry ν_t and the one-row pressure. Rests on the README's Summary and on OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions…") meets the tests of publication, personal mathematics and fit: OAI26lib and OAI26RHE (openai/math, unrefereed, read at commit 25d68c0) carry every headline; 2.1(a) and 1.4(g) are derived here between the collection's own ν_t, Λ and B_0 (OAI26RHE p. 179 gives Λ as spherical measure times dR/R²). Field: mathematics. Authors OpenAI, not CBirkbeck.

## Not verifiable

- The proofs beneath the T2 routes were not read: the library files were opened at the statements named in the Locators lines, not at their proofs (among them ScoreSector/Mono.lean, Bose/Row.lean, Bose/Motion.lean, Bose/Extrusion.lean, Bose/FlatMix.lean, Bose/Represent.lean, PriceGeometry/Insert.lean).
- The sentences of 1.4 and 1.5 that the library states no density of Λ or ν_t: Momentum/Absolute.lean and Momentum/Homogeneous.lean were not searched in full.

## Source issues

- none

## For the human reviewers

- Licence: `gaussianScaleMixture`, `radialMixing`, `sectorPrice`, `thermalValue`, `IsGood` and `IsDoubling` in Suggested.lean have the bodies of OAI26lib's `blend`, `radialLaw`, `Price.sector`, `thermal`, `Good` and `Doubles` (openai/math, lean/OAI/NumberTheory/RankCircuits; Apache-2.0), under other names and binders.
