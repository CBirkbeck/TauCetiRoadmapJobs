<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43142#issuecomment-7967170123 -->
Red team round 2 pass a (claude) of b6342ba

Verdict: accepted

**Source independence:** 11 passages compared with 2 sources (OAI26lib, ATG), none shared (longest common run 4 words, in a list whose order the quantifiers force); largest share OAI26lib, 37 of 37 locator lines of Layers 1–7, against 15 printed locators into ATG and OAI26 in Layer 8; contents compared with OAI26lib (it has no table of contents; its file list and import order under Flats/Press): independent.

**Research link:** the headline targets restate the geometric half of the "press" of OpenAI's formal library (OAI26lib, 2026), the formal counterpart of the compression lemma, Lemma 10.1 of OpenAI, *Arithmetic tensor geometry* (2026), which cites OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026), Sections 11–13. Rests on the README (Summary, Layer 8) and on ATG Section 10 and the library files, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance: every headline (2.5, 2.7, 4.2, 4.3, 5.2, 7.4) is carried by openai/math's Lean library, unrefereed, files opened. Field: mathematics (combinatorics, metric geometry). The pull request's author is no author of a source.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. The one finding of round 1 and its small corrections are repaired at this head, and no repair introduced an error. The full pass was run again on all 39 sections, the 24 declarations of `Suggested.lean` and the unit added to RegretMinimizationAndEquilibria, this time with 34 files of OAI26lib opened (round 1 had left the files behind the Remarks of 7.1 and 7.4 unopened). No statement, Check, route step, constant, locator or supplier citation was found false or unsupported, and the filed text is carried without departure. Accepted; one small correction and four format notes, none blocking.

Source independence: 11 passages compared with 2 sources (OAI26lib, ATG), none shared (longest common run 4 words, in a list whose order the quantifiers force); largest share OAI26lib, 37 of 37 locator lines of Layers 1–7, against 15 printed locators into ATG and OAI26 in Layer 8; contents compared with OAI26lib (it has no table of contents; its file list and import order under Flats/Press): independent.

Research link: the headline targets restate the geometric half of the "press" of OpenAI's formal library (OAI26lib, 2026), the formal counterpart of the compression lemma, Lemma 10.1 of OpenAI, *Arithmetic tensor geometry* (2026), which cites OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026), Sections 11–13. Rests on the README (Summary, Layer 8) and on ATG Section 10 and the library files, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance: every headline (2.5, 2.7, 4.2, 4.3, 5.2, 7.4) is carried by openai/math's Lean library, unrefereed, files opened. Field: mathematics (combinatorics, metric geometry). The pull request's author is no author of a source.

## Round 1: repairs verified

