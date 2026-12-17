<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36596#issuecomment-7796968781 -->
Review (claude) of 806a4cb

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (OAI26lib module headers and docstrings beside the routes of 1.1, 2.2, 3.3, 6.2 and 8.2, the definitions of 3.2, 7.1, 8.1 (scales, soups, compression), 8.3(b) and 9.0 (square devices); ATG Lemma 5.2 beside 5.1), none shared, the longest common run being four words (step 4 of 6.2 beside the header of WireGeometry/Kirsz.lean, which it follows in outline); ACT, OAI26 and FritzVS2 are cited by number only; largest share OAI26lib, 34 of 35 locator statements; contents compared with the folder tree of OAI26lib: independent (Layers 1–4 draw on its folders ExtendedRiemannHypothesis/Price, ABC and Beal, Layers 5–8 on Transcendence/Tensor, Layer 9 on Transcendence/Schanuel, in an order the needs lines of 8.2, 8.3, 8.4 and 9.0 force and the library's own import order does not share).

**Research link:** Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI manuscripts of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ATG Lemma 5.2; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and those texts.

**For the human reviewers:** this review raises 7 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding, the three small corrections and the format note of the previous round are all repaired, and the repaired route of 3.3 now agrees step by step with the library modules that prove it and with the supplier sections it cites. The fifteen sampled sections were read against their modules and no statement, Check or route step was found false. There are four small corrections (two labels of route detail, an out-of-date sentence about the parent roadmap, an unused prerequisite, a locator) and one format note, none blocking.

## C01 — The route-detail lines of 6.1 and 6.2 say "in full" for steps that are outlines of library theorems

The Conventions define "in full" as "every step is written out here", and otherwise ask the line to name the modules whose theorems carry the remaining steps. In 6.1 (route detail, line 559) steps 2 and 3 are called "written here in full"; step 3 is two sentences ("An unbalanced form of the decomposition shifts the cut sizes … Splitting a moving leg along a segment then gives joint convexity of the two-leg landscape"). In the library that step is `unbalanced` (OAI26lib, WireGeometry/Crossing.lean, line 93 of its text) followed by `Landscape.split`, `Landscape.couple` and `Landscape.joint` (lines 565–659), some three hundred lines. In 6.2 (line 593) the whole route is called "in full", while steps 1–3 outline `Family.cat` and `Family.plane` of WireGeometry/Comparison.lean (lines 301–308, a module of 339 lines that also imports WireGeometry/Realize.lean and the sector rigidity of Shared/SpectralBooks), and step 4 outlines `feasible.compact`, `feasible.move`, `insert` and `extend` of WireGeometry/Kirsz.lean. An implementer who trusts the label expects to find every step on the page.

Write, in 6.1: "step 2 and the API are written here in full; step 3 is outlined here and is `unbalanced` with `Landscape.split`, `Landscape.couple` and `Landscape.joint` of WireGeometry/Crossing.lean"; and in 6.2: "the outline is written here; steps 1–3 are theorems of WireGeometry/Comparison.lean (`Family.cat`, `Family.plane`) and step 4 of WireGeometry/Kirsz.lean (`insert`, `extend`)", with the same words in the plan entries. No statement changes: both statements agree with `WireLaws`, `Family`, `Constraint` and `MetricResults` (WireGeometry/Defs.lean, lines 59–119), and the claim that the library proves the extension for every finite-dimensional real inner product space is right (`extend` in Kirsz.lean, line 165, under `[FiniteDimensional ℝ E]`).

## C02 — The sentence on what ArithmeticTensorPrices plans for this roadmap no longer describes that roadmap

Scope and ownership (line 991) says that ArithmeticTensorPrices "lists tree decompositions, dual-test prices and point counts of adelic balls as planned for this roadmap". At the head of the open pull request that adds ArithmeticTensorPrices, its Scope and ownership (`TauCetiRoadmap/ArithmeticTensorPrices/README.md`, line 914) lists as treated here: wires from grids of triangle labels, the multiplicity obstruction, transitivity and duality of ⪯₂, the crossing rule against modular prices on four sites, block discounts on more than two points, convexity and translation invariance, the implications among the predicates, residue prices, field change and dual-test prices; and it now lists tree decompositions and point counts of adelic balls as owned by no roadmap. So the two items this README says it declines are no longer asked of it, and one item that is asked, "the crossing rule against modular prices on four sites", is taken up here only for modular functionals (5.3(a)), the form for modular prices being left open in 5.2.

Replace the paragraph by one that matches the parent as it is: every item the parent lists is treated here (name the sections), with the crossing rule stated against modular functionals and spectral points (5.3) and not against modular prices, for the reason given in 5.2.

## C03 — The needs line of 3.3 lists 2.3(b), which neither the statement nor the route uses

The needs line (line 294), the Dependencies of Layer 3 and the plan entry list 2.3(b), the residue price obtained from the tangent price of 1.3. The route of 3.3 works with lifts to O_K and one sample at exponent t: steps 1–4 use 1.1, 3.2 and ArithmeticTensorPrices 8.3, 9.1, 9.2, 12.1, 12.3 and nothing else. The library does the same: ABC/Cost/UpperLift.lean says it works "before completion" with globally integral lifts, and neither it nor UpperRecovery.lean imports Price/Residue.lean or Price/Tangent.lean (module headers, lines 7–12 of each text). As written, an implementer of residue recovery waits for tangent prices for nothing. Drop 2.3(b) from the three places.

## C04 — The locator of 1.2 places the continuity of the price in Joint/Convex.lean, and it is in Price/Movement.lean

The locator (line 74) reads "Joint/Convex.lean (translation, continuity of the price in the placement)". Convex.lean holds `convexOn_real`, `translation_le`, `translation` and `val_translation` and only uses the continuity; the lemma is `continuous_real_map` in ExtendedRiemannHypothesis/Price/Movement.lean (line 167 of its text), a module the README does not name. Write "Joint/Convex.lean (translation), with Price/Movement.lean (continuous_real_map)". This is the kind of slip the previous round corrected in 2.4 and 4.2; the other locators of the sampled sections were opened and name modules that hold the declarations (list under Verified sound).

## N01 — In step 3 of 3.3, e_v is the ramification index, while 1.2 and 1.3 write e_v(T) for the entry size

One letter for two objects within three layers; "ramification index e(v)" or another letter would do.

## Repairs of the previous round

| previous | state | repaired passage |
|---|---|---|
| F01 (3.3, close samples at finitely many tensors) | repaired | step 1: "put t = max(wD, 1)·[K:ℚ] … By ArithmeticTensorPrices 12.3 at this exponent and a gap of one nat, applied to the one tensor T, all but finitely many finite places v carry a sample P at (id, t, v) with P_e(T) ≥ H_e(T) − 1 … The wires need no closeness. P is additive under ⊗ (ArithmeticTensorPrices 8.3) and P_e(E_ab(q)) = ‖a − b‖·ln q"; step 3: "Its #X·q² entries lie in the prime of v and have values at most −(t/e_v)·ln p ≤ −wD·ln p … it costs at most −wD·ln p + V₁(S)·ln(#X·q²) ≤ 0"; new Check "Wires growing with p". This is `eventually_close` (one tensor, T = 0 treated apart), `log_av_le`, `eventually_recovers` (t = max (w·D) 1 · finrank) in UpperRecovery.lean, and `val_nonneg`, `val_sub_nonpos`, `val_lift_le`, `exists_recovers` in UpperLift.lean |
| C01 (locator of 4.2) | repaired | "Beal/Gauss/Lift.lean (Good, Extending) and Extend.lean (exists_extending)"; route detail "steps 2 and 3 are theorems of Extend.lean". Extend.lean has `exists_extending` under `[CharZero A]` (line 205) |
| C02 (locator of 2.4(a)) | repaired | "Price/Descent.lean (Price.LocalProductFormula.global) and Limit.lean (price_limit, cold_limit), for (a) with geometric prices; Global.lean … combines it with 9.2". Descent.lean line 310, Limit.lean lines 192 and 232 |
| C03 (ATG described as analogue only) | repaired | Conventions: "ATG Lemma 5.2 states 5.1, whose route is written here and does not rest on it; every other citation of them is an analogue"; References: "Lemma 5.2 (p. 12), Theorem 8.1 (p. 27)" |
| N01 (8.2 step 3, fewer than two endpoints) | repaired | "If S has fewer than two points, every wire of 𝒱 has length 0, so cost(𝒱) = 0, and the bound δ ≤ cost(𝒱) below already contradicts δ > 0" |

The repaired patterns were looked for elsewhere. A route asking a sample to be close at a family of tensors: none (12.3 is cited in 3.3 only; 4.3 takes one tensor at a time and intersects closed sets). A locator naming a module that lacks the declaration: C04; the others resolve. A two-case argument missing its degenerate case: 8.2(b) and 6.2 ask for nonempty or two-point sets where they need them.

## Supplier order

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    note: supplier ArithmeticTensorPrices of ArithmeticTensorPricesPartII is not in the merge order; it must be inserted before ArithmeticTensorPricesPartII
    depcheck: 40 roadmaps, 151 edges, 0 problem(s)

No UPWARD and no CYCLE line. No section needs a later one (needs lines read again). The plan has nine layers, six suppliers and no gap; there is no supplier addition. ArithmeticTensorPrices and SpectralPointsOfPlacedTensors are open pull requests that add new folders and were read at their heads; AsymptoticSpectra (1.2, 3.1), CATZeroSpaces (1.1, 2.1, 6.2), SubspaceTheorem (0.1) and the completed GlobalNumberFields (Layer 0) are on main with those headings.

Citations of the sections the repairs changed:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 step 1 | ArithmeticTensorPrices 12.1 | open head | yes | samples exist for every nonzero integral T (here the scalar 1), finite s and t > 0; P ≤ H on u-integral tensors |
| 3.3 step 1 | ArithmeticTensorPrices 12.3 | open head | yes | one tensor; fewer than [K:ℚ]·t·arch(T)/ε places without a sample with P ≥ H − ε |
| 3.3 step 1 | ArithmeticTensorPrices 8.3 | open head | yes | F(T ⊗ U) = F(T) + F(U) |
| 3.3 step 1 | ArithmeticTensorPrices 9.2(b) | open head | yes | F(E_ab(q)) = W({a, b})·log₂ q for every local price at W |
| 3.3 step 3 | ArithmeticTensorPrices 9.1 | open head | yes | F(T) ≥ e_v(T); a unit entry gives ≥ 0 |
| 3.3 step 3 | ArithmeticTensorPrices 9.2(a) | open head | yes | F(Σ T_i) ≤ max F(T_i) + W(S)·log₂ m |
| 3.3 step 3 | ArithmeticTensorPrices Conventions | open head | yes | \|·\|_v extends the usual absolute value of ℚ_p |
| 8.2 step 3 | SpectralPointsOfPlacedTensors 6.1 | open head | yes | cost Σ_w d(a_w, b_w)·log₂ q_w; upper prices are infima of p ≥ 0 |
| 8.2 step 3 | ArithmeticTensorPrices 7.1 | open head | yes | block discount: fixed alphabet, words F_k with Σ π ≤ (cost − δ)·k\|H\|, (pk\|H\|)-closeness |
| 5.1 locator | ArithmeticTensorPrices 4.1 | open head | yes | "Transitivity of ⪯₂ is not stated here" |

Library declarations opened at the pins: `exists_extension_of_le_sublinear`, `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`); `Polynomial.gaussNorm`, `gaussNorm_mul`, `gaussNorm_isAbsoluteValue` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`); `InnerProductSpace.ofNorm` (`Mathlib/Analysis/InnerProductSpace/OfNorm.lean`); `Ultrafilter` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`); `TauCeti.softMaximum` (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`); `TauCeti.CoordTensor`, `restrictLE`, `tensorRank` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`); `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`); `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`); `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (used in `TauCeti/Topology/MetricSpace/CATZero/Contractible.lean`). All exist.

## Duplication and ownership

Searched by object in the roadmaps on main and at the open heads: Kirszbraun-type extension, trajectory functionals, modular functionals, one-sided prices and placewise choice occur nowhere else; "dual-test price" occurs only in ArithmeticTensorPrices, which hands it to this roadmap; "tensor-free metric" only in SpectralPointsOfPlacedTensors, as owned by no roadmap; "residue recovery" (VertexOperatorAlgebrasAndTensorCategories) and "height property" (ArithmeticDynamics) are other objects; Gauss extensions in the adic roadmaps are points of adic spaces, and 4.2 takes the absolute value from Mathlib. Nothing in the pinned Tau Ceti states a target of this roadmap. Ownership against the open pull requests was checked through the search of their heads.

Overlap check: read ArithmeticTensorPrices and SpectralPointsOfPlacedTensors (scope and ownership at their open heads), AsymptoticSpectra and CATZeroSpaces (cited sections), BilinearComplexityAndBorderRank, EuclideanSteinerRatio and PermutationRoutingAndRearrangeableNetworks (by search); nothing shared: every object ArithmeticTensorPrices hands to this roadmap is owned here (the crossing rule in the form of C02), and the wire laws and the tensor-free metric theorem, which SpectralPointsOfPlacedTensors lists as owned by no roadmap, are owned here.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | cut price across A, t ∈ (0, 1), t = 0 | W takes values 0, g, so t·g ∈ {0, g} forces x_i, y_i, z_i on one side: F(z) = F(x) = F(y); at t = 0, z_i on the side of x_i: F(z) = F(x) | holds; agrees with `Price.real_between` (Joint/Split.lean, line 279: any site type, any width, hypothesis on the legs of the support) | none |
| 1.2(a) route | y_i = c/t | ‖x_i − z_i‖ = ‖t·x_i − c‖ = t‖x_i − c/t‖; ‖z_i − c/t‖ = (1 − t)‖x_i − c/t‖; F(y) = e_v(T) ≤ F(x) | hypothesis of 1.1 met; `translation_le` (Joint/Convex.lean, line 39) uses the same collapse | C04 (locator) |
| 1.2 Check | cut across p₁ < 0, wire (−1, 0)–(1, 0), c = (2, 0) | g·log₂ 2 = g; after translation both ends at p₁ > 0: 0 | norm hypothesis needed | none |
| 1.3 | diag(1, 3) at 3, a = 1, 1/2, 1/4; scalar 3 with j onto 𝔽₂ | soft_a(0, −log₂ 3)/a = log₂(1 + 3^(−1/a)) = 0.4150, 0.1520, 0.0177; −1.585/a → −∞ | holds; soft_(aw)(c)/a = soft_w(c/a) | none |
| 2.1 | H = 0 on nonzero tensors (width 0); rates (α, γ) → natural | Z = 0 forced, E = T^⊗n needs ‖T‖_w ≤ 2^(−α) at all w, against arch(T) ≥ 0; obstruction at (α, γ) everywhere gives (α/j, γ/j) through T^⊗j, then larger rates | holds for every fixed α, γ > 0 | none |
| 2.2 hypothesis | library `tpUpper` (all tensors over K) against "entries in ℤ" | `relay_le` (Envelope/Relay.lean, lines 61–74) applies it to kernels with integer entries only | the weaker hypothesis suffices | none |
| 2.3(a) | ℚ ⊂ ℚ(i) above 5, 3, 2; losses −1, −3 with weights 1/2, 1/2 | 1/2 + 1/2 = 1, 1, 1; 1·(−1) ≥ −2 | holds | none |
| 2.4(a) step 4 | x algebraic, cT′ with c a nonzero integer | u^(1/t) is one of finitely many extensions of \|·\|_v to ι(K)(x); algebraic integers are u-integral, so P(T′) ≤ H_F(T′) − t·log₂\|c\|_v | limits exist | none |
| 2.4(b) | A = ℚ(s) | finitely generated subfields embed in ℂ; 0 ≤ H(σ_F T) ≤ V₁(S)·log₂ R_S(T) | holds | none |
| 3.2 | pairs with T = 0 or b ≥ 0; with b ≥ 1 | wire budget ‖a − b‖·ln q ≥ 0, sums b + V₁·ln m ≥ 0, product of 0 is 0; scalar 1 at 0 fails for b ≥ 1 | Checks true; definition agrees with `UpperPrice`, `HasMid` (UpperDefs.lean, lines 37–69) | none |
| 3.3 route | K = ℚ, #X = 1, w = 2, D = 2, p = 101, q = 100; t = 4 and t = 1; D = 0 | −4·4.6151 + 2·9.2103 = −0.040; −4.615 + 18.421 = +13.806; #X·q² ≤ 1 gives one entry, bound −(t/e)·ln p < 0 | lift of 0 costs ≤ 0 at t = max(wD, 1)·[K:ℚ] only | none (C03, N01 on the needs line and notation) |
| 3.3 exponent | K = ℚ(i), w = 2, D = 2, e = 2 at 2 | t = 8, t/e = 4 = wD | equality possible, never below | none |
| 5.4(b), (d) | d = (1, 2, 2) on three sites; d(a, b) = 2, t = 1/4 | constants 3, 3, 4; r(E_a∗) = (1 − t)·0 + t·2 = 1/2, r(E_∗b) = 3/2, sum 2 | agrees with `IsPrice.site_extend` (Tropical/Trajectory.lean, line 335: two retractions, bound (1 − t)·v∘g + t·v∘h) | none |
| 6.1 crossing | all 2⁸ side assignments of a cut pseudometric, t, u ∈ {0.3, 1, 2.5}, 19 values of δ; ℓ¹ and Euclidean on the square, t = 1, u = 2, δ = 0; the README's sweep | least slack 0 for cuts; ℓ¹: 6 against 5.236; Euclidean: 4.243 against 5.236; sweep least slack 0.2929 | cut prices satisfy the law, ℓ¹ on the square (a sum of two cuts, not a price: no sum constant, SpectralPointsOfPlacedTensors 4.1) fails it | none (C01 on the label) |
| 6.1 over every field | the identity E_X ⊗ E_Y = f + g∘rev | obtained from integer factors and cast (WireGeometry/Crossing.lean, line 70); `Fermion.asymptoticFactorizations` is over every field | generalisation supported | none |
| 6.2(b) | s = 0; E of finite dimension | p scaled to 0, d ≤ 0 so d = 0; `extend` under `[FiniteDimensional ℝ E]` | holds as stated | C01 (label) |
| 7.1 | R = 1, …, 6 | unknowns R² + (R² + 2R) − 1 = 3, 11, 23, 39, 59, 83; equations 3R² = 3, 12, 27, 48, 75, 108; the incidence graph on 2R² + 2R triangles is connected, so rank = vertices − 1; lines R² + R² + R(R+1)/2 + R(R−1)/2 = 3R² | Checks hold; statement is `Amplifier`, `IsRoute`, `Confusable` (Robust/AmplifierSpec.lean, lines 67–111) | none |
| 7.2 / 8.3(a) | Y = ⟨1⟩ | Z = 0 forced, v ≥ 1, \|1 − 2^(vn)·c\| ≥ 1 > 2^(−n) | agrees with `RobustPrice` (Robust/Spec.lean, lines 59–70) | none |
| 8.1 | nearness; scales; the rule | 1/4 + 1/4 = 1/2 < 1 ≤ \|1 − 2z\|; f = 10^5000, T = 4^u with u ≥ 2f: T^f = 2^(2uf) ≤ 2^(u²) < 2^T; negation ∃A, D ∀C, infinitely many w | agrees with `CrossingRule` (integer tables bounded by 2^(Cw), \|e\| ≤ Cw, u + v ≤ w, r ≤ 2^(w/D)), `Scale`, `Near`, `Host.Fast` (B(50), B(10^1200)), `Soup`, `SmallA` (10^1000 + 10^20, 10^1000 − 10^900, 10^950), `SmallB` (10^1000 − 10^899), `Compression`, `HasCompression`, `diagonal_impossible` | none |
| 8.2(c) | p ≥ 1; S of one point; P | \|1 − 2^P·g\| ≥ 1 > 2^(−P), so F_1 ≠ ∅ and δ ≤ cost; cost = 0 < δ impossible; P = cost − δ/2 ≥ δ/2 > 0 | route consistent with `budget` (injective p, P > 0), `delta_le`, `budget_tx` (Tropical/Block.lean) and `BlockObstruction` | none |
| 8.3(b) | θ = 1.5·10⁻⁶, g = d = 1; B = 100, h = g | 3·10⁻⁶ + 400·0.00122474 = 0.48990 ≤ 0.5; 2^(10⁸·n) | agrees with `Multiplicity.exists_sep` (Dual/Spec.lean, lines 77–91), whose bound w + h is for every tensor of the format | none |
| 9.0 height property | E = 4/3, k = 2; E = 1/2, k = 0 | 2^(−2)·E = 1/3, integral above 2, and 3·(1/3) = 1 with d = 3 odd; (1/2)·d never integral | "integral at every place above 2" is the library's `DyadicNormBound` (odd d) | none |
| 9.0 profiles, devices | ρ ≡ 0; wire under 2x + 3y; three corners | binary multiplicativity admits ρ ≡ 0, the library's product over the empty family does not, and step 2 of (a) derives ρ(1) = 1 from tightness; √13 = 3.606 ≤ 5; (1 + 1 + 1.414)/2 = 1.707 | agrees with `Profile` (Flat/Profile.lean, lines 37–50), `Conic`, `Outline`, `Device`, `Good`, `Square`, `Amplification` (Schanuel/Cube/Basic.lean, lines 27–108), clause by clause | none |
| 9.1 / 9.2(a) | a_τ = −α, b = 0, δ = γ; E = σ(T)^⊗n, k = 0 | Σ(a_τ + b) = −α·[K:ℚ] < 0; H(0) = −∞, 2⁰ ≤ 2⁰ | both conditions of 9.1 hold, contradiction | none |
| 9.2 Check (W-tensor) | ε ≤ 1/4 | ‖V‖ = 1.732, ‖U_ε − V‖ ≤ 2.732·ε, ‖U_ε‖ ≤ 2.415; telescoping kn·2.732·ε·2.42^(kn−1) ≤ kn·ε·4^(kn) | holds | none |
| 9.3(b) | unit square | V₁ = 2, d_Φ = d/2, 1.414 > 1 | follows from 9.1, 2.4(b), ArithmeticTensorPrices 9.3(b)–(d) | none |

## Verified sound

- Sampled sections, each opened at its locator: 1.1, 1.2, 1.3, 2.3, 2.4, 3.2, 3.3, 5.4, 6.1, 7.1, 8.1, 8.2, 8.3, 9.0, 9.3. 15 of 15 statements agree with the modules that state them; the one divergence is the locator of C04. No locator is flagged unverified by the author.
- Further sections read against the library because the earlier table had no computed row for them: 2.1 (`ArchOnly`, Height/ArchOnly.lean), 2.2 (`thermalize`, `tpUpper`, `relay_le`), 6.2 (`MetricResults`, `extend`).
- Locators of the sampled sections resolved to declarations: Joint/Split.lean (`real_between`); Tangent.lean (`exists_residue`), Residue.lean (`exists_reduction`); Descent.lean (`from_subfield`, `LocalProductFormula.global`); UpperDefs.lean, UpperRecovery.lean, UpperLift.lean; Tropical/Trajectory.lean (`Traj`, `Tx`, `ray`, `extend_strict`, `site_extend`, `Stable.compare`, `stable_ray`, `Basket.stable`), Tropical/Laws.lean (`distOf`, `logPrice`, `closed_distOf`, `insert`, `wireLaws`, `extend_plane`, `val_supply`, `val_tp`), Tropical/Separation.lean (`isCompact_price`, `extend_image`, `extend_move`), Tropical/Crossing.lean (`assemblyStepBlock`), Tropical/Block.lean (`budget_tx`); WireGeometry/Crossing.lean, Defs.lean, LogPrice.lean; Robust/AmplifierSpec.lean, Grid.lean; Diagonal/PatchCrossing.lean, Final.lean, Host.lean, Soup.lean, SoupFast.lean, Scale.lean, Near.lean, GrammarSpec.lean, PatchSpec.lean; Dual/Spec.lean; Flat/Profile.lean, Score/Sectors.lean, Cube/Basic.lean, ThermalPrice/Height.lean.
- The five bullets of the Summary were set beside 1.1–1.2, 2.1–2.4, 5.1–5.3, 6.1–6.2, 8.1, 8.4 and 9.1–9.3: each is a statement the layers make. The Conventions' remark on rates (larger rates follow from smaller) was checked: a decomposition at the larger rates is one at the smaller.
- None of the three files has a machine path, a gap, a pull-request number, TeX delimiters or a line number of a source. The plan file parses and its entries for 2.4, 3.3, 4.2 and 4.3 carry the repaired locators.
- Downstream use: 9.2(b), one geometric price over a number field with all predicates, 8 clauses: number field → Mathlib; geometric price → ArithmeticTensorPrices 8.5; obstruction at natural rates → Conventions with ArithmeticTensorPrices 11.1, from 9.2(a); height inequality → ArithmeticTensorPrices 11.1, from 2.1; bounds by UP_K and UP_ℂ → SpectralPointsOfPlacedTensors 6.1, from the API of 2.2; product formula at the identity → ArithmeticTensorPrices 12.1, from 2.2; placewise choice → 3.1; residue recovery → 3.3. Existence → 9.1 → 9.0 → 8.4 → 8.3 → 8.2 → 8.1.
- Downstream use: 8.1, failure of the two-error crossing rule, 4 clauses: X_w → SpectralPointsOfPlacedTensors 9.1; (Aw)-closeness → ArithmeticTensorPrices 3.1; terms of height C and load → ArithmeticTensorPrices 5.1; the proof → inputs (a)–(e), stated with locators.
- Downstream use: 9.3(b), a Euclidean price system over every field of characteristic 0, 4 clauses: price system → SpectralPointsOfPlacedTensors 5.1; wire pseudometric and shared-bit price → SpectralPointsOfPlacedTensors 4.1, 8.1; passage from a geometric price → ArithmeticTensorPrices 9.3(b)–(c); change of field → 2.4(b).
- This is a design: there is no Lean file, and this lane does not elaborate; the one-tactic probe and the `#check` comparison do not apply.

