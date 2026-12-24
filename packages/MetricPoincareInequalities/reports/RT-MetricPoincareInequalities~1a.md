<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44552#issuecomment-8024788343 -->
Red team round 1 pass a (claude) of f964ac8

Verdict: needs_changes

**Source independence:** 9 passages compared with 5 sources, none shared (the closest are the edge completion of 1.3(c)(iii) and the walks of 4.12 against MN14 Definition 2.8 and the text before (16), which the mathematics forces); largest share MN14, 29 of 62 locators; contents compared with MN14 (nine sections: preliminaries, cotype, iteration, heat semigroup, uniform convexity, base graph, products, counterexamples): independent, the four layers do not follow that order and Layer 2 has no counterpart there.

**Research link:** Layers 1, 3.10 and 4 state the nonlinear spectral gaps, spectral calculus and zig-zag iteration of Mendel and Naor (2014; 2013), used there to build super-expanders and expanders for Hadamard spaces; 1.1 ties them to Naor and Silberman (2011) and Kondo and Toyoda. Rests on the sources read (MN14 §1, MNB §1) and the README.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets …"): the headlines 2.6(b) and 3.9(c)(i)–(ii) have no refereed source and are carried, in special forms, by the OpenAI collection. Field: mathematics. Other headlines: MN14, Publ. math. IHÉS 119 (2014); MNB, Anal. Geom. Metr. Spaces 1; NS, Compositio Math. 147 (2011), venues read on the arXiv records. No author matches the pull request's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The last sentence of 1.2(c) is false on one state, although 1.2 says that every item other than (a) holds for every nonempty V

   A reader who takes the opening of 1.2 at its word ("Item (a) assumes that V has at least two
   states; the other items hold for every nonempty V", lines 224–225) reads the last sentence of (c),
   "γ_2(P; ℝ) is the reciprocal spectral gap of (P + Pᵀ)/2" (lines 245–246), as valid on one state.
   There it fails, by the README's own remark in (a) (lines 232–233): on one state P = (P + Pᵀ)/2 =
   (1), every map has pairwise energy 0, so γ_2(P; ℝ) = 0, while the spectral gap is the junk value 0
   (Tau Ceti `ProbabilityTheory.Kernel.spectralGap`, `TauCeti/Probability/MarkovChain/DirichletForm.lean`:
   the infimum over an empty set of Rayleigh quotients) and its reciprocal is ∞ in the conventions of
   the section. The sentence is the case of (a) for the symmetrised kernel and needs the hypothesis
   of (a). The rest of (c) (Q* stochastic, the three energies equal, γ_p(Q) = γ_p((Q + Q*)/2)), and
   (b), (d), (d′), do hold on one state (0 = 0 and 1 = 1/(1 − 0)); I recomputed each.

   This is also the one departure from the filed text: the filed §2 (board issue 41528) opens "Let V
   have at least two states and p = 2" for the whole section, and the package narrowed that
   hypothesis to (a), which made this one filed sentence stronger than filed and false.

   Smallest repair: in the opening of 1.2 write "Item (a), and the last sentence of (c), which
   applies (a) to (P + Pᵀ)/2, assume that V has at least two states; the other statements hold for
   every nonempty V." Tested on the one-state instance: the sentence is then no longer asserted
   there, and nothing else changes. The Lean statements of (b) and (d′) are unaffected (they carry no
   `Nontrivial V`, correctly).

One finding (P2), two small corrections, two format notes. The whole README (1233 lines) and the
whole `Suggested.lean` (285 lines) were read; every Check was checked (recomputed by hand or by
script, two through their closed formulas); every supplier section cited was opened on main;
every library name was opened at the pins.

## C01 — The star Check of 2.4 needs at least two legs

The Check (lines 459–463) says of "the star with k legs" that V* = 1 is attained at the centre and
Var = 4(k − 1)/k. For k = 1 the star is a half-line with one point at distance 1: G(r) = (1 − r)²,
so V* = 0, attained at that point and not at the centre (Var = 0 is right). For k ≥ 2 the formula
G = 1 + (2(k − 2)/k)·r + r² is increasing in r ≥ 0 and the Check is correct (k = 2: G = 1 + r²;
k = 3: Var = 8/3). Write "k ≥ 2 legs".

## C02 — The remark on 0·∞ in the Conventions describes a case that cannot occur

The Conventions say (lines 90–92) that the products of constants in 4.11 and 4.12 "never meet 0·∞
unless every constant involved is 0". When every constant is 0 there is no ∞ in the product, so
the exception is empty: a two-map constant is 0 only when the kernel vanishes on X, and then all
of them are 0. The sentence would read "never meet 0·∞". (In the Lean statement of 4.11(b), which
allows an empty V, the product 0·∞ = 0 can occur and the statement is still true, the left side
being 0: checked with V empty, P two points, S the swap.)

## N01 — Sections named in a statement or a Check for comparison are not on the `*Needs:*` line

3.8 names ComparisonOfMarkovChains §1.3 in (a) and §1.4 in its first Check, and 3.10 names
OptimalTransport §3.1, all for comparison; their `*Needs:*` lines list neither. Nothing is used
from them, so no edge is missing; a reader checking the lines against the text would be helped by
"(compared only)" where they are named, as 1.3 does for MarkovChainMixing §2.4 in its Dependencies.

## N02 — "max(2, 8c₀γ²)" in 4.12(b)

Since c₀ ≥ 1 and γ ≥ 1, 8c₀γ² ≥ 8, so the maximum is 8c₀γ² (line 1002). Wording only.

## Declarations of `Suggested.lean` (28)

Context: no `variable` block; every binder is in the signature (compared with the elaborated
types). "L" is the line in `Suggested.lean`.

| L | declaration | binders that matter | instance computed | value(s) | README |
| --- | --- | --- | --- | --- | --- |
| 50 | `uniform` | `[Fintype V]` | V = 3 points; V empty | 1/3 each, sum 1; `0⁻¹ = 0` (unused) | Conventions, u |
| 53 | `distPow` | `[PseudoMetricSpace X]`, p : ℝ | ℝ, p = 2, points 0, 3 | 9 (real power at 2) | Conventions |
| 57 | `pairEnergy` | `[Fintype V]` | two states, u, f = g = (0, 1), d² | 1/2 | Var of the Conventions' witness |
| 62 | `kernelEnergy` | `[Fintype V]` | swap, u, f = g = (0, 1); g = (1, 0) | 1; 0 | E(S; f) = d²; two-map right side 0 |
| 68 | `poincareConstKernel` | inf over γ : ℝ≥0 | swap; identity; X empty | 1/2; ⊤; 0 | 1.1(a), (d) |
| 74 | `twoMapPoincareConstKernel` | same | swap; Π on two states; K ≡ 0 | ⊤; 1; 0 | 1.1(b), (d) |
| 80 | `poincareConst` | X explicit | as line 68 with d² | same | 1.1(a) |
| 85 | `twoMapPoincareConst` | X explicit | as line 74 | same | 1.1(b) |
| 92 | `zeroSumSpectralRadius` | `[Fintype V]` | two-state A, off-diagonal a; one state | abs(1 − 2a); 0 | 1.2(d′); same body as `TauCeti.secondEigenvalue` with `normAdj R` replaced by A (opened) |
| 99 | `poincareConst_real_eq_inv_spectralGap` | `[Nontrivial V]`, Markov κ, probability π, `hπ` | swap, uniform π; one state | 1/2 = (ofReal 2)⁻¹; 0 ≠ ⊤ (excluded by `Nontrivial`) | 1.2(a) |
| 110 | `poincareConst_innerProductSpace_eq_real` | `[Nontrivial H]`, stochastic Q, positive π of sum 1 | H = ℝ², f = ((0,0),(1,0)) on the swap; one state | 1/2 = 1/2; 0 = 0 | 1.2(b) |
| 120 | `twoMapPoincareConst_eq_inv_one_sub` | `[Nonempty V]`, symmetric stochastic A, `[Nontrivial H]` | a = 1/2; swap; K₅; one state | λ = 0, 1 = 1; λ = 1, ⊤ = ⊤; 4/3; 1 = 1 | 1.2(d′) |
| 131 | `IsCNMidpoint` | `[PseudoMetricSpace X]` | ℝ, a = 0, b = 2, z = 0; ℓ^∞ plane at the README's points | 1 ≤ 1; 1 ≤ 0 fails | 2.4 |
| 135 | `frechetVariance` | real `⨅` over z : X | ℝ, f = (0, 1), u | 1/4 (at 1/2); 1/2 over f(V) only | 2.4(d) |
| 141 | `permKernel` | `[DecidableEq V]` | ℤ/3, point mass at x ↦ x + 1 | entry (0,1) = 1, (1,0) = 0 (`PEquiv.toMatrix_apply`: 1 at (x, σ x)) | Conventions |
| 145 | `midpointRound` | none | ℝ, f = (0,0,0,4), σ = (1 2 3 4) | (0,0,2,2) | 2.5 |
| 150 | `run` | `foldl` over `List.ofFn σ` | t = 2, σ₀ then σ₁ | f₁ = f^(σ₀), f₂ = (f₁)^(σ₁) | Conventions |
| 155 | `runExpect` | `[Fintype V] [DecidableEq V]` | t = 0; point mass | F at the empty sequence; F at the one sequence | Conventions |
| 164 | `expect_pairEnergy_run_le` | CN map, μ ≥ 0 of sum 1, K > 0, `hP` | three points, uniform transpositions, f = (0,0,1), K = 1, t = 1 | Var: 2/9 ≤ (1/2)(4/9); V*: 1/9 ≤ (1/2)(2/9) (equalities) | 2.6(b) |
| 179 | `lazyKernel` | `[DecidableEq V]` | swap | (I + S)/2 = Π | Conventions |
| 183 | `cesaro` | t : ℕ | t = 1, 2; t = 0 | I, (I + A)/2; 0 (junk, excluded by k ≥ 8K > 0 and t ≥ 2) | Conventions |
| 188 | `poincareConst_lazyKernel_pow_le_sixteen` | as line 164, `3 * K ≤ n` | ℤ/3 rotation, K = 2/3, n = 2 | 8/9 ≤ 16 | 3.9(c)(i) |
| 199 | `poincareConst_cesaro_lazyKernel_le_sixteen` | as line 164, `8 * K ≤ k` | same, k = 6 | 128/107 ≤ 16 | 3.9(c)(ii) |
| 213 | `exists_twoMapPoincareConst_average_le_of_catZero` | `[MetricSpace X] [CompleteSpace X] [TauCeti.IsCATZeroSpace X]`, one c₀ for each pair of universes | t = 1; A = swap; X a point | γ⁺(A) ≤ c₀·max(1, γ⁺(A)); ⊤ ≤ ⊤; 0 ≤ c₀ | 3.10(b) |
| 228 | `twoMapPoincareConstKernel_zigZag_le` | `[Nonempty P] [Nonempty Q]`, K ≥ 0 symmetric | K₅ ⓩ K₄; the four-vertex instance; V empty with γ⁺(S) = ⊤ | 1.860 ≤ 3; 4.3935 ≤ 7.6820; 0 ≤ 0·⊤ = 0 | 4.11(b) |
| 240 | `cesaroCount` | d, t : ℕ | d = 2, t = 2 | 2·I + M, row sums 4 = t·d^(t−1) | 4.12 |
| 246 | `completionCount` | D, d : ℕ | 4-cycle, D = 5, d = 2 | 2·M + I, row sums 5 | 1.3(c)(iii) |
| 257 | `twoMapPoincareConstKernel_iterate_le` | twelve hypotheses, `Vs : ℕ → Type` | j = 0; row sums of each count matrix | counts d·adjCount G₀, so γ⁺(F₀) = γ⁺(G₀) ≤ γ ≤ 2Cγ²; `F j`: d² = card (Q × Q); `R j`: (m div D)·D + m mod D = m = card W with D = t·d^(2(t−1)) | 4.12(a) |

No declaration is padding (each definition is used by a headline; no boundary-case theorem, no
example). No `set_option`, no sorry'd data, `theorem` throughout, individual imports.

## README targets (12 sections)

| section | what was instantiated | values on each side | result |
| --- | --- | --- | --- |
| 1.1 | Π; identity; uniform transpositions, n = 3, f = (0,0,1); swap with g = (b, a); constant maps in (d) | E = Var; ⊤ and 0; 4/9 = (2/2)(4/9); d²/2 against 0; K(a,b) ≤ γ·K(a,b) | true |
| 1.1(c)(iii) | KT Definition 1.1 | both sides of (a) times Σ m | agrees with the source |
| 1.1(c)(iv) | NS Definition 4.3; σ ≤ 0; σ > 2 | Λ^p = sup γ_p; sup = ∞; empty family | agrees with the source |
| 1.2 | one state in (a)–(d′); two-state a; K₅; 6-cycle walk and its symmetrisation | see R01; 1/(2a) and 1/(1 − abs(1 − 2a)); 4/5 and 4/3; 1/6 = 1/6, 5/2 = 5/2 | (c) last sentence false on one state (R01); rest true |
| 1.2(d′) route | decomposition f = f̄ + f′ | left (f̄ − ḡ)² + (s² + t²)/n, right with −2⟨f′, A g′⟩/n; admissible iff γ(1 − λ) ≥ 1 | true |
| 1.3 | lazy swap; Q = S, Q′ = Π for γ⁺; 4-cycle, D = 5; (m/(m+1))/d ≥ 1/(2d) | 1 = 2·(1/2); ⊤ ≤ 1/2 fails as said; 2/5 ≥ 1/4 | true |
| 2.4 | (b) at z = a, m′; induction of (d): c ↦ (1 + c)/2, e ↦ 2e + ε; star; three points; ℓ^∞ | d²/4, 0; 1 − 2^(−k), (2^k − 1)ε; G = 1 + 2(k−2)r/k + r²; 2/3 = 2/3; 1 ≤ 0 | true (C01 for k = 1) |
| 2.5 | f = (0,0,0,4), 4-cycle; two points | 6, 8, 2 = 6 − 4; 1/2, 1, 0 | true |
| 2.6 | K < 1/2; transpositions on three points; V* step | both sides 0; 2/9 = (1/2)(4/9); V* − E/4 ≤ (1 − 1/(2K))V* | true |
| 2.7 | swap with y²; ℤ/3 rotation at state 1 | 1/4 ≤ 1/2, and 1/4 > 0 for P; 1/4 ≤ 1/2, transposed gives 0 | true |
| 3.8 | (d): coefficients; canonical paths on n-cycles | (24K+4)a + (24K+4)b + 8K·D ≤ (48K+8)a + (24K+4)b + (24K+4)D; 2/3, 1, 1.447, 2, 2.656, 3.414 against 12, …, 112 | true |
| 3.9 | exp(−3/2) = 0.2231 < 1/4; swap S_k; ℤ/3: L², S_6; non-stationary Q | 8/9; (1 − (1/64))/(6·(1 − e^(iπ/3)/2)) has real part 21/128, so 128/107; 1/10 and 3/5 > 4/10 | true |
| 3.10 | MN14 Definition 1.4, Theorem 1.7; MNB Definitions 1.3–1.4, Theorems 1.8, 1.10, Corollary 1.9 | statements as in the sources | true as cited (T2) |
| 4.11 | three steps of (b) rederived; α, β of (c); first Check by hand; third Check by script | 2α + β = 1, 2γ/α = 1/β = 4γ + 1; 8/27, 1/18, 25/18, 19/108; λ = 0.707107, 0.772393, 0.962324, 0.961940; γ⁺ = 4.3935, 26.5419, 26.2741; max of zigZagBound − (1 − (1−a)(1−b)²) on the grid = 0 (to rounding) | true |
| 4.12 | induction; (b) with t ≥ 2; d = t = 2 | 2γ⁺(𝒜_t F_j)γ² ≤ 2Cγ²·max{1, 2Cγ²/t^ε} = 2Cγ²; t/(t−1) ≤ 2; degree 8 | true |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExpanderConstructions §1.1 | yes, on main | yes | rotation maps, `adjCount`, `normAdj`, realisation |
| 1.1 | MarkovChainMixing §2.4 | yes, on main | yes | spectral gap, for (c)(iv) |
| 1.2 | MarkovChainMixing §2.1 | yes | yes | transition matrix |
| 1.2 | MarkovChainMixing §2.4 | yes | yes | `dirichletForm` with the factor 1/2, `spectralGap` with junk value 0, third item (eigenvalue), 6-cycle Check with γ = 1/4 |
| 1.2 | ExpanderConstructions §1.1 | yes | yes | K₅ labelling, λ = 1/4 in §1.2 |
| 1.2 | ExpanderConstructions §1.2 | yes | yes | λ(R), the bound on sum-zero vectors and its attainment |
| 1.3 | MarkovChainMixing §2.4 | yes | yes | comparison (last item), named for comparison |
| 1.3 | CATZeroSpaces §6.1 | yes | yes | L² product of CAT(0) spaces |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | (ii) ⇒ (i) on complete pseudometric spaces, and its first step |
| 2.4 | CATZeroSpaces §3.2 | yes | yes | variance inequality and existence, with c = Σ π = 1 |
| 2.4 | CATZeroSpaces §3.4 | yes | yes | first statement (barycentre with the variance inequality) |
| 3.8 | ComparisonOfMarkovChains §1.1 | yes | yes | paths, `IsPathFlow`, `edgeLoad` with multiplicities |
| 3.8 | ComparisonOfMarkovChains §1.2 | yes | yes | the route, with no reversibility or stationarity |
| 3.10 | CATZeroSpaces §3.2 | yes | yes | variance inequality |
| 3.10 | CATZeroSpaces §3.4 | yes | yes | Lipschitz bound for minimisers of finite weighted sums |
| 4.11 | ExpanderConstructions §1.1 | yes | yes | K₅, K₄ labellings |
| 4.11 | ExpanderConstructions §3.1 | yes | yes | zig-zag, B̃ÃB̃, `zigZagBound`, λ(K₅ ⓩ K₄) = (1 + √10)/9 |
| 4.11 | ExpanderConstructions §3.2 | yes | yes | replacement product, (Ã + D·B̃)/(D + 1) |
| 4.12 | ExpanderConstructions §1.1 | yes | yes | `exists_involutive_adjCount_eq` |
| 4.12 | ExpanderConstructions §3.1 | yes | yes | zig-zag product |

Named for comparison or ownership only, and found: ComparisonOfMarkovChains §§1.3 and 1.4;
ExpanderConstructions §§2.1, 2.2, 4.1; ExpanderGraphs §§1.2, 2.2; CATZeroSpaces §1.3;
OptimalTransport §§0.1, 3.1; HarmonicMapsDictionary Layer 1 and §2.3 (a board package, earlier in
the merge order).

## Mechanical checks

    depcheck: 110 roadmaps, 501 edges, 0 problem(s)
    sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. All six suppliers are on main; `additions.json` is empty and
the README has no gap and no "must provide" line. The pull request changes only the package
folder.

## Verified sound

- Declarations read: 28 of 28 (19 definitions, 9 theorems); each compared with its README
  statement and its elaborated type; generality equal on both sides (the one reading: c₀ of
  3.10(b) is asserted for each pair of universe levels).
- Targets read: 12 sections with all their items; every route recomputed (table above).
- Checks tested: 37 of 37; 36 correct as written, one needs k ≥ 2 (C01). 35 were recomputed
  (by hand, or by script for the eigenvalues and the grid of 4.11, where all printed digits
  agree); the enumeration of 2.7 (four states, three rounds) and the grid of tenths of 2.4 were
  checked through the argument and the closed formula instead of by enumeration.
- Locators verified: every locator the README gives into MN14 (33; Lemma 3.1 only through its
  use in the proof of Theorem 3.2), MNB (11), NS (3) and KT (2), and `gossip_fixed` and
  `variance_gossip` in OAI26lib (SAM/Gossip.lean); all support the claims as stated.
- Library names: the 22 Mathlib and 27 Tau Ceti names of the supplier contracts opened at the pins, in the files the supplier
  contracts give; all exist with the stated content (`Equiv.Perm.permMatrix` has the entry 1 at
  (x, σ x); `spectralGap` is an infimum with junk value 0; `IsCATZeroSpace` is on pseudometric
  spaces; `isGreatest_secondEigenvalue` assumes `Nontrivial V`).
- Sibling citations checked: 20 (table above), all found and stating what is used.
- Headline theorems: the four of the Summary and the five further ones of the module docstring
  are all stated; none is absent, none is a stand-in.
- Duplication by object: no other roadmap on main, open pull request or board package states a
  Poincaré constant for metric targets, a CN midpoint predicate, the Fréchet variance of a finite
  family, metric Markov cotype, or the balanced and derandomized products (searched by object;
  the one hit is a sentence of ArithmeticTensorProductFormulaPartV naming possible readers).
- Policy: no pull-request numbers, no process narrative, no machine paths, no `lemma`, every
  section has a locator or a complete route and a `*Needs:*` line.
- Filed text: 12 sections compared (with the conventions, the neighbours and the sources fields);
  departures: R01. The filed floating-point Checks replaced by exact instances are Checks, not
  filed statements, and each replacement carries the filed claim (the ratio 6.04 of the filed §11
  is the instance with 26.5419/4.3935).

Source independence: 9 passages compared with 5 sources, none shared (the closest are the edge
completion of 1.3(c)(iii) and the walks of 4.12 against MN14 Definition 2.8 and the text before
(16), which the mathematics forces); largest share MN14, 29 of 62 locators; contents compared
with MN14 (nine sections: preliminaries, cotype, iteration, heat semigroup, uniform convexity,
base graph, products, counterexamples): independent, the four layers do not follow that order and
Layer 2 has no counterpart there.

Research link: Layers 1, 3.10 and 4 state the nonlinear spectral gaps, spectral calculus and
zig-zag iteration of Mendel and Naor (2014; 2013), used there to build super-expanders and
expanders for Hadamard spaces; 1.1 ties them to Naor and Silberman (2011) and Kondo and Toyoda.
Rests on the sources read (MN14 §1, MNB §1) and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets …"): the headlines 2.6(b) and 3.9(c)(i)–(ii) have no refereed source and are carried, in special forms, by the OpenAI collection. Field: mathematics. Other headlines: MN14, Publ. math. IHÉS 119 (2014); MNB, Anal. Geom. Metr. Spaces 1; NS, Compositio Math. 147 (2011), venues read on the arXiv records. No author matches the pull request's.

## Not verifiable

- OAI26lib: only SAM/Gossip.lean is held; the other nine files named in the References (Port,
  Mix, Walk, Decouple, Price, Hinge, Power, and XTR/Current/Fall and Power) could not be opened,
  so the descriptions of their special forms (constants 100, 1,000,000, 4,000,000, 50) are
  unchecked. No statement of the roadmap depends on them.
- The journal numbering of MN14, MNB and NS was not compared with the arXiv numbering the README
  cites (the README says it cites the arXiv versions).
- KT: the arXiv record's note on its journal was not opened.
- Nothing was elaborated in this pass; the Lean file was read against the elaborated signatures.

## Source issues

- **Error** in MN14 at Lemma 8.3, (263), p. 65: the source says the zig-zag energy is at most 3^(p−1)(d₂ + 1) times the replacement energy for all d₂; it should be assumed that d₂ ≥ 2 (for p = 2, d₂ = 1 the README's first Check of 4.11 gives 25/18 against 19/18); affects the proof.
- **Error** in MN14 at Lemma 8.6, (267), and Corollary 8.7, p. 67: the source says the zig-zag energy and constant are at most 2·3^(p−1) times those of the balanced replacement product; it should be a larger constant (10 holds for p = 2): 25/18 exceeds 19/18, and 26.5419 exceeds 6·4.3935; affects a stated result.

## For the human reviewers

- Licence: the manifest records OAI26lib (repository openai/math, Apache-2.0 by its LICENSE file as the README reports) under the licence class "author-page"; no declaration of `Suggested.lean` shares a name or statement with the one file of it I could read.
- Not tested: nine of the ten OAI26lib files the README cites are not held, so their wording and statements were not compared with 2.5–3.9.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f964ac8ef8c658823b9d3b434a72f3ef15338b4a", "job": "RT-MetricPoincareInequalities~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
