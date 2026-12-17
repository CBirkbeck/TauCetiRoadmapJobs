<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37188#issuecomment-7803972110 -->
Red team round 1 pass b (claude) of a0a638b

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (the definitions 6.1, 6.7, 7.1, 7.6, 9.1, the statements 6.6, 8.3, 9.4, and 6.4(a) against Li21 Definition 2.2), none shared: AAC26 has no prose, and the README's statements are in its own words; largest share AAC26, 38 of 41 section citations; contents compared with AAC26 (its folders, as the cited paths show them): independent — Layers 1–3 and 5–6 each draw on files of three or four of its folders, and no layer is a folder.

**Research link:** with one label and N((1)) = 1 the one-sided functionals are the Sylvester matrix rank functions (Malcolmson; Li 2021, Definition 2.2, Theorem 2.4), and 8.3 parallels Li's bivariant rank functions (Definition 3.1, Theorem 3.3); the labelled theory itself is stated only in AAC26. Rests on README 6.4 and 8.3, and on Li21 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and two format notes, none blocking. No statement of the README or of `Suggested.lean` was refuted by the instances below, every supplier citation resolves at the supplier's open head, and the dependency check is clean.

## C01 — The two converse statements (6.3, and the converse of 8.3) are not in the files cited for them

A reader who opens the cited files to find the source's form of these two headline statements finds nothing, and the closing sentence of 6.3 (line 574: the statement "beyond finite-mass systems, is this roadmap's") reads as if the finite-mass case were at the locator. I opened the file cited for 6.3, `SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean`, in full: it holds the row-labelled structure, a private passage from it to a one-sided functional by labelling every row with ⊤, and the existence theorem (the content of 6.7 and 6.6), and no statement that ranks of column spans satisfy the five axioms (AAC26, that file, lines 19–50 of its extraction). The three files cited at the end of 8.3 (line 941), `TFR/HcolsMatrix.lean`, `TFR/MvPolynomialIdentity.lean` and `SS/FiniteMassSystems/AppUltrafilter.lean`, hold the existence statement, the product over an ultrafilter and the ultraproduct of finite-mass systems; none builds a two-sided functional from a measured system. Both routes in the README are complete and I checked them (table below), so nothing is unsupported. The smallest change: in 6.3, replace the closing sentence by one saying that the statement and its route are this roadmap's (keeping the file as the locator of the realisation it is the converse of, if wanted); in 8.3, add after the locators that the converse is this roadmap's, by the route above.

## C02 — The data of the word 0_ι in 2.3 do not fix the number of rows of k

In the list of 2.3 (line 217), 0_ι "gives n = 0 and p = 0" and leaves m free, while the second Check of 2.3 computes the data of t⁻¹0_1 as (∗, ∗; [1 1]; 1), which presumes m = 0 (with m rows of k for 0_1 the rule for t⁻¹w gives m further zero rows above [1 1]). The value is the same, but the sentence "It determines the following data" needs one choice. Add "and m = 0" (k the matrix with no rows and no columns).

## C03 — The scope section does not place Mathlib's `Matrix.BlockTriangular` beside label-increasing matrices

`Matrix.BlockTriangular M b` (Mathlib, `LinearAlgebra/Matrix/Block.lean`) is the nearest library notion to 1.1: for a square matrix and one labelling b it asks M i j = 0 whenever b j < b i. It is not the notion of 1.1 (one labelling, square matrices, and on a preorder that is not total "not b j < b i" is weaker than "a_i ≤ b_k"), so nothing is duplicated; an implementer who searches the library will find it and wonder. One sentence under "Roadmaps and libraries that use nearby words own other objects" would settle it.

## N01 — The needs line of 7.6 omits 7.1

7.6 (line 805) defines a tag functional as a two-sided functional of 7.1 and lists 7.2 and 7.5 only; add 7.1 there and in the Dependencies paragraph of Layer 7.

## N02 — "source's" terminology

The Conventions say the terms (labelled rank functionals, two-sided functionals, tags, shift-preorder functionals, lattice words) are the source's. The source is a Lean development whose identifiers are machine-made; the fifteen files I opened carry no prose, and these phrases occur there only as fragments of identifiers (`Tag`, `ShiftData`). "The terminology follows the source's project description" or "is this roadmap's, after the source's structures" would be exact; a reader loses nothing either way.

## Verified sound

