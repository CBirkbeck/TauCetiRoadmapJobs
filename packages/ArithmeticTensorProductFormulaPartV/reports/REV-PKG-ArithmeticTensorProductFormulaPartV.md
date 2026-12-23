<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43966#issuecomment-7997665917 -->
Review (claude) of a8a4fb6

Verdict: needs_changes

**Source independence:** 17 passages compared with 3 sources (5 of OAI26, 6 of ATG, 6 docstrings of the library against the docstrings of `Suggested.lean`), none shared beyond formulas; largest share OAI26lib, 34 of 45 locators; contents compared with OAI26lib's file list: independent (the library has no order of contents; the layer order is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

**Research link:** Layers 2 and 4–6 are the form for classes of pseudometrics of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 stand in place of Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Summary says that this part proves the mesh hypothesis of ArithmeticTensorProductFormulaPartVI; it proves it only where some ℝ^k with k ≥ 1 carries no flat over ℚ.

   A reader of ArithmeticTensorProductFormulaPartVI who follows the Summary here concludes that (M) holds, which that roadmap is careful not to say. In the first paragraph of the Summary (line 3) the three statements "that earlier parts of the family state as hypotheses and this part proves" include "the mesh hypothesis of ArithmeticTensorProductFormulaPartVI". That hypothesis is unconditional: ArithmeticTensorProductFormulaPartVI §7.1 defines (M) as "for every r ≥ 1 there is a 𝒞_ℚ-mesh whose number of points is at least max(2, d)^r", and its remark on (M) ends "This roadmap does not say whether (M) holds". What the layers here prove is 6.4(e): meshes for a class that excludes the k-cube, hence for 𝒞_ℚ only if there is no flat over ℚ on ℝ^k for some k ≥ 1. The roadmap's own Downstream consumers section says it correctly ("where there is no flat over ℚ on ℝ^k for some k ≥ 1, this is (M)"), and so do ArithmeticTensorProductFormulaPartVII §11.3 ("give (M) only where a flat fails") and ArithmeticTensorProductFormulaPartIX §2.2 ("the meshes behind the instance of the strategy class where a flat fails"). The barrier class and the orientation class are implications in their owners' texts and are proved here in full, so only the middle item is wrong.

   The smallest change: in that sentence write "the mesh hypothesis of ArithmeticTensorProductFormulaPartVI where some ℝ^k with k ≥ 1 carries no flat over ℚ". Tested on the instance: with that clause the sentence is 6.4(e) with 1.3(vi) and 2.3(e), and no longer asserts (M) for a 𝒞_ℚ that contains every cube.

2. **F02** (P2) Two Checks of 4.3 assert that Gain fails for small ρ, which is false when τ < 0.

   The Checks are there to show which parameters the definition of Gain excludes, and as written they exclude too much. Gain_𝒞(k, ρ, τ) quantifies over w > 0 such that d is concentrated at τ·w. A scatter is at least 0, so for τ < 0 no member is concentrated at τ·w < 0 and Gain_𝒞(k, ρ, τ) holds vacuously for every class, every k and every ρ. Computed on the two instances:

   - In the Check "The zero class" (line 421): "It fails for ρ < 0: at k = 1, G = ℤ/2, d = 0 and w = 1 the conclusion reads 0 ≤ ρ." At ρ = −1, τ = −1 the hypothesis reads scatter = 0 ≤ τ·w = −1, which is false, so Gain_𝒞(1, −1, −1) holds.
   - In the Check "k = 1 and a nonzero member" (line 420): "Gain_𝒞(1, ρ, τ) would need 1 ≤ ρ, so it fails for every ρ < 1". At ρ = 1/2, τ = −1 the member with d(0, 1) = 1 is concentrated at 0 but not at τ·w = −1, so nothing is asked and Gain holds.

   The smallest change: add "and every τ ≥ 0" to each of the two sentences ("It fails for ρ < 0 and τ ≥ 0"; "it fails for every ρ < 1 and τ ≥ 0"). The first sentence of the zero-class Check ("holds for every ρ ≥ 0 and every τ") is true as it stands. Statement (e) has τ > 0 and is not affected.

