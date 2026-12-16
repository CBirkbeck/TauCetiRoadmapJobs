<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36530#issuecomment-7785294672 -->
Review (claude) of a642ac0

Verdict: accepted

**Source independence:** 17 passages compared with 5 sources (OAI26, Fri21, CHNVZ25, Str87, SS07), none shared; largest share OAI26, 26 of 45 locators; contents compared with OAI26: independent.

**Research link:** Layers 2–3 are in Strassen's theory of asymptotic spectra (Strassen 1987, 1988; Christandl, Vrana, Zuiddam 2023; Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam 2025); Layer 8 uses Schneider's triangle theorem (Schneider, Schuster 2007); Layers 4–9 are stated in the unrefereed preprint OAI26. Rests on the README's sources and their texts.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unsupported statement, the supply runs in one direction, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning. Every route was recomputed, including the ones the README gives without a published source (the upper-price rules, the half-perimeter width, the copying inequality, the five-law characterisation on a convex set and the four-point criterion). There are three small corrections and no format notes, none blocking: the Lean definition of W re-expands a declaration the pinned Tau Ceti already has, one Check of 8.3 lives on a set that is not convex, and the statement of 7.2(b) does not say that T may have other legs.

## C01 — The Lean definition of W writes out by hand the first intrinsic volume that the pinned Tau Ceti already declares

An implementer who starts from `firstIntrinsicVolume` in `packages/SpectralPointsOfPlacedTensors/Suggested.lean` must first prove that its twelve-line body (Lagrange interpolation of the parallel volumes at the nodes 0, …, d, the coefficient of degree d − 1, division by the volume of a unit ball) equals the library's intrinsic volume before any library lemma about `intrinsicVolume` applies. The pinned Tau Ceti has exactly this construction: `TauCeti.steinerPolynomial` and `TauCeti.intrinsicVolume` in `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`, for every finite-dimensional real inner product space with its Borel structure, with the same nodes and the normalisation `TauCeti.unitBallVolume`. The README is right to cite the notion as IntegralGeometryOfConvexBodies 1.2; only the Lean body and the list "From Tau Ceti" ignore that the library realises it (`TauCeti.meanWidth` and `TauCeti.realSupportFunction`, in `TauCeti/Analysis/Convex/MeanWidth.lean` and `SupportFunction.lean`, are likewise at the pin).

The smallest change: import that module and define W(S) as `TauCeti.intrinsicVolume 1` of the image of the hull under the coordinates of `stdOrthonormalBasis` of the span, and add the three declarations to "From Tau Ceti". I elaborated this body against the pins:

```lean
def firstIntrinsicVolume (S : Finset E) : ℝ :=
  TauCeti.intrinsicVolume 1 ((stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr ''
    {v | (v : E) ∈ convexHull ℝ (S : Set E)})
```

It gives 0 when the span has dimension 0, as the present body does. (Taking the intrinsic volume in the span itself does not elaborate: a subspace of E has no measurable structure without one on E.)

## C02 — The Check "Non-example without (i)" of 8.3 is a function on four points, so it does not show that joint convexity cannot be dropped on a convex set

A reader takes this Check (the third of 8.3) as the witness that hypothesis (i) of the theorem is needed. Its values are right: the star with legs 1/2, 1/2, 1/2 and 1/√3 − 1/2 ≈ 0.0774 reproduces the six distances (1/2 + 0.0774 = 0.5774 = 1/√3), meets (iii) with equality on {a, b, p} (1.0774 on both sides) and on {a, b, c} (3/2), and gives 1 + 1/√3 ≈ 1.577 against W = 3/2. But its domain is the four-point set {a, b, c, p}, which is not convex, while the theorem is about a convex C, on which (i) is what gives hull invariance. So the Check shows that monotonicity, intersecting submodularity, (ii) and (iii) do not force W on a finite set; it is not an instance of the theorem with one hypothesis removed.

The smallest change is one clause saying so ("on this four-point set, which is not convex, the other four laws hold and δ ≠ W"). If a function on a convex set with the four laws and δ ≠ W is known, it would be the stronger Check; I did not find one.

## C03 — The statement of the copying inequality 7.2(b) does not say that T may carry other legs

