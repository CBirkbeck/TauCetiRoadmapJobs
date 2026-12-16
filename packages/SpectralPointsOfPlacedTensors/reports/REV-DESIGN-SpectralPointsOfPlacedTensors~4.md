<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36311#issuecomment-7781763814 -->
Review (claude) of 2731a64

Verdict: accepted

**Source independence:** 15 passages compared with 4 sources (OAI26, CVZ23, Fri21, Str91), none shared beyond statements the mathematics forces (the exponents and the two quadratic identities of 7.2, the difference quotient of 8.2); largest share OAI26, 26 of 45 source mentions in the layers; contents compared with OAI26 Sections 2 and 5: independent (Layers 1, 4, 5 draw on its 2.1–2.2, Layer 2 on its 2.4, Layer 3 on its Lemma 2.1 only, Layers 7–8 on its 5.1–5.2, Layers 6 and 9 on nothing in it; Layer 2 stands before Layers 4–5 because 4.2 needs 2.2, and Layer 7 before Layer 8 because 8.3 needs 7.1).

**Research link:** Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021), Christandl–Vrana–Zuiddam (2019, 2023) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on asymptotic spectra; Layers 4–5 and 7–8 are the elementary part of the unrefereed preprint OAI26 (2026); Layers 6 and 9 have no written source. Rests on the sources, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the third review (equalities of price systems at zero tensors) is repaired by normalising price systems at zero tensors, and the repaired passages, the fifteen sampled targets and the headlines survive recomputation. I found no false statement, no missing hypothesis and no unowned prerequisite. There are two small corrections and one format note, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

Source independence: 15 passages compared with 4 sources (OAI26, CVZ23, Fri21, Str91), none shared beyond statements the mathematics forces (the exponents and the two quadratic identities of 7.2, the difference quotient of 8.2); largest share OAI26, 26 of 45 source mentions in the layers; contents compared with OAI26 Sections 2 and 5: independent (Layers 1, 4, 5 draw on its 2.1–2.2, Layer 2 on its 2.4, Layer 3 on its Lemma 2.1 only, Layers 7–8 on its 5.1–5.2, Layers 6 and 9 on nothing in it; Layer 2 stands before Layers 4–5 because 4.2 needs 2.2, and Layer 7 before Layer 8 because 8.3 needs 7.1).

Research link: Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021), Christandl–Vrana–Zuiddam (2019, 2023) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on asymptotic spectra; Layers 4–5 and 7–8 are the elementary part of the unrefereed preprint OAI26 (2026); Layers 6 and 9 have no written source. Rests on the sources, which I read.

## C01 — The closing sentence of the definition in 5.1 leaves out the clause on single points, and read alone it admits a nonzero system on a one-point space

The definition opens by giving "to every single point the zero function", but its last sentence (line 416) says that formally a price system is a function on pairs (S, T) "vanishing at zero tensors and satisfying the two conditions". An implementer who formalises that sentence gets more systems than the definition has. On X = {a}, let H_S(T) = 5 for every nonzero T and 0 for every zero T, for S = ∅ and S = {a}. It vanishes at zero tensors; condition (i) has only the cases S = S′ and ∅ ⊆ {a}, where it reads 5 = 5; condition (ii) is empty. So the formal description is met, against the second Check of 5.1 ("a one-point space carries only the zero system"). With at least two points the clause is forced by (i) (a one-site tensor padded to a pair is ≈ ⟨1⟩, of price 0), so only the one-point space, and the empty one, are affected.

The smallest change is to carry the clause into that sentence: "…vanishing at zero tensors, vanishing identically when S has at most one point, and satisfying the two conditions". Tested on the instance: the function above is then excluded, and the Checks of 5.1 hold as written.

## C02 — Step 2 of 8.2 calls both maxima support functions of degenerate triangles, and the first is not one

