<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37004#issuecomment-7800472654 -->
Red team round 2 pass a (claude) of a0a5aef

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources (12 with AAC26: the definitions of 1.1, 3.1, 9.1, 9.3, 9.4 and 10.1, and the statements of 8.2, 8.3, 11.2, 11.6, 13.1 and 13.3; the prose of 10.1 with Li21 Definition 3.1 and Theorem 3.3; the prose of 1.1 and 1.2 with Loc10 Definition 3 and Lemma 4), none shared: AAC26 is Lean code and the README is prose in its own words; largest share AAC26, 114 of 118 locators; contents compared with AAC26's folders (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, five folders against thirteen layers, Layers 1, 2, 3, 8, 10, 11 and 12 each drawing on two or more folders and no layer being a folder.

**Research link:** Layers 9–13 are the measured submodule systems of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, machine-written, unrefereed), Layers 3–8 its L² filtrations; relative sizes are compared with Li's bivariant Sylvester rank functions (Li21), the rank distance with Lochmann's valuation metrics (Loc10). Rests on the README's References and the three texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and two format notes, none blocking. Every repair of round 1 is in
place at this head and none introduced an error. The full pass was run again on all 47 sections and
all 33 declarations; no stated result, route or Check was refuted outside the degenerate case of C01.

Source independence: 16 passages compared with 3 sources (12 with AAC26: the definitions of 1.1, 3.1, 9.1, 9.3, 9.4 and 10.1, and the statements of 8.2, 8.3, 11.2, 11.6, 13.1 and 13.3; the prose of 10.1 with Li21 Definition 3.1 and Theorem 3.3; the prose of 1.1 and 1.2 with Loc10 Definition 3 and Lemma 4), none shared: AAC26 is Lean code and the README is prose in its own words; largest share AAC26, 114 of 118 locators; contents compared with AAC26's folders (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, five folders against thirteen layers, Layers 1, 2, 3, 8, 10, 11 and 12 each drawing on two or more folders and no layer being a folder.

Research link: Layers 9–13 are the measured submodule systems of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, machine-written, unrefereed), Layers 3–8 its L² filtrations; relative sizes are compared with Li's bivariant Sylvester rank functions (Li21), the rank distance with Lochmann's valuation metrics (Loc10). Rests on the README's References and the three texts read.

## Round 1 repairs, verified at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a finding 1 and pass b finding 1 (P2): "total rank 1", "mass 1", "copy of ℝ" at the zero space | repaired | 1.4(a), line 140: "For V ≠ 0, normalised dimension dim/dim V gives total rank 1", with the new Check "The zero space in (a)" (line 160); 12.1, line 1120: "For a nonzero finite-dimensional space V"; 13.2, line 1248: "For n ≥ 1"; 13.3, line 1269: "For nonzero finite-dimensional spaces V, V′"; 6.2, line 553: "when val(⊤) > 0 the constants form a closed copy of ℝ, and when val(⊤) = 0 they all coincide". Recomputed: V = 0 gives a one-point lattice of total rank 0; V = K gives 1; val(⊤) = 0 gives d ≡ 0. The same degenerate case survives in two neighbouring Checks (C01). |
| pass a C01: normality cited from V4.Normality | repaired | line 148: "normality, which VonNeumannAlgebras V4.Core defines as preservation of bounded increasing nets"; the *Needs* line (152), the list "Stated elsewhere" (1337) and the contract (1376–1377) agree. Checked in `TauCetiRoadmap/VonNeumannAlgebras/README.md`: V4.Core states normality by bounded increasing positive nets and names `IsNormalFunctional`; V4.Normality says it owns the tracial predicate. |
| pass a C02 and pass b C02: rank–nullity declaration is three rewrites | repaired | the declaration is gone from `Suggested.lean`; its module docstring (lines 17–20) and the Conventions (line 47) say that 10.2 keeps the statement; 10.2 (line 894) still states it. |
| pass a C03: excluded subjects assigned to roadmaps that do not exist | repaired | line 1318: "planned for later roadmaps of the source family (… and roadmaps planned under the names …)". The two named first have package folders on the board; the other three are named as planned names only. |
| pass a N01 and pass b N01: *Needs* omissions | repaired | 8.1 (line 691) and 6.4 (line 585) list 3.2; 3.4 (line 316) marks the power map as a forward example; 4.3 (line 408) marks 5.1(c) as a forward reference; the guide (line 23) adds "apart from one Check of 10.3". |
| pass b C01: Mathlib has the square-matrix action | repaired | Conventions, line 30, and the Mathlib contract, line 1364. Opened at the pin: `Matrix.Module.matrixModule` in `Mathlib/LinearAlgebra/Matrix/Module.lean` is the scoped instance `Module (Matrix ι ι R) (ι → M)` under `[Fintype ι] [DecidableEq ι]`, with `(N • v) i = ∑ j, N i j • v j`, the formula of `matrixAct` for κ = ι. |

