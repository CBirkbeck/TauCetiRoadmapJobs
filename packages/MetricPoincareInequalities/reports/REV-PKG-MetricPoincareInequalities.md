<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44552#issuecomment-8023813002 -->
Review (claude) of f964ac8

Verdict: accepted

**Source independence:** 24 passages compared with 5 sources, none shared; largest share MN14, 26 of 57 locators; contents compared with MN14: independent.

**Research link:** Headlines 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps behind super-expanders; 3.10 and 4.12 state their spectral calculus and iteration (Mendel and Naor, 2013 and 2014); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM Mix and Power, read). Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), journal reference read on the arXiv record. No cited author matches the author of the package.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of the twelve sections was recomputed on instances, every source locator of the sample was read at its place (the four papers and the ten files of the Lean collection), every cited library declaration was opened at the pins, and `Suggested.lean` elaborates with `sorry` as its only warning and survives the one-tactic probe on all nine theorems. There are two small corrections and three format notes, none blocking.

## C01 — The Conventions do not say that L_μ is the transition matrix of the lazy kernel that MarkovChainMixing owns

A reader of the Conventions ("Lazy walks and averages") meets a matrix `lazyKernel` μ = (I + P_μ)/2 declared by this roadmap, while the Scope section says that MarkovChainMixing owns the lazy kernel, and the pinned Tau Ceti has `ProbabilityTheory.Kernel.lazyKernel` in `TauCeti/Probability/Kernel/Lazy.lean` (rows `½ δ_x + ½ κ x`, as MarkovChainMixing §2.4 defines it). Nothing in the README connects the two, so the reader cannot tell whether a second lazy kernel is being introduced. They are the same object on two carriers: the transition matrix of the lazy kernel of the Markov kernel of P_μ is (I + P_μ)/2, by the dictionary of "Matrices and Markov kernels".

The smallest change is one sentence in that Conventions item, in the style of the item on matrices and kernels: L_μ is the transition matrix of Tau Ceti's `ProbabilityTheory.Kernel.lazyKernel` of the kernel of P_μ (MarkovChainMixing §2.4), written as a matrix because the statements of 2.7 and 3.9 take its powers.

## C02 — The Lean statement of 1.2(b) carries three hypotheses that neither its truth nor its route uses

`poincareConst_innerProductSpace_eq_real` assumes that Q is row-stochastic, that π is positive and that π sums to 1. The route of 1.2(b) uses none of them: for an isometric line ℝ → H the inequality for H restricts to ℝ, and for f : V → H the two energies are the sums of those of the coordinate maps in an orthonormal basis of the span of f(V), whatever the real numbers π(x) and Q(x, y) are. For instance with Q = 0 and any π both sides are the same infimum (0 if Σ π(x)π(y)‖f x − f y‖² ≤ 0 for all f, and ∞ otherwise, for H and for ℝ alike). An implementer is not misled, and the README's sentence "Let (Q, π) be as in the Conventions" is true; the hypotheses are only stronger than needed.

Would the author either keep them and say in the docstring that they are the standing conventions and are not used, or drop them from the signature? Either is fine; no statement changes.

## N01 — The manifest entry for the Lean collection records one file of the ten it cites

In `packages/MetricPoincareInequalities/sources.toml` the entry `OAI26lib` has the `url` and `sha256` of `SAM/Gossip.lean` alone, while its locator names ten files. The other nine were read for this review at the same commit and agree with the README; a note in `version_note` that the hash is that of the first file would say what the entry certifies.

## N02 — A process word in the manifest

The `version_note` of `MN14` in `sources.toml` refers to "the filed section 11 Checks"; a reader of the roadmap repository has no such text. "The first Check of 4.11" names the same example.

## N03 — The page of the balanced replacement product

In 4.11(c) the definition of the balanced replacement product is cited as MN14 §8.3, p. 67; it begins at the foot of p. 66 and its formula is on p. 67. "pp. 66–67" is exact.

## Verified sound

**Principles.** No route-specific shortcut (the statements are for every pseudometric target, every stochastic matrix, every kernel); no roadmap is re-planned (MarkovChainMixing, ComparisonOfMarkovChains, ExpanderConstructions, CATZeroSpaces and OptimalTransport are cited by section); supply runs one way; no algorithm; no sorry'd data, no `set_option`, no `lemma`; no gap and no "must provide" line; `additions.json` is empty and nothing outside the folder changes. `metadata.toml` has `topic = "math.MG"` and `core = true`, which is right for metric geometry.