In step 2 of the route of 8.2 (line 698), max(0, ⟨v, u⟩, s⟨w, u⟩) is the support function of the triangle {0, v, sw}, which is nondegenerate whenever v and w are linearly independent (v = e₁, w = e₂, s = 1 gives the triangle 0, e₁, e₂). Only the second, max(0, ⟨v, u⟩), belongs to a degenerate triangle, the segment {0, v, v}. Nothing depends on it, since the span in the statement contains all triangles, "degenerate ones included"; "Both maxima are support functions of triangles, the second a degenerate one" says what is used.

## N01 — The plan record of 5.1 lists 4.1, 4.3 and 4.4 as prerequisites, while the README's needs line has 4.1–4.4

The first Check of 5.1 and the Check on two points at distance 0 both use 4.2; the plan record would say so with `target:4.2` added.

## Questions for the author

- In 8.3, the non-example without (i) lives on four points, not on a convex set. Is there a monotone, intersecting submodular function on the finite subsets of a convex C with (ii) and (iii) that is not W? Carried over from the earlier rounds; I found none and could not exclude one. Not a finding.

## Verified sound

**Repairs of the third review, item by item.**

- F01 (equalities of price systems at zero tensors): repaired. 5.1 now reads "a price H_S on S over K (4.1) that takes the value 0 at every zero tensor on S", with "*Extensionality:* two price systems on X whose prices on each finite S agree at every nonzero tensor are equal, since both vanish at zero tensors"; 5.2 gives the finite model "H_S(T) = 0 for zero T" and closes "by extensionality (5.1)"; 5.3 opens its routes with "grouping is a bijection of coordinates, so it sends zero tensors to zero tensors", and treats the one-point quotient ("the tree bound gives δ(S) = 0, so H_S vanishes on nonzero tensors (4.2), as (π*H̄)_S does"). The Conventions say "A price system, by contrast, takes the value 0 at every zero tensor (5.1)". The plan records of 5.1–5.3 say the same, with the new entry for extensionality and the test on the value at zero tensors. Recomputed below on the instance of the finding. C01 above is what is left of the pattern.
- C01 (consumers written like supplier citations): repaired. "AsymptoticSpectra could cite 2.1 here as the strict form of its duality, and 3.5 next to its matrix multiplication tensor; BilinearComplexityAndBorderRank could cite 3.4 here …".
- N01 (two sentences close to OAI26): repaired. The convention now reads "Δ_S(q), for q ≥ 1 and a nonempty set S of parties, is the unit tensor ⟨q⟩ on S padded to the whole party type (1.2)", and step 2 of 8.2 ends with the roadmap's own derivation from max(0, x) + max(0, −x) = |x|. Compared again with OAI26 lines 281 and 1202–1207: no shared run.
- N02 (step 5 of 8.3): repaired. "So step 1 (for D) and step 4 give D(K + T + (−T)) = D(K) + 2W(T)", with the hull identity now justified by the two support functions.

The repaired pattern (a claim that a price or a price system equals, vanishes or is unique) was looked for in the rest: 4.2 and 4.4 say "on nonzero tensors"; 4.5 and 7.2 bound prices of nonzero tensors only; Layer 6 declares all placed tensors nonzero; 7.4 and 9.3 use finite models on nonzero tensors. No other statement needs the qualifier.

**Dependency check**, run on the design README:

    candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line. The four suppliers (AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies, MeanWidthAndCauchyFormulas) are on main. No supplier gap, no supplier addition, no `set_option`, no machine path, no LaTeX delimiters, no pull-request number, no computational algorithm, no layer named after a source's section.

