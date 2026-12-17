<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37004#issuecomment-7799205359 -->
Red team round 1 pass b (claude) of 6887fa1

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources (11 Lean declarations with AAC26, the prose of 10.1 with Li21 Definition 3.1, the prose of 1.1–1.2 with Loc10 Definition 3 and Lemma 4); no prose shared; the field statements of seven structures of `Suggested.lean` coincide with AAC26's up to renaming, as the mathematics forces, and are reported to the human reviewers; largest share AAC26, 114 of 118 locators; contents compared with AAC26's folder layout (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, each of Layers 1, 2, 3, 8, 10, 11 and 12 draws on two or more folders and no layer is a folder.

**Research link:** the headline targets are the lattice, filtration and submodule-system framework of the machine-written Lean development AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026); measured systems are compared with the bivariant Sylvester rank functions of Li (2021), real-valued lattices with the valuation metric lattices of Lochmann (2010). Rests on the README's source lines and the three texts read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Five example sentences assert "mass 1", "total rank 1" or "a copy of ℝ" without excluding the zero space, where each is false

   A reader who instantiates the examples at dimension 0 gets 0/0 for the normalised rank and a
   one-point lattice of total rank 0, not 1; an implementer who turns the examples into tests gets
   false statements. The README itself knows the case: the Check "Total rank 0" of 3.1 (line 248)
   says that for val(⊤) = 0 there is exactly one L² filtration, and 13.3(a) singles out W = 0.

   The instances, each computed at the zero space:

   - 1.4(a), line 140: "Normalised dimension dim/dim V gives total rank 1." For V = 0 the lattice is
     one point, val(⊤) = val(⊥) = 0 by the definition of 1.1, and dim/dim V is 0/0.
   - 12.1, Check "General linear groups", line 1119: the system of all subspaces of the V^ι "with
     rank dim/dim V, of mass 1". For V = 0 the module is 0 and the mass is rel(W, 0) = 0 by axiom (i)
     of 10.1.
   - 13.3, Check "Tensor products", line 1268: W = V ⊗ V′ with rank dim/(dim V·dim V′) "is a
     finite-mass system of mass 1". For V = 0 or V′ = 0, W = 0 and the mass is 0. (The independence
     identity of the Check then reads 0 = 0·0, so only the words "of mass 1" fail.)
   - 13.2, Check "Matrices", line 1247: ρ(f) = rank(f)/n for K^n with normalised dimension, which
     needs n ≥ 1.
   - 6.2, Check, line 552: "Constants form a closed copy of ℝ", from
     d(const_c, const_e) = abs(c − e)·val(⊤)^(1/2). For val(⊤) = 0 the right side is 0 for all c, e
     and all constants are the one filtration of 3.1's Check; the constants are then a point.

   The smallest repair: "nonzero finite-dimensional V" in 1.4(a) and 12.1; "nonzero V, V′" in 13.3;
   "n ≥ 1" in 13.2; "when val(⊤) > 0" in 6.2. Tested on the refuting instance: with V ≠ 0 the
   normalised rank of V is dim V/dim V = 1, and with val(⊤) > 0 the map c ↦ const_c is an isometry
   onto its image up to the factor val(⊤)^(1/2) > 0.

One finding (P2), two small corrections and one format note. The finding touches no stated result
and no declaration of `Suggested.lean`: it is five sentences of examples that are false in the
zero case, each repaired by one word or one clause.

## C01 — The Conventions say only that `Matrix.mulVec` covers W = R; the pinned Mathlib also has the square-matrix action on W^ι

The sentence on the matrix action (Conventions, line 30, repeated in the Mathlib contracts, line
1363) is true of `Matrix.mulVec`, but a reader concludes that Mathlib has no action of matrices on
`ι → W` for a module W. It has the square case: `Matrix.Module.matrixModule` in
`Mathlib/LinearAlgebra/Matrix/Module.lean` is the scoped instance
`Module (Matrix ι ι R) (ι → M)` with `(N • v) i = ∑ j, N i j • v j` (`Matrix.Module.smul_apply`),
the same formula as `matrixAct` for κ = ι. `matrixAct` is still needed, since the roadmap uses
rectangular κ × ι matrices, so nothing is to be deleted. Add to the two places that for κ = ι
`matrixAct t` is the action of `Matrix.Module.matrixModule`, so that an implementer proves the
comparison once instead of redeveloping the square case.