As written, T is "a nonzero placed tensor with one leg of dimension q at each site of I, whose coordinates vanish unless all these legs carry the same index". Read narrowly (T has these legs only), the statement excludes both of its uses: 7.3 applies it to T = Δ_A(q) with I ⊆ A, which has legs at A ∖ I, and the second Check of 7.2 takes T = E_iz′(q) ⊗ Δ_I(q), which has two legs at i and one at z′. The route proves the wide reading (it keeps "all indices of T"), and the inequality is true in both, so nothing is false; the prose should say "T has, among its legs, one marked leg of dimension q at each site of I", and that z ∉ I may or may not carry legs of T.

## Verified sound

**Principles.** No shortcut (every statement over an arbitrary field; the infinite-field step is made over `RatFunc K` and brought back by 3.3), no re-planned roadmap, no gap token, no algorithm, no `set_option`, no sorried data, `additions.json` empty. Layers are named by their mathematics and none after a source.

**Elaboration.** `lake env lean` on `Suggested.lean` at the pins: 9 warnings, all "declaration uses `sorry`", no error. 22 declarations; I compared `#check @name` for each with the README. `pad` does not carry `[Field K]`, which its type does not need; no hypothesis is lost anywhere.

**One-tactic probe, all 9 sorried theorems.** `rfl`, `simp`, `infer_instance` and `simp` with the definitions unfolded close none of them. No declaration restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems** (README summary) and their Lean form: strict comparison (`exists_le_unaryCast_mul_npowRec`), border restriction (`le_of_mem_zeroLocus_restrictions`, `le_borderRank`), normalisation (`IsPrice.normalisation`), upper price (`upperPrice_pair`, `isWidth_halfPerimeter`), shared-bit laws (`PriceSystem.sharedBitPrice_laws`), five laws (`eq_firstIntrinsicVolume`), four-point criterion (`hasCheapResolutions_iff`). The copying inequality is named in the module docstring as not stated, with the reason (several legs at one site need the grouping of 1.1, which neither library has); the reason holds at the pins. All 22 backticked names the README gives as its own are declared.

