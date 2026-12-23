<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43966#issuecomment-8006695632 -->
Red team round 2 pass b (claude) of 6553705

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources (6 of the two manuscripts at the locators verified, 5 docstrings of the library in its files Mesh, Frame, Barrier, TripSpec and Obstruction), none shared beyond titles of theorems and what the mathematics forces (longest shared run 6 words, "every assignment into a spectral space", OAI26 line 2483); largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list, which has no order of its own beyond its imports: independent at the level of layers (Gain.lean feeds Layers 2 and 4, Frame.lean feeds 7.2 and 7.3, Layer 6 draws on four files, 1.1, 1.3 and 1.4 have no file), the order of the layers being forced by the Needs lines (2 on 1; 3 on 1; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9). Several single sections do correspond to single files; that fact is put to the human reviewers below.

**Research link:** Layers 2 and 4–6 are the class-level form of the cube filling and the port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 stand in place of Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–56, ATG pp. 15–16, 18, 27 and 33.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. The three small corrections and the format note of round 1 are repaired at this head, and no repair introduced an error. The full pass was run again: every statement, route, Check and worked example of `packages/ArithmeticTensorProductFormulaPartV/README.md` was recomputed, the 25 declarations of `packages/ArithmeticTensorProductFormulaPartV/Suggested.lean` and the 3 of the two added units were compared with their README statements, every cited section of another roadmap was opened at its current text, and the manuscript locators were opened. No finding. Accepted; one small correction and one format note, neither blocking.

Source independence: 11 passages compared with 3 sources (6 of the two manuscripts at the locators verified, 5 docstrings of the library in its files Mesh, Frame, Barrier, TripSpec and Obstruction), none shared beyond titles of theorems and what the mathematics forces (longest shared run 6 words, "every assignment into a spectral space", OAI26 line 2483); largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list, which has no order of its own beyond its imports: independent at the level of layers (Gain.lean feeds Layers 2 and 4, Frame.lean feeds 7.2 and 7.3, Layer 6 draws on four files, 1.1, 1.3 and 1.4 have no file), the order of the layers being forced by the Needs lines (2 on 1; 3 on 1; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9). Several single sections do correspond to single files; that fact is put to the human reviewers below.

Research link: Layers 2 and 4–6 are the class-level form of the cube filling and the port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 stand in place of Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–56, ATG pp. 15–16, 18, 27 and 33.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

## Earlier findings, at this head

Round 1 raised no finding; its small corrections and its format note are all repaired.

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, C01: the definition of "at fraction t" in 1.1 had lost its range | repaired | 1.1, line 54: "A point z is *at fraction t ∈ [0, 1]* between a and b for d if d(a, z) = t·d(a, b) and d(z, b) = (1 − t)·d(a, b)". Tested: a = b = z with t = 5 is now excluded; on ℝ with a = 0, b = 2, z = 0.5 the fraction is 1/4 |
| pass a, C02: the Needs line of 8.1 omitted ArithmeticTensorProductFormula §2.2 | repaired | 8.1, line 710: "ArithmeticTensorProductFormula §§1.3, 2.1, 2.2, 2.3, 3.1 and 3.2"; the same section was added to 8.3 (line 757) and §§2.2 and 2.3 to 9.2 (line 840), and the three Dependencies paragraphs (lines 790 and 915) agree with their Needs lines. §2.2 is "Layouts and local matrices" at that roadmap's head |
| pass b, C01: the planar instance was named in characteristic 0 only | repaired | 1.4, line 165: "For every field K and j ≤ 2 the hypothesis of (x) holds … for K of characteristic 0 by ArithmeticTensorPricesPartII §8.4(d), and for K of characteristic p by PlanarPricesInPositiveCharacteristic §4.3, each with the status of its section"; §4.3 is on the Needs line (line 167, "for the paragraph after the route only"), in the Status line, in Layer 1's Dependencies and in the contracts. §4.3 opened: a dual-test price on ℝ² with Euclidean wires over every field of characteristic p |
| pass b, N01: the Needs line of 3.2 listed 2.3, which its route does not use | repaired | 3.2, line 324: "§§1.2, 3.1; 1.4 (for the Checks only)"; line 342 agrees. Route followed again: D = 0 uses 3.1(b), 1.2(i) and the definition of exclusion; the axis step is arithmetic on o |

No repair introduced an error: the new edge to PlanarPricesInPositiveCharacteristic §4.3 points to a roadmap earlier in the merge order, the dependency check and the section check (outputs below) report nothing, and the changed sentences were recomputed (rows 1.4, 3.2, 8.1 and 9.2 of the adversarial table).

## C01 — The comparison after the route of 4.1 reads as if the family form of (a) held for the square of every pseudometric

