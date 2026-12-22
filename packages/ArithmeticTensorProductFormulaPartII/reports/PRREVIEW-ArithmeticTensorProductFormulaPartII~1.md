# Review of ArithmeticTensorProductFormulaPartII (pull request #7877 at b5ce270)
**Verdict:** accepted

**Summary.** Accepted; there are no findings, three small corrections and one format note, none of them blocking. The mathematics holds on every sampled section and on every headline theorem. The Lean statements say what the README says and what the cited library declarations state, and every supplier citation resolves to a section that states what is used. The corrections are a scope sentence whose "Its" points at the wrong roadmap, a quantifier lost in 2.1(d), and the placement of the supplier addition StandardDistributions §3.11 in Layer 3 rather than Layer 4. One licence question is left for a human.

## C01 — In the scope section, "Its sector prices and devices" refers to ArithmeticTensorProductFormula, which has no sector prices

Under *Relations to ArithmeticTensorProductFormula* (line 1387), the bullets use "its" for that roadmap ("Prices here are its prices at the tariff …"). The third bullet then reads "Its sector prices and devices restate a second development of the library that parallels its Layers 3, 4, 10 and 11", as if ArithmeticTensorProductFormula had sector prices and devices. It has scored prices over boxes of views (its §3.3) and taps and masks at the Gaussian width (its Layers 10 and 11). The sector prices and devices are this roadmap's 5.1 and 6.1–6.2. A wording that would be right: "The sector prices and devices here (5.1, 6.2) restate a second development of the library that parallels its Layers 3, 4, 10 and 11."

## C02 — 2.1(d) no longer says which q its second identity is for

Line 265 splits the clause into two sentences: "For integers q ≥ 1, B_q + ν_(1/q) = ν_1. For s > 0, F_(q,s) + ν_(1/(qs)) = ν_(1/s)." As a result q is free in the second sentence. At q = 0 the subscript 1/(qs) is undefined, and the identity this comes from, ArithmeticTensorProductFormula §9.3(c), holds only for q ≥ 1. A fix: "For integers q ≥ 1 and s > 0, F_(q,s) + ν_(1/(qs)) = ν_(1/s)."

## C03 — The supplier addition StandardDistributions §3.11 relates three laws to each other, which is the subject of that roadmap's Layer 4, not a new family for Layer 3

StandardDistributions Layer 3 ("new scalar families") opens by saying that each entry fixes a family's parameters and supplies the shared interface: probability, density and measurability. §3.11 defines no family and supplies none of that interface. It states that b·√(2V)·Z has a Laplace law, an identity relating the exponential, normal and Laplace laws. Layer 4 ("relationships among distributions") collects identities of exactly this kind: its §4.4 already gives the Laplace law as a difference of exponentials, and its §4.5 gives a Gamma mixture. A reader looking for representations of the Laplace law will look in Layer 4.

If you agree, the unit would become the next free section of Layer 4 (§4.7). The following would then change to cite it: the route and *Needs* line of 1.5 (lines 224 and 231), the Dependencies of Layer 1, the scope paragraph (line 1370), the supplier contracts (line 1476) and the last sentence of the description. The mathematics does not change.

## N01 — Two Checks use later sections that their *Needs* lines do not list

The first Check of 1.1 (line 95) uses Θ "as in 1.2", and the Check of 5.3 (line 772) uses 5.4(g). Either mark each reference as used by the Check only, or define Θ where 1.1 uses it.

## Verified sound

Adversarial pass (values recomputed here; a row covers each sampled target, each headline theorem and each target a remark touches):