**Summary.** The package is sound in its stated results: every statement I recomputed holds, `Suggested.lean` elaborates with `sorry` as the only warning, the two units for CATZeroSpaces elaborate when appended to that roadmap's Lean file, and every supplier citation resolves. Two sentences beside the results are false as written and need one clause each: the Summary says this part proves the mesh hypothesis of ArithmeticTensorProductFormulaPartVI, which 6.4(e) gives only where a flat fails (R01), and two Checks of 4.3 say that the gain fails for small ρ without the condition τ ≥ 0 under which that is true (R02). There are four small corrections and no format note.

## C01 — The Needs lines of 3.1 and 4.1 cite the two added sections by a layer and a description, while the same sections are cited as CATZeroSpaces §5.3 and §1.4 everywhere else.

The Needs line of 3.1 (line 304) reads "CATZeroSpaces Layer 5 (its section on the flat strip for two flats, which this roadmap adds)" and that of 4.1 (line 365) "CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality, which this roadmap adds)". The units now exist with their ids (`additions.json` gives 5.3 and 1.4, both free in CATZeroSpaces on main), and the route of 3.1, the Dependencies paragraphs of Layers 3 and 4, Scope and ownership and the supplier contracts all write §5.3 and §1.4. A reader scheduling from the Needs lines gets a whole layer where one section is used. Write "CATZeroSpaces §5.3" and "CATZeroSpaces §1.4" there, as the Dependencies paragraphs do.

## C02 — The third Check of the added CATZeroSpaces §5.3 is headed "(H2) is needed", but its instance violates (H3) as well, so it shows only that (H1) alone does not give the conclusion.

In ℝ² with the ℓ∞ distance, f x = (x, 0) and g y = (y, 1), take p = f 0 = (0, 0), q = g 1 = (1, 1), r = g 2 = (2, 1), s = f 1 = (1, 0). Then d(p, r)² + d(q, s)² = 4 + 1 = 5, while d(p, q)² + d(q, r)² + d(r, s)² + d(s, p)² = 1 + 1 + 1 + 1 = 4, so (H3) fails at four points of the two flats. The computations the Check gives are right (D = 1, d(f 1, g 0)² = 1 ≠ 2, and (H2) fails with 1 > 3/4). Either head it "(H1) alone is not enough", or give an instance in which (H1) and (H3) hold; I did not find one, and do not know whether (H2) follows from the other two.

## C03 — The Check "(f) needs exclusion" of 2.3 names "the Euclidean class of ℝ^k (1.4(x))", which exists only given a flat over some field on ℝ^k.

1.4(x) takes a flat on ℝ^j as a hypothesis, and the roadmap has one unconditionally only for j ≤ 2 in characteristic 0. An unconditional witness is at hand: at k = 1 the line class of 1.4(ix) contains the distance of Q_1 exactly, with d² = |s Δ t|, so no η > 0 separates its members from the cube. Say "for instance at k = 1 in the line class", as the Check of 7.1 does for its own instance.

## C04 — The second worked example calls 0.64 + (x − y)² "the cross distances"; these are the squared cross distances.

In Worked examples (line 994), "the cross distances are 0.64 + (x − y)², as 3.1 says": 3.1(b) and its Check give d(f x, g(o + y))² = 0.64 + (x − y)². At x = y the distance is 0.8, not 0.64. Insert "squared".

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartV/Suggested.lean`, from the content repository: exit 0, five warnings, each "declaration uses `sorry`" (the five theorems); no `set_option`, no sorried data, one import (`Mathlib.Analysis.InnerProductSpace.PiL2`). The two addition files, appended to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` on main in a copy outside the repository, elaborate with `sorry` as the only warning (three new theorems).

**One-tactic probe, all five sorried theorems.** Each `sorry` replaced by `first | rfl | infer_instance | simp | simp_all | tauto`: all five fail. No padding. `#check @name` on the five theorems, `HasGain` and `Frame.IsValid`: every binder of the README statement is in the elaborated type (`IsWireMetricClass C`, `1 ≤ k`, `ExcludesCube C k` or `C (k + 1)`, `1 ≤ r`, `0 < η`); nothing changed.