## C02 — Rank–nullity in a measured system is three applications of the axioms, so as an acceptance test it asks little

`IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` follows from the fields of `IsMeasuredSystem` in
three steps, as the route of 10.2 says in two sentences: `rel_image_sup` with E = ⊥ (and
`sup_bot_eq`, with ⊥ distinguished by `zero_mem`) gives rel(tA, 0) = rel(A, ker t); `rel_inf_right`
(ker t is distinguished by `preimage_mem`) turns this into rel(A, A ∩ ker t); `rel_chain` for
0 ⊆ A ∩ ker t ⊆ A gives the sum. The real content of the Summary's fourth headline is carried by
`IsFiniteMassSystem.isContinuousRankLattice` (the total rank card(ι)·mass needs the induction of
10.2) and `exists_surjective_isSystemHom`. The author would either keep the declaration as the
formal record of the Summary's rank–nullity sentence, or delete it from `Suggested.lean` and leave
the statement in 10.2; both are sound.

## N01 — Four `*Needs:*` lines omit a section their text uses, and "each uses only Layers 1–2" has one exception

3.4 names the power map of 10.3 (Checks) as its third case but lists only 1.3 and 3.1; 4.3 defers
the convergence of m and M to 5.1(c); 8.1 and 6.4 use the one-step and finite-step filtrations of
3.2 without listing it. None creates a cycle (10.3 uses 3.4 in its Check only, and 5.1(c) uses only
the marginal of 4.3(a)). Mark each as a forward or Check-only reference; and the sentence of the
guide (line 23) that each strand uses only Layers 1–2 would add "apart from the Check of 10.3".

## The adversarial pass: computed instances

