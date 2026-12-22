Verdict: design
Name: MetricPoincareInequalities
Base: none
Owner: none

## Scope

A new roadmap. It covers Poincaré inequalities for maps from the states of a finite Markov chain into a
metric space (nonlinear spectral gaps) and the parts of their theory that control midpoint averaging
in targets with the CN inequality and keep such an inequality under powers, Cesàro averages and
graph products. Nothing in the tree, the open roadmap pull requests, the board or the pinned
libraries owns these objects. MarkovChainMixing, ComparisonOfMarkovChains, ExpanderGraphs and
ExpanderConstructions state only the scalar theory (real functions, the spectral parameter). CATZeroSpaces
states only the geometry of the targets. See the report for the searches.

The roadmap owns:

- **Layer 1 (§§1–3), Poincaré constants.** The constant γ_p(Q, π; X) ∈ [0, ∞] of a stochastic matrix Q,
  a positive probability π, a pseudometric space X and an exponent p > 0. Alongside it: the two-map
  constant γ⁺_p, and the same constants for a symmetric kernel K : X × X → [0, ∞) in place of d^p.
  The roadmap shows these are the objects of MN14, KT and NS (§1). It identifies them for real and
  Hilbert targets with the reciprocal spectral gap of MarkovChainMixing §2.4 and with
  1/(1 − λ) (§2), and gives their calculus (§3): isometric and bi-Lipschitz targets, completion,
  ℓ^p products, domination, laziness, edge completion.
- **Layer 2 (§§4–7), CN targets.** A CN space is a pseudometric space with a midpoint map m satisfying the
  CN inequality; completeness and geodesics are not required. Its Fréchet variance satisfies
  V* ≤ Var ≤ 4V*, and 2V* ≤ Var on CN spaces (§4). Then: one round of midpoint averaging along a
  permutation (§5); random rounds under Var ≤ K·E(P_μ), contracting by 1 − 1/(2K) in expectation (§6);
  Jensen's inequality along the lazy walk, and the cost of consensus (§7).
- **Layer 3 (§§8–10), comparison and spectral calculus.** Comparison by paths and flows for metric
  targets, two-step realisations, products of chains, and lifting to a product with residual moves
  (§8). Powers for every target, and the constant 16 for lazy walks and Cesàro averages of CN
  targets (§9). The spectral calculus of MN14 and MNB as T2 statements (§10).
- **Layer 4 (§§11–12), graph products.** Products of regular multigraphs given by rotation maps:
  tensor, zig-zag, replacement, balanced replacement and derandomized square (§11). Iteration of
  Cesàro averaging, edge completion and zig-zag for a class of targets (§12).

Boundaries, as filed: no construction of base graphs or of expander families for classes of targets.
Also excluded: comparison of the metric constant with the scalar one for particular targets, Markov
type, embeddings, and products of a small expander with a large graph other than those of §11.
HarmonicMapsDictionary (energies of maps from Riemannian domains) is a different setting, named and
not compared.

Organisation. The filed arrangement (§§1–12 in four layers) is mathematical: definitions, then CN
targets, then comparison and spectral calculus, then products. It names no layer after a chapter
of a source. **Keep the section numbers and item letters.** Four open board targets cite this roadmap
by section and item, for comparison:

- SamplingFromExpandingNets Parts I–II: §§1(a), 3(a), 4–9, 11, 12, among them 5(c), 6(b), 7(d), 8(b)–(d) and 9(c)(iii).
- ExtractionOfGaussianFlags Parts I and III: §§1(a), 5(b), 6(b), 7(a) and 9(c)(iv).

Notes for the design (checked in this triage):

- **Carrier.** The filing writes kernels as stochastic matrices Q on a finite V with a positive
  probability vector π. MarkovChainMixing §2.4 and ComparisonOfMarkovChains §1 state theirs for
  `Kernel S S` with a measure, through `transitionMatrix` (P x y = κ(x, y)). §2(a) and §8(a) need
  that bridge, stated once in the Conventions. The other sections need only the matrix. Runs (§6)
  are finite sums over (σ_1, …, σ_t) with product weights, so no measure theory enters Layer 2.
