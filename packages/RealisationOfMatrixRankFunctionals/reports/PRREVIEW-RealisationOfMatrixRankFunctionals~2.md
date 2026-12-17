# Review of RealisationOfMatrixRankFunctionals (pull request #7014 at 25af71a)

**Verdict:** accepted

**Summary.** Possibly out of scope: every headline realisation theorem rests on AAC26, a machine-written, unrefereed Lean repository; only the one-label case meets refereed literature. Accepted with no findings: the head is the one the previous review read, and an independent recomputation of the sampled statements, the headline theorems, their routes over a general commutative ring and their Lean forms found nothing false, while every citation of ContinuousRankLatticesAndFiltrations resolves to a section that states what is used. There are two small corrections, both carried over unrepaired from the previous review (two locators and one sentence of the description), and one format note; none blocks. Scope and the licence of three structures that match the source field by field are left to the human reviewers.

## C01 — The locators of 7.6 and 9.2 credit statements to files that do not contain them

A reader who opens the cited file to check the second bullet of 7.6, or the last two laws of 9.2, finds no such statement. (Raised in the previous review; the text is unchanged.)

In 7.6 (line 815) the only locator is TFR/TagPreorder.lean. That file defines the transposed functional N′ (AAC26, TagPreorder.lean line 79) and the shift-law condition as a structure (line 101), but the statement that N′ satisfies the law whenever N does is a theorem of TFR/Reindex.lean (line 34). In 9.2 (line 1031), TFR/Below.lean states nonnegativity, r_φ(0, l) ≤ 0, the reindexing inequality and its equality for onto f (lines 16–36), and TFR/ShiftPreorder.lean only declares structures; neither states that equivalent labellings give equal values or that o_φ′ ≤ o_φ for φ ≤ φ′. Both follow by the route given.

The smallest change: in 7.6, "(AAC26, TFR/TagPreorder.lean, for N′; TFR/Reindex.lean, for its shift law.)"; in 9.2, add "The last two laws are this roadmap's, by the route above", as 6.3 and 7.3 already do.

## C02 — The description says the route goes through words and normal forms, which no realisation theorem uses

The description says: "The route goes through words in distinguished subspaces and their normal forms, length functions, a universal module of a preorder, and the quotients, ultraproducts and completions of ContinuousRankLatticesAndFiltrations." A reader then expects Layers 2–3 to carry the realisations. Following the Needs lines of 6.6, 8.2–8.4 and 9.3–9.4 back through 6.5, 5.1–5.4 and 8.1 reaches only Layers 1 and 5–9 and the supplier; Layers 2–4 are cited by no realisation theorem. (Raised in the previous review; the description is unchanged.)

Text that would be right: "The realisation routes go through length functions, a universal module of a preorder, and the quotients, ultraproducts and completions of ContinuousRankLatticesAndFiltrations; words in distinguished subspaces, their normal forms and the read maps are developed for the consumers."

## N01 — At R = ℤ the existentially bound module structure of the realisation theorems is not the canonical one

The Downstream consumers use 9.4 at R = ℤ. Writing a consequence of `IsShiftPreorderFunctional.exists_rel_colSpan_eq` with the result type `∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℤ W) …` fails to elaborate as soon as the statement mentions `Submodule.pi`: Lean finds `AddCommGroup.toIntModule` where the bound instance is expected. The same statement over a general `R` elaborates. No statement changes; a line in the Conventions (Formal statements) saying that consumers at ℤ should keep `R` general, or transport along the uniqueness of ℤ-module structures, would spare them the search.

## Verified sound

