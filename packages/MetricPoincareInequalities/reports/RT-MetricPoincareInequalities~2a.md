<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44552#issuecomment-8027540451 -->
Red team round 2 pass a (claude) of ace0794

Verdict: accepted

**Source independence:** 10 passages compared with 5 sources (and 10 files of the collection), none shared; largest share MN14, 30 of 64 source mentions; contents compared with MN14 (introduction, preliminaries, cotype and calculus, iteration, heat semigroup, uniform convexity, base graph, products, counterexamples): independent, Layer 4 takes its §8 before its §4 and Layer 2 has no counterpart there.

**Research link:** Layers 1, 3.10 and 4 state the nonlinear spectral gaps, the spectral calculus and the zig-zag iteration of Mendel and Naor (2014; 2013), built there for super-expanders and expanders for Hadamard spaces; 1.1 ties them to Naor and Silberman (2011) and Kondo and Toyoda. Rests on the sources read (MN14 §§1–4, 8; MNB §1) and the README.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for the headlines 2.6(b) and 3.9(c)(i)–(ii), carried in special forms by openai/math (SAM/Mix, SAM/Power, read). Field: mathematics. Other headlines: Mendel–Naor, Publ. math. IHÉS 119 (2014), and Anal. Geom. Metr. Spaces 1 (2013), venues as the arXiv records give them. No author matches the pull request's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one format note, not blocking. The one finding of round 1 and its eight
small corrections and notes are repaired at this head, and no repair introduced an error. The
second pass read the whole README (1247 lines) and the whole `Suggested.lean` (285 lines) again,
recomputed every Check, and checked what round 1 could not: the ten files of the source collection
that the README describes were all read, and each description is right.

Source independence: 10 passages compared with 5 sources (and 10 files of the collection), none shared; largest share MN14, 30 of 64 source mentions; contents compared with MN14 (introduction, preliminaries, cotype and calculus, iteration, heat semigroup, uniform convexity, base graph, products, counterexamples): independent, Layer 4 takes its §8 before its §4 and Layer 2 has no counterpart there.

Research link: Layers 1, 3.10 and 4 state the nonlinear spectral gaps, the spectral calculus and the zig-zag iteration of Mendel and Naor (2014; 2013), built there for super-expanders and expanders for Hadamard spaces; 1.1 ties them to Naor and Silberman (2011) and Kondo and Toyoda. Rests on the sources read (MN14 §§1–4, 8; MNB §1) and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for the headlines 2.6(b) and 3.9(c)(i)–(ii), carried in special forms by openai/math (SAM/Mix, SAM/Power, read). Field: mathematics. Other headlines: Mendel–Naor, Publ. math. IHÉS 119 (2014), and Anal. Geom. Metr. Spaces 1 (2013), venues as the arXiv records give them. No author matches the pull request's.

## Round 1, finding by finding