One row per statement. "Two lines" means K² with distinct lines ℓ₁, ℓ₂ (and ℓ₃), normalised
dimension, x = 1_(ℓ₁), y = 1_(ℓ₂).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 modularity; definition | pentagon; subgroups of ℤ with val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)); ℚ ∩ [0,1]; (0,1); one point | pentagon: (i) gives val(a) = val(c) against a < c; ℤ: (i) for 3ℤ, 2ⁿℤ gives val(ℤ) + val(3·2ⁿℤ) = val(3ℤ) + val(2ⁿℤ), limit val(ℤ) = val(3ℤ); the weighted val tends to Σ_(p≠2) 2^(−p) > 0 on 2ⁿℤ; (0,1) fails (iii) on a_n ↑ 1 | true; (iv) independent of (i)–(iii) as claimed | none |
| 1.1 Check, integer ranks | `TauCeti.RankDegree` fields `rank_strictMono`, `rank_sup_add_rank_inf` | ℕ-valued, bounded monotone ⇒ eventually constant | true | none |
| 1.2(a)–(c) | [0,1] with a = 0.1, a′ = 0.6, b = 0.3, b′ = 0.9; two lines with a = b′ = ℓ₁, a′ = b = ℓ₂ | 0.3 + 0.2 = 0.5 = 0.2 + 0.3; 0 + 0 ≤ 2 + 2 (dimension); route (c): val(a⊔b) + val(c) − val(a⊓b) − val(c) = rd(a, b) | true | none |
| 1.3(a)–(e) | [0, 1/2); ℕ; three lines; interval [1/4, 1/2]; empty directed set in (d) | join 1/2; no join in ℕ; ℓ₃ ⊓ (ℓ₁ ⊔ ℓ₂) = ℓ₃ against 0; total rank 1/4; empty D: b ⊓ ⊥ = ⊥ | true | none |
| 1.4(a) | finite length; ℤ; V = 0 | length modular and strict; ℤ carries no val; V = 0: 0/0 | true except the normalised sentence | R01 |
| 1.4(b) | counting measure on two points; Lebesgue on ℝ | val = card/2 after normalising; classes of [0, n] unbounded, no ⊤ | true | none |
| 1.4(c) | M₂(ℂ); route (i) via p∨q − p ~ q − p∧q | val ∈ {0, 1/2, 1}; τ(p∨q) − τ(p) = τ(q) − τ(p∧q) | true | none |
| 2.1 staircase | m = 1; m = 2; [0,1] with u = (0.8, 0.3), w = (0.5, 0.9); pentagon u = (c, a), w = (b, 1) | u₁⊓w₁ both sides; max(0.5, 0.3) = 0.5 = min(0.8, 0.5, 0.9); pentagon a ≠ c | true; modularity needed | none |
| 2.2 meet formula | empty s; two lines, s = {(2,1), (1,2)}, t = {(2,2)} | ⊥ = ⊥; E(s) = K², E(t) = 0, both sides 0 | true | none |
| 3.1 | X Cauchy; [X > a] for X = 0; total rank 0 | ∫ a·(πa)^(−1) da = ∞; meet of earlier values ⊤ ≠ ⊥; one filtration | true | none |
| 3.2 | 1_⊤, 1_⊥, shift of a constant; p = 1 | const_1, const_0, const_(c+e) | true | none |
| 3.3 | φ = id, s + c, constant c, ts (t > 0, t = 0), clamp, θ + δ⌊(s−θ)/δ⌋, −s, s³ | U_a = [a, ∞), [a − c, ∞), ℝ or ∅, [a/t, ∞), …, [θ + δ⌈(a−θ)/δ⌉, ∞); −s gives ⊤ at every level; E[X⁶] = ∞ for density ∝ abs(s)^(−4); left-continuity checked in both cases of the route, with β = ±∞ | true | none |
| 3.4 | doubling U ↦ U × U; f ≡ ⊤; √u on [0,1] with x_a = a^(−3) | C = 2; (4) fails; ∫ a·a^(−3/2) da = ∞ | true | none |
| 4.1 and `existsUnique_measure_Ici_prod_Ici` | G = 0; products; F(max(a, b)); the indicator of {a + b ≤ 0, a ≤ 1, b ≤ 1}; G = 1 − σ(a) − σ(b); joint left-continuity from the separate one | ν = 0; rectangle sum 1 − 1 − 1 + 0 = −1; G(3, 3) ≈ −0.905; G(a_n, b_n) − G(a, b_n) ≤ μ([a_n, a)) → 0 | true | none |
| 4.2 | two lines; x = y = 1_ℓ | ν = (δ_(1,0) + δ_(0,1))/2; (δ_(0,0) + δ_(1,1))/2 | true | none |
| 4.3(a)–(e) | two lines; constants; three lines for (e) | ν([1, ∞) × (−∞, 1)) = 1/2 = rel(ℓ₁, ℓ₂); M(x, y) = 0, M(x, x) = 1/2; σ_S + σ_T − σ_(S⊔T) − σ_(S⊓T) is signed (−δ₀/2 + δ₁/2 for S = ℓ₁, T = ℓ₂, x = 1_(ℓ₃)), which the statement does not claim positive | true | none |
| 4.4 | x = 1_ℓ, φ = 2s, ψ = id | (δ_(0,0) + δ_(2,1))/2 | true | none |
| 5.1 and `filtrationDist_sq_eq_integral` | constants; shift; two lines; integrability of a ↦ rel(x_a, y_(a−r)) | val(⊤)(c − e)²; c²·val(⊤); 1 = rd(ℓ₁, ℓ₂); ∫ max(s − t − r, 0) dν < ∞ | true | none |
| 5.2 | const_0, const_c; two lines | both sides abs(c)·val(⊤); 1 = 1·1 | true | none |
| 5.3 and `exists_metricSpace_filtrationDist` | const_0, const_1, const_2 at val(⊤) = 1 | 4 = 1/(1/2) + 1/(1/2) | true | none |
| 6.1 | const_(−1/n) → const_0 | d = val(⊤)^(1/2)/n; value ⊥ at a = 0 for all n | true | none |
| 6.2, 6.4 and `completeSpace_and_dense_finite_range` | uniform variable, δ = 1/n; val(⊤) = 0 | d² = 1/(3n²); constants collapse | true except the "copy of ℝ" Check | R01 |
| 6.3 | 𝒮 = {⊥, ⊤} | constants | true | none |
| 7.1 and `isSquareIntegrableFiltration_supConv` | two lines; 1_ℓ ∗ 1_ℓ; X uniform, Y = −X | const_1 (join K² for c′ < 1, every term 0 for c′ > 1); 2·1_ℓ; N₀ = ⊥ against (x ∗ y)₀ = ⊤ | true | none |
| 7.2 | two lines; val(⊤) = 2, y = const_1 | m = 1 = 1/2 + 1/2; M = 1 = 1/2 + 1/2 + 0; shifts give m = 0 and m = −2 | true | none |
| 8.1 | two lines; z = 1_(ℓ₃); total-variation step of (c) | 1/2 + 0 ≥ 1/2 + 0; 0 + 0 < 1/2; for positive A, B ≤ C the Hahn decomposition gives abs(A − B) ≤ C | true | none |
| 8.2 and `degreeIntegral_add_le` | deg = val; deg = −val²; deg ≡ 1; Boolean algebra of two points with deg({1}) = −1, deg({2}) = 0, deg(⊤) = 1, x = shift_(−1)(1_({1})), y = 1_({2}) | equality; −1/2 > −1; divergence; ID(x) = −2, ID(y) = 0, x ∗ y = const_0, ID = 0 | true | none |
| 8.3 and `integral_mul_add_integral_mul_le` | z = 1_(ℓ₁); z = 1_(ℓ₃) | 1/2 + 0 = 1/2; 0 + 0 < 1/2 | true | none |
| 9.1, 9.2 | Sub(1) = {0, K} with Sub(2) = {0, K², diagonal}; S = T = K·(1,1); S = K², T = K·(1,1); ι empty | line K·(v₁, v₂) forced; dimensions 1 and 2; W^∅ = 0 | true | none |
| 9.3 and `IsCongruencePreorder` | kernel preorder; A ≼ B, A ≼ C ⇒ A ≼ B ∩ C from the axioms | A ≼ A ∩ C ≼ B ∩ C | consistent with 11.2 | none |
| 9.4 | ℤ/4; ℤ/2 × ℤ/4 with (a, b) ↦ (a, b + 2a) | {0, {0, 2}, W}; (1, 0) ↦ (1, 2) | true | none |
| 10.1 | fields; K[x]; rel ≡ 0; each derived inequality from (i)–(iv) | mass 1; mass ∞, complete since bounded chains are stationary; not strict | true | none |
| 10.2 and `IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` | A = K·(1,1), t = (1 1), char ≠ 2 and char 2; ι empty | 1 = 1 + 0; 1 = 0 + 1; rank(W^∅) = 0 | true | C02 |
| 10.3 and `IsFiniteMassSystem.isContinuousRankLattice` | finite length; card(ι) = 0; finiteness of rel(A, 0) | total rank card(ι)·mass by induction on coordinate projections; 0 = 0 | true | none |
| 11.1 | ψ the inclusion; ψ constantly F^ι | K = 0; K = F | true | none |
| 11.2 and `exists_surjective_isSystemHom` | inclusion; total preorder; the source's hypotheses | injective; zero system; same six axioms as AAC26, SS/MeasuredSystems/SystemsOfSubmodules.lean lines 72–80 | true as in the source | none (see Questions) |
| 11.3 | rel ≡ 0; strict | zero system; isomorphism | true | none |
| 11.4 | constants in [0,1]; a_(n,i) = ⊥ for n < i, ⊤ for n ≥ i; the countably complete case | each a_n has val 0, coordinatewise join has val 1, diagonal choice gives ⊥; val_i equal to its limit on a member | true | none |
| 11.5 | field systems; unbounded masses; countably complete case without strictness | rank 1 of 2; rel(W, 0) = ∞; rel_i(B_i, A_(n,i)) = r_∞ − r_n on a member, via B_i + A_(n,i) | true | none |
| 11.6 | complete strict input; rel ≡ 0; c = 0 | isomorphism; zero system; P zero | true | none |
| 12.1 | field system to the zero system; GL(V); V = 0 | not rank-preserving; rank-preserving; 0/0 | true except "of mass 1" at V = 0 | R01 |
| 12.2 | K × K | mass 2, diagonal not distinguished | true | none |
| 12.3 | field system; K[x] with A = K[x]_(≤3), B = K[x]_(≤1) | itself; mass 2 | true | none |
| 12.4 | V = K², C : V ⊇ ℓ ⊇ 0; ℓ′, ℓ″ ≠ ℓ | S ↦ ((S + ℓ)/ℓ) × (S ∩ ℓ); ranks 1; meet of images V/ℓ × 0 against image of the meet 0 | true | none |
| 12.5 | 𝒰 = ∅; 𝒰 = {ℓ} | {0, K}; {0, ℓ, K²}, distances half-integers | true | none |
| 13.1 | K^n; ℤ/2 × ℤ/4 | End(K^n); the idempotent is excluded | true | none |
| 13.2 | e₁₁, e₂₂ at n = 2; n = 0 | 1/2, 1/2, 1, 0; 0/0 | true for n ≥ 1 | R01 |
| 13.3 | V ⊗ V′; mass 2; V = 0 | (dim A′/dim V)·(dim B′/dim V′); mass = mass² fails; 0/0 | true except "of mass 1" at V = 0 | R01 |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4(c) | VonNeumannAlgebras Layer 2 (projection lattice, Vigier's theorem, Kaplansky's parallelogram law) | yes, on main | yes | complete lattice of projections, Vigier with identification of supremum and strong limit, p∨q − p ~ q − p∧q |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes, on main | yes | owns the tracial predicate and normal functionals |
| 1.4(c) | VonNeumannAlgebras Layer 5 (`exists_faithful_tracialState`, trace values) | yes, on main; the name is in that roadmap's Lean file | yes | faithful normal tracial state of a II₁ factor; every trace value in [0, 1] |
| 1.4, Scope | VonNeumannAlgebras V5.LatticeFinite | yes, on main | yes | cited for ownership only: P(M) modular exactly when M finite |
| 8.2 (comparison) | MatroidOptimization 4.2–4.3 | yes, on main | yes | Lovász extension and base polytope; comparison only |
| 8.2 (comparison) | CooperativeGames 2.3 | yes, on main | yes | marginal vectors of convex games; comparison only |
| 4.1, Scope | CopulasAndDependenceBounds | yes, on main | yes | its scope excludes the function-level description by grounded d-increasing functions |
| Scope | PadicFamilies | yes, on main | yes | "open-submodule system" occurs there for another notion |