**Elaboration.** `lake env lean` on `packages/MetricPoincareInequalities/Suggested.lean` from the content repository: nine warnings `declaration uses 'sorry'` (lines 99, 110, 120, 164, 188, 199, 213, 228, 257), nothing else. The file has no `variable` block, so no declaration can lose a binder; the 28 elaborated signatures were compared with the README statements (19 definitions with real bodies, 9 theorems) and agree in generality.

**Padding probe.** Each of the nine `sorry` was replaced by `first | rfl | simp | infer_instance | simp [the roadmap's definitions] | exact le_rfl | exact le_top` on a copy: all nine fail. None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems.** From the README's Summary: (1) γ_2(Q, π; H) = γ_2(Q, π; ℝ) = 1/gap on at least two states: `poincareConst_real_eq_inv_spectralGap`, `poincareConst_innerProductSpace_eq_real`; (2) random midpoint rounds: `expect_pairEnergy_run_le`; (3) lazy walks: `poincareConst_lazyKernel_pow_le_sixteen`, `poincareConst_cesaro_lazyKernel_le_sixteen`; (4) zig-zag: `twoMapPoincareConstKernel_zigZag_le`. All four are stated; the file also states 1.2(d′), 3.10(b) and 4.12(a). The module docstring says every headline is statable, which is so.

**Backticked names.** Every backticked name the README gives as its own (19 definitions, 9 theorems) is declared in `Suggested.lean`; every Lean name appears in the README.

**Library declarations opened at the pins** (file, and that the declaration is there under the cited name):

- Mathlib: `Equiv.sum_comp` (additive form of `Equiv.prod_comp`, `Algebra/BigOperators/Group/Finset/Defs.lean`), `Finset.sum_mul_sq_le_sq_mul_sq`, `Real.pow_arith_mean_le_arith_mean_pow`, `Real.rpow_arith_mean_le_arith_mean_rpow`, `Matrix.rowStochastic`, `doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`, `Equiv.Perm.permMatrix` (entry 1 at (x, σ x), read from `toPEquiv.toMatrix`), `Matrix.kronecker`, `UniformSpace.Completion`, `UniformSpace.Completion.denseRange_coe`, `UniformSpace.Completion.dist_eq` (for a pseudometric space), `PiLp`, `PiLp.dist_eq_sum`, `WithLp.prod_dist_eq_add`, `stdOrthonormalBasis`, `OrthonormalBasis.sum_sq_inner_right`, `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`, `ProbabilityTheory.variance`, `Real.one_sub_le_exp_neg`, `Real.add_one_le_exp`, `Real.exp_one_gt_d9`: all 22 present in the files the README names.
- Tau Ceti: `ProbabilityTheory.Kernel.dirichletForm` (body: `(Σ_x Σ_y (f x − f y)² π.real{x} (κ x).real{y})/2`, the factor 1/2 as the Conventions say), `ProbabilityTheory.Kernel.spectralGap` (`sInf` of the Rayleigh quotients over `Var ≠ 0`; junk value 0), `ProbabilityTheory.Kernel.Invariant.spectralGap_le_two`, `ProbabilityTheory.Kernel.IsReversible.isGreatest_spectrum_diff_one` (with `[Nontrivial S]`), `ProbabilityTheory.Kernel.transitionMatrix`, `…transitionMatrix_mem_rowStochastic`, `Matrix.rowStochastic.toKernel`, `Matrix.rowStochastic.toMatrix_toKernel`, `TauCeti.adjCount`, `TauCeti.normAdj`, `TauCeti.isSymm_normAdj`, `TauCeti.normAdj_mem_doublyStochastic` (`[Nonempty P]`), `TauCeti.exists_involutive_adjCount_eq`, `TauCeti.secondEigenvalue` (the same `sSup` as `zeroSumSpectralRadius` with `normAdj R` for `A`, so λ(A_R) = λ(R) by the definitions, as 1.2(d′) says), `TauCeti.norm_toLp_normAdj_mulVec_le`, `TauCeti.isGreatest_secondEigenvalue` (`[Nontrivial V]`), `TauCeti.zigZag`, `TauCeti.zigZagBound`, `Equiv.Perm.normAdj_zigZag` (B̃ÃB̃, no involutivity needed), `TauCeti.IsCATZeroSpace` (geodesic, CN at every metric midpoint), `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment.dist_apply_apply_midpoint`, `…dist_apply_midpoint_apply`, `TauCeti.frechetPower`, `TauCeti.IsFrechetBarycenter`, `MeasureTheory.Measure.poincareConstant` (a measure on a normed space: another object), `TauCeti.wassersteinEDist` (infimum over couplings of `eLpNorm` of `edist`): all 27 present. What the definitions do not include: `spectralGap` assumes neither stationarity nor irreducibility; `IsCATZeroSpace` assumes no completeness.

