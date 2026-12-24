<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44552#issuecomment-8027558915 -->
Red team round 2 pass b (claude) of ace0794

Verdict: accepted

**Source independence:** 14 passages compared with 5 sources, none shared (the nearest are the edge completion of 1.3(c)(iii) and the walks of 4.12 against MN14 Definition 2.8 and the text before (16), a dozen words that the mathematics forces); largest share MN14, 29 of 64 locators; contents compared with MN14 (nine sections): independent, Layer 4 takes its §8 before its §4, Layer 2 has no counterpart in it, and its §§5–7 and 9 are not used.

**Research link:** 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps behind super-expanders; 3.10 states their spectral calculus for barycentric spaces (Mendel and Naor, 2013); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM, Mix and Power) only. Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), venue read on arXiv's record. No author match.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. The one finding of round 1 (the last sentence of 1.2(c) on one state) is
repaired at this head, and so are the small corrections and format notes of both round-1 passes;
no repair introduced an error. The whole README (1247 lines) and the whole `Suggested.lean`
(285 lines) were read again and every statement, route and Check was recomputed. Two small
corrections and one format note, none blocking.

## Round 1: each earlier remark at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| Pass a F01 and pass b F01 (P2): the last sentence of 1.2(c) is false on one state | repaired | Opening of 1.2 (lines 224–226): "Item (a), and the last sentence of (c), which applies (a) to (P + Pᵀ)/2, assume that V has at least two states; the other statements hold for every nonempty V." 1.2(c) (lines 246–248): "if V has at least two states, then γ_2(P; ℝ) is the reciprocal spectral gap of (P + Pᵀ)/2, by the identity above and (a) applied to (P + Pᵀ)/2." Recomputed: one state, P = (1): γ_2 = 0, gap = `sInf ∅` = 0, reciprocal ∞, and the sentence now asserts nothing there; swap on two states: gap 2, γ_2 = 1/2 on both sides; rotation of ℤ/3: gap 3/2, γ_2 = 2/3. |
| the new negative Check of 1.2 (added by the repair) | correct | Lines 299–301: 0 against ∞ on one state; the rest of (c) reads 0 = 0 there (all energies vanish, Q*(x, x) = 1). |
| Pass a C01: the star Check of 2.4 needs k ≥ 2 | repaired | Line 464: "The star with k ≥ 2 legs". k = 2: G = 1 + r², V* = 1, Var = 2; k = 3: Var = 8/3. |
| Pass a C02: "never meet 0·∞ unless every constant involved is 0" | repaired | Lines 90–91: "so the products of constants in 4.11 and 4.12 never meet 0·∞". Checked: K ≢ 0 on nonempty X gives every γ⁺ ≥ 1; K ≡ 0 gives every γ⁺ = 0. |
| Pass a N01: sections named for comparison only | repaired | Layer 3 Dependencies (lines 842–843): "3.8 names ComparisonOfMarkovChains §§1.3 and 1.4, and 3.10 names OptimalTransport §3.1, for comparison only." All three sections exist on main. |
| Pass a N02: "max(2, 8c₀γ²)" in 4.12(b) | repaired (filed wording kept, clause added) | Lines 1009–1010: "(that is, t ≥ 8c₀γ², as c₀ ≥ 1 and γ ≥ 1)". 8c₀γ² ≥ 8 > 2. |
| Pass b C01: hypotheses of 1.2(b) on Q and π unused | kept as the standing conventions (the first of the two options offered) | No change; the statement is true as it stands. |
| Pass b N01: bare ids of other roadmaps in Scope and ownership | repaired | Lines 1080–1110 now read "MarkovChainMixing §2.1", "ComparisonOfMarkovChains §1.2", "ExpanderConstructions §§2.1 and 2.2", "CATZeroSpaces §3.4", "OptimalTransport §§0.1 and 3.1", "HarmonicMapsDictionary Layer 1 and HarmonicMapsDictionary §2.3"; each heading was found in the cited roadmap. |
| Pass b N02: the `*Needs:*` line of 4.11 and §1.2 | repaired | Line 978: "§1.1; §1.2 (for the Checks)". The same pattern remains in 3.8 and 3.9 (C01 below). |
| Pass b N03: [MNB] without a year | repaired | Line 1230: "Analysis and Geometry in Metric Spaces 1 (2013), 163–199"; the manifest's venue now agrees with its `year`. |

