<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36311#issuecomment-7780571380 -->
Review (claude) of e1fad3c

Verdict: needs_changes

**Source independence:** 24 passages compared with 6 sources (OAI26, OAI26lib, CHNVZ25, Str87, SS07, Fri21 through the second review's reading), none shared beyond formulas the mathematics forces (Strassen's weights in 3.5, the exponents and the two quadratic identities of 7.2); the two closest sentences are in N01; largest share OAI26, 23 of 41 locators in the layers; contents compared with OAI26 Sections 2–5: independent (Layers 1, 4, 5 draw on its 2.1–2.2, Layer 2 on its 2.4, Layer 3 on its Lemma 2.1 only, Layers 7–8 on its 5.1–5.2, Layers 6 and 9 on nothing in it; Layer 2 stands before Layers 4–5 because 4.2 needs 2.2, and Layer 7 before Layer 8 because 8.3 needs 7.1).

**Research link:** Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on asymptotic spectra; Layers 4–5 and 7–8 are the elementary part of the unrefereed preprint OAI26 (2026); Layers 6 and 9 have no written source. Rests on the sources, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 5.1–5.3 assert equality and uniqueness of price systems as functions, but a price is unconstrained at zero tensors, so these statements fail as written

   The Conventions ("Junk values", line 25) say that prices "are real functions on all tensors of a party type and are constrained only on nonzero tensors", and 5.1 defines a price system as "a function on pairs of a finite set S and a tensor on the subtype of S, together with the two conditions", both conditions being about nonzero tensors. Layer 4 is careful accordingly ("H vanishes on nonzero tensors", "H = δ·log₂ F on nonzero tensors" in 4.2). Layer 5 is not: the Checks of 5.1 say that two points at distance ℓ > 0 "carry exactly one price system" and that a two-point space at distance 0 carries "only the zero system"; 5.2 says that a price system with δ(X) = 0 "is zero" and that one with δ(X) > 0 "is the finite model"; 5.3(d) says that H descends to H̄ "with H = π*H̄"; and 5.3(e) defines a price embedding by "f*H = H′" and asserts that π is one. The plan records repeat them (`two_points`: "exactly one price system"; `one_point`; 5.3: "descent to the metric quotient with H = π*H̄"). An implementer who writes these as equalities of functions, which is what the text says, gets false statements.

   The instance: X = {a, b} with d(a, b) = 0, and H the function that is 0 on every nonzero tensor on {a, b} and 7 on every tensor with all coordinates zero. Monotonicity, additivity and the sum constant are asked only of nonzero tensors, condition (i) only of nonzero T, and (ii) reads 0 = 0, so H is a price system. It is not the zero system, against the second Check of 5.1 and the last clause of 5.2. Its quotient is one point, and 5.3(b) sets (π*H̄)_S to 0 when π(S) is a single point, so π*H̄ vanishes identically on {a, b} while H does not: H ≠ π*H̄ for every choice of H̄, against 5.3(d) and the last clause of 5.3(e). With d(a, b) = ℓ > 0 the same change of the values at zero tensors gives a second price system beside ℓ·log₂ rank, against the first Check of 5.1.

   The smallest change is one sentence in "Junk values": two prices, or two price systems, are called equal when they agree on nonzero tensors, and "exactly one", "is zero", "is the finite model", "H = π*H̄" and "f*H = H′" in 5.1–5.3 are meant in that sense. The alternative is to remove the freedom in 5.1 (a price system takes the value 0 at every tensor with all coordinates zero); the constructions of 5.2 and 5.3 then need that value too (c·log₂ F is junk at a zero tensor). Either way the plan records of 5.1 (`two_points`, `one_point`), 5.2 (`PriceSystem.eq_finiteModel`) and 5.3 (`PriceSystem.descend`, the embedding) say the same. Tested on the instance: with equality on nonzero tensors, H above is the zero system and H = π*H̄ holds; with the normalisation, H above is not a price system.

**Summary.** The one finding of the second review (the zeroth power in rule (R6)) and its six smaller remarks are all repaired, and the repaired passages survive recomputation. One finding remains, in the part of Layer 5 that no earlier table covered with computed values: prices are left free at zero tensors, but 5.1–5.3 assert equalities and uniqueness of price systems as functions, and these fail on an explicit two-point example. The repair is one sentence in the Conventions (or a normalisation in 5.1) and the matching words in three plan records. There are one small correction and two format notes, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

