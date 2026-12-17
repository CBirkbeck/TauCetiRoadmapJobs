# Review of ContinuousRankLatticesAndFiltrations (pull request #6941 at 326b1b4)

**Verdict:** accepted

**Summary.** Accepted: no headline, sampled section, Check or companion Lean statement was found false, vacuous, overclaimed or missing a hypothesis, and every supplier citation resolves on main. The head is the one the previous review read, so its three small corrections (the locator of 5.2, the part of 1.3 cited in the route of 4.2, the locator for commutativity in 7.2) and its one format note (a Check of 2.2 that cannot fail) still stand; none blocks. Two questions, on the licence of the source formalisation and on the unrefereed main source, are left for the human reviewers.

## C01 — 5.2 cites a source file that does not contain the levelwise L¹ bound

A reader who opens the one file cited for 5.2, "(AAC26, SS/L2Filtrations/DistIdentity.lean.)", finds the moment identities of 5.1(c) and 7.2(c) (for instance d² = M(x,x) + M(y,y) − 2M(x,y), AAC26 DistIdentity.lean line 40) and nothing on ∫ rd(x_a, y_a) da. The identity ∫ rd = ∫ abs(s − t) dν and the bound by val(⊤)^(1/2)·d are in SS/L2Filtrations/IntOfRealOfNonpos.lean (lines 93 and 113 of that file). Cite IntOfRealOfNonpos.lean for 5.2, beside or instead of DistIdentity.lean.

## C02 — The route of 4.2 attributes left-continuity to the wrong part of 1.3

The left-continuity bullet (line 373) says it "comes from (2) and the codirected law of 1.3(d)". The codirected law of 1.3(d) is b ⊔ ⨅ a_i = ⨅ (b ⊔ a_i), a statement about joins, and this step uses no join: x_a ⊓ y_b = ⨅_(c<a) (x_c ⊓ y_b) is (2) with associativity of meets, and "whose val is the limit" is the codirected half of 1.3(b). The route of 7.1 cites "Codirected meets (1.3(b))" for the same step. Replace "the codirected law of 1.3(d)" by "the codirected half of 1.3(b)".

## C03 — No file cited for 7.2 contains the commutativity of 7.2(a)

7.2 cites CompStep.lean, MulMemOfReal.lean, AddIdentity.lean and JointRankMeasure.lean. AddIdentity.lean has x ∗ const_c = shift_c(x) (line 30), but x ∗ y = y ∗ x is in none of the four: it is stated in SS/L2Filtrations/MixedMoment.lean (line 30). Add MixedMoment.lean to the locator of 7.2.

## N01 — The "Two lines" Check of 2.2 cannot fail

With t = {(2, 2)}, E(t) = ℓ₁ ⊓ ℓ₂ = 0 and every term on the right is x(2) ⊓ y(2) = 0, so both sides vanish in any lattice. A pair with a nonzero value would test the formula: s = {(2, 1), (1, 2)} and t = {(2, 1)} give E(s) ⊓ E(t) = K² ⊓ ℓ₁ = ℓ₁ on the left and (x(2) ⊓ y(1)) ⊔ (x(2) ⊓ y(2)) = ℓ₁ ⊔ 0 = ℓ₁ on the right.

## Verified sound

Previous review (same head, no finding; three small corrections and one format note): C01, C02, C03 and N01 were each checked again against the text and the source and are not repaired, since the folder did not change; they are restated above.