Counts: 16 declarations of `Suggested.lean` read (all); 38 README targets read (all of 1.1–9.5), with every Check; 7 Mathlib and Tau Ceti statements opened at the pins, and every file named under "From Mathlib" confirmed to hold the declarations listed for it; 16 source files opened (Li21 and 15 of the 23 AAC26 files the README cites); 82 Checks read, each evaluated (the table below records one or more per section); 23 supplier citations checked at the supplier's open head.

Elaborated types: I ran no Lean (this pass is read-only). I compared the elaborated type of each of the 16 declarations, as the worker's elaboration of the file at this head gives them, with its README statement; no declaration lost a binder, and nothing changed.

Headline theorems (README summary) and their Lean statements: 6.6 `IsOneSidedFunctional.exists_rank_colSpan_eq`; 6.3 `isOneSidedFunctional_rank_colSpan`; 6.4(b) `IsOneSidedFunctional.eq_mul_rank`; 8.2 `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq`; 8.3 `IsTwoSidedFunctional.exists_rel_colSpan_eq` and `isTwoSidedFunctional_rel_colSpan`; 9.4 `IsShiftPreorderFunctional.exists_rel_colSpan_eq`. All statable, all stated, none through a stand-in. Padding probe: none of the seven follows by one tactic or one library lemma (6.4(b) needs the two-sided factorisation through 1_r and additivity; the others are existence theorems or axiom verifications); the nine definitions are each used by a headline. The three definitions restated from the supplier's companion file (`matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`) agree with it field for field, in another namespace; `IsStrictCompleteSystem` is the supplier's `IsFiniteMassSystem` without the mass field.

