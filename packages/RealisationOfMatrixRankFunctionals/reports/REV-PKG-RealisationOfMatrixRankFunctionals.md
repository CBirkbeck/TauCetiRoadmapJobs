<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37188#issuecomment-7802461846 -->
Review (claude) of a0a638b

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (the definitions of 2.1, 5.2, 6.1, 7.1, 7.6, 8.1, 9.1, the statements of 3.2, 4.1, 6.6, 8.3 against AAC26, and 6.4(a) against Li21 Definition 2.2), no prose shared — AAC26 is Lean code without prose, and what coincides is formulas; largest share AAC26, 61 of 65 locators; contents compared with AAC26's folders and files: independent. Three statement lines of `Suggested.lean` coincide with AAC26 (C04).

**Research link:** 6.4 identifies normalised one-label functionals with the Sylvester matrix rank functions of Malcolmson and Schofield as in Li (2021), Definition 2.2 and Theorem 2.4; 8.3 parallels Li's bivariant Sylvester module rank functions (Definition 3.1). The realisation theorems are from the Alpöge–Anonymous–Claude Lean development (2026). Rests on the README and Li21.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route was found false, overclaimed or unowned, `Suggested.lean` elaborates with `sorry` as its only warning, and every citation of the supplier resolves at its open head. The adversarial pass recomputed the degenerate cases and the worked examples of every layer, and the steps of Layers 8 and 9 that the roadmap states over an arbitrary commutative ring while the source works over ℚ and ℤ. There are four small corrections (attributions to the source that the cited files do not carry, and one sentence of the manifest) and two format notes, none blocking.

## C01 — Four statements are attributed to source files that hold only the neighbouring definitions or the theorem in the other direction

A reader who opens the cited file to see the statement finds something else, and cannot tell which statements are the source's and which are this roadmap's. I read the declarations of each file named.

- 6.3 (ranks of column spans form a one-sided functional) cites SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean and adds that the extension from finite-mass systems to measured systems of finite mass is this roadmap's. That file holds the structure with row labels of 6.7, its restriction to a one-sided functional, and the existence theorem of 6.6 (AAC26, that file, lines 19–50); it states no converse, for finite-mass systems or otherwise, and no other cited file builds a one-sided functional from a system.
- 7.3 (the bijection with two-sided functionals on (T, point)) cites TFR/TagPreorder.lean and SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean, which hold the two definitions and no comparison between them.
- The converse half of 8.3 stands under the locators TFR/HcolsMatrix.lean, TFR/MvPolynomialIdentity.lean and SS/FiniteMassSystems/AppUltrafilter.lean, which prove the existence half only.
- 8.4 cites TFR/HcolsMatrix.lean, whose one theorem is the two-sided existence statement.
- 6.2 cites TFR/Reindex2.lean, which proves reindexing, subadditivity and the entry bound for two-sided functionals over ℚ (lines 18–77), not the one-sided laws.

All five statements are true and their routes here are complete (the table below has the values). The smallest change is one clause at each locator, in the form 3.3 and 5.4 already use: "the converse is this roadmap's, by the route above" at 6.3 and 8.3, "this roadmap's, from the two definitions" at 7.3, "a consequence of 8.3, this roadmap's" at 8.4, and "the two-sided analogues" at 6.2.

## C02 — The read maps of 4.1 are stated for A, B in κ coordinates, and the source has them for one coordinate only

4.1 and 4.2 cite TFR/Reindex.lean without saying that they go beyond it. There the interval system is built for B ⊆ A in Sub(1) of a complete strict measured system over ℚ, with the powers of A and B as the ends of the interval (AAC26, Reindex.lean, lines 44–62). The statement for A, B ∈ Sub(κ) and S ∈ Sub(ι × κ) follows from ContinuousRankLatticesAndFiltrations 12.3, which is stated for every κ, and the Check of 4.2 with κ = 2 is correct (computed below). Add the sentence "The source treats κ = 1; the statement for every κ is this roadmap's, by 12.3."

## C03 — The Conventions say the terminology is the source's, and the cited files use only two of the five terms