| statement | instances tried | this side | other side | result |
|---|---|---|---|---|
| 1.2(a) theta defect | x = 1/2, 1, 2; small-x bound at 1/2 | D = 0.999986, 0.913565, 0.499993 | decreasing; 1 − D(1/2) = 1.395e−5 ≤ e^(−2) = 0.135335 | holds |
| 1.3(b) Λ = ν_t + ∂_t (`exists_lambdaMeasure_eq_nuMeasure_add`) | t = x = 1 tails; dim 0 | ρ_1 tail 1.506628 + D(1/√(2π)) = 0.99999999 | 2.506628 = √(2π) = ρ_∞ tail; dim 0: all 0 ≤ 1/t | holds; library Λ_eq, defect_univ_le match |
| 1.3(b) small ball | t = 1, x = √(2π)/2 | 1 − D(1/2) = 1.395e−5 | e^(−2) = 0.135335 | holds; library defectLaw_small same hypothesis |
| 1.4(g) density (`lambdaMeasure_eq_withDensity`) | n = 1, 2, 3, 4 at ‖x‖ = 1.3, inner r-integral by quadrature | 0.591716, 0.227583, 0.111449, 0.064298 | Γ((n+1)/2)π^(−(n−1)/2)‖x‖^(−n−1): same to 10 digits | holds; ℝ³ gives 1/(π‖x‖⁴), ℝ gives 1/x² |
| 1.4 Check, ℝ³ tail | s = 1 | ∫_(‖x‖>1) dx/(π‖x‖⁴) = 4 | √(2π)·2√(2/π) = 4 | holds |
| 1.5(e) half-space | t = 0.7, a = 1.1, ‖x‖ = 1.9 | q/(t(1−q)) = 1.110343 | (2/t)Σ q^n/2 = 1.110343 | holds |
| 1.5(f) hinge (`integral_hinge_nuMeasure`) | same; x = 0 | layer-cake integral 1.092617; Lean x = 0: a/0 = 0, log 0 = 0 | −‖x‖ln(1−q) = 1.092617; LHS 0 | holds both sides |
| 1.1 manuscript Λ | mixing tail at x = 1.4 | 2∫e^(−x²s²/2)ds = 1.790449 | √(2π)/x = 1.790449 | holds |
| 2.1(a) ν_1 = B_0 (`nuMeasure_one_eq_boseMeasure`) | m″(1) of half-space mass 1/(e^a−1) | cosh(1/2)/(4sinh³(1/2)) = 1.992295 | 2π·1·β(1) = 1.992295; constant 4π gives double | holds; β, B_0 equal ATPF Lean `boseMeasure 0` |
| 2.1(b) density | t = 2, ‖x‖ = 1 | 2^(−4)β(1/2) = 0.318229 | β*(1) = 1/π = 0.318310 | holds, below as ν_2 ≤ Λ needs |
| 2.1(d) (C02) | q = 0 in second sentence | 1/(qs) undefined | ATPF §9.3(c) for q ≥ 1 only | wording |
| 3.3 crude prices | ℓ¹ price over ℚ, flag off; c with 0 < v(c) < 1 | w_P({a}) = 1, c_s = ln 2, true c = 1 | route c = 2; flag-on clause needed; k ≥ 0 forced | holds |
| 3.4 fold/direct (`crudePrice_fold`, `crudePrice_direct`) | ℓ¹ price; entry size flag on | triangle inequality; disjoint supports add | w = 0, ultrametric max | holds; library fold/direct (L.supp ⊆ s) same |
| 3.5(v) | k < 0; v = usual on ℚ, k = 2 | k < 0 forces v trivial (x = 1, y = −1+ε) | \|1+1\|² = 4 > 2 | holds as stated |
| 4.1 pull-backs | cut price g = 1, rows (1,1),(0,1); constant map | ln 2 = 0.693147 | pull-back ln 1 = 0 | holds; library pull, Extends, scalePow match |
| 4.2 wire laws | ℓ¹ square; d_n with diagonals 2 − 1/n | midpoints (1,0),(0,1) at distance 2 > 0 | d_n strict triangles, Busemann; limit not | holds; library laws on closure of raw S |
| 4.3 limits | P_i = i·P_0, nonprincipal u | wire value i·ln 2 → ∞ | no C bounds d_i | bound needed; library compact same hypotheses |
| 4.6(c) CN (`price_dist_sq_le_of_between`) | Euclidean; tripod; ℓ∞; a = b; t = 0 | 1; 1; 4 | 1; 3; 0 (excluded); d(a,z)² | holds |
| 5.1 sector price (`sectorPrice`) | {0,1}² histograms | w(0,0)+w(1,1) = w(0,1)+w(1,0) | x₁x₂: 1 ≠ 0, no score | holds; body = library Price.sector |
| 5.4(g) wires | X = {0,1}, w = (0,3), D = 1; D = 0; ℕ, c = D = 1 | ln(1+e³) = 3.048587; 3; 0.458675 | library sector_wire, _zero, _log, _geometric | holds |
| 6.1 devices | Pair, Fits, profile, Book, Device | as README | library Book.lean, Device.lean (score field) | holds |
| 6.2 models, hc | hc(2,1); D → 0 | 1.865504; D·e^(−c/D) → 0 | library hingeCost gives 0 at d = 0 | holds; modelPrice = library model_index |
| 6.3(c) f(1) = 1 | f : K → K×K, c ↦ (c,0), x = 0 | word 0: (1,0); bill −∞ | tap(f(0)) word 0: (1,1); bill ≥ 0 | ≡ fails without f(1) = 1; corrected F02 right |
| 6.7 thermal values (`thermalValue`) | −1 at t vs −2 at 2t | −1/t | −2/(2t) | equal; body = library thermal |
| 6.8 subadditivity, bound | two taps D = 2, c = 1; equal score p ≠ r | 2hc(2,1) = 3.731009 | model ≥ D·ln N → ∞ | holds; library model_bound needs Good |
| 7.3 extrusion | via 7.4 on ℝ: F = {r} | gain_F + (⟨y₀,k⟩+b₀)⁺ | integral adds hc(‖y₀‖, −b₀/T) | holds; library extrusion same hypotheses |
| 7.4(c),(d) (`thermalValue_eq_integral_profileGain`) | one tap D = c = T = 1; hinge integrability | 0.458675; ∫−ln(1−e^(−y))dy = 1.644934 | hc(1,1) = 0.458675; π²/6 | holds; = library thermal_formula |
| 7.5(e) convexity | ray (1,−1),(3,−3),(2,−2); score raised | hc(2,2) = 0.917350; hc(2,1) = 1.865504 | 0.229338 + 0.688013 = 0.917350 | equality; violation exceeds |
| 8.1 doubling | iterate n steps | Σ c/(2^j t) ≤ 2c/t | library Doubles.iter bound 2c/t | holds |
| 8.2 doubling (`isDoubling_thermalValue`) | one tap D = c₀ = t = 1; taps ±1 on ℝ, W = 2 | −0.219070; defect 1.373, 0.438, 0.0494 at t = 0.1, 1, 10 | c₀/4 = 0.25 ≤ c = 0.5; 1/t = 10, 1, 0.1 | holds; library proof works for any lower bound b |
| 9.1, 9.2(b) width (`width_image_eq_gaussianWidth`) | {x,y}; {0,1,2} ⊂ ℝ; 3-4-5 triangle | ‖x−y‖; 2; 6 | hypothesis; √(2π)·2E g⁺ = 2; half perimeter | holds; = library width_formula |
| SD §3.11(a) | char. function at ξ = 1.7; tail at a = 1 | E e^(−Vξ²) = 0.257069; mixture 0.183940 | 1/(1+ξ²) = 0.257069; e^(−1)/2 = 0.183940 | holds |
| SD §11.6(b),(d) | a = −1, ρ = δ_1; ρ_∞, f = ⟨x,·⟩⁺ | image of N(0,1) is itself | \|a\| needed; tail 1/a | holds |
| Scope bullet (C01) | referent of "Its" | ATPF: scored prices over boxes | sector prices are 5.1 here | wording |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes, open head | yes | Λ_E, σ-finite, isometry-invariant, scaling, unit half-spaces |
| 1.1 | StandardDistributions §11.6 | yes, this PR | yes | (a)–(d) |
| 1.3 | StandardDistributions §11.6 | yes | yes | additivity (a) |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ(a·U) = Λ(U)/a |
| 1.4 | StandardDistributions §11.6 | yes | yes | (b), (c), (d) |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ({⟨x,·⟩ > c}) = 1/c |
| 1.5 | StandardDistributions §3.1 | yes, main | yes | Laplace cdf |
| 1.5 | StandardDistributions §3.11 | yes, this PR | yes | (b) at b = t/n, x ≠ 0 |
| 1.5 | StandardDistributions §11.6 | yes | yes | countable additivity |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes, open head | yes | β, β*, B_q, F_(q,s), σ_q |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes | yes | (a) bounds and limit, (b) scaling, (c) splitting |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes | yes | (f), (g) |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes | yes | (6) |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, local matrices |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, push-forward |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | tariffs, charge, ‖·‖_op |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | six laws |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes | yes | dictionary; law (6) from (1)–(5) |
| 3.2 | ArithmeticTensorPrices §§8.1–8.4 | yes, main | yes | soft maxima, block families, flexible and local prices |
| 3.4 | LargeDeviations §6.1 | yes, main | yes | method of types |
| 3.5 | ArithmeticTensorPrices §9.2 | yes | yes | (a), (b) |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | dual-test prices, w_p |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, open head | yes | local price at w_p |
| 4.1 | ArithmeticTensorPrices §9.2 | yes | yes | (b), (d) |
| 4.2 | ArithmeticTensorPricesPartII §1.1 | yes | yes | route step 3, as a tool |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws |
| 4.4 | ArithmeticTensorPrices §8.3 | yes | yes | flexible prices |
| 4.5 | ArithmeticTensorProductFormulaPartIII §6.1 | yes, open head | yes | (a), fraction t, every member |
| 4.5 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes | yes | class hypotheses, step 2 |
| 4.5 | CATZeroSpaces §§1.1, 6.2 | yes, main | yes | CN at midpoints; normed case |
| 5.2 | LargeDeviations §6.1 | yes | yes | types |
| 5.3 | ArithmeticTensorPrices §9.2 | yes | yes | (a) |
| 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes | yes | (m) countable soft maximum |
| 5.4 | LargeDeviations §6.1 | yes | yes | types |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | joint convexity at W |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes | yes | (7), separable Hilbert space |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1, 1.3 | yes, main | yes | det = (−1)^(mn) at nodes 0, −1 |
| 9.1 | ArithmeticTensorProductFormula §§1.1, 1.3 | yes | yes | w with √(2π); w = W |
| 9.1 | StandardDistributions §11.6 | yes | yes | (d) |
| 9.2 | ArithmeticTensorProductFormula §§1.2, 1.3 | yes | yes | 1.2(c) in every real inner product space |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes, open head | yes | first intrinsic volume |