| target | instances tried | roadmap side | computed / source side | result |
|---|---|---|---|---|
| Headline 1 / 1.1–1.2 | pentagon; subgroups of ℤ with val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)) | no val; (iv) independent | (i) forces val(a) = val(c); along 2ⁿℤ limit Σ_(p≠2) 2^(−p) > 0 = val(0) | agree |
| 1.3 (sampled) | D = ∅ in the Lean distributive laws; ℕ without ⊤; three lines in K² | IsLUB ∅ (b ⊓ ⊥); no join; ℓ₃ vs 0 | ⊥ = b ⊓ ⊥; val unbounded; ℓ₃ ⊓ (ℓ₁ ⊔ ℓ₂) = ℓ₃ ≠ 0. AAC26 DirectedPartialSups.lean lines 164, 170, 208, 294, 299, 346 | agree |
| 1.4 (sampled) | M₂(ℂ); ℓ∞ on two points; V = 0; Lebesgue on ℝ | val 0, 1/2, 1; half cardinality; rank 0; no ⊤ | same values; τ(p∨q) − τ(p) = τ(q) − τ(p∧q) from the parallelogram law; library names opened | agree |
| 2.1 | chain u = (0.8, 0.3), w = (0.5, 0.9); pentagon; step m − 1 → m | 0.5 = 0.5; a ≠ c | max(0.5, 0.3) = min(0.8, 0.5, 0.9); two uses of the modular law give A ⊓ (u_m ⊔ w_(m−1)) ⊓ w_m | agree |
| 2.2 (N01) | s = {(2,1),(1,2)}, t = {(2,2)} and t = {(2,1)} | 0 = 0 | 0 = 0 trivially; ℓ₁ = ℓ₁ for t = {(2,1)}; w_i(v) increasing, comparable | agree; N01 |
| 3.1 (sampled) | X Cauchy; [X > a] at X = 0; val(⊤) = 0 | (5) fails; (2) fails; one filtration | a·μ(X ≥ a) → 1/π; meet at 0 is ⊤ ≠ ⊥; ⊤ = ⊥. AAC26 L2Filtration.lean lines 26–32, same six conditions | agree |
| 3.2 (sampled) | 1_⊤, 1_⊥, shift_c(const_e); left-continuity of const_c at c | const_1, const_0, const_(c+e) | a − c ≤ e iff a ≤ c + e; ⨅_(b<c) = ⊤. AAC26 CompStep.lean lines 22–28, 137 | agree |
| 3.3 (sampled) | U_a for shift, constant, dilation, clamp, floor map; φ = −id; density abs(s)^(−4) | x_(a−c); ⊤/⊥; x_(a/t); truncation; x at θ + δ⌈(a − θ)/δ⌉ | each U_a computed, floor ≥ u iff s ≥ ceiling; U_a = (−∞, −a]; E[X⁶] = ∞. CompStep.lean lines 59–64, AddIdentity.lean lines 74–96 | agree |
| 3.4 (sampled) | doubling in K²; f ≡ ⊤; f = √ on [0,1] with x_a = a^(−3) | C = 2; (4) fails; (5) fails | dim(U × U) = 2 dim U; meet ⊤ ≠ ⊥; ∫ a·a^(−3/2) da = ∞. AAC26 CompStep.lean lines 50–55, 93–96, same hypotheses | agree |
| Headline 2 / 4.1 | joint left-continuity from separate; staircase G; 1 − σ(a) − σ(b) | exactly one ν; rectangle sum −1; G(3,3) ≈ −0.905 | G(a_n,b_n) − G(a,b_n) ≤ G(a_n,b₁) − G(a,b₁) → 0; 1 − 1 − 1 + 0 = −1; 1 − 2σ(3) = −0.905 | agree |
| 4.2 (sampled; C02) | rectangle inequality; two lines, normalised dimension | ν = (δ_(1,0) + δ_(0,1))/2 | (x_(a′) ⊓ y_b) ⊓ (x_a ⊓ y_(b′)) = x_(a′) ⊓ y_(b′); quadrant values 0, 1/2, 1/2, 1. AAC26 JointRankMeasure.lean line 20, MemLpGtMeasure.lean lines 24, 65 | agree; C02 |
| 5.1 / 5.3 (headline) | constants; two lines; const_0, const_1, const_2 | val(⊤)(c − e)²; d² = 1; 4 = 2 + 2 | 2∫_0^∞ max(u − r, 0) dr = u²; ∫ (s − t)² dν = 1; d²/s + d²/t at s = t = 1/2 | agree |
| 5.2 (sampled; C01) | const_0, const_c; two lines | abs(c)·val(⊤); 1 = 1 | ∫ rd = abs(c)·val(⊤) = val(⊤)^(1/2)·abs(c)·val(⊤)^(1/2); ∫ abs(s − t) dν = 1. AAC26 IntOfRealOfNonpos.lean lines 93, 113 | agree; C01 |
| 6.3 (sampled) | const_(−1/n) ≤ const_0 at a = 0; 𝒮 = {⊥, ⊤} | relation at 0 from left-continuity | values ⊥ at 0 for all n, limit value ⊤; AAC26 IsClosedBound.lean lines 31, 43 | agree |
| 6.4 (sampled) | X uniform, mesh 1/n; supports in [−A, A] | 1/(3n²); d² ≤ 2A·∫ rd | n·∫_0^(1/n) u² du = 1/(3n²); abs(s − t) ≤ 2A on the support. AAC26 LowStepFtopData.lean lines 167, 212 | agree |
| Headline 3 / 7.1 | two lines; 1_ℓ ∗ 1_ℓ; X and −X | const_1; 2·1_ℓ; N_0 = ⊥ but (x ∗ y)_0 = ⊤ | joins K² for c′ < 1, 0 for c′ > 1; pushforward (δ₀ + δ₂)/2; join of null classes | agree |
| 7.2 (C03) | x ∗ const_c; shift by −m(y) at total rank 2 | shift_c(x); m = −2 | ⨆_(b ≥ c′−c) x_b = x_(c′−c); 2 − 2·2 = −2. AAC26 MixedMoment.lean line 30 | agree; C03 |
| 8.1–8.3 (headline) | layer cake for M(1_S, x); greedy weights; deg = −val²; z = 1_(ℓ₃) | supermodular; ≤; −1/2 vs −1; 0 + 0 < 1/2 | ∫ t dσ = ∫_(a>0) val(S ⊓ x_a) − ∫_(a≤0) (val S − val(S ⊓ x_a)); g(D ∩ D_k) − g(D ∩ D_(k−1)) ≤ w(r_k) | agree |
| 9.1 (sampled) | Sub(1) = {0, K}, Sub(2) = {0, K², diagonal} | not a system | image of K under the column (1, 0) is K × 0. AAC26 SystemsOfSubmodules.lean lines 17–26, 31 | agree |
| 10.1 (sampled) | derived laws from (i)–(iv); rel ≡ 0; K[x] | monotone, triangle, contractions; not strict; mass ∞ | rel(A,B) = rel(A + B, B); rel(tA,tB) = rel(A, t⁻¹tB) ≤ rel(A,B). AAC26 MeasuredSubmoduleSystem.lean lines 17–36; Li21 Definition 3.1 (line 231) | agree |
| Headline 4 / 10.3 (sampled) | ι = ∅; finite length; 1.1(iii) from completeness | rank 0 = 0·mass; mass length(W) | W^∅ = 0; rel(B, A_n) = rank B − rank A_n → 0. AAC26 FiniteMassSubmoduleSystemSub.lean lines 26–33, 48, 56 | agree |
| 11.2 (headline) | kernel preorder; inclusion; total preorder | N ≅ P; φ injective; zero system | φ(W) ⊆ φ(0) forces W′ = 0; Lean universe max u v holds witnesses over R and subsets of W | agree |
| 11.6 (sampled) | c = 0; M complete and strict; rel ≡ 0 | P zero; φ isomorphism; N zero | rel_P(ψW, ψ0) = 0 gives ⊤ = ⊥; complete image is closed. AAC26 WittVector.lean line 165, Congr.lean lines 110–113 | agree |
| 12.4 (sampled) | V = K² ⊇ ℓ ⊇ 0; telescoping rank | ℓ′ ↦ V/ℓ × 0, ℓ ↦ 0 × ℓ; mass 2 | Σ_j rank(S ∩ c_j) − rank(S ∩ c_(j+1)) = rank S; images meet in V/ℓ × 0. AAC26 FiniteMassSubmoduleSystemLaxHom.lean lines 68–79, 135–143; SubBot.lean line 98 | agree |
| 13.2–13.3 | graphs f, g; W ⊠ W | rd = 2ρ(f − g); mass = mass² | (mass + ρ) − (mass − ρ); one-coordinate S ⊠ T = S ∩ T | agree |

