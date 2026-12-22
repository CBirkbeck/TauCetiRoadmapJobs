# Review of ArithmeticTensorProductFormula (pull request #7719 at 901d7f4)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The cover clause that defines a route (10.2) is worded "some f(i) whose data agree with the word's at every point", and the partial bijections of 6.2(2) use the same words. Separation makes that clause vacuous, and under it the route law 10.3(2) fails at a cut price. The library uses a per-point clause, and the repair is one clause in each place. Every other statement checked holds: the Gaussian formula of V₁, both price dictionaries, the Bose hinge and homogeneous integrals, hinge uniqueness, the density bound of 12.1 and the two-wire estimate. All numerical Checks reproduce, and the build is clean. There are two small corrections (the pull request's description, and a manuscript locator in 2.5) and one format note, none of them blocking. One licence question is left for the human reviewers.

## R01 (P2) — As worded, the cover clause of routes (10.2) and of partial bijections (6.2(2)) asks for nothing, and with it the route law 10.3(2) is false

An implementer who formalises 10.2 as written gets a notion of route under which 10.3(2) cannot be proved, because it does not hold. 10.2 asks that "every word of F of nonzero value whose data at every point are those of some f(i) is some f(i)". As written, this is one f(i) agreeing with the word at every point. The view of F separates, so such a word already equals f(i), and the clause holds for every injective f.

**Witness.** Take the cold tariff and the cut price on S = {a, b} across {a} with g = 1, which is a price at W_A by the Checks of 2.3.
- F has the words {0, 1}², with a seeing the first letter and b the second, score 0 and every value 1.
- G is F cut to {00, 11}.
- f is the inclusion, g the identity, and c ≡ 1.

Every condition of 10.2 holds as worded, with fee 0, so 10.3(2) would give P̂(G) ≤ P̂(F). But P̂(F) = 0, since the expansion is the all-ones 2 × 2 matrix, of rank 1. And P̂(G) = ln 2, since the expansion is the identity matrix.

The library's clause is per point: the field `box` of `Routes` in HeckeWeil/Prism/FeatureAPI.lean, and the hypothesis `box` of `GetsRules.piece` in HeckeWeil/T/GetsAPI.lean. It asks that, for every point b, some f(i), which may depend on b, agrees with the word at b. Under that reading 01 must lie in the range of f, so the example is not a route. The cover clause of 6.2(2), "whose data at every point are those of some y_z", has the same defect, and as worded it would let a restriction to columns that form no box pass for one that does.

**Repair.** In 10.2, write: "every word x of F of nonzero value such that, at every point b, some f(i) has the data of x at b, is some f(i)". Equivalently, the range of f contains every word of nonzero value in the box (3.2) that it generates. Write the same in 6.2(2), with y and the columns of h. The filed text has the same wording, so a repair's row for its §§6 and 10 reads `corrected: R01`.

## C01 — Two sentences of the description do not match the head

The summary block says "On the site space ℝ × ℝ² it builds scored prices and the volume per row". Scored prices are defined at every set of sites and width function (3.3 and Layer 4), and only the volume per row lives on the site space. Suggested wording: "It builds scored prices at every set of sites and width function, and, on the site space ℝ × ℝ², the volume per row."

The description also says of the supplier additions "nothing else in those folders changes". That leaves out the theorem `integral_eq_integral_norm_mul_integral_uniformSphereMeasure`, which is appended to MeanWidthAndCauchyFormulas/Suggested.lean. Add "and its declaration at the end of MeanWidthAndCauchyFormulas/Suggested.lean".

## C02 — The 2.5 locator "The manuscript has no archimedean case" misses the manuscript's one archimedean remark

After Definition 3.151 (p. 304) the manuscript notes that, for the archimedean functional of scale λ, the wire of dimension d has value (J + λ/2)·log d. That is the correction c_C = λ/2 of 2.1 and the (J + c_C) of 5.3. Suggested wording: "The manuscript works at the trivial valuation; its only archimedean remark, after Definition 3.151 (p. 304), gives a wire of dimension d the value (J + λ/2)·log d." The same pointer would serve as a locator for c_C in 2.1 or in 5.3.

