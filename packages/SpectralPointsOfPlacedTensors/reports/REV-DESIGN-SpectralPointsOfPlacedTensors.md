<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36311#issuecomment-7777285766 -->
Review (claude) of 6f98d71

Verdict: needs_changes

**Source independence:** 21 passages compared with 5 sources (OAI26, CHNVZ25, Str87, Fri21, OAI26lib), none shared beyond formulas the mathematics forces (the weights of 3.5 and the exponents of 7.2); largest share OAI26, about 23 of 51 locators; contents compared with OAI26 Part I (its Sections 2–5): independent, since Layers 1, 4 and 5 all draw on its Section 2.2, Layer 2 on 2.4, Layers 6 and 9 on nothing in it, and Sections 3 and 4 of the preprint are not used.

**Research link:** Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on the asymptotic spectrum of tensors; Layers 4–9 are the elementary part of the unrefereed preprint OAI26. Rests on the README's sources, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Grouping along a non-surjective map does not commute with direct sums, so the third claim of "Products and sums" in 1.1 is false for padding

   In 1.1 (line 46) the API states `σ_*(T ⊕ U) ≈ σ_*T ⊕ σ_*U` for every map σ, and the route of 4.4 (line 379) uses it in the form "padding preserves … ⊕ up to ≈ (1.1)". An implementer would try to prove a false statement, and a reader of 4.4 would conclude that a spectral point on J restricts to a spectral point on S without rescaling, which is the opposite of what Layer 4 is about.

   Take I = {1, 2}, J = {1, 2, 3}, σ the inclusion and T = U = ⟨1⟩. Then `σ_*(T ⊕ U)` is ⟨2⟩ on {1, 2} padded to J, that is E_12(2), with flattening rank 1 across {3}. But `σ_*T ⊕ σ_*U` is ⟨1⟩ ⊕ ⟨1⟩ = ⟨2⟩ on J, with flattening rank 2 across {3}. Restriction does not raise flattening ranks, so ⟨2⟩ is not a restriction of E_12(2). The README's own non-example in 1.2 (line 73) and its remark that δ(S) differs from δ(J) say the same, and OAI26 Section 2.2 (the paragraph on normalisation on subsets, p. 8; OAI26 line 325) says that only additivity needs proof because the two direct sums differ. At a party with an empty fibre the left side has dimension 1 and the right side dimension 2.

   The smallest change: in 1.1 state `σ_*(T ⊕ U) ≈ σ_*T ⊕ σ_*U` for surjective σ, and for general σ only `σ_*(T ⊕ U) ≤ σ_*T ⊕ σ_*U` (the all-ones covector at the parties with empty fibre), with the instance above as a non-example. In the route of 4.4 delete "and ⊕ up to ≈": a price is defined without ⊕, so the padded function is a price without it, and 4.2 then supplies additivity on S. The plan record of 1.1 carries the same statement. On the refuting instance the surjectivity hypothesis excludes the inclusion, and the one-sided restriction E_12(2) ≤ ⟨2⟩ holds.

2. **F02** (P2) The slice restriction 1.6 fails over the integers, so the Conventions sentence that Layer 1 holds over every commutative ring is false

   The Conventions (line 21) say "Layer 1 and 9.1(a) hold over every commutative ring". The carrier does allow this (`TauCeti.CoordTensor` and `restrictLE` are stated over a commutative semiring), so a reader would formalise 1.6 over a ring.

   Over ℤ take parties u, b, c, all of dimension 1, and T the scalar 2. Both regroupings are again the scalar 2, their product is 4, and 2 is not an integer multiple of 4, so `T ≤ T^(C→u) ⊗ T^(B→u)` fails. The route of 1.6 uses that a matrix lies in the tensor product of its column and row spans, which needs a field. The Check of 1.3 that a nonzero vector at one site is ≈ ⟨1⟩ also needs a field (the vector 2 over ℤ). There is no part (a) of 9.1.

   The smallest change: "1.1, 1.2, 1.4, 1.5 and 9.1 hold over every commutative ring; 1.6 and the Checks of 1.3 are over a field."

