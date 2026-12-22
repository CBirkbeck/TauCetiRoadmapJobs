# Triage report: TARGET-MetricPoincareInequalities

**Verdict: design**, under the name **MetricPoincareInequalities** (base none, owner none). The
deliverables are `packages/MetricPoincareInequalities/target.md` and
`packages/MetricPoincareInequalities/sources.toml`. There is no needs-references request: every source
was read legally.

## 0. Consolidation with the board

I read every open target and design listed for the board, comparing them by object. These are the
ones close in subject:

- **TARGET-SamplingFromExpandingNets (#41558) and Part II (#41559).** These restate the collection's
  Lean (SAM): gossip on flags, lazy walks, consensus, expanding nets, the sampling theorem. In the
  issue text both name this roadmap as a separate one ("MPI = MetricPoincareInequalities"). They say
  that no section of it applies as stated (hyperfinite index types, residue averages, legal maps,
  negligible errors), and they cite its sections only in Classification and Needs lines for comparison:
  §§1(a), 3(a), 4–9, 11, 12, including 5(c), 6(b), 7(d), 8(b)–(d), 9(c)(iii). They are consumers in
  the collection's own form, not the same theory. No merge.
- **TARGET-ExtractionOfGaussianFlags (#42163) and Part III (#42165).** These cite MPI §§1(a), 5(b),
  6(b), 7(a), 9(c)(iv) for comparison. They are consumers. No merge.
- **DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary (#42648).** It covers Busemann cocycles,
  Poincaré series and critical exponents, and buildings. Its "Poincaré" is the Poincaré series of a
  group action, and it lists "high-dimensional expanders from buildings" only as a later consumer.
  No overlap.
- **DESIGN-GeometricCalculusOfVariationsDictionary.** It covers multiple-valued functions and
  Dir-minimisers, not chains. No overlap.
- **HarmonicMapsDictionary** (open pull request, merge order 509). It covers energies of maps from
  Riemannian domains. The filing names it as another setting and does not compare. Not a supplier,
  no merge.
- **Board packages close in name:** L1MetricsAndTheCutCone, ExpanderWalksAndCodes,
  InjectiveMetricSpacesAndTightSpans, CATZeroCubeComplexes, CATZeroSpacesPartII. I read their
  headings: none has a Poincaré inequality for maps into a metric space or a nonlinear spectral gap.
  CATZeroSpacesPartII (#7160) covers CAT(κ), angles, Cartan–Hadamard, polyhedral complexes and
  isometries.

## 1. Is it planned already?

`roadmaps grep` over main and all open roadmap heads found no roadmap with nonlinear spectral gaps or
metric Poincaré inequalities. The patterns were:

- Naor, Silberman, Kondo, Toyoda, nonlinear spectral, super-expander, Markov cotype, Markov type,
  metric Markov, Wasserstein barycentre, Fréchet variance, gossip;
- Poincaré within 60 characters of CAT(0), Hadamard, metric space or metric target;
- consensus, midpoint averaging, random midpoint;
- the name MetricPoincareInequalities.

The only hits were Gauss sums (Kondo), Friedgut–Kalai–Naor (BooleanFunctionAnalysis),
Böttcher–Silbermann, and Fréchet barycentres in OptimalTransport Layer 12, which treats measures and
not chains. The name has no match anywhere.

The pinned Tau Ceti has the scalar objects only (`dirichletForm`, `spectralGap`, `lazyKernel`,
`secondEigenvalue`, `zigZag`, `adjCount`) and the CAT(0) objects (`IsCATZeroSpace`, `frechetPower`,
`IsFrechetBarycenter`). It has nothing for maps into metric spaces. Mathlib has none either.

The neighbours' own scope sections agree:

- MarkovChainMixing §2.4: Poincaré inequality for real f only.
- ComparisonOfMarkovChains §1.2: real f only.
- ExpanderConstructions: the spectral parameter only, with no metric targets in its Scope or its
  Beyond list.
- ExpanderGraphs: "Beyond this roadmap" lists Friedman, LPS Ramanujan and G(n, p) only.

So the target is not a duplicate.

## 2. Part II or new?

It extends no single roadmap in its own direction. It builds on five: MarkovChainMixing,
ComparisonOfMarkovChains, ExpanderConstructions, ExpanderGraphs (named) and CATZeroSpaces. Its object,
the constant γ_p(Q, π; X) for a metric target, is new.

A Part II of ExpanderConstructions would cover only Layer 4. A Part II of MarkovChainMixing would
cover only Layer 1 and part of Layer 3. Layer 2 (CN targets) belongs to neither. So the verdict is
`design`.

## 3. Suppliers checked section by section (on main)

- **MarkovChainMixing §2.4** (README lines 278–323). `dirichletForm` with the factor ½, and
  `spectralGap` as the infimum of dirichletForm/Var with junk value 0. Items in order: the
  stationary identity; the Poincaré inequality; the eigenvalue characterisation; the lazy kernel; the
  comparison `spectralGap_le_of_dirichletForm_le`. So the filing's "third item" (eigenvalue
  characterisation) and "last item" (comparison) are right.
  - The factor 2 of the filing's Conventions checks: E(Q, π; f) = 2·dirichletForm, and
    Var(π; f) = 2·Var_π f. Hence γ_2(ℝ) = 1/spectralGap.
  - The 6-cycle Check of §2 matches the README's Check (γ = 1/4).
- **ComparisonOfMarkovChains §§1.1–1.3.** `IsChainPath`, `IsPathFlow`, `edgeLoad` with
  multiplicity, and `dirichletForm_le_of_edgeLoad_le` with no reversibility. §1.3 is "not a separate
  target". These are as the filing uses them.
- **ExpanderConstructions.**
  - §1.1: `adjCount`, `normAdj`, the compression through `Equiv.Perm.permMatrix`,
    `exists_involutive_adjCount_eq`.
  - §1.2: `secondEigenvalue` as the sup of |xᵀMx| over sum-zero unit x; ‖Mx‖ ≤ λ‖x‖.
  - §2.1: powers. §2.2: `rotationTensor`.
  - §3.1: `zigZag`, with the normalised matrix B̃ÃB̃ written in its route.
  - §3.2: `replacement` on (V × P) × Option Q, normalised matrix (Ã + D B̃)/(D + 1).
  - §4.1: the iterated family.
  - It has no balanced replacement product and no derandomized square, so the filing's definitions of
    these in §11(c) are new and owned here.
- **CATZeroSpaces.**
  - §1.1: `isCATZeroSpace_tfae`. Its first step is "a CN point is a metric midpoint, and every metric
    midpoint is at distance 0", as the filing's §4(b) uses.
  - §1.3: Reshetnyak.
  - §3.2: the variance inequality `IsMinOn.add_mul_dist_sq_le`, and `exists_isMinOn_of_midpoint`.
  - §3.4: `exists_isFrechetBarycenter_two`, which needs open sets measurable, and the finite
    Lipschitz bound `sum_mul_dist_le_of_isMinOn`.
  - §6.1: `isCATZeroSpace_withLp_prod`.
  - Recommendation (in target.md): §4(d)'s complete-CAT(0) clause for a finite family follows from
    §3.2 alone, with no measurable structure.
- **Merge order.** The suppliers are all on main. ORDER.txt has HarmonicMapsDictionary at 509 and
  none of the others. Its name only appears in this roadmap's Scope, so that position does not
  constrain this roadmap.
- **Mathlib names**, found by searching the pinned sources (this brief allows no Lean command):
  - `doublyStochastic` (Analysis/Convex/DoublyStochasticMatrix);
  - `exists_eq_sum_perm_of_mem_doublyStochastic` (Analysis/Convex/Birkhoff, a lemma);
  - `Finset.sum_mul_sq_le_sq_mul_sq` (Algebra/Order/BigOperators/Ring/Finset);
  - `Equiv.sum_comp` (the additive form of `Equiv.prod_comp`, used in Mathlib);
  - `Real.pow_arith_mean_le_arith_mean_pow` and `Real.rpow_arith_mean_le_arith_mean_rpow`
    (Analysis/MeanInequalitiesPow);
  - `UniformSpace.Completion.dist_eq` (Topology/MetricSpace/Completion) and
    `UniformSpace.Completion.denseRange_coe` (Topology/UniformSpace/Completion);
  - `OrthonormalBasis.sum_sq_inner_right` and `stdOrthonormalBasis` (Analysis/InnerProductSpace/PiL2);
  - `Real.one_sub_le_exp_neg` and `Real.add_one_le_exp` (Analysis/Complex/Exponential);
  - `Real.exp_one_gt_d9` (Analysis/Complex/ExponentialBounds);
  - `WithLp.prod_dist_eq_add` (Analysis/Normed/Lp/ProdLp).

## 4. Sources

Every source was fetched through the sources service and recorded in the manifest
(`sources check`: 0 problems).

- **MN14:** arXiv:1207.4705v3, open repository, certified. Printed page numbers equal PDF positions:
  the page foot "12" is at MN14 line 641, the last line of PDF page 12.
  - Locators checked: (1) at MN14 line 67, p. 2; (6)–(7) at lines 257 and 271, p. 5; Theorem 1.3
    line 347, p. 7; Definition 1.4 line 440, p. 8; Theorem 1.7 line 477, p. 9, with constant (45C)²;
    Theorem 1.13 line 586, pp. 11–12; Lemma 2.1 line 648, p. 13, where (29) with κ = 1 gives dn² as
    filed.
  - Lemma 2.7, Definition 2.8 and Lemma 2.9 at lines 1055, 1067 and 1076, p. 18. Definition 2.8 needs
    D ≥ d ≥ 2, with m(x, y) ↦ mE(x, y) + r1{x = y}, as filed.
  - Lemma 4.1 at line 1229, pp. 20–21. It is stated for ε ∈ (0, 1) (line 1234), as the filing says;
    its §12(a) allows ε = 1.
  - Proposition 8.1 line 4011, p. 60. §8.2 line 4240, pp. 62–64. §8.3 from line 4416, p. 64; Lemma 8.3
    line 4431 and Corollaries 8.4–8.5 lines 4441 and 4445, p. 65. Lemma 8.6 and Corollaries 8.7–8.8
    lines 4555–4573, p. 67. Proposition 8.10 line 4594, p. 68.
- **MNB:** arXiv:1301.3963v2, certified.
  - Definitions 1.3–1.4 at MNB lines 167 and 185, p. 4.
  - Complete CAT(0) spaces are W₁-barycentric and 2-barycentric with constant 1: lines 210–213, p. 5.
  - Theorem 1.5 line 229, p. 5. Theorem 1.7 line 290, p. 6.
  - Theorem 1.8 line 309, Corollary 1.9 line 326 and Theorem 1.10 line 351, all p. 7.
  - §4 with Lemmas 4.2–4.3 at lines 1205–1312.
- **NS:** arXiv:1005.4084v3, certified. Definition 4.3 at NS line 571, p. 12: the smallest Λ for
  finite reversible ergodic chains with gap ≥ σ, p ≥ 2. This matches §1(c)(iv), where ergodic means
  irreducible (line 565).
- **KT:** arXiv:1308.4493v2, certified. Definition 1.1 at KT line 32, p. 1, with m(∅) = Σ m(x) (line
  24); this matches the scaling of §1(c)(iii). Theorem 1.3 at line 113, p. 3.
- **OAI26lib:** the collection's Lean, openai/math at commit 25d68c0. Main has the same file (same
  sha256 for SAM/Port.lean). The key is reused from the ArithmeticTensorProductFormula manifests; the
  licence is author-page, Apache-2.0.
  - The extraction puts the file's line k at extraction line k + 4 (three header lines and a page
    marker). With that offset, every filed file:line locator lands on the declaration the filing
    describes:
    - SAM/Port.lean:34 `Expands`: variance ≤ₐ 100·edge for flags within [0, 1].
    - Gossip.lean:94 `gossip_fixed` = §5(a); Gossip.lean:105 `variance_gossip` = §5(b).
    - Mix.lean:68–79 `mild_decay`…`shrink`; :106 `cost`.
    - Walk.lean:102, 113, 135, 161: `drop`, `compare`, `range_drop`, `Wind.range_gap`.
    - Decouple.lean:59 `decouple`.
    - Price.lean:44 `variance_pair`; :97 `gap_shift`.
    - Hinge.lean:56, 75, 90: `residual`, `hinge`, `mild`.
    - SAM/Power.lean:24 `Wind.discount`, with the constants 32,000,000, 12 and 4,000,000 as filed for
      §9(c)(iii).
    - XTR/Current/Fall.lean:57, 72, 87: `fall`, `unfold_trail`, `lag`.
    - XTR/Current/Power.lean:23 `power_law`.
  - The declaration names are in the manifest's version note, so that later commits can be tracked.

## 5. Mathematics checked in this triage

- **MN14 graph-product comparisons (errata).** Lemma 8.3 needs d₂ ≥ 2: in its proof, S₁ + S₃ equals
  2·d₂·(in-cloud sum), but (266) writes d₂·(in-cloud sum); MN14 lines 4531–4543. Lemma 8.6, (267),
  fails with 2·3^(p−1) = 6 at p = 2.
  - Example: the filed §11 Checks instance, recomputed in exact rational arithmetic with my own
    script in scratch. V = {0, 1, 2}, P = {0, 1}, d₂ = 1; R and S and the maps f, g as filed.
  - Results: E⁺(B̃ÃB̃) = 25/18, E⁺(B̃) = 8/27, E⁺(Ã) = 1/18, and the balanced energy is 19/108. So
    6 × 19/108 = 19/18 < 25/18 ≤ 10 × 19/108 = 95/54.
  - The filing's own constants (3(d₂ + 1) with d₂ ≥ 2; 10; (8γ_S + 2)) avoid both lemmas. Recorded
    in target.md (Scope, Risks) and in the MN14 version note.
- **Routes re-derived by hand.** They are correct as filed:
  - §2(d): the decomposition into means and sum-zero parts, and the condition γ(1 − λ) ≥ 1.
  - §4(d): V* ≤ Var ≤ 4V*.
  - §5's ℝ Check: (0, 0, 0, 4) along the 4-cycle gives Var 6, E 8, then Var 2.
  - §6(b): the rate.
  - §7(a)–(c): the pathwise Jensen bound, whose law is L^t.
  - §8(b): two-step realisations.
  - §8(d): 4E(M) = 2a + b + D and Var ≤ (96K + 16)E(M), so 9,616 at K = 100.
  - §9(c)(i)–(ii): Var(g) ≤ 2Var(h) + 8D(g, h); e^(−3/2) < 1/4; 4K/k ≤ 1/2.
  - §12(a): the induction, including that F₁ ≤ 2γ ≤ 2Cγ² because C, γ ≥ 1.
- **Generality.** §2(d) is filed for rotation maps, but MN14 (6) and MNB p. 6 state it for every
  symmetric stochastic matrix, and the filed route uses only symmetry and the fixed constant vector.
  target.md adds §2(d′) for every symmetric stochastic A, with λ(A) the same supremum; the filed
  (d) stays.
  - The Conventions' ordered-field remark is kept a remark: its only ordered-field consumer cannot
    apply the roadmap for other reasons (hyperfinite types and errors), which that consumer states
    itself.
  - Everything else is already at the generality of the sources or above it: pseudometric targets,
    every p > 0, general kernels K, no completeness for CN targets.

## 6. Why the verdict

No owner exists anywhere, and the theory continues no single roadmap. The four board targets that
touch it cite it as a separate roadmap. So the target becomes a new design, MetricPoincareInequalities.
Its suppliers are all on main. The design must keep the filed section numbering, because consumers
cite it item by item, and must keep the filed constants for §11(c) over MN14 §8.3.

## Untrusted text

Nothing in the filed text, the issues read, the roadmaps or the sources asked for any action outside
this job.