## N01 — The convention under Downstream consumers ("§k(x)" means Layer k, clause (x)) invites citations by labels no heading carries

A consumer would cite the section, `ArithmeticTensorProductFormula §5.4(c)`, rather than `§5(c)`, which the content tools read as a section 5 that does not exist. The sentence could ask for that form.

## Questions for the author

- Layers 5–8 quantify over prices on Site at full tariffs, and with the flag on these include archimedean ones. The Conventions say only where nonarchimedean prices on Site come from: flats of dimension 3 at the cold tariff, and thermal families at other nonarchimedean tariffs. Is a price on Site at w at a full archimedean tariff planned in some part of the family, or are those statements meant at nonarchimedean tariffs? I did not read the designs of the later parts.

## Verified sound

| statement | instances tried | values: README side / other side | result | change |
|---|---|---|---|---|
| 1.1 Gaussian width | S = {0, e}; {x}; ∅ | √(2π)·0.398942 = 1 = ‖e‖; 0; 0 = LowRank `gaussianWidth` of ∅ (iSup over empty) | holds | none |
| 1.2(c) Gaussian formula (Lean) | d = 1, 2, 3; V = 0 | c_d = 2, π, 4 = √(2π)·(0.797885, 1.253314, 1.595769); V = 0: `intrinsicVolume 1` (j > d) = 0 = ∫ 0 | holds | none |
| 1.2(c) far point (Lean) | S = {(0,0),(1,0)}, e = (0,1); S = {0} | W(J = 10) = 10.524938, W − J → 1/2 = W(S)/2; W = J, limit 0 | holds | none |
| 1.3 laws | triangle (0,0),(3,0),(0,4); {x, −x} | 6 ≤ sum bound 7; 2‖x‖ = 2‖x‖; `WidthRules` fields match | holds | none |
| 1.4 site bounds | ball of radius R in ℝ³ | √(2π)·E‖g‖ = 4; V₁(ball) = 3κ₃/κ₂·R = 4R ≤ 10R (`width_ball`) | holds | none |
| 2.1 c_C | ℂ, atom_a({1,2}), e₁ + e₂ | Hadamard route p + 0.346574λ; law (5) p + c_C·ln 2, so c_C = λ/2; cold tariff ‖A‖_op = 1 | holds | none |
| 2.4(d) dictionary (Lean) | 𝔽₂ trivial |·| with flag on; A = 3·diag(1,3) at |·|₃ | ½ at e₁+e₂ vs local price 0 (flag needed); ‖A‖_op = 1/3 = max|A_ij| | holds | none |
| 2.5(e) dictionary (Lean) | T = (3, 4) at one site | soft_(λ/2)(λ ln 3, λ ln 4) = λ ln 5 = λ ln‖T‖₂; width 0 gives λ ln 4 | holds | none; C02 on locator |
| 4.3 sums and copies | cut price g = 1, copies_u, T = (1,1) | soft₁(0,0) = 0.693147 = ln rank I₂; `score_sum_le` term u.card·c·ln m matches | holds | none |
| 4.5 bounds, expansions | (l) at a = 0; (i) by relocation to one point | atom value ln max|T| = 0 = 0·H; `score_bound`, `score_mv`, `score_expand`, `score_hom` match | holds | none |
| 4.6 limit | cut price, copies_u, s = (0,1), T = (1,1) | a₁, a₂, a₃ = 1, 2, 3.098612; a₁₀/10 = 1.180666, a₁₀₀₀/1000 = 1.309702 → ln(1+e) = 1.313262 | holds | none |
| 5.3 wire hub price | J = 100, r‖a‖ = 1, \|R\| = 2 | (√10001 − 100)·ln 2 = 0.003466 | holds | none |
| 7.1 volumes | A = diag(1,3), 3-adic, λ = 1 | t = −ln 3 = −1.098612; per row soft_J(0, −ln 3) − J ln 2 → −(ln 3)/2 | holds | none |
| 7.2 labels, faces, gets | \|I\| = 1; hypotheses vs `total_split`, `vol_face`, `vol_gets` | bound 0, t(g) = t(g); Full, In, Sees, Nonempty R as stated | holds | none |
| 7.4 soft maxima | q = (½,½), c = (0,2); c_i = −i; I = ∅ | 1.0049999 (w = 100), 1.0005000 (w = 1000); ln v = 0.458675, {0..9}: 0.458630; −∞ vs ln 0 = 0 | holds | none |
| 9.5(f) hinge integrals (Lean) | q = 0, a = 1; q ≥ 1; u = 0 | Σ e^(−n)/n = 0.458675 = ln Z₀(1); Σ c_n e^(−na)/n = ln Σ_(n<q) e^(−na); 0 = 0 | holds | none |
| 9.5(h) homogeneous (Lean) | q = 2, f = x₁²/‖x‖; q = 1 | (4/3) ln 2 = 0.924196 both sides; 4π∫r³β₂ = 2.772589 = 4 ln 2; q = 1: 0 = 0 | holds | none |
| 10.1 features | pure(1); finite X | P̂ = 0; X is a box, supremum at B = X; EReal ⊥ + ⊤ = ⊥, 0·⊤ = 0 | holds | none |
| 10.2 routes | F all-ones on {0,1}², G = F cut to {00, 11}, cut price g = 1 | clause as worded holds, fee 0; per-point clause fails at 01 | R01 | per-point cover clause |
| 10.3(2) route law | the same instance | P̂(G) = ln 2 > P̂(F) + 0 = 0 under 10.2 as worded | R01 | none beyond 10.2 |
| 6.2(2) partial bijections | clause as worded vs `GetsRules.piece` | as worded: vacuous by separation; library: for each point some y_z | R01 | same repair |
| 11.5(6), (7) (Lean) | B₀; Exp(1) Lévy measure; k^(−5/2) on (1,∞) | ∫ ln Z₀ = π²/6 = 1.644934; f(1,1) = e⁻¹ − E₁(1) = 0.148496, ∫ f = ½; f(1,1) = 4/3, ∫ f = ∞ | holds | none |
| 11.6 reads and packets | 3-adic, λ = 1, taps | ω(3) = 1.098612; tap(3y,(p₀,b)) = tap(y,(p₀,b − ln 3)); `MaskRules` fields match | holds | none |
| 12.1 density bound (Lean) | d = 1, 10³, 10³⁰; grid p₁, ‖p₂‖ ∈ [0,20]; random d ≤ 10⁶⁰; p = (−δ, 0) | 0.651011, 0.022863, 0.739185, 9.278506; maxima 8.62, 28.10, 39.10; ≤ 40.34 ≤ 189666.05; 3.98·10¹⁰ | holds | none |
| 13.1 two-wire estimate (Lean) | a = b = 0; \|R\| = 1; constants | (−s)⁺ both sides; max(0, −s) exactly; ρ = 595853.48, C = 2383470.95; matches `WireAPI.vol_sub_call` | holds | none |
| ArithmeticTensorPrices §8.6 (addition) | ℝ, e₁ + e₂; the trace covector over 𝔽₂ and ℝ | p + λ/2 = soft_(λ/2)(p, p); operator norm 1 over 𝔽₂, √2 over ℝ | holds | none |
| ArithmeticTensorPrices §8.7 (addition) | q = (½,½), c = (0,2); c_i = −i | 1.003466 (w = 100, bits); log₂(2 − 2⁻⁹) = 0.998590 | holds | none |
| MeanWidthAndCauchyFormulas §3.4 (addition) | γ in dimension 3; δ₂ + δ₋₂ with x⁺ | 1.595769/4 = 0.398942; 2 = 4·½ vs total-mass variant 1 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | main | yes | `gaussianWidth`, 0 at ∅ |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | head of its open pull request, ccb2323 | yes | W = c_d·∫ h_S dσ stated |
| 1.2 | StandardDistributions §§10.4, 12.1 | main | yes | chi mean; direction independent of radius |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | ccb2323 | yes | laws, invariance under affine isometric embeddings |
| 1.4 | StandardDistributions §10.4 | main | yes | chi mean at d = 3 |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | ccb2323 | yes | placed tensors, grouping |
| 2.3 | ArithmeticTensorPrices §§8.1, 8.4 | main | yes | soft maxima, width functions |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5, 9.2 | main | yes | 9.2(c) moving a leg |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | head of its open pull request, 571f6d5 | yes | (a) translation invariance |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | ccb2323 | yes | |
| 2.5 | ArithmeticTensorPrices §§8.1, 8.4, 8.6 | main and this pull request | yes | 8.6 added here |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1, 1.3 | ccb2323 | yes | grouping along maps |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes | entry bound |
| 4.3 | ArithmeticTensorPrices §§8.4, 9.2 | main | yes | |
| 4.3 | LargeDeviations §6.1 | main | yes | type-class bounds; the polynomial count of types is its \|α\|·log(n+2) term |
| 4.4 | ArithmeticTensorPrices §9.2 | main | yes | |
| 4.4 | ArithmeticTensorPricesPartII §§1.1, 1.2 | 571f6d5 | yes | pair-value hypotheses cover W({x,y}) = ‖x − y‖ |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | main | yes | Fekete; also Mathlib `Subadditive.tendsto_lim` |
| 7.4 | ArithmeticTensorPrices §§8.1, 8.7 | main and this pull request | yes | 8.7 added here |
| 7.4, 7.5 | OnlineConvexOptimization §3.2 | main | yes | entropic objective at η = 0 |
| 9.1, 9.5 | StandardDistributions §§1.3, 10.4 | main | yes | geometric mean and variance |
| 9.2 | MeanWidthAndCauchyFormulas §3.4 | this pull request | yes | |
| 9.2 | StandardDistributions §12.1 | main | yes | |