| round-1 remark | state at this head | witness |
| --- | --- | --- |
| F01 of both passes (P2): the last sentence of 1.2(c) false on one state | repaired | Opening of 1.2 (lines 224–226): "Item (a), and the last sentence of (c), which applies (a) to (P + Pᵀ)/2, assume that V has at least two states; the other statements hold for every nonempty V." And (c), lines 246–248: "if V has at least two states, then γ_2(P; ℝ) is the reciprocal spectral gap of (P + Pᵀ)/2". Recomputed: on one state γ_2 = 0 and the gap is `sInf ∅ = 0`, so the sentence is no longer asserted there; on the swap both sides are 1/2; on the rotation of ℤ/3 both are 2/3. |
| pass a, C01: the star Check of 2.4 needs two legs | repaired | Line 464: "The star with k ≥ 2 legs". k = 2: G = 1 + r², V* = 1, Var = 2. |
| pass a, C02: the exception in the remark on 0·∞ is empty | repaired | Lines 90–91: "so the products of constants in 4.11 and 4.12 never meet 0·∞". True for nonempty V: a two-map constant is 0 only when K vanishes on X or X is empty, and then all are 0. |
| pass a, N01: sections named for comparison | repaired | Dependencies of Layer 3 (lines 842–843): "3.8 names ComparisonOfMarkovChains §§1.3 and 1.4, and 3.10 names OptimalTransport §3.1, for comparison only." |
| pass a, N02: max(2, 8c₀γ²) | repaired | Line 1009–1010: "(that is, t ≥ 8c₀γ², as c₀ ≥ 1 and γ ≥ 1)"; the filed words are kept. |
| pass b, C01: unused hypotheses of 1.2(b) | kept as the standing conventions, the first option the remark offered | The statement is true with them; nothing is false. |
| pass b, N01: bare ids of other roadmaps in the scope section | repaired | Lines 1080–1110 write each id with its roadmap's name and a sign; all resolve (table below). |
| pass b, N02: §1.2 on the `*Needs:*` line of 4.11 | repaired | Line 978: "§1.1; §1.2 (for the Checks)"; the section check accepts it. |
| pass b, N03: the year of [MNB] | repaired | Line 1230: "Analysis and Geometry in Metric Spaces 1 (2013), 163–199". |

The repair added one Check (1.2, lines 299–301: one state, 0 against ∞, the rest of (c) holding
because every energy vanishes). It is correct: Q*(x, x) = π(x)·1/π(x) = 1, and the three energies
of (c) are 0. `Suggested.lean` is unchanged from round 1.

## N01 — Three Checks use 1.2(a) in sections whose `*Needs:*` line does not name §1.2

