<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43966#issuecomment-8002354570 -->
Review (claude) of 49a97c1

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources (5 of OAI26, 6 of ATG, 5 docstrings and statements of the library against those of `Suggested.lean`), none shared beyond formulas and one phrase of seven words in the description of OAI26 Definition 11.1; largest share OAI26lib, 32 of 43 locators; contents compared with OAI26lib's file list: independent (the library has no order of contents; the layer order is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

**Research link:** Layers 2 and 4–6 are the form for classes of pseudometrics of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 stand in place of Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: both findings of the first round are repaired, the passages the repair changed are true as recomputed, and nothing else in the package states false mathematics or lacks an owner. `Suggested.lean` elaborates with `sorry` as the only warning, the two units for CATZeroSpaces elaborate when appended to that roadmap's Lean file on main, and every supplier citation resolves at the suppliers' present heads. There is one small correction (a Check of 4.3 leaves k implicit where its claim needs k ≥ 1) and one format note, neither blocking.

## C01 — The zero-class Check of 4.3 says that the gain "fails for ρ < 0 and τ ≥ 0" without saying for which k; at k = 0 it holds.

A reader who takes the sentence for every k, as the two sentences around it are meant ("Gain holds for every ρ ≥ 0 and every τ" before it, "Gain_𝒞(k, ρ, τ) holds for every class and every ρ" after it), is told something that fails at k = 0. In the Check "The zero class" of 4.3 (line 421): for k = 0 the family a_1, …, a_k is empty, its sum is 0, shift_(d²)(0) = 0, and the conclusion reads 0 ≤ ρ·0·w = 0, which holds for every ρ, also ρ = −1 with τ = 0. The witness the sentence then gives is at k = 1 and is right (d = 0, w = 1: hypothesis 0 ≤ τ, conclusion 0 ≤ ρ, false for ρ < 0), and the same computation works for every k ≥ 1 (conclusion 0 ≤ ρ·k·w). Write "For k ≥ 1 it fails for ρ < 0 and τ ≥ 0". Statement (e) has k ≥ 1 and is not affected.

## N01 — In 6.3 the constant A is not introduced.

"Let k ≥ 1 and A > 0" stands at the head of 6.2 and 6.3 opens with "Let n ≥ 1" only (line 554), so in 6.3(c) the reader has to carry A over from the section before. (c) holds for every real A (at A = 0 it says that d ≤ 1 gives d ≤ 0 + 2); a clause "A a real number" in 6.3 would settle it.

## Verified sound

**The first round's remarks, one by one.**

