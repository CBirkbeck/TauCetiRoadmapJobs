# Review of ContinuousRankLatticesAndFiltrations (pull request #6941 at 326b1b4)

**Verdict:** accepted

**Summary.** None of the headlines, sampled sections, remarks or companion Lean statements was found false, vacuous, overclaimed or missing a hypothesis. There are three small corrections, all wrong pointers that are cheap to fix: the 5.2 locator names a file without the result, the 4.2 route cites the wrong part of 1.3, and no file cited for 7.2 contains its commutativity claim. There is also one format note about an uninformative Check. None of these blocks.

## C01 — 5.2 cites a source file that does not contain the levelwise L¹ bound

The only locator for 5.2 is "(AAC26, SS/L2Filtrations/DistIdentity.lean.)". That file has the moment identities of 5.1 and 7.2(c), such as d² = M(x,x) + M(y,y) − 2M(x,y). It does not contain the identity ∫ rd = ∫ abs(s − t) dν or the bound by val(⊤)^(1/2)·d. In AAC26 both are in SS/L2Filtrations/IntOfRealOfNonpos.lean, as the identity `stepEqMeasure` and the bound `integrableLeDist`. Fix: cite IntOfRealOfNonpos.lean for 5.2, either alongside DistIdentity.lean or in its place.

## C02 — 4.2 attributes left-continuity to the wrong part of 1.3

The left-continuity bullet of the 4.2 route says it "comes from (2) and the codirected law of 1.3(d)". The codirected law of 1.3(d) is b ⊔ ⨅ a_i = ⨅ (b ⊔ a_i), and this step does not use it. The identity x_a ⊓ y_b = ⨅_(c<a) (x_c ⊓ y_b) is (2) together with associativity of meets. The claim that val of this codirected meet is the limit is the dual half of 1.3(b). The 7.1 route already cites "Codirected meets (1.3(b))" for the same step. Fix: replace "the codirected law of 1.3(d)" with "the codirected half of 1.3(b)".

## C03 — No file cited for 7.2 contains the commutativity claim of 7.2(a)

7.2 cites CompStep.lean, MulMemOfReal.lean, AddIdentity.lean and JointRankMeasure.lean. AddIdentity.lean has x ∗ const_c = shift_c(x). The commutativity x ∗ y = y ∗ x is `convolution_comm` in SS/L2Filtrations/MixedMoment.lean, and none of the four cited files contains it. Fix: add MixedMoment.lean to the 7.2 locator.

## N01 — The "Two lines" Check of 2.2 cannot fail

With t = {(2, 2)}, E(t) = ℓ₁ ⊓ ℓ₂ = 0, and every corner term on the right is x(2) ⊓ y(2) = 0. Both sides are therefore 0 whatever the lattice, so this Check tests nothing about modularity or the formula. A pair where both sides are nonzero would test the formula. For example, s = {(2, 1), (1, 2)} and t = {(2, 1)} give E(s) ⊓ E(t) = K² ⊓ ℓ₁ = ℓ₁. The right side is (x(2) ⊓ y(1)) ⊔ (x(2) ⊓ y(2)) = ℓ₁ ⊔ 0 = ℓ₁.

## Verified sound