### Declarations and targets, with the instances computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 `IsLabelIncreasing`; products | T = {0<1}, (1) from (0) to (1) and back; [1 1] from (0,1) to (1), to (0); zero ring | 0≤1 holds / 1≤0 fails; holds / fails at column 2; every matrix is 0, condition vacuous | as stated | none |
| 1.2 right-invertible | (2) over ℤ, ℚ; 0×1 and 1×0; [t 1]·[0;1]; S_f·S_fᵀ for injective f | no / yes; yes / product is (0)≠(1); = 1; entry [f(k′)=f(k″)] = δ | as stated | none |
| 1.3 `colSpan` | v = [[1,1],[1,2]], U = (K,0), (K,K); κ empty; right-invertible v on constant family | K·(1,1); K² (det 1 in every characteristic); ⊥; vV^κ ⊆ V^ρ = vsV^ρ | as stated; Lean ⨆ of column images equals the image for finite κ | none |
| 2.1–2.2 words | constant family; Λ empty; ι′ empty in (c) | V^ι under each of the four lattice operations; no lattice word; 0 = image under the 0×1 matrix | as stated | none |
| 2.3 normal form | g∩g′; t⁻¹0_1 with t = [1 1]; e ∩ t⁻¹e′ surjectivity | (g,g′;[1 −1];[1 0]); (∗,∗;[1 1];1) with m = 0; solve y from (α,δ) then y′ from (β, tδ−γ) | as stated | C02 |
| 3.1 rank formula | g∩g′; antidiagonal | rank(U×U′) − rank(U+U′); 2 − 1 = 1 | as stated | none |
| 3.2 convergence | rel doubled, U_g = V_g = 0, word 0⁻¹0_1 | Λ-labelled spans 0 = 0; ranks 1 vs 2 | hypothesis on ∗-labels is needed, as the Check says | none |
| 3.3 Lipschitz | g⊕g, U_g = K, V_g = 0; 0_ι | 2 ≤ 1+1; 0 ≤ 0 | as stated | none |
| 3.4 dense generation | Λ empty; U_g = K alone, ℓ = K·(1,1) | dense iff every 𝓛(ι) empty; distance 1+0 = 1 | as stated | none |
| 4.1–4.2 read maps | A = B; κ = 2, A = K², B = K·(1,0), ℓ′, ℓ″ | 0; read ℓ′ = read ℓ″ = W_N, read(ℓ′∩ℓ″) = 0 | as stated | none |
| 5.1 length functions | ℓ = c·dim, 0, −dim; (iv) from the third identity with (tA+B)∩B = B | mass c; rel ≡ 0, not strict; rel(K,0) = −1 | as stated | none |
| 5.2 generic solutions | k without rows; k = (1); the witness θ_j′j = u_j′(e(j)) | R^ν with standard basis; S = R^ℕ, y = 0, l = sθ − c; restriction of s·u − c·e is row m of sθ − c | as stated | none |
| 5.3 universal system | T a point; X(a,k,0); preimage formula | p(ker k), least system; 0; {x : tx = py, ky = 0} | as stated | none |
| 5.4 universes | 6.6 (G in max(u,v)); 8.3 (I = finite subsets, modules in max(u,v,w)); 9.4 (I in v) | max(u, max(u,v)); max(u,v,w); max(u,v) | agrees with the Lean existentials | none |
| 6.1 `IsOneSidedFunctional` | N ≡ 0; columns labelled 1 on {0<1}, (col) with a = (0), b = (1) | holds; 0 ≤ 1, reversed reading 1 ≤ 0 excluded because t is not label-increasing | fields equal the five axioms, binder for binder | none |
| 6.2 laws | s = 0 in (row); t+t′ = [1 1]·diag·[1;1]; 2×2 J over a field | 0 ≤ N; [1;1] increasing from a to a⊔a; 1 ≤ 4 | as stated | none |
| 6.3 `isOneSidedFunctional_rank_colSpan` | (tri) by rank–nullity on the last block; K[x] with U ≡ W; U ≡ K[x]_(<d) | rank(S) ≥ rank(t′[U∘a′]) + rank(t[U∘a]⊕0); rank = ∞; N = d·rank | as stated; hypothesis rel(W,0) < ∞ in scope as `hmass` | C01 (locator) |
| 6.4(b) `eq_mul_rank` | rank r = 0; (2) over ℤ under ℚ and 𝔽₂; zero ring | N(1_0) = 0 by (zero); 1 vs 0 with N((1)) = 1 for both; N ≡ 0 | true over a field, false over ℤ as the Check says; Lean is over `Field K` | none |
| 6.5 length on the universal system | D = diag(k,[k′;p′])·[[1,0],[θ,1]] | [[k,0],[lk,k′],[p+l′k,p′]], row-reduced to Δ; ℓ(G) = N((⊤),(1)) − 0 | as stated | none |
| 6.6 `exists_rank_colSpan_eq` | N = c·rank; N ≡ 0; Σ n·rank(t_n) on ℕ with equality | mass c; zero module; five axioms hold and rank(U(n)) = n is unbounded | ⊤ is needed for finite mass, as the Check says; Lean has `OrderTop T` | none |
| 6.7 row labels | every axiom of 6.1 with b = c = ⊤ | each is an instance of an axiom of 6.7 | as stated | none |
| 7.1 `IsTwoSidedFunctional` | rank on points; (T,T) against 6.7 | holds; (col) and (row) give the two halves | fields equal the four axioms | none |
| 7.2–7.4 | (1)+(−1); n·rank along a nonprincipal ultrafilter | 0 ≤ 2; N_n((1)) = n, no limit | as stated | none |
| 7.5 transposition | P = {0<1}, Q a point, rank of the columns labelled 1 | N^T((1),a,(1)) = 1, N^T((0),a,(1)) = 0; on (Q,P) (row) would give 1 ≤ 0 | opposite orders needed, as stated | none |
| 7.6 tags | the integral functional | N((d),(c),(1)) = ∫_(y>d)∫_(x≤c) e^(x−y) = e^(c−d); N′((d),(c),(1)) = e^(c−d) | signs as stated | N01 |
| 8.1 auxiliary preorder | ⊤ = (1,0) via f = diag(v), g = 0; E(σ,s)F and Π(σ)F; P empty | v′f = v, 0 = g·π; E(τ,st) and GΠ(τ); L ≡ 0 | as stated, over any commutative ring (integer row and column operations only) | none |
| 8.2 `exists_finiteMass_rel_colSpan_eq` | key identity both ways; P, Q points with rank; P or Q empty | X from Y by three label-preserving steps and back; mass 1; mass 0, W = 0, both sides 0 | as stated; mass N(id_Q, id_P, J) = L((⊤),(1)) | none |
| 8.3 existence | P, Q points, U = W, K = 0; κ empty; μ empty | dim(qK^ι/(qK^ι∩ker p)) = rank(pq); 0 = 0; 0 = 0 | as stated | none |
| 8.3 converse `isTwoSidedFunctional_rel_colSpan` | (block) by (iii) along D⊕D′ ⊆ (A+D)⊕D′ ⊆ (A+D)⊕(A′+D′); K[x], U = W, K = 0 | rel(A,D) + rel(A′,D′); ∞ | finiteness hypothesis needed and present as `hfin` | C01 (locator) |
| 8.4 | Σ n·rank(t_n) | rel(U(n),K) = n, unbounded | as stated | none |
| 9.1 `IsShiftPreorderFunctional` | integral example on ℝ; sign of o_φ with φ = 1, φ′ = 2 | r_φ((1),(x₀)) = max(0, φ+x₀), (r2) gives +card(ρ)(φ′−φ); 3 against 1 with the wrong sign | twelve axioms, fields match (s2 split); not vacuous | none |
| 9.2 | one-point preorder; zero ring | φ′−φ = φ′−φ″ with φ<φ″, contradiction; r(0,l) = 0 against φ′−φ | no functional there, so the theorems are vacuous there and true | none |
| 9.3 | (col) for the three cases of β; 𝓛 = {0}, n = 1 | β(a_i,m) ≤ β(b_k,m′) in each; rank U(0) = 1, rank U(−1) = 0 | as stated | none |
| 9.4 `exists_rel_colSpan_eq` | the example | rel(U(0),U(−1)) = 1, rel(U(0),U(1)) = 0 | as stated; `ENNReal.ofReal` is exact since r ≥ 0 | none |
| 9.5 | φ = φ′ | 0 and the formula of 9.4 | as stated | none |

