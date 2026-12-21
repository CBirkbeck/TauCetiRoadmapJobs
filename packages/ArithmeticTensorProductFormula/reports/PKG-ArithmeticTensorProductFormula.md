# PKG-ArithmeticTensorProductFormula: package report

The accepted design (`packages/ArithmeticTensorProductFormula/design/README.md`, review ~4 accepted with one small correction) was expanded into the roadmap folder without re-planning. Deliverables:

- `packages/ArithmeticTensorProductFormula/README.md`: the design's README, with the overview rewritten to the house shape (501 words), Lean names added for every `Suggested.lean` declaration, the review's correction applied, and the changes listed under "Corrections" below. Every target, Check and worked example of the design stays.
- `packages/ArithmeticTensorProductFormula/Suggested.lean`: 56 declarations, 9 of them sorry'd theorems.
- `packages/ArithmeticTensorProductFormula/metadata.toml`: `topic = "math.NT"`, `core = true` (number theory).
- `packages/ArithmeticTensorProductFormula/additions.json`: `{"additions": []}`. `design/plan.json` has `gaps: []` and stays as it is.
- `packages/ArithmeticTensorProductFormula/sources.toml`: unchanged. No source was fetched at this stage. The `cited_for` lists already cover every section that cites each source. The one locator correction (1.3) stays inside OAI26lib's existing locator.

## Headline theorems

| # | Headline (README) | Status at the pins | Lean name |
|---|---|---|---|
| 1 | 1.2(c), first part: W(S) = √(2π)·∫ max_(s∈S) ⟨g, s⟩ dγ_V for every finite-dimensional V ⊇ S | stated | `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` |
| 2 | 1.2(c), second part: W(S ∪ {J·e}) − J → W(S)/2 | stated | `tendsto_firstIntrinsicVolume_insert_smul_sub` |
| 3 | 2.4(d), the nonarchimedean dictionary: a price read in bits on dense layouts is a local price for \|·\|^λ; every local price arises so; a price is determined by its dense-layout values | stated (first three clauses) | `isPrice_iff_isLocalPrice` |
| 4 | 2.5(e), the archimedean dictionary | **not statable**: archimedean local prices move a leg onto a site that may already carry legs. That needs the grouping of legs of SpectralPointsOfPlacedTensors §1.1, an encoding of products of index sets through `finPiFinEquiv`, and neither Mathlib nor Tau Ceti has it at the pins. Named in the module docstring. | — |
| 5 | 9.2(i), integrals of positively homogeneous functions against isometry-invariant measures | stated | `integral_eq_integral_norm_mul_integral_uniformSphereMeasure` |
| 6 | 9.5(f), hinge integrals of the Bose measure | stated | `integral_hinge_boseMeasure` |
| 7 | 9.5(h), homogeneous integrals of the Bose measure | stated (generalised, see below) | `integral_boseMeasure_of_homogeneous` |
| 8 | 11.5(6), determination of a measure by its hinge integrals | stated | `measure_eq_of_integral_hinge_eq` |
| 9 | 12.1, the weighted bound on the Bose density | stated | `boseDensity_bound` |
| 10 | 13.1, the two-wire estimate | stated | `exists_abs_volumePerRow_switch_sub_le` |

The supporting definitions are these. Layer 1: `width`, `firstIntrinsicVolume`. Layer 2: `Tariff` with `Tariff.corr`, `Tariff.charge`, `Tariff.vecNorm` and `Tariff.opNorm`; `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice`; the restated local prices `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`; and `coordData`, `toBits`. Layer 3: `mapData`, `powData`, `IsBox`, `ClassTuple`, `denseData`, `expand`, `viewPrice`, `scoredPriceReal`. Layer 5: `Site`, `Plane`, `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow`. Layer 9: `boseDensity`, `cappedBoseDensity`, `boseMeasure`, `occupationPartition`. Layer 13: `switchTags`, `switchData`, `switchScore`, `switchMatrix`. No data is defined by `sorry`, and prices are a structure of Prop-valued laws. The README names each of the 56 declarations. A script check found no backticked name in the README that looks like this roadmap's own and is not declared in `Suggested.lean`.

Not headlines and not stated in Lean, by the brief's rule (API, Checks and boundary cases stay in the README): the clauses of 2.4(d) after the third (law (6) from laws (1)–(5); exact prices on ℝ² and geometric prices), Layers 4, 6–8 and 10, 7.4(m), and 11.7.

