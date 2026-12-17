<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37083#issuecomment-7799466681 -->
Review (claude) of b2f1de5

Verdict: accepted

**Source independence:** 24 passages compared with 2 sources, none shared (the larger source is Lean code; no identifier, binder list or statement of it is reproduced, and its file names occur only as locators); largest share AAC26, 38 of 43 locator citations; contents compared with AAC26 (its folders and files): independent, since most layers draw on files of two or three of its folders (Layers 1, 2, 3, 5 and 6 on both of its top folders or on several subfolders) and the layer order is not the folder order.

**Research link:** one-label functionals with N((1)) = 1 are the Sylvester matrix rank functions of Malcolmson, and 6.6 and 8.3 are submodule-system forms of the correspondences in Li (2021), Theorems 2.4 and 3.3; the theory is the realisation step of the Alpöge–Anonymous–Claude development (2026). Rests on the README Summary, Li21 §§2–3 and AAC26.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. The one finding of the earlier review (the universe clause of 6.6, 8.3 and 9.4 had no provider) is repaired by the new section 5.4, which I checked against the supplier's outlined constructions, and all four small corrections and three format notes of that review are applied. I recomputed every statement, route and Check of the nine layers, read the fifteen sampled targets against the source files, and resolved every supplier citation and library name. There are one small correction and two format notes, none blocking.

**Source independence:** 24 passages compared with 2 sources, none shared (the larger source is Lean code; no identifier, binder list or statement of it is reproduced, and its file names occur only as locators); largest share AAC26, 38 of 43 locator citations; contents compared with AAC26 (its folders and files): independent, since most layers draw on files of two or three of its folders (Layers 1, 2, 3, 5 and 6 on both of its top folders or on several subfolders) and the layer order is not the folder order.

**Research link:** one-label functionals with N((1)) = 1 are the Sylvester matrix rank functions of Malcolmson, and 6.6 and 8.3 are submodule-system forms of the correspondences in Li (2021), Theorems 2.4 and 3.3; the theory is the realisation step of the Alpöge–Anonymous–Claude development (2026). Rests on the README Summary, Li21 §§2–3 and AAC26.

## The earlier review, finding by finding

- **F01 (P2), universe clause without a provider: repaired.** New section 5.4 states "(a) … The quotient N of ContinuousRankLatticesAndFiltrations 11.2 can be taken with its module in the larger of the universes of R and W. So can the strict complete quotient of a complete measured system M (11.3)", "(b) … has module ∏_i W_i, in the larger of the universes of I and of the W_i. Its strict complete quotient can be taken with its module in the largest of the universes of R, I and the W_i", "(c) … (11.6) can be taken with its module in the larger of the universes of R and W", with a route and the sentence "This statement belongs in Layer 11 of ContinuousRankLatticesAndFiltrations". 6.6, 8.3 and 9.4 list 5.4 in their *Needs:* lines and their routes invoke 5.4(c), 5.4(b) and 5.4(b). The supplier is a design on the board, not on main, so stating the unit here with that sentence is the right form. I checked the route against the supplier's text: its 11.2 builds "the free R-module on a set X of formal witnesses", a witness recording a finite tuple of earlier witnesses, a distinguished subspace in n + m coordinates and an index; such a subspace is a subset of a finite power of W, so X is in the universe of W and the free module in the larger of those of R and W. 11.5(a) gives the module ∏_i W_i, and 11.6 takes an ultrapower over ℕ followed by a closure inside the same system.
- **C01, Sylvester sentence: repaired.** "Tau Ceti and Mathlib have no Sylvester rank functions; their uses of the name (the Sylvester equation, Sylvester's law of inertia, Sylvester matrices) are other objects."
- **C02, consumers that exist nowhere: repaired.** "A planned RealisationOfMatrixRankFunctionalsPartII would continue it …, which this roadmap does not state"; "The consumers named here are planned roadmaps; none of them is stated, and nothing here rests on them."
- **C03, locator of 3.3: repaired.** "(AAC26, TFR/GenDirectSumSubmodules.lean, for the rel bound for lattice words in every measured system; SS/LatticeSystemsAndDegrees/GeneralPosition.lean, for the rank-distance bound for subspace words in finite-mass systems.) The rel bound for subspace words in every measured system is this roadmap's own extension". Both files hold what is said (AAC26 TFR/GenDirectSumSubmodules.lean line 88; SS/LatticeSystemsAndDegrees/GeneralPosition.lean line 192).
- **C04, three *Needs:* lines: repaired.** 6.4 now lists 1.1 and ContinuousRankLatticesAndFiltrations 10.1; 6.6 lists 9.3 there; 9.3 lists 10.2 there. The same pattern is left in two other places (C01 below).
- **N01, "filed": repaired.** The word no longer occurs; the table is headed "Consumers' numbering".
- **N02, quantifiers of 5.2: repaired.** "there is a ν′ × ν matrix θ, label-increasing from a to a′, such that for all matrices s and c with the same rows and with ν′ and ν columns, sz = cy implies sθ = c + lk for some l". This is the source's order of quantifiers (AAC26 SS/MeasuredSystems/GeneralPosition.lean lines 24–26).
- **N03, `Matrix.rank`: repaired.** "is defined over any semiring, through the rank of the span of the columns"; at the pin, `Matrix.rank [Semiring R]` is `A.cRank.toNat` in `Mathlib/LinearAlgebra/Matrix/Rank.lean`.