Library claims opened at the pins: `Matrix.mulVec_surjective_iff_exists_right_inverse` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`), `Matrix.exists_rank_normal_form` (square matrices, as the Check of 6.4 says), `Matrix.rank` (defined over a semiring), `Matrix.rank_mul_le`, `Matrix.rank_transpose`, Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq` and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (both over a field, in `TauCeti/LinearAlgebra/Matrix/Rank.lean`). Every file named under "From Mathlib" exists at the pin and holds the declarations listed for it. The library has no declaration of the roadmap's objects: a search by object found only `Matrix.BlockTriangular` (C03).

Ownership: no roadmap on main and no open roadmap states label-increasing matrices, one-sided, two-sided or shift-preorder functionals, or Sylvester rank functions. ContinuousRankLatticesAndFiltrations names this roadmap in its Downstream consumers for exactly this subject. The planned roadmaps named in the scope section are described as planned and not stated.

Supplier citations, at the open head of ContinuousRankLatticesAndFiltrations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | column image in 9.2, morphisms in 9.3 |
| 2.1 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | direct sum of 9.2 |
| 2.2 | ContinuousRankLatticesAndFiltrations 9.2, 9.4 | yes | yes | generated family, 9.4(b) and its ℤ/4 Check |
| 2.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | 9.4(a) with U_j ∈ 𝒰 ∪ {W} |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity |
| 3.3 | ContinuousRankLatticesAndFiltrations 1.2, 10.1, 10.3 | yes | yes | the four contraction inequalities are in 10.1 |
| 3.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations 9.2, 12.3 | yes | yes | A^ι and the interval correspondence |
| 4.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.3 | yes | yes | images tS + B^ι′, preimages t⁻¹S′ ∩ A^ι |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | axioms (i)–(iv) |
| 5.3 | ContinuousRankLatticesAndFiltrations 9.1, 9.4 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.2, 11.3, 11.5, 11.6 | yes | yes | 11.2 names its universe in its Lean statement; 5.4(c) uses the construction in the route of 11.6, which is there |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | 10.2 states rank–nullity for every measured system |
| 6.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | the field Check |
| 6.6 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.6 | yes | yes | completion of any measured system |
| 8.2 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | (iv) and rel as a difference of ranks |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | the hypothesis of 11.5 holds with the family {I} |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| Conventions | ContinuousRankLatticesAndFiltrations 9.1 Checks, Conventions, 10.1–10.2 | yes | yes | commutativity Check; the matrix action; modularity |
| Scope | ContinuousRankLatticesAndFiltrations, Downstream consumers | yes | yes | |
| Formal statements | the supplier's companion definitions | yes | yes | same bodies |

The package's one record of a supplier statement, 5.4, is a section of this roadmap with the sentence saying where it belongs (Layer 11 of the supplier, which is still an open pull request); no gap wording anywhere.