3. **F03** (P2) The Summary states the half-perimeter width over an arbitrary field, but 6.5 proves it for infinite K only

   The Summary says "Everything works over an arbitrary field" and lists, with no field hypothesis, that half the length of a closed path is a width of its points (lines 3 and 10). Section 6.5 (line 555) assumes K infinite and its last Check says the statement over finite fields is not claimed. A reader of the Summary takes a result the layers do not make.

   Either add "over an infinite field" to that headline and drop the first sentence's "everything", or, better, prove 6.5 over every field. The method of 3.3 does it: with E = `RatFunc K`, step 5 of 6.5 exhibits c(0) in the Zariski closure over E of the restrictions over E of the acceptance tensor A (3.1(d) over E, the scaling maps having entries in E), and steps 1–4 of 3.3 then write `c(0)^⊗N` as a K-combination of at most `Π_p C(N + d_p e_p − 1, N)` restrictions over K of `A^⊗N`. Each has upper price at most N·c_q by (R1) and (R3), and (R6) concludes as before. I checked this argument; 7.2 already passes to `RatFunc K` in the same way. With it the hypothesis "K infinite" disappears from 6.5 and from the Conventions.

4. **F04** (P2) The Summary's "five laws" headline omits joint convexity, the one law that is not a shared-bit law

   The Summary (lines 11–12) lists the shared-bit laws (monotone, intersecting submodular, copying inequality, triangle bound) and then says that "these laws characterise the first intrinsic volume" on a convex set. The five laws of 8.3 (lines 716–722) are monotonicity, intersecting submodularity, joint convexity (i), the value on pairs (ii) and the triangle bound (iii). Joint convexity is not among the shared-bit laws of Layer 7 and is not proved for price systems anywhere in this roadmap; 8.3's own Checks show the upper bound uses it. As written, the Summary reads as the theorem that the shared-bit price of every price system on a convex Euclidean set is V₁ of the hull, which no layer states.

   The smallest change: name the five laws in the headline ("a monotone, intersecting submodular, jointly convex function on finite subsets of a convex set that is the distance on pairs and at most half the perimeter on triples is V₁ of the convex hull"), and say that for a price system joint convexity is an additional hypothesis.

5. **F05** (P2) Sections 6.1, 6.2 and 6.3 use an exact-supply format bound that only 6.4 mentions, and 6.4 needs 6.2 and 6.3

   The definition of the upper price in 6.1 (line 482) says the infimum is over a nonempty set "by the format bound of 6.4"; the route of (R3) in 6.2 (line 508) and of (R6) in 6.3 (line 527) multiply by "an exact supply … from the format bound". The dependency line of 6.4 (line 543) lists 6.2 and 6.3, and (R9) is there stated for the upper price and proved from (R5). So as written 6.2 rests on 6.4 and 6.4 on 6.2, and the statement actually used, that every placed tensor has an exact supply of cost `Σ_i d(x_i, s)·log₂ q_i`, is stated nowhere. The plan record has the same edges.

   The bound itself is elementary and needs none of the rules: by 1.4(b), moving each leg from s to x_i gives `T_x ≤ (a nonzero vector at s) ⊗ ⊗_i E_(s x_i)(q_i)`. The smallest change: state it in 6.1 as "every nonzero placed tensor has an exact supply of cost `Σ_i d(x_i, s)·log₂ q_i` for every s", with 1.4 added to the needs of 6.1, cite 6.1 for it in 6.2 and 6.3, and keep (R9) in 6.4 as its consequence for the upper price.