- Finding 1 (the Summary claimed the mesh hypothesis outright): repaired. The Summary now reads "the mesh hypothesis of ArithmeticTensorProductFormulaPartVI where some ℝ^k with k ≥ 1 carries no flat over ℚ". Read against ArithmeticTensorProductFormulaPartVI §7.1 at its head ((M) is (M_𝒞) for 𝒞 = 𝒞_ℚ, unconditional) and 6.4(e) here: at s₀ = r, e ≥ r and d^r ≤ 2^e give 2^e ≥ max(2, d)^r. The other two items of that sentence are implications in their owners' texts (ArithmeticTensorProductFormulaPartIV §8.1(B): "for every k ≥ 2, if (F_k) holds, then Large_k(Trip fails)"; ArithmeticTensorProductFormulaPartVIII §0.7: "for every k ≥ 1, if (F_(k+1)) fails, then …") and are proved in full by 10.1 and 7.3(iii). No other sentence of the package claims (M).
- Finding 2 (two Checks of 4.3 false for τ < 0): repaired. "it fails for every ρ < 1 and τ ≥ 0" and "It fails for ρ < 0 and τ ≥ 0 … For τ < 0 no member is concentrated at τ·w, since a scatter is at least 0, so Gain_𝒞(k, ρ, τ) holds for every class and every ρ". Recomputed in the table below; C01 is what remains of the second sentence.
- First small correction (the Needs lines of 3.1 and 4.1 name the added sections by layer and description): not changed, and the repair's reason holds. I rewrote the two lines as "CATZeroSpaces §5.3" and "CATZeroSpaces §1.4" in a copy and ran the section check on it: it answers `UNRESOLVED: … README.md:304: CATZeroSpaces §5.3: not in the README` and `UNRESOLVED: … README.md:365: CATZeroSpaces §1.4: mentioned in the README, never defined`, because the units are not in CATZeroSpaces until the port applies them. The lines name one section each in words. Not raised again; the port can write the § form once the units stand in the supplier.
- Second small correction (heading of the third Check of the added §5.3): repaired. "(H1) alone is not enough: … (H1) holds, since `d(f a, g b) = max(|a − b|, 1)` and `u ↦ max(|u|, 1)` is convex … and (H3) fails at `f 0, g 1, g 2, f 1`". Recomputed below.
- Third small correction (2.3's Check named a class that exists only given a flat): repaired. "At k = 1 in the line class, which does not exclude the 1-cube (1.4(ix)), the pull-back of the distance of ℝ along ∅ ↦ 0, {1} ↦ 1 realises d² = |s Δ t| exactly"; the Euclidean class is kept "given a flat on ℝ^k". The same pattern in 3.2 now reads "over a field of characteristic 0 (1.4(x), with the status 1.4 gives it)".
- Fourth small correction ("cross distances"): repaired: "the squared cross distances are 0.64 + (x − y)²".

Each repaired pattern looked for in the rest of the package: no other sentence asserts that Gain fails; the Checks headed "… is needed" (1.2(v), 2.1, 2.3(g), 3.1, 3.2, 4.1, 4.3, 7.1) each give an instance in which the named hypothesis fails and the conclusion fails, recomputed; the three instances that exist only given a flat (1.3 "The plane", 3.2, 7.1) say so; no other distance is written for its square.

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartV/Suggested.lean`, from the content repository: exit 0, five warnings, each "declaration uses `sorry`" (lines 125, 132, 167, 194, 310). No `set_option`, no sorried data, one import (`Mathlib.Analysis.InnerProductSpace.PiL2`, which exists at the pin). The two addition files, appended to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` as it is on main in a copy outside the repository: exit 0, `sorry` the only warning (three new theorems).

**One-tactic probe, all five sorried theorems.** Each `sorry` replaced by `first | rfl | infer_instance | simp | simp_all | tauto | exact?`: all five fail (three with "`exact?` could not close the goal", two with unsolved goals). No padding. `#check @name` on the five theorems and `#print` of `HasGain` and `Frame.IsValid`: every binder of the README statement is in the elaborated type (`IsWireMetricClass C`, `1 ≤ k`, `ExcludesCube C k` or `C (k + 1)`, `1 ≤ r`, `0 < η`), the coefficient k/m of (chain) is a real quotient `↑k / ↑F.m`, and the 25 backticked names the README gives as this roadmap's own are the 25 declarations of the file.

**Headline theorems.** From the Summary: a cube forces a flat (2.3(e), `isMember_cubeDist_iff`) with uniform separation (2.3(f), `exists_pos_forall_isMember_cube`); the gain (4.3(e), `exists_hasGain`) and meshes (6.4(e), `exists_isMesh`); valid frames (7.3(iii), `exists_frame_isValid`); the barrier with soundness and the obstruction (10.1, 8.3(a), 9.3), named in the module docstring as not statable. The reason holds at the pin: a search of the pinned Tau Ceti for tariffs, exact prices, dual-test prices, thermal families, scales, paid functions and the return rail finds no declaration, and a file may not import a roadmap's module.

**Adversarial table** (the passages the repair changed, the sampled targets, the headlines).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, (M) clause | 6.4(e) at s₀ = r; a class containing every cube | e ≥ r and d^r ≤ 2^e give 2^e ≥ max(2^r, d^r); with a flat in every dimension 6.4(e) has no instance for 𝒞_ℚ | matches 6.4(e) with 2.3(e), 1.3(vi) | none |
| 4.3 Check, k = 1 | ℤ/2, d(0,1) = 1, w = 1, (ρ, τ) = (1/2, 0), (1/2, −1) | τ = 0: scatter 0 ≤ 0, shift 1 ≤ 1, conclusion 1 ≤ 1/2 false; τ = −1: 0 ≤ −1 false, nothing asked | fails exactly for τ ≥ 0 | none |
| 4.3 Check, zero class | d = 0, w = 1: (k, ρ, τ) = (1, −1, 0), (1, −1, −1), (0, −1, 0), (2, −1, 0) | (1, −1, 0): 0 ≤ −1 false; (1, −1, −1): hypothesis false; (0, −1, 0): 0 ≤ −1·0·1 = 0 true; (2, −1, 0): 0 ≤ −2 false | fails for k ≥ 1 only | C01 |
| 4.3 Check, concentration | line class, (ℤ/2)², d = \|wt x − wt y\| | shifts 1, 1, (4 + 0 + 0 + 4)/4 = 2; scatter of (4, 0, 0, 4) is 2; τ of (e) = θ/32 < 1/16 | holds | none |
| 4.3(e), `exists_hasGain` | route with θ < min(η, k); k = 2, η = 1/2, θ = 1/4; empty class | 4^k·τ·w + θ·w/2 = θ·w < η·w; ρ = 0.9375, τ = 1/128; empty class: no member, Gain vacuous | holds | none |
| 2.3 Check, (f) needs exclusion | line class at k = 1 | d(∅, {1})² = 1 = \|{1}\|, so \|d² − \|s Δ t\|\| = 0 ≤ η for every η | conclusion of (f) fails without exclusion | none |
| 2.3(e), `isMember_cubeDist_iff` | k = 0; zero, line and empty classes at k = 1, 2 | k = 0: both sides "0 is a member"; zero class k = 1: both false; line class k = 1: both true, k = 2: both false; empty class: both false; e_i = corner({i}) + corner(all); M·√k = 2M·‖corner(s)‖ | holds in both directions | none |
| 2.3(f), `exists_pos_forall_isMember_cube` | empty class; line class at k = 2 | empty class: no member, any η; line class: four reals have two equal largest pair sums, Q_2 has 2, 2, 2.828 | holds | none |
| 3.2 Check, exclusion | f x = (x, 0), g y = (y + 0.3, 0.8) | o = −0.3, D = 0.8 > 0, squared cross distances 0.64 + (x − y)² | holds, condition explicit | none |
| added §5.3, third Check | ℓ∞ plane, f x = (x, 0), g y = (y, 1) | (H1): max(\|(1−t)u + t·u′\|, 1) ≤ (1−t)·max(\|u\|, 1) + t·max(\|u′\|, 1); (H2): 1 > 1/2 + 1/2 − 1/4; (H3): 4 + 1 = 5 > 4; d(f 1, g 0)² = 1 ≠ 2 | as the Check now says | none |
| added §5.3, route | B = 0; general B | off the ball of radius 2B: ‖y‖ − B > B; (H3) at f x, f y, g(o + y), g(o + x): 2D² + 2‖x − y‖² | holds | none |
| added §1.4 | ℤ/8, eighth roots of unity; (ℤ/2)² | E(1) = 0.585786, E(2) = 2 > 1.171573, E(2) + E(0) = 2 ≤ 2.343146; square: 1, 1, 2 | holds; exponent 2 needed for the second form | none |
| 1.4(viii)–(x) | empty, zero and line classes; reals 0, 1, 3, 7; j = 0 | empty class excludes Q_0; pair sums 5, 9, 9; Q_2: 2, 2, 2.828; Gram matrix of the edges from ∅ is the identity | holds | none |
| 2.2(d) | S = {a, b}, d = 1, f = 0, 2 | clamp onto [0, 1]: q(0, 2) = 1, q ≤ \|x − y\| | holds | none |
| 5.1(a) | P(3, 1, 1); W(2, 2) | 1 + 3 = 4 ≤ 2^4; ((1,1),(0,0)) has weight 1 | holds | none |
| 5.2(b), (c) | n = b = 1, g = c·x; the route's constants | c² = n·c²; e·u ≤ u² + e²/4, so e²/4 + e²/8 = 3e²/8 ≤ e²/2; variance route e/√2 + e/8 = 0.832·e | holds | none |
| 6.2(a), (b) | j = 0, r = 2, n = 8, m = 4; the step | 4/8 = 1/2; w = ρ^j·A²/(rk) and ρ·k·w = ρ^(j+1)·A²/r; 2d ≤ 1 + d² | holds | none |
| 6.3(c), (d) | n = 2, b = 1, A² = 2; A = 0 | (2/2)·2 + 2 = 4 ≥ 3; links of length 1 give d ≤ d′ + 2; n ≤ r·m < r·H gives r² ≤ (r⁴/n)·H; A = 0: d ≤ 1 ≤ 0 + 2 | holds | N01 |
| 6.4(e), `exists_isMesh` | r = 3; empty class | d ≤ 2^(n + l·m) = 2^(2n), d³ ≤ 2^(6n) = 2^e; empty class: coordinate flips, e^r ≤ 2^e for large e | holds | none |
| 7.1(ii) | Euclidean copies, k = 1, L = 10 | 1 + 10 = 11 against √101 + η = 10.0499 + η | exclusion needed | none |
| 7.2(i) | m = 1, L ≥ 4; general chain | d(X_(i⁻), X_i) ≤ 2, d(Y_i, X_i) ≤ L, d(Y_i, ref) ≤ 2i + 1; 2L·Σ(t_i − L) ≤ 8m³; (m − 1)·ς + 1 + m·L + 1 ≤ m·L + 3 | holds | none |
| 7.3(iii), `exists_frame_isValid` | k = 1, η = 1/2; large and small deficit | m = 7, L = 1372, 1372 + 3/7 ≤ 1372.5; large deficit: 1 − h·ε < −k·L | holds | none |
| 8.1(c) | s = {0, 1} ⊂ ℝ¹ | √(2π)·𝔼\|g\| = 2; w = 1 = 2·1·(1/2); 2n·ln 2 at distance 2 | holds | none |
| 8.2(b), 8.4 | pure function; (mix) on ∅ at −5; wire on 3 letters; (place) by 2 | H(U, 1) = 0; −5 + 8k·r·0 = −5 pays the zero function; ⌈log₂ 3⌉ = 2; cost 1 becomes 2 = price (2 + 0)·ln 2 in bits | holds | none |
| 9.2(iv), (v) | T = (3, 4) at 2; all-ones on 4 points | ‖T‖₂ = max(1, 1/4) = 1; 2^0·4^(1/2) = 2 = 2^(0+1); (v): one negative term, the others ≤ 0 | holds | none |
| 9.3 | k = 1, n = 100, t = 1; k = 0 | b = 182, z = 118, a ≤ 82; place 2 needs t·z ≥ 2(4k + 2), given 3(4k + 2); 2k·n ≤ 2k·n − (4k + 2) contradiction; k = 0: \|1 − 2^z·j\| ≥ 1 | holds | none |
| 9.4 | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | 0 ≤ 1/8; 1/16 ≤ 1/8; \|1 − 8j\| ≥ 1 > 1/8 | holds | none |
| 10.1 | the two hypotheses of 9.3 from a trip; S = 11 | (13k + 6)·E ≤ r·E; 2k·⌊E/r^900⌋ ≤ (E/r^500)/2; 1000·11 + 2 = 11002 ≤ 14641 | holds | none |
| 10.2, 10.3 | scale built from M ≥ max(k, g); Q = [R ≥ 2^M] | R ≥ g²·M ≥ 10^36·k; 2^67 = 1.48·10^20 ≥ 6.7·10^19; 2^200 ≥ 10^18·200⁴; g²·M < 2^M; S³ ≥ 900 so E ≥ r^900 | holds | none |

**Supplier citations** (each opened on main, or at the head of the open pull request that adds the roadmap, where the section check read it).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes | yes | the two laws; the four properties of a class; its `IsWireMetricClass` has the same seven fields as the one restated here |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | (f), at a fraction t, same convention |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (b) with marks, s ≥ 0, every finite-dimensional E |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws; (c) compactness for every D, insertion with two left inverses |
| 1.3 | PlanarPricesInPositiveCharacteristic §§1.2, 4.2 | yes | yes | API "Pull-backs and multiples"; steps 1 and 3 of the route |
| 1.3, 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats, (F_d), pull-backs (i) |
| 1.4 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4; PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | 6.2(a); 8.4(d) for characteristic 0 |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | its Check "ℓ∞ is excluded" (4 ≤ 0); third Check only |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (a); third Check only |
| 3.1 | CATZeroSpaces Layer 5 (the added §5.3) | as the unit of this package | yes | second statement, (H1)–(H3) |
| 4.1 | CATZeroSpaces Layer 1 (the added §1.4) | as the unit of this package | yes | every finite abelian group |
| 6.1, 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | (a): connected involutions, centre property with mean ≤ 3, for every pseudometric family |
| 7.2, 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | frames, rows, pairs, chains, validity for 𝒞_ℚ, the orientation class |
| 8.1 | ArithmeticTensorProductFormula §§1.3, 2.1, 2.3, 3.1, 3.2 | yes | yes | w({x, y}) = ‖x − y‖, isometry invariance; laws (2)–(6); expansions |
| 8.2 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 3.1, 3.2 | yes | yes | cold tariff, local matrices, law (4) |
| 8.3 | ArithmeticTensorProductFormula §§1.3, 2.3, 3.1, 3.2 | yes | yes | exact prices: dilation, translation |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii): Fold(s, W(s) + (\|s\| + 1)·c_C) |
| 8.3 | ArithmeticTensorProductFormulaPartIV §§5.1, 5.2 | yes | yes | the eight rules; (ii) is the last sentence of 8.3(a) |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 4.1 | yes | yes | 4.1(b), (c); c_C = 0 means the flag is off |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3; ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | return rail paid at 2k·n |
| 9.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | yes | yes | (a); (c) upper bound; (d) clauses 1–3, 5, 6 |
| 9.3 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3; ArithmeticTensorProductFormulaPartIV §§2.1, 5.1, 7.2 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormula §§2.2, 3.1; ArithmeticTensorPrices §3.1; ArithmeticTensorProductFormulaPartIV §§2.1, 7.2 | yes | yes | real case of P-closeness with g ∈ ℤ |
| 10.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2, 14.1 | yes | yes | 7.2(b) for dim E ≥ 1; 14.1 for families dense at infinity |
| 10.1 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 7.4, 8.1 | yes | yes | (B) for k ≥ 2 |
| 10.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2 | yes | yes | g = 10^18, the five inequalities, four nested eventualities |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | its Conventions: quotients are floors, differences truncated |
| added §1.4 | CATZeroSpaces §1.3 | yes | yes | direction ⇒ of the quadrilateral characterization |
| added §5.3 | CATZeroSpaces §§1.3, 2.1 | yes | yes | with the three Tau Ceti declarations named |

