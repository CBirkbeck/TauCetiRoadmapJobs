<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36311#issuecomment-7779013999 -->
Review (claude) of 0544a6a

Verdict: needs_changes

**Source independence:** 22 passages compared with 8 sources (OAI26, OAI26lib, Fri21, CHNVZ25, CVZ23, Str87, Str88, SS07), none shared beyond formulas the mathematics forces (Strassen's weights in 3.5, the exponents of 7.2; longest common run about eight words, N03); largest share OAI26, 26 of 45 locators in the layers; contents compared with OAI26 Sections 2–5: independent (Layers 1, 4, 5 draw on its 2.2, Layer 2 on 2.4, Layers 7–8 on 5, Layers 6 and 9 on nothing in it; its Sections 3 and 4 are unused).

**Research link:** Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on asymptotic spectra; Layers 4–5 and 7–8 are the elementary part of the unrefereed preprint OAI26; Layers 6 and 9 have no written source. Rests on the sources, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Rule (R6) is false for the zeroth power, which its statement and its plan record both allow

   In 6.3 (line 514) the block rule reads "if for every ε > 0 some power T^⊗n is an ordinary sum of at most 2^(εn) placed tensors of its format with upper price at most (p + ε)n, then UP(T) ≤ p", and the plan record of 6.3 lists `PseudoMetricSpace X`, `IsWidth S w` and `0 < w` as its only hypotheses. An implementer who writes the statement from either gets a false theorem, and (R8) and the whole of 6.5 are proved through it.

   Take n = 0 for every ε. The power (T^⊗0, x) has all legs of dimension 1 and is a tensor of rank one, so by (R4) it is one summand (1 ≤ 2⁰) of upper price 0 = (p + ε)·0. The hypothesis therefore holds for every nonzero placed tensor and every p ≥ 0, and the conclusion would give UP(T) = 0 always. For T = E_ab(2) at distance 1 and p = 0 this reads 1 ≤ 0, against (R10). The route itself divides by nN and needs n ≥ 1. The neighbouring statements are careful about this (2.2 says "for every m ≥ 1", 3.3 "for every n ≥ 1", 6.5 "n ≥ 1" with `1 ≤ n` in its plan record), which is why the omission here would be taken literally.

   The smallest change: "some power T^⊗n with n ≥ 1" in the statement of (R6), and `1 ≤ n` among the hypotheses of the plan record of 6.3. With it the instance above is excluded: for E_ab(2) and p = 0, a power n ≥ 1 written as at most 2^(εn) summands of upper price at most εn would give, by the rank count of (R10), n ≤ 2εn, which fails for ε < 1/2.

**Summary.** All five findings of the first review are repaired, and the repaired passages survive recomputation, including the new proof of the half-perimeter width over every field and the format bound that now carries Layer 6. One finding remains, and it is a one-word repair: rule (R6) of 6.3 is false as written when the power is the zeroth, and the plan record carries no lower bound on the exponent. There are three small corrections and three format notes, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean` to elaborate.

## C01 — The two consumers are named as owners, but neither can be read anywhere

"Downstream consumers" (line 809) says that ArithmeticTensorPrices and ArithmeticTensorPricesPartII "build on this roadmap", and "Scope and ownership" (line 829) says that prices over valued and number fields "belong to the two consumers above". Neither name is a roadmap on main, an open roadmap pull request or a package on the board, so a reader who looks for the owner finds nothing. Say that these two are planned and that prices over valued and number fields are outside this roadmap, as the same paragraph already does for the other excluded topics.

## C02 — Layer 6 and 9.1–9.2 carry no locator and do not say that they have none

Sections 6.1–6.5, 9.1 and 9.2 cite no source, while every other section gives one. I searched the text of OAI26 for the upper price, supplies, widths, square terms and cheap resolutions and found none of them (its Theorem 4.1, p. 16, is a different crossing statement, about flattening ranks of two summands). The plan records of these targets point to folders of OAI26lib, of which the manifest holds one file that contains none of them. A reader cannot tell whether a locator was forgotten or whether these results are new here. One clause in each ("no published source; proved here"), or one sentence in the "Sources" convention naming these sections, settles it; the plan locators would then say the same.

## C03 — The "Sources" convention speaks only of OAI26, but several routes rest on no source at all

The convention (line 33) says "No statement rests on the unrefereed preprint OAI26 alone". For 3.3 (the profile argument), 6.5 and steps 7–8 of 8.3 the routes are original to this text. The sentence is true, but it reads as if every statement had a refereed source behind it. Adding "and the routes of 3.3, 6.1–6.5, 8.3 (steps 7–8), 9.1 and 9.2 are proved here in full" would say what a reader needs to know before relying on them.

## N01 — Process words remain in the manifest and the plan

`sources.toml` has "as given in the filed target" (Fri21) and "match the filed locator" (SS07); the plan's consumer record has "Its filed text cites this roadmap by the target numbering". The README itself is clean.

## N02 — Two needs lines name a tool in words, or omit a section the route cites

3.3 lists "Mathlib extension of scalars and matrix rank over field extensions" without a declaration; the fact used (step 4) is proved in the route, so "proved here" would do. The route of 5.2 cites 1.2 for δ(S) ≤ δ(X), which its needs line reaches only through 5.1.

## N03 — One sentence of 7.2 could be reworded

Step 3 of 7.2 follows the order of the construction in OAI26 (proof of Proposition 5.2; OAI26 lines 1074–1080), and "The product has degree at most 2r(q − 1)" is common to both. The formulas are forced; the sentence around them need not be. Would you write it from the exponent count of the first Check instead?

## Questions for the author

- In 8.3, is there a monotone, intersecting submodular function on the finite subsets of a convex set, with (ii) and (iii), that is not W? The non-example without (i) lives on four points. I found none and could not exclude one. (Unchanged from the first round; not a finding.)
- Does the formal library of OAI26 define the upper price with short supplies and bits as 6.1 does? I could not read those files (C02).

## Verified sound

**Repairs of the first review, finding by finding.**

- F01, repaired. 1.1 now reads "If σ is surjective, σ_*(T ⊕ U) ≈ σ_*T ⊕ σ_*U … For every σ, σ_*(T ⊕ U) ≤ σ_*T ⊕ σ_*U", with the padding non-example, and the route of 4.4 says "Padding does not preserve ⊕ (1.1, Checks); additivity under ⊕ on S comes from 4.2 applied on S".
- F02, repaired. Conventions: "1.1, 1.2, 1.4, 1.5 and 9.1 hold over every commutative ring, except their statements about flattening ranks, which are over a field. 1.6 needs a field (its last Check)", with the Check over ℤ in 1.6.
- F03, repaired. 6.5 opens "Let K be any field", and steps 5–6 work over `RatFunc K` and return through the counting form now stated in 3.3.
- F04, repaired. The headline names the five laws and ends "has all these laws except joint convexity, so it is the first intrinsic volume whenever it is jointly convex".
- F05, repaired. 6.1 states the format bound and proves it from 1.4(b); 6.2 and 6.3 cite "the format bound of 6.1"; (R9) "is the format bound of 6.1 applied to the powers". The edges are 6.1 → 6.2 → 6.3 → 6.4.
- C01–C09 and N01–N02 of the first review: applied (2.1 derives "b is not below 0"; Fri21 is cited for the catalytic form; 5.3 and 9.3 locators corrected; `flatRank` cited from 3.2; the correspondence table is gone; 9.2 says "natural number D"). The pattern of F01 was looked for elsewhere: 5.3(b), 9.2 step 5 (bijection, so the surjective case) and 1.3 use only what 1.1 now states.

**Dependency check**, run on the design README:

    candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line. The four suppliers are on main. No supplier gap, no `set_option`, no machine path, no LaTeX delimiters, no supplier addition.

**Adversarial pass** (values computed in this round; the sampled targets, the headlines, the repaired passages and the finding):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 ⊕ under grouping (repaired) | inclusion {1,2} → {1,2,3}, T = U = ⟨1⟩; surjection merging 2, 3 | dims (2,2,1) against (2,2,2), flattening rank across {3}: 1 against 2; all-ones covector gives ≤; surjective: Π(d_i + e_i) projects onto Πd_i + Πe_i | true | none |
| 1.2 labels and wires | E_12(2) ⊗ E_23(2); S = {a}; triangle against `mmTensor` | ranks 2, 4, 2; all-ones vector ≈ ⟨1⟩; coordinate 1 at ((i,j),(j,k),(k,i)) matches j = j′, k = k′, i = i′ | true | none |
| 1.3 placed tensors | all legs at one site; no legs | nonzero vector ≈ ⟨1⟩ over a field; scalar padded | true | none |
| 1.4 (b), (c) | a wire contracted at a; T₂ = −T₁; m = 1 | index of i₀ carried to b; zero tensor is a restriction; reflexivity | true | none |
| 1.6 slice restriction | slices of the product; wire E_bc(q); C = ∅; ℤ, scalar 2 | slice (k, c, k′, b′) = column c of T_k ⊗ row b′ of T_k′, span V_B ⊗ V_C ∋ T_k; E_bu ⊗ E_uc; T ⊗ vector; 2 ∉ 4ℤ | true over a field | none |
| 2.1 strict comparison | margin; a = ⟨2⟩, b = ⟨3⟩; n = 0; c below 0 | (ℓ+1)φ(a) ≤ ℓφ(b) + r − ℓη − η ≤ ℓφ(b); 8 ≤ 9; k ≥ 1 covers n = 0; φ(c)² ≤ φ(0·c) = 0 by `mul_right_mono`, `zero_mul_equiv` | true | none |
| 3.1 span and curve lemmas | N = 2, n = 2; a(t) = (1, t) over ℚ; 𝔽₂; N = 0 | dim 3; 3 − 3 + 1 = 1, 3 − 6 + 3 = 0, 3 − 12 + 9 = 0; {(1,1)} closed; C(n − 1, n) = 0 | true | none |
| 3.3 border restriction and counting form | S = ⟨2⟩, format (2,2,2); E = K | C(n+3, n)³, 64 at n = 1; K-vector in E-span of K-vectors lies in the K-span | true | none |
| 3.4 degeneration | h = 0; pinned `HasBorderDecomposition`; no party | constant term A(0)·S = T; coefficient of X^h is `t.coeff x`, lower ones 0, columns of A_p over F[X]: a degeneration of ⟨r⟩; ℚ → ℝ at 1/2 against junk 0 | true | none |
| 3.5 | weights; h = 2, 3, 4, 5 | a + b + c = (i + j + k − q)²; maxima 3, 7, 12, 19 = ⌈3h²/4⌉ | true | none |
| 4.2 normalisation | T = U = ⟨1⟩; δ = 0; average of two cuts | Σ C(n,k) = 2ⁿ; 0 ≤ H ≤ H(⟨R⟩) = 0; √2, √2, 3 ≠ 2√2 | true | none |
| 4.5 closure and slice inequality | scale 0; A ⊆ {0}; B = ∅; T = E_bc(2) | H(U) = 0 ≤ b; {0} is closed, no nonzero U; H(T) ≤ H(T); triangle inequality | true | none |
| 6.1 format bound (new) | E_ab(q) with s = a; all legs at s; powers | d(a,b)·log₂ q; cost 0 from the empty system; legs q_iⁿ give cost n·C with 0 bits | true | none |
| 6.2 (R1)–(R5) | power rule; c = 0; n = 0 | short supply of (T^⊗m)^⊗n is one of T^⊗(mn), so UP(T) ≤ UP(T^⊗m)/m; cost 0; UP(⟨1⟩) = 0 | true | none |
| 6.3 (R6) | n = 0 for every ε, T = E_ab(2), d(a,b) = 1, p = 0 | hypothesis: one summand of upper price 0 ≤ 0; conclusion 1 ≤ 0 | false at n = 0 | R01 |
| 6.3 (R8) | Kraft m = 2; soft-max | M·Π2^(−ℓ_i n_i) ≤ (Σ2^(−ℓ_i))ⁿ ≤ 1; ℓ_i = (q − p_i)/w ≥ 0 | true for n ≥ 1 | none |
| 6.4 (R9), (R10) | integration over ρ ∈ (0, D); d = 0; no leg at b | D·log₂ R_k ≤ cost; n·D·log₂ rank ≤ rD + P; 0 = 0; rank 1 | true | none |
| 6.5 half-perimeter (repaired) | telescoping; E; n = 2, q = 3; step 7 | Σβ_i = α_n + (n+1)β_n − α₀; E = Σ(β_i − β₀)²; α = (1,0,2), β = (0,1,0): letters 1, 2, 0, E = 1; c_(q^k)/k = L·log₂ q + (L − d(f_n,f₀))·log₂(n+2)/k | true over every field | none |
| 7.2 copying inequality | exponent sum; both specialisations; cut model | r(q−1) + g − h + (r−1)v₁ − Σv_j, largest 2r(q−1); (g−h)² and Σ(v_j − v₁)² site-local; 2·log₂ q = log₂ q + 1·log₂ q | true | none |
| 7.3 | T = Δ_A(q), I ⊆ A; cut model | δ(A∪z) − δ(A) ≤ δ(I∪z) − δ(I); 1 + 0 ≤ 1 + 0 | true | none |
| 7.4 | cut across {a}; b = a; collinear | 2 ≤ 2; 2d ≤ 2d; equality | true | none |
| 8.1 W | segment in d = 1, 2; square; tetrahedron; cube | c₁·½ = 1, π·(1/π) = 1; 2; 6·1.91063/(2π) = 1.8245; 12·(π/2)/(2π) = 3 | true | none |
| 8.2 density | limit of step 2; b″; D = 1 | 0 if ⟨v,u⟩ > 0, max(0,⟨w,u⟩) otherwise; b′ = 2Φ − 1, b″ = 2φ, even coefficients nonzero; values span ℝ² | true | none |
| 8.3 five laws | steps 1–8 redone; hexagon; Q_k; normal cones; diameter; star; tetrahedron | conv(T − T) has support ½Σ|⟨e_i,u⟩|; s_k^t + hR(s_j − s_k) is a convex combination for hR ≤ t; cones overlap in {⟨s_k − s_j,u⟩ = 0}; √3 + 1 > 2; 1.0774 = 1.0774 on {a,b,p}, 1.577 against 1.5; 2 against 1.8245 | true | none |
| 9.1 | binor identity at (0,1,0,1), (0,1,1,0), (0,0,0,0), (0,1,0,0) | 1 = 0 + 1; 0 = 1 − 1; 1 = 1 + 0; 0 = 0 + 0 | true | none |
| 9.2 four-point criterion | cuts {1,3}, {1,2}, {1}; count; square | (0,2,2), (2,0,2), (1,1,1); K₀·2^k·(2(k+1))^(w/k) ≤ 2^(w/D); 2√2 > 2 | true | none |
| 9.3 | cut across {a}; ⟨n,n,n⟩ | s = 1, θ = (1,0,0); n^(2(θ_a+θ_b+θ_c)) = n² | true | none |

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.CoordTensor`, `restrictLE`, `restrictLE_refl`, `restrictLE.trans`, `restrictLE.add`, `restrictLE.mul`, `antisymmRel_restrictLE_of_coeff_eq`, `restrictLE_unaryCast_iff`, `tensorRank`, `tensorRank_eq_sInf_restrictLE_unaryCast` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`); `HasBorderDecomposition` (factor matrices over `F[X]`, coefficient at `X ^ h`), `borderRank` (an `sInf`), `borderRank_le_tensorRank` (`CoordTensor/BorderRank.lean`); `IsStrassenPreorder` with fields `mul_right_mono`, `zero_mul_equiv`, `unaryCast_le_iff`, `exists_le_unaryCast_mul` (for `b` not below `0`), `isStrassenPreorder_le`; `asymptoticSpectrum`, `map_eq_of_antisymmRel`, `map_unaryCast`, `map_npowRec`; `asympLE` (`f n / n → 0`, every `n`); `TauCeti.IsSubmodular` (all pairs, join and meet); `StrongDual.exists_unique_vectorMeasure_regular`. Mathlib: `Metric.gromovProduct` (`(dist x y + dist x z − dist y z)/2`), `gromovProduct_nonneg`, `gromovProduct_add_gromovProduct₁₂`, `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal`, `Polynomial.eq_zero_of_infinite_isRoot`, `Lagrange.interpolate`, `Sym.card_sym_eq_choose`, `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag`, `finPiFinEquiv`, `geometric_hahn_banach_closed_point`, `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`, `ProbabilityTheory.gaussianReal`, `Nat.unaryCast`, `SeparationQuotient.instMetricSpace`. All exist in the files the contracts name.

**Supplier citations, resolved on main in this round.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AsymptoticSpectra 3.1, 3.2 | yes | yes | `flatRank` is defined in 3.2 |
| 1.2, 3.5 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor`, coordinate 1 at ((i,j),(j,k),(k,i)) |
| 2.1 | AsymptoticSpectra 1.1, 1.2, 1.3 | yes | yes | `asympLE_iff_forall_mem_asymptoticSpectrum`, `isCompact_asymptoticSpectrum` |
| 2.2, 4.2 | AsymptoticSpectra 3.1 | yes | yes | `isStrassenPreorder_restrictLE` needs two parties, as assumed here |
| 2.2, 5.1, 6.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank_mem_asymptoticSpectrum` for nonempty proper S; `asymptoticSpectrum_restrictLE_fin_two` |
| Conventions | AsymptoticSpectra, Conventions "Junk values" | yes | yes | |
| 3.4 | BilinearComplexityAndBorderRank 2.1, Conventions "Parties" | yes | yes | 1/2 over ℚ with no party has junk border rank 0 |
| 3.2, 3.4 | BilinearComplexityAndBorderRank 2.3 | yes | yes | W at (0,0,0), (0,1,1), (1,0,1); border rank 2 over every field |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes | yes | `surfaceArea_eq` needs interior points and d ≥ 1 (used with d = 2); V₁ = (dκ_d/(2κ_(d−1)))·w |
| 8.1, 8.3 | MeanWidthAndCauchyFormulas §1.1, §3.1 | yes | yes | σ is a probability measure; `meanWidth K = 2∫h_K dσ` |
| Scope | ContinuumRandomTrees 1.3, CATZeroSpaces, MatroidOptimization | yes | yes | named as non-suppliers; InjectiveMetricSpacesAndTightSpans and L1MetricsAndTheCutCone are open new roadmaps, also named only as non-suppliers |

**Sampled locators, read at the text.** OAI26: Section 2.2, diagonals and wires (p. 7; line 280); placements (p. 8; line 302); moving an index by a wire and ordinary sums (pp. 8–9; lines 304, 345); Lemma 2.1 (p. 9; line 360); Lemma 2.2 (pp. 9–10; line 388, power form with one constant); Lemma 2.3 (pp. 10–11; line 431); Proposition 5.2 (pp. 23–24; line 1051, with the shared label choosing the evaluation point at line 1078); the triangle bound (pp. 24–25); Section 5.2 (p. 25; line 1121); Theorem 5.3 (pp. 25–26; line 1139); Lemma 5.4 (p. 26). Fri21 Definition 2.4 (p. 6) and Corollary 2.18 with its final assertion (p. 9; lines 320–332). Str88 Theorem 2.4 (p. 114), Corollary 2.6 (pp. 114–115), Theorem 3.10 (p. 126). CHNVZ25 Definition 2.1, Theorem 2.2, Lemma 2.3, Corollary 2.4 (arbitrary field at line 323; the count at line 397). CVZ23 Remarks 1.2 and 1.3 (pp. 6–7). CVZ19 Theorem 1.1.8. Str87 Lemma 6.5 (pp. 437–438), Theorem 6.6 (p. 438), Corollary 6.7 (p. 439). Str91 Section 6 (pp. 161–162). SS07 pp. 2–3 and Theorem 2. OAI26lib, the recorded file: the structure of five laws on a subset of a real normed space. Every locator of the fifteen sampled targets holds. 6.1, 6.2 and 6.4 have no locator to check (C02).

Downstream use: four-point criterion (9.2; the README's last headline), 5 clauses: crossing tensor and square terms → 9.1; cheap resolutions → 9.2, definition; spectral point on four parties → Conventions with AsymptoticSpectra 1.2 and 3.1; wire pseudometric d_F → 4.1, 4.3; four-point condition → Conventions.
Downstream use: five laws for a price system (8.3, consequence; headline), 6 clauses: price system on C → 5.1; shared-bit price → 5.1; monotone → 7.2(a); intersecting submodular → 7.1, 7.3; pairs and triangle bound → 5.1(ii), 7.4; joint convexity → hypothesis, stated as one in the Summary and in 8.3; W → 8.1.
Downstream use: upper price of a placed tensor (the plan's consumer), 4 clauses: placed tensor and grouping → 1.1, 1.3; wire system, exact and short supply → 6.1; the infimum over a nonempty set → 6.1, format bound; rules → 6.2–6.5 (with R01 for the exponent in R6).

**Duplication audit.** No roadmap on main or open states strict comparison with one constant, the span and curve lemmas, the bound of every spectral point under degeneration, prices, the upper price, intersecting submodular functions, the five laws or the four-point criterion (searched by object: degeneration, Zariski closure of restrictions, price system, placed tensor, crossing tensor, intersecting submodular). AsymptoticSpectra lists degeneration, border rank and Fritz's Positivstellensatz as not treated; BilinearComplexityAndBorderRank owns approximate decompositions, border rank and W, which are cited and not restated. No second copy on main, no other open pull request changes this roadmap, and no cited id is dropped by one. The consumers named in the README were looked for on main, in the open roadmap pull requests and among the board's packages and found in none (C01).

Overlap check: read AsymptoticSpectra, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GroupTheoreticMatrixMultiplication, IntegralGeometryOfConvexBodies; nothing shared.

Source independence: 22 passages compared with 8 sources (OAI26, OAI26lib, Fri21, CHNVZ25, CVZ23, Str87, Str88, SS07), none shared beyond formulas the mathematics forces (Strassen's weights in 3.5, the exponents of 7.2; longest common run about eight words, N03); largest share OAI26, 26 of 45 locators in the layers; contents compared with OAI26 Sections 2–5: independent (Layers 1, 4, 5 draw on its 2.2, Layer 2 on 2.4, Layers 7–8 on 5, Layers 6 and 9 on nothing in it; its Sections 3 and 4 are unused).

Research link: Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on asymptotic spectra; Layers 4–5 and 7–8 are the elementary part of the unrefereed preprint OAI26; Layers 6 and 9 have no written source. Rests on the sources, which I read.

## Not verifiable

- Elaboration: not available in this lane, and a design has no `Suggested.lean`.
- The files of OAI26lib other than the one recorded, among them the file cited at 1.6 for a form of the slice restriction and the folders the plan names for 6.1–6.5, 9.1 and 9.2.
- ArithmeticTensorPrices and ArithmeticTensorPricesPartII: no text of either could be read, so what they cite was not checked.
- Ownership against open pull requests was checked through the search of their heads and by reading the scope of the five closest roadmaps, not by reading each open roadmap.

## Source issues

- none

## For the human reviewers

- Scope: Layers 4–5 and 7–8 follow OAI26, an unrefereed preprint by "OpenAI" dated November 24, 2026; Layers 6 and 9 (upper price, four-point criterion) have no written source at all (`design/README.md`, 6.1–6.5, 9.1, 9.2).
- Scope: the routes of 3.3, 6.5 and 8.3 (steps 7–8) are proofs written in the design itself; two reviews recomputed them, no referee has.
- Licence: OAI26 and OAI26lib are recorded as `author-page` for a corporate author, Apache-2.0 by the manifest's note (`sources.toml`); I did not read the repository's licence file.
- Licence: the five laws of 8.3 are the five fields of the structure `DiagonalPriceLawsOn` in OAI26lib, file EuclideanPrice.lean; a later `Suggested.lean` stating them should be compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0544a6a4bc0580f46edd5cc4da877a0c96cf56b0", "job": "REV-DESIGN-SpectralPointsOfPlacedTensors~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
