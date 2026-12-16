<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36530#issuecomment-7787417753 -->
Red team round 2 pass b (claude) of 5531746

Verdict: accepted

**Source independence:** 13 passages compared with 6 sources (OAI26 at Section 2.2, Lemma 2.1, Lemma 5.1, Proposition 5.2, Theorem 5.3, Lemma 5.4; Fri21; CHNVZ25; Str87; Str91; SS07), none shared beyond formulas and runs of three words; largest share OAI26, 26 of 45 source mentions in Layers 1–9; contents compared with OAI26 (Part I, Sections 2–6): independent. Layer 2 (its Section 2.4) precedes Layers 4 and 5 (its Sections 2.1–2.2) because 4.2 needs 2.2; Layers 6 and 9 have no section of the source; its Sections 2.3, 3, 4 and 6 have no layer. The routes of 4.2, 7.2(b), 8.2 and 8.3 (steps 1–6) are the source's proofs written anew.

**Research link:** Layers 2–3 state the strict form of Strassen's spectral theorem (Strassen 1988; Fritz 2021) and the closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025); 3.5 is Strassen (1987); Layers 4–8 are the price calculus and mean-width theorem of the unrefereed OpenAI preprint (2026). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and two format notes, none blocking. Every repair of
round 1 is present at this head and none introduced an error. The mathematics of all 36 sections and
22 declarations was recomputed independently of the round 1 passes (tables below).

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a F01 / pass b C01: `firstIntrinsicVolume` rebuilt V₁ by hand | repaired | `packages/SpectralPointsOfPlacedTensors/Suggested.lean`, the definition under "Layer 8": the body is `TauCeti.intrinsicVolume 1 ((stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr '' {v \| (v : E) ∈ convexHull ℝ (S : Set E)})`; the header imports `TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume`; README 8.1 says the Lean definition "is the Tau Ceti intrinsic volume `TauCeti.intrinsicVolume 1` of e(conv S)"; "From Tau Ceti" lists `TauCeti.steinerPolynomial`, `TauCeti.intrinsicVolume`. Recomputed on the pinned definition (coefficient of `X^(d−1)` of the interpolant at nodes 0, …, d, divided by `unitBallVolume (d−1)`, and 0 unless 1 ≤ d): S = {0} gives d = 0 and 0; S = {a}, a ≠ 0, gives parallel volume 2r, constant coefficient 0; S = {a, b} independent gives 2r‖a − b‖ + πr², coefficient 2‖a − b‖ over ω₁ = 2. |
| pass a C01 / pass b C02: the Check "without (i)" of 8.3 | repaired | README 8.3, third Check: "*Without (i), on a finite configuration.* … no extension of this function to the closed triangle keeping those laws is claimed". Values recomputed: legs 1/2, 1/2, 1/2 and 1/√3 − 1/2 give the distances 1 and 1/√3, total 1 + 1/√3, and equality in (iii) on {a, b, p}: 1/2 + 1/√3 on both sides. |
| pass a C02: `hι` not needed in `le_of_mem_zeroLocus_restrictions` | settled (kept, as the remark allowed) | With one party ⟨2⟩ ≤ ⟨1⟩ by the all-ones vector, so the spectrum is empty; the hypothesis is harmless and matches README 3.3. |
| pass a N01: ε against r | repaired | Docstring of `firstIntrinsicVolume`: "`r^(d−1)` … `r ↦ vol(K + r B)` at `r = 0, …, d`". |
| pass b C03: docstring's list of what is not stated | repaired | Module docstring: "Neither are the bound of README 3.4 for general degenerations nor the combinatorial degeneration of README 3.5 … nor the rules (R1)–(R9)"; README Conventions, "Formal statements", last sentence. |
| pass b C04: CVZ23 Remark 1.3 | repaired | README 3.4: "CVZ23 Remark 1.2 (pp. 6–7)"; docstring of `le_borderRank`: "Remark 1.2". Checked: Remark 1.2 (CVZ23 lines 272–287) has degeneration through the field with ε adjoined, the asymptotic coincidence and border rank; Remark 1.3 (line 288) is the field extension. |
| pass b N01: `*Needs:*` of 3.5 | repaired | "*Needs:* 1.2, 1.4, 3.4; AsymptoticSpectra 3.3 (`mmTensor`)." and the Layer 3 Dependencies. |
| pass b N02: 3.4 and the supplier's flattening bound | repaired | README 3.4, last sentence of the first paragraph; BilinearComplexityAndBorderRank 2.2 reads "for every set `S` of parties (empty and full included), `flatRank S t ≤ R̲(t)`", as the new sentence says. |