**Sources: the sample, read at the locators.**

- MN14 (arXiv:1207.4705v3): (1)–(3), p. 2 (`MN14 line 52–102`; a kernel is a symmetric function to [0, ∞), as the Conventions say); λ(A), (6), (7), p. 5 (`line 235–271`); Theorem 1.3 and (13), p. 7 (`line 347–353`); the Cesàro multigraph and (16), Definition 1.4 and (17), p. 8 (`line 423–456`); Theorem 1.7, p. 9 (`line 477–483`: (45C)², exponent m^(2/p)); Theorem 1.13 (I)–(V), pp. 11–12 (`line 586–607`); Lemma 2.1, (29), p. 13 (`line 648–650`: 2^(κ−1) d n^(κ+1), which is dn² at κ = 1); Lemma 2.7, Definition 2.8, Lemma 2.9, p. 18 (`line 1055–1090`, D ≥ d ≥ 2); Lemma 3.1 and Theorem 3.2 with Lemmas 2.3–2.4 (`line 1096`, `1191`, `1211`); Lemma 4.1, pp. 20–21 (`line 1229–1262`: ε ∈ (0, 1), as the README notes); Proposition 8.1, p. 60 (`line 4011`); §8.2, pp. 62–64 (`line 4240–4415`); Lemma 8.3 and Corollaries 8.4–8.5, p. 65; the balanced product and Lemma 8.6, pp. 66–67; §8.4 and Proposition 8.10, pp. 67–68. All as cited (N03 aside).
- MNB (arXiv:1301.3963v2): couplings and W_p, p. 4 (`MNB line 152–166`); Definitions 1.3–1.4, p. 4; complete CAT(0) spaces W_1-barycentric and 2-barycentric with constant 1, and the two-point definition, p. 5 (`line 210–225`); Theorem 1.5, p. 5; Theorem 1.7, p. 6 (average over 1 ≤ s ≤ t); Theorem 1.8, Corollary 1.9, Theorem 1.10, p. 7 (`line 309–362`); Lemmas 4.2–4.3. As cited.
- NS (arXiv:1005.4084v3): Definition 4.1, p. 11 (`NS line 523–526`); the spectral gap as 1 minus the second largest eigenvalue, Definition 4.3 and Λ = 1/√σ for Hilbert space, p. 12 (`line 562–581`). As cited.
- KT (arXiv:1308.4493v2): Definition 1.1, p. 1 (`KT line 32–42`, with the standing assumptions of line 19–31 that the README repeats); Theorem 1.3, p. 3 (`line 113–133`). As cited; the arXiv record's comment reads "to appear in Graphs and Combinatorics".
- OAI26lib, at commit 25d68c0: `SAM/Port.lean` Expands (constant 100, a definition); `SAM/Gossip.lean` gossip_fixed, variance_gossip; `SAM/Mix.lean` Mild (1,000,000), rate 1 − 1/2,000,000, mild_decay, shrink, cost; `SAM/Walk.lean` Wind.drop, Wind.compare, Wind.range_drop, Wind.range_gap; `SAM/Decouple.lean` decouple; `SAM/Price.lean` variance_pair, gap_shift (6 and 4); `SAM/Hinge.lean` residual, hinge, mild; `SAM/Power.lean` Wind.discount (4,000,000, 32,000,000, twelve times F); `XTR/Current/Fall.lean` fall, unfold_trail, lag; `XTR/Current/Power.lean` power_law (100, and 50 in its proof). Every declaration the README names exists and states the special form the README describes. No locator was flagged by the author as unverified.

