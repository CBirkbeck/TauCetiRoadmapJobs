# Review of SpectralPointsOfPlacedTensors (pull request #6836 at 0f8f2e4)

**Verdict:** accepted

**Summary.** Accepted, with no findings: every sampled target and every headline theorem was recomputed here and holds against its source or its written-out route, and `Suggested.lean` elaborates with `sorry` as the only warning. The head is the one the previous review read, so its three small corrections and one format note are all still open; they are restated below with one further format note, none blocking. Left for the human reviewers: the unrefereed main source and its licence, the statements that no published source states, a related public formalisation, and the merge-order block.

## C01 — The description's prose has two lead-ins that introduce nothing and one sentence the head contradicts

Not repaired since the previous review. A reader of the description cannot tell what the roadmap proves or what it depends on. The paragraph after the summary block ends "The tensor results are:" and nothing follows. The paragraph opening "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." names no roadmap. Its last clause, "everything else named in the README is a consumer, not a prerequisite", is contradicted by the Scope section (README line 838), which names ContinuumRandomTrees, CATZeroSpaces, MatroidOptimization, InjectiveMetricSpacesAndTightSpans, HyperbolicGroups and L1MetricsAndTheCutCone, none of them a consumer.

Text that would be right: drop "The tensor results are:" or follow it with the seven headline bullets of the README; after "Dependencies" write "Suppliers, all on main: AsymptoticSpectra 1.1–1.3 and 3.1–3.3; BilinearComplexityAndBorderRank 2.1–2.3; IntegralGeometryOfConvexBodies 1.2–1.4, 2.1, 5.2 and 5.3; MeanWidthAndCauchyFormulas §§1.1 and 3.1"; and replace the last clause with "ArithmeticTensorPrices and its Part II are consumers; the other roadmaps named in Scope supply nothing."

## C02 — 3.4 and 8.1 take from sorried roadmap targets facts that the pinned Tau Ceti already proves

Not repaired since the previous review. An implementer of `le_borderRank` or of 8.1 is sent to another roadmap's `sorry` for facts the library has, and must find out alone that the two roadmaps' objects are the library's.

In 3.4 the route ends "so F(T) ≤ borderRank T", which needs a decomposition with exactly `borderRank T` terms; the Needs line (README line 260) cites BilinearComplexityAndBorderRank 2.1 (`isBorderDecomp_spec`) for it. Tau Ceti proves it as `TauCeti.CoordTensor.borderRank_le_iff` (TauCeti/LinearAlgebra/CoordTensor/BorderRank.lean), for the very `borderRank` of `le_borderRank`. The value 2 for W is stated in that roadmap's 2.3 for its own `borderRank F`, whose body, `sInf {r | ∃ h, IsBorderDecomp F t h r}`, is that of the Tau Ceti definition; the README does not say so.

In 8.1 the Needs line (README line 679) takes the integral formula and additivity of the mean width, the additivity of support functions and motion invariance from `meanWidth_spec`, `realSupportFunction_spec` and IntegralGeometryOfConvexBodies 1.3. Tau Ceti has `Set.meanWidth_eq_two_mul_integral_realSupportFunction` and `Set.meanWidth_add` (TauCeti/Analysis/Convex/MeanWidth.lean), `Set.realSupportFunction_add_of_bddAbove` (TauCeti/Analysis/Convex/SupportFunction.lean) and `TauCeti.intrinsicVolume_image_affineIsometryEquiv` (TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean).

Smallest change: name these declarations in the two Needs lines and under "From Tau Ceti", and add one sentence to 3.4 saying that the border rank of BilinearComplexityAndBorderRank 2.1 unfolds to the Tau Ceti one, so the value in 2.3 is the Tau Ceti border rank of W. No statement changes.

## C03 — Step 2 of the route of 7.2(b) applies 5.2 to a finite subset of an arbitrary X, which 5.2 does not cover