The comparisons exist and state what is compared: ContinuousRankLatticesAndFiltrationsPartII §5.1 (the cube inequality), RandomMatrices §2.1 (Efron–Stein, which gives variance ≤ n·c² for a c-Lipschitz function), BooleanFunctionAnalysis §2.3 (variance ≤ total influence, which gives n·c²/4). The consumers cite sections that exist: ArithmeticTensorProductFormulaPartIX names §§10.1, 6.4(e) and 7.3(iii); ArithmeticTensorProductFormulaPartIV §8.1 names Layer 10 for (B).

**Library declarations opened at the pins** (name and file). Mathlib: `MeasureTheory.Measure.support` and `MeasureTheory.Measure.support_mem_ae_of_regular` (MeasureTheory/Measure/Support.lean), `MeasureTheory.Measure.Regular` (MeasureTheory/Measure/Regular.lean), `Finset.expect` (Algebra/BigOperators/Expect.lean), `Finset.exists_le_of_expect_le` (Algebra/Order/BigOperators/Expect.lean), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (Topology/Compactness/Compact.lean), `isCompact_Icc` and `IsCompact.exists_isMinOn` (Topology/Order/Compact.lean), `Nat.clog` (Data/Nat/Log.lean), `hammingDist` (InformationTheory/Hamming.lean), `EuclideanSpace.single` (Analysis/InnerProductSpace/PiL2.lean), `Ultrafilter.of` (Order/Filter/Ultrafilter/Defs.lean), `ProperSpace` (Topology/MetricSpace/ProperSpace.lean). Tau Ceti: `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Topology/MetricSpace/CATZero.lean), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (Topology/MetricSpace/CATZero/Geodesic.lean), `TauCeti.isGeodesicSegment_lineMap`, `TauCeti.IsGeodesicSegment.comp_isometry` (Topology/MetricSpace/Length.lean). All exist with the statements the README gives them.

**Sources: the sample.** The fifteen sampled targets, each against the library file its Locators line names (OAI26lib at commit 25d68c0), and the manuscripts' locators.

- 1.4: no locator, as the README says; its three statements recomputed (table).
- 2.2: Euc/Cube.lean, complete: injective f, p.d ≤ dist, gives a dominated price on ℝ^k that agrees on f(S). 5.1: Euc/Word.lean: card = 2^(b·n), cut, partition, degree ≤ 2^(n + b·m). 5.2: Euc/Scatter.lean: lip_step (0 ≤ c, bound n·c²), concentration (0 < e, 0 ≤ c, n·c² ≤ e²/2, modulus e/8).
- 6.2: Euc/Iterate.lean: stage (0 < k, 0 < A, 0 < ρ, 0 < τ, 0 < r, n = r·(k^j·m), bound ρ^j·A²/r), small_mean (q > 0, q ∣ n, mean ≤ 1). 6.3: Euc/Polish.lean: polish (cap A²/n·H + 1, conclusion ≤ q.d + 2), prepay (0 < r, n ≤ r·m, bound (r²)²/n·H + 1).
- 7.1: Euc/Beacon.lean: beacon_limit (1 ≤ k, no flat in k + 1, 0 < η, an ultrafilter, M → ∞, ε → 0, every x eventually in t), beacon. 7.2: Euc/Frame.lean (the structure, Fits, Pair, Chain, catalyst, credit = k·2M, probe, Valid with the two clauses as in the README) and Euc/Cycle.lean (Chain.probes: ≤ m·L + 3). 7.3: FrameAPI (1 ≤ k, no flat in k + 1, 0 < η) and its instance in Euc/Orientation.lean (m > 3k/η).
- 8.1: Barrier/Bit.lean: wire ((dist p q + c)·log card X, X nonempty), width_ball (≤ 2·k·r); T/Width/Basic.lean, ball. 8.2: Barrier/Sound.lean: Trace, extend (g with H.val L g ≤ bit a and g∘s = f). 9.2: Barrier/Adeled.lean: mass_fin, mass_inf (card X = 2^(2d), bound t·(z + d)), integral_fin, exists_good, integral_inf; T/Cloud/Support.lean, support_ae.
- 9.4: TripSpec.lean (pole at true is +e_i; railView; returnRail), Near.lean (Near), Barrier/Rail.lean (deck, pad ≤ 4k + 2 for c ≤ 1, upper, rail). 10.1: Barrier.lean (no_trip for every scale, with t = 1/E and the completions of ℚ; the instance of BarrierAPI), Goal.lean (BarrierAPI: 2 ≤ k, Flat k), T/Exact/Exists.lean (anchor_exists, for a nontrivial E), T/Parity/Correction.lean (Anchor.thermal). 10.2: Scale.lean (the 21 values, gap = 10^18, Large as four nested eventualities, Large.exists_scale).
- OAI26: inequality (4.5) and Section 4.4 on printed p. 22 (OAI26 lines 994, 999); Definition 11.1 on p. 54 (line 2480); Proposition 11.2 and Lemma 11.3 on p. 55 (lines 2504, 2533), with B_(r+s) ≤ B_r + B_s by averaging (line 2544). ATG: Lemma 5.6 and Proposition 5.7 on p. 15 (ATG lines 736, 740, the last sentence at 742–744); Theorem 6.1 on p. 18 (line 887); Lemma 7.1 on p. 23 (line 1096); Theorem 8.1 on p. 27 (line 1312); Corollary 8.5 on p. 33 (line 1669). Each says what the README reports of it. No locator was flagged as unverified by the author. All three works are in the manifest.

**Supplier-order audit.** Dependency check: `depcheck: 97 roadmaps, 417 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 1c3609c54a85 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with ArithmeticTensorPricesPartII, ArithmeticTensorProductFormula and its Parts II, III, IV, VI and VIII, and PlanarPricesInPositiveCharacteristic read at the heads of the pull requests that add them. Every `*Needs:*` line read: prerequisites only, no later part of the family as a supplier (Parts VII and IX appear as consumers only), no gap wording anywhere in the package.