**Adversarial table** (values computed by me).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 grouping, non-examples | E_13(2), E_12(2) on {1,2,3} with 2,3 grouped; padding of ⟨1⟩ ⊕ ⟨1⟩ | flattening ranks across {3}: 2 and 1; padded sum E_12(2) has rank 1 across {3}, ⟨2⟩ has 2 | as stated | none |
| 1.6 slice restriction | wire E_bc(q); scalar 2 over ℤ; C empty | E_bc ≤ E_bu ⊗ E_uc; 2 is not a multiple of 4; second factor a vector | true over a field, fails over ℤ as the Check says | none |
| 2.1 strict comparison | a = ⟨2⟩, b = ⟨3⟩; a = 0, b = 1; b ≤ 0; empty spectrum | η = 1, r = 3, ℓ = 3: 8 ≤ 9; 0⁰ = 1 ≤ k needs k ≥ 1; b ≤ 0 gives φ(a) < 0 ≤ φ(a); spectrum nonempty since 2 ≲ 1 fails | holds; k ≥ 1 is needed and stated | none |
| 3.1 span and curve lemmas | a(t) = (1, t), u = (1, 0) over ℚ; 𝔽₂, c(z) = (z, 1) | coefficients 3 − 3 + 1 = 1, 3 − 6 + 3 = 0, 3 − 12 + 9 = 0; {(1,1)} closed, c(0) = (0,1) outside | (b) over any field, (d) needs K infinite | none |
| 3.2 closure in a format | A empty; A = {0}; W over ℚ | closure ∅; closure {0}, F = 0; curve value at 0 is the supplier's W with the third index exchanged, coordinates (1,0,1), (0,1,1), (0,0,0) | holds | none |
| 3.3 border restriction | S = ⟨2⟩, T of format (2,2,2); S of dimension 0 | 4 positions per party, C(n+3, n)³, 64 at n = 1; only T = 0 | holds, E finite allowed | none |
| 3.4 `le_borderRank` | no party, scalar 1/2 over ℚ; T = 0 | border rank sInf ∅ = 0 while the inclusion ℚ → ℝ is a spectral point with value 1/2; 0 ≤ 0 | the two-party hypothesis is needed and present in Lean | none |
| 3.5 Strassen's degeneration | h = 2, 3, 4, 5 | weight sum (i + j + k − q)²; maxima 3, 7, 12, 19 = ⌈3h²/4⌉; h = 3 row 1,3,6,7,6,3,1 | as stated | none |
| 4.1 prices, non-examples | average of two log flattening ranks on T, U with ranks (N,1), (1,N); square | sum has ranks (N,N): log₂ N against (log₂ N)/2; geometric mean √2, √2, and 3 ≠ 2√2 on the direct sum | no sum constant, as stated | none |
| 4.2 `IsPrice.normalisation` | δ = 0; T = U = ⟨1⟩; zero tensors; binomial blocks | 0 ≤ H ≤ H(⟨R⟩) = 0; Σ C(n,k) = 2ⁿ; bounds (F(T)+F(U))ⁿ/(n+1) ≤ F(T⊕U)ⁿ ≤ 2^(c(log₂(n+1)+1)/δ)(F(T)+F(U))ⁿ | F is a spectral point; sum constant used only in the upper bound | none |
| 4.4 subsets and sums | ⟨m⟩ as m rank-one terms on two parties; δ_H(S) > 0 forces two parties | log₂ m = log₂ Σ 2⁰ | bound attained | none |
| 5.1 `PriceSystem` | S empty or a point padded to a pair; two points at distance ℓ and at distance 0; value 7 at zero tensors | padded tensor is ≈ ⟨1⟩, price 0 = 0; unique system ℓ·log₂ rank; zero system; excluded by the normalisation field | fields consistent, structure inhabited | none |
| 5.3 pull-back | f collapsing a, b | (ii) reads 0 = d(a, b) = d(fa, fb) | holds for non-injective isometries | none |
| 6.1 `upperPrice` | rank one; wire; a = b | empty wire system, cost 0; itself, cost d·log₂ q; `{a, a}` one party, both sides 0 | defining set nonempty by the format bound | none |
| 6.3 (R6)–(R8) | n = 0 in (R6); ⟨m⟩ on two sites at distance 1; Kraft m = 2 | n = 0 would give UP = 0 against d(a, b); 2ⁿ ≤ 2^(2εn) fails for ε < 1/2; log₂ m exact; multinomial·Π 2^(−ℓᵢnᵢ) ≤ 1 | n ≥ 1 needed and stated | none |
| 6.4 `upperPrice_pair` | d = 0; a = b; cut integration | both sides 0; D·log₂ R_k ≤ cost since a wire crosses for ρ in an interval of length ≤ d(s, t); n·D·log₂ rank ≤ rD + P | equality | none |
| 6.5 `isWidth_halfPerimeter` | n = 1; n = 2, q = 3, α = (1,0,2), β = (0,1,0); four collinear points 0,1,2,3 | L/2 = d(a,b); letters 1, 2, 0 accepted, E = 1; E = Σ(βᵢ − β₀)² after telescoping; L/2 = 3 = tree length | holds; alphabet (q−1)(n+1) < (n+2)q | none |
| 7.2(b) copying (not in Lean) | exponents; cut model with z outside A and inside | sum r(q−1) + g − h + (r−1)v₁ − Σvⱼ, maximum 2r(q−1) = L − 1; (g−h)² and Σ(vⱼ−v₁)² site-local; 2·log₂ q = log₂ q + 1·log₂ q; increment 0 | holds | C03 |
| 7.3 / 7.4 `sharedBitPrice_laws` | A = ∅; a = b = c; a = b ≠ c; cut model A = {a} | 0 ≤ δ; 0 ≤ 0; 2d ≤ 2d; 2 ≤ 2; submodularity for all pairs fails: d(x,y) > 0 | three laws hold, δ(∅) = 0 consistent | none |
| 8.1 `firstIntrinsicVolume` | {a}, a ≠ 0; {a, b} off the origin; ∅; square; tetrahedron; cube | parallel length 2r, coefficient 0; 2·len·r + πr², 2·len/κ₁ = len; 0; 2; 6·(π − arccos(1/3))/(2π) = 1.8245; 12/4 = 3; κ₀ = 1 | linear span in place of affine span is harmless | C01 |
| 8.2 density | D = 1; b″ = 2φ; cos³θ | values max and −min span ℝ²; even Taylor coefficients ≠ 0, k = 0 gives total mass 0; (3cos θ + cos 3θ)/4 | holds; route complete | none |
| 8.3 `eq_firstIntrinsicVolume` | C a point; C a segment; diameter on a rhombus; regular tetrahedron | 0; diameter by tree bound and monotonicity; √3 + 1 > 2; submodularity and (iii) alone give 3/2 + 3/2 − 1 = 2 against W = 1.8245 | steps 1–8 recomputed, bound g′₊(t) ≤ W(S) holds for hR ≤ t | C02 |
| 9.1 binor identity | all 16 coordinates | 1 = 1 + 0 twice; 1 = 0 + 1; 0 = 1 − 1; ten zeros | holds over ℤ | none |
| 9.2 `hasCheapResolutions_iff` | cut models A = {1,3}, {1,2}, {1}; D = 1; square | sums (0,·,·), (2,0,2), (1,1,1); 2^w terms; 2√2 > 2 | both directions; u + v ≤ w needs F(Yᵢ) ≥ 1, true | none |
| 9.3 three sites | cut {a} | d = (1,1,0), s = 1, θ = (1,0,0); θ forced equal to the Gromov products | holds | none |