Not repaired since the previous review. Step 2 (README line 618) says that on a finite S "by 5.2 H is δ(S)·log₂ of a spectral point (or zero)". The converse in 5.2 is for a price system on a finite space; for S ⊆ X one first restricts (5.3(c)), or, directly, applies 4.2 to the price H_S of 5.1. The Needs line of 7.2 (README line 613) lists neither 4.2 nor 5.3. The fact itself holds. Smallest change: write "by 4.2 applied to the price H_S (5.1)" and add 4.2 to the Needs line.

## N01 — Two supplier uses are missing from a Dependencies line and a Needs line

Not repaired since the previous review. The Layer 1 Dependencies line (README line 148) gives 1.1 only AsymptoticSpectra 3.1, while 1.1's Needs line and its flattening-rank bullet use 3.2 as well. The first Check of 3.2 (README line 232) uses W of BilinearComplexityAndBorderRank 2.3, and the supplier list says 2.3 is "used in 3.2 and 3.4", but the Needs line of 3.2 (README line 226) does not list it. Adding "and 3.2" to the first and "BilinearComplexityAndBorderRank 2.3 (Check only)" to the second would settle both.

## N02 — The Needs line of 1.2 attributes `Nat.unaryCast` to Tau Ceti

README line 61 reads "Tau Ceti `Nat.unaryCast` as the unit tensor"; `Nat.unaryCast` is Mathlib's (Mathlib/Data/Nat/Cast/Defs.lean), as the README's own Mathlib list says. What Tau Ceti supplies is that it is the unit tensor, `TauCeti.CoordTensor.coeff_unaryCast`. Writing "Mathlib `Nat.unaryCast`, the unit tensor by Tau Ceti `TauCeti.CoordTensor.coeff_unaryCast`" would be exact.

## Verified sound

Earlier remarks at this same head: C01 not repaired, C02 not repaired, C03 not repaired, N01 not repaired (the folder and the description are unchanged).