**Headline theorems.** From the Summary: a cube forces a flat (2.3(e), `isMember_cubeDist_iff`) and uniform separation (2.3(f), `exists_pos_forall_isMember_cube`); the gain (4.3(e), `exists_hasGain`); meshes (6.4(e), `exists_isMesh`); valid frames (7.3(iii), `exists_frame_isValid`); the barrier with soundness and the obstruction (10.1, 8.3(a), 9.3), named in the module docstring as not statable. I checked the reason: exact prices, views, paid functions, thermal families, dual-test prices, scales and trips have declarations only in the Lean files of roadmaps that are still pull requests, not in the pinned Mathlib or Tau Ceti, and a file may not import those. All 25 backticked names the README gives as this roadmap's own are declared.

**Adversarial table** (sampled targets, headlines, and what the remarks touch).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(iii) quadrilateral | unit square, Euclidean and ℓ¹ | Euclidean 2 + 2 = 4 = 1+1+1+1; ℓ¹ 4 + 4 = 8 > 4; route: 4d(m,c)² + d(a,b)² ≤ 2d(a,c)² + 2d(b,c)² summed with d(c,e)² ≤ 2d(c,m)² + 2d(m,e)² | holds; ℓ¹ excluded | none |
| 1.3(c) insertion | I ⊔ {∗}, left inverses ∗ ↦ a, ∗ ↦ b | q(E_a∗) ≤ (1−t)·0 + t·d(a,b); q(E_∗b) ≤ (1−t)·d(a,b); triangle forces both equalities | holds | none |
| 1.3(vii) ⊆ | S = ℝ, a = 0, t = {0, 1} | ρ(2) = 1, ρ(−1) = 0, d = 1 ≤ D(2, −1) = 2 + 3 + 1 = 6 | holds | none |
| 1.4(viii), (ix) | empty class, zero class, Q_2, reals 0, 1, 3, 7 | empty class: both sides vacuous; Q_2: √2 + √2 = 2.828 > 2; pair sums 5, 9, 9; crossing inequality rechecked in both cases \|δ\| ≥ 2tu and < 2tu | holds | none |
| 2.1(a) | zero member; q = \|x₁ − y₁\| on ℝ²; ℓ∞ | zero: only 0 exact; line: e₂ not hit (0 < 2t); ℓ∞: ‖t(1,1)‖∞ = \|t\| < √2\|t\|; sums: 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u+v)‖²; hit ⇒ exact: 4M‖v‖e + e² ≤ 4‖x‖² against the choice of M | holds | none |
| 2.3(e), `isMember_cubeDist_iff` | k = 0; k = 1, 2 in the zero, line and empty classes | k = 0: both sides "0 is a member"; zero class k = 1: both false; line class k = 1: both true, k = 2: both false; empty class: both false; M·√k = 2M‖corner(s)‖; e_i = corner({i}) + corner(all) | holds in both directions | none |
| 2.3(f), `exists_pos_forall_isMember_cube` | line class at k = 2 | four reals with two unit sides from one point: the two neighbours coincide (0 against 2) or are opposite (4 against 2) | a positive η exists | C03 on its Check |
| 3.1(a), (b) | two lines in ℝ²; crossing lines | √(0.09 + 0.64) = 0.854 ≤ 1, o = −0.3, D = 0.8; without the bound √2·\|z\| ≠ 0 | holds | C04 |
| 3.2(c) | k = 1, o = 1/2, axis (−1, 1) | ‖o‖ ≤ k·\|o_i\|; \|1/2 + l\| = 1/2 + l for l ≥ −1/2: equality; cube: D·(1 + \|Δ\|)^(1/2) = D·\|s Δ s′\|^(1/2) | holds | none |
| 4.1(a), added §1.4 | ℤ/8 with the 8th roots of unity; (ℤ/2)² | E(1) = 0.585786, E(2) = 2 > 1.171573; E(2) + E(0) = 2 ≤ 2.343146; square: 1, 1, 2 | exponent 2 needed; averaged form holds | none |
| 4.3(e), `exists_hasGain` | ℤ/2 with d(0,1) = 1; zero class; line class on (ℤ/2)²; τ < 0 | k = 2: shifts 1, 1 and (4+0+0+4)/4 = 2 = k·w, scatter 2; constants ρ = 0.9375, τ = 1/128; τ = −1: hypothesis 0 ≤ −w false, Gain vacuous | (e) holds; two Checks false for τ < 0 | R02 |
| 5.1(a) | P(3, 1, 1); W(2, 2) | 1 + 3 = 4 ≤ 16; ((1,1),(0,0)) has weight 1 | holds | none |
| 5.3(e) | A = e = 1 | n·c² = (32)²/n ≤ 1/2 iff n ≥ 2048 | holds | none |
| 6.2(a), (b) | j = 0, r = 2, n = 8, m = 4 | 4/8 = 1/2; step: w = ρ^j·A²/(rk), Gain gives ρ·k·w = ρ^(j+1)·A²/r | holds | none |
| 6.3(c), (d) | n = 2, b = 1, A² = 2 | ‖φ₁(00) − φ₁(11)‖² = 2 + 2 = 4 ≥ 3; n ≤ r·m < r·H gives r² ≤ (r⁴/n)·H | holds | none |
| 6.4(e), `exists_isMesh` | r = 3; empty class; hypercube in the line class | d ≤ 2^(2n), d³ ≤ 2^(6n) = 2^e; e = l²·q·(n₀ + s₀) ≥ s₀; mean deviation of the weight 1.5710, 2.2392, 3.1791, 4.5047 at e = 16, 32, 64, 128 | holds; not vacuous | R01 on the Summary |
| 7.1(ii) | two Euclidean copies at heights 0 and 1, k = 1, L = 10 | 11 against √101 + η = 10.0499 + η | exclusion needed | none |
| 7.2(i) | m = 1, L ≥ 4 | 2L·Σ(t_i − L) ≤ 8m³; sum of probes ≤ m·ς + 1 + m·L + 1 ≤ m·L + 3; one pair: 1 + L | holds | none |
| 7.3(iii), `exists_frame_isValid` | k = 1, η = 1/2; zero and empty classes | m = 7, L = 1372, (1/7)(7·1372 + 3) = 1372 + 3/7 ≤ L + 1/2; zero class: 0 ≤ 4k·h·M − k·L + η | holds | none |
| 8.1(c) | s = {0, 1} ⊂ ℝ¹; p = q; cold tariff | w = 1 = 2·1·(1/2); (λ/2)·ln\|Y\| = λ·ln√\|Y\|; 2n·ln 2 | holds | none |
| 8.3(a) | wire on 3 letters; negative cost; empty (mix) | 2·ln 2 = 1.386294 ≥ ln 3 = 1.098612; every rule at a negative cost returns 0; (mix) on ∅ at −5 pays the zero function | holds | none |
| 9.1(i)–(iii) | k = 0; k = 1 | width 2k + (2k + 2) = 4k + 2; 2k tips × n·ln 2; k = 0: price 0 | holds | none |
| 9.3 | k = 1, n = 100, t = 1; f = ret; k = 0 | b = 182, z ≥ 118, a ≤ 82; at 2: 2kn ≤ b + 2(4k + 2) = 2kn − (4k + 2), contradiction; k = 0: z ≥ 6, a < 0, \|1 − 2^z·j\| > 2^(−z) | holds | none |
| 10.1 | S = 11; k ≥ 1 | 1000·11 + 2 = 11002 ≤ 14641; r ≥ R ≥ 10^36·k ≥ 13k + 7; both hypotheses of 9.3 rederived from the trip | holds | none |
| 10.2 | scale built from M; Q = [R ≥ 2^M] | dS ≥ g⁴, 2^67 = 1.48·10^20 ≥ 6.7·10^19; g²·M < 2^M | holds | none |
| added §5.3 | ℓ∞ plane; ℝ² | (H2): 1 > 3/4; (H3) at f 0, g 1, g 2, f 1: 5 > 4; B = 0: ‖y‖ > 0 = B off the ball of radius 0 | statements hold; Check mislabelled | C02 |

