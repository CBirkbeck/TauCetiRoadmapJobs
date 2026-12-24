<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44421#issuecomment-8021688396 -->
Review (claude) of 57f42ec

Verdict: accepted

**Source independence:** 36 passages compared with 5 sources, none shared; largest share MN14, 29 of 62 locators; contents compared with MN14: independent.

**Research link:** Headlines 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps used for super-expanders; 3.10 states their spectral calculus (Mendel and Naor, 2013); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM, Mix and Power) only. Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), venue read on arXiv's record. No author match.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false, vacuous or unowned statement, no upward or cyclic supply and no departure from the filed text. Every sampled locator was read in the source and every cited library name was opened at the pin; the statements of all twelve sections were recomputed on instances (table below). There are three small corrections and six format notes, none blocking; the package stage applies them.

## C01 — The Wasserstein distance in 3.10(b) is used without a definition or an owner

An implementer of "W_p-barycentric with constant Γ" in 3.10(b) (line 775) has to know what `W_p(μ, μ′)` is for two finitely supported probabilities on a metric space with no σ-algebra, and the README gives neither a definition nor a provider: the opening of 3.10 points to MNB §1.2 for the finitely supported probabilities only, the `*Needs:*` line of 3.10 names §1.1 and CATZeroSpaces §§3.2 and 3.4, and no supplier contract mentions a transport distance. I read MNB §1.2 (p. 4; MNB lines 152–166): it defines a coupling of μ and ν as a finitely supported probability on X × X with the two marginals and W_p as the infimum over couplings of `(Σ π(x, y) d(x, y)^p)^(1/p)`. OptimalTransport on main owns couplings and Wasserstein distances for measures on measurable spaces (its Layers 0–1), a different carrier.

The smallest change: one sentence in 3.10(b) defining a coupling and W_p for finitely supported probabilities as above (a finite sum, no measurability), with a clause saying that it is the distance of OptimalTransport when the open sets of X are measurable; or a citation of the OptimalTransport section that states it, added to the `*Needs:*` line and the supplier contracts. The statements for complete CAT(0) spaces at the end of (b), which 4.12(b) uses, do not involve W_p and are unaffected.

## C02 — Three Checks report random experiments that a reader cannot recompute

The Check of 1.1 on transpositions says the identity `E(P_μ; f) = (2/(n − 1))·Var(f)` is "exact, for n ≤ 6 and random integer maps" (line 208); the second Check of 3.9 reports "200 random doubly stochastic P" (lines 745–747); the third Check of 4.11 reports "the 85 pairs … among 300 drawn" (lines 931–934). None says which instances were drawn, so none can be evaluated against the theorem it stands under, and the first describes as an experiment an identity that holds for every n by one line (`P_μ(x, y) = 2/(n(n − 1))` off the diagonal, so `E = (1/n)·(2/(n(n − 1)))·Σ_(x≠y) d² = (2/(n − 1))·Var`).

I recomputed what I could: for 4.11, 424 pairs with finite constants among 1,500 random pairs of involutions (at most four vertices, four ports of R, three of S) gave no violation of (b) or (c), and the same largest value 5.80 of `γ⁺(R ⓑ S)/(γ⁺(R)·γ⁺(S))`. The smallest change: in 1.1 drop the parenthesis; in 3.9 and 4.11 replace each sampling report by one named instance with its computed values (for 4.11 the instance of N04 below serves), or say in one clause how the family sampled is defined so that the maximum is a statement about a finite family.

## C03 — In 1.2 the hypothesis of at least two states is needed for (a) only

