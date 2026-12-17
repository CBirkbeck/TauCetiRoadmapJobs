# Review of ArithmeticTensorPrices (pull request #6881 at 01c1609)

**Verdict:** accepted

**Summary.** Accepted: there are no findings. The head is the one the previous review read, and the whole roadmap was reviewed again: every route of Layers 1–12, every Check, the ten Lean statements and the fifteen sampled targets were recomputed and hold, `Suggested.lean` elaborates against the pins with `sorry` as its only warning, and every supplier section was read again as it stands now. The two small corrections and the format note of the previous review are still open (a Check in 7.1 whose counterexample needs a growing alphabet; a scope sentence that hands two topics to ArithmeticTensorPricesPartII, which excludes them; the mesh written (ℤ/17) × 3ℤ), and there is one further format note; none blocks. Two questions are left to the human reviewers: the unrefereed sources of the price theory, and the parallel with the OpenAI formal library.

## C01 — The Check "The alphabet is fixed before k" in 7.1 (line 481) treats an N^k × N^k matrix as a single letter, but with H = {1} every letter has the format of V.

A reader cannot match the example to the definition. With H = {1} a letter z_λ is an N × N matrix and a word of F_k is a product of k letters. The rank-one matrix (2^(pk(i−j)))_(i,j<N^k) is such a word only after factoring: with i = Σ_l i_l·N^l it is Z_0 ⊗ ⋯ ⊗ Z_(k−1), where Z_l = (2^(pk·N^l·(i−j)))_(i,j<N) changes with l. So the counterexample uses k distinct letters, which breaks |Λ| ≤ 2^(η|H|) once k > 2^η as well as the requirement that Λ be fixed once for all k; the Check as written does not show what happens when only the second requirement is dropped. Its conclusion is true when both are dropped (each Z_l has rank one, hence upper price 0, and the word is (pk)-close to V^⊗k).

The smallest change: take, for each k, the k rank-one letters Z_l, l < k, whose product is the matrix of 3.5(b), and say "if the alphabet could depend on k, with its size unbounded".

## C02 — The scope sentence (line 914) says "tree decompositions" and "point counts of adelic balls" are treated in ArithmeticTensorPricesPartII, but Part II's filed target lists both among the topics it excludes.

A reader looking for the owner of these two topics is sent to a roadmap that disclaims them: the target of ArithmeticTensorPricesPartII on the board has "point counts of adelic balls" and "tree decompositions under the crossing rule" under what it does not treat, and its latest design review records the same mismatch. No target here uses either topic. The smallest change: move the two items to the next sentence, which begins "Also not treated, and owned by no roadmap".

## N01 — The mesh of the 1.5 Check (line 121) and of the Layer 1 Examples (line 126) is written (ℤ/17) × 3ℤ, which reads as the cyclic group of order 17. The subgroup (1/17)ℤ × 3ℤ of ℝ² is meant; its dual is the stated 17ℤ × (1/3)ℤ.

## N02 — The Check "The term b is needed" of 6.2 (line 452) says "With b = 0 every row is dropped", but b = 0 is not admissible for three rows (6.2 asks |R| ≤ 2^b). What the example shows is that the row threshold P alone, in place of P + b, fails; "with the threshold a_i ≤ P" would say so.

## Verified sound

Previous review (same head): it had no findings; its C01, C02 and N01 are unchanged in the text and are repeated above.

