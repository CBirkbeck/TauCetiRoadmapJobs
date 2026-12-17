# Review of EntropyProfilesAndGaussianModels (pull request #7099 at 578e744)
**Verdict:** accepted

**Summary.** Accepted: the full review found no false, unsupported or unowned statement. Every identity, Check and worked example of Layers 1–10 was recomputed, the four headline theorems are stated in `Suggested.lean` and none closes by one tactic, and every supplier citation resolves to a section that states what is used. There is one small correction and one format note, neither blocking. Two questions are left for a human: the roadmap's generalisations beyond its single source, and the agreement of several Lean definition bodies with that source.

## C01 — The scope section gives the existence of a binary model to a roadmap that exists nowhere

A reader who looks for the owner of "the existence of a binary model from a planar price" finds none. In Scope and ownership (line 1270) the item stands under "The following belong to other roadmaps of the family", with the owner "GaussianModelsFromPlanarPrices and its Part II". No roadmap of that name is on main, in an open pull request, in the merge order or among the board's packages; the other owner named there, EntropyProfilesAndGaussianModelsPartII, is a package on the board.

The Downstream consumers section already has the right wording ("is planned to use"). In the scope item, say that the statement is outside this roadmap and planned under that name, as the consumers section does.

## N01 — The route of 4.3 for the empty set invokes (iv) and monotonicity, which it does not use