**Summary.** The design is mathematically careful and almost all of it survives recomputation, including the new argument for the five laws on a convex set, the copying inequality and the four-point criterion. Changes are needed for five findings: one false API statement (grouping does not commute with direct sums when the map is not surjective), one false sentence on commutative rings, two headline statements in the Summary that drop a hypothesis their layer carries, and a dependency cycle inside Layer 6. There are nine small corrections and two format notes, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean` to elaborate.

## C01 — The hypothesis "b not below 0" in 2.1, and "Y nonzero" in 2.2, follows from the strict inequality

If b ≤ 0 then φ(b) ≤ φ(0) = 0 ≤ φ(a) at every spectral point, and the spectrum is not empty (third Check of 2.1), so φ(a) < φ(b) fails. The hypothesis is harmless; a clause saying it is automatic would stop an implementer carrying it.

## C02 — Fri21 Corollary 2.18 does not state the conclusion of 2.1

Its final assertion (arXiv v6, p. 9; Fri21 line 333) gives nonzero z, w with `zx + w ≥ zy + w`, not one constant k for all powers. The route of 2.1 does not depend on it; say that Fri21 gives the catalytic form and OAI26 Lemma 2.2 the power form. In 2.2 "Fri21 Corollary 2.18 (published form)" should read "arXiv numbering", as the References say.

## C03 — Two locators are off by a page or a section

In 5.3 the metric quotient is on pp. 8–9 of OAI26 (the sentence ends on p. 9; OAI26 lines 337–341), not p. 8. In 9.3 the values of Strassen's support functionals on ⟨2, 1, 1⟩ are computed in Str91 Section 6, "Applications" (Str91 line 1230); Sections 2–4 define the functionals.

## C04 — `flatRank` is defined in AsymptoticSpectra 3.2, not 3.1

1.1 (line 48) and the contract line for 3.1 cite the definition from 3.1. AsymptoticSpectra defines `flatRank` in 3.2 and proves its monotonicity inside the route of 3.1. Cite 3.2 for the definition.

## C05 — Material is assigned to a roadmap that does not exist

"A second roadmap …, not yet filed, holds: …" (line 868) and the third consumer of the plan give ownership to a roadmap that is neither on main, nor an open pull request, nor a package. Say that these topics are outside this roadmap and planned, and what a continuation would still need that nobody owns (quantum functionals).

## C06 — The second Check of 7.2 holds for every price system

For T = Δ_I(q) and T′ = Δ_(I∪{z})(q), both sides of (b) equal δ(I ∪ {z})·log₂ q whatever the system, so the Check cannot fail. One that could: for the finite model of the flattening rank across A and T = E_iz′(q) ⊗ Δ_I(q) with z′ on the other side.

## C07 — What OAI26lib "states" rests on files the manifest does not record

The manifest records one file of the formal library, which contains the structure of the five laws on a patch and three consequences, and no theorem identifying δ with W. The sentences "OAI26lib states it" in 1.5, 1.6, 4.2, 4.5, 6.1–6.3, 6.5, 7.2, 9.1 and 9.2, and "over ℂ" in Layer 6, could not be checked. Since the library is context only, either name the file for each such sentence or drop the sentences.

## C08 — The statement of 3.4 does not say that the border-rank bound needs a party, though its route and its Check do

3.4 assumes a party in its route ("Fix a party p₀") and its non-example treats the empty case; the statement itself is for spectral points, hence at least two parties. Saying so in the statement would match the Check.

## C09 — The correspondence table sends readers to a text they cannot open

The "Filed | Here" table and the phrase "the section numbers of its filed text" (lines 816–848) refer to a document that is not in the roadmap. If the two consumers are to cite this roadmap, they should cite the sections here; the table is then not needed.

## N01 — Process wording

"filed", "proved here (filed …)", "not yet filed", "is dropped", "is not planned" occur on about forty lines. A reader a year from now cannot resolve them.

## N02 — 9.2 leaves D real or natural

"For every D ≥ 1" in the definition of cheap resolutions: the two readings agree (monotone in D); say which.

## Questions for the author

- In 8.3 the non-example without (i) lives on four points, which is not a convex set. Is there an example on a convex set of a monotone, intersecting submodular function with (ii) and (iii) that is not W? I found none and could not rule one out; it would decide how much R04 matters in substance.
- Does OAI26lib define the upper price with short supplies and "bits" as 6.1 does? I could not read those files (C07).

## Verified sound

Dependency check, run on the design README: `candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary` and `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`. No UPWARD or CYCLE line. All four suppliers are on main. No supplier gap, no `set_option`, no machine path, no LaTeX delimiters.

Adversarial pass (values computed by me):

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 1.1 ⊕ under grouping | inclusion {1,2} → {1,2,3}, T = U = ⟨1⟩ | flattening rank across {3}: 1 against 2 | false | R01 |
| 1.4(c), 1.5 | m = 2, e₀⊗e₀ + e₁⊗e₁ | ⟨2⟩ ≤ ⟨1⟩ ⊕ ⟨1⟩; ⟨2⟩ not ≤ ⟨1⟩ (rank 2 > 1); ≤ ⟨1⟩ ⊗ Δ_J(2) | true | none |
| 1.6 | ℤ, scalar 2 on three parties of dimension 1; a field | 2 against 4·ℤ; over a field slices lie in column span ⊗ row span | false over ℤ | R02 |
| 2.1 | a = ⟨2⟩, b = ⟨3⟩ on ℕ; n = 0; b ≤ 0 | η = 1, r = 3, ℓ = 3, 8 ≤ 9; k ≥ 1 needed at n = 0; b ≤ 0 contradicts hypothesis | true | C01 |
| 3.1 | N = 2, n = 2; ℚ curve (1, t); 𝔽₂ | dim 3; 3 − 3 + 1 = 1, 3 − 6 + 3 = 0, 3 − 12 + 9 = 0; (0,1) ∉ {(1,1)} | true | none |
| 3.2 | W over ℚ; A empty; A = {0} | ε-curve of rank ≤ 2 gives F(W) ≤ 2; closures ∅ and {0} | true | none |
| 3.3 | S = ⟨2⟩, format (2,2,2), n = 1 | 4³ = 64 profiles | true | none |
| 3.5 | h = 2, 3, 4, 5 | maxima 3, 7, 12, 19 = ⌈3h²/4⌉; weights sum to (i+j+k−q)² | true | none |
| 4.1 | flattening rank; average of two; square | sum constant 1; (log N)/2 against log N; √2, √2, 3 ≠ 2√2 | true | none |
| 4.2 | T = U = ⟨1⟩; δ = 0; zero tensor | Σ C(n,k) = 2ⁿ; H = 0; F(0) = 0 monotone | true | none |
| 4.3, 4.4 | cut price, S across and inside the cut; m rank-one terms | δ = 1 or 0, tree bound with one crossing edge; log₂ m attained | true | none |
| 4.5 | scale 0; A ⊆ {0}; B = ∅ | 0 ≤ b; no nonzero U; H(T) ≤ H(T) | true | none |
| 5.3 | f non-injective isometry; quotient of two points at distance 0 | (ii) reads 0 = 0; both systems zero | true | none |
| 6.4 (R10) | d = 0; no legs at b; integration over ρ | 0 = 0; rank 1; D·log₂ R_k ≤ cost | true | none |
| 6.5 | n = 1; telescoping; range; E on accepted set | L/2 = d(a,b); Σβ_i = α_n + (n+1)β_n − α₀; (q−1)(n+1) < (n+2)q; E = Σ(β_i − β₀)² | true for infinite K; extends to all K | R03 |
| 7.1 | tree length, two leaves | d(x,y) > 0 = f{x} + f{y}; both directions of the equivalence | true | none |
| 7.2(b) | q = 1; r = 1; exponents; both identities | equal; wire; max 2r(q−1); (g−h)² and Σ(v_j−v₁)² site-local | true | C06 |
| 7.4 | cut price across {a}; a = b; collinear | 2 ≤ 2; 2d ≤ 2d; equality | true | none |
| 8.1 | segment d = 1, 2; square; tetrahedron; cube | c₁·½ = 1, π·(1/π) = 1; 2; 1.8245; 3 | true | none |
| 8.2 | D = 1; segments; limit of step 2 | span ℝ²; cos³θ not linear; both cases | true | none |
| 8.3 | diameter; star tree; tetrahedron; steps 1–8 redone | √3 + 1 > 2; 1 + 1/√3 ≈ 1.577 against 1.5; bound 2 against 1.8245; g′₊(t) ≤ W(S) | true | R04 (Summary only) |
| 9.1 | all 16 coordinates of the binor identity | 1 = 1 + 0, 1 = 0 + 1, 0 = 1 − 1, rest 0 | true | none |
| 9.2 | cuts {1,3}, {1,2}, {1}; square | (0,·,·), (2,0,2), (1,1,1); 2√2 > 2; count K₀·2^k·(2(k+1))^(w/k) | true | N02 |
| 9.3 | cut across {a} | s = 1, g = (1, 0, 0); n^(2s) = n² | true | none |

Library declarations opened at the pins (all exist where cited): `TauCeti.CoordTensor`, `restrictLE`, `restrictLE_refl`, `restrictLE.trans`, `restrictLE.add`, `restrictLE.mul`, `antisymmRel_restrictLE_of_coeff_eq`, `restrictLE_unaryCast_iff`, `tensorRank_eq_sInf_restrictLE_unaryCast` in `TauCeti/LinearAlgebra/CoordTensor/Basic.lean` (coefficients in a commutative semiring; zero has dimension 0); `HasBorderDecomposition`, `borderRank`, `borderRank_le_tensorRank` in `CoordTensor/BorderRank.lean` (junk value 0 with no party); `IsStrassenPreorder`, `isStrassenPreorder_le`, `asymptoticSpectrum`, `map_eq_of_antisymmRel`, `map_unaryCast`, `map_npowRec`, `asympLE` under `TauCeti/Algebra/Order/AsymptoticSpectrum/`; `TauCeti.IsSubmodular` (join and meet, all pairs); `StrongDual.exists_unique_vectorMeasure_regular`. Mathlib: `Metric.gromovProduct` (base point first), `gromovProduct_nonneg`, `gromovProduct_add_gromovProduct₁₂`, `MvPolynomial.zeroLocus` and `vanishingIdeal` (both take points in an extension field, which suits 3.3), `Sym.card_sym_eq_choose`, `Polynomial.eq_zero_of_infinite_isRoot`, `finPiFinEquiv`, `Fintype.equivFin`, `Nat.unaryCast`, `SeparationQuotient.instMetricSpace`, `Lagrange.interpolate`, `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.multinomial`, `geometric_hahn_banach_closed_point`, `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`, `ProbabilityTheory.gaussianReal`.

Supplier citations, resolved on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 4.2, 6.4 | AsymptoticSpectra 3.1 | yes | yes | `flatRank` is defined in 3.2 (C04) |
| 1.2, 3.5 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor` with coordinate 1 at ((i,j),(j,k),(k,i)) |
| 2.1 | AsymptoticSpectra 1.1, 1.2, 1.3 | yes | yes | Archimedean axiom for b not below 0; f(n)/n → 0 for every n |
| 2.2, 5.1, 6.4 | AsymptoticSpectra 3.2 | yes | yes | two parties: matrix rank the only point |
| 3.4 | BilinearComplexityAndBorderRank 2.1, Conventions "Parties" | yes | yes | nonempty party set assumed there |
| 3.2, 3.4 | BilinearComplexityAndBorderRank 2.3 | yes | yes | W at (0,0,0), (0,1,1), (1,0,1); border rank 2 over every field |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes | yes | `surfaceArea_eq` needs interior points, d ≥ 1: used with d = 2 |
| 8.1, 8.3 | MeanWidthAndCauchyFormulas §1.1, §3.1 | yes | yes | mean width 2∫h dσ, additive |