## C01 — The *Needs:* lines of 8.2 and 9.3 omit sections whose axioms their routes apply directly

An implementer who reads the *Needs:* line of 8.2 to see what the key identity uses finds 1.3, 6.6 and 8.1, but the route's steps "(row) and (col) give N(X) = N(Y). (block) splits N(Y)" and "N([0; J]) = N(id_Q, id_P, J)" are the axioms of 7.1 applied to N itself, with a bijective reordering of columns from 7.2. Likewise the route of 9.3 verifies the five axioms of 6.1 for N(a, t) = r_n(t̃, ã) and builds a label-increasing matrix (1.1), and its *Needs:* line lists neither. Both are reached through 8.1 and 6.6, so no order changes and no cycle arises. Add 7.1 and 7.2 to 8.2, and 1.1 and 6.1 to 9.3, in the *Needs:* lines, the Dependencies paragraphs of Layers 8 and 9 and the plan's prerequisites.

## N01 — The universe of the finite index types is not said

The "Universes" paragraph places R, the preorders and the modules, but not ι, κ, …. 8.1 evaluates N on matrices indexed by ι × P and ι × Q, and 9.3 on κ × 𝓛, so a formalisation either lets the functionals take finite index types of every universe or transports along P ≃ Fin n by the reindexing of 7.2. One sentence saying which would spare the question.

## N02 — The table of the planned consumers' numbering maps numbers no reader can look up

The paragraph "Numbering used by the planned consumers" and its table translate section numbers of texts that are not stated anywhere. Would it be kept in the package's notes rather than in the roadmap, or reduced to the sentence that R = ℚ and R = ℤ are the instances the planned consumers use?

## Supplier citations

The supplier is ContinuousRankLatticesAndFiltrations, read in its accepted design on the board (it is in the merge order, not on main, and has no open pull request). Sections the repairs changed or added first, then the rest.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.1 | yes | yes | module F/K of the realised system, K = ψ₁(0) |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.2 | yes | yes, in its route | F free on witnesses; the statement names no universe, which is what 5.4 adds |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.3 | yes | yes | applies 11.2 to rel = 0 |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.5 | yes | yes | (a): module ∏_i W_i, then 11.3 |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes, in its route | ultrapower over ℕ, 11.5(a), closure of the diagonal |
| 6.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | field system is finite-mass of mass 1 (Checks there) |
| 6.6 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.6 | yes | yes | bounded-lattice homomorphisms commuting with images; finite mass = complete, strict, rel(W, 0) < ∞; rel-preserving morphism into a strict complete system |
| 8.2 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | axiom (iv); rel as a difference of ranks |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | the hypothesis of 11.5 "holds … when 𝒰-almost every M_i is complete"; rel of the quotient is the 𝒰-limit |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rel(A, B) = rank(A) − rank(A ∩ B), modularity |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | as for 8.3 |
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, 9.1, 10.1, 10.2 | yes | yes | matrix action; the quaternion Check of 9.1 |
| 1.3, 2.1 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | column image v·U and ⊕ in 9.2; morphisms in 9.3 |
| 2.2, 2.3, 5.3 | ContinuousRankLatticesAndFiltrations 9.2, 9.4 | yes | yes | normal form 9.4(a) with U_j ∈ 𝒰 ∪ {W}; least system 9.4(b) and its ℤ/4 Check |
| 3.1, 6.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity, additivity on ⊕ |
| 3.3 | ContinuousRankLatticesAndFiltrations 1.2, 10.1, 10.3 | yes | yes | triangle inequality and the four contractions are listed in 10.1 |
| 3.4, 5.1, 9.5 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | axioms (i)–(iv) |
| 4.1, 4.2 | ContinuousRankLatticesAndFiltrations 9.2, 10.1, 12.3 | yes | yes | interval correspondence, mass rel(A, B), images tS + B^ι′, preimages t⁻¹S′ ∩ A^ι |