**Adversarial pass** (values computed in this round: the changed passages, the fifteen sampled targets and the headlines; the rows of the third review's table for 1.1, 1.4–1.6, 3.5, 4.5, 6.4 and 7.1 carry computed values and were relied on, after I redid 1.6, 6.4 (R10) and 7.1 by hand).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 definition (changed) | X = {a, b}, d = 0, H = 7 at zero tensors; X = {a}, H = 5 on nonzero tensors at ∅ and {a} | first: excluded by the new clause; second: meets "vanishing at zero tensors and the two conditions" ((i): 5 = 5), excluded only by "to every single point the zero function" | definition right; its formal summary incomplete | C01 |
| 5.1 Checks (changed) | d(a, b) = ℓ > 0; d = 0; one point; H at ∅ | pair: ℓ·log₂ F with F = rank, H(E_ab(2)) = ℓ, H(0) = 0; H_∅(c) = H_pair(c padded) = ℓ·log₂ 1 = 0; d = 0: scale 0, so 0 everywhere | true | none |
| 5.2 finite model and converse (changed) | J = {0, 1}, F = rank, c; one-party S; c = 0; δ(X) = 0 on a point and on two points | H(E_01(2)) = c = c·d_F(0, 1); nonzero one-party T padded ≈ ⟨1⟩, value c·log₂ 1 = 0, as the definition asks on single points; c = 0: pseudometric 0 and zero system; δ(S) ≤ δ(X) = 0 gives 0 on nonzero tensors | true | none |
| 5.3 (b), (d), (e) (sampled; routes changed) | f(S) a point with |S| = 2; X = {a, b, c}, d(a, b) = 0, others 1, T = E_ac(2) ⊗ E_bc(2), rank model on the quotient | (f*H)_S ≡ 0 is a price; π_*T is the 4 × 4 identity on {ā, c}, H̄ = log₂ 4 = 2; H_S(T) = 2 after moving the leg at b to a at cost d(a, b)·1 = 0; zero T: 0 = 0 | true | none |
| 4.4 (sampled; changed) | ⟨m⟩ = Σ e_i ⊗ e_i with H = log₂ rank; δ_H(S) = 0 with H = 7 at zero tensors | log₂ m = log₂ Σ 2⁰; padded price 0 on nonzero tensors, 7 at zero tensors, so "on nonzero tensors" is needed and present | true | none |
| 8.2 step 2 (changed) | v = e₁, w = e₂: u = e₂, u = e₁, u = −e₁; x = 3, −2 | quotient (max(0, 0, s) − 0)/s = 1 = max(0, 1); (max(0, 1, 0) − 1)/s = 0; (0 − 0)/s = 0 = max(0, 0); bound max(0, s⟨w, u⟩)/s ≤ ‖w‖; 3 + 0 = 3, 0 + 2 = 2; {0, e₁, e₂} is not degenerate | limit and conclusion true; label wrong | C02 |
| 8.2 steps 3–5 | b(t) = E|g + t|; hemispheres | b″ = 2φ, φ(t) = (2π)^(−1/2) Σ (−1)^k t^(2k)/(2^k k!), all even coefficients nonzero; k = 0 gives ν(sphere) = 0; ν(B) = −ν(−B) = 0 for B in {⟨v, ·⟩ < 0} | true | none |
| 8.3 step 5 (changed) | values α ≥ β ≥ γ, α ≥ γ ≥ β, β ≥ α ≥ γ of ⟨a, u⟩, ⟨b, u⟩, ⟨c, u⟩ | Σ max(0, cyclic differences) = α − γ, α − β, β − γ: the range each time; then D(K) + 2W ≤ D(K + T) + W ≤ D(K) + 2W | true | none |
| 8.3 five laws (sampled, headline) | steps 1–4, 6–8 redone; diameter; star; tetrahedron | step 3: D(K + K′) ≤ D(2K)/2 + D(2K′)/2; step 4: N·D(K + {0, v}) − (N − 1)·D(K) ≥ N‖v‖; step 7: s_k^t + hR(s_j − s_k) = y + t[(1 − hR/t)(s_k − y) + (hR/t)(s_j − y)]; step 8: integrand max(0, ⟨s_k − y, u⟩ − R·h) → h_(S−y) on N_k; √3 + 1 > 2; 1/√3 − 1/2 = 0.0774 > 0, 1.577 against 1.5; 3/2 + 3/2 − 1 = 2 against 6·1.9106/(2π) = 1.8245 | true | none |
| 1.2 labels and wires (sampled) | E_12(2) ⊗ E_23(2); S = {a}; mmTensor | flattening ranks 2, 4, 2; all-ones vector ≈ ⟨1⟩; coordinate 1 iff j = j′, k = k′, i = i′ | true | none |
| 2.1 strict comparison (headline) | steps 2–5; n = 0; ⟨2⟩, ⟨3⟩ | pinned `asympLE`: aⁿ ≤ ⟨2^f(n)⟩·bⁿ for every n with f(n)/n → 0; ((ℓ+1)/ℓ)ⁿ beats 2^f(n); ⟨N⟩a^((q+1)n₀) ≤ b^(qn₀)·⟨N⟩a^n₀ ≤ ⟨N⟩b^((q+1)n₀); a⁰ = 1 ≤ k; 8 ≤ 9 | true | none |
| 2.2 strict comparison for tensors (sampled) | X = 0; two parties; one party | zero X: X^⊗m = 0 ≤ anything; rank multiplicative gives k = 1; on one party ⟨2⟩ ≈ ⟨1⟩, so "at least two parties" is needed | true | none |
| 3.3 border restriction (headline) | d_p e_p = 0; S = ⟨2⟩, format (2, 2, 2), n = 1 | C(n − 1, n) = 0 profiles and T = 0; 4³ = 64 | true | none |
| 3.4 degenerations, border rank, W (sampled) | h = 0; no party, scalar 1/2; W | A(0)·S = T; Σ_i (empty product) = r, so 1/2 = r has no solution and border rank is sInf ∅ = 0 < 1/2; the pinned `HasBorderDecomposition` is Σ_i Π_p A_p(x_p, i) with coefficient t at X^h and 0 below, a degeneration of ⟨r⟩; e₁e₀e₀ + e₀e₁e₀ + e₀e₀e₁ with the third index exchanged is (1,0,1), (0,1,1), (0,0,0), the support of `wTensor` | true | none |
| 4.1 prices (sampled) | cut rank; average over {1}, {2}; square | rank(T + U) ≤ 2·max; ranks (N, 1), (1, N), then (N, N) (rows e₀ ⊗ e_i, i ≥ 1, and e₀ ⊗ e₀ + Σ e_j ⊗ e_j independent): (log₂ N)/2 against log₂ N; √2, √2, √(3·3) = 3 ≠ 2√2 | true | none |
| 4.2 normalisation (sampled, headline) | T = U = ⟨1⟩; zero factor; δ = 0; converse | Σ_k C(n, k) = 2ⁿ; F(T ⊗ 0) = 0 = F(T)·0 and T ⊕ 0 ≈ T, so F meets the pinned `asymptoticSpectrum` (additive, multiplicative, 1 at 1, monotone) on all tensors; max_k term ≥ (F(T) + F(U))ⁿ/(n + 1); depth ⌈log₂(n + 1)⌉; 0 ≤ H ≤ H(⟨R⟩) = 0; F(T + U) ≤ 2·max | true | none |
| 4.3 laws (sampled) | cut across A; direction of the diameter bound; q_i | E_ab(2) ≤ Δ_S(2) by 1.2, so d(a, b) ≤ δ(S); tree: some edge crosses the cut; one leg moved costs d·log₂ q | true | none |
| 6.1 definitions (sampled) | wire; rank one; s = x_i; no wire | exact supply by itself; ⟨1⟩ from the empty system; legs already at s add cost 0; the set of p is nonempty | well defined | none |
| 6.3 (R6)–(R8) (sampled) | (R7) with J = S; (R8) Kraft, soft-max, m = 2; a type whose words cancel | Σ U_i ≤ T ⊗ Δ_S(m), cost w·log₂ m; count·Π 2^(−ℓ_i n_i) ≤ 1, type cost Σ n_i(p − wℓ_i) + wΣ n_i ℓ_i = pn; ℓ_i = (q − p_i)/w ≥ 0 and Σ 2^(−ℓ_i) ≤ 1; ℓ = (1, 1): max + w; a zero type sum is dropped | true | none |
| 6.5 half-perimeter width (sampled, headline) | telescoping; decoding at f_i; n = 1; n = 2, q = 3, α = (1, 0, 2), β = (0, 1, 0) | Σβ_i = α_n + (n+1)β_n − α₀; E = Σ(β_i − β₀)²; letters (a, b) at f_i give β_i = b − a, α_i = a − iβ_i, at most one copy; range (q − 1)(n + 1) < (n + 2)q; L/2 = d(a, b); equations 1 = 1, 2 = 2, 0 = 0 and E = 1; c_(q^k)/k = L·log₂ q + (L − d(f_n, f₀))·log₂(n + 2)/k | true | none |
| 7.2 (b) copying | exponents; both identities; q = 1 | sum r(q−1) + g − h + (r−1)v₁ − Σv_j, maximum 2r(q−1) = L − 1; (g−h)² = g² − h² − 2hΣv_j + 2(r−1)hv₁; Σ(v_j − v₁)² = Σv_j² − (r−1)v₁²; L_m ≤ 2r·q^m | true | none |
| 9.1 crossing tensor (sampled) | binor identity at 0000, 0101, 0110, 0011, 0001; tables | 1 = 1 + 0; 1 = 0 + 1; 0 = 1 − 1; 0 = 0 + 0; 0 = 0 + 0; ε(x₁, x₂) = Σ_i [x₁ = i]·ε(i, x₂), entries 0, ±1; ranks 4^w, 4^w, 1 and at most 4^v, 4^u | true | none |
| 9.2 four-point criterion (sampled, headline) | cuts {1,3}, {1,2}, {1}; counting; transposition (2 3); square | sums 0; 2, 0, 2; 1, 1, 1; F(X_k) ≤ max^k ≤ F(Z_k) < 2F(Z_k); K₀·2^k·(2(k+1))^(w/k) ≤ 2^(w/D); d_(F∘π_*)(1, 3) = d_F(1, 2); 2√2 > 2 | true | none |
| 9.3 three sites (sampled) | cut across {a}; ⟨n, n, n⟩; pinned Gromov product | `Metric.gromovProduct x y z` = (d(x,y) + d(x,z) − d(y,z))/2 = g_x; g = (1, 0, 0), s = 1; n^(2(θ_a + θ_b + θ_c)) = n²; s ≥ 1 from 2δ(J) = 2 ≤ 2s | true | none |

**Library declarations opened at the pins in this round.** Mathlib: `Metric.gromovProduct`, `Metric.gromovProduct_nonneg`, `Metric.gromovProduct_add_gromovProduct₁₂` (`Topology/MetricSpace/GromovProduct.lean`); `linearIndependent_algebraMap_comp_iff` (`LinearAlgebra/LinearIndependent/BaseChange.lean`); `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal`; `Polynomial.eq_zero_of_infinite_isRoot`; `Sym.card_sym_eq_choose`; `Finset.sum_pow_eq_sum_piAntidiag`; `finPiFinEquiv`; `Nat.unaryCast`; `SeparationQuotient.instMetricSpace`; `geometric_hahn_banach_closed_point`; `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`; `ProbabilityTheory.gaussianReal`. Tau Ceti: `TauCeti.IsStrassenPreorder` (its Archimedean field asks ¬ b ≤ 0, as the route of 2.1 arranges; `unaryCast_le_iff` orders the naturals), `TauCeti.isStrassenPreorder_le`, `TauCeti.asympLE`, `TauCeti.asymptoticSpectrum` (additive, multiplicative, 1 at 1, monotone; no separate clause at 0), `TauCeti.CoordTensor.HasBorderDecomposition`, `TauCeti.CoordTensor.borderRank` (an `sInf`, junk value 0), `borderRank_le_tensorRank`, `antisymmRel_restrictLE_of_coeff_eq`, `restrictLE_unaryCast_iff`, `tensorRank_eq_sInf_restrictLE_unaryCast`, `AsymptoticSpectrum.map_eq_of_antisymmRel`, `map_npowRec`, `TauCeti.IsSubmodular` (`Order/Lattice/Submodular.lean`), `StrongDual.exists_unique_vectorMeasure_regular`. All are in the files the contracts name. The pinned Tau Ceti has no grouping, degeneration, price, placed tensor or intersecting submodularity of its own.

**Supplier citations of the changed sections, resolved on main.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 (first Check, reworded) | AsymptoticSpectra 3.2 | yes | yes | `asymptoticSpectrum_restrictLE_fin_two`: on two parties the spectrum is the matrix rank alone |
| Conventions, "Junk values" (extended) | AsymptoticSpectra, Conventions "Junk values" | yes | yes | rank and subrank as `sInf`, `sSup` with junk values |
| Conventions, "Junk values" (extended) | BilinearComplexityAndBorderRank, Conventions "Parties" | yes | yes | with no party the scalar 1/2 has border rank `sInf ∅ = 0` |

The other changed passages (4.4, 5.2, 5.3, 8.2 step 2, 8.3 step 5) cite no other roadmap in their changed text. The unchanged citations were resolved again by name: AsymptoticSpectra 1.2, 1.3, 3.1, 3.2, 3.3 (seven declarations found in the sections cited), BilinearComplexityAndBorderRank 2.1 and 2.3 (`wTensor` has coordinate 1 at (0,0,0), (0,1,1), (1,0,1), as the Check of 3.2 needs), IntegralGeometryOfConvexBodies 1.2–1.4, 2.1, 5.2, 5.3 (eight declarations; 5.3 gives V₁ = (dκ_d/(2κ_(d−1)))·w for d ≥ 1, so c_d = dκ_d/κ_(d−1) against the average support function), MeanWidthAndCauchyFormulas §1.1 and §3.1.

**Sampled locators, read at the text.** OAI26 (its running heads give the printed pages): Section 2.2, diagonals and wires (p. 7; line 281) for 1.2; Lemma 2.2 (pp. 9–10; line 388) for 2.2, where the source assumes X and Y nonzero and the README derives that Y is; Section 2.1, prices (p. 7; line 276), placements (p. 8; line 302) and the square of Section 1.1 (pp. 2–3; lines 87–96, with 3 against 2√2) for 4.1; the paragraph on normalisation on subsets (p. 8; line 320) for 4.2, which treats a spectral point restricted to a subset, the README's statement for a function with a sum constant being its own, as it says; the label law and displays (2.1), (2.2) (pp. 7–8; lines 287–312) for 4.3; display (2.3) (p. 9; line 357) for 4.4; rescaling (p. 8; line 317) and the metric quotient (pp. 8–9; lines 337–341) for 5.3; Theorem 5.3 (pp. 25–26; line 1139) for 8.3, whose proof has the README's steps 1 and 3–6 and reaches the inhomogeneous case by endpoint limits; Proposition 5.2 (pp. 23–24) and Lemma 5.4 (p. 26) for the changed passages. Fri21 Corollary 2.18 (p. 9; line 320). CVZ23 Remarks 1.2 and 1.3 (pp. 6–7; lines 272, 288): degeneration over an arbitrary field through the field with a formal variable, and its asymptotic agreement with restriction. CVZ19 Theorem 1.1.8 (line 278). Str91 Section 6 (pp. 161–162; line 1227): the values on ⟨2, 1, 1⟩, ⟨1, 2, 1⟩, ⟨1, 1, 2⟩. OAI26lib, file EuclideanPrice.lean: the structure of the laws on a subset. 6.1, 6.3, 6.5, 9.1 and 9.2 have no locator and the Conventions say so. No locator is flagged as unverified in the plan or the manifest, and every manifest entry is certified. Every sampled locator holds.

Downstream use: four-point criterion (9.2; the README's last headline), 5 clauses: crossing tensor and square terms → 9.1; cheap resolutions → 9.2, definition; spectral point on four parties → Conventions with AsymptoticSpectra 1.2 and 3.1; wire pseudometric d_F → 4.1, 4.3; four-point condition → Conventions.
Downstream use: five laws for a price system (8.3, consequence; headline), 7 clauses: price system on C → 5.1; shared-bit price → 5.1; monotone → 7.2(a); intersecting submodular → 7.1, 7.3; pairs and triangle bound → 5.1(ii), 7.4; joint convexity → hypothesis, stated as one; W → 8.1.
Downstream use: a price system and its maps (the plan's consumer uses 5.1–5.3), 4 clauses: prices on finite sets → 4.1; compatibility and wire condition → 5.1(i), (ii); pull-back and quotient → 5.3; equality of two price systems → 5.1, extensionality.
Downstream use: upper price of a placed tensor (the plan's consumer), 4 clauses: placed tensor and grouping → 1.1, 1.3; wire system, exact and short supply → 6.1; infimum over a nonempty set → 6.1, format bound; rules → 6.2–6.5.

**Headlines.** The seven headline statements of the summary (strict comparison, border restriction, normalisation, upper price, shared-bit laws, five laws, four-point criterion) are each stated by a layer with the same hypotheses (2.1, 3.3, 4.2, 6.2–6.5, 7.2–7.4, 8.3, 9.2). The design has no Lean file, so there is no padding to probe.

**Duplication audit.** Searched by object over main and the open roadmap heads: price system, placed tensor, intersecting submodular, degeneration of tensors, strict comparison and Positivstellensatz, crossing tensor, border restriction: no roadmap states any of them. "Four-point" occurs in other roadmaps for metric trees and cut cones; the design names ContinuumRandomTrees 1.3 and defines no predicate of its own. Border rank and W are cited from BilinearComplexityAndBorderRank and not restated. No second copy on main; no open pull request changes this roadmap, drops an id it cites or defines one only in a revision. The two planned consumers are on neither main, an open pull request nor the board, and the text says "planned".

Overlap check: read AsymptoticSpectra, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GroupTheoreticMatrixMultiplication, IntegralGeometryOfConvexBodies; nothing shared.

## Not verifiable

- Elaboration: not available in this lane, and a design has no `Suggested.lean`.
- The files of OAI26lib other than EuclideanPrice.lean, among them SliceRestriction.lean, cited at 1.6 as context.
- Str87, Str88, CHNVZ25 and SS07 were not reopened in this round (none is in the sample); their locators stand on the earlier rounds' reading.
- ArithmeticTensorPrices and ArithmeticTensorPricesPartII: no text of either exists to read, so what they will cite was not checked.
- Ownership against open pull requests was checked through the search of their heads and the scope of the five closest roadmaps, not by reading each open roadmap.

## Source issues

- none

## For the human reviewers

- Scope: Layers 4–5 and 7–8 follow OAI26, an unrefereed preprint by "OpenAI" dated November 24, 2026; Layers 6 and 9 (upper price, four-point criterion) cite no published source (`design/README.md`, Conventions, "Sources").
- Scope: the routes of 3.3, 6.5, 7.2(b) over arbitrary fields and 8.3 (steps 2, 7, 8) are proofs written in the design itself; four reviews recomputed them, no referee has.
- Licence: OAI26 and OAI26lib are recorded as `author-page` for a corporate author, Apache-2.0 by the manifest's note (`sources.toml`); I did not read the repository's licence file.
- Licence: the five laws of 8.3 are the fields of the structure `DiagonalPriceLawsOn` in OAI26lib, file EuclideanPrice.lean; a later `Suggested.lean` stating them should be compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2731a64c954187a4e74c1922ca43f0aac5f3d08c", "job": "REV-DESIGN-SpectralPointsOfPlacedTensors~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