| target | README / Lean side | computed | agrees |
|---|---|---|---|
| 1.1 sampled | dual of ℤ(1,1)+ℤ(1,−1) is (1/2)Γ; w = (1/2,1/2) primitive; ℤ×{0} has dual ℤ×ℝ | (1/2,1/2)·(1,1) = 1, ·(1,−1) = 0; ⟨w,Γ⟩ = dℤ, d ≥ 2 gives w/d ∈ Γ* | yes |
| 1.2 sampled, headline, `exists_mem_norm_sub_le_of_forall_dual` | C(n): n³+1/(64(n+1)), n³+(n+1)², n³+1/(16(n+1)) ≤ (n+1)³; ℤⁿ, x = (1/2,…): H < 1, √n/2 ≤ n²/H | step 3 cube volume 4^(n+1)·covol(Γ*) > 2^(n+1)·covol; step 4 \|s\| ≤ 1/(8⌊J⌋) ≤ 1/(4J); `ZLattice.dual` on any ℤ-submodule | yes |
| 1.3 sampled | (b): f = ⟨v, B⁻¹·⟩ has ‖f∘A‖ = ‖v‖; ℤ², x = (1/2,0): H < 1, 1/2 ≤ 4/H | f∘A = ⟨v, π_V·⟩ = ⟨v,·⟩ for v ∈ (ker A)^⊥; test (1,0) gives 1/2 > 1/8 | yes |
| 1.5 (N01) | mesh, dual 17ℤ × (1/3)ℤ, sup-distance 1 > 1/2, g = f = (0,1) | mesh is (1/17)ℤ × 3ℤ; y = (0,1/3), y·Y = 1/3; \|I\|HB = 16 < 17 | yes, notation only |
| 2.1 sampled | (1,1): h₂ = 1/2; (2,2): 3/2 − 1 = 1/2; 1+i: −1/2 + 1/2 = 0 | log₂√8 = 3/2, \|2\|₂ term −1; `normAbs` = adicAbv^(1/[K:ℚ]) = \|·\|_v^(n_v) at the pin | yes |
| 2.2 sampled | 5 over ℚ(i): two places of weight 1/2, sum −log₂ 5; 2: weight 1, −1 | Σ_(w\|v) n_w = n_v from Σ [L_w:K_v] = [L:K]; SubspaceTheorem 0.2 has the local extension formula | yes |
| 2.3 (used by 2.5) | threshold (2/π)^(r₂)·√\|d_K\|; ℚ, R₂ = −3, R_∞ = 3: a = ±8 | 2^n·N(𝔞)·2^(−r₂)√\|d\| / (2^(r₁)π^(r₂)) = (2/π)^(r₂)√\|d\|·N(𝔞), since n − r₁ − r₂ = r₂ | yes |
| 2.5 sampled, headline, `exists_mem_closedBalls` | λ₁(L*) ≥ √r·2^(r₂/r)·2^(Σ n_vρ_v)·\|d\|^(−1/r) ≥ r^(3/2); ℚ(i): 2^(ρ∞), threshold 2 | product of the r terms 4^(r₂)·2^(2Σm_vρ_v)·N(β)²; μ ≤ r/r^(3/2) ≤ 1; completion norm N𝔭^(−ord) = \|·\|_v^(n_v r) | yes |
| 3.1 sampled | 1.5·2^(−P) not P-close to 0 for P ≥ 1; 2^P + 2^(−P) is | g ≠ 0 needs 4^P ≤ 2.5, false for P ≥ 1; P = 0 excluded by the statement (g = 1, e = 0.5 works) | yes |
| 3.3(a) headline, `le_rank_of_add_add_eq_one` | Z+G+E = I₂ with ε₁ = 1/2: R ≥ 0.639 | sum of the three matrices is I₂; (2 − 0.5·1.4427)/2 = 0.639; N = 0 gives 0 ≤ 0 | yes |
| 3.3(b), 3.4, 3.5 | minor ≤ (1+ε√(N/s))^s; N = 8, m = 2, q = 40: bound ≈ 4 | Π(1+a_i) ≤ (1+√(Σa_i²/s))^s; ε² = 2^(−81); J ⊗ I_N has ‖Y‖_F² = aa′N | yes |
| 4.2 sampled, headline, `flatRank_le_of_dyadicLE` | contradiction from (c − log₂ r)(N/k′ − 1) ≤ C″ | ‖M‖ bounded through Z + L′ (G′ unbounded but M = Z + L′); N/k = (r/(2^ε s))^n → ∞; ATG Lemma 5.2 last clause, p. 12 | yes |
| 5.2 sampled | (a) (w,A) = (1,1): tables ≤ 8, e = −3, height 3; (b) widths (2⌈w/2⌉, w) | m = 1, R = 3; bonds 1–2, 3–4 carry 2⌈w/2⌉, 2⌊w/2⌋ bits, bonds 2–3, 4–1 carry w each | yes |
| 5.3 | C = 3C₀ + A; ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋ | first table ≤ 2^(C₀w)·2^(C₀w)·2^((A+C₀)w); valuation ≥ e_l + M ≥ Aw | yes |
| 6.1 sampled | square of (1, −1/2), a = 1: entries 1, −1/2, −1/2, 1/4; a = 2; total 1/4 | row sum 1/2 ≤ 2^(−1); d = 0, −1, −1, −2; (1/2)² = 1/4 | yes |
| 6.2 (N02) | three rows 2^(−P−1), a = P+1; b = log₂ 3 keeps all | dropped rows < \|R\|·2^(−P−b) ≤ 2^(−P); b = 0 violates \|R\| ≤ 2^b | yes, wording |
| 7.1 (C01) | H = {1}: rank-one (2^(pk(i−j)))_(i,j<N^k) as one letter | it is a word of k distinct N × N letters Z_l; k > 2^η breaks the size bound | imprecise |
| 7.2 sampled | rank Z_k ≤ N·2^(−(δ/ℓ−η)k\|H\|); log₂‖A‖ exponential in k against linear | ‖E‖ ≤ (N_𝒱 2^(−p))^(k\|H\|) < 1; r′ ≥ 1 else 1 ≤ ‖E‖^N; (R10) read in SpectralPointsOfPlacedTensors 6.4 | yes |
| 8.1 | soft₂(2,0) = 2·log₂ 3 ≈ 3.170; wrong variant 2·log₂ 5 ≈ 4.644 | β = (ln 2)/2 gives 2 ln 3/ln 2; mean bound from Σ2^(c_i/w) ≥ r·2^(mean/w) | yes |
| 8.2 sampled | e₀⊗e₀, e₀⊗e₁ not a block family; sum e₀⊗(e₀+e₁) simple | both use index 0 at a; ACT A1 p. 5 has summands in separate coordinate blocks at every point of S | yes |
| 8.4 sampled, headline, `isLocalPrice_cutPrice` | cut price local at cut width; entry size local only at width 0 | S meets both sides: row and column supports disjoint, ranks add, g·log₂ Σ rank_i; one side: rank ≤ 1, max; m = 0 and all-zero give ⊥ both sides | yes |
| 8.5 sampled | V₁ width function; E_ab(q) priced ‖a−b‖·log₂ q, homogeneous | V₁(point) = 0; ACT Theorem A.1 (1), p. 6: homogeneous of degree one under dilations | yes |
| 9.3(d) | unit square: V₁ = 2, d_Φ = ‖i−j‖/2, √2 > 1 | diagonals √2/2 + √2/2; sides 1/2 + 1/2; four-point condition of SpectralPointsOfPlacedTensors 9.2 fails | yes |
| 10.1 | (3,6) = (1)(3,0)((1,2),(0,1)); perturbation strict | padding rows force first r columns of L⁻¹ to vanish there; ε = 1/3: two divisors ≥ ε, one > ε, rank Z = 1 | yes |
| 10.2(a) headline, `IsLocalPrice.apply_ofMatrix` | \|·\|₃^0.7, diag(1,3), W = 1: ≈ 0.549 | 3^(−0.7) = 0.4635, log₂ 1.4635 = 0.549; r = 0 gives ⊥ = soft of empty family | yes |
| 11.1 sampled | s empty: arch(T) ≥ 0; a_v ≥ 0: Z_v = 0 works | H(0) = −∞; n = 0 always decomposes (E = 1, Z = 0), so the obstruction is "some n fails"; Lean `k • H` and β_v = n_v a_v match | yes |
| 11.2(b) headlines, `hasArchObstruction_ofMatrix`, `heightInequality_ofMatrix` | ((5,2),(2,1)): 3 − 2√2 = 0.172 < 1/4; I_r: arch = (1/2)log₂ r | (N−k)(αn − log₂ c₀) ≤ k·n·arch(B) fails as N/k_n = 2^(nγ/g); log₂\|m\|_v ≤ r·a_v(1 − k_n/N); g = 0 forces Z = 0 | yes |
| 11.3 | collinear S: V₁ = 1; adding (1/2,1/2): ≈ 1.207 | (1 + 2·0.7071)/2 = 1.207; sign average of ‖E″‖_w² equals ‖E‖_w² | yes |
| 12.1 headline, `exists_isSample_cutPrice` | diag(1,3), u = \|·\|₃, g = 1: P_u ≈ 0.415 ≤ 1; entry variant 2 > 0 | log₂(4/3) = 0.415; u(ι n) = normAbs(n)^e ≤ 1 so u nonarchimedean; cut price itself fails the scaling law for u | yes |
| 12.2 headline, `sum_div_add_arch_ge_of_isSample` | diag(1,15): ≈ 2.853; diag(1,3): ≈ 1.076 | −0.585 − 0.943/2 + 3.910 = 2.853; −0.585 + 1.661 = 1.076; (p−h)/e_v = n_v(P−H)/t_v | yes |
| 12.3 | T = 30: places 3, 5 lack close samples; 2 < 4.907 | −1.585, −2.322 < −1; p = 2 gives exactly −1 | yes |
| Scope, line 914 (C02) | Part II treats tree decompositions and point counts of adelic balls | Part II's filed target excludes both | no |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.4, 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes | yes | grouping, padding, flattenings |
| 3.4, 9.2 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | labels, wires, their flattening ranks |
| 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, products, powers |
| 4.1, 9.2 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | (b) moving a leg; (c) sums as restrictions of direct sums |
| 4.2, 9.3 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | price, sum constant, scale; Check: log₂ flattening rank is a price with sum constant 1 |
| 9.3 | SpectralPointsOfPlacedTensors 4.2, 5.1 | yes | yes | normalisation lemma; price systems, 0 at zero tensors |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.1, 6.2 | yes | yes | wire systems, UP; (R1), (R3), (R4) |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 | yes | yes | (R10): UP = d(a,b)·log₂ rank on two sites |
| 8.5, 9.3, 11.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | V₁ (written W there), monotone, segment and triangle values |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w as 2^w square terms, tables 0, ±1 |
| 9.3 | SpectralPointsOfPlacedTensors 9.2 | yes | yes | four-point criterion |
| 3.4, 4.1, 4.2, 8.4, 9.3 | AsymptoticSpectra 3.1, 3.2 | yes | yes | `restrictLE`, `tensorRank`; `flatRank`, monotone under restriction |
| 2.1 | GlobalNumberFields Layer 0 | yes | yes | normalised absolute values, product formula |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | density of K in the finite adeles |
| 2.2 | SubspaceTheorem 0.1, 0.2 | yes | yes | absolute values above a place; local extension formula |
| 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes | yes | `absoluteHeight2`, Euclidean at infinite places |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2, 4.4.14 | yes | yes | covering radius; 1/2 ≤ μ(L)·λ₁(L*) ≤ n |