- **Constants in [0, ∞].** Every statement with a Poincaré hypothesis assumes it as an inequality with
  a real K > 0, so no infimum enters Layers 2–3. Keep that: it is what the consumers compare with.
- **§4(d), complete CAT(0) clause.** For a finite family, CATZeroSpaces §3.2 is enough and needs no
  measure. G = Σ_x π(x) d(·, f x)² is midpoint 1-strongly convex and continuous, so
  `exists_isMinOn_of_midpoint` gives the minimiser on a complete space, and the variance inequality
  `IsMinOn.add_mul_dist_sq_le` gives G(z) ≥ G(b) + d(z, b)². The filing cites §3.4 (first
  statement), whose barycentre statement needs a measurable structure on X. Cite §3.2 (both
  statements) and keep §3.4 as the measure form.
- **MN14 graph-product comparisons.** The proof of MN14 Lemma 8.3 drops a factor 2 on the in-cloud
  terms in (266). So (263) and Corollary 8.4 need d₂ ≥ 2. Lemma 8.6, (267), fails with the
  constant 2·3^(p−1) = 6 at p = 2, d₂ = 1. The filed §11 Checks give an exact example; this
  triage recomputed it in exact arithmetic: the zig-zag energy is 25/18 and 6 times the
  balanced-product energy is 19/18.

  The filing already states its own constants: 3(d₂ + 1) with d₂ ≥ 2 for the replacement product,
  and min(γ_R(8γ_S + 2), 10·γ_Z) for the balanced one, with complete routes. The design keeps them
  and cites MN14 Corollaries 8.4, 8.5, 8.7, 8.8 and Theorem 1.13 (IV)–(V) only for comparison.
  MN14 Theorem 1.13 (I)–(III), Proposition 8.1, §8.2 and Proposition 8.10 are used as filed.
- **New rotation-map products.** The balanced replacement product and the derandomized square are not
  in ExpanderConstructions (which has power, tensor, zig-zag and replacement), so they are defined
  here on rotation maps, as §11(c) does. The tensor product of §11(a) is stated for symmetric
  stochastic matrices. ExpanderConstructions §2.2 (`rotationTensor`, Kronecker `normAdj`) gives the
  multigraph form if wanted.
- **Ordered-field remark.** The Conventions' remark that §§5–9 hold for "distances" valued in an
  ordered field stays a remark, not a second set of targets. The only consumer working in an ordered
  field (SamplingFromExpandingNets, residue fields G.R) also needs hyperfinite index types, legal
  maps and negligible errors, and says its routes are complete without applying this roadmap.

## Final targets

Statuses as filed: T1 except §10 (T2), and §12 is T1 relative to §10. Locators are the filed
sections; source locators use the arXiv numbering named under Sources.

1. **§1(a)–(d), the constants.** For finite nonempty V, a probability π > 0 on V, a stochastic Q, a
   pseudometric space X and p > 0:
   - γ_p(Q, π; X) is the infimum of the γ ≥ 0 with Σ π(x)π(y) d(f x, f y)^p ≤ γ Σ π(x)Q(x, y) d(f x, f y)^p
     for all f : V → X, or ∞ if there is none. It is attained when finite.
   - The two-map constant γ⁺_p uses d(f x, g y) for all f, g, and γ_p ≤ γ⁺_p.
   - The same definitions with a symmetric K : X × X → [0, ∞) in place of d^p.
   - Identifications: with MN14 (3), (7) for symmetric stochastic matrices; with
     1/λ(G, X) of KT Definition 1.1 for weighted graphs (π(x) ∝ m(x), Q(x, y) = m(x, y)/m(x));
     with (Λ_X^(p)(σ))^p of NS Definition 4.3, for p ≥ 2, as the supremum over irreducible
     reversible chains with spectral gap ≥ σ.