**Library declarations opened at the pins** (file, declaration): Tau Ceti `LinearAlgebra/CoordTensor/Basic.lean` (`CoordTensor`, `restrictLE`, `restrictLE_refl`, `restrictLE.trans`, `restrictLE.add`, `restrictLE.mul`, `antisymmRel_restrictLE_of_coeff_eq`, `restrictLE_unaryCast_iff`, `tensorRank`, `tensorRank_eq_sInf_restrictLE_unaryCast`), `LinearAlgebra/Matrix/Kronecker/Pi.lean` (`Matrix.kroneckerPi`), `LinearAlgebra/CoordTensor/BorderRank.lean` (`HasBorderDecomposition`, `borderRank`, `borderRank_le_tensorRank`), `Algebra/Order/AsymptoticSpectrum/` (`IsStrassenPreorder`, `isStrassenPreorder_le`, `asymptoticSpectrum`, `AsymptoticSpectrum.map_zero`, `map_eq_of_antisymmRel`, `map_unaryCast`, `map_npowRec`, `asympLE`), `Order/Lattice/Submodular.lean` (`IsSubmodular`), `MeasureTheory/Integral/RieszMarkovKakutani/Dual.lean` (`StrongDual.exists_unique_vectorMeasure_regular`). Mathlib: the names of "From Mathlib" exist in the files given (`Metric.gromovProduct`, `gromovProduct_nonneg`, `gromovProduct_add_gromovProduct₁₂`, `SeparationQuotient.instMetricSpace`, `MvPolynomial.zeroLocus`, `vanishingIdeal`, `Polynomial.eq_zero_of_infinite_isRoot`, `Lagrange.interpolate`, `Sym.card_sym_eq_choose`, `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag`, `finPiFinEquiv`, `Fintype.equivFin`, `linearIndependent_algebraMap_comp_iff`, `geometric_hahn_banach_closed_point`, `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`, `ProbabilityTheory.gaussianReal`, `Nat.unaryCast`, `npowRec`, `Real.logb`, `convexHull`, `stdOrthonormalBasis`, `measureSpaceOfInnerProductSpace` and the rest). The pinned Tau Ceti has no duality theorem, flattening rank, matrix multiplication tensor, strict comparison, price or intersecting submodularity: nothing stated here is already proved there.

**Supplier citations.** All four suppliers are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AsymptoticSpectra 1.1, 1.2, 3.1, 3.3 and its "Junk values" | yes | yes | spectrum, factors 2^f(n), log₂ |
| Conventions, 3.4 | BilinearComplexityAndBorderRank Conventions "Parties" | yes | yes | 1/2 over ℚ has border rank 0 |
| 1.1 | AsymptoticSpectra 3.1, 3.2 | yes | yes | carrier, `flatRank`; monotone flattening is its Lemma G |
| 1.2, 3.5 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor`, indices (i,j), (j,k), (k,i) |
| 2.1 | AsymptoticSpectra 1.1, 1.2, 1.3 | yes | yes | `asympLE_iff_forall_mem_asymptoticSpectrum`, `isCompact_asymptoticSpectrum`; nonemptiness stated in 1.2 |
| 2.2, 4.2 | AsymptoticSpectra 3.1 (and 1.2, 1.3, 3.2 in prose) | yes | yes | `isStrassenPreorder_restrictLE` with two parties; t ≤ 0 iff coefficients vanish |
| 3.4 | BilinearComplexityAndBorderRank 2.1, 2.3 | yes | yes | `isBorderDecomp_spec`; `tensorRank_wTensor`, border rank 2 |
| 5.1, 6.4 | AsymptoticSpectra 3.1, 3.2 | yes | yes | `flatRank_mem_asymptoticSpectrum`, `asymptoticSpectrum_restrictLE_fin_two` |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes | yes | all nine names present; 5.3 gives V₁ = (dκ_d/(2κ_(d−1)))·w |
| 8.1, 8.3 | MeanWidthAndCauchyFormulas §1.1, §3.1 | yes | yes | additivity of support functions and of the mean width |

**Dependency check.** Output: `depcheck: 37 roadmaps, 141 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every `*Needs:*` line read; each lists what its statement and route use.