Downstream use: 12.2 for matrices (headline "product-formula bounds", `sum_div_add_arch_ge_of_isSample`), 8 clauses: number field, places, n_v → Conventions, Tau Ceti `normAbs`; field A and ι → Mathlib; width function → 8.4; local price for the trivial absolute value → 8.4 (`IsLocalPrice`); samples → 12.1 (`IsSample`); nonzero integral matrix of rank r at two sites → `ofMatrix`, Mathlib `Matrix.rank`; arch → 2.1 (`arch`); the bound → 10.1, 10.2(a)(c), 8.1 mean bound, 3.2(c), GlobalNumberFields Layer 0.

Downstream use: 11.2(b), height inequality with bound (1/2)·log₂ r (`IsLocalPrice.heightInequality_ofMatrix`), 7 clauses: finite set of finite places, reals β_v → Mathlib `HeightOneSpectrum`; local price → 8.4; matrix at two sites → `ofMatrix`; cheaper Z_v for infinitely many n → 11.1 (`HeightInequality`); v-adic bound → `normAbs`; arch → 2.1; conclusion → 10.2(c), 3.2(c), Tau Ceti `Matrix.abv_det_le_prod_of_le`, Mathlib `Matrix.det_kronecker`.

Downstream use: 1.2, transference for subgroups that need not be discrete (`exists_mem_norm_sub_le_of_forall_dual`), 5 clauses: finite-dimensional real inner product space, n ≥ 1 → Mathlib; subgroup Γ → Mathlib `Submodule ℤ E`; dual → 1.1, Tau Ceti `ZLattice.dual`; tests within 1/8 of ℤ → Mathlib inner product; conclusion → Tau Ceti `ZLattice.covolume_dual`, Mathlib Blichfeldt and Minkowski, 1.1 projections.