- Source locators checked against the text: 15 sampled sections against 26 AAC26 files, plus MixedMoment.lean for C03; Li21 Definition 3.1 and Theorem 3.3 (lines 231, 290).
- Library declarations opened at the pins: 32 Mathlib names of the supplier contracts elaborate with `#check`, 19 file paths confirmed (for example `Submodule.height_strictMono` in `RingTheory/Length.lean`, `MeasureTheory.Measure.rnDeriv_le_one_of_le` in `MeasureTheory/Measure/Decomposition/RadonNikodym.lean`); Tau Ceti `FiniteMeasuredSets` (`dist_mk_mk`, `mk_le_mk_iff`, `mk_eq_mk_iff_ae_eq`, the separation-quotient instance), `IsSubmodular`, `RankDegree`.
- Cross-roadmap citations resolved on main: 11 (table below).
- `Suggested.lean` elaborates with `sorry` as the only warning (16 declarations); no `set_option`, no sorried data, no `lemma`. Each elaborated type was compared with its README statement: no lost binder, generality equal.
- One-tactic probe on a scratch copy (rfl, trivial, infer_instance, simp, simp_all, and simp_all after unfolding the six definitions): 16 of 16 statements stay open; nothing is padding.
- Duplication by object at the pins: no bivariate Stieltjes or quadrant-function theorem, no modular lattice from a real valuation, no submodule system or sup-convolution in Mathlib or Tau Ceti; no other roadmap declares any of the Lean names.
- The automatic checks passed on this head; nothing changes outside the folder.
- Dependency check: `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`.