**Adversarial pass** (values computed for this review; "L" and "R" are the two sides).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a),(b) definitions; `poincareConstKernel`, `twoMapPoincareConstKernel` | Π(x, y) = π(y); identity on 2 states; swap S on 2 states; V empty; X empty; X a point | Π: E = Var, γ = 1. I: E = 0, Var = d²/2 > 0, γ = ∞; X a point: γ = 0. S: Var = d²/2, E = d², γ_2 = 1/2; f = (a, b), g = (b, a): L = d²/2, R = 0, γ⁺ = ∞. V or X empty: empty sums or no maps, infimum 0 | true; wrong model (factor 1/2 on the energy only) gives 2 at Π, excluded by the Check | none |
| 1.1 Check, transpositions | n = 3, f = (0, 0, 1) | P(x, y) = 1/3 off the diagonal; Var = 4/9; E = (1/3)(1/3)(4) = 4/9; ratio (n − 1)/2 = 1 | true | none |
| 1.1(c)(iii) KT | both sides × Σ m | π(x)π(y)·Σm = m(x)m(y)/Σm; π(x)Q(x, y)·Σm = m(x, y): KT's C = γ_2 | true | none |
| 1.1(c)(iv) NS; 1.2 Check | σ ≤ 0; 0 < σ ≤ 2; σ > 2 | sup over all ergodic chains = ∞; sup 1/gap = 1/σ at the two-state chain p + q = σ; empty family: 0 on both sides | true | none |
| 1.1(d) γ⁺ = 0 or ≥ 1 | f ≡ a, g ≡ b | L = K(a, b) = R | true | none |
| 1.2(a) `poincareConst_real_eq_inv_spectralGap` | one state; two states, off-diagonal a; gap 0 (identity) | one state: γ_2 = 0, gap = 0 (junk), 1/0 = ∞: fails, and `[Nontrivial V]` is in the signature. Two states: Dirichlet form a d²/2, Var_π = d²/4, gap 2a, γ_2 = 1/(2a). Identity: gap 0, γ_2 = ∞ = (ofReal 0)⁻¹ | true with the hypothesis | none |
| 1.2(b) `poincareConst_innerProductSpace_eq_real` | H = 0; H = ℝ²; Q = 0 | H = 0: γ(H) = 0 ≠ γ(ℝ) in general, `[Nontrivial H]` present; coordinates: ‖f x − f y‖² = Σ_i (f_i x − f_i y)²; Q = 0: same infimum on both sides | true (C02) | none |
| 1.2(c) adjoint; Check on the 6-cycle | indicator of a state; f(x) = x | walk: (1/6)(1/2 + 1/2) = 1/6; symmetrisation: 1/6. f(x) = x: (1/6)(1/2)(5·1 + 25) = 5/2 for both | true | none |
| 1.2(d′) `twoMapPoincareConst_eq_inv_one_sub` | one state; two states with a ∈ (0, 1]; K₅ | one state: λ = sSup{0} = 0, γ⁺ = 1 (two constant maps). Two states: λ = \|1 − 2a\|, γ⁺ = 1/(1 − \|1 − 2a\|), equal to γ_2 = 1/(2a) for a ≤ 1/2, ∞ at a = 1. K₅: λ = 1/4, γ⁺ = 4/3, γ_2 = 1/(1 + 1/4) = 4/5. Decomposition: L = (f̄ − ḡ)² + (s² + t²)/n, R = (f̄ − ḡ)² + (s² + t² − 2⟨f′, A g′⟩)/n; worst case s = t gives γ(1 − λ) ≥ 1 | true | none |
| 1.3(a)–(c) | lazy swap; Q = S, Q′ = Π off the diagonal; 4-cycle, D = 5 | (I + S)/2 = Π, γ_2 = 2·(1/2) = 1. γ⁺(S) = ∞ against (1/2)γ⁺(Π) = 1/2: the off-diagonal bound fails for γ⁺, as the README says. m = 2, r = 1: 2/5 ≥ 1/4; in general m/(md + r) ≥ m/((m + 1)d) ≥ 1/(2d) | true | none |
| 2.4 (CN), (b), (d); `IsCNMidpoint`, `frechetVariance` | ℝ; ℓ^∞ plane; star with k legs; three points at distance 1 | ℓ^∞ at a = (0,0), b = (2,0), z = (1,1): L = 1, R = 0, fails. z = a: d(a, m)² ≤ d²/4; z = m′: d(m′, m)² ≤ 0. Star: G(r) = 1 + r² + (2(k − 2)/k) r, V* = 1, Var = 4(k − 1)/k (8/3 at k = 3). Three points: Var = V* = 2/3, so 2V* ≤ Var fails without (CN). Iteration: c ↦ (1 + c)/2, e ↦ 2e + ε give 1 − 2^(−k), (2^k − 1)ε | true; the wrong model "infimum over z ∈ f(V)" gives 1/2 instead of 1/4 at f = (0, 1), excluded by the Check | none |
| 2.5(a),(b) | V = {1,…,4}, f = (0,0,0,4), σ = (1 2 3 4); V = {1, 2} | f^σ = (0,0,2,2); Var(f) = 6, E = 8, Var(f^σ) = 2 = 6 − 4. Two points: 1/2, 1, 0 | true (equalities in ℝ) | none |
| 2.6(b) `expect_pairEnergy_run_le` | transpositions on 3 points, f = (0,0,1); swap on two states (K = 1/2); K < 1/2 | Var after each transposition: 4/9, 1/9, 1/9; mean 2/9 = (1 − 1/2)(4/9). Swap: factor 0, one round gives a constant map. K < 1/2: E ≤ 2 Var ≤ 2K E forces E = 0 = Var, so a negative base multiplies 0. V*: V*(g^σ) averaged ≤ V* − Var/(4K) ≤ (1 − 1/(2K))V* by 2V* ≤ Var | true | none |
| 2.7(a)–(d) | two states, swap, φ = y², f = (0,1); ℤ/3, ρ(x) = x + 1, f = (0,0,1) | swap: φ(f_1) = 1/4; lazy side 1/2; non-lazy side 0 at the second state (fails without laziness). ℤ/3: φ(f_1(1)) = 1/4, L-side 1/2, transposed kernel 0 (pins the direction of P_μ) | true | none |
| 3.8(a)–(d) | routing Π on a connected d-regular graph; cycles n = 3,…,8; K = 100 in (d) | load ≤ (1/n²)·n²·(n − 1), Q ≥ 1/(nd): B = (n − 1)nd; γ_2(cycle) = 2/3, 1, 1.447, 2, 2.656, 3.414 against 12, 24, 40, 60, 84, 112. (d): (12K + 2)(2a + 2b) + 8K D ≤ (24K + 4)(2a + b + D) = (96K + 16)E(M; F); 9,616 at K = 100 | true | none |
| 3.9(a) | Q with rows (0,1,0), (0,0,1), (0,0,1), π = (1/2, 1/10, 2/5), f = (0,0,1) | E(Q) = 1/10, E(Q²) = 3/5 > 4/10: stationarity is needed, and assumed | true | none |
| 3.9(c)(i),(ii) the two `…_le_sixteen` theorems | swap; ℤ/3 rotation; n = 1 in (iv) | exp(−3/2) = 0.2231 < 1/4. Swap: Lⁿ = Π, γ = 1; S_k: k/(k − 1), ∞ at k = 1 (k ≥ 8K = 4 excludes it). ℤ/3: K = 2/3; L²: eigenvalue (1 − 3/2)/4 = −1/8, γ = 8/9; S_6: (1/6)Σ_(s<6) cos(sπ/3)/2^s = 21/128, γ = 128/107 | true | none |
| 3.10(a)–(c); `exists_twoMapPoincareConst_average_le_of_catZero` | X a point; t = 1; γ⁺(A) = ∞ | X a point: 0 ≤ c₀. t = 1: the average is A, and the bound reads γ⁺(A) ≤ c₀ max{1, γ⁺(A)}. ∞ on the right when γ⁺(A) = ∞. The average starts at s = 1 (MNB), not s = 0 (MN14): the Lean statement uses `Icc 1 t`, and 4.12(b) converts | as the sources state (T2) | none |
| 4.11(b) `twoMapPoincareConstKernel_zigZag_le` | K ≡ 0; V empty; K₅ ⓩ K₄; three-step route | K ≡ 0 or V empty: 0 ≤ 0, so 0·∞ never decides. K₅ ⓩ K₄: 9/(8 − √10) = 1.860 ≤ (4/3)(9/4) = 3. Route: (B̃ÃB̃)((v,a),(w,b)) = Σ_c B(a,c)[R(v,c) = (w,c′)]B(c′,b); T_1 ≤ γ⁺(S)T_2 ≤ γ⁺(S)²E⁺ recomputed | true | none |
| 4.11(c) and its Checks | path on 3 vertices with d_2 = 1; path on 4 vertices with the three-port S; complete graph with loops | exact: E⁺(B̃) = (16/9)/6 = 8/27, E⁺(Ã) = (1/3)/6 = 1/18, E⁺(B̃ÃB̃) = (25/3)/6 = 25/18; 19/18 < 25/18 < 95/54. Numerical (Jacobi iteration on the 8 × 8 matrices): γ_R = 3.41421, γ_S = 1.5, λ(Z) = 0.772393, γ_Z = 4.39353, λ(ⓑ) = 0.962324, γ⁺(ⓑ) = 26.5419 > 6γ_Z = 26.3612, < 43.9353; λ(ⓡ) = 0.961940, γ⁺(ⓡ) = 26.2741 ≤ 52.7223. Weights: 2α + β = 1 gives 4γ + 1 and 8γ + 2; 8γ + 2 ≤ 6γ² iff γ ≥ (2 + √7)/3. Grid of hundredths: `zigZagBound`(a, b) ≤ 1 − (1 − a)(1 − b)² at all 10,201 points | true | none |
| 4.12(a),(b) `twoMapPoincareConstKernel_iterate_le` | d = t = 2; t = 1; ε = 1 | row sums of `cesaroCount (d²) M t`: t·d^(2(t−1)) (8 at d = t = 2); `completionCount D d′ M` has row sums (D / d′)d′ + D % d′ = D; F_0 = d • adjCount G₀ is C_(d²)(G₀) (m = d, r = 0). (2Cγ²)^(1/ε) ≥ 2. Induction: 2·C·max{1, 2Cγ²/t^ε}·γ² = 2Cγ². (b): t/(t − 1) ≤ 2 and 1/(t − 1) ≤ 2/t give 4c₀. t = 1: 𝒜_1 = I, γ⁺ = ∞ | true | none |

