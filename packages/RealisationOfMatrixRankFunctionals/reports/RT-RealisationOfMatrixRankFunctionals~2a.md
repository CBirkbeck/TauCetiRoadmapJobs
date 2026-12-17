<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37188#issuecomment-7805496926 -->
Red team round 2 pass a (claude) of eeb9fae

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (12 passages of 11 AAC26 files, which are Lean code without prose, statement against code; Li21 at its four locators), none shared in prose; largest share AAC26, 61 of 65 locators; contents compared with AAC26 (it has no table of contents; its folders SS/MeasuredSystems, SS/FiniteMassSystems, SS/LatticeSystemsAndDegrees and TFR were set beside Layers 1–9): independent, since Layers 1, 2, 3, 5 and 6 each draw on files of two or three folders and no layer corresponds to one folder.

**Research link:** Sylvester matrix rank functions and their bivariant extension (Li, 2021, with Malcolmson's correspondence as its Theorem 2.4) are the normalised one-label case of 6.4 and the comparison for 8.3. The realisation theorems come from the machine-written Lean development AAC26 (Alpöge, Anonymous, Claude, 2026). Rests on the README and on Li21 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 16 passages compared with 2 sources (12 passages of 11 AAC26 files, which are Lean code without prose, statement against code; Li21 at its four locators), none shared in prose; largest share AAC26, 61 of 65 locators; contents compared with AAC26 (it has no table of contents; its folders SS/MeasuredSystems, SS/FiniteMassSystems, SS/LatticeSystemsAndDegrees and TFR were set beside Layers 1–9): independent, since Layers 1, 2, 3, 5 and 6 each draw on files of two or three folders and no layer corresponds to one folder.

Research link: Sylvester matrix rank functions and their bivariant extension (Li, 2021, with Malcolmson's correspondence as its Theorem 2.4) are the normalised one-label case of 6.4 and the comparison for 8.3. The realisation theorems come from the machine-written Lean development AAC26 (Alpöge, Anonymous, Claude, 2026). Rests on the README and on Li21 as read.

Accepted; no finding (P1 or P2), no small correction, two format notes, none blocking. This is the second round: the first part checks the repairs of round 1, the second is a full pass again.

## Round 1: the repairs, remark by remark

Round 1 had no finding. Its five small corrections and three format notes are all repaired at this head, and no repair introduced an error.

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a C01 and pass b C01: 6.3, 7.3, the converse of 8.3 and 8.4 cited files that do not state them | repaired | 6.3 now closes "which states the row labels of 6.7 and the realisation of 6.6, of which 6.3 is the converse. The statement of 6.3 is this roadmap's, by the route above"; 7.3 "for the two definitions … The bijection is this roadmap's"; 8.3 "for the existence. The converse is this roadmap's"; 8.4 "for the two-sided realisation applied. The one-sided statement is this roadmap's". Reread against the files: `AAC26` SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean holds the row-label structure (line 19), a private reduction (line 30) and the existence theorem (line 46), nothing else; TFR/HcolsMatrix.lean holds one theorem (line 18). |
| the same pattern, extended by the repair to 6.2, 6.4 and 7.5 | repaired, and the new sentences are true | 6.2: TFR/Reindex2.lean has reindexing (lines 18, 31), subadditivity (line 36) and the entry bound (lines 50, 67) for the two-sided structure over ℚ only. 6.4: SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean has the five axioms (lines 15–26) and no rank of matrices. 7.5: TFR/TagPreorder.lean states transposition only composed with the negation of tags (line 79) and the comparison of the two block-triangular forms (line 62). |
| pass a C02 and pass b N02: the terminology was said to be the source's | repaired | Conventions, Sources: "Tags and the shift of a preorder occur in the source's names of structures and files; the other terms (…) are this roadmap's". True: `Tag` is a structure of TFR/TagPreorder.lean (line 28) and the shift is in the file name and structure name of TFR/ShiftPreorder.lean (line 19). |
| pass a N01: 9.4 said "in general not of finite mass" | repaired, and the new route step is correct | 9.4 now reads "The masses of the M_j are unbounded on every member of 𝒰 … never of finite mass (9.5)". Recomputed: 9.3 (second property) with v = (1), l = (o_ψ) at level φ gives rel(U_j(o_ψ), U_j(o_φ)) = r_φ((1), (o_ψ)), which (r2) with κ empty makes φ − ψ; in the example of 9.1 with ψ = 0, φ = 2 it is max(0, 2 + 0) = 2. The tail {j ≥ ({o_0, o_B}, B)} lies in 𝒰 and meets every member, so no member has masses bounded by B. |
| pass b C02: the data of 0_ι did not fix the rows of k | repaired | 2.3: "0_ι gives n = 0 and m = 0, with k the matrix with no rows and no columns and p = 0". With it the rule for t⁻¹w gives, for t = [1 1] and w = 0_1, k = [1 1] and p = the 2 × 2 identity, which is the second Check of 2.3. |
| pass b C03: `Matrix.BlockTriangular` was not placed beside label-increasing matrices | repaired, and the bullet is true | Scope: the new bullet. At the pin the definition is `∀ ⦃i j⦄, b j < b i → M i j = 0` (`Mathlib/LinearAlgebra/Matrix/Block.lean`). Label-increasing from b to b says M i j ≠ 0 implies b j ≤ b i, which excludes b i < b j: block-triangular for the opposite order, and equivalent to it on a linear order. For incomparable labels no strict inequality holds, so every 2 × 2 matrix is block-triangular and only the diagonal ones are label-increasing. |
| pass b N01: the needs line of 7.6 omitted 7.1 | repaired, and extended | 7.6: "*Needs:* 7.1, 7.2, 7.5". The ten further needs lines the repair completed (3.1, 3.2, 4.1, 5.4, 6.6, 8.3, 8.4, 9.3, 9.4, 9.5) were each compared with the statement and with the layer's Dependencies paragraph and the supplier list; all three agree, and no added item is later than its section. |

## N01 — Seven Checks use sections that their needs lines do not list

A reader who builds a section from its needs line meets, in its Check, a result of a section the line does not name. The Checks of 6.1 (uses 6.3), 6.6 (8.4), 6.7 (6.3, 6.4), 7.1 (6.4(c), 6.7), 7.3 (6.4, the Check of 6.6), 7.5 (6.3, 7.3) and 9.1 (6.4(c)) do this; so do the route remark and the second Check of 9.4 (9.5). None creates a cycle, since each is used by the Check only. The supplier's wording would do: "10.3 uses 10.2 and Layer 1, and its Check uses 3.4"; a clause "the Check uses 6.3" in the Dependencies paragraphs of Layers 6, 7 and 9 would say it.

## N02 — The reindexing invariance of the Conventions cites 6.2 and 7.2 only

The Conventions (Index types) say that every functional here is unchanged by a bijective reindexing of rows and columns "(6.2, 7.2)". For shift-preorder functionals the columns are 9.2 (second law, f a bijection) and the rows are (r6) with a permutation matrix and its inverse; "(6.2, 7.2, 9.2)" would cover the three kinds. Also, in the second Check of 3.2 the system called M_i is then called M.

## The pass: declarations of `Suggested.lean`

The file has no `variable` or `include` line; every binder stands in its declaration's own signature. Each of the 16 elaborated types was compared with its README statement. No Lean was run in this pass.

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `matrixAct` | Conventions | body equal, token for token, to the supplier's (`LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i`) | agrees |
| `IsSubmoduleSystem` | supplier 9.1 | five fields equal to the supplier's five; ⊤ = preimage of ⊥ under the zero matrix | agrees |
| `IsMeasuredSystem` | supplier 10.1 | axioms (i)–(iv) are `rel_of_le`, `rel_inf_right`, `rel_chain`, `rel_image_sup`, equal to the supplier's | agrees |
| `IsStrictCompleteSystem` | supplier 10.1 | the supplier's `IsFiniteMassSystem` without `mass_lt_top`; rel ≡ 0 on W ≠ 0 passes the first two fields and fails `strict` | agrees |
| `IsLabelIncreasing` | 1.1 | {0 < 1}: (1) from (0) to (1) holds, from (1) to (0) fails; [1 1] from (0, 1) to (1) holds, to (0) fails | agrees |
| `colSpan` | 1.3 | field system, v = [[1, 1], [1, 2]]: (K, 0) gives K·(1, 1), (K, K) gives K²; ι empty gives ⊥; κ = Unit, v = 1, U = ⊤ gives ⊤ | agrees |
| `IsOneSidedFunctional` | 6.1 | five fields, five axioms; (col) at a = (0), b = (1), s = t = (1) for "rank of the columns labelled 1": 0 ≤ 1; exchanged it would read 1 ≤ 0 and the hypothesis fails | agrees |
| `isOneSidedFunctional_rank_colSpan` | 6.3 | without `hmass`: K[x], U(0) = K, U(1) = W, (col) reads 1 ≤ `toReal ∞` = 0, false, so the hypothesis is needed; with it rank(A) ≤ card(κ)·rel(W, 0) and `toReal` loses nothing; zero matrix: rel(⊥, ⊥) = 0 | true as typed |
| `IsOneSidedFunctional.eq_mul_rank` | 6.4(b) | t = 0: 0 = N((1))·0; t = (1): identity; J (2 × 2 ones): N(J) = N((1)), rank 1; ι empty: 0 = 0; over ℤ false at (2) (rank_ℚ = 1, rank_𝔽₂ = 0), excluded by `[Field K]` | true as typed |
| `IsOneSidedFunctional.exists_rank_colSpan_eq` | 6.6 | N ≡ 0: zero module; N = c·rank on a point: mass c; Σ_n n·rank(t_n) on ℕ with equality would need rank U(n) = n ≤ mass, excluded by `[OrderTop T]`; W in `Type (max u v)` as 5.2 and 5.4(c) give | true as typed |
| `IsTwoSidedFunctional` | 7.1 | (col) `q : Matrix ι ι'` from a′ to a; (row) `p : Matrix κ' κ` from b to b′; (block) in two fields; rank on points passes | agrees |
| `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq` | 8.2 | points and rank: mass rank((1)) = 1; P empty: `Fin 0`, mass 0, ι forced empty, both sides 0; Q empty, P nonempty: κ empty, second argument ⊤, both sides 0; μ a point, p and q all ones: rel(Σ U(a_i), ⋂ K(b_k)) = N(b, a, J) | true as typed |
| `IsTwoSidedFunctional.exists_rel_colSpan_eq` | 8.3 | points and rank: W = K, U = W, K = 0, rel(qK^ι, ker p) = dim p(qK^ι) = rank(pq); κ empty and μ empty: both sides 0 | true as typed |
| `isTwoSidedFunctional_rel_colSpan` | 8.3, converse | K[x], U = W, K = 0 gives ∞, excluded by `hfin`; bound N ≤ Σ_k Σ_i rel(U(a_i), K(b_k)); ι empty: rel(⊥, D) = 0 | true as typed |
| `IsShiftPreorderFunctional` | 9.1 | thirteen fields for twelve axioms; example on ℝ: r_φ((1), (x₀)) = max(0, φ + x₀), (r2) with ρ a point and κ empty gives φ′ − φ; with `sh φ o` in place of `sh (-φ) o` it would give 3 ≠ 1 at φ = 1, φ′ = 2 | agrees |
| `IsShiftPreorderFunctional.exists_rel_colSpan_eq` | 9.4 | example: rel(U(0), U(−1)) = 1, rel(U(0), U(1)) = 0, rel(U(0), U(−2)) = 2; r ≥ 0 (9.2), so `ENNReal.ofReal` loses nothing; one-point T, or the zero ring (where (1) = 0 and (r2) would give 0 = φ′ − φ): no functional exists and the statement is vacuous | true as typed |

Headline theorems of the README: 6.3, 6.4(b), 6.6, 8.2, 8.3 with its converse, 9.4. All seven are stated, none through a stand-in, and the module docstring says so. Padding, by the one-tactic probe: none of the seven theorems follows from one library lemma (6.4(b) needs the Tau Ceti criterion in both directions and the equality in (diag)); each of the nine definitions is used by a stated headline. Nothing to delete.

## The pass: README targets

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 1.1 | products, blocks, S_f, S_eᵀ; {0 < 1}; ℕ with equality | S_eᵀ has its 1 at (e(i′), i′): condition a′_i′ ≤ a_e(i′); corner w needs a′ → b | holds |
| 1.2 | (2) over ℤ, ℚ; 0 × 1; 1 × 0; S_f for injective f; zero ring | 2s = 1 unsolvable; 0 × 0 identity; (0) ≠ (1) unless R = 0; S_f·S_fᵀ has entry [f k′ = f k″] | holds |
| 1.3 | v = [[1, 1], [1, 2]]; right-invertible v on a constant family; label-increasing q | K·(1, 1), K²; vV^κ ⊆ V^ρ = vsV^ρ ⊆ vV^κ; t_ki·U(a_i) ⊆ U(b_k) | holds |
| 2.1 | constant family; Λ empty; t = [1 1] | V^ι ∩ t⁻¹V^κ = V^ι; no lattice word; {(x, −x)} | holds |
| 2.2 | ℤ/4; U_g = K, U_h = 0; ι′ empty | {0, {0, 2}, W}; ker t = K^ι ∩ t⁻¹0; image under the 0 × 1 matrix is 0 | holds |
| 2.3 | g ∩ g′; t⁻¹0_1; g ⊕ g; e ∩ t⁻¹e′ | (g, g′; [1 −1]; [1 0]); (∗, ∗; [1 1]; 1₂); stacked matrix onto: y from (α, δ), then y′ from (β, tδ − γ) | holds |
| 3.1 | g ∩ g′; antidiagonal | rank U + rank U′ − rank(U + U′); 2 − 1 = 1 | holds |
| 3.2 | rel doubled, U_g = V_g = 0, word 0⁻¹0_1 | all Λ-labelled spans 0; ranks 1 and 2 | holds; ∗ needed |
| 3.3 | g ⊕ g, U = K, V = 0; 0_ι | 2 = 2·1; 0 ≤ empty sum | holds |
| 3.4 | Λ empty; U_g = K alone and ℓ = K·(1, 1) | 𝓛 must be empty; rel(K², ℓ) + rel(ℓ, K²) = 1 + 0 | holds |
| 4.1–4.2 | A = B; κ = 1; A = K², B = K·(1, 0), ℓ′, ℓ″ | zero system; identity; read ℓ′ = read ℓ″ = W_N and read(ℓ′ ∩ ℓ″) = 0 | holds |
| 5.1 | t = 0; c·dim; −dim; (iv) | ℓ(0) = 0; mass c; rel(K, 0) = −1; ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = ℓ(A) + ℓ(B) with kernel {(x, −tx)} | holds |
| 5.2 | k without rows; k = (1); θ | sz = cy gives sθ = c; y = 0, l = sθ − c; θ_j′j ≠ 0 gives a_j = α_e(j) ≤ a′_j′; one θ serves all (s, c) | holds |
| 5.3 | five closure formulas; T a point; p = 0 | each recomputed from p(1[V∘a] ∩ ker k); p(ker k); 0 | holds |
| 5.4 | (a), (b), (c) | max(R, W) from the supplier's `Type (max u v)`; max(R, I, W_i); I = ℕ gives max(R, W) | holds |
| 6.1–6.2 | reindexing; subadditivity; entry bound; J | S_f·m·S_eᵀ; [1 1]·diag·[1; 1]; (x e_k)(1)(e_iᵀ); 1 ≤ 4 | holds |
| 6.3 | (col), (tri); K[x]_(<d) | t[U∘a] ⊆ 1[U∘b]; kernel ∩ span ⊇ t[U∘a] ⊕ 0; d·rank | holds |
| 6.4 | (a) against Li21 Definition 2.2; (b); (c) at (p); zero ring | the same four conditions; N(t) = N(1_r) = r·N((1)); 1 and 0; N ≡ 0 | holds |
| 6.5 | D = diag(k, [k′; p′])·[[1, 0], [θ, 1]]; length identity | rows (k, 0), (lk, k′), (p + l′k, p′), reduced to Δ; N([k; tp; p]) = N([k; p]) | holds |
| 6.6 | c·rank; ℕ with equality | mass c; rank U(n) = n unbounded | holds |
| 6.7 | each axiom of 6.1 with ⊤ on the rows | every matrix is label-increasing into ⊤ | holds |
| 7.1–7.2 | (T, T) against 6.7; subadditivity; entry bound | (col) and (row) are the two halves; [1 1] from b ⊔ b to b; N(b, a, x·E_ki) ≤ N((b_k), (a_i), (1)) | holds |
| 7.3 | (T, point) | (row) unconditional, (col) identical, (block) = (diag) + (tri), values ≥ 0 | holds |
| 7.4 | n·rank; principal ultrafilter | N_n((1)) = n, no limit; N_σ₀ | holds |
| 7.5 | (col) of N^T from (row) of N; P = {0 < 1} | qᵀ label-increasing from a to a′ in Q; 1 and 0, so (row) in the order of P would give 1 ≤ 0 | holds |
| 7.6 | integral functional; N′ | e^c·e^(−d); columns +u: e^u, rows +u: e^(−u); N′((d), (c), (1)) = e^(c−d) | holds |
| 8.1 | ⊤; (col); exchange inequality; points | f = diag(v), g = 0; E(σ, s)·F = E(τ, st) and Π(σ)·F = G·Π(τ) entrywise; rows (p, 0), (gp, p′), (mf, m); L(⊤, (1)) = 1 | holds, no division |
| 8.2 | U, K monotone; N(X) = N(Y) both ways; mass | f = E_c′c, g = E_s′s; every row and column step is between equal labels; N([0; J]) = N(J) | holds |
| 8.3 | existence; converse (row), (block), finiteness | member {j : P_j ⊇ a(ι), Q_j ⊇ b(κ)}; rel(pA, D′) ≤ rel(pA, pD) ≤ rel(A, D); upper step rel(t′[U∘a′], D′), lower ≥ rel(t[U∘a], D); rel(A, D₁ ∩ D₂) ≤ rel(A, D₁) + rel(A, D₂) | holds |
| 8.4 | p = 1, q = t | p⁻¹(1[K∘b]) = K^κ; rel(U(n), K) = n | holds |
| 9.1 | example on ℝ; twelve axioms | (r2): ∫ to φ plus card(ρ)(φ′ − φ); (r3) by x ↦ x + ϑ; (r8): max(0, φ + x₀) → 0 | holds |
| 9.2 | r ≥ 0; r(0, l) = 0; o_φ′ ≤ o_φ; equivalent levels | (r5) with κ′ empty; ρ × 0 times 0 × κ; (s4) then (s2); φ′ − φ = φ′ − φ″ | holds |
| 9.3 | three cases of (col); 𝓛 empty; 𝓛 = {0}, n = 1 | m′ = m, m, or an element of 𝓛 above a_i; N ≡ 0, both properties vacuous; 1 and 0 | holds |
| 9.4 | member of 𝒰; masses | {j : n_j ≥ φ, o_φ and l_i ∈ 𝓛_j}; φ − ψ, unbounded | holds |
| 9.5 | identity at level φ′; φ = φ′ | card(ρ)(φ′ − φ); 0 | holds |
| Summary | four headline bullets; "one-sided functionals indexed by a level" | same hypotheses as 6.3/6.6, 6.4, 8.2/8.3, 9.4; for fixed φ, (r5), (r6), (r4), (r7) and 9.2 are the five axioms of 6.1 | agree |

## Supplier citations

Every cross-roadmap citation is to ContinuousRankLatticesAndFiltrations, which is earlier in the merge order and was read at its open head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.3, 2.1, 5.1, 5.3 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | definition, W^ι distinguished, the non-commutative Check |
| 1.3, 2.1, 2.2, 4.1, 5.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | direct sums, products, powers, column images |
| 1.3, 2.1, 6.6, 8.3, 9.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | bounded-lattice maps commuting with images and preimages, hence with column spans and W |
| 2.2, 2.3, 5.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated family, normal form (a) with U_j ∈ 𝒰 ∪ {W}, least system (b), ℤ/4 |
| 3.3 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | rank distance |
| 3.1–3.4, 4.1–4.2, 5.1, 5.4, 6.3, 6.4, 6.6, 8.2–8.4, 9.3–9.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), the derived inequalities, complete, strict, finite mass, the field and K[x] Checks |
| 3.1, 6.3, 8.2, 9.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity is stated for every measured system; rel = rank(A) − rank(A ∩ B) |
| 3.3 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | Sub(ι) is a continuous rank lattice whose rel is the relative size, so rd = rel + rel |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.2 | yes | yes | "with the module of N in the universe of R and W"; its Lean statement has `W' : Type (max u v)` |
| 5.4, 8.3, 9.4 | ContinuousRankLatticesAndFiltrations 11.3 | yes | yes | separation of a complete measured system, rel preserved; no universe named |
| 5.4, 8.3, 9.4 | ContinuousRankLatticesAndFiltrations 11.5 | yes | yes | hypothesis holds when 𝒰-almost every factor is complete; (a) product system with rel the 𝒰-limit; (b) needs bounded mass |
| 5.4, 6.6 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes | every measured system; route is an ultrapower over ℕ, as 5.4(c) uses |
| 4.1, 4.2 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | strict complete ambient, rel(A, B) < ∞, mass rel(A, B), images ↔ tS + B^ι′, preimages ↔ t⁻¹S′ ∩ A^ι |

Section 5.4, recorded as the one addition of the package, is a section of this roadmap; that is the right place while its supplier is still a pull request, and the section says in which roadmap and layer it belongs. Its three statements follow from the sections its needs line cites, as its route shows. The package states no gap.

Library names at the pins: the 33 Mathlib declarations that the supplier list gives with a file were each found in that file (`Filter.Tendsto.sub` is the additive form of `Filter.Tendsto.div'`, `isCompact_Icc` is exported from `CompactIccSpace`, `IsCompact.ultrafilter_le_nhds` is an alias, all in the named files), and the two Tau Ceti lemmas in `TauCeti/LinearAlgebra/Matrix/Rank.lean`, both over a field. `Matrix.mulVec_surjective_iff_exists_right_inverse` asks for a commutative ring and finite index types, which 1.2 has; `Matrix.exists_rank_normal_form` is for square matrices over a field, as the Check of 6.4 says; `Matrix.rank` is defined over a semiring through the span of the columns.

Ownership: a search of the roadmaps on main and of the open roadmap pull requests for Sylvester rank functions, label-increasing matrices, shift-preorder functionals and the one-sided and two-sided functionals finds only ContinuousRankLatticesAndFiltrations (its comparison with Li21 in 10.1), whose "Downstream consumers" section places this subject here. The three restated definitions stand in this roadmap's namespace, so no fully qualified name is shared. The pinned Tau Ceti and Mathlib have none of these objects. The planned roadmaps named under "Downstream consumers" and in the scope section exist neither on main nor as open pull requests, and the README says of each that it is planned and not stated.

Dependency check:

```
depcheck: 39 roadmaps, 144 edges, 0 problem(s)
```

## Verified sound

- Declarations read: 16 of 16 (9 definitions and structures, 7 theorems), each against its README statement and, for the three restated ones, against the supplier's file.
- README targets read: 38 of 38, with the Summary, Conventions, Downstream consumers, Scope and supplier lists; every route was recomputed (values in the tables above).
- Checks tested: every Check of every section; none is false, vacuous or a restatement of a definition.
- Locators verified: the 23 AAC26 files cited exist at the cited paths. Opened and compared this round: TFR/ShiftPreorder.lean (9.1, twelve axioms, lines 19–41), SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean (6.1 and the inequality behind 6.5, lines 15–26 and 49–68), SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean (6.7, 6.6), SS/MeasuredSystems/LenEq.lean (6.5, 6.6 and the universe remark of 5.4, lines 21–84), SS/MeasuredSystems/DirectSumSubmodules.lean (5.1, lines 17–20), SS/MeasuredSystems/GeneralPosition.lean (5.2, lines 20–38), TFR/TagPreorder.lean (7.1, 7.5, 7.6), TFR/Reindex2.lean (7.2), TFR/Below.lean (9.2, 9.3), TFR/MonoLevel.lean (9.4), TFR/HcolsMatrix.lean (8.3). Li21: Definition 2.2 (`Li21 line 142`), Theorem 2.4 (`line 178`), Definition 3.1 (`line 231`), Theorem 3.3 (`line 290`); they state what 6.4 and 8.3 compare with.
- Sibling citations checked: 13 rows above, all found and all stating what is used.
- Generality: the source's two-sided structure is over ℚ and its shift-preorder structure over ℤ, as the Conventions say; the steps of 8.1, 8.2 and 9.3 were recomputed over a commutative ring and divide by nothing.
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path, no gap wording, no `line N` of a source in the README or the Lean file; every target has a locator or says that it is this roadmap's.

## Not verifiable

- That the file elaborates: no Lean was run in this pass. "True as typed" rests on reading the signatures, which carry all their binders.
- Whether a converse of 6.6 or of 8.3, or the bijection of 7.3, is stated in files of AAC26 other than the 23 cited: only the cited files were opened this round.
- The numbering of the published version of Li21 against arXiv v2; the README cites the arXiv numbering and says so.
- The routes of the supplier's 11.2 and 11.5(a), which that roadmap itself gives as outlines; this roadmap uses the statements as stated.

## Source issues

- none

## For the human reviewers

- **Scope.** 61 of 65 source locators are to AAC26, a machine-written, unrefereed Lean repository (`sources.toml`, version note). Li21 is a comparison only. No refereed source states the realisation theorems 6.6, 8.3 or 9.4.
- **Licence.** AAC26 is recorded as Apache-2.0, on a GitHub repository classed as an author page (`sources.toml`). Whether that class and licence cover a roadmap whose statements follow its structures is a human's reading.
- **Reuse.** `IsShiftPreorderFunctional`, `IsOneSidedFunctional` and `IsTwoSidedFunctional` have the axioms, argument order and binder letters (o, sh, r, a, b, s, t, w) of the structures in TFR/ShiftPreorder.lean, SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean and TFR/TagPreorder.lean, with other field names and over a general ring.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "eeb9faef3eb08b1882100789f1e7003f76e68bca", "job": "RT-RealisationOfMatrixRankFunctionals~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
