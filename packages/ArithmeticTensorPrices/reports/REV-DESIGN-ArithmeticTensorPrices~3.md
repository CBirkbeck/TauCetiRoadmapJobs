<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36445#issuecomment-7786243290 -->
Review (claude) of 93f158e

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources, none shared beyond five consecutive words (the standard phrase "by multilinearity in the rows" in 3.2(a)); largest share ATG and ACT, 12 each of the 27 locators into texts (OAI26lib is named 21 times, by folder only); contents compared with ATG and ACT: independent. The five folders of OAI26lib other than its Price folder could not be read.

**Research link:** Layers 3–4 restate and extend the two-error rank bound and dyadic comparison of the preprint ATG (OpenAI, 2026, Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 prove unconditional cases of the product inequality claimed in the preprint ACT (OpenAI, 2026, Theorem A.1); Layers 1–2 use Banaszczyk-type transference. Rests on the README and on ATG and ACT as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding of round 2 is repaired: 10.1 now cites the pinned Tau Ceti Smith normal form with its divisibility chain and the characterisation of invariant factors by minors, and keeps as its own only the passage to rectangular matrices over the field, the reading in absolute values and the perturbation clause; I recomputed the new routes. The two small corrections and the format note of round 2 are applied, and the integer-floor repair was carried to the two other places with the same pattern. There are two small corrections, both on 10.1, and no format note; none blocks.

## C01 — 10.1 no longer says that the library diagonalises a square matrix over the field K, without an ordering

A reader of 10.1 and of the Scope list ("the passage from square matrices over the valuation ring to rectangular matrices over the field") concludes that the pinned library has nothing for matrices with entries in K. It has the unordered square case: `ValuationSubring.exists_eq_mul_diagonal_mul` (`TauCeti/LinearAlgebra/Matrix/SmithNormalForm/ValuationPair.lean`) gives, for a valuation subring O of a field F and a square matrix y over F, `y = k * diagonal d * k'` with `k, k' : GL n O`, and its docstring says that no divisibility chain is asserted. The route of 10.1 through scaling and the chain theorem is correct and gives more (the ordering), so nothing in the statement changes.

Smallest change: one clause after the sentence on the square case in 10.1, saying that the library also has the unordered factorisation of a square matrix over K (that declaration, that file), which is not used because it gives no ordering. On diag(3, 1) with |·|₃ that theorem may return d = (3, 1), where 10.1 needs (1, 3).

## C02 — The library also has the least valuation of a k × k minor for an additive valuation, which route 3 of 10.1 proves again in absolute values

10.1 says that "the reading of these divisibilities as absolute values" is proved here. In the same file as the two divisibilities cited, `Matrix.exists_valuation_det_submatrix_eq_prefixSum_of_mul_mul_eq_diagonal` and `Matrix.prefixSum_le_valuation_det_submatrix_of_mul_mul_eq_diagonal` (`TauCeti/LinearAlgebra/Matrix/InvariantFactor.lean`) say that, for an `AddValuation` that is nonnegative on the ring and a Smith normal form with unit determinants and a chain, the least valuation of a k × k minor is `v s₀ + ⋯ + v sₖ₋₁`. That is the first bullet of 10.1 for an integral square matrix, on another carrier (an additive valuation with values in an ordered monoid, where 10.1 has a real absolute value on K restricted to O_v). Route 3, from the two divisibilities and `TauCeti.PreValuationRing.exists_forall_dvd`, is two lines and correct, so this is no duplicate statement; an implementer should still know that the valuation form exists.

Smallest change: name the two declarations in 10.1 as the additive-valuation form of the first bullet, and say in a clause why route 3 goes through the divisibilities (the absolute value of 10.1 is not an `AddValuation`). On diag(1, 3) both readings give, for k = 2, the valuation 0 + 1 and the absolute value 1·(1/3).

## Repairs of round 2, finding by finding

- **F01 (elementary divisors: the library's ordering and minors presented as proved here): repaired.** 10.1 now reads "For a square N × N matrix A with entries in O_v the library has the ordered factorisation and the minors, and they are cited … Tau Ceti `Matrix.exists_smith_normal_form_of_preValuationRing` gives L·A·Q = diag(s₁, …, s_N) with det L and det Q units of O_v and s_i ∣ s_j for i ≤ j … Proved here, with no published source cited: the passage to an m × n matrix with entries in K, by scaling with a nonzero element of K and padding to a square; the reading of these divisibilities as absolute values; and the perturbation clause." The Scope list has "the passage from square matrices over the valuation ring to rectangular matrices over the field, the reading of the characterisation by minors in absolute values, and the perturbation clause", and "Stated elsewhere" and "From Tau Ceti" name the chain and the minors. The first bullet is now stated for every 1 ≤ k ≤ r, which is the library's generality; the plan file follows. I opened the four declarations at the pin and recomputed routes 1–3 (table).
- **C01 (manifest note of Cassels1967): repaired.** The note ends "2.3 rests on the Minkowski bound for ideals in Mathlib."
- **C02 (11.2 step 3, a real number where 3.2(b) takes an integer): repaired.** Step 3 reads "Let k = ⌊k_n⌋, an integer with rank Z′ ≤ k ≤ N … so (N − k)·(αn − log₂ c₀) ≤ k·n·arch(B). For k ≥ 1 and αn ≥ log₂ c₀ this gives (N/k_n − 1)·(αn − log₂ c₀) ≤ (N/k − 1)·(αn − log₂ c₀) ≤ n·arch(B), since k ≤ k_n; for k = 0 it gives 0 ≤ log₂ c₀ − αn." The averaging now comes before the passage to k_n, so the place with small ‖B‖_w does no harm. The same pattern is repaired in 4.2 step 5 (k′ = ⌊k⌋) and 7.2 step 4 (r′ = ⌊r⌋); both recomputed. I looked for the pattern in the rest: 11.2 step 4 uses k_n only to count rows and as an exponent bound in the right direction (a_v < 0), 5.3 and 6.2 use floors or allow a real b by their statements; no other instance.
- **N01 (route (a) of 3.2 close to the source's two sentences): repaired.** The route is now a sum over the sets J of row indices; set beside ATG lines 275–278 it shares only the standard phrase "by multilinearity in the rows" (five words), which the step forces.

## Supplier citations of the changed sections

SpectralPointsOfPlacedTensors is an accepted package on the board (not yet on main); I read its sections at that text. AsymptoticSpectra is on main. 10.1, 3.2 and 11.2 cite no other roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | SpectralPointsOfPlacedTensors 4.1 and its Check | yes | yes | "For a nonempty proper A ⊂ J, log₂ of the flattening rank across A is a price with sum constant 1" |
| 4.2 | AsymptoticSpectra 3.1, 3.2 | yes | yes | `restrictLE`, `tensorRank` in 3.1; `flatRank`, `flatRank_mem_asymptoticSpectrum` in 3.2 |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 (R10) | yes | yes | "If the legs of T lie at a and b, then UP(T) = d(a, b)·log₂ rank(T)" |
| 9.1, 8.2–8.4 (sampled) | SpectralPointsOfPlacedTensors 1.3; AsymptoticSpectra 3.2 | yes | yes | placed tensors and ordinary sums; `flatRank` |
| 12.2, 12.3 (sampled, through 12.1) | SpectralPointsOfPlacedTensors 1.1 | yes | yes | grouping along maps of party types, flattenings |
| 2.2 (sampled) | SubspaceTheorem 0.1, 0.2 | yes | yes | `AbsoluteValue.LiesOver`; the extension formula `finprod_normalizedAbsValue_inl_algebraMap` named there |
| 3.4 (sampled) | SpectralPointsOfPlacedTensors 1.2; AsymptoticSpectra 3.2 | yes | yes | labels and wires; `flatRank` |
| 4.1 (sampled) | SpectralPointsOfPlacedTensors 1.4(c); AsymptoticSpectra 3.1 | yes | yes | "an ordinary sum T₁ + ⋯ + T_m of tensors of one format is a restriction of T₁ ⊕ ⋯ ⊕ T_m" |
| 7.3 (sampled, through 6.1 and 7.1) | SpectralPointsOfPlacedTensors 6.1, 6.2 (R1), (R3) | yes | yes | UP of a product at most the sum |

The other supplier sections (GlobalNumberFields Layers 0 and 6, DiophantineApproximationAndTranscendence 2.5, GeometryOfNumbersAndQuadraticArithmetic 4.4.2 and 4.4.14, SpectralPointsOfPlacedTensors 4.2, 5.1, 8.1, 9.1, 9.2) were found again at their places with the statements round 2 quoted.

Dependency check (no UPWARD and no CYCLE line):

    candidate: ArithmeticTensorPrices is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

## Adversarial table

Rows cover the passages the repair changed or added, the fifteen sampled targets and the headline statements. For untouched text outside the sample I rely on the rows of round 2 that carry values (2.3–2.5, 3.2–3.3, 5.1, 5.3, 6.1, 8.1, 9.2, 9.3, 10.2, 12.1).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 10.1 route 1 (scale, pad, chain) | (3, 6) with \|·\|₃; s = (3, 9, 0); M = 0 | c = 1/3, M̃ = ((1, 2), (0, 0)), s = (1, 0), d₁ = 3, v(d₁) = 1/3; chain 3 ∣ 9 ∣ 0 gives 1/3 ≥ 1/9 ≥ 0 with the zero last (0 ∣ x forces x = 0); r = 0, D = 0 | holds | none |
| 10.1 route 2 (rectangular) | same M̃ = I·diag(1, 0)·((1, 2), (0, 1)) | rows i > m of L⁻¹·diag(s) vanish, O_v a domain, so (L⁻¹)_ij = 0 for j ≤ r; top block (1) completes to U = (1); U·D·V = (3, 0)·((1, 2), (0, 1)) = (3, 6) | holds | none |
| 10.1 first bullet, every k ≤ r (route 3) | diag(1, 3); ((0, 1), (1, 0)); ((1, 1), (1, 1)) | k = 1: 1; k = 2: 1/3 = \|det\|₃; off-diagonal entry 1, principal 1 × 1 minors 0; r = 1 so k = 2 is not asked (the minor is 0) | holds; the library's lemmas take arbitrary row and column maps `Fin k → Fin n` | C01, C02 |
| 10.1 perturbation | diag(1, 3) vs diag(1, 0) at ε = 1/2 and 1/3 | one divisor > 1/2, rank Z = 1; at 1/3 exactly one is > ε | holds | none |
| 11.2 step 3 | k_n = 1.9, N = 4, αn − log₂ c₀ = 2; k = 0; g = 0 | (4/1.9 − 1)·2 = 2.21 ≤ (4 − 1)·2 = 6 ≤ n·arch(B); k = 0: 0 ≤ log₂ c₀ − αn, false for large n; g = 0 gives k_n = 0 | holds | none |
| 11.2 step 4 (same pattern) | j rows from Z′_v, a_v < 0 | j ≤ ⌊k_n⌋, 2^(n·a_v(N − j)) ≤ 2^(n·a_v(N − k_n)) | holds as written | none |
| 4.2 step 5 (headline) | r = 2, s = 1, c = 2, ε = 1/2, n = 1; k′ = 0 | k = 1.414, k′ = 1, N/k′ = 2 ≥ 1.414; k′ = 0 would give 1 ≤ (2·2^(−2))² = 1/4 | holds; ATG Lemma 5.2, last clause (pp. 12–13) | none |
| 7.2 step 4 | N_𝒱 = 2, ℓ = 1, δ = 1/2, η = 1/4, p = 2, k\|H\| = 2 | N = 4, r = 2.83, r′ = 2, ‖E‖ ≤ 1/4; (4 − 2)/2 = 1 ≥ 0.414; r′ = 0 gives \|det A\| ≤ ‖E‖^N < 1 | holds | none |
| 3.2(a) reworded | p = 2, b = q = 1, s = 2, R = 1, the Check's Z₀, G₀ | J = ∅: 0; {1}: det((1, −1/2), (2, 0)) = 1; {2}: 0; {1, 2}: det Z₀ = 0; sum 1 = det(Z₀ + G₀) ∈ 2⁰·ℤ | holds | none |
| 1.2 transference (headline, sampled) | induction n → n + 1; Γ = ℤ, x = 1/2, H = 1/2 and threshold 1/2 at H = 4 | n³ + 1/(64(n + 1)), n³ + (n + 1)², n³ + 1/(16(n + 1)) ≤ (n + 1)³; weights (1 − t₀, t₀) return y; \|1/2 − 0\| ≤ 2; with threshold 1/2 a point of ℤ within 1/4 of 1/2 would be needed | holds | none |
| 1.3 sup-norm and ellipsoid (sampled) | (a) ι = {1, 2}, Γ = ℤ², x = (1/2, 0); (b) A = id; general A | test (1, 0) gives 1/2, so H < 1 and 1/2 ≤ 4/H; B⁻¹A is the orthogonal projection onto (ker A)^⊥, so ‖f ∘ A‖ = ‖v‖ and u = B⁻¹x − z′ has A(u) = x − z, ‖u‖ ≤ m²/H | holds | none |
| 2.2 independence of the field (sampled) | x = 5 and x = 2, ℚ(i)/ℚ | 2·(1/2)·(−log₂ 5) = −log₂ 5; 1·(−1) = −1 | holds; ATG Section 16.2 (p. 78) has the weights d_v with K varying | none |
| 3.3(a) ranks under two errors (headline) | N = 2, p = 2, q = b = 1, ε₁ = 1/2 | (2 − 0.7213)/2 = 0.639, so R ≥ 1, attained | holds | none |
| 3.4 flattenings (sampled) | E₁₂(2) ⊗ E₂₃(2); one wire | ranks 2, 4, 2; aa′ blocks share ε²·aa′N, one has ≤ ε²N | holds; ATG Theorem 2.1 (p. 6) with p = 2 | none |
| 4.1 comparison ⪯₂ (sampled) | I_N against (2^(cn(i−j))); powers of dyadic matrices | multiples of 2^(cn) below the diagonal, ≤ 2^(−cn) above; heights ≤ hn | holds; ATG Definition 5.1 (p. 12): every ε, every c, large n, 2^(εn) copies, heights O(n) | none |
| 5.2 unbounded heights, doubled load (sampled) | (w, A) = (1, 1); w = 2; w = 1 | (a) m = 1, R = 3, tables ≤ 8, e = −3, height 3; value 2^(m(ρ₁₂ − ρ₃₄)) is 1, a multiple of 2^m, or ≤ 2^(−m); (b) bonds 1–2: 2⌈w/2⌉, 3–4: 2⌊w/2⌋, 2–3 and 4–1: w; cut 12\|34 carries 4 bits, rank ≤ 16 = 4²; w = 1: widths (2, 1), load 3, two pinned bits | holds | none |
| 6.2 trimming (sampled) | three rows 2^(−P−1), a = P + 1, d = −P − 1 | dropped rows < \|R\|·2^(−P−b) ≤ 2^(−P); dropped columns have d ≥ P + 1; total 1.5·2^(−P) is not P-close to 0 for P ≥ 1; with b = log₂ 3 all rows kept | holds | none |
| 7.3 table criterion (sampled) | trivial table; kept words | c = \|H\|·cost: holds iff δ ≤ 0; price ≤ k[c + (α(p + η) + βp)\|H\|] | holds | none |
| 8.2 block families (sampled) | a site of S without legs; D_S(c); e₀ ⊗ e₀, e₀ ⊗ e₁ | empty tuple shared, so at most one nonzero member; diagonal terms disjoint at every site; index 0 shared at a | determines the object; ACT Section A1 (p. 5) | none |
| 8.3 flexible prices (sampled) | entry size; c = 0; usual \|·\| on ℚ; trivial v | max multiplies under ⊗; log₂ v(0) = −∞ = F(0); (1, 1) ↦ 2 raises 0 to 1; O_v = K | holds; ACT Theorem A.1 (1)–(2) (p. 6) | none |
| 8.4 local and cut prices (sampled) | cut price, S across A, S on one side, g = 0; entry size on Δ_S(q); nontrivial v | ranks add, Σ 2^(F_i/g) = rank; ranks ≤ 1, maximum; g = 0: F = 0 on nonzero, soft₀; W(S)·log₂ q = 0 forces W(S) = 0; F(cT) = F(T) ≠ log₂ v(c) + F(T) | holds; ACT pp. 5–6 | none |
| 9.1 simple tensors (sampled) | (3, 1) ⊗ (1/9), \|·\|₃; F(1); e₀ ⊗ (e₀ + e₁) | 0 + log₂ 9 = 3.170; F(1) = 2F(1) finite, so 0; value 0, while I₂ has W({a, b}) | holds; ACT Theorem A.1 (2) (p. 6) and p. 7 | none |
| 10.2(a) forced values (headline) | diag(1, 3), \|·\|₃^0.7, W = 1; W = 0 | log₂(1 + 3^(−0.7)) = 0.549; log₂ v(d₁) | holds | none |
| 2.5 adelic covering (headline) | ℚ; ℚ(i) | threshold 0, interval of half-length m; √2·√2·2^ρ/2 = 2^ρ, threshold log₂(2·2) = 2 | holds; ATG Lemma 16.3 (p. 78) | none |
| 12.2 lower bound (headline, sampled) | diag(1, 3), t = 1, s = {3}; I_r; (1, …, 1) at one site | log₂(2/3) + log₂ √10 = −0.585 + 1.661 = 1.076 ≥ 0.5; 0 + (t/2)·log₂ r; (t/2)·log₂ q with equality | holds | none |
| 12.3 places without a close sample (sampled) | T = 30, t = ε = 1; arch(T) = 0 | −1, −1.585, −2.322, sum −4.907 = −log₂ 30; two places (3, 5) < 4.907; at 2 exactly −1, close; N < 0 impossible, none | holds | none |

## Duplication audit

By object, at the pins and in the roadmaps on main and open. The Smith normal form with its chain and the two invariant-factor divisibilities are now cited. Two further declarations of the same library files touch 10.1 and are not named (C01, C02); neither states what 10.1 states: one has no ordering, the other is for an additive valuation on an integral square matrix. `ValuationSubring.exists_mul_diagonal_mul` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Cartan/ValuationSubring.lean`) is the same unordered square factorisation. The perturbation clause was not found (searched the Smith-normal-form files, the invariant-factor file and the Cartan files). No roadmap states flexible, local, cut or geometric prices, block discounts, the two-error crossing rule or the archimedean obstruction (searched on main and at the open heads; no hit). Transference elsewhere is Banaszczyk's for full lattices (GeometryOfNumbersAndQuadraticArithmetic 4.4.13–4.4.14, cited, and its use in ThetaChainsAndFrobeniusPrimeSums 9.1) and mass transference in ProbabilisticAndMetricNumberTheory, a different notion. The adelic covering of AdelicAlgebraicGroups is a covering of adelic groups by fundamental sets, not 2.5.

Overlap check: read BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields, GroupTheoreticMatrixMultiplication, AsymptoticSpectra; flattening ranks and tensor rank: AsymptoticSpectra (cited); the Eckart–Young theorem: the pinned Tau Ceti (cited); the adelic Minkowski lemma with an unspecified constant and strong approximation: GlobalFields and GlobalNumberFields (2.3 and 2.5 are the explicit number-field forms, this roadmap's); nothing else shared.

## Copyright, licences and scope

Wording: the locators of the sample (ATG Theorem 2.1 with its proof, Definition 5.1, Lemma 5.2, Section 16.2 with display (16.4), Lemma 16.3 and the start of its proof; ACT Section A1 pp. 5–6, Theorem A.1 (1)–(3), the paragraphs after it on p. 7; the fetched file of OAI26lib) and five further passages (the routes of 3.2(a), 4.2, 2.5, the definition of 8.2 and the new text of 10.1) were set beside the sources. The roadmap's sentences are its own; the route of 3.2(a) no longer follows the source's. Arrangement: ATG has its rank bound in Section 2, the comparison in Section 5, its example in Section 6 and the number-field material in Section 16; the layers citing them are 3, 4, 3.5 and 1–2, and Layers 8–12 all draw on Section A1 of ACT, so no run of layers follows a source's contents. No table, figure or list is taken over.

Source independence: 16 passages compared with 3 sources, none shared beyond five consecutive words (the standard phrase "by multilinearity in the rows" in 3.2(a)); largest share ATG and ACT, 12 each of the 27 locators into texts (OAI26lib is named 21 times, by folder only); contents compared with ATG and ACT: independent. The five folders of OAI26lib other than its Price folder could not be read.

Research link: Layers 3–4 restate and extend the two-error rank bound and dyadic comparison of the preprint ATG (OpenAI, 2026, Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 prove unconditional cases of the product inequality claimed in the preprint ACT (OpenAI, 2026, Theorem A.1); Layers 1–2 use Banaszczyk-type transference. Rests on the README and on ATG and ACT as read.

## Verified sound

- Repairs: 1 of 1 finding, 2 of 2 small corrections and 1 of 1 format note of round 2 repaired. The 15 sampled targets and the 6 headline statements recomputed (table); 9 changed or added passages recomputed.
- Library declarations opened at the pin for this round: `Matrix.exists_smith_normal_form_of_preValuationRing` (`[PreValuationRing R]`, square on `Fin n`, `IsUnit L.det`, `IsUnit Q.det`, `s i ∣ s j` for `i ≤ j`, `L * A * Q = diagonal s`), `Matrix.prod_dvd_det_submatrix_of_mul_mul_eq_diagonal` (needs both unit determinants and the chain), `Matrix.dvd_prod_of_mul_mul_eq_diagonal` (needs only the equation), `TauCeti.PreValuationRing.exists_forall_dvd` (finite nonempty index), `AbsoluteValue.valuationSubring` (takes `IsNonarchimedean`), `AbsoluteValue.mem_maximalIdeal_valuationSubring_iff`, `AbsoluteValue.valuationSubring_eq_top_iff`, `Matrix.abv_det_le_prod_of_le` (row form, nonarchimedean), each in the file the README gives; Mathlib's `PreValuationRing` and the `ValuationRing` instance of a `ValuationSubring`. The other names of the README were opened in round 2 and none has changed.
- The plan file has the 12 layers and 41 targets of the README, six suppliers, no gap; its entry for 10.1 has the new statement, prerequisites and the fourth test. Neither file has a machine path, a gap token or a pull-request number.
- Downstream use: a local price with its forced value on matrices (8.4, 10.2(a)), 6 clauses: valued field → Mathlib `AbsoluteValue` with `IsNonarchimedean`; valuation ring → Tau Ceti `AbsoluteValue.valuationSubring`; placed tensors and O_v-restrictions → SpectralPointsOfPlacedTensors 1.3 and the Conventions; block families → 8.2; soft_w → 8.1 on `TauCeti.softMaximum`; elementary divisors → 10.1, on the library's chain and minors.
- Downstream use: the lower bound of 12.2 for matrices, 8 clauses: number field and places → Tau Ceti `TauCeti.GlobalNumberFields.Place`; n_v and \|·\|_v → the Conventions' adapter to `normAbs`; embedding ι → hypothesis; H → 8.4; samples → 12.1, with existence for cut prices from the cut samples; arch → Conventions; rank at two sites → Conventions and SpectralPointsOfPlacedTensors 1.1; integrality → Conventions.
- Downstream use: adelic covering 2.5, 5 clauses: balls and radii → statement; n_v → Conventions; discriminant → Mathlib; density → GlobalNumberFields Layer 6; covering radius bound → GeometryOfNumbersAndQuadraticArithmetic 4.4.14.
- No `Suggested.lean` exists at the design stage, so the elaboration, the one-tactic probe and the `#check` comparison do not apply; this lane does not elaborate.

## Not verifiable

- The contents of the OAI26lib folders Arith, Tensor/Robust, Tensor/Dual, Tensor/Diagonal and ABC/Cost: only the file `Price/Defs.lean` is held. The README says only that they treat the topic.
- Ban93, Weil1974 and Cassels1967 are recorded as uncertified and cited as background by locator only; no statement rests on them.
- SpectralPointsOfPlacedTensors is an accepted package that is not on main and not in the merge order; its sections were read at the accepted package text and its numbering there is the one cited.
- Ownership against open pull requests was checked through the roadmap search only, by object; no further checkout was read.

## Source issues

- none

## For the human reviewers

- Scope: the main sources ATG and ACT are unrefereed preprints of December 2026 by one organisation, in its own repository; 21 of 41 sections cite no published source. I found no refereed text stating the price axioms or the two-error comparison.
- Scope: no geometric price is constructed (README, Scope section), so 8.5 and 9.3(c)–(d) may be vacuous; Layers 11–12 have instances, the cut prices with their cut samples.
- Licence: the definitions of 8.2–8.5 agree field by field with `IsBlock`, `FlexPrice`, `Price` and `ColdPrice` of openai/math, `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean` (Apache-2.0 according to the manifest's note).
- Not tested: OAI26lib is the source named most often (21 sections); five of its six folders were not read, so wording and arrangement were not compared with them.
- Scope: the supplier SpectralPointsOfPlacedTensors is an accepted board package not yet on main, and the consumer ArithmeticTensorPricesPartII is only planned.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "93f158eb5f7c535ff1cdfa1bec498e261a74216a", "job": "REV-DESIGN-ArithmeticTensorPrices~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