| target | test | roadmap side | computed / source side | agree |
|---|---|---|---|---|
| Headline 1 / 1.1 | pentagon 0 < a < c < 1, b, with modular strictly monotone val | no such val | modularity forces val(a) = val(c), contradicting strictness | ✓ |
| 1.1, axiom (iv) | subgroups of ℤ, val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)) | (iv) is a separate axiom | (i)–(iii) hold; along 2ⁿℤ val → Σ_(p≠2) 2^(−p) > 0 = val(0), so (iv) fails | ✓ |
| 1.2(c) Checks | sharpness in [0,1]; strictness with two lines | 0.5 = 0.5; 0 < 4 | 0.3 + 0.2 = 0.5 on both sides; rd(K²,K²) + rd(0,0) = 0 < 2 + 2 | ✓ |
| 2.1 (sampled) | chain Check, pentagon Check, induction step | 0.5 = 0.5; a ≠ c | both recomputed; m = 2 step by the modular law twice | ✓ |
| 2.2 | meet formula on two lines | corner-term join | s = {(2,1),(1,2)}, t = {(2,1)}: ℓ₁ = ℓ₁; source proves it by induction on the sizes | ✓ |
| 3.2 (sampled) | constants, shifts, finite-step characterisation | as stated | CompStep.lean lines 23–28 and 137–138 match | ✓ |
| Headline 2 / 4.1 | the three necessity Checks | −1; ≈ −0.905; δ_(0,0) | rectangle sum −1; 1 − 2σ(3) ≈ −0.905; δ_(0,0) has quadrant function 1 on a, b ≤ 0 | ✓ |
| 4.1 Lean | uniform tail hypotheses against (d) | equivalent | ∀ε ∃A ∀a ≥ A ∀b, G ≤ ε is exactly sup_b G(a, ·) → 0 | ✓ |
| 4.2 | two lines, normalised dimension | ν = joint rank measure | ν = (δ_(1,0) + δ_(0,1))/2; quadrant values 0, 1/2, 1/2, 1 equal val(x_a ⊓ y_b) | ✓ |
| 4.3 | moments of two lines | rel = 1/2, M(x,y) = 0 | rel(ℓ₁,ℓ₂) = 1/2, M(x,y) = 0, M(x,x) = 1/2 | ✓ |
| 4.4 | ν_(2x,x) for x = 1_ℓ | image measure | (δ_(0,0) + δ_(2,1))/2, the image of (δ_(0,0) + δ_(1,1))/2 | ✓ |
| 5.1 (sampled) | d² = ∫ (s − t)² dν | two lines: d² = 1 | ∫ (s − t)² against ν = 1; StrictMonoGtStep.lean line 32 and DistIdentity.lean line 40 agree | ✓ |
| 5.2 (sampled) | L¹ bound and its Checks | abs(c)·val(⊤); 1 = 1 | ∫ abs(s − t) dν = 1 = val(⊤)^(1/2)·d; IntOfRealOfNonpos.lean lines 93 and 113 (locator: C01) | ✓ |
| 5.3 | two-weight inequality, constants 0, 1, 2 | 4 = 2 + 2 | d(x,z)² = 4 and d(x,y)²/(1/2) + d(y,z)²/(1/2) = 2 + 2 | ✓ |
| 6.1 (sampled) | const_(−1/n) → const_0 | d = val(⊤)^(1/2)/n | ν = val(⊤)·δ_(−1/n,0), so d² = val(⊤)/n²; TendstoGtAtTop.lean line 43 | ✓ |
| 6.3 (sampled) | closed conditions | rd-closure | IsClosedBound.lean lines 31 and 43; IsClosedMembership.lean lines 76–77 | ✓ |
| 6.4 | uniform-variable Check | 1/(3n²) | E[(X − ⌊nX⌋/n)²] = n·∫_0^(1/n) u² du = 1/(3n²) | ✓ |
| Headline 3 / 7.1 | two lines; 1_ℓ ∗ 1_ℓ; X, −X | const_1; 2·1_ℓ; N_0 = ⊥ | pushforward of ν under s + t is δ_1; (δ_0 + δ_2)/2; (x ∗ y)_0 = ⊤ | ✓ |
| 7.2 (sampled) | centring at total rank 2; x ∗ const_c | −2 = 2(1 − 2); shift_c | recomputed; AddIdentity.lean line 30, MixedMoment.lean line 30 (locator: C03) | ✓ |
| 8.1 (sampled) | two-lines and strictness Checks; the bound in (c) | 1/2 ≥ 1/2; 1/2 > 0 | from the masses of ν: 1/2 + 0 = 1/2 + 0, and m(1_(ℓ₃)) = 1/2 > 0 + 0; total-variation step holds; ShiftIsCompl.lean lines 23–31 | ✓ |
| 8.2 (sampled) | −val² Check; deg = val; greedy weights | −1/2 vs −1 | −1/4 − 1/4 = −1/2 > −1 = ID(const_1); equality for deg = val; weight argument checked | ✓ |
| 8.3 (sampled) | two-lines Checks | 1/2 = 1/2; 0 < 1/2 | recomputed; ProdIdentity.lean line 93 | ✓ |
| 9.1–9.3 (sampled) | rectangle products; morphisms; congruence preorders | as stated | dimensions 1 and 2; SystemsOfSubmodules.lean lines 17–26, 68–80, 92 | ✓ |
| 9.4 | normal form over ℤ/4 and ℤ/2 × ℤ/4 | as stated | ℤ/4 gives {0, ⟨2⟩, W}; automorphism (a, b + 2a) moves (1,0) to (1,2) | ✓ |
| 10.2 | rank–nullity in characteristic 2 | rank = rank ker + rank im | 1 = 1 + 0 and 1 = 0 + 1 | ✓ |
| Headline 4 / 10.3 (sampled) | finite length ring example; source | total rank card(ι)·mass | FiniteMassSubmoduleSystemSub.lean lines 23–89 match all clauses | ✓ |
| 11.1, 11.2 (sampled) | realisation; quotient by congruence preorder | as stated | SubApp.lean lines 19–24, 71; SurjectiveIff.lean lines 20–22 (universes noted in README) | ✓ |
| 11.4 | diagonal-choice Check, a_(n,i) = ⊤ iff n ≥ i | coordinatewise join has val 1; diagonal gives ⊥ | each a_n ~ ⊥; b_(n+1) = a_(n,n+1) = ⊥, val 0 = lim val(a_n) | ✓ |
| 12.3 (sampled) | K[x] sub-quotient | mass 2 | 2; FiniteMassSubmoduleSystemLaxHom.lean lines 33–62 | ✓ |
| 12.4 | two-step chain V ⊇ ℓ ⊇ 0 in K² | ranks 1; meets not preserved | ℓ′ ↦ V/ℓ × 0, ℓ ↦ 0 × ℓ; images of ℓ′, ℓ″ meet in V/ℓ × 0 ≠ 0 | ✓ |
| 13.1 (sampled), 13.2, 13.3 | coordinate algebra; rd(graph f, graph g) = 2ρ(f − g); mass = mass² | as stated | KillScalar.lean lines 35, 91, 150–153; rd = (mass + ρ) − (mass − ρ); ρ(e₁₁) = 1/2; tensor Check rank(A ⊗ B) = product | ✓ |
| Remark: 4.1 ownership | no other roadmap owns bivariate survival functions | owned here | CopulasAndDependenceBounds states no converse; grep over all roadmaps found none | ✓ |
| Remark: 8.2 deg(⊥) = 0 needed | deg ≡ 1 | ID diverges | ∫_(a>0) 1 da = ∞ | ✓ |
| Remark: 7.2(d) centring | shift by −m(y) | centres only at total rank 1 | first moment m(y)(1 − val(⊤)); JointRankMeasure.lean line 28 | ✓ |
| Remark: 2.1 is the roadmap's | staircase route | not in AAC26 | CardDistBoundCondition.lean uses induction on sizes, no staircase | ✓ |
| Li21, Loc10 locators | Def 3.1, Thm 3.3; Def 3, Lemma 4 | comparisons for 10.1, 1.1–1.2 | Li21 line 231, 290; Loc10 lines 129–145 | ✓ |

