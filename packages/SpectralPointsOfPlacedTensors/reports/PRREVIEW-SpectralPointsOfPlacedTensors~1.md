# Review of SpectralPointsOfPlacedTensors (pull request #6836 at 0f8f2e4)

**Verdict:** accepted

**Summary.** Accepted, with no findings. Every sampled target and every headline theorem holds against its source or its written-out route and against the values computed here. `Suggested.lean` elaborates with `sorry` as the only warning, and none of its nine theorems closes in one tactic. There are three small corrections and one format note, none blocking. The corrections cover the description's prose, supplier citations in 3.4 and 8.1 that Tau Ceti already proves, and a section pointer in 7.2. Left for the human reviewers: the unrefereed main source and its licence, a related public formalisation, and the merge order.

## C01 — The description's prose has two lead-ins that introduce nothing and one sentence the head contradicts

A reader of the description cannot tell what the roadmap proves or which roadmaps it depends on. The paragraph after the summary block ends with "The tensor results are:", and no list follows. The paragraph that opens "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." names no roadmap. The same paragraph says "everything else named in the README is a consumer, not a prerequisite". But Scope (README line 838) also names L1MetricsAndTheCutCone, InjectiveMetricSpacesAndTightSpans and HyperbolicGroups, which are neither on main nor consumers.

Text that would be right:
- Drop "The tensor results are:", or follow it with the seven headline bullets of the README.
- After "Dependencies", write "Suppliers, all on main: AsymptoticSpectra 1.1–1.3 and 3.1–3.3; BilinearComplexityAndBorderRank 2.1–2.3; IntegralGeometryOfConvexBodies 1.2–1.4, 2.1, 5.2 and 5.3; MeanWidthAndCauchyFormulas §§1.1 and 3.1."
- Replace the last clause with "ArithmeticTensorPrices and ArithmeticTensorPricesPartII are consumers; ContinuumRandomTrees, CATZeroSpaces and three roadmaps in open pull requests are named in Scope as supplying nothing."

## C02 — 3.4 and 8.1 take facts from sorried roadmap targets that the pinned Tau Ceti already proves

An implementer of `le_borderRank` or of 8.1 is sent to a `sorry` in another roadmap for a fact the library has. They must also work out alone that the roadmap's objects are the library's.

**In 3.4.** The route ends "so F(T) ≤ borderRank T" (README line 262), which needs a decomposition with exactly borderRank T terms. For this the Needs line (README line 260) cites BilinearComplexityAndBorderRank 2.1 (`IsBorderDecomp`, `isBorderDecomp_spec`). Tau Ceti proves it as `TauCeti.CoordTensor.borderRank_le_iff` (TauCeti/LinearAlgebra/CoordTensor/BorderRank.lean, line 281), for the very `borderRank` of `le_borderRank`.

The value 2 for W, `tensorRank_wTensor` in 2.3, is stated for the roadmap's `borderRank F`. It transfers because the body of `IsBorderDecomp` (TauCetiRoadmap/BilinearComplexityAndBorderRank/Suggested.lean, line 231) is word for word that of `TauCeti.CoordTensor.HasBorderDecomposition` (BorderRank.lean, line 86). The README never says so, and its summary paragraph (README line 15) names BilinearComplexityAndBorderRank as the supplier of border rank.

**In 8.1.** The Needs line (README line 679) takes two groups of facts from roadmap targets:
- the integral formula and additivity of mean width, and the additivity of support functions, from MeanWidthAndCauchyFormulas `meanWidth_spec` and `realSupportFunction_spec`;
- motion invariance from IntegralGeometryOfConvexBodies 1.3 `intrinsicVolume_image_affineIsometryEquiv`.

Tau Ceti has all of them:
- `Set.meanWidth_eq_two_mul_integral_realSupportFunction` and `Set.meanWidth_add` (TauCeti/Analysis/Convex/MeanWidth.lean, lines 81 and 114);
- `Set.realSupportFunction_add_of_bddAbove` (TauCeti/Analysis/Convex/SupportFunction.lean, line 388);
- `TauCeti.intrinsicVolume_image_affineIsometryEquiv`, in every finite-dimensional inner product space (TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean, line 218).

The mean widths of the two roadmaps and of Tau Ceti have the same body, so no statement changes.

