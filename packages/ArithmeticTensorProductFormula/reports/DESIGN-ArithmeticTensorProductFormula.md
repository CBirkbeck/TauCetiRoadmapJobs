# DESIGN-ArithmeticTensorProductFormula

**Result.** The design is in three files:
- `packages/ArithmeticTensorProductFormula/design/README.md`;
- `packages/ArithmeticTensorProductFormula/design/plan.json`, which states the same plan as data;
- `packages/ArithmeticTensorProductFormula/sources.toml`, the manifest, revised.

Both gates exit 0 with no findings (§10). No notion is moved down from a later roadmap, and the plan has no gaps. The five general clauses A1–A5 of target.md are this roadmap's own clauses, each placed in the section of its first use.

## 1. What the design covers

The design is Part I of the ten-part family of target.md (G0). It restates the library behind the tensor chapter of OAI26RHE, which is the OAI26lib folders HeckeWeil/T and HeckeWeil/Prism with their imports from ExtendedRiemannHypothesis/Price and Transcendence. Each layer is named by its mathematics. Layer k is the filed §k, so the section numbers that the nine sibling targets cite keep their meaning (TARGET report §6, "Consumers"). Section k.n states the filed clauses of §k under their filed letters.

| Layer | Sections | Content |
|---|---|---|
| 1 the Gaussian width | 1.1–1.4 | w = √(2π)·(Gaussian mean width), the Gaussian formula of W, the laws of w, w on Site with constant 4 |
| 2 tariffs and prices | 2.1–2.5 | tariffs (c_C = λ/2 when the flag is on), layouts, prices at any (S, W), and the dictionaries to local and archimedean local prices |
| 3 views, scores and scored prices | 3.1–3.3 | views, boxes, expansions, scored prices, scored norms, tolls |
| 4 rules of scored prices | 4.1–4.6 | rules (a)–(l) and the limit (m) by Fekete's lemma |
| 5 generators, the volume per row and laws | 5.1–5.4 | generators, tagged sums, hub prices, v = lim(hub° − (J + c_C)·ln|R|), laws and good laws, unit_C |
| 6 comparison of generators | 6.1–6.2 | tests, obtainability, rules (1)–(5) |
| 7 volume rules | 7.1–7.5 | (a)–(l), the soft-maximum clause (m), the tagged sums (k) |
| 8 fees | 8.1–8.2 | fees of products, wires and concatenations; fees of partitions |
| 9 the Bose measure | 9.1–9.5 | β, β_q, B_q, Z_q, lenses and spectra, the invariant-measure formula, hinge and homogeneous integrals |
| 10 features and their prices | 10.1–10.4 | features, matching, routes, the laws of P̂, GHZ features and multiplexed sums |
| 11 test profiles, taps, masks and reads | 11.1–11.7 | test profiles, taps, masks, packets, banks, muting, reads, root extraction, the Bose excess, hinge uniqueness, and the rules of reads and packets |
| 12 the limit of the Bose density | 12.1 | the weighted bound 32e²·7!/(2π) ≈ 189666.05 |
| 13 the two-wire estimate | 13.1 | the switch and its volume per row, with the explicit constant C ≈ 2383470.95 |