## C01 — Step 2 of 8.3 is called original, but its limit and its translation argument are in the cited preprint

A reader who checks the provenance of 8.3 is told twice that the blow-up is the roadmap's own: the
Conventions ("Sources", last sentence) say that steps 2, 7 and 8 of 8.3 are original to the roadmap,
and the locator of 8.3 says that the proof of OAI26 Theorem 5.3 "contains steps 1 and 3–6 for a whole
Euclidean space and homogeneous prices". The last paragraph of that proof (OAI26 p. 26, lines
1191–1195) treats prices that are not homogeneous: the quotient δ(tK)/t is monotone in t, and a
homogeneous system is produced at the endpoint t ↓ 0 (and at t → ∞) by the proof of OAI26 Lemma 5.1
(p. 23, lines 1031–1045), which also has the argument that a convex function of a common translation
that is bounded above is constant. That is the limit D of step 2 and its translation invariance, and
the lower bound δ(S) ≥ W(S) of step 7, for dilations about the origin of a whole Euclidean space.
What the roadmap adds is the base point in the relative interior of conv S inside a convex set C,
where t → ∞ is not available, and the upper bound of steps 7 and 8, which replaces it. No stated
result changes. The smallest change: in the locator of 8.3 add "and, in its last paragraph with
Lemma 5.1 (p. 23), the limit t ↓ 0 of step 2 for a whole Euclidean space"; in the Conventions say
that the upper bound of step 7 and step 8 are original and that step 2 moves that limit to a base
point of a convex set.

## N01 — The two tensors of the non-example of 4.1 are not written in one format

In the second Check of 4.1, T = Σ_i e_i ⊗ e₀ ⊗ e_i and U = Σ_j e₀ ⊗ e_j ⊗ e_j are summed, so both are
meant in the format (N, N, N); saying so (and N ≥ 2) would help, since in the formats (N, 1, N) and
(1, N, N) the sum is not defined. With that reading the flattening ranks of T + U are (N, N) in
every characteristic (in characteristic 2 the coordinate at (0, 0, 0) cancels and e₀ still maps to
Σ_(j≥1) e_j ⊗ e_j).

## N02 — The letter K is the field in the Conventions and a convex body or finite set in Layer 8

README 8.1 (the Steiner formula), steps 3–6 of 8.3 and the docstring of `firstIntrinsicVolume` write
K, K′ for bodies and finite sets, while the Conventions fix K as the field and `Suggested.lean` uses
`K` for it throughout. Another letter in Layer 8 would remove the clash.

## Dependency check