- Source locators checked against the text: 19 (ATG 10, ACT 9), among them ATG Theorem 2.1 (ATG line 254, p. 6), Definition 5.1 and Lemma 5.2 (lines 577, 587, p. 12), the example after Theorem 6.1 (line 900, p. 19), display (16.4) and the remark after it (line 3929, p. 78), Lemma 16.3 and its proof (lines 3945–3985, pp. 78–79), the trace step (line 4044, p. 80); ACT A1 (lines 221–270, pp. 5–6), Theorem A.1 (1)–(3) (line 283, p. 6), diag(1, p^m) (line 336, p. 7), Lemma A.6 (line 588, p. 12). Page markers agree with the printed page numbers.
- Library declarations opened at the pins: all 88 library names of the README exist at the pinned Mathlib and Tau Ceti, and those the supplier contracts place in a file are in that file (the 31 other backticked names are declared in `Suggested.lean`, and two are names of GeometryOfNumbersAndQuadraticArithmetic 4.4); statements read for `ZLattice.dual` (TauCeti/Algebra/Module/ZLattice/Dual.lean), `GlobalNumberFields.normAbs` (…/Global/Places/Basic.lean), `Matrix.exists_smith_normal_form_of_preValuationRing` (…/SmithNormalForm/Basic.lean), `TauCeti.softMaximum` (…/Log/SoftMaximum.lean), `TauCeti.absoluteHeight2` (…/Height/Arakelov/Absolute.lean), `CoordTensor` (…/CoordTensor/Basic.lean).
- Cross-roadmap citations resolved: 22 section ids, SpectralPointsOfPlacedTensors (13) at the head of its open pull request, earlier in the merge order; the others on main. All found; no upward citation.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with ten `declaration uses 'sorry'` warnings and nothing else; no `set_option`, no sorried data. The elaborated types of the 31 declarations were compared with the README statements; the five dropped instance binders (`[Field K]` on `pad` and `ofMatrix`, `[DecidableEq X]` on `cutWidth`, `[NumberField K]` on `archNorm` and `HasArchObstruction`) are not used by those definitions.
- Padding probe: each of the ten theorems tried with `first | rfl | simp | infer_instance | trivial`; all ten fail.
- Duplication: no transference theorem for subgroups, adelic covering, P-closeness, `WithBot` soft maximum, flexible or local price in the pinned libraries or in any roadmap on main or open; `IsNonzero`, `pad` and `flatRank` restate supplier definitions in this roadmap's own namespace.
- Pull request text: title, summary block and prose agree with the head (a new roadmap, three files, nothing outside the folder, one earlier pull request in the merge order).
- Automatic checks: all passed at this head.

