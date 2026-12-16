<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36530#issuecomment-7786209257 -->
Red team round 1 pass b (claude) of a642ac0

Verdict: accepted

**Source independence:** 13 passages compared with 5 sources, none shared; largest share OAI26, 29 of 53 locators; contents compared with OAI26 (Part I, Sections 2–6): independent. Layers 2 and 3 come before Layers 4 and 5 because 4.2 needs 2.2 and 4.5 needs 3.2, while the source puts the corresponding lemma after its Section 2.2; Layers 1, 6 and 9 have no section of the source, and the source's Sections 3, 4 and 6 have no layer. The routes of 4.2, 7.2, 8.2 and 8.3 (steps 3–6) use the source's constructions, written out anew with the formulas made explicit.

**Research link:** Layers 2 and 3 are the strict form of Strassen's spectral theorem (Strassen 1988; Fritz 2021) and the closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); 3.5 is Strassen (1987); Layers 4 to 9 are the calculus used by the unrefereed preprint OpenAI (2026). Rests on the README's sources and the texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections and two format notes, none blocking. Every statement of `Suggested.lean` and every bold target and Check of the README was instantiated on its degenerate cases; the table of values is under "Verified sound".

## C01 — The pinned Tau Ceti already has the intrinsic volumes, and `firstIntrinsicVolume` rebuilds V₁ by hand instead of using them

An implementer of 8.1 and 8.3 will work with the library's intrinsic volume (it is what IntegralGeometryOfConvexBodies 1.2–1.4 is recorded against), and then has to prove that the hand-written Lagrange expression of `firstIntrinsicVolume` (`packages/SpectralPointsOfPlacedTensors/Suggested.lean`, the definition under "Layer 8") is the same number before any supplier statement applies to the headline `eq_firstIntrinsicVolume`.

The pinned Tau Ceti has `TauCeti.steinerPolynomial` and `TauCeti.intrinsicVolume` in `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`: for a finite-dimensional real inner product space with its Borel structure, `intrinsicVolume j K` is, for `j ≤ d`, the coefficient of `ε^(d − j)` of the interpolation polynomial of `ε ↦ vol (K + closedBall 0 ε)` at the nodes `0, …, d`, divided by `(unitBallVolume (d − j)).toReal`, and `0` for `j > d`. With `j = 1` this is the body of `firstIntrinsicVolume` word for word (same nodes, same coefficient, same guard `1 ≤ d`, same value `0` in dimension `0`), on the span of `S` instead of its image in `EuclideanSpace ℝ (Fin d)`. The same file has `TauCeti.intrinsicVolume_image_affineIsometryEquiv`, and `TauCeti/Analysis/Convex/MeanWidth.lean` has `TauCeti.meanWidth`.