## Corrections to the design (what the README could not support as written)

1. **1.3 locator (review ~4, C01).** The triangle formula `width_triangle` is a field of the class `WidthAPI`, not of the class `WidthRules`, in OAI26lib HeckeWeil/T/WidthAPI.lean: `WidthRules` opens at OAI26lib line 21, `WidthAPI` at line 52, its field `width_triangle` at line 59, exported at line 70 (lines of the extraction of that file). The locator now names the class `WidthRules` with its seven fields and the field `width_triangle` of the class `WidthAPI`.
2. **12.1 Check (review ~4, not verifiable).** The Check "20000 random p … largest ratio" had no seed and could not be reproduced. It is replaced by deterministic values: point values at d = 1 and d = 10³, and the maxima over the grid p₁, ‖p₂‖ ∈ {0, 0.1, …, 20} at d = 1, 10³ and 10^30. All were recomputed (table below).
3. **1.2(c) and 9.2(i): the hypothesis d ≥ 1 is unnecessary.** For V = 0, the inclusion S ⊆ V forces S = {0}, and both sides of 1.2(c) are 0. In 9.2(i), f(0) = 0 by homogeneity, the sphere is empty, σ_V = 0, and both sides are 0. The README now states both for every finite-dimensional V and notes the case V = 0. The Lean statements carry no dimension hypothesis.
4. **9.5(h) generalised.** "f ∈ PL positively homogeneous" became "every Borel f, positively homogeneous of degree 1 and bounded on the unit sphere", with PL as an instance. The route in the design already proves this: 9.2(i), plus |f| ≤ M‖x‖ for integrability. A new Check tests a homogeneous function outside PL (values below).
5. **2.4(d) made precise.** "P is a price exactly when F = P/ln 2 is a local price, layouts and placed tensors corresponding as in 2.2" did not say how a price on all layouts is recovered from a function of placed tensors. It now reads as three clauses plus the law-(6) clause: a price read on dense layouts is a local price; every local price arises so; two prices agreeing on dense layouts agree on all layouts; law (6) follows from (1)–(5). The route gains the step "dense layouts suffice": the gluing bijection is a local permutation matrix of operator norm 1, so law (4) applies both ways. It also gains the construction of P from F and the identification of products and paddings through data-preserving bijections.
6. **Overview.** Rewritten to ≤ 500 words with the four headline bullets carrying their hypotheses, four neighbours and a layer guide.
7. **Scope, "Lean statements" paragraph.** It now lists exactly what `Suggested.lean` states and says why 2.5(e) is not stated.
8. **Conventions.** New bullets say how `Suggested.lean` writes the site space (`Site`, `Plane`, `hub`, `cloud`) and data, layouts and prices (`IsLayout`, `PriceFn`, `IsPrice`). They also record that `soft` reads a negative w, a value no width takes, as 0.

Notions moved down from later roadmaps: none. Every supplier is earlier in the merge order or on main (depcheck below).

## Duplication sweep

No removals. The sweep, by object:

- **Gaussian width and W.** Mathlib has no Gaussian width. Tau Ceti's `Set.meanWidth` (TauCeti/Analysis/Convex/MeanWidth.lean, definition at line 62, `Set.meanWidth_eq_two_mul_integral_realSupportFunction` at line 81) is the average width 2·∫ h dσ. That is a different normalisation, W = (c_d/2)·meanWidth, the "mean-width normalisation" that the 1.2 Check distinguishes. It has no Gaussian formula and no link to `TauCeti.intrinsicVolume`, so 1.2(c) is not in Tau Ceti. `width` in `Suggested.lean` is √(2π) times LowRankRandomizedAndTensorApproximation §3.1's Gaussian width, carried by a linear isometry. Its README says so, and the Lean restatement exists only because a roadmap file imports no other roadmap's.
- **First intrinsic volume and local prices.** `firstIntrinsicVolume` restates SpectralPointsOfPlacedTensors §8.1. It matches the definition at the open head: span of S, `stdOrthonormalBasis` coordinates, `TauCeti.intrinsicVolume 1` of the image of the hull. `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice` and `IsLocalPrice` restate ArithmeticTensorPrices §§8.1–8.4. All are in this roadmap's namespace, and no declaration takes the fully qualified name of a supplier's declaration. The README and the module docstring say these are restatements.
- **Soft maxima.** `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean, line 51) works on real vectors at an inverse temperature. The roadmap's `soft` is valued in `WithBot ℝ`, with entries −∞ and the maximum at width 0, which Tau Ceti does not cover. The README cites `TauCeti.softMaximum` and its two bounds for the real case.
- **Bose measure, hinge uniqueness, density bound, tariffs, scored prices.** A grep of the pinned Mathlib and Tau Ceti found no Bose-type density, no "determined by hinge integrals" statement, no tariff or scored price. `roadmaps grep` found no match on main or in any open roadmap pull request for "tariff", "scored price" or "hinge integral". "Bose" and "Gaussian width" occur elsewhere only in unrelated senses (Bose–Einstein statistics in operator-algebra roadmaps, Steiner triple systems; Gaussian widths in the probability roadmaps that this one cites).

## Ownership against open pull requests

Checked with the tools against main (8c9484b) and the open heads:

- SpectralPointsOfPlacedTensors (#6836) and ArithmeticTensorPricesPartII (#6991) are suppliers still in pull requests. The section check read them at their heads (output below). Every cited section exists there with the content used (citation table below).
- ArithmeticTensorPrices (main) is changed by three open pull requests: #5447 (pin bump), #7134 (removal of references) and #7654 (adds a new §9.4, "Price systems as local prices"). `roadmaps overlaps ArithmeticTensorPrices` reports that none of them drops an id, and a diff of the #7654 head against main adds §9.4 only. No section this roadmap cites (§§8.1–8.5, 9.1, 9.2) changes.
- Closest roadmaps (scratch overlaps list): PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII and ArithmeticTensorPrices. Their scopes own local, geometric and planar prices of placed tensors. This roadmap owns prices at a tariff on layouts and cites those roadmaps' local prices through the dictionary 2.4. No object has two owners. The README's Scope section records the comparison with the planar-prices family.
- **For a maintainer: the five general clauses.** The accepted design (its report, decision G6) keeps five general clauses in this roadmap: 1.2(c), 2.5(e), 7.4(m), 9.2(i) and 11.5(6). Each names where it belongs. 1.2(c) belongs to SpectralPointsOfPlacedTensors Layer 8, an open pull request, so stating it here is the brief's rule. 2.5(e) is special to this roadmap, because prices at a tariff are its own notion. The other three belong beside sections of roadmaps on main: 7.4(m) beside ArithmeticTensorPrices §8.1, 9.2(i) beside MeanWidthAndCauchyFormulas §3.1, and 11.5(6) beside InfinitelyDivisibleLawsAndTriangularArrays §3.2. Under the supplier-additions rule these three could instead be added to those suppliers as new sections. The design declared no planned supplier statements (`gaps: []`) and its accepted review raised none, so this package keeps them here, without re-planning. A maintainer may move them as additions.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes (open head) | yes | defines W via `TauCeti.intrinsicVolume 1` on the span, and states W = c_d·∫ h_S dσ for d ≥ 1 |
| 1.2 | StandardDistributions §10.4 | yes (main) | yes | chi law and its mean, `TauCeti.Probability.integral_id_chiMeasure` |
| 1.2 | StandardDistributions §12.1 | yes (main) | yes | direction of a standard Gaussian, independent of its radius, `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes (open head) | yes | placed tensors, products, restrictions |
| 2.3 | ArithmeticTensorPrices §§8.1, 8.4 | yes (main) | yes | soft maxima; width functions (W ≥ 0 on nonempty sets, W({a}) = 0) and local prices |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 | yes (main) | yes | flexible prices, local prices with the exact direct-sum law, geometric prices |
| 2.4 | ArithmeticTensorPrices §9.2 | yes (main) | yes | (c) moving a leg of dimension q raises F by at most W({a, b})·log₂ q |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | yes (open head) | yes | (a) translation invariance of local prices at W({a, b}) = ‖a − b‖ for a nonarchimedean absolute value |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | yes (open head) | yes | the placed tensors of the dictionary |
| 9.2 | StandardDistributions §12.1 | yes (main) | yes | the uniform law on the sphere |
| 9.5 | StandardDistributions §§1.3, 10.4 | yes (main) | yes | geometric law with mean and variance; chi mean 2√(2/π) in dimension 3 |