| round-1 remark | state at this head | witness |
|---|---|---|
| pass a, F01 (P2): the waist and the short deck had the status "T1 given …", weaker than filed | repaired | the Status lines of 2.5 (line 276) and of 5.2 (line 618) read "*Status:* T1."; the Conventions (lines 22–23) define T1 and T2 only, and the sentence on "T1 given X" is gone; no other "given" or "inherit" status in the file. The supplier's own status stays in the contract of ArithmeticTensorProductFormulaPartII §4.5 ("status T2 there", line 1036) |
| pass a, C01: the *Needs:* line of 2.5 cites a layer of RegretMinimizationAndEquilibria | applied differently; the reason holds | I made the substitution `RegretMinimizationAndEquilibria §2.3` on a scratch copy and ran the section check: it answers `UNRESOLVED: … RegretMinimizationAndEquilibria §2.3: not in the README`, because the supplier on main has no 2.3 until the unit is applied. The route (line 263), the Dependencies of Layer 2 (line 328), the Scope section (line 998) and the contract (line 1053) cite §2.3. Settled; the line takes `§2.3` when the unit is in the supplier |
| pass a, C02: "a class that excludes a cube" was undefined and its equivalence unowned | repaired | the Remark of 7.4 (line 890) now says that ArithmeticTensorProductFormulaPartV "is to define when a class excludes the n-cube (the distance \|s Δ t\|^(1/2) on the subsets of {1, …, n} is not one of its members), to build 𝒞-meshes for every class that excludes a cube, and to show that 𝒞_ℚ excludes the n-cube exactly when there is no flat over ℚ in dimension n"; the Scope sentence (line 989) agrees. Checked against the filed text of that part on the board (its §§1(a), 1(vi), 2(e) and its notation paragraph): same definition, same equivalence |
| pass a, C03: that 𝒞_K is a class was cited only from inside a route | repaired | the Conventions (line 29) give each property with its owner: closed (ArithmeticTensorPricesPartII §8.4(c)), pull-backs and positive multiples (API of PlanarPricesInPositiveCharacteristic §1.2), insertion (§8.4(c) with the triangle inequality), the two laws (§8.4(a)). I opened all four at the open heads: §8.4(c) gives q ≤ (1 − t)·p∘f + t·p∘g, hence d(a, ∗) ≤ t·d(a, b) and d(∗, b) ≤ (1 − t)·d(a, b), and the triangle inequality makes both equalities; the API of §1.2 has c ≥ 0 and every map g. 5.2's *Needs:* line now has PlanarPricesInPositiveCharacteristic §§1.2, 4.2 |
| pass b, C01: four names coincide with the library's | repaired | the Conventions (line 21) name five: `LaneFabric.vol`, `LaneFabric.rate`, `LaneFabric.energy`, `LaneFabric.loss`, `LaneMixer.bank`. Confirmed in Press/Net.lean (vol, rate, energy, loss) and Press/Score.lean (bank); the other nineteen last components differ (for example err, Mixed, score, Mix, total) |
| pass b, N01: needs lines of 2.7 and 7.4 incomplete | repaired | 2.7 (line 316) lists §§1.1, 1.3, 1.4, 1.5, 2.3, 2.5, 2.6; 7.4 (line 892) lists §§3.8, 5.5, 6.1, 6.5, 7.1, 7.2, 7.3; 5.5, 6.3 and 6.5 gained §4.2, §§1.2–1.3 and §4.2; the Dependencies paragraphs agree; the section check reports no cycle |
| pass b, N02: a second plan adds the same id to the supplier | still so | see N04 below |
| pass b, N03: the supplier's list of consumers | not actionable in this package; the reason holds | a package carries the unit alone; the entry is written when the unit is applied |

No repair introduced an error: the three changed statuses, the Conventions bullet, the Remark of 7.4 and the added needs were each recomputed (rows 5.2, 2.5, Conventions and 7.4 of the table below).

## Findings

None.

## C01 — In the unit added to RegretMinimizationAndEquilibria, the hypothesis N ≥ 1 of the rows statement is implied by the others wherever it matters

The second bullet of the added §2.3 and `exists_rows_sum_le_of_bestResponse` ask "every integer N ≥ 1 with R log |κ| ≤ ε² v N". At N = 0 the second condition reads R·log |κ| ≤ 0, which with R > 0 forces |κ| = 1, and then the conclusion is the empty sum 0 ≤ 0; for |κ| ≥ 2 the condition already excludes N = 0. So `hN : 1 ≤ N` changes nothing in the Lean statement. It is harmless, and the prose at ε = 1 speaks of an average, which does need N ≥ 1. Would either keep it for that reading and say so in the docstring, or drop the binder; no consumer is affected (2.5 has N = (n + l + 1)·2^k ≥ 1).

## N01 — The Examples line of Layer 8 names an example that no section works out

"The two potentials of difference 1 on the loop of 1.3" (line 948) refers to item 1 of 8.2, but only this roadmap's side is computed (W = 2, V = 4 in the Check of 1.3). If the line stays, would add ATG's value: with n = 2 positions, d = 1 and two arcs of width 1, Y² = nd·Σw² = 4; and would say that ATG Section 10.3 asks arcs to join distinct bases, which the one-base loop does not.

## N02 — CATZeroSpaces §1.1 is in the supplier contracts for 5.2 but on no *Needs:* line

The route of 5.2 (line 606) names it only to identify the inequality, and the contract (line 1040) says the same. Would add it to the *Needs:* line of 5.2 and to the Dependencies of Layer 5, as the filed text has it, or say in the contract that it is a comparison and no input.

## N03 — "Cost" has three meanings

The cost c(a) of a supply (3.1), a cost as a map from markets to ℕ (3.1, 3.8, 4.3) and a cost table (5.3); the Summary's "the value c of the cost at its market" uses the letter of the first for the second. Would write the map's value as A, as 4.1 does in α(shape, A).