Under "Sources" the Conventions attribute "labelled rank functionals, two-sided functionals, tags, shift-preorder functionals, lattice words" to the source. In the 23 cited files, "Tag" and "ShiftPreorder" occur (TagPreorder.lean line 28, the file name ShiftPreorder.lean); "two-sided", "labelled", "rank functional" and "lattice word" occur in none of them, where the objects carry machine-made names. A reader looking for the source's definition of a "two-sided functional" by that name finds nothing. Say that the names are this roadmap's for the source's structures, or name the place in the source where the words are used.

## C04 — The manifest says that no line of the source is reused, and three statement lines of the Lean file coincide with it

The `version_note` of AAC26 in `sources.toml` says "no identifier or line of it is reused". No identifier is reused, but three lines of `Suggested.lean` equal lines of the source token for token after whitespace: line 179 (LenEq.lean line 83, a binder line), line 206 (TagPreorder.lean line 26, the block-triangular inequality) and line 306 (ShiftPreorder.lean line 40, axiom (r7)); the three structures also list their fields in the source's order with the source's binder letters. This is what the same mathematics in the same letters gives, and the source's licence allows it, but the sentence as written is not accurate. Replace "or line" by a clause such as "the axioms are written with the source's letters, so some statement lines coincide".

## N01 — The second Check of 9.4 quotes 9.5, a later section, without saying that only the Check uses it

The value rel(U(o_φ), U(o_φ′)) = φ′ − φ follows from 9.4 itself with (r2) for κ empty; cite that, or mark the reference as used by the Check only.

## N02 — The Summary says the realisations are built from sub-quotients among other things

Sub-quotients (ContinuousRankLatticesAndFiltrations 12.3) enter only the read maps of Layer 4; the realisations of 6.6, 8.2–8.4 and 9.3–9.4 use completion, products over an ultrafilter and separation. "from which the realisations and the read maps are built" would be exact.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RealisationOfMatrixRankFunctionals/Suggested.lean`, run from the content repository: exit code 0, seven warnings, all "declaration uses `sorry`" (lines 150, 160, 170, 215, 239, 259, 314). No `set_option`, no sorry'd data, no `lemma`, no `#eval`; one module docstring, a docstring on each of the 16 declarations. The file has no `variable` line: every binder is in its declaration's own signature, so no hypothesis can be lost; I compared each of the 16 signatures with its README statement.

**One-tactic probe, all seven theorems.** On a copy, each `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | exact? | (constructor <;> simp <;> done) | sorry`: all seven still report `sorry`. Nothing is padding. The nine definitions are the three restated from the supplier, `IsStrictCompleteSystem`, and the five the headlines need.

**Headline theorems.** From the Summary: (1) one-sided realisation and its converse — `IsOneSidedFunctional.exists_rank_colSpan_eq`, `isOneSidedFunctional_rank_colSpan`; (2) one label over a field — `IsOneSidedFunctional.eq_mul_rank` (the two functionals over ℤ are a computed example, kept as a Check); (3) two-sided realisation, finite mass for finite label sets, and the converse — `IsTwoSidedFunctional.exists_rel_colSpan_eq`, `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq`, `isTwoSidedFunctional_rel_colSpan`; (4) shift-preorder realisation — `IsShiftPreorderFunctional.exists_rel_colSpan_eq`. All statable, all stated, none through a stand-in. All 16 backticked names the README gives as this roadmap's are declared.