Source independence: 24 passages compared with 6 sources (OAI26, OAI26lib, CHNVZ25, Str87, SS07, Fri21 through the second review's reading), none shared beyond formulas the mathematics forces (Strassen's weights in 3.5, the exponents and the two quadratic identities of 7.2); the two closest sentences are in N01; largest share OAI26, 23 of 41 locators in the layers; contents compared with OAI26 Sections 2–5: independent (Layers 1, 4, 5 draw on its 2.1–2.2, Layer 2 on its 2.4, Layer 3 on its Lemma 2.1 only, Layers 7–8 on its 5.1–5.2, Layers 6 and 9 on nothing in it; Layer 2 stands before Layers 4–5 because 4.2 needs 2.2, and Layer 7 before Layer 8 because 8.3 needs 7.1).

Research link: Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on asymptotic spectra; Layers 4–5 and 7–8 are the elementary part of the unrefereed preprint OAI26 (2026); Layers 6 and 9 have no written source. Rests on the sources, which I read.

## C01 — The second paragraph of "Downstream consumers" writes this roadmap's sections in the notation the rest of the text uses for other roadmaps' sections

"AsymptoticSpectra 2.1 as the strict form of its duality", "BilinearComplexityAndBorderRank 3.4", "IntegralGeometryOfConvexBodies 8.3" and "MatroidOptimization 7.1 and 7.3" (line 812) mean sections 2.1, 3.4, 8.3, 7.1 and 7.3 of this roadmap, which those roadmaps could cite. Everywhere else "AsymptoticSpectra 1.2" means section 1.2 of AsymptoticSpectra, and read that way the four pointers are wrong: AsymptoticSpectra 2.1 on main is "Graphs and Zuiddam's theorem", BilinearComplexityAndBorderRank has no 3.4 and IntegralGeometryOfConvexBodies no 8.3. "AsymptoticSpectra could cite 2.1 here as the strict form of its duality, and 3.5 next to its matrix multiplication tensor; …" removes the ambiguity.

## N01 — Two sentences stay close to OAI26 and could be reworded

The first sentence of the convention "Labels and wires" follows the opening sentence of OAI26 Section 2.2 clause by clause (OAI26 line 281); 1.2 already has the roadmap's own form ("the unit tensor ⟨q⟩ on S padded to J"), which would do there too. The last sentence of step 2 of 8.2 shares its skeleton with OAI26 lines 1206–1207 (proof of Lemma 5.4). Both are short and largely forced; would you rephrase them as the second review asked for step 3 of 7.2?

## N02 — Step 5 of 8.3 points at step 2 where it uses step 1

"so steps 2 and 4 give D(K + T + (−T)) = D(K) + 2W(T)" (line 728) uses that D depends only on the hull (step 1, applied to D) and segment additivity (step 4). "Steps 1 and 4, for D" is what is meant.

## Questions for the author

- In 8.3, the non-example without (i) lives on four points, not on a convex set. Is there a monotone, intersecting submodular function on the finite subsets of a convex C with (ii) and (iii) that is not W? I found none and could not exclude one (carried over from the second review; not a finding).

## Verified sound

**Repairs of the second review, item by item.**

- F01 (the zeroth power in (R6)): repaired. 6.3 now reads "some power T^⊗n with n ≥ 1 is an ordinary sum of at most 2^(εn) placed tensors", the route says "(n ≥ 1 turns εN_k into at most εnN_k)", a Check *Exponent* gives the n = 0 instance, and the plan record of 6.3 has `1 ≤ n (for R6)`. Recomputed below.
- C01 (consumers named as owners): repaired. "ArithmeticTensorPrices and ArithmeticTensorPricesPartII are planned roadmaps … that build on this one", and the scope says prices over valued and number fields "are outside this roadmap too; they are the subject of the two planned roadmaps".
- C02 (sections without a locator): repaired. Conventions: "1.6, 6.1–6.5, 9.1, 9.2 and 9.3 cite no published source: their statements and routes are given here in full (at 1.6 OAI26lib has a form of the statement, and at 9.3 Str91 is background)." True of each named section.
- C03 (original routes): repaired. "The routes of 3.3 and of steps 2, 7 and 8 of 8.3 are likewise original to this roadmap and proved here in full." I compared with the proof of OAI26 Theorem 5.3 (OAI26 lines 1142–1180): it has hull invariance, Minkowski sums, segments, triangles and density, and reaches the inhomogeneous case through endpoint limits, not through a blow-up or a right derivative.
- N01 (process words in manifest and plan): repaired; neither file has "filed" any more.
- N02 (needs lines): repaired. 3.3 needs "Mathlib `linearIndependent_algebraMap_comp_iff`", opened at the pin (below); 5.2 needs "1.2, 4.2, 4.4, 5.1"; 2.1 step 2 now says "By AsymptoticSpectra 1.2".
- N03 (wording of 7.2 step 3): repaired; the step now starts from the target equation and the exponent count of the first Check.