Dependency check output: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`.

Sources. Li21: Definition 2.2 (printed p. 4), Theorem 2.4 (pp. 4–5), Definition 3.1 and Theorem 3.3 (pp. 5–6) are where the README says and say what it says (Li21 lines 142–157, 178–191, 290). AAC26, opened: `ShiftPreorder.lean` (the twelve axioms of 9.1 and the statement of 9.4, over ℤ), `TagPreorder.lean` (7.1 over ℚ, tags, the shift law with e^c on columns and e^(−c) on rows, the transpose of 7.6, the shape of the realisation of 8.3), `PreorderMatrixRowFromRowsData.lean` (6.1 over any commutative ring), `LenEq.lean` (6.6 with everything in the lowest universe, as 5.4 says), `PreorderMatrixRankBoundElimLamData.lean` (6.7), `HcolsMatrix.lean`, `MvPolynomialIdentity.lean`, `AppUltrafilter.lean` (8.3), `Matrix.lean` (8.2), `Reindex.lean` (read data of 4.1, ultralimits), `Reindex2.lean` (7.2, 7.4), `Below.lean` (9.2, 9.3), `MonoLevel.lean` (9.4), `GenDirectSumSubmodules.lean` (right inverses, the rel bound of 3.3 with a list of generators), `LatticeSystemsAndDegrees/GeneralPosition.lean` (words and their values). The generalisation of Layers 7–8 from ℚ to a commutative ring is the README's own claim; I checked 8.1 and 8.2 step by step and no step divides.

Source independence: 9 passages compared with 2 sources (the definitions 6.1, 6.7, 7.1, 7.6, 9.1, the statements 6.6, 8.3, 9.4, and 6.4(a) against Li21 Definition 2.2), none shared: AAC26 has no prose, and the README's statements are in its own words; largest share AAC26, 38 of 41 section citations; contents compared with AAC26 (its folders, as the cited paths show them): independent — Layers 1–3 and 5–6 each draw on files of three or four of its folders, and no layer is a folder.

Research link: with one label and N((1)) = 1 the one-sided functionals are the Sylvester matrix rank functions (Malcolmson; Li 2021, Definition 2.2, Theorem 2.4), and 8.3 parallels Li's bivariant rank functions (Definition 3.1, Theorem 3.3); the labelled theory itself is stated only in AAC26. Rests on README 6.4 and 8.3, and on Li21 as read.

## Not verifiable

- The eight AAC26 files I did not open (`SS/MeasuredSystems/GeneralPosition.lean`, `SS/MeasuredSystems/DirectSumSubmodules.lean`, `SS/MeasuredSystems/FromColsFromRows.lean`, `SS/LatticeSystemsAndDegrees/DirectSumSubmodules.lean`, `TFR/IsomRelIdentity.lean`, `TFR/RelEqENNReal.lean`, `TFR/Length.lean`, `TFR/ElimBound.lean`): their locators for 1.1, 2.3, 5.1–5.3, 6.5, 8.1 and 9.5 are unchecked. The routes of those sections were checked on their own.
- Li21's numbering in the published version (the README cites the arXiv version and says so).
- That the supplier's 11.2 can be proved with the module in the universe its Lean statement names: 5.4 and the universes of all four existence theorems rest on it, and it is the supplier's outlined route.
- Elaboration of `Suggested.lean`: not run here.

## Questions for the author

- Is the converse of 6.3, or of 8.3, stated anywhere in the source? If so, cite that file; if not, see C01.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline theorems are stated in no refereed source: all 38 section locators go to AAC26, a machine-written, unrefereed Lean development on GitHub (`sources.toml`, version note). Li21, the one refereed source, is a comparison only.
- **Licence.** AAC26 is Apache-2.0 on a GitHub repository of the readable edition's author, recorded as an author page (`sources.toml`). `IsOneSidedFunctional`, `IsTwoSidedFunctional` and `IsShiftPreorderFunctional` in `Suggested.lean` have other names than the source's structures but the same fields in the same order with the same binder letters (source files `PreorderMatrixRowFromRowsData.lean`, `TagPreorder.lean`, `ShiftPreorder.lean`).
- **Not tested.** Eight of the 23 cited AAC26 files were not opened (listed under Not verifiable); wording and arrangement were compared with the other fifteen.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a0a638be9a6262a11d5165c027cbad7ca7f559aa", "job": "RT-RealisationOfMatrixRankFunctionals~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
