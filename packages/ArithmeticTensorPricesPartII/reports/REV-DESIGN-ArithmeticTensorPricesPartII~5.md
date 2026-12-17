<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36596#issuecomment-7796121265 -->
Review (claude) of 2f4244c

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources (OAI26lib docstrings and module headers beside the README's placewise choice, one-sided prices and recovery, the coefficient bound, the mean formula, the ultralimit of 2.4, trajectories and insertion, amplifiers, the robust bound, the multiplicity statement and dual-test prices; ATG Lemma 5.2 beside 5.1), none shared; ACT, OAI26 and FritzVS2 are cited by number only; largest share OAI26lib, 34 of 35 locator statements; contents compared with the folder tree of OAI26lib: independent (the library keeps the arithmetic implications in its last folders, the README puts them in Layers 1–4, which need nothing from Layers 5–8, and the order of Layers 5–9 is forced by the needs lines of 8.2, 8.3, 8.4 and 9.0).

**Research link:** Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI manuscripts of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ATG Lemma 5.2; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

**For the human reviewers:** this review raises 7 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Step 1 of the route of 3.3 asks for close samples at "the finitely many relevant tensors T ⊗ E_ab(q) of bounded size", and these tensors are neither finitely many nor bounded

   An implementer who follows the step (line 298) cannot reach (recover) as 3.3 defines it. The definition lets the wire vary with the prime: `a`, `b` range over every finite set `S` with `V₁(S) ≤ w`, and `q` over every integer with `#X·q² ≤ p^D`. For `D = 2` and `K = ℚ` this allows every `q ≤ p/√#X`, so across "every large prime" the tensors `T ⊗ E_ab(q)` form an infinite family of unbounded size. ArithmeticTensorPrices 12.3 gives, for one tensor `U`, a close sample at all but fewer than `[K:ℚ]·t·arch(U)/ε` places; it says nothing about which places are lost, and `arch(T ⊗ E_ab(q))` grows with `q`. So applied to a finite list of wires it proves (recover) only for `q` below a fixed bound, and applied to all of them it loses a set of primes that need not be finite. Step 3 repeats the idea ("keeps the lifts in the range where the sample is close").

   Closeness is needed at `T` alone. The sample `P` is a local price at `V₁`, so it is additive under `⊗` and gives the wire its exact value, `P(E_ab(q)) = ‖a − b‖·ln q` (ArithmeticTensorPrices 9.2(b), already in the needs line). Hence `P(T) ≥ H_e(T) − 1` gives `P(T ⊗ E_ab(q)) ≥ H_e(T) + ‖a − b‖·ln q − 1` for every `a`, `b` and `q` at once. The size condition `#X·q² ≤ p^D` has another role: it bounds the number of entries of a lift, so that a lift of the zero tensor, whose entries lie in the prime, costs at most `w·D·ln p` minus `t/e` times `ln p` and is negligible once `t ≥ max(wD, 1)·[K:ℚ]`. The library does exactly this: its closeness lemma takes one tensor (OAI26lib, ABC/Cost/UpperRecovery.lean, `eventually_close`, lines 52–55 of its text), the exponent is `max (w * D) 1` times the degree (`eventually_recovers`, lines 112–119), and the wire is split off by additivity and its forced value (ABC/Cost/UpperLift.lean, `exists_recovers`, line 233: `val_tmul`, `price_val_wire`). The module header says so in words: recovery on one fixed tensor, with a wire whose size varies with the residue characteristic.

   The smallest change, in step 1: "By ArithmeticTensorPrices 12.3 at the exponent `t = max(wD, 1)·[K:ℚ]` and a gap of one nat, all but finitely many finite places carry a sample `P` at (id, t, v) with `P(T) ≥ H_e(T) − 1`, at the one tensor `T`. The wires need no closeness: `P` is additive and `P(E_ab(q)) = ‖a − b‖·ln q` (ArithmeticTensorPrices 9.2(b))." And in step 3, replace the last sentence by: "The bound `#X·q² ≤ p^D` bounds the number of entries of a lift, so that a lift of 0 is negligible at this exponent." On the instance above (`D = 2`, `q` up to `p/√#X`) the step then holds for every `q`, since nothing is asked of the sample at the wire.

**Summary.** The design needs one more change. The finding, the four small corrections and the two format notes of the previous round are all repaired, and the repaired passages agree with the library modules and the supplier sections they cite. One finding is new, in a section of this round's sample whose route the earlier rounds had read only at the level of its statement: step 1 of the route of 3.3 asks for close samples at "finitely many" tensors `T ⊗ E_ab(q)`, which are neither finitely many nor bounded, so the step does not give (recover) for wires that grow with the prime (P2; the repair is one sentence, and it is what the library does). There are three small corrections and one format note, none blocking.

## C01 — The locator of 4.2 names Lift.lean and Core.lean, and the extension theorem is in Extend.lean

The locator (line 342) reads "Beal/Gauss/Lift.lean, Core.lean and ConstantTensors.lean", and the route detail (line 354) says that steps 2 and 3 "are theorems of Lift.lean and Core.lean". Lift.lean holds only the definitions (`Good`, with the coefficient bound, and `Extending`) and three one-line lemmas; Core.lean holds the structure `Core` of 4.3 and no theorem. The statement of 4.2 is `exists_extending`, with the private `extending`, `poly_upper`, `poly_lower` and `fraction_upper`, in Beal/Gauss/Extend.lean (lines 62–207 of its text), which the README never names. A reader sent to the two modules named finds no proof.

Write "Beal/Gauss/Lift.lean (Good, Extending) and Extend.lean (exists_extending)" in the locator, "steps 2 and 3 are theorems of Extend.lean" in the route detail, and the same in the entry for 4.2 of the plan file. The statement itself agrees with `Good.lower` and `Extending` clause by clause (row below).

## C02 — The locator of 2.4(a) names Global.lean, and the ultralimit theorem is in Descent.lean

The locator (line 205) gives "Price/Global.lean (Price.localProductFormula, ColdPrice.exists_pf) and Limit.lean, for (a)". Of these, `Price.localProductFormula` is the hypothesis of 2.4(a) derived from the height price (the content of 9.2), and `ColdPrice.exists_pf` is the composite. The implication 2.4(a) itself, from prices over the number fields in ℂ containing i to one price over an algebraic field, is `Price.LocalProductFormula.global` in Price/Descent.lean (line 310 of its text), with the limit of prices in Limit.lean (`price_limit`, `cold_limit`). Descent.lean is named in the README only for 2.3.

Write "Price/Descent.lean (Price.LocalProductFormula.global) and Limit.lean (price_limit, cold_limit); Global.lean (ColdPrice.exists_pf) combines it with 9.2", in the locator, in the route detail and in the plan entry.

## C03 — The Conventions and the References still describe ATG as cited for an analogue only

The repaired locator of 5.1 cites ATG Lemma 5.2 (p. 12) as stating the three statements of 5.1 themselves. The Conventions (line 39) still say that ATG, ACT and OAI26 "are cited only as analogues", and the References entry for ATG (line 1038) lists Theorem 8.1 alone, with "analogue only". Add "Lemma 5.2 (p. 12)" to the References entry and say in both places that Lemma 5.2 states 5.1, whose route is written here and does not rest on it. The source manifest already has the locator.

## N01 — Step 3 of 8.2 uses 8.2(b) on the set of endpoints of 𝒱, and (b) asks for at least two points

When all endpoints of 𝒱 coincide, cost(𝒱) = 0 and δ ≤ cost(𝒱) already contradicts δ > 0; otherwise the set has two points. One clause ("if the endpoints coincide, δ ≤ cost(𝒱) = 0 is the contradiction") closes the case.

## Repairs of the previous round

| previous | state | repaired passage |
|---|---|---|
| F01 (Ω of 4.3 not compact as defined) | repaired | 4.3, step 1: "Let Ω be the closure, in the product topology, of the set of these Gauss extensions for all such t. It is compact by the bounds of 2.4, which for t ≤ 1 keep each coordinate in a bounded interval independent of t … Each point of Ω is a local price on ℝ² over B, for an absolute value with value e^(−s) at X_(s,m), that satisfies the coefficient bound and is at most H on tensors over A with algebraic-integer entries". New Check "Ω in step 1 is a closure". The library's `cold` (OAI26lib, Beal/Gauss/MeanFormula.lean, line 173) takes its minimum in such a container |
| C01 (the word "disk") | repaired | 8.1, patch bullet: "The ports 0, 1, 2, 3 are read in this cyclic order at every vertex. A map is connected when the graph of its vertices and edges is. For distinct stubs s_1, …, s_k, a map is a disk with s_1, …, s_k on the boundary in this order when it satisfies the area identity … the converse is not claimed, and 'disk' in this section always means the area identity" |
| C02 (locator of 5.1) | repaired | "Locator: ATG Lemma 5.2 (p. 12), an unrefereed manuscript, states that ⪯₂ (there ⪯_M) is a semiring preorder, which contains these three statements; the route is written here in full and does not rest on it". The manifest entry for ATG has the locator and "5.1". The Conventions and References did not follow: C03 above |
| C03 (product formula at a tensor not over K) | repaired | 4.3, step 1: "let K′ ⊆ A be a number field containing i(K) and the entries of T. The product formula at the inclusion of K′, with s = {w} for a place w of K′ above v₀, gives a sample at (K′ ⊆ A, t, w), which is a sample at (i, t, v₀) as in step 2 of 2.3"; step 3 likewise, "keeping above each v one place of K′ as in step 3 of 2.3" |
| C04 (Y = 0 in step 4 of 5.1) | repaired | "If Y = 0, then X = 0: by ArithmeticTensorPrices 4.2, X ⪯₂ 0 bounds the flattening rank of X across a nonempty proper subset of J by that of 0, which is 0. Then every block with k ≥ 1 is 0 on both sides, and the block with k = 0 is X′^⊗n against Y′^⊗n … Symmetrically if Y′ = 0". The needs line of 5.1 and the Dependencies of Layer 5 list 4.2 |
| N01 (upper price of the zero tensor) | repaired | 8.3(b): "for every nonzero tensor T of the format of Y … a = 0 or UP_ℂ(σa) ≤ w − g, and b = 0 or UP_ℂ(σb) ≤ w + d"; 7.2: "UP_ℂ(D) ≤ (w + h)n or D = 0"; Conventions: "defined, as there, on nonzero tensors"; 2.2, 9.2 and step 4 of 8.4 say "nonzero" |
| N02 (0·(−∞) in the conic inequality) | repaired | 9.0: "with log₂ 0 = −∞ and 0·(−∞) = 0, so that the inequality holds trivially at T = 0" |

The repaired patterns were looked for in the rest of the text. An upper price taken at a tensor that may be zero: 9.0(a) writes "log₂ ρ ≤ UP_ℂ" and 9.2(a) "H ≤ UP_K" as inequalities of functions, which read on nonzero tensors by the Conventions; none further. A route step that names the wrong object or module: R01, C01 and C02 above are of that kind, in sections of this round's sample. A compactness claimed for a set that is not closed: step 2 of 4.3 and 5.4(c) take closures or closed conditions; 8.4(c) bounds every value through the format bound; none further.

## Supplier order

Output of the dependency check on the design:

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    note: supplier ArithmeticTensorPrices of ArithmeticTensorPricesPartII is not in the merge order; it must be inserted before ArithmeticTensorPricesPartII
    depcheck: 39 roadmaps, 138 edges, 0 problem(s)

No UPWARD and no CYCLE line. Inside the roadmap no section needs a later one (needs lines read again: Layers 1–4 need nothing from 5–8; 5.4 needs 5.1–5.3; 8.2 needs 5.2–5.4, 6.1, 6.2, 8.1; 8.3 needs 7.2, 8.2; 8.4 needs 5.2, 6.1, 6.2, 8.3; 9.0 needs 2.2, 6.2, 8.4; 9.1–9.3 follow). There is no supplier gap and no supplier addition; the plan file has 9 layers, six suppliers and an empty list of gaps.

ArithmeticTensorPrices and SpectralPointsOfPlacedTensors are open roadmap pull requests that add new folders and were read at their heads; the other suppliers are on main. Citations of the sections the repairs changed:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3, steps 1 and 3 | ArithmeticTensorPrices 12.1 | open head | yes | a sample is an absolute value u with u(ι(x)) = \|x\|_v^t and a local price P for u at the same width, P ≤ H on u-integral tensors; the product formula is stated for nonzero integral T over K |
| 4.3, step 1 | ArithmeticTensorPrices 2.2 | open head | yes | arch is independent of the field in the degree normalisation |
| 5.1, step 4 | ArithmeticTensorPrices 4.2 | open head | yes | "for all tensors X, Y on J with dyadic entries and X ⪯₂ Y, the flattening rank of X across A is at most that of Y"; zero tensors are not excluded |
| 5.1 | ArithmeticTensorPrices 4.1, 3.1 | open head | yes | ⪯₂ on tensors with dyadic entries, so a nonzero entry is 2^a·m with m an odd integer; P-close sums lose one unit of precision |
| Conventions, 2.2, 7.2, 8.3(b), 8.4(d), 9.2 | SpectralPointsOfPlacedTensors 6.1 | open head | yes | "all placed tensors are nonzero"; the upper price is defined there |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3; SpectralPointsOfPlacedTensors 9.1 | open heads | yes | unchanged by the repair; headings and statements present |
| 9.0 | ArithmeticTensorPrices 2.1–2.5, 8.1, 8.3–8.5; SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | open heads | yes | unchanged by the repair |
| 3.3 (R01) | ArithmeticTensorPrices 9.2(b), 12.3 | open head | yes | 9.2(b): F(E_ab(q)) = W({a, b})·log₂ q for every local price; 12.3: one tensor, fewer than [K:ℚ]·t·arch(T)/ε places lost |

Other suppliers, headings resolved again on main: CATZeroSpaces 1.1, 2.1, 6.2; AsymptoticSpectra 1.2, 3.1; SubspaceTheorem 0.1; GlobalNumberFields Layer 0 (a completed roadmap). All present as cited.

Library declarations opened at the pins: `exists_extension_of_le_sublinear` and `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`); `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`); `InnerProductSpace.ofNorm` (`Mathlib/Analysis/InnerProductSpace/OfNorm.lean`); `Ultrafilter` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`); `TauCeti.softMaximum` (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`); `TauCeti.CoordTensor.restrictLE` and `TauCeti.CoordTensor.tensorRank` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`); `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`); `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`); `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`). All exist in the files named.

## Duplication and ownership

By object, in the roadmaps on main and the open roadmap pull requests: no other text states a Kirszbraun-type extension, trajectory functionals, modular functionals, one-sided prices or a minimax lemma for means; dual-test prices and residue prices are named only in ArithmeticTensorPrices, as left to this roadmap. Gauss norms on polynomial rings occur in several roadmaps on adic spaces as points of adic spaces; 4.2 takes the absolute value from Mathlib and owns only the extension of a price, which nobody else states. ArithmeticTensorPrices 4.1 says that transitivity of ⪯₂ "is not stated here", so 5.1 has one owner. Nothing in the pinned Tau Ceti states a target of this roadmap.

Overlap check: read ArithmeticTensorPrices and SpectralPointsOfPlacedTensors (scope and ownership, at their open heads), AsymptoticSpectra and CATZeroSpaces (the cited sections), BilinearComplexityAndBorderRank, EuclideanSteinerRatio and PermutationRoutingAndRearrangeableNetworks (by search only: none speaks of placed tensors, prices or wires); nothing shared: the wire laws and the tensor-free metric theorem, which SpectralPointsOfPlacedTensors lists as owned by no roadmap, and transitivity, duality, residue prices, field change, the multiplicity obstruction and dual-test prices, which ArithmeticTensorPrices leaves to this roadmap, are owned here.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 residue price | diag(1, 3) at 3, a = 1, 1/2, 1/4; diag(1, 4); scalar 3 with j onto 𝔽₂ | log₂(4/3) = 0.4150, log₂(10/9) = 0.1520, log₂(82/81) = 0.0177; log₂ 2 = 1; −1.585/a → −∞ | holds; `exists_residue` (Price/Tangent.lean, lines 312–316) has ι, a surjective j, v(ι r) ≤ 1 and "v(ι r) < 1 iff j r = 0", as stated | none |
| 2.3(a) | ℚ ⊂ ℚ(i) above 5, 3, 2 | 1/2 + 1/2 = 1, 1, 1; with the best w above v, n_v·(P_w − H) ≥ Σ_(w\|v) n_w·(P_w − H) since the weights add to n_v | holds; `ProductFormulaAt.from_subfield` (Price/Descent.lean, lines 93–100) returns one sample above each v with av(j(i x)) = \|x\|_v^t | none |
| 2.3(b) | ρ : ℤ → 𝔽₃; O_K a field? | ker ρ = (3), u(r) = \|r\|₃ < 1 iff 3 \| r; O_K is never a field, so ker ρ ≠ 0 | holds; `exists_reduction` (Price/Residue.lean, lines 32–44) takes the place of ker ρ and one sample at t = 1 | none |
| 2.4(a) | A = ℚ̄; K = ℚ(√2), x = √3 | hypothesis over subfields of ℂ containing i (`Price.LocalProductFormula`, Price/ProductFormula.lean, lines 92–94); ι(K)(x) = ℚ(√2, √3) has finitely many places above v | statement agrees with `LocalProductFormula.global`; the locator names another module | C02 |
| 2.4(b) | A = ℚ(s), s transcendental | finitely generated subfields embed in ℂ; 0 ≤ H(σ_F T) ≤ V₁(S)·log₂ R_S(T); σ_F fixes ℚ | holds | none |
| 3.1 | ζ = 1, h = 16; one point, all Y_v = 0; T = 0 | e² = 7.389, #X ≤ 7; Σ n_v·a_v ≤ −8; 0 = Σ n_v·ln\|T_x\|_v ≤ −8 impossible; H_e(0) = −∞ | agrees with `Menu` (ABC/HeightPrice/Spec.lean, lines 28–37: 16 ≤ ζh, log #X ≤ ζh/8, mean ≤ −ζh/2, 10h, (width + 1)·300/ζ); `menu` assumes `ArchOnly H` (Menu.lean, line 91) | none |
| 3.3 statement | q = 1, a = b; D = 0, #X = 2; D = 1, #X = 4 | red(T) ⊗ ⟨1⟩; 2q² ≤ 1 for no q; 4 ≤ p for p ≥ 5 | agrees with `Recovers`, `Recovery` (ABC/Cost/UpperDefs.lean, lines 76–98) clause by clause | none |
| 3.3 route, step 1 | D = 2, K = ℚ, #X = 1 | q ranges over 1, …, p: unbounded in p; 12.3 loses fewer than t·arch(T ⊗ E_ab(q))/ε places for each q, with arch growing in q | the tensors are not finitely many; closeness at T and P(E_ab(q)) = ‖a − b‖·ln q suffice | R01 |
| 4.1 | Ω = {1, 2}, 𝒮 = {n·(1, −1)}; with (−1, −1); Ω = ∅; p(f) | point mass at 1 gives n ≥ 0; sup = −1 < 0; sup of 0 on ∅ is −∞; inf f ≤ p(f) ≤ sup f, so M(1) = 1 and M ≥ 0 on f ≥ 0; M(−c) ≤ sup(−c + c) = 0 | holds; `solve` (Beal/Mean/Solve.lean, lines 20–25) has the same four hypotheses | none |
| 4.2 | T = X^d·U; T = U + X·U′, N = 2 | P(T) = P(U) − d·w, so P(U) = P(T) + d·w: equality; P(U) ≤ P(T) + V₁(S)·ln 2 | agrees with `Good.lower` and `Extending` (Beal/Gauss/Lift.lean, lines 28–59: dense logarithms, agreement on A, injective evaluations); `exists_extending` assumes characteristic 0 and is in Extend.lean | C01 |
| 4.3 statement | one point, T over K, V finite | Σ_(v∈V) n_v·t·(−ln max\|T_x\|_v) ≤ (t/[K:ℚ])·Σ_σ ln Σ_x\|σ(T_x)\|, each left term ≥ 0 | the product formula; agrees with `Core` (Beal/Gauss/Core.lean, lines 38–55: `dom`, `hom`, `regular`, `pf` with the mean over σ) and `exists_core` (ConstantTensors.lean, lines 18–20: algebraically closed, characteristic 0, algebraic) | none |
| 4.3 route, step 1 (repaired) | A = ℚ̄, K = ℚ, v₀ = 2; T = √2 at one site | u(2) = 2^(−t) → 1; u(1/2) = 2^t ≤ 2 for t ≤ 1; K′ = ℚ(√2), loss ≤ t·arch_(K′)(√2)/n_w = 0.3466·t → 0; Z(T ⊗ T′) ⊆ Z(T) ∩ Z(T′) since the loss is additive and ≥ 0 | closure compact, P₀ in it, u₀ trivial on A | none |
| 5.1, step 4 (repaired) | Y = 0, X′ = Y′ = I₂; k < θn with y = 2^a·m | X = 0, blocks k ≥ 1 are 0 = 0, block k = 0 is I₂^⊗n; z·u·m^k − z ∈ z·2^N·ℤ ⊆ 2^(N − kb)·ℤ = 2^(cn)·ℤ | holds; entries are dyadic by ArithmeticTensorPrices 4.1, so m is an odd integer | none |
| 5.2(i), Check | ℕ with +, max; x = 3, y = 2; x = 2, y = 3 | tropical prices are λx, λ ≥ 0; 3 + c ≤ 2 + c for no c, λ = 1 gives 2 ≤ 3; 2mj ≤ 3mj + j | holds | none |
| 5.3(a) | counts in step 3; w = km + s | (k + 1)^m·2^(εm) ≤ 2^(km/(2D)); 2^s ≤ 2^k, and km/(2D) + k ≤ ⌊(km + s)/D⌋ for large m; cm ≥ 2Akm ≥ A(km + s) | holds | none |
| 5.3(b) | counts in step 2 | r·(log₂ K₀ + m·log₂(2(k + 1))) < r·km/(2D) + r·km/(2D) = kmr/D | holds; unit square 2.828 > 2, cut {1, 2} sums 2, 0, 2 | none |
| 5.4(b), (d) | d(a, b) = 1, d(a, c) = d(b, c) = 2; d = 2, t = 1/4 | constants 3, 3, 4; r(ray E_a∗(2)) = (1 − t)·0 + t·d(a, b) = 1/2 and (1 − t)·d(a, b) = 3/2, sum 2 = d(a, b) | holds; `IsPrice.site_extend` (Tropical/Trajectory.lean, lines 335–340) has two retractions and the bound (1 − t)·v∘g + t·v∘h; `Stable.compare` (lines 280–281); `Traj`, `Tx`, `Run`, `ExpBound`, `Raw.Bounded` agree with the trajectories of 5.2 | none |
| 7.1 | R = 1, …, 6; the incidence graph | unknowns 2R² + 2R − 1 = 3, 11, 23, 39, 59, 83; equations 3R² = 3, 12, 27, 48, 75, 108; with one equation "up minus down" per adjacent pair, the graph on R² + R² + 2R triangles is connected, so the rank is 2R² + 2R − 1 (for R = 1 a tree: 4 vertices, 3 edges, rank 3); R² + R² + R(R + 1)/2 + R(R − 1)/2 = 3R² | Checks hold; statement is `Amplifier`, `IsRoute`, `Confusable` (Robust/AmplifierSpec.lean, lines 67–117: #U = R·#H, scale 1/R, price (cost − w + ε)·#H, support, separation) | none |
| 7.2 (repaired) | Y = ⟨1⟩, Z = D = 0; u = v = 1, q = 2, ℓ = 1, n = 2, 1 | \|1 − 0\| = 1 > 2^(−n); (8 − 0.3607)/4 = 1.910 against 1; (2 − 0.7213)/2 = 0.639 against 1 | agrees with `RobustPrice` (Robust/Spec.lean, lines 59–70), whose bound on D admits D = 0 | none |
| 8.1, disk (repaired) | one vertex with four stubs, boundary in port order and with ports 1, 2 swapped, u = (1,0), (0,1), (−1,0), (0,−1); a planar map with face potentials | twice the areas 2 and 2; 2 and 0; each inner edge gives two opposite cross products, so only the boundary polygon remains; Σ u(s_i) = 0 closes it | the identity holds for maps drawn in a disk and tells boundary orders apart | none |
| 8.2(c), step 3 | all endpoints of 𝒱 at one point; p = 1, \|H\| = 1 | cost = 0 < δ against δ ≤ cost; v(W) ≤ P since v(ray E_ab(2)) = ‖a − b‖ = P·weight | route right; `budget_tx`, `delta_le` (Tropical/Block.lean, lines 70–73, 177), `IsPrice.extend_plane` (Tropical/Laws.lean, lines 405–409), `BlockObstruction` (Robust/BlockSpec.lean, lines 61–63) | N01 |
| 8.3(b) | θ = 1.5·10⁻⁶, g = d = 1; B = 100, h = g | 3·10⁻⁶ + 400·0.00122474 = 0.48990 ≤ 0.5; 2^(10⁸·n) | agrees with `Multiplicity.exists_sep` (Dual/Spec.lean, lines 77–91: 100 ≤ B, #I ≤ 2^B, 0 < g ≤ d, 1 ≤ d ≤ h, θ ≤ 1/2, 2dθ + 400√θ ≤ g/2, bound 2^(10⁶·B·h/g·n)) | none |
| 8.4 definitions | ℚ, c = 0; ℝ; x = 0 in the transaction law | 0-short elements −1, 0, 1; 1/2 never short; every real short; p(0) = 0 ≤ p(y) | agree with `Tests`, `Words`, `Packets`, `AsymptoticSpan`, `AsymptoticOrder`, `Live`, `IsPrice` (Schanuel/TensorPrice/Basic.lean, lines 34–82) | none |
| 8.4(d) | rectangle 3 by 4 | 10, 8, 6; V₁ = 7; 8n + 7n/8 = 8.875n ≤ 9n; 22·18 = 396 < 400·1 | holds | none |
| 9.0 conic (repaired) | T = 0; ρ ≡ 0; tight ρ, x, y unit steps, a = 2, b = 3 | −∞ ≤ anything; −∞ ≤ −∞; ‖(2, 3)‖ = 3.606 ≤ 5; at a = b = 0, F ≤ 0 with all legs at one point, as a geometric price has | consistent | none |
| 9.2(a), step 2 | a_τ = −α, b = 0, δ = γ | Σ(a_τ + b) = −α·[K:ℚ] < 0; E = σ(T)^⊗n, k = 0 | the failure "for every n ≥ 0" of ArithmeticTensorPrices 11.1 gives both conditions of 9.1 | none |
| 9.3(b) | unit square | V₁ = 2, d_Φ = d/2, √2 = 1.414 > 1 | follows from 9.1, 2.4(b) and ArithmeticTensorPrices 9.3(b)–(d) | none |

## Verified sound

- Sampled targets, each opened at its locator: 1.3, 2.3, 2.4, 3.1, 3.3, 4.1, 4.2, 4.3, 5.1, 5.3, 5.4, 7.1, 8.2, 8.3, 8.4. 15 of 15 statements agree with the library modules that state them. The divergences are a route step (R01, in 3.3) and two locators (C01 in 4.2, C02 in 2.4). No locator is flagged unverified by the author.
- Passages the repairs changed, read against the library and the suppliers: step 1 and step 3 of 4.3 with its new Check, the patch bullet of 8.1, the locator and step 4 of 5.1, the Conventions on the upper price, 2.2, 7.2, 8.3(b), step 4 of 8.4, 9.0 and 9.2. 12 of 12 correct.
- Manuscript locators read at their places: ATG Lemma 5.2 (p. 12; ATG line 587) and Theorem 8.1 (p. 27; ATG line 1312); ACT Theorem A.1 (p. 6; ACT line 283) and Lemma A.6 (p. 12; ACT line 588); OAI26 Theorems 1.1 (p. 2; OAI26 line 49) and 1.2 (p. 3; OAI26 line 134), Theorems 3.1 and 4.3 announced on pp. 3–4 (OAI26 lines 139, 144); FritzVS2 Theorem 2.4 (p. 10; FritzVS2 line 385).
- The Summary's five bullets were set beside 1.1–1.2, 2.1–2.4, 5.1–5.3, 6.1–6.2, 8.1, 8.4 and 9.1–9.3: each is a statement the layers make, with the same hypotheses.
- None of the three files has a machine path, a gap, a pull-request number, TeX delimiters or a line number of a source.
- Downstream use: 9.2(b), one geometric price over a number field with all predicates, 8 clauses: number field → Mathlib; geometric price → ArithmeticTensorPrices 8.5; obstruction at natural rates → Conventions with ArithmeticTensorPrices 11.1, from 9.2(a); height inequality → ArithmeticTensorPrices 11.1, from 2.1; bounds by UP_K and UP_ℂ → SpectralPointsOfPlacedTensors 6.1, from the API of 2.2; product formula at the identity → ArithmeticTensorPrices 12.1, from 2.2; placewise choice → 3.1; residue recovery → 3.3 (its statement; the route is R01). Existence → 9.1 → 9.0 → 8.4 → 8.3 → 8.2 → 8.1.
- Downstream use: 8.1, failure of the two-error crossing rule, 4 clauses: X_w → SpectralPointsOfPlacedTensors 9.1; (Aw)-closeness → ArithmeticTensorPrices 3.1; terms of height C and load → ArithmeticTensorPrices 5.1; the proof → inputs (a)–(e), stated with locators.
- Downstream use: 9.3(b), a Euclidean price system over every field of characteristic 0, 4 clauses: price system → SpectralPointsOfPlacedTensors 5.1; wire pseudometric and shared-bit price → SpectralPointsOfPlacedTensors 4.1, 8.1; passage from a geometric price → ArithmeticTensorPrices 9.3(b)–(c); change of field → 2.4(b).
- This is a design: there is no Lean file, and this lane does not elaborate; the one-tactic probe and the `#check` comparison do not apply.

