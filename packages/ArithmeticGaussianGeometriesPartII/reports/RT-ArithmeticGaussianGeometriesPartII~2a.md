<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38279#issuecomment-7839267307 -->
Red team round 2 pass a (claude) of 017d9d1

Verdict: accepted

**Source independence:** 20 sections compared with 1 source (AAC26, 16 files opened in this pass, 15 of them cited here; Lean code without prose, so statements were set against declarations), none shared, no identifier of the source occurs in the README or in `Suggested.lean`; largest share AAC26, 50 of 50 locators (26 files in 11 folders of two projects); contents compared with AAC26's folder tree: independent, each layer draws on two to six folders and the layer order is forced by the `*Needs:*` lines (2 on 1; 4 on 1, 2, 3; 5 on 4; 6 on 4, 5).

**Research link:** The layers are the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (2026): project 14 (L-function zeros) proves the chain from a binary model to an arithmetic Gaussian geometry and the pairing bound; project 11 (abc, Roth, subspace theorem, class groups) uses the same framework. Rests on the AAC26 files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (15 files read) carrying base change, residue data, the rank identity, the pairing bound and existence; uniqueness of base change and the all-automorphism forms are derived here. Field: mathematics. Source authors differ from the package author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and one format note, none blocking. Both findings of round 1 are repaired at this head and no repair introduced an error. The full pass was run again: every statement, route and Check of Layers 1–6 was recomputed on the instances in the table below, every supplier citation was resolved at the supplier's current text (ArithmeticGaussianGeometries at the head of its package, which has moved since round 1), and the 15 source files that neither earlier pass had opened were opened. Two corrections are about source lines that name a file for what it does not hold, one about an unnamed object in a Check; no stated result is affected.

Source independence: 20 sections compared with 1 source (AAC26, 16 files opened in this pass, 15 of them cited here; Lean code without prose, so statements were set against declarations), none shared, no identifier of the source occurs in the README or in `Suggested.lean`; largest share AAC26, 50 of 50 locators (26 files in 11 folders of two projects); contents compared with AAC26's folder tree: independent, each layer draws on two to six folders and the layer order is forced by the `*Needs:*` lines (2 on 1; 4 on 1, 2, 3; 5 on 4; 6 on 4, 5).

Research link: The layers are the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (2026): project 14 (L-function zeros) proves the chain from a binary model to an arithmetic Gaussian geometry and the pairing bound; project 11 (abc, Roth, subspace theorem, class groups) uses the same framework. Rests on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (15 files read) carrying base change, residue data, the rank identity, the pairing bound and existence; uniqueness of base change and the all-automorphism forms are derived here. Field: mathematics. Source authors differ from the package author.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): the Check of 4.2 called the reduction of the finite-length system of ℚ "the field system of ℚ" | repaired | 4.2, Check "(H1) is what makes the characteristic P" (line 383) now reads "it is a system over ℚ whose one-coordinate distinguished subspaces form the chain [0, 1], with rank the identity (9.1 and 9.3, Checks there)". LatticeSystemsWithRealScalingAndPlaces 9.3, Checks: the reduction is "the system of 9.1 for E = ℚ over ℚ"; 9.1, Checks: K on (−∞, a], −1 ≤ a ≤ 0, of rank a + 1. The two agree. |
| pass a, F02 (P2): Gaussian geometries used on every alphabet while the supplier's Layer 5 is on the mixed alphabet | repaired | Conventions (line 20): "On any other coordinate alphabet a Gaussian geometry is defined by the clauses of 5.1 there read word for word … The action g·y is then that of ContinuousRankLatticesAndFiltrationsPartII 8.2(d) … This reading on every coordinate alphabet belongs with EntropyProfilesAndGaussianModelsPartII Layer 5." Checked: EntropyProfilesAndGaussianModels, Generality, "Layers 1–5 hold on every coordinate alphabet", and 10.1 names no alphabet; ContinuousRankLatticesAndFiltrationsPartII 8.2(c), (d) state isometries that preserve joint rank measures and ∗, fix const_0 and commute with dilations, for a group of rank-preserving automorphisms. The Check "The step at zero" of 4.2 now derives F(zero) = const_0 from (scale) alone; recomputed below. |
| pass a, C01: credit of 3.2(d) | repaired | line 303: "and (d) for every group, are this roadmap's". |
| pass a, C02: two cases of the existence headline not stated | repaired | `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry` and `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed` are stated, named in 6.2 and in the module docstring; their hypotheses are a represented model, respectively a seed model, on the mixed alphabet, their conclusions that of 6.2(c). The supplier's own chain theorem (`Alphabet.IsRepresentedModel.exists_isPowerInvariantModel`) also rebuilds J and Δ, so no tie to the input can be stated. |
| pass a, C03 and pass b, C01: order of the three kinds of model | repaired | line 20: "Seed, represented and power-invariant models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 9.1 and 11.4"; the three sections carry those subjects. |
| pass a, C04: citations of RealisationOfMatrixRankFunctionalsPartII rest on a design | unchanged, still true | 1.1 and 3.1(d) exist in the design on the board and state what is used (rows below). No package text of that roadmap was available to this pass. |
| pass a, N01: Needs lines omitting sections used in Checks | repaired | 3.1 (5.3(b) in a Check), 4.2, 4.4 (4.4(c) in a Check), 4.5 (6.1 in a Check), 5.1 (6.3 and 7.2 in Checks). |
| pass a, N02 and pass b, N02: the record of the image-defect layer | repaired | `additions.json` has a record for 3.1 and one for 3.2 under the same slug. |
| pass b, N01: forward reference of the 1.3 Check to N₂ | repaired | 1.3 Needs "1.1, and 1.2 in a Check"; N₂ is defined in the Check itself. One clause is still missing there (C03 below). |

