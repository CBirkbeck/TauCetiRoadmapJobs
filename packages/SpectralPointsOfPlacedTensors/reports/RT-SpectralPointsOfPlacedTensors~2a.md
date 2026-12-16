<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36530#issuecomment-7787317420 -->
Red team round 2 pass a (claude) of 5531746

Verdict: accepted

**Source independence:** 14 passages compared with 7 sources (OAI26 Sections 1.1, 2.1, 2.2, Lemmas 2.1 and 2.2, Proposition 5.2 with the paragraph after it, Theorem 5.3, Lemma 5.4; Fri21 Corollary 2.18; CHNVZ25 Lemma 2.3 and Theorem 2.2; CVZ23 Remark 1.2; Str87 Theorem 6.6; SS07 p. 3; OAI26lib EuclideanPrice.lean), none shared beyond formulas (the routes of 7.2(b), 8.2 and 8.3 steps 1 and 3–6 use the arguments of OAI26 lines 1060–1100, 1200–1218 and 1140–1195 in the roadmap's own sentences and order, and 7.4 replaces the source's route by Strassen's degeneration); largest share OAI26, 29 of 53 locators; contents compared with OAI26 (Sections 2.1–2.4, 3, 4, 5.1–5.2, 6 and Parts II–III): independent (strict comparison and closure precede prices here and follow them there; Layers 6 and 9 have no counterpart; its Sections 2.3, 3, 4 and 6 are not planned).

**Research link:** Layers 2–3 give Strassen's duality in strict form (Strassen 1988; Fritz 2021) and the closure method of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); 3.5 is Strassen (1987); Layers 4–8 are the price calculus and shared-label theorem of the OpenAI preprint (2026). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and one format note, neither blocking. Every finding of round 1 is
repaired at this head and no repair introduced an error. The whole README (36 sections) and the
whole `Suggested.lean` (22 declarations) were read again and recomputed; the tables below carry the
values. No Lean was run in this pass (see `## Not verifiable`).

## Round 1, finding by finding

| round-1 remark | state at 5531746 | witness |
|---|---|---|
| 1a/F01 = 1b/C01 (P2): `firstIntrinsicVolume` rebuilt V₁ by hand | repaired | `packages/SpectralPointsOfPlacedTensors/Suggested.lean`, the body is now "`TauCeti.intrinsicVolume 1 ((stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr '' {v \| (v : E) ∈ convexHull ℝ (S : Set E)})`"; README 8.1 says "is the Tau Ceti intrinsic volume `TauCeti.intrinsicVolume 1` of e(conv S), the pinned form of the definition of IntegralGeometryOfConvexBodies 1.2"; the list "From Tau Ceti" has the entry `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean` with `TauCeti.steinerPolynomial`, `TauCeti.intrinsicVolume`. I opened the pinned file: `intrinsicVolume j K` is, for `j ≤ finrank`, the coefficient of degree `finrank − j` of the interpolant of `i ↦ volume.real (K + closedBall 0 i)` at `0, …, finrank`, divided by `unitBallVolume (finrank − j)`, else `0`. Recomputed: S = {0} gives d = 0, `1 ≤ 0` false, value 0; S = {a}, a ≠ 0: d = 1, parallel volume 2r, coefficient of r⁰ is 0; unit segment: 1 + 2r, coefficient 1, over κ₀ = 1, value 1; unit square: 1 + 4r + πr², coefficient 4 over κ₁ = 2, value 2. These agree with the Checks of 8.1. |
| 1a/C01 = 1b/C02: the "non-example without (i)" lives on four points | repaired | README 8.3, third Check, now headed "*Without (i), on a finite configuration.*" and closing "no extension of this function to the closed triangle keeping those laws is claimed". Arithmetic rechecked: a–p distance 1/2 + (1/√3 − 1/2) = 1/√3; subtree on {a, b, c, p} is 1 + 1/√3 ≈ 1.577; {a, b, p} gives 1/2 + 1/√3, which is its half perimeter. |
| 1a/C02: `hι` not needed in `le_of_mem_zeroLocus_restrictions` | kept by the author, as the remark allowed | README 3.3 and the Lean statement both say "at least two parties"; the statement is true with or without it. |
| 1a/N01: ε against r | repaired | the docstring of `firstIntrinsicVolume` writes "`r^(d−1)`", "`r ↦ vol(K + r B)`", "`r = 0, …, d`". |
| 1b/C03: the docstring's list of what is not stated was incomplete | repaired | module docstring: "Neither are the bound of README 3.4 for general degenerations nor the combinatorial degeneration of README 3.5, consequences of border restriction, nor the rules (R1)–(R9)"; Conventions, "Formal statements", has the same sentence. |
| 1b/C04: CVZ23 Remark 1.3 cited for degeneration | repaired | README 3.4: "CVZ23 Remark 1.2 (pp. 6–7)"; the docstring of `le_borderRank`: "Remark 1.2"; `sources.toml`: "Remark 1.2 (pp. 6-7); Corollary 3.31". CVZ23 lines 272–287 are Remark 1.2 (degeneration through the field with a formal variable, its asymptotic agreement with restriction, border rank), on printed pages 6–7; line 288 is Remark 1.3 (field extension). |
| 1b/N01: 3.5 did not list AsymptoticSpectra 3.3 | repaired | README 3.5: "*Needs:* 1.2, 1.4, 3.4; AsymptoticSpectra 3.3 (`mmTensor`)"; Layer 3 Dependencies: "3.5 uses 1.2, 1.4, 3.4 and AsymptoticSpectra 3.3". |
| 1b/N02: 3.4 could name the special case of its supplier | repaired | README 3.4: "the bound by border rank is BilinearComplexityAndBorderRank 2.2 (`flatRank_le_borderRank`, which also admits the empty and the full set of parties); 3.4 extends it to every spectral point". The supplier's 2.2 on main reads "with a nonempty finite set of parties, for every set `S` of parties (empty and full included)". |

No repair introduced an error: the new sentences of 3.4, 8.1, 8.3 and the Conventions were each
recomputed (rows 3.4, 8.1, 8.3 below).

## C01 — The scope paragraph says that L1MetricsAndTheCutCone uses a variant of the four-point condition, and that roadmap says it does not treat it

A reader who follows the sentence to settle who owns the four-point condition finds the opposite of
what is said. In "Scope and ownership", the paragraph on roadmaps that use nearby words (README line
838) reads "InjectiveMetricSpacesAndTightSpans and L1MetricsAndTheCutCone use variants of it". At
the head of its open pull request, L1MetricsAndTheCutCone lists under "Not treated": "tree metrics
and the four-point condition" (its README, line 458); its only other mentions are of another
formalisation's files. InjectiveMetricSpacesAndTightSpans does use a four-point condition with a
constant δ (its README, line 30), so that half of the sentence stands. Nothing in 9.2 depends on
either. Would the author write "InjectiveMetricSpacesAndTightSpans uses a variant of it with a
constant, and L1MetricsAndTheCutCone names it as not treated", or drop the second name?

## N01 — A contract line attributes `abstractRank` to 2.1

Under "From TauCetiRoadmap.AsymptoticSpectra", the line for 1.3 says "`isCompact_asymptoticSpectrum`,
`abstractRank`, used in 2.1"; the route of 2.1 uses the compactness only, and the abstract rank
enters through `abstractRank_restrictLE` (3.1) in 2.2.

## Questions for the author

- The copying inequality 7.2(b) is declared not statable because several legs at one site need the
  grouping of 1.1. In the grouped reading of 6.1 a statement seems possible when z is not a site of
  T: a tensor T on a finite S ⊇ I, maps π_i : `Fin (T.dim i) → Fin q` for i ∈ I such that the
  coordinates of T vanish unless the π_i(x_i) agree, and T′ on S ∪ {z} with dimension q at z and
  coordinate T(x) where the index at z is the common label. I did not elaborate it and I cannot
  judge whether the author counts it as an ad hoc encoding; its consequence 7.3 is stated. Was this
  form considered?
- 8.3 in its stated generality is proved by no source. I went through steps 1–8 again (row 8.3
  below) and found no gap; step 7 rests on the sets Q_k lying in the hull, which I checked
  (y + (t − hR)(s_k − y) + hR(s_j − y) lies in y + t·conv(S − y) when hR ≤ t), and step 8 on the
  normal cones overlapping in null sets (two of them meet inside a hyperplane ⟨s_k − s_j, u⟩ = 0).

## Dependency check

    depcheck: 36 roadmaps, 130 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The four suppliers (AsymptoticSpectra,
BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies, MeanWidthAndCauchyFormulas) are on
main, and so are MatroidOptimization and ContinuumRandomTrees, which the scope section names as
non-suppliers. No supplier
addition is made (`additions.json` is `{"additions": []}`), and the README has no gap.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AsymptoticSpectra 3.1, 3.2 | yes (main) | yes | `CoordTensor`, `restrictLE`; `flatRank` is defined in 3.2 |
| 1.2 | AsymptoticSpectra 3.1, 3.3 | yes | yes | `mmTensor F n`: coordinate 1 exactly at ((i, j), (j, k), (k, i)), which is the triangle of wires 0–1, 1–2, 2–0 |
| 2.1 | AsymptoticSpectra 1.2, 1.3 | yes | yes | `asympLE_iff_forall_mem_asymptoticSpectrum` for a Strassen preorder and all a, b; 1.2 also states that the spectrum is nonempty; `isCompact_asymptoticSpectrum` |
| 2.2 | AsymptoticSpectra 3.1 (and 1.2, 1.3, 3.2 in prose) | yes | yes | `isStrassenPreorder_restrictLE` "with at least two parties", the hypothesis of 2.2; `abstractRank_restrictLE`; `asymptoticSpectrum_restrictLE_fin_two` for the Check |
| 3.4 | BilinearComplexityAndBorderRank 2.1, 2.2, 2.3, Conventions "Parties" | yes (main) | yes | `IsBorderDecomp`, `isBorderDecomp_spec`; `flatRank_le_borderRank` for every S; `tensorRank_wTensor` (R = 3, border rank 2); the scalar 1/2 over ℚ has junk border rank 0 |
| 3.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank_mem_asymptoticSpectrum`, S nonempty and proper |
| 3.2 Check | BilinearComplexityAndBorderRank 2.3 | yes | yes | W there has support (0,0,0), (0,1,1), (1,0,1); exchanging the third index gives (0,0,1), (0,1,0), (1,0,0), the Check's tensor |
| 3.5 | AsymptoticSpectra 3.3 | yes | yes | `mmTensor` |
| 4.2 | AsymptoticSpectra 3.1 | yes | yes | |
| 5.1, 5.2 Checks | AsymptoticSpectra 3.2 | yes | yes | matrix rank is the only spectral point on two parties |
| 6.4 | AsymptoticSpectra 3.1, 3.2 | yes | yes | `flatRank`, `flatRank_mem_asymptoticSpectrum` (monotone under restriction) |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes (main) | yes | all eight names present; 1.4: V_k is the k-dimensional measure in an affine subspace of dimension k, and 2V_{d−1} is the boundary measure for d ≥ 1 and interior points (used with d = 2 for a nondegenerate triangle); 5.3: V₁ = (dκ_d/(2κ_{d−1}))·w for d ≥ 1 |
| 8.1 | MeanWidthAndCauchyFormulas §1.1, §3.1 | yes (main) | yes | `realSupportFunction_spec`; `meanWidth_spec`: w = 2∫h dσ, so V₁ = (dκ_d/κ_{d−1})∫h dσ, the constant c_d of 8.1 |
| Conventions | AsymptoticSpectra "Junk values"; BilinearComplexityAndBorderRank "Parties"; MeanWidthAndCauchyFormulas §3.1; IntegralGeometryOfConvexBodies 5.3 | yes | yes | |
| Scope | ContinuumRandomTrees 1.3; MatroidOptimization | yes (main) | yes | 1.3 defines `FourPointCondition` as d(x, y) + d(z, w) ≤ max(…), the form of 9.2 at one pairing; named as non-suppliers |
| Scope | InjectiveMetricSpacesAndTightSpans, L1MetricsAndTheCutCone | open pull requests | half (C01) | named as non-owners only, not as suppliers |

## Headline theorems

From the Summary: strict comparison (2.1), border restriction (3.3, with the border rank bound of
3.4), normalisation (4.2), the upper price on two sites (R10) and the half-perimeter width (6.5),
the shared-bit laws (7.2(a), 7.3, 7.4), the copying inequality (7.2(b)), the five laws (8.3) and the
four-point criterion (9.2). All but 7.2(b) are stated in `Suggested.lean`; the module docstring names
7.2(b) and what it lacks (see the first question). The docstring also says that 3.4 for general
degenerations, 3.5, (R1)–(R9) and the consequence of 8.3 for price systems are not restated. I found
no padding: no declaration follows from a definition or one library lemma (`le_borderRank` needs
3.1(d), 3.3 and the route of 3.4; the pinned library has only `borderRank_le_tensorRank` near it).

## The pass: Suggested.lean declarations

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `IsNonzero` | `[Field K]`, any ι | a zero dimension: no index, false; `1`: coefficient 1, true | ok |
| `label` | `[DecidableEq ι]` | S = ∅: dimensions 1, coefficient 1; S = {a}: all-ones vector of length q; S = univ: coefficient 1 on the diagonal, 0 off it; q = 0 with S nonempty: no index | ok |
| `pad` | `[DecidableEq X]`; the type does not mention the field, none is needed | S = S′: the same coordinates through `Fin.cast`; S = ∅: scalar c to the tensor of dimensions 1 with coefficient c | ok |
| `exists_le_unaryCast_mul_npowRec` | `[Zero R] [One R] [Add R] [Mul R]`; `IsStrassenPreorder` read at the pin (Archimedean field: `¬ le b 0 → ∃ r, le a (unaryCast r * b)`) | ℕ, a = 2, b = 3: η = 1, r = 3, ℓ = 3, 4·2 = 8 ≤ 9 = 3·3, k = 1 works; a below 0, b = 1: φ(a) = 0 < 1 and aⁿ ≤ k; b below 0: φ(b) = 0 ≤ φ(a), hypothesis fails on the nonempty spectrum; n = 0 needs 1 ≤ k, stated | true |
| `le_of_mem_zeroLocus_restrictions` | `[Fintype ι] [DecidableEq ι]`, `[Algebra K E]`; at the pin `MvPolynomial.vanishingIdeal E V` is an ideal over E and `zeroLocus E I` its zeros in E | T with a zero dimension: F(T) = 0 ≤ F(S); S zero: the set is {0}, closed, so T is zero; E = K finite: the closure is the set, so T is a restriction; S = ⟨2⟩, T of format (2,2,2), n = 1: 4³ = 64 profiles | true |
| `le_borderRank` | same | zero T: 0 ≤ 0; W: F ≤ 2 = flattening rank across one party; no party, scalar 1/2 over ℚ: the identity is a spectral point (the direct sum adds scalars at the pin) and 1/2 > 0, excluded by `hι` | true |
| `IsPrice` | `[Fintype ι] [DecidableEq ι]` | zero function: every c; log₂ of a flattening rank: c = 1; average over the cuts {1}, {2} on three parties: values (log₂N)/2, (log₂N)/2 and log₂N on the sum, no c | ok |
| `IsPrice.normalisation` | `hι` | no party over ℚ, H = log₂\|c\|: a price with H(1) = 0 and H ≠ 0, so the hypothesis on the parties is needed; δ = 0: 0 = H(⟨1⟩) ≤ H(T) ≤ H(⟨R(T)⟩) = 0; δ > 0: F(T ⊕ U)ⁿ between (F(T)+F(U))ⁿ/(n+1) and 2^(c(log₂(n+1)+1)/δ)(F(T)+F(U))ⁿ; a nonzero T plus a zero tensor of positive format is ≈ T, so F is additive there too | true |
| `PriceSystem` | `[PseudoMetricSpace X] [DecidableEq X]` | two points at distance ℓ: ℓ·log₂ rank and nothing else; a nonzero vector on one point padded to two: price 0 on both sides of `price_pad`; the function 0 on nonzero and 7 on zero tensors is excluded by `price_eq_zero_of_not_isNonzero` | ok |
| `PriceSystem.sharedBitPrice` | | δ(∅) = δ({a}) = 0; δ({a, b}) = d(a, b) by `price_wire` | ok |
| `HasExactSupply` | | empty list: product `1`, so rank-one tensors at cost 0; a wire with equal ends: `label {a} q`, a vector, cost d(a, a)·log₂q = 0; p < 0: impossible | ok |
| `HasShortSupply` | | m = 0 forces zero coordinates; zero summands are restrictions of anything | ok |
| `upperPrice` | | the set is an upper ray in [0, ∞), nonempty by the format bound; a negative p would force p + ε ≥ 0 for every ε | ok |
| `IsWidth` | `(K)` explicit | singletons: a vector, 0 ≤ w·log₂q | ok |
| `upperPrice_pair` | | a = b: T is a nonzero vector, rank 1, both sides 0; d(a, b) = 0: both sides 0; d = D > 0: a wire from s to t crosses the ball of radius ρ around a for ρ in an interval of length ≤ d(s, t), so D·log₂R_k ≤ cost, and rank(T)ⁿ ≤ 2^r·max R_k gives p ≥ D·log₂ rank(T) | true |
| `isWidth_halfPerimeter` | | n = 1: L/2 = d(f₀, f₁), which is (R5); n = 0 (not asked): one point, width 0; n = 2, q = 3, α = (1, 0, 2), β = (0, 1, 0): wire letters 1, 2, closing letter 0, accepted, E = 1; the closing edge stands outside the sum in the elaborated type | true |
| `IsIntersectingSubmodular` | | subtree length in a tree: holds; with A ∩ B = ∅ it would fail (d(x, y) > 0 = 0 + 0), so the nonemptiness is the point | ok |
| `PriceSystem.sharedBitPrice_laws` | | cut model: δ ∈ {0, 1}, all three clauses; a = b = c: 0 ≤ 0; a = b ≠ c: 2d(a, c) ≤ 2d(a, c); ∅ ⊆ S: 0 ≤ δ(S) because prices are ≥ 0 on nonzero tensors; A = {x, y}, B = {y, z}: δ({x, y, z}) ≤ d(x, y) + d(y, z), the tree bound | true |
| `firstIntrinsicVolume` | real inner product space | see the round-1 table: 0, 0, 1, 2 | ok |
| `eq_firstIntrinsicVolume` | `[DecidableEq E]` | C a point: δ = 0 = W; C a segment, S = {p, q, m}: hull invariance gives ‖p − q‖; δ = W satisfies every hypothesis; the diameter fails `hsub` (√3 + 1 > 2); the tetrahedron bound 3/2 + 3/2 − 1 = 2 > 1.8245 shows `hconv` is used | true as far as I can follow (second question) |
| `HasCheapResolutions` | `(K)` | D = 1: the 2^w terms of 9.1; the pairs {0,2}, {1,3} against {0,1}, {2,3} and {1,2}, {3,0} match parties 1–3, 2–4, Y₁, Y₂ of the README | ok |
| `hasCheapResolutions_iff` | | cut {0,1}: 2 ≤ max(0, 2); cut {0}: 1 ≤ max(1, 1); cut {0,2}: 0 ≤ 2; "only if": F(X₁)^w ≤ 2^(w/D)·max(F(Y₁), F(Y₂))^w; "if": F(X_k) ≤ max^k ≤ F(Z_k) < 2F(Z_k), count K₀·2^k·(2(k+1))^(w/k) | true |

## The pass: README sections

| section | instances tried, values | result |
|---|---|---|
| Conventions | "Sym^n is spanned by powers over an infinite field" (Scope): characteristic 2, n = 2, N = 2: a², ab, b² are independent functions on an infinite field, span of dimension 3 = dim Sym² | ok |
| 1.1 | padding {1,2} ⊂ {1,2,3}, T = U = ⟨1⟩: flattening ranks across {3} are 1 (E₁₂(2)) and 2 (⟨2⟩); grouping 2, 3: E₁₃(2), E₁₂(2) both give ⟨2⟩, ranks across {3} are 2 and 1; all fibres empty: both sides are the scalar t + u | ok |
| 1.2 | E₁₂(2) ⊗ E₂₃(2): 2, 4, 2; S = {a}: ≈ ⟨1⟩ | ok |
| 1.3, 1.4 | m = 1; T₂ = −T₁; e₀e₀ + e₁e₁ = ⟨2⟩ ≤ ⟨1⟩ ⊕ ⟨1⟩ | ok |
| 1.5 | e₀e₀, e₁e₁ ≤ ⟨1⟩, sum ⟨2⟩ ≰ ⟨1⟩ (rank), ≤ ⟨1⟩ ⊗ Δ_J(2) | ok |
| 1.6 | product slices are (column of T_k) ⊗ (row of T_k′) and span V_B ⊗ V_C ∋ T_k; over ℤ, 2 is not a multiple of 4; C = ∅: T ≤ T ⊗ vector | ok |
| 2.1 | steps 3–5: N·a^((q+1)n₀) ≤ b^(qn₀)·N·a^(n₀) ≤ N·b^((q+1)n₀); k = N·max(1, r₁)^n₀; empty spectrum would give 1 ≤ 2^f(1)·0 ≈ 0 against the ordering of ℕ | ok |
| 2.2 | two parties: k = 1 | ok |
| 3.1 | N = 2, n = 2: 3 = C(3,2) ≤ 9; N = 0: C(n−1, n) = 0; 3a(1)² − 3a(2)² + a(3)²: 3−3+1 = 1, 3−6+3 = 0, 3−12+9 = 0; 𝔽₂ non-example | ok |
| 3.2 | A = ∅: closure ∅; A of zero tensors only: closure {0}; W as the value at 0 of the curve | ok |
| 3.3 | entry of A^⊗n at ((i_k), (j_k)) is Π A[i_k, j_k], a monomial of the multiset of positions; K-vector in the E-span of K-vectors lies in their K-span | ok |
| 3.4 | z^(−h) at one party: T + z·R(z); h = 0 is restriction; no party: 1/2 > 0 | ok |
| 3.5 | (x+y+z)² with x = i−q, y = j, z = k gives a + b + c; h = 2: 1,3,3,1; h = 3: 1,3,6,7,6,3,1; h = 4: C(6,2) − 3 = 12; h = 5: C(8,2) − 9 = 19 = ⌈75/4⌉ | ok |
| 4.1 | cut price c = 1; two cuts: slices e₀⊗e_i (i ≠ 0) and e₀⊗e₀ + Σe_j⊗e_j are independent, rank N; square: (2,1), (1,2), sum (3,3), 3 ≠ 2√2 | ok |
| 4.2–4.5 | see `IsPrice.normalisation`; tree bound with equality on a path crossing the cut once; m copies of T: m·T ≈ T; B = ∅ in the slice inequality: H(T) ≤ H(T); scale 0 in 4.5: a nonzero U in the closure forces a nonzero member of A, so b ≥ 0 | ok |
| 5.1–5.3 | two points at distance 0: zero system; pull-back with f(a) = f(b): 0 = d(a, b); f(S) a point and \|S\| ≥ 2: the zero function is a price; finite model on a single point: c·log₂1 = 0 | ok |
| 6.1–6.4 | (R2) with c = 0: cost 0; (R3) power: exponents mn + s by the format bound; (R6) count: 2^(εnN+εN) summands, cost (p + 2ε)nN + 2^(εn)·L·n·C; (R8): multinomial·Π2^(−ℓ_i n_i) ≤ 1, each type costs pn; m = 2, ℓ = (1, 1); exponent Check: 2ⁿ ≤ 2^(2εn) fails for ε < 1/2 | ok |
| 6.5 | local maps are partial bijections: at f_i, β_i = b − a and α_i = a − iβ_i; telescoping: Σβ_i = α_n + (n+1)β_n − α₀; E = Σ(β_i − β₀)²; range (q−1)(n+1) < (n+2)q; c_(q^k)/k = L·log₂q + (L − d(f_n, f₀))·log₂(n+2)/k | ok |
| 7.1 | forward with B = I ∪ {z}; converse by telescoping over B ∖ A | ok |
| 7.2 | exponent sum r(q−1) + g − h + (r−1)v₁ − Σv_j, maximum 2r(q−1) = L − 1; g² − h² − 2h(g − h) = (g − h)²; Σ(v_j − v₁)² = Σv_j² − (r−1)v₁² on the support; cut model: 2·log₂q = log₂q + 1·log₂q; q = 1 | ok |
| 7.3, 7.4 | cut model, the two cases of δ(S ∩ S′); A = {a}: 2 ≤ 2; b between a and c: equality | ok |
| 8.1 | tetrahedron: 6·(π − arccos(1/3))/(2π) = 6·1.91063/6.28319 = 1.8245; cube: 12·(π/2)/(2π) = 3; c₁·(1/2) = 1; c₂ = π and ∫h dσ = 1/π for a unit segment in the plane: 1; the Gaussian form of OAI26 has the same constant, 2√π·Γ((D+1)/2)/Γ(D/2) | ok |
| 8.2 | quotient is 0 eventually when ⟨v, u⟩ > 0 and max(0, ⟨w, u⟩) when ⟨v, u⟩ ≤ 0, bounded by ‖w‖; b″ = 2φ has all even coefficients nonzero and b(0) = √(2/π); D = 1: (1, 0) and (0, 1) from {0, 0, 1} and {0, 0, −1}; cos³θ = (3cos θ + cos 3θ)/4 | ok |
| 8.3 | step 4: N·D(K + {0, v}) − (N−1)·D(K) ≥ N‖v‖; step 5: max(0, x−y) + max(0, y−z) + max(0, z−x) is the range of x, y, z in every order; steps 7–8 as in the second question; diameter non-example √3 + 1 > 2 | ok |
| 9.1 | binor identity at all 16 coordinates: (0,0,0,0) and (1,1,1,1): 1 = 1 + 0; (0,1,0,1): 1 = 0 + 1; (0,1,1,0): 0 = 1 − 1; (1,0,1,0), (1,0,0,1) likewise; the ten others 0 = 0 + 0; flattening ranks 4^w, 4^w, 1 and at most 4^v, 4^u | ok |
| 9.2 | cuts {1,3}: 0; {1,2}: 2, 0, 2; {1}: 1, 1, 1; unit square 2√2 > 2; relabelling gives all three pairings | ok |
| 9.3 | θ_x + θ_y = d(x, y) for three pairs has the one solution θ = g; Σg = s; cut {a}: θ = (1, 0, 0); n^(2(θ_a+θ_b+θ_c)) = n² | ok |

## Verified sound

- Declarations read: 22 of 22, each compared with its elaborated type as recorded for this head and
  with its README statement; generality agrees in every case. The one definition whose type lacks a
  section instance is `pad` (no field instance), which only makes it more general.
- Targets read: 36 sections of 9 layers, with every Check (95 Check bullets read and evaluated; none false,
  none vacuous: each fails for a named wrong object or is marked as a boundary case).
- Locators verified in the texts: 31. OAI26 Sections 1.1 (pp. 2–3), 2.1 (p. 7), 2.2 with displays
  (2.1)–(2.3) (pp. 7–9), Lemmas 2.1–2.3 (pp. 9–11), Proposition 5.2 (pp. 23–24), the paragraph after
  it (pp. 24–25), Section 5.2 (p. 25), Theorem 5.3 (pp. 25–26), Lemma 5.4 (p. 26); the page markers
  of that text agree with its printed page numbers. Str87 Lemma 6.5 (pp. 437–438), Theorem 6.6
  (p. 438), Corollary 6.7 (p. 439). Str88 Theorem 2.4 and Corollary 2.6 (p. 114), Theorem 3.10
  (p. 126). Str91 Section 6 (pp. 161–162). Fri21 Definition 2.4, Corollary 2.18 with its final
  assertion (p. 9). CHNVZ25 Definition 2.1, Theorem 2.2, Lemma 2.3, Corollary 2.4 and the count in
  the proof of Theorem 2.2. CVZ23 Remark 1.2 (pp. 6–7), Corollary 3.31. CVZ19 Theorem 1.1.8. SS07
  pp. 2–3 and Theorem 2 (pp. 3–4). OAI26lib, file EuclideanPrice.lean.
- Library names at the pins: every lemma and construction a route or a Lean statement relies on was
  opened in the pinned sources and stands in the file the contracts name: the Tau Ceti
  `CoordTensor` file (structure, `0`, `1`, `+`, `*`, `restrictLE` and its lemmas, `tensorRank`), the
  Strassen preorder, asymptotic preorder and spectrum files, `kroneckerPi`, the border rank file,
  `IsSubmodular`, `steinerPolynomial`, `intrinsicVolume`, and the Riesz theorem
  `StrongDual.exists_unique_vectorMeasure_regular` (compact Hausdorff space); Mathlib's
  `MvPolynomial.zeroLocus` and `vanishingIdeal`, the Gromov product lemmas
  (`Metric.gromovProduct_add_gromovProduct₁₂` is "gromovProduct x y z + gromovProduct y x z = dist x y"),
  `Sym.card_sym_eq_choose`, `Polynomial.eq_zero_of_infinite_isRoot`,
  `linearIndependent_algebraMap_comp_iff` (with the hypotheses the contract line states),
  `geometric_hahn_banach_closed_point`, the Stone–Weierstrass theorem, `gaussianReal`,
  `Finset.sum_pow_eq_sum_piAntidiag`, `finPiFinEquiv`, `Lagrange.interpolate`,
  `SeparationQuotient.instMetricSpace`, `Nat.unaryCast`, `stdOrthonormalBasis`,
  `measureSpaceOfInnerProductSpace`. The basic carriers (`Real.logb`, `convexHull`, `RatFunc`,
  `Nat.multinomial`, `npowRec`) were confirmed by name only.
- Sibling citations checked: 16 rows above, against main and, for the two open roadmaps named in the
  scope paragraph and for GroupTheoreticMatrixMultiplication (the closest open roadmap), against
  their heads. GroupTheoreticMatrixMultiplication lists degeneration and border rank as not treated
  and states none of this roadmap's objects. AsymptoticSpectra lists "border rank and degeneration;
  the asymptotic subrank of tensors" as not treated, so 3.4 and 3.5 have no second owner. No roadmap
  on main or open has intersecting submodular functions, placed tensors, an upper price, or a strict
  comparison for Strassen preorders.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, `#eval` or
  admitted example in the README, the Lean file or `sources.toml`; the pull request changes only the
  package folder.

## Not verifiable

- No Lean was run: that the file elaborates rests on the elaborated signatures recorded for this
  head and on the repair's own run, not on a run of mine.
- OAI26lib beyond EuclideanPrice.lean: the file SliceRestriction.lean named at 1.6 as context is not
  among the texts available. Nothing rests on it.
- 6.1–6.5, 7.2 over a general field, 8.3 on a convex set and 9.1–9.2 have no refereed source; their
  routes were checked by hand, which is a referee's reading and not a proof.
- Str87 Theorem 6.6: the recognised text of the scan is partly illegible at the statement; the
  value ⌈3h²/4⌉ was read from Corollary 6.7 and confirmed by enumeration for h ≤ 5.

Source independence: 14 passages compared with 7 sources (OAI26 Sections 1.1, 2.1, 2.2, Lemmas 2.1 and 2.2, Proposition 5.2 with the paragraph after it, Theorem 5.3, Lemma 5.4; Fri21 Corollary 2.18; CHNVZ25 Lemma 2.3 and Theorem 2.2; CVZ23 Remark 1.2; Str87 Theorem 6.6; SS07 p. 3; OAI26lib EuclideanPrice.lean), none shared beyond formulas (the routes of 7.2(b), 8.2 and 8.3 steps 1 and 3–6 use the arguments of OAI26 lines 1060–1100, 1200–1218 and 1140–1195 in the roadmap's own sentences and order, and 7.4 replaces the source's route by Strassen's degeneration); largest share OAI26, 29 of 53 locators; contents compared with OAI26 (Sections 2.1–2.4, 3, 4, 5.1–5.2, 6 and Parts II–III): independent (strict comparison and closure precede prices here and follow them there; Layers 6 and 9 have no counterpart; its Sections 2.3, 3, 4 and 6 are not planned).

Research link: Layers 2–3 give Strassen's duality in strict form (Strassen 1988; Fritz 2021) and the closure method of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); 3.5 is Strassen (1987); Layers 4–8 are the price calculus and shared-label theorem of the OpenAI preprint (2026). Rests on the README's sources, read at their locators.

## Source issues

- none

## For the human reviewers

- **Scope.** 29 of 53 locators point to OAI26, a preprint dated 24 November 2026 in its authors' repository, not refereed. The headlines 4.2, 6.4, 6.5, 7.2–7.3, 8.3 and 9.2 are in no refereed source (README, Conventions, "Sources").
- **Licence.** OAI26 and OAI26lib are recorded as `author-page` in `packages/SpectralPointsOfPlacedTensors/sources.toml`; the licence of the repository openai/math was not in the texts read.
- **Licence.** The hypotheses of `eq_firstIntrinsicVolume` have the shape of the structure `DiagonalPriceLawsOn` of openai/math, file `lean/OAI/LinearAlgebra/SpectralBooks/EuclideanPrice.lean` (a set `C`, `δ : Finset E → ℝ`, pair and triangle laws quantified the same way). Names and the first three hypotheses differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5531746bdf936417f8f27a84654aec06db5649a9", "job": "RT-SpectralPointsOfPlacedTensors~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