The smallest change: define `firstIntrinsicVolume S` as `TauCeti.intrinsicVolume 1` of the set `{v | (v : E) ∈ convexHull ℝ (S : Set E)}` in the subspace `Submodule.span ℝ (S : Set E)` (finite-dimensional by Mathlib's `FiniteDimensional.span_finset`; the `stdOrthonormalBasis` is then not needed), import that module, list `TauCeti.intrinsicVolume` under "From Tau Ceti" in the supplier contracts, and say in 8.1 that the Lean definition is the library's `V₁` of the hull in the span. I did not elaborate the replacement (no Lean was run in this pass); on `S = {0}`, `{p}`, `{0, e}` and `{0, e₁, e₂}` both definitions give `0`, `0`, `1` and `(2 + √2)/2`.

## C02 — The Check "Non-example without (i)" of 8.3 lives on four points, not on a convex set, so it does not show that 8.3 fails without joint convexity

A reader takes the third Check of 8.3 (README line 740) as a counterexample to the theorem with hypothesis (i) removed. It is not one: the star-tree function is defined on the subsets of `{a, b, c, p}` only, while 8.3 is about functions on all finite subsets of a convex set `C`, and no extension to the triangle that keeps monotonicity, intersecting submodularity, (ii) and (iii) is given.

What the example does show is correct (I recomputed it: the six distances are reproduced, (iii) holds with equality on all four triples, and the value on the four points is `1 + 1/√3 ≈ 1.577` against `W = 3/2`): on a finite configuration the four other laws do not force invariance under adding a point of the hull, which is the step of the route that uses (i). The smallest change is the label and one clause: "*Without (i), on a finite configuration.* … so the four other laws do not give the hull invariance of step 1", without the suggestion that it refutes 8.3 on a convex set.

## C03 — The module docstring's list of what is not stated omits statements that the README's headline list names

The README's summary names, in its bullet on border restriction (line 8), "degenerations and Strassen's combinatorial degeneration of ⟨h, h, h⟩", and in its bullet on the upper price "ten rules". `Suggested.lean` states border restriction, the border-rank bound, (R10) and 6.5, and its docstring ("Not stated here", lines 41–46) accounts only for the copying inequality and the consequence of 8.3. A reader comparing the two lists cannot tell whether 3.4 for general degenerations, 3.5 and (R1)–(R9) were left out on purpose.

All three are statable with the definitions the file keeps: 3.5, for instance, reads `(h * (h + 1) / 2 : ℝ) ≤ F (label {0, 1} h * label {1, 2} h * label {2, 0} h)` for `F` in the spectrum of restriction on `Fin 3`, by the triangle of 1.2. Would either add one sentence to the docstring saying that the degeneration statements of 3.4 and 3.5 and the rules (R1)–(R9) are consequences or intermediate rules and are not restated, or state the bound of 3.5 as above; the first is enough.

## C04 — CVZ23 Remark 1.3 is cited for degeneration, but it is the remark on field extensions

The locator of 3.4 (README line 258) and the docstring of `le_borderRank` cite "CVZ23 Remarks 1.2 and 1.3" for degeneration over an arbitrary field and its asymptotic equivalence with restriction. In the arXiv version both facts, and the border rank defined through degeneration, are in Remark 1.2 (which runs from p. 6 onto p. 7; CVZ23 lines 272–287). Remark 1.3 (CVZ23 line 288) says that the asymptotic spectrum does not change under a field extension, citing Strassen 1988, Theorem 3.10, which is exactly the statement the Scope section lists as not used here. Cite Remark 1.2 (pp. 6–7) alone in both places.

## N01 — The `*Needs:*` line of 3.5 does not list AsymptoticSpectra 3.3

The statement of 3.5 is about `mmTensor K h` of AsymptoticSpectra 3.3, which its `*Needs:*` line (README line 276) and the layer's Dependencies paragraph reach only through 1.2. Add "AsymptoticSpectra 3.3 (`mmTensor`)" to both.

## N02 — 3.4 could name the special case its supplier already has

BilinearComplexityAndBorderRank 2.2 states `flatRank_le_borderRank`, the bound of 3.4 for the spectral points that are flattening ranks. A sentence in 3.4 saying that its bound contains that one would tell a reader how the two relate; nothing is duplicated, since 3.4 is for every spectral point.

## Verified sound

Counts: 22 declarations of `Suggested.lean` read (13 definitions and structures, 9 theorems); 36 numbered targets of the README read with their routes; 95 Checks read and evaluated against their sections, the numerical ones recomputed; 37 source locators opened; 27 supplier citations resolved on main; 28 library names opened at the pins.

Dependency check, run on the README as it stands: `depcheck: 37 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line. All four suppliers (AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies, MeanWidthAndCauchyFormulas) are on main. The package makes no supplier addition and declares no gap.

Elaborated signatures: I compared the elaborated type of each of the 22 declarations with its README statement and changed nothing. The one declaration whose type lost a section binder is `pad`, which no longer mentions `[Field K]`; its body uses no field structure, so the definition is only more general and every use site supplies the field. The sum in `isWidth_halfPerimeter` elaborates as `(∑ i, dist (f i.castSucc) (f i.succ)) + dist (f (Fin.last n)) (f 0)`, the length of the closed path, not a sum of `n` copies of the closing edge.

### Statements, instances and values

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `IsNonzero`; "nonzero = not below 0" (Conventions) | zero tensor; positive dimensions with zero coordinates; a dimension 0; no party | all three have `T ≤ 0` and `0 ≤ T` (empty sum; empty index set); scalar `c ≤ 0` iff `c = 0` | agrees | none |
| `label` (1.2) | `S = ∅`; `S = {a}`; `S = univ`; `q = 0`; `q = 1` | `⟨1⟩`; all-ones vector, `≈ ⟨1⟩` for `q ≥ 1`; coordinates of `Nat.unaryCast q` by `coeff_unaryCast`; no coordinates; `⟨1⟩` | agrees | none |
| `pad` (1.1) | `S = S'`; new site | identity up to `Fin.cast`; dimension 1 | agrees | none |
| 1.1 grouping | surjective σ; padding of `⟨1⟩ ⊕ ⟨1⟩` from 2 to 3 parties; `I = ∅` | `≈`; flattening ranks across {3}: 1 against 2, restriction one way only; scalars `t + u` both sides | agrees | none |
| 1.2 API and Checks | `E_12(2) ⊗ E_23(2)`; triangle of wires | flattening ranks 2, 4, 2; indices `(i, j), (j, k), (k, i)` as in AsymptoticSpectra 3.3 | agrees | none |
| 1.4(c), 1.5 | `m = 1`; `T₂ = −T₁`; `e₀⊗e₀ + e₁⊗e₁` | reflexivity; zero; rank 2 not below `⟨1⟩`, below `⟨1⟩ ⊗ Δ(2)` | agrees | none |
| 1.6 slice restriction | wire `E_bc(q)`; `C = ∅`; scalar 2 over ℤ | `E_bc ≤ E_bu ⊗ E_uc`; `T ≤ T ⊗ vector`; `2 = 4abc` has no integer solution | agrees; the route (slices lie in `V_B ⊗ V_C`) checked | none |
| `exists_le_unaryCast_mul_npowRec` (2.1) | ℕ with `a = 2, b = 3`; empty spectrum; `b ≤ 0` | `η = 1, r = 3, ℓ = 3`, `8 ≤ 9`; empty spectrum would give `1 ≤ 0` against `unaryCast_le_iff`; `φ(b) = 0` contradicts `φ(a) < φ(b)` since `φ ≥ 0` | true; steps 1–5 recomputed | none |
| 2.2 | zero `Y`; two parties | `F(Y) = 0 ≤ F(X)` excludes it; rank comparison, `k = 1` | agrees | none |
| 3.1 | `N = 0`; `N = n = 2`; `a(t) = (1, t)` over ℚ; `(z, 1)` over 𝔽₂ | `C(n − 1, n) = 0`; 3 ≤ 9; `3 − 3 + 1 = 1`, `3 − 6 + 3 = 0`, `3 − 12 + 9 = 0`; `{(1, 1)}` closed, `(0, 1)` outside | agrees | none |
| `le_of_mem_zeroLocus_restrictions` (3.3) | `S = 0`; `T` with a dimension 0; `E = K`; one party; count for format (2,2,2), `n = 1` | closure of `{0}` is `{0}`, `0 ≤ 0`; one-point coordinate space, `F(T) = 0`; reduces to 3.2; spectrum empty (`⟨2⟩ ≈ ⟨1⟩`), vacuous; `4³ = 64` | true; the zero locus is over `E` on both sides (`zeroLocus E (vanishingIdeal E _)` at the pin) | none |
| `le_borderRank` (3.4) | zero tensor; W; no party, scalar 1/2 over ℚ | `0 ≤ 0`; `F(W) ≤ 2`, attained by flattening ranks; border rank `sInf ∅ = 0 < 1/2`, excluded by `2 ≤ card` | true | none |
| 3.5 | `h ≤ 12` by enumeration | max over `q` of the count is `⌈3h²/4⌉`, attained at `⌊3(h − 1)/2⌋`; count at `q = h − 1` is `h(h + 1)/2`; weight identity expands to `(i + j + k − q)²` | agrees | none |
| `IsPrice` (4.1) and its Checks | zero function; flattening rank; average of two cuts on 3 parties; square | price; sum constant 1; values `(log N)/2, (log N)/2, log N`, no constant; `√2, √2, 3 ≠ 2√2` | agrees | none |
| `IsPrice.normalisation` (4.2) | scale 0; `T = U = ⟨1⟩`; `T` or `U` zero | `0 ≤ H(T) ≤ H(⟨R(T)⟩) = 0`; `Σ C(n, k) = 2ⁿ`; `T ⊕ Z ≈ T` | true; lower and upper bounds of steps 4–5 recomputed | none |
| 4.3–4.5 | cut price; `m` equal summands; `A` of zero tensors with `b < 0` | tree bound with equality 1; slack bound; no nonzero `U` in the closure, vacuous | agrees | none |
| `PriceSystem`, `sharedBitPrice` (5.1) | one point; two points at distance 0; at distance ℓ; `S = ∅` | zero system; zero system; `ℓ log₂ rank`, unique; `δ(∅) = 0` | consistent (padding a one-site tensor gives rank one, price 0) | none |
| 5.2, 5.3 | `δ(X) = 0`; pull-back with `f a = f b`; quotient to a point | zero system; value 0 = `d(a, b)`; both zero | agrees | none |
| `HasExactSupply`, `HasShortSupply`, `upperPrice`, `IsWidth` (6.1) | empty wire list; wire with equal ends; `m = 0`; zero tensor | product is `⟨1⟩`, cost 0; all-ones vector, cost 0; only the zero tensor; upper price 0 | match the README's grouped form | none |
| `upperPrice_pair` (R10) | `a = b`; `d(a, b) = 0`; `d = 1`, rank `r` | `{a, b} = {a}`, tensor rank 1, both sides 0; both sides 0; cut-integration gives `n D log₂ r ≤ εnD + (p + ε)n` | true | none |
| (R6)–(R8) | `n = 0` in (R6); Kraft with `ℓ₁ = ℓ₂ = 1`; rank-one summands on two sites | would give 0 for every tensor, excluded; `max + w`; `log₂ m`, exact by (R10) | agrees | none |
| `isWidth_halfPerimeter` (6.5) | `n = 1`; `n ≤ 3, q ≤ 3` by enumeration; `n = 2, q = 3`, `α = (1, 0, 2), β = (0, 1, 0)`; repeated points | `L/2 = d(a, b)`; on accepted configurations `E = Σ(β_i − β₀)²`, and `E = 0` exactly on the `q²` constant ones; letters `< (n + 2)q`; `E = 1`; legs at one site restrict to one | true; cost `c_{q^k}/k → L log₂ q` recomputed | none |
| `IsIntersectingSubmodular` (7.1) | tree length; two leaves | holds when `A ∩ B ≠ ∅`; `d(x, y) > 0` breaks full submodularity | agrees | none |
| 7.2(b) copying | `I = {i}`; `r ≤ 3, q ≤ 3` by enumeration; cut model with `z` outside `A`; `q = 1` | one wire; exponents ≥ 0 with sum ≤ `L − 1`, equal to `r(q − 1)` exactly on the equation; both weight identities hold on the supports; equality `2 log q = log q + log q`; both sides `H(T)` | true | none |
| `PriceSystem.sharedBitPrice_laws` (7.2(a), 7.3, 7.4) | `a = b = c`; `a = b ≠ c`; `b` between `a` and `c`; cut `A = {a}`; `S = ∅ ⊆ S'` | `0 ≤ 0`; `2d(a, c) ≤ 2d(a, c)`; equality; `2 ≤ 2`; `0 ≤ δ(S')` | true | none |
| `firstIntrinsicVolume` (8.1) | `{0}`; `{p}`; `{0, e}`; unit square; regular tetrahedron; cube; `c_d` for `d = 1, 2` | 0; 0; 1; 2; `6(π − arccos(1/3))/(2π) = 1.82452`; 3; `2·(1/2) = 1`, `π·(1/π) = 1` | agrees with `V₁` (see C01) | none |
| 8.2 | `D = 1`; limit of the difference quotient; `u₁³` | values `max`, `−min` span ℝ²; `0` or `max(0, ⟨w, u⟩)`; odd and not linear | route checked step by step | none |
| `eq_firstIntrinsicVolume` (8.3) | `δ = W`; diameter; star tree; segment `C`; `S` a point | all hypotheses hold; `√3 + 1 > 2` breaks `hsub`; `1.577 > 1.5` (C02); `max − min`; 0 | true as far as I can check: steps 1–8 followed, including the covering by normal cones in step 8 | none |
| 9.1 binor identity | all 16 coordinates | identity holds at each | agrees | none |
| `HasCheapResolutions`, `hasCheapResolutions_iff` (9.2) | cuts `{1,3}`, `{1,2}`, `{1}`; unit square; `D = 1`; relabelling by the transposition (2 3) | sums `0`; `2, 0, 2`; `1, 1, 1`; `2√2 > 2`; `2^w` terms; gives the second pairing | both directions recomputed (`F(X_k) ≤ F(Z_k) < F(Z_k ⊕ Z_k)`, count `K₀ 2^k (2(k + 1))^{w/k}`) | none |
| 9.3 | cut `{a}` | `s = 1`, `θ = (1, 0, 0)`; `2 ≤ 2s` from 7.4 | agrees | none |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | AsymptoticSpectra 1.2, 3.1 (spectral points on tensors) | yes | yes | |
| Conventions | AsymptoticSpectra, Conventions, "Junk values" | yes | yes | |
| Conventions | BilinearComplexityAndBorderRank, Conventions, "Parties" | yes | yes | scalar 1/2 over ℚ, as quoted |
| Conventions | AsymptoticSpectra 1.1 and 3.3 (base 2) | yes | yes | |
| Conventions | MeanWidthAndCauchyFormulas §3.1; IntegralGeometryOfConvexBodies 5.3 | yes | yes | constant `d κ_d / (2 κ_{d−1})` |
| 1.1 | AsymptoticSpectra 3.1 | yes | yes | `CoordTensor`, `restrictLE` |
| 1.1 | AsymptoticSpectra 3.2 | yes | yes | `flatRank` |
| 1.2 | AsymptoticSpectra 3.1 | yes | yes | |
| 1.2 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor`, indices `(i, j), (j, k), (k, i)` |
| 2.1 | AsymptoticSpectra 1.1 | yes | yes | `IsStrassenPreorder`, `asympLE` |
| 2.1 | AsymptoticSpectra 1.2 | yes | yes | `asympLE_iff_forall_mem_asymptoticSpectrum`, for every Strassen preorder |
| 2.1 | AsymptoticSpectra 1.3 | yes | yes | `isCompact_asymptoticSpectrum` |
| 2.2 | AsymptoticSpectra 3.1 | yes | yes | `isStrassenPreorder_restrictLE` (two parties or more), `abstractRank_restrictLE` |
| 2.2 | AsymptoticSpectra 1.2, 1.3, 3.2 | yes | yes | |
| 3.4 | BilinearComplexityAndBorderRank 2.1 | yes | yes | `IsBorderDecomp`, `isBorderDecomp_spec`, nonempty parties |
| 3.4 | BilinearComplexityAndBorderRank 2.3 | yes | yes | `tensorRank_wTensor`; W has coordinates at (0,0,0), (0,1,1), (1,0,1), as the Check of 3.2 says |
| 3.5 | AsymptoticSpectra 3.3 | yes | yes | not in the `*Needs:*` line (N01) |
| 4.2 | AsymptoticSpectra 3.1 | yes | yes | |
| 5.1 (Check) | AsymptoticSpectra 3.2 | yes | yes | `asymptoticSpectrum_restrictLE_fin_two` is for `Fin 2`; the Check uses it after relabelling |
| 6.4 | AsymptoticSpectra 3.1 | yes | yes | monotonicity of flattening ranks (Lemma G of its route) |
| 6.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank`, `flatRank_mem_asymptoticSpectrum` |
| 8.1 | IntegralGeometryOfConvexBodies 1.2 | yes | yes | `intrinsicVolume` |
| 8.1 | IntegralGeometryOfConvexBodies 1.3 | yes | yes | three names found |
| 8.1 | IntegralGeometryOfConvexBodies 1.4 | yes | yes | `intrinsicVolume_of_subset_affineSubspace`, `surfaceArea_eq` (interior points) |
| 8.1 | IntegralGeometryOfConvexBodies 2.1, 5.2, 5.3 | yes | yes | |
| 8.1 | MeanWidthAndCauchyFormulas §1.1 | yes | yes | `realSupportFunction_spec` |
| 8.1 | MeanWidthAndCauchyFormulas §3.1 | yes | yes | `meanWidth_spec` |
| Scope | ContinuumRandomTrees 1.3; CATZeroSpaces; MatroidOptimization | yes | yes | named as non-suppliers; the description of each is accurate |

Library names opened at the pins and found with the stated meaning: `TauCeti.CoordTensor`, `restrictLE`, `restrictLE_refl`, `restrictLE.trans`, `.add`, `.mul`, `antisymmRel_restrictLE_of_coeff_eq`, `restrictLE_unaryCast_iff`, `tensorRank`, `tensorRank_eq_sInf_restrictLE_unaryCast`, `HasBorderDecomposition`, `borderRank`, `borderRank_le_tensorRank`, `Matrix.kroneckerPi`, `TauCeti.IsStrassenPreorder`, `isStrassenPreorder_le`, `asymptoticSpectrum`, `AsymptoticSpectrum.map_zero`, `map_eq_of_antisymmRel`, `map_unaryCast`, `map_npowRec`, `asympLE`, `TauCeti.IsSubmodular`, `StrongDual.exists_unique_vectorMeasure_regular`; Mathlib `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal`, `linearIndependent_algebraMap_comp_iff`, `Metric.gromovProduct` with `gromovProduct_nonneg` and `gromovProduct_add_gromovProduct₁₂`, and the others of the Mathlib contract list.

Source locators opened and found to support the claim: OAI26 Sections 1.1, 2.1, 2.2 with displays (2.1)–(2.3), Lemmas 2.1, 2.2, 2.3, Proposition 5.2, the paragraph after it, Section 5.2, Theorem 5.3, Lemma 5.4, Theorems 1.1 and 1.2, each on the printed page the README gives; Fri21 Definition 2.4 and Corollary 2.18 (final assertion, p. 9); CHNVZ25 Definition 2.1, Theorem 2.2 with the count in its proof, Lemma 2.3, Corollary 2.4; CVZ23 Remark 1.2 (pp. 6–7) and Corollary 3.31; CVZ19 Theorem 1.1.8; Str87 Lemma 6.5 (pp. 437–438), Theorem 6.6 (p. 438), Corollary 6.7 (p. 439); Str88 Theorem 2.4, Corollary 2.6, Theorem 3.10 (p. 126); Str91 Sections 2–4 and Section 6 (pp. 161–162); SS07 pp. 2–3 and Theorem 2 (pp. 3–4); OAI26lib, file EuclideanPrice.lean.

Ownership: the objects this roadmap owns (grouping, labels and wires, prices, price systems, the upper price, intersecting submodularity, the five-law characterisation, the crossing tensor) were searched by object in the roadmaps on main; none states them. BilinearComplexityAndBorderRank 2.2 has the border-rank bound for flattening ranks only (N02). The pinned Tau Ceti has none of them, except the intrinsic volumes (C01).

Policy: no `lemma`, no `set_option`, no `#eval`, no machine path, no pull-request number in the README or the Lean file; every target has a locator or the statement that its route is given in full.

Source independence: 13 passages compared with 5 sources, none shared; largest share OAI26, 29 of 53 locators; contents compared with OAI26 (Part I, Sections 2–6): independent. Layers 2 and 3 come before Layers 4 and 5 because 4.2 needs 2.2 and 4.5 needs 3.2, while the source puts the corresponding lemma after its Section 2.2; Layers 1, 6 and 9 have no section of the source, and the source's Sections 3, 4 and 6 have no layer. The routes of 4.2, 7.2, 8.2 and 8.3 (steps 3–6) use the source's constructions, written out anew with the formulas made explicit.

Research link: Layers 2 and 3 are the strict form of Strassen's spectral theorem (Strassen 1988; Fritz 2021) and the closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); 3.5 is Strassen (1987); Layers 4 to 9 are the calculus used by the unrefereed preprint OpenAI (2026). Rests on the README's sources and the texts read.

## Not verifiable

- No Lean was run in this pass: that the file elaborates, and the elaborated types compared above, come from the package's own elaboration and were not reproduced. The replacement proposed in C01 was not elaborated.
- OAI26lib, file SliceRestriction.lean, cited at 1.6 as context: only EuclideanPrice.lean of that library is among the texts available, so the sentence about it was not checked. Nothing rests on it.
- 6.1–6.5, 7.2 (over a general field), 8.3 (on a convex set, steps 2, 7 and 8) and 9.1–9.2 have no refereed source. I checked their routes by hand and the identities by enumeration; that is a referee's reading, not a proof.
- Str87 Theorem 6.6: the statement is partly illegible in the scan's recognised text; the value `⌈3h²/4⌉` was read from its proof and from Corollary 6.7 and confirmed by enumeration for `h ≤ 12`.
- Ownership against GroupTheoreticMatrixMultiplication, the closest open roadmap by vocabulary, was not checked: its files are not among those available to this pass. InjectiveMetricSpacesAndTightSpans and L1MetricsAndTheCutCone, which the Scope section names as non-suppliers, are open pull requests whose files were likewise not read.

## Source issues

- none

## For the human reviewers

- **Scope.** 29 of 53 locators point to OAI26, an unrefereed preprint (openai/math, dated 24 November 2026). The headline statements 4.2, 6.4, 6.5, 7.2–7.3, 8.3 and 9.2 are in no refereed source; the README's Conventions ("Sources") says so.
- **Licence.** OAI26 and OAI26lib are recorded as `author-page` in `packages/SpectralPointsOfPlacedTensors/sources.toml`; I did not read the licence of the repository openai/math.
- **Reuse.** The hypotheses of `eq_firstIntrinsicVolume` have the shape of the structure `DiagonalPriceLawsOn` of openai/math, file `lean/OAI/LinearAlgebra/SpectralBooks/EuclideanPrice.lean` (a set `C`, `δ : Finset E → ℝ`, pair and triangle laws with the same binders). Names differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a642ac0bbf9ace3720b92d40bbfe5f47d9a3bc0a", "job": "RT-SpectralPointsOfPlacedTensors~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