## Adversarial pass

One row per statement or definition written or changed in this package. Values are computed: by hand, by the scratch scripts (double precision, Simpson quadrature for radial integrals), or by Lean where marked.

| statement | instances tried | values (left / right) | result | change |
|---|---|---|---|---|
| `width` (1.1) | S = {0, e}, ‖e‖ = 1, in ℝ³; S = ∅; S = {x} | √(2π)·E[g₁⁺] = 1 = ‖e‖; w(∅) = 0; w({x}) = 0. Without the factor √(2π): 0.398942 | determines the object; the unscaled variant fails w({0, e}) = 1 | none |
| `firstIntrinsicVolume` (restated) | S = {0, e}; S = {0} | segment of length 1: V₁ = 1; point: 0 | matches SpectralPointsOfPlacedTensors §8.1 at its head | none |
| 1.2(c) Gaussian formula | V = ℝ³, S = {0, e}; V = 0, S = {0}; mean-width normalisation | 1 / √(2π)·(1/√(2π)) = 1; 0 / 0; 2·∫ h dσ = 1/2 ≠ 1 | true; d ≥ 1 not needed | hypothesis d ≥ 1 dropped (README and Lean) |
| 1.2(c) far point | S = {(0,0), (1,0)}, e = (0,1), J = 10 | W = (1 + J + √(1 + J²))/2 = 10.524938; W − J = 0.524938 → 0.5 = W(S)/2 | true | none |
| 1.3 locator | OAI26lib HeckeWeil/T/WidthAPI.lean | class `WidthRules` at OAI26lib line 21 (seven fields); class `WidthAPI` at line 52 with field `width_triangle` at line 59 | the design's locator put the triangle formula in the wrong class | corrected (C01) |
| `Tariff.corr` | flag on, λ = 1; flag off | 0.5; 0. Forcing witness (2.1 Check): λ·ln √2 = 0.346574 = c_C·ln 2 needs c_C = λ/2 | determines the object | none |
| `Tariff.charge` | r = 0; r = e; λ = 2 | ⊥; 2 | as README | none |
| `Tariff.vecNorm` | flag on, (3, 4) over ℂ; flag off, \|·\|₃, (3, 1); empty X | 5; max(1/3, 1) = 1; √0 = 0 and ⨆ over ∅ = 0 | as README | none |
| `Tariff.opNorm` | flag off, \|·\|₃, A = 3·diag(1, 3); flag on, ℂ, A = (1/√2)[[1,1],[1,−1]]; empty X | 1/3; 1; 0 (one x, ratio 0/0 = 0) | equals sup over x ≠ 0 with 0 at empty X | README sentence added in 2.1 |
| `IsLayout` | {00, 01, 10} with a, b reading letters; {0,1}²; X = ∅ over ι = ∅; X = {0, 1}, ι = ℕ, equality everywhere | fails gluing at (1,1); holds; holds; fails gluing for the family with x_a = 0 for even a and 1 for odd a | separates the README's examples and non-examples | none |
| `atomData` | atomData 0 ℕ at sites 0 and 1 | ⊥ (equality) and ⊤; proved in Lean by `simp` (scratch) | as README | none |
| `IsLocalMatrix` | permutation of one site's classes; swap of two sites (y₁, y₂) = (x₂, x₁) on {0,1}² | local; not local: a product f_a(y₁, x₁)·f_b(y₂, x₂) nonzero at y = (0,0), x = (0,0) and zero at x = (1,0) forces f_b(0,0) ≠ 0, while y = (1,0) needs f_a(1,0)·f_b(0,1) ≠ 0 and f_a(1,0)·f_b(0,0) = 0 | determines the object | none |
| `IsBlockFamily` | e₁, e₂ on atom_a({1,2}), u = {a}; same members with a seeing nothing | block; not block (1 ~_a 2) | as README | none |
| `soft` | w = 1, (0, 0); w = 0, (1, 2); w = −1, (1, 2); all entries −∞ | ln 2 = 0.693147; 2; 2; ⊥ | as Conventions | Conventions note on negative w |
| `IsPrice` | entry size λ·ln max\|T_x\| at a nonarchimedean C, W = 0; same at W(u) = 1 on two sites, q = 2 | all six laws hold; law (5) on the diagonal Σ_(j<2) ⊗ e_j asks 0.693147, entry size gives 0 | satisfiable, and discriminates W | none |
| `toBits`, `coordData` | entry size at \|·\|₃, λ = 2, T = (3, 1) and T = (3); coordData at a ∈ S and b ∉ S | 0 = log₂ 1; 2·ln(1/3)/ln 2 = −3.169925 = log₂(1/9); equality at a, ⊤ at b | as README | none |
| 2.4(d) dictionary | entry size (above); cut price at A = {a} on {a, b}, g = 1, wire on q = 3 letters; permutation of one site's classes | local price for \|·\|₃²; g·ln 3 = 1.098612 = W_A({a,b})·ln 3 (law (6) with equality); value unchanged by law (4) applied both ways | all three Lean clauses hold on these instances; uniqueness needs law (4) for norm-1 permutations | statement split into clauses; route completed |
| `mapData`, `powData` | f sends a, b to c on dense {0,1}²; n = 0 | c sees both letters (equality); Fin 0 → X is one point, relation ⊤ | as README | none |
| `IsBox` | view {00, 01, 10}: {00, 01}; {01, 10} | box; not a box (00 is matched letterwise) | as README | none |
| `expand`, `viewPrice` | view {00, 01, 10}, T = (1, 2, 3) | expansion on {0,1}²: (1, 2, 3, 0), with 0 at 11 | injective placement for a separating view | none |
| `scoredPriceReal` | cold tariff, entry size, X = {1, 2}, s = (0, 3), T = (1, 1) and (1, 0) | 3; 0 | as 3.3 Check | none |
| `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow` | identity wire, J = 100, r‖a‖ = 1, \|R\| = 2; R = ∅ | (√10001 − 100)·ln 2 = 0.003466 before the limit, limit 0; value 0 by convention | as 5.3 Check | README sentence added in 5.3 |
| `boseDensity`, `cappedBoseDensity` | r = 1; r = 0; q = 0, 1, 2 at r = 0.01 | β(1) = 0.317084 = Σ n²e^(−n)/(2π) = 0.317084; β(0) = 0 (Lean: division by 0); β₀ = β; β₁ = 0; β₂(0.01) = 0.019894 against 15/(240π) = 0.019894 | as 9.1 | none |
| `occupationPartition` | (q, a) = (0, 1), (3, 0), (0, 0) | 1.581977 = 1/(1 − e^(−1)); 3; 0 (divergent `tsum`, junk) | as 9.1 | none |
| 9.2(i) | γ in dimension 3, f = ⟨e, x⟩⁺; point mass at e; dimension 1, δ₁ + δ₋₁, f = x⁺; V = 0 | 0.398942 / 1.595769·(1/4) = 0.398942; 1 / 0.25 (invariance needed); 1 / 2·(1/2) = 1; 0 / 0 | true; d ≥ 1 not needed | d ≥ 1 dropped |
| 9.5(f) | (q, a) = (0, 1), (2, 0), (2, 0.7), (5, 0.3), ‖u‖ = 1; u = 0 | 0.458675 / 0.458675; 0.693147 / 0.693147; 0.403186 / 0.403186; 1.097743 / 1.097743; 0 / 0. Negative control q = 0, a = 0: left side +∞ (β(r)·r³ ~ 1/(πr)) | true under the stated hypothesis | none |
| 9.5(h) generalised | q = 2, 3, 5 with f = ‖x‖; f = x₁²/‖x‖ (not PL); q = 1 | 4π∫ r³β_q = 2.772589, 4.394449, 6.437752 / 4·ln q = the same; (4/3)·ln 2 = 0.924196 / √(2π)·0.531923·ln 2 = 0.924196; 0 / 0 | true beyond PL | statement generalised; Check added |
| 11.5(6) | B₀ at ‖x‖ = 1; μ against μ + δ₀; E = 0 | ∫₀^∞ ln Z₀ = π²/6 = 1.644934 (finite, so the hypothesis holds); same hinge integrals, different measures (no mass at 0 is needed); both measures 0 | true under the hypotheses | Lean writes separability as `SecondCountableTopology` |
| 12.1 | d = 1, p = 0; d = 10³ at p = 0, (1, (1,0)), (0, (3,0)); grid maxima at d = 1, 10³, 10^30; p = (−δ, 0) | 0.651011; 0.022863, 0.739185, 9.278506; 8.62, 28.10, 39.10, all ≤ 189666.05; at d = 10³ (δ = 11.281600): 3.98·10^10 > bound, at d = 1: 68.29 | true on all instances; p₁ ≥ 0 is needed | random-sample Check replaced by these values |
| `switchTags`, `switchData`, `switchScore`, `switchMatrix` | \|R\| = 1; \|R\| = 2 with a ≠ b, both ≠ 0; a = b | tags {0}; tags {0, a, b}, 0 sees the branch only, a sees the branch and the row on branch 0; one point sees rows on both branches | matches the library's concatenation within ∅ of two wires, branch 1 ↦ 0 and branch 2 ↦ 1 | README sentence on branch numbering |
| 13.1 | a = b = 0, s = −2; \|R\| = 1; constant | 2 / (−s)⁺ = 2, bound 0; error 0 exactly; C = 2·(26 + 2·595853.48 + 2·√(π/2)) = 2383470.95 | consistent | none |
| Overview headline bullets | compared clause by clause with 1.2(c), 2.4(d), 9.5(f), 9.5(h), 11.5(6), 13.1 | same hypotheses (a > 0, or q ≥ 1 and a ≥ 0; s-finite, no mass at 0, integrable in a; nonarchimedean tariff, R finite nonempty, r > 0) | consistent | rewritten |