The mechanical direction check of the README against the merge order prints
`depcheck: 36 roadmaps, 130 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line. The four
suppliers are on main. The package adds nothing to a supplier (`additions.json` is empty) and the
README has no gap.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1 | AsymptoticSpectra 1.1 | yes (main) | yes | `IsStrassenPreorder` with the Archimedean field "for `b` not below `0`", `asympLE` with factors `2^(f n)`; the pinned structure has the same fields |
| Conventions, 2.1 | AsymptoticSpectra 1.2 | yes | yes | `asymptoticSpectrum` (additive, multiplicative, 1 at 1, monotone; no nonnegativity field, as 2.1's route assumes), `asympLE_iff_forall_mem_asymptoticSpectrum`, nonemptiness |
| 2.1 | AsymptoticSpectra 1.3 | yes | yes | `isCompact_asymptoticSpectrum` in `R → ℝ` |
| 1.1, 2.2, 4.2, 6.4 | AsymptoticSpectra 3.1 | yes | yes | `isStrassenPreorder_restrictLE` with at least two parties, `abstractRank_restrictLE`; "t ≤ 0 exactly when t.coeff = 0" with a party |
| 1.1, 6.4, Checks of 2.2, 3.4, 5.1 | AsymptoticSpectra 3.2 | yes | yes | `flatRank`, `flatRank_mem_asymptoticSpectrum` for S nonempty and proper, `asymptoticSpectrum_restrictLE_fin_two` |
| 1.2, 3.5 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor F n` with coordinate 1 exactly at ((i, j), (j, k), (k, i)) |
| 3.4 | BilinearComplexityAndBorderRank 2.1 and Conventions "Parties" | yes (main) | yes | `IsBorderDecomp`, `isBorderDecomp_spec` for a nonempty party set; the junk value without parties |
| 3.4 | BilinearComplexityAndBorderRank 2.2 | yes | yes | `flatRank_le_borderRank`, every S, nonempty party set; comparison only |
| 3.2 Check, 3.4 | BilinearComplexityAndBorderRank 2.3 | yes | yes | `wTensor` at (0,0,0), (0,1,1), (1,0,1), `tensorRank_wTensor` (3 and 2); the Check's tensor is W with the third index swapped |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes (main) | yes | all eight names present; `surfaceArea_eq` asks for interior points and d ≥ 1 (used for a nondegenerate triangle in its plane); `intrinsicVolume_one_eq_meanWidth` has the constant dκ_d/(2κ_(d−1)), which gives c_d = dκ_d/κ_(d−1) against ∫h dσ |
| 8.1 | MeanWidthAndCauchyFormulas §1.1, §3.1 | yes (main) | yes | `realSupportFunction_spec` (sums, Lipschitz), `meanWidth_spec` (2∫h dσ, additive, monotone) |
| Scope | ContinuumRandomTrees 1.3, CATZeroSpaces, MatroidOptimization | yes (main) | named as non-suppliers | 1.3 is "The four-point condition"; InjectiveMetricSpacesAndTightSpans and L1MetricsAndTheCutCone are open roadmaps and are named as non-suppliers only |

## The pass: `Suggested.lean`