**Sources: the seeded sample.** 1.1, 4.1, 4.4, 5.1, 5.3: OAI26 Sections 1.1 (pp. 2–3), 2.1 (p. 7), 2.2 with (2.1)–(2.3) (pp. 7–9) read at OAI26 lines 79–98 and 246–370; the locators and what each is cited for agree. 2.1: Fri21 Definition 2.4 (p. 6, line 214) and the final assertion of Corollary 2.18 (p. 9, lines 320–335); Str88 Theorem 2.4 and Corollary 2.6 (p. 114, lines 476, 494); OAI26 Lemma 2.2 (pp. 9–10, line 387), which assumes X, Y nonzero, a hypothesis the README's form does not need. 3.2: CHNVZ25 Definition 2.1, Theorem 2.2, Lemma 2.3, Corollary 2.4 over an arbitrary field, with the count in the proof of Theorem 2.2 (lines 331–400, 470, 531); OAI26 Lemma 2.1 (p. 9). 7.3: OAI26 Proposition 5.2 (pp. 23–24). 8.1: OAI26 Section 5.2 (p. 25). 8.2: OAI26 Lemma 5.4 (p. 26); SS07 p. 2 (approximation criterion), p. 3 (triangle theorem) and Theorem 2 (pp. 3–4). 8.3: OAI26 Theorem 5.3 (pp. 25–26), which is for a whole Euclidean space as the README says; the file EuclideanPrice.lean of OAI26lib has the five laws on a subset. 6.1, 6.3, 6.4 and 9.2 cite no source, as the Conventions say; their routes were recomputed (rows above). Outside the sample I also read Str87 Lemma 6.5, Theorem 6.6, Corollary 6.7 (pp. 437–439), Str88 Theorem 3.10 (p. 126), Str91 Section 6 (pp. 161–162), CVZ23 Remarks 1.2, 1.3 and CVZ19 Theorem 1.1.8: all as cited. No locator was flagged as unverified by the author. All ten cited works are in the manifest.

**Duplication and ownership.** Searched the roadmaps on main, the 350 open pull requests and the board's packages by object (placed tensors, price systems, upper price, intersecting submodular functions, strict comparison, closure of spectral points under degeneration, the bound by border rank, Strassen's degeneration of ⟨h,h,h⟩, the four-point criterion): no other owner. AsymptoticSpectra lists border rank, degeneration and the asymptotic subrank as not treated; BilinearComplexityAndBorderRank owns approximate decompositions, border rank and W and leaves asymptotic spectra beyond AsymptoticSpectra untreated; its flattening bound is the case of 3.4 at a flattening rank and is not restated here. The four-point predicate of ContinuumRandomTrees and the submodular functions of MatroidOptimization are not redefined. The two consumers named in "Downstream consumers" exist nowhere yet and the README says they are planned.

Overlap check: read BilinearComplexityAndBorderRank, AsymptoticSpectra, LowRankRandomizedAndTensorApproximation, GroupTheoreticMatrixMultiplication, IntegralGeometryOfConvexBodies; nothing shared.

**Downstream use.**