| target | claim tested | value on the README's side | value computed here | result |
|---|---|---|---|---|
| 1.5 (sample) | sum of m restrictions ≤ T ⊗ Δ_J(m) | ⟨2⟩ = e₀e₀ + e₁e₁ not ≤ ⟨1⟩ | block matrices [A⁽¹⁾…A⁽ᵐ⁾] at each party give Σ U_i; rank 2 > 1 without the label | holds |
| 1.6 | slice restriction, field needed | scalar 2 over ℤ: 2 not ≤ 4 | product slices = column ⊗ row, span V_B ⊗ V_C ∋ every slice; ℤ: 4c = 2 unsolvable | holds |
| 2.1 (headline) | aⁿ ≤ k·bⁿ | ℓ = 3: 8 ≤ 9 | induction ⟨N⟩a^(qn₀) ≤ ⟨N⟩b^(qn₀); k = N·max(1, r₁)^n₀; empty spectrum excluded by 1 ≰ 0 | holds |
| 3.2 (sample) | closure bound | F(W) ≤ 2 from rank-2 curve | curve value at 0: coordinates (1,0,0), (0,1,0), (0,0,1); third index swapped gives W's (1,0,1), (0,1,1), (0,0,0) | holds |
| 3.3 (sample, headline) | border restriction over E, descent | 64 profiles at n = 1 | C(4,1)³ = 64; span check 3 − 3 + 1 = 1, 3 − 6 + 3 = 0, 3 − 12 + 9 = 0; zero-dimension cases give 0 ≤ F(S) | holds |
| 3.4 (headline; C02) | F ≤ border rank on ≥ 2 parties | no party: 1/2 has border rank 0 | scalars add with no party; r = 1/2 unsolvable, sInf ∅ = 0 < 1/2 = F | holds |
| 3.5 (sample) | ⟨\|Φ_q\|⟩ degeneration of ⟨h,h,h⟩ | maxima 3, 7, 12, 19 | a + b + c = (i+j+k−q)²; coefficient rows 1,3,3,1; 1,3,6,7,6,3,1; 1,3,6,10,12,12,…; ⌈75/4⌉ = 19 | holds |
| 4.1 (sample) | sum constant is needed | ranks (N,1), (1,N), sum (N,N) | row 0 of T + U carries e₁e₁, so rank N in characteristic 2 too; square: 3 ≠ 2√2 | holds |
| 4.2 (headline) | normalisation | P_k ≈ ⟨C(n,k)⟩ ⊗ T^k ⊗ U^(n−k) | max term ≤ Fⁿ ≤ 2^(c(log₂(n+1)+1)/δ)·(F(T)+F(U))ⁿ; converse sum constant c | holds |
| 4.3 (sample) | laws of a price | cut price: δ = 1 across, tree bound tight | diam ≤ δ by Δ_S ≥ E_ab; transport by one wire per leg; single party ≈ ⟨1⟩ | holds |
| 6.2 (sample) | R1–R5 | power costs n·UP | T^(mn+s) supply (p_m + ε)n + C gives UP(T) ≤ p_m/m; c = 0 gives 0 | holds |
| 6.3 (sample) | R6–R8 | Kraft: m = 2, ℓ = 1 | multinomial·Π2^(−ℓ_i n_i) ≤ 1; types ≤ (n+1)^m; n = 0 control: 2ⁿ ≤ 2^(2εn) fails for ε < 1/2 | holds |
| 6.4 (sample, headline) | UP = d·log₂ rank | D·log₂ R_k ≤ cost | wire crosses A_ρ on length ≤ d(s,t); n·D·log₂ rank ≤ εnD + (p+ε)n; a = b and d = 0 give 0 = 0 | holds |
| 6.5 (sample, headline) | half-perimeter width | E = Σ(β_i − β₀)²; n = 2, q = 3 example E = 1 | telescoping recomputed; decoding at each site unique; c_(q^k)/k → L·log₂ q; Lean sum parses as (Σ) + closing edge | holds |
| 7.2(b) (C03) | copying inequality | exponent sum ≤ 2r(q−1) | (g−h)² = g² − h² − 2hs; Σ(v_j − v₁)² = Σv_j² − (r−1)v₁² on support; cut example equality 2·log₂ q | holds |
| 7.3 (sample, headline) | intersecting submodular | cut: 1 + 0 ≤ RHS | T = Δ_A(q), marks at I; δ{x,y} + δ(∅) = d > 0 so not submodular | holds |
| 7.4 (headline) | 2δ{a,b,c} ≤ perimeter | A = {a}: 2 ≤ 2 | δ·log₂(h(h+1)/2) ≤ P·log₂ h; a = b: 2d ≤ 2d; a = b = c: 0 ≤ 0 | holds |
| 8.1 (sample; C02) | W of finite sets | square 2; tetrahedron ≈ 1.8245; cube 3 | 6·1.91063/6.28319 = 1.8245; 12·(π/2)/2π = 3; c₁·(1/2) = 1; point: coefficient 0 | holds |
| 8.2 | triangle support functions dense | D = 1 values span ℝ² | b″ = 2φ, even Taylor coefficients nonzero; cos³θ has a cos 3θ part | holds |
| 8.3 (sample, headline) | five laws force W | diameter: √3 + 1 > 2; star 1.577 > 1.5 | segment C: hull invariance gives diam; edges sum to max − min; N_k integrand → h_(S−y) | holds |
| 9.1 (sample) | binor identity | six nonzero coordinates | all 16 coordinates evaluated; ranks 4^w, 4^w, 1; terms ≤ 4^v, 4^u | holds |
| 9.2 (sample, headline) | four-point criterion | cut sums (2,0,2), (1,1,1) | F(X_k) ≤ F(Z_k) < 2F(Z_k); K₀·2^k·(2(k+1))^(w/k) ≤ 2^(w/D) for large w | holds |
| 9.3 | three sites | θ = (1,0,0); ⟨n,n,n⟩ ↦ n² | g_b = (1+0−1)/2 = 0; exponent 2(θ_a+θ_b+θ_c) = 2 | holds |
| 1.1, 3.2, 1.2 (N01, N02) | Needs and Dependencies lines | 1.1 Needs has 3.2; 3.2 Check uses W | Dependencies line lacks 3.2; 3.2 Needs lacks 2.3; `Nat.unaryCast` is Mathlib's | form only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 6.4 | AsymptoticSpectra 3.1, 3.2 (`flatRank`, `flatRank_mem_asymptoticSpectrum`) | yes | yes | N01 for the Dependencies line |
| 1.2, 3.5 | AsymptoticSpectra 3.3 (`mmTensor`) | yes | yes | coordinate 1 at ((i,j),(j,k),(k,i)), as the triangle and the weights use |
| 2.1 | AsymptoticSpectra 1.2 `asympLE_iff_forall_mem_asymptoticSpectrum`, 1.3 `isCompact_asymptoticSpectrum` | yes | yes | both for every Strassen preorder, no further hypothesis |
| 2.2, 4.2 | AsymptoticSpectra 3.1 `isStrassenPreorder_restrictLE`, `abstractRank_restrictLE` | yes | yes | at least two parties, as assumed |
| 5.1 (Check) | AsymptoticSpectra 3.2 `asymptoticSpectrum_restrictLE_fin_two` | yes | yes | |
| 3.2 (Check), 3.4 | BilinearComplexityAndBorderRank 2.1, 2.2, 2.3 (`isBorderDecomp_spec`, `flatRank_le_borderRank`, `wTensor`, `tensorRank_wTensor`) | yes | yes | C02, N01 |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 (nine declarations) | yes | yes | 5.3 gives V₁ = (dκ_d/(2κ_(d−1)))·w, so c_d = dκ_d/κ_(d−1) |
| 8.1 | MeanWidthAndCauchyFormulas §1.1 `realSupportFunction_spec`, §3.1 `meanWidth_spec` | yes | yes | C02 |
| Conventions | AsymptoticSpectra "Junk values"; BilinearComplexityAndBorderRank "Parties" | yes | yes | |