The elaborated type of each of the 22 declarations at this head was compared with its
README statement; no Lean was run in this pass. The one declaration whose type lost a section binder
is `pad` (`[Field K]`): its body uses no field structure. The sum in `isWidth_halfPerimeter`
elaborates as `(∑ i, dist (f i.castSucc) (f i.succ) + dist (f (Fin.last n)) (f 0)) / 2`, with the
closing edge outside the sum.

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `IsNonzero` | `[Field K]`, any ι | a dimension 0: no index tuple, false; with a party `T ≤ 0` iff `T.coeff = 0` (empty sum) | agrees with the Conventions |
| `label` | `[DecidableEq ι]` | S = ∅: dims 1, coefficient 1; S = univ, q = 2: dims 2, coefficient 1 on the diagonal, the coordinates of `Nat.unaryCast 2`; q = 0, S nonempty: no coordinates | ok |
| `pad` | `[DecidableEq X]` | S = S′: identity up to `Fin.cast`; pad ∘ pad = pad | ok |
| `exists_le_unaryCast_mul_npowRec` | `[Zero R] [One R] [Add R] [Mul R]` | n = 0: `1 ≤ ⟨k⟩·1` needs k ≥ 1; b below 0: φ(b)² ≤ 0, so φ(a) < 0 ≤ φ(a), impossible; margin ℓη ≥ r gives ℓφ(b) − (ℓ+1)φ(a) ≥ r − φ(a) > 0; a = 2, b = 3 in ℕ: 8 ≤ 9 | true |
| `le_of_mem_zeroLocus_restrictions` | `[Fintype ι] [DecidableEq ι]`, `[Algebra K E]` | E = K: 3.2; T with a dimension 0: F(T) = 0; entries of `A_p^⊗n` are monomials of multisets of positions, C(n + d_p e_p − 1, n) profiles; K-span step by linear independence under base change | true |
| `le_borderRank` | same | zero tensor: 0 ≤ 0; W: ≤ 2, attained by flattening ranks; no party, 1/2: no decomposition (r = c forced), `sInf ∅ = 0 < 1/2`, excluded by `hι`; z^(−h) at one party gives T + zR(z) | true |
| `IsPrice` | `[Fintype ι] [DecidableEq ι]` | zero function; log₂ flattening rank (c = 1); average of two cuts: (log₂N)/2, (log₂N)/2, log₂N, no c | ok |
| `IsPrice.normalisation` | `hι` | δ = 0: 0 = H(⟨1⟩) ≤ H(T) ≤ δ·log₂R(T) = 0; δ > 0: C(n,k)F(T)^k F(U)^(n−k) ≤ F(T ⊕ U)ⁿ ≤ 2^(c⌈log₂(n+1)⌉/δ)(F(T)+F(U))ⁿ; T = U = ⟨1⟩: Σ C(n,k) = 2ⁿ | true |
| `PriceSystem` | `[PseudoMetricSpace X] [DecidableEq X]` | zero metric: zero system; pad from {a} to {a, b}: rank-one tensor, price 0, consistent with the zero function on {a}; pull-back with f a = f b: 0 = d(a, b) | consistent |
| `PriceSystem.sharedBitPrice` | | δ(∅) = δ({a}) = 0, δ({a, b}) = d(a, b) | ok |
| `HasExactSupply` | | empty list: product 1, rank-one tensors at cost 0; wire with equal ends: `{s, s} = {s}`, a vector | ok |
| `HasShortSupply` | | m = 0 forces zero coordinates; zero summands restrict to anything | ok |
| `upperPrice` | | set nonempty by the format bound, bounded below by 0; upward closed in p | ok |
| `IsWidth` | `(K)` explicit | singletons: 0 ≤ w·log₂q | ok |
| `upperPrice_pair` | | a = b: `{a, a} = {a}`, vector, rank 1, 0 = 0·0; d = 0: 0 = 0; d = D > 0: ∫₀ᴰ log₂(rank across A_ρ) dρ gives D·log₂R_k ≤ cost, rank(T)ⁿ ≤ 2^r·max R_k, so D·log₂rank ≤ p + ε(D + 1) | true |
| `isWidth_halfPerimeter` | | n = 1: L/2 = d(f₀, f₁), tight by the previous row; f₀ = f₁: 0; telescoping s_(i+1) = s_i + β_(i+1) with s_i = α_i + (i+1)β_i, so E = Σ(β_i − β₀)²; alphabet (q−1)(n+1) < (n+2)q; c_(q^k)/k → L·log₂q | true |
| `IsIntersectingSubmodular` | | tree length holds; fails full submodularity at two leaves | ok |
| `PriceSystem.sharedBitPrice_laws` | | a = b = c: 0 ≤ 0; a = b ≠ c: 2d(a, c) ≤ 2d(a, c); cut model with A = {a}: 2 ≤ 2; h(h+1)/2 ≤ F(⟨h,h,h⟩) gives 2δ ≤ perimeter as h → ∞; copying inequality recomputed (exponent sum r(q−1) + (g − h + (r−1)v₁ − Σv_j), at most 2r(q−1); (g−h)² and Σ(v_j − v₁)² site-local on the supports) | true |
| `firstIntrinsicVolume` | real inner product space | {0}: 0; {a}: 0; {a, b}: ‖a − b‖; unit square: coefficient 4 over ω₁ = 2 gives 2 | ok |
| `eq_firstIntrinsicVolume` | `[DecidableEq E]` | dimension 1: max − min from monotonicity and submodularity alone; W satisfies all hypotheses, with W(∅) = 0 for `hmono` at A = ∅; diameter fails `hsub` (√3 + 1 > 2); steps 1–8 followed (step 7: Q_k = s_k^t + hR(S − s_k) lies in the hull when hR ≤ t; step 8: normal cones cover the sphere, overlaps null) | true as far as the route can be followed by hand |
| `HasCheapResolutions` | `(K)` | D = 1: the 2^w terms of 9.1; parties 0–2, 1–3 against 0–1, 2–3 and 1–2, 3–0 | matches README 9.2 |
| `hasCheapResolutions_iff` | | only if: F(X₁)^w ≤ 2^(w/D)·max(F(Y₁), F(Y₂))^w since both are ≥ 1; if: F(X_k) ≤ F(Z_k) < 2F(Z_k), count K₀·2^k·(2(k+1))^(w/k); cuts {0,1}: 2, 0, 2; {0}: 1, 1, 1; {0,2}: 0 ≤ 2 | true |

