<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36445#issuecomment-7784655111 -->
Review (claude) of 77279de

Verdict: needs_changes

**Source independence:** 18 passages compared with 3 sources, none shared beyond four consecutive words (N01); largest share ATG and ACT, 12 each of the 27 locators into texts (OAI26lib is named 21 times, by folder only); contents compared with ATG and ACT: independent. The five folders of OAI26lib other than its Price folder could not be read.

**Research link:** Layers 3–4 restate and extend the two-error rank bound and dyadic comparison of the preprint ATG (OpenAI, 2026, Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 prove unconditional cases of the product inequality claimed in the preprint ACT (OpenAI, 2026, Theorem A.1); Layers 1–2 use Banaszczyk-type transference. Rests on the README and on ATG and ACT as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The ordering of the elementary divisors and their characterisation by minors are in the pinned Tau Ceti for square matrices over the valuation ring, and 10.1 and the Scope section present them as proved and owned here

   An implementer of 10.1 would prove again, by Cauchy–Binet, what the library has, and the Scope section tells a reader that the minor bound is this roadmap's. 10.1 (line 690) says "The square case is Tau Ceti `ValuationSubring.exists_eq_mul_diagonal_mul` … and it is cited. No published source is cited for the rest, which is proved here", and the Scope list (line 909) has "the rectangular form, minor bound and perturbation clause of elementary divisors over a valuation ring". At the pin:

   - `Matrix.exists_smith_normal_form_of_preValuationRing` (`TauCeti/LinearAlgebra/Matrix/SmithNormalForm/Basic.lean`), which 10.1 lists among its needs but whose content its route does not use, gives for a square matrix over a ring with total divisibility `L * A * Q = diagonal s` with `IsUnit L.det`, `IsUnit Q.det` and the chain `s i ∣ s j` for i ≤ j. Over the valuation ring that chain is the ordering v(d₁) ≥ v(d₂) ≥ ⋯ of 10.1; route step 2 obtains it again by permutations.
   - `Matrix.prod_dvd_det_submatrix_of_mul_mul_eq_diagonal` and `Matrix.dvd_prod_of_mul_mul_eq_diagonal` (`TauCeti/LinearAlgebra/Matrix/InvariantFactor.lean`) say that for such a form the product of the first k diagonal entries divides every k × k minor of A and is divisible by every common divisor of those minors. Over a valuation ring one minor divides all the others, so v(d₁ ⋯ d_k) is the largest absolute value of a k × k minor, for every k. The first bullet of 10.1 is the cases k = 1 and k = r; route step 3 proves them again. On diag(1, 3) with |·|₃: k = 1 gives 1, the largest entry, and k = 2 gives 1/3 = |det|₃.
   - `Matrix.le_valuation_det_submatrix_mul_mul` (same file) says that a lower bound for the valuations of the k × k minors of A persists for P·A·Q with P and Q rectangular over the ring. With the previous item it gives u(d′₁ ⋯ d′_k) ≤ u(d₁ ⋯ d_k) in step 1 of the cut samples of 12.1; the termwise bound proved there is stronger and stays.

   Smallest change: in 10.1 cite these declarations for an integral square matrix (the *Needs* line and "From Tau Ceti"), and say what is proved here: the passage to a rectangular matrix with entries in K (scale by a nonzero element to make it integral and pad to a square, as route step 1 does), the reading in absolute values, and the perturbation clause, which I did not find in the library. In the Scope list replace "minor bound" by that description. On (3, 6) with |·|₃ this leaves the Check as it is: scaled and padded, the library gives the divisor 3 and the largest entry 1/3.

**Summary.** The five findings of the first round are all repaired, and the new material (the cut samples of 12.1 and the Checks built on them) is correct: I recomputed every step. One finding remains, of the kind the first round raised for the soft maximum: 10.1 and the Scope section present the ordering of the elementary divisors and their characterisation by minors as proved and owned here, while the pinned Tau Ceti already has both for square matrices over the valuation ring and is not cited. There are two small corrections and one format note, none blocking.

## C01 — The manifest's note for Cassels1967 still says that 2.3 rests on GlobalFields 3.3

The `version_note` of Cassels1967 in `packages/ArithmeticTensorPrices/sources.toml` ends "2.3 rests on the Minkowski bound for ideals in Mathlib and on GlobalFields 3.3". Since the repair, 2.3 lists no such need and the Scope section says 2.3 and 2.5 are "proved from Mathlib and GlobalNumberFields without it". Drop "and on GlobalFields 3.3" from the note.

## C02 — Step 3 of the route of 11.2 applies 3.2(b) with the real number k_n where an integer is needed, and the inequality displayed at a single place does not follow when ‖B‖_w < 1

In step 3 of the route (line 768), 3.2(b) is applied with k_n; it takes an integer k with rank Z ≤ k. With k = ⌊k_n⌋ it gives, at each infinite w, `n·r^(n−1)·log₂|m|_w ≤ k·n·log₂‖B‖_w + (N − k)·(log₂ c₀ − αn)`. Replacing k by the larger k_n is harmless only where log₂‖B‖_w ≥ log₂ c₀ − αn, and a unit of K can have ‖B‖_w as small as one likes at one place. The conclusion is unaffected: average the inequality with k over w first; the left side is ≥ 0 and Σ_w n_w·log₂‖B‖_w ≤ arch(B) with arch(B) ≥ 0, so `(N − k)(αn − log₂ c₀) ≤ k·n·arch(B)`, and then k ≤ k_n gives the stated `(N/k_n − 1)(αn − log₂ c₀) ≤ n·arch(B)`. Would you write ⌊k_n⌋ in the displayed step, or move the passage to k_n after the averaging.

## N01 — The first two sentences of route (a) of 3.2 ("expand … multilinearly in the rows, each row taken from Z₀ or from G₀. A term with more than R rows from Z₀ vanishes") (line 264) follow the corresponding two sentences of the proof of ATG Theorem 2.1 (ATG lines 275–276) clause by clause; no run of more than four words is shared and the step can hardly be said otherwise, but a rewording ("by multilinearity the determinant is a sum over the sets of rows taken from Z₀; a set of more than R such rows is dependent") would remove the resemblance.

## Repairs of the first round, finding by finding

- **F01 (Summary, adelic covering): repaired.** The bullet now reads "with 2^(ρ_v) a value of |·|_v at every finite v and the ball equal to the ring of integers of K_v at almost all finite v", the hypotheses of 2.5. The family B_p = 1/p + ℤ_p is excluded (infinitely many non-unit balls).
- **F02 (soft maximum): repaired.** 8.1 now says "On a nonempty family of real numbers and for w > 0, soft_w(c) is the Tau Ceti soft maximum `TauCeti.softMaximum` at the scale β = (ln 2)/w", cites the two bounds and the shift identity under "From the library", and keeps as its own the entries −∞, w = 0, monotonicity, homogeneity, associativity and the mean bound. I opened the four declarations at the pin (below); the hypotheses quoted (β > 0, β ≠ 0, nonempty index) are the library's.
- **F03 (no sample exhibited): repaired, by another route than the one suggested.** 12.1 has a new clause "Cut samples" with a four-step route; 12.2 and 12.3 have Checks that name H and the samples; the Summary and the Scope sentence rest on them. I verified the route (table below); the termwise bound of step 1 through the perturbation clause of 10.1 is correct.
- **F04 (price system with value −∞): repaired.** 9.3(b) now reads "let H_S be the function on tensors on S, one leg per site, equal to F on nonzero tensors and to 0 at zero tensors", and the Conventions ("Junk values") state the same normalisation. This matches SpectralPointsOfPlacedTensors 5.1 as accepted ("a price H_S on S over K (4.1) that takes the value 0 at every zero tensor on S").
- **F05 (distance of 1/2 from ℤ): repaired.** The second Check of 1.2 reads "gives 1/2, which is 1/2 from ℤ, more than 1/8".
- Small corrections C01–C05 and notes N01–N03 of the first round are applied in the README (GlobalFields 3.3 is no longer a need of 2.3 and 2.5; the folders of OAI26lib that were not read are said only to treat the topic; the Summary bullet on ranks has its integers; `0 < q′_l ≤ 2^M`; the levels of labels in 3.4 are k; the locator of 8.2 is reworded; 3.2 names the multilinear expansion). One trace of C01 is left in the manifest (C01 below).

## Supplier citations

SpectralPointsOfPlacedTensors is an accepted design on the board, not yet on main; I resolved its sections at that accepted text (its section numbers are those of the first round; its 5.1 now requires the value 0 at zero tensors in the definition itself). The other suppliers are on main (GlobalNumberFields among the completed roadmaps).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Junk values) | SpectralPointsOfPlacedTensors 4.1, 5.1 | yes | yes | prices constrained on nonzero tensors; price systems 0 at zero tensors |
| 2.3 | GlobalFields 3.3 (comparison in the locator, not a need) | yes | yes | "there is a constant C_K > 0", no explicit value |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2 | yes | yes | `latticeCoveringRadius` for an additive subgroup of a normed space |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.14 | yes | yes | "for a full rank-n Euclidean lattice L, n ≥ 1, 1/2 ≤ μ(L)λ₁(L*) ≤ n" |
| 3.4 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | flattening rank of Δ_S(q): q if S meets both sides, 1 otherwise; products of wires |
| 3.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank` |
| 7.1 | SpectralPointsOfPlacedTensors 6.1, 6.2 | yes | yes | exact supply, UP; (R1), (R3), and (R4) in the Check |
| 8.2 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, formats, sums |
| 9.2 | SpectralPointsOfPlacedTensors 1.2, 1.4(b) | yes | yes | Δ_S(q) ≤ Δ_S′(q); E_ac ≤ E_ab ⊗ E_bc; T_y ≤ T_x ⊗ E_ab(q) |
| 9.3 | SpectralPointsOfPlacedTensors 4.1, 4.2 | yes | yes | price with sum constant; H = δ·log₂ F on nonzero tensors, zero if δ = 0 |
| 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | conditions (i), (ii), value 0 at zero tensors: now met by H_S |
| 9.3 | SpectralPointsOfPlacedTensors 8.1, 9.2 | yes | yes | W of two points is their distance; the criterion is an equivalence over all spectral points on four parties |
| 9.3 | AsymptoticSpectra 3.1 | yes | yes | `tensorRank` |
| 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes | yes | grouping two sides into two parties gives the flattening matrix; flattening ranks |
| 5.1 (sampled) | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w, square terms as contractions of four tables, 2^w terms with entries 0, ±1 |
| 6.1 (sampled) | SpectralPointsOfPlacedTensors 6.1, 6.2 | yes | yes | UP; (R3) |
| 4.1, 4.2 (sampled) | SpectralPointsOfPlacedTensors 1.4, 4.1; AsymptoticSpectra 3.1, 3.2 | yes | yes | 1.4(c); the Check that log₂ of a flattening rank is a price with sum constant 1 |
| 2.2 (sampled) | SubspaceTheorem 0.1, 0.2 | yes | yes | `AbsoluteValue.LiesOver`; "The local extension formula is Tau Ceti's", both declarations named there |

Dependency check (no UPWARD and no CYCLE line):

    candidate: ArithmeticTensorPrices is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

## Adversarial table

Rows cover the passages the repair changed or added, the fifteen sampled targets, the headline statements and the target R01 touches. For the untouched text I rely on the first round's rows only where they carry values; I recomputed the sampled ones.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, adelic covering | ℚ with B_p = 1/p + ℤ_p for all p; ℚ with unit balls at almost all p | first family now excluded; second: threshold log₂(1·1) = 0, interval of half-length m meets every class mod m | true | none |
| Summary, ranks | q = b = 0; N = 2, p = 2, q = b = 1, ε₁ = 1/2 | q ≥ 1 excludes the zero denominator; (2 − 0.5·1.4427)/2 = 0.639 | true | none |
| 1.2 transference (sampled) | steps 1–5 for n → n + 1; Γ = ℤ, x = 1/2, H = 1/2 and H = 4 at threshold 1/2 | n³ + 1/(64(n+1)), n³ + (n+1)², n³ + 1/(16(n+1)) all ≤ (n+1)³ (difference 2n² + n ≥ 0 in step 2); cube/covolume ratio 4^(n+1) > 2^(n+1); convex weights (1 − t₀, t₀) return ⟨y, x⟩ since (1−t₀)t₀ + t₀(t₀−1) = 0; C(n) at h = H/√n gives n⁴/H²; dist(1/2, ℤ) = 1/2 > 1/8; with threshold 1/2 a point of ℤ within 1/4 of 1/2 would exist | holds; Check repaired | none |
| 2.2 independence of the field (sampled) | x = 5 and x = 2 in ℚ(i)/ℚ; adapter at the pin | 2·(1/2)·(−log₂ 5) = −log₂ 5; 1·(−1) = −1; pinned `normAbs` is `normalizedAbsValue ^ (1/[K:ℚ])`, with N(𝔭)^(−ord) at finite and `w x ^ mult` at infinite places, so log₂ normAbs = n_v·log₂\|x\|_v | holds | none |
| 2.3 small scalars | volume identity; (R₂, R_∞) = (−3, 3), (−5/2, 5/2) | 2^(−r₂)√\|d\|·N(𝔞)·2^r < 2^(r₁)π^(r₂)·2^(rΣ_∞) ⇔ (2/π)^(r₂)√\|d\| < 2^(rΣ_v n_vR_v), using r − r₁ − r₂ = r₂; ±8 on the boundary; no multiple of 8 within 5.66 | holds | C01 (manifest only) |
| 2.4 common denominators (sampled) | (1/2, 1/3) over ℚ; 1/(1+i) over ℚ(i); A empty | log₂ 6 = 1 + 1.585; 2·1·(1/2) = 1 = log₂ 2, −i(1+i)² = 2; 𝔟 = O_K, both sides 0 | holds | none |
| 2.5 adelic covering | ℚ(i), ρ = 0 except ρ_∞; AM–GM | product of the r terms 2^(2r₂)·2^(2Σ mult·ρ)·N(β)²; bound √2·√2·2^ρ/2 = 2^ρ, dual lattice 2^ρ·ℤ[i]; threshold log₂(2·2) = 2; μ(L) ≤ r/r^(3/2) ≤ 1 | holds | none |
| 3.2 divisible minors | R > s; j = R | exponent −bj + q(s − j) is least at the largest j; at j = s it is −bs ≥ q(s−R) − bR since (q+b)(R−s) ≥ 0 | holds | N01 |
| 3.3 rank under two errors (headline) | (a) N = 2; (b) Hadamard step | 0.639 → R ≥ 1; Π(1 + ‖e_i‖) ≤ (1 + ε√(N/s))^s by AM–GM and Cauchy–Schwarz | holds | none |
| 3.4 flattenings (sampled) | E₁₂(2) ⊗ E₂₃(2); cut on one side of every label | ranks 2, 4, 2; N = 1 and the bound is < 1; aa′ blocks share ≤ ε²aa′N | holds; ATG Theorem 2.1 at the locator (p. 6) | none |
| 4.1 comparison ⪯₂ (sampled) | I_N against (2^(cn(i−j))); restriction by dyadic matrices of height h | below the diagonal multiples of 2^(cn), above ≤ 2^(−cn); powers have height ≤ hn | holds; ATG Definition 5.1 (p. 12) has the same quantifiers | none |
| 4.2 modularity (headline, sampled) | scaling by 2^a; s = 0; steps 4–5 | c′ = c + a; (B⁻¹)^⊗n G′ ∈ 2^((c−e)n)·ℤ_(2); (c − log₂ r)(N − k) ≤ C″k against N/k = (r/(2^ε s))^n → ∞ | holds; ATG Lemma 5.2 last clause (pp. 12–13) | none |
| 5.1 rule (sampled) | D = 1; C = 0 | 2^w terms ≤ 2^⌊w/1⌋, load w, exact; tables in {−1, 0, 1} | holds | none |
| 5.3 (c), (d) (sampled) | A = 0 with e_l ≥ 0; table bound; s = 1 | M = 0, q′ = 1; 2^(C₀w)·2^(C₀w)·2^((A+C₀)w) = 2^((3C₀+A)w); valuation ≥ e_l + M ≥ Aw; 4 sub-terms; ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋ | holds | none |
| 6.1 tables (sampled) | one-row table (1, −1/2), a = 1 | row sum 1/2 ≤ 2^(−1); square 1, −1/2, −1/2, 1/4 with d = 0, −1, −1, −2, total 1/4 ≤ 2^(−2) | holds | none |
| 7.1 without 6.4 | δ ≤ 0 | UP(V) ≤ cost from the exact supply; k·cost ≤ (cost − δ)k | holds | none |
| 7.3 table criterion (sampled) | trivial table; kept words | c = \|H\|·cost: criterion ⇔ δ ≤ 0; Σa ≤ (p+η)k\|H\|, Σd ≤ pk\|H\|, price ≤ k[c + (α(p+η) + βp)\|H\|] | holds | none |
| 8.1 soft maxima (sampled) | (2, 0) at w = 2; (0, 0) at w = 1; (c, −∞); pinned definition | 2·log₂ 3 = 3.170 = ln 3/((ln 2)/2); 1; c; `softMaximum β x = log(expPartition β x)/β` | agrees with the library | none |
| 9.2 laws (sampled) | S = {a}; cut price on {a, b, c}; route (a) | W = 0 gives value 0; d_W = (g, g, 0); the m tensors T_i ⊗ (⊗ e_i) are a block family and contract to Σ T_i | holds | none |
| 9.3 trivial absolute value (sampled) | unit square; zero tensor; two sites | V₁ = 2, d_Φ = ‖i − j‖/2, √2 > 1 = 1; H_S(0) = 0; g·log₂ rank attains (a) | holds | none |
| 10.1 elementary divisors | (3, 6) with \|·\|₃; diag(1, 3) vs diag(1, 0) at ε = 1/2, 1/3; library gcd of minors on diag(1, 3) | (1)(3, 0)((1,2),(0,1)); one divisor > 1/2; at ε = 1/3 exactly one is > ε; k = 1: 1, k = 2: 1/3 | holds; partly the library's | R01 |
| 10.2 forced values (headline, sampled) | diag(1, 3), \|·\|₃^0.7, W = 1; W = 0; M = 0; trivial v | log₂(1 + 0.4635) = 0.549; log₂ v(d₁); empty family −∞; g·log₂ r | holds; ACT p. 7 has log(1 + p^(−mλ)) | none |
| 11.2 step 3 | k_n = 1.9, rank 1, ‖B‖_w = 1/2 | 3.2(b) gives the bound with k = 1; the display with 1.9 is stronger by 0.9·n(log₂‖B‖_w + α) − 0.9·log₂ c₀ < 0 when ‖B‖_w < 2^(−α) | statement holds; one step unjustified | C02 |
| 12.1 raw cost | diag(1, π), g > 0; ℚ, v = 3, t = 0.7 | R = g; local price g·log₂(1 + \|π\|^(t/g)) < g; 1 against 0.549 | holds | none |
| 12.1 cut sample, step 1 | diag(1, 3) → diag(3, 3) (B = diag(3, 1)); → row (1, 3) (B = (1, 1)); k ≥ r | u-values (1/3, 1/3) ≤ (1, 1/3); (1) ≤ (1); u(d_(k+1)) = 0 forces rank M′ ≤ k | termwise bound holds | none |
| 12.1 cut sample, ⊗ and scaling | diag(1, 3)^⊗2 at g = 1; c = 3 | 1 + 1/3 + 1/3 + 1/9 = (4/3)², P_u doubles 0.415 → 0.830; shift by log₂ u(3) | additive | none |
| 12.1 cut sample, direct sums | S across Y; S on one side; S across Y with all legs on one side; Y = ∅ | block diagonal, Σ u^(1/g) adds: soft₁(0, −1.585) = log₂(4/3); one divisor = largest entry, maximum; at most one nonzero member; W_Y = 0 and P_u is the entry size | the law at W_Y holds | none |
| 12.1 cut sample, P ≤ H | diag(1, 3), u = \|·\|₃, g = 1; ((1,1),(1,1)) | 0.415 ≤ 1; one divisor 1: 0 ≤ 0, while soft₁ over entries gives 2 | a sample | none |
| 12.2 lower bound (headline) | diag(1, 3), t = 1, s = {3}; I_r; vector (1, …, 1) at one site | −0.585 + 1.661 = 1.076 ≥ 0.5; 0 + (t/2)log₂ r; log₂ √q = (1/2)log₂ q | holds for every sample; nonvacuous for cut prices | none |
| 12.3 places without a close sample | T = 30, t = ε = 1, cut samples | −1, −1.585, −2.322, sum −4.907 = −log₂ 30; two places (3, 5) < 4.907; at 2 the value is exactly −1, close | holds | none |

## Duplication audit

By object, at the pins and in the roadmaps on main and open. The soft maximum is now cited. The invariant-factor facts of `TauCeti/LinearAlgebra/Matrix/InvariantFactor.lean` and the divisibility chain of `Matrix.exists_smith_normal_form_of_preValuationRing` are the one uncited overlap (R01). The lattice elementary divisors of `TauCeti/Algebra/Module/Lattice/ElementaryDivisors.lean` are relative positions of two lattices over a discrete valuation ring, a different object. No roadmap states block families, flexible, local or cut prices, samples, P-closeness or the comparison ⪯₂ (searched by object on main and at the open heads). Adelic Minkowski statements elsewhere are different results: GlobalFields 3.3 has an unspecified constant, and the adelic Minkowski theorems of AdelicUnitaryGroupsAndAlgebraicModularForms 4.1 are for the lattice of an adelic frame in E^n over a CM field with the constant (2·rd_E)^(fn). AdelicHeightsAndSuccessiveMinima owns successive minima over K for balanced bodies, not the covering statement 2.5. Transference for full lattices stays with GeometryOfNumbersAndQuadraticArithmetic 4.4.13–4.4.14, cited.

Overlap check: read BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields, GroupTheoreticMatrixMultiplication, AsymptoticSpectra; flattening ranks and tensor rank: AsymptoticSpectra (cited); the Eckart–Young theorem: the pinned Tau Ceti (cited); the adelic Minkowski lemma with an unspecified constant and strong approximation: GlobalFields and GlobalNumberFields (2.3 and 2.5 are the explicit number-field forms, this roadmap's); nothing else shared.

## Copyright, licences and scope

Wording: 12 locators (ATG Theorem 2.1, Definition 5.1, Lemma 5.2, Section 16.2 with display (16.4) and the remark after it, Lemma 16.3 and its proof; ACT Section A1 pp. 5–6, Theorem A.1 (1)–(3), the paragraphs before and after it; the fetched file of OAI26lib) and 6 further passages (the routes of 2.5, 3.2(a), 3.3(b), 3.4, 4.2 and the definition of 8.2) were set beside the sources. The routes are in the roadmap's own sentences; the closest is N01. The locator of 8.2 no longer shares the run noted in the first round. Arrangement: ATG has its rank bound in Section 2, the comparison in Section 5, its example in Section 6 and the number-field material in Section 16; the layers that cite them are 3, 4, 3.5 and 1–2, so the order is not the source's, and Layers 8–12 all draw on Section A1 of ACT. No table, figure or list is taken over.

Source independence: 18 passages compared with 3 sources, none shared beyond four consecutive words (N01); largest share ATG and ACT, 12 each of the 27 locators into texts (OAI26lib is named 21 times, by folder only); contents compared with ATG and ACT: independent. The five folders of OAI26lib other than its Price folder could not be read.

Research link: Layers 3–4 restate and extend the two-error rank bound and dyadic comparison of the preprint ATG (OpenAI, 2026, Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 prove unconditional cases of the product inequality claimed in the preprint ACT (OpenAI, 2026, Theorem A.1); Layers 1–2 use Banaszczyk-type transference. Rests on the README and on ATG and ACT as read.

## Verified sound

- Repairs: 5 of 5 findings repaired; the 15 sampled targets and the 6 headline statements recomputed (table). The first round's rows with values for 1.1, 1.3–1.5, 3.5, 5.2, 6.2, 7.2, 8.3–8.5, 9.1, 11.1, 11.3 are relied on; of these I reread 7.2, 8.4, 9.1 and 11.2 in full and they hold.
- Library declarations opened at the pins (file as the README gives it): `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum` (needs 0 < β, nonempty index), `TauCeti.softMaximum_le_sup'_add_log_card_div`, `Finset.log_sum_exp_eq_add_log_sum_exp_sub` (nonempty set); `ValuationSubring.exists_eq_mul_diagonal_mul` (square, no chain), `Matrix.exists_smith_normal_form_of_preValuationRing` (square, with the chain); `AbsoluteValue.valuationSubring` (takes `IsNonarchimedean`), `AbsoluteValue.valuationSubring_eq_top_iff`, `AbsoluteValue.mem_maximalIdeal_valuationSubring_iff`; `TauCeti.GlobalNumberFields.Place`, `normalizedAbsValue`, `normAbs`, `finprod_normAbs_eq_one`, the two extension formulas; `TauCeti.absoluteHeight2`, `TauCeti.absoluteHeight2_eq`, `TauCeti.one_le_absoluteHeight2_of_ne_zero`, `RingHom.absoluteHeight2_comp`; the seven `ZLattice`/`AddSubgroup` declarations; `Matrix.norm_det_eq_prod_singularValues`, `Matrix.isLeast_rankApproximation_l2`, `Matrix.norm_det_le_prod_norm_toLp`, `Matrix.abs_det_le_prod_sum_abs`, `Matrix.abv_det_le_prod_of_le`; `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`; and in Mathlib `Matrix.detRowAlternating`, `AlternatingMap.map_add_univ`, `Matrix.det_kronecker`, the four Minkowski-bound declarations, `Ideal.absNorm_mem`, `FractionalIdeal.dual_eq_mul_inv`, `coeIdeal_differentIdeal`, `Module.Basis.traceDual_repr_apply`, `Algebra.norm_eq_prod_embeddings`, `AbsoluteValue.LiesOver`, `AbsoluteValue.trivial`, `LinearMap.singularValues`. Every declaration name of the README exists at the pins or, for `flatRank`, `flatRank_mem_asymptoticSpectrum`, `latticeCoveringRadius`, `covering_dual_transference`, in the supplier sections cited.
- The plan file has the 12 layers and 41 targets of the README with the same ids, six suppliers (GlobalFields removed) and no gap; neither file has a machine path, a gap or a pull-request number.
- Downstream use: a local price with its forced value on matrices (8.4, 10.2(a)), 6 clauses: valued field → Mathlib `AbsoluteValue` with `IsNonarchimedean`; valuation ring → Tau Ceti `AbsoluteValue.valuationSubring`; placed tensors and O_v-restrictions → SpectralPointsOfPlacedTensors 1.3 and the Conventions; block families → 8.2; soft_w → 8.1 on the library's `TauCeti.softMaximum`; elementary divisors → 10.1 (see R01 for what the library supplies).
- Downstream use: the lower bound of 12.2 for matrices, 8 clauses: number field and places → Tau Ceti `TauCeti.GlobalNumberFields.Place`; n_v and \|·\|_v → the Conventions' adapter to `normAbs`; embedding ι → hypothesis; H → 8.4; samples → 12.1, with existence for cut prices from the cut samples; arch → Conventions; rank at two sites → Conventions and SpectralPointsOfPlacedTensors 1.1; integrality → Conventions.
- Downstream use: adelic covering 2.5, 5 clauses: balls and radii → statement; n_v → Conventions; discriminant → Mathlib; density → GlobalNumberFields Layer 6; covering radius bound → GeometryOfNumbersAndQuadraticArithmetic 4.4.14.
- No `Suggested.lean` exists at the design stage, so the elaboration, the one-tactic probe and the `#check` comparison do not apply; this lane does not elaborate.