**The roadmap agrees with itself.** The Checks of 1.1, 1.2, 1.3, 2.6 and 3.9 on the swap give the same values (1/2, ∞, 1, k/(k − 1)); the two-state Check of 1.2 agrees with (a) and (d′); the 4.11 Checks agree with 1.2(d′) and with ExpanderConstructions §3.1 (λ(K₅ ⓩ K₄) = (1 + √10)/9 there).

**Duplication audit.** Searched the pinned Mathlib and Tau Ceti and every roadmap on main and at the open heads for the objects (nonlinear spectral gap, metric Markov cotype, barycentric spaces, the Fréchet variance of a finite family, midpoint averaging, edge completion, the derandomized square, the balanced replacement product) and for the 28 names: none is stated elsewhere. The one library neighbour is `ProbabilityTheory.Kernel.lazyKernel` (C01). `zeroSumSpectralRadius` has the body of `TauCeti.secondEigenvalue` with a general matrix; it is needed to state 1.2(d′) for a symmetric stochastic matrix that is no `normAdj`, and the README says how the two agree. No open pull request changes this roadmap, drops an id it cites, or adds the same id.

Overlap check: read ExpanderConstructions, ComparisonOfMarkovChains, MarkovChainMixing, ExpanderWalksAndCodes, ExpanderCodes; nothing shared (rotation maps, λ, the zig-zag and replacement products: ExpanderConstructions; flows and edge loads: ComparisonOfMarkovChains; the Dirichlet form, the spectral gap and the lazy kernel: MarkovChainMixing; all cited here. ExpanderWalksAndCodes and ExpanderCodes treat walks and codes on scalar expanders only).

