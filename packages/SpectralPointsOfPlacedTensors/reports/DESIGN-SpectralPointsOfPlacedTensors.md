# DESIGN-SpectralPointsOfPlacedTensors

## Outcome

- `packages/SpectralPointsOfPlacedTensors/design/README.md`: the roadmap, in 9 layers (1–9) with 36 sections, written in TauCetiRoadmap README shape. Its overview runs 467 words.
- `packages/SpectralPointsOfPlacedTensors/design/plan.json`: 36 targets, 71 API items and 89 tests, with no gaps.
  - The worker's validator (`design.validate_plan`) returns no problems.
  - Its summary line reads: "design of SpectralPointsOfPlacedTensors: 9 layers, 36 targets, 89 tests, 0 gaps".
  - The baseline is Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008, the pins of the content checkout.
  - Suppliers: AsymptoticSpectra (§§1.1–1.3, 3.1–3.3), BilinearComplexityAndBorderRank (§§2.1, 2.3), IntegralGeometryOfConvexBodies (§§1.2–1.4, 2.1, 5.2, 5.3), MeanWidthAndCauchyFormulas (§§1.1, 3.1), all on main.
  - Consumers: ArithmeticTensorPrices, ArithmeticTensorPricesPartII (filed targets) and SpectralPointsOfPlacedTensorsPartII (proposed below).
- `packages/SpectralPointsOfPlacedTensors/sources.toml`:
  - every locator and `cited_for` entry now matches what the design cites;
  - no work was added or removed (10 works);
  - `sources check` reports 0 problems.
- The dependency check reports 0 problems and has no UPWARD or CYCLE line (output below).

## Coverage: filed sections and design sections

The filed text has §§1–13, the supplier sections (U1)–(U8) and a "Not in this roadmap" list. Every filed statement is either a design section, cited from a supplier, or listed below as not planned with a reason.

| Filed | Design § | Notes |
| --- | --- | --- |
| Notation and conventions | Conventions; 1.1–1.3 | grouping order fixed by `Fintype.equivFin` and `finPiFinEquiv`, statements up to ≈; junk values at zero tensors; W never called mean width |
| §1(a)–(c) restriction, moving legs, ordinary sums | 1.4 | (b) is stated with placements x, y of one placed tensor |
| §1(d) multiplexing | 1.5 | as filed |
| §2(a) spectral points | AsymptoticSpectra 1.2, 1.3, 3.1, 3.2 (cited); 2.2 | only the elementary bounds 1 ≤ F(T) ≤ R(T), F(0) = 0 and ≈-invariance are proved here |
| §2(b) strict comparison | 2.2 (from 2.1) | proved; no longer the filed exception (change 2) |
| §3(a) fixed format | 3.2; price form in 4.5 | as filed |
| §3(b) border restriction | 3.3; consequences in 3.4 | profile descent written in five steps |
| §4 definitions, (a)–(d) | 4.1, 4.2, 4.3, 4.4 | (b) transport needs T nonzero (stated) |
| §5 definitions, (a)–(d) | 5.1, 5.2, 5.3 | pull-backs along non-injective isometries handled (value 0 on a single image point) |
| §6 slice inequality | 1.6 (restriction), 4.5 (prices) | written as a grouping along J → J |
| §7 wire systems, upper price, widths | 6.1 | as filed |
| §7 (R1)–(R5) | 6.2 | as filed |
| §7 (R6)–(R8) | 6.3 | routes written out, including the overhead in (R6) |
| §7 (R9)–(R10) | 6.4 | (R10) lower bound repaired (change 9) |
| §8(a), (c), (d) | 3.1 | counts written C(n + N − 1, n) (change 5); CHNVZ25 Lemma 2.3 located for the span lemma |
| §8(b) | not planned | nothing uses it (change 6) |
| §9 half-perimeter width | 6.5 | route in seven steps; a worked accepted configuration below |
| §10(a)–(b) | 7.2 | coefficient extraction and two specialisations written out |
| §10(c) | 7.3 | with 7.1 |
| §10(d) triangle bound | 7.4 | via Strassen's degeneration 3.5, not Behrend (change 3) |
| §11 five laws | 8.3 | every real inner product space, δ on finite subsets of C only, step 7 completed by step 8 (change 7) |
| §12(a) exact resolution | 9.1 | binor identity checked on all 16 coordinates |
| §12(b) four-point criterion | 9.2 | the filed Check "3 or 4" dropped (change 10) |
| §13(a)–(b) three sites | 9.3 | (b) states the wire values directly, without support functionals |
| §13(c) | not here | Part II (change 11) |
| (U1) maps of party sets, labels, wires | 1.1, 1.2 | proved here (change 1) |
| (U2) strict comparison for Strassen preorders | 2.1 | proved here without the filed extra hypothesis (change 2) |
| (U3) triangle restriction | 3.5 | degeneration form (change 3) |
| (U4) support and quantum functionals | not here | Part II / unowned (change 11) |
| (U5) degeneration of arbitrary tensors | 3.4 | via 3.1(d) and 3.3, not interpolation (change 4) |
| (U6) intersecting submodular set functions | 7.1 | proved here (change 1) |
| (U7) first intrinsic volume of finite point sets | 8.1 | spherical formula in place of the Gaussian one (change 8) |
| (U8) triangle support functions | 8.2 | route of OAI26 Lemma 5.4 written out with Tau Ceti's Riesz theorem |
| "Not in this roadmap" list | Scope and ownership | taken over, with §13(c) and invariance under field extension added |

The same correspondence is in the README under "Downstream consumers", so the two consumers can translate their citations of the filed numbers.

## Changes against the target, with reasons