Vacuity: the statements of Layers 4–13 quantify over all prices at a tariff on Site at the Gaussian width. The README (Conventions, "Implications") says that this class is constructed only in later parts. `IsPrice` itself is satisfiable: the entry size at the zero width function.

Unused hypotheses: in 11.5(6), s-finiteness is not used by the characteristic-function route except where the densities 1 − cos⟨z, ·⟩ are divided out. It is kept as in the design (a small point, not a finding). In 9.5(f), for q ≥ 1 the formula also appears to hold for a < 0: the second derivatives agree because v_q is even, and the first derivatives agree at 0, both being (q − 1)/2. The library states a ≥ 0, and the README keeps the source's range.

## Elaboration

`lake env lean packages/ArithmeticTensorProductFormula/Suggested.lean`, run from the content checkout: exit 0, exactly **9** warnings, all `declaration uses `sorry``, and no other message.

```
Suggested.lean:94:8: warning: declaration uses `sorry`
Suggested.lean:104:8: warning: declaration uses `sorry`
Suggested.lean:339:8: warning: declaration uses `sorry`
Suggested.lean:470:8: warning: declaration uses `sorry`
Suggested.lean:482:8: warning: declaration uses `sorry`
Suggested.lean:491:8: warning: declaration uses `sorry`
Suggested.lean:504:8: warning: declaration uses `sorry`
Suggested.lean:523:8: warning: declaration uses `sorry`
Suggested.lean:562:8: warning: declaration uses `sorry`
```