- Source locators checked against the text: OAI26RHE at 12 places, by printed page (127, 130, 158, 176, 177, 178, 179, 180, 384), page heads matching; OAI26lib, about 120 declarations in 24 files at commit 25d68c0, all present, statements compared for 1.3, 3.3, 3.4, 4.1–4.3, 5.1, 5.4, 6.1, 6.2, 6.7, 6.8, 7.3, 7.4, 8.1, 8.2, 9.2.
- Library declarations opened at the pins: Mathlib `Real.tsum_exp_neg_mul_int_sq`, `integral_rpow_mul_exp_neg_mul_rpow`, `MeasureTheory.Measure.prod` (0 unless the second factor is s-finite; ρ_t and ρ_∞ are), `RealRMK.rieszMeasure`, `InnerProductSpace.ofNorm`, `Measure.prod_sum_right`, `Measure.addHaar_smul`, `ProbabilityTheory.expMeasure`, `stdGaussian` (no Borel hypothesis), `measureSpaceOfInnerProductSpace`; Tau Ceti `TauCeti.Probability.laplaceMeasure_of_nonpos`, `charFun_laplaceMeasure`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.softMaximum`.
- Cross-roadmap citations resolved: 42 rows above, against main and the open heads of ArithmeticTensorProductFormula, PressureLawsAndTaggedPackets, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartIII, SpectralPointsOfPlacedTensors and PlanarPricesInPositiveCharacteristic.
- Automatic checks: all passed; the dependency check, rerun here, reports 0 problems (77 roadmaps, 276 edges); the section check, rerun here, reports 0 findings.
- Elaboration: `lake env lean` on Suggested.lean gives only the 10 `sorry` warnings; `#check @` of all 44 declarations shows no lost binder; the one-tactic probe (rfl, simp, infer_instance, norm_num, decide) closes none of the 10 theorems.
- Supplier addition: StandardDistributions gains §3.11 after §3.10 and §11.6 after §11.5, old text untouched; no record line, no source line, Needs resolve; Tau Ceti has the Laplace law only as a difference of exponentials.
- Filed text: 9 sections compared; departures: none (6.3(c) carried as `corrected: F02`, checked on K → K × K; the filed hinge-determination addition followed to ArithmeticTensorProductFormula §11.5(7) and the filed CN addition to ArithmeticTensorProductFormulaPartIII §6.1(a), where that text now stands).