## Not verifiable

- The contents of the OAI26lib folders Arith, Tensor/Robust, Tensor/Dual, Tensor/Diagonal and ABC/Cost: only `Price/Defs.lean` is in the sources cache. The README now says only that they treat the topic.
- Ban93, Weil1974 and Cassels1967 are recorded as uncertified and cited as background by locator only; no statement rests on them.
- SpectralPointsOfPlacedTensors is an accepted design that is not on main and not in the merge order; its sections were read at the accepted text and may be renumbered when its package is written.
- Ownership against open pull requests was checked through the roadmap search only, by object; no further checkout was read.

## Source issues

- none

## For the human reviewers

- Scope: the main sources ATG and ACT are unrefereed preprints of December 2026 by one organisation, in its own repository; 21 of 41 sections cite no published source. I found no refereed text stating the price axioms or the two-error comparison.
- Scope: no geometric price is constructed (README, Scope section), so 8.5 and 9.3(c)–(d) may be vacuous; Layers 11–12 now have instances, the cut prices with their cut samples.
- Licence: the definitions of 8.2–8.5 agree field by field with `IsBlock`, `FlexPrice`, `Price` and `ColdPrice` of openai/math, `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean` (Apache-2.0 according to the manifest's note).
- Not tested: OAI26lib is the source named most often (21 sections); five of its six folders were not read, so wording and arrangement were not compared with them.
- Scope: the supplier SpectralPointsOfPlacedTensors is an accepted board design not yet on main, and the consumer ArithmeticTensorPricesPartII is only planned.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "77279de1cc77caf102f91f9877b56608d9508449", "job": "REV-DESIGN-ArithmeticTensorPrices~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