Dependency check, run on the README against the merge order: `depcheck: 40 roadmaps, 150 edges,
0 problem(s)`; no UPWARD or CYCLE line. VonNeumannAlgebras precedes this roadmap in the merge order
and is on main.

Ownership against open work: searched the roadmaps on main and the open roadmap pull requests at
their heads, by object, for 2-increasing and bivariate survival or distribution functions,
real-valued and metric lattices and rank distances, submodule systems and Sylvester rank functions,
sup-convolution and the staircase identity. No other owner. No declaration of `Suggested.lean`
shares a fully qualified name with another roadmap.

## Verified sound

- README: all 1382 lines read; 47 numbered sections and the definition opening Layer 8; 47 Check
  blocks, every Check recomputed (table above).
- `Suggested.lean`: all 411 lines read; 34 declarations and one instance; the elaborated type of
  each compared with its README statement: binders, instance arguments and generality agree, no
  section variable is involved (every binder is in the declaration's own signature), no
  `set_option`, no sorry'd data, `theorem` throughout, one docstring each. I ran no Lean.
- Headline theorems: the four groups of the Summary are all stated (1.1–1.3; 4.1, 4.2, 5.1, 5.3,
  6.2, 6.4; 7.1, 8.2, 8.3; 10.2, 10.3, 11.2); the module docstring says that none is unstatable,
  which is right.
- Library declarations at the pins: the 59 Mathlib names of the contracts opened in the files the
  README names, all present there; Tau Ceti `TauCeti.FiniteMeasuredSets`,
  `instGeneralizedBooleanAlgebraSeparationQuotient`, `mk_le_mk_iff`, `mk_eq_mk_iff_ae_eq`,
  `dist_mk_mk`, `TauCeti.IsSubmodular`, `TauCeti.RankDegree` present with the stated content. No
  pinned declaration proves a target; the one near-object is C01.
- Sibling citations: 8 checked (table above), all resolve.
- Source locators: Li21 Definition 3.1 and Theorem 3.3 (Li21 lines 231–244, 290–291); Loc10
  Definition 3 and Lemma 4 (Loc10 lines 129–146); AAC26: 20 of the 59 cited files opened at the
  pinned commit and matched to the sections that cite them: RealValuedLattice (1.1),
  DirectedPartialSups (1.1–1.3), L2Filtration (3.1, 5.1), CompStep (3.2–3.4, including the general
  reparametrisation), JointRankMeasure (4.2, Layer 8), FramePre (8.2), DegIdentityTopIdentityGt
  (8.1, 8.3), SystemsOfSubmodules (9.1–9.4), MeasuredSubmoduleSystem (10.1), SubApp (11.1),
  SurjectiveIff and ElimInr (11.2), Congr (9.3, 11.3, 11.6 with the constant c),
  UltrafilterSubmoduleSystemProduct (11.4), AppUltrafilter (11.5, with the countable-family
  hypothesis exactly as the README states it), FiniteMassSubmoduleSystemLaxHom (12.2–12.4), SubBot
  (12.4), GenClosure (12.5), KillScalar and ExistsLimSig (13.1, 13.2), Indep (13.3).
- Policy: the pull request changes only the package folder and its reports; `additions.json` is
  empty and no gap is declared; no pull-request number, process narrative or machine path in the
  README or the Lean file.

Source independence: 13 passages compared with 3 sources (11 Lean declarations with AAC26, the prose of 10.1 with Li21 Definition 3.1, the prose of 1.1–1.2 with Loc10 Definition 3 and Lemma 4); no prose shared; the field statements of seven structures of `Suggested.lean` coincide with AAC26's up to renaming, as the mathematics forces, and are reported to the human reviewers; largest share AAC26, 114 of 118 locators; contents compared with AAC26's folder layout (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, each of Layers 1, 2, 3, 8, 10, 11 and 12 draws on two or more folders and no layer is a folder.

Research link: the headline targets are the lattice, filtration and submodule-system framework of the machine-written Lean development AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026); measured systems are compared with the bivariant Sylvester rank functions of Li (2021), real-valued lattices with the valuation metric lattices of Lochmann (2010). Rests on the README's source lines and the three texts read.

## Not verifiable

- The other 39 AAC26 files the README cites (for example DepthConj for the induction of 11.2,
  MemLpGtMeasure, MixedMoment, IsClosedMembership, WittVector, BinaryGaussianModel) were not
  opened; their sections were checked mathematically, not against the source.
- The reflection step of 11.2 is an outline, as the Conventions say; I checked the statement and
  its hypotheses against the source's theorem, not the elimination argument.
- Whether the published version of Li21 keeps the arXiv numbering (the README cites the arXiv
  numbering and says so).
- ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels and its Part II, named in
  the Scope section as later roadmaps, are not on main, not among the open roadmap pull requests
  and not in the package folders I could read; two of them are referred to as targets by the
  neighbouring packages. Ownership against open pull requests was checked only for the heads I
  was given.

## Questions for the author

- 11.2 says the source proves the congruence quotient for R in the lowest universe with the module
  of N in the universe of W, and that the universe generality of `exists_surjective_isSystemHom`
  (R in any universe, the new module in the larger universe) "is this roadmap's, and the free
  module on witnesses gives it". The source statement is as described (AAC26,
  SS/MeasuredSystems/SurjectiveIff.lean line 20). I could not check that the witness construction
  is universe-polymorphic in R, since I did not read DepthConj. Is there an obstacle beyond
  replacing `Type` by `Type u` in the source's argument?