## N04 — A second plan on the board adds the same id to RegretMinimizationAndEquilibria

The design of ArithmeticTensorProductFormulaPartIV, later in the merge order, cites a RegretMinimizationAndEquilibria §2.3 with a part (b). The second to merge renumbers its addition and its citations.

## Supplier citations of the changed sections

Every section is new to main. Roadmaps not on main were read at the open heads the section check names.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §6.2 | yes (open head) | yes | closed; pull-backs and positive multiples; insertion with d(a, ∗) = t·d(a, b), d(∗, b) = (1 − t)·d(a, b); the two laws of its §6.1 |
| Conventions | ArithmeticTensorPricesPartII §6.1 | yes (open head) | yes | Busemann convexity and the crossing inequality, in the forms `Suggested.lean` restates (bodies identical to that roadmap's `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsWireMetricClass`) |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | dual-test prices over a field, d_p; (a) laws; (c) compactness and extension; step 5 of its route: the class over ℚ |
| Conventions, 3.5, 5.2, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) d_p is a pseudometric; API: x ↦ c·q(g_*x), c ≥ 0, with wire c·d_q∘g |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (open head) | yes, in step 1 of its route | 𝒞_K is a class for every field K |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head, earlier in the merge order) | yes | clause (f): d(o, z)² ≤ (1 − t)d(x, z)² + t·d(y, z)² − t(1 − t)d(x, y)² for o at fraction t; cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), which I opened (status T2, earlier in the merge order) |
| 5.2 (route), contracts | CATZeroSpaces §1.1 | yes (main) | yes | midpoints with the CN inequality (N02 on the needs line) |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | Walsh characters, coefficients as averages, Plancherel, normalised convolution |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | the transform of the indicator of U is \|U\| times the indicator of U^⊥ |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | `hedge` with weights exp(η·S), regret ≤ Δ·(T·log n/2)^(1/2) |
| 2.5 | RegretMinimizationAndEquilibria Layer 2, its section on multiplicative weights against best responses (§2.3) | the unit this package adds; Layer 2 on main ends at 2.2 and the supplier names no 2.3 | yes | rows against best responses at ε = 1 |
| §2.3 (addition) | RegretMinimizationAndEquilibria 1.1, 1.2 | yes (main) | yes | `simplex`, `OnlineAlgorithm.play` (the play at time t reads the payoffs before t only, which the adaptive choice of rows needs), `hedge` |

## The adversarial pass