## C01 — The Checks of 3.8 and 3.9 use 1.2, which their `*Needs:*` lines do not list

The cycle Check of 3.8 takes "γ_2 = 1/(1 − cos(2π/n)) by 1.2(a)" (line 701) and the ℤ/3 Check of
3.9 takes "K = γ_2(P; ℝ) = 2/3 by 1.2(a) and (c)" (line 762), and reads γ_2(L²; ℝ) = 8/9 and
γ_2(S_6; ℝ) = 128/107 off eigenvalues by the same items. Neither `*Needs:*` line (lines 711 and
777) nor the Dependencies of Layer 3 names §1.2, so a reader who builds 3.8 or 3.9 from its line
cannot evaluate these Checks. Round 1 settled the same point for 4.11 by writing
"§1.2 (for the Checks)"; the same clause on the lines of 3.8 and 3.9, and in the Dependencies
paragraph, completes it. No cycle arises (1.2 needs only 1.1 and 1.3). The last Check of 1.3
("so 1.2(a) computes γ_2(Q, π; ℚ)", line 378) names 1.2 forward as a consequence, not as an input;
listing it would close a cycle, so there a word such as "(a remark on 1.2(a), not used here)" is
all that could be added.

## C02 — "CN targets without completeness" against "(b) and (c) need barycentres" reads as if 3.10 did not reach incomplete targets