1. **(U1)–(U8) are sections of this roadmap, not new sections of the suppliers.** The filed text asked for new sections of AsymptoticSpectra, BilinearComplexityAndBorderRank, MatroidOptimization and IntegralGeometryOfConvexBodies. Those roadmaps are accepted on main and this design cannot add sections to them. Each item is stated at the first layer that needs it: (U1) in 1.1–1.2, (U2) in 2.1, (U3) in 3.5, (U5) in 3.4, (U6) in 7.1, (U7) in 8.1, (U8) in 8.2. "Downstream consumers" says where those roadmaps could cite them. (U4) is not planned (change 11).
2. **Strict comparison (§2(b), (U2)) no longer rests on the preprint.** The filed text flagged §2(b) as its one exception: stated with proof only in OAI26 Lemma 2.2 (cone separation by an extreme state). 2.1 proves it in every Strassen preorder from AsymptoticSpectra 1.2 (duality) and 1.3 (compactness):
   - a compactness margin η and the Archimedean bound φ(b) ≤ r give ℓ with ⟨ℓ + 1⟩a ≲ ⟨ℓ⟩b;
   - one good power n₀ with 2^f(n₀)·ℓ^n₀ ≤ (ℓ + 1)^n₀ = N gives ⟨N⟩a^n₀ ≤ ⟨N⟩b^n₀;
   - induction on multiples of n₀ and the remainder bound a ≤ ⟨r₁⟩b give k = N·max(1, r₁)^n₀.

   The filed hypothesis "every element not below 0 is at least 1" is not needed. The one-constant form was compared with Fri21 Corollary 2.18, final assertion (Fri21 line 320), which has the same form for Strassen preordered semirings, and with Str88 Corollary 2.6 (Str88 line 494).
3. **Triangle bound through Strassen's degeneration, not Behrend's restriction.** The filed (U3) restricts ⟨n, n, n⟩ to a unit tensor of size n^(2−o(1)) through sets without three-term progressions (SidonSetsAndLinearEquations §4.2). 3.5 instead uses Str87 Lemma 6.5 and Theorem 6.6 (Str87 lines 1262 and 1290): with the weights a(i, j) = (i − q)² + 2(i − q)j, b(j, k) = j² + 2jk, c(k, i) = k² + 2k(i − q), whose sum is (i + j + k − q)², ⟨h, h, h⟩ degenerates to ⟨|Φ_q|⟩. With 3.4 this gives F(⟨h, h, h⟩) ≥ h(h + 1)/2, and log₂(h(h + 1)/2)/log₂ h → 2 suffices for 7.4. No supplier beyond 3.4 is needed. The asymptotic subrank n² of ⟨n, n, n⟩ (the filed Check of §13) is not claimed.
4. **(U5) is absorbed into 3.4 by a different route.** The filed route was Bläser's interpolation: a degeneration of degree h is a restriction of C(h + k − 1, k − 1) copies, after Bläser Lemma 6.4. 3.4 passes to E = K(X) (`RatFunc K`), shows with 3.1(d) over E that T lies in the Zariski closure over E of the restrictions of S, and applies 3.3. This works for any number of parties, needs no new supplier, and does not depend on Bläser's survey, which was not read.
5. **Binomial counts.** The filed C(n + N − 1, N − 1) is wrong for N = 0 in natural-number arithmetic: C(n − 1, 0) = 1, while dim Sym^n = 0. The design writes C(n + N − 1, n), the form of Mathlib's `Sym.card_sym_eq_choose`, which gives C(n − 1, n) = 0. The two forms agree for N ≥ 1.
6. **Filed §8(b) is not planned.** No section uses the claim that powers v^⊗n span Sym^n over an infinite field. The span lemma 3.1(b) needs no hypothesis on K.
7. **Five laws (§11) generalised and completed.**
   - The filed text puts E finite-dimensional, with δ on all finite subsets of E. 8.3 takes any real inner product space, with δ only on the finite subsets of C. The route works in the affine span of S, so nothing outside C is used.
   - The filed step 7 ends "these add up to W(S), the normal cones at the vertices covering the sphere". 8.3 makes this two steps. Step 7 bounds g′₊(t) by Σ_k (W(R(S − s_k) ∪ {s_k − y}) − W(R(S − s_k))) for every R, adjoining the sets Q_k = s_k^t + hR(S − s_k), which lie in the hull. Step 8 lets R → ∞: by the integral formula of 8.1 the k-th term is c·∫ max(0, ⟨s_k − y, u⟩ − R·h_(S−s_k)(u)) dσ, which tends to c·∫ over the normal cone N_k of h_(S−y). The cones cover the sphere and overlap in a null set.
   - A consequence for price systems on C, through 7.2–7.4, is added.
8. **(U7): spherical formula, not the Gaussian one.** The filed (U7) included W(S) = √(2π)·E max_(s∈S) ⟨G, s⟩, the form OAI26 uses (Section 5.2, p. 25). The design uses W(S) = c_d·∫ h_S dσ with c_d = d·κ_d/κ_(d−1). This follows from IntegralGeometryOfConvexBodies 5.3 and MeanWidthAndCauchyFormulas §3.1, which are on main, while the Gaussian form has no supplier. The README notes that OAI26's definition is not used.
9. **(R10) lower bound repaired.** The filed route ran the cut argument on T^⊗n and ended "2^(εn) summands raise ranks at most by that factor". But T^⊗n is a sum of restrictions of different wire systems 𝒲_k, not a restriction of one. 6.4 runs the argument on each summand T_k ≤ 𝒲_k:
   - the T_k have legs only at a and b, so their flattening rank across every cut A_ρ, 0 < ρ < D, is the same number R_k;
   - integrating log₂ of the wire count over ρ gives D·log₂ R_k ≤ cost(𝒲_k) ≤ P;
   - rank(T)ⁿ ≤ Σ_k R_k ≤ 2^r·max_k R_k then gives n·D·log₂ rank(T) ≤ rD + P.