The paragraph that follows the route of 4.1 (line 363) opens "For D = d² with d a pseudometric, the family form of (a) also follows from the cube inequality of ContinuousRankLatticesAndFiltrationsPartII §5.1". Read by itself it drops the hypothesis that D is a square function, and then it is false: on G = (ℤ/2)² with d the Hamming distance (a pseudometric), a₁ = (1, 0) and a₂ = (0, 1), shift_(d²)(a₁) = shift_(d²)(a₂) = 1 while shift_(d²)(a₁ + a₂) = 4 > 2; indeed d² is not a square function there (diagonals 4 + 4 = 8 against sides 1 + 1 + 1 + 1). The cited section opens "Let X be a pseudometric space with the quadrilateral inequality", so the comparison is right once the hypothesis of (a) is carried. Nothing stated in (a) changes. Smallest repair: "For D = d² with d a pseudometric that satisfies the quadrilateral inequality 1.2(iii) (so that D is a square function), …"; on the instance above the hypothesis then fails, as it should.

## N01 — 6.3 uses the constant A without introducing it

6.2 opens "Let k ≥ 1 and A > 0" and 6.3 opens "Let n ≥ 1." only, while 6.3(c) speaks of an A-smooth member; the filed text (§6, board issue 40863) has one sentence for both. A reader of 6.3 alone would add "and A > 0" to its opening line.

## Verified sound

Counts: 25 declarations of `Suggested.lean` read, and the 3 declarations of the two added units; 33 sections of the README read, with every bold target and route; 12 manuscript locators verified (5 of OAI26, 7 of ATG) and 5 library files read at their declarations; 77 Checks and 3 worked examples tested against their sections; 75 citations of sections of other roadmaps checked (table below), each cited section opened at its current text.

**Dependency check** (the package README against the merge order):