**Dependency check.** Output: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`. The only roadmap supplier is ContinuousRankLatticesAndFiltrations, an open pull request that adds a new roadmap folder and stands directly before this roadmap in the merge order. No roadmap of the excluded list is cited.

**Supplier restatement.** `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem` have the same bodies as in the supplier's companion file (compared field by field); `IsStrictCompleteSystem` is the supplier's `IsFiniteMassSystem` without its last field. They live in this roadmap's namespace, so no fully qualified name is shared.

**Supplier addition.** `additions.json` records one entry, 5.4, with this roadmap as its home and no unit file. That is the right form: the supplier is still a pull request, and 5.4 says in which roadmap and layer it belongs. Its three parts follow from the supplier's 11.2 (whose Lean statement puts the quotient's module in the larger of the universes of R and W) applied through 11.3, 11.5(a) and the route of 11.6.

**Library declarations opened at the pins (all exist where the README says).** Mathlib: `Matrix.mulVec_surjective_iff_exists_right_inverse` (LinearAlgebra/Matrix/NonsingularInverse.lean; semiring, `[Finite m] [Fintype n]`), `Matrix.rank` (rank of the column span, any semiring), `Matrix.rank_mul_le`, `Matrix.rank_transpose`, `Matrix.exists_rank_normal_form` (square matrices over a field, as the Check of 6.4 says) in LinearAlgebra/Matrix/Rank.lean; `Matrix.fromBlocks`, `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.submatrix`, `Matrix.reindex`, `Matrix.transpose`, `Matrix.map`, `Matrix.of`, `Matrix.single`; `LinearMap.pi`, `LinearMap.proj` (Algebra/Module/Pi.lean), `Submodule.pi`, `Submodule.mkQ`, `Submodule.map`, `Submodule.comap`; `Function.extend`, `Fintype.equivFin`, `Finite.equivFin`; `WithTop` (Order/TypeTags.lean); `Ultrafilter`, `Ultrafilter.of`, `Filter.atTop`, `Filter.atBot`; `IsCompact.ultrafilter_le_nhds`, `isCompact_Icc`; `Filter.Tendsto.sub` (the additive form of `Filter.Tendsto.div'` in Topology/Algebra/Group/Defs.lean); `MeasureTheory.integral`; `ULift.moduleEquiv`. Tau Ceti: `Matrix.rank_le_iff_exists_mul_mul_eq` and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` in TauCeti/LinearAlgebra/Matrix/Rank.lean, with the statements the README gives (the first for matrices of any two shapes, which the route of 6.4(b) needs).

**Sources: the seeded sample (15 targets) and the Li21 locators.** No locator was flagged as unverified by the author.

| target | read at | outcome |
| --- | --- | --- |
| 2.2 | SS/LatticeSystemsAndDegrees/GeneralPosition.lean lines 70–102; TFR/GenDirectSumSubmodules.lean lines 34, 67–88 | (a) is the source's equivalence of generated membership with being a value of a word; (b), (c) match |
| 3.2 | same file, lines 182–191 | matches: any filter, labels in Λ ∪ {∗} with ∗ ↦ W, limit by subtraction |
| 3.3 | same file, lines 192–195; GenDirectSumSubmodules.lean line 88 | matches the split the README states (rank distance for subspace words in finite-mass systems; rel for lattice words in measured systems) |
| 4.1 | TFR/Reindex.lean lines 44–72 | source has one coordinate only: C02 |
| 5.2 | SS/MeasuredSystems/GeneralPosition.lean lines 17–83 | matches: product over pairs (α, S) of R^ℕ/S, V_τ, generic solutions |
| 5.3 | SS/MeasuredSystems/FromColsFromRows.lean lines 19–132 | matches the five closure formulas, with V_⊤ = G for preimages |
| 6.1 | SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean lines 15–26 | the five axioms, in the same directions |
| 6.2 | same file; TFR/Reindex2.lean lines 18–77 | two-sided analogues only: C01 |
| 6.3 | SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean | not stated there: C01 |
| 6.6 | SS/MeasuredSystems/LenEq.lean lines 82–84 | matches: any commutative ring, finite mass, U monotone, U(⊤) = W; all in the lowest universe, as 5.4 says |
| 7.1 | TFR/TagPreorder.lean lines 16–26 | matches (over ℚ) |
| 7.3 | TagPreorder.lean, PreorderMatrixRowFromRowsData.lean | definitions only: C01 |
| 8.3 | TFR/HcolsMatrix.lean line 18; TagPreorder.lean lines 119–130; TFR/MvPolynomialIdentity.lean lines 92–122 | existence matches, in a complete strict system (strictness: MeasuredSubmoduleSystem.lean lines 31–33); converse not there: C01 |
| 8.4 | HcolsMatrix.lean | consequence, not stated there: C01 |
| 9.1 | TFR/ShiftPreorder.lean lines 19–41 | the twelve axioms, with o_φ = sh_(−φ)(o) in (r2) and the 1 × 1 matrix in (r8) |
| Li21 | arXiv v2: Definition 2.2 (p. 4), Theorem 2.4 (pp. 4–5), Definition 3.1 (p. 5), Theorem 3.3 (p. 6) | the four axioms of 6.4(a) are those of Definition 2.2; page numbers are the printed ones |