In the route of 4.3 (line 374), "(vii) gives x_t = π_∅ ⊓ π^∅ = ⊥ for t ≤ 0, by (iv) and monotonicity": (vii) alone gives it, since x_t ⊔ π_∅ = ⊤ = π_∅ and π^∅ = ⊥. The clause could be dropped.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 coordinate partitions | binary, I = {0}, I′ = {1}; tail relation | π_{0} ⊔ π_{1} = π_∅ = ⊤; π^{0} ⊓ π^{1} = ⊥; tail ≥ π^I, not ≥ π_I | holds | none |
| 1.3 joins | (a) J = I = {0}, P = ⊥; (b) I = I′ = {0}, P = π_{0}, P′ = ⊤ | (a) left π_{0}, right ⊥; (b) left π^{0}, right ⊥: both negative controls fail as stated | holds | none |
| 2.2 renaming groups | binary {0}, {0,1}; J ⊇ I and J disjoint from I in (d) | orders 2 and 4! = 24; g = (σ on I-part, identity off I) preserves agreement on J and off J | holds | none |
| 3.2 monotonicity, strictness | size 3, classes {0,1},{2}; I = {0}, ⊥ < π_{0} | H = (2 log(3/2) + log 3)/3; H_I(⊥) = H_I(π_{0}) = log 2, ⊥ not supported | holds | none |
| 4.3 supports | I′ ⊇ I; ∅; F(π_{0,1}) on {0} | (P ⊓ π_(I′∖I)) ⊓ π^(I′) = P ⊓ π^I; on ∅: ⊤ for t > 0, ⊥ for t ≤ 0; π_{0,1} not above π_{0} | holds | N01 |
| 4.5 laws | ϱ = −1, x = F(π_{0}), x′ = F(π_{1}); L_1 N_I(⊤) | x + x′ = F(π_{0,1}); all three lifts = zero; L_1 N_I(⊤): ⊥ for t ≤ 0, ⊤ after | holds | none |
| 5.2 quantile | F(π_I), N_I(⊤), I = {0}; upper quantile | q = 1 and q = −1 on (0, log 2]; q_x(h) = sup{t : ν(−∞,t) ≤ 1 − h/H} | holds | none |
| 5.3 pairing, distance | I = {0}: F(π_I), N_I(⊤); Y ≤ Y′ | log 2, −log 2, d² = 4 log 2 = H·W₂² with W₂ = 2; ⟨F(Y),F(Y′)⟩ = min = H_I(Y′) | holds | none |
| 5.4 independence of support | J = {0}, I = {0,1}, F(π_J), N_J(⊤) | over J: −log 2; over I: levels π_{0}, π_{1} incomparable, q·q′ = 0 a.e., pairing 0 | holds | none |
| 5.5 norm | T_W with ι₀ = ι₁ = id; q₀ = 2 block; ‖x‖ = 0 | ‖x‖/√2; 2·(1/2)·‖x‖²; μ = H(I)δ₀ forces levels π_I, ⊤ by 3.2 | holds | none |
| 5.6 Gram formula (headline) | I = {0,1}, chain π_I < π_{0} < ⊤; chain π_I < ⊤; r = 0 | ξ = (0,1), ξ′ = (−1,−1): log 2 and −log 2; short chain gives 0 ≠ log 2; I = ∅ gives 0 = 0 | holds | none |
| 6.1, 6.2 associativity (headline) | three lines in K²; a = 0; z = const_c | 1_ℓ₁ ∗ 1_ℓ₂ = const_1; sides ℓ₃ and ℓ₁ at level 3/2; min_s max(s/a, (c−s)/b) = c/(a+b) | holds | none |
| 7.2 meets with U^ι | U = W, U = 0; K², S = U = ℓ | S and 0; rank(ℓ ∩ ℓ) = 1/2 against 1/4; rank count (rank S + rank S′ − rank S∩S′)·rank U both sides | holds | none |
| 7.3 box sums | z = z′ = const_c; expansion of (b) | translate by (c,c); ∫((s−t)+(u−w))² = d² + d² + 2(m(y)−m(y′))(m(z)−m(z′)) at mass 1 | holds | none |
| 8.3 column axioms | β = (1); β = (1,−1); F ≡ const_0 | diag gives 1 and 0; icr with const_0 has m = 0, so diag, and move, context trivially | holds | none |
| 8.5 closure conditions | "filtration on {0}", swap of 0 and 1; zero | F(π_{0}) ↦ F(π_{1}): not stable; zero is a filtration on every I | holds | none |
| 8.7 relabelling bound | blocks C, C′ = pC; x′ = x; κ = ∅ | pC columns (e_i; v_i), (e_i; 0), (0; e_j); Σβ + f(s) ≤ f(s′) + Σf(T_i) + Σβ; 0 ≤ 0 | holds | none |
| 9.2 column filtration | v = (0); lax φ | D_b = 0, integrand −1 on (−∞,0), not integrable; v_i·φ(U_i) ⊆ φ(v_i·U_i), ranks equal | holds | none |
| 9.3 one-row systems | y = y′ = const_0, shift ϑ | ν{max(s, t+ϑ) ≥ b} by modularity; value max(0, ϑ) both ways | holds | none |
| 9.5 box inequality (headline) | z = const_c; η·z with m(z) = 0 | shift_c: equality, card(ρ)·c; (ϱ+η)z ∗ y = ηz ∗ (ϱz ∗ y) gives decrease | holds | none |
| 9.6 column functionals | R = ℤ, W = ℤ/2, v = (1 1), (1 2); diag with one row | icr = 1 and 0: unit fails; diag ⇔ m(F x) = 0 | holds | none |
| 10.1–10.3 chain law (headline) | x = x′; zero; D_ξ x; p = q = r = 0 | p = q = ‖x‖, r = 0; ranks 1_{a ≤ 0}; d² = ξ²‖x‖²(1 + 1 − 2) = 0; ∫max(s, t+ϑ)dγ = ϑ + G(d, ϑ) | holds | none |
| 10.4 orthants | μ_i = δ_(−1/i, 0) | limit of orthant masses 1 for a₁ < 0, a₂ ≤ 0, else 0; 1 along (−1/m, 0), 0 at (0,0) | holds | none |
| EntropyAndSourceCoding §1.4 (addition) | fair bit, g constant; uniform on {0,1} ⊂ {0,1,2}; uniform on three, two merged | 0 < log 2; log 2 = log 2; log 3 − (2/3)log 2 ≈ 0.6365 < 1.0986 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes, main | yes | finite-label entropy |
| 3.2 | EntropyAndSourceCoding §1.4 | yes, this pull request | yes | equality case, positive-probability values |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.3, 7.1, 7.2, 8.1 | yes, open head | yes | 7.2(b) additivity of m, 8.1(d) |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 3.3, 7.1, 7.2 | yes | yes | 1.3(d) directed distributivity, 7.2(a) |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 9.4, 10.2, 12.5, 13.3 | yes | yes | rectangle product in 9.2 |
| 7.2 | ContinuousRankLatticesAndFiltrations 9.2, 10.2 | yes | yes | rank–nullity, strict monotonicity |
| 7.3 | ContinuousRankLatticesAndFiltrations 1.3, 2.2, 4.1–4.3, 5.1, 7.1, 7.2 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.3, 12.4 | yes | yes | graded system, lax morphism |
| 9.1 | RealisationOfMatrixRankFunctionals 1.3 | yes, open head | yes | column span |
| 9.1 | ContinuousRankLatticesAndFiltrations 3.1, 10.2, 10.3 | yes | yes | |
| 9.2 | ContinuousRankLatticesAndFiltrations 1.2, 1.3, 3.1, 3.4, 4.3, 10.2, 10.3, 12.4 | yes | yes | 12.4(a): rank preserved, t(φA) ⊆ φ(tA) |
| 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | |
| 9.3 | ContinuousRankLatticesAndFiltrations 4.3, 5.2, 7.2 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3, 3.3, 5.2, 7.1, 7.2, 8.1 | yes | yes | |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.3, 3.4, 7.1, 7.2, 8.1, 10.2, 10.3 | yes | yes | power map in 3.4 and 10.3 |
| 9.6 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | |
| 9.7 | ContinuousRankLatticesAndFiltrations 1.2, 4.2, 10.2 | yes | yes | |
| 10.2 | ContinuousRankLatticesAndFiltrations 4.1, 4.2, 5.1 | yes | yes | |
| 10.2 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes, open head | yes | pairing = M, norm² = M(x, x) |
| 10.3 | ContinuousRankLatticesAndFiltrations 4.3, 5.1, 5.3, 10.2 | yes | yes | |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 7.2 | yes | yes | 4.1(b) needs CAT(0), given by 7.2(a) |
| 10.4 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | |
| EntropyAndSourceCoding 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes, main | yes | chain rule |