Dependency check output:

    candidate: RealisationOfMatrixRankFunctionals is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 150 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan declares no gap, the README contains none, and the package adds nothing to a supplier.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 label-increasing | {0 < 1}: (1) from (0) to (1) and back; [1 1] from (0, 1) to (1) and to (0); product of two; S_f, S_eᵀ | 0 ≤ 1 holds, 1 ≤ 0 fails; 0, 1 ≤ 1 holds, 1 ≤ 0 fails; a_i ≤ b_k ≤ c_m; entries at (k′, f(k′)) need b_f(k′) ≤ b′_k′, at (e(i′), i′) need a′_i′ ≤ a_e(i′) | holds; matches the source's direction (θ_j′j ≠ 0 gives a_j ≤ a′_j′) | none |
| 2.2 values of words | e + e′; t·e + e″; e ∩ e′; U_g^∅; ℤ/4; ker t in the field system | [1 1]·(e ⊕ e′), [t 1]·(e ⊕ e″) with right inverses [1; 0] and [0; 1]; e ∩ 1⁻¹e′; 0 × 1 matrix gives 0; 2W = W[2] = {0, 2}; U_g^ι ∩ t⁻¹U_h^κ with U_g = K, U_h = 0 | holds | none |
| 2.3 normal forms | g ∩ g′; t⁻¹0_1, t = [1 1]; g ⊕ g; e ∩ t⁻¹e′ | (g, g′; [1 −1]; [1 0]) gives {y = y′}; (∗, ∗; [1 1]; 1₂) gives {(x, −x)}; stacked matrix 1₂; given targets α, β, γ, δ solve ky = α, py = δ, then k′y′ = β, p′y′ = tδ − γ | holds | none |
| 3.1 rank formula | g ∩ g′; antidiagonal of K² | rank(U × U′) − rank(U + U′); 2 − 1 = 1 | holds | none |
| 3.3 Lipschitz bounds | g ⊕ g, U_g = K, V_g = 0; 0_ι; each constructor | 2 = 2·1; 0 ≤ 0; ∩, +, image, preimage each one of the contractions of 10.1 | holds | none |
| 3.4 dense generation | Λ = ∅; K and 0; K alone | no lattice words, dense iff every 𝓛(ι) = ∅; every subspace is ker t, distance 0; values are K^ι only, line in K² at distance 1 + 0 | holds | none |
| 4.2 read maps | A = B; κ = 2, A = K², B = K·(1, 0), lines K·(0, 1), K·(1, 1) | all reads 0; both lines read to W_N, their intersection 0 reads to 0 | holds; interval needed | none |
| 5.1 length functions | t = 0; [t 1] on A ⊕ B; ℓ = −dim; ℓ ≡ 0 | ℓ(0) = 0; kernel {(x, −tx) : x ∈ A ∩ t⁻¹B}, so (iv): ℓ(tA + B) − ℓ(B) = ℓ(A) − ℓ(A ∩ t⁻¹B); rel(K, 0) = −1; rel ≡ 0 not strict | holds | none |
| 5.2 generic solutions | k without rows; k = (1); pairs (k′, 0), (p′, p) of 6.5 | S = vectors vanishing on e(ν), y a basis of R^ν; S everything, y = 0, l = sθ − c; one θ with k′θ = lk and p′θ = p + l′k | holds | none |
| 5.3 universal system | each closure formula; T a point; p = 0 | image tp; kernel [k; tp]; sum (diag(k, k′), [p p′]); intersection adds row [p −p′]; preimage adds ⊤-labelled coordinates and rows [t −p]; p(ker k); 0 | holds | none |
| 5.4 universes | W = 0 over R in a higher universe; I a point, I = ℕ; M complete strict; lift | free module on witnesses lies in the larger of the two, quotient 0; ∏ = W_i, W^ℕ in the universe of W; completion isomorphic to M; `ULift.moduleEquiv` commutes with every matrix action | holds, as an upper bound ("can be taken") | none |
| 6.1 axioms | {0 < 1}, rank of the columns labelled 1, s = t = (1) | (col) from (0) to (1): 0 ≤ 1; reversed reads 1 ≤ 0, and (1) is not label-increasing from (1) to (0) | holds | none |
| 6.4 one label (headline) | field, rank r; ℤ and (p); zero ring; Li's four conditions | N(t) = N(1_r) = r·N((1)) by `Matrix.rank_le_iff_exists_mul_mul_eq` both ways; rank_ℚ((p)) = 1, rank over 𝔽_p = 0; every matrix is 0, N ≡ 0; (col) and (row) give ≤ min, (tri) with w = 0 gives equality in (diag) | holds | none |
| 6.5 length on the universal system | monotonicity chain; length identity | D = diag(k, [k′; p′])·[[1, 0], [θ, 1]] = [[k, 0], [lk, k′], [p + l′k, p′]], row-reduces to Δ; N(a, [k; tp; p]) = N(a, [k; p]) | holds | none |
| 6.6 realisation (headline) | c·rank, c > 0 and c = 0; Σ_n n·rank(t_n) on ℕ ordered by equality; universe | mass c; zero system; (col) holds since a label-increasing t is block-diagonal by label, (tri) holds blockwise, rank(U(n)) = n unbounded; module in max of the universes of R and of pairs (ℕ → T, submodule of R^ℕ) | holds | none |
| 7.1 two-sided axioms | points, rank over a field; (T, T) against 6.7 | products, block-diagonal sum, block-triangular ≥; (col) with q = t gives rk(c, a, st) ≤ rk(c, b, s), (row) with p = s gives ≤ rk(b, a, t) | holds; direction of (row) (b_k ≤ b′_k′) as in the source | none |
| 7.2 elementary laws | m′ = S_f·m·S_eᵀ; (1) + (−1); J | (row) needs b_f(k′) ≤ b′_k′, (col) needs a′_i′ ≤ a_e(i′); 0 ≤ 2; 1 ≤ 4 | holds | none |
| 7.4 ultralimits | N_n = n·rank, nonprincipal; principal at σ₀ | N_n((1)) = n, no limit in [0, ∞); limit N_(σ₀) | holds; boundedness needed | none |
| 7.5, 7.6 transposition, tags | P = {0 < 1}, Q a point; integral tag functional | N^T((1), a, (1)) = 1, N^T((0), a, (1)) = 0, so (row) on (Q, P) would read 1 ≤ 0; N((d), (c), (1)) = e^c·e^(−d), N′((d), (c), (1)) = e^(c−d) | holds | none |
| 8.1 auxiliary preorder | ⊤ = (1, 0); (col); exchange inequality; points with N = rank; P empty | f = diag(v), g = 0; E(σ, s)·F = E(τ, st) and Π(σ)·F = G·Π(τ) entrywise; diag(p, [p′; m])·[[1, 0], [f, 1]] = [[p, 0], [gp, p′], [mf, m]]; L(⊤, (1)) = 1 − 0; L ≡ 0 | holds | none |
| 8.2 finite labels | monotonicity witnesses; key identity both ways, row by row; mass | f = E_c′c, g = 0 and f = 1, g = E_s′s with E_s′s·δ_s = δ_s′; after the three steps the Π-row (k, b_k) is 1 on (k, ·) and the E-rows carry t_ki at (i, a_i); N([0; J]) | holds | C01 |
| 8.3 realisation (headline) and converse | points with N = rank; κ empty; μ empty; K[x]; converse (row), (block) | rel(qK^ι, ker p) = rank(pq); second argument W^μ, both sides 0; 0 = 0; rel(W, 0) = ∞; p(1[K∘b]) ⊆ 1[K∘b′], diagonal equality from (iii) and (iv) | holds | none |
| 9.1 definition, example on ℝ | r_φ((1), (x₀)); (r2) with φ = 1, φ′ = 2; wrong sign | max(0, φ + x₀); 2 − 1 = 1; label sh_φ(o) gives 3 | holds | none |
| 9.3 level realisation | (col), three cases of β; 𝓛 empty; 𝓛 = {0}, n = 1 | β(a_i, m) ≤ β(b_k, m′) with m′ = m, m, or an element of 𝓛 above a_i; N ≡ 0, both properties vacuous; rank(U(0)) = 1, rank(U(−1)) = 0; second property (r_φ + card(ρ)(n − φ)) − card(ρ)(n − φ) | holds | C01 |
| 9.4 all levels (headline) | example of 9.1; zero ring | rel(U(0), U(−1)) = 1, rel(U(0), U(1)) = 0, rel(O_φ, O_φ′) = φ′ − φ unbounded; no shift-preorder functional exists (r_φ′((1), ·) = 0 ≠ φ′ − φ), statement vacuous | holds | none |