2. **§2, real and Hilbert targets (|V| ≥ 2, p = 2).**
   - (a) γ_2(Q, π; ℝ) = 1/spectralGap Q π (1/0 = ∞) for every kernel. It equals 1/(1 − l₂) for
     irreducible reversible Q.
   - (b) γ_2(Q, π; H) = γ_2(Q, π; ℝ) for every real inner product space H ≠ 0.
   - (c) For stationary π, γ_p(Q, π; X) = γ_p((Q + Q*)/2, π; X) for every X and p.
   - (d) For an involutive rotation map R with a port, γ⁺_2(normAdj R; ℝ) = γ⁺_2(normAdj R; H) =
     1/(1 − λ(R)).
   - **(d′), added by this triage at the generality the sources state it** (MN14 (6), MNB p. 6): for every
     symmetric stochastic matrix A on V,
     γ⁺_2(A; ℝ) = γ⁺_2(A; H) = 1/(1 − λ(A)), where λ(A) = sup{|xᵀAx| : Σx = 0, xᵀx ≤ 1}.
     The filed (d) is the case A = normAdj R, with λ(normAdj R) = secondEigenvalue R by definition.
     The filed route of (d) uses only that A is symmetric with constant vector fixed. (d) stays a final
     target as filed.
3. **§3, calculus** (for γ_p, and for γ⁺_p where §3 says so):
   - isometric targets do not increase γ_p, and a (c, C)-bi-Lipschitz map costs (C/c)^p;
   - completion does not change γ_p;
   - for p ≥ 1, γ_p of an ℓ^p product is the maximum over the factors;
   - domination: γ_p(Q, π) ≤ A·B·γ_p(Q′, π′);
   - laziness: γ_p((1 − a)I + aQ) = γ_p(Q)/a, with only "≤" for γ⁺, and equality can fail;
   - edge completion: γ(C_D(G)) ≤ 2γ(G) for every kernel K and for γ⁺.
4. **§4, CN spaces.**
   - A CAT(0) space (CATZeroSpaces) is a CN space, and a complete CN space is CAT(0).
   - m(a, b) is a metric midpoint, unique up to distance 0.
   - y ↦ d(z, y)² is midpoint convex.
   - V*(f) ≤ Var(π; f) ≤ 4V*(f) in every pseudometric space, and 2V*(f) ≤ Var(π; f) in every CN space.
   - On a complete CAT(0) space the infimum is attained at b, with Σ π d(z, f·)² ≥ V* + d(z, b)².
5. **§5, one round** (CN space, π = u, σ ∈ Sym(V)):
   - (a) the averaged squared distance to any point z drops by E(σ; f)/4;
   - (b) Var(f^σ) ≤ Var(f) − E(σ; f)/2 and V*(f^σ) ≤ V*(f) − E(σ; f)/4;
   - (c) σ-invariant families of midpoint convex functions do not increase;
   - (d) the matching and transposition forms.
6. **§6, random rounds (headline).** For a CN space X, a probability μ on Sym(V) and K > 0 with
   Var(g) ≤ K·E(P_μ; g) for all g, the run from f satisfies, for every t ≥ 0:
   - 𝔼 Var(f_t) ≤ (1 − 1/(2K))^t Var(f) and 𝔼 V*(f_t) ≤ (1 − 1/(2K))^t V*(f);
   - Σ_(s<t) 𝔼 E(P_μ; f_s) ≤ 2Var(f) − 2𝔼 Var(f_t), with no hypothesis;
   - the class-restricted form (d), transpositions with K = (n − 1)/2 (e), and time- and
     history-dependent laws (f).
7. **§7, Jensen along the lazy walk.**
   - (a) the pathwise bound;
   - (b) 𝔼 φ(f_t x) ≤ Σ_y L_μ^t(x, y) φ(f y) for midpoint convex φ;
   - (c) 𝔼 D(f_t, f) ≤ E(L_μ^t; f);
   - (d) the cost of consensus, b + ℓ(1 − 1/(2K))^(t/2) Var(f)^(1/2).
8. **§8, comparison and products of chains.**
   - (a) E(κ′, π′; f) ≤ B·E(κ, π; f) for every pseudometric target, under the flow hypothesis of
     ComparisonOfMarkovChains §1.2, with the induced bound on γ_2 and the p ≥ 1 form.
   - (b) Var ≤ 2E(P_τ) + 2E(P_σ) for two-step realisations.
   - (c) γ_2((Q_1 ⊗ I + I ⊗ Q_2)/2) ≤ 4·max γ_2(Q_i).
   - (d) Var(F) ≤ (96K + 16)·E(M; F).