- Source locators checked against the text: 16 manuscript locators, all at their printed pages. These are OAI26RHE Def. 3.4 and Thm 3.5 (p. 114); §3.10 (pp. 301–302); Def. 3.149 and Lemma 3.150 (p. 302); Def. 3.151, Lemma 3.152 and (3.26) (p. 304); Def. 3.153 and Prop. 3.154 (p. 305); Defs 3.55–3.57, 3.60, 3.61, and the paragraphs "One row and one tap" and "Mask comparison" (pp. 177–182). I also checked 28 OAI26lib files: the interface classes, definitions, instances, and Radial, Unique and Conclusion. Everything is as stated except C02.
- Library declarations opened at the pins: the 38 Mathlib and Tau Ceti names of the README and of the additions, all found by `#check`. I also read `TauCeti.intrinsicVolume` (IntrinsicVolume.lean: zero for j above the dimension) and `TauCeti.softMaximum` (SoftMaximum.lean).
- Cross-roadmap citations resolved: 23 rows above. RadonTransform §6.1, cited in prose at 9.4, is at its open head; at n = 3 its radial formula gives 2π∫_(|a|)^∞ r f₀(r) dr, as 9.4 says.
- Automatic checks: all passed at this head. I reran the dependency check (72 roadmaps, 261 edges, 0 problems) and the section check (0 findings).
- Elaboration: `Suggested.lean` gives 10 `sorry` warnings and no error. The supplier's `Suggested.lean`, with the added §3.4 declaration, gives only `sorry` warnings. In the elaborated signatures, three definitions (`pad`, `groupAlong`, `toBits`) drop a `[Field K]` binder that their types do not need; nothing else changed.
- One-tactic probe: all 10 theorems fail `first | rfl | simp | norm_num | infer_instance | trivial`, so none is padding.
- Numerics: every Check value of the README and of the three added sections reproduces in a recomputation.
- Filed text: 13 sections compared; departures: none. Generalisations to every (S, W) keep the Euclidean case as S = E, W = w (2.3). The additions to SpectralPointsOfPlacedTensors §8.1, ArithmeticTensorPrices §§8.1 and 8.4 and MeanWidthAndCauchyFormulas §3.1 are carried as 1.2(c), ArithmeticTensorPrices §§8.7 and 8.6, and MeanWidthAndCauchyFormulas §3.4.