10. **Random-sample Checks replaced by exact ones; one Check dropped.**
    - §6 "twenty random tensors" → E_bc(q) ≤ E_bu(q) ⊗ E_uc(q).
    - §11 "418 of 20,000 random configurations" → the configuration p, q, x, y of 8.3 with √3 + 1 > 2.
    - §12 "w = 1, 2, 3" → the 16 coordinates of the one-bit identity (higher w follow by tensor powers).
    - §12 "the least number is 3 or 4": dropped, as it is not a determined value.
11. **§13(c) and (U4) are not planned.** Quantum functionals are spectral points by CVZ23 Corollary 3.31 (CVZ23 line 1322), through moment polytopes, which no roadmap or library owns. §13(c) joins the Part II list until some roadmap owns quantum functionals. 9.3(b) is stated without support functionals: θ in the simplex with F(E_xy(q)) = q^(θ_x+θ_y) exists exactly when s = 1, and then θ = g. Str91 is background only.
12. **Smaller statement changes.**
    - 1.6 writes the filed §6 as the grouping along the map J → J sending C to u.
    - 3.5 adds the maximum ⌈3h²/4⌉ at q = ⌊3(h − 1)/2⌋ (Str87 Theorem 6.6) with a route step.
    - 4.3 transport is stated for nonzero T (zero tensors carry junk values).
    - 6.5 needs only (R1), (R3) and (R6) after 3.1(d); the filed route also listed (R8). It does not claim the statement over finite fields.
    - 7.4's tree Check claims only that the tree bound of 5.1 and the triangle bound agree in trees. The filed §10 Check said that subtree length "satisfies (a), (c) and (d)", which would need it to be the shared-bit price of a price system; that is not proved.
13. **Nine layers instead of five.** The restriction calculus comes first (Layer 1). Strict comparison is its own layer (2). The Zariski and degeneration layer (3) precedes prices, because 4.5 uses 3.2 and 7.2 uses 3.3. Price systems (5) precede the upper price (6). The shared-bit laws (7), W (8) and the four- and three-site results (9) follow. Every *Needs* line points down or across within its layer.

## Adversarial pass

There is one row per statement: the Conventions first, then the 36 sections in order. "Holds" means the stated claim was confirmed on every instance listed.

| § | Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Conv. | k·T ≈ ⟨k⟩ ⊗ T | T = ⟨2⟩, k = 3 | 3 copies of ⟨2⟩ form ⟨6⟩ = ⟨3⟩ ⊗ ⟨2⟩ up to relabelling | holds | — |
| Conv. | nonzero ⇔ not a restriction of the zero tensor | zero tensor of dimension 0 at every party | a restriction of it has every coordinate an empty sum, 0 | holds | — |
| Conv. | W is not the mean width | unit segment in ℝ² | mean width = perimeter/π = 2/π ≈ 0.637; V₁ = 1 | differ | wording kept |
| Conv. | four-point condition ⇔ each pairing ≤ max of the other two | unit square; cut pseudometric of {1} | square: 2, 2√2, 2 (largest once, fails); cut: 1, 1, 1 (holds) | equivalent forms agree | — |
| 1.1 | grouping preserves restriction, ⊗, flattening ranks; does not reflect restriction | E_13(2), E_12(2) on {1, 2, 3}, grouping 2 and 3 | both group to ⟨2⟩; flattening ranks across {1}, {2}, {3}: E_13(2) has 2, 1, 2 and E_12(2) has 2, 2, 1; across {3}, 2 > 1, so E_13(2) ≰ E_12(2) | non-example holds, but the README had named the cut {2}, where the order is 1 ≤ 2 | Check corrected to the cut {3} |
| 1.2 | labels, wires, flattening ranks, triangle ≈ `mmTensor` | E_12(2) ⊗ E_23(2); `mmTensor K n` | flattening ranks 2, 4, 2; `mmTensor K n` and E_01(n) ⊗ E_12(n) ⊗ E_20(n) both have n³ coordinates equal to 1, matched by (i, j), (j, k), (k, i) | holds | — |
| 1.3 | placed tensors, grouping bijection | two legs of dimension q at a ≠ b with δ coordinates; all legs at one site | groups to E_ab(q); a nonzero vector at s, ≈ ⟨1⟩ | holds | — |
| 1.4 | (a)–(c) restriction calculus | e₀ ⊗ e₀ + e₁ ⊗ e₁; moving the c-leg of E_ac(q) to b | ⟨2⟩ ≤ ⟨1⟩ ⊕ ⟨1⟩; E_ab(q) ≤ E_ac(q) ⊗ E_cb(q), the contraction of 1.2 | holds | — |
| 1.5 | multiplexing | e₀ ⊗ e₀, e₁ ⊗ e₁ ≤ ⟨1⟩ on two parties | sum ⟨2⟩ has tensor rank 2 > 1, so ≰ ⟨1⟩; ≤ ⟨1⟩ ⊗ Δ_J(2) ≈ ⟨2⟩ | label needed, statement holds | — |
| 1.6 | T ≤ T^(C→u) ⊗ T^(B→u) | E_bc(q); W with u = party 1, B = {2}, C = {3} | E_bc(q) ≤ E_bu(q) ⊗ E_uc(q); W has slices [[0, 1], [1, 0]] and [[1, 0], [0, 0]], V_B = V_C = K², and column-times-row products span all 4 matrix units | holds | — |
| 2.1 | strict comparison, one constant k | ℕ; a = ⟨2⟩, b = ⟨3⟩ | η = 1, r = 3, ℓ = 3, (ℓ + 1)·2 = 8 ≤ 9 = ℓ·3; with f = 0: n₀ = 1, N = 4, r₁ = 1, k = 4, and 2ⁿ ≤ 4·3ⁿ; empty spectrum would give ⟨1⟩ ≤ ⟨2^f(1)⟩·0 ≈ ⟨0⟩ | holds; spectrum never empty | route rewritten without Fri21 (change 2) |
| 2.2 | tensors: strict comparison, 1 ≤ F ≤ R | matrices on two parties; zero tensor | rank X < rank Y gives rank Xᵐ < rank Yᵐ, so k = 1; ⟨1⟩ ≤ 0 fails | holds | — |
| 3.1 | (a)–(d) Sym, span lemma, count, curve lemma | N = 2, n = 2; a(t) = (1, t), u = (1, 0) over ℚ; 𝔽₂, c(z) = (z, 1); N = 0 | dim Sym² = 3; e₀₀ = 3a(1)^⊗2 − 3a(2)^⊗2 + a(3)^⊗2 (e₀₁: 3 − 6 + 3 = 0; e₁₁: 3 − 12 + 9 = 0); {(1, 1)} closed in 𝔽₂², (0, 1) ∉ it; N = 0, n ≥ 1: dim = 0 = C(n − 1, n), but C(n − 1, N − 1) = C(n − 1, 0) = 1 | holds for N ≥ 1; filed count wrong at N = 0 | counts as C(n + N − 1, n) (change 5) |
| 3.2 | closure in a fixed format | W over ℚ as a limit | ε⁻¹((e₀ + εe₁)^⊗3 − e₀^⊗3) = e₁e₀e₀ + e₀e₁e₀ + e₀e₀e₁ + ε(e₁e₁e₀ + e₁e₀e₁ + e₀e₁e₁) + ε²e₁e₁e₁, rank ≤ 2 for ε ≠ 0; so F(W) ≤ F(⟨2⟩) = 2 | holds | — |
| 3.3 | border restriction over E | S = ⟨2⟩, T of format (2, 2, 2); E = K | profiles C(n + 3, n)³: 64 at n = 1, 1000 at n = 2; with E = K it is 3.2 with b = F(S) | holds | — |
| 3.4 | degenerations, border rank, F(W) ≤ 2 | W; no parties | flattening rank of W across each party is 2, so the bound 2 is attained; with no party, 1/2 ∈ ℚ has border rank 0 (junk) but value 1/2 > 0 | holds; party needed | — |
| 3.5 | ⟨#Φ_q⟩ degeneration; #Φ_(h−1); maximum | h = 1, …, 11 enumerated | #Φ_q for h = 2: 1, 3, 3, 1; h = 3: 1, 3, 6, 7, 6, 3, 1; maxima 1, 3, 7, 12, 19, 27, 37, 48, 61, 75, 91 = ⌈3h²/4⌉, at q = ⌊3(h − 1)/2⌋; #Φ_(h−1) = h(h + 1)/2 for all 11 | holds | route step 5 added for the maximum |
| 4.1 | prices | log₂ flatRank across A; average over {1}, {2}; square | sum constant 1, scale 1, cut pseudometric; T = Σ eᵢ ⊗ e₀ ⊗ eᵢ, U = Σ e₀ ⊗ eⱼ ⊗ eⱼ have ranks (N, 1), (1, N), T + U has (N, N) (rows e₀ ⊗ eᵢ, i ≥ 1, and e₀ ⊗ e₀ + Σ eⱼ ⊗ eⱼ independent), averages (log₂ N)/2 vs log₂ N; square 3 vs 2√2 ≈ 2.83 | holds | — |
| 4.2 | normalisation lemma | T = U = ⟨1⟩; T = ⟨2⟩, U = ⟨1⟩, n = 2, F = rank | Σ C(n, k) = 2ⁿ; F(T ⊕ U)² = 9 ≥ (2 + 1)²/3 = 3; the upper factor 2^(c(log₂(n + 1) + 1)/δ) has n-th root → 1 | holds | — |
| 4.3 | laws, tree bound, transport | cut price; moving the b-leg of E_ab(q) to c | δ(S) = 1 iff S meets both sides; path crossing once has length 1 = δ(J); abs(d(a, b) − d(a, c))·log₂ q ≤ d(b, c)·log₂ q | holds for nonzero T; junk otherwise | "nonzero" added to transport |
| 4.4 | subsets and ordinary sums | ⟨m⟩ = Σ eᵢ ⊗ eᵢ, H = log₂ rank; equal summands | log₂ m = log₂ Σ 2⁰ (equality); m·T ≈ T, bound H(T) + δ log₂ m slack only for m ≥ 2 | holds | "m ≥ 2" added to the Check |
| 4.5 | closure and slice for prices | E_bc(2); B empty | d_H(b, c) ≤ d_H(b, u) + d_H(u, c); with B empty, T^(B→u) = T and T^(C→u) is one-party (price 0) | holds, but the README Check had B and C swapped and used E_bc(q) | both Checks corrected |
| 5.1 | price systems | two points at distance ℓ; distance 0 | unique system ℓ·log₂ rank; scale 0 gives zero | holds | — |
| 5.2 | finite models | flatRank across A; δ(X) = 0 | cut pseudometric at scale 1; δ(S) ≤ δ(X) = 0 kills every H_S | holds | — |
| 5.3 | rescaling, pull-back, quotient, embeddings | non-injective isometry collapsing two points at distance 0 | (f*H)_S = 0 on that pair, consistent with (ii) as d = 0; the quotient of two points at distance 0 is a point, both systems zero | holds | — |
| 6.1 | wire systems, supplies, UP, widths | E_ab(q); a rank-one tensor | exact supply of cost d(a, b)·log₂ q; cost 0 from the empty system | holds | — |
| 6.2 | (R1)–(R5) | c = 0 in (R2); E_ab(2) | UP collapses to 0 at sites at mutual distance 0; UP(E_ab(2)) ≤ d(a, b) | holds | — |
| 6.3 | (R6)–(R8) | ⟨m⟩ on two sites at distance 1; (R8) with n = 2, m = 2, ℓ = (1, 1) | UP(⟨m⟩) ≤ log₂ m, equality by (R10); types (2, 0), (1, 1), (0, 2) with counts 1, 2, 1, and 2·2^(−2) = 1/2 ≤ 1; 3 types ≤ (n + 1)^m = 9 | holds | — |
| 6.4 | (R9)–(R10) | ⟨2⟩ at a, b with d = 1, supplied through s with d(a, s) = d(s, b) = 1/2 | wires a–s, s–b of level 2, cost 1; for ρ < 1/2 the wire a–s crosses A_ρ, for 1/2 ≤ ρ < 1 the wire s–b; ∫₀¹ log₂ 2 dρ = 1 ≤ 1 | holds | lower-bound route repaired (change 9) |
| 6.5 | half-perimeter width | telescoping; ranges; n = 2, q = 3, copies (1, 0), (0, 1), (2, 0) | accepted: α₀ + β₀ = 1 = α₁ + β₁, α₁ + 2β₁ = 2 = α₂ + 2β₂, β₂ = β₀ = 0; Σβᵢ = 1 = α₂ + 3β₂ − α₀; E = 1 = Σ(βᵢ − β₀)²; wire values ≤ (q − 1)(n + 1) = 6 < (n + 2)q = 12; n = 1 forces all copies equal | holds | — |
| 7.1 | intersecting submodular ⇔ diminishing increments | subtree length on the path a–b–c with unit edges | f({a, b, c}) − f({a, b}) = 1 ≤ f({a, c}) − f({a}) = 2; f({x, y}) + f(∅) = d > 0 = f({x}) + f({y}) | holds; not submodular | — |
| 7.2 | monotone; copying inequality | exponents of step 3; flatRank finite model, T = Δ_I(q); q = 1; identities of steps 4–5 | exponents sum to r(q − 1) + g − h + (r − 1)v₁ − Σ_(j≥2) v_j ≤ 2r(q − 1), so L = 2r(q − 1) + 1 points suffice (r = 2, q = 2: degree ≤ 4, L = 5); equality for Δ_I(q); (g − h)² = g² − h² − 2hΣ_(j≥2) v_j + 2(r − 1)hv₁ on g = h + Σ_(j≥2) v_j − (r − 1)v₁, expanded by hand; Σ_(j≥2)(v_j − v₁)² = Σ_(j≥2) v_j² − (r − 1)v₁² on Σ_(j≥2) v_j = (r − 1)v₁ | holds | — |
| 7.3 | intersecting submodularity of δ | positive distance; flatRank finite model | δ({x, y}) + δ(∅) > δ({x}) + δ({y}); cut case analysis 1 + 0 ≤ 1 + 1 | holds | — |
| 7.4 | 2δ({a, b, c}) ≤ perimeter | flatRank across {a}; route at h = 1024; b between a and c | 2 ≤ 2; log₂(1024·1025/2)/log₂ 1024 = 19.001/10 ≈ 1.900 → 2; δ = d(a, c) from 7.2(a) | holds | tree Check reworded (change 12) |
| 8.1 | W of finite sets, integral formula | unit square; regular tetrahedron of side 1; unit cube; segment in dimension 1 | W = 2; 6·(π − arccos(1/3))/(2π) ≈ 1.8245; 12·(π/2)/(2π) = 3; segment {0, e}: c₁ = 1·κ₁/κ₀ = 2 and c₁·(1/2) = 1; square via the formula: h(θ) = (abs(cos θ) + abs(sin θ))/2, mean 2/π, c₂ = π, π·2/π = 2 | holds | OAI26 Section 5.2 locator added |
| 8.2 | triangle support functions dense | D = 1; odd parts; b(t) = E abs(g + t) | values (max, −min) span ℝ²; cos³θ = (3 cos θ + cos 3θ)/4 is odd and not linear; b(0) = √(2/π) ≈ 0.798, b″(0) = 2φ(0) ≈ 0.798, b⁗(0) = 2φ″(0) = −2φ(0) ≈ −0.798, all even coefficients nonzero | holds | — |
| 8.3 | five laws characterise W | diameter; star tree; tetrahedron; step 5 for T = {0, e₁, e₂}; step 8 for S = {0, 1} ⊂ ℝ, y = 1/2 | √3 + 1 ≈ 2.732 > 2; 1 + 1/√3 ≈ 1.577 vs 3/2; bound 3/2 + 3/2 − 1 = 2 vs 1.8245; conv(T − T) has vertices ±e₁, ±e₂, ±(e₁ − e₂), equal to the zonotope of the three edges, W = 2 + √2 = 2W(T); step 8 sum 2·(1/2·1/2 + 1/2·1/2) = 1 = W(S) for every R ≥ 0 | holds | generalised (change 7) |
| 9.1 | binor identity, exact resolution | all 16 coordinates; flattening ranks | supports: left side {0000, 0101, 1010, 1111}, first term {0000, 0110, 1001, 1111}, second term {0101, 0110, 1001, 1010} with signs +, −, −, +; 1 = 1 + 0 at 0000 and 1111, 1 = 0 + 1 at 0101 and 1010, 0 = 1 − 1 at 0110 and 1001, 0 at the other ten; X_w: 4^w, 4^w, 1; square terms 4^v, 4^u | holds | — |
| 9.2 | four-point criterion | cut pseudometrics; Euclidean square; k for D = 2 | A = {1, 3}: left side 0; A = {1, 2}: 2, 0, 2; A = {1}: 1, 1, 1; square 2√2 > 2; D = 2: k = 8 gives log₂ 18/8 ≈ 0.521 > 1/2, k = 9 gives log₂ 20/9 ≈ 0.480 < 1/2 | holds | Check wording names the three sums |
| 9.3 | tripod metric; s ≥ 1; θ = g iff s = 1 | flatRank across {a}; ⟨n, n, n⟩ | d = (1, 1, 0) gives s = 1, θ = (1, 0, 0); value n^(2Σθ) = n² = flattening rank; `Metric.gromovProduct x y z` = (d(x, y) + d(x, z) − d(y, z))/2, base point first (Mathlib GromovProduct.lean line 42) | holds | — |