| statement | instances tried | computed | other side (README, Lean or source) | result |
|---|---|---|---|---|
| 1.1 label-increasing (sample) | [1 1] with columns (0, 1) on {0 < 1}, into (1) and into (0) | entry under label 1 allowed into (1); into (0) needs 1 ≤ 0 | Check: yes, no. Source condition: θ_(j′j) ≠ 0 ⇒ a_j ≤ a′_(j′) | agrees |
| 1.2 right-invertible | (2) over ℤ; 0 × 1 and 1 × 0 matrices | 2s = 1 unsolvable; 0 × 0 product is the identity; 1 × 1 product is 0 ≠ 1 | Checks | agrees |
| 1.3 column spans (sample) | v = [[1,1],[1,2]], U = (K, 0), (K, K) | K·(1,1); K² since det v = 1 | Check; source defines the span as image of the product and as sum of column images | agrees |
| 2.3 normal forms | t⁻¹0_1, t = [1 1]; lattice e ∩ t⁻¹e′ | data (∗,∗; [1 1]; 1₂); stacked matrix onto: y from [k; p], then y′ from [k′; p′] with p′y′ = tγ − β | Check and route | agrees |
| 3.1 rank formula (sample) | g ∩ g′; t⁻¹0_1 in field system | rank(U×U′) − rank(U+U′); 2 − 1 = 1 | Checks; source: difference of ranks of spans of an (m ⊔ ι) × n and an m × n matrix | agrees |
| 3.2 convergence (sample) | one index, rel doubled, U_g = V_g = 0, word 0⁻¹0_1 | Λ-labelled spans all 0; value W has rank 1 against 2 | Check; source hypothesis quantifies over labels in Λ ∪ {∗} | agrees |
| 5.1 length functions | ℓ = −dim; identity (iv) | rel(K, 0) = −1; ℓ(tA+B) − ℓ(B) = ℓ(A) − ℓ(A ∩ t⁻¹B) | Check; third identity | agrees |
| 5.2 generic solutions | k = (1); k without rows | S = R^ℕ, coordinate 0, y = 0, l = sθ − c; R^ℕ/S ≅ R^ν | Checks; source module is the product over (ℕ → T) × submodules of R^ℕ | agrees |
| 5.4 universes (sample) | supplier 11.2 Lean statement; source final theorem | quotient module in `Type (max u v)`; source has R, T and system in universe 0 | 5.4(a) and its locator sentence | agrees |
| 6.1 one-sided (sample) | (col) with a = (0), b = (1), t = s = (1), columns labelled 1 | 0 ≤ 1; exchanged 1 ≤ 0 and t not label-increasing | five source fields, same order of arguments, over any commutative ring | agrees |
| 6.2 laws (sample) | S_f·m·S_eᵀ entry; t + t′ = [1 1]·diag·[1; 1]; J 2 × 2 | m(f(k′), e(i′)); [1; 1] label-increasing a → a ⊔ a; rank 1 ≤ 4 | route and Checks; source reindexing along arbitrary maps over ℚ | agrees |
| 6.3 headline | (col): k-th coordinate of t_i·u is t_ki·u; (tri) via π₂ | lies in U(b_k) as a_i ≤ b_k; rank S = rank(t′ span) + rank(S ∩ ker π₂) ≥ sum | Lean `isOneSidedFunctional_rank_colSpan`: measured system, rel Unit ⊤ ⊥ < ∞, U monotone | agrees |
| 6.4(b) headline | ℤ: rank_ℚ((2)) = 1, rank_𝔽₂((2)) = 0; Tau Ceti criterion, both directions | t = U′·1_r·U and 1_r = V′·t·V give N(t) = r·N((1)) | Lean `eq_mul_rank` needs `Field K`; criterion is for rectangular matrices of different sizes | agrees |
| 6.6 headline (sample) | N ≡ 0; Σ n·rank(t_n) on (ℕ, =); t = (1), a = ⊤ | W = 0 realises; rank U(n) = n unbounded; span is ⊤, so mass N((⊤),(1)) | `OrderTop T`, `U ⊤ = ⊤`, W in `Type (max u v)`; source theorem same shape in universe 0 | agrees |
| 6.7 row labels | N(a, t) = rk(⊤, a, t) | each one-sided axiom is an instance, every matrix label-increasing into ⊤ | source theorem realises rk(⊤, a, t) | agrees |
| 7.1 two-sided (sample) | two-sided on (T, T) against 6.7 | (col) and (row) give the two halves of the product law | source structure over ℚ, values ℝ≥0, four fields with (block) a conjunction | agrees; generalised to any R, said so |
| 7.3 one- as two-sided (sample) | one row label | (row), (col) coincide with one-sided ones; (block) = (diag) + (tri) with equality from w = 0 | both definitions in source; bijection is the roadmap's, said so | agrees |
| 7.5 transposition (sample) | (col) of N^T from (row) of N with p = qᵀ; P = {0 < 1} | q_(ii′) ≠ 0 ⇒ a_i ≤ a′_(i′) in Q; values 1 and 0 would need 1 ≤ 0 on (Q, P) | op orders; source states it composed with negation of tags, said so | agrees |
| 7.6 tags (C01) | N((d),(c),(1)) = ∫_(y>d)∫_(x≤c) e^(x−y) | e^(c−d); N′ gives e^(c−d) again | Check; shift-law theorem is in TFR/Reindex.lean | agrees; locator C01 |
| 8.1 auxiliary preorder | ⊤ = (1, 0) with f = diag(v), g = 0; E(σ,s)·F entry; exchange inequality | 1·diag(v) = v; (st)_mi·v(τ_i)_c; D·C = [[p,0],[gp,p′],[mf,m]], no division | route; L(⊤,(1)) = 1 for rank on points | agrees over any commutative ring |
| 8.2 headline (sample) | witnesses E_(c′c), (1, E_(s′s)); X ↔ Y steps; P or Q empty | e_c′·E_(c′c) = e_c; E_(s′s)·δ_s = δ_s′; each step label-preserving; mass 0 | key identity as in source; Lean mass through `Finite.equivFin` | agrees |
| 8.3 headline | points, U = K, K = 0; converse (block) by (iii), (iv); finiteness | rank(pq); rel(A⊕A′, D⊕D′) = rel(A,D) + rel(A′,D′); N ≤ ΣΣ rel(U(a_i), K(b_k)) | Lean existence and `isTwoSidedFunctional_rel_colSpan` with `hfin` | agrees |
| 8.4 relative realisation | Σ n·rank(t_n) | rel(U(n), K) = n, unbounded | Check | agrees |
| 9.1 shift-preorder (sample) | T = ℝ example: (r2), (r3), (r8); new columns labelled +φ at φ = 1, φ′ = 2 | identity columns kept for x ≥ φ; substitution; max(0, φ + x₀); 3 ≠ 1 | twelve axioms equal the source's fields over ℤ; sign of o_φ = sh(−φ)(o) in source | agrees |
| 9.2 laws (C01) | point preorder, proved in Lean from (r1), (r2) | (r2) at (0,1) and (1,1) with κ empty gives 1 = 0 | first Check: no functional when levels are equivalent | agrees; locator C01 |
| 9.3 level realisation (sample) | β(a_i, m) ≤ β(b_k, m′) in three cases; 𝓛 = {0}, n = 1 | m′ = m, m, or an element above a_i; ranks 1 and 0 | route; source adjoins ⊤ and uses the same β | agrees |
| 9.4 headline (sample) | example of 9.1; index set, ultrafilter | rel(U(0),U(−1)) = 1, rel(U(0),U(1)) = 0, rel(U(0),U(−2)) = 2 | source: finite sets of tags × ℕ, ultrafilter above atTop, supplier 11.5 hypothesis holds | agrees |
| 9.5 consequences | (iii) along O_φ′^ρ ⊆ O_φ^ρ ⊆ v[U∘l] + O_φ^ρ | r_φ(v,l) + card(ρ)(φ′ − φ), equal to (r2) | third bullet | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations 9.1, 10.1, 10.2, 11.2, 11.3, 11.5(a), 11.6 | yes | yes | matrix action, rel, rank; outlined routes named as there |
| 1.3 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | column images 9.2; morphisms commute with images 9.3 |
| 2.1 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | ⊕ of 9.2 |
| 2.2 | ContinuousRankLatticesAndFiltrations 9.2, 9.4 | yes | yes | generated family; least system 9.4(b), ℤ/4 Check there |
| 2.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | normal form 9.4(a) and its three adjunctions of coordinates |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rank–nullity |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass systems |
| 3.3 | ContinuousRankLatticesAndFiltrations 1.2, 10.1, 10.3 | yes | yes | contraction inequalities; rd = rel + rel |
| 3.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel |
| 4.1 | ContinuousRankLatticesAndFiltrations 9.2, 10.1, 12.3 | yes | yes | sub-quotient in κ coordinates, mass rel(A, B) |
| 4.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.3 | yes | yes | images tS + B, preimages t⁻¹S′ ∩ A |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | axioms (i)–(iv) |
| 5.3 | ContinuousRankLatticesAndFiltrations 9.1, 9.4 | yes | yes | generated family is a system |
| 5.4 | ContinuousRankLatticesAndFiltrations 10.1, 11.2, 11.3, 11.5, 11.6 | yes | yes | 11.2 names the universe (README and Lean); the others do not, as 5.4 says |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rank–nullity in every measured system, stated there |
| 6.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | field system, Checks |
| 6.6 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.6 | yes | yes | rel-preserving morphism into a strict complete system |
| 8.2 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | (iv); rel as a difference of ranks |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5 hypothesis holds with the family {I} |
| 8.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rel(X, Y) = rank(X + Y) − rank(Y) |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5(a); 11.5(b) rightly not used |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | (iii), (iv) |