The Check of 1.3 on ℚ ("so 1.2(a) computes γ_2(Q, π; ℚ)", line 378), the cycle Check of 3.8 ("by
1.2(a)", line 701) and the ℤ/3 Check of 3.9 ("by 1.2(a) and (c)", line 762) rest on 1.2, while the
`*Needs:*` lines of 1.3, 3.8 and 3.9 and the Dependencies paragraphs do not name it. No statement
or route uses it, and for 1.3 it could not be a need (1.2 needs 1.3). Section 4.11 already marks
the same situation ("§1.2 (for the Checks)"); the Dependencies of Layers 1 and 3 could say the same
of these three, as "used by a Check only".

## Declarations of `Suggested.lean` (28)

No `variable` block: every binder stands in the signature, and the elaborated types agree with the
file. "L" is the line of the declaration. Values recomputed in this pass.

| L | declaration | binders that matter | instances | values on each side | README |
| --- | --- | --- | --- | --- | --- |
| 50 | `uniform` | `[Fintype V]` | 3 points | 1/3 each, sum 1 | Conventions |
| 53 | `distPow` | p : ℝ, real power | ℝ, p = 2, points 0 and 3; equal points | 9; 0 (0^p = 0 for p > 0) | Conventions |
| 57 | `pairEnergy` | two maps | two states, u, f = g = (0, 1) | 1/2 | Var, witness of the Conventions |
| 62 | `kernelEnergy` | two maps | swap, f = g = (0, 1); g = (1, 0) | 1; 0 | E(S; f) = d²; right side of 1.1(b) |
| 68 | `poincareConstKernel` | infimum over γ : ℝ≥0 | swap; identity; X empty | 1/2; ⊤; 0 | 1.1(a), (d) |
| 74 | `twoMapPoincareConstKernel` | same | swap; Π on two states; K ≡ 0 | ⊤; 1; 0 | 1.1(b), (d) |
| 80 | `poincareConst` | X explicit | as line 68 with d² | same | 1.1(a) |
| 85 | `twoMapPoincareConst` | X explicit | as line 74 | same | 1.1(b) |
| 92 | `zeroSumSpectralRadius` | `sSup` of a bounded nonempty set | two-state A with off-diagonal a; one state | abs(1 − 2a); 0 | 1.2(d′); same body as `TauCeti.secondEigenvalue` with A for `normAdj R` (opened) |
| 99 | `poincareConst_real_eq_inv_spectralGap` | `[Nontrivial V]`, Markov κ, probability π, `hπ` | swap; identity on two states; one state | 1/2 = (ofReal 2)⁻¹; ⊤ = (ofReal 0)⁻¹; 0 ≠ ⊤, excluded | 1.2(a) |
| 110 | `poincareConst_innerProductSpace_eq_real` | `[Nontrivial H]` | one state; swap with H = ℝ² | 0 = 0; 1/2 = 1/2 | 1.2(b) |
| 120 | `twoMapPoincareConst_eq_inv_one_sub` | `[Nonempty V]`, A symmetric stochastic, `[Nontrivial H]` | one state; swap; a = 1/2; K₅ | 1 = 1; ⊤ = ⊤; 1 = 1; 4/3 | 1.2(d′) |
| 131 | `IsCNMidpoint` | pseudometric | ℝ at a = 0, b = 2, z = 0; ℓ^∞ plane at the README's points | 1 ≤ 1; 1 ≤ 0 fails | 2.4 |
| 135 | `frechetVariance` | real `⨅` over z : X | ℝ, f = (0, 1); f = (0, 0, 1) | 1/4; 2/9 | 2.4(d) |
| 141 | `permKernel` | `[DecidableEq V]` | ℤ/3, point mass at x ↦ x + 1 | entry (0, 1) = 1, (1, 0) = 0 | Conventions |
| 145 | `midpointRound` | none | ℝ, f = (0, 0, 0, 4), σ = (1 2 3 4) | (0, 0, 2, 2) | 2.5 |
| 150 | `run` | `foldl` over `List.ofFn σ` | t = 2 | f₁ = f^(σ₀), f₂ = (f₁)^(σ₁) | Conventions |
| 155 | `runExpect` | product weights | t = 0; point mass | F at the empty sequence; F at the one sequence | Conventions |
| 164 | `expect_pairEnergy_run_le` | CN map, μ ≥ 0 of sum 1, K > 0, `hP`, `[Nonempty V]` | three points, uniform transpositions, f = (0, 0, 1), K = 1, t = 1; K < 1/2 | 2/9 = (1/2)(4/9) and 1/9 = (1/2)(2/9); both sides 0 | 2.6(b) |
| 179 | `lazyKernel` | matrix | swap | (I + S)/2 = Π | Conventions |
| 183 | `cesaro` | t : ℕ | t = 1, 2; t = 0 | I, (I + A)/2; 0, excluded by k ≥ 8K > 0 and t ≥ 2 | Conventions |
| 188 | `poincareConst_lazyKernel_pow_le_sixteen` | as line 164, `3 * K ≤ n` | ℤ/3 rotation, K = 2/3, n = 2; swap | 8/9 ≤ 16; 1 ≤ 16 | 3.9(c)(i) |
| 199 | `poincareConst_cesaro_lazyKernel_le_sixteen` | as line 164, `8 * K ≤ k` | ℤ/3 rotation, k = 6; swap, k = 4 | 128/107 ≤ 16; 4/3 ≤ 16 | 3.9(c)(ii) |
| 213 | `exists_twoMapPoincareConst_average_le_of_catZero` | `[MetricSpace X] [CompleteSpace X] [TauCeti.IsCATZeroSpace X]`; one c₀ per pair of universes | t = 1; A the swap; X a point | γ⁺(A) ≤ c₀·max(1, γ⁺(A)); ⊤ ≤ ⊤; 0 ≤ c₀ | 3.10(b) |
| 228 | `twoMapPoincareConstKernel_zigZag_le` | `[Nonempty P] [Nonempty Q]`, K ≥ 0 symmetric | K₅ ⓩ K₄; the four-vertex instance; V empty | 1.8604 ≤ 3; 4.3935 ≤ 7.6820; 0 ≤ 0 | 4.11(b) |
| 240 | `cesaroCount` | natural subtraction t − 1 − s with s < t | d = 4, t = 2 | 4·I + M, row sums 8 | 4.12 |
| 246 | `completionCount` | `D / d`, `D % d` | 4-cycle, D = 5, d = 2 | 2·M + I, row sums 5 | 1.3(c)(iii) |
| 257 | `twoMapPoincareConstKernel_iterate_le` | `hd`, `hQ`, `hm`, `ht`, `hyp` over `Type`, `Vs : ℕ → Type` | j = 0; the step j → j + 1 | γ⁺(F₀) = γ⁺(G₀) ≤ γ; `normAdj (R j)` ≥ half the Cesàro matrix entrywise (row sums t·d^(2(t−1)) ≤ card W), so γ⁺(R_j) ≤ 2C and γ⁺(F_(j+1)) ≤ 2Cγ² | 4.12(a) |

No padding: each definition is used by a stated headline, and no theorem follows from the library
in one step. No `set_option`, no sorry'd data, `theorem` throughout, individual imports. The nine
headline theorems (the four of the Summary, and 1.2(d′), 2.6(b) for the Fréchet variance, 3.10(b)
and 4.12(a)) are stated; none is absent and none is a stand-in.

## README targets (12 sections)

| section | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions | two states, f = (0, 1); ρ on ℤ/3; ordered-field remark | Var = 1/2 = 2·(1/4); P_μ(0, 1) = 1; in (i) of 3.9(c) the bound (1 − x)ⁿ ≤ 1/(1 + nx) gives only 2/5 > 1/4, so the exponential is used, as said | true | none |
| 1.1 | Π; identity; transpositions, n = 3, f = (0, 0, 1); swap with g = (b, a); constant maps | E = Var; ⊤ and 0; 4/9 = (2/2)(4/9); d²/2 against 0; K(a, b) ≤ γ·K(a, b) | true | none |
| 1.1(c)(iii), (iv) | KT Definition 1.1; NS Definition 4.3; two-state chain with a + b = σ | both sides of (a) times Σ m; Λ^p = sup γ_p; gap σ, γ_2 = 1/σ | agree with the sources | none |
| 1.2 | one state in each item; two-state a; K₅; the 6-cycle walk | (a) 0 against ∞, excluded; (b) 0 = 0; (c) energies 0; (d), (d′) 1 = 1; 1/(2a) and 1/(1 − abs(1 − 2a)); 4/5 and 4/3; 1/6 = 1/6 and 5/2 = 5/2 | true | none |
| 1.2(d′) route | f = f̄ + f′, g = ḡ + g′ | left (f̄ − ḡ)² + (s² + t²)/n; right the same minus 2⟨f′, A g′⟩/n; admissible iff γ ≥ 1 and γ(1 − λ) ≥ 1 | true | none |
| 1.3 | lazy swap; Q = S, Q′ = Π for γ⁺; 4-cycle with D = 5; (C/c)^p | 1 = 2·(1/2); ⊤ ≤ 1/2 fails, as the Check says; 2/5 ≥ 1/4; c^(−p)·Var_X ≤ (C/c)^p·γ·E_Y | true | none |
| 2.4 | (b) at z = a and z = m′; the recursion of (d); star, k = 2, 3; three points; ℓ^∞ | d²/4 and 0; c ↦ (1 + c)/2, e ↦ 2e + ε, so 1 − 2^(−k) and (2^k − 1)ε; G = 1 + 2(k − 2)r/k + r²; 2/3 = 2/3; 1 ≤ 0 | true | none |
| 2.5 | f = (0, 0, 0, 4) with the 4-cycle; two points | Var 6 → 2 = 6 − 8/2, E = 8; 1/2 → 0, E = 1 | true | none |
| 2.6 | K < 1/2; transpositions on three points; the V* step | both sides 0; mean (4/9 + 1/9 + 1/9)/3 = 2/9; V* − E/4 ≤ V* − Var/(4K) ≤ (1 − 1/(2K))·V* | true | none |
| 2.7 | swap with y²; ρ on ℤ/3 at state 1; \|V\| = 4, t = 3, five permutations with weights i/15 | 1/4 ≤ 1/2 and 1/4 > 0 without laziness; 1/4 ≤ 1/2, the transposed kernel gives 0; the enumerated law equals the row of L³ for every x (exact) | true | none |
| 3.8 | (b) reindexed by τ; coefficients of (d); n-cycles | Var ≤ 2E(P_τ) + 2E(P_σ); (24K + 4)a + (24K + 4)b + 8K·D ≤ (48K + 8)a + (24K + 4)b + (24K + 4)D; 0.667, 1, 1.447, 2, 2.656, 3.414 against 12, 24, 40, 60, 84, 112 | true | none |
| 3.9 | exp(−3/2); swap; ρ on ℤ/3; the non-stationary Q | 0.2231 < 1/4; k/(k − 1); real parts 1, 1/4, −1/8, −1/8, −1/32, 1/64 with sum 63/64, so 21/128 and 128/107; 1/10 and 3/5 > 4/10 | true | none |
| 3.10 | MN14 Definition 1.4, Theorem 1.7, Lemma 3.1, Theorem 3.2, Lemmas 2.3–2.4; MNB Definitions 1.3–1.4, Theorems 1.5, 1.7, 1.8, 1.10, Corollary 1.9 | (45C)²·max{1, γ⁺/m^(2/p)}; (cΓK)^p·max{1, γ⁺/t}; (CΓ)^p·(max{1, pγ⁺/t})^p, as printed | true as cited (T2) | none |
| 4.11 | the three steps of (b); α, β of (c); the derandomized square; the first and third Checks by script | T_2 ≤ γ⁺(S)·E⁺(B̃ÃB̃) after (v, c) = R(w, c′); 2γ/α = 1/β = 4γ + 1; 25/18, 8/27, 1/18, 19/108; λ = 0.707107, 0.772393, 0.962324, 0.961940 and γ⁺ = 4.3935, 26.5419, 26.2741 against 26.3612, 43.9353, 52.7223; least value of the grid difference 0 | true | none |
| 4.12 | the induction; (b) with t ≥ 2; d = t = 2 | 2γ⁺(𝒜_t F_j)·γ² ≤ 2Cγ²·max{1, 2Cγ²/t^ε} = 2Cγ²; t/(t − 1) ≤ 2 and 1/(t − 1) ≤ 2/t; degree 8 | true | none |

## The collection's files (not checked in round 1)

All ten files the README cites were read, at commit 25d68c0.

| README | declaration | what it states | agrees |
| --- | --- | --- | --- |
| 1.1 | SAM/Port.lean, Expands | variance ≤ 100·edge up to negligible errors, for legal families of flags within a bounded part; a definition | yes |
| 2.5 | SAM/Gossip.lean, gossip_fixed, variance_gossip; SAM/Mix.lean, cost | (a) and the pairwise form of (b); a midpoint convex cost invariant under the permutations does not increase along a run | yes |
| 2.6 | SAM/Walk.lean, drop, range_drop; SAM/Mix.lean, mild_decay, shrink | mean variance drops by half the mean edge energy; n times the time average of the edge energy ≤ twice the variance; constant 1,000,000 and rate 1 − 1/2,000,000, nets depending on the time and the earlier draws | yes |
| 2.7 | SAM/Walk.lean, compare, Wind.range_gap; XTR/Current/Fall.lean, unfold_trail; SAM/Decouple.lean, decouple | (b) with a cost depending on the initial map; (c) averaged over a uniform time; (a) for the squared distance with an error 2ε per step; (d) for concave Lipschitz scores after a run that makes the variance negligible | yes |
| 3.8 | SAM/Price.lean, variance_pair, gap_shift; SAM/Hinge.lean, residual, hinge, mild | the inequality of (c); the shift with 6 and 4; (b); the kernel with weights 1/2, 1/4, 1/4 and the passage from 100 to 1,000,000 | yes |
| 3.9 | SAM/Power.lean, Wind.discount; XTR/Current/Power.lean, power_law; XTR/Current/Fall.lean, fall, lag | hypothesis with 12·F and 4,000,000, k ≥ 32,000,000, conclusion (1/48)(variance − 100·edge) ≤ mean of F; from variance > 50·edge of the n-step lazy walk to a map with n·edge ≤ 100·variance | yes |

## Supplier citations

All suppliers are on main. Each cited section was opened there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExpanderConstructions §1.1 | yes | yes | rotation maps, `adjCount`, `normAdj` |
| 1.1 | MarkovChainMixing §2.4 | yes | yes | the spectral gap, for (c)(iv) |
| 1.2 | MarkovChainMixing §2.1 | yes | yes | the transition matrix |
| 1.2 | MarkovChainMixing §2.4 | yes | yes | Dirichlet form with the factor 1/2, gap with junk value 0, the eigenvalue item, the 6-cycle walk with γ = 1/4 |
| 1.2 | ExpanderConstructions §1.1 | yes | yes | the labelling of K₅ |
| 1.2 | ExpanderConstructions §1.2 | yes | yes | λ(R), the bound on vectors of sum 0, its attainment |
| 1.3 | MarkovChainMixing §2.4 | yes | yes | the comparison (last item), named for comparison |
| 1.3 | CATZeroSpaces §6.1 | yes | yes | L² product of CAT(0) pseudometric spaces |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | the equivalence on complete pseudometric spaces and its first step |
| 2.4 | CATZeroSpaces §3.2 | yes | yes | `G m ≤ G q/2 + G q′/2 − (c/4)d²` gives `G b + c·d(y, b)² ≤ G y`; used with c = 1 |
| 2.4 | CATZeroSpaces §3.4 | yes | yes | barycentre with the variance inequality, open sets measurable |
| 3.8 | ComparisonOfMarkovChains §1.1 | yes | yes | `IsPathFlow`, `edgeLoad` with multiplicities and the factor \|Γ\| |
| 3.8 | ComparisonOfMarkovChains §1.2 | yes | yes | the route, with no stationarity or reversibility |
| 3.10 | CATZeroSpaces §3.2 | yes | yes | the variance inequality |
| 3.10 | CATZeroSpaces §3.4 | yes | yes | (Σ wᵢ)·d(b, b′) ≤ Σ wᵢ·d(xᵢ, x′ᵢ), applied with the weights of a coupling |
| 4.11 | ExpanderConstructions §1.1 | yes | yes | labellings of K₅ and K₄ |
| 4.11 | ExpanderConstructions §3.1 | yes | yes | the zig-zag product, B̃ÃB̃, the zig-zag function, (1 + √10)/9 |
| 4.11 | ExpanderConstructions §3.2 | yes | yes | the replacement product on (V × P) × Option Q, (Ã + D·B̃)/(D + 1) |
| 4.12 | ExpanderConstructions §1.1 | yes | yes | realisation of symmetric counts with constant row sums |
| 4.12 | ExpanderConstructions §3.1 | yes | yes | the zig-zag product |

Named for comparison or ownership, and found under the ids written: ComparisonOfMarkovChains §§1.3
and 1.4; ExpanderConstructions §§2.1, 2.2 and 4.1; ExpanderGraphs §§1.2 and 2.2; CATZeroSpaces
§1.3; OptimalTransport §§0.1 and 3.1; HarmonicMapsDictionary Layer 1 and §2.3 (a package on the
board, earlier in the merge order). The consumers named (SamplingFromExpandingNets and its Part II,
ExtractionOfGaussianFlags and its Part III) are packages on the board whose filed texts compare
with these sections; none is cited as a supplier.

## Mechanical checks

    depcheck: 112 roadmaps, 506 edges, 0 problem(s)
    sections: 0 finding(s) against 0a9b0c94ceb4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. `additions.json` holds no addition, and the README has no gap
and no "must provide" line. The pull request changes only the package folder.

## Verified sound

- Declarations read: 28 of 28 (19 definitions, 9 theorems), each against its README statement and
  its elaborated type; the generality is the same on both sides. Nothing was elaborated in this
  pass; the file is unchanged since the repair's elaboration.
- Targets read: 12 sections with every item and route (table above).
- Checks tested: 38 of 38 (the 37 of round 1 and the one added by the repair), all correct. The
  energies and eigenvalues of 4.11, the grid of the zig-zag function and the enumeration of 2.7
  were recomputed by script, the rest by hand.
- Locators verified: in MN14, (1)–(2) and the kernels of (3), p. 2; λ(A) and (6), p. 5; Theorem 1.3,
  p. 7; (16)–(17) and Definition 1.4, p. 8; Theorem 1.7, p. 9; Theorem 1.13,
  pp. 11–12; Lemma 2.1, (29), p. 13; Lemmas 2.3–2.4; Lemmas 2.7, 2.9 and Definition 2.8, p. 18;
  Lemma 3.1 and Theorem 3.2; Lemma 4.1, pp. 20–21; Proposition 8.1, p. 60; Corollary 8.4, p. 65;
  the balanced product, pp. 66–67; §8.4 and Proposition 8.10, pp. 67–68. In MNB, §1.2 and
  Definitions 1.3–1.4, p. 4; the CAT(0) remarks and Theorem 1.5, p. 5; λ(A), (6) and Theorem 1.7,
  p. 6; Theorem 1.8, Corollary 1.9 and Theorem 1.10, p. 7. In NS, Definition 4.1, p. 11, and
  Definition 4.3 with the remark after it, p. 12. In KT, Definition 1.1, p. 1, and Theorem 1.3.
  All support the claims as stated. The 21 declarations of the collection named in the README
  were read in their ten files (table above).
- Library names: the 49 names of the supplier contracts (Mathlib and Tau Ceti) exist at the pins
  in the files given. Opened for what the README says of them: `dirichletForm` (the factor 1/2, no
  stationarity), `spectralGap` (`sInf` over the functions of nonzero variance),
  `transitionMatrix`, `toKernel`, `IsCATZeroSpace` (on pseudometric spaces, the CN inequality at
  every metric midpoint), `adjCount`, `normAdj`, `secondEigenvalue`, `zigZag`,
  `Equiv.Perm.normAdj_zigZag`, `exists_involutive_adjCount_eq`, `isGreatest_secondEigenvalue`
  (`Nontrivial V`), `frechetPower`, `IsFrechetBarycenter`, `wassersteinEDist`, `PiLp.dist_eq_sum`.
- Sibling citations checked: 20 (table above), all found and stating what is used.
- Duplication by object: main, the open heads and the pinned Tau Ceti were searched for a
  nonlinear spectral gap, metric Markov cotype, the derandomized square, a CN midpoint predicate,
  the Fréchet variance of a finite family and midpoint averaging; no second owner. Tau Ceti's
  `ProbabilityTheory.Kernel.lazyKernel` is the lazy kernel of a Markov kernel, owned by
  MarkovChainMixing §2.4 as the README says; the matrix (I + P_μ)/2 of the Lean file is its
  specialisation to a law on permutations, kept to state 3.9(c).
- Policy: no pull-request number, no process narrative, no machine path, no `lemma`, no
  `set_option`; every section has a locator or a complete route and a `*Needs:*` line.
- Wording: MN14 Definition 2.8 against 1.3(c)(iii); the walks before MN14 (16) against 4.12; the
  proof of MN14 Lemma 4.1 against the route of 4.12(a); MN14 Definition 1.4 against 3.10(a); MNB
  Definitions 1.3–1.4 and its remark on CAT(0) spaces against 3.10(b) and 2.4; NS Definitions 4.1
  and 4.3 against 3.9(a) and 1.1(c)(iv); KT Definition 1.1 against 1.1(c)(iii); the docstrings of
  the collection's `discount` and `decouple` against 3.9 and 2.7. Nothing shared beyond what a
  formula or a definition forces. No declaration of `Suggested.lean` shares a name, binders or a
  statement with a declaration of the collection.
- Filed text: 12 sections compared (with the conventions, the scope, the neighbours and the sources); departures: none. Filed §2 (board issue 41528) puts its whole section under "at least two states"; 1.2 keeps that hypothesis where it is needed and states (b), the rest of (c), (d) and (d′) also on one state, where each was recomputed and holds, so every filed statement is carried. The filed source locator "Corollaries 8.4–8.5" of §11 is carried as Corollary 8.4 and Theorem 1.13 (IV), the case p = 2 of Corollary 8.5. The filed Checks by random sampling are replaced by exact instances, and the collection's line numbers by declaration names.

Source independence: 10 passages compared with 5 sources (and 10 files of the collection), none shared; largest share MN14, 30 of 64 source mentions; contents compared with MN14 (introduction, preliminaries, cotype and calculus, iteration, heat semigroup, uniform convexity, base graph, products, counterexamples): independent, Layer 4 takes its §8 before its §4 and Layer 2 has no counterpart there.

Research link: Layers 1, 3.10 and 4 state the nonlinear spectral gaps, the spectral calculus and the zig-zag iteration of Mendel and Naor (2014; 2013), built there for super-expanders and expanders for Hadamard spaces; 1.1 ties them to Naor and Silberman (2011) and Kondo and Toyoda. Rests on the sources read (MN14 §§1–4, 8; MNB §1) and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for the headlines 2.6(b) and 3.9(c)(i)–(ii), carried in special forms by openai/math (SAM/Mix, SAM/Power, read). Field: mathematics. Other headlines: Mendel–Naor, Publ. math. IHÉS 119 (2014), and Anal. Geom. Metr. Spaces 1 (2013), venues as the arXiv records give them. No author matches the pull request's.

## Not verifiable

- The journal numbering of MN14, MNB and NS: the arXiv versions the README cites were read; their
  first pages print no venue, and the numbering of the published versions was not compared.
- KT: that its arXiv record announces a journal (References, line 1239) was not opened; the paper
  itself prints none.
- "Exact on the grid of tenths of [0, 3] for k ≤ 5" in the star Check of 2.4: the closed formula
  G − (V* + r²) = 2(k − 2)r/k ≥ 0 was verified instead of the grid.
- MN14 Theorem 1.13 (V), whose printed proof rests on Corollary 8.7 (Source issues): the README
  neither states nor uses it; whether it holds was not decided.

## Source issues

- **Error** in MN14 at Lemma 8.3, (263), p. 65: the source says the zig-zag energy is at most 3^(p−1)(d₂ + 1) times the replacement energy for every degree d₂; it should assume d₂ ≥ 2 (for p = 2, d₂ = 1 an instance has 25/18 against 19/18); affects the proof.
- **Error** in MN14 at Lemma 8.6, (267), and Corollary 8.7, p. 67: the source says the zig-zag energy, and the balanced constant against the zig-zag one, are bounded with the factor 2·3^(p−1); it should be a larger factor (10 holds for p = 2; instances have 25/18 against 19/18 and 26.5419 against 26.3612); affects a stated result.

## For the human reviewers

- Licence: the manifest records the collection (openai/math, Apache-2.0 as the README reports) under the class "author-page", with the address of one file, SAM/Gossip.lean; the README cites ten files, and all ten were read for this review.
- Licence: KT (arXiv:1308.4493v2) is cited from arXiv alone, its venue unverified; it carries the instance 1.1(c)(iii) and a comparison in 3.8, no headline.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ace07941b61785193630c006db1674322f4be52c", "job": "RT-MetricPoincareInequalities~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