Downstream use: a price system and its normalisation (5.1, 4.2; ArithmeticTensorPrices uses 4.1–4.4, 5.1–5.3), 6 clauses: sites → Mathlib `PseudoMetricSpace`; tensor on a finite set of sites → Tau Ceti `CoordTensor` on the subtype; price → `IsPrice`; padding → `pad`; binary wire → `label`; spectral point → Tau Ceti `asymptoticSpectrum` of `restrictLE`.
Downstream use: the upper price on two sites (6.1, 6.4; ArithmeticTensorPrices uses 6.1–6.4), 5 clauses: supplies → `HasExactSupply`, `HasShortSupply`; cost → Mathlib `Real.logb`; powers → `npowRec`; infimum → `upperPrice`; rank → Tau Ceti `tensorRank`. A scratch statement "on two distinct points the price is dist·log₂ rank and equals the upper price" elaborates against these.
Downstream use: the consequence of 8.3 for price systems on a convex set, 5 clauses: price system on C → `PriceSystem K C` on the subtype; W → `firstIntrinsicVolume` of the image in E; convexity → Mathlib `Convex`; joint convexity → explicit hypothesis; laws → `PriceSystem.sharedBitPrice_laws`. The scratch statement elaborates; it needs `DecidableEq E` and the image of a finite subset of C in E, which change no statement.

- Source locators checked against the text: 1.5, 3.2, 3.3, 3.5, 4.1, 4.3, 7.3, 8.1, 8.3 of the sample, and 2.2, 3.1, 4.2, 4.4, 4.5, 7.2, 7.4, 8.2, in OAI26, OAI26lib, Str87 and CHNVZ25; 6.2–6.5, 9.1 and 9.2 cite none, as the Sources convention says, and were recomputed.
- Tau Ceti opened at the pin: CoordTensor/Basic.lean (carrier, `+` with no party, `restrictLE`, `tensorRank`), CoordTensor/BorderRank.lean, AsymptoticSpectrum/StrassenPreorder.lean, Spectrum.lean, AsymptoticPreorder.lean, IntrinsicVolume.lean, Order/Lattice/Submodular.lean, Matrix/Kronecker/Pi.lean, RieszMarkovKakutani/Dual.lean, Analysis/Convex/MeanWidth.lean and SupportFunction.lean.
- Mathlib opened at the pin: GromovProduct.lean, LinearIndependent/BaseChange.lean, Data/Sym/Card.lean, Choose/Multinomial.lean, Polynomial/Roots.lean, Data/Nat/Cast/Defs.lean, MetricSpace/Basic.lean, StoneWeierstrass.lean, LocallyConvex/Separation.lean.
- Cross-roadmap citations resolved: the 34 names of the four supplier lists, on main; the four suppliers are on main; ArithmeticTensorPrices and its Part II are board packages placed after this roadmap.
- Elaboration: `Suggested.lean` exits 0 with nine `sorry` warnings and nothing else; no `set_option`, no sorried data, no `lemma`. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `aesop`): none of the nine theorems closes. Elaborated types compared with the README statements for all 22 declarations: they agree.
- Dependency check: `depcheck: 37 roadmaps, 134 edges, 0 problem(s)`. Automatic checks: all passed; nothing changed outside the folder.