No finding was marked not actionable in the repair report, so none is re-raised.

## C01 — The source line of 1.4 gives a file for the extension lemma that holds something else, and the credit of 1.2 claims two facts the same file proves

A reader who opens the two files named in 1.4 for "the extension lemma in its join form" finds it in one only, and a reader of 1.2 is told that the independence of the basis and the towers have no source. In the closing line of 1.4 (line 149) the README cites "FH/Matrix.lean and FH/AppIdentity.lean, for the extension lemma in its join form". The join form is in FH/AppIdentity.lean (AAC26 FH/AppIdentity.lean line 37: a relation with equal values, closed under joins, with dense first components, extends to a lattice homomorphism preserving the value; line 81 applies it to two systems). FH/Matrix.lean has no extension lemma: it defines the block matrix of multiplication through `Algebra.leftMulMatrix` (line 79) and proves that the rank of its image of the product of copies of A does not depend on the basis (line 101) and is multiplied by the degree in a tower (line 108). Those two statements are, for ranks, the basis independence of 1.2(a) and the tower law of 1.2(c), which the closing line of 1.2 (line 98) calls "this roadmap's".

Would read correctly as: in 1.4, "FH/AppIdentity.lean, for the extension lemma in its join form"; in 1.2, "(AAC26, FMS/Length.lean and FMS/ComapSubmodule.lean, for the system over an extension field; FH/Matrix.lean, for the matrices λ_b(t) and for the invariance of rank(λ_b(t)·A^n) under a change of basis and in towers.) The system M_E as a finite-mass system over E, and (b), (c) as base changes, are this roadmap's."

## C02 — Two source lines name a file for something it does not contain: LSD/SubHI.lean for image defects (3.1, 3.2) and GGE/Diophantine/BinaryGaussianModel.lean for the existence chain (6.2)

The source lines of 3.1 and 3.2 (lines 269 and 303) cite "MDD/RedBound.lean, LSD/SubHI.lean" for the saturated realisations and the image defects of an arithmetic Gaussian geometry. LSD/SubHI.lean has neither: its declarations are the closure of step-generated subspaces under the operations (AAC26 LSD/SubHI.lean lines 22–110) and the laws of the reduced filtration, namely rank measure, first moment, norm, the Lipschitz bound and the inequality of pairings (lines 111–128). It is the right file for 4.1(e) and for the derived notions of 5.1, where 4.1 and 5.3 already cite it; in 3.1 and 3.2 the citation would be MDD/RedBound.lean alone.