24 declarations of `Suggested.lean` (21 definitions and structures, 3 theorems; no `variable`, every binder in its own signature, which the recorded elaborated types confirm), 2 declarations of the addition, and the targets of the 39 sections. No Lean was run in this pass.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `dyadicHead`, `dyadicHeads`, `dyadicPacket`; 1.1 | k = 2, u = 1; k = 0; u ≥ k | H_1 = {00, 01}, P_1(01) = {01, 11}, 2·2 = 4; one vector, 1·1 = 1; τ_u = 0 | holds | none |
| `PortFrame`, `LaneFabric`; 1.2 | ℤ/3 with lanes (1, 2) and (1, 1) | x + 3 = x; x + 2 ≠ x; widths (1, 0) fail w(z, p) = w(send z, rev p) | Checks true | none |
| `vol`, `rate`, `energy`; 1.3 | loop on ℤ/2; empty fabric; a live base | load 2, W = 2, Σ load = 4 = 2W, n = 2, level = ⌊4/2⌋ + 1 = 3, energy 8, V = 4, potential 6; n = 0, level 1; level > T/n gives Σ_b rate(b, ∗) = T/#X < level·#live | holds | none |
| `packetError`, `loss`, `IsMixed`; 1.4 | half-loaded pack, k = 6, 7 | per level u < k: 2^(k+u) + 2·2^(k+u−2); loss (3/2)·2^k(2^k − 1) = 6048 ≤ 7168, 24384 > 16384 | Checks true | none |
| `repack`; 1.5 | swap of 1, 2 on ℤ/4; composition | 0 ↦ 2, 1 ↦ 3, 2 ↦ 1, 3 ↦ 0; widths w(b, σ(σ′x)) | holds | none |
| `laneCharacter`; 2.1 | f = (3, 1); s = {1} ⊂ ℤ/2; s = ∅; s = {0} with c(0) = 0 | f̂ = (4, 2), 16 + 4 = 2·10, 2·(3 + 3) = 16 − 4; −1; 0; 0 | holds; `TauCeti.walsh` is ∏_(i∈S) (−1)^(x_i) on ι → ZMod 2 at the pin | none |
| 2.2(a)–(c) | Γ = 𝔽₂², H = {00, 10}, f = 1_H; H = 0; H = Γ | 4·(2² + 0²) = 16 = 2·(4 + 4); over H instead 8; ĝ = f̂·Σ_h χ_w(h) | holds; `Submodule.sum_addChar_dotProduct` asks a domain and a primitive character, met by ℝ and the sign character | none |
| `LaneMixer`, `penalty`; 2.3 | n = k = 1; n ≠ h + k; w = 0 | L(id, 1) = 1 + 0, L(id, 0) = 3; 2^(h+l+k) ≠ 2^(n+l); 2^(k+1) − 1 ≤ (k + 1)2^k | holds | none |
| 2.4(ii) | the shear; k = 2 | (e_j + b)_j = 1 + 1 = 0, so x ↦ x + x_j(e_j + b) is an additive involution fixing P_j(0) and the low part; ℓ_(j+1)(μ′) = ℓ_j(μ)(1 + χ_w(μ(b))); Σ_w L = 3 + 2 = 5 ≤ 9 | holds | none |
| `IsMixerDeck`, `exists_laneMixer_deck`; 2.5 | n = k = 10; k = 0; n + l = 0 | R/v = 2^k, ln #columns ≤ (n + l)·ln 2 ≤ n + l, so R·ln #columns ≤ v·N; 3vN ≤ 4N(k + 1); N = 11264 against 1024²·6.9305/8 ≈ 9.08·10⁵; N ≤ 4N; no column | holds, T1 from the cited sections | none |
| 2.6(i)–(iii) | n = k = 1, f = (3, 1) | 9 + 1 + 16 = 26, 2·26 = 3·16 + 1·4; centre (1, −1), 2; 26 − 2 = 24 | holds | none |
| `packScore`, `bank`, `isMixed_repack_of_bank_le`; 2.7 | k = 7 repair; B = ∅; n ≠ h + k | 128 + 2·32 = 192 ≤ 16384; Σ_ρ vol² ≤ 2·load², loss ≤ 4(k + 1)·2·energy; 0 ≤ 0; no mixer | holds; goodness is not needed and not asked | none |
| 3.1, 3.5, 3.6, 3.7, 3.8 | one-way and two-way two-site markets; zero demand; empty family; 𝒞′ ⊆ 𝒞 | not connected, connected; quotes x ≥ 1 and x ≥ 1/2; all x ≥ 0; fair iff φ = 0; kept (3, 5) gives mode 0; fair for 𝒞′ ⇒ fair for 𝒞, sound for 𝒞 ⇒ sound for 𝒞′ | holds; Quote, Fair, Sound, Strategy and the strategy class agree with Press/Technique.lean field by field | none |
| 4.1, 4.2(i) | each step | Σ drift² = energy + loss ≤ 9(k + 1)·energy; N·Σ drift² ≤ (8n/2^k)·9(k + 1)·energy = δ²V²; r = 1: √128 ≤ 16, √2 ≤ 2; r = 0: 8V² ≤ 9V²; busy depends on the box base only, so n′ ≤ #S·N; 100·8 = 800, 1 + 2·800 = 1601 | holds; the nine fields and three rates agree with Geo/Bill.lean and Geo/Rates.lean | none |
| 4.3(ii), (iii) | r = 0, r = 1 | 0.999992a; 1601.999992a + 32bα; δ(0) = 8.485, δ(10) = 0.8795, δ(20) = 0.0380 | holds | none |
| 5.1 | caps; #s = 16, μ = (3, 1) | o and (∗, e) share the empty walk in mode 0, (e, ∗) and (∗, e) the walk along e in mode 1; 2 + 1 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; 2 > 0 | holds; cap and place agree with Geo/Shrink.lean | none |
| `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsPseudometricClass`, `dist_le_of_far_pair`; 5.2 | boundary values; Euclidean lens; ℓ∞ on four points; zero class; empty family | 4d(m, c)² ≤ 1 − 0.998001 = 0.001999 ≤ 0.01; 4d(m, y)² ≤ 3.001999 ≤ 3.24; 0.05 + 0.9 ≤ 0.99; 0.8663; ℓ∞: CN at z = c and z = y forces d(c, y) = 0 ≠ 1; hypotheses fail (0 < 0.999); vacuous | holds given the CN clause; constants agree with Geo/Discount.lean (waist) | none |
| 5.3(f), (g) | far and near labels; ϱ ≥ 0 | 0.99 + 0.01 = 1; 0.999 ≤ 0.99992; weight of ϱ ≥ #s/2 ≥ #s/8 and (#s/8)ϱ ≥ #s(1 − q₀) − (#s/8)w(d); second claim ≤ #D·#s·δ + 0 by (enough) | holds | none |
| 5.4(h), 5.5(j) | #D = 1, 6 | N·2^k = n; G = 16, 384; 16 and 2401 directions; α = 8(1 + 2c), 343(1 + 2c) | holds | none |
| 6.1 | 𝔽₂^e; path on 25 points | (M − 1)/M < 3; (M − 1)² > M for M ≥ 4; 156/25 = 6.24 | holds; Mesh (involutions, walk, centre bound 3) agrees with Euc/Mesh.lean | none |
| 6.2 | single base; k = 3 | P_j = 2s(1 − 2^(−(j+1))); P_k(ν) ≤ 2g(P_k + 1/2); cuts 3, 3, 1, 0; Σ #H_span ≤ (1 + 2·2)·#live | holds; cut is `Nat.findGreatest` in Geo/Diffuse.lean | none |
| 6.3, 6.4, 6.5 | room; #D = 6 | 8g² + M/4 ≤ 3M/4; (16Ξ/M + drift)·3M = 48Ξ + 3M·drift ≤ 100Ξ + 3M·drift; N·2^k ≤ 8n from Σ #H_span ≤ 8·#live; 2704 ≤ 4096, > 2048 | holds | none |
| 7.1–7.4 | zero class; d = 1, 2; the constants | path on 2^r points, d = 2, M = 2^r; 128 ≤ 1024, 144 ≤ 1024, 104992 ≤ 144⁴ = 429981696; 1.000001·0.999992 = 0.999992999992; 1633.999992 ≤ 2500; last > 9.21·10⁶ | holds; dirs, size, rise, weights and the order of choices agree with Geo/Strategy.lean | none |
| Remark of 7.1 | where the failure of a flat occurs | of 82 files of the folder Press, the hypothesis occurs in FeedbackAPI, Technique, Geo/Strategy (batch_exists, the instance), Iteration (compressed) and Tune (armed), and as an untyped binder in Result; 501·S cycles, target E/r^4000 | as the Remark says | none |
| Conventions: 𝒞_K is a class | t = 0, 1/2, 1; constant map | d(a, ∗) ≤ t·d(a, b), d(∗, b) ≤ (1 − t)·d(a, b), equalities by the triangle inequality; t = 0 puts ∗ at a; a constant pull-back is 0 | holds | none |
| addition §2.3, both bounds | n = 1; ε = 1, y = 1; ε = 2; one column; N = 0 | S ≤ (1 + ε)S; e ≤ 3; e² > 7; log 1 = 0; y² ≤ εy on [0, ε] gives W_(t+1) ≤ W_t(1 + (1 + ε)η⟨p_t, u_t⟩); (R/ε)·log \|κ\| ≤ ε·v·N; 1024·ln 1023 ≈ 7097; N = 0 forces \|κ\| = 1 | holds | C01 |