## Verified sound

- Mathematics: all 38 targets of Layers 1–9 with their routes and Checks recomputed by hand; the table shows the sampled targets, the headline theorems and those a remark touches. No false statement, no vacuous Check, no worked example contradicting a theorem. No algorithm, no gap, no `set_option` (a design has no Lean file).
- Sampled locators (15 targets: 1.1, 2.2, 2.3, 3.4, 5.1, 5.3, 6.1, 6.4, 7.1, 7.2, 7.4, 8.1, 8.3, 9.3, 9.4), read at the pinned commit of AAC26. Each file holds what its section cites it for:
  - SS/MeasuredSystems/GeneralPosition.lean: the label condition (line 17), the generic solution with its quantifiers (lines 20–26), the universal module as a product over pairs (line 29), monotonicity and the value at ⊤ (lines 43, 48);
  - SS/MeasuredSystems/DirectSumSubmodules.lean: the two conditions on a length function and the four consequences of 5.1 (lines 17–20, 26, 46, 60, 82);
  - SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean: the five axioms of 6.1 (lines 15–26) and the bound behind 6.5 (line 49);
  - SS/MeasuredSystems/FromColsFromRows.lean: the closure formulas of 5.3 (lines 52, 56, 66, 78, 91);
  - SS/LatticeSystemsAndDegrees/GeneralPosition.lean and DirectSumSubmodules.lean, TFR/GenDirectSumSubmodules.lean: the two kinds of words (lines 70, 78 of the first), values and generated families (line 101), normal forms with the right-invertible stacked matrix for lattice words (lines 159, 166), powers as lattice words, and dense generation (line 249);
  - TFR/TagPreorder.lean: the four axioms of 7.1 over ℚ with values in ℝ≥0 (lines 16–26), tags and the shift law;
  - TFR/Reindex2.lean and Reindex.lean: reindexing, subadditivity, the entry bound and the ultralimit under the boundedness hypothesis (lines 18, 31, 36, 67, 79–95 of the first);
  - TFR/Length.lean and ElimBound.lean: the auxiliary preorder with greatest element (1, 0), the two matrices and the one-sided functional L (lines 16–64, 69–75, 175, 199), the exchange inequality (ElimBound line 47);
  - TFR/HcolsMatrix.lean, MvPolynomialIdentity.lean, SS/FiniteMassSystems/AppUltrafilter.lean: the realisation for arbitrary labels through finite subsets and an ultrafilter (MvPolynomialIdentity lines 92, 114);
  - TFR/Below.lean and RelEqENNReal.lean: the map β, the functional on T with a top adjoined, the two properties of 9.3 with membership in 𝓛 (Below lines 42–45, 71, 115; RelEqENNReal lines 59, 68);
  - TFR/MonoLevel.lean: the realisation at all levels over finite sets of tags and natural levels (line 26);
  - Li21 (arXiv v2): Definition 2.2 on printed p. 4 (line 142) with the four conditions of 6.4(a); Theorem 2.4 (line 178); Definition 3.1 (line 231); Theorem 3.3 (line 290).
  The source is over ℚ, ℤ and the lowest universe where the README says so; where the README is more general (reindexing with inequalities in 7.2, read maps for κ coordinates, dense generation in any measured system, 3.3 for subspace words) it says so or the statement is a definition, and I checked each by computation.