**Supplier citations** (each opened at the head the section check read, or on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes | yes | the two laws and the four properties of a class |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | (f), CN at a fraction t, same convention for "fraction" |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (b) with no marks and s = 1 |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws, (c) compactness for every D on any set S, insertion |
| 1.3 | PlanarPricesInPositiveCharacteristic §§1.2, 4.2 | yes | yes | API "Pull-backs and multiples"; steps 1 and 3 of the route |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats and (F_d) |
| 1.4 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | 6.2(a); 8.4(d) for j ≤ 2 |
| 1.4 | PlanarPricesInPositiveCharacteristic §1.2; ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | pull-back of a flat |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | its Check "ℓ∞ is excluded"; used by the third Check only |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (a); third Check only |
| 3.1 | CATZeroSpaces Layer 5 (the added §5.3) | yes, as the unit of this package | yes | second statement, under (H1)–(H3); C01 |
| 4.1 | CATZeroSpaces Layer 1 (the added §1.4) | yes, as the unit of this package | yes | every finite abelian group; C01 |
| 6.1, 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | (a): connected involutions, centre property with mean ≤ 3 |
| 7.2, 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | frames, rows, pairs, chains, validity for prices, the orientation class |
| 8.1 | ArithmeticTensorProductFormula §§1.3, 2.1, 2.3, 3.1, 3.2 | yes | yes | w({x, y}) = ‖x − y‖, isometry invariance; laws (2), (4), (5); expansions |
| 8.2 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 3.1, 3.2 | yes | yes | cold tariff: operator norm 1 |
| 8.3 | ArithmeticTensorProductFormula §§1.3, 2.3, 3.1, 3.2 | yes | yes | exact prices: dilation and translation |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii): Fold(s, W(s) + (\|s\| + 1)·c_C) |
| 8.3 | ArithmeticTensorProductFormulaPartIV §§5.1, 5.2 | yes | yes | the eight rules; (ii) is the last sentence of 8.3(a) |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 4.1 | yes | yes | 4.1(b), (c); c_C = 0 means the flag is off, so the tariff is full |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3; ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | return rail paid at 2k·n |
| 9.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | yes | yes | (a), (c) upper bound, (d) clauses 1–3, 5, 6 |
| 9.3 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3; ArithmeticTensorProductFormulaPartIV §§2.1, 5.1, 7.2 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormula §§2.2, 3.1; ArithmeticTensorPrices §3.1; ArithmeticTensorProductFormulaPartIV §§2.1, 7.2 | yes | yes | third bullet of §3.1: real case with g ∈ ℤ |
| 10.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2, 14.1 | yes | yes | 7.2(b) for dim E ≥ 1; 14.1 for families dense at infinity |
| 10.1 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 7.4, 8.1 | yes | yes | (B) for k ≥ 2 |
| 10.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2 | yes | yes | every bound rederived from the five inequalities |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | truncated and real costs agree for k ≥ 1 |