Likewise the source line of 6.2 (line 647) cites GGE/Diophantine/BinaryGaussianModel.lean beside two other files. That file has one theorem: a binary Gaussian model exists (AAC26 GGE/Diophantine/BinaryGaussianModel.lean line 12). The scope section says, rightly, that the existence of a binary seed model is not in this roadmap. The chain of 6.2 is in the other project's file, which goes from a binary model to the seed model on the mixed alphabet, a represented model, a power-invariant model and an arithmetic geometry with step joins (AAC26 GGE14/Analytic/BinaryGaussianModel.lean lines 25–30). Would say what each file is cited for: "P14 GGE14/Analytic/BinaryGaussianModel.lean and SRI/SurjectiveIffValuation.lean, for the chain; GGE/Diophantine/BinaryGaussianModel.lean states the existence of a binary model, which is outside this roadmap."

## C03 — The Check "(a) does not use (B5)" of 1.3 does not say which system M it is about

In that Check (line 120) the map B₂ : A ↦ (K′ ⊗_K A)² and the rank "dim_(K′) Σ_i t_i·(K′ ⊗ U_(α_i))" make sense for M the field system of K, as in the Check of 1.4 it points to; Layer 1's standing M is an arbitrary system, for which K′ ⊗_K A has no dimension to take. Since the repair of round 1 made the Check self-contained, it needs the clause too: "For M the field system of K, the map B₂ : …".

## N01 — The Dependencies paragraphs of the layers list fewer supplier sections than the Needs lines

For example Layer 4's paragraph gives for 4.4 "4.1, ArithmeticGaussianGeometries 2.1 and ContinuousRankLatticesAndFiltrations 12.3", while the Needs of 4.4 also has LatticeSystemsWithRealScalingAndPlaces 4.2 and ContinuousRankLatticesAndFiltrations 10.1, 10.2; Layer 2's gives 2.1 without EntropyProfilesAndGaussianModels 4.6. The Needs lines are complete; a sentence saying the paragraphs name the main edges only would do.

## Questions for the author

- `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` places every T_ℓ on a module in the universe of V. The closed realisation of Δ_ℓ comes from EntropyProfilesAndGaussianModelsPartII 6.4, and no supplier Lean statement fixes its universe (the local-data theorem of ArithmeticGaussianGeometries takes the realisation as given, in any universe). The statement is true whenever that realisation lives in a universe no larger than that of V, through `ULift`; I could not check the other case. Is the intended route through `ULift`?

## The pass: declarations of `Suggested.lean`

102 declarations. The file has no `variable`, `include` or `set_option` line, so every binder is in its own signature; the elaborated signatures supplied with the package show none lost. I ran no Lean.