**Supplier additions.** `additions.json` has one record for each of the two planned statements. In CATZeroSpaces on main, Layer 1 ends with 1.3 and Layer 5 with 5.2, and that README names neither 1.4 nor 5.3 as a section id, so both ids are the next free ones. Both units take the form of their layer's units ("Prove `name`: …", route, Checks, a `*Needs:*` line), cite no source, carry no record line, and their statements follow from the sections cited by the routes written in them (recomputed above). §1.4 is stated for every finite abelian group and §5.3 for every finite-dimensional real inner product space, the generality of the supplier. Neither is stated in CATZeroSpaces, in another roadmap (search of main and of the open roadmaps for the averaged quadrilateral inequality, two flats and parallel flats: no match), in Mathlib or in Tau Ceti.

**Duplication audit.** By object, in the pinned libraries and across the roadmaps: no second owner of cube exclusion, the gain, concentration on words, the existence of meshes, valid frames for a class, soundness of paid certificates, the obstruction or the barrier. `IsBusemannConvex`, `SatisfiesCrossingInequality` and `IsWireMetricClass` restate ArithmeticTensorPricesPartII under this roadmap's own namespace, field for field; `IsMesh` and `Frame` restate ArithmeticTensorProductFormulaPartVI §6.1(a) and ArithmeticTensorProductFormulaPartVIII §0.7, clause for clause, and the README says so. No declaration has the fully qualified name of one in another roadmap.

