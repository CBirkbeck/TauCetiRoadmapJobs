# Review of ArithmeticTensorPrices (pull request #6881 at 01c1609)

**Verdict:** accepted

**Summary.** Accepted: there are no findings. Every sampled target, every headline theorem and its Lean statement, and every Check they carry was recomputed and holds, and `Suggested.lean` elaborates against the pins with `sorry` as its only warning. There are two small corrections, none blocking: a Check in 7.1 whose counterexample needs a growing alphabet, and a scope sentence that hands two topics to ArithmeticTensorPricesPartII, which excludes them. There is one format note. Two questions are left to the human reviewers: the unrefereed sources of the price theory, and the parallel with the OpenAI formal library.

## C01 — The Check "The alphabet is fixed before k" in 7.1 (line 481) treats an N^k × N^k matrix as a single letter, but with H = {1} every letter has the format of V.

As written, a reader cannot match the example to the definition. With H = {1}, a letter z_λ is an N × N matrix and the k-th word is a product of k letters. The rank-one matrix (2^(pk(i−j)))_(i,j<N^k) is such a product only after factoring. Write i = Σ_l i_l·N^l; then the matrix is Z_0 ⊗ ⋯ ⊗ Z_(k−1), where Z_l = (2^(pk·N^l·(i−j)))_(i,j<N) is a rank-one matrix that changes with l. The counterexample therefore uses an alphabet of k letters. That breaks |Λ| ≤ 2^(η|H|) as soon as k > 2^η, as well as the requirement that the alphabet be fixed once for all k. The conclusion holds when both requirements are dropped: every letter has upper price 0, and the one word is (pk)-close to V^⊗k = I_(N^k), so δ ≤ cost(𝒱) is allowed. The example does not show what happens when only the second requirement is dropped.

The smallest change: take, for each k, the k rank-one letters Z_l, l < k, whose product is the matrix of 3.5(b), and say "if the alphabet could depend on k, with its size unbounded".

## C02 — The scope sentence (line 914) hands "tree decompositions" and "point counts of adelic balls" to ArithmeticTensorPricesPartII, but Part II's filed target lists both under its own "Not in this roadmap".

A reader who wants to know who builds these two topics is sent to a roadmap that disclaims them. The ArithmeticTensorPricesPartII target on the board lists "point counts of adelic balls" and "tree decompositions under the crossing rule" among the topics it excludes, and its design reviews do not take them up. The other items of the sentence are in Part II's scope; dual-test prices, for example, were added to its design. No target here uses either topic. The smallest change: move the two items from the Part II list to the next sentence, which begins "Also not treated, and owned by no roadmap".

## N01 — The mesh of the 1.5 Check (line 121) and of the Layer 1 Examples (line 126) is written (ℤ/17) × 3ℤ, which reads as the cyclic group of order 17. The subgroup (1/17)ℤ × 3ℤ of ℝ² is meant; its dual is the stated 17ℤ × (1/3)ℤ.

## Verified sound

