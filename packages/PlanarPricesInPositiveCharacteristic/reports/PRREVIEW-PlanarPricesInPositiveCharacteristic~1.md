# Review of PlanarPricesInPositiveCharacteristic (pull request #7654 at 6c0fe81)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding. A Check of 2.1 gives a false threshold for when nearness modulo m of integers is congruence (P2); the fix is one line. There is also one small correction, a downstream-consumer sentence that points to a passage no roadmap in the repository contains, and one format note, on the Dependencies paragraph of ArithmeticTensorPrices Layer 9, which does not mention the new §9.4. Neither blocks, and nothing is left for a human to decide.

## R01 (P2) — The Check "Negative ε" of 2.1 says that nearness of integers modulo m is congruence only for 0 ≤ ε < 1/2, but it is congruence for every 0 ≤ ε < 1

In the Check "Negative ε" of 2.1 (line 138), the sentence ends "so nearness is congruence only for 0 ≤ ε < 1/2". A reader takes 1/2 as the sharp threshold, and that is false. The sentence also clashes with the Check "Budgets" of 2.5, which correctly argues with the threshold 1 ("1/4 + 1/4 = 1/2 < 1").

For integers u, u′ and an integer z, the number u − u′ − m·z is an integer, and its absolute value is at most ε < 1 exactly when it is 0. So for every 0 ≤ ε < 1, ε-nearness of integers modulo m is congruence modulo m. At ε = 3/4, for instance, 7 and 1 are near modulo 3 (7 − 1 − 3·2 = 0) and congruent, while 7 and 2 are not near (5 − 3z takes the values …, 2, −1, … and never lies in [−3/4, 3/4]) and not congruent. The bound 1 is sharp: at ε = 1, 7 and 2 are 1-near modulo 3 (5 − 3·2 = −1), yet 3 does not divide 5.

Replacing the end of the sentence by "so the API needs 0 ≤ ε; on integers, nearness is congruence for every 0 ≤ ε < 1, and not at ε = 1: 7 and 2 are 1-near modulo 3" makes it true and adds a negative control. The API bullet's bound 1/2 is true and can stay.

## C01 — The first downstream-consumer bullet describes the route of 6.2(c) as "that roadmap's own passage", but DivisorClassesOnSurfacesOverFiniteFields is neither on main nor in an open pull request

The bullet is under Downstream consumers (line 604). The sentence "The route of 6.2(c) is that roadmap's own passage from a geometric price over 𝔽̄_p to (P′)_p" points to text that a reader cannot find in the repository. It also reads as if two roadmaps will state the same passage, while this roadmap owns 6.2(c).

A wording that says what this roadmap provides would fix it: "6.2(c) gives that roadmap the passage from a geometric price over 𝔽̄_p to (P′)_p, with a = V₁(S), for it to cite."

## N01 — The Dependencies paragraph of ArithmeticTensorPrices Layer 9 does not mention the added §9.4