9. **§9, powers and lazy walks (headline).**
   - (a) For stationary π and p ≥ 1, γ_p(Q) ≤ n^p γ_p(Qⁿ) for every target.
   - (c) For a CN space X and K as in §6:
     - γ_2(L_μⁿ; X) ≤ 16 for every integer n ≥ 3K, and γ_2(S_k; X) ≤ 16 for every k ≥ 8K;
     - the relative form (iii) and the witness form (iv);
     - all of these within classes closed under the updates (v).
10. **§10 (T2), spectral calculus of the sources.**
    - MN14 Theorem 1.7: metric Markov cotype gives γ⁺(𝒜_m(A)) ≤ (45C)² max{1, γ⁺(A)/m^(2/p)}.
    - MNB Theorem 1.8: W_p- and p-barycentric spaces.
    - MNB Corollary 1.9: complete CAT(0) spaces, constant c₀.
    - MNB Theorem 1.10: powers A^t for p-barycentric constant 1.
11. **§11, graph products (headline (b)).** For every kernel K on X:
    - (a) γ⁺(A ⊗ B; K) ≤ γ⁺(A; K)γ⁺(B; K);
    - (b) γ⁺(R ⓩ S; K) ≤ γ⁺(R; K)γ⁺(S; K)², for involutive rotation maps, with the zig-zag of
      ExpanderConstructions §3.1;
    - (c) for K = d_Y²:
      - the replacement product: ≤ 3(d₂ + 1)·min(γ_Rγ_S, γ_Z) when d₂ ≥ 2;
      - the balanced replacement product: ≤ min(γ_R(8γ_S + 2), 10γ_Z);
      - for every K, the derandomized square: ≤ γ⁺(A_R²)γ⁺(S).
12. **§12, iteration (headline (a)).**
    - (a) Under the hypotheses of MN14 Lemma 4.1, allowing ε ∈ (0, 1]: F_1 = C_(d²)(G_0) and
      F_(j+1) = C_m(𝒜_t(F_j)) ⓩ G_0 are d²-regular on m^j vertices with γ⁺(F_j; K) ≤ 2Cγ² for all j.
    - (b) For a class of complete CAT(0) spaces with a common base bound, γ⁺(F_j; X) ≤ 8c₀γ² for
      all j and all X in the class (relative to §10(b)).

Acceptance test (`Suggested.lean`), recommended headlines:

- §2(a)–(b);
- §6(b);
- §9(c)(i)–(ii);
- §11(b);
- §12(a);
- §2(d′) beside §2(d).

The simple definitions they need are the energies, γ_p, γ⁺, CN spaces, P_μ, runs and the rotation-map
products not in ExpanderConstructions.

## Suppliers

All on main, so earlier in the merge order. None is in ORDER.txt as an open pull request, and no
supplier is a board package.

- **MarkovChainMixing §2.4:** `dirichletForm`, `spectralGap`, the Poincaré inequality, the eigenvalue
  characterisation (third item), `lazyKernel`, and the comparison of gaps (last item, compared in
  §3(c)). Tau Ceti already has `dirichletForm`, `spectralGap` and `spectralGap_mul_variance_le_dirichletForm`
  (Probability/MarkovChain/DirichletForm), and `lazyKernel` (Probability/Kernel/Lazy).
- **ComparisonOfMarkovChains §§1.1–1.2:** `IsChainPath`, `IsPathFlow`, `edgeLoad`,
  `dirichletForm_le_of_edgeLoad_le`. §1.3 is compared in §8(a).
- **ExpanderConstructions:**
  - §1.1: `adjCount`, `normAdj`, the permutation matrix of R, `exists_involutive_adjCount_eq`;
  - §1.2: `secondEigenvalue`;
  - §3.1: `zigZag`, normalised matrix B̃ÃB̃;
  - §3.2: `replacement`, normalised matrix (Ã + D B̃)/(D + 1);
  - optionally §2.2: `rotationTensor`;
  - §§2.1 and 4.1 are compared.

  Tau Ceti has `adjCount`, `secondEigenvalue`, `zigZag` and `zigZagBound`
  (Combinatorics/Expanders/RotationMap).