## Source issues

- none

## For the human reviewers

- **Scope.** The main source AAC26 (114 of 118 locators) is a machine-written, unrefereed 2026 Lean development whose terminology the roadmap takes over; Li21 and Loc10 are comparisons only; no refereed source states the headline theorems of Layers 3–13.
- **Licence.** Seven structures of `Suggested.lean` (lines 66–72, 128–135, 266–274, 302–332, 340–365) and `filtrationDist`, `degreeIntegral` restate, renamed, the corresponding declarations of AAC26; repository AndrewVSutherland/alpoge-anon-claude, files RealValuedLattice, L2Filtration, SystemsOfSubmodules, MeasuredSubmoduleSystem, JointRankMeasure; Apache-2.0.
- **Licence.** The proof of the `BoundedOrder` instance (`Suggested.lean` lines 289–296) follows the source's proof that W^ι is distinguished (SS/MeasuredSystems/SystemsOfSubmodules.lean lines 31–34) step for step; `sources.toml` says no line is reused.
- **Licence.** `sources.toml` records AAC26 as `author-page` with authors Alpöge and Sutherland; the README's reference adds "Anonymous and Claude". Whether a GitHub repository of the readable edition's editor counts as an author's page is for a human.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6887fa1faab9d84880d8b41ad28fffa6ab27608a", "job": "RT-ContinuousRankLatticesAndFiltrations~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