Smallest change:
- Name these Tau Ceti declarations in the Needs lines of 3.4 and 8.1 and under "From Tau Ceti" (README line 870 onwards).
- Add one sentence to 3.4: the `IsBorderDecomp` and `borderRank F` of BilinearComplexityAndBorderRank 2.1 unfold to the Tau Ceti `HasBorderDecomposition` and `borderRank`, so the value in 2.3 is the Tau Ceti border rank of W.

## C03 — Step 2 of the 7.2(b) route applies 5.2 to a finite subset of an arbitrary X, which neither 5.2's statement nor 7.2's Needs line covers

Step 2 (README line 618) says that on a finite S "by 5.2 H is δ(S)·log₂ of a spectral point (or zero)". The converse in 5.2 (README line 433) is for a price system on a finite space. Applying it to S ⊆ X first needs the restriction of 5.3(c). 7.2's Needs line (README line 613) lists neither 5.3 nor the direct reference, which is 4.2 applied to the price H_S of 5.1. The fact holds by either route. Smallest change: write "by 4.2 applied to the price H_S (5.1)", and add 4.2 to the Needs line.

## N01 — Two supplier uses are missing from Needs or Dependencies lines

- The Layer 1 Dependencies line (README line 148) gives 1.1 only AsymptoticSpectra 3.1. 1.1's Needs line and its flattening-rank bullet also use 3.2.
- The first Check of 3.2 (README line 232) uses W, and the supplier list says 2.3 is "used in 3.2 and 3.4" (README line 889). 3.2's Needs line (README line 226) does not list it.

Adding 3.2 to the first line, and "BilinearComplexityAndBorderRank 2.3 (Check only)" to the second, would fix both.

## Verified sound