Section 1.2 opens with "Let V have at least two states" (line 226) for all its items, and the route of (d′) itself observes that on one state both sides agree (line 276). I checked each item on one state: (a) fails there (γ_2 = 0, while the spectral gap is the junk value 0 and 1/0 = ∞), which is why the hypothesis is filed; (b) holds (both sides 0); (c) does not use it; (d) and (d′) hold (for f ≡ a, g ≡ b both sides of the two-map inequality are (a − b)², so γ⁺ = 1 = 1/(1 − 0), and λ = 0 because the only vector of sum 0 is 0). An implementer who carries the hypothesis into (b), (d) and (d′) proves less than is true, and the plan's entries for (d) and (d′) do carry it. The smallest change: a clause after the opening sentence saying that the hypothesis is used in (a) only, the other items holding for every nonempty V.

## N01 — The numbering table of the Conventions is a hand-off note

The Conventions (lines 51–62) say that other roadmaps cite this one as §1–§12 and give a table to the ids used here. The headings carry 1.1–4.12, and a citation is read by the id its heading carries, so the citing roadmaps should cite `MetricPoincareInequalities §2.6`; the table then has no reader. Would be dropped, or kept as one sentence, once the citing texts follow the headings.

## N02 — "The source collection" is used in the first sentence before it is introduced

The Summary's first sentence (line 3) speaks of "the source collection's formal assemblies"; the collection is named only under Sources in the Conventions and in the References. A clause naming it at first use would let the Summary be read cold.

## N03 — Two `*Needs:*` lines rely on sections they reach only through others

3.9 states its items with the constants of 1.1 and CN spaces of 2.4 but lists §§1.3, 2.5, 2.6 and 2.7 (line 758); 4.12 uses the two-map constant of 1.1(d) and lists §§1.3, 3.10 and 4.11 (line 991). The sections listed need the missing ones, so no order changes; listing §1.1 and §2.4 directly would match the rule that a line lists what the statement uses.

## N04 — A suggested Check: the constant 6 fails for constants, not only for energies

The first Check of 4.11 shows that 10 cannot be replaced by 6 in the comparison of energies. The same holds for the constants themselves, which is the stronger fact and the one the filed Checks recorded (ratio 6.04). An instance I computed: V = {0, 1, 2, 3}, P = {0, 1}, R exchanging (0, 0) with (1, 1), (1, 0) with (2, 0), (2, 1) with (3, 0) and fixing (0, 1) and (3, 1); Q with three ports, S fixing two ports at each point of P and exchanging the third pair, so normAdj S has rows (2/3, 1/3) and (1/3, 2/3). For real targets, by 1.2(d′): λ(R ⓩ S) = 0.772393 and λ(R ⓑ S) = 0.962324, so γ⁺(R ⓑ S) = 26.5419 > 6·γ⁺(R ⓩ S) = 26.3612, ratio 6.0411 (characteristic polynomials in exact arithmetic, roots by bisection).

## N05 — The plan's entry for 4.11(c) says "(pseudo)metric" where the README says metric

The README states 4.11(c) for a metric space Y and uses "at least two points" for γ_S ≥ 1, which fails for a pseudometric space with two points at distance 0 (all constants are then 0). The plan's hypothesis list for 4.11.c reads "Y a (pseudo)metric space". Use one of the two; with a pseudometric the condition becomes "two points at positive distance".

## N06 — The reference for Kondo and Toyoda could record the journal

The arXiv record of arXiv:1308.4493 carries the comment that the paper is to appear in Graphs and Combinatorics; the References (lines 1184–1185) and the manifest give the arXiv identifier only.

## Verified sound