## Verified sound

- Declarations read: 24 of 24 and 2 of 2 in the addition, each against its README statement and its recorded elaborated type. Targets read: all 39 sections, every line, with the Summary, Conventions, Scope and contracts. Checks tested: 46 in the README and 4 in the added unit, all recomputed, none false, none vacuous.
- Headline theorems (Summary): certificates (4.2(i), 4.3(ii)), the waist (5.2(e)), strategies from meshes (7.4(iv)), mixers (2.5(iii), 2.7(v)). The waist and both mixer statements are stated; certificates, strategies and the case of dual-test prices are named in the module docstring as not statable, with the missing carriers (moves, patterns, validity, quotes, outcomes; dual-test prices). No padding: every definition is used by one of the three theorems, and none of the three follows from one library lemma.
- Library names at the pins: 13 Mathlib and 6 Tau Ceti names of the README and the 2 Mathlib names of the addition, all present with the content used.
- Locators verified: 34 files of OAI26lib at commit 25d68c0 opened and compared with the locator lines of every section of Layers 1–7 (definitions, constants and declaration names agree); 15 of 15 printed locators into ATG and OAI26 (ATG Section 10.1 p. 38, Lemma 10.1 p. 39, Section 10.3 p. 41, cube exclusion p. 42, Section 10.4 p. 44, Section 11 p. 50, Lemma 11.1 p. 51, Section 15.3 p. 71; OAI26 Definition 11.1 p. 54, Proposition 11.2 p. 55, Theorem 12.1 p. 59, Lemma 12.2 p. 61, Theorem 13.1 and Lemma 13.2 p. 63, Lemma 13.3 p. 68).
- Sibling citations checked: 12 (table above). Ownership searched by object (fabrics, mixers, packet errors, the midpoint discount, multiplicative weights against best responses) on main and at the open heads: no second owner; no declaration name of the file or of the addition occurs in another roadmap's Lean file. The parts of the family the README says are "to state" something (IV, V, VII, IX) are packages on the board, and no *Needs:* line names them.
- The supplier addition: RegretMinimizationAndEquilibria is on main; its Layer 2 ends with `### 2.2`, the README names no 2.3, and the unit is a `### 2.3` in the layer's form with its needs line as the layer writes them; no gap, no record line, no source beyond its own derivation, which I redid; its declarations use the supplier's `hedge`, `OnlineAlgorithm.play` and `simplex` by full name, and `⬝ᵥ` is unscoped at the pin.
- Direction of supply: `depcheck: 83 roadmaps, 328 edges, 0 problem(s)`.
- Needs of the sections: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormulaPartII read at their open heads.
- Policy: the pull request changes only this package's folder (the unit under `additions/` included) and its reports; no `set_option`, no `lemma`, no sorry'd data, no pull-request number, process narrative, machine path or line-number locator in the README, the Lean file or the unit.
- Filed text: 13 sections compared (the scope and conventions paragraphs and §§1–12 of board issue 40867); departures: none. The filed forms for prices are the case 𝒞 = 𝒞_ℚ of the forms stated for families and classes and stay beside them (5.2(e′), 7.4(iv′), the sentences of 3.5, 6.1, 6.5); the filed statuses are carried (T1 in 2.5 and 5.2 restored); the statement of the filed §1 stands in the Remark of 7.1 under the part the filed text itself gives as its route; the filed addition to RegretMinimizationAndEquilibria after its §2.2 is the unit this package writes.