The relation paragraph of 3.10 (lines 819–822) contrasts 3.9, "for CN targets without
completeness", with 3.10(b)–(c), which "need barycentres", and 3.10(b), 3.10(c) and 4.12(b) are
stated for complete CAT(0) spaces only. The text's own sections give more. For a CN space X, the
completion X̂ is a complete CN space: for Cauchy sequences x_n → x̂ and y_n → ŷ of X the points
m_n = m(x_n, y_n) are Cauchy (put z = m_k in (CN) for m_n and use d(m_k, x_k) = d(x_k, y_k)/2:
the right side tends to 0), and their limit satisfies (CN) for x̂, ŷ and every z by continuity; so
X̂ is CAT(0) by 2.4(a). By 1.3(a), which the opening of 1.3 extends to γ⁺_p, the constants of X and
X̂ agree. Hence the bounds of 3.10(b) and (c) (with p = 2, Γ = 1) and of 4.12(b) hold for every CN
space with the same constants. Instance: X the dyadic points of ℝ. It is not
2-barycentric with constant 1: for μ = (1/3)δ_0 + (2/3)δ_1 the inequality of 3.10(b) at the points
x of X near 2/3 forces B(μ) = 2/3, which is not dyadic. Yet γ⁺(·; X) = γ⁺(·; ℝ) by 1.3(a), so
the bound of 3.10(b) holds for X. Nothing stated
is false, so this is no finding. The author would either add one sentence after the relation
paragraph ("by 1.3(a) and 2.4(a) the bounds of (b), (c) and 4.12(b) pass to every CN space through
its completion"), or leave the scope as filed; the complete case stays the stated target either way.

## N01 — Two kernels called `lazyKernel`

`lazyKernel` μ of the Conventions is the matrix (I + P_μ)/2 of a weight μ on permutations, while
MarkovChainMixing §2.4 and the pinned Tau Ceti (`TauCeti/Probability/Kernel/Lazy.lean`) have
`lazyKernel` κ of a Markov kernel. The namespaces differ and both are "(I + P)/2", so nothing
clashes; a word in the Conventions ("the matrix form of the lazy kernel of MarkovChainMixing §2.4
for P_μ") would tell a reader the two are the same object.

## Declarations of `Suggested.lean` (28)

No `variable` block: every binder stands in its declaration's signature, and each elaborated type
was compared with the README statement (no binder lost). No Lean was run in this pass. "L" is the
line of the declaration.

| L | declaration | context that matters | instances computed | values | README |
| --- | --- | --- | --- | --- | --- |
| 50 | `uniform` | `[Fintype V]` | three states | 1/3 each | Conventions |
| 53 | `distPow` | real exponent | ℝ, p = 2, points 0 and 3; equal points | 9; 0^p = 0 for p > 0 | Conventions |
| 57 | `pairEnergy` | `[Fintype V]` | two states, f = g = (0, 1) | 1/2 | Var |
| 62 | `kernelEnergy` | `[Fintype V]` | swap, f = g = (0, 1); g = (1, 0) | 1; 0 | E |
| 68 | `poincareConstKernel` | infimum over ℝ≥0 | swap; identity; Π | 1/2; ⊤; 1 | 1.1(d) |
| 74 | `twoMapPoincareConstKernel` | same | swap; Π; K ≡ 0; V empty | ⊤; 1; 0; 0 | 1.1(d) |
| 80, 85 | `poincareConst`, `twoMapPoincareConst` | X explicit | as above with d² | same | 1.1(a), (b) |
| 92 | `zeroSumSpectralRadius` | supremum of a nonempty bounded set | one state; two states, off-diagonal a; K₅ | 0; abs(1 − 2a); 1/4 | 1.2(d′); the body of `TauCeti.secondEigenvalue` with A for `normAdj R` (opened) |
| 99 | `poincareConst_real_eq_inv_spectralGap` | `[Nontrivial V]`, Markov κ, probability π, π.real {x} > 0 | swap; identity on two states; one state | 1/2 = (ofReal 2)⁻¹; ⊤ = (ofReal 0)⁻¹; 0 against ⊤, excluded | 1.2(a) |
| 110 | `poincareConst_innerProductSpace_eq_real` | `[Nontrivial H]` | one state; swap with H = ℝ² | 0 = 0; 1/2 = 1/2 | 1.2(b) |
| 120 | `twoMapPoincareConst_eq_inv_one_sub` | `[Nonempty V]`, symmetric stochastic A | one state; swap; a = 1/2; K₅ | 1 = 1; ⊤ = ⊤; 1 = 1; 4/3 | 1.2(d′) |
| 131 | `IsCNMidpoint` | pseudometric | ℝ with (a + b)/2; ℓ^∞ plane at (0,0), (2,0), (1,1) | equality; 1 ≤ 0 fails | 2.4 |
| 135 | `frechetVariance` | real infimum over all z | ℝ, f = (0, 1) | 1/4, against 1/2 over f(V) | 2.4(d) |
| 141 | `permKernel` | entry 1 at (x, σ x) | ℤ/3, point mass at x ↦ x + 1 | (0, 1) ↦ 1, (1, 0) ↦ 0 | Conventions |
| 145, 150 | `midpointRound`, `run` | `foldl` over σ_0, σ_1, … | f = (0,0,0,4), 4-cycle; t = 0 | (0,0,2,2); f | 2.5, Conventions |
| 155 | `runExpect` | product weights | t = 0 | F at the empty sequence | Conventions |
| 164 | `expect_pairEnergy_run_le` | CN map, μ ≥ 0 of sum 1, K > 0, hypothesis for all g | transpositions on three points, f = (0,0,1), K = 1, t = 1; K < 1/2 | 2/9 = (1/2)(4/9), 1/9 = (1/2)(2/9); both sides 0 | 2.6(b) |
| 179, 183 | `lazyKernel`, `cesaro` | — | swap; t = 1, 2 | Π; I, (I + A)/2 | Conventions |
| 188 | `poincareConst_lazyKernel_pow_le_sixteen` | `3 * K ≤ n` | ℤ/3 rotation, K = 2/3, n = 2 | 8/9 ≤ 16 | 3.9(c)(i) |
| 199 | `poincareConst_cesaro_lazyKernel_le_sixteen` | `8 * K ≤ k` | same, k = 6 | 128/107 ≤ 16 | 3.9(c)(ii) |
| 213 | `exists_twoMapPoincareConst_average_le_of_catZero` | `[MetricSpace X] [CompleteSpace X] [TauCeti.IsCATZeroSpace X]`, sum over `Icc 1 t` | t = 1; swap; X a point | γ⁺(A) ≤ c₀·max(1, γ⁺(A)); ⊤ ≤ ⊤; 0 ≤ c₀ | 3.10(b) |
| 228 | `twoMapPoincareConstKernel_zigZag_le` | `[Nonempty P] [Nonempty Q]`, K ≥ 0 symmetric | K₅ ⓩ K₄; four-vertex path with three-port cloud | 1.8604 ≤ 3; 4.3935 ≤ 7.6820 | 4.11(b) |
| 240, 246 | `cesaroCount`, `completionCount` | natural subtraction with s < t; `/` and `%` | d = t = 2; 4-cycle, D = 5 | row sums 4 = t·d^(t−1); 2M + I, row sums 5 | 4.12, 1.3(c)(iii) |
| 257 | `twoMapPoincareConstKernel_iterate_le` | t ≥ 2 forced by `ht`; ports Q × Q and W | j = 0; row sums | normAdj (F 0) is that of G₀ relabelled, so ≤ γ ≤ 2Cγ²; (m / D)·D + m % D = m with D = t·d^(2(t−1)); card (Q × Q) = d² | 4.12(a) |

No declaration is padding: each definition is used by a stated theorem, and none of the nine
theorems follows from the library in one step.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, factor 2 | two states, f = (0, 1) | Var = 1/2, Var_π f = 1/4 | true | none |
| 1.1(a), (b), (d) | Π; identity; swap with g = (b, a); constant maps | E = Var; ⊤; d²/2 against 0; K(a, b) ≤ γ·K(a, b) | true | none |
| 1.1(c)(iii) | KT Definition 1.1 read (KT line 30) | both sides of (a) times Σ m | agrees | none |
| 1.1(c)(iv), last Check of 1.2 | NS Definition 4.3 and the remark (NS line 571); two-state chain, a + b = σ | gap = 1 − second eigenvalue; γ_2 = 1/σ, Λ = σ^(−1/2) | agrees | none |
| 1.1 Checks | transpositions, n = 3, f = (0,0,1) | Var = E = 4/9 | true | none |
| 1.2(a)–(c) | one state; swap; 6-cycle walk at the indicator and at f(x) = x | scoped as repaired; 1/2; 1/6 = 1/6 and 5/2 = 5/2 | true | none |
| 1.2(d), (d′) route | f = f̄ + f′, g = ḡ + g′ | left (f̄ − ḡ)² + (s² + t²)/n; admissible iff γ ≥ 1 and (γ − 1)(s² + t²) ≥ 2γλst, i.e. γ(1 − λ) ≥ 1 | true | none |
| 1.3(a)–(c) | lazy swap; S against Π for γ⁺; 4-cycle, D = 5; MN14 Definition 2.8 and Lemma 2.9 read | 1 = 2·(1/2); ⊤ ≤ 1/2 fails as the Check says; 2/5 ≥ 1/4; m/(m + 1) ≥ 1/2 | true | none |
| 2.4(b), (d) | z = m′; the iteration c ↦ (1 + c)/2, e ↦ 2e + ε; star; three points; ℓ^∞ plane | 0; 1 − 2^(−k), (2^k − 1)ε; G = 1 + 2(k − 2)r/k + r²; 2/3 = 2/3; 1 ≤ 0 | true | none |
| 2.5(a)–(d) | f = (0,0,0,4), 4-cycle; two points | 6, 8, 2 = 6 − 8/2; 1/2, 1, 0 | equalities in ℝ | none |
| 2.6(a)–(f) | three transpositions; K < 1/2 | 4/9, 1/9, 1/9, mean 2/9; both sides 0 | true | none |
| 2.7(a)–(d) | swap, φ = y²; ℤ/3 rotation at state 1 | 1/4 ≤ 1/2, and 1/4 > 0 for P; 1/4 ≤ 1/2, transposed kernel 0 | laziness and direction pinned | none |
| 3.8(a) | ComparisonOfMarkovChains §§1.1–1.2 read; n-cycles | edge load carries the factor (length of Γ), as used; 0.667, 1, 1.447, 2, 2.656, 3.414 against 12, …, 112; MN14 (29) with κ = 1 is dn² | true | none |
| 3.8(b)–(d) | coefficients of (d); K = 100 | (a + b + c)² ≤ 3a² + 4b² + 3c²; (24K + 4)a + (24K + 4)b + 8K·D ≤ (48K + 8)a + (24K + 4)b + (24K + 4)D; 9,616 | true | none |
| 3.9(a) | the non-stationary Q of the Check | 1/10 and 3/5 > 4/10 | stationarity needed, as stated | none |
| 3.9(c)(i)–(iv) | exp(−3/2) = 0.2231; swap; ℤ/3 (computed exactly) | < 1/4; k/(k − 1); eigenvalues −1/8 and 21/128, so 8/9 and 128/107; (1 − 4K′/k) ≥ 1/2 | true | none |
| 3.10(a)–(c) | MN14 Definition 1.4, (16), Theorem 1.7; MNB Definitions 1.3–1.4, Theorems 1.5, 1.7, 1.8, 1.10, Corollary 1.9, the passage on p. 5 | constants (45C)², (cΓK)^p, (CΓ)^p(max{1, pγ/t})^p; averages over 1 ≤ s ≤ t in MNB, 0 ≤ s < m in MN14, as the README has them | agrees | none (C02) |
| 4.11(a), (b) | the three steps rederived; K₅ ⓩ K₄ | T_1, T_2 and the change of variables check; 9/(8 − √10) = 1.8604 ≤ 3 | true | none |
| 4.11(c) | α, β; first Check (exact fractions); third Check (eigenvalues by Jacobi rotations) | 2α + β = 1, 2γ/α = 1/β = 4γ + 1; 25/18, 8/27, 1/18, 19/108, 19/18, 95/54; λ = 0.707107, 0.772393, 0.962324, 0.961940; γ⁺ = 3.4142, 4.3935, 26.5419, 26.2741; 43.9353 and 52.7223 | all printed digits agree | none |
| 4.12(a), (b) | induction; MN14 Lemma 4.1 read; t = 1; d = t = 2 | 2γ ≤ 2Cγ²; 2Cγ²·max{1, 2Cγ²/t^ε} = 2Cγ²; γ⁺(I) = ⊤; degree 8 | true | none |

## Supplier citations

All suppliers are on main; each cited section was opened there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExpanderConstructions §1.1 | yes | yes | rotation maps, adjacency counts, normalised matrices |
| 1.1 | MarkovChainMixing §2.4 | yes | yes | spectral gap, for (c)(iv) |
| 1.2 | MarkovChainMixing §2.1 | yes | yes | transition matrix; singleton forms of stationarity and reversibility |
| 1.2 | MarkovChainMixing §2.4 | yes | yes | Dirichlet form with the factor 1/2, gap with junk value 0, third item, 6-cycle Check |
| 1.2 | ExpanderConstructions §1.1 | yes | yes | labelling of K₅ |
| 1.2 | ExpanderConstructions §1.2 | yes | yes | λ(R), bound on vectors of sum 0, λ(K₅) = 1/4 |
| 1.3 | MarkovChainMixing §2.4 | yes | yes | last item (stationary π, factor max π/π′), compared only |
| 1.3 | CATZeroSpaces §6.1 | yes | yes | L² products |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | complete pseudometric spaces; first step of (ii) ⇒ (i) |
| 2.4 | CATZeroSpaces §3.2 | yes | yes | existence needs completeness, lower semicontinuity, c > 0: all hold for G |
| 2.4 | CATZeroSpaces §3.4 | yes | yes | first statement, with open sets measurable, as the README says |
| 3.8 | ComparisonOfMarkovChains §1.1 | yes | yes | flows for the edges of (κ′, π′), loads with multiplicities and the length factor |
| 3.8 | ComparisonOfMarkovChains §1.2 | yes | yes | no stationarity or normalisation assumed |
| 3.10 | CATZeroSpaces §3.2 | yes | yes | variance inequality |
| 3.10 | CATZeroSpaces §3.4 | yes | yes | Lipschitz bound for minimisers of finite weighted sums |
| 4.11 | ExpanderConstructions §1.1 | yes | yes | |
| 4.11 | ExpanderConstructions §3.1 | yes | yes | zig-zag, λ(K₅ ⓩ K₄) = (1 + √10)/9 |
| 4.11 | ExpanderConstructions §3.2 | yes | yes | (Ã + D·B̃)/(D + 1) on (V × P) × Option Q |
| 4.12 | ExpanderConstructions §1.1 | yes | yes | realisation of symmetric count matrices |
| 4.12 | ExpanderConstructions §3.1 | yes | yes | zig-zag product |

## Mechanical checks

    depcheck: 112 roadmaps, 506 edges, 0 problem(s)
    sections: 0 finding(s) against 0a9b0c94ceb4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. The pull request changes only the package folder; the package
adds nothing to a supplier and states no gap.

## Verified sound

- Declarations read: 28 of 28 (19 definitions, 9 theorems), each against its README statement and
  its elaborated type; generality equal on both sides.
- Targets read: 12 sections with every item, the Conventions and the scope.
- Headline theorems (Summary): real and Hilbert targets, random midpoint rounds, lazy walks,
  zig-zag sub-multiplicativity. All four are stated, with 1.2(d′), 3.10(b) and 4.12(a); none is
  absent or a stand-in.
- Checks tested: 38 of 38 (the 37 of round 1 and the new one of 1.2); 36 recomputed, by hand or
  by script in exact fractions and with independent eigenvalue code; the enumeration of the second
  Check of 2.7 and the grid of the fourth Check of 4.11 were checked through the argument and at
  sample points.
- Locators verified in the texts: 31 of MN14 ((1)–(3), (6), (7), λ(A), Theorem 1.3 and (13),
  Definition 1.4, (16)–(17), Theorem 1.7, Theorem 1.13 (I)–(IV), Lemma 2.1 (29), Lemmas 2.7, 2.9,
  Definition 2.8, Lemmas 2.3–2.4 as used in §3, Lemma 4.1, Proposition 8.1, §8.2, §8.3 with
  Corollary 8.4, §8.4, Proposition 8.10, with their pages), 11 of MNB, 3 of NS, 2 of KT, and
  `gossip_fixed`, `variance_gossip` of OAI26lib; all support the claims as stated.
- Library names: the 22 Mathlib and 27 Tau Ceti names of the supplier contracts are present at the
  pins in the files given (`Equiv.sum_comp` is the additive form of `Equiv.prod_comp` there);
  `spectralGap`, `dirichletForm`, `adjCount`, `normAdj`, `secondEigenvalue`, `zigZag`,
  `normAdj_zigZag`, `zigZagBound`, `IsCATZeroSpace`, `toKernel`, `exists_involutive_adjCount_eq`,
  `Invariant.spectralGap_le_two` and `isGreatest_secondEigenvalue` were opened and say what the
  README reports.
- Sibling citations checked: 20 (table above), and the sections named for comparison or ownership
  (ComparisonOfMarkovChains §§1.3, 1.4; ExpanderConstructions §§2.1, 2.2, 4.1; ExpanderGraphs
  §§1.2, 2.2; CATZeroSpaces §1.3; OptimalTransport §§0.1, 3.1; HarmonicMapsDictionary). The
  consumers named exist as packages on the board, and their filed texts compare with the sections
  the README lists.
- Ownership: no roadmap on main and no open roadmap states a Poincaré constant for metric targets,
  metric Markov cotype, a CN midpoint predicate, the Fréchet variance of a finite family, or the
  balanced and derandomized products (searched by object and by the Lean names; no fully qualified
  name of `Suggested.lean` is declared elsewhere).
- Policy: no pull-request number, no process narrative, no machine path, no `lemma`, no
  `set_option`, no sorry'd data; every section has a `*Needs:*` line and a status.
- Filed text: 12 sections compared (with the conventions, the neighbours, the sources and the end
  goal, which the Summary names); departures: none. The row `corrected` of the round-1 repair for
  the filed §2 (board issue 41528) was checked against its finding: the filed hypothesis "at least
  two states" again covers the last sentence of (c), and nothing filed is weakened.

Source independence: 14 passages compared with 5 sources, none shared (the nearest are the edge completion of 1.3(c)(iii) and the walks of 4.12 against MN14 Definition 2.8 and the text before (16), a dozen words that the mathematics forces); largest share MN14, 29 of 64 locators; contents compared with MN14 (nine sections): independent, Layer 4 takes its §8 before its §4, Layer 2 has no counterpart in it, and its §§5–7 and 9 are not used.

Research link: 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps behind super-expanders; 3.10 states their spectral calculus for barycentric spaces (Mendel and Naor, 2013); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM, Mix and Power) only. Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), venue read on arXiv's record. No author match.