The comparisons (ContinuousRankLatticesAndFiltrationsPartII §5.1, RandomMatrices §2.1, BooleanFunctionAnalysis §2.3) exist and state what is compared: the cube inequality under the quadrilateral inequality, Efron–Stein, and the Poincaré inequality on the cube.

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Topology/MetricSpace/CATZero.lean), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (Topology/MetricSpace/CATZero/Geodesic.lean), `TauCeti.isGeodesicSegment_lineMap` and `TauCeti.IsGeodesicSegment.comp_isometry` (Topology/MetricSpace/Length.lean). Mathlib: `Finset.exists_le_of_expect_le` (Algebra/Order/BigOperators/Expect.lean), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (Topology/Compactness/Compact.lean), `isCompact_Icc` and `IsCompact.exists_isMinOn` (Topology/Order/Compact.lean), `MeasureTheory.Measure.support` and `MeasureTheory.Measure.support_mem_ae_of_regular` (MeasureTheory/Measure/Support.lean), `Nat.clog` (Data/Nat/Log.lean), `hammingDist` (InformationTheory/Hamming.lean), `EuclideanSpace.single` (Analysis/InnerProductSpace/PiL2.lean), `Ultrafilter.of` (Order/Filter/Ultrafilter/Defs.lean). All exist.