Downstream use: 9.4 at R = ℤ (the planned Part II and EntropyProfilesAndGaussianModelsPartII, from "Downstream consumers"), 9 clauses: ring → Mathlib `CommRing`; preorder → Mathlib `Preorder`; (o, sh, r) with twelve axioms → 9.1 `IsShiftPreorderFunctional`; strict complete measured system → ContinuousRankLatticesAndFiltrations 10.1, `IsStrictCompleteSystem`; universe of the module → 5.4; monotone distinguished U → 1.3; v[U∘l] → 1.3 `colSpan`; U(o_φ)^ρ → ContinuousRankLatticesAndFiltrations 9.2, `Submodule.pi`; equality with r_φ → 9.4, nonnegativity 9.2. A probe of the second bullet of 9.5 from the output of 9.4 elaborates over general R; at R = ℤ see N01.
Downstream use: 6.6 (headline; README Summary), 8 clauses: ring → Mathlib; preorder with greatest element → `OrderTop`; N → 6.1 `IsOneSidedFunctional`; finite-mass system → ContinuousRankLatticesAndFiltrations 10.1, `IsStrictCompleteSystem` with rel Unit ⊤ ⊥ < ∞; universe → 5.2, 5.4; monotone distinguished U with U(⊤) = W → 6.6; t[U∘a] → 1.3 `colSpan`; rank = rel(·, 0) → ContinuousRankLatticesAndFiltrations 10.1.
Downstream use: 8.3 with converse (headline; README Summary), 8 clauses: ring → Mathlib; preorders P, Q → Mathlib; N → 7.1 `IsTwoSidedFunctional`; strict complete system → ContinuousRankLatticesAndFiltrations 10.1; universe → 5.4; monotone distinguished U, K → 1.3; q[U∘a] and p⁻¹(1[K∘b]) → 1.3 `colSpan`, `matrixAct`, `Submodule.comap`; finiteness hypothesis of the converse → 8.3, `hfin`.