- **ExpanderGraphs §§1.2, 2.2:** named as the scalar counterparts only.
- **CATZeroSpaces:**
  - §1.1: `isCATZeroSpace_tfae`, the CN point is a metric midpoint;
  - §3.2: `IsMinOn.add_mul_dist_sq_le`, `exists_isMinOn_of_midpoint`;
  - §3.4: `exists_isFrechetBarycenter_two`, `sum_mul_dist_le_of_isMinOn`, which give the
    barycentric constants of §10(b);
  - §6.1: `isCATZeroSpace_withLp_prod`;
  - §§1.3 and 3.2 are named in the Scope.

  Tau Ceti has `IsCATZeroSpace`, `frechetPower` and `IsFrechetBarycenter`.
- **Mathlib** (all found in the pinned sources):
  - `doublyStochastic`, and `exists_eq_sum_perm_of_mem_doublyStochastic` (Analysis/Convex/Birkhoff);
  - `Equiv.sum_comp`, `Finset.sum_mul_sq_le_sq_mul_sq`;
  - `Real.pow_arith_mean_le_arith_mean_pow`, `Real.rpow_arith_mean_le_arith_mean_rpow`;
  - `UniformSpace.Completion.dist_eq`, `UniformSpace.Completion.denseRange_coe`;
  - `WithLp.prod_dist_eq_add`, `PiLp`;
  - `OrthonormalBasis.sum_sq_inner_right`, `stdOrthonormalBasis`;
  - `Real.one_sub_le_exp_neg`, `Real.add_one_le_exp`, `Real.exp_one_gt_d9`;
  - `Equiv.Perm.permMatrix`.

## Consumers