Overlap check: read ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorPrices, CATZeroSpaces; shared objects, each with one owner that this roadmap cites: scales, largeness, closeness, paid functions, the rail view, the return rail and trips (ArithmeticTensorProductFormulaPartIV); frames and the orientation class as a statement (ArithmeticTensorProductFormulaPartVIII §0.7); meshes as a definition (ArithmeticTensorProductFormulaPartVI §6.1); the CN inequality for classes (ArithmeticTensorProductFormulaPartIII §6.1(a), cited through ArithmeticTensorProductFormulaPartII §4.5(f)); flats (ArithmeticTensorProductFormulaPartIII §2.1); P-closeness (ArithmeticTensorPrices §3.1); the CN, quadrilateral and Busemann inequalities and the flat strip of two lines (CATZeroSpaces).

Downstream use: the orientation class of ArithmeticTensorProductFormulaPartVIII §0.7, 5 clauses: frame of dimension k → ArithmeticTensorProductFormulaPartVIII §0.7; (F_(k+1)) fails → ArithmeticTensorProductFormulaPartIII §2.1; failure gives exclusion of the (k + 1)-cube by 𝒞_ℚ → 2.3(e) with 1.3(vi); a valid frame for the class → 7.3(iii); every d_p on every set S is a member → 1.3(vi).