The repaired pattern (an exponent that may be 0) was looked for again: the upper price says "all large n", 2.1 "every n" with k ≥ 1, 2.2 "m ≥ 1", 3.1 and 3.3 "n ≥ 1", 9.2 "all large w". No other statement needs a bound.

**Dependency check**, run on the design README:

    candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line. The four suppliers are on main. No supplier gap, no supplier addition, no `set_option`, no machine path, no LaTeX delimiters, no computational algorithm, no layer named after a source's section.

**Adversarial pass** (values computed in this round: the fifteen sampled targets, the sections the second review's table did not cover, the changed passages, the headlines and the finding).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 grouping | inclusion {1,2} → {1,2,3}, T = U = ⟨1⟩; merging 2, 3; E_13(2) against E_12(2) | σ_*(T ⊕ U) = E_12(2), σ_*T ⊕ σ_*U = ⟨2⟩ on three parties, ranks across {3}: 1 and 2; both wires group to ⟨2⟩, ranks across {3}: 2 and 1 | true | none |
| 1.2 labels and wires | E_12(2) ⊗ E_23(2); S = {a}; contraction at b; triangle | ranks 2, 4, 2; all-ones vector ≈ ⟨1⟩; Σ_i [i_a = i][i = i_c] = [i_a = i_c]; party 0 holds (i, j), wires 0–1, 1–2, 2–0 carry j, k, i | true | none |
| 1.4 (a)–(c) | leg i₀ moved from a to b; m = 1; T₂ = −T₁; no party | Σ_k T(…, k, …)[k = wire index] puts the index at b; reflexivity; zero is a restriction; at the pin the direct sum with no party adds the two scalars, so "nonempty" is cautious, not needed | true | none |
| 1.5 multiplexing | U_i = A⁽ⁱ⁾·T, maps (v ⊗ e_i) ↦ A⁽ⁱ⁾_p v; e₀ ⊗ e₀, e₁ ⊗ e₁ under ⟨1⟩; S = J | image of Σ_i T ⊗ e_i^⊗J is Σ_i U_i; sum ⟨2⟩ has rank 2 > 1 = rank ⟨1⟩, and ⟨1⟩ ⊗ Δ_J(2) ≈ ⟨2⟩; outside S the common matrix acts on dimension 1 | true | none |
| 1.6 slice restriction (used by 4.5) | slices of the product; C = ∅; ℤ, scalar 2 | slice at (k, γ, k′, β′) is column γ of T_k times row β′ of T_k′, spanning V_B ⊗ V_C ∋ T_k″; T ≤ T ⊗ vector; 2 ∉ 4ℤ | true over a field | none |
| 2.1 strict comparison (headline; step 2 changed) | margin; ⟨2⟩, ⟨3⟩; n = 0 | (ℓ+1)φ(a) ≤ ℓφ(b) + r − (ℓ+1)η ≤ ℓφ(b); 8 ≤ 9; k ≥ 1 covers n = 0; pinned `asympLE` is `aⁿ ≤ ⟨2^f(n)⟩·bⁿ` for every n | true | none |
| 3.1 span and curve lemmas | N = 2, n = 2; a(t) = (1, t) over ℚ; 𝔽₂; N = 0; characteristic p | dim 3 ≤ 9; 3 − 3 + 1 = 1, 3 − 6 + 3 = 0, 3 − 12 + 9 = 0; {(1, 1)} closed, (0, 1) outside; C(n − 1, n) = 0 ≤ 1; invariants have the orbit sums as basis in every characteristic | true | none |
| 3.3 border restriction (headline; step 4 changed) | S = ⟨2⟩, format (2,2,2); 𝔽₂ ⊆ 𝔽₄ | C(n+3, n)³ = 64 at n = 1; entry of A^⊗n at (r, c) is Π_t A[r_t, c_t], a monomial of the multiset of positions; a K-vector in the E-span of K-vectors is in their K-span | true | none |
| 3.5 | weights; h = 1, 2, 3, 4, 5 | a + b + c = (i + j + k − q)² with x = i − q; maxima 1, 3, 7, 12, 19 = ⌈3h²/4⌉; |Φ_(h−1)| = 1, 3, 6, 10, 15 = C(h+1, 2) | true | none |
| 4.1 prices | cut rank; average over {1}, {2} on three parties; square | rank(T + U) ≤ 2·max; ranks (N, 1), (1, N), (N, N): (log₂ N)/2 against log₂ N; √2, √2, 3 ≠ 2√2 | true | none |
| 4.2 normalisation (headline) | T = U = ⟨1⟩; δ = 0; converse with c = 0 | P_k ≈ ⟨C(n, k)⟩, Σ = 2ⁿ; max_k term ≥ (F(T) + F(U))ⁿ/(n+1); tree of depth ⌈log₂(n+1)⌉; 0 ≤ H ≤ H(⟨R⟩) = 0; zero function, scale 0 | true | none |
| 4.3 laws | cut across A; tree through S; one party | δ(S) = 1 iff S meets both sides; some edge crosses; price 0 | true | none |
| 4.4 subsets and sums | ⟨m⟩ = Σ e_i ⊗ e_i; T_i = T, m invertible; δ_H(S) = 0 | log₂ m = log₂ Σ 2⁰; H(T) < H(T) + δ·log₂ m; all terms vanish | true | none |
| 4.5 closure and slice inequality | scale 0 with A ⊆ {0} and with a nonzero member; b < 0; B = ∅; E_bc(2) | closure of {0} is {0}; b ≥ H(T) = 0; A has no nonzero member; H(T) ≤ H(T) + 0; triangle inequality | true | none |
| 5.1 price systems, Checks | X = {a, b}, d = 0 or ℓ, H = 7 at zero tensors | a price system; not zero; a second system beside ℓ·log₂ rank | false as equalities of functions | R01 |
| 5.2 finite models | J = {0, 1}, rank; cut model; δ(X) = 0 | d_F(0, 1) = 1, system c·log₂ rank; cut pseudometric; H_S = H_X on padded tensors = 0 on nonzero tensors | true on nonzero tensors | R01 |
| 5.3 constructions | f(S) a point with f(S′) not; the instance of R01 | one-site tensor has price 0 on f(S′), so (i) holds; (π*H̄)_{a,b} ≡ 0 ≠ H at a zero tensor | (a)–(c) true; (d), (e) true on nonzero tensors only | R01 |
| 6.3 (R6) (changed) | E_ab(2), d = 1: n = 0; n ≥ 1 with p = 0; cost and bits | one summand of price 0, conclusion 1 ≤ 0; 2ⁿ ≤ 2^(2εn) fails for ε < 1/2; ((p+ε)n + ε)N_k ≤ (p+2ε)nN_k, εnN + εN ≤ 2εnN | true with n ≥ 1 | none |
| 6.4 (R10), 6.5 (headline) | integration over ρ; n = 2, q = 3, α = (1,0,2), β = (0,1,0) | D·log₂ R_k ≤ cost; letters 1, 2, 0 accepted, E = 1 = Σ(β_i − β₀)²; c_(q^k)/k = L·log₂ q + (L − d(f_n, f₀))·log₂(n+2)/k | true | none |
| 7.1 | B = I ∪ {z}; telescoping over B ∖ A; tree lengths; leaves x ≠ y | A ∩ B = I, A ∪ B = A ∪ {z}; increments sum to f(B) − f(A ∩ B); len(span A ∪ span B) = f(A) + f(B) − len(span A ∩ span B); d(x, y) > 0 | true | none |
| 7.2 (b) (step 3 changed) | r = 2, q = 2; general exponents; both specialisations | exponents 1 − h + v₁, 1 − v₂, g with sum 2 + g − h + v₁ − v₂ ∈ [0, 4]; maximum 2r(q−1) = L − 1; (g−h)² = g² − h² − 2hΣv_j + 2(r−1)hv₁ on the support; Σ(v_j − v₁)² = Σv_j² − (r−1)v₁² when Σv_j = (r−1)v₁ | true | none |
| 7.3 | T = Δ_A(q); cut model | δ(A ∪ z) − δ(A) ≤ δ(I ∪ z) − δ(I); cases δ(S ∩ S′) = 1 (then 2 ≤ 2) and = 0 with δ(S ∪ S′) = 1 (one of S, S′ meets both sides) | true | none |
| 8.1 W | segment, d = 1, 2; square; tetrahedron; cube | c₁·(1/2) = 1; π·(1/π) = 1; 2; 6·1.9106/(2π) = 1.8245; 12·(π/2)/(2π) = 3 | true | none |
| 8.2 density | step 2 limit; b; hemispheres; D = 1; segments | 0 if ⟨v, u⟩ > 0, max(0, ⟨w, u⟩) otherwise, bound ‖w‖; b′ = 2Φ − 1, b″ = 2φ, b(0) = √(2/π); ν(B) = −ν(−B) = 0 for B in the open hemisphere; (1, 0), (0, 1) from {0, 0, ±1}; cos³θ = (3cos θ + cos 3θ)/4 | true | none |
| 8.3 five laws (headline) | steps 1–8 redone; Q_k; normal cones; diameter; star; tetrahedron | range of three numbers = half the sum of |differences|, so conv(T − T) = Σ[0, e_i]; N·D(K + {0, v}) − (N−1)·D(K) ≥ N‖v‖; s_k^t + hR(s_j − s_k) = y + t[(1 − hR/t)(s_k − y) + (hR/t)(s_j − y)]; integrand max(0, ⟨s_k − y, u⟩ − R·h) → ⟨s_k − y, u⟩ on N_k; √3 + 1 > 2; 1/2 + 0.0774 = 0.5774, 1.577 against 1.5; 2 against 1.8245 | true | none |
| 9.1 | binor identity at all 16 points | supports {0000, 0101, 1010, 1111}, {0000, 0110, 1001, 1111}, {0101, 0110, 1001, 1010}; 1 = 0 + 1 at 0101, 0 = 1 − 1 at 0110, 1 = 1 + 0 at 0000 | true | none |
| 9.2 four-point criterion (headline) | cuts {1,3}, {1,2}, {1}; counting; square | (0, 2, 2), (2, 0, 2), (1, 1, 1); F(X_k) ≤ max(F(Y₁), F(Y₂))^k ≤ F(Z_k) < 2F(Z_k); K₀·2^k·(2(k+1))^(w/k) ≤ 2^(w/D); 2√2 > 2 | true | none |
| 9.3 | cut across {a}; ⟨n, n, n⟩ | s = 1, θ = (1, 0, 0); n^(2(θ_a + θ_b + θ_c)) = n² | true | none |

**Library declarations opened at the pins.** Mathlib: `linearIndependent_algebraMap_comp_iff` (`Mathlib/LinearAlgebra/LinearIndependent/BaseChange.lean`; commutative rings R, S with `FaithfulSMul R S` and `IsDomain S`, vectors `ι → ι' → R` with `ι'` finite, as the contract describes), `MvPolynomial.zeroLocus` and `MvPolynomial.vanishingIdeal` (`RingTheory/Nullstellensatz.lean`; the zero locus is taken in a field K over the coefficient field k, which is what 3.3 needs for E ⊇ K), `Polynomial.eq_zero_of_infinite_isRoot`, `Lagrange.interpolate`, `Sym.card_sym_eq_choose`, `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag`, `finPiFinEquiv`, `Fintype.equivFin`, `Matrix.rank`, `Metric.gromovProduct` with its two lemmas, `SeparationQuotient.instMetricSpace`, `geometric_hahn_banach_closed_point`, `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`, `ProbabilityTheory.gaussianReal`, `Nat.unaryCast`, `stdOrthonormalBasis`. Tau Ceti: `TauCeti.CoordTensor` (fields `dim`, `coeff`; `0` has dimension 0 everywhere; `+` is the direct sum, which adds the two scalars when there is no party; `*` the Kronecker product), `restrictLE`, `restrictLE_refl`, `restrictLE.trans`, `restrictLE.add`, `restrictLE.mul`, `antisymmRel_restrictLE_of_coeff_eq`, `restrictLE_unaryCast_iff`, `tensorRank`, `tensorRank_eq_sInf_restrictLE_unaryCast`; `HasBorderDecomposition`, `borderRank`, `borderRank_le_tensorRank`; `TauCeti.IsStrassenPreorder`, `isStrassenPreorder_le`; `TauCeti.asymptoticSpectrum` (maps to ℝ preserving `+`, `*`, `1` and monotone), `AsymptoticSpectrum.map_eq_of_antisymmRel`, `map_unaryCast`, `map_npowRec`; `TauCeti.asympLE`; `TauCeti.IsSubmodular`; `StrongDual.exists_unique_vectorMeasure_regular`. All exist in the files the contracts name. The pinned Tau Ceti has no grouping, flattening rank, degeneration, strict comparison or intersecting submodularity of its own, so nothing of this roadmap is already there.

**Supplier citations, resolved on main in this round.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (step 2, changed) | AsymptoticSpectra 1.2 | yes | yes | `asympLE_iff_forall_mem_asymptoticSpectrum` |
| 2.1 | AsymptoticSpectra 1.1, 1.3 | yes | yes | `isCompact_asymptoticSpectrum`, `abstractRank` in 1.3 |
| 1.1, 2.2, 4.2, 6.4 | AsymptoticSpectra 3.1 | yes | yes | `isStrassenPreorder_restrictLE`, `abstractRank_restrictLE` |
| 1.1, 5.1, 6.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank`, `flatRank_mem_asymptoticSpectrum`, `asymptoticSpectrum_restrictLE_fin_two` |
| 1.2, 3.5 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor` |
| Conventions | AsymptoticSpectra, Conventions "Junk values" | yes | yes | |
| 3.4 | BilinearComplexityAndBorderRank 2.1, 2.3, Conventions "Parties" | yes | yes | `IsBorderDecomp`, `isBorderDecomp_spec`, `wTensor`, `tensorRank_wTensor` |
| 8.1, 8.3 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes | yes | all nine declarations named; `surfaceArea_eq` needs interior points and d ≥ 1, used in the plane of a nondegenerate triangle; 5.3 gives V₁ = (dκ_d/(2κ_(d−1)))·w for d ≥ 1 |
| 8.1, 8.3 | MeanWidthAndCauchyFormulas §1.1, §3.1 | yes | yes | `realSupportFunction_spec`, `meanWidth_spec` |
| Scope | ContinuumRandomTrees 1.3, CATZeroSpaces, InjectiveMetricSpacesAndTightSpans, L1MetricsAndTheCutCone, MatroidOptimization | yes | yes | named as non-suppliers only; all on main |

**Sampled locators, read at the text.** OAI26 (printed page numbers are its running heads): Sections 2.1–2.2, grouping of factors and indices (pp. 7–8; lines 260, 303) for 1.1; diagonals and wires (p. 7; line 281) for 1.2; moving an index by a wire before display (2.2) and ordinary sums as restrictions of direct sums (pp. 8–9; lines 304, 345) for 1.4; the shared label choosing the evaluation point in the proof of Proposition 5.2 (p. 24; line 1078) for 1.5; the paragraph on normalisation on subsets (p. 8; line 320) for 4.2; display (2.3) (p. 9; line 357) for 4.4; Lemma 2.1 (p. 9; line 360) for 4.5; the form δ(S)·log₂ F_S on finite sets (p. 8; line 315) for 5.2; Proposition 5.2 (pp. 23–24; line 1051) for 7.1 and 7.3; Lemma 5.4 (p. 26; line 1200) for 8.2; Theorem 5.3 (pp. 25–26; line 1139) for 8.3; the square example of Section 1.1 (p. 2; line 87) for 4.1. CHNVZ25 Lemma 2.3 and the count in the proof of Theorem 2.2 (Section 2.2; lines 375, 394), over an arbitrary field (line 323), for 3.1. Str87 Lemma 6.5 (p. 437, proof to p. 438), Theorem 6.6 (p. 438, with the same weights and ⌈3h²/4⌉) and Corollary 6.7 (p. 439) for 3.5. SS07, the triangle theorem and the approximation criterion (pp. 2–3) and Theorem 2 (pp. 3–4) for 8.2. OAI26lib, file EuclideanPrice.lean: a structure of the five laws on a subset of a real normed space, for 8.3. 9.1 has no locator and says so in the Conventions. No locator is flagged as unverified in the plan or the manifest, and every manifest entry is certified. Every sampled locator holds.

Downstream use: four-point criterion (9.2; the README's last headline), 5 clauses: crossing tensor and square terms → 9.1; cheap resolutions → 9.2, definition; spectral point on four parties → Conventions with AsymptoticSpectra 1.2 and 3.1; wire pseudometric d_F → 4.1, 4.3; four-point condition → Conventions.
Downstream use: five laws for a price system (8.3, consequence; headline), 7 clauses: price system on C → 5.1; shared-bit price → 5.1; monotone → 7.2(a); intersecting submodular → 7.1, 7.3; pairs and triangle bound → 5.1(ii), 7.4; joint convexity → hypothesis, stated as one; W → 8.1.
Downstream use: a price system and its maps (the plan's consumer uses 5.1–5.3), 4 clauses: prices on finite sets → 4.1; compatibility and wire condition → 5.1(i), (ii); pull-back and quotient → 5.3; equality of two price systems → no provider as written (R01).
Downstream use: upper price of a placed tensor (the plan's consumer), 4 clauses: placed tensor and grouping → 1.1, 1.3; wire system, exact and short supply → 6.1; infimum over a nonempty set → 6.1, format bound; rules → 6.2–6.5.

**Duplication audit.** Searched by object over main and the open roadmap heads: intersecting submodular, price system, placed tensor, upper price, crossing tensor, combinatorial degeneration, strict comparison and Positivstellensatz, degeneration of tensors, border restriction, triangle support functions, asymptotic subrank. No roadmap states any of them; AsymptoticSpectra lists degeneration, border rank, the asymptotic subrank of tensors and Fritz's Positivstellensatz as not treated; BilinearComplexityAndBorderRank owns approximate decompositions, border rank and W, which are cited and not restated; the four-point condition of ContinuumRandomTrees 1.3 is named and not redefined. No second copy on main, no open pull request changes this roadmap, drops an id it cites, or defines one only in a revision. The two planned consumers are on neither main nor an open pull request; the text now says "planned".

Overlap check: read AsymptoticSpectra, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GroupTheoreticMatrixMultiplication, IntegralGeometryOfConvexBodies; nothing shared.

Source independence: 24 passages compared with 6 sources (OAI26, OAI26lib, CHNVZ25, Str87, SS07, Fri21 through the second review's reading), none shared beyond formulas the mathematics forces; the two closest sentences are in N01; largest share OAI26, 23 of 41 locators in the layers; contents compared with OAI26 Sections 2–5: independent.

Research link: Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on asymptotic spectra; Layers 4–5 and 7–8 are the elementary part of the unrefereed preprint OAI26 (2026); Layers 6 and 9 have no written source. Rests on the sources, which I read.

## Not verifiable

- Elaboration: not available in this lane, and a design has no `Suggested.lean`.
- The files of OAI26lib other than EuclideanPrice.lean, among them SliceRestriction.lean, cited at 1.6 as context.
- Fri21, Str88, Str91, CVZ23 and CVZ19 were not reopened in this round (none is in the sample); their locators stand on the second review's reading.
- ArithmeticTensorPrices and ArithmeticTensorPricesPartII: no text of either could be read, so what they will cite was not checked.
- Ownership against open pull requests was checked through the search of their heads and by reading the scope of the five closest roadmaps, not by reading each open roadmap.

## Source issues

- none

## For the human reviewers

- Scope: Layers 4–5 and 7–8 follow OAI26, an unrefereed preprint by "OpenAI" dated November 24, 2026; Layers 6 and 9 (upper price, four-point criterion) cite no published source (`design/README.md`, Conventions, "Sources").
- Scope: the routes of 3.3, 6.5 and 8.3 (steps 2, 7, 8) are proofs written in the design itself; three reviews recomputed them, no referee has.
- Licence: OAI26 and OAI26lib are recorded as `author-page` for a corporate author, Apache-2.0 by the manifest's note (`sources.toml`); I did not read the repository's licence file.
- Licence: the five laws of 8.3 are the fields of the structure `DiagonalPriceLawsOn` in OAI26lib, file EuclideanPrice.lean; a later `Suggested.lean` stating them should be compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e1fad3ccafd72dfcca13cf82538519ce774cc83f", "job": "REV-DESIGN-SpectralPointsOfPlacedTensors~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
