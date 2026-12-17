<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36756#issuecomment-7792991216 -->
Red team round 2 pass b (claude) of 605b018

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources (ATG, ACT, the one held file of OAI26lib), none shared beyond runs of at most six words that the mathematics forces; largest share OAI26lib, 23 of 64 source mentions, all folder-level and context only, then ACT 18 and ATG 16; contents compared with ATG (17 sections) and ACT Section A1: independent (Layers 1–2 touch ATG §16, Layer 3 §2, Layer 4 §5, so the order is not ATG's; 8.1–8.4 stand in the order of the four definitions of the held OAI26lib file, an order that the needs line of 8.4 forces for 8.4 and that is otherwise four definitions inside one layer). The other folders of OAI26lib, and Ban93, Weil1974 and Cassels1967, could not be read.

**Research link:** Layers 3–4 restate the two-error rank bound and the modular comparison of ATG (OpenAI 2026, Theorem 2.1, Lemma 5.2), and 2.5 its Lemma 16.3; Layers 8–12 isolate the rules of ACT Theorem A.1 (OpenAI 2026); Layer 1 is elementary transference beside Banaszczyk (1993). Rests on the README and on ATG and ACT as read; both are unrefereed.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and two format notes, none blocking. Every first-round remark is repaired at this head and no repair introduced an error. The second full pass (all 1008 lines of the README, all 394 lines of `Suggested.lean`) found no false statement, no unowned prerequisite and no upward dependency.

Source independence: 13 passages compared with 3 sources (ATG, ACT, the one held file of OAI26lib), none shared beyond runs of at most six words that the mathematics forces; largest share OAI26lib, 23 of 64 source mentions, all folder-level and context only, then ACT 18 and ATG 16; contents compared with ATG (17 sections) and ACT Section A1: independent (Layers 1–2 touch ATG §16, Layer 3 §2, Layer 4 §5, so the order is not ATG's; 8.1–8.4 stand in the order of the four definitions of the held OAI26lib file, an order that the needs line of 8.4 forces for 8.4 and that is otherwise four definitions inside one layer). The other folders of OAI26lib, and Ban93, Weil1974 and Cassels1967, could not be read.

Research link: Layers 3–4 restate the two-error rank bound and the modular comparison of ATG (OpenAI 2026, Theorem 2.1, Lemma 5.2), and 2.5 its Lemma 16.3; Layers 8–12 isolate the rules of ACT Theorem A.1 (OpenAI 2026); Layer 1 is elementary transference beside Banaszczyk (1993). Rests on the README and on ATG and ACT as read; both are unrefereed.

## Round 1 findings at this head

| round 1 remark | state | witness at 605b018 |
|---|---|---|
| pass a, F01 (P2): 2.3 cited GlobalFields 3.3 for a statement "without this constant" | repaired | 2.3 (line 176) now reads "With > in place of ≥ this is the last item of GlobalFields 4.2 … GlobalFields 3.3 has the lemma with an unspecified constant. 2.3 adds the case of equality (step 4)". GlobalFields 4.2 on main: its last item gives, for every idele with `|a| > (2/π)^(r₂) D_K^(1/2)`, an `x ∈ K^×` with `‖x‖_v ≤ ‖a_v‖_v`; an earlier item gives `D_K = |d_K|`. The scope paragraph (line 920), the ownership list ("small scalars with the closed bound", line 909) and the downstream line (898) agree. Recomputed for ℚ(i): both constants are (2/π)·2 = 4/π. |
| pass a, C01: `IsFlexiblePrice` without nonarchimedean v | repaired | field `nonarchimedean : IsNonarchimedean v` (Lean line 207); `IsLocalPrice.apply_ofMatrix` no longer takes `hv`; 8.3 says "which carries the hypothesis that v is nonarchimedean". `isLocalPrice_cutPrice` stays true: the trivial absolute value is nonarchimedean. |
| pass a, C02 and pass b, C01: `exists_isSample_cutPrice_self` | repaired | the declaration is gone; 12.1 and the module docstring name `exists_isSample_cutPrice` only. |
| pass a, C03: `hN : 1 ≤ N` | repaired | hypothesis dropped; the Summary, 3.3 and the docstring say N ≥ 0. At N = 0: left side (q·0 − 0)/(q + b) = 0, rank of the 0 × 0 matrix 0. |
| pass a, C04: 3.5(b) wording | repaired | "has the entry 1 at (i, i), a multiple of p^c at (i, j) for i > j, and an entry of absolute value at most p^(−c) at (i, j) for i < j"; against ATG line 901–902 no run of more than three words is shared. |
| pass a, N01 and pass b, N02: Layer 3 definitions under Layer 4 | repaired | `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` stand under `## Layer 3` (Lean lines 99–114). |
| pass a, N02 and pass b, N01: density criterion and `ZLattice.dual` | repaired | 1.1: "read through the inner product: that theorem says that Γ is dense exactly when every real linear functional with integer values on Γ is zero, and y ↦ ⟨y, ·⟩ identifies Γ* with these functionals". The pinned statement is about `Dual ℝ E`, as said. |
| pass b, C02: needs line of 11.3 | repaired | "*Needs:* 2.1, 10.2(c), 11.1, 11.2; SpectralPointsOfPlacedTensors 8.1 (V₁ is monotone, and its value on a triangle)"; 8.1 there states both, degenerate triangles included. |
| pass b, C03: pages of ATG Section 16 | repaired | "ATG Section 16 (pp. 75–85) … (Section 16.3, p. 80)"; Section 16 starts on p. 75 (ATG line 3739), 16.3 is on p. 79–80 (line 3986), Section 17 starts on p. 85 (line 4281). |

## C01 — Two statements are written without the trivial case that their formula does not cover

A reader who instantiates 10.2(c) at the zero matrix with g = W({a, b}) = 0 finds "F(M) = g·log₂ rank M" reading 0·log₂ 0, to which the Conventions give no value (they fix −∞ + c, 2^(−∞) and log₂ 0 only), while F(0) = −∞ by 8.3. The cut prices of 8.4 avoid this by saying "with F_A(0) = −∞", and the Degenerate Check of 10.2 already says "for every nonzero M". Likewise 3.2(c), "an r × r complex matrix B satisfies ‖B‖_F ≥ √r·|det B|^(1/r)", has the exponent 1/r at r = 0; it is used only with r ≥ 1 (11.2, 12.2). The smallest change: "for M ≠ 0" in 10.2(c), line 718, and "r ≥ 1" in 3.2(c), line 262. No stated result changes.

## N01 — The docstring of `exists_isSample_cutPrice` describes a price the statement does not name

The statement is `∃ P, IsSample …`; the docstring's last clause ("its price is `soft_g` of `log₂ u` of the elementary divisors of the flattening across `Y`") describes the witness of README 12.1, not something the theorem asserts. "The README's witness is …" would say so.

## N02 — One line of `Suggested.lean` is longer than 100 characters

The signature line of `IsLocalPrice.apply_ofMatrix` (line 274).

## Dependency check

```
depcheck: 38 roadmaps, 136 edges, 0 problem(s)
```

No UPWARD or CYCLE line. SpectralPointsOfPlacedTensors, the one supplier that is not on main, is a new-roadmap pull request and stands directly before this roadmap in the merge order.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.4, 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes (open head) | yes | grouping, `pad`, flattening rank of a grouped tensor |
| Conventions, 3.4, 9.2 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | labels, wires, their flattening ranks, Δ_S(q) ≤ Δ_S′(q), E_ac ≤ E_ab ⊗ E_bc; the Check E_12(2) ⊗ E_23(2) with ranks 2, 4, 2 is there |
| Conventions, 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, products, powers |
| Conventions, 4.1, 9.2 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | (b) moving a leg, (c) ordinary sums, over every commutative ring |
| 4.2, 9.3 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | prices with a sum constant; the Check that log₂ of a flattening rank is a price with sum constant 1 |
| 9.3 | SpectralPointsOfPlacedTensors 4.2 | yes | yes | δ > 0 gives a spectral point, δ = 0 gives zero |
| 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | price systems, value 0 at zero tensors, conditions (i), (ii) |
| Conventions, 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | wire systems, cost, UP, "a width of A" |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.2 | yes | yes | (R1), (R3), (R4) |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 | yes | yes | (R10): UP = d(a, b)·log₂ rank |
| Conventions, 8.5, 9.3, 11.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | W monotone, segment, triangle (degenerate included), unit square 2 |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w, square terms by four tables, the exact resolution with 2^w terms and entries 0, ±1 |
| 9.3 | SpectralPointsOfPlacedTensors 9.2 | yes | yes | cheap resolutions iff the four-point inequality at every spectral point |
| 3.4, 4.1, 4.2, 8.4, 9.3 | AsymptoticSpectra 3.1, 3.2 | yes (main) | yes | `CoordTensor`, `restrictLE`, `tensorRank`, `flatRank`, monotone under restriction (stated in 3.1) |
| 2.1 | GlobalNumberFields Layer 0 | yes (main, completed) | yes | normalised absolute values, product formula; `finprod_normAbs_eq_one` at the pin |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` |
| 2.2 | SubspaceTheorem 0.1, 0.2 | yes (main) | yes | `AbsoluteValue.LiesOver`; 0.2 names both `finprod_normalizedAbsValue_…_algebraMap` |
| Conventions, 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes (main) | yes | `normAbs` = `normalizedAbsValue`^(1/[K:ℚ]); `absoluteHeight2` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2, 4.4.14 | yes (main) | yes | `latticeCoveringRadius`; 1/2 ≤ μ(L)·λ₁(L*) ≤ n for a full lattice, n ≥ 1 |
| 2.3 (locator), scope | GlobalFields 3.3, 4.2 | yes (main) | n/a | neighbours named for ownership, not used by a route |
| downstream, scope | SubspaceTheorem 0.4; DiophantineApproximationAndTranscendence 0.4, Layer 3 | yes | n/a | possible consumers, not suppliers |

StructuredBlockOperators and ReinforcementLearningConvergence, named in the scope section as non-owners, are open new-roadmap pull requests. ArithmeticTensorPricesPartII is a package on the board that has a target and no README yet.

## The adversarial pass

`Suggested.lean`: every declaration with its context.

| declaration | context | instances, values on each side | result |
|---|---|---|---|
| `exists_mem_norm_sub_le_of_forall_dual` | no section variables; Γ a ℤ-submodule, dual `ZLattice.dual` | Γ = ℤ, x = 1/2, H = 1/2: only y = 0, 1/2 ≤ 2. Γ = ℤⁿ, x = (1/2, …): hypothesis only for H < 1, √n/2 ≤ n². Γ = ℤ + √2ℤ: Γ* = 0, distance ≤ 1/H for all H. Γ = 0 in ℝ: Γ* = ℝ, tests force \|x\| ≤ 1/(8H) ≤ 1/H | true |
| `exists_mem_closedBalls` | none | ℚ: 1 ≤ ∏R_p·R_∞ is 2^(ρ_∞) ≥ m, an interval of half-length m meets every class mod m. ℚ(i), finite R = 1: 4·4 ≤ R_∞², R_∞ ≥ 4 = 2²; dual minimum 4 ≥ r^(3/2) = 2.83, covering radius of ℤ[i]/4 is 0.18 ≤ 1. Normalised norm of `adicCompletion` is `absNorm`-based (`NumberField.FinitePlace.norm_def`), so R_v = 2^(ρ_v n_v r) | true, equals 2.5 |
| `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` | none | 1.5·2^(−P) to 0, P ≥ 1: g = 0 gives 1.5·2^(−P) > 2^(−P), g ≠ 0 gives ≥ 2^P − 1.5·2^(−P); fails. 2^P + 2^(−P) to 0: holds | match 3.1 |
| `le_rank_of_add_add_eq_one` | none | N = 0: 0 ≤ 0. I₂ example: (2 − 0.7213)/2 = 0.639 ≤ 1. E = 0, b = 0: N ≤ N | true |
| `flatRank` | `[Field F] [DecidableEq ι]`, no `Fintype` | `Matrix.rank` at the pin is `cRank.toNat`, so no `Fintype` is needed; same body as AsymptoticSpectra's | sound |
| `DyadicLE`, `flatRank_le_of_dyadicLE` | `[Fintype J] [DecidableEq J]` | X = Y: m = 1, identity, C = 0. Two parties, X = I₂, Y = ⟨1⟩: ranks 2 > 1, and the rank-one approximants have height ~ cn·2ⁿ, not Cn. Y = 0, X = scalar 1/2: 2^(−n) is not (2n)-close to 0, so not ⪯₂. Route recomputed with s = 0 (k′ = 0 gives 1 ≤ ‖L′‖^N < 1) | true |
| `IsNonzero`, `pad` | `[Field K] [DecidableEq X]` | bodies equal those of SpectralPointsOfPlacedTensors; different namespace | sound |
| `softMax` | none | soft₁(0, 0) = 1; soft₂(2, 0) = 2 log₂ 3 = 3.170; (c, ⊥) ↦ c; empty ↦ ⊥ on both branches; w ≤ 0 ↦ sup | matches 8.1 |
| `IsIntegralRestriction`, `IsBlockFamily` | `[Field K]` | e₀ ⊗ e₀, e₀ ⊗ e₁: same index at a, not a block family. A site of dimension 1: at most one nonzero member | match |
| `IsFlexiblePrice`, `IsLocalPrice` | `[Field K] [DecidableEq X]` | entry size for \|·\|₃ satisfies all fields at W = 0; for the usual \|·\| the field `nonarchimedean` fails. F(1) = 0 from `map_mul`. m = 0 in `map_sum`: ⊥ = ⊥ | match 8.3, 8.4 |
| `cutWidth`, `cutPrice`, `isLocalPrice_cutPrice` | `[DecidableEq K]` for the trivial absolute value | S on one side, g > 0: ranks ≤ 1, values 0, sup = 0. S on both sides: Σ 2^(g log₂ r_i / g) = Σ r_i. g = 0: all values 0. S = ∅ is excluded by `S.Nonempty`, where disjoint supports would fail | true |
| `ofMatrix`, `rectDiagonal`, `IsLocalPrice.apply_ofMatrix` | `[Field K] [DecidableEq X]` | cut price, trivial v: g log₂ r on both sides. Entry size, \|·\|₃, diag(1, 3): 0 = sup(0, −1.585). \|·\|₃^0.7, W = 1: log₂(1 + 3^(−0.7)) = 0.549. r = 0: ⊥ = ⊥ | true |
| `archNorm`, `arch` | `[NumberField K]` for `arch` | (1, 1) over ℚ: 1/2. I_r: (1/2) log₂ r. ℚ(i), 1 + i: 1/2 | match |
| `HasArchObstruction`, `IsLocalPrice.hasArchObstruction_ofMatrix` | `[NumberField K] [DecidableEq K]` | k = 0 always decomposes (E = 1, Z = 0), so the negation is about some k ≥ 1. ((5, 2), (2, 1)): rank 2ⁿ − 1 at distance 0.172ⁿ saves log₂(2ⁿ/(2ⁿ − 1)) → 0 < γ. g = 0: Z = 0, ‖M‖ⁿ ≤ 2^(−αn) contradicts arch(M) ≥ 0 | true |
| `HeightInequality`, `IsLocalPrice.heightInequality_ofMatrix` | same | diag(1, 3) over ℚ, cut price, s = {3}: keeping entries with at most θk factors 3 (θ < 1/2) gives β = −θ log₂ 3 > −0.79 and β + 1.661 > 0.87 ≥ 0.5. I_r, s = ∅: equality | true |
| `IsSample`, `exists_isSample_cutPrice` | `[NumberField K]`, A any field | ℚ, v = 3, e = 1, diag(1, 3): P = log₂(4/3) = 0.415 ≤ H = 1. All-ones 2 × 2: one divisor 1, P = 0 = H. e < 0 admits no u (u(pᵏ) would be unbounded while u(pᵏ) ≤ u(1 + pᵏ) + 1 = 2), and e = 0 would need u(0) = 1 | true |
| `sum_div_add_arch_ge_of_isSample` | `[DecidableEq A]` | diag(1, 3): −0.585 + 1.661 = 1.076 ≥ 0.5. diag(1, 15), s = {3, 5}, t = (1, 2): −0.585 − 0.943/2 + 3.910 = 2.853 ≥ 0.5. ℚ(i), M = (1 + i), v above 2: −1/2 + 1/2 = 0 ≥ 0, tight | true |

README: every numbered section.

| section | recomputed | result |
|---|---|---|
| 1.1 | Γ = ℤ(1, 1) + ℤ(1, −1): Γ* = (1/2)Γ, w = (1/2, 1/2) primitive, ⟨w, (1, 1)⟩ = 1; ℤ × 0 has dual ℤ × ℝ | sound |
| 1.2 route | C(n) with h = H/√n gives n²/H. Step 1: n³ + 1/(64(n + 1)) ≤ (n + 1)³. Step 2: n³ + (n + 1)² ≤ (n + 1)³. Step 3: cube side 2√(n + 1)/h, Minkowski ratio 2^(n + 1) > 1. Step 4: \|s\| ≤ 1/(8⌊J⌋) ≤ 1/(4J). Step 5: the two tests differ by \|s\| ≤ 1/8, norms² ≤ (n + 1)h², n³ + 1/(16(n + 1)) ≤ (n + 1)³; dimension 1 uses C(0) | sound |
| 1.3, 1.4 | (b): f ∘ A = ⟨v, ·⟩ with v ⟂ ker A. 1.4: m = 2\|ι\|, ‖(u, u′)‖ ≤ 4\|ι\|²/C ≤ 1; ι = {1}, y = 1/2, ε = 1/4 fails the test p = 1 | sound |
| 1.5 | mesh (ℤ/17) × 3ℤ, dual 17ℤ × (1/3)ℤ, g = f = (0, 1); \|g·σ(x)\| ≤ \|I\|QHB < QD against a conjugate ≥ QD | sound |
| 2.1, 2.2 | 1 + i: −1/2 + 1/2 = 0; (2, 2): 3/2 − 1 = 1/2; 5 in ℚ(i): 2·(1/2)·(−log₂ 5). `height2` at the pin has exponents mult/(2r) on the sum of squares and 1/r at finite places | sound |
| 2.3 | N(𝔞) = 2^(−r Σ n_v R_v); `convexBodyLT_volume` = 2^(r₁)π^(r₂)∏f^mult; 2^(r − r₁ − r₂) = 2^(r₂); ±8 on the boundary | sound |
| 2.4 | (1/2, 1/3): log₂ 6; 1/(1 + i): 2·1·(1/2) = 1 | sound |
| 2.5 | AM–GM: norm ≥ √r·2^(r₂/r)·2^(Σ n_v ρ_v)·\|d\|^(−1/r) ≥ r^(3/2); μ ≤ r/r^(3/2) ≤ 1 | sound |
| 3.1–3.5 | (a): exponent −bj + q(s − j) is least at j = R. 3.3(b): s ≥ (1 − ε²)N, minor ≤ (1 + ε√(N/s))^s. 3.4: blocks of J ⊗ I_N share ε²·aa′N. 3.5: p = 2, m = 2, N = 8, q = 40: ε² = 2^(−81), bound 4.0000 | sound |
| 4.1, 4.2 | scaling X by 2^a shifts c by a; (c − e)n > 0 gives det ≡ 1 mod 2; (c − log₂ r)(N/k′ − 1) ≤ C″ fails as N/k grows | sound |
| 5.1–5.3 | (a): heights A(4^w − 1), (1, 1) gives tables ≤ 8, e = −3. (b): bonds carry 2⌈w/2⌉, w, 2⌊w/2⌋, w bits. (c): tables ≤ 2^((3C₀ + A)w), valuation ≥ Aw. (d): ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋ | sound |
| 6.1, 6.2 | square of the one-row table: 1, −1/2, −1/2, 1/4, total 1/4; three rows at b = 0 violate \|R\| ≤ 2^b and 1.5·2^(−P) is not P-close to 0 | sound |
| 7.1–7.3 | rank of a word ≤ N·2^(−δk\|H\|/ℓ); ‖E‖ ≤ (N_𝒱 2^(−p))^(k\|H\|) < 1; N_𝒱 = 1 leaves F_k empty and 1 not P-close to 0; trivial table passes exactly for δ ≤ 0 | sound |
| 8.1–8.5 | `softMaximum` at β = (ln 2)/w is w log₂ Σ 2^(c_i/w); mean bound by AM–GM; entry size local only at width 0 | sound |
| 9.1–9.3 | (3, 1) ⊗ (1/9): log₂ 9; triangle inequality of d_W from E_ac ≤ E_ab ⊗ E_bc; unit square: V₁ = 2, d_Φ sums √2 > 1 | sound |
| 10.1, 10.2 | padding rows force the first r columns of L⁻¹ to vanish there; (3, 6) = (1)(3, 0)((1, 2), (0, 1)); strictness at ε = 1/3; off-diagonal unit in ((0, 1), (1, 0)) | sound, see C01 |
| 11.1–11.3 | step 4: \|m\|_v^(n r^(n−1)) ≤ 2^(n a_v (N − k_n)); 3.2(c) gives arch(M) ≥ (1/2) log₂ r + (1/r)Σ n_w log₂\|m\|_w; sign averaging gives c₀ = [K : ℚ]^(1/2); V₁ of the three collinear points 1, with (1/2, 1/2) added 1.207 | sound |
| 12.1–12.3 | raw cost g against g log₂(1 + \|π\|^(t/g)) < g; divisors do not grow under B·M·C by the perturbation clause; T = 30: places 3 and 5, 2 < 4.907 | sound |

## Verified sound

- Declarations read: 31 of 31 (10 theorems, 21 definitions and structures). I compared the elaborated type of each with its README statement: all agree; five definitions (`pad`, `ofMatrix`, `archNorm`, `HasArchObstruction`, `cutWidth`) do not carry a section instance their bodies do not use, which changes nothing. I ran no Lean.
- README targets read: 41 numbered sections of 41, with the Conventions, the scope section and the supplier contracts.
- Headline theorems: the seven of the Summary (transference; ranks under two errors; adelic covering; modularity of flattening ranks; forced values; product-formula bounds with the obstruction and the height inequality on matrices; cut prices and cut samples) are all stated, by ten theorems. None is forced through a stand-in. No declaration follows by one tactic or one library lemma, and there is no `example`.
- Checks tested: 103 Check bullets recomputed against the statements of their sections and against each other; none false, none vacuous.
- Locators verified in the texts: 14 (ATG Theorem 2.1, p. 6; Definition 5.1 and Lemma 5.2, p. 12; the example after Theorem 6.1, p. 19; Section 16, pp. 75–85; Section 16.2 and display (16.4), p. 78; Lemma 16.3, pp. 78–79; Section 16.3, p. 80; ACT Section A1, pp. 5–6; Theorem A.1 (1)–(3), p. 6; the paragraphs before and after it, pp. 6–7; Lemma A.6, p. 12; the file `Defs.lean` of OAI26lib). ATG uses base-2 logarithms in its Part IV, so Lemma 16.3 has the threshold of 2.5.
- Pinned declarations: all 79 fully qualified Mathlib and Tau Ceti names of the README exist at the pins in the files the contracts name; the statements of `normAbs`, `height2`, `ZLattice.dual`, `AddSubgroup.dense_iff_forall_dual_eq_zero`, `softMaximum`, the Smith normal form with its two divisibility theorems, `exists_forall_dvd`, `ValuationSubring.exists_eq_mul_diagonal_mul`, `exists_ne_zero_mem_ideal_lt`, `abs_det_le_prod_sum_abs`, `abv_det_le_prod_of_le` and `Matrix.rank` were read and agree with what the README says of them.
- Sibling citations checked: 21 rows above, each opened on main or at the open head.
- Ownership: no roadmap on main or open states flexible or local prices, P-closeness, ⪯₂, the height inequality or samples (search by object); transference for lattices, the adelic Minkowski lemma and softmax on vectors have the owners the scope section names. No declaration shares a fully qualified name with a readable roadmap. The package adds nothing to a supplier and states no gap.
- Policy: no pull-request number, process word, machine path, `lemma` or `set_option` in the README, the Lean file or the manifest.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are uncertified: their locators were not opened. ATG itself cites Ban93 as "(2.2), p. 632" (ATG line 3979), which is the locator the README gives.
- OAI26lib: only `Price/Defs.lean` is held; the five other folders the README names as context could not be compared.
- ArithmeticTensorPricesPartII has no README, so what the scope section says it treats cannot be checked against it.
- Truth is checked by computation and by reading the routes, not by a proof assistant: every Lean statement still ends in `sorry`.

## Source issues

- none

## For the human reviewers

- **Scope.** The sources that locate the roadmap's notions, ATG and ACT, are unrefereed December 2026 preprints with a corporate author; 21 of 41 sections cite no published source (README Conventions, "Sources"); the three refereed references are background only.
- **Licence.** `IsFlexiblePrice` and `IsLocalPrice` in `Suggested.lean` parallel `FlexPrice` and `Price` of openai/math, `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean` (same laws, fields `width_nonneg`, `width_singleton`); the manifest records Apache-2.0.
- **Not tested.** OAI26lib has the largest share of source mentions and only one of its files was readable; wording and arrangement of Layers 1, 3, 5–7, 11 and 12 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "605b01848a73ffde1bdb56d7ae38fd9a19af0e40", "job": "RT-ArithmeticTensorPrices~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
