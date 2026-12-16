<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36530#issuecomment-7786062716 -->
Red team round 1 pass a (claude) of a642ac0

Verdict: needs_changes

**Source independence:** 12 passages compared with 6 sources (OAI26 at Sections 2.1, 2.2, Lemmas 2.1, 2.2, Proposition 5.2, Theorem 5.3, Lemma 5.4; Fri21; Str87; CHNVZ25; CVZ23; SS07), none shared beyond formulas (the routes of 7.2(b), 8.2 and 8.3 steps 3–6 follow the same proofs as OAI26 lines 1060–1100, 1140–1190 and 1200–1218, in the roadmap's own sentences); largest share OAI26, 31 of 64 locators; contents compared with OAI26 (Sections 2.1–2.4, 3, 4.1–4.4, 5.1–5.2, 6, Parts II–III): independent (Layers 2 and 3 precede prices, Layers 6 and 9 have no counterpart, OAI26 Sections 2.3, 3, 4 and 6 are not planned).

**Research link:** Layers 2–3 state Strassen's spectral duality in strict form (Strassen 1988; Fritz 2021) and the closure method of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); 3.5 is Strassen (1987); Layers 4–8 are the price calculus and shared-label theorem of the OpenAI preprint (2026). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Lean definition of W re-encodes by hand a definition the pinned Tau Ceti already has, and the supplier contracts do not name it

   An implementer of 8.1 cannot apply any theorem about intrinsic volumes to `firstIntrinsicVolume`
   without first proving that it is the library's `V₁`, and a reader of the contracts is told that the
   Lean definition of W rests on Mathlib's volume alone. The pinned Tau Ceti has
   `TauCeti.steinerPolynomial` and `TauCeti.intrinsicVolume` in
   `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`: for a finite-dimensional real
   inner product space of dimension `d`, `intrinsicVolume j K` is, for `j ≤ d`, the coefficient of
   `ε^(d−j)` of the Lagrange interpolant of `i ↦ volume.real (K + closedBall 0 i)` at the nodes
   `0, …, d`, divided by `(unitBallVolume (d−j)).toReal`, and `0` for `j > d`. The eleven-line body of
   `firstIntrinsicVolume` in `Suggested.lean` (lines 286–297) is that definition at `j = 1`, written
   out again on `EuclideanSpace ℝ (Fin d)` with `d` the dimension of the span of `S`: same nodes, same
   values, same coefficient `d − 1`, same case `d = 0`; the only differences are the closed unit ball
   in place of the open one in the denominator (equal volumes) and `d` in place of
   `finrank ℝ (EuclideanSpace ℝ (Fin d))`. README 8.1 (line 672) describes the hand-made encoding and
   cites only IntegralGeometryOfConvexBodies 1.2; the list "From Tau Ceti" (lines 866–873) has no
   entry for it, and the Mathlib entry `measureSpaceOfInnerProductSpace` (line 864) is given as what
   the Lean definition of W uses.

   Smallest repair: import `TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume` and let the
   body be `TauCeti.intrinsicVolume 1` applied to the image of the hull under
   `(stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr` (the image set already written at
   lines 291–292); in 8.1 replace the description of the interpolation by one sentence saying that the
   Lean definition is the pinned `TauCeti.intrinsicVolume 1` of that image; add the file and the two
   names under "From Tau Ceti". The value on the instances I computed is unchanged: `S = {0}` gives
   `d = 0` and `0`; `S = {a}`, `a ≠ 0`, gives `d = 1`, parallel volume `2r`, coefficient of `r⁰` equal
   to `0`; `S = {0, e}`, `‖e‖ = 1`, gives `1 + 2r`, coefficient `1`, divided by `κ₀ = 1`. I did not
   elaborate the repaired definition (no Lean was run in this pass).

One finding (P2), two small corrections, one format note. The mathematics of all 36 sections and
all 22 declarations was recomputed by hand (tables below); no stated result was found false.

## C01 — The "non-example without (i)" of 8.3 lives on four points, so it does not show that joint convexity cannot be dropped from the theorem as stated

The theorem of 8.3 is about a function on the finite subsets of a convex set C. The third Check
(line 740) gives a function on the subsets of the three vertices and the centre of an equilateral
triangle, which is not a convex set; its arithmetic is right (tree distances 1 and 1/√3, value
1 + 1/√3 ≈ 1.577 against W = 3/2), but a reader takes from the label that the four other laws on a
convex C do not force W, which the Check does not establish. Would the author either say so in the
Check ("on this four-point set; no extension to the triangle is claimed") or give an extension to
the closed triangle that keeps the four laws?

## C02 — The hypothesis of at least two parties in `le_of_mem_zeroLocus_restrictions` is not needed by the statement

With no party the restrictions of S over E are the single scalar S (the Kronecker product of an
empty family is 1), its Zariski closure is itself, so T = S and F(T) = F(S). With one party the
spectrum is empty: ⟨2⟩ is the all-ones vector of length 2, a restriction of ⟨1⟩, so a spectral
point would satisfy 2 ≤ 1. The statement is therefore true without `hι`; the hypothesis is harmless
and matches the convention of the README (line 5), so this is only a remark: keep it for
uniformity, or drop it.

## N01 — Form

The docstring of `firstIntrinsicVolume` writes the Steiner variable ε and README 8.1 writes r; one
letter for both would help a reader match them.

## Questions for the author

- 3.5 is statable at the pins with the roadmap's own `label`: on `Fin 3`,
  `F (label {0,1} h * label {1,2} h * label {2,0} h) ≥ h(h+1)/2` for every spectral point (by the
  triangle item of 1.2 the product is ≈ ⟨h, h, h⟩, and `mmTensor` is not in the pinned Tau Ceti).
  The Summary lists it as a consequence inside the border-restriction bullet, not as a headline of
  its own, so I did not raise its absence; does the author regard it as a headline?
- 8.3 in the generality stated (an arbitrary convex C, no homogeneity, joint convexity as a
  hypothesis) is proved by no source; I followed steps 1–8 and found no gap (see the table), but a
  second reading of steps 2, 7 and 8 by someone who writes them out in full would be worth having
  before the statement is treated as certain.

## Dependency check

Output of the mechanical direction check for this README against the merge order: `depcheck: 37
roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line for this roadmap.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AsymptoticSpectra 3.1, 3.2 | yes (main) | yes | `CoordTensor`, `restrictLE`; `flatRank` defined in 3.2; monotonicity of flattening ranks is in the route of 3.1 |
| 1.2 | AsymptoticSpectra 3.1, 3.3 | yes | yes | `mmTensor` coordinates ((i,j),(j,k),(k,i)) agree with the triangle of wires 0–1, 1–2, 2–0 |
| 2.1 | AsymptoticSpectra 1.1, 1.2, 1.3 | yes | yes | `asympLE_iff_forall_mem_asymptoticSpectrum`, `isCompact_asymptoticSpectrum`; 1.2 also states that the spectrum is nonempty |
| 2.2 | AsymptoticSpectra 3.1 | yes | yes | `isStrassenPreorder_restrictLE` (at least two parties), `abstractRank_restrictLE` |
| 2.2, 5.1 Checks | AsymptoticSpectra 3.2 | yes | yes | `asymptoticSpectrum_restrictLE_fin_two` |
| 3.4 | BilinearComplexityAndBorderRank 2.1, 2.3, Conventions "Parties" | yes (main) | yes | `IsBorderDecomp`, `isBorderDecomp_spec` (nonempty party set), `tensorRank_wTensor` (R = 3, border rank 2); junk value 0 of the scalar 1/2 |
| 3.2 Check | BilinearComplexityAndBorderRank 2.3 | yes | yes | W there has coordinates (0,0,0), (0,1,1), (1,0,1): the Check's tensor after swapping the third index |
| 3.5 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor` |
| 4.2 | AsymptoticSpectra 3.1 | yes | yes | |
| 6.4 | AsymptoticSpectra 3.1, 3.2 | yes | yes | `flatRank_mem_asymptoticSpectrum` |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes (main) | yes | all eight declaration names present; `surfaceArea_eq` needs interior points and d ≥ 1, used for a nondegenerate triangle in its plane |
| 8.1 | MeanWidthAndCauchyFormulas §1.1, §3.1 | yes (main) | yes | `realSupportFunction_spec` (additivity, Lipschitz), `meanWidth_spec` (2∫h dσ, additive, monotone) |
| Conventions | AsymptoticSpectra Conventions "Junk values"; MeanWidthAndCauchyFormulas §3.1; IntegralGeometryOfConvexBodies 5.3 | yes | yes | |
| Scope | ContinuumRandomTrees 1.3; MatroidOptimization (`TauCeti.IsSubmodular`) | yes (main) | yes | named as non-suppliers; 1.3 is "The four-point condition" |

No supplier addition is made (`additions.json` is empty) and the README declares no gap.

## The pass: Suggested.lean declarations

| declaration | context | instances tried, values | result |
|---|---|---|---|
| `IsNonzero` | `[Field K]`, any ι | all dims 0: no coordinate, false; ⟨1⟩: true | ok |
| `label` | `[DecidableEq ι]` | S = ∅: dims 1, coefficient 1 (= ⟨1⟩); S = {a}: all-ones vector; S = univ, q: coefficient 1 on the diagonal (= ⟨q⟩); q = 0: dims 0 on S | ok |
| `pad` | `[DecidableEq X]`; the type does not mention `Field K`, none needed | S = S′: same tensor up to `Fin.cast`; S = ∅: scalar c ↦ c·⟨1⟩ | ok |
| `exists_le_unaryCast_mul_npowRec` | `[Zero R] [One R] [Add R] [Mul R]` | ℕ, a = 2, b = 3: k = 1; a ≈ 0: 0 ≤ k·bⁿ and 1 ≤ k at n = 0; b ≤ 0 impossible (φ(a) < φ(b) ≤ 0 ≤ φ(a)); spectrum nonempty by duality | true |
| `le_of_mem_zeroLocus_restrictions` | `[Fintype ι] [DecidableEq ι]`, `Algebra K E` | S = 0: closure {0}, T has zero coordinates, F = 0; E = K finite: closure is the set itself; zero and one party (C02) | true |
| `le_borderRank` | same | zero T: 0 ≤ 0; W: F ≤ 2; no party, 1/2 over ℚ: fails, excluded by `hι` | true |
| `IsPrice` | `[Fintype ι] [DecidableEq ι]` | zero function: price, every c; log₂ flattening rank: c = 1; average over two cuts: no c (ranks (N,1), (1,N), sum (N,N)) | ok |
| `IsPrice.normalisation` | `hι` | δ = 0: 0 ≤ H ≤ H(⟨R⟩) = 0; δ > 0: F(T ⊕ U)ⁿ between (F(T)+F(U))ⁿ/(n+1) and 2^(c(log₂(n+1)+1)/δ)(F(T)+F(U))ⁿ; T = U = ⟨1⟩: Σ C(n,k) = 2ⁿ | true |
| `PriceSystem` | `[PseudoMetricSpace X] [DecidableEq X]` | inhabited: cut model of a flattening rank; two points at distance ℓ: ℓ·log₂ rank only; padding from ∅ or a point gives 0, consistent with ≈ ⟨1⟩ | ok |
| `PriceSystem.sharedBitPrice` | | δ(∅) = δ({a}) = 0; δ({a,b}) = d(a,b) | ok |
| `HasExactSupply` | | empty list: product 1 = ⟨1⟩, rank-one tensors at cost 0; wire with equal ends: vector, cost 0; p < 0: none | ok |
| `HasShortSupply` | | m = 0 forces zero coordinates; zero summands allowed, harmless | ok |
| `upperPrice` | | set nonempty by the format bound, bounded below by 0 | ok |
| `IsWidth` | `(K)` explicit | singletons: 0 ≤ w·log₂ q | ok |
| `upperPrice_pair` | | a = b: vector, rank 1, 0 = 0; d(a,b) = 0: 0 = 0; d > 0: cut integral gives D·log₂ R_k ≤ cost, rank(T)ⁿ ≤ 2^r·max R_k | true |
| `isWidth_halfPerimeter` | | n = 1: L/2 = d(f₀,f₁), agrees with `upperPrice_pair`; all points equal: 0; n = 2, q = 3 configuration α = (1,0,2), β = (0,1,0): accepted, E = 1; the sum binds tighter than `+`, so the closing edge is outside it | true |
| `IsIntersectingSubmodular` | | tree length: holds, and not submodular (δ{x,y} + δ∅ > 0) | ok |
| `PriceSystem.sharedBitPrice_laws` | | cut model: δ ∈ {0,1}, all three laws; a = b: 2d(a,c) ≤ 2d(a,c); b between a and c: equality | true |
| `firstIntrinsicVolume` | real inner product space | see R01: {0} ↦ 0, {a} ↦ 0, unit segment ↦ 1 | ok, duplicate (R01) |
| `eq_firstIntrinsicVolume` | `[DecidableEq E]` | C a point: 0 = 0; C a segment: hull invariance gives the length; δ = W satisfies all hypotheses (support functions); diameter fails `hsub` (√3 + 1 > 2) | true as far as I can follow (Questions) |
| `HasCheapResolutions` | `(K)` | D = 1: the 2^w terms of 9.1; parties 0–2, 1–3 against 0–1, 2–3 and 1–2, 3–0 as in README | ok |
| `hasCheapResolutions_iff` | | cut A = {0,1}: sums 2, 0, 2; A = {0}: 1, 1, 1; A = {0,2}: 0 ≤ 2; "only if" F(X)^w ≤ 2^(w/D)·max^w; "if" count K₀·2^k·(2(k+1))^(w/k) | true |

## The pass: README sections

| section | instances tried, values | result |
|---|---|---|
| 1.1 | padding {1,2} ⊂ {1,2,3}, T = U = ⟨1⟩: flattening ranks across {3} are 1 and 2; grouping 2, 3: E₁₃(2), E₁₂(2) ↦ ⟨2⟩, ranks across {3} are 2, 1 | ok |
| 1.2 | E₁₂(2) ⊗ E₂₃(2): ranks 2, 4, 2; S = {a}: ≈ ⟨1⟩ | ok |
| 1.3, 1.4 | m = 1; T₂ = −T₁; e₀e₀ + e₁e₁ = ⟨2⟩ ≤ ⟨1⟩ ⊕ ⟨1⟩ | ok |
| 1.5 | e₀e₀, e₁e₁ ≤ ⟨1⟩, sum ⟨2⟩ ≰ ⟨1⟩, ≤ ⟨1⟩ ⊗ Δ_J(2) | ok |
| 1.6 | slices: (column of T_k) ⊗ (row of T_k′) span V_B ⊗ V_C ∋ T_k; over ℤ: 2 is not a multiple of 4 | ok |
| 2.1 | step 1 with a = 2, b = 3: ℓ = 3, 8 ≤ 9; steps 3–5 recomputed, k = N·max(1, r₁)^n₀ | ok |
| 2.2 | two parties: k = 1 | ok |
| 3.1 | N = 2, n = 2: 3 ≤ 9; N = 0: C(n−1, n) = 0; 3a(1)² − 3a(2)² + a(3)²: 1, 0, 0; 𝔽₂ non-example | ok |
| 3.2 | W as the value at 0 of ε⁻¹((e₀+εe₁)³ − e₀³); A = ∅: closure ∅ | ok |
| 3.3 | S = ⟨2⟩, format (2,2,2), n = 1: 4³ = 64; profile expansion of A^⊗n; K-span step | ok |
| 3.4 | z^(−h) at one party gives T + zR(z); no party: 1/2 ↦ 1/2 > 0 | ok |
| 3.5 | a + b + c = (i+j+k−q)²; h = 2: 1,3,3,1; h = 3: 1,3,6,7,6,3,1; h = 4, 5: 12, 19 | ok |
| 4.1 | cut price: c = 1; average of two cuts: (log₂N)/2 against log₂N; square: √2, √2, 3 ≠ 2√2 | ok |
| 4.2–4.5 | see `IsPrice.normalisation`; tree bound equality on a path crossing once; B = ∅ in the slice inequality | ok |
| 5.1–5.3 | two points; distance 0; value 7 at zero tensors; pull-back with f a = f b: 0 = d(a,b) | ok |
| 6.1–6.3 | format bound; (R6) with n = 0 would give 0; ε < 1/2 contradiction 2ⁿ ≤ 2^(2εn); Kraft m = 2 | ok |
| 6.4 | wire crossing interval of length ≤ d(s,t) | ok |
| 6.5 | telescoping identity; range (q−1)(n+1) < (n+2)q; c_(q^k)/k → L·log₂ q | ok |
| 7.1 | both directions of the increment form | ok |
| 7.2 | exponent sum r(q−1) + (g − h + (r−1)v₁ − Σv_j), maximum 2r(q−1) = L − 1; (g−h)² and Σ(v_j−v₁)² site-local on the supports; L_m ≤ 2r·q^m; cut-model equality case | ok |
| 7.3, 7.4 | δ(S)·log₂(h(h+1)/2) ≤ perimeter·log₂ h; tripod | ok |
| 8.1 | square 2; tetrahedron 6(π − arccos(1/3))/(2π) = 1.8245; cube 3; c₁·(1/2) = 1 | ok |
| 8.2 | limit of the quotient in both cases; b″ = 2φ; D = 1; cos³θ | ok |
| 8.3 | steps 1–8; diameter; star tree 1 + 1/√3; tetrahedron bound 2 | ok (C01) |
| 9.1 | binor identity at all 16 coordinates; ranks 4^w, 4^w, 1 | ok |
| 9.2 | see `hasCheapResolutions_iff` | ok |
| 9.3 | cut {a}: s = 1, θ = (1,0,0); θ gives n² on ⟨n,n,n⟩ | ok |

## Verified sound

- Declarations read: 22 of 22 (13 definitions, 9 theorems), each against its README statement and
  its elaborated type; no `set_option`, no `lemma`, no sorry'd data, no placeholder, no padding
  theorem (every theorem is a headline or a named corollary of one); the module docstring names
  the one headline not stated (7.2(b)) and why.
- Targets read: 36 of 36 sections, every line of the README.
- Locators verified against the texts: 33. OAI26 Sections 1.1, 2.1, 2.2 with (2.1)–(2.3), Lemmas
  2.1, 2.2, 2.3, Proposition 5.2 and the paragraph after it, Section 5.2, Theorem 5.3, Lemma 5.4,
  Theorems 1.1, 1.2 (printed pages as cited); Fri21 Definition 2.4, Corollary 2.18 final assertion
  (p. 9); Str87 Lemma 6.5, Theorem 6.6, Corollary 6.7 (pp. 437–439); Str88 Theorem 2.4, Corollary
  2.6, Theorem 3.10 (p. 126); Str91 Section 6 (pp. 161–162); CHNVZ25 Definition 2.1, Theorem 2.2,
  Lemma 2.3, Corollary 2.4; CVZ23 Remarks 1.2, 1.3, Corollary 3.31; CVZ19 Theorem 1.1.8; SS07
  pp. 2–3 and Theorem 2.
- Checks tested: all 95, each recomputed; none false, none vacuous except as in C01.
- Sibling citations checked: 14 rows above, all found with the hypotheses used.
- Pinned declarations opened: every name of "From Tau Ceti" and "From Mathlib" exists in the file
  given (`Metric.gromovProduct_add_gromovProduct₁₂` reads g(x;y,z) + g(y;x,z) = d(x,y), as 9.3 uses
  it; `linearIndependent_algebraMap_comp_iff` has the hypotheses the README states).
- Ownership: no other roadmap on main or open (searched by object: intersecting submodular
  functions, strict comparison and Positivstellensatz for Strassen preorders, combinatorial
  degeneration, spectral points against border rank, price systems, triangle support functions)
  states any target of this roadmap; the pinned Tau Ceti has none of them except the definition of
  R01.
- Policy: the pull request changes only the package folder; no pull-request number, process word,
  machine path or extraction line number in the README or the Lean file.

## Not verifiable

- That the repaired `firstIntrinsicVolume` and the present file elaborate: no Lean was run.
- 8.3 at full rigour (Questions): its route is original to the roadmap and no source states it in
  this generality.
- OAI26lib beyond the one file whose text I had (EuclideanPrice.lean): the files the README names for
  1.6 (SliceRestriction.lean) were not read.

Source independence: 12 passages compared with 6 sources (OAI26 at Sections 2.1, 2.2, Lemmas 2.1, 2.2, Proposition 5.2, Theorem 5.3, Lemma 5.4; Fri21; Str87; CHNVZ25; CVZ23; SS07), none shared beyond formulas (the routes of 7.2(b), 8.2 and 8.3 steps 3–6 follow the same proofs as OAI26 lines 1060–1100, 1140–1190 and 1200–1218, in the roadmap's own sentences); largest share OAI26, 31 of 64 locators; contents compared with OAI26 (Sections 2.1–2.4, 3, 4.1–4.4, 5.1–5.2, 6, Parts II–III): independent (Layers 2 and 3 precede prices, Layers 6 and 9 have no counterpart, OAI26 Sections 2.3, 3, 4 and 6 are not planned).

Research link: Layers 2–3 state Strassen's spectral duality in strict form (Strassen 1988; Fritz 2021) and the closure method of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); 3.5 is Strassen (1987); Layers 4–8 are the price calculus and shared-label theorem of the OpenAI preprint (2026). Rests on the README's sources, read at their locators.

## Source issues

- none

## For the human reviewers

- **Scope.** The source with 31 of 64 locators, OAI26, is a preprint dated 24 November 2026 in its authors' repository, not refereed; README line 34 says 1.6, 6.1–6.5 and 9.1–9.3 cite no published source.
- **Scope.** Headlines `upperPrice_pair`, `isWidth_halfPerimeter`, `hasCheapResolutions_iff` and 8.3 in its stated generality are stated by no source I could read; their routes are the roadmap's own.
- **Licence.** `eq_firstIntrinsicVolume` takes the same five hypotheses, in the same form on `Finset E → ℝ` and a set `C`, as the structure `DiagonalPriceLawsOn` of openai/math, file `lean/OAI/LinearAlgebra/SpectralBooks/EuclideanPrice.lean`; names differ; I saw no licence text.
- **Licence.** OAI26 and OAI26lib are recorded with licence class author-page; the repository's licence was not in the texts I read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a642ac0bbf9ace3720b92d40bbfe5f47d9a3bc0a", "job": "RT-SpectralPointsOfPlacedTensors~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