Sampled locators read at the text: OAI26 Sections 1.1, 2.1, 2.2 with (2.1)–(2.3), Lemmas 2.1–2.3, Proposition 5.2 and the paragraph after it, Section 5.2, Theorem 5.3, Lemma 5.4 (pages as cited, except C03); CHNVZ25 Definition 2.1, Theorem 2.2, Lemma 2.3, Corollary 2.4 (arbitrary field; the count is in the proof of Theorem 2.2); Str87 Lemma 6.5 (pp. 437–438), Theorem 6.6 (p. 438), Corollary 6.7 (p. 439); Str91 Sections 2–4 with Theorems 2.8, 3.5, 4.4; Fri21 Corollary 2.18 (C02). In the fifteen sampled targets every locator into these texts holds except the two slips of C03; the attributions to OAI26lib in 1.5, 4.5, 6.5, 7.2 and 9.2 could not be read (C07).

Downstream use: four-point criterion (9.2), 5 clauses: crossing tensor and square terms → 9.1; "cheap resolutions" → 9.2 definition; spectral point on four parties → Conventions with AsymptoticSpectra 1.2 and 3.1; wire pseudometric d_F → 4.1, 4.3; four-point condition → Conventions.
Downstream use: five laws for a price system (8.3, consequence), 6 clauses: price system on C → 5.1; shared-bit price → 5.1; monotone → 7.2(a); intersecting submodular → 7.1, 7.3; triangle bound → 7.4; joint convexity → hypothesis, no provider in this roadmap (stated as such in 8.3; R04 for the Summary); W → 8.1.
Downstream use: upper price of a placed tensor (taken by the consumer ArithmeticTensorPrices), 4 clauses: placed tensor and grouping → 1.1, 1.3; wire system, exact and short supply → 6.1; well-definedness of the infimum → no stated provider (R05); rules → 6.2–6.5.