No repair introduced an error: the new Check of 1.4, the split Check of 6.2, the forward-reference sentences of 3.4 and 4.3 and the sentence on `Matrix.Module.matrixModule` were each recomputed or opened (table below).

## C01 — The Checks of 6.1 and 6.3 say that the values ⊥ of const_(−1/n) at level 0 do not converge to the value ⊤ of const_0; for val(⊤) = 0 they do

The Check of 6.1 (line 534) concludes "levelwise convergence fails at a = 0", and the second Check of 6.3 (line 569) that "the values ⊥ of x_n do not converge to the value ⊤ of the limit". Both use rd(⊥, ⊤) = val(⊤) > 0. In the one-point lattice, which the README admits (1.1, Check "Degenerate"; 3.1, Check "Total rank 0"), ⊥ = ⊤ and the convergence holds at every level. This is the case that the Check of 6.2, two paragraphs away, now separates ("when val(⊤) = 0 they all coincide"), so the three Checks on the constants read differently. No statement depends on it. Add "for val(⊤) > 0" to both Checks; then rd(⊥, ⊤) = val(⊤) > 0 at a = 0 and the two sentences are true as written.

## N01 — The source line of 13.3 would say that the source defines independence over a field

AAC26 defines independence for a finite-mass system over a field (BinaryFormFiltrations/LocalConditionsAtPoints/Indep.lean, AAC26 line 19 of that file); 13.3 defines it over a commutative ring. The definition and (a), (b) are sound at that generality (W ⊠ W = W gives mass = mass² over any ring); the sentence "The source states independence without the mass hypothesis" would add "and over a field".

## N02 — `sources.toml` gives Li21 the year 2019 while the README cites the 2021 journal volume and arXiv v2

The key and the README say 2021; the manifest's `year` is that of the first arXiv posting. One of the two would be chosen.

## The adversarial pass: computed instances

"Two lines" is K² with normalised dimension, distinct lines ℓ₁, ℓ₂, ℓ₃, x = 1_(ℓ₁), y = 1_(ℓ₂). The file `Suggested.lean` has no `variable` or `include` line: every binder is in the declaration's own signature.