**Counts.**
- 49 targets: 19 definitions and 30 theorems.
- 10 theorems are T1 (route complete here): 1.2, 1.3, 1.4, 2.4, 2.5, 4.6, 7.4, 9.2, 11.5 and 12.1.
- 20 are T2 (exact statement, with the library's route named in order and a "Route detail" line): 4.1–4.5, 6.2, 7.1–7.3, 7.5, 8.1, 8.2, 9.3–9.5, 10.3, 10.4, 11.6, 11.7 and 13.1.
- plan.json carries 86 tests.
- The README Summary has 448 words.

**Target decisions applied.**
- G1: prices are defined at any set of sites S and width function W (2.3), and so are scored prices and features. Two clauses alone need more:
  - the joint-convexity and translation clauses of 4.4(h) need a nonarchimedean C and a real normed space with W({x, y}) = ‖x − y‖;
  - 4.5(l) needs an exact price on E.

  Statements (1)–(3) of Layer 10 are general, and (4) is on Site.
- G2: Site = ℝ × ℝ² from Layer 5 on.
- G3: w = √(2π)·(Gaussian width), with constant 4 in 1.4(b). Section 1.4 records why 4 is optimal.
- G4: layouts are the placed tensors of SpectralPointsOfPlacedTensors §1.3, with views beside them (2.2, 3.1).
- G5: 13.1 keeps the library's bound. Proposition 3.154 appears only under "The manuscript states", and the README lists the three ways the library's bound is weaker. 4.6(m) is added with status T1.
- G6: A1 = 1.2(c), A2 = 7.4(m), A3 = 2.5(e), A4 = 9.2(i) and A5 = 11.5(6). All five are this roadmap's own clauses (§5).
- G7: RadonTransform is not named. The slice computations use polar coordinates (`MeasureTheory.integral_fun_norm_addHaar`).
- G8: the unit is nats, with bits only through the conversion of the Conventions.
- G9: "Other copies" of the Bose measure is left to Part II (9.1, last paragraph).
- G10: the "full" tariffs are kept. The junk values of `Filter.limUnder` and of the tsum at Z_0(0) appear only as remarks (Conventions, 5.3, 9.5).

## 2. What was read

- **The filing**, issue #40657, read whole. It is the source of the section numbering and of the reading record that the T2 "Route detail" lines carry forward.
- **target.md and the TARGET report.** G0–G10 are applied as decisions. Every supplier and name either was checked here or is reported in §8.
- **Roadmaps in or near the area, read for form and content:**
  - PressureLawsAndTaggedPackets (design README, plan.json and sources.toml, as the form reference);
  - ArithmeticTensorPrices §§8.1–9.3 on main;
  - ArithmeticTensorPricesPartII §§1.1–1.2 and Scope at its open head;
  - SpectralPointsOfPlacedTensors §§1.3 and 8.1 at its open head;
  - GaussianModelsFromPlanarPricesPartII at its open head, for overlap (§9).
- **OAI26lib at commit 25d68c0.** 78 files were read through the sources service: HeckeWeil/T/{Defs, Generator, Compare, Sum, System, WidthAPI, ScoreAPI, GetsAPI, FeeAPI, VolAPI, Scored, Comparison, Volume, Volume/Partition, Width/Hub, Width/Basic}, HeckeWeil/T/Score/{Base, Direct, Reindex, Margin, Product, Flux, Map, Joint, Continuous, Transfer, Symmetry, Power}, HeckeWeil/T/Core/{Direct, Fold, Words, Marginal, Tag, Shift, Shared, Continuous, Move, Compact, Project, Times, View, Book, Local}, HeckeWeil/T/Norm/{Toll, Kron, Op, Scalar, Mixed, Mass}, HeckeWeil/T/Basic/{Score, Norm}, HeckeWeil/Prism/{Therm, Kernel, KernelAPI, Feature, FeatureAPI, Mask, MaskAPI, Bell, Ghz, Mux, Sensor, Wire, PL/Pair, Root/Unique, Pupil/Kernel, Pupil/Spin, Sale/Proof, Mask/Proof, Wire/Radial, Wire/Equation, Wire/Conclusion}, ExtendedRiemannHypothesis/Price/{Defs, View/Defs, View/Expansion}, Transcendence/Tensor/Layout.lean and Transcendence/TensorRate/Width.lean. The manifest's locator names their folders, and its version_note says only that they were read at that commit as text. Among them:
  - the API classes WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, FeatureAPI, MaskAPI and WireAPI;
  - the instances Width/Hub, Scored, Comparison, Volume, Volume/Partition, Pupil/Kernel, Sale/Proof, Mask/Proof and Wire/Conclusion;
  - most files of the folders Score, Core and Norm;
  - Pupil/Spin, Root/Unique, Wire/Radial, Wire/Equation;
  - ExtendedRiemannHypothesis/Price/{Defs, View/Defs, View/Expansion}, Transcendence/Tensor/Layout.lean and Transcendence/TensorRate/Width.lean.

  Each instance named in the README is given by a term without sorry. Those of Width/Hub, Scored, Comparison, Volume, Volume/Partition, Pupil/Kernel and Wire/Conclusion take no class arguments. Sale/Proof takes only [WidthRules] [Price.ScoreRules], and Mask/Proof takes those and [SaleAPI] [KernelAPI]. Whether lemmas deeper down use sorry was not checked.
- **OAI26RHE.** Each printed locator in the README and the manifest was checked against the worker's extraction, using the running heads and the page markers:

  | Locator | Witness | Printed page |
  |---|---|---|
  | Definition 3.4 | OAI26RHE line 5730 | 114 |
  | Theorem 3.5 | OAI26RHE line 5738 | 114 |
  | Theorem 3.27 | OAI26RHE line 6342 | 125 |
  | Definition 3.55 | OAI26RHE line 9086 | 177 |
  | Definition 3.56 | OAI26RHE line 9102 | 177 |
  | Definition 3.57 | OAI26RHE line 9169 | 178 |
  | Definition 3.60 | OAI26RHE line 9332 | 181 |
  | Definition 3.61 | OAI26RHE line 9342 | 182 |
  | "Mask comparison" | OAI26RHE line 9356 | 182 |
  | Section 3.10 | OAI26RHE line 15368 | 301 |
  | Definition 3.149 | OAI26RHE line 15400 | 302 |
  | Lemma 3.150 | OAI26RHE line 15415 | 302 |
  | Definition 3.151 | OAI26RHE line 15491 | 304 |
  | Lemma 3.152 | OAI26RHE line 15506 | 304 |
  | (3.26) | OAI26RHE line 15514 | 304 |
  | Section 3.11 | OAI26RHE line 15566 | 305 |
  | Definition 3.153 | OAI26RHE line 15569 | 305 |
  | Proposition 3.154 | OAI26RHE line 15586 | 305 |

  The README's description of Proposition 3.154 was checked against its text:
  - the trivial valuation (OAI26RHE line 15371);
  - d rows at (J, 0) and destinations (0, y₁), (0, y₂);
  - an absolute constant, and the claim that the order in w is sharp uniformly in d (OAI26RHE lines 15586–15589).

  Definition 3.4's normalisation (√(2π) times the expected support function, half the perimeter in the plane) is the one used in 1.1 (G3).
- **Library names.** Every backticked Mathlib and Tau Ceti name was checked at the pins: Mathlib 9a422c5 and Tau Ceti f98bd9c.
  - `MeasureTheory.Measure.ext_of_charFun` needs a complete, second-countable space and finite measures, which is how 11.5 uses it.
  - `isLUB_hasSum` is the additive form of `isLUB_hasProd`.
  - Tau Ceti `TauCeti.softMaximum` is the log partition function at inverse temperature β.

## 3. Adversarial pass

Each statement was tested on its degenerate cases, on an instance where it is sharp, and against the hypothesis whose removal should break it. Every value below was recomputed for this report: the README's Checks, plus the closed forms and numerics recomputed in the scratch tools (a_n, β, the soft maxima, and the constants of 12.1 and 13.1).

| Section | Instances tried | Computed values | Outcome |
|---|---|---|---|
| 1.1 w | S = {0, e}, ‖e‖ = 1; singletons; ∅ | unscaled 1/√(2π) ≈ 0.398942, so w = 1 = ‖e‖; w({x}) = 0; w(∅) = 0 | normalisation √(2π) confirmed against Definition 3.4 |
| 1.2 Gaussian formula (A1) | chi means in d = 1, 2, 3; S = {0, e} ⊆ ℝ³; right triangle with legs 1 and J | √(2π)·(chi mean) = 2, π ≈ 3.141593, 4 = d·κ_d/κ_(d−1); ∫ h_S dσ = 1/4, so c₃/4 = 1 = W(S); the mean-width normalisation 2·∫ h_S dσ gives 1/2; W = 10.524938 at J = 10, W − J → 1/2 | holds; the factor c_d, not 2, is the right one |
| 1.3 laws of w | triangle (0, 0), (3, 0), (0, 4); {x, −x} | w = 6 ≤ sum bound 7; w({x, −x}) = 2‖x‖, with equality | holds; the sum bound is sharp |
| 1.4 w on Site | far hub, legs J and 1; finite sets filling the sphere of radius R | w = J + 1/2 + o(1); w → 4R | holds; the constant 4 cannot be lowered (the filing's 10 is replaced by 4, G3) |
| 2.1 tariffs | ℂ with the modulus, one site, T = e₁ + e₂; trivial absolute value | law (5): p + c_C·ln 2; the Hadamard unitary with laws (4), (3): p + λ·ln √2 ≈ p + 0.346574·λ; ‖A‖_op = 1 for A ≠ 0 | c_C = λ/2 is forced, and c_C = 0 leaves no price |
| 2.2 layouts | {00, 01, 10} at sites a, b; atoms | separated, but (1, 1) not realised, so not a layout; adding 11 gives the dense layout; supp atom_a(X) = {a} iff \|X\| ≥ 2 | gluing is a real condition |
| 2.3 prices | entry size at width 0; cut price on {a, b}; wire on q letters; the Euclidean wire | entry size: the diagonal Σ_(j<q) ⊗ e_j has value 0, while law (5) asks for W(u)·ln q; cut price: wire = g·ln q = W_A({a, b})·ln q, equality in law (6); Euclidean wire = ‖a − b‖·ln q > 0 | holds; the entry size is a price only where W vanishes on pairs, and neither example is a Euclidean price on E ≠ 0 |
| 2.4 nonarchimedean dictionary | entry size divided by ln 2; \|·\|₃ with A = 3·diag(1, 3); covector (1, 1) for the usual absolute value | entry size of ArithmeticTensorPrices §8.3 for \|·\|^λ; ‖A‖_op = 1/3; max-norm operator norm 2 | holds; the ultrametric inequality is needed |
| 2.5 archimedean dictionary (A3) | ℓ² size, T = (3, 4) as the block family (3, 0), (0, 4) | soft_(λ/2)(λ·ln 3, λ·ln 4) = λ·ln 5 = λ·ln‖T‖₂; at width 0, λ·ln 4 | holds exactly at width λ/2 |
| 3.1 views | {00, 01, 10}; push-forward of {0, 1}² along a, b ↦ c; copies_∅ | not a layout; f_*V = atom_c({0, 1}²); copies_∅ separates only sets of size ≤ 1 | definitions behave as claimed |
| 3.2 scores, boxes | boxes {00, 01} and {01, 10}; x₁ + x₂ and x₁·x₂ on {0, 1}² | {00, 01} is a box and {01, 10} is not; second difference of x₁·x₂ is 1 ≠ 0 | as claimed |
| 3.3 scored price | entry size; cold tariff, X = {1, 2}, s = (0, 3), T = (1, 1) and (1, 0) | P = max_(T_x≠0)(λ·ln\|T_x\| + s(x)): 3 and 0; the scored norm gives the same value | as claimed |
| 4.1 (a)–(c) | atom at the cold tariff; ℓ² size at s = 0 | 3; λ·ln 5, not λ·ln 4 | holds; atoms see the soft maximum, not the maximum |
| 4.2 (d)–(e) | face w = (0, 1); shift c = 2 | 0 ≤ 3; 5 = 3 + 2 | holds |
| 4.3 (f) copies | cut price, g = 1, cold tariff, X = {1, 2}, s = 0, T = (1, 1); nonarchimedean C | soft_1(0, 0) = ln 2 ≈ 0.693147 = ln(flattening rank 2); extra term \|u\|·c_C·ln m = 0 | holds |
| 4.4 (g)–(h) | wire on q letters, relocated, at a cut price; cut price across {p₁ < 0} translated by (2, 0) | relocation cost ln q = W_A({a, b})·ln q (equality in (g)); the wire value drops from ln 2 to 0 under translation | holds; the hypothesis W({x, y}) = ‖x − y‖ is needed for translation. The first draft's translation route (boundedness after relocation) was false and was replaced by the route of ArithmeticTensorPricesPartII §1.2(a) |
| 4.5 (i)–(l) | (l) at a = 0; (i) at the entry size | 0 = 0·H; P = charge‖T‖_(C,s), independent of V | holds; (i) also follows from (g) and 4.1(b) at every (S, W) |
| 4.6 (m) limit | cut price, copies_u on X = {1, 2}, s = (0, 1), T = (1, 1); the entry size | a_n = max_k (ln C(n, k) + k): a₁ = 1, a₂ = 2, a₃ ≈ 3.098612, a₁₀/10 ≈ 1.180666, a₁₀₀/100 ≈ 1.289130, a₁₀₀₀/1000 ≈ 1.309702, increasing to ln(1 + e) ≈ 1.313262; entry size: a_n/n constant | holds; the supremum is a strict limit in the first case, and superadditivity shows in a₃ ≥ a₁ + a₂ = 3 |
| 5.1 generators | wire_a; g ⊗ h | wire_a is full; Kronecker products of full-row-rank matrices have full row rank | as claimed |
| 5.2 tagged sums | Σ_∅ of two one-row copies of wire_0 | isomorphic to wire_0 on two rows | as claimed |
| 5.3 hub price, volume | identity wire, J = 100, r‖a‖ = 1, \|R\| = 2; subtracting J·ln\|R\| alone | hub = (√(J² + r²‖a‖²) + c_C)·ln\|R\|, difference before the limit (√(10001) − 100)·ln 2 ≈ 0.003466, v = 0; the alternative leaves (λ/2)·ln\|R\| ≠ 0 | the normalisation (J + c_C) is the right one |
| 5.4 laws, tilings | unit_C(1, {(1, 0)}); generators with layout views | unit_C = 1 + 3c_C (1 when nonarchimedean); tiled by 1 iff the score is constant | as claimed |
| 6.1 tests | A = B = 0 | the test is −∞ and the inequality holds | degenerate case only; the definitions are used non-vacuously in 6.2 |
| 6.2 rules (1)–(5) | rescoring by ≤ c; one summand in (4) | agrees with 4.2(e); cost 2u₀·ln\|I\| = 0 | holds |
| 7.1 (a)–(c) | identity wire; 3-adic tariff, λ = 1, A = diag(1, 3) | v(wire_a) = 0; t(A·wire_0) = −ln 3 ≈ −1.098612 | holds |
| 7.2 (d)–(f) | \|I\| = 1 | bound 0, statement t(g) = t(g) | holds |
| 7.3 (g)–(j), (l) | (j) at the identity wire, nonarchimedean and with the flag on | 0 ≤ 0; λ·ln √\|R\| − (λ/2)·ln\|R\| = 0 | holds with equality in both |
| 7.4 (m) soft maxima (A2) | q = (1/2, 1/2), c = (0, 2); the same without weights; c_i = −i, w = 1 | 1.005000 at w = 100 and 1.000500 at w = 1000, tending to 1 = Σ q_i·c_i; without weights, w·ln(1 + e^(2/w)) ≥ w·ln 2 → ∞; countable: v ≈ 1.581977, w·ln v ≈ 0.458675, and the subfamily {0, …, 9} gives ≈ 0.458630 | holds; the weights are needed |
| 7.5 (k) tagged sums | one summand; two one-row wires with s₀ = {a} | correction 0; correction \|r\|·‖a‖·ln 2, computed both from the formula and directly from the hub price at width J + \|r\|·‖a‖/2 + c_C; bound 2(\|r\|·‖a‖ + 3c_C)·ln 2 dominates | holds |
| 8.1 fees (1)–(2) | wire_0 at φ = 0, \|R\| = d | fee = (J + c_C)·ln d, the hub price of 5.3 | holds |
| 8.2 fees (3) | \|I\| = 1 | error term 0; (3) reduces to 7.1(a) | holds |
| 9.1 Bose density | β(1) in two forms; r → 0; β_2(0.01); Z_0(1), Z_3(0) | 0.317084 both ways; β = 1/(πr⁴) − 1/(240π) + O(r²); β_2(0.01) ≈ 0.019894 against (q⁴ − 1)/(240π) = 15/(240π) ≈ 0.019894; Z_0(1) ≈ 1.581977, Z_3(0) = 3 | as claimed |
| 9.2 invariant measures (A4) | γ in ℝ³ with f = ⟨e, x⟩⁺; a point mass at e; δ₁ + δ₋₁ in d = 1 | 0.398942 = 1.595769/4; point mass: 1 against 1/4; d = 1: 1 = 2·(1/2) | holds; invariance is needed |
| 9.3 (a)–(d) | β(1) against β*(1); q = 1 | 0.317084 ≤ 1/π ≈ 0.318310; B_1 = 0 and (c) reads F_(0,1) = B_0 | holds |
| 9.4 (e) lenses | q = s = 0; q = 0, s = 1 | lens mass 1/τ², computed two ways; v_0(1) = 1/(4·sinh²(1/2)) ≈ 0.920674 | holds |
| 9.5 (f)–(h) | projection to a line at a = 1; ∫ ‖x‖ dB_2; a = 0 at q = 0 | both sides ≈ 0.458675; 4·ln 2 ≈ 2.772589; ∫ ⟨e, x⟩⁺ dB_0 = ∞ since β(r)·r³ ~ 1/(πr) | holds; a > 0 is needed at q = 0, and the tsum's Z_0(0) = 0 is a junk value (remark only, G10) |
| 10.1 features | P̂(pure 1); finite word sets | 0; the supremum is attained at B = X | as claimed |
| 10.2 matching, routes | identity maps and the identity route with c = 1 | fee 0 | as claimed |
| 10.3 laws (1)–(3) | atoms at the cold tariff; GHZ_u(0) with W(u) = 1 | P̂(atom) is the largest score at a word of nonzero value; P̂ = ln\|I\|, so the sum bound is attained | holds; the sum bound is sharp |
| 10.4 (4) GHZ, multiplexing | I = {1, 2}, s = 0, W(u) = 1; s_i = −i | ln 2 ≈ 0.693147; ≈ 0.458675 | holds |
| 11.1 test profiles | (x·[c])·[d] | = x·[c + d] | as claimed |
| 11.2 taps, masks | tap mask of p | N = ∫ (p − p) dB_0 = 0, and the words are d(∗) ∈ ℕ with score d(∗)·b | as claimed |
| 11.3 muting, reads | the scaling rule at a = 0 | every x reads 0·y to f + c | as claimed |
| 11.4 Bose excess | ex(f, f); f = ⟨e, x⟩ − 1, g = 0 | 0; ln Z_0(1) ≈ 0.458675 | as claimed |
| 11.5 hinge uniqueness (A5) | B_0; μ against μ + δ_0 | ∫_0^∞ ln Z_0(a) da = π²/6 ≈ 1.644934, so ∫ (⟨x, k⟩⁺)² dB_0 = π²/3, computed two ways (layer cake and the projected density); μ and μ + δ_0 have the same hinge integrals | holds; the statement determines μ only off 0, as it says |
| 11.6 (1)–(4) | (1) with the tap mask; taps under (3) | definitional; tap(y, p)·tap(y, p) = tap(y, p) | holds; taps are idempotent |
| 11.7 (5) root extraction | no banks; one tap mask | ρ∘1 = [0]; excess ex(r_i, r_i) = 0 | holds |
| 12.1 Bose density bound | 20000 random p with p₁ ≥ 0 at each of d = 1, 2, 10, 10³, 10⁶, 10³⁰; p = (−δ, 0) | largest ratio to the bound: 4.5·10^(−5), 7.1·10^(−5), 1.07·10^(−4), 1.48·10^(−4), 1.72·10^(−4) and 2.06·10^(−4); bound 32e²·7!/(2π) ≈ 189666.05; at p = (−δ, 0), (1 + δ)⁵·δ·e^δ/(2π) ≈ 3.98·10^10 at d = 10³ (δ ≈ 11.281600), and ≈ 68.29 at d = 1 | holds with a wide margin; p₁ ≥ 0 is needed, and the failure appears only for large d |
| 13.1 two-wire estimate | a = b = 0; \|R\| = 1; the constants | both sides (−s)⁺ and bound 0; one row: volume max(0, −s) = (−s)⁺ by 7.1(a) and 4.1(b), error 0; ρ = 16e²·7! ≈ 595853.48 (the integral is π), μ = √(π/2), C = 2(26 + 2ρ + 2μ) ≈ 2383470.95 | holds in both degenerate cases; the manuscript's sharper Proposition 3.154 is not a target (G5) |

**How the pass changed the design.**
- The translation route of 4.4 was rewritten (row 4.4).
- The cut-price example shows that the norm hypothesis of 4.4(h) cannot be dropped, so it stays a hypothesis of that clause (G1).
- c_C = λ/2 is derived in 2.1, not only assumed.
- 9.5 states a > 0 at q = 0 as a hypothesis.
- 11.5 is stated off 0.
- The 11.6 Check was rewritten after the first draft mixed the definitional clause with the idempotence of taps.

**What G1 rests on.** I went through the price class in HeckeWeil/T/Defs.lean and the uses of the width in Score/* and Core/*. The width enters only through:
- law (5), the soft sum at width W(u) + c_C;
- law (6), moving a leg at the cost of W of the pair;
- the nonnegativity of W and the value 0 on singletons;
- the pair and segment lemmas used for joint convexity in Score/Joint.lean (width_pair, lineMap);
- the distance identity dist, used for translation.

So every rule except 4.4(h)'s two nonarchimedean clauses holds at any (S, W). Fullness of the tariff is used in one place only: the lower bound of the atom formula 4.1(b), through Core/Project.lean (atom) and Norm/Kron.lean (exists_norming). The Conventions say so.

## 4. Notions moved down

None. Every supplier is earlier in the merge order than the place the direction check gives this roadmap (directly after ArithmeticTensorPricesPartII). No notion of a later roadmap is needed:
- the measures ν_t and Λ, the "Other copies" of the Bose measure, sector prices, devices and the one-row formula are Part II's, and nothing here uses them;
- that every law on Site at a nonarchimedean tariff is good is the strip theorem of a later part. 5.4 defines good laws and states no such theorem.

## 5. General clauses planned here, and gaps

plan.json has `"gaps": []`. Following target.md G6, the five general clauses are this roadmap's own, each in the section of its first use, which says beside which section of which roadmap it belongs:

| Clause | Section | Belongs beside | Why it is planned here |
|---|---|---|---|
| A1, the Gaussian formula W = √(2π)·∫ max⟨g, x⟩ dγ | 1.2(c) | SpectralPointsOfPlacedTensors §8.1 | that roadmap is still in a pull request, so the brief requires the statement here |
| A2, soft maxima at large width and countable soft maxima | 7.4(m) | ArithmeticTensorPrices §8.1 | G6 |
| A3, archimedean local prices | 2.5(e) | ArithmeticTensorPrices §8.4 | G6; ArithmeticTensorPricesPartII's Scope leaves archimedean local functionals to no roadmap |
| A4, integrals of positively homogeneous functions against invariant measures | 9.2(i) | MeanWidthAndCauchyFormulas §3.1 | G6 |
| A5, a measure determined by its hinge integrals | 11.5(6) | InfinitelyDivisibleLawsAndTriangularArrays §3.2 | G6; that section represents infinitely divisible laws by Lévy triplets and states no such uniqueness |

For A2–A5, the alternative was a `gaps` entry written as an addition to the supplier on main. The section check reads a section id added that way as UNRESOLVED until the addition merges, and sections of this roadmap need these clauses directly: 7.5, 8.2 and 10.4 need A2, 9.5 needs A4, and 11.7 needs A5, with 13.1 resting on all three through 9.5, 10.4 and 11.7. A3 is needed by no later section of this roadmap. It is the archimedean counterpart of the dictionary 2.4, as the filing's §2(e) and G6 have it, and a continuation of ArithmeticTensorPrices with archimedean places may cite it. So, as G6 decides, the four clauses are sections of this roadmap.

Each clause is stated in the generality of its subject, not in this roadmap's special case:
- A4 is stated for every Borel measure with ∫ ‖x‖ dμ < ∞ that is invariant under the linear isometries of a finite-dimensional real inner product space, and every Borel function positively homogeneous of degree 1 and bounded on the unit sphere;
- A5 is stated for s-finite Borel measures with no mass at 0 on a separable real Hilbert space, whose hinge integrals exist and are integrable in the offset a. Finite second moments follow (step 2 of its route).

## 6. Proposed Part IIs

No new Part II is proposed. The family's Parts II–X are already filed board targets (G0). The design leaves them the material listed under "Scope and ownership" and records their uses under "Downstream consumers".

Notes for the design of ArithmeticTensorProductFormulaPartII:
- Cite 2.3 for prices on sets of sites (its §3(b) is the nonarchimedean case of 2.3–2.4), and 11.5(6) for uniqueness by hinge integrals, instead of restating them.
- Relate its ν_t and Λ, and the library's other copies of the Bose measure, to B_0 (G9).
- Its sector prices and devices restate a second library development, parallel to Layers 3, 4, 10 and 11 here. They should be related to scored prices and features, not planned again.

A continuation of ArithmeticTensorPrices with archimedean places could cite 2.5. The README says so under "Downstream consumers", without proposing such a roadmap.

## 7. Sources not read

- **OAI26lib HeckeWeil/Prism/PL/Basic.lean** and **HeckeWeil/Prism/Spin.lean**: the fetch through the sources service failed for both.
  - The 9.1 locator names PL/Basic.lean next to PL/Pair.lean. That part of the locator is the filing's (issue #40657, the Source line of its §9), and I could not check it myself. The definitions in 9.1 were checked against Therm.lean, Kernel.lean, KernelAPI.lean and PL/Pair.lean, which were read.
  - Prism/Spin.lean is the library's averaging over the orthogonal group. The route of 9.2 does not use it: it pushes ‖x‖·μ to the sphere and applies `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`. Pupil/Spin.lean was read.
- **Proofs beneath the T2 routes that were not opened here.** Every "Route detail" line says which proofs were read. The record combines my own reading with the filing's reading record. The filing's record covers:
  - the proofs in Volume/Partition.lean and Share.lean (8.2);
  - the statements of the lemmas in Wire/Studio, Packets, Price, Focus, Range, Recenter and Ideal (13.1).

  Of these, I read Volume/Partition.lean, Wire/Conclusion.lean, Wire/Radial.lean and Wire/Equation.lean myself. Share.lean and the remaining Wire files rest on the filing's record. The other files under Gets/* and Volume/* (beyond the API classes and the Partition instance) were read by statement only.
- **No source was obtained from a shadow library or an upload site.** The only sources are the authors' repository openai/math at commit 25d68c0, through the sources service, and the roadmap repository.

## 8. Deviations from target.md and the TARGET report

- **MeanWidthAndCauchyFormulas §3.1, AsymptoticExpansions §§5.2 and 5.9, IntegralGeometryOfConvexBodies §§1.2 and 5.3.** The TARGET report listed these among the suppliers checked. The design needs none of them, so none has a *Needs:* line or a supplier-contract entry:
  - MeanWidthAndCauchyFormulas §3.1 is named only as the place where A4 belongs.
  - AsymptoticExpansions §§5.2 and 5.9 are named in 12.1 only to explain why Laplace's method at fixed amplitude does not give the weighted bound.
  - IntegralGeometryOfConvexBodies is not named at all: W comes with its integral formula from SpectralPointsOfPlacedTensors §8.1, and the polar decomposition from StandardDistributions §12.1.
- **`MeasureTheory.Measure.haarMeasure`** (in the TARGET report's name list) is not used. The route of 9.2 builds no Haar measure on the orthogonal group.
- **The Tau Ceti names** of the polar decomposition, the chi mean and the uniform law on the sphere (`TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` and its neighbours) and `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` are not in the TARGET report's list. They carry the routes of 1.2 and 9.2 and were checked at the Tau Ceti pin.
- **The filing's T-identifiers** (T1–T13) are replaced throughout by section numbers. That includes the manifest's `cited_for` lists (§11).

## 9. Ownership and duplication

- **`roadmaps overlaps` on the README** (main ef656da, 422 open roadmap pull requests):
  - no other pull request changes this roadmap;
  - no cited id is dropped by an open pull request;
  - no cited id is defined only in an open revision.

  Closest in vocabulary:
  - ArithmeticTensorPricesPartII (0.26), ArithmeticTensorPrices (0.23, on main and at two open heads), SpectralPointsOfPlacedTensors (0.18), all suppliers;
  - GaussianModelsFromPlanarPricesPartII (0.14);
  - on main, PortfolioTheory (0.09) and DiscriminantAnalysisAndLogisticRegression (0.08), in vocabulary only.

  Closest in results and headings: none.
- **GaussianModelsFromPlanarPricesPartII**, read at its open head. Its soft and regularised values (Fekete, `TauCeti.softMaximum`) are defined on other objects: flats and ℓ-adic decompositions. It has no Bose measure, scored prices, tariffs or volume per row. It is not a duplicate. The README's Scope records how the weighted type-class values of the planar-prices family relate to the scored price of 3.3: neither supplies the other.
- **The TARGET report's ownership search** (roadmaps, pull requests, board packages, the library) found no other owner. The ownership searches repeated in this job, on main and at the open heads, found none either.

## 10. Gate output

Both commands were run directly, not through a pipe, after the last edit to the README.

**Direction check** (`gate --candidate … --only ArithmeticTensorProductFormula --order merge-order/ORDER.txt`), exit 0:

```
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 215 edges, 0 problem(s)
```

It has no UPWARD and no CYCLE line. "Not in the merge order" is expected at the design stage.

**Section check** (`gate --sections … --name ArithmeticTensorProductFormula`), exit 0:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It has no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

**Other checks:**
- `signs` on the README with `--own ArithmeticTensorProductFormula`: 0 problems.
- `sources check` on the manifest: 0 problems.
- `roadmaps resolve` on the README:
  - no cross-roadmap citation found nowhere;
  - no Lean name found nowhere.

  The tool did not check names outside TauCetiRoadmap ("no pinned Lake packages on this host"), so those were checked by hand at the pins (§2).
- plan.json: every prerequisite has one of the five allowed kinds, every `target:` id exists, and the prerequisites of each target equal the *Needs:* line of its section.

## 11. Manifest

`packages/ArithmeticTensorProductFormula/sources.toml` keeps both keys, OAI26RHE and OAI26lib, with their hashes and URLs. Changes:
- **OAI26RHE.** `cited_for` lists the README sections that cite the manuscript (1.1, 1.2, 2.1, 2.3, 3.3, 4.1, 4.3, 4.4, 4.6, 5.1, 5.3, 6.1, 7.1, 7.5, 9.1, 11.2, 11.3, 11.6, 11.7 and 13.1) in place of the filing's T-identifiers.
- **OAI26lib.**
  - The locator adds HeckeWeil/T/{Generator, Compare, Sum, System} and the folders Score, Core, Norm, Gets and Volume.
  - The version_note records the commit, the fetched file, and that the files named in the locator were read at that commit as text and not built; it records no file list or remark (the files read are listed in section 2 of this report).
  - `cited_for` lists every section except 4.6, which rests on Mathlib's Fekete lemma and SubadditiveAndMultiplicativeErgodicTheorems §1.1.