Source independence: 13 passages compared with 2 sources (OAI26lib module headers and docstrings beside the routes of 1.1, 2.2, 3.3, 6.2 and 8.2, the definitions of 3.2, 7.1, 8.1 (scales, soups, compression), 8.3(b) and 9.0 (square devices); ATG Lemma 5.2 beside 5.1), none shared, the longest common run being four words (step 4 of 6.2 beside the header of WireGeometry/Kirsz.lean, which it follows in outline); ACT, OAI26 and FritzVS2 are cited by number only; largest share OAI26lib, 34 of 35 locator statements; contents compared with the folder tree of OAI26lib: independent (Layers 1–4 draw on its folders ExtendedRiemannHypothesis/Price, ABC and Beal, Layers 5–8 on Transcendence/Tensor, Layer 9 on Transcendence/Schanuel, in an order the needs lines of 8.2, 8.3, 8.4 and 9.0 force and the library's own import order does not share).

Research link: Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI manuscripts of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ATG Lemma 5.2; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and those texts.

## Not verifiable

- The proofs of the inputs (a)–(e) of 8.1 and of the theorems behind 9.0(b)–(c), 8.4(b)–(d), steps 2–3 of 4.2 and the Separator, Phase and Patch modules: the statements were read, the proofs were not.
- The remaining definitions of 8.1 (derivability, fast soups, the patch rule, kits and cost gates) were compared with their modules by the earlier rounds; this round reread scales, hosts, soups, nearness, compression, the rule and the final assembly.
- WireGeometry/Realize.lean and Shared/SpectralBooks/Rigidity, which the proofs behind 6.2 import, are not among the texts read.
- Printed page numbers of ACT and OAI26 rest on the manifest's notes.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: every result rests on OAI26lib (machine-written, unrefereed Lean) and on OpenAI manuscripts of November and December 2026 (ATG, ACT, OAI26); FritzVS2 is a lead for 5.2 only. No refereed source states a headline.
- Scope: 8.1 rests on five library theorems with constants such as `10^5000`, whose proofs lie in modules of Transcendence/Tensor/Diagonal that no review has read.
- Licence: the manifest records OAI26lib as Apache-2.0 on the authors' repository; the definitions of 5.2, 8.1, 8.4 and 9.0 follow its structures field by field, and step 4 of 6.2 follows the outline of the header of WireGeometry/Kirsz.lean.
- Not tested: OAI26lib has the largest share of the locators; wording and arrangement were compared with the modules read, not with the proving modules of 8.1.
- Supplier status: ArithmeticTensorPrices is an open roadmap pull request outside the merge order; this Part II cannot be ported before it is placed there.
- Ownership: SpectralPointsOfPlacedTensors says an extension stating the wire laws and the tensor-free metric theorem "is a Part II of this roadmap"; this README owns them in Layer 6.
- Ownership: ArithmeticTensorPrices says "the crossing rule against modular prices on four sites" is treated here; this README states it for modular functionals and spectral points and leaves modular prices open (C02).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "806a4cb52c2679f57d275d1fee0e46fc465966b9", "job": "REV-DESIGN-ArithmeticTensorPricesPartII~6", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
