<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37188#issuecomment-7803781340 -->
Red team round 1 pass a (claude) of a0a638b

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (ten AAC26 files, which are Lean code without prose, statement against code; Li21 at its four locators), none shared in prose; every line of `Suggested.lean` was also matched mechanically against the files of AAC26: three statement lines of `Suggested.lean` coincide with lines of AAC26 (see the human reviewers' section); largest share AAC26, 61 of 65 locators; contents compared with AAC26 (its folders SS/MeasuredSystems, SS/FiniteMassSystems, SS/LatticeSystemsAndDegrees, TFR): independent, since each of Layers 1–3 and 5–6 draws on files of several folders and no layer corresponds to one folder.

**Research link:** Sylvester matrix rank functions and their bivariant extension (Li, 2021; Malcolmson's correspondence, cited there as Theorem 2.4) are the one-label, normalised case of 6.4 and the comparison for 8.3; the realisation theorems themselves come from the machine-written Lean development AAC26 (Alpöge, Anonymous, Claude, 2026). Rests on the README and on Li21 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and one format note, none blocking.

## C01 — Four statements are cited to source files that hold only the definition or the opposite direction

A reader who opens the cited file to find the statement finds something else, and cannot tell which results are the source's and which are this roadmap's.

- 6.3 (ranks of column spans form a one-sided functional) cites SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean and adds that only the extension beyond finite-mass systems is this roadmap's. That file (52 lines, read in full) holds the row-label structure of 6.7, its reduction to a one-sided functional by labelling rows with ⊤, and the existence theorem of 6.6/6.7. It has no statement that ranks of column spans satisfy the five axioms, in finite-mass systems or otherwise.
- The converse of 8.3 has no locator of its own; the section's citation (TFR/HcolsMatrix.lean, TFR/MvPolynomialIdentity.lean, SS/FiniteMassSystems/AppUltrafilter.lean) covers the existence direction only. HcolsMatrix.lean has the single existence theorem, and MvPolynomialIdentity.lean the product-system identities and the ultrafilter step.
- 7.3 (the bijection between one-sided functionals on T and two-sided functionals on (T, point)) cites TFR/TagPreorder.lean and SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean, which hold the two definitions. Among the files of the edition that I could read, the one-sided structure is mentioned in three files only, all under SS, and the only constructions of a two-sided functional are the pull-back and the transposition in TagPreorder.lean.
- 8.4 cites TFR/HcolsMatrix.lean, which states the two-sided theorem; the one-sided corollary is the route 7.3 + 8.3 given in the section.

All four statements are true by the routes the README gives (recomputed below), so no result is affected. The smallest change: in 6.3 replace the closing sentence by one saying that the cited file states the row-label structure and the realisation, and that the statement of 6.3 is this roadmap's, by the route above; add the same sentence ("this roadmap's, by the route above") for the converse of 8.3, for 7.3 and for 8.4, keeping the files as locators of the definitions and of the theorem applied.

## C02 — The terminology is said to be the source's, but the cited files do not use it

The Conventions (Sources) say that "labelled rank functionals, two-sided functionals, tags, shift-preorder functionals, lattice words" are the source's terms. A search of every file of the edition available to me for "two-sided", "lattice word", "labelled"/"labeled", "rank functional" and "shift-preorder" finds none of them; the files have machine-made identifiers and no prose. Only `Tag` (TFR/TagPreorder.lean) and the file name ShiftPreorder.lean correspond. The sentence would be true as: "tags, and the shift of a preorder, are named in the source; the other names (labelled rank functionals, two-sided functionals, shift-preorder functionals, lattice words) are this roadmap's."

## N01 — 9.4 says the realising system is "in general not of finite mass"; by 9.5 it never is

The last route step of 9.4 and its second Check present unbounded mass as something that can happen (and show it in the example of 9.1). The second bullet of 9.5 gives rel(O_φ, O_φ′) = φ′ − φ for every shift-preorder functional, and rel(O_φ, O_φ′) ≤ rel(W, 0), so the mass is infinite always. "Never of finite mass (9.5)" would say it.

## The pass: declarations of `Suggested.lean`

The file has no `variable` or `include` line: every binder is in each declaration's own signature, so nothing can be lost from a section context. Each signature was compared with its README statement.

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `matrixAct` | Conventions | body identical to the supplier's companion file (same three lines) | agrees |
| `IsSubmoduleSystem` | supplier 9.1 | fields identical to the supplier's; W^ι = preimage of ⊥ under 0, so ⊤ ∈ D | agrees |
| `IsMeasuredSystem` | supplier 10.1 | axioms (i)–(iv) field by field; identical to the supplier's | agrees |
| `IsStrictCompleteSystem` | supplier 10.1 | the supplier's `IsFiniteMassSystem` without `mass_lt_top`; rel ≡ 0 on W ≠ 0 fails `strict` | agrees |
| `IsLabelIncreasing` | 1.1 | T = {0<1}: (1) from (0) to (1) true, from (1) to (0) false; columns carry `a`, rows `b` | agrees |
| `colSpan` | 1.3 | field system, v = [[1,1],[1,2]]: U = (K, 0) gives K·(1,1), U = (K, K) gives K²; ι empty gives ⊥ | agrees |
| `IsOneSidedFunctional` | 6.1 | five fields = five axioms; `IsLabelIncreasing a b t` with `N a (s*t) ≤ N b s`; at a = (0), b = (1), s = t = (1) on rank of columns labelled 1: 0 ≤ 1 | agrees |
| `isOneSidedFunctional_rank_colSpan` | 6.3 | K[x] (mass ∞) excluded by `hmass`; with `hmass`, rank(A) ≤ card(κ)·rel(W,0), so `toReal` loses nothing; ι or κ empty: span ⊥, value 0 | true as typed |
| `IsOneSidedFunctional.eq_mul_rank` | 6.4(b) | t = 0: 0 = N((1))·0; t = (1): identity; J (2×2 ones): N(J) = N((1)); over ℤ false (rank_ℚ vs rank_𝔽₂ at (2)), and the statement has `[Field K]` | true as typed |
| `IsOneSidedFunctional.exists_rank_colSpan_eq` | 6.6 | N ≡ 0: zero system; N = c·rank: mass c; W in `Type (max u v)`; ℕ with equality (no ⊤) excluded by `[OrderTop T]` | true as typed |
| `IsTwoSidedFunctional` | 7.1 | (col) `q : Matrix ι ι'` from a′ to a, (row) `p : Matrix κ' κ` from b to b′; (block) split in two fields | agrees |
| `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq` | 8.2 | P, Q points, N = rank: mass rank((1)) = 1; P empty: `Fin 0` labelling, empty matrix, mass 0; μ a point, p, q all ones: rel(ΣU(a_i), ⋂K(b_k)) = N(b, a, J) | true as typed |
| `IsTwoSidedFunctional.exists_rel_colSpan_eq` | 8.3 | points and rank: W = K, U = W, K = 0, rel(qK^ι, ker p) = rank(pq); κ empty: second argument ⊤, both sides 0; μ empty: both 0 | true as typed |
| `isTwoSidedFunctional_rel_colSpan` | 8.3, converse | K[x] with U = W, K = 0 excluded by `hfin`; bound N ≤ Σ_k Σ_i rel(U(a_i), K(b_k)); ι empty: rel(⊥, D) = 0 | true as typed |
| `IsShiftPreorderFunctional` | 9.1 | twelve axioms, (s2) in two fields; `sh (-φ) o` in (r2); example on ℝ: r_φ((1),(x₀)) = max(0, φ + x₀), r₁ = 1, r₋₁ = 0 | agrees |
| `IsShiftPreorderFunctional.exists_rel_colSpan_eq` | 9.4 | example: rel(U(0), U(−1)) = 1, rel(U(0), U(1)) = 0; r ≥ 0 (9.2), so `ENNReal.ofReal` loses nothing; one-point T: no functional exists, statement vacuous there | true as typed |

Headline theorems of the README: 6.3, 6.4(b), 6.6, 8.2, 8.3 with its converse, 9.4. All seven are stated; none is forced through a stand-in. Padding (one-tactic probe by reading): the seven theorems are realisation or classification theorems, none follows from one library lemma; the nine definitions are each used by a stated headline. Nothing to delete.

## The pass: README targets

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 1.1 label-increasing, API | products, blocks, S_f, S_eᵀ | S_eᵀ has entry 1 at (e(i′), i′): condition a′_i′ ≤ a_e(i′) | holds |
| 1.2 right-invertible | (2) over ℤ and ℚ; 0×1; 1×0 | 2s = 1 unsolvable in ℤ; 0×1: vs is the 0×0 identity; 1×0: vs = (0) ≠ (1) unless R = 0 | holds |
| 1.3 column spans | v = [[1,1],[1,2]]; right-invertible v on constant V | K·(1,1) and K²; vV^κ ⊆ V^ρ = vsV^ρ ⊆ vV^κ | holds |
| 2.1 words | constant family; Λ empty | V^ι ∩ t⁻¹V^κ = V^ι; no lattice word without a generator | holds |
| 2.2 values | ℤ/4; field system with U_g = K, U_h = 0; ι′ empty in (c) | {0, {0,2}, W}; ker t = K^ι ∩ t⁻¹0; 0×1 matrix is right-invertible | holds |
| 2.3 normal forms | g ∩ g′; t⁻¹0_1, t = [1 1]; e ∩ t⁻¹e′ | (g,g′;[1 −1];[1 0]); (∗,∗;[1 1];1₂); stacked matrix onto: choose y from (α, δ), then y′ from (β, tδ − γ) | holds |
| 3.1 rank formula | g ∩ g′; antidiagonal | rank U + rank U′ − rank(U+U′); 2 − 1 = 1 | holds |
| 3.2 convergence | rel doubled, U_g = V_g = 0, word 0⁻¹0_1 | ranks 1 and 2 with all Λ-labelled spans 0 | holds; ∗ needed |
| 3.3 Lipschitz (subspace words in measured systems: this roadmap's) | g ⊕ g, U = K, V = 0; each operation | 2 = 2·1; rel(tA,tB), rel(t⁻¹A,t⁻¹B), rel(A∩C,B∩C), rel(A+C,B+C) ≤ rel(A,B) are the supplier's 10.1 | holds |
| 3.4 dense generation | Λ empty; U_g = K alone, ℓ = K·(1,1) | 𝓛 empty; rel(K²,ℓ) + rel(ℓ,K²) = 1 | holds |
| 4.1–4.2 read maps | A = B; κ = 1; A = K², B = K·(1,0), ℓ′, ℓ″ | 0; identity; read ℓ′ = read ℓ″ = W_N, read(ℓ′∩ℓ″) = 0 | holds |
| 5.1 length functions | t = 0; ℓ = c·dim; ℓ = −dim; triangle | ℓ(0) = 0; mass c; rel(K,0) = −1; (iv) is the third identity with (tA+B)∩B = B | holds |
| 5.2 universal module | k without rows; k = (1) | sz = cy ⇒ sθ = c; y = 0 and l = sθ − c; θ_j′j ≠ 0 ⇒ a_j = α_e(j) ≤ a′_j′ | holds |
| 5.3 universal system | five closure formulas; T a point | each recomputed from X = p(1[V∘a] ∩ ker k); p(ker k) | holds |
| 5.4 universes (this roadmap's) | (a), (b) with I, (c) with I = ℕ | max(R,W); max(R,I,W_i); max(R,W), matching the supplier's 11.2 statement and 11.6 route | holds |
| 6.1–6.2 laws | subadditivity, entry bound, reindexing | t+t′ = [1 1]·diag·[1;1]; x·E_ki = (x e_k)(1)(e_iᵀ); J: 1 ≤ 4 | holds |
| 6.3 | (tri) by rank–nullity on the last block; K[x]_(<d) | kernel ∩ span ⊇ t[U∘a] ⊕ 0; N = d·rank | holds |
| 6.4 | (a) against Li21 Definition 2.2; (b); (c) at (p); zero ring | same four conditions; N(t) = N(1_r) = r·N((1)); 1 and 0; N ≡ 0 | holds |
| 6.5 length on the universal system | D = diag(k,[k′;p′])·[[1,0],[θ,1]] | [[k,0],[lk,k′],[p+l′k,p′]], row-reduced to Δ; N([k;tp;p]) = N([k;p]) | holds |
| 6.6 | c·rank; Σ_n n·rank(t_n) on ℕ with equality | mass c; would need rank U(n) = n ≤ mass | holds |
| 6.7 row labels | each axiom of 6.1 with ⊤ on rows | every matrix is label-increasing into ⊤ | holds |
| 7.1–7.2 | (T,T) versus 6.7; entry bound | (col), (row) are the two halves; N(b,a,xE_ki) ≤ N((b_k),(a_i),(1)) | holds |
| 7.3 | (T, point) | (row) unconditional, (col) identical, (block) = (diag)+(tri) | holds |
| 7.4 ultralimits | N_n = n·rank; principal ultrafilter | unbounded, no limit; N_σ₀ | holds |
| 7.5 transposition | P = {0<1}, Q a point | N^T((1),a,(1)) = 1, N^T((0),a,(1)) = 0: (row) in the order of P would give 1 ≤ 0 | holds; opposite orders needed |
| 7.6 tags | integral functional | N((d),(c),(1)) = e^c·e^(−d); columns +u: e^u; rows +u: e^(−u); N′((d),(c),(1)) = e^(c−d) | holds; agrees with the source's two shift identities |
| 8.1 auxiliary preorder | ⊤ = (1,0) with f = diag(v), g = 0; E(σ,s)F = E(τ,st), Π(σ)F = GΠ(τ); exchange inequality | entries recomputed; [[p,0],[gp,p′],[mf,m]] | holds; no division |
| 8.2 | key identity N(X) = N(Y) both ways; mass | all six row/column steps recomputed, each between equal labels; N([0;J]) = N(J) | holds over any commutative R |
| 8.3 | existence route; converse (block), (row), finiteness | upper step rel(t′[U∘a′], D′), lower step ≥ rel(t[U∘a], D); rel(A, D₁∩D₂) ≤ rel(A,D₁) + rel(A,D₂) | holds |
| 8.4 | p = 1, q = t | p⁻¹(1[K∘b]) = K^κ | holds |
| 9.1 | example on ℝ; wrong sign of o_φ | (r2): ∫ to φ plus card(ρ)(φ′−φ); wrong label gives 3 ≠ 1 | holds |
| 9.2 | r ≥ 0; r(0,l) = 0; o_φ′ ≤ o_φ; equivalent levels | (r5) with κ′ empty; ρ×0 times 0×κ; (s4) then (s2); φ′−φ = φ′−φ″ contradiction | holds |
| 9.3 level realisation | β in the three cases of (col); 𝓛 empty; 𝓛 = {0}, n = 1 | m′ = m, m, or an element above a_i; N ≡ 0 and both properties vacuous; ranks 1 and 0 | holds |
| 9.4 | member of 𝒰 for given φ, v, l | {j : n_j ≥ φ, o_φ and l_i ∈ 𝓛_j} | holds |
| 9.5 | identity matrix at level φ′; φ = φ′ | card(ρ)(φ′−φ); 0 | holds |
| Summary, four headline bullets | each against its section | same hypotheses (⊤ for the first; finiteness of rel(U(c),K(d)) for the converse; finite P, Q for finite mass) | agree |

## Supplier citations

Every citation is to ContinuousRankLatticesAndFiltrations, read at its open head (it is earlier in the merge order).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.3, 2.1, 5.1, 5.3 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | submodule systems; the non-commutative Check is there |
| 1.3, 2.1, 2.2, 4.1, 5.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | direct sums, products, powers, column images |
| 1.3, 2.1, 6.6, 8.3, 9.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms are bounded-lattice maps commuting with images and preimages, so they preserve W and column spans |
| 2.2, 2.3, 5.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated family, normal form (a), least system (b) with the ℤ/4 Check |
| 3.3 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | rd; rd = rel + rel is in its Conventions and 10.3 |
| 3.3, 3.4, 4.2, 5.1, 6.3, 6.4, 6.6, 8.2, 8.3, 9.4, 9.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), the four derived inequalities, complete, strict, finite mass |
| 3.1, 6.3, 8.2, 9.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity is stated there for every measured system, in [0, ∞] |
| 3.3 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.2 | yes | yes | names the universe of the quotient's module (R and W) |
| 5.4, 8.3, 9.4 | ContinuousRankLatticesAndFiltrations 11.3 | yes | yes | separation of a complete measured system, rel preserved |
| 5.4, 8.3, 9.4 | ContinuousRankLatticesAndFiltrations 11.5 | yes | yes | its hypothesis holds when every factor is complete; (a) gives the product system and its quotient |
| 5.4, 6.6 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes | route is an ultrapower over ℕ, as 5.4(c) uses |
| 4.1, 4.2 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | strict complete ambient, rel(A,B) < ∞, image ↔ tS + B^ι′, preimage ↔ t⁻¹S′ ∩ A^ι |

Library names at the pins: the two Tau Ceti lemmas (`Matrix.rank_le_iff_exists_mul_mul_eq`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, both in `TauCeti/LinearAlgebra/Matrix/Rank.lean`, over a field) and the Mathlib declarations of the supplier list were opened in the named files; `Matrix.mulVec_surjective_iff_exists_right_inverse` needs a commutative ring and finite index types, which 1.2 has; `Matrix.exists_rank_normal_form` is for square matrices over a field, as the Check of 6.4 says; `Matrix.rank` is defined over a semiring. The pinned Tau Ceti and Mathlib have no submodule systems, label-increasing matrices or Sylvester rank functions (their uses of "Sylvester" are the equation, the map, the law of inertia and resultants).

Ownership: a search of the roadmaps on main and of the open roadmap pull requests for label-increasing matrices, one-sided labelled functionals, shift-preorder functionals and Sylvester rank functions finds only ContinuousRankLatticesAndFiltrations, whose "Downstream consumers" places this subject here. `Suggested.lean` restates three of that roadmap's definitions in its own namespace, so no fully qualified name is shared. The change touches only this package's folder; the one recorded addition (5.4) is a section of this roadmap, with the sentence saying where it belongs.

Dependency check:

```
depcheck: 39 roadmaps, 144 edges, 0 problem(s)
```

## Verified sound

- Declarations read: 16 of 16 (9 definitions and structures, 7 theorems). README targets read: 38 of 38, with the Summary, Conventions, Scope and supplier lists.
- Checks tested: every Check of every section was recomputed (values in the tables above for the ones that pin a convention); none is false, vacuous or a restatement.
- Locators verified: 23 of 23 AAC26 files exist at the cited paths; opened and compared with the README: the one-sided axioms and the inequality behind the monotonicity of 6.5 (PreorderMatrixRowFromRowsData.lean), the length and the realisation of 6.5–6.6 (LenEq.lean), the row-label structure (PreorderMatrixRankBoundElimLamData.lean), the two-sided axioms, tags, transposition and both shift identities (TagPreorder.lean), the two-sided realisation (HcolsMatrix.lean, MvPolynomialIdentity.lean), the twelve shift-preorder axioms (ShiftPreorder.lean), the level construction with `WithTop` and the β map (Below.lean), the all-levels ultraproduct (MonoLevel.lean), and the two inductive word types (SS/LatticeSystemsAndDegrees/GeneralPosition.lean). Li21: Definition 2.2, Theorem 2.4, Definition 3.1 and Theorem 3.3 read at `Li21 line 142`, `line 178`, `line 231`, `line 290`; they state what 6.4 and 8.3 compare with.
- The generality claim of the Conventions: the source's two-sided theory is over ℚ and its shift-preorder theory over ℤ, as the README says; the steps of 8.1, 8.2 and 9.3 were recomputed over a commutative ring and use no division.
- Sibling citations checked: 13 rows above, all found.
- Policy: no `set_option`, no `lemma`, no pull-request numbers, no machine paths, no gap; every target has a locator.

## Not verifiable

- Whether a converse of 6.6 or of 8.3 is stated somewhere in the source repository outside the files available to me (221 files of the edition): C01 rests on the cited files, which were read.
- No Lean was run in this pass; "true as typed" rests on reading the signatures, which carry all their binders.
- The numbering of the published version of Li21 against arXiv v2 (the README cites the arXiv numbering and says so).

## Source issues

- none

Source independence: 14 passages compared with 2 sources (ten AAC26 files, which are Lean code without prose, statement against code; Li21 at its four locators), none shared in prose; every line of `Suggested.lean` was also matched mechanically against the files of AAC26: three statement lines of `Suggested.lean` coincide with lines of AAC26 (see the human reviewers' section); largest share AAC26, 61 of 65 locators; contents compared with AAC26 (its folders SS/MeasuredSystems, SS/FiniteMassSystems, SS/LatticeSystemsAndDegrees, TFR): independent, since each of Layers 1–3 and 5–6 draws on files of several folders and no layer corresponds to one folder.

Research link: Sylvester matrix rank functions and their bivariant extension (Li, 2021; Malcolmson's correspondence, cited there as Theorem 2.4) are the one-label, normalised case of 6.4 and the comparison for 8.3; the realisation theorems themselves come from the machine-written Lean development AAC26 (Alpöge, Anonymous, Claude, 2026). Rests on the README and on Li21 as read.

## For the human reviewers

- **Scope.** 61 of 65 source locators are to AAC26, a machine-written, unrefereed Lean repository (`sources.toml`, version note); Li21 is a comparison only. No refereed source states the realisation theorems 6.6, 8.3 or 9.4.
- **Licence.** AAC26 is recorded as Apache-2.0 on a GitHub repository classed as an author page. Three statement lines of `Suggested.lean` (the two block-triangular axioms, lines 206 and 306, and one binder line) coincide with lines of TFR/TagPreorder.lean, TFR/ShiftPreorder.lean and SS/MeasuredSystems/LenEq.lean; no declaration name coincides.
- **Reuse.** `IsShiftPreorderFunctional` has the same twelve axioms, binder letters and argument order as the structure of TFR/ShiftPreorder.lean, over R in place of ℤ, with other field names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a0a638be9a6262a11d5165c027cbad7ca7f559aa", "job": "RT-RealisationOfMatrixRankFunctionals~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