Overlap check: read BilinearComplexityAndBorderRank, AsymptoticSpectra, LowRankRandomizedAndTensorApproximation (main) and GroupTheoreticMatrixMultiplication (open), and the scope of IntegralGeometryOfConvexBodies, MatroidOptimization, ContinuumRandomTrees and CATZeroSpaces. Shared objects, all cited and owned elsewhere: border rank and W (Tau Ceti, BilinearComplexityAndBorderRank 2.1–2.3); flattening ranks and `mmTensor` (AsymptoticSpectra 3.2–3.3); intrinsic volumes (IntegralGeometryOfConvexBodies 1.2); submodular functions (Tau Ceti `IsSubmodular`). Degeneration, strict comparison, prices and intersecting submodularity are owned by none of them.

Source independence: 24 passages compared with 4 sources at their locators, and a whole-text scan of 7-word runs against 7 sources, which finds only titles of references and formulas; largest share OAI26, 32 of 65 locator mentions; contents compared with OAI26: independent (its §2 feeds Layers 1, 2, 4 and 5 and its §5 Layers 7 and 8; Layers 3, 6 and 9 have no section of it; its §§3, 4 and 6 onwards are not taken).

Research link: Layers 2–3 sharpen Strassen's spectral theorem (Strassen 1987, 1988; Fritz 2021) and the Zariski-closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); Layers 4–8 state the price laws and the first-intrinsic-volume theorem of OpenAI (2026, unrefereed). Rests on the README and the sources read.

## Not verifiable

- The licence of the repository holding OAI26 and OAI26lib was not read in this review.
- The extraction of Str87 is an OCR of a scan and is garbled at Theorem 6.6 (p. 438); the value ⌈3h²/4⌉ was confirmed by computing h = 2, 3, 4, 5 instead.
- The locators of Fri21, Str88, Str91, CVZ23, CVZ19 and SS07 are outside the sample and were not opened in this review.

Automatic checks set aside as false positives: the citation scan reported the shared-bit price of a price system and its laws as names found in no pinned source, but both are declared in this roadmap's `Suggested.lean`; the signature scan reported that the padding definition drops the field assumption, which its type does not need.

## Source issues

- none

## For the human reviewers

- Scope: OAI26, the source of 32 of 65 locator mentions, is an unrefereed preprint dated 2026-11-24 with a machine-written library; Layers 2–3 rest on refereed sources (Str87, Str88, Fri21, CHNVZ25, CVZ23).
- Scope: 1.6, 6.1–6.5, 9.1, 9.2 and the route of 3.3 cite no published source (README Conventions, "Sources"); the headline statements (R10), 6.5 and 9.2 are stated and proved only here. They were recomputed in this review.
- Licence: OAI26 and OAI26lib are read from the authors' repository openai/math; its licence was not checked here. The routes of 7.2(b) and 8.2 keep the step order of OAI26 Proposition 5.2 and Lemma 5.4, in different words.
- Formalisation: OAI26lib, file EuclideanPrice.lean, has a structure `DiagonalPriceLawsOn` with the five laws of `eq_firstIntrinsicVolume`; names, binders and form differ.
- Merge order: the generated depends-on block makes this pull request wait for L1MetricsAndTheCutCone, InjectiveMetricSpacesAndTightSpans and HyperbolicGroups, which README line 838 names only as supplying nothing.