Downstream use: (M) of ArithmeticTensorProductFormulaPartVI §7.1 where a flat fails, 4 clauses: 𝒞_ℚ-mesh → ArithmeticTensorProductFormulaPartVI §6.1(a); no flat on ℝ^k, k ≥ 1 → 2.3(e) with 1.3(vi); a mesh with 2^e ports and d routes → 6.4(e); 2^e ≥ max(2, d)^r → 6.4(e) at s₀ = r.

Downstream use: the barrier class (B) of ArithmeticTensorProductFormulaPartIV §8.1, 6 clauses: scale of dimension k → ArithmeticTensorProductFormulaPartIV §1.1; (F_k) → ArithmeticTensorProductFormulaPartIII §2.1; exact anchor → ArithmeticTensorProductFormulaPartIII §7.2(b); thermal family at t = 1/E → ArithmeticTensorProductFormulaPartIII §14.1; no trip → 10.1 with 9.3 and ArithmeticTensorProductFormulaPartIV §7.4; Large_k → 10.2 and ArithmeticTensorProductFormulaPartIV §1.2. In Lean the first two statements are in `Suggested.lean` for every class (`exists_frame_isValid`, `exists_isMesh`); the third is not statable at the pins, for the reason checked above.

**Form.** No process words, pull-request numbers, dates, machine paths, HTML anchors or LaTeX delimiters in the README, the Lean file, the units or the manifest. `metadata.toml` has `topic = "math.MG"` and `core = true`, right for a roadmap in metric geometry. Every declaration has a docstring; `theorem` throughout.