**Gate outputs.** Dependency check:

    candidate: MetricPoincareInequalities is not in the merge order yet; checked as if placed after LocalCertificationOfGraphProperties (the intake inserts it when its design is accepted)
    depcheck: 109 roadmaps, 495 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check:

    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Principles.** No route-specific shortcut (the collection's constants 100, 50, 1,000,000 appear only as provenance; the statements are for every K); no re-planned roadmap; suppliers all on main; no computational algorithm; no gap (`gaps: []` in the plan, no `gap:` prerequisite among its 156 prerequisites, no "must provide" line); no machine path in the README, the plan or the manifest.

**Sources: the sample (all twelve sections).** Read in the cached texts at the locators:

- 1.1: MN14 (3), p. 2 (line 89–102), and (7), p. 5 (lines 258–271): the same two inequalities with π = u; MN14's infimum is over (0, ∞], which gives the same value. KT Definition 1.1, p. 1 (lines 32–42): left side `(1/m(∅)) Σ m(x)m(y) d²`, right side `C Σ m(x, y) d²`, graphs simple, connected, at least two points; so λ(G, X) = 1/γ_2 as stated. NS Definition 4.3, p. 12 (lines 571–579): p ≥ 2, finite reversible ergodic chains with spectral gap (one minus the second largest eigenvalue) at least σ, constant Λ^p; so Λ^p = sup γ_p as stated.
- 1.2: MN14 (1), (2), p. 2; λ(A) and (6), p. 5 (lines 238–257). NS remark after Definition 4.3 (line 580–581): Λ^(2) = 1/√σ for Hilbert space.
- 1.3: MN14 Lemma 2.7, Definition 2.8 (D ≥ d ≥ 2, D = md + r, (46)), Lemma 2.9, all p. 18 (lines 1055–1090): as stated, for γ and γ⁺ and every kernel.
- 2.4: MNB p. 5 (lines 207–225): complete CAT(0) spaces are W_1-barycentric and 2-barycentric with constant 1; the two-point form of (4) as a definition of CAT(0).
- 2.5–2.7 and 3.9: the collection's declarations at 25d68c0, each opened in the cache: Port (Expands, with 100), Gossip (gossip_fixed, variance_gossip), Mix (mild_decay, shrink, cost; rate 1 − 1/2000000 for the constant 1000000), Walk (drop, compare, range_drop, Wind.range_gap), Decouple (decouple), Price (variance_pair, gap_shift), Hinge (residual, hinge, mild; 100), Power (Wind.discount; 32000000, 4000000, 12), XTR/Current/Fall (fall, unfold_trail, lag), XTR/Current/Power (power_law; 50 and 100). 19 names, all present. NS Definition 4.1, p. 11 (line 523–526).
- 3.8: KT Theorem 1.3, p. 3 (line 113); MN14 Lemma 2.1, (29), p. 13 (line 648–650): `γ(G, ρ) ≤ 2^(κ−1) d n^(κ+1)`, which is d·n² at κ = 1.
- 3.10: MN14 Definition 1.4, (16)–(17), p. 8, and Theorem 1.7, p. 9 (lines 429–483): as stated with q = 2. MNB Definitions 1.3–1.4, p. 4; Theorem 1.5, p. 5; Theorem 1.7, p. 6; Theorem 1.8, Corollary 1.9, Theorem 1.10, p. 7 (lines 167–362): sums over 1 ≤ s ≤ t, constants (cΓK)^p and (CΓ)^p(max{1, p·γ⁺/t})^p, as stated.
- 4.11: MN14 Theorem 1.3, (12)–(13), p. 7; Theorem 1.13 (I)–(V), pp. 11–12; Proposition 8.1, p. 60; §8.2, pp. 62–64; Corollary 8.4, p. 65; the balanced product, p. 67; §8.4, p. 67, and Proposition 8.10, p. 68.
- 4.12: MN14 Lemma 4.1, pp. 20–21 (lines 1229–1272), with ε ∈ (0, 1) there; the multigraph 𝒜_m(G) before (16), p. 8.

No locator slip found. Every cited work is in the manifest (5 entries).

**Library at the pins** (file and name; 47 names opened, all present): Mathlib `Matrix.rowStochastic` (LinearAlgebra/Matrix/Stochastic.lean), `doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`, `Equiv.Perm.permMatrix` (entry 1 at (x, σ x), through `PEquiv.toMatrix`), `Matrix.kronecker`, `Equiv.sum_comp` (the additive form of `Equiv.prod_comp`), `Finset.sum_mul_sq_le_sq_mul_sq`, the two power-mean lemmas, `UniformSpace.Completion.dist_eq` and `denseRange_coe`, `PiLp.dist_eq_sum`, `WithLp.prod_dist_eq_add`, `stdOrthonormalBasis`, `OrthonormalBasis.sum_sq_inner_right`, `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient` (hypothesis `T.IsSymmetric`), `ProbabilityTheory.variance`, `Real.one_sub_le_exp_neg`, `Real.add_one_le_exp`, `Real.exp_one_gt_d9`. Tau Ceti `ProbabilityTheory.Kernel.dirichletForm` (the double sum divided by 2), `spectralGap` (an `sInf` over functions of nonzero variance, 0 when there is none), `Invariant.spectralGap_le_two` (Markov kernel, invariant finite measure), `IsReversible.isGreatest_spectrum_diff_one` (`Nontrivial S`), `transitionMatrix`, `transitionMatrix_mem_rowStochastic`, `Matrix.rowStochastic.toKernel`, `toMatrix_toKernel`, `TauCeti.adjCount`, `normAdj`, `isSymm_normAdj`, `normAdj_mem_doublyStochastic` (`Nonempty P`, involutive), `exists_involutive_adjCount_eq`, `secondEigenvalue` (supremum of |xᵀMx| over sum 0, xᵀx ≤ 1), `norm_toLp_normAdj_mulVec_le`, `isGreatest_secondEigenvalue` (`Nontrivial V`), `zigZag`, `zigZagBound`, `Equiv.Perm.normAdj_zigZag` (B̃ÃB̃, for any permutation R), `IsCATZeroSpace` (a class on pseudometric spaces: geodesic, with CN at every metric midpoint), `IsGeodesicSpace`, the two midpoint lemmas, `frechetPower`, `IsFrechetBarycenter`, `MeasureTheory.Measure.poincareConstant`.

**Supplier citations resolved on main.** MarkovChainMixing §2.1 (heading) and §2.4 (Dirichlet form with ½, spectral gap with junk value 0, third item the eigenvalue characterisation, last item the comparison with max π/π′, the 6-cycle walk with γ = 1/4); ComparisonOfMarkovChains §1.1 (`IsPathFlow`, `edgeLoad` with multiplicities and the factor |Γ|), §1.2 (no reversibility, stationarity or normalisation assumed), §§1.3, 1.4 (headings); ExpanderConstructions §1.1, §1.2 (λ = 0 on at most one vertex; K₅ has λ = 1/4), §3.1 (zig-zag, B̃ÃB̃, K₅ ⓩ K₄ with λ = (1 + √10)/9), §3.2 (replacement on `(V × P) × Option Q`, matrix (Ã + D B̃)/(D + 1)), §§2.1, 2.2, 4.1 (headings), and its scope, which leaves the balanced products out; ExpanderGraphs §§1.2, 2.2 (headings); CATZeroSpaces §1.1 ((ii) ⇒ (i) on complete pseudometric spaces, with the midpoint step), §3.2 (variance inequality and existence), §3.4 (barycentres with measurable open sets; the Lipschitz bound for minimisers of finite weighted sums, which applied to the two marginals of a coupling gives the W_1 bound claimed in 3.10(b)), §§1.3, 6.1 (headings). HarmonicMapsDictionary, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmap pull requests; TateShafarevichFiniteness is on main; SamplingFromExpandingNets (and Part II) and ExtractionOfGaussianFlags (and Part III) are packages on the board. None of these is cited as a supplier.

**Adversarial pass.** Values computed by me (by hand unless marked; "script" is exact rational arithmetic or the floating-point computation described).

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (b) constants | swap on two states, f = (a, b) at distance d, g = (b, a); Π; identity; one state | Var = d²/2, E(S) = d² ⇒ γ_2 = 1/2; two-map left d²/2, right 0 ⇒ γ⁺ = ∞; E(Π) = Var ⇒ 1; E(I) = 0 < Var ⇒ ∞; Var ≡ 0 ⇒ 0 | holds; γ < γ⁺ strict | none |
| 1.1 Check, transpositions | n points | P(x, y) = 2/(n(n − 1)); E = (2/(n − 1))·Var ⇒ γ_2 = (n − 1)/2 | holds for all n | C02 |
| 1.1(c)(iii) | weighted graph | π(x)π(y)·M = m(x)m(y)/M; π(x)Q(x, y)·M = m(x, y); rows of Q sum to m(x)/m(x) | equals KT's inequality | none |
| 1.1(d) | constant maps a, b | both sides K(a, b) ⇒ γ⁺ ≥ 1 or K ≡ 0 | holds; no 0·∞ in Layer 4 | none |
| 1.2(a) | one state; two-state A with off-diagonal a | one state: γ_2 = 0 vs 1/0 = ∞ (fails, as the hypothesis says); eigenvalues 1, 1 − 2a ⇒ γ_2 = 1/(2a) | holds for at least two states | C03 |
| 1.2(c) | 6-cycle walk (1/2, 9/20, 1/20) | E at an indicator: (1/6)(1/2 + 9/20 + 1/20) = 1/6; at f(x) = x: (1/6)·30·(1/2) = 5/2; lazy cycle λ₂ = 3/4 ⇒ γ_2 = 4 | holds | none |
| 1.2(d), (d′) | means and sum-0 parts; one state; K₅; two-state A | left (f̄ − ḡ)² + (‖f′‖² + ‖g′‖²)/n, right the same minus 2⟨f′, Ag′⟩/n; admissible iff γ(1 − λ) ≥ 1; one state 1 = 1/(1 − 0); K₅: λ = 1/4 ⇒ 4/3, γ_2 = 1/(1 + 1/4) = 4/5; γ⁺ = 1/(1 − abs(1 − 2a)) | holds | C03 |
| 1.3(c)(ii), γ⁺ variant | lazy swap | γ_2: 2·(1/2) = 1 = γ_2(Π); γ⁺(S) = ∞ against γ⁺(Π) = 1 | equality for γ, fails for γ⁺ as stated | none |
| 1.3(c)(iii) | D = md + r; C_5 of the 4-cycle | m/(md + r) ≥ m/((m + 1)d) ≥ 1/(2d); 2/5 ≥ 1/4 | holds, diagonal included | none |
| 2.4(b) | z = a, z = m′, a = b | d(a, m)² ≤ d²/4; d(m′, m)² ≤ d²/4 − d²/4 = 0; d(a, m(a, a))² ≤ 0 | holds | none |
| 2.4(d) | induction step; star with k legs; three points at distance 1; ℓ^∞ plane | G(y) ≥ 2G(m) − G(z) + d²/2 gives c ↦ (1 + c)/2, e ↦ 2e + ε; star: V* = 1, Var = 4(k − 1)/k, G(r) = 1 + (2(k − 2)/k) r + r²; three points: Var = V* = 2/3; ℓ^∞: (CN) reads 1 ≤ 0 | 2V* ≤ Var in CN spaces; 4 sharp; non-examples correct | none |
| 2.5(a), (b) | f = (0, 0, 0, 4), σ = (1 2 3 4) | f^σ = (0, 0, 2, 2); Var 6 → 2; E = 8; 2 = 6 − 8/2 | equality in ℝ | none |
| 2.6(b), (e) | transpositions on three points, f = (0, 0, 1) | Var = 4/9; after the three transpositions 4/9, 1/9, 1/9; mean 2/9 = (1 − 1/2)·4/9; V*: V − Var/(4K) ≤ (1 − 1/(2K))V by 2V* ≤ Var | holds, equality | none |
| 2.7(a)–(c) | swap, f = (0, 1), φ = y²; ℤ/3 rotation, f = (0, 0, 1) | φ(f_1) = 1/4 ≤ Σ L φ = 1/2, while Σ P φ = 0 at the second state; ℤ/3: 1/4 ≤ 1/2, transposed kernel 0 | laziness and the direction of P_μ are pinned | none |
| 2.7(d) | chain of inequalities | (1/n²)Σ d ≤ Var^(1/2); 𝔼 Var^(1/2) ≤ (𝔼 Var)^(1/2); base 1 − 1/(2K) ≥ 0 needs K ≥ 1/2 | holds | none |
| 3.8(b), (c) | termwise bounds | d² ≤ 2d² + 2d² twice; E(Q) is half the sum of slice energies ⇒ 2γ·2E = 4 max γ·E | holds | none |
| 3.8(d) | the final inequality; K = 100 | (24K + 4)a + (24K + 4)b + 8K·D ≤ (48K + 8)a + (24K + 4)b + (24K + 4)D; 9,616 | holds | none |
| 3.8 Check | n-cycle, n = 3, …, 8 | 1/(1 − cos(2π/n)) = 0.667, 1, 1.447, 2, 2.656, 3.414 against (n − 1)·n·2 = 12, 24, 40, 60, 84, 112 | holds | none |
| 3.9(a) | Q rows (0,1,0), (0,0,1), (0,0,1), π = (1/2, 1/10, 2/5), f = (0, 0, 1) | E(Q) = 1/10; Q² has all rows (0, 0, 1), E(Q²) = 1/2 + 1/10 = 3/5 > 4/10 | stationarity is needed | none |
| 3.9(c)(i)–(iv) | constants; swap | 2e^(−3/2) = 0.446 < 1/2 ⇒ Var ≤ 16E; 4K/k ≤ 1/2; (1 − 4K′/k) ≥ 1/2; n = 1: 3Var ≤ E ≤ 2Var ⇒ Var = 0; swap: S_k = (I + (k − 1)Π)/k, γ = k/(k − 1) | holds | none |
| 3.10(b) for CAT(0) | Theorem 1.8 at p = 2, Γ = K = 1; the Lipschitz bound of the supplier on a coupling | c₀ = c²; d(B μ, B ν) ≤ Σ π(x, y) d(x, y) for each coupling ⇒ W_1 | consistent with the sources and the supplier | C01 |
| 4.11(b) | the three steps, rewritten | Var ≤ γ_R·T_1; T_1 ≤ γ_S·T_2; T_2 ≤ γ_S·E⁺(B̃ÃB̃) after (v, c) = R(w, c′); K₅ ⓩ K₄: 9/(8 − √10) = 1.860 ≤ 3; 424 random pairs (script): no violation | holds | none |
| 4.11(c) | path with half-loops and the swap (exact, by hand); weights α, β; 424 random pairs (script) | E⁺(B̃) = 8/27, E⁺(Ã) = 1/18, zig-zag 25/18, balanced 19/108; 19/18 < 25/18 < 95/54; 2γ/α = 1/β = 4γ + 1; 8γ + 2 ≤ 6γ² iff γ ≥ (2 + √7)/3; no violation; largest γ⁺(ⓑ)/(γ_Rγ_S) = 5.798 | holds | N04 |
| 4.11(c) derandomized square | involutivity; S complete with loops | R, S, R undone in reverse order; matrix A_R², γ⁺(S) = 1 | equality case correct | none |
| zig-zag against the scalar bound | grid of hundredths of [0, 1]² (script) | zigZagBound(a, b) ≤ 1 − (1 − a)(1 − b)² at all 10,201 points | consistent | none |
| 4.12(a) | degrees; induction | 𝒜_t of a d²-regular graph: Σ_(s<t) (d²)^(t−1−s)(d²)^s = t·d^(2(t−1)); γ⁺(F_1) ≤ 2γ ≤ 2Cγ²; step: 2γ²·C·max{1, 2Cγ²/t^ε} = 2Cγ² | holds; ε = 1 allowed | none |
| 4.12(b) | t ≥ 2 | (t/(t − 1))·c₀·max{1, γ⁺/(t − 1)} ≤ 2c₀·max{1, 2γ⁺/t} ≤ 4c₀·max{1, γ⁺/t}; t = 1 gives 𝒜_1 = I, γ⁺ = ∞ | holds | none |

**Duplication audit.** Searched the roadmaps on main and the open roadmap pull requests for: nonlinear spectral gap, derandomized square, Markov cotype, balanced replacement, barycentric, midpoint averaging, Fréchet variance, Poincaré modulus, CN space, Poincaré constant. No roadmap states a Poincaré inequality for maps into a metric space, a CN space with a midpoint map, the balanced replacement product or the derandomized square. The one hit on "nonlinear spectral gap" is a sentence of ArithmeticTensorProductFormulaPartV (open) naming such roadmaps as possible readers. Tau Ceti's `MeasureTheory.Measure.poincareConstant` is the constant of a measure on a normed space, named in the scope as another object. The scalar statements (Dirichlet form, spectral gap, flows, rotation maps, zig-zag, CN inequality, barycentres) are cited from their owners and not restated. No open pull request changes this roadmap, drops an id it cites, or defines one it cites.

Overlap check: read ExpanderConstructions, ComparisonOfMarkovChains, ExpanderCodes, ExpanderWalksAndCodes, CATZeroSpaces; nothing shared (rotation maps, the zig-zag and replacement products and λ: ExpanderConstructions; flows and edge loads: ComparisonOfMarkovChains; the CN inequality and barycentres: CATZeroSpaces; all cited here).

**Completeness.** Four layers, twelve numbered sections, each with a `*Needs:*` line, hypotheses in the sentence and a locator or a written route; the layers are the roadmap's own (constants; CN targets; comparison and powers; graph products), and their order is forced by the needs lines (2.4 needs 1.1; 3.9 needs 2.5–2.7; 4.12 needs 3.10 and 4.11). No Lean file at this stage: this lane does not elaborate, and nothing was elaborated.

**Headlines for the package stage.** The Summary's four headlines are 1.2(a)–(b), 2.6(b), 3.9(c)(i)–(ii) and 4.11(b). All carriers exist at the pins (`Matrix.rowStochastic`, `Equiv.Perm`, `TauCeti.zigZag`, `TauCeti.normAdj`, `ProbabilityTheory.Kernel.spectralGap`) together with the simple definitions the design report lists, so each is statable.

Downstream use: 2.6(b) (Summary; compared by SamplingFromExpandingNets), 7 clauses: CN space → 2.4; μ on Sym(V) → Conventions, Mathlib `Equiv.Perm`; P_μ → Conventions, `Equiv.Perm.permMatrix`; hypothesis Var(g) ≤ K·E(P_μ; g) → Conventions (energies), 1.1; run f_t → Conventions, 2.5; 𝔼 → Conventions (finite sum); Var and V* → Conventions, 2.4(d).

Downstream use: 3.9(c)(i)–(ii) (Summary), 5 clauses: CN space → 2.4; hypothesis → 1.1; L_μ and S_k → Conventions; γ_2 → 1.1(a); integers n ≥ 3K, k ≥ 8K → the statement.

Downstream use: 4.11(b) (Summary), 5 clauses: involutive rotation maps R on V × P, S on P × Q with ports → ExpanderConstructions §1.1; zig-zag product → ExpanderConstructions §3.1, `TauCeti.zigZag`; normalised matrix → `TauCeti.normAdj`; kernel K → 1.1(d); γ⁺ with π = u → 1.1(b), (d).

Downstream use: 1.2(a)–(b) (Summary), 5 clauses: stochastic Q and positive π → Conventions, `Matrix.rowStochastic`; spectral gap of Q for π → MarkovChainMixing §2.4, `ProbabilityTheory.Kernel.spectralGap`, through `Matrix.rowStochastic.toKernel`; γ_2 → 1.1(a); H a nonzero real inner product space → Mathlib; at least two states → the statement.

**Copyright.** Compared with the sources: the definitions of 3.10(a), (b) with MN14 Definition 1.4 and MNB Definitions 1.3–1.4; the statements of 3.10(b), (c) with MNB Theorems 1.8, 1.10; the multigraph 𝒜_t(G) of 4.12 with MN14, p. 8; the edge completion of 1.3(c)(iii) with MN14 Definition 2.8; the sentence of 2.4 on the two-point definition with MNB, p. 5; 1.1(c)(iii) with KT Definition 1.1; the products of 4.11(c) with MN14 §§8.3–8.4; the remark of 3.9(a) with NS Definition 4.1. The longest run of shared words is a list of technical terms of about eight words ("barycentric with constant Γ and p-barycentric with constant K"), which the mathematics forces. MN14's contents (introduction; preliminaries; cotype and calculus; the iterative construction; …; graph products in §8) do not map onto the layers: Layer 2 has no counterpart there, and Layer 4 puts the products of its §8 before the iteration of its §4. No table, figure or list is taken over; no line of the collection's code appears.

Source independence: 36 passages compared with 5 sources, none shared; largest share MN14, 29 of 62 locators; contents compared with MN14: independent.

Research link: Headlines 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps used for super-expanders; 3.10 states their spectral calculus (Mendel and Naor, 2013); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM, Mix and Power) only. Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), venue read on arXiv's record. No author match.

