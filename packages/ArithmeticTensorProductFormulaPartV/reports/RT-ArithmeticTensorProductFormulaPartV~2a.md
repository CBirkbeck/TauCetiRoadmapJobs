<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43966#issuecomment-8006288693 -->
Red team round 2 pass a (claude) of 6553705

Verdict: accepted

**Source independence:** 15 passages compared with 3 sources (7 of the two manuscripts at their locators, 8 declarations and docstrings of the library; compared in round 1, and that text is unchanged at this head; the 14 lines the repair changed are the roadmap's own and cite no source), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent (no layer is one file and no file is one layer: Gain.lean feeds Layers 2 and 4, Frame.lean feeds 7.2 and 7.3, Layer 6 draws on four files; the order is forced by the Needs: 2 on 1; 3 on 1; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

**Research link:** Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**Summary.** No finding. The four remarks of round 1 are repaired at this head and the repairs introduce no error. The full pass was run again: every statement and route of the README was re-derived, every Check re-evaluated against its section, the 25 declarations of `Suggested.lean` and the 3 of the two added units compared with their prose, every cited section of another roadmap resolved again at its current head, and the manuscript locators re-opened. Accepted; one format note, not blocking.

Source independence: 15 passages compared with 3 sources (7 of the two manuscripts at their locators, 8 declarations and docstrings of the library; compared in round 1, and that text is unchanged at this head; the 14 lines the repair changed are the roadmap's own and cite no source), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent (no layer is one file and no file is one layer: Gain.lean feeds Layers 2 and 4, Frame.lean feeds 7.2 and 7.3, Layer 6 draws on four files; the order is forced by the Needs: 2 on 1; 3 on 1; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

Research link: Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

## Earlier findings, one by one

Round 1 raised no finding; it gave three small corrections and one format note.

- **Pass a, C01 (the range of "at fraction t" in 1.1): repaired.** 1.1 now reads "A point z is *at fraction t ∈ [0, 1]* between a and b for d if d(a, z) = t·d(a, b) and d(z, b) = (1 − t)·d(a, b)" (README line 54), as in the filed §1(a) (board issue 40863) and as `IsBusemannConvex` and `IsWireMetricClass.exists_insert` have it (`0 ≤ t → t ≤ 1`). Tested on ℝ with a = 0, b = 2: z = 0.5 is at fraction 1/4 (0.5 = (1/4)·2, 1.5 = (3/4)·2); with a = b = z the two equations hold for every real t, and t = 5 is now excluded by the range.
- **Pass a, C02 (8.1 needs the section on layouts and local matrices): repaired.** The Needs line of 8.1 reads "ArithmeticTensorProductFormula §§1.3, 2.1, 2.2, 2.3, 3.1 and 3.2" (line 710), and the Dependencies paragraph of Layer 8 says the same (line 790). The repair also added §2.2 to 8.3 (line 757) and §§2.2 and 2.3 to 9.2 (line 840), with their Dependencies sentences (lines 790, 915). Both are right: 8.3 speaks of a layout L and 9.2 of a tensor on a layout and an exact price; ArithmeticTensorProductFormula has "2.2 Layouts and local matrices" and "2.3 Prices at a tariff" at its head.
- **Pass b, C01 (the planar instance in characteristic p): repaired.** The paragraph after the route of 1.4 reads "For every field K and j ≤ 2 the hypothesis of (x) holds … That flat is given for K of characteristic 0 by ArithmeticTensorPricesPartII §8.4(d), and for K of characteristic p by PlanarPricesInPositiveCharacteristic §4.3, each with the status of its section" (line 165). I opened §4.3 at that roadmap's head: "let p be a prime and K a field of characteristic p. Some dual-test price on ℝ² over K has Euclidean wires", which is a flat over K on ℝ² in the sense of ArithmeticTensorProductFormulaPartIII §2.1. Every field has characteristic 0 or a prime, so the two citations cover every K. The Needs and Status lines of 1.4, Layer 1's Dependencies, the ownership list and the supplier contracts follow (lines 167, 171, 184, 1039, 1116). Consistency with the rest: at K = 𝔽₂, j = 2, 1.4(x) says the Euclidean class of the plane excludes the k-cube exactly when k > 2; the unit square carries Q_2 (sides 1, diagonals √2), and Q_3 needs an affine span of dimension 3, in agreement with 2.3(e) and 1.3(vii).
- **Pass b, N01 (3.2 listed 2.3 among its needs): repaired.** The Needs line of 3.2 reads "§§1.2, 3.1; 1.4 (for the Checks only)" (line 324) and Layer 3's Dependencies "3.2 needs 1.2 and 3.1, and its Checks 1.4" (line 342). I followed the route of 3.2(c) again: D = 0 uses 3.1(b), 1.2(i) and the definition of exclusion; the axis step is arithmetic on o; nothing of Layer 2 enters. The filed need §2(e) belonged to the library's hypothesis "no flat over ℚ on ℝ^(k+1)"; here the hypothesis is cube exclusion itself, so no filed statement changed.

No repair introduced an error: the diff between the two heads touches 14 lines of the README and no other file of the package, no section id and no Lean name.

## N01 — In the route of 7.2(i) the letter a stands for a site and for the axis in the same line

In the bullet on the distances (line 650), "d(Y_i, ref) ≤ 2m, since d(r_0 a, s_i a) ≤ 2i + 1 along the chain" uses a for an arbitrary site (it is applied at the site δ_a), while a is the fixed axis of the statement and of ref = r_0 δ_a one line above. Rows take sites, so the reading is recoverable; "d(r_0 x, s_i x) ≤ 2i + 1 for every site x" would remove the clash.

## Verified sound

Counts: 25 declarations of `Suggested.lean` read, and the 3 declarations of the two added units; 33 sections of the README read, with every bold target and route; 12 manuscript locators re-opened; 77 Checks and 3 worked examples re-evaluated; 72 citations of sections of other roadmaps resolved at their heads; 11 pinned Mathlib and 6 pinned Tau Ceti declarations opened.

**Dependency check** (output): `depcheck: 96 roadmaps, 403 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

**Section check** (output): it read the citations of roadmaps not on main at the heads of ArithmeticTensorPricesPartII (571f6d5), ArithmeticTensorProductFormulaPartII (06f62f9), ArithmeticTensorProductFormulaPartIII (23a8442), PlanarPricesInPositiveCharacteristic (031ad26), ArithmeticTensorProductFormulaPartVI (29c6cc1), ArithmeticTensorProductFormulaPartVIII (e7bb34d), ArithmeticTensorProductFormula (f8019b2) and ArithmeticTensorProductFormulaPartIV (a9f7484); result `sections: 0 finding(s)`. The Needs lines of 3.1 and 4.1 name the two added units by their layer and title, while routes, Dependencies and contracts name them CATZeroSpaces §5.3 and §1.4: this is the form the check accepts while the units are not yet in the supplier on main, and the edge to CATZeroSpaces is recorded either way.

**Declarations of `Suggested.lean`** (the file has no `variable` or `include` line; every binder is in the declaration's own signature, and the elaborated types listed for this head show the same).

| declaration | section and instance context | README | values computed on each side | result |
|---|---|---|---|---|
| `IsBusemannConvex`, `SatisfiesCrossingInequality` | Classes; `{I : Type*}` | 1.1 | Busemann: t ∈ [0, 1] with the four fraction equations, conclusion (1 − t)·d(a, a′) + t·d(b, b′); crossing on the ℓ¹ unit square at t = 1, u = 2, δ = 0: left 6, both bounds 1 + 2 + √5 ≈ 5.236 | agrees |
| `IsWireMetricClass` | Classes; `C : ∀ I : Type, Set (I → I → ℝ)`, each field under `[Finite I] [Nonempty I]` | 1.1(a) | empty class: seven fields vacuous; zero class: insertion by 0 on `Option I`; line class: φ(none) = (1 − t)φ(a) + tφ(b) gives t·d(a, b) and (1 − t)·d(a, b) | agrees |
| `IsMember`, `cubeDist`, `ExcludesCube` | Classes; `S : Type*` | 1.1 | `cubeDist 0` is 0 on the one subset of `Fin 0`; `cubeDist 3 {1} {2,3}` = √3; S empty: vacuously a member | agrees |
| `isMember_cubeDist_iff` | Layer 2; `hC`, `k` | 2.3(e) | empty class: false ↔ false; k = 0, nonempty class: both sides say 0 ∈ C I; line class: k = 1 true ↔ true, k = 2 false ↔ false (√2 + √2 > 2 against the four-point condition) | true as typed |
| `exists_pos_forall_isMember_cube` | Layer 2; `hC`, `hex` | 2.3(f) | "∃ s t, η < abs(d² − card)" is the negation of "abs(d² − card) ≤ η for all s, t"; zero class, k = 1: abs(0 − 1) = 1, any η < 1 | true as typed |
| `shift`, `scatter`, `IsConcentrated`, `HasGain` | Gain; `[AddCommGroup G] [Fintype G]` in each signature; `G : Type` in `HasGain` | 4.1–4.3 | ℤ/2 with d(0, 1) = 1: shift 1, scatter 0, Gain(1, ρ, τ) reads 1 ≤ ρ; (ℤ/2)² with abs(wt x − wt y): shifts 1, 1, 2, scatter of (4, 0, 0, 4) is 2 | agrees |
| `exists_hasGain` | Gain; `hC`, `hk : 1 ≤ k`, `hex` | 4.3(e) | zero class: every ρ ∈ (0, 1), τ > 0; k = 2, η = 1/2, θ = 1/4: ρ = 15/16, τ = 1/128 | true as typed |
| `IsMesh` | Layer 6; `σ : Fin d → Fin N → Fin N` | 6.1 | N = 1, d = 0: a mesh for every class; N = 0: the centre clause has no y while the empty function is a member, so no mesh, as "nonempty set of points" requires | agrees |
| `exists_isMesh` | Layer 6; `hC`, `hk`, `hex`, `hr`, `s₀` | 6.4(e) | l = 2r, n = l·m, e = l·n: d^r ≤ 2^((n + l·m)r) = 2^(2nr) = 2^e; e ≥ m ≥ s₀; r = 3: d³ ≤ 2^(6n) | true as typed |
| `lamp` | Frames | Conventions | `(true, i)` ↦ +l·e_i, `(false, i)` ↦ −l·e_i | agrees |
| `Frame`, `Frame.Fits`, `IsPair`, `IsChain`, `catalyst`, `credit`, `probe`, `IsValid` | Frames; `Frame k : Type 1`, `S : Type` in `IsValid` | 7.2(b) | compared field by field with ArithmeticTensorProductFormulaPartVIII §0.7 as it reads now: M ≥ L ≥ 1, h, m ≥ 1, μ(o) = 0, μ(π_i^±) = ±M·e_i, positive rational caps above the mark distances, c(π_i^+, π_i^−) = 2M, ς > 0; splice for i + 1 < m, closing link r_0 to s_(m−1); zero member: (edge) reads 0 ≤ 4k·h·M − k·L + η | agrees |
| `exists_frame_isValid` | Frames; `hC`, `hk`, `hex` at k + 1, `hη` | 7.3(iii) | k = 1, η = 1/2: m = 7, L = 1372, (1/7)(7·1372 + 3) = 1372 + 3/7 ≤ L + η; empty class: every frame | true as typed |

Headline theorems of the README: 2.3(e) and (f), 4.3(e), 6.4(e), 7.3(iii), 8.3(a), 9.3, 10.1. The first five are stated; the module docstring names 8.3(a), 9.3 and 10.1 as not statable and what each lacks. One-tactic probe: none of the five follows from one library lemma or by unfolding (2.3(f) needs the limit of 1.2(v); the others need Layers 2–7), and every definition is used by a stated theorem. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no machine path. Pinned libraries searched by object (classes of pseudometrics with the two laws, cube exclusion, gain, meshes as connected involutions, frames): no declaration; the pinned Tau Ceti has a private `IsMesh` of polygons and Mathlib an order-theoretic `IsChain`, neither the object nor the fully qualified name.

**Adversarial pass** (recomputed this round).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 Checks | empty, zero, nonempty class; Q_0 | constant-map pull-back is 0, so Q_0 is a member of every nonempty class; zero class: Q_1 has distance 1 ≠ 0 | holds | none |
| 1.2(iii) route | midpoint m of a, b | 4d(m, c)² + d(a, b)² ≤ 2d(a, c)² + 2d(b, c)², same from e, and d(c, e)² ≤ 2d(c, m)² + 2d(m, e)²; unit square: 4 = 4; ℓ¹: 8 > 4 | holds | none |
| 1.2(v) | j·d₀ along a free ultrafilter | unbounded, hypothesis fails; with the bound, values lie in [0, C] | holds | none |
| 1.3(vii), ⊆ | S = ℝ, a = 0, t = {0, 1} | ρ(2) = 1, ρ(−1) = 0; d(ρx, ρy) ≤ d(x, a) + d(x, y) + d(y, a): 1 ≤ 6; 𝒫_(t∪t′) ⊆ 𝒫_t ∩ 𝒫_t′ | holds | none |
| 1.4(viii), (ix) | crossing inequality from the four-point condition, both ranges of δ, t ≥ u and u ≥ t | abs δ ≥ 2tu: a root ≥ t + u and the triangle inequality along x, p, p′, y and z, p, p′, w; else roots ≥ abs(t − u), brackets d(x, z) + d(y, w) and d(x, w) + d(y, z); reals 0, 1, 3, 7: sums 5, 9, 9 | holds | none |
| 1.4(x) | j = 0, 1, 2; K of characteristic 0 and p | j = 0 is the zero class, excluding the k-cube for k ≥ 1 = k > 0; Gram matrix of the singleton vectors is the identity | holds | none |
| 2.1(a) sums | CN at the midpoint x + tu seen from x | ‖tu‖² ≤ ½‖tu − tv‖² + ½q(x, x + t(u + v))² − ‖tv‖², so q² ≥ 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u + v)‖² | holds | none |
| 2.1(a) hit ⇒ exact | ‖x‖² < M‖v‖e | (2M‖v‖ + e)² ≤ 4‖x‖² + 4M²‖v‖² gives 4M‖v‖e + e² ≤ 4‖x‖², contradiction | holds | none |
| 2.1(b) | triangle along −M_j v, −tv, tv, M_j v | 2M_j‖v‖ ≤ 2(M_j − t)‖v‖ + q_j(−tv, tv) + 3ε_j | holds | none |
| 2.2(d) Check | clamp of ℝ onto [0, 1] | q(0, 2) = abs(0 − 1) = 1; 1-Lipschitz | holds | none |
| 2.3(e)–(g) | k = 0, 1, 2; corners | corner({i}) + corner(all) = e_i; M·√k = 2M·(√k/2); zero class has no line; line class at k = 1 realises d² = card exactly | holds | none |
| 3.1(a), (b) | (x, 0) and (y + 0.3, 0.8); (x, 0) and (0, x) | √0.73 ≈ 0.854 ≤ 1, o = −0.3, D = 0.8, 0.64 + (x − y)²; outside radius 2: ≥ ‖y‖ − 1 > 1; unbounded pair √2·abs z ≠ 0 | holds | none |
| 3.2(c) | 2^(k+1) points; axis for l of either sign | same side D·√card, across √(D² + D²·card off 1) = D·√card; ‖o‖ ≤ √k·abs o_i ≤ k·abs o_i; abs(o_i − σl) ≥ abs o_i + l for σ = −sign o_i; k = 1, o = 1/2: equality | holds | none |
| 4.1(a), (b) | ℤ/8; (ℤ/2)²; g real | quadrilateral at x, x + a, x + a + b, x + b averages to shift(a + b) + shift(b − a) ≤ 2shift(a) + 2shift(b), using symmetry twice; 4sin²(π/8) = 0.585786, 2 > 1.171573, 2 ≤ 2.343146; right minus left for g is (g(a) + g(b) − g(c) − g(e))² | holds | none |
| 4.2(c), (d) | 4^k pairs; s = ∅ | each function is a translate of y ↦ d(y, y + c)² with c the sum over s Δ t; lower bound k·w − δ − (k − card s)·w | holds | none |
| 4.3(e) | threshold | 4^k·τ·w + θw/2 = θw < ηw; ρ = 1 − θ/(2k) > 1/2 | holds | none |
| 5.1(a) | P(3, 1, 1); W(2, 2) | 4 ≤ 16; at most 2^n supports, each with at most 2^(bm) words | holds | none |
| 5.2(b), (c) | n = b = 1; the step e·abs u ≤ u² + e²/4 | c² = n·c²; e²/4 + e²/8 ≤ e²/2, total n·c² + e²/2 ≤ e²; variance route e/√2 + e/8 ≈ 0.832e | holds | none |
| 5.3(d), (e) | α² = 16A⁴H/(en), β² = e/16 | 2αβ = 2A²√(H/n) ≥ 2A·d; twice: (32A⁴/(en))·H + e/8; n·c² ≤ e²/2 ⟺ n·e⁴ ≥ 2(32A⁴)²; A = e = 1: 2048 | holds | none |
| 6.1 Check | hypercube, e = 16, 64 | e·C(e, e/2)/2^(e+1): 16·12870/131072 = 1.5710; 3.1791 at e = 64; 64^10 = 2^60 ≤ 2^64 | holds | none |
| 6.2(a), (b) | j = 0; step at r·k | (A²/n)·m = A²/r; ρ·k·ρ^j·A²/(rk) = ρ^(j+1)·A²/r; 2d ≤ 1 + d² | holds | none |
| 6.3(c), (d) | n = 2, b = 1, A² = 2 | ‖φ_1(00) − φ_1(11)‖² = 2 + 2 = 4 ≥ 3; n < r·H gives r² ≤ (r⁴/n)·H | holds | none |
| 6.4(e) | l = 2r, A = l² | (l⁴/n)·H + 1 = ((l²)²/n)·H + 1; mean distance ≤ 1 + 2 = 3 | holds | none |
| 7.1(ii) and Check | limit of failing members; k = 1, L = 10 | k·q(lamp) + η ≤ q + kL ≤ k·q(lamp) forces η ≤ 0; 11 against √101 + η ≈ 10.0499 + η | holds | none |
| 7.2(i) | chain of m pairs | d(X_(i⁻), X_i) ≤ 1 + ς ≤ 2; d(Y_i, ref) ≤ (i + 1) + iς ≤ 2m; 2L(t_i − L) ≤ V_(i⁻) − V_i + 4 + 4m²; Σ t_i ≤ mL + 4m³/L; total ≤ (m − 1)ς + 1 + mL + 1 ≤ mL + 3 | holds | N01 |
| 7.3(iii) | large and small deficit; k = 1, η = 1/2 | h·ε > 1 + kL ≥ d(ro, so) + kL; each 2M − d(π_i^+, π_i^−) lies in [0, ε]; chain kL + 3k/m ≤ kL + η | holds | none |
| 8.1(c) | {0, 1} ⊂ ℝ; two points | w({p, q}) = ‖p − q‖ fixes the factor √(2π), so √(2π)·E abs g_i = 2 and w ≤ 2kR; 1 = 2·1·(1/2) | holds | none |
| 8.3, 8.4 Checks | rules at negative cost; wire on 3 letters; (place) by 2 | (mul): a + b < 0 makes one factor 0; empty (mix): −5 + 8kr·0; cost 2 against ln 3/ln 2 ≈ 1.585; 1 ↦ 2 | holds | none |
| 9.1(i)–(iii) | s = {0} ∪ poles; k = 0 | 2k + (2k + 2) = 4k + 2; k = 0: 0 + 2·1 = 2; Σ_i 2n·ln 2 | holds | none |
| 9.2(iv)–(vi) | (3, 4) at 2; four entries of size ≤ 1 | max(1, 1/4) = 1; 2^(0+1) = 2 = ‖(1, 1, 1, 1)‖₂ | holds | none |
| 9.3 | both places; k = 1, n = 100, t = 1; k = 0 | P(u − f): t(kn − z) + 2kn ≤ b ⟺ second hypothesis; P(g): 2kn − tz ≤ b + 4k + 2 since tz ≥ 3(4k + 2); final 2kn ≤ 2kn − (4k + 2); z ≥ 118, a ≤ 82; k = 0: a ≤ −6, only 0 is paid and Near_z(1, 0) fails | holds | none |
| 9.4 Check | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | j = 1: 0; 1/16 ≤ 1/8; abs(1 − 8j) ≥ 1 > 1/8 | holds | none |
| 10.1 | reduction to the three bounds | (12k + 6)E + kn ≤ (13k + 6)E ≤ rE; 2k⌊E/r^900⌋ ≤ (E/r^500)/2 and 13k + 6 + s^500 ≤ (E/r^500)/2 − 1 < ⌊E/r^500⌋ − (E/r^500)/2; 11002 ≤ 14641 | holds | none |
| 10.2, 10.3 | scale built from M ≥ max(k, g); f = ret | R = g²M ≥ 10^36·k; 2^67 ≈ 1.476·10^20 ≥ 6.7·10^19; 2^200 ≈ 1.6·10^60 ≥ 1.6·10^27; ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋ | holds | none |
| CATZeroSpaces §1.4 (added) | Lean hypothesis at w = x, x + a, x + a + b, x + b | diagonals a + b and b − a; sides a, b, then by symmetry a and b again; 2 − √2 = 0.585786 | holds | none |
| CATZeroSpaces §5.3 (added), both forms | parallel lines; ℓ∞ lines at height 1 | d ≥ 0 from the triangle inequality and symmetry alone; off radius 2B: ≥ ‖y‖ − B > B; ℓ∞: (H2) 1 > 3/4, (H3) 4 + 1 = 5 > 4, and d(f 1, g 0)² = 1 ≠ 2 | holds | none |

**The two added units.** Re-read whole. They stand at the end of Layers 1 and 5 of CATZeroSpaces on main (which end at 1.3 and 5.2), with ids 1.4 and 5.3 that the supplier's README uses nowhere as its own (its one "1.4" is a definition number of a source). Each is in the supplier's generality (a symmetric function on a finite abelian group; a CAT(0) pseudometric space, and a second form under three inequalities read on the two flats), carries no record line and no gap, and cites only 1.3, 2.1 and declarations that exist at the pins: `TauCeti.IsCATZeroSpace` (on a pseudometric space), `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `TauCeti.isGeodesicSegment_lineMap`, `TauCeti.IsGeodesicSegment.comp_isometry`, `IsCompact.exists_isMinOn`, `Finset.expect`. The three Lean declarations say what the units say (rows above) and use fully qualified names. No other package on the board and no open pull request listed for this pass adds an id to CATZeroSpaces.

**Pinned Mathlib names of the supplier contracts**, opened: `Finset.exists_le_of_expect_le`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `Ultrafilter.of`, `isCompact_Icc`, `IsCompact.exists_isMinOn`, `hammingDist`, `Nat.clog`, `EuclideanSpace.single`, `Finset.expect`: all present.

**Citations of other roadmaps.** Every cited section was resolved again at the roadmap's current text (main for CATZeroSpaces and ArithmeticTensorPrices; the open head for the others; the eight heads are the commits named under the section check, each older than round 1, so the content I compared in round 1 is the content there now). This round I re-read in full ArithmeticTensorProductFormulaPartVIII §0.7, ArithmeticTensorProductFormulaPartVI §§6.1 and 7.1, ArithmeticTensorProductFormulaPartIV §§5.1, 7.4 and 8.1, PlanarPricesInPositiveCharacteristic §4.3 and ArithmeticTensorPrices §3.1, and confirmed the heading of every other cited section.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws |
| 1.1 | ArithmeticTensorPricesPartII §6.2 | yes | yes | the four properties of a class |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | clause (f); status as the Status line says |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (b), extension with a marked condition |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws, (c) compactness and insertion |
| 1.3 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | pull-backs and multiples, constant maps |
| 1.3 | PlanarPricesInPositiveCharacteristic §4.2 | yes | yes | steps 1 and 3 of its route |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats, (F_d) |
| 1.4 | ArithmeticTensorPricesPartII §6.1 | yes | yes | notation of the crossing inequality |
| 1.4 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (a) |
| 1.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a), (d) |
| 1.4 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | |
| 1.4 | PlanarPricesInPositiveCharacteristic §4.3 | yes | yes | re-read: the plane over every field of characteristic p; for the paragraph after the route only |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | its ℓ∞ Check; Check only |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | Check only |
| 3.1 | CATZeroSpaces Layer 5, the added §5.3 | the unit of this package | yes | its hypotheses (H1)–(H3) are 1.2(i)–(iii) on the two charts |
| 4.1 | CATZeroSpaces Layer 1, the added §1.4 | the unit of this package | yes | symmetric D with the quadrilateral inequality |
| 6.1 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | re-read: (a), for every pseudometric family, on a nonempty finite set |
| 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | |
| 7.2 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | re-read: frames, rows, pairs, chains, catalyst, credit, probe |
| 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | re-read: the orientation class, for k ≥ 1 and the failure of (F_(k+1)) |
| 8.1 | ArithmeticTensorProductFormula §1.3 | yes | yes | |
| 8.1 | ArithmeticTensorProductFormula §2.1 | yes | yes | |
| 8.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts and local matrices (added by the repair) |
| 8.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (4), (5) |
| 8.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 8.1 | ArithmeticTensorProductFormula §3.2 | yes | yes | |
| 8.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | |
| 8.2 | ArithmeticTensorProductFormula §2.2 | yes | yes | |
| 8.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | |
| 8.2 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 8.2 | ArithmeticTensorProductFormula §3.2 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormula §1.3 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts (added by the repair) |
| 8.3 | ArithmeticTensorProductFormula §2.3 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormula §3.2 | yes | yes | |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii); status as stated |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | re-read: the eight rules with the costs the route uses |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.2 | yes | yes | (ii), stated there and proved here |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | |
| 8.4 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §2.1 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormula §4.1 | yes | yes | (b), (c); status as stated |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | |
| 9.2 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts (added by the repair) |
| 9.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | exact prices (added by the repair) |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.2 | yes | yes | |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | |
| 9.3 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormula §2.2 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 9.4 | ArithmeticTensorPrices §3.1 | yes | yes | re-read on main: P-closeness with a Gaussian integer |
| 9.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIII §7.2 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIII §14.1 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | re-read: (d), with the floors and the bound 2^(E·s^500) |
| 10.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | re-read: (B), for k ≥ 2, "proved in the later part named" |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | |

The comparisons outside the Needs lines hold as well: RandomMatrices §2.1 has the Efron–Stein interface and BooleanFunctionAnalysis the Poincaré inequality on the cube (both on main). The Summary's three end goals name roadmaps that exist (ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open roadmaps, TateShafarevichFiniteness on main), and the three consumers named for the induction state what the Summary says of them: ArithmeticTensorProductFormulaPartIV §8.1 states (B) and names this roadmap for its proof, ArithmeticTensorProductFormulaPartVI §7.1 takes (M) as a hypothesis, ArithmeticTensorProductFormulaPartVIII §0.7 takes the orientation class as a hypothesis. None of these consumers is on a Needs line here, and no supplier of this roadmap needs it.

**Ownership against open work.** Searched by object in the roadmaps on main, the open heads listed for this pass and the board's packages: cube exclusion, the gain, the existence of meshes, valid frames for a class, traces and the two-place obstruction have no second owner; meshes, frames, paid functions, scales and trips are cited from their owners and only their notation is fixed here.

**Sources.** Re-opened: OAI26 inequality (4.5) (OAI26 line 994), Definition 11.1 (line 2480), Proposition 11.2 (line 2504), Lemma 11.3 (line 2533, with its use of (4.5) at line 2537); ATG Lemma 5.6 and Proposition 5.7 (ATG lines 736, 740), Theorem 6.1 (line 887), Lemma 7.1 (line 1096), Theorem 8.1 (line 1312), Corollary 8.5 with the stated bound (lines 1669–1678). `sources.toml` holds no local path.