## The pass: README sections

| section | instances tried, values | result |
|---|---|---|
| 1.1 | padding {1,2} ⊂ {1,2,3}, T = U = ⟨1⟩: ranks across {3} are 1 and 2; empty I: scalars t + u on both sides; all-ones covector at an empty fibre | ok |
| 1.2 | E₁₂(2) ⊗ E₂₃(2): 2, 4, 2; S = {a}: ≈ ⟨1⟩ | ok |
| 1.3–1.5 | m = 1; e₀e₀ + e₁e₁ = ⟨2⟩ ≰ ⟨1⟩, ≤ ⟨1⟩ ⊗ Δ_J(2) | ok |
| 1.6 | a matrix with columns in V_B and rows in V_C lies in V_B ⊗ V_C; over ℤ: 2 ≠ 4m | ok |
| 2.1, 2.2 | steps 1–5 as in the table above; empty spectrum would give 1 ≤ 0 | ok |
| 3.1 | N = 0: C(n−1, n) = 0 ≤ 1; 3 − 3 + 1, 3 − 6 + 3, 3 − 12 + 9; 𝔽₂: {(1,1)} closed | ok |
| 3.2 | ε⁻¹((e₀+εe₁)^⊗3 − e₀^⊗3) = W′ + ε(…) + ε²e₁^⊗3 | ok |
| 3.3 | (2,2,2), S = ⟨2⟩, n = 1: 4³ = 64 | ok |
| 3.4 | see `le_borderRank` | ok |
| 3.5 | a + b + c = (i + j + k − q)²; h = 2: 1, 3, 3, 1; h = 3: 1, 3, 6, 7, 6, 3, 1; h = 4, 5: 12, 19 = ⌈3h²/4⌉ | ok |
| 4.1 | square: √2, √2, √(3·3) = 3 ≠ 2√2; N01 on the second Check | ok |
| 4.2–4.5 | converse: log₂F(T + U) ≤ max + 1; closure with scale 0 and no nonzero member: vacuous | ok |
| 5.1–5.3 | two points at distance ℓ; value 7 at zero tensors; pull-back at f a = f b; (i) for the pull-back by functoriality | ok |
| 6.1–6.3 | (R6): 2^(εnN) words, bits εnN + εN, overhead 2^(εn)·L·n·C independent of N; (R6) at n = 0 gives UP = 0; (R8): multinomial × Π2^(−ℓ_i n_i) ≤ 1 | ok |
| 6.4, 6.5 | see `upperPrice_pair`, `isWidth_halfPerimeter` | ok |
| 7.1 | both directions of the increment form; B ⊆ A: equality | ok |
| 7.2 | cut model: H(T) = log₂q, H(T′) = 2log₂q, increment 1; L_m ≤ 2r·q^m | ok |
| 7.3, 7.4 | tripod; b between a and c: equality | ok |
| 8.1 | c₁ = 2, c₂ = π: segment of length ℓ in the plane gives π·ℓ/π; tetrahedron 6·1.9106/(2π) = 1.8245; cube 12·(π/2)/(2π) = 3 | ok |
| 8.2 | quotient limit in both cases; b″ = 2φ with all even coefficients nonzero; D = 1; cos³θ | ok |
| 8.3 | see `eq_firstIntrinsicVolume`; tetrahedron bound 3/2 + 3/2 − 1 = 2 | ok (C01 on provenance) |
| 9.1 | binor identity at (0,0,0,0), (0,1,0,1), (0,1,1,0), (0,0,1,1); ranks 4^w, 4^w, 1 | ok |
| 9.2, 9.3 | see `hasCheapResolutions_iff`; θ = g, Σg = s; n^(2Σθ) = n² | ok |