Duplication audit: no roadmap on main or open states strict comparison with one constant, the span and curve lemmas, degeneration of arbitrary tensors at spectral points, prices, intersecting submodularity or the five laws. AsymptoticSpectra lists degeneration and Fritz's Positivstellensatz as not treated; BilinearComplexityAndBorderRank owns border rank and W, which are cited; the four-point condition of ContinuumRandomTrees is not restated as a predicate.

Overlap check: read AsymptoticSpectra, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GroupTheoreticMatrixMultiplication, IntegralGeometryOfConvexBodies; nothing shared.

Source independence: 21 passages compared with 5 sources (OAI26, CHNVZ25, Str87, Fri21, OAI26lib), none shared beyond formulas the mathematics forces (the weights of 3.5 and the exponents of 7.2); largest share OAI26, about 23 of 51 locators; contents compared with OAI26 Part I (its Sections 2–5): independent, since Layers 1, 4 and 5 all draw on its Section 2.2, Layer 2 on 2.4, Layers 6 and 9 on nothing in it, and Sections 3 and 4 of the preprint are not used.

Research link: Layers 2–3 state results of Strassen (1987, 1988), Fritz (2021) and Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025) on the asymptotic spectrum of tensors; Layers 4–9 are the elementary part of the unrefereed preprint OAI26. Rests on the README's sources, which I read.