Filed text: 10 sections compared (with the scope, hypotheses, statuses, conventions, end goal and the three additions of the Needs; board issue 40863); departures: none. The repair's rows are borne out: §1(a) has its filed range again; the remark on the planar instance in characteristic p is an addition beside the filed case, which stays; the Needs line of §3 lost an entry no route uses, with no statement changed. The filed definitions of meshes (§6) and frames (§7) are carried as citations of their owners, ArithmeticTensorProductFormulaPartVI §6.1(a) and ArithmeticTensorProductFormulaPartVIII §0.7, which state them with the same clauses (compared above). The Summary carries the filed end goal in its own words.

## Not verifiable

- No Lean was elaborated in this pass (read-only): that `Suggested.lean` and the three added declarations elaborate rests on the repair's report and on the elaborated types listed for this head, which I compared with the README one by one.
- The statuses T2 of cited sections (ArithmeticTensorProductFormula §4.1, ArithmeticTensorProductFormulaPartIII §§3.3 and 6.1) are those roadmaps' own; I checked that the README reports them correctly, not the library proofs beneath them.
- The library files behind the Locators lines were opened in round 1 at commit 25d68c0 and not again; neither the commit nor the Locators lines changed.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "655370527745e29c864495b3d63b219c04d73fd5", "job": "RT-ArithmeticTensorProductFormulaPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