## Verified sound

- Declarations read: 22 of 22 (13 definitions and structures, 9 theorems), every line of the file;
  no `set_option`, no `lemma`, no sorry'd data, no placeholder; every Lean name is in the README; no
  declaration is padding (each theorem is a headline or the named bound of one); the module
  docstring names what is not stated and why.
- Targets read: 36 of 36 sections with their routes, every line of the README.
- Headlines: the seven of the Summary. Stated: strict comparison, border restriction and the
  border-rank bound, normalisation, (R10) and the half-perimeter width, the shared-bit laws, the
  five laws, the four-point criterion. Not stated and named in the docstring: the copying
  inequality 7.2(b) (several legs at one site), with 3.4 for general degenerations, 3.5 and
  (R1)–(R9) named as consequences or intermediate rules.
- Locators verified against the texts: 34. OAI26 Sections 1.1 (pp. 2–3), 2.1 (p. 7), 2.2 with
  (2.1)–(2.3), the spectral space, normalisation on subsets, the metric quotient and ordinary sums
  (pp. 7–9), Lemmas 2.1, 2.2, 2.3 (pp. 9–11), Proposition 5.2 and the paragraph after it
  (pp. 23–25), Section 5.2, Theorem 5.3, Lemma 5.4 (pp. 25–26), Theorems 1.1, 1.2; Fri21
  Definition 2.4 (p. 6), Corollary 2.18 with its final assertion (p. 9); Str87 Lemma 6.5,
  Theorem 6.6, Corollary 6.7 (pp. 437–439; Theorem 6.6 with e = h = l gives h² − ⌊h²/4⌋ = ⌈3h²/4⌉);
  Str88 Theorem 2.4, Corollary 2.6, Theorem 3.10 (p. 126); Str91 Section 6 (pp. 161–162, values
  θ₁ + θ₃, θ₁ + θ₂, θ₂ + θ₃); CHNVZ25 Definition 2.1, Theorem 2.2, Lemma 2.3, Corollary 2.4 and the
  statement that spectral points are admissible; CVZ23 Remark 1.2, Corollary 3.31; CVZ19
  Theorem 1.1.8; SS07 pp. 2–3 and Theorem 2.
- Checks tested: all 95 recomputed against their sections; none false; none vacuous.
- Sibling citations checked: the 12 rows above (27 section citations), all found with the
  hypotheses used.