The imports are individual Mathlib and Tau Ceti modules, all already built. There is no `set_option`, no `#eval`, `#print` or `#synth`, and no `lemma`. Every declaration has a docstring.

**Binder check.** A scratch file holding `Suggested.lean` plus `#check @name` for all 56 declarations was elaborated once. Each elaborated type was compared with its README statement. No auto-bound implicit appears: every variable in every signature is bound explicitly, in the declaration or in its section's `variable` line. The same file proved the two `atomData` examples (equality at the atom's site, the full relation elsewhere).

**Library names.** `roadmaps resolve` on the README: "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None." The 45 Mathlib and Tau Ceti names whose modules are built were checked with `#check @` in a scratch file (all resolve). Four Tau Ceti names live in modules not built at the pin. They were checked in the pinned source: `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum` and `TauCeti.softMaximum_le_sup'_add_log_card_div` in TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean (lines 51, 219 and 235), and `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` in TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean (line 82). `Suggested.lean` imports none of these four modules.

## Dependency check

```
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Sources

No source was fetched in this package. Both sources in `sources.toml` (OAI26RHE, OAI26lib, author-page, certified) were used as before. Locators cite printed pages and library paths with declaration names; no source line number appears in the README, the Lean file or the manifest.

## Untrusted text

Nothing read in this job (the design files, supplier READMEs at main and at the open heads, the ArithmeticTensorPrices head of #7654, tool output, library sources) contained an instruction addressed to the reader. No suspicious passage to report.