- **SamplingFromExpandingNets, Parts I and II** (board targets #41558, #41559). Gossip on flags, lazy
  walks, consensus, the supply of expanding nets, the sampling theorem. They name this roadmap
  ("MPI") in their Classification and Needs lines for §§1(a), 3(a), 4–9, 11, 12, as comparison
  for their hyperfinite forms.
- **ExtractionOfGaussianFlags, Parts I and III** (#42163, #42165). From a failed Poincaré inequality
  for flags to a raw cube; they compare §§1(a), 5(b), 6(b), 7(a), 9(c)(iv).
- Likely later roadmaps:
  - expanders with respect to non-Euclidean targets (super-expanders, expanders for Hadamard spaces);
  - averaging and consensus in nonpositively curved spaces;
  - Part II of ExpanderConstructions or ExpanderGraphs on nonlinear spectral gaps.

  They would cite §§1–3, 9, 11, 12 and keep only their own constructions.

## Sources

All read legally; nothing is missing, so there is no needs-references request. Recorded in
`packages/MetricPoincareInequalities/sources.toml`.

- **MN14:** M. Mendel, A. Naor, "Nonlinear spectral calculus and super-expanders", Publ. Math. IHÉS
  119 (2014) 1–95, doi 10.1007/s10240-013-0053-2. Read as arXiv:1207.4705v3 (open repository,
  certified); printed page = PDF page.
  - Checked: (1)–(3) p. 2; (6)–(7) p. 5; Theorem 1.3 p. 7; Definition 1.4 with (16)–(17) p. 8;
    Theorem 1.7 p. 9; Theorem 1.13 pp. 11–12; Lemma 2.1 p. 13; Lemma 2.7, Definition 2.8,
    Lemma 2.9 p. 18; Lemma 4.1 pp. 20–21 (stated for ε ∈ (0, 1)); Proposition 8.1 p. 60; §8.2
    pp. 62–64; §8.3 from p. 64 with Lemma 8.3 and Corollaries 8.4–8.5 p. 65 (proof to p. 66); Lemma 8.6, Corollaries 8.7–8.8 p. 67;
    Proposition 8.10 p. 68.
  - The errata above are noted on its manifest entry.
- **MNB:** M. Mendel, A. Naor, "Spectral calculus and Lipschitz extension for barycentric metric
  spaces", Anal. Geom. Metr. Spaces 1 (2013) 163–199, doi 10.2478/agms-2013-0003. Read as
  arXiv:1301.3963v2 (open repository, certified).
  - Checked: Definitions 1.3–1.4 p. 4; complete CAT(0) spaces W₁-barycentric and 2-barycentric with
    constant 1, p. 5; Theorem 1.5 p. 5; Theorem 1.7 p. 6; Theorem 1.8, Corollary 1.9, Theorem 1.10
    p. 7; §§3–4 with Lemmas 4.2–4.3.
- **NS:** A. Naor, L. Silberman, "Poincaré inequalities, embeddings, and wild groups", Compos. Math.
  147 (2011) 1546–1572, doi 10.1112/S0010437X11005343. Read as arXiv:1005.4084v3 (certified).
  Definition 4.3 p. 12 checked.
- **KT:** T. Kondo, T. Toyoda, "Uniform estimates of nonlinear spectral gaps", arXiv:1308.4493v2
  (certified). Definition 1.1 p. 1 and Theorem 1.3 p. 3 checked.
- **OAI26lib:** the collection's Lean library, openai/math, folder lean/OAI/NumberTheory/EllipticRank.
  Author page, Apache-2.0, at commit 25d68c0, the same as main; same key as in the
  ArithmeticTensorProductFormula family. All filed file:line locators were checked and are correct
  file lines. The design should add declaration names:
  - SAM/Port.lean:34 `Expands`;
  - SAM/Gossip.lean:94 `gossip_fixed`, :105 `variance_gossip`;
  - SAM/Mix.lean:68–79 `mild_decay` to `shrink`, :106 `cost`;
  - SAM/Walk.lean:102 `drop`, :113 `compare`, :135 `range_drop`, :161 `Wind.range_gap`;
  - SAM/Decouple.lean:59 `decouple`;
  - SAM/Price.lean:44 `variance_pair`, :97 `gap_shift`;
  - SAM/Hinge.lean:56 `residual`, :75 `hinge`, :90 `mild`;
  - SAM/Power.lean:24 `Wind.discount`;
  - XTR/Current/Fall.lean:57 `fall`, :72 `unfold_trail`, :87 `lag`;
  - XTR/Current/Power.lean:23 `power_law`.

  They are cited for special forms only.

## Risks

- **§10 is deep and T2.** MN14 Theorem 1.7 rests on metric Markov cotype. MNB Theorems 1.5, 1.8 and
  1.10 rest on a nonlinear martingale cotype inequality and on the Wasserstein estimates of MNB
  §§3–4. None is close to the library. §12(b) is only T1 relative to §10(b). The design must keep
  §10 as exact statements with outlined routes, and state §12(a) with its spectral-calculus
  hypothesis as an assumption, as filed, so that §12(a) stays T1 on its own.
- **Errata in MN14 §8.3** (see Scope). If the design cites Lemma 8.3/8.6 or Theorem 1.13 (IV)–(V) as
  printed, it states something false for d₂ = 1 or with constant 6. The filed constants and
  hypotheses must be kept.
- **Carrier mismatch.** Matrices and probability vectors here versus `Kernel S S` and measures in
  MarkovChainMixing and ComparisonOfMarkovChains. The bridge (`transitionMatrix`, `π.real {x}`) has
  to be stated in the Conventions. Otherwise §2(a) and §8(a) cannot cite their suppliers' declarations.
- **[0, ∞]-valued constants.** Infima in `ℝ≥0∞` and the convention 1/∞ = 0 (§§1–3, 10–12) are prone to
  junk-value errors. Each identity with a real quantity (§2) must carry |V| ≥ 2 and the positivity
  of π, as filed.
- **Products on rotation maps.** Two new products (balanced replacement, derandomized square) and the
  multigraphs 𝒜_t(G) and C_D(G) must be realised as involutive rotation maps. This goes through
  ExpanderConstructions §1.1 (`exists_involutive_adjCount_eq`), whose realisation is not canonical. §12
  needs only adjacency counts, and §11 depends on the labelling (as ExpanderConstructions notes for
  zig-zag). The design should say which statements depend on the labelling.
- **Section numbering is load-bearing.** Four board targets cite §§1–12 item by item; a renumbering
  would break their comparison lines.
- No source is behind a paywall or missing.