**Supplier-order audit.** Dependency check: `depcheck: 110 roadmaps, 501 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. All five suppliers are on main. HarmonicMapsDictionary and ExpanderGraphs are named in the Scope only; the consumers of "Downstream consumers" are not suppliers.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ExpanderConstructions §1.1 | yes | yes | `normAdj` symmetric, doubly stochastic for nonempty ports |
| 1.1 | MarkovChainMixing §2.4 | yes | yes | the spectral gap, for (c)(iv) |
| 1.2 | MarkovChainMixing §2.1 | yes | yes | the transition matrix; the singleton forms of stationarity and reversibility stand there as a remark citing MarkovChainsAndRenewal 3.1 |
| 1.2 | MarkovChainMixing §2.4 | yes | yes | Dirichlet form with 1/2, gap as an infimum with junk value 0, third item (eigenvalue), 6-cycle Check (γ = 1/4) |
| 1.2 | ExpanderConstructions §§1.1 and 1.2 | yes | yes | ‖M x‖ ≤ λ‖x‖ on sum-zero vectors and attainment; λ(K₅) = 1/4 |
| 1.3 | MarkovChainMixing §2.4 | yes | yes | its last item (comparison with max_x π/π′), named for comparison |
| 1.3 | CATZeroSpaces §6.1 | yes | yes | L² products of CAT(0) spaces |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | complete pseudometric spaces, (ii) ⇒ (i) and its first step |
| 2.4 | CATZeroSpaces §3.2 | yes | yes | variance inequality; existence for c > 0 on a complete nonempty convex set |
| 2.4 | CATZeroSpaces §3.4 | yes | yes | first statement, with the open sets measurable |
| 3.8 | ComparisonOfMarkovChains §§1.1 and 1.2 | yes | yes | `IsPathFlow`, `edgeLoad` with multiplicities; no reversibility assumed |
| 3.10 | CATZeroSpaces §§3.2 and 3.4 | yes | yes | variance inequality; the Lipschitz bound for minimisers of finite weighted sums, applied to the weights of a coupling |
| 4.11 | ExpanderConstructions §§1.1, 3.1 and 3.2 | yes | yes | B̃ÃB̃; replacement on `Option Q` with (Ã + D·B̃)/(D + 1); the labellings of Kₙ |
| 4.12 | ExpanderConstructions §§1.1 and 3.1 | yes | yes | realisation of count matrices; the zig-zag product has degree \|Q\|² |

**Completeness.** Every section has its hypotheses, a locator or a complete route, a `*Needs:*` line and a status; every layer ends with Examples and Dependencies. Every Check recomputed above is true and each separates a wrong variant (normalisation, laziness, direction of P_μ, infimum over the image, stationarity, d_2 ≥ 2, the constant 6). The organisation is the roadmap's own: constants, CN targets, comparison and powers, products; the order is forced by the needs (2.6 needs 2.5 needs 2.4; 3.9 needs 2.6–2.7; 4.12 needs 3.10 and 4.11). No LaTeX delimiters, no machine path, no pull-request number in the README or the Lean file.

**Downstream use.**

- Downstream use: contraction under random midpoint rounds (2.6(b), named by the filed text and by the consumers), 6 clauses: CN midpoint map → 2.4 `IsCNMidpoint`; μ a probability on Sym(V) → Mathlib `Equiv.Perm` with `hμ0`, `hμ1`; P_μ → Conventions `permKernel`, Mathlib `Equiv.Perm.permMatrix`; Poincaré hypothesis with real K > 0 → Conventions `pairEnergy`, `kernelEnergy`; run and 𝔼 → Conventions `run`, `runExpect`; Fréchet variance → 2.4(d) `frechetVariance`. Stated in Lean; elaborates.
- Downstream use: γ_2 ≤ 16 for Lⁿ, n ≥ 3K, and for S_k, k ≥ 8K (3.9(c)), 5 clauses: the three hypotheses above; L_μ → Conventions `lazyKernel`; S_k → Conventions `cesaro`; γ_2 → 1.1(a) `poincareConst`; the integers n, k → natural numbers with `3 * K ≤ n`, `8 * K ≤ k`. Stated in Lean; elaborates.
- Downstream use: zig-zag sub-multiplicativity (4.11(b)), 5 clauses: involutive rotation maps → ExpanderConstructions §1.1, `Function.Involutive`; ports of R are the vertices of S → the types `V × P`, `P × Q`; R ⓩ S → `TauCeti.zigZag`; kernel K symmetric and ≥ 0 → 1.1(d); γ⁺ of a multigraph → `twoMapPoincareConstKernel (TauCeti.normAdj ·) (uniform ·)`. Stated in Lean; elaborates with `[Nonempty P]`, `[Nonempty Q]`, which the README states as d_1, d_2 ≥ 1.

**Copyright and reuse.** Wording: 24 passages put beside the sources (the definitions and theorems of the sample above, the remark of 2.4 on the two-point definition, the Relation paragraph of 3.10, the routes of 4.11(a),(b) and 4.12(a), and five docstrings of `Suggested.lean`); what is shared is formulas and lists of hypotheses that can be written one way. Arrangement: MN14 has nine sections (introduction; preliminaries with the path bound and edge completion; cotype implies calculus; the iteration; heat semigroup; uniformly convex spaces; base graph; graph products; counterexamples). The roadmap's Layer 1 draws on its §§1 and 2.3, Layer 2 on none of it, Layer 3 on §§2.1 and 3, Layer 4 on §8 and then §4: no run of layers maps onto a run of its sections. Reuse: no table, figure or list is taken over; no declaration of `Suggested.lean` shares a name or a statement with the collection's files.

Source independence: 24 passages compared with 5 sources, none shared; largest share MN14, 26 of 57 locators; contents compared with MN14: independent.

Research link: Headlines 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps behind super-expanders; 3.10 and 4.12 state their spectral calculus and iteration (Mendel and Naor, 2013 and 2014); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM Mix and Power, read). Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), journal reference read on the arXiv record. No cited author matches the author of the package.

Filed text: 12 sections compared; departures: none. Notes on the comparison, against the filed text (board issue 41528): §2 files "at least two states" at the head of the section and the README keeps it on (a), the one item whose statement fails on one state (γ_2 = 0 against 1/0 = ∞), the items (b)–(d) holding there as filed; §2(d) is kept and (d′) is added beside it; §4(d) "a barycentre" is stated precisely (a minimiser, a Fréchet barycentre when the open sets are measurable); §10 carries its status T2 and §12 "T1, relative to §10"; the file-and-line locators of the collection are carried as file and declaration names, each checked; the filed floating-point Checks (the tripod, the random chains, the random rotation maps) are carried as exact or named computations, which the package's own report lists; the end goal of "Why it matters for the library" opens the Summary. Citations of other roadmaps are as filed, with CATZeroSpaces §3.2 and MarkovChainMixing §2.1 added.

## Not verifiable

- The READMEs of SamplingFromExpandingNets, its Part II, ExtractionOfGaussianFlags and its Part III are not in this checkout (each lives on its own board branch), so the sentences of "Downstream consumers" about what they compare were not checked. They are consumers, not suppliers, and no statement here depends on them.
- The proofs behind 3.10 (MN14 §3; MNB §§3–4) were not re-derived: the section is T2 by the filed text, and only the statements and the named steps were checked at their locators.
- The numbering of the journal versions of MN14, MNB and NS was not compared with the arXiv versions the README cites; the README cites the arXiv versions by their own numbers, which is what was read.
- The LICENSE file of the collection's repository was not read in this review.

## Source issues

- **Error** in MN14 at Lemma 8.6, (267), and Corollary 8.7, p. 67: the source says the zig-zag energy is at most 2·3^(p−1) times the balanced-replacement energy, hence γ₊(ⓑ) ≤ 2·3^(p−1)·γ₊(ⓩ); it should be a larger constant (10 for p = 2, by the route of 4.11(c)): for p = 2 the energies 25/18 > 6·19/108 and the constants 26.54 > 6·4.394 of the 4.11 Checks contradict it; affects a stated result.
- **Error** in MN14 at Lemma 8.3, (263), p. 65: the source says the zig-zag energy is at most 3^(p−1)(d₂ + 1) times the replacement energy for all d₂ ∈ ℕ; it should assume d₂ ≥ 2: at p = 2, d₂ = 1 the first Check of 4.11 gives 25/18 > 6·19/108; affects a stated result.

## For the human reviewers

- Licence: the manifest classes the openai/math repository (commit 25d68c0) as an author page under Apache-2.0; the README cites declaration names and copies no code. The repository's LICENSE file was not read in this review.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f964ac8ef8c658823b9d3b434a72f3ef15338b4a", "job": "REV-PKG-MetricPoincareInequalities", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
