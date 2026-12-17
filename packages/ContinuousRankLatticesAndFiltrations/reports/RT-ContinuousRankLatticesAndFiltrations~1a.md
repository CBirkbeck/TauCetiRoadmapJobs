<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37004#issuecomment-7798971285 -->
Red team round 1 pass a (claude) of 6887fa1

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (the definitions of 1.1, 9.1, 9.3, 10.1 and the statements of 8.2, 11.2, 13.3 against AAC26; 10.1 against Li21; 1.1–1.2 against Loc10), none shared: AAC26 is Lean code and the README is prose; largest share AAC26, 114 of 117 locators; contents compared with AAC26's folders (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, five folders against thirteen layers, with Layers 1, 3, 6, 8, 11, 12 and 13 each drawing on two or more folders.

**Research link:** Layers 9–13 are the measured submodule systems of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, unrefereed); relative sizes are compared with Li's bivariant Sylvester rank functions (2021) and the rank distance with valuation metrics (Lochmann, 2010). Rests on the README's References and the three texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) "Normalised dimension dim/dim V gives total rank 1" is false for V = 0, and the same quotient is used in three Checks

   In 1.4(a) (`packages/ContinuousRankLatticesAndFiltrations/README.md`, line 140) the statement reads: over a division ring K and a finite-dimensional V, normalised dimension dim/dim V gives total rank 1. For V = 0 the quotient is 0/0, the lattice of subspaces is the one-point lattice, and val(⊥) = 0 forces total rank 0 (the README's own "Degenerate" Check of 1.1, line 74, says so); with the junk value 0/0 = 0 of a formalisation the claim "total rank 1" is refuted outright. An implementer who states 1.4(a) as written gets a false theorem. The same quotient returns without the hypothesis in three Checks: 12.1 "General linear groups" (line 1119: "rank dim/dim V, of mass 1"; for V = 0 axiom (i) of 10.1 gives rel(W, 0) = rel(0, 0) = 0, so the mass is 0), 13.2 "Matrices" (line 1247, ρ(f) = rank(f)/n with n = 0), and 13.3 "Tensor products" (line 1268: rank = dim/(dim V·dim V′) "of mass 1", false when V or V′ is 0; this one matters because 13.3(a) concludes "W = 0 or the mass is 1" and the Check is its positive instance). The smallest repair is the word "nonzero" at each place: "a nonzero finite-dimensional V" in 1.4(a) and 12.1, "n ≥ 1" in 13.2, "nonzero finite-dimensional spaces V, V′" in 13.3. Tested on the refuting instance: V = 0 is then excluded, and V = K gives dim/1 with total rank 1.

One finding (P2), three small corrections and one format note. The finding is a missing nonvanishing hypothesis in a stated example class; nothing else in the 47 targets or the 34 declarations was refuted.

## C01 — 1.4(c) cites V4.Normality for a property that VonNeumannAlgebras defines in V4.Core

The route of 1.4(c) (line 148) takes τ(⨆ p_n) = sup τ(p_n) from "normality (VonNeumannAlgebras V4.Normality)", and the supplier contract (line 1375) lists "V4.Normality: normal positive functionals and the tracial predicate". In `TauCetiRoadmap/VonNeumannAlgebras/README.md` the definition of normality of a positive functional as preservation of bounded increasing positive nets, and `IsNormalFunctional`, stand in the unit V4.Core (the paragraph "Define normality of a bounded positive functional by preservation of bounded increasing positive nets"); V4.Normality consumes V4.Core and owns the tracial predicate, supports and the normal-image theorems, and `IsTracialState` itself is written out in Layer 5. A reader who opens V4.Normality for the sup-preservation does not find it there. Cite "V4.Core (normality as preservation of bounded increasing nets) and V4.Normality (the tracial predicate)" in the route, the *Needs* line of 1.4 and the contract; the layer-level line "Layers 2, 4 and 5" is already right.

## C02 — The Lean rank–nullity statement follows from three axioms by rewriting

`IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` (`packages/ContinuousRankLatticesAndFiltrations/Suggested.lean`, line 386) is `rel_image_sup` with E = ⊥, then `rel_inf_right`, then `rel_chain` for 0 ⊆ A ∩ ker t ⊆ A, as the route of 10.2 itself says ("Completeness, strictness and finite mass are not used"). As an acceptance test it asks an implementer for three rewrites and `sup_bot_eq`. The README keeps the statement in 10.2 either way; the declaration would be dropped from the Lean file, or kept with its docstring saying that it is the sanity check that axiom (iv) is the first isomorphism theorem. The deep statement of that layer, `IsFiniteMassSystem.isContinuousRankLattice`, is already there.

## C03 — The scope list assigns four excluded subjects to roadmaps that could not be found on main, among the open roadmap pull requests or as board packages

"Scope and ownership" (line 1317) says base change of finite-mass systems, partition paths and Gaussian models "belong to" ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels and EntropyProfilesAndGaussianModelsPartII. None of the three has a folder on main, an open roadmap pull request, a line in the merge order or a package folder on the board; other packages' target files mention the last two only as board targets. A reader cannot open the owner. Say "outside this roadmap and planned for later roadmaps of the source family" for those two items, with the names as planned names, as the README already does for the consumers ("is planned to"). No dependency is involved.

## N01 — The *Needs* line of 8.1 omits 3.2

8.1 (line 690) is stated for the one-step filtrations 1_S and const_0 of 3.2 and lists 1.1, 4.3, 5.1 only. Add 3.2.

## Statements pass

Every declaration of `Suggested.lean` carries all its binders in its own signature (the file has no `variable` or `include` line), so no standing hypothesis can be lost; each was compared with its README statement.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 modularity; `isModularLattice` | pentagon; subgroups of ℤ; ℕ; ℚ ∩ [0,1]; one point | pentagon: val(a) = val(1)+val(0)−val(b) = val(c) against (ii); ℤ: val(ℤ) = val(3ℤ) in the limit; Σ_p 2^(−p)2^(−v_p(n)) modular, strict, limit on 2ⁿℤ is Σ_(p≠2) 2^(−p) > 0 | true; (iv) independent | none |
| 1.2(a)–(c); `exists_metricSpace` | [0,1] with (0.1, 0.6, 0.3, 0.9); two lines of K² | 0.3 + 0.2 = 0.5 = 0.2 + 0.3; 0 ≤ 4; route of (c): val(a⊔b) − val(a⊓b) after (i) on (a⊔b, c), (a⊓b, c) | true | none |
| 1.3(b)–(e); `completeSpace`, `exists_isLUB`, `isLUB_inf_image`, `isGLB_sup_image` | D = ∅; [0,1/2); three lines; ℕ; [1/4,1/2] | D = ∅: both sides ⊥; ℓ₃ ⊓ (ℓ₁ ⊔ ℓ₂) = ℓ₃ against 0; interval rank 1/4 | true | none |
| 1.4(a)–(c) | V = 0; ℤ; M₂(ℂ); ℓ∞ on two points; Lebesgue on ℝ | V = 0: 0/0, total rank 0; M₂(ℂ): 0, 1/2, 1 | (a) needs V ≠ 0 | R01 |
| 2.1 staircase | m = 1; chain u = (0.8, 0.3), w = (0.5, 0.9); pentagon | m = 1: u₁ ⊓ w₁ both sides; 0.5 = min(0.8, 0.5, 0.9); pentagon a ≠ c | true | none |
| 2.2 meet formula | K²: s = {(2,1),(1,2)} with t = {(2,2)} and with t = {(2,1)} | 0 = 0; K² ⊓ ℓ₁ = ℓ₁ = ℓ₁ ⊔ 0 | true | none |
| 3.1; `IsSquareIntegrableFiltration` | X square-integrable; Cauchy; [X > a]; total rank 0 | ∫a·μ(X ≥ a) = E[(X⁺)²]/2; a·1/(πa) not integrable | true | none |
| 3.2 | 1_⊤, 1_⊥, shift of const | const_1, const_0, const_(c+e) | true | none |
| 3.3 | shift, constant, t = 0, truncation A = 0, discretisation, φ = −s, s³ | U_a = [a−c, ∞); ℝ or ∅; [θ + δ⌈(a−θ)/δ⌉, ∞); (−∞, −a] gives ⊤ everywhere; E[X⁶] = ∞ | true | none |
| 3.4 | doubling; f ≡ ⊤; √u with a^(−3) | C = 2; (4) fails; ∫a·a^(−3/2) diverges | true | none |
| 4.1; `existsUnique_measure_Ici_prod_Ici` | the three "needed" Checks; joint left-continuity from separate | rectangle sum 1 − 1 − 1 + 0 = −1; G(3,3) = 1 − 2σ(3) ≈ −0.905; G(a_n,b_n) − G(a,b_n) ≤ G(a_n,b₁) − G(a,b₁) → 0 | true | none |
| 4.2, 4.3; `existsUnique_isJointRankMeasure` | two lines, normalised | Q(1,1): 0; Q(1,0) = Q(0,1): 1/2; Q(0,0): 1; ν = (δ_(1,0) + δ_(0,1))/2; ν([1,∞)×(−∞,1)) = 1/2 = rel(ℓ₁, ℓ₂) | true | none |
| 4.4 | x = 1_ℓ, φ = 2s | (δ_(0,0) + δ_(2,1))/2 | true | none |
| 5.1, 5.2; `filtrationDist_sq_eq_integral` | constants; two lines | val(⊤)(c−e)²; d² = 1; ∫rd = 1 = 1·1; abs(c)·val(⊤) both sides | true | none |
| 5.3; `exists_metricSpace_filtrationDist` | const_0, const_1, const_2 | 4 = 1/(1/2) + 1/(1/2) | true | none |
| 6.1–6.4; `completeSpace_and_dense_finite_range` | const_(−1/n); uniform variable; 𝒮 = {⊥, ⊤} | d = val(⊤)^(1/2)/n, value ⊥ at a = 0; 1/(3n²); d² ≤ 2A∫rd | true | none |
| 7.1, 7.2; `supConv`, `isSquareIntegrableFiltration_supConv` | two lines; 1_ℓ ∗ 1_ℓ; X, −X; const | const_1; ℓ on (0, 2] both sides; N₀ = ⊥ against ⊤; x_(c′−c) | true | none |
| 8.1 | two lines, ℓ₃ | 1/2 + 0 ≥ 1/2 + 0; 1/2 > 0; d² = 1 = rd | true | none |
| 8.2; `degreeIntegral`, `degreeIntegral_add_le` | deg = val; val²; −val²; constants; β₁ < 0 | equality; 1/2 ≤ 1; −1/2 ≤ −1 fails as the Check says; c·deg(⊤) additive; Abel summation uses equality on the full grid | true | none |
| 8.3; `integral_mul_add_integral_mul_le` | z = 1_(ℓ₁), 1_(ℓ₃), shift_(−1)(1_(ℓ₃)) | 1/2 = 1/2; 0 < 1/2; −1 ≤ −1/2 | true | none |
| 9.1–9.4; `matrixAct`, `IsSubmoduleSystem`, `distLattice`, `IsSystemHom`, `IsCongruencePreorder` | W = 0; ι = ∅; ℤ/4; ℤ/2 × ℤ/4; rectangle products | Sub(1) = {0, 2W, W}; (1,0) ↦ (1,2); dimensions 1 and 2 | true | none |
| 10.1, 10.2; `IsMeasuredSystem`, `IsFiniteMassSystem`, `rel_map_bot_add_rel_inf_ker` | field; K[x]; rel ≡ 0; char 2 | 1 = 1 + 0 and 1 = 0 + 1; all derived inequalities rederived without subtraction | true | C02 |
| 10.3; `IsFiniteMassSystem.isContinuousRankLattice` | ι = ∅; finite length | total rank 0 = 0·mass | true | none |
| 11.1–11.3; `exists_surjective_isSystemHom` | ψ inclusion; ψ ≡ F^ι; ≼ total; ≼ inclusion | K = 0; K = F; N = 0; φ injective | true on these; route outlined | none |
| 11.4–11.6 | [0,1] with a_(n,i) = ⊥ for n < i; unbounded masses; c = 0 | t_n = {i > n}, b = ⊥, coordinatewise join ⊤ of val 1; rel(W,0) = ∞; P = 0 | true | none |
| 12.1–12.5 | V = 0; K × K; K[x]_(≤3)/K[x]_(≤1); V ⊇ ℓ ⊇ 0; 𝒰 = {ℓ} | mass 2; mass 2; ℓ′ ↦ V/ℓ × 0, ℓ ↦ 0 × ℓ; {0, ℓ, K²} from the form (X ⊗ ℓ) ⊕ (Y ⊗ ℓ′), Y ⊆ X | 12.1 Check needs V ≠ 0 | R01 |
| 13.1–13.3 | n = 0; n = 2; V ⊗ V′; mass 2 | ρ(e₁₁) = 1/2; rd of graphs = (mass + ρ) − (mass − ρ) = 2ρ; dim(A′ ⊗ B′); mass = mass² | Checks need nonzero spaces | R01 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 (projection lattice, Vigier, Kaplansky's parallelogram law) | yes, on main | yes | "Prove Vigier's monotone convergence theorem…", "Kaplansky's parallelogram law p∨q−p ~ q−p∧q" |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes | in part | owns the tracial predicate; normality as sup-preservation is in V4.Core (C01) |
| 1.4(c) | VonNeumannAlgebras Layer 5 (exists_faithful_tracialState, every trace value in [0, 1]) | yes | yes | both in the II₁ paragraph of Layer 5 |
| 1.4(c), Scope | VonNeumannAlgebras V5.LatticeFinite | yes | yes | "P(M) is modular ↔ M is finite"; cited as owner, not used |
| Scope | VonNeumannAlgebras Layer 2 (measure algebra of a finite measure) | yes | yes | not used |
| 4.1, Scope | CopulasAndDependenceBounds | yes, on main | yes | copulas are measures there (`IsCopula`); comparison only |
| 8.2 | MatroidOptimization 4.2–4.3; CooperativeGames 2.3 | yes, on main | yes | comparison only |
| Scope | PadicFamilies ("open-submodule system") | yes | yes | disambiguation only |

Pinned declarations: 54 Mathlib names of the supplier contracts opened in the files the README names, all present; Tau Ceti `TauCeti.FiniteMeasuredSets` with `instGeneralizedBooleanAlgebraSeparationQuotient`, `mk_le_mk_iff`, `mk_eq_mk_iff_ae_eq`, `dist_mk_mk`, `TauCeti.IsSubmodular` and `TauCeti.RankDegree` (ℕ-valued rank, `rank_strictMono`, `rank_sup_add_rank_inf`) present in the files named.

Dependency check output: `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`. No UPWARD or CYCLE line. The package makes no supplier addition and states no gap.

## Verified sound

- 34 declarations read and matched to their README sections; no `set_option`, no `lemma`, no sorry'd data (the only definitions with bodies are `rankDist`, `relRank`, `SquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `distLattice` and the `BoundedOrder` instance, all real).
- 47 targets read; every Check recomputed (116 Check items; three of them, with the statement of 1.4(a), need the hypothesis of R01).
- Headlines of the Summary (four groups, 17 Lean statements): all stated; none forced through a stand-in. Padding probe: one near-trivial declaration (C02).
- Locators: Li21 Definition 3.1 and Theorem 3.3, Loc10 Definition 3 and Lemma 4 read at their places; 59 distinct AAC26 files cited, all present in the cache; statements opened for 1.1 (the definition), 9.1, 9.3, 10.1, 8.2, 11.2 and 13.3 and compared with the README's hypotheses (finite range and a sublattice in 8.2; congruence preorders on distinguished subspaces and R in the lowest universe in 11.2; independence without a mass hypothesis in 13.3): all agree with what the README says of them.
- Sibling citations: 8 checked (table above). Ownership by object searched in the open roadmaps and on main for rank distances, bivariate survival functions, two-chain identities, submodule systems, Sylvester rank functions and pp-definable subgroups: no second owner.
- The pull request changes only the package folder.

Source independence: 9 passages compared with 3 sources (the definitions of 1.1, 9.1, 9.3, 10.1 and the statements of 8.2, 11.2, 13.3 against AAC26; 10.1 against Li21; 1.1–1.2 against Loc10), none shared: AAC26 is Lean code and the README is prose; largest share AAC26, 114 of 117 locators; contents compared with AAC26's folders (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, five folders against thirteen layers, with Layers 1, 3, 6, 8, 11, 12 and 13 each drawing on two or more folders.

Research link: Layers 9–13 are the measured submodule systems of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, unrefereed); relative sizes are compared with Li's bivariant Sylvester rank functions (2021) and the rank distance with valuation metrics (Lochmann, 2010). Rests on the README's References and the three texts read.

## Not verifiable

- 11.2 and 11.5(a) are outlined, as the Conventions say; the witness construction and the elimination lemma were not rechecked beyond the source's statement of the theorem and the four boundary instances above.
- The source statement behind 8.3 was not located in the cited files; the README's route from 8.1 and 8.2 was checked instead.
- ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels and EntropyProfilesAndGaussianModelsPartII could not be read (C03), nor the texts of the three planned consumers, whose package folders hold only target files; the section lists under "Downstream consumers" were not checked against them.
- No Lean was elaborated in this pass; signatures were read from the file and from the elaborated types supplied with it.

## Source issues

- none

## For the human reviewers

- **Scope.** 114 of 117 source locators point to AAC26, which the README's References describe as machine-written and unrefereed (a Lean repository, commit 91ea0fd); Li21 and Loc10 are comparisons on which no statement rests.
- **Licence.** `Suggested.lean`'s structures follow AAC26's definitions field for field under other names (its RealValuedLattice.lean, SystemsOfSubmodules.lean, MeasuredSubmoduleSystem.lean, and the theorem of FramePre.lean); `sources.toml` records the repository as Apache-2.0.
- **Scope.** Three roadmaps named as owners of excluded subjects (line 1317 of the README) exist only as board targets that this pass could not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6887fa1faab9d84880d8b41ad28fffa6ab27608a", "job": "RT-ContinuousRankLatticesAndFiltrations~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