Source independence: 11 passages compared with 2 sources (OAI26lib docstrings and module headers beside the README's placewise choice, one-sided prices and recovery, the coefficient bound, the mean formula, the ultralimit of 2.4, trajectories and insertion, amplifiers, the robust bound, the multiplicity statement and dual-test prices; ATG Lemma 5.2 beside 5.1), none shared; ACT, OAI26 and FritzVS2 are cited by number only; largest share OAI26lib, 34 of 35 locator statements; contents compared with the folder tree of OAI26lib: independent (the library keeps the arithmetic implications in its last folders, the README puts them in Layers 1–4, which need nothing from Layers 5–8, and the order of Layers 5–9 is forced by the needs lines of 8.2, 8.3, 8.4 and 9.0).

Research link: Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI manuscripts of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ATG Lemma 5.2; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

## Not verifiable

- The definitions behind three hypotheses of the library's `Menu` (that the rates are almost all zero, their weighted mean, and the archimedean entry bound): the module that defines them (Transcendence/Arith/Gauge) is not among the texts read, so 3.1 was compared with the hypotheses as written in ABC/HeightPrice/Spec.lean and by their names.
- The proofs of the inputs (a)–(e) of 8.1 and of the theorems behind steps 3–8 of 9.0, 8.4(b)–(d), steps 2 and 3 of 4.2 and steps 2 and 4 of 4.3: the statements were read, the proofs were not.
- Printed page numbers of ACT and OAI26 rest on the manifest's notes and on the position of the theorems in the texts.

## Source issues

- none

## For the human reviewers

- Scope: every result rests on OAI26lib (machine-written, unrefereed Lean) and on OpenAI manuscripts of November and December 2026 (ATG, ACT, OAI26); FritzVS2 is a lead for 5.2 only. No refereed source states a headline.
- Scope: 8.1 rests on five library theorems with constants such as `10^5000`, whose proofs lie in modules of Transcendence/Tensor/Diagonal that no review has read.
- Licence: the manifest records OAI26lib as Apache-2.0 on the authors' repository; the definitions of 5.2, 8.1, 8.4 and 9.0 follow its structures field by field.
- Not tested: OAI26lib has the largest share of the locators; wording and arrangement were compared with the modules read, not with the proving modules of 8.1.
- Supplier status: ArithmeticTensorPrices is an open roadmap pull request outside the merge order; this Part II cannot be ported before it is placed there.
- Ownership: ArithmeticTensorPrices (Scope) says tree decompositions and point counts of adelic balls are "treated in ArithmeticTensorPricesPartII"; this README declines both and lists them as owned by no roadmap.
- Ownership: SpectralPointsOfPlacedTensors says an extension stating the wire laws and the tensor-free metric theorem "is a Part II of this roadmap"; this README owns them in Layer 6.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2f4244c7e3fbd9874b166e3098646d2f18d9bc44", "job": "REV-DESIGN-ArithmeticTensorPricesPartII~5", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