| declaration | README | context that matters | compared | result |
|---|---|---|---|---|
| 87 restated supplier definitions (`relRank` … `IsSaturatedRealisation`, with the `NeZero` instance) | Conventions | each explicit | bodies compared mechanically, after whitespace, with the companion files of ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels, its Part II (open heads) and ArithmeticGaussianGeometries (its package at its current head) | 87 of 87 identical to at least one owner; 9 docstrings differ from the owners' in wording only |
| `IsSystemBaseChange` | 1.1 | fields K, K′, `Algebra K K'`; (B4) over `E : IntermediateField K K'`, `b : Module.Basis n K E` | entry ((k, m′), (i, m)) = `leftMulMatrix b (t k i) m' m` = coordinate m′ of t_ki·b_m (`Algebra.leftMulMatrix_eq_repr_mul` at the pin); A^n = ⨅_m comap of f ↦ f(·, m); (B5) as rel(C, X) + rel(X, C) < ε | agrees |
| `IsSystemBaseChange.rel_map_algEquiv_eq` | 1.3(b) | `Algebra.IsAlgebraic K K'`, both systems finite-mass, X distinguished | `t.map σ` entrywise | agrees |
| `IsSystemBaseChange.existsUnique_comp_eq` | 1.4(a) | four finite-mass systems; ψ a morphism over K preserving rel(·, ⊥) | existence, and agreement on distinguished subspaces | agrees |
| `IsSystemBaseChange.existsUnique_isRankPreservingAction` | 1.4(b) | group as a predicate P | B(ψ_g A) = χ_g(B A) for P g | agrees |
| `IsSystemBaseChange.existsUnique_bijOn` | 1.4(c) | one M, two targets | `Set.BijOn` in every finite ι | agrees |
| `IsFiniteMassSystem.exists_isSystemBaseChange` | 1.5 | algebraic; `V' : Type (max u' v)` | K′ ⊗_K W and the quotient of its ultrapower over ℕ live there | agrees |
| `Alphabet.IsResidueData` | 4.1 | k any field; image defect written out | (N1)–(N5), `mapsTo`, monotone on distinguished subspaces | agrees |
| `IsSaturatedRealisation.exists_isResidueData` | 4.3(b) with 4.2 | `Fact P.Prime`; `Algebra (ZMod P) k`, algebraic; (H2) as closed-system isomorphisms with `act 1`, `act (g * h)`; (H3) on `e (F x a) ⊔ e (F x' a')`; (H4) as v·r(∏ U_i) | sqIntegrable of the conclusion is asked of every path: Φ(x) = ρ∘r∘F(x) is L² for every x by Part II 8.2 | agrees |
| `Alphabet.IsResidueData.rank_map_eq_rel` | 4.4(a) | `hscalar` at P, `CharP k P`, mass 1 through `hM` | both sides in [0, ∞] | agrees |
| `Alphabet.IsResidueData.sqBusemann_le_pairing` | 4.6 | metric with `dist = latticeDist`; `ray t` the least closed upper bound for a ↦ y(a/t + m(y)); `nz` that for a ↦ z(a + m(z)) | (t·y°)_a = y_(a/t + m(y)) from shift_c(x)_a = x_(a−c) and (t·x)_a = x_(a/t); the least closed upper bound exists for every L² filtration and equals Λ (supplier 11.2(b), 11.4(c)), so the hypotheses are satisfiable and name ev; limit of (d(γ0, γt)² − d(n, γt)²)/(2t) is f_t of supplier 12.1; right side the covariance of ν′, of mass 1 | agrees |
| `Alphabet.IsArithmeticGaussianGeometry` | 5.1 | conditions at ℓ : ℕ prime; residue side over `Nat.Primes`; k_P algebraically closed and algebraic over `ZMod P` (so of characteristic P) | (A1), (A2), (A5), (A6), (A8)–(A21); (A14) with [1 \| v] reindexed to m + n columns and shares `Fin.append`; clause by clause the shape of ArithmeticGaussianGeometries 6.3(b) | agrees |
| `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` | 6.1(b)–(d) | mixed alphabet; any φ with `IsGaussianGeometry` | φ is determined on distinguished subspaces: two rank-preserving morphisms agreeing on the steps agree on the generated family and on its rd-closure, which is all of M (9.1 there) | agrees (universe: question above) |
| `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry`, `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed`, `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` | 6.2(a), (b), (c) | hypotheses on the mixed, mixed and binary alphabet; outputs in `Type` | the supplier's chain theorems output `Type` and rebuild J, Δ | agree |

Headline theorems of the README: base change (existence, uniqueness, extension of morphisms and actions, Galois invariance); residue geometries (existence under (H1)–(H4), rank identity, pairing bound); existence of arithmetic Gaussian geometries from the four kinds of model. All are stated; the module docstring names none as not statable. None follows by one tactic, restates a definition, mirrors a Check or treats a boundary case.