- Downstream use: the shared-bit price of a jointly convex price system on a convex set is W (README 8.3, consequence; the result of OAI26 Theorem 5.3), 5 clauses: price system on C → 5.1 `PriceSystem` on the subtype; Euclidean distance → Mathlib's metric on a subtype; monotone, intersecting submodular, triangle bound → `PriceSystem.sharedBitPrice_laws`; joint convexity → hypothesis (i) of 8.3; W → 8.1 `firstIntrinsicVolume`. Written and elaborated against the file with `H : PriceSystem K C` and conclusion `H.sharedBitPrice S = firstIntrinsicVolume (S.image Subtype.val)`; it needed `[DecidableEq E]` and nothing the README does not mention.
- Downstream use: the upper price of a tensor on two sites (README 6.4, used by the planned consumers), 4 clauses: sites in a pseudometric space → Mathlib; tensor on {a, b} → Tau Ceti carrier; upper price → 6.1 `upperPrice`; rank → `TauCeti.CoordTensor.tensorRank`. In Lean as `upperPrice_pair`.
- Downstream use: the four-point criterion (README 9.2), 4 clauses: crossing tensor and square terms → 9.1, `label`; cheap resolutions → `HasCheapResolutions`; spectral points on four parties → `TauCeti.asymptoticSpectrum`; wire pseudometric → 4.3. In Lean as `hasCheapResolutions_iff`.

**Copyright and arrangement.** The README's statements, routes and docstrings are in its own words; where a route is the preprint's proof (7.2(b), 8.2, steps 1 and 3–6 of 8.3) it shares the formulas the mathematics forces and no run of more than five words. Layers against the preprint's contents: Layers 1, 4 and 5 all draw on its Section 2.2, Layer 2 is its Section 2.4 placed before them, Layers 3, 6 and 9 have no section there, and its Sections 2.3, 3, 4 and 6 and Parts II–III are absent; Layers 7 and 8 follow its 5.1 and 5.2 because 8.3 needs 7.1–7.4. No table, figure or list is taken over.

Source independence: 17 passages compared with 5 sources (OAI26, Fri21, CHNVZ25, Str87, SS07), none shared; largest share OAI26, 26 of 45 locators; contents compared with OAI26: independent.

Research link: Layers 2–3 are in Strassen's theory of asymptotic spectra (Strassen 1987, 1988; Christandl, Vrana, Zuiddam 2023; Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam 2025); Layer 8 uses Schneider's triangle theorem (Schneider, Schuster 2007); Layers 4–9 are stated in the unrefereed preprint OAI26. Rests on the README's sources and their texts.

## Not verifiable

- OAI26lib, file SliceRestriction.lean, cited in 1.6 as context: only EuclideanPrice.lean of that library is among the texts I could read, so the sentence that the library "has a form of" the slice restriction was not checked. No statement depends on it; 1.6 was verified by computation.
- Str87, Str88 and Str91 were read through OCR of scans; theorem numbers and running-head page numbers are legible, some displayed formulas are not (the bound of Str87 Theorem 6.6 was confirmed from the "in particular" line and the recomputed maxima).

## Source issues

- none

## For the human reviewers

- **Scope.** 26 of the README's 45 source locators go to OAI26, a preprint of 24 November 2026 with a corporate author, not refereed; Layers 4–9 have no refereed source for their main statements (README Conventions, "Sources").
- **Scope.** 6.1–6.5, 9.1–9.2 and the convex-set form of 8.3 cite no published source; their routes are the README's own. I recomputed them and found no error.
- **Scope.** The two consumers named in "Downstream consumers" (README line 814) are planned roadmaps found neither on main, nor among open pull requests, nor on the board.
- **Licence.** OAI26 and OAI26lib were fetched from a raw file host of the repository openai/math and are recorded as `author-page`; the manifest's version note says Apache-2.0. I did not read a licence file.
- **Licence.** The hypotheses of `eq_firstIntrinsicVolume` have the same shape as the structure `DiagonalPriceLawsOn` in openai/math, `lean/OAI/LinearAlgebra/SpectralBooks/EuclideanPrice.lean` (a function on `Finset E`, a set `C`, five laws); names and statement differ.
- **Licence.** The routes of 7.2(b), 8.2 and steps 1, 3–6 of 8.3 follow the proofs of OAI26 Proposition 5.2, Lemma 5.4 and Theorem 5.3 step by step, in different words (OAI26 lines 1059–1100, 1141–1215).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a642ac0bbf9ace3720b92d40bbfe5f47d9a3bc0a", "job": "REV-PKG-SpectralPointsOfPlacedTensors", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