That paragraph is at line 697 of `TauCetiRoadmap/ArithmeticTensorPrices/README.md`. A new line after it would complete the paragraph without changing the old one: "9.4 uses 8.1–8.4, 9.3 and SpectralPointsOfPlacedTensors 1.3, 1.4, 4.1, 4.2 and 5.1."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 dual tests outside number fields | ℚ, c = 1, t = (1, 0), Q = {(1, 5)}; b < 0 | 1-short elements of ℚ: abs ≤ 2; f₁ + 5f₂ = 0 forces f = 0; empty Q tests only t = 0 | holds; hypothesis on K needed | none |
| 1.2 pull-backs; price system of a dual-test price | two sites at distance ℓ; constant map g | H = ℓ·log₂ rank; parts e₀⊗e₀, e₁⊗e₁ cost 0, sum E_ab(2) costs ℓ; constant pull-back ≡ 0 | holds | none |
| 1.3 price systems are dual-test prices off number fields | flattening rank across A = {1, 2} of four sites | cut pseudometric, pairing sums 0, 2, 2: largest attained twice, tree-like | holds; ℚ excluded by 1.1 Check | none |
| 1.4 dual-test prices as local prices at w_p | two sites at g > 0; constant pull-back | soft_g(0, 0) = g·log₂ 2 = g = F(E_ab(2)); zero width gives the maximum law | holds | none |
| 2.1 residue reading; nearness API | (i)–(v) against Flavor.cash, Near; 7, 1 and 7, 2 mod 3; ε = 3/4, 1 | 7 − 1 − 3·2 = 0; 5 − 3z ∉ [−1/4, 1/4]; integers: near ⇔ congruent for ε < 1; 7, 2 are 1-near | API true; Check line 138 false | R01 |
| 2.2 local certificates (a)–(g) | DiskSpec, SeparatorSpec, SeparatorGraded (Numeric), MesoSpec, Scale | 200(#s + k); (M + 2)^10; (M + b + 2)^1000; fuel ≥ 4096, fuel^32 ≤ next; gap = 10^900 | matches | none |
| 2.2 Check, mesoscopic constants | T = 1 | 2·10^900 + 1 ≤ 10^902; 10^902 + 2 ≤ 10^905; 11·4096·10^905 + 10^902 + 3 ≤ 10^950 | holds; matches SeparatorMeso `meso` | none |
| 2.3 polygons and straightening | Checks of 2.3 against PatchPolygon, PatchInitial, PatchUncross | potentials 6, 6, 4, 4, 4, 6; differences 4, 2; drop 18; budget 302w ≤ 1000w | holds | none |
| 2.4 inputs at m | GrammarStep:709, PhaseA:143, DiskPanel:305, SeparatorMeso:85 | (c_m) needs (a), (b), (d), (e); (d_m) needs (b), (g); (d) needs (c); (g) needs (f) | matches route outline | none |
| 2.5 patch rule fails at every m ≥ 2 | m = 1; m = 2, z = 1 | m = 1: abs(1 − 1) = 0 ≤ 1/2, no contradiction; 1/4 + 1/4 = 1/2 < 1; m = 2: 1 > 1/2 | holds; m ≥ 2 needed | none |
| 3.1 exact resolution modulo m | D = 1; m = 1; m = 6; w = 7, D = 2 | 2^w terms; empty family mod 1; 8 terms vs 2^3.5 ≈ 11.31; 2^1.75 ≈ 3.36 ≤ 8 | holds; `Resolution m` card ≤ 2^(w/D) | none |
| 3.2 exact resolution gives patch rule | K = 1, w = 1000, D = 3; w = 17 | N = 4, J = 17, k = 58; 9 + 166 = 175 ≤ 333; depth 278529; energy 139264 | matches FF/Exact | none |
| 3.3 no exact resolution modulo m ≥ 2 | m = 1, 2, 6 | FF/Exact `impossible (hm : 2 ≤ m)`, M = 1; m = 1 resolved by empty family | holds; m ≥ 2 needed | none |
| 4.1 non-tree prices and cheap resolutions | unit square; cut price | crossing pairing 2√2 ≈ 2.828 against 2 and 2; cut pseudometric tree-like | holds | none |
| 4.2 four sites to the plane | o = (0, 0), S = {o, (1, 0)}, x = (2, 0), y = (0, 3); three sites | ‖r(x) − r(y)‖ = 1 ≤ 2 + √13 + 3 ≈ 8.606; three points always tripod | holds | none |
| 4.3 planar prices in characteristic p | 𝔽₂, 𝔽₂(t), ℚ | FF/Existence via non_tree and extension along ZMod.castHom; ℚ excluded by 1.1 | holds | none |
| 5.1 joint convexity | wire ends (0,0),(2,0) and (0,0),(0,2), t = 1/2; t = 0 | √2 ≈ 1.414 ≤ (2 + 2)/2 = 2; at t = 0 both sides H(T; x) | holds | none |
| 5.2 δ = V₁ on convex C | unit square; triangle; tetrahedron; triangle with centre; ∅ | 2; 3/2; ≈ 1.8245; star tree 1 + 1/√3 ≈ 1.577 ≠ 3/2; Lean needs S nonempty | holds | none |
| 5.3 minimal prices homogeneous | corners (0,0), (1,0), (0,1), a = 1/2; a = 1 | ≈ 1.707 → ≈ 0.854; D₁ = identity; wire value ‖u − v‖ kept | holds | none |
| 5.4 geometric prices from planar prices | E_ab(q); unit-square label; dilation by 3; entry size | ‖a − b‖·log₂ q; 2·log₂ q; tripled; entry size has width 0 ≠ V₁ | holds | none |
| 6.1 five forms equivalent | two points; unit square; three non-collinear points | a = ℓ; F = √2, 2^(√2/2) ≈ 1.633 ≤ 2; a ≥ diam; flattening wires 2, 2, 1 | holds | none |
| 6.2 consequences in characteristic p | unit square with d_Φ = ‖·‖/2; corners 1, 2, 3 | √2 > 1 = 1, non-tree; V₁ = (2 + √2)/2 ≈ 1.707 in [1.414, 2] | holds | none |
| 6.3 the forms hold | second route via ArithmeticTensorPricesPartII 2.3(b), 9.2(b) | both routes reach (N)_p over 𝔽_p (3.3; 6.1 step 2) | holds | none |
| 6.4 every field | ℚ, 𝔽₂; diameter √2 as δ; ∅, {a} | characteristic 0 via 8.4(d) and 5.4; 5.2 forces 2; δ = 0 = V₁ by card ≤ 1 field | holds | none |
| ArithmeticTensorPrices §9.4 (added) | two points g > 0, value 0 vs −∞; distance 0; cut price on {a, b, c} | g·log₂ 3 ≈ 1.585g ≠ g; −∞ gives g; max(0, 0) = 0; soft_g(0, 0) = g | holds | N01 |
| Lean headlines | one-tactic probe on all six; CharZero vs ArithmeticTensorPricesPartII | none closes; same-named statements drop `[CharZero]`, as the README's every-field claims require | statable headlines stated | none |
| Downstream consumers, line 604 | DivisorClassesOnSurfacesOverFiniteFields | no README on main or in an open pull request | pointer unresolvable | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes (#6991) | yes | c-short entries, dual tests at precision c and entropy b |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | laws, transaction law, wire pseudometric |
| 1.2 | SpectralPointsOfPlacedTensors §§1.2–1.4, 4.1, 5.1 | yes (#6836 at 811058e) | yes | labels, restriction calculus, prices, price systems |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | asymptotic spans, separation |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | yes | yes | sum law on subsets |
| 1.4 | ArithmeticTensorPrices §§8.4, 9.4 | yes (main; 9.4 added here) | yes | local price at a width, soft law |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | definitions read at m |
| 2.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | maps, darts, area identity, slabs, derivability |
| 2.3 | ArithmeticTensorPrices §5.1 | yes | yes | square terms as contractions of four tables |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | patches, partition functions |
| 2.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | inputs (a), (c)–(e) in the dyadic reading |
| 2.5 | ArithmeticTensorPricesPartII §8.1 | yes | yes | the diagonal argument |
| 3.1 | ArithmeticTensorPrices §5.1 | yes | yes | tables and loads |
| 3.1 | SpectralPointsOfPlacedTensors §§9.1, 9.2 | yes | yes | X_w, cheap resolutions |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | patch rule |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | yes | yes | resolution of X_w |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | separation 8.4(b) |
| 4.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | yes | yes | four-point criterion |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | 6.2(a) tensor-free metric theorem; insertion and compactness 8.4(c) |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | change of field 8.4(c) |
| 5.1 | ArithmeticTensorPrices §9.4 | yes (added here) | yes | local price at width δ, δ({a, b}) = d(a, b) |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | yes | yes | nonarchimedean v at a width function; trivial v qualifies |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | yes | yes | consequence of 8.3 needs law (i), supplied by 5.1 |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | compactness 8.4(c), colocation 8.4(a) |
| 5.4 | ArithmeticTensorPrices §8.5 | yes | yes | geometric price |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3 | yes | yes | 9.3(b)–(d) |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | pull-back to corners |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2 | yes | yes | finite models 5.2 |
| 6.1 | AsymptoticSpectra §3.1 | yes (main) | yes | spectral points |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3 | yes | yes | 9.2(b) wire values; 9.3(b)–(d) |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | yes | yes | V₁(S) ≥ diam S from 8.1 |
| 6.3 | ArithmeticTensorPricesPartII §§2.3, 9.2; ArithmeticTensorPrices §9.3 | yes | yes | second route only (Dependencies) |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3 | yes | yes | 8.4(d) and 9.3 in characteristic 0 only, as used |
| 6.4 | ArithmeticTensorPrices §9.3 | yes | yes | (b)–(d) |
| 6.4 | SpectralPointsOfPlacedTensors §9.2 | yes | yes | criterion |
| ArithmeticTensorPrices §9.4 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | yes | yes | Kronecker grouping, 1.4(c), normalisation, padding |

Downstream use: (P′)_p for DivisorClassesOnSurfacesOverFiniteFields via 6.3 and 6.4(d), 6 clauses: finite S ⊂ ℝ² with #S ≥ 2 → Mathlib `Finset`, `EuclideanSpace`; spectral point over K → AsymptoticSpectra §3.1, `TauCeti.asymptoticSpectrum`; wire E_xy(2) → SpectralPointsOfPlacedTensors §1.2, `label`; V₁(S) → SpectralPointsOfPlacedTensors §8.1, `TauCeti.intrinsicVolume`; a > 0 → SpectralPointsOfPlacedTensors §8.1 (V₁ ≥ diam); existence → 6.2(c) with 4.3, 6.1. In Lean: `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist`, which elaborates.

Downstream use: 6.4(c), planar price systems for RankTestsAndBlockApproximation, 4 clauses: price system on ℝ² over K → SpectralPointsOfPlacedTensors §5.1, `PriceSystem`; Euclidean wires → `PriceSystem` wire field; shared-bit price = V₁ → 5.2; existence → 6.2(b) in characteristic p, ArithmeticTensorPricesPartII §8.4(d) with 5.4 and ArithmeticTensorPrices §9.3(b)–(c) in characteristic 0. In Lean: `exists_priceSystem_sharedBitPrice_eq`.

Downstream use: 5.2, shared bit on convex sets for GaussianModelsFromPlanarPrices, 5 clauses: real inner product space E → Mathlib `InnerProductSpace`; convex C → Mathlib `Convex`; price system on C → SpectralPointsOfPlacedTensors §5.1 on the subtype; joint convexity → 5.1 via ArithmeticTensorPrices §9.4 and ArithmeticTensorPricesPartII §1.1; δ = V₁ → SpectralPointsOfPlacedTensors §8.3. In Lean: `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume`.

- Source locators checked against the text: 28 OAI26lib modules at 25d68c0, 6 OAI26 locators (Theorems 1.1, 1.2, Section 2.2, Proposition 3.3, Corollary 3.4, Theorem 5.3), 2 OAI26TCD locators (Definition 2.18, Theorem 2.20, p. 15).
- Mathlib declarations opened (6): `Mathlib/LinearAlgebra/Dual/Lemmas.lean:351`, `Mathlib/Topology/Compactness/Compact.lean:314`, `Mathlib/Order/Zorn.lean:112` (`zorn_ge₀` via `to_dual`), `Mathlib/Data/ZMod/Basic.lean:330`, `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:127`, `Mathlib/NumberTheory/NumberField/Basic.lean:47`.
- Tau Ceti declarations opened (3): `TauCeti/LinearAlgebra/CoordTensor/Basic.lean:251`, `TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32`, `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109` (0 above the rank, so V₁ of a point is 0).
- Cross-roadmap citations resolved: 36 rows above, against SpectralPointsOfPlacedTensors at #6836 (811058e), ArithmeticTensorPricesPartII at #6991, and ArithmeticTensorPrices and AsymptoticSpectra on main.
- Restated carriers: 17 definitions of `Suggested.lean` match the suppliers' Lean up to explicit binders and generalising `label`, `crossingTensor`, `squareTensor` over a ring; `HasExactResolutionMod` is this roadmap's own.
- Elaboration of `Suggested.lean`: exit 0, only six "declaration uses sorry" warnings (lines 309, 322, 336, 345, 353, 362); the one-tactic probe closes none of the six theorems.
- Automatic checks: all passed at this head; no fingerprinted unit changed; the diff outside the two folders is empty; the overlap report lists no dropped ids and no second adders.
- Merge order: SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, ArithmeticTensorPricesPartII, then this roadmap; none of its downstream consumers precedes it.

Dependency check output:

```text
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against be383f16f886
```

Overlap check: read ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPrices (main, #5447, #7134), GaussianModelsFromPlanarPricesPartII (#7258), ComparisonSortingAndSelection and BilinearComplexityAndBorderRank (main); shared, each cited and none restated: dual-test prices and their laws (owner ArithmeticTensorPricesPartII §8.4), price systems, V₁, the crossing tensor and the criterion (owner SpectralPointsOfPlacedTensors), local and geometric prices (owner ArithmeticTensorPrices, §9.4 added here), the characteristic-0 cases of 6.4(c), (e), (f) (owner ArithmeticTensorPricesPartII §9.3).

Source independence: 36 passages compared with 3 sources (28 OAI26lib modules, 6 OAI26 locators, 2 OAI26TCD locators), none shared. Largest share: OAI26lib, 54 of 66 locators. Contents compared with the OAI26lib folders FF and D: independent. Layers 1, 5 and 6 have no counterpart there, and the order of Layers 2–4 is forced by the needs lines 2.5 → 3.3 → 4.3.

Research link: Layers 4–6 prove, in positive characteristic and in the plane, the Euclidean prices in the asymptotic spectrum of tensors that OAI26 (OpenAI, 2026, Theorems 1.1–1.2) claims over every field, and supply the input (P′)_p of OAI26TCD (OpenAI, 2026, Theorem 2.20) for the Tate conjecture for divisors; rests on the README and both texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math, lean/OAI, 25d68c0, unrefereed), which carries 3.3, 4.3 and the residue reading. Field: mathematics (asymptotic spectrum of tensors). Authors: OpenAI, not the pull request's author. Lowest rung: Tau Ceti `CoordTensor`, `asymptoticSpectrum`, `intrinsicVolume`.

## Not verifiable

- The claims in 2.4 that (a_m) and (e_m) use no statement of 2.2: D/HostSimulate.lean and D/PhaseBOutput.lean were not opened.
- The proofs of 2.2(a)–(e) that the library supplies, namely the assembly steps in D/DiskRouting.lean, D/SeparatorTree.lean, D/SeparatorConstruction.lean and D/SeparatorNumeric.lean. Only their statements and hypotheses were read.
- D/Disk.lean, D/PatchCut.lean, D/PatchDecoder.lean and D/SoupFast.lean, which are named only as locators of definitions in 2.2–2.4, were not opened.
- OAI26lib was read as text and not elaborated: it is not a dependency of this repository at its pins.

## Source issues

- none

## For the human reviewers

- none