- Source locators checked against the text: the 15 sampled targets and the headlines, in 15 AAC26 files at commit 91ea0fd (GeneralPosition in both folders, IsomRelIdentity, RelEqENNReal, LenEq, PreorderMatrixRowFromRowsData, Reindex, Reindex2, PreorderMatrixRankBoundElimLamData, TagPreorder, Matrix, Below, MonoLevel, AppUltrafilter, ShiftPreorder), and Li21 Definition 2.2, Theorem 2.4, Theorem 3.3 (arXiv v2, printed pp. 4–6).
- Library declarations opened at the pin: all 32 Mathlib names of the supplier contracts that carry a file, each found in the file named; `Matrix.BlockTriangular` (LinearAlgebra/Matrix/Block.lean:66) is as the Scope section quotes it; Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq` (LinearAlgebra/Matrix/Rank.lean:919) and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (:723).
- Cross-roadmap citations resolved: 79 mentions of 13 sections of ContinuousRankLatticesAndFiltrations at its open head; `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem` have the same bodies as in that roadmap's Lean file, and `IsStrictCompleteSystem` is its finite-mass predicate without the mass field.
- Previous review: no findings; its C01 and C02 are not repaired (same head) and are carried above.
- Automatic checks: all passed. Elaboration of the Lean file: exit 0, seven `sorry` warnings and nothing else; no `set_option`, no sorry'd data, no machine path, no change outside the folder.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) on the seven theorems: none closes. No padding.
- Duplication by object: no Sylvester rank function, labelled rank functional, label-increasing predicate or submodule system in Mathlib or Tau Ceti at the pin (the Sylvester files there are the equation, the matrix and the law of inertia); no other roadmap, open or on main, states these objects.
- Dependency check: `depcheck: 40 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartII (both open; no roadmap on main and none by results is listed); nothing shared. ContinuousRankLatticesAndFiltrations owns systems, quotients, ultraproducts, completions and sub-quotients and its Scope section places the realisation of labelled matrix rank functionals outside itself; Part II (cones of filtrations) is disjoint.