## Errors found by re-reading the README, all fixed

In the final pass, before this report:

- 1.1 Check: the non-example named the cut {2}, where the flattening ranks 1 ≤ 2 do not obstruct restriction. The obstruction is across {3} (2 > 1).
- 3.1, 3.2, 3.3: counts changed to C(n + N − 1, n) (change 5).
- 3.5: the maximum ⌈3h²/4⌉ was asserted without a route; step 5 added.
- 4.3: transport now says "nonzero tensor".
- 4.4: the slack Check needs m ≥ 2.
- 4.5: the triangle Check now uses E_bc(2). The degenerate Check had B and C swapped: with B empty, T^(B→u) = T and T^(C→u) is the one-party tensor.
- 7.4: the tree Check claimed equality for a function not shown to be a shared-bit price; it now compares the two bounds.
- 9.2: the Check names the three sums it lists.
- Locators missing for cited sources:
  - 3.1 (CHNVZ25 Lemma 2.3, CHNVZ25 line 375, with the count in the proof of Theorem 2.2, line 397);
  - 4.5 (OAI26 Lemma 2.1, OAI26 line 360);
  - 7.1 (OAI26 Proposition 5.2, OAI26 line 1051);
  - 8.1 (OAI26 Section 5.2, OAI26 line 1121);
  - 9.1 and 9.2 (OAI26lib, context only).