- 18 sections sampled against 31 AAC26 files at commit 91ea0fd; Li21 and Loc10 locators opened.
- `Suggested.lean` elaborates with only the 16 expected `sorry` warnings. None of the 16 goals closes by rfl, simp, infer_instance, trivial or norm_num.
- Lean against README: generality and hypotheses agree for every headline. Bochner junk values do not arise for finite-step filtrations with deg(⊥) = 0.
- About 30 Mathlib and 8 Tau Ceti names cited in the supplier contracts were opened at the pins, and all exist with the stated meaning.
- Duplication search at the pins: no bivariate Stieltjes measure, valuation-to-modular-lattice theorem, submodule system or sup-convolution.
- 9 cross-roadmap citations resolved on main.
- The automatic gate passed. The outside-folder diff is empty.

Downstream use (S1, PartII): complete metric on L² filtrations with d² = ∫ (s − t)² dν and finite-step filtrations dense. Clauses: `IsSquareIntegrableFiltration` (3.1) → `existsUnique_isJointRankMeasure` (4.2) → `filtrationDist_sq_eq_integral` (5.1) → `exists_metricSpace_filtrationDist` (5.3) → `completeSpace_and_dense_finite_range` (6.2, 6.4). Supported.
Downstream use (S2, RealisationOfMatrixRankFunctionals): `IsFiniteMassSystem.isContinuousRankLattice` gives Sub(ι) as a continuous rank lattice with total rank card(ι)·mass and rel equal to the relative size. Filtrations on Sub(ι) use the complete lattice built from `IsContinuousRankLattice.exists_isLUB`, as 1.3(d) says. Supported.
Downstream use (S3, PartII): `integral_mul_add_integral_mul_le` (8.3), with joint rank measures from 4.2 and `supConv` from 7.1. Supported.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 | yes, main | yes | Vigier, complete projection lattice, Kaplansky's parallelogram law |
| 1.4(c) | VonNeumannAlgebras V4.Core | yes, main | yes | `IsNormalFunctional`, normality via bounded increasing nets |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes, main | yes | owns the tracial predicate |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes, main | yes | `exists_faithful_tracialState`, trace takes every value in [0, 1] |
| 1.4(c), Scope | VonNeumannAlgebras V5.LatticeFinite | yes, main | yes | general modularity theorem; deferred correctly |
| 1.2, 1.4(b) | Tau Ceti `FiniteMeasuredSets` | yes, pin | yes | `mk_le_mk_iff`, `mk_eq_mk_iff_ae_eq`, `dist_mk_mk`, Boolean algebra instance |
| Conventions, 8.2 | Tau Ceti `IsSubmodular` | yes, pin | yes | supermodular is −f submodular |
| 1.1 Checks | Tau Ceti `RankDegree` | yes, pin | yes | ℕ-valued strictly monotone modular rank |
| 4.1 | CopulasAndDependenceBounds | yes, main | yes | scope only; it does not state the converse |
| 8.2 | MatroidOptimization 4.2–4.3, CooperativeGames 2.3 | yes, main | yes | comparison only |
| Scope | PadicFamilies | yes, main | yes | name clash only |