**Sources: the sample.** The fifteen sampled targets and the manuscripts' locators.
- OAI26: inequality (4.5) and Section 4.4 on printed pp. 22–23 (OAI26 lines 994, 999–1023); Definition 11.1 on p. 54 (line 2480); Proposition 11.2 and Lemma 11.3 on p. 55 (lines 2504, 2533). Each says what the README reports of it: (4.5) from the midpoint of a diagonal; the Poincaré bound V ≤ γ·E_G for graphs of bounded degree; B_(r+s) ≤ B_r + B_s by averaging (line 2544).
- ATG: Lemma 5.6 and Proposition 5.7 on p. 15 (ATG lines 736, 740; the last sentence of 5.7 is the uniform separation); Theorem 6.1 on p. 18 (line 887); Lemma 7.1 on p. 23 (line 1096); Theorem 8.1 on p. 27 (line 1312); Corollary 8.5 on p. 33 (line 1669), with the bound 2E − O_k(1 + log₂(1 + B/E)).
- OAI26lib, read at commit 25d68c0 from the authors' repository, file by file: every declaration the Locators lines of 1.3, 2.1, 2.3, 3.1, 3.2, 4.1, 5.1, 6.2, 6.3, 6.4, 7.1, 7.2, 8.1, 8.3 and 9.1 name exists in the file named (22 files, 157 names). Statements compared with the README: Euc/Gain.lean (exclusion, Gain, gain: ρ ∈ (0, 1), τ > 0, 0 < k), Euc/Mesh.lean (Mesh, MeshAPI: 0 < k, flat fails, 0 < r, e ≥ start, d^r ≤ 2^e), Euc/Frame.lean (Frame, Valid, FrameAPI: 1 ≤ k, no flat in k + 1), Euc/Parallel.lean (Strip, cross, meet, Strip.lit with 1 ≤ k), Euc/Fill.lean (axis_limit, Contract.fill), Euc/Iterate.lean (stage, small_mean), Euc/Polish.lean (polish, walk, prepay), Euc/Word.lean (degree: 2^(n + b·m)), Barrier/Bit.lean (wire, width_ball: 2·k·r), Barrier/Rail.lean (pad: 4k + 2 for c ≤ 1; upper; rail), TripSpec.lean (pole at true is +e_i), Euc/Parallel.lean (lamp at true is −l), as the Conventions say.