```
depcheck: 99 roadmaps, 426 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484)
sections: 0 finding(s) against 953b59d4a87b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The eight heads are the ones the round 1 repair was checked against, so no cited text has moved since.

**What the pull request changes:** only files of `packages/ArithmeticTensorProductFormulaPartV/` (README, Suggested.lean, additions.json, the four files under `additions/`, metadata.toml and three reports). No pull-request number, process narrative, machine path, `lemma`, `set_option`, gap token or "must provide" line in the README, the Lean file or the added units (searched).

### Declarations of `Suggested.lean`

The file has no `variable` or `include` line: every binder stands in the declaration's own signature, so no section binder can be lost. I ran no Lean in this pass (read-only); the elaborated types listed by the worker were compared one by one with the README.

| declaration | section, binders | README | values computed | result |
|---|---|---|---|---|
| `IsBusemannConvex`, `SatisfiesCrossingInequality` | Classes; `{I : Type*} (d : I → I → ℝ)` | 1.1; ArithmeticTensorPricesPartII §6.1 | clause by clause the supplier's two laws (t ∈ [0, 1]; t, u > 0, abs δ < t² + u²). ℓ¹ on the unit square, t = 1, u = 2, δ = 0, p = m = x, p′ = w, m′ = z: left 2 + 4 = 6, both bounds 1 + 2 + √5 ≈ 5.236 | agrees |
| `IsWireMetricClass` | Classes; `C : ∀ I : Type, Set (I → I → ℝ)`; every field asks `[Finite I] [Nonempty I]` | 1.1(a) | empty class: seven fields vacuous; zero class: insertion by 0, laws 0 ≤ 0; line class: insertion at (1 − t)φ(a) + tφ(b) | agrees |
| `IsMember`, `cubeDist`, `ExcludesCube` | Classes; `{S : Type*}` | 1.1 | `cubeDist 0` is 0 on one point: a member of every nonempty class, of no empty one; `cubeDist 2` takes 0, 1, √2 | agrees |
| `isMember_cubeDist_iff` | Layer 2; `hC`, `k` | 2.3(e) | empty class: false ↔ false; zero class, k = 1: false ↔ false (1 ≠ 0); line class, k = 1: true ↔ true, k = 2: false ↔ false; k = 0: both sides say 0 ∈ C of a point | true as typed |
| `exists_pos_forall_isMember_cube` | Layer 2; `hC`, `hex` | 2.3(f) | "∃ s t, η < abs(d² − card)" is the negation of "≤ η for all s, t"; zero class, k = 1: abs(0 − 1) = 1, any η < 1; k = 0 under `hex`: no member at all | true as typed |
| `shift`, `scatter`, `IsConcentrated`, `HasGain` | Gain; `[AddCommGroup G] [Fintype G]` in each signature; `G : Type` inside `HasGain` | 4.1–4.3 | ℤ/2 with d(0, 1) = 1: shift 1, scatter 0, Gain(1, ρ, τ) at w = 1 reads 1 ≤ ρ; (ℤ/2)², d = abs(wt x − wt y): shifts 1, 1, 2, scatter of (4, 0, 0, 4) is 2 | agrees |
| `exists_hasGain` | Gain; `hC`, `hk : 1 ≤ k`, `hex` | 4.3(e), first sentence | zero class: any ρ ∈ (0, 1); k = 2, η = 1/2, θ = 1/4: ρ = 15/16, τ = 1/128 | true as typed |
| `IsMesh` | Layer 6; `{N d : ℕ} (σ : Fin d → Fin N → Fin N)` | 6.1; ArithmeticTensorProductFormulaPartVI §6.1(a) | the supplier's three clauses (involutions; a property that holds somewhere and passes along the routes holds everywhere; mean ≤ 3); N = 1, d = 0 is a mesh for every class | agrees |
| `exists_isMesh` | Layer 6; `hC`, `hk`, `hex`, `hr : 1 ≤ r`, `s₀` | 6.4(e), first sentence | l = 2r, n = l·m, e = l·n ≥ s₀, d ≤ 2^(n + l·m), d^r ≤ 2^(2nr) = 2^e; r = 3: d³ ≤ 2^(6n) | true as typed |
| `lamp` | Frames; `{k : ℕ}` | Conventions | `true` ↦ +l·e_i, `false` ↦ −l·e_i; k = 1, l = 2: ±2 | agrees |
| `Frame`, `Frame.Fits`, `IsPair`, `IsChain`, `catalyst`, `credit`, `probe`, `IsValid` | Frames; `Frame k : Type 1`; `{S : Type*}` in the row notions, `S : Type` in `IsValid` | 7.2(b); ArithmeticTensorProductFormulaPartVIII §0.7 | field by field: M ≥ L ≥ 1, h, m ≥ 1, μ(o) = 0, μ(π_i^±) = ±M·e_i, positive rational caps above the mark distances, c(π_i^+, π_i^−) = 2M, ς > 0; chain: splice for i + 1 < m, closing link r_0 to s_(m−1); zero class: (edge) reads 0 ≤ 4k·h·M − k·L + η | agrees |
| `exists_frame_isValid` | Frames; `hC`, `hk`, `hex` at k + 1, `hη` | 7.3(iii), first sentence | k = 1, η = 1/2: m = 7, L = 1372, (1/7)(7·1372 + 3) = 1372 + 3/7 ≤ L + 1/2; the frame of the route has all fields (caps rational, c(o, δ_a) = L) | true as typed |

Headline theorems of the README: 2.3(e) and (f), 4.3(e), 6.4(e), 7.3(iii), 8.3(a), 9.3 and 10.1. The first five are stated. The module docstring names the other three and what each lacks (exact prices and views, paid functions, thermal families, the rail view and the return rail, dual-test prices, scales and trips), and none of those carriers has a declaration in the pinned Mathlib or Tau Ceti (searched by object). Padding probe: none of the five follows by one tactic or one library lemma, and every definition is used by a stated theorem. No sorry'd data, no `True` placeholder, no hypothesis that contains its conclusion.

### Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 and its Checks | empty class; zero class; Q_0; embedding Q_k ⊆ Q_j | empty class excludes Q_0; a nonempty class has 0 on every I (constant pull-back); zero class: Q_1 has distance 1 ≠ 0; ‖corner({1}) − corner({2, 3})‖² = 3 | holds | none |
| 1.2(iii) | unit square, Euclidean and ℓ¹; the midpoint derivation | Euclidean 4 = 4; ℓ¹ 8 > 4; 4d(m, c)² + 4d(m, e)² + 2d(a, b)² ≤ 2·(sides) and d(c, e)² ≤ 2d(c, m)² + 2d(m, e)² | holds | none |
| 1.2(iv), (v) | no marks, s = 1; multiples j·d₀ | conditions (1)–(4) of the supplier's extension hold for "is a member"; j·d₀ is unbounded at a pair with d₀ > 0 | holds | none |
| 1.3(c) | left inverses ∗ ↦ a, ∗ ↦ b | d(a, ∗) ≤ (1 − t)·0 + t·d(a, b), d(∗, b) ≤ (1 − t)·d(a, b) + 0; the triangle inequality gives equality | holds | none |
| 1.3(vii) | S = ℝ, a = 0, t = {0, 1} | ρ(2) = 1, ρ(−1) = 0; 1 ≤ D(2, −1) = 2 + 3 + 1 = 6; d(ρx, ρy) ≤ d(x, a) + d(x, y) + d(y, a) in general | holds | none |
| 1.4(viii) | a member with d(a, b) > 0; Q_2 | d/d(a, b) on two points is Q_1; √2 + √2 ≈ 2.828 > 2 | holds | none |
| 1.4(ix) | both cases of the crossing inequality; reals 0, 1, 3, 7 | abs δ ≥ 2tu: a root ≥ t + u; else roots ≥ abs(t − u) and the brackets d(x, z) + d(y, w), d(x, w) + d(y, z); sums 5, 9, 9 | holds | none |
| 1.4(x) and the paragraph after it | j = 0, 1, 2; K = 𝔽₂, ℚ | j = 0 is the zero class, excluding Q_k for k > 0; Gram matrix of the k singleton vectors is the identity; Q_2 lies in the class of ℝ², Q_3 does not | holds | none |
| 2.1(a) | sums; hit ⇒ exact | 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u + v)‖²; (2M‖v‖ + e)² ≤ 4‖x‖² + 4M²‖v‖² gives 4M‖v‖e < 4‖x‖² | holds | none |
| 2.1(b), (c) and Checks | zero member; abs(x₁ − y₁) on ℝ²; ℓ∞ | 2M_j‖v‖ ≤ 2(M_j − t)‖v‖ + q_j(−tv, tv) + 3ε_j; e₂ not hit (0 < 2t); ‖(1, 1)‖∞ = 1 < √2 | holds | none |
| 2.2(d) | the clamp onto [0, 1] | q(0, 2) = 1, 1-Lipschitz | holds | none |
| 2.3(e), (f), (g) | k = 0, 1, 2; line class at k = 1; zero class | corner({i}) + corner(all) = e_i; M·√k = 2M‖corner(s)‖; exact realisation at k = 1 defeats every η; zero class has no line | holds | none |
| 3.1(a), (b) | (x, 0) and (y + 0.3, 0.8); (x, 0) and (0, x) | √0.73 ≈ 0.854 ≤ 1, o = −0.3, D = 0.8, 0.64 + (x − y)²; √2·abs z ≠ 0; outside radius 2: ≥ ‖y‖ − 1 > 1 | holds | none |
| 3.2(c) | the two lines at k = 1; axis for l of either sign; k = 0 | f(±0.4), g(o ± 0.4): sides 0.8, diagonal 0.8·√2, D times Q_2; abs(o_i − σl) ≥ abs o_i + l, ‖o‖ ≤ k·abs o_i; o = 1/2: equality | holds | none |
| 4.1(a), (b) | ℤ/8; (ℤ/2)²; Hamming distance on (ℤ/2)² | 4 sin²(π/8) = 0.585786, 2 > 1.171573, 2 ≤ 2.343146; 1, 1, 2; Hamming: 1, 1, 4 (not a square function) | (a) holds; the comparison sentence is C01 | C01 |
| 4.2(c), (d) | k = 0; s = ∅; s the whole set | one function, 4⁰ = 1; shift(0) = 0; lower bound k·w − δ − (k − card s)·w | holds | none |
| 4.3(e) and Checks | k = 1 on ℤ/2; zero class; (ℤ/2)² in the line class | 4^k·τ·w + θw/2 = θw < ηw; 1 ≤ ρ fails; scatter 2 ≥ τ·w for τ < 2; ρ = 0.9375, τ = 0.0078125 | holds | none |
| 5.1(a) | P(3, 1, 1); W(2, 2) | 4 ≤ 16; weight 1 with two nonzero bits; at most 2^n supports times 2^(bm) | holds | none |
| 5.2(b), (c) | n = b = 1; the AM–GM step; variance route | c² = n·c²; e·abs u ≤ u² + e²/4, total ≤ n·c² + 3e²/8 ≤ e²; 0.707e + 0.125e | holds | none |
| 5.3(d), (e) | α² = 16A⁴H/(en), β² = e/16; A = e = 1 | 2αβ = 2A²√(H/n) ≥ 2A·d; n·c² ≤ e²/2 ⟺ n·e⁴ ≥ 2(32A⁴)²; 2048 | holds | none |
| 6.1 Checks | N = 1; hypercube, e = 16, 32, 64, 128 | e·C(e, e/2)/2^(e+1) = 1.5710, 2.2392, 3.1791, 4.5047 (16·12870/131072 = 1.5710); 64^10 = 2^60 ≤ 2^64 | holds | none |
| 6.2(a), (b) | j = 0, r = 2, n = 8, m = 4; the step | 4/8 = 1/2; ρ·k·ρ^j·A²/(rk) = ρ^(j+1)·A²/r; 2d ≤ 1 + d² | holds | none |
| 6.3(c), (d) | n = 2, b = 1, A² = 2 | ‖φ_1(00) − φ_1(11)‖² = 4 ≥ 3; n < r·H gives (r⁴/n)·H > r³ ≥ r² | holds | N01 |
| 6.4(e) | r = 3; s₀ = r | d³ ≤ 2^(6n); e ≥ r and d^r ≤ 2^e give 2^e ≥ max(2, d)^r, the mesh hypothesis of the consumer | holds | none |
| 7.1(ii) | Euclidean copies, k = 1, L = 10 | 11 against √101 + η ≈ 10.0499 + η; k·√(1 + L²) ≤ kL + k/(2L) | holds | none |
| 7.2(i) | m = 1; general chain | d(X_(i⁻), X_i) ≤ 2, d(Y_i, ref) ≤ 2i + 1, 2L(t_i − L) ≤ V_(i⁻) − V_i + 4 + 4m², Σ t_i ≤ mL + 4m³/L, total ≤ mL + 3 | holds | none |
| 7.3(iii) | k = 1, η = 1/2; both deficit cases | m = 7, L = 1372; h·ε > 1 + kL; each 2M − d(π_i^+, π_i^−) ≤ ε since all terms are ≥ 0 | holds | none |
| 8.1(c) | {0, 1} ⊂ ℝ; p = q | √(2π)·E abs g = 2; w = 1 = 2·1·(1/2); (λ/2)·ln card Y | holds | none |
| 8.3, 8.4 Checks | wire on 3 letters; negative costs; (place) by 2 | 2 ln 2 ≈ 1.386 ≥ ln 3 ≈ 1.099; −5 + 8kr·0 = −5 for the empty sum; cost 1 ↦ 2 | holds | none |
| 9.1(i)–(iii) | s = {0} ∪ poles; k = 0 | 2k + (2k + 2) = 4k + 2; 2k·n·ln 2; Σ_i (2 + 0)·n·ln 2; k = 0: price 0 | holds | none |
| 9.2(iv)–(vi) | (3, 4) at 2; card X = 4 | max(1, 1/4) = 1; ‖(1, 1, 1, 1)‖₂ = 2 = 2^(0+1) | holds | none |
| 9.3 | both places; k = 1, n = 100, t = 1; f = ret; k = 0 | t(kn − z) + 2kn ≤ b; 2kn − tz ≤ b + 4k + 2; 2kn ≤ 2kn − (4k + 2); z ≥ 118, a ≤ 82; k = 0: z ≥ 6, a < 0, abs(1 − 2^z·j) ≥ 1 | holds | none |
| 9.4 Checks | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | j = 1: 0; 1/16 ≤ 1/8; abs(1 − 8j) ≥ 1 | holds | none |
| 10.1 | the reduction to three bounds; S = 11 | (12k + 6)E + kE = (13k + 6)E ≤ rE; 2k·⌊E/r^900⌋ ≤ (E/r^500)/2 and 13k + 6 + s^500 ≤ (E/r^500)/2 − 1; 11002 ≤ 14641 | holds | none |
| 10.2 | the scale built from M ≥ max(k, g); Q = [R ≥ 2^M] | dS = g³M ≥ g⁴; 2^67 ≈ 1.476·10^20 ≥ 6.7·10^19; R = g²M < 2^M | holds | none |
| 10.3 Check | f = ret | ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋; S³ = 1331 ≥ 900 | holds | none |
| CATZeroSpaces §1.4 (added) | x, x + a, x + a + b, x + b; ℤ/8; (ℤ/2)² | diagonals a + b and b − a, sides a, b, −a, −b; E(1) = 2 − √2; 2 ≤ 2.343146; 1, 1, 2 | holds | none |
| CATZeroSpaces §5.3 (added) | parallel lines; unbounded pair; ℓ∞ lines; B = 0 | 0.64 + (x − y)²; √2·abs z; (H1) holds, (H2) 1 > 3/4, (H3) 4 + 1 = 5 > 4, and 1 ≠ 2; d ≥ 0 from d(p, p) ≤ 2d(p, q); off the ball of radius 2B: ≥ ‖y‖ − B > B | holds | none |

### The two added units

Both stand at the end of their layers of CATZeroSpaces as it is on main (after 1.3 and after 5.2, before each layer's Examples), with the next free ids 1.4 and 5.3; that README mentions "1.4" once, as a definition number of a source after its author's name, and "5.3" nowhere. They are in the supplier's form ("Prove `name`: …", "(Proved here.)" in the sense of its Conventions, Checks, a needs line), carry no record line, no source line and no gap, and their statements follow visibly from what their needs lines cite: 1.3 and 2.1 of that roadmap and `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.isGeodesicSegment_lineMap`, `TauCeti.IsGeodesicSegment.comp_isometry`, `IsCompact.exists_isMinOn`, `Finset.expect`, all found at the pins. Neither statement is in CATZeroSpaces (5.2 treats two geodesic lines), in another roadmap or package I could read, or in the pinned libraries; ContinuousRankLatticesAndFiltrationsPartII §5.1 is the cube inequality, not the averaged form on a finite abelian group. The three declarations carry fully qualified names and their own binders, so they can stand after the supplier file's closing `end`; they are true as typed by the last two rows above. No other package on the board adds to CATZeroSpaces. Both entries of the accepted plan's list of planned additions have their record in `additions.json`.

### Citations of other roadmaps

Each cited section was opened: on main for ArithmeticTensorPrices, at the head of the open pull request that adds the roadmap for the others (the heads listed by the section check).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws, with t, u > 0 and abs δ < t² + u²; its first Check has the ℓ¹ values 6 and 1 + 2 + √5 |
| 1.1 | ArithmeticTensorPricesPartII §6.2 | yes | yes | the four properties of a class; (a) from a violation of the four-point condition; (b) extension under a marked condition |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | clause (f), the CN inequality at a fraction t for a member of a class; cited there from ArithmeticTensorProductFormulaPartIII §6.1(a); its Checks have the ℓ∞ instance 4 ≤ 0 |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | the four properties of a class; (a) from a violation of the four-point condition; (b) extension under a marked condition |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws and one-site cost 0; (c) compactness for every D and insertion along a map with two left inverses; (d) the plane in characteristic 0 |
| 1.3 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | API "Pull-backs and multiples" with the pulled-back wire pseudometric; constant maps give the zero price |
| 1.3 | PlanarPricesInPositiveCharacteristic §4.2 | yes | yes | steps 1 and 3 of its route: 𝒞_K is a class; the directed compact family with bound D |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats over a field, (F_d), pull-backs along distance-preserving maps |
| 1.4 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws, with t, u > 0 and abs δ < t² + u²; its first Check has the ℓ¹ values 6 and 1 + 2 + √5 |
| 1.4 | ArithmeticTensorPricesPartII §6.2 | yes | yes | the four properties of a class; (a) from a violation of the four-point condition; (b) extension under a marked condition |
| 1.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws and one-site cost 0; (c) compactness for every D and insertion along a map with two left inverses; (d) the plane in characteristic 0 |
| 1.4 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | API "Pull-backs and multiples" with the pulled-back wire pseudometric; constant maps give the zero price |
| 1.4 | PlanarPricesInPositiveCharacteristic §4.3 | yes | yes | a dual-test price on ℝ² with Euclidean wires over every field of characteristic p (for the paragraph after the route only) |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats over a field, (F_d), pull-backs along distance-preserving maps |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | clause (f), the CN inequality at a fraction t for a member of a class; cited there from ArithmeticTensorProductFormulaPartIII §6.1(a); its Checks have the ℓ∞ instance 4 ≤ 0 (for the third Check only) |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | the four properties of a class; (a) from a violation of the four-point condition; (b) extension under a marked condition (for the third Check only) |
| 3.1 | CATZeroSpaces Layer 5 | the unit this package adds | yes | the unit §5.3 of this package; its hypotheses (H1)–(H3) are 1.2(i)–(iii) at the points of the two charts |
| 4.1 | CATZeroSpaces Layer 1 | the unit this package adds | yes | the unit §1.4 of this package; a symmetric D with the quadrilateral inequality |
| 6.1 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | (a) 𝒞-meshes for every pseudometric family: connected involutions, centre property with the constant 3 |
| 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | (a) 𝒞-meshes for every pseudometric family: connected involutions, centre property with the constant 3 |
| 7.2 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | frames, fitting rows, pairs, chains, catalyst, credit, probe, η-validity for dual-test prices over ℚ, the orientation class for k ≥ 1 |
| 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | frames, fitting rows, pairs, chains, catalyst, credit, probe, η-validity for dual-test prices over ℚ, the orientation class for k ≥ 1 |
| 8.1 | ArithmeticTensorProductFormula §1.3 | yes | yes | isometry invariance and w({x, y}) = ‖x − y‖ |
| 8.1 | ArithmeticTensorProductFormula §2.1 | yes | yes | tariffs, c_C, charge, the cold tariff |
| 8.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, dense layouts, atoms, local matrices |
| 8.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (1)–(6) and exact prices (cold tariff, homogeneous, translation invariant) |
| 8.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, atoms, products, push-forwards and pull-backs |
| 8.1 | ArithmeticTensorProductFormula §3.2 | yes | yes | the expansion on the dense layout of classes and the price of a view |
| 8.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | tariffs, c_C, charge, the cold tariff |
| 8.2 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, dense layouts, atoms, local matrices |
| 8.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (1)–(6) and exact prices (cold tariff, homogeneous, translation invariant) |
| 8.2 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, atoms, products, push-forwards and pull-backs |
| 8.2 | ArithmeticTensorProductFormula §3.2 | yes | yes | the expansion on the dense layout of classes and the price of a view |
| 8.3 | ArithmeticTensorProductFormula §1.3 | yes | yes | isometry invariance and w({x, y}) = ‖x − y‖ |
| 8.3 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, dense layouts, atoms, local matrices |
| 8.3 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (1)–(6) and exact prices (cold tariff, homogeneous, translation invariant) |
| 8.3 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, atoms, products, push-forwards and pull-backs |
| 8.3 | ArithmeticTensorProductFormula §3.2 | yes | yes | the expansion on the dense layout of classes and the price of a view |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii) Fold at W(s) + (card s + 1)·c_C for every price |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | the eight rules with the costs the routes use; its Checks on negative costs and the wire |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.2 | yes | yes | (ii) soundness, stated there with its proof left to this roadmap |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | the eight rules with the costs the routes use; its Checks on negative costs and the wire |
| 8.4 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, atoms, products, push-forwards and pull-backs |
| 9.1 | ArithmeticTensorProductFormula §2.1 | yes | yes | tariffs, c_C, charge, the cold tariff |
| 9.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, dense layouts, atoms, local matrices |
| 9.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (1)–(6) and exact prices (cold tariff, homogeneous, translation invariant) |
| 9.1 | ArithmeticTensorProductFormula §4.1 | yes | yes | (b), (c) constant scores, atoms and reindexing |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii) Fold at W(s) + (card s + 1)·c_C for every price |
| 9.1 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | (b) the rail view, the return rail, and its payment at 2k·n |
| 9.2 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, dense layouts, atoms, local matrices |
| 9.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (1)–(6) and exact prices (cold tariff, homogeneous, translation invariant) |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | (a) coefficient fields, the tariff C_t with c = t/2 at infinite places and 0 at finite ones; the completions are dense at infinity |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.2 | yes | yes | (c) compatible prices, with the upper bound P(ι∘T) ≤ H(T) + t·ln‖T‖_v |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes | (d) thermal families, clauses 1–6, clause 6 the product inequality |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | (a) coefficient fields, the tariff C_t with c = t/2 at infinite places and 0 at finite ones; the completions are dense at infinity |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes | (d) thermal families, clauses 1–6, clause 6 the product inequality |
| 9.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (a) z-closeness of rationals |
| 9.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | the eight rules with the costs the routes use; its Checks on negative costs and the wire |
| 9.3 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | (b) the rail view, the return rail, and its payment at 2k·n |
| 9.4 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, dense layouts, atoms, local matrices |
| 9.4 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, atoms, products, push-forwards and pull-backs |
| 9.4 | ArithmeticTensorPrices §3.1 | yes | yes | P-closeness of complex numbers; for reals the Gaussian integer may be taken in ℤ |
| 9.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (a) z-closeness of rationals |
| 9.4 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | (b) the rail view, the return rail, and its payment at 2k·n |
| 10.1 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | (a) coefficient fields, the tariff C_t with c = t/2 at infinite places and 0 at finite ones; the completions are dense at infinity |
| 10.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats over a field, (F_d), pull-backs along distance-preserving maps |
| 10.1 | ArithmeticTensorProductFormulaPartIII §7.2 | yes | yes | (b) an exact anchor over a number field given (F_E), dim E ≥ 1 |
| 10.1 | ArithmeticTensorProductFormulaPartIII §14.1 | yes | yes | a thermal family for every family dense at infinity and every t > 0 |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | (a) scales; every bound of 10.2 follows from its equations (recomputed) |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | (b) four nested eventualities in M, R0, R, dS |
| 10.1 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | (d) Trip(c), quotients as floors |
| 10.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | (B) for k ≥ 2, proved in this roadmap |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | (a) scales; every bound of 10.2 follows from its equations (recomputed) |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | (b) four nested eventualities in M, R0, R, dS |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | (d) Trip(c), quotients as floors |

The citations outside the Needs lines hold too: ContinuousRankLatticesAndFiltrationsPartII §5.1 is the cube inequality for a pseudometric space with the quadrilateral inequality; RandomMatrices §2.1 has the Efron–Stein inequality as a sum of n conditional variances, which gives n·c²; BooleanFunctionAnalysis §2.3 is the Poincaré inequality on the cube; ArithmeticTensorProductFormulaPartVI §7.1 states the mesh hypothesis with max(2, d)^r and its remark names this roadmap as the Downstream paragraph says. The later parts cite this roadmap as "§6", "§7", "§8(b)" and "§10"; the paragraph "Clause labels" of the Conventions says how those labels are read here.

**Ownership against open work.** Searched by object (cube exclusion, existence of meshes, validity of frames for a class, the gain of translation energies, traces of paid certificates, the two-place obstruction) in the roadmaps on main, the open heads listed for this pass and the board's packages: no second owner. The class and its two laws are restated in `Suggested.lean` under this roadmap's own namespace, as ArithmeticTensorPricesPartII and ArithmeticTensorProductFormulaPartVI do in theirs; no fully qualified name is shared.

**Sources.** OAI26: inequality (4.5) with its derivation from the midpoint of a diagonal on printed p. 22 (OAI26 lines 992–998), Section 4.4 on pp. 22–23 (line 999), Definition 11.1 on p. 54 (line 2480), Proposition 11.2 on p. 55 (line 2504) with the graph product (line 2511), Lemma 11.3 on p. 55 (line 2533), set on the subspaces of a vector space over the binary field (line 2527), with B_(r+s) ≤ B_r + B_s (line 2544). ATG: Lemma 5.6 and Proposition 5.7 on p. 15 (ATG lines 736 and 740; uniform distance from the cube at 742–744; pointed ultralimits in the proof, 756–764), Theorem 6.1 on p. 18 (line 887), Lemma 7.1 on p. 23 (line 1096), Theorem 8.1 on p. 27 (line 1312), Corollary 8.5 on p. 33 (line 1669) with the bound the README gives. Printed page numbers read from the running heads. OAI26lib at the pinned commit: Barrier.lean (loc, save, acc, no_trip, the instance of BarrierAPI: the two displayed inequalities of 10.1), Barrier/Obstruction.lean (obstruction: the two hypotheses of 9.3 and t ≤ 1), TripSpec.lean (pole, railView, returnRail, Trip: the cost is a difference of reals, as 10.3 says), Euc/Mesh.lean (Mesh, MeshAPI) and Euc/Frame.lean (Frame, Fits, Joins, Pair, Chain, catalyst, credit, probe, Valid, FrameAPI) agree with the README.

Filed text: 10 sections compared; departures: none

The comparison covered, besides the ten numbered sections of the filed text (board issue 40863), its scope, its paragraphs on the hypotheses and the statuses, its conventions and the three additions carried in its Needs. The mesh of the filed §6 and the frames of the filed §7(b) are carried as citations of ArithmeticTensorProductFormulaPartVI §6.1(a) and ArithmeticTensorProductFormulaPartVIII §0.7, which state them as filed; the filed addition to ArithmeticTensorPricesPartII §6.2 is 2.3(e) of this roadmap, its owner being an open pull request; the two filed additions to CATZeroSpaces are the units §1.4 (in the form for every finite abelian group, of which the filed form at exponent 2 is the stated corollary) and §5.3. The filed end goal is the first paragraph of the Summary.

## Not verifiable

- No Lean was elaborated in this pass (read-only). That `Suggested.lean` and the three added declarations elaborate rests on the repair's own report and on the elaborated types the worker listed.
- The statuses of the cited sections (T2 for ArithmeticTensorProductFormula §4.1 and ArithmeticTensorProductFormulaPartIII §3.3; the chain beneath its §§7.2 and 14.1) are those roadmaps' own: I checked that the README reports them as they stand there, not the proofs beneath them.
- Of the library files named on the Locators lines, I read five this round (listed under Sources); for the others I rely on the README's statements being recomputed here, not on the library.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are in the repository openai/math under Apache-2.0, with the copyright line of the licence's appendix not filled in, and are machine-written and not refereed (README, References; `sources.toml`).
- Licence: `Frame`, `Frame.Fits`, `Frame.catalyst`, `Frame.credit`, `Frame.probe` and `IsMesh` of `Suggested.lean` restate, with partly the same field names (`M`, `L`, `h`, `m`, `Site`, `diode`, `mark`, `cap`, `splice`), the declarations of lean/OAI/NumberTheory/HeckeWeil/Flats/Euc/Frame.lean and Euc/Mesh.lean of that repository.
- Licence: sections 2.1, 5.1, 6.2, 6.3, 7.1, 9.1, 9.2 and 9.3 each restate one file of that library (Fill, Word, Iterate, Polish, Beacon, Rail, Adeled, Obstruction), in the roadmap's own words and for arbitrary classes.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "655370527745e29c864495b3d63b219c04d73fd5", "job": "RT-ArithmeticTensorProductFormulaPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