Overlap check: read SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields, GroupTheoreticMatrixMultiplication; shared objects: placed tensors, prices, wire systems, V₁, crossing tensor → SpectralPointsOfPlacedTensors (cited here); adelic Minkowski lemma with the strict bound → GlobalFields 4.2 (2.3 owns only the closed form); Banaszczyk transference for lattices → GeometryOfNumbersAndQuadraticArithmetic 4.4; nothing owned twice.

depcheck: 38 roadmaps, 136 edges, 0 problem(s)

Source independence: 11 passages compared with 3 sources (ATG, ACT, OAI26lib), none shared beyond phrases of at most six words that the mathematics forces; largest share ATG, 10 of 19 locator sentences; contents compared with ATG (Sections 2, 5, 6, 16 ↔ Layers 3, 4, 3.5, 1–2: other order, other scope) and ACT (A1, A3 ↔ Layers 8–10, 11; A2, A4–A10 have no layer): independent.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), whose proved matrix cases are Liouville's inequality with the product formula. Rests on the README and on ATG and ACT as read.

## Not verifiable

- OAI26lib folders Transcendence/Arith, Transcendence/Tensor/Robust, Transcendence/Tensor/Dual, Transcendence/Tensor/Diagonal and ABC/Cost: only Price/Defs.lean is in the sources cache. They are cited as context; no statement rests on them.
- Ban93, (2.2), p. 632; Weil1974, Chapter IV §2; Cassels1967, §§13–15: recorded as uncertified, not in the cache. Background only; no route depends on them.
- The design README of ArithmeticTensorPricesPartII: only its filed target and design reviews were read; C02 rests on the target.

Automatic checks set aside as false positives: the citation scan reported `IsLocalPrice.apply_ofMatrix`, `IsLocalPrice.hasArchObstruction_ofMatrix` and `IsLocalPrice.heightInequality_ofMatrix` as declared nowhere, though `Suggested.lean` declares all three; the signature scan reported five dropped instance binders, none of which the definitions use.

## Source issues

- none

## For the human reviewers

- Scope: the price theory of Layers 4–12 comes from two unrefereed OpenAI preprints dated December 11, 2026 (ATG, ACT) and a machine-written library; no refereed source states a headline of Layers 8–12, and geometric prices (8.5, 9.3(c)–(d)) are not known to exist.
- Licence: `IsFlexiblePrice` and `IsLocalPrice` follow the field list of OAI26lib's Price/Defs.lean (repository openai/math, lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean); field names `width_nonneg` and `width_singleton` are identical. No code is copied.