**Supplier citations, resolved at the open head of ContinuousRankLatticesAndFiltrations** (its Layers 9–12 and Section 1.2 are identical there to the text the package was written against).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, 9.1, 10.1, 10.2 | yes | yes | matrix action; the Check on commutativity; rel as a difference of ranks |
| 1.3 | 9.1–9.3 | yes | yes | column image and product in 9.2; morphisms commute with images and preimages in 9.3 |
| 2.1, 2.2, 2.3 | 9.1–9.4 | yes | yes | 9.4 defines the generated family, (a) the normal form, (b) the least system and ℤ/4 |
| 3.1 | 10.2 | yes | yes | rank–nullity |
| 3.3 | 1.2, 10.1, 10.3 | yes | yes | the four contraction inequalities are in 10.1; rd = rel + rel is in the Conventions and 1.2 |
| 3.4 | 10.1 | yes | yes | |
| 4.1, 4.2 | 9.2, 10.1, 12.3 | yes | yes | 12.3: strict complete, B ⊆ A in Sub(κ), rel(A, B) < ∞; images and preimages as quoted |
| 5.1 | 9.1, 9.2, 10.1 | yes | yes | axioms (i)–(iv) |
| 5.3 | 9.1, 9.4 | yes | yes | |
| 5.4 | 11.2, 11.3, 11.5, 11.6 | yes | yes | 11.2 names the universe; 11.3, 11.5, 11.6 name none, as 5.4 says |
| 6.3, 6.4 | 10.1, 10.2 | yes | yes | 10.2: rank–nullity "holds in every measured system" |
| 6.6 | 9.3, 10.1, 11.6 | yes | yes | 11.6 completes every measured system, rel preserved |
| 8.2 | 10.1, 10.2 | yes | yes | axiom (iv) |
| 8.3 | 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5's hypothesis holds when every factor is complete |
| 9.3 | 10.2 | yes | yes | |
| 9.4 | 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5(b) correctly not used: masses unbounded |
| 9.5 | 10.1 | yes | yes | axioms (iii), (iv) |