## Not verifiable

- The files of the collection other than SAM/Gossip.lean (Port, Mix, Walk, Decouple, Price, Hinge,
  Power, and XTR/Current/Fall and Power) are not held, so the descriptions of their special forms
  and constants are unchecked. No statement of the roadmap depends on them.
- The journal numbering of MN14, MNB and NS was not compared with the arXiv numbering the README
  cites; the venue of KT was not opened.
- Nothing was elaborated in this pass; the Lean file was read against the elaborated signatures.
- MN14 Theorem 1.13 (V), whose printed proof rests on Corollary 8.7: the README neither states nor
  uses it; whether it holds was not decided (it does hold in the four-vertex instance: 26.5419
  against 6·γ_R·γ_S² = 46.09).

## Source issues

- **Error** in MN14 at Lemma 8.3, (263), p. 65: the source says the zig-zag energy is at most 3^(p−1)(d_2 + 1) times the replacement energy for all degrees; it should be assumed that d_2 ≥ 2 (for p = 2, d_2 = 1 an instance has 25/18 against 6·19/108); affects a stated result.
- **Error** in MN14 at Lemma 8.6, (267), and Corollary 8.7, p. 67: the source says the zig-zag energy, and the balanced replacement constant, are bounded with the factor 2·3^(p−1); it should be a larger factor (10 holds for p = 2; instances have 25/18 against 19/18 and 26.5419 against 6·4.3935); affects a stated result.

## For the human reviewers

- Licence: the manifest records OAI26lib (repository openai/math, cited as Apache License 2.0, machine-written, not refereed) under the licence class "author-page"; one file of it was read, and no declaration of `Suggested.lean` shares a name or statement with it.
- Not tested: nine of the ten OAI26lib files the README cites are not held, so their wording and statements were not compared with 2.5–3.9.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ace07941b61785193630c006db1674322f4be52c", "job": "RT-MetricPoincareInequalities~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