## The pass: README targets, with computed values

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, λ_b | E = ℚ(i), b = (1, i); K(√s) over F_2(s) | i·1 = i, i·i = −1: [[0, −1], [1, 0]]; √s·√s = s: [[0, s], [1, 0]] | sound | none |
| 1.1(c) | E = K, b = (c) | λ_b(x) = (x); (B4) reads rank(t·B(A)) = rank(tA) | sound | none |
| 1.2 Check, L read over ℚ | J = [[0, −1], [1, 0]] | J(1, −i) = (i, 1) = i·(1, −i); J(1, i) = −i·(1, i) | sound | none |
| 1.2 Check, (B4) is a condition | weights α, 1 − α; t = (1, i), A = L·(1, −i) | first factor u + i(−iu) = 2u, second u + (−i)(−i)u = 0: left 2α, right dim 1 | forces α = 1/2, sound | none |
| 1.2(c), (B4) along E/E₀ | t over E₁ between E₀ and E | rank_(M_E)(t·(E ⊗ Y)) = rank_M(·)/[E₁ : K], rank_(M_(E₀))(λ(t)·Y^(n₁)) = rank_M(·)/[E₀ : K]; ratio [E₁ : E₀] = card n₁ | sound | none |
| 1.3(a) | route | λ_b(t)·A^n for A = ∏ U_(α_i) is the column span with labels α∘pr₁ on κ × n | sound | none |
| 1.3 Check, N₂ | one coordinate, M the field system | card(n)·rank_(N₂)(t·B₂(A)) = card(n)·dim_(K′) t(K′ ⊗ A) = rank(λ_b(t)·A^n): (B4) holds; line K′(1, 0) of rank 1/2 at distance 1/2 from 0 and K′²: (B5) fails | sound; M unnamed | C03 |
| 1.4(a) | join form of the extension lemma | relation closed under sums through [t \| t₁]·B(A ⊕ A₁); equal ranks through λ_b(t)·ψ(A)^n = ψ(λ_b(t)·A^n); the supplier's 1.1(d) asks exactly these and dense first components | sound | none |
| 1.4(a), preimages | rank–nullity | rank χ(s⁻¹C) = rank(C ∩ sW^ι) + rank ker s = rank s⁻¹χ(C) | sound | none |
| 1.5 | K′/K finite; K′ = F̄_P over F_P | N₀ = M_(K′); N₀ = all subspaces, complete, φ an isomorphism; the completion is stated for every measured system (supplier 11.6) | sound | none |
| 2.1 | ϱ = 0 in (lift); ϱ > 0 | const_0 ∗ y = y; ϱ·F(F(π_I)) = F(D_ϱ F(π_I)), a finitely supported pair, so (pair) and Part II 8.2(b) apply | sound | none |
| 3.1 Check | t = (ℓ) | r(ℓS) = r(S); rel(r(S), scale_1 r(S)) = lr = rank(S) (supplier 5.3(b)) | sound | none |
| 3.2(e) against (f) | p = q·1_κ, tS = W^κ | (e): v(q)·κ; (f): v(q^κ) = κ·v(q) | agree | none |
| 3.2 Checks | diag(2, 3); [[1, 1], [1, −1]] | v₂(6) = 1; det −2: 1 at 2, 0 at 3 | sound | none |
| 4.1(d) | t = 1; t = 0; general | 0-term on the left in each; rd(t̄D, t̄X) + rd(D ∩ ker, X ∩ ker) ≤ rd(D, X) from rank–nullity on D, X, D + X | sound | none |
| 4.2 Check (H1) | finite-length system of ℚ over ℤ | reduction: K on (−∞, a], −1 ≤ a ≤ 0, rank a + 1, the chain [0, 1]; a = −1/2 has rank 1/2 | repaired sentence true | none |
| 4.2 Check, step at zero | y = F(zero) with y_a = y_(a/ξ) for all ξ > 0 | a > 0: constant, ⨅ = ⊥; a < 0: constant, ⨆ = ⊤; y_0 = ⨅_(b<0) y_b = ⊤: const_0; const_1 excluded, 2·const_1 = const_2 | sound on every alphabet | none |
| 4.2, mass | ρ(o) | rank ρ(r W) = lr(o) = 1 | N_P has mass 1 | none |
| 4.3 Check | F_4, t = (1, ω)ᵀ | (w, ωw) = (w′, (ω + 1)w′) forces w = 0; both of rank 1 | sound | none |
| 4.4(a) | t = 1, 0, P·1, q prime to P; both inequalities | rank S = lr(rS); 0 = 0; 0 = rel(scale_1 rS, scale_1 o) = 0; rank S both sides; "≥" from [t \| P] on S ⊕ W^κ, "≤" from Y = (S ⊕ W^κ) ∩ ker[t \| −P] with p₁·r(Y) = r(S) ∩ t⁻¹scale_1(o^κ) | sound | none |
| 4.5(a) | K², S = r(ℓ): m = 1, Y₁ = r(ℓ′); m = 2, (Y₁, Y₂) = (r(ℓ), 0), (o, r(ℓ′)), (o, r(ℓ)) | 1/2 = 1/2 (ℓ′ = ℓ), 0 = 0 (ℓ′ ≠ ℓ); h = 1 − 1/2 = 1/2 against 1/2 + 0; 1/2 against 1/2 + 0; 1 against 1/2 + 1/2 | holds, with equality on these | none |
| 4.5(b) | k₀ ≥ 0, k₀ < 0; const_0, const_1 | Σ_(k>k₀) terms + k₀·lr(S) in both cases, matching h(S, n(z)) = h(S, n(z′)) + k₀·lr(S); 0 = 0; lr(S) = lr(S) | sound | none |
| 4.6 | z = const_0; y = z; y constant; the layer cake | 0 ≤ 0; ‖z°‖² at both ends; 0 ≤ 0; ∫ over (k − 1, k] of val(S ⊓ x_a) − [a ≤ 0]·val(S) is val(S ⊓ x_k) − val(S)·1_(k≤0) | sound | none |
| 5.1 Check (A14) | ρ one point, v = (q); ρ empty | (1 − u)·log abs(q) ≤ η(u) + (1 − u)·log abs(q) + η(1 − u); 0 ≤ 0 (the supplier's own Check of 6.3 gives the same values) | sound | none |
| 5.3(a) | q = ±1; S = W | 0; gdef(q·1, W) = Σ_ℓ v_ℓ(q)·log ℓ = log abs(q) | sound | none |
| 6.1(a) | (H1)–(H4) | supplier 5.1(c), 5.1(b), 5.3, 4.5 at φ = 1 with r((F x)_b) = A_b(x): each states the hypothesis | sound | none |
| 6.2 | universes | the supplier's chain theorems output `Type` | sound | none |

## Supplier citations

Read at the open heads of ContinuousRankLatticesAndFiltrations (CRLF), its Part II (CRLF II), LatticeSystemsWithRealScalingAndPlaces (LSRSP), EntropyProfilesAndGaussianModels (EPGM) and its Part II (EPGM II); ArithmeticGaussianGeometries (AGG) in its package on the board at its current head; RealisationOfMatrixRankFunctionalsPartII (RMRF II) in its design on the board.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | CRLF Conventions, 4.3, 9.2, 9.4, 10.1–10.3, 12.1 | yes | yes | |
| Conventions | LSRSP 4.1, 4.2, 4.5, 8.1, 12.2, 12.3, 13.1 | yes | yes | 4.5 covers submodule, lattice and closed systems |
| Conventions | EPGM 1.1, 2.1, 2.2, 4.1–4.6, 7.1, 10.1 | yes | yes | Layers 1–5 on every alphabet; 10.1 names none |
| Conventions | EPGM II 3.1, 5.1, 5.2, 9.1, 11.4 | yes | yes, on the mixed alphabet, as the Conventions now say | |
| Conventions | CRLF II 7.2, 8.2(c), (d) | yes | yes | |
| Conventions | AGG 2.1, 5.1 | yes | yes | |
| 1.1 | CRLF 9.2, 9.3, 10.1, 10.2, 12.1; LSRSP 4.5 | yes | yes | |
| 1.2 | CRLF 9.2, 10.1, 10.2 | yes | yes | |
| 1.3 | CRLF 9.2 | yes | yes | |
| 1.4 | AGG 1.1 | yes | yes | (b), and (d) with equal values, closure under joins and dense first components |
| 1.4 | CRLF 9.3, 10.2, 10.3, 12.1 | yes | yes | |
| 1.5 | CRLF 10.1, 11.6 | yes | yes | 11.6 for every measured system, rel preserved, dense image |
| 2.1 | EPGM II 5.1; EPGM 4.6; CRLF 4.2, 5.1; CRLF II 8.2 | yes | yes | 8.2(a), (b) |
| 2.2 | EPGM II 5.1; CRLF 9.4 | yes | yes | |
| 3.1 | AGG 2.1; LSRSP 13.3, 5.3(b) | yes | yes | 2.1(a), (d); 13.3(c) |
| 3.2 | AGG 2.1; LSRSP 4.2, 5.2, 5.4, 7.2, 8.1; CRLF 10.1 | yes | yes | 7.2 for closed Y ⊆ o^ι |
| 3.2 | RMRF II 1.1 | in the design | yes | no package text yet |
| 4.1 | AGG 2.1; EPGM II 5.1, 5.2; CRLF 1.3, 3.2, 3.3, 10.2; CRLF II 8.2 | yes | yes | |
| 4.2 | AGG 2.1; EPGM 4.6, 4.2, 4.3; LSRSP 8.1, 9.1–9.4, 6.1; CRLF 10.1, 10.2, 3.1; EPGM II 5.3 | yes | yes | 9.2: rank ρ(S) = lr(S), ρ commutes with +, images, ⊕; 9.3(a); 9.4 |
| 4.3 | RMRF II 3.1(d) (Lean line) | in the design | yes | |
| 4.4 | AGG 2.1; LSRSP 4.2, 4.4(c); CRLF 10.1, 10.2, 12.3 | yes | yes | |
| 4.5 | LSRSP 4.2, 4.3, 4.4, 5.3, 11.1, 11.2, 11.3, 13.1, 13.2, 6.1; CRLF 3.2, 10.1 | yes | yes | 13.1(a), (b); 13.2(b); 11.3(b) |
| 4.6 | LSRSP 11.1, 12.2, 12.3, 13.2, 13.5; CRLF 5.1, 6.4, 8.1; CRLF II 4.1, 7.2 | yes | yes | 13.5 for finite-step y and ind n = 0; 12.3(c), (d) |
| 5.1 | EPGM II 5.1, 5.2; CRLF II 8.2; EPGM 7.1, 8.2; AGG 2.1, 6.3; LSRSP 4.2, 8.1, 8.2, 11.4, 12.2, 12.3, 7.2; CRLF 9.4, 10.3 | yes | yes | 12.2(a): Λ is the map of 11.4(c) |
| 5.2 | LSRSP 8.1, 8.2, 12.2, 12.4; EPGM II 5.2, 5.5; CRLF II 8.2 | yes | yes | 5.5 asks (prod) and density in Sub(1) |
| 6.1 | AGG 2.1, 4.1, 4.5, 5.1, 5.3, 6.3 | yes | yes | 4.1(a), (c); 5.1(b), (c); 6.3(b) |
| 6.1 | EPGM II 8.5, 9.1, 11.4, 11.5; LSRSP 11.1, 11.4, 12.2 | yes | yes | |
| 6.1 | RMRF II 3.1 | in the design | yes | (d) |
| 6.2 | EPGM II 4.3, 9.5, 11.4 | yes | yes | |

Dependency check, as printed:

    depcheck: 42 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line. All eight supplier roadmaps are earlier in the merge order; no roadmap cites this one back as a supplier.

## Verified sound

- Declarations read: 102 of 102 (87 restated, compared body by body with the owners' files, all identical; 3 structures and 12 theorems of this roadmap read binder by binder against the README).
- Targets read: 20 sections (1.1–1.5, 2.1, 2.2, 3.1, 3.2, 4.1–4.6, 5.1–5.3, 6.1, 6.2), with the Conventions, consumers, scope and contracts.
- Checks tested: 50 of 50 against the statements of their sections and the supplier sections they cite; 50 correct, one with an unnamed object (C03).
- Source locators opened in this pass: 23 of the 50 file citations, in 15 of the 26 cited files (FH/Matrix, FH/AppIdentity, FMS/Length, FMS/ComapSubmodule, SRI/AppEqRel, SRI/IntCastSurjectiveAct, SRI/DepSubalgebraEndDegreeDepData, SRI/SurjectiveEqCone, LSD/SubHI, GGE/Diophantine/BinaryGaussianModel; P14 ISS/SupIdem, GRE/DigitsCore, GGG/PrimesEqRed, GGG/Pair, GGE14/Analytic/BinaryGaussianModel). With the 11 files of round 1, every cited file has now been opened. The pairing bound of 4.6 is the source's condition word for word in content: z of finite range with z_a = z_⌈a⌉, and b_y(ev z) at most the pairing of the centred reduced filtrations (AAC26 GRE/DigitsCore.lean lines 28–30, proved in ISS/SupIdem.lean line 64). Of the 23, 19 support what they are cited for and 4 do not (FH/Matrix.lean in 1.4, C01; LSD/SubHI.lean in 3.1 and 3.2 and GGE/Diophantine/BinaryGaussianModel.lean in 6.2, C02).
- Sibling citations checked: 29 rows above, covering every item of every `*Needs:*` line; all state what is used; 3 rest on a design.
- Library declarations at the pins: `Algebra.leftMulMatrix_eq_repr_mul`, `IntermediateField.equivMap`, `IntermediateField.finiteDimensional_adjoin`, `Submodule.baseChangeOrderEmbedding`, `FiniteField.frobeniusAlgEquivOfAlgebraic` (its map is · ^ q, q the cardinality of the base field), `tsum_eq_iSup_sum`, `Real.log_nat_eq_sum_factorization`, `Nat.factorization_def`, and `TauCeti.labelEntropy`, each in the file the contracts name. The pinned Tau Ceti has no submodule system, base change, Gaussian geometry or saturated realisation.
- Ownership: base change of systems, image defects, residue data, lattices of filtrations with integer jumps and arithmetic Gaussian geometries were searched by object on main and at the open heads: no other roadmap states them. ContinuousRankLatticesAndFiltrations and ArithmeticGaussianGeometries hand base change, residue geometries and arithmetic Gaussian geometries to this roadmap by name. ArithmeticGaussianGeometries 1.3, 2.3 and 2.4 were read against 4.5 and 3.2(d) and state neither.
- The two statements placed here for other roadmaps (Layer 3, 4.5): their homes are a board package and an open pull request, so they are rightly stated here, each with its sentence of belonging; `additions.json` records them under both slugs; the README has no gap and no contract "to be provided".
- Policy: no `set_option`, no `lemma`, no `#eval` or `#check`, no `sorry` in a definition, no pull-request number, date or process narrative, no machine path; every section has a source line or says what is this roadmap's; no algorithm. The pull request changes only this package's folder.
- Padding: none.

## Not verifiable

- RealisationOfMatrixRankFunctionalsPartII has no package text; 1.1 and 3.1(d) were read in its accepted design, whose numbering a package may change.
- ArithmeticGaussianGeometries was read in its package on the board, which is still under review; its numbering may move again.
- Elaboration was not run in this pass (read-only); the comparison of signatures is by reading, with the elaborated types supplied with the package.
- The universe of the closed systems T_ℓ in the existence theorems (question above).
- For 11 of the 15 source files opened in this pass only the declarations' statements were read, not their proofs; no remark rests on a proof.
- Ownership against board packages on other branches was checked for ArithmeticGaussianGeometries only; no other package's text was available to this pass.

## Source issues

- none

## For the human reviewers

- **Licence.** `IsSystemBaseChange`, `Alphabet.IsResidueData` and `Alphabet.IsArithmeticGaussianGeometry` restate, field for field under other names, three structures of github.com/AndrewVSutherland/alpoge-anon-claude (FMS/BaseChange.lean, SRI/NumberFieldFinrankCondition.lean, SRI/ArithmeticGaussianGeometry.lean); `sources.toml` records Apache-2.0.
- **Licence.** `sources.toml` records the source, raw files of a GitHub repository, as `author-page`, `certified`; the README calls it machine-written and unrefereed.
- **Own statements.** Found in no file of AAC26 read and in no refereed source: uniqueness of base change (1.4(c)), invariance under every automorphism (1.3(b), 4.3(c), 6.1(d)), transport over commutative rings (2.1), residue data from (H1)–(H4) at one prime (4.2).
- **Distance to the library.** Every supplier is an open roadmap or a board package, none is on main; the pinned Tau Ceti has only the label entropy and the CAT(0) and Busemann declarations the suppliers use.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "017d9d1bdd0bfe973b4abb8d38f6af15e02819c8", "job": "RT-ArithmeticGaussianGeometriesPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