Source independence: 16 passages compared with 3 sources (5 of OAI26, 6 of ATG, 5 docstrings and statements of the library against those of `Suggested.lean`), none shared beyond formulas and one phrase of seven words in the description of OAI26 Definition 11.1; largest share OAI26lib, 32 of 43 locators; contents compared with OAI26lib's file list: independent (the library has no order of contents; the layer order is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

Research link: Layers 2 and 4–6 are the form for classes of pseudometrics of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 stand in place of Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

Filed text: 10 sections compared; departures: none. Sections 1–10 of the filed text (board issue 40863) are carried in Layers 1–10 with their statements, statuses and citations. Carried as citations of their owners: meshes (ArithmeticTensorProductFormulaPartVI §6.1(a)) and frames (ArithmeticTensorProductFormulaPartVIII §0.7), with the filed clauses. Moved: the last sentence of the filed §8(b) is the last sentence of 8.3(a), which the Conventions say. The filed addition to ArithmeticTensorPricesPartII §6.2 is stated in 2.3(e), that roadmap being a pull request; the two filed additions to CATZeroSpaces are the units §1.4 (for every finite abelian group, the filed exponent-2 form following from it in the unit) and §5.3 (for every minimiser o, which gives the filed existence of o and D). The end goal of the filed text is the first paragraph of the Summary. Beyond the filed text: 1.3(c) and (vii), 1.4(viii)–(x) as statements, 2.3(g), 9.2(vi), the general-field form of 8.2(b), the notation sections 8.4, 9.4, 10.2 and 10.3, the Checks, the Lean file.

## Not verifiable

- Nothing of the library was built; it was read as text, file by file, and the README rests no statement on its being free of `sorry`.
- The library's proofs were not read line by line; statements and hypotheses were compared, and every route of the README was recomputed as mathematics.
- The repair's report says that another design plans a different section under the id CATZeroSpaces §5.3. The overlap report lists no second adder of that id and I could not read that plan at a head, so this was not checked; if it holds, the second to merge renumbers its addition and its citations.

Automatic checks set aside as false positives: the lead that CATZeroSpaces has no §5.3 (it is the unit this package adds); the lead that `Frame.catalyst` occurs nowhere in the libraries (it is declared in `Suggested.lean`); the same-name lead for `IsChain` (the declaration here is `Frame.IsChain` in this roadmap's namespace, a different object from Mathlib's `IsChain` of an order).

## Source issues

- none

## For the human reviewers

- Licence: `Frame` in `Suggested.lean` shares its name and the field names M, L, h, m, Site, diode, mark, cap, splice, cap_pos, splice_pos with the structure Frame of openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Euc/Frame.lean (Apache-2.0); other fields and all statements are worded differently.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "49a97c1ffab7e812185340f8971210aa30216f92", "job": "REV-PKG-ArithmeticTensorProductFormulaPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