**Adversarial table** (sampled targets, headlines, and the statements this roadmap makes beyond the source).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 products, blocks, selections | zero ring; T = {0 < 1}; S_f, S_eᵀ | (st)_mi ≠ 0 gives one k with s_mk ≠ 0 ≠ t_ki, so a_i ≤ b_k ≤ c_m, zero divisors included; [1 1] from (0, 1) to (1): yes, to (0): no | holds over every ring | none |
| 1.2 | 0 × 1, 1 × 0; (2) over ℤ and ℚ; S_f injective | 0 × 1: product is the 0 × 0 identity; 1 × 0 over R ≠ 0: product (0) ≠ (1); S_f·S_fᵀ has entry [f(k′) = f(k″)] | holds | none |
| 2.2 | Λ empty; ι′ empty; field system with U_g = K, U_h = 0 | no lattice words; U_g^∅ = 0 as image under the 0 × 1 matrix; ker t = U_g^ι ∩ t⁻¹U_h^κ | holds | none |
| 2.3 normal forms | g ∩ g′; t⁻¹0_1 with t = [1 1]; e ∩ t⁻¹e′ | (g, g′; [1 −1]; [1 0]); (∗, ∗; [1 1]; 1); stacked matrix onto: choose y from (ky, py), then y′ from (k′y′, p′y′ = tpy − β) | holds | none |
| 3.1 | modular law; antidiagonal | rank(U ∩ U′) = rank(U) + rank(U′) − rank(U + U′); 2 − 1 = 1 | holds | none |
| 3.2 | I a point, rel doubled, U_g = V_g = 0 | Λ-labelled spans 0 on both sides; word 0⁻¹0_1: rank 1 against 2 | Check true; ∗ needed | none |
| 3.3 | g ⊕ g with U_g = K, V_g = 0; 0_ι; rel = ∞ | 2 = 2·1; 0 ≤ 0; every step an inequality in [0, ∞] with no subtraction | holds in every measured system | none |
| 4.1, 4.2 | A = B; κ = 1; κ = 2, A = K², B = K·(1, 0), ℓ′ = K·(0, 1), ℓ″ = K·(1, 1) | zero system; identity; read ℓ′ = read ℓ″ = W_N, read(ℓ′ ∩ ℓ″) = 0 | holds for every κ | C02 |
| 5.1 | t = 0; ℓ = c·dim; ℓ = −dim; ℓ ≡ 0 | ℓ(0) = 0; mass c; rel(K, 0) = −1 excluded by monotonicity; rel ≡ 0 not strict | holds | none |
| 5.2 | k without rows; k = (1); T a point; direction of θ | S = vectors vanishing on e(ν), y a basis of R^ν; S = everything, y = 0, l = sθ − c; θ_j′j ≠ 0 gives a_j ≤ a′_j′, so θ is label-increasing from a to a′ | holds; G in the larger universe of R and T | none |
| 5.3 | T a point; p = 0; preimage formula | X = p(ker k), the least system; X(a, k, 0) = 0; {x : tx = py, ky = 0, y ∈ 1[V∘a]} | holds | none |
| 6.1, 6.2 | s = 0 in (row); w = 0 in (tri); zero ring; J over a field | N ≥ 0; equality in (diag); entry bound an empty sum, N = 0; 1 ≤ 4 | holds | none |
| 6.3 (headline) | ι or κ empty; K[x]; U ≡ K[x]_(<d); (tri) | 0; rank = ∞ excluded by rel(W, 0) < ∞; d·rank; rank(S) = rank(π₂S) + rank(S ∩ ker π₂) ≥ rank(t′[U∘a′]) + rank(t[U∘a]) | holds without completeness or strictness | C01 (attribution) |
| 6.4(b) (headline) | r = 0; zero ring; (2) over ℤ | N of the 0 × 0 matrix is 0; N ≡ 0; rank_ℚ = 1, rank_𝔽₂ = 0 with N((1)) = 1 both, so a field is needed | holds | none |
| 6.5 | monotonicity chain; K a field, T a point | N(a, [k; p]) + N(a′, k′) ≤ N(Δ) ≤ N(D) ≤ N(a, k) + N(a′, [k′; p′]) with D = diag(k, [k′; p′])·[[1, 0], [θ, 1]]; ℓ(X) = dim p(ker k) | holds | none |
| 6.6 (headline) | N = c·rank, c > 0 and c = 0; ℕ with equality, N = Σ n·rank(t_n) | mass c; zero system; five axioms hold, rank(U(n)) = n unbounded, so no finite mass without ⊤ | holds; mass N((⊤), (1)) | none |
| 7.1 | points with rank; (T, T) against 6.7 | rank laws; (col) and (row) give the two halves of the product law | holds | none |
| 7.3 | values; (block) against (diag) + (tri) | N ≥ 0 by 6.2; equality in (diag) from (tri) with w = 0 | bijection holds | C01 (attribution) |
| 7.5, 7.6 | P = {0 < 1}, Q a point; the integral tag functional | N^T((1), a, (1)) = 1, N^T((0), a, (1)) = 0, so the order must be reversed; N((d), (c), (1)) = e^c·e^(−d); N′((d), (c), (1)) = e^(c−d) | holds, signs as stated | none |
| 8.1 over any commutative ring | ⊤ = (1, 0); (col); exchange inequality | f = diag(v), g = 0; E(σ, s)·F = E(τ, st) and Π(σ)·F = G·Π(τ) entrywise; row operation by −g, column operation by f, no division | holds | none |
| 8.2 (headline) over any commutative ring | monotonicity witnesses; key identity; mass; P or Q empty | f = E_c′c, g = 0 and f = 1, g = E_s′s; from X to Y by subtracting t_ki times column (k, a_i) from (i, a_i) and E-row minus Π-row at (k, b_k), integer coefficients only; N([0; J]) = N(id_Q, id_P, J); mass 0 | holds | none |
| 8.3 existence (headline) | κ empty; μ empty; points with rank | second argument W^μ, both sides 0; pq = 0; rel(qK^ι, ker p) = rank(pq) | holds | none |
| 8.3 converse (headline) | (row); diagonal and triangular (block); finiteness; K[x] | p(1[K∘b]) ⊆ 1[K∘b′]; chain D ⊕ D′ ⊆ (A + D) ⊕ D′ ⊆ (A + D) ⊕ (A′ + D′); N ≤ Σ_k Σ_i rel(U(a_i), K(b_k)); rel(W, 0) = ∞ excluded | holds in every measured system | C01 (attribution) |
| 8.4 | ℕ with equality | rel(U(n), K) = n, no finite mass | holds | C01 (attribution) |
| 9.1 | the integral example on ℝ; sign of o_φ | r_φ((1), (x₀)) = max(0, φ + x₀); (r2): columns labelled −φ kept for x ≥ φ, adding card(ρ)·(φ′ − φ); with label +φ: 3 against 1 at φ = 1, φ′ = 2 | example satisfies the twelve axioms; convention pinned | none |
| 9.2 | one-point preorder; zero ring | φ′ − φ = φ′ − φ″ with φ < φ″: no functional; (1) = 0 gives 0 = φ′ − φ: none either, so 9.4 is vacuous there and not false | holds | none |
| 9.3 | 𝓛 empty; (col) with β; 𝓛 = {0}, n = 1 | N ≡ 0; m′ = m, or m′ ∈ 𝓛 above a_i; rank(U(0)) = 1, rank(U(−1)) = 0 | holds over any commutative ring | none |
| 9.4 (headline) | example of 9.1 | rel(U(0), U(−1)) = 1, rel(U(0), U(1)) = 0; rel(U(o_φ), U(o_φ′)) = φ′ − φ unbounded | holds; not finite mass in general | N01 |
| 9.5 | φ = φ′; ρ a point | card(ρ)·0 = 0; rel(O_0, O_1) = 1 | holds | none |
| Lean, all seven theorems | index types in `Type`; empty κ; universes | axioms asked for finite types only; `Submodule.pi` over an empty type is ⊤, both sides 0; `W : Type (max u v)` or `(max u v w)` as 5.4 gives | README and Lean agree in generality | none |