**Supplier-order audit.** Dependency check: `depcheck: 96 roadmaps, 422 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), with the eight suppliers that are still pull requests read at their heads. Every `*Needs:*` line read; no citation of ArithmeticTensorProductFormulaPartVII or ArithmeticTensorProductFormulaPartIX as a supplier (they are named as consumers only); no gap wording anywhere in the package.

**Supplier additions.** `additions.json` has a record for each of the two planned statements. Ids 1.4 and 5.3 are the next free ids of Layers 1 and 5 of CATZeroSpaces on main, and that README names neither as unused. Both units take the form of the last unit of their layer, carry a `*Needs:*` line, no source line and no record line; their statements follow from the sections cited (routes recomputed in the table above). Neither is stated in CATZeroSpaces, CATZeroSpacesPartII (which has the product decomposition for parallel lines), Mathlib or Tau Ceti.

**Duplication audit.** By object, in the pinned libraries and with the roadmaps' search on "averaged quadrilateral", "two flats", "parallel flats", cube exclusion and Enflo: no second owner. `IsBusemannConvex`, `SatisfiesCrossingInequality` and `IsWireMetricClass` restate ArithmeticTensorPricesPartII in this roadmap's namespace, with different fully qualified names; a file may not import that roadmap.

Overlap check: read ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorPrices, CATZeroSpaces; shared objects, each with one owner that this roadmap cites: scales, largeness, closeness, paid functions, the rail view, the return rail and trips (ArithmeticTensorProductFormulaPartIV); frames and the orientation class as a statement (ArithmeticTensorProductFormulaPartVIII §0.7); the CN inequality for classes (ArithmeticTensorProductFormulaPartIII §6.1(a), through ArithmeticTensorProductFormulaPartII §4.5(f)); flats (ArithmeticTensorProductFormulaPartIII §2.1); P-closeness (ArithmeticTensorPrices §3.1); the CN, quadrilateral and Busemann inequalities (CATZeroSpaces). ArithmeticTensorProductFormulaPartIX consumes §§6.4(e), 7.3(iii) and 10.1, which exist.

Downstream use: the orientation class of ArithmeticTensorProductFormulaPartVIII §0.7, 5 clauses: frame of dimension k → ArithmeticTensorProductFormulaPartVIII §0.7; (F_(k+1)) fails → ArithmeticTensorProductFormulaPartIII §2.1; failure gives exclusion of the (k + 1)-cube by 𝒞_ℚ → 2.3(e) with 1.3(vi); a valid frame for the class → 7.3(iii); every d_p on every set S is a member → 1.3(vi).

Downstream use: (M) of ArithmeticTensorProductFormulaPartVI §7.1 where a flat fails, 4 clauses: 𝒞_ℚ-mesh → ArithmeticTensorProductFormulaPartVI §6.1(a); no flat on ℝ^k, k ≥ 1 → 2.3(e) with 1.3(vi); mesh with 2^e ports and d routes → 6.4(e); 2^e ≥ max(2, d)^r → 6.4(e) at s₀ = r.

Downstream use: the barrier class (B) of ArithmeticTensorProductFormulaPartIV §8.1, 6 clauses: scale of dimension k → ArithmeticTensorProductFormulaPartIV §1.1; (F_k) → ArithmeticTensorProductFormulaPartIII §2.1; exact anchor → ArithmeticTensorProductFormulaPartIII §7.2(b); thermal family at t = 1/E → ArithmeticTensorProductFormulaPartIII §14.1; no trip → 10.1 with 9.3 and ArithmeticTensorProductFormulaPartIV §7.4; Large_k → 10.2 and ArithmeticTensorProductFormulaPartIV §1.2.

Source independence: 17 passages compared with 3 sources (5 of OAI26, 6 of ATG, 6 docstrings of the library against the docstrings of `Suggested.lean`), none shared beyond formulas; largest share OAI26lib, 34 of 45 locators; contents compared with OAI26lib's file list: independent (the library has no order of contents; the layer order is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

Research link: Layers 2 and 4–6 are the form for classes of pseudometrics of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 stand in place of Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

Filed text: 10 sections compared; departures: none. Sections 1–10 of the filed text (board issue 40863) are carried in Layers 1–10 with their statuses. The filed definitions of meshes and frames are carried as citations of ArithmeticTensorProductFormulaPartVI §6.1(a) and ArithmeticTensorProductFormulaPartVIII §0.7, which state them with the same clauses; the filed addition to ArithmeticTensorPricesPartII §6.2 is stated in 2.3(e), that roadmap being a pull request; the two filed additions to CATZeroSpaces are the units §1.4 (stated for every finite abelian group, the filed exponent-2 form following from it in the unit) and §5.3. Beyond the filed text: 1.3(c) and (vii), 1.4(viii)–(x) as statements, 2.3(g), 9.2(vi), the general-field form of 8.2(b), the notation sections 8.4, 9.4, 10.2 and 10.3, the Lean file.

## Not verifiable

- The library files behind sections outside the sample (Layers 8–10 beyond 8.1, 8.3 and 9.1: Barrier/Adeled.lean, Barrier/Obstruction.lean, Scale.lean, Near.lean, Goal.lean, T/Cloud/Support.lean, T/Exact/Exists.lean, T/Parity/Correction.lean) were not opened; their statements were checked as mathematics against the suppliers, not against the library.
- Nothing of the library was built; the README does not rest any statement on that.

Automatic checks set aside as false positives: the lead that CATZeroSpaces has no §5.3 (it is the unit this package adds, and §1.4 likewise); the lead that `Frame.catalyst` occurs nowhere in the libraries (it is declared in `Suggested.lean`).

## Source issues

- none

## For the human reviewers

- Licence: `Frame` in `Suggested.lean` shares its name and the field names M, L, h, m, Site, diode, mark, cap, splice, cap_pos, splice_pos with the structure Frame of openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Euc/Frame.lean (Apache-2.0); other fields and all statements are worded differently.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8a4fb68227f94b4603af1daa96110bd3e401a69", "job": "REV-PKG-ArithmeticTensorProductFormulaPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