Overlap check: read CopulasAndDependenceBounds, VonNeumannAlgebras, MatroidOptimization and CooperativeGames, and also BochnerSpaces and AgeingClassesAndCoherentSystems. Nothing is shared: AgeingClassesAndCoherentSystems has one-variable survival functions only, and the measure algebra is deferred correctly. A grep over all roadmaps for Sylvester rank, continuous geometry, metric lattice, submodule system, measure algebra, bivariate survival function and ℝ-filtration found no other owner.

depcheck: 38 roadmaps, 143 edges, 0 problem(s)

Source independence: the layer order is forced by the dependencies. 2.1, 4.1 in general form, 9.4(b) and 13.3 over a ring are the roadmap's own and are not in AAC26. README prose was compared with AAC26 (Lean code) and with Li21 Definition 3.1 and Loc10 Definition 3 and Lemma 4. No prose is shared. The Lean statements are close in content to AAC26's (see the questions for the human reviewers).

Research link: Sylvester rank functions (Li21; Malcolmson), the valuation metric on lattices (Loc10; Birkhoff), continuous geometry and rank functions on von Neumann regular rings, and the two-variable Stieltjes correspondence.

## Not verifiable

- AAC26 files for the unsampled sections were not opened: 1.3, 1.4, 3.1, 3.3, 3.4, 4.1–4.4, 5.3, 6.2, 6.4, 7.1, 9.4, 10.1, 10.2, 11.3–11.6, 12.1, 12.2, 12.4, 12.5, 13.2 and 13.3. Their statements and Checks were tested by computation only.

## Source issues

- none

## For the human reviewers

- Several companion Lean definitions follow AAC26 closely in content. `degreeIntegral` matches the body of its integrated degree, `IsRealValuedLattice` its structure's fields, and `degreeIntegral_add_le` its degree bound; the names differ. AAC26 is Apache-2.0. Is that acceptable as is?
- The main source, AAC26, is machine-written and unrefereed. The only refereed comparison is Li21, and Loc10 is an unrefereed preprint. Is that an acceptable basis for a roadmap of this size?