Filed text: 12 sections compared, with the scope, conventions, sources and "why it matters" paragraphs (board issue 41528); departures: none. Carried precisely where filed informally: §3(c)(iii) (inclusion of multigraphs as an entrywise bound of adjacency counts, with 1 ≤ d_1), §4(d) (the barycentre clause, with the measurability it needs), §11(c) (the balanced product and the derandomized square as involutive rotation maps), §12 (adjacency counts of 𝒜_t(G)). Added beyond it and true: 1.2(d′), the converse in 1.1(a), γ⁺ ≥ 1 in 1.1(d). The filed Checks whose numbers the design replaced by its own computations are recorded in the design report; N04 gives an instance for the one filed value (6.04) that the design dropped.

## Not verifiable

- Elaboration: not available in this lane; a design has no Lean file.
- The second Check of 3.9 (200 random doubly stochastic matrices): not recomputed; the theorem it illustrates was checked by its route (C02).
- λ(K₅ ⓩ K₄) = (1 + √10)/9: taken from the Check of ExpanderConstructions §3.1, which I read; not recomputed.
- The numbering of the journal versions of MN14, MNB and NS against the arXiv versions cited: not compared (the manifest says so); the README cites the arXiv versions.
- The LICENSE file of the collection's repository: not opened.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in MN14 at Lemma 8.3, (263), p. 65: the source says the zig-zag energy is at most 3^(p−1)(d_2 + 1) times the replacement energy for all d_2; it should be assumed that d_2 ≥ 2, since at p = 2, d_2 = 1 the Check of 4.11 gives 25/18 > 6·(19/108); affects the proof.
- **Error** in MN14 at Lemma 8.6, (267), p. 67: the source says the zig-zag energy is at most 2·3^(p−1) times the balanced energy; it should have a larger constant (10 at p = 2 suffices), since the same instance gives 25/18 > 19/18; affects the proof.
- **Error** in MN14 at Corollary 8.7, p. 67: the source says γ⁺ of the balanced product is at most 2·3^(p−1) times γ⁺ of the zig-zag product; it should have a larger constant, since for real targets at p = 2 the instance of N04 gives 26.54 > 6·4.394; affects a stated result.

## For the human reviewers

- Licence: the collection's repository (openai/math) is described in the References as Apache License 2.0, machine-written and not refereed; I did not open its LICENSE file. The README copies no code from it and no statement depends on it.
- Licence: KT (arXiv:1308.4493v2) is cited from arXiv only; its arXiv record says "to appear in Graphs and Combinatorics". It carries one instance, 1.1(c)(iii), and a comparison in 3.8, no headline.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "57f42ecade6d1c5aea8bda2d2d294908a7d7baf0", "job": "REV-DESIGN-MetricPoincareInequalities", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
