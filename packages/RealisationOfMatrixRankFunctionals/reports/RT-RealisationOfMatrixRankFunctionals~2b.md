<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37188#issuecomment-7805687542 -->
Red team round 2 pass b (claude) of eeb9fae

Verdict: accepted

**Source independence:** 11 passages compared with 2 sources (nine AAC26 files, which are Lean code without prose, statement against code; Li21 at Definition 2.2), none shared in prose; every line of `Suggested.lean` was matched mechanically against the 221 cached AAC26 files, and three statement lines coincide (see the human reviewers' section), no declaration name does; largest share AAC26, 61 of 65 locators; contents compared with AAC26 (its folders SS/MeasuredSystems, SS/FiniteMassSystems, SS/LatticeSystemsAndDegrees, TFR): independent, since Layers 1–3 and 5–6 each draw on files of several folders, and the one folder TFR is spread over Layers 1–4 and 7–9.

**Research link:** with one label and N((1)) = 1 the one-sided functionals are the Sylvester matrix rank functions (Malcolmson; Li 2021, Definition 2.2, Theorem 2.4), and 8.3 parallels Li's bivariant rank functions (Definition 3.1, Theorem 3.3); the labelled realisation theorems are stated only in the machine-written AAC26 (Alpöge, Anonymous, Claude, 2026). Rests on README 6.4 and 8.3 and on Li21 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and one format note, none blocking. Every remark of the two round-1 passes is repaired at this head, and the repairs introduced no false statement in any result; one sentence the repair added to the scope section is imprecise (C01).

Source independence: 11 passages compared with 2 sources (nine AAC26 files, which are Lean code without prose, statement against code; Li21 at Definition 2.2), none shared in prose; every line of `Suggested.lean` was matched mechanically against the 221 cached AAC26 files, and three statement lines coincide (see the human reviewers' section), no declaration name does; largest share AAC26, 61 of 65 locators; contents compared with AAC26 (its folders SS/MeasuredSystems, SS/FiniteMassSystems, SS/LatticeSystemsAndDegrees, TFR): independent, since Layers 1–3 and 5–6 each draw on files of several folders, and the one folder TFR is spread over Layers 1–4 and 7–9.

Research link: with one label and N((1)) = 1 the one-sided functionals are the Sylvester matrix rank functions (Malcolmson; Li 2021, Definition 2.2, Theorem 2.4), and 8.3 parallels Li's bivariant rank functions (Definition 3.1, Theorem 3.3); the labelled realisation theorems are stated only in the machine-written AAC26 (Alpöge, Anonymous, Claude, 2026). Rests on README 6.4 and 8.3 and on Li21 as read.

## Round-1 remarks at this head

The `Suggested.lean` of this head is byte-identical to the one both round-1 passes read; only the README changed (30 lines).

| round-1 remark | state | the passage at this head |
|---|---|---|
| pass a C01, pass b C01: 6.3, 7.3, the converse of 8.3 and 8.4 cited to files holding only definitions or the existence direction | repaired | 6.3: "which states the row labels of 6.7 and the realisation of 6.6, of which 6.3 is the converse.) The statement of 6.3 is this roadmap's"; 7.3: "for the two definitions.) The bijection is this roadmap's"; 8.3: "for the existence.) The converse is this roadmap's"; 8.4: "for the two-sided realisation applied.) The one-sided statement is this roadmap's". Checked against the files: the 52-line file cited in 6.3 holds the row-label structure, a private passage to the one-sided structure through ⊤, and the realisation theorem (`AAC26` SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean lines 19–50); TFR/HcolsMatrix.lean has one existence theorem (line 18). |
| the same pattern, extended by the repair to 6.2, 6.4 and 7.5 | sound | 6.2: TFR/Reindex2.lean does state reindexing (lines 18–34), subadditivity (line 36) and the entry bound (lines 50–76) for the two-sided structure over ℚ; 7.5: TFR/TagPreorder.lean lines 62–93 hold the comparison of the two block-triangular forms and transposition composed with the negation of tags, as the new sentence says. |
| pass a C02, pass b N02: terminology said to be the source's | repaired | Conventions, Sources: "Tags and the shift of a preorder occur in the source's names of structures and files; the other terms (…) are this roadmap's." `Tag` is the structure at TFR/TagPreorder.lean line 28; the shift is the file name ShiftPreorder.lean. |
| pass a N01: 9.4 "in general not of finite mass" | repaired | 9.4 route: "The masses of the M_j are unbounded on every member of 𝒰 … never of finite mass (9.5)"; second Check: "So M never has finite mass. In the example of 9.1, rel(U(0), U(−2)) = 2." Recomputed: 9.3 with v = (1), l = (o_ψ) and (r2) with κ empty give rel(U_j(o_ψ), U_j(o_φ)) = r_φ((1), (o_ψ)) = φ − ψ; every member of 𝒰 meets the tail above ({o_0, o_C}, ⌈C⌉), where the mass is at least C. |
| pass b C02: data of 0_ι | repaired | 2.3: "0_ι gives n = 0 and m = 0, with k the matrix with no rows and no columns and p = 0." With it the rule for t⁻¹w gives (∗, ∗; [1 1]; 1₂) for t⁻¹0_1, the second Check. |
| pass b C03: `Matrix.BlockTriangular` | repaired, with one imprecise clause (C01 below) | Scope: "Mathlib `Matrix.BlockTriangular` asks … that M i j = 0 whenever b j < b i. A square matrix label-increasing from b to b (1.1) is block-triangular for b read in the opposite order". The definition at the pin is `∀ ⦃i j⦄, b j < b i → M i j = 0` (Mathlib `LinearAlgebra/Matrix/Block.lean`, `Matrix.BlockTriangular`). |
| pass b N01: needs line of 7.6, and the nine further needs lines the repair completed | repaired | 7.6: "*Needs:* 7.1, 7.2, 7.5."; each added item (3.1, 3.2, 4.1, 5.4, 6.6, 8.3, 8.4, 9.3, 9.4, 9.5) names a section earlier than the one citing it, and the Dependencies paragraphs and the 10.1 line of the supplier contracts agree with them. |

## C01 — The comparison with `Matrix.BlockTriangular` says the two conditions differ on every preorder that is not a linear order; they agree on every total preorder

In the last bullet of "Roadmaps and libraries that use nearby words own other objects" (README line 1169) the text reads "on a linear order the two conditions agree. On other preorders they differ: for two incomparable labels …". The dividing line is comparability, not antisymmetry. Take two distinct labels x, y with x ≤ y ≤ x and b = (x, y): no strict inequality holds between labels, so every 2 × 2 matrix is block-triangular for b in either order, and every entry condition b_i ≤ b_k holds, so every 2 × 2 matrix is label-increasing from b to b; the two conditions agree, although this preorder is not a linear order. In general "not b_i < b_j" is "b_j ≤ b_i" exactly when b_i and b_j are comparable. This matters to a reader because the auxiliary preorder of 8.1 is of this non-antisymmetric kind. The clause after the colon states the true content; the smallest change is "on a total preorder (any two labels comparable) the two conditions agree. They differ as soon as two labels are incomparable: for two incomparable labels every 2 × 2 matrix is block-triangular, while only the diagonal ones are label-increasing."

## C02 — The read maps of 4.1–4.2 are cited to a file that states them for one coordinate only

4.1 and 4.2 (README lines 350 and 375) cite TFR/Reindex.lean for the read maps of the sub-quotient A/B with B ⊆ A in Sub(κ). In that file the structure of the read maps and its existence theorem take A and B in one coordinate (`AAC26` TFR/Reindex.lean lines 44 and 62: both are distinguished subspaces of the one-coordinate module), over ℚ; the third Check of 4.2 (κ = 2) is outside it. The statement for κ coordinates is true by ContinuousRankLatticesAndFiltrations 12.3, which is stated for Sub(κ) and itself cites the source's interval file "for the interval case κ = 1"; so no result is affected, but a reader who opens the file finds the special case. A sentence after each locator would say it: "for κ = 1; the form for A, B in κ coordinates is this roadmap's, by ContinuousRankLatticesAndFiltrations 12.3." The same kind of unstated widening, smaller, is in 7.2: TFR/Reindex2.lean states the reindexing inequality for the labellings b∘f and a∘e (lines 18–19), and 7.2 states it for a′_i′ ≤ a_e(i′) and b_f(k′) ≤ b′_k′, which is its own route.

## N01 — Six Checks use sections their needs lines do not list

The Check of 6.1 uses 6.3, that of 6.6 points to 8.4, those of 7.1 use 6.4(c) and 6.7, those of 7.3 use 6.4 and 6.6, that of 7.5 uses 6.3 and 7.3, and the second Check of 9.4 uses 9.5 (as does the closing remark of its route). None creates a cycle, since no route depends on them; "(used by the Check only)" after each needs line would record it.

## The pass: declarations of `Suggested.lean`

The file has no `variable` or `include` line; each declaration carries its binders. I compared the elaborated type of each of the 16 declarations at this head with its README statement: none lost a binder, nothing changed. I ran no Lean (this pass is read-only).

| declaration | README | instances tried and values | result | change |
|---|---|---|---|---|
| `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` | supplier Conventions, 9.1, 10.1 | closure under 0, ∩, +, image, preimage; (i)–(iv) field by field against the supplier's 10.1 at its open head; W^ι = preimage of ⊥ under 0, so `⊤ ∈ D ι` | agree | none |
| `IsStrictCompleteSystem` | supplier 10.1 | rel ≡ 0 on K ≠ 0 satisfies `complete_up`, `complete_down`, fails `strict` (rel(K, 0) = 0, K ⊄ 0) | agrees | none |
| `IsLabelIncreasing` | 1.1 | {0<1}: (1) from (0) to (1) holds (0 ≤ 1), from (1) to (0) fails; [1 1] from (0,1) to (0) fails at column 2 | agrees | none |
| `colSpan` | 1.3 | field system, v = [[1,1],[1,2]]: (K, 0) gives K·(1,1); (K, K) gives K² (det 1); ι empty gives ⊥ | agrees | none |
| `IsOneSidedFunctional` | 6.1 | five fields; (col) field: `IsLabelIncreasing a b t → N a (s*t) ≤ N b s`; on columns labelled 1 of {0<1}, a = (0), b = (1): 0 ≤ 1 | agrees | none |
| `isOneSidedFunctional_rank_colSpan` | 6.3 | rank(A) ≤ card(κ)·rel(W,0) so `toReal` loses nothing; K[x] with U ≡ W excluded by `hmass` (value ∞); κ or ι empty: 0 | true as typed | none |
| `IsOneSidedFunctional.eq_mul_rank` | 6.4(b) | t = 0: 0 = N((1))·0; J (2×2 ones): N(J) = N(1_1) = N((1)); rank r: N(1_r) = r·N((1)); over ℤ false ((2): rank_ℚ 1, rank_𝔽₂ 0), and the statement has `[Field K]` | true as typed | none |
| `IsOneSidedFunctional.exists_rank_colSpan_eq` | 6.6 | N ≡ 0: zero system; c·rank: mass c; Σ_n n·rank(t_n) on ℕ with equality has no ⊤ and is excluded by `[OrderTop T]`; module in `Type (max u v)` | true as typed | none |
| `IsTwoSidedFunctional` | 7.1 | (col): `q : Matrix ι ι'` from a′ to a; (row): `p : Matrix κ' κ` from b to b′; (block) in two fields; integral tag functional: N((d),(c),(1)) = e^(c−d) ≥ 0 | agrees | none |
| `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq` | 8.2 | P, Q points, rank: mass rank((1)) = 1; P empty: `Fin 0`, mass 0, zero system; μ a point with p, q of ones: rel(ΣU(a_i), ⋂K(b_k)) = N(b, a, J) | true as typed | none |
| `IsTwoSidedFunctional.exists_rel_colSpan_eq` | 8.3 | points and rank: W = K, U = K, K = 0: rel(qK^ι, ker p) = rank(pq); κ empty: second argument ⊤, both sides 0 | true as typed | none |
| `isTwoSidedFunctional_rel_colSpan` | 8.3 converse | K[x], U = W, K = 0: rel = ∞, excluded by `hfin`; bound Σ_k Σ_i rel(U(a_i), K(b_k)); ι empty: rel(⊥, D) = 0 | true as typed | none |
| `IsShiftPreorderFunctional` | 9.1 | twelve axioms, (s2) in two fields; `sh (-φ) o` in (r2); on ℝ: r_1((1),(0)) = 1, r_(−1)((1),(0)) = 0; wrong label sh_φ(o) gives 3 ≠ 1 at φ = 1, φ′ = 2 | agrees | none |
| `IsShiftPreorderFunctional.exists_rel_colSpan_eq` | 9.4 | example: rel(U(0), U(−1)) = 1, rel(U(0), U(1)) = 0; r ≥ 0 so `ENNReal.ofReal` loses nothing; one-point T and the zero ring: (r2) with κ empty forces φ′ − φ = 0, no functional, statement vacuous there | true as typed | none |

Headline theorems of the README: 6.3, 6.4(b), 6.6, 8.2, 8.3 with its converse, 9.4. All are statable at the pins and stated; none goes through a stand-in. One-tactic probe, by reading: the seven theorems are realisation or classification statements and none follows from one library lemma (6.4(b) needs the two factorisations through 1_r and additivity); each of the nine definitions is used by a stated headline. Nothing to delete.

## The pass: README targets

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, four headline bullets | each against its section | ⊤ in the first; finiteness of rel(U(c), K(d)) in the converse; finite P, Q for finite mass; one complete strict system for all levels | agree | none |
| 1.1 | products, blocks, S_f, S_eᵀ; ℕ with equality | S_eᵀ has 1 at (e(i′), i′): a′_i′ ≤ a_e(i′); block-diagonal after grouping | holds | none |
| 1.2 | (2) over ℤ, ℚ; 0×1; 1×0; S_f·S_fᵀ | no / yes; 0×0 identity; (0) ≠ (1) unless R = 0; entry [f(k′) = f(k″)] | holds | none |
| 1.3 | label-increasing inclusion; right-invertible v on a constant family; ℚ | q_(ii′)·U(a′_i′) ⊆ U(a_i); vV^κ ⊆ V^ρ = vsV^ρ; dU = U | holds | none |
| 2.1 | constant family; Λ empty | V^ι ∩ t⁻¹V^κ = V^ι; no lattice word | holds | none |
| 2.2 | ℤ/4; field system U_g = K, U_h = 0; ι′ empty | {0, {0,2}, W}; ker t = K^ι ∩ t⁻¹0; 0 as image under the 0×1 matrix | holds | none |
| 2.3 | 0_ι; g ∩ g′; t⁻¹0_1; e ∩ t⁻¹e′ | p(W^0) = 0; (g,g′;[1 −1];[1 0]); (∗,∗;[1 1];1₂) with m = 0; stacked matrix onto: y from (α, δ), y′ from (β, tδ − γ) | holds | none |
| 3.1 | g ∩ g′; antidiagonal | rank U + rank U′ − rank(U + U′); 2 − 1 = 1 | holds | none |
| 3.2 | rel doubled, word 0⁻¹0_1 | Λ-spans 0 = 0, ranks 1 and 2 | holds; ∗ needed | none |
| 3.3 | g ⊕ g, U = K, V = 0; 0_ι; preimage step | 2 = 2·1; 0 ≤ 0; rel(t⁻¹A, t⁻¹B) = rel(t t⁻¹A + B, B) ≤ rel(A, B) | holds | none |
| 3.4 | Λ empty; U_g = K alone, ℓ = K·(1,1) | dense iff all 𝓛(ι) empty; 1 + 0 = 1 | holds | none |
| 4.1–4.2 | A = B; κ = 1; κ = 2, B = K·(1,0), ℓ′, ℓ″; preimage in the interval | 0; identity; read ℓ′ = read ℓ″ = W_N, read 0 = 0; tB^ι ⊆ B^ι′ ⊆ S′ | holds | C02 (locator) |
| 5.1 | t = 0; [t 1] on A ⊕ B; c·dim; −dim | ℓ(0) = 0; kernel {(x, −tx) : x ∈ A ∩ t⁻¹B}; mass c; rel(K, 0) = −1 | holds | none |
| 5.2 | k without rows; k = (1); the witness θ_(j′j) = u_j′(e(j)) | R^ℕ/S ≅ R^ν; y = 0, l = sθ − c; θ ≠ 0 forces a_j = α_e(j) ≤ a′_j′; row m of sθ − c in the row space | holds | none |
| 5.3 | T a point; preimage formula; X(a, k, 0) | p(ker k); {x : tx = py, ky = 0}; 0 | holds | none |
| 5.4 | (a), (b), (c) with I = ℕ | max(R, W); max(R, I, W_i); max(R, W); the supplier's 11.2 names max(R, W) and its 11.6 route is an ultrapower over ℕ | holds | none |
| 6.1–6.2 | N ≥ 0; subadditivity; entry bound; t = 0 | (row) with s = 0; [1 1]·diag·[1;1]; (x e_k)(1)(e_iᵀ); empty sum 0 | holds | none |
| 6.3 | (tri); K[x]_(<d) | rank S = rank t′[U∘a′] + rank(S ∩ ker π₂) ≥ sum; d·rank | holds | none |
| 6.4 | (a) against Li21 Definition 2.2; (b); (c) at (p); zero ring | same four conditions with rk(1) = 1; r·N((1)); 1 and 0; N ≡ 0; K-subspaces are closed under R-matrices through f | holds | none |
| 6.5 | D = diag(k,[k′;p′])·[[1,0],[θ,1]] | [[k,0],[lk,k′],[p+l′k,p′]], reduced to Δ by rows; N([k;tp;p]) = N([k;p]) | holds | none |
| 6.6 | U(⊤); c·rank; Σ n·rank(t_n) | φ is a bounded-lattice map, so φ(G) = W; mass c; rank U(n) = n unbounded | holds | none |
| 6.7 | each axiom of 6.1 with ⊤ on the rows | b = c = ⊤ in the product law; w from a′ to ⊤ | holds | none |
| 7.1–7.2 | (T, T) against 6.7; entry bound | (col), (row) are the two halves; x e_k is label-increasing from (b_k) to b | holds | C02 (7.2, locator) |
| 7.3 | (T, point) | (row) unconditional; (block) = (diag) + (tri) | holds | none |
| 7.4 | n·rank; principal ultrafilter | unbounded; N_σ₀ | holds | none |
| 7.5 | P = {0<1}, Q a point | N^T((1), a, (1)) = 1, N^T((0), a, (1)) = 0: (row) in the order of P would need 1 ≤ 0 | holds | none |
| 7.6 | integral functional; N′ | e^c·e^(−d); columns +u: e^u, rows +u: e^(−u); N′((d),(c),(1)) = N((−c),(−d),(1)) = e^(c−d) | holds | none |
| 8.1 | ⊤; (col); exchange inequality; P or Q empty | f = diag(v), g = 0; E(σ,s)F = E(τ,st), Π(σ)F = GΠ(τ); [[p,0],[gp,p′],[mf,m]] minus g·(first block); L ≡ 0 | holds, no division | none |
| 8.2 | monotonicity witnesses; key identity both ways; mass | f = E_c′c (c ≤ c′), g = E_s′s (s ≤ s′); from X: column (i, a_i) becomes −t_ki at the Π-row (k, b_k), E-row minus Π-row is row k of t; N([0; J]) | holds over any commutative R | none |
| 8.3 | existence; (row); (block) both parts; finiteness | member {j : P_j ⊇ a(ι), Q_j ⊇ b(κ)}; rel(pA, 1[K∘b′]) ≤ rel(pA, pD) ≤ rel(A, D); upper step rel(t′[U∘a′], D′), lower ≥ rel(t[U∘a], D); rel(U(a_i), m_ki⁻¹K(b_k)) ≤ rel(U(a_i), K(b_k)) | holds | none |
| 8.4 | p = 1, q = t; ℕ with equality | 1⁻¹(1[K∘b]) = K^κ; rel(U(n), K) = n | holds | none |
| 9.1 | example on ℝ; (r2), (r3), (r8) | ∫ to φ plus card(ρ)(φ′ − φ); substitution x + ϑ; max(0, φ + x₀) → 0 | holds | none |
| 9.2 | r(0, l); o_φ′ ≤ o_φ; equivalent levels | ρ×0 times 0×κ; (s4) then (s2); φ′ − φ = φ′ − φ″ contradiction | holds | none |
| 9.3 | β in the three cases; 𝓛 = {0}, n = 1; κ empty | m′ = m, m, or an element of 𝓛 above a_i; ranks 1 and 0; card(ρ)(n − φ) | holds | none |
| 9.4 | member of 𝒰; masses; Checks | {j : n_j ≥ φ, o_φ, l_i ∈ 𝓛_j}; ≥ C on the tail above ({o_0, o_C}, ⌈C⌉); 1, 0 and 2 | holds | N01 |
| 9.5 | identity at level φ′; φ = φ′; third formula | card(ρ)(φ′ − φ); 0; (iii) along O_φ′^ρ ⊆ O_φ^ρ ⊆ v[U∘l] + O_φ^ρ | holds | none |
| Scope, `Matrix.BlockTriangular` | {0<1}, b = (0,1), M = [[1,0],[1,1]]; incomparable x, y; equivalent x ≠ y | label-increasing, block-triangular for the opposite order only; J block-triangular, not label-increasing; every 2×2 matrix satisfies both | "other preorders" too wide | C01 |

## Supplier citations

Every cross-roadmap citation is to ContinuousRankLatticesAndFiltrations, which is earlier in the merge order; each was read again at its open head, whose text of the cited sections is what round 1 read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations 9.1, 10.1, 10.2 | yes | yes | the quaternion Check is in 9.1; rel as a difference of ranks is in 10.2 |
| 1.3 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | column image v·U in 9.2; morphisms commute with images and preimages (9.3) |
| 2.1 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | direct sum of 9.2 |
| 2.2 | ContinuousRankLatticesAndFiltrations 9.2, 9.4 | yes | yes | generated family: contains 0, closed under ∩, +, images, preimages; 9.4(b) with the ℤ/4 Check |
| 2.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | normal form (a) with U_j ∈ 𝒰 ∪ {W} |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rank–nullity |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass systems |
| 3.3 | ContinuousRankLatticesAndFiltrations 1.2, 10.1, 10.3 | yes | yes | rd; the four contraction inequalities; Sub(ι) as a continuous rank lattice with its rel |
| 3.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured systems |
| 4.1 | ContinuousRankLatticesAndFiltrations 9.2, 10.1, 12.3 | yes | yes | 12.3 is stated for B ⊆ A in Sub(κ), strict complete ambient, rel(A, B) < ∞ |
| 4.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.3 | yes | yes | image ↔ tS + B^ι′, preimage ↔ t⁻¹S′ ∩ A^ι |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | axioms (i)–(iv) |
| 5.3 | ContinuousRankLatticesAndFiltrations 9.1, 9.4 | yes | yes | 9.4(a), 9.4(b) |
| 5.4 | ContinuousRankLatticesAndFiltrations 10.1, 11.2, 11.3, 11.5, 11.6 | yes | yes | 11.2 names the universe (R and W); 11.3, 11.5 and 11.6 name none, as 5.4 says |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rank–nullity in every measured system, with values in [0, ∞] |
| 6.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | the field Check |
| 6.6 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.6 | yes | yes | completion: rel-preserving morphism into a strict complete system |
| 8.2 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | axiom (iv); rel(A + B, B) = rank(A + B) − rank(B) |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | the hypothesis of 11.5 holds with the family {I} when every factor is complete; rel is the 𝒰-limit |
| 8.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5(b) needs mass bounded on a member of 𝒰, which fails; its Check "Unbounded masses" agrees |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (iii), (iv) |

The package adds nothing to another roadmap: its one recorded addition (5.4) is a section of this roadmap, with the sentence saying that it belongs in Layer 11 of the supplier, which is still a pull request. No gap is declared anywhere.

Dependency check:

```
depcheck: 39 roadmaps, 144 edges, 0 problem(s)
```

Ownership: a search of the roadmaps on main and of the open roadmap pull requests for label-increasing matrices, one-sided labelled functionals, shift-preorder functionals and Sylvester rank functions finds only ContinuousRankLatticesAndFiltrations (its comparison with Li21 in 10.1 and its downstream paragraph, which places this subject here). "Open-submodule system" is PadicFamilies' term, as the scope section says. The pinned Tau Ceti has none of the declarations of `Suggested.lean` and no submodule systems.

## Verified sound

- Declarations read: 16 of 16. README targets read: 38 of 38, with the Summary, Conventions, Downstream consumers, Scope and supplier lists; every Check evaluated (82), none false, vacuous or a restatement.
- Library names at the pins: the 33 declarations that "From Mathlib" lists with a file are in the files named for them, and `Matrix.BlockTriangular` and `OrderDual` of the scope section are in `LinearAlgebra/Matrix/Block.lean` and `Order/OrderDual.lean` (`Filter.Tendsto.sub` is generated there from `Filter.Tendsto.div'`; `isCompact_Icc` is the exported field of `CompactIccSpace`); `Matrix.mulVec_surjective_iff_exists_right_inverse` has the hypotheses 1.2 has; `Matrix.exists_rank_normal_form` is for square matrices up to a reindexing, as the Check of 6.4 says; the two Tau Ceti lemmas are in `TauCeti/LinearAlgebra/Matrix/Rank.lean`, over a field, and `Matrix.rank_le_iff_exists_mul_mul_eq` takes rectangular matrices with independent index types, as 6.4(b) uses it.
- Locators verified: the 23 AAC26 files exist at the cited paths; opened in this pass and compared with the sections citing them: SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean (6.1, 6.5), SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean (6.3, 6.6, 6.7), TFR/TagPreorder.lean (7.1, 7.2 pull-back, 7.5, 7.6), TFR/Reindex2.lean (6.2, 7.2, 7.4), TFR/Reindex.lean (4.1, 4.2), TFR/HcolsMatrix.lean (8.3, 8.4), SS/MeasuredSystems/GeneralPosition.lean (1.1, 5.2), and by their declarations SS/LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/GenDirectSumSubmodules.lean, SS/MeasuredSystems/DirectSumSubmodules.lean, TFR/Length.lean, TFR/ElimBound.lean, TFR/IsomRelIdentity.lean, TFR/Below.lean, TFR/MonoLevel.lean. Li21 Definition 2.2 read at `Li21 line 142` (rectangular matrices, rk(1) = 1, the four conditions); Theorem 2.4, Definition 3.1 and Theorem 3.3 are at `Li21 line 178`, `line 231`, `line 290`.
- The generality claim of the Conventions: the one-sided structure of the source is over any commutative ring, its two-sided structure over ℚ and its shift-preorder files over ℤ, as the README says; 8.1, 8.2 and 9.3 were recomputed over a commutative ring and use no division.
- Sibling citations checked: 23 rows, all found.
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path, no gap, no source line number in the README or the Lean file; the pull request changes only this package's folder.

## Not verifiable

- No Lean was run; "true as typed" rests on the signatures, which carry all their binders, and on the elaborated types at this head.
- Whether a file of AAC26 outside the 221 available to me states 6.3, the converse of 8.3, or the read maps in κ coordinates: C02 and the round-1 attributions rest on the cited files, which were read.
- The numbering of the published version of Li21 against arXiv v2; the README cites the arXiv numbering and says so.

## Source issues

- none

## For the human reviewers

- **Scope.** 61 of 65 source locators are to AAC26, a machine-written, unrefereed Lean repository (`sources.toml`, version note); Li21 is a comparison only. No refereed source states the realisation theorems 6.6, 8.3 or 9.4.
- **Licence.** AAC26 is recorded as Apache-2.0 on a GitHub repository classed as an author page. Three statement lines of `Suggested.lean` (lines 179, 206, 306) coincide with lines of SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean, TFR/TagPreorder.lean and TFR/ShiftPreorder.lean; no declaration name coincides.
- **Reuse.** `IsOneSidedFunctional`, `IsTwoSidedFunctional` and `IsShiftPreorderFunctional` have the axioms, binder letters and argument order of the structures in SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean, TFR/TagPreorder.lean and TFR/ShiftPreorder.lean, with other field names and R in place of ℚ or ℤ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "eeb9faef3eb08b1882100789f1e7003f76e68bca", "job": "RT-RealisationOfMatrixRankFunctionals~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