Downstream use: one-row formula 7.4(d) for one price, 7 clauses: E → Mathlib finite-dimensional inner product space; P → 3.2(b) `IsPrice`; σ with W({σx, σy}) = ‖x − y‖ → 4.1 pair distance, `dist`; F good for r → 6.2 `IsGood`; thermal value → 6.7 `thermalValue` (6.2 `modelPrice`, 5.1 `sectorPrice`); gain → 7.1 `profileGain`; ν_T → 1.1 `nuMeasure`.

Downstream use: width on a flat 9.2(b), 5 clauses: E → Mathlib; P → 3.2(b) `IsPrice`; σ → as above; W(σ(s)) → `Finset.image`; w(s) → ArithmeticTensorProductFormula §1.1, restated as `gaussianWidth` with the body of its `width`.

Downstream use: ν_1 = B_0 (2.1(a)), 3 clauses: Site → ArithmeticTensorProductFormula Conventions, `Site`; ν_1 → 1.1 `nuMeasure`; B_0 → ArithmeticTensorProductFormula §9.1, restated as `boseMeasure`, equal to its `boseMeasure 0`.

Overlap check: read ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, ArithmeticTensorPrices; shared: the Gaussian width and the Bose measure (owner ArithmeticTensorProductFormula, cited), Λ (owner PressureLawsAndTaggedPackets, cited), the CN inequality for classes (owner ArithmeticTensorProductFormulaPartIII, cited); folding of crude prices here and recognition for books with law (6) in ArithmeticTensorProductFormulaPartIII §3.2(i) are distinct statements, each its owner's, compared in 3.4; sector prices and devices here against scored prices and taps there are distinct objects, and ArithmeticTensorProductFormula assigns them to this roadmap.