| statement (README; Lean) | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 definition, modularity; `IsRealValuedLattice`, `IsContinuousRankLattice`, `isModularLattice` | pentagon; subgroups of ℤ with val(nℤ) = Σ_p 2^(−p)2^(−v_p(n)); ℚ ∩ [0,1]; one point | pentagon: val(a) = val(1) + val(0) − val(b) = val(c), a < c; on 2ⁿℤ the weighted val tends to Σ_(p≠2) 2^(−p) > 0 = val(0); one point: total rank 0 | true; (iv) independent of (i)–(iii) | none |
| 1.2(a)–(c); `rankDist`, `relRank`, `exists_metricSpace` | [0,1] with (0.1, 0.6, 0.3, 0.9); two lines with a = b′ = ℓ₁, a′ = b = ℓ₂ (dimension) | 0.3 + 0.2 = 0.5 = 0.2 + 0.3; 0 + 0 ≤ 2 + 2; route (c) with c = a′ then c = b adds to the claim | true | none |
| 1.3(a)–(e); `completeSpace`, `exists_isLUB`, `isLUB_inf_image`, `isGLB_sup_image` | D = ∅ in both Lean statements; [0, 1/2); three lines; ℕ; [1/4, 1/2] | D = ∅: s = ⊥, b ⊓ ⊥ = ⊥, and s = ⊤, b ⊔ ⊤ = ⊤; ℓ₃ ⊓ (ℓ₁ ⊔ ℓ₂) = ℓ₃ against 0; total rank 1/4 | true | none |
| 1.4(a)–(c) and the new Check | V = 0; V = K; ℤ; M₂(ℂ); counting measure on two points; Lebesgue on ℝ; μ not σ-finite in (b) | 0/0 with total rank 0; 1; no val; 0, 1/2, 1; card/2; classes of [0, n] unbounded; (iii) and (iv) by continuity from below and above on sets of finite measure | true | none |
| 2.1 staircase | m = 1; [0,1] with u = (0.8, 0.3), w = (0.5, 0.9); pentagon u = (c, a), w = (b, 1) | u₁ ⊓ w₁ both sides; max(0.5, 0.3) = 0.5 = min(0.8, 0.5, 0.9); a against c | true; modularity needed | none |
| 2.2 meet formula | s = ∅; two lines with s = {(2,1), (1,2)}, t = {(2,2)}; E(v) = ⨆_i u_i ⊓ w_i(v) | ⊥ = ⊥; E(s) = K², E(t) = 0, right side 0; each e(p) with p₁ = α_i is below u_i ⊓ w_i | true | none |
| 3.1; `IsSquareIntegrableFiltration`, `SquareIntegrableFiltration` | square-integrable X; Cauchy X; [X > a] for X = 0; val(⊤) = 0 | ∫ a μ(X ≥ a) da = E[(X⁺)²]/2; a·(πa)^(−1) not integrable; meet of earlier values ⊤; one filtration | true | none |
| 3.2 | 1_⊤, 1_⊥, shift of a constant; one-point L with p = 1 | const_1, const_0, const_(c+e); the constant filtration | true | none |
| 3.3 | s + c; constant c; ts with t > 0 and t = 0; clamp; θ + δ⌊(s − θ)/δ⌋; −s; s³; tail bound for a < min(φ(0), 0) | [a − c, ∞); ℝ or ∅; [a/t, ∞), const_0; [a, ∞) on (−A, A]; [θ + δ⌈(a − θ)/δ⌉, ∞); ⊤ at every level; E[X⁶] = ∞; b = a/C + 1 lies in U_a | true | none |
| 3.4 | u ↦ (u ⊓ a) ⊔ b; doubling; f ≡ ⊤; √u with x_a = a^(−3) | C = 1 by 1.2(c); C = 2; (4) fails; ∫ a·a^(−3/2) da = ∞ | true | none |
| 4.1; `existsUnique_measure_Ici_prod_Ici` | products; F(max(a, b)); indicator of {a + b ≤ 0, a ≤ 1, b ≤ 1}; 1 − σ(a) − σ(b); e^(−a)·1_(b ≤ 0) (unbounded); joint from separate left-continuity; the coupling Y | rectangle sum 1 − 1 − 1 + 0 = −1; G(3, 3) ≈ −0.905; tails hold and the measure is infinite, so boundedness is needed; G(a_n, b_n) − G(a, b_n) ≤ G(a_n, b₁) − G(a, b₁) → 0; {Y ≥ b} = ⋂_(c<b) {u < g_c} | true | none |
| 4.2; `IsJointRankMeasure`, `existsUnique_isJointRankMeasure` | two lines; x = y = 1_ℓ | Q(1,1): 0, Q(1,0) = Q(0,1): 1/2, Q(0,0): 1, so ν = (δ_(1,0) + δ_(0,1))/2; (δ_(0,0) + δ_(1,1))/2 | true | none |
| 4.3(a)–(e) | two lines; constants; T ≤ S in (e) | ν([1, ∞) × (−∞, 1)) = 1/2 = rel(ℓ₁, ℓ₂); M(x, y) = 0, M(x, x) = 1/2; T ⊓ x_a and S ⊓ x_(a′) meet in T ⊓ x_(a′), join below S ⊓ x_a | true | none |
| 4.4 | x = 1_ℓ, φ = 2s, ψ = id; shift | (δ_(0,0) + δ_(2,1))/2; m + c·val(⊤) | true | none |
| 5.1; `filtrationDist`, `filtrationDist_sq_eq_integral` | constants; shift; two lines; the negative half of (c) | val(⊤)(c − e)²; c²·val(⊤); 1/2 + 1/2 = 1 = rd(ℓ₁, ℓ₂); μ(s < a) and μ(s ≤ a) differ at countably many a | true | none |
| 5.2 | const_0, const_c; two lines | abs(c)·val(⊤) both sides; 1 = 1·1 | true | none |
| 5.3; `exists_metricSpace_filtrationDist` | const_0, const_1, const_2 at val(⊤) = 1; pair (sr, tr) | 4 = 1/(1/2) + 1/(1/2); ∫ I(x, y, sr) dr = (1/s) ∫ I(x, y, r) dr | true | none |
| 6.1, 6.3 | const_(−1/n) → const_0; 𝒮 = {⊥, ⊤}; val(⊤) = 0 | d = val(⊤)^(1/2)/n; rd(⊥, ⊤) = val(⊤) at a = 0, which is 0 in the one-point lattice | statements true; two Checks need val(⊤) > 0 | C01 |
| 6.2, 6.4; `completeSpace_and_dense_finite_range` | uniform variable, δ = 1/n; val(⊤) = 0; the dominating function | 1/(3n²); one filtration; abs(s − g(s)) ≤ abs(s) + δ in the three cases of the clamp | true | none |
| 7.1; `supConv`, `isSquareIntegrableFiltration_supConv` | two lines; 1_ℓ ∗ 1_ℓ; X uniform, Y = −X | join K² for c′ < 1 and 0 for c′ > 1, so const_1; (δ₀ + δ₂)/2, the measure of 2·1_ℓ; N₀ = ⊥ against (x ∗ y)₀ = ⊤ | true | none |
| 7.2 | x ∗ const_c; val(⊤) = 2, y = const_1 | inner join over b ≥ c′ − c is x_(c′−c); m = 2, shifts give 0 and −2 = 2(1 − 2) | true | none |
| 8.1 | two lines; z = 1_(ℓ₃); deg = val in ID | 1/2 + 0 ≥ 1/2 + 0; 0 + 0 < 1/2; ID_val = m | true | none |
| 8.2; `degreeIntegral`, `degreeIntegral_add_le` | deg = val; −val²; deg ≡ 1; ties in β + γ; levels c ≤ 0; which grid points enter N_(c′) | equality; −1/2 against −1; divergence; an initial segment is an upper set because β, γ are strictly increasing; g(all) = Σ w gives the bound for c ≤ 0; N_(c′) = F({β + γ ≥ c′}) | true | none |
| 8.3; `integral_mul_add_integral_mul_le` | z = 1_(ℓ₁); z = 1_(ℓ₃) | 1/2 + 0 = 1/2; 0 + 0 < 1/2 | true | none |
| 9.1, 9.2; `matrixAct`, `IsSubmoduleSystem`, `distLattice`, the `BoundedOrder` instance | ι = ∅; Sub(1) = {0, K} with Sub(2) = {0, K², diagonal}; rectangle products of K·(1,1) and K² | W^∅ = 0 = ⊤; every line K·(v₁, v₂) forced; dimensions 1 = 1·1 and 2 = 2·1 | true | none |
| 9.3; `IsSystemHom`, `IsCongruencePreorder` | kernel preorder; the six fields against the source's structure | A ≼ B iff φA ⊆ φB satisfies all six; same six conditions | true | none |
| 9.4 | ℤ/4; ℤ/2 × ℤ/4 with (a, b) ↦ (a, b + 2a); the normal form against the source | {0, {0, 2}, W}; (1, 0) ↦ (1, 2); U_j ∈ 𝒰 or ⊤, kernel of k, image under p | true | none |
| 10.1; `IsMeasuredSystem`, `IsFiniteMassSystem` | fields; K[x]; rel ≡ 0; each derived inequality from (i)–(iv) | mass 1; rel(W, 0) = ∞ with (iii) additive in [0, ∞]; complete and not strict; monotonicity, triangle and the four contractions rederived with no subtraction | true | none |
| 10.2 | A = K·(1,1), t = (1 1) in char ≠ 2 and char 2; ι = ∅ | 1 = 1 + 0; 1 = 0 + 1; rank(W^∅) = 0 | true | none |
| 10.3; `IsFiniteMassSystem.isContinuousRankLattice` | ι = ∅; finite length; the third conjunct | 0 = 0·mass; stationary chains; rel(A, B) = rel(A, A ∩ B) = rank(A) − rank(A ∩ B) by (ii), (iii) | true | none |
| 11.1 | ψ the inclusion; ψ ≡ F^ι; ι = ∅ | K = 0; K = F; ψ(0) = F^∅ = 0 | true | none |
| 11.2; `exists_surjective_isSystemHom` | inclusion; total preorder; universes | φ injective; φ(0) = φ(W), zero system; witnesses in the universe of W, free module in max u v | true as in the source, with the README's universe remark | none |
| 11.3 | rel ≡ 0; strict input; lifting an increasing sequence of N | zero system; isomorphism; replace A_n by A₀ + ⋯ + A_n | true | none |
| 11.4 | constants in [0,1]; a_(n,i) = ⊥ for n < i, ⊤ for n ≥ i; the diagonal choice | val 0 for each a_n, coordinatewise join of val 1, b = ⊥; on t_N: v_N − 1/N ≤ val_i(b_i) ≤ v_∞ + 1/N | true | none |
| 11.5 | field systems; unbounded masses; diagonal bound; an ultrafilter not closed under countable intersections | rank 1 of 2; rel(W, 0) = ∞; rel_i(B_i, A_(n,i)) ≤ r_∞ − r_n + 2/n; a family with empty intersection exists, hypothesis vacuous | true | none |
| 11.6 | complete strict input; rel ≡ 0; c = 0 | isometric image complete, dense, so onto; zero system; P zero and χ unique | true | none |
| 12.1 | field system to the zero system; GL(V), V ≠ 0 | rank 1 ↦ 0; mass 1 | true | none |
| 12.2 | K × K; empty product | mass 2, diagonal not distinguished; zero system of mass 0 | true | none |
| 12.3 | field system; K[x]_(≤3)/K[x]_(≤1); the upper limit of a sequence | itself; mass 2 in an ambient of infinite mass; replace B′ by B′ ∩ A^ι | true | none |
| 12.4 | V = K², V ⊇ ℓ ⊇ 0; n = 0; the telescoping sum | ℓ′ ↦ V/ℓ × 0, ℓ ↦ 0 × ℓ, meet of images V/ℓ × 0 against image 0 of the meet; empty J; Σ_j rank(S ∩ c_j^ι) − rank(S ∩ c_(j+1)^ι) = rank(S) | true | none |
| 12.5 | 𝒰 = ∅; 𝒰 = {ℓ}, also K = 𝔽₂ | {0, K}; subspaces stable under the stabiliser of ℓ are 0, ℓ, K² | true | none |
| 13.1 | K^n; ℤ/2 × ℤ/4; the zero endomorphism | End(K^n); idempotent excluded; graph W × 0, image of W under the column (1, 0) | true | none |
| 13.2 | e₁₁, e₂₂ at n = 2; limit of graphs | 1/2, 1/2, 1, 0; rd = (mass + ρ) − (mass − ρ) = 2ρ; first projection and rank are continuous | true | none |
| 13.3 | V ⊗ V′ with V, V′ ≠ 0; mass 2 | (A′ ⊗ V′^κ) ∩ (V^ι ⊗ B′) = A′ ⊗ B′, rank (dim A′/dim V)(dim B′/dim V′); mass = mass² fails | true | none |
| Conventions: `matrixAct` for κ = ι; supermodularity | t = [[0,1],[1,0]]; `TauCeti.IsSubmodular` | (w₂, w₁) both ways; f(a ⊔ b) + f(a ⊓ b) ≤ f(a) + f(b), so −f submodular is f supermodular | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 (projection lattice, Vigier's theorem, Kaplansky's parallelogram law) | yes, on main | yes | "Prove Vigier's monotone convergence…", "Kaplansky's parallelogram law `p∨q-p ~ q-p∧q`", both inside Layer 2 |
| 1.4(c) | VonNeumannAlgebras V4.Core | yes, on main | yes | normality as preservation of bounded increasing positive nets, `IsNormalFunctional`; it also notes that the zero algebra has no state |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes, on main | yes | "own the tracial predicate" |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes, on main | yes | `exists_faithful_tracialState` (also in that roadmap's Lean file) and "every trace value in [0,1]" |
| 1.4(c), Scope | VonNeumannAlgebras V5.LatticeFinite | yes, on main | yes | "`P(M) is modular ↔ M is finite`"; cited as owner, not used |
| Scope | VonNeumannAlgebras Layer 2 (measure algebra of a finite measure) | yes, on main | yes | not used |
| 4.1, Scope | CopulasAndDependenceBounds | yes, on main | yes | copulas are measures (`IsCopula`); no grounded or 2-increasing functions there; comparison only |
| 8.2 | MatroidOptimization 4.2–4.3 | yes, on main | yes | "4.2 The Lovász extension", "4.3 The base polytope"; comparison only |
| 8.2 | CooperativeGames 2.3 | yes, on main | yes | "2.3 Marginal vectors of convex games"; comparison only |
| Scope | PadicFamilies | yes, on main | yes | "open-submodule system" occurs there for another notion |

Dependency check on the README against the merge order: `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. VonNeumannAlgebras is on main and precedes this roadmap in the merge order. The package makes no supplier addition (`additions.json` is empty) and states no gap.

Ownership against open work: searched, by object, the roadmaps on main and the open roadmap pull requests at their heads for real-valued or metric lattices and rank distances, 2-increasing and bivariate survival or distribution functions, submodule systems and Sylvester rank functions, sup-convolution and the staircase identity, positive-primitive subgroups, and rank functions on regular rings; and the pinned Mathlib and Tau Ceti for Stieltjes measures in two variables. No second owner; the hits use the words for other objects (a bivariate normal distribution function, lattice fields, open-submodule systems). No declaration of `Suggested.lean` carries the name of a declaration in another roadmap.

## Verified sound

- README: all 1384 lines read; 47 numbered sections and the definition opening Layer 8; every Check recomputed (table above). Headline theorems of the Summary: four groups, all stated in `Suggested.lean` by 16 theorems, except rank–nullity, which the module docstring names with the reason (it is three rewrites from the axioms).
- `Suggested.lean`: all 401 lines read; 33 named declarations and one instance (16 theorems, 8 structures, 8 definitions and one abbreviation, all with real bodies). No `variable`, no `set_option`, no `lemma`, no sorry'd data; each declaration compared with its README section: binders and generality agree. No padding found by the one-tactic probe. No Lean was run in this pass.
- Pinned declarations: the 58 Mathlib names of the contracts were located in the files the README names, all present; Tau Ceti `TauCeti.FiniteMeasuredSets` with `instGeneralizedBooleanAlgebraSeparationQuotient`, `mk_le_mk_iff`, `mk_eq_mk_iff_ae_eq`, `dist_mk_mk` (the real measure of the symmetric difference), `TauCeti.IsSubmodular`, and `TauCeti.RankDegree` (ℕ-valued `rank`, `rank_strictMono`, `rank_sup_add_rank_inf`) present with the stated content. No pinned declaration proves a target.
- Source locators: all 59 AAC26 files the README cites are in the cache at the pinned commit. Statements opened and compared in 16 of them: RealValuedLattice (1.1), L2Filtration (3.1, the formula of 5.1), CompStep (3.2, 3.3, the formula of 7.1), JointRankMeasure (4.2, Layer 8's integrated degree), MixedMoment (5.1(a), (b); 4.4; 7.1; the statements of 8.2 and 8.3), ProdIdentity and DegIdentityTopIdentityGt (8.1, 8.3), FramePre (8.2), SystemsOfSubmodules (9.1–9.4), SizeBound (9.4(a)), MeasuredSubmoduleSystem (10.1), SurjectiveIff (11.2), WittVector (11.6), KillScalar (13.1), ExistsLimSig (13.2), FiniteMassSubmoduleSystemLaxHom (12.3, 12.4), Indep (13.3). The statement behind 8.3, which round 1 could not locate, is in MixedMoment.lean (AAC26, that file, line 44) and ProdIdentity.lean (line 93), with the README's hypotheses: x and y of finite range, z arbitrary. Li21 Definition 3.1 and Theorem 3.3 (Li21 lines 231–244, 290) and Loc10 Definition 3 and Lemma 4 (Loc10 lines 129–146) read at their places; the README describes each correctly.
- Sibling citations: 10 checked (table above), all resolve on main.
- Policy: the pull request changes only the package folder and its reports; no pull-request number, process narrative, machine path, `line N` locator or gap in the README or the Lean file.

## Not verifiable

- 11.2 and 11.5(a) are outlines, as the Conventions say. The statement of 11.2 was compared with the source's theorem and its hypotheses; the elimination argument (DepthConj.lean, ElimInr.lean) was not rechecked.
- The other 43 AAC26 files were confirmed present but their statements were not compared one by one; their sections were checked mathematically.
- That the universe-general form of `exists_surjective_isSystemHom` follows from the source's argument (R in the lowest universe there) was checked only as bookkeeping: the witnesses live in the universe of W and the free module on them in the larger universe.
- The planned consumers (ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals) are board packages at the target or design stage; the section lists under "Downstream consumers" are plans and were not checked against a text.
- Whether the published version of Li21 keeps the arXiv numbering (the README cites the arXiv numbering and says so).

## Source issues

- none

## For the human reviewers

- **Scope.** 114 of 118 source locators point to AAC26, which the README's References call machine-written and unrefereed (a Lean repository, commit 91ea0fd); Li21 and Loc10 are comparisons on which no statement rests.
- **Licence.** The structures of `Suggested.lean` restate, renamed, AAC26's `RealValuedLattice`, `IsL2Filtration`, `SubmoduleSystem`, `Hom`, its congruence structure and `MeasuredSubmoduleSystem` field for field; `sources.toml` records the repository as Apache-2.0 and says no line is reused.
- **Licence.** `sources.toml` records AAC26 as `author-page` with authors Alpöge and Sutherland; the repository belongs to the editor of the readable edition. Whether that host class is right is a human's reading.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a0a5aef02eda130600147b1938592f8986fcae3f", "job": "RT-ContinuousRankLatticesAndFiltrations~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