## Not verifiable

- Elaboration: not available in this lane, and a design has no `Suggested.lean`.
- The files of OAI26lib other than the one recorded (C07).
- Str88 Theorem 2.4, Corollary 2.6 and Theorem 3.10, CVZ23 Remarks 1.2–1.3, CVZ19 Theorem 1.1.8 and SS07 pp. 2–3: outside the sample, not opened.
- The two consumers ArithmeticTensorPrices and ArithmeticTensorPricesPartII are in no package folder, open pull request or roadmap I could read, so what they cite was not checked.
- Ownership against open pull requests was checked through the search of their heads, not by reading each.

## Source issues

- none

## For the human reviewers

- Scope: Layers 4–9 follow an unrefereed preprint by "OpenAI" dated November 24, 2026 (OAI26) and its machine-written library; no refereed source states prices, the upper price, the five laws or the four-point criterion.
- Scope: 8.3 on a convex set (steps 7–8) and 6.5 are proofs written in the design itself, with no published source; I rechecked them but they are unrefereed.
- Licence: OAI26 and OAI26lib are recorded as `author-page` for a corporate author, Apache-2.0 by the manifest's note; I did not read the repository's licence file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6f98d7114a8f47ab0f5cf0ecc55e5123db58b8db", "job": "REV-DESIGN-SpectralPointsOfPlacedTensors", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