## Not verifiable

- That `Suggested.lean` and the supplier's file with the unit appended elaborate: no Lean was run in this pass; the package's and the repair's reports record both as elaborating with `sorry` warnings only.
- The CN inequality for classes (ArithmeticTensorProductFormulaPartIII §6.1(a), an outline there, by step 2 of the route of ArithmeticTensorPricesPartII §6.2): the waist rests on it; I checked that hypotheses and conclusion match the use, not the proof.
- The validity clauses 5.4(i) and 6.4(iv): the routes agree with the definitions of 3.3, but hosting was not re-derived cell by cell; they are closed terms of OAI26lib (Geo/ShrinkRoutes.lean, Geo/RefreshRoutes.lean), read as text.
- "Proved in OAI26lib" was read, not built.

## Source issues

- none

## For the human reviewers

- Licence: the definitions of `Suggested.lean` follow those of openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press (Net.lean, Lane.lean, Score.lean) under other names, with no coinciding line; that repository is Apache-2.0 with an unfilled copyright placeholder.
- Scope: OAI26lib states quotes, the waist and strategies for dual-test prices over ℚ; the forms for an arbitrary class and the hypothesis (M) in place of the failure of a flat are this roadmap's restatements (5.2, 7.1, 7.4).
- The filed §1 statement (what the press proves) is no target here: the Remark of 7.1 states it in words and leaves it to ArithmeticTensorProductFormulaPartVII, a board design later in the merge order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b6342ba30814b11a2e69e0c675e3a537ea088efd", "job": "RT-ArithmeticTensorProductFormulaPartVI~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