| target | claim tested | value on the README's side | value computed here | result |
|---|---|---|---|---|
| 1.1 | grouping transports restriction and flattening ranks | E_13(2), E_12(2) both group to ⟨2⟩ | flattening ranks across {3}: 2 and 1; padding against ⊕ across {3}: 1 and 2 | holds |
| 1.3 | ordinary sums of one format; grouping is linear | ⟨2⟩ = e₀⊗e₀ + e₁⊗e₁ placed at a, b | grouped sum has rank 2 = 1 + 1; ⟨2⟩ ≰ ⟨1⟩ | holds |
| 2.1 (headline) | strict comparison gives aⁿ ≤ k·bⁿ | ℕ, a = 2, b = 3, k = 1; spectrum nonempty | margin step ℓ = 3: 2³ = 8 ≤ 9 = 3²; k = N·max(1, r₁)^n₀ | holds |
| 3.2 | Zariski-closure bound | F(W) ≤ 2 via ε⁻¹((e₀+εe₁)^⊗3 − e₀^⊗3) | C(n+N−1, n) ≤ (n+1)^N, n-th roots give 2; over 𝔽₂ every set is closed | holds |
| 3.3 (headline) | border restriction over any extension E, descent to K | span lemma over E | 3a(1)² − 3a(2)² + a(3)² = e₀₀ (3−6+3 = 0, 3−12+9 = 0); profiles C(4,1)³ = 64 | holds |
| 3.4 (headline; C02) | F(T) ≤ border rank, at least two parties | F(W) ≤ 2 = border rank of W | no party: F(1/2) = 1/2 > 0 junk; one party: spectrum empty; both border ranks equal by unfolding | holds |
| 3.5 | ⟨\|Φ_q\|⟩ is a degeneration of ⟨h,h,h⟩ | \|Φ_(h−1)\| = h(h+1)/2 | rows 1,3,3,1 and 1,3,6,7,6,3,1; maxima 3, 7, 12, 19 = ⌈3h²/4⌉ for h = 2…5 | holds |
| 4.1 | prices need a sum constant | cut price, constant 1 | average of two cuts: ranks (N,1), (1,N), sum (N,N) breaks it; square: √2 per wire, 3 on ⊕ | holds |
| 4.2 (headline) | normalisation lemma | H(⟨1⟩) = 0; `label univ 2` = `Nat.unaryCast 2` | binomial blocks P_k give both bounds; converse with sum constant c | holds |
| 4.4 | subsets and ordinary sums | ⟨m⟩ costs log₂ m | c·T ≈ T for c ≠ 0, so H(cT) = H(T) | holds |
| 4.5 | closure and slice inequality | case δ = 0 | reduces to 3.2 at a fixed placement; slices lie in V_B⊗V_C over a field | holds |
| 5.1 | price systems and zero conventions | two points: ℓ·log₂ rank, unique | one point and distance 0 give 0; value 7 at zero tensors excluded | holds |
| 6.1 | supplies, format bound, nonempty infimum | E_ab(q) supplies itself at d·log₂ q | empty wire list gives ⟨1⟩ at cost 0; wire with a = b ≈ ⟨1⟩ at cost 0 | holds |
| 6.3 | rules R6–R8 | UP(⟨m⟩) ≤ log₂ m; Kraft m = 2 | n = 0 would force UP ≡ 0; with n ≥ 1, 2ⁿ ≤ 2^(2εn) fails for ε < 1/2 | holds |
| 6.4 (headline) | R10: UP = d(a,b)·log₂ rank | upper bound: T ≤ E_ab(rank T) | ∫₀^D log₂ R_k dρ ≤ cost; rankⁿ ≤ 2^r·max R_k; a = b or d = 0: both 0 | holds |
| 6.5 (headline) | half-perimeter width of a closed path | n = 1: width d(a,b) | n = 2, q = 3, α = (1,0,2), β = (0,1,0) accepted, letters 1,2,0, E = 1 | holds |
| 7.1 | intersecting submodular ⟺ diminishing increments | tree metric non-example | on {x}, {y}: d(x,y) + 0 > 0 + 0, so not submodular; intersecting pairs fine | holds |
| 7.2 (headline; C03) | copying inequality | exponent sum at most 2r(q−1) = L − 1 | (g−h)² and Σ(v_j − v₁)² site-local; cut check gives equality; q = 1 trivial | holds |
| 7.3 (headline) | shared-bit price is intersecting submodular | cut pseudometrics | equality cases on cuts recomputed | holds |
| 7.4 (headline) | 2δ{a,b,c} ≤ perimeter | flattening across {a}: 2 ≤ 2 | coincident points 2d ≤ 2d; betweenness gives equality; bound via \|Φ_(h−1)\| | holds |
| 8.1 (C02) | W of finite point sets | unit square 2; segment its length | regular tetrahedron 6(π − arccos(1/3))/(2π) ≈ 1.8245; cube 3; W({a}) = 0; three mean widths share one body | holds |
| 8.3 (headline) | five laws force W on convex C | W satisfies the five laws | diameter: √3 + 1 > 2; star tree 1 + 1/√3 ≈ 1.577 > 1.5; δ(∅) unconstrained, harmless | holds |
| 9.1 | binor identity; 2^w square terms | six coordinates listed | all 16 coordinates; flattening ranks 4^w, 4^w, 1; square terms at most 4^v, 4^u | holds |
| 9.2 (headline) | four-point criterion | cut checks 0; (2,0,2); (1,1,1) | square 2√2 > 2; K₀·2^k·(2(k+1))^(w/k) ≤ 2^(w/D); D = 1 degenerate | holds |
| 9.3 | three sites | flattening across {a}: θ = (1,0,0) | ⟨n,n,n⟩ gives n²; `gromovProduct_add_gromovProduct₁₂` is g_x + g_y = d(x,y) | holds |
| 1.1, 3.2 (N01) | Needs and Dependencies lines | 1.1 lists AsymptoticSpectra 3.2; 3.2 Check uses W | Dependencies line omits 3.2; Needs of 3.2 omits BilinearComplexityAndBorderRank 2.3 | form only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AsymptoticSpectra 3.1, 3.2 (`flatRank`) | yes | yes | Dependencies line omits 3.2 (N01) |
| 1.2, 3.5 | AsymptoticSpectra 3.3 (`mmTensor`) | yes | yes | coordinate 1 at ((i,j),(j,k),(k,i)) matches the triangle |
| 2.1 | AsymptoticSpectra 1.2 `asympLE_iff_forall_mem_asymptoticSpectrum`, 1.3 `isCompact_asymptoticSpectrum` | yes | yes | |
| 2.2 | AsymptoticSpectra 3.1 `isStrassenPreorder_restrictLE`, `abstractRank_restrictLE` | yes | yes | at least two parties, as 2.2 assumes |
| 3.2 (Check) | BilinearComplexityAndBorderRank 2.3 (W) | yes | yes | not on the Needs line (N01) |
| 3.4 | BilinearComplexityAndBorderRank 2.1 `IsBorderDecomp`, `isBorderDecomp_spec`; 2.2 `flatRank_le_borderRank`; 2.3 `tensorRank_wTensor` | yes | yes | 2.1 restates Tau Ceti `borderRank_le_iff` (C02) |
| 4.2 | AsymptoticSpectra 3.1 | yes | yes | |
| 6.4 | AsymptoticSpectra 3.1, 3.2 `flatRank`, `flatRank_mem_asymptoticSpectrum` | yes | yes | monotonicity of flattening ranks is in 3.1's route |
| 8.1 | IntegralGeometryOfConvexBodies 1.2–1.4, 2.1, 5.2, 5.3 (nine declarations) | yes | yes | motion invariance also in Tau Ceti (C02) |
| 8.1 | MeanWidthAndCauchyFormulas §1.1 `realSupportFunction_spec`, §3.1 `meanWidth_spec` | yes | yes | facts used are proved in Tau Ceti `Set.meanWidth` lemmas (C02) |
| Conventions | AsymptoticSpectra "Junk values"; BilinearComplexityAndBorderRank "Parties" | yes | yes | |