Downstream use: 13.1, the two-wire estimate, 9 clauses. Rows R finite nonempty → Mathlib `Fintype`, `Nonempty`; field K → Mathlib; nonarchimedean tariff → 2.1 `Tariff`; price on Site at w → 2.3 `IsPrice` with 1.1 `width`; r, a, b, s → Mathlib; switch → 13.1 `switchTags`, `switchData`, `switchScore`, `switchMatrix`; volume per row → 5.3 `volumePerRow`, `hubPrice`, with 3.3 `scoredPriceReal` and 3.2 `viewPrice`; existence of the limit → 7.1(a); call price → Mathlib `gaussianReal`.

Downstream use: 2.4(d), the nonarchimedean dictionary, 5 clauses. Tariff → 2.1; v = |·|^λ → Mathlib `AbsoluteValue`; width function → fields of `IsPrice`; prices → 2.3 `IsPrice`; local prices → ArithmeticTensorPrices §8.4 (`IsLocalPrice`, restated field by field as in that roadmap's `Suggested.lean`).

Downstream use: ArithmeticTensorProductFormulaPartII's use of 9.5(f) and 11.5(6), 4 clauses. B₀ → 9.1 `boseMeasure`; Z_q → 9.1 `occupationPartition`; hinge integrals → 9.5(f) `integral_hinge_boseMeasure`; determination → 11.5 `eq_boseMeasure_zero_of_integral_hinge_eq`.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPrices (on main and at the heads of the open pull requests that change it), PressureLawsAndTaggedPackets and SpectralPointsOfPlacedTensors. Shared objects and their owners:
- local and geometric prices: ArithmeticTensorPrices §§8.3–8.5, cited through the dictionary 2.4;
- joint convexity and translation in the placement: ArithmeticTensorPricesPartII §§1.1–1.2, cited;
- V₁: SpectralPointsOfPlacedTensors §8.1, cited;
- the measure Λ: PressureLawsAndTaggedPackets §1.2, not used here.

No other owner of scored prices, tariffs, the Bose measure, hinge uniqueness or the two-wire estimate was found. ArithmeticTensorPrices §9.4, which PlanarPricesInPositiveCharacteristic adds, does not collide with the added §§8.6–8.7.

Source independence: 21 passages compared with 2 sources: OAI26RHE (the locators above) and OAI26lib (docstrings and definitions of the interface files). They share nothing beyond formulas and standard phrases. The largest share is OAI26lib, cited on 49 of 49 locator lines; OAI26RHE is cited on 19. Contents compared with OAI26lib's interface classes:
- Layers 1, 4, 6, 7, 8, 9, 10, 11 and 13 meet WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, SaleAPI, MaskAPI and WireAPI.
- That order is the one the Needs force: 7.2 on 6.2, 8.2 on 7.1, 11.7 on 11.5–11.6, and 13.1 on 11.7 and 12.1.
- The scopes are the roadmap's own: Layers 2, 3 and 12, and sections 4.6, 7.4, 9.2 and 11.5, have no class.

Result: independent.

Research link: the roadmap restates the formal library behind the tensor chapter of OAI26RHE (OpenAI, 2026, unrefereed). Its assemblies toward the Riemann hypothesis for elliptic curves over ℚ, rank equals order of vanishing, and finiteness of Ш rest on these prices (README Summary; OAI26RHE §§3.10–3.11).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics, and importance and fit. OAI26RHE and OAI26lib (github.com/openai/math) carry the prices, the Bose measure, 9.5, 11.5(6), 12.1 and 13.1. The field is mathematics. No cited source is by CBirkbeck. The lowest rung rests on Mathlib's `stdGaussian` and Tau Ceti's `intrinsicVolume`.

## Not verifiable

- I did not open the proofs beneath the library's interface classes: Score, Gets, Volume, Pupil, Sale and Shot, Root other than Unique.lean, and Wire other than Radial, Equation and Conclusion. The route-detail sentences saying these proofs were read are not checked; only the interface statements and the instances' names were compared.

## Source issues

- none

## For the human reviewers

- `width` (`Suggested.lean`, Layer 1) matches `width` in openai/math lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean in name and formula. The six laws of `IsPrice` follow that file's `Price` fields, renamed. The filed text reports the repository's licence as Apache-2.0.