Source independence: 20 passages compared with 2 sources, none shared (AAC26 is Lean code without prose; the axiom list of 6.4(a) is forced); largest share AAC26, 38 of 41 locator lines; contents compared with AAC26's folders (SS/MeasuredSystems, SS/FiniteMassSystems, SS/LatticeSystemsAndDegrees, TFR): independent, each layer draws on two or more folders and the order 1 → 5 → 6 → 7 → 8, 9 is forced by the Needs lines of 6.5, 6.6, 8.1, 8.2 and 9.3.

Research link: 6.4 identifies the one-label functionals with N((1)) = 1 with the Sylvester matrix rank functions of Malcolmson (Li 2021, Definition 2.2, Theorem 2.4), and 8.3 is compared with bivariant Sylvester module rank functions (Li 2021, Theorem 3.3). Rests on README 6.4 and 8.3 and on Li21 §§2–3 as read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for the headlines. Field: ring theory, rank functions on matrices (mathematics). 6.6, 8.2, 8.3 and 9.4 are carried only by AAC26, a GitHub formalisation repository, machine-written and unrefereed; no refereed source found for labelled, two-sided or shift-preorder functionals (the roadmap's own terms). Only 6.4 meets Li, J. Lond. Math. Soc. (2) 103 (2021), 222–249, venue verified on the arXiv record of 1901.07158.

## Not verifiable

- AAC26 files outside the sample (TFR/HcolsMatrix.lean, TFR/MvPolynomialIdentity.lean, TFR/Length.lean, TFR/ElimBound.lean, TFR/GenDirectSumSubmodules.lean and the SS files cited only in Layers 2 and 5.1–5.3) were not opened; no remark rests on them, and the routes of 8.1–8.3 were checked by computation instead.
- Li21 Definition 3.1 lies on printed p. 5, which was read only in part; the published version's numbering was not compared with arXiv v2, which the README says it uses.

## Source issues

- none

## For the human reviewers

- Scope: AAC26 (38 of 41 locator lines) is a machine-written, unrefereed Lean repository, and it alone carries the headlines 6.6, 8.2, 8.3 and 9.4; the consumers named are planned roadmaps. Li21 (refereed) covers only the one-label comparison of 6.4.
- Licence: `IsOneSidedFunctional`, `IsTwoSidedFunctional` and `IsShiftPreorderFunctional` agree field by field (renamed, over a general commutative ring) with three structures of AAC26: files PreorderMatrixRowFromRowsData.lean, TagPreorder.lean and ShiftPreorder.lean of repository AndrewVSutherland/alpoge-anon-claude at 91ea0fd.
- Licence: the manifest records AAC26 as Apache-2.0 and classes its copy as an author's page; the repository's licence file was not opened in this review.