Headline theorems (from the Summary): modularity, rank-distance metric and its completeness, joins and the two distributive laws (1.1–1.3); the survival-function theorem and the joint rank measure (4.1, 4.2); d² = ∫ (s − t)² dν, the metric, completeness and density (5.1, 5.3, 6.2, 6.4); convolution with its measures, superadditivity of integrated degrees and of mixed moments (7.1, 8.2, 8.3); distinguished lattices of a finite-mass system and congruence quotients (10.3, 11.2). All are statable at the pins and stated.

Downstream use: (ContinuousRankLatticesAndFiltrationsPartII, from "Downstream consumers") the L² filtrations form a complete metric space with d² = ∫ (s − t)² dν and finite-step filtrations dense, 5 clauses: filtration → 3.1 `IsSquareIntegrableFiltration`; ν_(x,y) → 4.2; d and its formula → 5.1; metric → 5.3; complete and dense → 6.2, 6.4.
Downstream use: (RealisationOfMatrixRankFunctionals) Sub(ι) of a finite-mass system is a continuous rank lattice carrying L² filtrations, 4 clauses: system → 9.1, 10.1; lattice Sub(ι) → `distLattice`; rank lattice, total rank, rel → 10.3; complete-lattice structure for filtrations → 1.3(d). Scratch statement elaborated: unique joint rank measure for two filtrations of Sub(ι); it needed only a `CompleteLattice` built from `IsContinuousRankLattice.exists_isLUB` keeping the given ⊔, ⊓, ⊤, ⊥, as 1.3(d) describes, and no further hypothesis.
Downstream use: (ContinuousRankLatticesAndFiltrationsPartII) M(z, x) + M(z, y) ≤ M(z, x ∗ y), 4 clauses: finite-step x, y → 3.2; z → 3.1; M → 4.2, 4.3; convolution → 7.1; inequality → 8.3.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 | yes, main | yes | Vigier's theorem with supremum = strong limit, complete projection lattice, Kaplansky's parallelogram law |
| 1.4(c) | VonNeumannAlgebras V4.Core | yes, main | yes | normality as preservation of bounded increasing positive nets, `IsNormalFunctional` |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes, main | yes | "own the tracial predicate" |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes, main | yes | `exists_faithful_tracialState`; every trace value in [0, 1] |
| 1.4(c), Scope | VonNeumannAlgebras V5.LatticeFinite | yes, main | yes | modular exactly when finite; not used, only deferred to |
| Scope | VonNeumannAlgebras Layer 2 (measure algebra) | yes, main | yes | finite measure algebra with metric μ(A△B), for L² separability |
| 4.1, Scope | CopulasAndDependenceBounds | yes, main | yes | it leaves the function-level characterisation aside in its own words |
| 8.2 | MatroidOptimization 4.2–4.3 | yes, main | comparison only | not a supplier |
| 8.2 | CooperativeGames 2.3 | yes, main | comparison only | not a supplier |
| Scope | PadicFamilies | yes, main | name clash only | — |
| 3.3, 4.4, Scope | ContinuousRankLatticesAndFiltrationsPartII | planned (merge order, later) | consumer only | named as continuing this roadmap, never as a supplier |