- Library declarations opened at the pins, each in the file the supplier contracts name: `Matrix.mulVec_surjective_iff_exists_right_inverse` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`); `Matrix.rank` (over a semiring), `Matrix.rank_mul_le`, `Matrix.rank_transpose` (over a field), `Matrix.exists_rank_normal_form` (square matrices over a field, as the Check of 6.4 says) (`Mathlib/LinearAlgebra/Matrix/Rank.lean`); `Matrix.fromBlocks`, `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.submatrix`, `Matrix.reindex`, `Matrix.transpose`, `Matrix.map`, `Matrix.single`; `LinearMap.pi`, `LinearMap.proj`, `Submodule.pi`, `Submodule.mkQ`; `Function.extend`, `Fintype.equivFin`; `WithTop`; `Ultrafilter`, `Ultrafilter.of`, `Filter.atTop`, `Filter.atBot`; `IsCompact.ultrafilter_le_nhds`, `isCompact_Icc`; `Filter.Tendsto.sub` (the additive form of `Filter.Tendsto.div'` in `Mathlib/Topology/Algebra/Group/Defs.lean`); `MeasureTheory.integral`; `Finsupp`; `ULift.moduleEquiv`; Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq` and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (`TauCeti/LinearAlgebra/Matrix/Rank.lean`), both over a field as the README says.
- Duplication by object: no label-increasing matrices, right-invertibility predicate, lattice words, Sylvester rank functions, labelled rank functionals or shift-preorder functionals in Mathlib or Tau Ceti at the pins, on main, or at the heads of the open roadmap pull requests (searched by object). Nothing of ContinuousRankLatticesAndFiltrations is restated: 2.3 is the word-level form of its 9.4(a), 4.1–4.2 add the read maps to its 12.3, and 5.4 adds the universes its Layer 11 does not name, with the sentence saying where it belongs. The board's packages ContinuousRankLatticesAndFiltrationsPartII and LatticeSystemsWithRealScalingAndPlaces (both without a design yet) assign the realisation of matrix rank functionals to this roadmap and claim none of its objects.
- Overlap check: no roadmap is on any of the three closest-roadmap lists; read ContinuousRankLatticesAndFiltrations (the supplier) and the briefs of ContinuousRankLatticesAndFiltrationsPartII and LatticeSystemsWithRealScalingAndPlaces; nothing shared.
- Organisation: the layers are the roadmap's own, each forced by the dependency lines (words and normal forms, interval systems, lengths and the universal module, one-sided, two-sided, shift-preorder); no layer is named after a file or folder of the source.
- Downstream use: 6.6, one-sided realisation, 9 clauses: commutative ring → Mathlib; preorder with greatest element → Mathlib; labelling, label-increasing → 1.1; five axioms → 6.1; finite-mass system, rank, mass → ContinuousRankLatticesAndFiltrations 10.1; monotone U into Sub(1) with U(⊤) = W → 9.1 and 9.3 there; column span → 1.3; mass N((⊤), (1)) → 6.5; universe of the module → 5.4(c) with 5.2.
- Downstream use: 8.3, two-sided realisation, 8 clauses: two preorders → Mathlib; four axioms → 7.1; complete strict measured system, rel → 10.1 there; monotone U, K → 9.1 there; q[U∘a] → 1.3; row conditions p⁻¹(1[K∘b]) → 9.1–9.2 there; values in [0, ∞) against rel in [0, ∞] → Conventions; universe → 5.4(b) with 8.2.
- Downstream use: 9.4, realisation at all levels (the statement the planned consumers would cite), 6 clauses: shift data and twelve axioms → 9.1; complete strict measured system → 10.1 there; monotone U → 9.1 there; v[U∘l] → 1.3; power U(o_φ)^ρ → 9.2 there; universe → 5.4(b) with 9.3.
- Manifest: both cited works are recorded, AAC26 now also for 5.4; no local path.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the headline-theorem, padding and one-tactic checks of the Lean file do not apply at this stage.
- The published version of Li21 was not opened (paywalled); its numbering was checked in arXiv v2 only, as the manifest records.
- 5.4 rests on the construction the supplier outlines in 11.2, not on a stated theorem there. I checked the universe count against that outline; a formal construction of 11.2 that chose another module would need the count redone, which is why the unit belongs in that layer.
- AAC26 files cited only by targets outside the sample (TFR/IsomRelIdentity.lean and the files of 6.3 and 6.7 among them) were not reopened this round; the earlier review read most of them, and their statements were checked here by computation.

## Source issues

- none

## For the human reviewers

- Scope: 38 of 43 locator citations go to AAC26, a machine-written, unrefereed Lean development (2026); its terms (two-sided functionals, tags, shift-preorder functionals) appear in no refereed source I found. Li21 is a comparison only.
- Licence: AAC26 is read from a GitHub repository under the account of the readable edition's editor, recorded as an author page; the manifest states Apache-2.0 from its NOTICE, which I did not open.
- Scope: the consumers the README names (RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModels and its Part II) are plans only; the README now says so.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b2f1de57beba6b34e2cfedaad8b0f8514cbd4dc3", "job": "REV-DESIGN-RealisationOfMatrixRankFunctionals~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