- Pinned declarations opened: `TauCeti.CoordTensor` with its `+`, `*`, `restrictLE`,
  `coeff_unaryCast`; `TauCeti.IsStrassenPreorder`, `TauCeti.asymptoticSpectrum`, `TauCeti.asympLE`,
  `map_zero`, `map_unaryCast`, `map_npowRec`; `HasBorderDecomposition`, `borderRank`,
  `borderRank_le_tensorRank`; `Matrix.kroneckerPi`; `TauCeti.steinerPolynomial`,
  `TauCeti.intrinsicVolume`; `TauCeti.IsSubmodular`;
  `StrongDual.exists_unique_vectorMeasure_regular` (compact Hausdorff, `RCLike`); Mathlib
  `linearIndependent_algebraMap_comp_iff`, `Metric.gromovProduct` (base point first) with its two
  lemmas, `SeparationQuotient.instMetricSpace`, `Polynomial.eq_zero_of_infinite_isRoot`,
  `Sym.card_sym_eq_choose`, `Finset.sum_pow_eq_sum_piAntidiag`, `finPiFinEquiv`,
  `geometric_hahn_banach_closed_point`, the Stone–Weierstrass statement,
  `ProbabilityTheory.gaussianReal`, `stdOrthonormalBasis`, `measureSpaceOfInnerProductSpace`. Each
  is in the file the README names.
- Ownership, by object, on main and at the heads of the open roadmaps: intersecting submodular
  functions, combinatorial degeneration, strict comparison for Strassen preorders, the first
  intrinsic volume of point sets, placed tensors, crossing tensors and triangle support functions
  are stated by no other roadmap; AsymptoticSpectra lists border rank, degeneration and the
  Positivstellensätze as not treated; the pinned Tau Ceti has none of the targets.
- Policy: the change is the package folder only; no pull-request number, process word, machine
  path or extraction line number in the README or the Lean file.

## Not verifiable

- That the file elaborates at this head: no Lean was run in this pass; the comparison used the
  elaborated types of the declarations, not a fresh elaboration.
- 8.3 with every limit written out: the route was followed step by step and no gap was found, but
  steps 7 and 8 have no source to compare with.
- OAI26lib beyond the file EuclideanPrice.lean: the file SliceRestriction.lean named at 1.6 was not
  read (the README uses it as context only).

Source independence: 13 passages compared with 6 sources (OAI26 at Section 2.2, Lemma 2.1, Lemma 5.1, Proposition 5.2, Theorem 5.3, Lemma 5.4; Fri21; CHNVZ25; Str87; Str91; SS07), none shared beyond formulas and runs of three words; largest share OAI26, 26 of 45 source mentions in Layers 1–9; contents compared with OAI26 (Part I, Sections 2–6): independent. Layer 2 (its Section 2.4) precedes Layers 4 and 5 (its Sections 2.1–2.2) because 4.2 needs 2.2; Layers 6 and 9 have no section of the source; its Sections 2.3, 3, 4 and 6 have no layer. The routes of 4.2, 7.2(b), 8.2 and 8.3 (steps 1–6) are the source's proofs written anew.

Research link: Layers 2–3 state the strict form of Strassen's spectral theorem (Strassen 1988; Fritz 2021) and the closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam (2025); 3.5 is Strassen (1987); Layers 4–8 are the price calculus and mean-width theorem of the unrefereed OpenAI preprint (2026). Rests on the README's sources, read at their locators.

## Source issues

- none

## For the human reviewers

- **Scope.** OAI26, with 26 of 45 source mentions, is a preprint dated 24 November 2026 in its authors' repository, not refereed; README Conventions ("Sources") say 1.6, 6.1–6.5 and 9.1–9.3 cite no published source.
- **Scope.** `upperPrice_pair`, `isWidth_halfPerimeter`, `hasCheapResolutions_iff` and 8.3 on a convex set are stated by no source read; OAI26 Theorem 5.3 is 8.3 for a whole Euclidean space inside a spectral space.
- **Licence.** `eq_firstIntrinsicVolume` has the five hypotheses of the structure `DiagonalPriceLawsOn` (openai/math, `lean/OAI/LinearAlgebra/SpectralBooks/EuclideanPrice.lean`, a set C and `δ : Finset E → ℝ`); names and binders differ; `sources.toml` records the repository as Apache-2.0.
- **Licence.** OAI26 and OAI26lib are recorded with licence class author-page; the licence text itself was not among the texts read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5531746bdf936417f8f27a84654aec06db5649a9", "job": "RT-SpectralPointsOfPlacedTensors~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