Source independence: 14 passages compared with 2 sources (OAI26RHE at its places for 1.1, 1.3, 1.5, 3.3, 4.6, 5.1, 6.2, 7.4, 8.2, 9.2; OAI26lib against `gaussianScaleMixture`, `radialMixing`, `sectorPrice`, `IsCrudePrice`), no sentence shared beyond formulas and phrases of a few words the mathematics forces; largest share OAI26lib, in 38 of 38 locator lines (OAI26RHE in 7); OAI26lib has no table of contents and the layers do not follow its folders (Layer 2 has none, Layers 6–9 split one), and OAI26RHE's places run §3.2.1.2, §3.3.3, §§3.4.3–3.4.4, (4.83) against Layers 3 and 9, 4, 5–7 and 1, 8: independent; the Needs lines force 3 before 4 and 5, then 6 to 9.

Research link: The headline targets are the measure and tensor-price inputs of OpenAI's 2026 formal programme (OAI26RHE, OAI26lib) towards zeros of elliptic L-functions on the central line, rank equal to analytic order, and finiteness of Ш; OAI26RHE Definitions 3.54–3.59 (pp. 176–180) carry ν_t and the one-row pressure. Rests on the README's Summary and on OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions…") meets the tests of publication, personal mathematics and fit: OAI26lib and OAI26RHE (openai/math, unrefereed) carry every headline except 2.1(a) and 1.4(g), which are derived here between the collection's own ν_t, Λ and B_0 (OAI26RHE p. 178 gives ν_1 the projected density of B_0). Field: mathematics. Authors OpenAI, not CBirkbeck.

## Not verifiable

- Library files outside the sample were not opened (among them ScoreSector/Mono.lean, Bose/Tap.lean, Row.lean, Mask.lean, FlatMix.lean, Represent.lean, PriceGeometry/Insert.lean); the T2 routes of 4.4, 5.2, 6.3–6.6 and 7.5 rest on them.
- The sentences of 1.4 and 1.5 that the library states no density of Λ or ν_t: RankCircuits/Momentum/Absolute.lean and Homogeneous.lean were not opened.

## Source issues

- none

## For the human reviewers

- Licence: `gaussianScaleMixture`, `radialMixing`, `sectorPrice`, `thermalValue` and `IsDoubling` in Suggested.lean have the bodies of OAI26lib's `blend`, `radialLaw`, `Price.sector`, `thermal` and `Doubles` (openai/math, lean/OAI/NumberTheory/RankCircuits/Momentum/Defs.lean, ScoreSector/Defs.lean, Bose/Flat.lean, Bose/Doubling.lean; Apache-2.0), under other names and binders.