| target | README / Lean side | computed | agrees |
|---|---|---|---|
| 1.2 headline, `exists_mem_norm_sub_le_of_forall_dual` | ℤⁿ, x = (1/2, …): hypothesis only for H < 1; distance √n/2 ≤ n²/H | induction step n³ + (n+1)² ≤ (n+1)³ ⇔ 0 ≤ 2n² + n; `ZLattice.dual` defined on every ℤ-submodule | yes |
| 1.5 (N01) | mesh "(ℤ/17) × 3ℤ", dual 17ℤ × (1/3)ℤ, sup-distance 1 > 1/2, f = (0, 1) | mesh is (1/17)ℤ × 3ℤ; distance from (0, 1) is 1; y = (0, 1/3), y·Y = 1/3 | yes, notation only |
| 2.4 sampled | ℚ(i), A = (1/(1+i)): 𝔟_A = (1+i), right side 2·1·(1/2) = 1 | \|1+i\|_v = 2^(−1/2), n_v = 1, N(1+i) = 2; ATG 16.2 p. 78 supports | yes |
| 2.5 headline, `exists_mem_closedBalls` | ℚ(i): dual vectors ≥ 2^(ρ∞); threshold ρ∞ ≥ 2 | √2·2^(1/2)·2^ρ·4^(−1/2) = 2^ρ; log₂(2·√4) = 2; covering radius ≤ r/r^(3/2) ≤ 1 | yes |
| 3.1 sampled | 1.5·2^(−P) not P-close to 0; 2^P + 2^(−P) is, with g = 1 | g = 0: error too big; g ≠ 0: error ≥ 2^P − 1.5·2^(−P) > 2^(−P) for P ≥ 1 | yes |
| 3.3(a) headline, `le_rank_of_add_add_eq_one` | Z = ((1, −1/2), (−2, 1)), ε₁ = 1/2: R ≥ 0.639 | Z + G + E = I₂, det Z = 0; (2 − 0.5·1.4427)/2 = 0.639 | yes |
| 3.4 sampled | E₁₂(2) ⊗ E₂₃(2): flattening ranks 2, 4, 2; ATG Thm 2.1 p. 6 | {2} cuts both wires: 4; others 2; ATG 2.1 is the p = 2 flattening form | yes |
| 4.2 sampled and headline, `flatRank_le_of_dyadicLE` | X ⪯₂ Y ⇒ flattening ranks ordered; ATG Lemma 5.2 p. 12 | det M ≡ 1 mod 2; 1 ≤ 2^(C″nk′)(r2^(−c))^(n(N−k′)) fails as N/k′ → ∞ | yes |
| 5.1 sampled | clause D = 1 holds with C = 1 via 2^w terms of load w | SpectralPoints 9.1 terms: tables in {0, ±1}, e = 0, so height 1 | yes |
| 5.2 sampled | (w, A) = (1, 1): tables ≤ 8, e = −3, height 3 | m = 1, R = 3, entries ≤ 2³, e = −mR = −3, C = A(4^w − 1) = 3 | yes |
| 6.1 sampled | square of table (1, −1/2), a = 1: entries 1, −1/2, −1/2, 1/4; total 1/4 | row sum 1/2 ≤ 2^(−1); a = 2, d = 0, −1, −1, −2; (1/2)² = 1/4 | yes |
| 7.1 sampled (C01) | H = {1}: rank-one (2^(pk(i−j)))_(i,j<N^k), upper price 0, (pk)-close to V^⊗k | true, but it is a word of k distinct N × N letters; k > 2^η breaks the size bound | imprecise |
| 7.3 sampled | trivial table meets the criterion exactly when δ ≤ 0 | c = \|H\|·cost: c ≤ (cost − δ)\|H\| ⇔ δ ≤ 0; \|R\|·\|C\| = 1 | yes |
| 8.2 sampled | e₀⊗e₀, e₀⊗e₁ not a block family; sum is simple | both use index 0 at a; e₀ ⊗ (e₀ + e₁) has rank 1; ACT A1 p. 5 | yes |
| 8.4 sampled and headline, `isLocalPrice_cutPrice` | g·log₂ flattening rank is local at the cut width; entry size local only at width 0 | disjoint row and column supports: ranks add; Δ_S(q) forces W(S)·log₂ q = 0 | yes |
| 8.5 sampled | V₁ a width function; E_ab(q) priced ‖a − b‖·log₂ q, scaled by dilation | V₁(point) = 0, V₁({a, b}) = ‖a − b‖; ACT A.1 (1) p. 6 | yes |
| 9.2 sampled | cut price across {a} on {a, b, c}: d(a,b) = d(a,c) = g, d(b,c) = 0 | {b, c} misses {a}: width 0; triangle inequality holds; ACT A.1 (1)–(2), p. 7 | yes |
| 10.2(a) headline, `IsLocalPrice.apply_ofMatrix` | \|·\|₃^0.7, diag(1, 3), W = 1: log₂(1 + 3^(−0.7)) ≈ 0.549 | 3^(−0.7) = 0.4634; log₂ 1.4634 = 0.549; factorisation hypothesis matches 10.1 | yes |
| 11.2(b) headline, `hasArchObstruction_ofMatrix` | ((5, 2), (2, 1)): saving log₂(2^n/(2^n − 1)) → 0 | det 1; σ = 3 ± 2√2 = 5.828, 0.172 < 1/4; step 3 fails for large n | yes |
| 11.2(b) headline, `heightInequality_ofMatrix` | bound (1/2)·log₂ r; I_r attains it with s empty | arch(I_r) = log₂ √r; ‖B‖ ≥ √r·\|m\|^(1/r) gives step 5 | yes |
| 11.3 sampled | collinear S: V₁ = 1; adding (1/2, 1/2) gives ≈ 1.207 | half perimeter (1 + 2·0.7071)/2 = 1.207; sign average equals r₁ + r₂ | yes |
| 12.1 headline, `exists_isSample_cutPrice` | diag(1, 3), u = \|·\|₃, g = 1: P_u ≈ 0.415 ≤ H = 1 | log₂(4/3) = 0.415; entry variant on ((1,1),(1,1)) gives 2 > 0 | yes |
| 12.2 headline, `sum_div_add_arch_ge_of_isSample` | diag(1, 15), s = {3, 5}, t = (1, 2): ≈ 2.853; diag(1, 3): ≈ 1.076 | −0.585 − 0.943/2 + log₂ √226 = 2.853; −0.585 + 1.661 = 1.076 | yes |
| 12.3 sampled | T = 30: places 3, 5 lack close samples; 2 < log₂ 30 ≈ 4.907 | log₂\|30\|₃ = −1.585, \|30\|₅: −2.322, p = 2: −1 (close) | yes |
| Scope, line 914 (C02) | Part II treats tree decompositions and point counts of adelic balls | Part II's filed target excludes both; dual-test prices are in its design | no |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GlobalNumberFields Layer 0; DiophantineApproximationAndTranscendence 2.5 | yes | yes | product formula; `normAbs`, `absoluteHeight2` |
| 2.2 | SubspaceTheorem 0.1, 0.2 | yes | yes | lying over; local extension formula |
| 2.5 | GlobalNumberFields Layer 6; GeometryOfNumbersAndQuadraticArithmetic 4.4.2, 4.4.14 | yes | yes | density in finite adeles; μ(L)·λ₁(L*) ≤ n |
| 3.4 | SpectralPointsOfPlacedTensors 1.2; AsymptoticSpectra 3.2 | yes | yes | flattening ranks of labels; `flatRank` |
| 4.1 | SpectralPointsOfPlacedTensors 1.4; AsymptoticSpectra 3.1 | yes | yes | 1.4(c), sums as restrictions of direct sums |
| 4.2 | SpectralPointsOfPlacedTensors 4.1 and its Check; AsymptoticSpectra 3.1, 3.2 | yes | yes | log₂ flattening rank is a price; monotone under restriction |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | crossing tensor and its 2^w square terms |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.1, 6.2 (R1, R3, R4) | yes | yes | wire systems; upper-price rules |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 (R10) | yes | yes | upper price ℓ·log₂ rank on two sites |
| 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors |
| 8.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank` |
| 8.5, 11.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | V₁, monotone; triangle value |
| 9.2 | SpectralPointsOfPlacedTensors 1.2, 1.4(b) | yes | yes | labels and wires; moving a leg |
| 9.3 | SpectralPointsOfPlacedTensors 4.1, 4.2, 5.1, 8.1, 9.2; AsymptoticSpectra 3.1 | yes | yes | prices, normalisation lemma, price systems, four-point criterion; `tensorRank` |
| 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes | yes | flattening across a set of sites |

Downstream use: 12.2 for matrices (headline "product-formula bounds", `sum_div_add_arch_ge_of_isSample`), 8 clauses: number field, places and n_v → Conventions, Tau Ceti `GlobalNumberFields.Place`, `normAbs`; field A and ι → Mathlib; width function W → 8.4; local price for the trivial absolute value → 8.4 (`IsLocalPrice`); samples at (ι, t_v, v) → 12.1 (`IsSample`); nonzero integral matrix of rank r at two sites → `ofMatrix`, Mathlib `Matrix.rank`, `IsIntegral`; arch → 2.1 (`arch`); the bound → 10.1, 10.2(a)(c), 8.1 mean bound, 3.2(c), GlobalNumberFields Layer 0.

Downstream use: 11.2(b), height inequality with bound (1/2)·log₂ r (`IsLocalPrice.heightInequality_ofMatrix`), 7 clauses: finite set of places and reals β_v → Mathlib `HeightOneSpectrum`; local price H → 8.4; matrix at two sites → `ofMatrix`; cheaper Z_v for infinitely many n → 11.1 (`HeightInequality`, `npowRec`); v-adic error bound → `normAbs` (DiophantineApproximationAndTranscendence 2.5); arch → 2.1; conclusion → 10.2(c), 3.2(b)(c), Tau Ceti `Matrix.abv_det_le_prod_of_le`, Mathlib `Matrix.det_kronecker`.

Downstream use: 1.2, transference for subgroups that need not be discrete (consumer GeometryOfNumbersAndQuadraticArithmetic 4.4, `exists_mem_norm_sub_le_of_forall_dual`), 5 clauses: finite-dimensional real inner product space, n ≥ 1 → Mathlib; subgroup Γ → Mathlib `Submodule ℤ E`; dual Γ* → 1.1, Tau Ceti `ZLattice.dual`; tests within 1/8 of ℤ for ‖y‖ ≤ H → Mathlib inner product; conclusion → Tau Ceti `ZLattice.covolume_dual`, Mathlib Blichfeldt and Minkowski, 1.1 projections.

- Source locators checked against the text: every ATG and ACT locator, 16 in all. ATG: Theorem 2.1 (p. 6); Definition 5.1 and Lemma 5.2 (p. 12); the example after Theorem 6.1 (p. 19); Section 16 with 16.2, 16.3 and Lemma 16.3 (pp. 75–85). ACT: Section A1 (pp. 5–6); Theorem A.1 (1)–(3) and the paragraphs on pp. 6–7; Lemma A.6 (p. 12). Each supports the statement as written.
- Library declarations opened at the pins: every Tau Ceti declaration in the supplier contracts, about 40, all present. Examples: `ZLattice.dual` (TauCeti/Algebra/Module/ZLattice/Dual.lean:120), `ZLattice.covolume_dual` (…/ZLattice/Covolume.lean:299), `GlobalNumberFields.normAbs` (…/Global/Places/Basic.lean:259), `Matrix.exists_smith_normal_form_of_preValuationRing` (…/SmithNormalForm/Basic.lean:124), `ValuationSubring.exists_eq_mul_diagonal_mul` (…/ValuationPair.lean:199), `Matrix.abv_det_le_prod_of_le` (…/Matrix/AbsoluteValue.lean:119), `TauCeti.softMaximum` (…/Log/SoftMaximum.lean:51).
- Cross-roadmap citations resolved: 24 section ids. SpectralPointsOfPlacedTensors (13), read at the head of its open pull request #6836, which comes earlier in the merge order. AsymptoticSpectra (2), GlobalNumberFields (2), SubspaceTheorem (2), DiophantineApproximationAndTranscendence (1), GeometryOfNumbersAndQuadraticArithmetic (2) and GlobalFields (2, for comparison), all on main. All 24 found.
- Elaboration: `Suggested.lean` elaborates against the pins (exit 0). Its only output is the ten `declaration uses 'sorry'` warnings, one per theorem. It has no `set_option` and no sorried data.
- Padding probe: each of the ten theorems was tried with `first | rfl | simp | infer_instance | trivial` on a copy of the file, and all ten fail. No statement restates a definition or mirrors a Check.
- Pull request text: the title, the summary block and the prose agree with the head. It adds a new roadmap (3 files, 1404 insertions, all in the folder), and its merge order (#6836 first) matches the suppliers.
- Automatic checks: the gate passed, and the overlap scan found no roadmap that owns this roadmap's objects. The library-match scan found no real match.

Overlap check: read SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields and GroupTheoreticMatrixMultiplication, plus GeometryOfNumbersAndQuadraticArithmetic 4.4 and DiophantineApproximationAndTranscendence 0.4. Shared objects:
- placed tensors, prices, wire systems, V₁ and the crossing tensor: owned by SpectralPointsOfPlacedTensors and cited here;
- the adelic Minkowski lemma with the strict bound: owned by GlobalFields 4.2; 2.3 owns only the closed form and says so;
- Banaszczyk transference for lattices: owned by GeometryOfNumbersAndQuadraticArithmetic 4.4;
- qualitative Kronecker approximation: owned by DiophantineApproximationAndTranscendence 0.4.

The flattening bound of BilinearComplexityAndBorderRank 2.2 and the cut ranks of LowRankRandomizedAndTensorApproximation 6.1 are different objects. Nothing is owned twice.

depcheck: 38 roadmaps, 136 edges, 0 problem(s)

Source independence: README passages were compared with ATG (Theorem 2.1 and its proof, Lemma 5.2 and its proof, 16.2, Lemma 16.3) and with ACT (A1, Theorem A.1 and the paragraphs on pp. 6–7). The statements and routes are in the author's own words. A scan for shared runs of eight words finds only the bibliographic titles. The layers follow the dependencies (number-field tools first, then two-error ranks, then prices), not the chapter order of ATG or ACT. `Suggested.lean` shares one generic six-word run with OAI26lib's Price/Defs.lean.

Research link: Layers 1–2 and 10.1 are classical geometry of numbers and algebra: transference in the style of Banaszczyk, the adelic Minkowski lemma and strong approximation with explicit radii, and elementary divisors over valuation rings. Layer 3 is a rank-rigidity estimate under an archimedean and a p-adic error, from ATG Theorem 2.1. Layers 4–12 formalise the tensor prices of ATG and ACT, December 2026 preprints. Their proved matrix and diagonal cases (10.2, 11.2, 12.2) amount to Liouville's inequality for a minor combined with the product formula.

## Not verifiable

- OAI26lib, folders Transcendence/Arith, Transcendence/Tensor/Robust, Transcendence/Tensor/Dual, Transcendence/Tensor/Diagonal and ABC/Cost: not fetched, only Price/Defs.lean was. They are cited as context only, and no statement rests on them.
- Ban93 (2.2), p. 632; Weil1974, Chapter IV §2; Cassels1967, §§13–15: not in the sources cache. They are cited as background only, and no route depends on them.
- The design README of ArithmeticTensorPricesPartII: only its filed target and its design reviews were available. C02 rests on the filed target.

Automatic checks set aside as false positives:
- The citation scan reported three Lean names as declared nowhere: `IsLocalPrice.apply_ofMatrix`, `IsLocalPrice.hasArchObstruction_ofMatrix` and `IsLocalPrice.heightInequality_ofMatrix`. `Suggested.lean` declares all three in dot notation.
- Five signature leads reported dropped instance binders, on `pad`, `IsBlockFamily`, `ofMatrix`, `archNorm` and `HasArchObstruction`. The clean elaboration shows that none of these binders is needed.

## Source issues

- none

## For the human reviewers

- Scope: the price theory of Layers 4–12 comes from two unrefereed OpenAI preprints of December 2026 (ATG, ACT) and from a machine-written library. This covers ⪯₂, block discounts, flexible, local and geometric prices, samples and the arithmetic predicates. No refereed source states a headline of Layers 8–12. The existence of geometric prices (ACT Theorem A.1) is unproved, so 8.5 and 9.3(c)–(d) may be vacuous; the README says so. Whether Tau Ceti should carry this subject is a human decision.
- Licence and coordination: `IsFlexiblePrice` and `IsLocalPrice` follow the field list and order of OAI26lib's Price/Defs.lean (repository openai/math, file lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean, Apache-2.0). Two field names, `width_nonneg` and `width_singleton`, are identical. No code is copied, and the README credits the library as context. The repository README asks contributors to coordinate with the authors of existing formal work; whether that applies here is for a human to decide.