**Duplication audit.** By object: Mathlib and Tau Ceti have no label-increasing predicate (Mathlib's `Matrix.BlockTriangular` is for square matrices with one labelling), no Sylvester rank function, no submodule system; Tau Ceti's rank functions are those of matroids. In the open roadmaps and on main, submodule systems, Sylvester rank functions and matrix rank functionals occur only in ContinuousRankLatticesAndFiltrations, whose own list of consumers places the realisation of labelled matrix rank functionals in this roadmap. 2.3 is the word-level, uniform form of that roadmap's 9.4(a) and is not a restatement; its 12.5 (closures of generated families) and 12.1 do not state dense generation or the bounds of 3.3. No open pull request changes this roadmap, drops an id it cites, or adds the same id.

Overlap check: the three closest-roadmap lists are empty; read ContinuousRankLatticesAndFiltrations (scope, consumers, Layers 9–12), the one roadmap that shares vocabulary with this one; shared objects: submodule systems, measured systems and the matrix action — owner ContinuousRankLatticesAndFiltrations, restated here in Lean only because a companion file cannot import another roadmap's; column spans, words, functionals and their realisations — owner this roadmap.

**Downstream use.** The statements taken are the three realisation theorems, from the Summary and from the "Downstream consumers" section (which names 9.1–9.5 with R = ℤ for the planned Part II). Each is already in `Suggested.lean` and elaborates; the only arguments the prose does not mention are finiteness instances on the index types and decidable equality for the identity block of (r2).

- Downstream use: 6.6, 7 clauses: commutative ring R → Mathlib; preorder with greatest element → Mathlib `OrderTop`; one-sided functional → 6.1; finite-mass system → ContinuousRankLatticesAndFiltrations 10.1; universe of its module → 5.4 with 11.2 there; monotone U into Sub(1) with U(⊤) = W → 9.1 there; rank of the column span → 1.3 and 10.1 there.
- Downstream use: 8.3, 6 clauses: preorders P, Q → Mathlib; two-sided functional with values in [0, ∞) → 7.1; complete strict measured system → 10.1 there; monotone U, K → 9.1 there; q[U∘a] → 1.3; p⁻¹(K(b_1) × ⋯ × K(b_κ)) → the matrix action of the supplier's Conventions with Mathlib `Submodule.pi`, `Submodule.comap`.
- Downstream use: 9.4 with R = ℤ, 6 clauses: shift-preorder functional → 9.1; level φ and o_φ = sh_(−φ)(o) → 9.1; complete strict measured system → 10.1 there; monotone U → 9.1 there; power U(o_φ)^ρ → 9.2 there; r_φ ≥ 0, so that the value is a relative size → 9.2.

**Principles and form.** No route-specific shortcut (statements over every commutative ring, any preorder, any universe); no algorithm; one direction of supply; the planned Part II and the planned consumers are said to be planned and not stated. The layers are the roadmap's own: the source is a folder of files, and the nine layers are neither its folders nor its file order (Layer 6 draws on four files of two folders, Layer 2 on three). No process words, pull-request numbers, machine paths or TeX delimiters in the README, the Lean file or the manifest. Both cited works are in the manifest.

Source independence: 12 passages compared with 2 sources (the definitions of 2.1, 5.2, 6.1, 7.1, 7.6, 8.1, 9.1, the statements of 3.2, 4.1, 6.6, 8.3 against AAC26, and 6.4(a) against Li21 Definition 2.2), no prose shared — AAC26 is Lean code without prose, and what coincides is formulas; largest share AAC26, 61 of 65 locators; contents compared with AAC26's folders and files: independent. Three statement lines of `Suggested.lean` coincide with AAC26 (C04).

Research link: 6.4 identifies normalised one-label functionals with the Sylvester matrix rank functions of Malcolmson and Schofield as in Li (2021), Definition 2.2 and Theorem 2.4; 8.3 parallels Li's bivariant Sylvester module rank functions (Definition 3.1). The realisation theorems are from the Alpöge–Anonymous–Claude Lean development (2026). Rests on the README and Li21.

## Not verifiable

- The published version of Li21 (J. Lond. Math. Soc.) was not opened; the numbering checked is that of arXiv v2, which is the version the README says it cites.
- Whether the source uses the README's terminology anywhere outside the 23 cited files (C03): only those files were read.
- The proofs of the source were not re-run; its statements were compared, and every step this roadmap adds or generalises was recomputed by hand as the table records.

Automatic checks set aside as false positives: five names reported as occurring nowhere in the pinned libraries (`IsOneSidedFunctional.eq_mul_rank` and the four `exists_…` theorems) are this roadmap's own declarations in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Scope: 61 of the 65 source locators point to AAC26, a machine-written, unrefereed Lean development (2026); the one refereed source, Li21, is a comparison for 6.4 and 8.3 only. No refereed source states the realisation theorems.
- Licence: `Suggested.lean` follows three structures of AAC26 (Apache-2.0, repository AndrewVSutherland/alpoge-anon-claude, files PreorderMatrixRowFromRowsData.lean, TagPreorder.lean, ShiftPreorder.lean) field by field under new names; three statement lines coincide.
- Licence: `sources.toml` records AAC26 under the class "author-page" for a GitHub repository of the readable edition's author.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a0a638be9a6262a11d5165c027cbad7ca7f559aa", "job": "REV-PKG-RealisationOfMatrixRankFunctionals", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
