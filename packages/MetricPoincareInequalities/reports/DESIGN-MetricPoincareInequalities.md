# Design report: MetricPoincareInequalities

Deliverables: `packages/MetricPoincareInequalities/design/README.md`,
`packages/MetricPoincareInequalities/design/plan.json` (4 layers, 49 targets, no gaps; the lane's
`validate_plan` returns no problem) and `packages/MetricPoincareInequalities/sources.toml` (locators
and `cited_for` brought to the design's ids; `sources check`: 0 problems). No needs-references
request: every cited work is already recorded and certified.

## What the design covers

A new roadmap on Poincaré inequalities for maps from the states of a finite Markov chain into a
metric space (nonlinear spectral gaps), in four layers:

- **Layer 1 (1.1–1.3).** The Poincaré constant γ_p(Q, π; X) and the two-map constant γ⁺_p in
  [0, ∞], for a stochastic matrix, a positive probability, a pseudometric space and p > 0, and their
  kernel forms γ(Q, π; K), γ⁺(Q, π; K); identification with MN14 (3)/(7), KT Definition 1.1 and NS
  Definition 4.3; real and Hilbert targets (1/spectral gap; the two-map constant 1/(1 − λ)); the
  calculus (isometries, bi-Lipschitz maps, completion, ℓ^p products, domination, laziness,
  inclusion of multigraphs, edge completion).
- **Layer 2 (2.4–2.7).** CN spaces (a midpoint map with the CN inequality, no completeness or
  geodesics), the Fréchet variance V* ≤ Var ≤ 4V* and 2V* ≤ Var; one midpoint round along a
  permutation, matching or transposition; random rounds under Var ≤ K·E(P_μ) contracting Var and V*
  by 1 − 1/(2K) in expectation; Jensen along the lazy walk and the cost of consensus.
- **Layer 3 (3.8–3.10).** Comparison by flows for metric targets (and the p-load for p ≥ 1),
  two-step realisations, products of chains, lifting with residual moves (96K + 16); powers for
  every target; the constant 16 for lazy walks (n ≥ 3K) and their Cesàro averages (k ≥ 8K) for CN
  targets, with the relative and witness forms; the spectral calculus of MN14 Theorem 1.7 and MNB
  Theorems 1.8, 1.10 and Corollary 1.9 (status T2).
- **Layer 4 (4.11–4.12).** Tensor, zig-zag, replacement, balanced replacement and derandomized
  products of rotation maps, with the constants 3(d_2 + 1) (d_2 ≥ 2) and min(γ_R(8γ_S + 2), 10γ_Z);
  the iteration F_(j+1) = C_m(𝒜_t(F_j)) ⓩ G_0 and its complete CAT(0) case.

**Numbering.** The four board targets that cite this roadmap (SamplingFromExpandingNets Parts I–II,
ExtractionOfGaussianFlags Parts I and III) cite it as "MPI §n(x)". The design keeps every number as
the minor id and every item letter: §§1–3 → 1.1–1.3, §§4–7 → 2.4–2.7, §§8–10 → 3.8–3.10,
§§11–12 → 4.11–4.12 (table in the README's Conventions). Only 1.2(d′) is new.

**Carriers decided** (for the package): V a `Fintype` with `Nonempty`; π : V → ℝ positive with sum 1;
Q ∈ `Matrix.rowStochastic ℝ V`; constants in `ℝ≥0∞` as an infimum over admissible reals in `ℝ≥0`
(empty infimum = ⊤); the kernel form with K : X → X → ℝ first and γ_p = γ(·; dist^p); a CN space as
a predicate on a map m : X → X → X; P_μ = Σ μ(σ)·`Equiv.Perm.permMatrix` σ (so P_μ(x, σ x) is
charged, pinned by the ℤ/3 witness); runs and 𝔼 as finite sums over `Fin t → Equiv.Perm V` with
product weights; multigraphs as Tau Ceti rotation maps, multigraphs given by adjacency counts
realised through `TauCeti.exists_involutive_adjCount_eq`, statements for every realisation. The
bridge to MarkovChainMixing's kernels is `ProbabilityTheory.Kernel.transitionMatrix` /
`Matrix.rowStochastic.toKernel` and π.real {x}.

**Recommended headlines for `Suggested.lean`** (package stage): 1.2(a)–(b), 1.2(d′) beside 1.2(d),
2.6(b), 3.9(c)(i)–(ii), 4.11(b), 4.12(a); the simple definitions they need: the two energies, the
two constants, the CN predicate, the Fréchet variance, P_μ, the midpoint round, runs and their
expectation, λ(A) for a symmetric matrix, 𝒜_t, and (for 4.11(c)) the balanced replacement product
and the derandomized square. Proposed names are in plan.json under the namespace
`MetricPoincare`; none is the fully qualified name of a declaration of another roadmap. Tau Ceti
already has `MeasureTheory.Measure.poincareConstant` (a different object), so the constants here
should not be called `poincareConstant` at the root.

## Suppliers (all on main; checked at main 5006ff2 and the pins)

- **MarkovChainMixing §§2.1, 2.4.** Realised in Tau Ceti: `ProbabilityTheory.Kernel.transitionMatrix`,
  `dirichletForm` (factor 1/2), `spectralGap` (junk 0), `Invariant.spectralGap_le_two`,
  `IsReversible.isGreatest_spectrum_diff_one` (needs Markov, probability, irreducible, `Nontrivial`),
  `lazyKernel`, `spectralGap_le_of_dirichletForm_le`. The factor 2 of the Conventions is pinned by
  the witness f = (0, 1) on two states (Var = 1/2, Var_π = 1/4).
- **ComparisonOfMarkovChains §§1.1–1.2** (`IsChainPath`, `IsPathFlow`, `edgeLoad` with
  multiplicities, `dirichletForm_le_of_edgeLoad_le`, any kernels and measures); §§1.3–1.4 named for
  comparison. Not in Tau Ceti; cited by section.
- **ExpanderConstructions §§1.1, 1.2, 3.1, 3.2.** Tau Ceti has `TauCeti.adjCount`, `TauCeti.normAdj`,
  `isSymm_normAdj`, `normAdj_mem_doublyStochastic`, `exists_involutive_adjCount_eq`,
  `secondEigenvalue`, `norm_toLp_normAdj_mulVec_le`, `isGreatest_secondEigenvalue`, `zigZag`,
  `zigZagBound`, `Equiv.Perm.normAdj_zigZag` (B̃ÃB̃). The replacement product (3.2) and the tensor
  rotation map (2.2) are not in Tau Ceti; 4.11(c) cites §3.2, whose route gives the matrix
  (Ã + DB̃)/(D + 1), and 4.11(a) uses Mathlib's Kronecker product. ExpanderConstructions' scope
  leaves "the modified and balanced products of their §6" out, so the balanced replacement product
  and the derandomized square are owned here.
- **CATZeroSpaces §§1.1, 3.2, 3.4, 6.1.** Tau Ceti has only `TauCeti.IsCATZeroSpace`, geodesic
  segments, Reshetnyak, `of_isometry`, `frechetPower`, `IsFrechetBarycenter`; the four sections are
  cited by section. As the triage recommended, 2.4(d)'s complete-CAT(0) clause is routed through §3.2
  (no measurable structure), and the filed §3.4 citation is kept for the barycentre statement, which
  needs open sets measurable.
- **Mathlib**: every name in the README was checked at the pin by a scratch script (declaration
  index of the pinned Mathlib and Tau Ceti); `Equiv.sum_comp` is the `to_additive` form of
  `_root_.Equiv.prod_comp` (Algebra/BigOperators/Group/Finset/Defs.lean), checked by hand.

## Ownership against open work and overlaps

Searched (`roadmaps grep` over main and the heads of all open roadmap pull requests): nonlinear
spectral gap, spectral gap near metric space, Poincaré near CAT(0)/Hadamard/metric, CN inequality,
Fréchet variance, derandomized square, balanced replacement, replacement product, zig-zag product,
Markov cotype, barycentric metric, super-expander, midpoint averaging/gossip/consensus, midpoint
map, pairwise energy, edge completion, Cesàro averages of matrices. No owner of these objects
outside this roadmap. Hits checked:

- ContinuousRankLatticesAndFiltrationsPartII (open, earlier in the merge order) uses "CN point" and
  a dense criterion for Hadamard spaces (its Layer 1) and barycentres of finite families (its
  Layer 2); it defines no CN space with a midpoint map and no Poincaré constant. 2.4 cites
  CATZeroSpaces (on main) for everything it shares. No overlap of ownership.
- ArithmeticTensorProductFormulaPartV and PartX (open) change CATZeroSpaces; `roadmaps overlaps
  CATZeroSpaces` reports no id this design cites dropped.
- The Tau Ceti pin bump pull request changes MarkovChainMixing, ComparisonOfMarkovChains and
  ExpanderConstructions; `roadmaps overlaps` reports no cited id dropped and none defined only by
  an open revision. All four suppliers are cited as on main.
- HarmonicMapsDictionary (open; Layer 1 and §2.3 exist at its head) is named in the scope only.
- ExpanderGraphsPartII (main) treats vertex expansion of random graphs; ExpanderWalksAndCodes (open)
  names ExpanderConstructions as owner of the products. Neither treats metric targets.

`roadmaps overlaps MetricPoincareInequalities` reports no roadmap of that name (it is new). No
second copy, no dropped id.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None needed. A future "ExpanderConstructions, Part II" could construct base graphs and super-expander
families for classes of targets; this roadmap's 4.12 states the iteration with the base multigraph
as a hypothesis, as filed.

## Gaps

None. Every prerequisite is a pinned declaration, a section of a roadmap on main, or an earlier
target here (plan.json `gaps: []`).

## Sources

All five recorded works were read in the cache: MN14 (arXiv:1207.4705v3), MNB (arXiv:1301.3963v2),
NS (arXiv:1005.4084v3), KT (arXiv:1308.4493v2), OAI26lib (openai/math at 25d68c0). Locators
re-checked in the extractions (working references): MN14 (1)–(3) line 55–102, p. 2; λ(A) and (6)–(7)
lines 237–271, p. 5; Theorem 1.3 line 347, p. 7; Definition 1.4 line 440, p. 8; Theorem 1.7 line
477, p. 9; Theorem 1.13 line 586, pp. 11–12; Lemma 2.1 line 648, p. 13; Lemmas 2.3, 2.4 lines 728,
837; Lemma 2.7, Definition 2.8, Lemma 2.9 lines 1055–1076, p. 18; Lemma 3.1 line 1096, Theorem 3.2
line 1191; Lemma 4.1 lines 1229–1272, pp. 20–21 (ε ∈ (0, 1)); Proposition 8.1 line 4011, p. 60;
§8.3 line 4416 with Corollary 8.4 line 4441, p. 65; balanced product line 4552 and Lemma 8.6
line 4555, p. 67; §8.4 line 4581 and Proposition 8.10 line 4594, pp. 67–68. MNB §1.2 and
Definitions 1.3–1.4 lines 143–195, p. 4; p. 5 lines 207–225 (barycentric constants of complete
CAT(0) spaces; the two-point definition of CAT(0)); Theorem 1.5 line 229; Theorem 1.7 line 290,
p. 6; Theorem 1.8 line 309, Corollary 1.9 line 326, Theorem 1.10 line 351, p. 7; Lemmas 4.2, 4.3
lines 1269, 1303. NS Definition 4.1 line 523, p. 11; Definition 4.3 and the Hilbert remark lines
571–581, p. 12. KT Definition 1.1 line 32, p. 1; Theorem 1.3 line 113, p. 3. Sources I could not
read: none.

Classical facts are cited to the literature where a source states them (MN14, MNB, NS, KT); the
elementary routes (2.4(d), 2.5–2.7, 3.8(b)–(d), 3.9, the replacement-product constants of 4.11(c))
are proved in the README, as the filed text says ("stated here in the generality given, with
complete routes"); OAI26lib is cited only for its special forms, and no statement depends on it. I
did not cite any further work from memory.

## Dependency check

    candidate: MetricPoincareInequalities is not in the merge order yet; checked as if placed after LocalCertificationOfGraphProperties (the intake inserts it when its design is accepted)
    depcheck: 108 roadmaps, 490 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Section check

    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (it does
not check Mathlib and Tau Ceti names on this host; my script did, above).

## Adversarial pass

Exact values by scratch scripts in rational arithmetic unless marked "float".

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) γ_p | Π(x, y) = π(y); identity kernel; one state; X a point | E(Π; f) = Var(f) ⇒ γ = 1 (Var > 0); E(I; f) = 0 < Var ⇒ γ = ∞; Var ≡ 0 ⇒ γ = 0 | definition fixes the object; a ½ on E only would give 2 at Π | converse "γ = 0 ⇒ Var ≡ 0" added; Checks |
| 1.1(b) γ⁺ | swap on two states, f = (0, 1), g = (1, 0) | left side 1/2, right side 0 ⇒ γ⁺ = ∞; γ_2 = 1/2 | γ ≤ γ⁺, strict | none |
| 1.1(c)(i) | π = u, n states | Var_p = (1/n²)ΣΣ d^p, E_p = (1/n)ΣΣ a_ij d^p = MN14 (3), (7); MN14's infimum over (0, ∞] equals ours | holds | none |
| 1.1(c)(iii) | weighted graph | π(x)π(y)·M = m(x)m(y)/M, π(x)Q(x, y)·M = m(x, y), KT's left side has 1/m(∅) | holds; Q stochastic, reversible | none |
| 1.1(c)(iv) | H Hilbert, σ ∈ (0, 2], two-state chain p + q = σ | γ_2 = 1/gap ≤ 1/σ, attained ⇒ Λ² = 1/σ (NS remark) | holds; gap ≤ 2 by `spectralGap_le_two` | Check added (in 1.2) |
| 1.1(d) γ⁺ ≥ 1 | constant maps a, b with K(a, b) > 0 | both sides K(a, b) | γ⁺ ∈ {0} ∪ [1, ∞], 0 iff K ≡ 0 (X ≠ ∅) | added (needed for 0·∞ in 4.11–4.12) |
| 1.2(a) | two states f = (0, 1); one state | Var = 1/2 = 2·(1/4); E(swap) = 1 = 2·(1/2); one state: γ_2 = 0 but 1/gap = 1/0 = ∞ | needs #V ≥ 2, as filed | none |
| 1.2(b) | H = ℝ², π = u | coordinates add; ℝ ⊂ H isometric | holds | none |
| 1.2(c) | 6-cycle walk (1/2, 9/20, 1/20) | E(P; δ_0) = E(P_sym; δ_0) = 1/6; at f(x) = x: 5/2 both; symmetrisation row (1/2, 1/4, 0, 0, 0, 1/4), gap 1/4 ⇒ γ_2 = 4 | holds | none |
| 1.2(d) | K₅; K₂; one vertex | λ = 1/4 ⇒ 4/3; λ = 1 ⇒ ∞ (= swap); λ = 0 ⇒ 1 | holds | none |
| 1.2(d′) | two-state a ∈ (0, 1] | γ_2 = 1/(2a), γ⁺ = 1/(1 − abs(1 − 2a)): a = 1/2 ⇒ 1, 1; a = 1 ⇒ 1/2, ∞ | holds; distinguishes γ from γ⁺ | added target (MN14 p. 5 generality) |
| 1.3(a) | ℚ ⊂ ℝ; scaling by c | constants equal | holds | Check |
| 1.3(b) | ℝ × ℝ with ℓ² = ℝ² | max(γ, γ) = γ, consistent with 1.2(b) | holds | none |
| 1.3(c)(ii) | lazy swap | γ_2((I + S)/2) = γ_2(Π) = 1 = 2·(1/2); γ⁺: 1 vs ∞/(1/2) = ∞ | equality fails for γ⁺, as filed | none |
| 1.3(c)(i) γ⁺ | Q = S, Q′ = Π, c = 1/2 off-diagonal | γ⁺(S) = ∞ > (1/2)·1 | off-diagonal bound insufficient for γ⁺, as filed | Check |
| 1.3(c)(iii) | C_5(C_4); d_1 = 0 | counts 2·adj + I, row sum 5, 2/5 ≥ 1/4; d_1 = 0 makes d_2/d_1 junk | holds for d_1 ≥ 1 | hypothesis 1 ≤ d_1 written out |
| 2.4 (CN) | ℓ^∞ plane, a = (0,0), b = (2,0), z = (1,1); three points at distance 1 | 1 ≤ 0 fails; (1,1) metric midpoint at distance 1 from (1,0); Var = V* = 2/3 | non-examples | Checks |
| 2.4(a) | ℚ with (a + b)/2 | Apollonius equality; ℚ not geodesic | holds | none |
| 2.4(b) | z = a, z = b, z = m′ | d(a, m)² ≤ d²/4; d(m′, m)² ≤ 0 | holds | none |
| 2.4(d) | ℝ, f = (0,0,1); star with k legs; three-point space; medoid variant | V* = 2/9, Var = 4/9; V* = 1, Var = 4(k−1)/k (8/3 at k = 3, → 4); G(r) = 1 + (2(k−2)/k)r + r² ≥ 1 + r² (tenths of [0, 3], k ≤ 5); Var = V* = 2/3; medoid 1/2 vs V* = 1/4 | holds; 4 and 2 sharp; medoid variant fails | Checks |
| 2.5(a)–(b) | ℝ, (0,0,0,4), σ = (1 2 3 4); V = {1, 2} | f^σ = (0,0,2,2), Var 6 → 2, E = 8; Var 1/2 → 0, E = 1 | equalities in ℝ | none |
| 2.5(c)–(d) | φ affine in ℝ; matching formula, n = 2 | equality; E = (2/2)·1 = 1 | holds | none |
| 2.6(a) | swap | E(P; f) = d² = 2Var ⇒ K = 1/2 admissible and minimal | bound attained | Check |
| 2.6(b) | transpositions on 3 points, f = (0,0,1); K < 1/2 | Var 4/9 → 4/9, 1/9, 1/9, mean 2/9 = (1/2)(4/9); for K < 1/2 all Var = 0 so a negative factor is harmless | holds, equality | none |
| 2.6(c) | swap, t = 1 | E(P; f) = 1 = 2·(1/2) − 0 | equality | none |
| 2.7(a)–(b) | #V = 4, t = 3, five random permutations, rational weights; swap with P^t; ℤ/3 transposed kernel | law of σ_1^ε σ_2^ε σ_3^ε(x) = L³(x, ·) exactly; φ(f_1 x) = 1/4 vs Σ L φ = 1/2 vs Σ P φ = 0; 1/4 vs 1/2 vs transposed 0 | holds; laziness and the direction of P_μ pinned | Checks |
| 2.7(c) | swap, f = (0, 1), t = 1 | 𝔼 D(f_1, f) = 1/4 ≤ E(Π; f) = 1/2 | holds | none |
| 2.7(d) | K < 1/2 | (1 − 1/(2K))^(t/2) undefined as a real power | K ≥ 1/2 needed, as filed | none |
| 3.8(a) | canonical routing, connected d-regular; n-cycle n = 3..8 (float) | loads ≤ n − 1, Q ≥ 1/(nd) ⇒ γ_2 ≤ (n − 1)nd; 0.667, 1, 1.447, 2, 2.656, 3.414 vs 12, 24, 40, 60, 84, 112 | holds | Check |
| 3.8(b) | ℤ/4, τ ∈ {0, +1}, σ ∈ {0, +2}, f = δ_0 | Var = 3/8 ≤ 2·(1/4) + 2·(1/4) = 1 | holds | none |
| 3.8(d) | the final inequality; K = 100 | (12K + 2)(2a + 2b) + 8KD ≤ (24K + 4)(2a + b + D) as a ≥ 0 and 8K ≤ 24K + 4; 96·100 + 16 = 9,616 | holds | Check |
| 3.9(a) | Q rows (0,1,0), (0,0,1), (0,0,1), π = (1/2, 1/10, 2/5), f = (0,0,1) | E(Q) = 1/10, E(Q²) = 3/5 > 4/10 | stationarity needed, as filed | Check |
| 3.9(c)(i) | swap; 200 random doubly stochastic, K ≤ 60 (float); e^(3/2) | Lⁿ = Π, γ = 1; max γ_2(L^⌈3K⌉) = 1.278; e^(3/2) = 4.48 > 4 | holds | Check |
| 3.9(c)(ii) | swap; same samples (float) | γ_2(S_k) = k/(k − 1), S_1 = I ⇒ ∞; max γ_2(S_⌈8K⌉) = 1.333 | holds; a lower bound on k needed | Check |
| 3.9(c)(iii)–(iv) | 4K′/k ≤ 1/2; n = 1 | coefficient ≥ 1/2; 3Var ≤ E ≤ 2Var ⇒ Var = 0 | holds | none |
| 3.10(b) | Corollary 1.9 from Theorem 1.8, p = 2, Γ = K = 1 | c₀ = c² > 1 (MNB c ∈ (1, ∞)) | consistent | none |
| 4.11(a) | real targets; K ≡ 0 | γ⁺(A ⊗ B) = max ≤ product (each ≥ 1); all constants 0 | holds; no 0·∞ issue | none |
| 4.11(b) | K₅ ⓩ K₄ (float); 300 random pairs, 85 with finite constants (float) | γ_R = 4/3, γ_S = 3/2, γ_Z = 9/(8 − √10) = 1.860 ≤ 3; no violation | holds | Checks |
| 4.11(c) | filed path example (d_2 = 1); random pairs (float); S complete with loops; γ = (2 + √7)/3 | E⁺(B̃ÃB̃) = 25/18, E⁺(B̃) = 8/27, E⁺(Ã) = 1/18, balanced = replacement = 19/108; 6× = 19/18 < 25/18 < 95/54; max γ⁺(ⓑ)/(γ_Rγ_S) = 5.80; ⓢ has matrix A_R²; 8γ + 2 = 6γ² = 14.389 | holds; MN14's 6 and d_2 = 1 fail, as the triage found | Checks; balanced product and derandomized square given as involutive rotation maps (involutivity checked on all random instances) |
| zig-zag vs ExpanderConstructions | grid of hundredths of [0, 1]² | zigZagBound(a, b) ≤ 1 − (1 − a)(1 − b)² at all 10,201 points | consistent | Check |
| 4.12(a) | t = 1; d = t = 2 | 𝒜_1 = I, γ⁺ = ∞ ⇒ hypothesis fails; degree 2·4 = 8 ⇒ m ≥ 8; F_1 ≤ 2γ ≤ 2Cγ² | holds | Checks |
| 4.12(b) | t = 2 | t/(t − 1) = 2 ≤ 2, 1/(t − 1) = 1 ≤ 2/t = 1 | holds | none |

Context (item 2 of the pass): every statement with a standing hypothesis carries it in the README
sentence (|V| ≥ 2 and p = 2 in 1.2; stationarity in 1.2(c) and 3.9(a); p ≥ 1 in 1.3(b) and 3.8(a);
the CN map and π = u in Layer 2; involutive rotation maps with nonempty ports in Layer 4); plan.json
lists them as hypotheses.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| Statement: Scope, Neighbours | Summary, Scope and ownership | reworded |
| Statement: statuses T1/T2 | Conventions (Statuses), each section's *Status* | same |
| Statement: Owned elsewhere | Exact supplier contracts | reworded (each name checked at the pin; §3.2 of CATZeroSpaces added) |
| Statement: Notation and conventions | Conventions | reworded; the random-family and ordered-field remarks kept as remarks; witnesses added |
| §1 | 1.1 | reworded; the converse of "0 when every Var = 0" and γ⁺ ∈ {0} ∪ [1, ∞] added; the Port.lean Check moved to a provenance paragraph (it computes nothing) |
| §2 | 1.2 | reworded; (d′) added beside (d) |
| §3 | 1.3 | reworded; "1 ≤ d_1" written out in (c)(iii) |
| §4 | 2.4 | reworded; the complete-CAT(0) clause carried with its CATZeroSpaces §3.4 citation, routed through CATZeroSpaces §3.2 |
| §5 | 2.5 | same |
| §6 | 2.6 | same |
| §7 | 2.7 | same |
| §8 | 3.8 | reworded (the p-load named) |
| §9 | 3.9 | same |
| §10 | 3.10 | reworded (heading named by its mathematics: "Nonlinear spectral calculus for Cesàro averages and powers"); status T2 |
| §11 | 4.11 | reworded (balanced replacement product and derandomized square written as involutive rotation maps with the filed adjacency) |
| §12 | 4.12 | reworded (adjacency counts of 𝒜_t(G) written out; "for every choice of the rotation maps") |
| Why it matters | Summary (end goal), Downstream consumers | reworded |
| Known sources | References, sources.toml | same keys; locators completed |

Citations as filed: MarkovChainMixing §2.4 (and §2.1 for the transition matrix), ComparisonOfMarkovChains
§§1.1–1.2 (§1.3 compared), ExpanderConstructions §§1.1, 1.2, 3.1, 3.2 (§§2.1, 2.2, 4.1 named),
ExpanderGraphs §§1.2, 2.2 (named), CATZeroSpaces §§1.1, 3.4, 6.1 (§§1.3, 3.2 named; §3.2 also cited
for 2.4(d)), HarmonicMapsDictionary Layer 1 and §2.3 (named). All exist under these names.

## Beyond the filed text

- 1.2(d′): the two-map constant of every symmetric stochastic matrix, 1/(1 − λ(A)) (MN14 p. 5), with
  λ(A) defined for a matrix; (d) stays and follows from it.
- 1.1: γ_p = 0 forces Var ≡ 0; γ⁺ = 0 iff K ≡ 0, otherwise γ⁺ ≥ 1 (used to rule out 0·∞).
- 1.2(c): the same identities for every kernel K.
- 1.3(c)(iii): the γ⁺ route for laziness written out.
- Conventions: matrix–kernel dictionary (Tau Ceti names), witnesses for the factor 2, the direction
  of P_μ and 𝒜_t; letters with several meanings.
- Checks computed here (exact unless marked): K₅ values; the two-state family a; the Hilbert
  Poincaré modulus; edge completion of C_4; ℚ vs ℝ; ℓ^∞ plane, three-point space, star with k legs,
  medoid variant; swap for 2.6(a); the law of the walk for five permutations; the P^t and transposed
  variants; ℤ/4 two-step example (report only); the non-stationary chain for 3.9(a); 200 random
  doubly stochastic chains (float); K₅ ⓩ K₄ (float); 300 random rotation-map pairs (float); the
  derandomized square with a complete graph; the zigZagBound grid comparison; degrees for d = t = 2.
- References: MN14 λ(A), (13), Lemmas 2.3–2.4, 3.1, Theorem 3.2, §8.4; MNB §1.2, Theorem 1.5,
  Theorem 1.7, the two-point definition on p. 5; NS Definition 4.1 (powers, for comparison).

## Doubts about the filed text

- Filed Checks not reproduced and therefore replaced by computations of my own: §4 "5,000 random
  families on the tripod" (replaced by exact star computations), §9 "215 random doubly stochastic
  P, at most 1.34" (my 200 samples give at most 1.278 and 1.333), §11 "958 pairs … 5.85 … 6.04" and
  "151 pairs on the two-point space … 15/4" (my 85 finite pairs out of 300 give at most 5.80 for
  γ⁺(ⓑ)/(γ_Rγ_S); the two-point-space experiment was not repeated). The statements are unaffected.
- §3(c)(iii) assumes 2 ≤ d for the edge completion, as MN14 Definition 2.8 does; the route works for
  every d ≥ 1. Kept as filed.
- §1(c)(iv): NS's spectral gap of a one-state chain is undefined, MarkovChainMixing's is the junk
  value 0; for σ > 0 both exclude one-state chains, so the identity is unaffected.
- No filed status could not be checked: §10's named theorems were opened at their locators.

## Untrusted text

Nothing read in the filed text, the issues, other roadmaps or the sources asked for an action
outside this job.