Downstream use: `PriceSystem` with `IsPrice.normalisation` (5.1, 4.2; ArithmeticTensorPrices uses 4.1–4.4, 5.1–5.3), 7 clauses: sites → Mathlib `PseudoMetricSpace`; tensor on a finite set of sites → Tau Ceti `TauCeti.CoordTensor` on the subtype; price → `IsPrice` (4.1); padding → `pad` (1.1); binary wire → `label` (1.2); nonzero → `IsNonzero`; spectral point → Tau Ceti `TauCeti.asymptoticSpectrum` of `restrictLE`.
Downstream use: `upperPrice` with `upperPrice_pair` (6.1, 6.4; ArithmeticTensorPrices uses 6.1–6.4), 7 clauses: wire system and cost → `HasExactSupply` with Mathlib `Real.logb`; restriction → Tau Ceti `restrictLE`; padding → `pad`; short supply → `HasShortSupply`; powers → Lean core `npowRec`; all large n → Mathlib `Filter.atTop`; rank → Tau Ceti `tensorRank`.
Downstream use: `HasCheapResolutions` with `hasCheapResolutions_iff` (9.1, 9.2; ArithmeticTensorPrices uses 9.1), 6 clauses: wires on `Fin 4` → `label`; products → Tau Ceti `CoordTensor` multiplication; square term → Tau Ceti `restrictLE`; powers → `npowRec`; count bound → Mathlib real powers; spectral points → Tau Ceti `asymptoticSpectrum`.
Downstream use: `firstIntrinsicVolume` with `eq_firstIntrinsicVolume` (8.1, 8.3; ArithmeticTensorPrices uses 8.1), 6 clauses: V₁ → Tau Ceti `TauCeti.intrinsicVolume 1`; isometric copy → Mathlib `stdOrthonormalBasis` of `Submodule.span`; hull → Mathlib `convexHull`; convex domain → Mathlib `Convex`; intersecting submodularity and joint convexity → explicit hypotheses of the theorem (7.1's notion); pairs and triples → Mathlib norm.
Downstream use: the copying inequality 7.2(b), 0 clauses in Lean: it needs several legs at one site (grouping, 1.1), and the module docstring and Conventions "Formal statements" name it as not stated.

- Source locators checked against the text: all locators of the 15 sampled targets and of 1.2, 1.4, 1.5, 1.6, 2.2, 3.1, 3.3, 3.4, 4.2, 4.3, 5.1, 5.2, 7.2–7.4, 8.2, 9.3, in 10 sources; 6.1, 6.4, 9.1, 9.2 have none, as the Sources convention says.
- All 118 backticked README identifiers resolved: Mathlib, Lean core (`npowRec`, Init/Data/Zero.lean:40), Tau Ceti, supplier `Suggested.lean` files and this `Suggested.lean`.
- Tau Ceti opened at the pin: CoordTensor/BorderRank.lean:86, 259, 281; IntrinsicVolume.lean:92, 109, 218; Analysis/Convex/MeanWidth.lean:62, 81, 114; SupportFunction.lean:300, 388; AsymptoticSpectrum/Spectrum.lean:65, 70, 84, 93; Order/Lattice/Submodular.lean:56.
- Mathlib opened at the pin: Topology/MetricSpace/GromovProduct.lean:42, 52, 76; MeasureTheory/Measure/Haar/OfBasis.lean:310; Data/Nat/Cast/Defs.lean:34; RingTheory/Nullstellensatz.lean:40, 62.
- Cross-roadmap citations resolved: all 34 names in the supplier lists (AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies, MeanWidthAndCauchyFormulas) are present on main.
- Elaboration: `Suggested.lean` exits 0 with nine "declaration uses `sorry`" warnings only; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the nine theorems.
- Automatic checks: all passed; the outside-folder diff is empty; no open pull request changes this roadmap or drops an id it cites.

Overlap check: read BilinearComplexityAndBorderRank, AsymptoticSpectra and LowRankRandomizedAndTensorApproximation (closest on main), GroupTheoreticMatrixMultiplication (closest open), and IntegralGeometryOfConvexBodies. Shared objects and their owners, all cited: border rank and W are owned by the Tau Ceti library and BilinearComplexityAndBorderRank 2.1–2.3; flattening ranks and `mmTensor` by AsymptoticSpectra 3.2–3.3; intrinsic volumes by IntegralGeometryOfConvexBodies 1.2. Nothing else is shared.

Depcheck: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`

Source independence: 30 passages compared with 10 sources (24 at verified locators, 6 further: the 7.2(b) and 8.2 routes, the 3.5 weights, the statements of 4.4 and 4.5, the 1.1 wording). A whole-text scan of 8-word runs against OAI26 finds only titles, formulas and set phrases; the longest prose run is 8 words. Largest share: OAI26, 25 of about 45 locators. Contents compared with OAI26: independent. The layers do not follow OAI26's sections: OAI26 §2 feeds Layers 1, 4 and 5 and §5 feeds Layers 7 and 8; strict comparison comes before prices; Layers 3, 6 and 9 have no OAI26 counterpart; OAI26 §§3, 4 and 6 are omitted.

Research link: Layers 2–3 extend Strassen's asymptotic spectrum (Strassen 1987, 1988), Fritz's Positivstellensatz (2021) and the Zariski-closure characterisation of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025). Layers 4–8 state the price laws and the characterisation of the first intrinsic volume of OpenAI (2026, unrefereed). This rests on the README and the sources read.

## Not verifiable

- The OAI26lib files other than EuclideanPrice.lean, SliceRestriction.lean and IntersectingSubmodularity.lean (CopyLabel*, RestrictionClosure, ZariskiCurve, TriangleWidth, the Tensor folder) were not read. They are context only and nothing rests on them.
- OAI26 Parts II–III (existence of spectral flats) were not checked; the README does not use them.
- The extracted text of Str87 is partly garbled at Theorem 6.6 (p. 438). The weights of 3.5 were read from the formulas that survive, and they agree.

Automatic checks set aside as false positives: the citation scanner reported `PriceSystem.sharedBitPrice` and `PriceSystem.sharedBitPrice_laws` as found in no pinned source, but both are declared in this roadmap's `Suggested.lean`. The signature scanner noted that `pad` drops the field assumption; padding needs only zero and one, so nothing is lost.

## Source issues

- none

## For the human reviewers

- Scope: Layers 4–9 (prices, upper price, shared-bit laws, W, four-point criterion) rest on OAI26, an unrefereed OpenAI preprint dated 2026-11-24, and on the roadmap's own routes. Layers 2–3 rest on refereed sources (Str87, Str88, Fri21, CHNVZ25, CVZ23).
- Licence: OAI26 and OAI26lib are in the authors' repository openai/math under Apache-2.0. The 7.2(b) and 8.2 routes follow the step order of OAI26 Proposition 5.2 (p. 24) and Lemma 5.4 (p. 26), in the roadmap's own words.
- Formalisation: OAI26lib (SpectralBooks folder: EuclideanPrice.lean, IntersectingSubmodularity.lean, SliceRestriction.lean) formalises related statements. No `Suggested.lean` declaration agrees with it in name, binders and statement (for example `DiagonalPriceLawsOn` against `eq_firstIntrinsicVolume`).
- Merge order: the generated merge-order block makes #6836 wait for #3350, #3911 and #6802. README line 838 names those roadmaps only as roadmaps that supply nothing.