Overlap check: read CopulasAndDependenceBounds, VonNeumannAlgebras, MatroidOptimization and CooperativeGames (the three closest-roadmap lists are empty for this roadmap); nothing shared. Bivariate survival functions are owned here and declined by CopulasAndDependenceBounds; the general modularity theorem stays with VonNeumannAlgebras V5.LatticeFinite; the measure algebra is the Tau Ceti carrier.

Source independence: 20 passages compared with 3 sources (15 sampled statements and 5 further passages: the routes of 1.3(b), 4.1, 8.2, 11.2 and the docstring of `IsFiniteMassSystem`), none shared, AAC26 being Lean code without prose; largest share AAC26, 114 of 117 locators; contents compared with the folder structure of AAC26: independent (each of Layers 1, 6, 8, 10 and 11 draws on two or three of its folders, and 2.1, the general 4.1, 9.4(b) and 13.3 over a ring are not in it). The Lean definitions agree in content with AAC26's; see the human reviewers' section.

Research link: Rests on the README and the two comparison texts read. Layer 10 is set beside bivariant Sylvester rank functions (Li 2021, Definition 3.1); 1.1–1.2 beside the valuation metric on lattices (Lochmann 2010); 4.1 is the two-variable Stieltjes correspondence behind copulas; the body follows the Lean development of Alpöge, Anonymous and Claude (2026).

## Not verifiable

- The AAC26 files cited by the sections outside this round's sample (1.1, 1.2, 2.2, 4.1, 4.3, 4.4, 5.1, 5.3, 6.1, 6.2, 7.1, 8.1–8.3, 9.2–9.4, 10.2, 11.1–11.5, 12.1–12.3, 12.5, 13.1–13.3) were not opened this round, except MixedMoment.lean, DistIdentity.lean and IntOfRealOfNonpos.lean; their statements were checked by computation only.
- Loc10 Definition 3 and Lemma 4: found in the table of contents of the cached text only; the statements were not compared this round (comparison citations, no stated result rests on them).
- The textbook locators of VonNeumannAlgebras for the cited sections were not opened; only that the sections state what 1.4(c) uses.

## Source issues

- none

## For the human reviewers

- Licence: the definitions of `Suggested.lean` agree field for field in content, under other names, with AAC26 (`IsRealValuedLattice`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`, `IsMeasuredSystem`; AAC26 RealValuedLattice.lean lines 17–24, L2Filtration.lean lines 26–39, MeasuredSubmoduleSystem.lean lines 17–36). The repository's licence was not read in this review.
- Scope: 114 of 117 source locators are to AAC26, which the README's reference list calls machine-written and unrefereed. The only refereed text, Li21, and the preprint Loc10 are comparisons; no layer rests on a refereed statement of its results.