- `cited_for` of OAI26lib listed 6.4, which does not cite it; removed.
- Scope: ContinuumRandomTrees 1.3, which defines the four-point condition, is now named (see "Ownership checks").

Earlier in the job:

- the overview was cut from 560 to 467 words;
- Checks of 1.3, 2.1, 3.2, 4.2, 4.4, 6.2, 6.3, 7.3, 7.4 and 9.2 were rewritten to be exact;
- 1.4(b) was restated with placements;
- 1.6 now uses a grouping along J → J;
- a spurious overall factor was removed from 6.5 step 5;
- OAI26 locators: grouping, placements and labels are in Section 2.2 (OAI26 line 280), prices in Section 2.1 (OAI26 line 256);
- `Nat.unaryCast` moved from the Tau Ceti contracts to the Mathlib ones.

## Notions moved down

None. No notion was moved into a supplier: the suppliers are accepted roadmaps on main, and every item the filed text wanted added to them is stated here at the first layer that needs it (change 1).

## Proposed Part IIs

**SpectralPointsOfPlacedTensorsPartII** (listed in plan.json as a consumer, not yet filed). It would hold:

- limits of price systems and invariance under field extension (Str88 Theorem 3.10, p. 126; OAI26 Lemma 2.3 is the price form);
- insertion of a party on a segment, convexity of prices along segments, the shifted crossing decomposition;
- geodesic and CAT(0) extensions, the curvature of price spaces, the tensor-free metric theorem;
- duality between prices and the upper price, closedness of upper-price sublevels;
- three-site prices over fields other than ℂ, price systems on the line;
- the equivalences relating four-point defects and crossings to price systems on Euclidean spaces;
- the three-site price systems over ℂ from quantum functionals (filed §13(c)), until some roadmap owns quantum functionals (CVZ23 Corollary 3.31).

The existence theorems of OAI26 (its Theorems 1.1 and 1.2 and Parts II–III) are out of scope; nothing here depends on them.

## Gaps

None. Every proof route ends in one of three places:

- a pinned declaration (next section but one);
- a section of a roadmap on main: AsymptoticSpectra §§1.1–1.3, 3.1–3.3; BilinearComplexityAndBorderRank §§2.1, 2.3 and its Conventions; IntegralGeometryOfConvexBodies §§1.2–1.4, 2.1, 5.2, 5.3; MeanWidthAndCauchyFormulas §§1.1, 3.1;
- an earlier section of this design.

`plan.json` has `"gaps": []`.

## Sources

- **Read, all legally:** the 10 works of the manifest.
  - OAI26, the preprint PDF from the authors' repository (licence class `author-page`, Apache 2.0 repository licence). Printed page numbers are the page markers of the extraction. Lines used: Section 2.1 at line 256, Section 2.2 at line 280, (2.3) at line 357, Lemmas 2.1–2.3 at lines 360, 388 and 431, Section 5.1 at line 1046, Proposition 5.2 at line 1051, the triangle bound at line 1119, Section 5.2 at line 1121, Theorem 5.3 at line 1139, Lemma 5.4 at line 1200.
  - OAI26lib (`author-page`): the file stating the five laws on a convex patch was fetched; the other files were listed only. Context only; no declaration is taken from it.
  - Str87, Str88, Str91: Göttingen digitisation-centre scans (`open-repository`), read through OCR. Str87 Lemma 6.5 at line 1262 and Theorem 6.6 at line 1290; Str88 Theorem 2.4 at line 476 and Corollary 2.6 at line 494.
  - Fri21, CHNVZ25, CVZ23, CVZ19, SS07 from arXiv (`open-repository`). Fri21 Corollary 2.18 at line 320; CHNVZ25 Definition 2.1, Theorem 2.2, Lemma 2.3 and Corollary 2.4 at lines 331, 368, 375 and 470; CVZ23 Remarks 1.2 and 1.3 at lines 272 and 288, Corollary 3.31 at line 1322; CVZ19 Theorem 1.1.8 at line 278; SS07 Schneider's triangle theorem at line 90 and Theorem 2 at line 121.
- **Sources that could not be read, or were not needed:**
  - Zuiddam's thesis and Bläser's survey: the host refused the fetch. Both are reached only through the supplier READMEs (AsymptoticSpectra, BilinearComplexityAndBorderRank). The design does not use Bläser's interpolation route (change 4).
  - Behrend 1946: not needed (change 3).
  - Schneider 1996: SS07 recalls the theorem used (pp. 2–3).
  - Wigderson–Zuiddam and Schneider–Weil: background through AsymptoticSpectra and IntegralGeometryOfConvexBodies.
  - There is no `needs-references.toml`.
