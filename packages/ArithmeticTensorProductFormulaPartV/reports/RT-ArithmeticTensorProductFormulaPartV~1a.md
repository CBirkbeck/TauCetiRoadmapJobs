<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43966#issuecomment-8003804489 -->
Red team round 1 pass a (claude) of 49a97c1

Verdict: accepted

**Source independence:** 15 passages compared with 3 sources (7 of the two manuscripts at the locators verified, 8 declarations and docstrings of the library), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent (no layer is one file and no file is one layer: Gain.lean feeds Layers 2 and 4, Frame.lean feeds 7.2 and 7.3, Layer 6 draws on four files; the order is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

**Research link:** Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**Summary.** No finding. Every statement and route of the README was recomputed and every Check and worked example tested against its section (the computations are in the tables below), every cited section of another roadmap was opened at its current head, every source locator was opened, and the two units added to CATZeroSpaces were reviewed as part of the package. Accepted; two small corrections, neither blocking.

Source independence: 15 passages compared with 3 sources (7 of the two manuscripts at the locators verified, 8 declarations and docstrings of the library), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent (no layer is one file and no file is one layer: Gain.lean feeds Layers 2 and 4, Frame.lean feeds 7.2 and 7.3, Layer 6 draws on four files; the order is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

Research link: Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

## C01 — The definition of "at fraction t" in 1.1 has lost its range t ∈ [0, 1]

A reader of 1.1 (README line 54) meets "A point z is at fraction t between a and b" with no condition on t, while the filed text (§1(a), board issue 40863), the insertion bullet two lines above and `IsBusemannConvex` in `Suggested.lean` (`0 ≤ t → t ≤ 1`) all have t ∈ [0, 1]. Nothing stated becomes false: when d(a, b) > 0 the two equalities force t ∈ [0, 1], and when d(a, b) = 0 they give d(a, z) = d(z, b) = 0 for every real t, and then 1.2(i) and (ii) hold with equality-type slack (for (ii): d(z, y) = d(a, y) = d(b, y); for (i), if also d(a′, b′) = 0 then d(z, z′) = d(a, a′) = d(b, b′), and otherwise the second pair forces t ∈ [0, 1]). So this is a slip of wording only. Write "at fraction t ∈ [0, 1]", as filed.

## C02 — The Needs line of 8.1 omits the section that defines the local matrices its route uses

The route of 8.1(c) prices each unit entry as "the image of 1 on a one-element layout under a local matrix of operator norm 1, and back". Layouts and local matrices are ArithmeticTensorProductFormula §2.2 (opened: "2.2 Layouts and local matrices", with atoms and dense layouts), and the Needs line of 8.1 (line 710) and the Layer 8 Dependencies paragraph (line 790) list §§1.3, 2.1, 2.3, 3.1 and 3.2 only; 8.2 and 9.1, which use the same objects, do list §2.2. Add §2.2 to both lines for 8.1.

## Verified sound

Counts: 25 declarations of `Suggested.lean` read, and the 3 declarations of the two added units; 33 sections of the README read, with every bold target and route; 12 manuscript locators verified, and 37 library files opened for the 192 declaration names the Locators lines give; 77 Checks and 3 worked examples tested against their sections; 72 citations of sections of other roadmaps opened.

**Dependency check** (run on the package README against the merge order): `depcheck: 98 roadmaps, 424 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

**Section check:** the check itself failed in this checkout ("no copy of the content checkout to check in: error: invalid object … nothing was checked, and this is not a finding against the roadmap"). I wrote no check of my own. By reading: every one of the 33 sections has a `*Needs:*` line; no section needs a later one except as marked "for the Check only"; C02 is the one omission found.

**Declarations of `Suggested.lean`** (no `variable` or `include` line in the file: every binder is in the declaration's own signature, as the elaborated types confirm).

| declaration | section and instance context | README | instances computed | result |
|---|---|---|---|---|
| `IsBusemannConvex`, `SatisfiesCrossingInequality` | Classes; `{I : Type*}` | 1.1; ArithmeticTensorPricesPartII §6.1 | identical, clause by clause, to the supplier's own Lean text (t, u > 0, abs δ < t² + u², the two bounds with p, p′ and m, m′); ℓ¹ on the unit square at t = 1, u = 2, δ = 0: left 6, bounds 1 + 2 + √5 ≈ 5.236 | agrees |
| `IsWireMetricClass` | Classes; `C : ∀ I : Type, Set (I → I → ℝ)`, fields ask `[Finite I] [Nonempty I]` | 1.1(a) | empty class: all seven fields vacuous; zero class: insertion by 0; line class: insertion at (1 − t)φ(a) + tφ(b) | agrees |
| `IsMember`, `cubeDist`, `ExcludesCube` | Classes; `S : Type*` | 1.1 | k = 0: `cubeDist 0` is 0 on one point, so a member of every nonempty class and of no member of the empty class; S empty: vacuously a member | agrees |
| `isMember_cubeDist_iff` | Layer 2; `hC`, `k` | 2.3(e) | empty class: false ↔ false; k = 0: both sides say the zero function is in C I; k = 1 in the zero class: false ↔ false; line class k = 1: true ↔ true, k = 2: false ↔ false | true as typed |
| `exists_pos_forall_isMember_cube` | Layer 2; `hC`, `hex` | 2.3(f) | negation of "abs(d² − card) ≤ η for all s, t" is "∃ s t, η < abs(…)": matches; zero class k = 1: abs(0 − 1) = 1, any η < 1 | true as typed |
| `shift`, `scatter`, `IsConcentrated`, `HasGain` | Gain; `[AddCommGroup G] [Fintype G]` in each signature, G : Type in `HasGain` | 4.1–4.3 | ℤ/2, d(0, 1) = 1: shift 1, scatter 0, Gain(1, ρ, τ) reads 1 ≤ ρ; `ρ * k * w` is ρ·k·w | agrees |
| `exists_hasGain` | Gain; `hC`, `hk : 1 ≤ k`, `hex` | 4.3(e) | zero class: every ρ ∈ (0, 1); k = 2, η = 1/2, θ = 1/4: ρ = 15/16, τ = 1/128 | true as typed |
| `IsMesh` | Layer 6; `σ : Fin d → Fin N → Fin N` | 6.1; ArithmeticTensorProductFormulaPartVI §6.1(a) | N = 1, d = 0: a mesh for every class; involution, connectedness as a property passing along routes, centre ≤ 3: the supplier's three clauses | agrees |
| `exists_isMesh` | Layer 6; `hC`, `hk`, `hex`, `hr`, `s₀` | 6.4(e) | r = 3: l = 6, n = 6m, d ≤ 2^(2n), d³ ≤ 2^(6n) = 2^e; e = l·n ≥ s₀ | true as typed |
| `lamp` | Frames | Conventions | `true` ↦ +l·e_i, `false` ↦ −l·e_i (the library's `lamp` is the opposite and its `pole` the same, as the README says: opened) | agrees |
| `Frame` and `Frame.Fits`, `IsPair`, `IsChain`, `catalyst`, `credit`, `probe`, `IsValid` | Frames; `Frame k : Type 1` | 7.2(b); ArithmeticTensorProductFormulaPartVIII §0.7 | field by field against the supplier: M ≥ L ≥ 1, h, m ≥ 1, μ(o) = 0, μ(π_i^±) = ±M·e_i, positive caps above the mark distances, c(π_i^+, π_i^−) = 2M, ς > 0; chain: splice for i + 1 < m and closing link r_0 to s_(m−1); zero class: (edge) reads 0 ≤ 4k·h·M − k·L + η | agrees |
| `exists_frame_isValid` | Frames; `hC`, `hk`, `hex` at k + 1, `hη` | 7.3(iii) | k = 1, η = 1/2: m = 7, L = 1372, (1/7)(7·1372 + 3) = 1372 + 3/7 ≤ L + η; empty class: any frame | true as typed |

Headline theorems of the README: 2.3(e) and (f), 4.3(e), 6.4(e), 7.3(iii), 8.3(a), 9.3, 10.1. The first five are stated; the module docstring names 8.3(a), 9.3 and 10.1 as not statable and what each lacks (exact prices, views, paid functions, thermal families, the rail view and the return rail, dual-test prices, scales and trips: none has a declaration at the pins, grep of the pinned Mathlib and Tau Ceti). No padding found: none of the five follows by one tactic or one library lemma (2.3(f) needs the compactness argument of 1.2(v)), and no definition is unused by a stated theorem. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder.

**Adversarial pass** (statement, instances, values on each side, result; "no change" only where the values agree).

| statement | instances tried | values | result |
|---|---|---|---|
| 1.1 Checks | empty class; zero class; Q_0 | empty: excludes Q_0; nonempty: constant-map pull-back is 0, so Q_0 is a member; zero class: Q_1 has distance 1 ≠ 0 | holds |
| 1.2(iii) and route | unit square, Euclidean and ℓ¹; midpoint derivation | Euclidean 4 = 4, gap ‖a + b − c − e‖² = 0; ℓ¹ 8 > 4; 2d(c, e)² ≤ 4d(c, m)² + 4d(m, e)² ≤ 2·sides − 2d(a, b)² | holds |
| 1.2(iv), (v) | marked condition with no marks; j·d₀ | conditions (1)–(4) of the extension theorem hold for "is a member"; j·d₀ unbounded | holds |
| 1.3(c) insertion | left inverses ∗ ↦ a and ∗ ↦ b | q(E_a∗) ≤ (1 − t)·0 + t·d(a, b); q(E_∗b) ≤ (1 − t)·d(a, b) + t·0; triangle gives equality | holds |
| 1.3(vii), ⊆ | S = ℝ, a = 0, t = {0, 1} | ρ(2) = 1, ρ(−1) = 0, 1 ≤ D = 2 + 3 + 1 = 6; directedness 𝒫_(t∪t′) ⊆ 𝒫_t ∩ 𝒫_t′ | holds |
| 1.4(viii) | member with d(a, b) > 0; Q_2 | d/d(a, b) on two points is Q_1; Q_2: √2 + √2 ≈ 2.828 > 2 | holds |
| 1.4(ix) crossing | abs δ ≥ 2tu and abs δ < 2tu, t ≥ u | root ≥ t + u, bound ≥ t·d(x, y) + u·d(z, w); else roots ≥ t − u and brackets d(x, z) + d(y, w), d(x, w) + d(y, z); reals 0, 1, 3, 7: sums 5, 9, 9 | holds |
| 1.4(x) | j = 0, 1, 2; k ≤ j and k > j | j = 0 is the zero class; Gram matrix of the k singleton vectors is the identity, so dimension k | holds |
| 2.1(a) sums | CN at the midpoint x + tu | q(x, x + t(u + v))² ≥ 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u + v)‖² | holds |
| 2.1(a) hit ⇒ exact | choice ‖x‖² < M‖v‖e | (2M‖v‖ + e)² ≤ 4‖x‖² + 4M²‖v‖² gives 4M‖v‖e < 4‖x‖², contradiction | holds |
| 2.1 Checks | zero member; abs(x₁ − y₁) on ℝ²; ℓ∞ | only 0 hit; e₂ not hit (0 < 2t); ℓ∞: e₁, e₂ exact, ‖(1, 1)‖∞ = 1 < √2, and CN fails (4 ≤ 0 false) | holds |
| 2.2(d) Check | clamp onto [0, 1] | q(0, 2) = 1, 1-Lipschitz | holds |
| 2.3(e) | k = 0, 1, 2; e_i = corner({i}) + corner(all) | (1/2, −1/2, …) + (1/2, …) = e_i; M·√k = 2M‖corner(s)‖ | holds |
| 2.3(f), (g) and Checks | line class k = 1; zero class | exact realisation at k = 1 kills every η; zero class has no line | holds |
| 3.1(a), (b) | (x, 0) and (y + 0.3, 0.8); (x, 0) and (0, x) | √0.73 ≈ 0.854 ≤ 1, o = −0.3, D = 0.8, 0.64 + (x − y)²; unbounded pair: √2·abs z ≠ 0 | holds |
| 3.2(c) | cube from two flats; axis choice, l of either sign | cross distances D²(1 + abs(s Δ s′ off 1)); ‖o‖ ≤ k·abs o_i, abs(o_i − σl) ≥ abs o_i + l for σ = −sign o_i; k = 1, o = 1/2: equality | holds |
| 4.1(a), (b) | ℤ/8; (ℤ/2)² | 4 sin²(π/8) = 0.585786, shift(2) = 2 > 1.171573, averaged 2 ≤ 2.343146; square: 1, 1, 2 | holds |
| 4.2(c), (d) | k = 0; s = ∅ | one function; shift(0) = 0 | holds |
| 4.3(e) and Checks | threshold ρkw = kw − θw/2 | 4^k·τ·w + θw/2 = θw < ηw; (ℤ/2)², d = abs(wt x − wt y): shifts 1, 1, 2 and scatter of (4, 0, 0, 4) is 2 | holds |
| 5.1(a) | P(3, 1, 1); W(2, 2) | 4 ≤ 16; weight 1 with two nonzero bits | holds |
| 5.2(b), (c) | n = b = 1; AM–GM step | c² = n·c²; e·abs u ≤ u² + e²/4, total n·c² + e²/2 ≤ e²; variance route 0.707e + 0.125e | holds |
| 5.3(d), (e) | 2αβ with α = 4A²√H/√(en), β = √e/4 | 16A⁴H/(en) + e/16, twice; n·c² ≤ e²/2 ⟺ n·e⁴ ≥ 2(32A⁴)²; A = e = 1: 2048 | holds |
| 6.1 Check | hypercube e = 16, 32, 64, 128 | e·C(e, e/2)/2^(e+1) = 1.5710, 2.2392, 3.1791, 4.5047; 64^10 = 2^60 ≤ 2^64 | holds |
| 6.2(a), (b) | j = 0; step at r·k | (A²/n)·m = A²/r; ρ·k·ρ^j·A²/(rk) = ρ^(j+1)·A²/r; 2d ≤ 1 + d² | holds |
| 6.3(c), (d) | n = 2, b = 1, A² = 2 | ‖φ_1(00) − φ_1(11)‖² = 4 ≥ 3; n < r·H gives r² ≤ (r⁴/n)·H | holds |
| 6.4(e) | l = 2r | d^r ≤ 2^((n + lm)r) = 2^(2nr) = 2^(ln) | holds |
| 7.1(ii) Check | k = 1, L = 10 | 11 against √101 + η ≈ 10.0499 + η; k·√(1 + L²) ≤ kL + k/(2L) | holds |
| 7.2(i) | chain of m pairs | d(X_(i⁻), X_i) ≤ 2, d(Y_i, ref) ≤ 2i + 1 ≤ 2m, 2L(t_i − L) ≤ V_(i⁻) − V_i + 8m², Σ t_i ≤ mL + 4m³/L, total ≤ mL + 3 | holds |
| 7.3(iii) | large and small deficit | h·ε > 1 + kL; each 2M − d(π_i^+, π_i^−) ≤ ε; chain: kL + 3k/m ≤ kL + η | holds |
| 8.1(c) | {0, 1} ⊂ ℝ; p = q | √(2π)·E abs g = 2, w ≤ 2kR, equality 1 = 2·1·(1/2); soft_w of abs Y zeros = w·ln abs Y | holds |
| 8.3, 8.4 Checks | wire on 3 letters; rules at negative cost; (place) by 2 | cost 2, bound 2 ln 2 ≈ 1.386 ≥ ln 3 ≈ 1.099; empty (mix) at −5 + 8kr·0; 1 ↦ 2 = 2·⌈log₂ 2⌉ | holds |
| 9.1(i)–(iii) | s = {0} ∪ poles | 2k + (2k + 2) = 4k + 2; 2k tips × n ln 2; Σ_i (2 + 0)·n ln 2 | holds |
| 9.2(iv)–(vi) | (3, 4) at 2; abs X = 4 | max(1, 1/4) = 1; 2^(0+1) = 2 = ‖(1, 1, 1, 1)‖₂ | holds |
| 9.3 | both places; k = 1, n = 100, t = 1; f = ret; k = 0 | P(u − f): t(kn − z) + 2kn ≤ b; P(g): 2kn − tz ≤ b + 4k + 2; final 2kn ≤ 2kn − (4k + 2); z ≥ 118, a ≤ 82; k = 0: z ≥ 6, a < 0, only f = 0 is paid and Near_z(1, 0) fails | holds |
| 9.4 Check | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | j = 1: 0; 1/16 ≤ 1/8; abs(1 − 8j) ≥ 1 | holds |
| 10.1 | reduction to the three bounds | (12k + 6)E + kE ≤ rE; 2kF ≤ (E/r^500)/2 with F = ⌊E/r^900⌋; 1000·11 + 2 = 11002 ≤ 14641 | holds |
| 10.2 bullets and Checks | scale built from M ≥ max(k, g) | R ≥ g²M ≥ 10^36·k; 2^67 ≈ 1.476·10^20 ≥ 6.7·10^19; Q = [R ≥ 2^M] against R = g²M | holds |
| 10.3 Check | f = ret | ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋, S³ ≥ 900 | holds |
| CATZeroSpaces §1.4 (added) | ℤ/8; (ℤ/2)²; sides and diagonals of x, x + a, x + a + b, x + b | diagonals a + b and b − a, sides a, b, −a, −b; 2 ≤ 2.343146; 1, 1, 2 | holds |
| CATZeroSpaces §5.3 (added) | parallel lines; unbounded pair; ℓ∞ lines | 0.64 + (x − y)²; √2·abs z; (H1) holds, (H2) 1 > 3/4, (H3) 5 > 4, and 1 ≠ 2; d ≥ 0 from the triangle inequality alone | holds |

**The two added units.** Both stand at the end of their layers of CATZeroSpaces on main (after 1.3 and after 5.2, before each layer's Examples), with the next free ids 1.4 and 5.3, which that README uses nowhere (its one "1.4" is a definition number of a source). They are written in the supplier's form ("Prove `name`: …", "(Proved here.)" in the sense of its conventions, Checks, a needs line), carry no record line and no gap, and cite only 1.3, 2.1 and pinned declarations, all of which exist (`TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.isGeodesicSegment_lineMap`, `TauCeti.IsGeodesicSegment.comp_isometry`, `IsCompact.exists_isMinOn`, `Finset.expect`). Neither is stated in CATZeroSpaces, in another roadmap I could read, or at the pins (5.2 treats two lines in a metric space; ContinuousRankLatticesAndFiltrationsPartII §5.1 is the cube inequality, which the README compares and which is not the averaged form on a general finite abelian group). The three Lean declarations are true as typed for the reasons in the last two rows above; they use fully qualified names, so they can stand after the supplier file's closing `end`.

**Citations of other roadmaps** (each opened at the roadmap's current text: main for CATZeroSpaces, ArithmeticTensorPrices, RandomMatrices and BooleanFunctionAnalysis; the open head for the others).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws, word for word the Lean restated here |
| 1.1 | ArithmeticTensorPricesPartII §6.2 | yes | yes | the four properties of a class |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | clause (f), itself cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), status T2, as the Status line says |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (b), the extension with a marked condition |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws, (c) compactness for every D and insertion along a map with two left inverses |
| 1.3 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | API "Pull-backs and multiples", constant maps |
| 1.3 | PlanarPricesInPositiveCharacteristic §4.2 | yes | yes | steps 1 and 3 of its route |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats over a field, (F_d) |
| 1.4 | ArithmeticTensorPricesPartII §6.1 | yes | yes | notation of the crossing inequality |
| 1.4 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (a) |
| 1.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a), (d) |
| 1.4 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | its ℓ∞ Check (4 ≤ 0), Check only |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | Check only |
| 3.1 | CATZeroSpaces Layer 5, the added §5.3 | the unit of this package | yes | hypotheses (H1)–(H3) are 1.2(i)–(iii) at the points of the two charts |
| 4.1 | CATZeroSpaces Layer 1, the added §1.4 | the unit of this package | yes | symmetric D with the quadrilateral inequality |
| 6.1 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | (a), for every pseudometric family |
| 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | |
| 7.2 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | frames, rows, pairs, chains, catalyst, credit, probe |
| 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | the orientation class, for k ≥ 1 and the failure of (F_(k+1)) |
| 8.1 | ArithmeticTensorProductFormula §1.3 | yes | yes | isometry invariance, w({x, y}) = ‖x − y‖ |
| 8.1 | ArithmeticTensorProductFormula §2.1 | yes | yes | c_C, charge, ℓ² norm with the flag on |
| 8.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (4), (5) |
| 8.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | views |
| 8.1 | ArithmeticTensorProductFormula §3.2 | yes | yes | expansion and the price of a view |
| 8.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | cold tariff |
| 8.2 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, local matrices |
| 8.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | law (4), exact prices |
| 8.2 | ArithmeticTensorProductFormula §3.1 | yes | yes | products of views |
| 8.2 | ArithmeticTensorProductFormula §3.2 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormula §1.3 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (2), (3), homogeneity and translation invariance |
| 8.3 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormula §3.2 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii), Fold at w(s) + (abs s + 1)·c_C, status T2 as stated |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | the eight rules, with the costs the route uses |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.2 | yes | yes | (ii), stated there and left to this roadmap |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | |
| 8.4 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §2.1 | yes | yes | full tariffs |
| 9.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (2), (4), (6) |
| 9.1 | ArithmeticTensorProductFormula §4.1 | yes | yes | (b), (c); status T2 as stated |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | the return rail paid at 2k·n |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | (a), tariff C_t, c = t/2 at infinite places |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.2 | yes | yes | (c), the upper bound |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes | (d), clauses 1–3, 5, 6 |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (a) |
| 9.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormula §2.2 | yes | yes | dense layouts |
| 9.4 | ArithmeticTensorProductFormula §3.1 | yes | yes | atoms |
| 9.4 | ArithmeticTensorPrices §3.1 | yes | yes | its bullet for real numbers takes the Gaussian integer in ℤ |
| 9.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | (b); tips in its Conventions, signs − and +, indices from 0 |
| 10.1 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | the completions are dense at infinity |
| 10.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIII §7.2 | yes | yes | (b), dim E ≥ 1, status as stated |
| 10.1 | ArithmeticTensorProductFormulaPartIII §14.1 | yes | yes | status as stated |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | (B), for k ≥ 2 |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | every bound of the first bullet rederived from its equations |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | (b), four nested eventualities |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | (d), floors and truncated differences |

The comparisons outside the Needs lines also hold: ContinuousRankLatticesAndFiltrationsPartII §5.1 is the cube inequality ("Enflo type 2 with constant 1"), RandomMatrices §2.1 has the Efron–Stein interface, BooleanFunctionAnalysis §2.3 is the Poincaré inequality. The consumers named under "Downstream consumers" cite this roadmap by the numbers it has (ArithmeticTensorProductFormulaPartVI for cube exclusion and meshes, ArithmeticTensorProductFormulaPartVII §§6.1 and 6.4(e), ArithmeticTensorProductFormulaPartIX §10.1), in prose only; no roadmap this one needs has a `*Needs:*` line naming it.

**Ownership against open work.** Searched by object (cube exclusion, meshes as existence, valid frames for a class, gain of translation energies, traces of paid certificates, the two-place obstruction) in the roadmaps on main, the 76 open heads given, and ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartVIII read through the roadmaps tool: no second owner. The class and its two laws are restated in `Suggested.lean` under this roadmap's namespace (a roadmap file cannot import another's); no fully qualified name is shared with another roadmap's file, and the pinned libraries have none of the objects (Tau Ceti's `IsMesh` is a private notion of polygons, Mathlib's `IsChain` is the order notion; `Frame.IsChain` is namespaced).

**Sources.** OAI26: inequality (4.5) and its derivation from the midpoint of a diagonal on printed p. 22 (OAI26 line 994), Section 4.4 on pp. 22–23 (line 999), Definition 11.1 on p. 54 (line 2480), Proposition 11.2 and Lemma 11.3 on p. 55 (lines 2504, 2533), with the graph product (line 2511) and B_(r+s) ≤ B_r + B_s (line 2544). ATG: Lemma 5.6 and Proposition 5.7 on p. 15 (ATG lines 736, 740, pointed ultralimits at 758–763, the uniform distance from the cube at 742–744), Theorem 6.1 on p. 18 (line 887), Lemma 7.1 on p. 23 (line 1096), Theorem 8.1 on p. 27 (line 1312), Corollary 8.5 on p. 33 (line 1669) with the stated bound. The running heads carry the printed page numbers and agree with the positions. OAI26lib: all 37 files named in Locators lines were opened at commit 25d68c0 and every declaration name is in its file; compared in full with the README: `Mesh` and `MeshAPI`, `Concentrated`, `Gain` and `gain`, `lamp` and `Strip.lit`, `pole`, `Trip`, `obstruction` (its hypotheses `save` and `acc` are the two displayed inequalities of 9.3, with t ≤ 1).

Filed text: 10 sections compared (with the scope, hypotheses, statuses, conventions and the three additions of the Needs); departures: none. The three filed additions are carried as the rules for a package ask: the k-dimensional form of the tensor-free metric theorem as 2.3(e) of this roadmap, its owner being an open pull request; the two CATZeroSpaces statements as units, the averaged inequality in a more general form of which the filed one (exponent 2) is the stated corollary. The rows marked `corrected` in the package report all concern the numbering of ArithmeticTensorProductFormulaPartIV and were checked against that roadmap's headings. C01 is a lost range in a definition, with no statement changed.

## Not verifiable

- The section check did not run in this checkout (message quoted above); the needs of the sections were read by hand only.
- No Lean was elaborated in this pass (read-only): that `Suggested.lean` and the three added declarations elaborate rests on the package's own report; the elaborated types I compared with the README, one by one, were not produced by me.
- The statuses T2 of cited sections (ArithmeticTensorProductFormula §4.1, ArithmeticTensorProductFormulaPartIII §§3.3, 6.1) are those roadmaps' own; I checked that the README reports them correctly, not the library proofs beneath them.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "49a97c1ffab7e812185340f8971210aa30216f92", "job": "RT-ArithmeticTensorProductFormulaPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