- Source locators checked against the text: 15 sampled targets and the four headlines, in 16 files of AAC26 at commit 91ea0fd (for example the Gram formula at AAC26, PP/AntitoneCastSucc.lean line 180, binary alphabet and nonnegative times as the README says; the box inequality at SRI/AtTopGe.lean line 26 and SRI/CardIdentity.lean line 23; the column axioms at PP/PartitionPathsAndColumnAxioms.lean lines 156–175). The README has no locator flagged as unverified.
- Library declarations opened at the pins: 26, all present in the files the README names, among them `TauCeti.labelEntropy` (TauCeti/InformationTheory/LabelEntropy.lean), `MeasureTheory.Measure.upperQuantile` (TauCeti/Probability/Quantile.lean; its docstring gives `x ≤ upperQuantile t ↔ μ.real (Iio x) ≤ t`, the form the Check of 5.2 needs), `TauCeti.sum_mul_log_div_eq_iff`, `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto`, `MeasureTheory.ext_of_generate_finite`. The pinned Tau Ceti has no equality case of relabelling, so EntropyAndSourceCoding §1.4 duplicates nothing.
- Cross-roadmap citations resolved: 23 rows above, 0 missing. The 15 supplier definitions restated in `Suggested.lean` were compared with the suppliers' companion files at their open heads: all identical.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else; EntropyAndSourceCoding's `Suggested.lean` elaborates with its addition. The elaborated types were compared with the README statements: no declaration lost a binder.
- One-tactic probe: none of the nine theorems closes with `rfl`, `simp`, `infer_instance`, `trivial`, `simp_all` or `aesop`. No padding.
- Dependency check: `depcheck: 38 roadmaps, 124 edges, 0 problem(s)`. The automatic checks all passed on this head.
- Downstream use: Gaussian chain law consequences (10.3), 9 clauses: mass-one system → ContinuousRankLatticesAndFiltrations 10.1; L² filtration of Sub(1) → 3.1, 10.3 there; filtration on I, common chain → 4.1; closure conditions → 8.5; pairing, distance → 5.3; const_0, dilation → 3.2, 3.3 there; norm → Part II 7.2; icr of the two-column test → 9.1, 8.1; G → 8.4.
- Downstream use: box inequality (9.5), 6 clauses: unit-column condition → Conventions; column span → RealisationOfMatrixRankFunctionals 1.3; convolution → ContinuousRankLatticesAndFiltrations 7.1; m → 4.3, 8.1(b) there; closed classes, independence → 7.1; icr → 9.1. Gram formula (5.6), 4 clauses: filtration → 4.1; chain and H_I → 3.1, 3.2; ξ_i → 5.6; pairing → 5.3.

Overlap check: read ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrationsPartII, EntropyAndSourceCoding; nothing shared (associativity on flat sets, Part II 4.4(a), and independence of generated families, base 13.3, are different statements, as the scope section says; the closed systems of LatticeSystemsWithRealScalingAndPlaces are another object than the closed classes of 7.1).

Source independence: 17 passages compared with 1 source (16 of its files), none shared in prose; largest share AAC26, 47 of 47 locators; contents compared with AAC26's folders: independent (Layer 8 comes from the file that carries Layers 1–5 and stands after Layer 7; Layers 6 and 9 share a source folder; the order is forced by the Needs lines of 5.3 → 8.4 and 6.2, 7.2 → 9.5).

Research link: the targets are the Gaussian-model layer of the Alpöge–Anonymous–Claude Lean development (2026, project 11-abc-roth-subspace-class-groups, edition by Sutherland); the classical contacts are the quantile isometry of the 2-Wasserstein space and Sheppard's quadrant formula. Rests on the README's References and Checks and on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance-and-fit tests for AAC26, the only source (GitHub AndrewVSutherland/alpoge-anon-claude, unrefereed, read at commit 91ea0fd); field: mathematics (probability, lattices); personal mathematics: no cited author or owner is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: several statements generalise AAC26 and are marked "this roadmap's" in the README: the Gram formula on every alphabet with negative times (5.6), 6.2(a), Layers 7, 9, 10 over a commutative ring, 7.3(b), 8.7, 10.4 on ℝⁿ. Decision 1 was applied to them as generalisations.
- Licence: several definition bodies of `Suggested.lean` (filtration fields, path sum, quantile, pairing, chain law, unit-column condition) agree with AAC26's PP/PartitionPathsAndColumnAxioms.lean under other names; AAC26 is Apache-2.0, and the README's Conventions (Sources) say so.