- **Locator and `cited_for` changes in `sources.toml`:**
  - every `cited_for` now names design section ids in place of the filed §§ and (U) labels;
  - OAI26: Section 2.1 (p. 7), the ordinary-sums paragraph of Section 2.2 and Section 5.2 (p. 25) added; Lemma 2.3 marked "boundary only";
  - OAI26lib: `cited_for` 1.5, 1.6, 4.2, 4.5, 6.1–6.3, 6.5, 7.2, 8.3, 9.1, 9.2; version note now says "section 8.3";
  - CHNVZ25: Lemma 2.3 added; `cited_for` 3.1, 3.2;
  - CVZ23: Corollary 3.31 marked "boundary only"; `cited_for` 3.4;
  - CVZ19: Proposition 3.1.2 (average-free sets) dropped with the Behrend route; `cited_for` 3.4;
  - Str87: `cited_for` 3.5, 7.4; Str88: 2.1; Str91: 9.3, version note "section 9.3"; Fri21: 2.1, 2.2; SS07: 8.2.
- **Numbering.** The arXiv versions recorded in the manifest are cited by their own numbering; it was not compared with the journal versions. The OCR of the Crelle scans loses some symbols; every locator used was checked against the statement it names.

## Dependency check

The brief's command was run, `gate --candidate packages/SpectralPointsOfPlacedTensors/design/README.md --only SpectralPointsOfPlacedTensors`, with the board's merge order and the content checkout. Output:

```
candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
depcheck: 38 roadmaps, 143 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Full gate on a scratch copy.** The tree held the README, a placeholder `Suggested.lean` (`import Mathlib`) and a `metadata.toml`. 25 of the 26 checks report 0, among them:

- latex, tex, prnum, private-paths;
- statement-hygiene, readme-ids-missing, empty-sections, round-labels;
- layer-ids, target-ids, long-fences, depcheck;
- stray-files, source-material, metadata.

The only failure is `git=1`, because the scratch copy is not a git repository. The gate also prints a note on `import Mathlib`, which it marks as never a finding.

**Citations resolver.** `roadmaps resolve` on the README ran against main b987d23 and 337 open heads. It found:

- under "Cross-roadmap citations found nowhere": None;
- under "Lean names found nowhere": None.

The resolver does not check library names, so each pinned name was also checked by hand (next section).

**Plan validator.** `design.validate_plan` reports no problems.

## Library declarations checked at the pins

Mathlib 9a422c5b and Tau Ceti f98bd9c3, in the content checkout's packages.

| Declaration | File:line |
| --- | --- |
| `TauCeti.CoordTensor` | TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99 |
| `TauCeti.CoordTensor.restrictLE`, `.restrictLE_refl`, `.restrictLE.trans` | Basic.lean:251, 263, 268 |
| `TauCeti.CoordTensor.antisymmRel_restrictLE_of_coeff_eq` | Basic.lean:291 |
| `TauCeti.CoordTensor.restrictLE.add`, `.restrictLE.mul` | Basic.lean:339, 373 |
| `TauCeti.CoordTensor.restrictLE_unaryCast_iff` | Basic.lean:409 |
| `TauCeti.CoordTensor.tensorRank`, `.tensorRank_eq_sInf_restrictLE_unaryCast` | Basic.lean:428, 483 |
| `TauCeti.CoordTensor.HasBorderDecomposition`, `.borderRank`, `.borderRank_le_tensorRank` | TauCeti/LinearAlgebra/CoordTensor/BorderRank.lean:86, 259, 304 |
| `TauCeti.IsStrassenPreorder`, `TauCeti.isStrassenPreorder_le` | TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.lean:65, 97 |
| `TauCeti.asymptoticSpectrum`, `TauCeti.AsymptoticSpectrum.map_eq_of_antisymmRel`, `.map_unaryCast`, `.map_npowRec` | AsymptoticSpectrum/Spectrum.lean:32, 65, 84, 93 |
| `TauCeti.asympLE` | AsymptoticSpectrum/AsymptoticPreorder.lean:62 |
| `TauCeti.IsSubmodular` | TauCeti/Order/Lattice/Submodular.lean:56 |
| `StrongDual.exists_unique_vectorMeasure_regular` | TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/Dual.lean:203 |
| `Metric.gromovProduct`, `Metric.gromovProduct_nonneg`, `Metric.gromovProduct_add_gromovProduct₁₂` | Mathlib/Topology/MetricSpace/GromovProduct.lean:42, 52, 76 |
| `SeparationQuotient.instMetricSpace` | Mathlib/Topology/MetricSpace/Basic.lean:211 |
| `PseudoMetricSpace`; `SeparationQuotient`; `Isometry` | Mathlib/Topology/MetricSpace/Pseudo/Defs.lean:140; Mathlib/Topology/Defs/Filter.lean:249; Mathlib/Topology/MetricSpace/Isometry.lean:39 |
| `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal` | Mathlib/RingTheory/Nullstellensatz.lean:40, 62 |
| `Polynomial.eq_zero_of_infinite_isRoot` | Mathlib/Algebra/Polynomial/Roots.lean:170 |
| `RatFunc` | Mathlib/FieldTheory/RatFunc/Defs.lean:67 |
| `Lagrange.interpolate` | Mathlib/LinearAlgebra/Lagrange.lean:299 |
| `Sym.card_sym_eq_choose` | Mathlib/Data/Sym/Card.lean:112 |
| `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag` | Mathlib/Data/Nat/Choose/Multinomial.lean:69, 350 |
| `finPiFinEquiv`; `Fintype.equivFin` | Mathlib/Algebra/BigOperators/Fin.lean:619; Mathlib/Data/Fintype/EquivFin.lean:79 |
| `Matrix.rank` | Mathlib/LinearAlgebra/Matrix/Rank.lean:132 |
| `geometric_hahn_banach_closed_point` | Mathlib/Analysis/LocallyConvex/Separation.lean:231 |
| `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints` | Mathlib/Topology/ContinuousMap/StoneWeierstrass.lean:263 |
| `ProbabilityTheory.gaussianReal` | Mathlib/Probability/Distributions/Gaussian/Real.lean:222 |
| `Nat.unaryCast` | Mathlib/Data/Nat/Cast/Defs.lean:34 |
| `convexHull`; `EuclideanSpace`; `stdOrthonormalBasis` | Mathlib/Analysis/Convex/Hull.lean:48; Mathlib/Analysis/InnerProductSpace/PiL2.lean:113, 1060 |
| `npowRec` | Lean core, Init/Data/Zero.lean:40 of the pinned toolchain |

The supplier names in backticks were checked in the suppliers' `Suggested.lean` on main:

- AsymptoticSpectra: `abstractRank` 80, `asympLE_iff_forall_mem_asymptoticSpectrum` 127, `isCompact_asymptoticSpectrum` 133, `flatRank` 380, `isStrassenPreorder_restrictLE` 386, `abstractRank_restrictLE` 392, `flatRank_mem_asymptoticSpectrum` 410, `asymptoticSpectrum_restrictLE_fin_two` 417, `mmTensor` 432;
- BilinearComplexityAndBorderRank: `IsBorderDecomp` 231, `isBorderDecomp_spec` 245, `wTensor` 270, `tensorRank_wTensor` 274;
- IntegralGeometryOfConvexBodies: `intrinsicVolume_smul` 158, `intrinsicVolume_linearIsometry` 174, `intrinsicVolume_of_subset_affineSubspace` 181, `surfaceArea_eq` 190, `isHausdorffContinuous_intrinsicVolume` 243, `intrinsicVolume_nonneg_and_mono` 542, `intrinsicVolume_one_eq_meanWidth` 559; `intrinsicVolume` and `intrinsicVolume_image_affineIsometryEquiv` are Tau Ceti declarations (TauCeti/Geometry/Euclidean/IntegralGeometry);
- MeanWidthAndCauchyFormulas: `realSupportFunction_spec` 64, `meanWidth_spec` 121; `realSupportFunction` and `meanWidth` are Tau Ceti declarations (TauCeti/Analysis/Convex/SupportFunction.lean, MeanWidth.lean:62).

## Ownership checks

These are `roadmaps grep --readme-only -i --fixed` over main and every open roadmap pull request. The bulk relayout pull request #5417 is left out where it only repeats main.

| Pattern | Result |
| --- | --- |
| "price system", "placed tensor", "upper price", "intersecting submodular", "first intrinsic volume", "shared-bit", "wire system", "combinatorial degeneration", "border restriction" | no match anywhere |
| "four-point condition" | ContinuumRandomTrees 1.3 (main) defines it for metric spaces; CATZeroSpaces (main) remarks on it; EquiangularLinesAndTwoGraphs uses a different four-point condition on two-graphs; L1MetricsAndTheCutCone (#3350) and InjectiveMetricSpacesAndTightSpans (#3911) use variants; CoarseGeometryOfGroupsDictionary (#6372) cites ContinuumRandomTrees. 9.2 needs only the instance at four parties, stated in the Conventions, so none is a supplier; Scope and ownership says so |
| "Positivstellensatz" | AsymptoticSpectra says in its library survey that Mathlib has no Positivstellensatz, and states none; MultivariateMomentProblemsAndPositivstellensatze, NonnegativePolynomialsAndSumsOfSquares and PositivstellensatzAndHilbertSeventeenth treat Positivstellensätze for real polynomials, and JacobiOperatorsAndIndeterminateMomentProblems and UniformQuantifierEliminationForRealClosedFields only refer to them; none states strict comparison in a Strassen preorder. 2.1 is new |
| "spectral point" | AsymptoticSpectra and BilinearComplexityAndBorderRank (suppliers, the same notion); the other hits are spectral points of operators or spaces (AutomorphicSpectralTheory, PerfectoidSpaces and others), unrelated |
| "half-perimeter", "curve lemma", "tripod" | unrelated uses (PlanarMaps; MorseTheory; Steiner trees, CAT(0) and tree geometry) |

MatroidOptimization owns submodular set functions through the Tau Ceti `TauCeti.IsSubmodular`; 7.1 adds the intersecting variant and compares the two. No roadmap on main or in an open pull request owns any notion of Layers 1–9.

## Open-PR suppliers flagged

None. All four suppliers are on main, and the design cites no open pull request.

**Supplier sections at open-PR heads.** `roadmaps list` shows a single open pull request touching any supplier: the bulk relayout #5417, which touches all four. `roadmaps show` at main and at #5417 was compared section by section, and then as whole files:

| Supplier sections | Open PRs | Result |
| --- | --- | --- |
| AsymptoticSpectra Conventions, §§1.1–1.3, 3.1–3.3 | #5417 | identical (the whole files differ only in the header line naming the revision) |
| BilinearComplexityAndBorderRank Conventions, §§2.1, 2.3 | #5417 | identical |
| IntegralGeometryOfConvexBodies §§1.2–1.4, 2.1, 5.2, 5.3 | #5417 | identical |
| MeanWidthAndCauchyFormulas §§1.1, 3.1 | #5417 | identical |

No open pull request drops or renumbers a cited id. No open pull request touches ArithmeticTensorPrices or ArithmeticTensorPricesPartII.

## Suspicious text

None was found in the filed issue, the supplier READMEs read or the source extractions read for this design. OAI26lib is machine-written; it was read as data and nothing was taken from it.
