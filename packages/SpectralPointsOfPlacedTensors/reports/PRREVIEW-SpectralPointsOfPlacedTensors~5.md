# Review of SpectralPointsOfPlacedTensors (pull request #6836 at 811058e)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it is about a citation, not the mathematics: the Needs line of 3.4 lists two sections of BilinearComplexityAndBorderRank after a single `§`, so the supplier edge to its §2.3 is lost as soon as Layer 2 here gains a third section. Every sampled target and every headline theorem was recomputed and holds against its source or its written-out route, and `Suggested.lean` elaborates with `sorry` as the only warning. There are three small corrections and three format notes, none blocking. Left for the human reviewers: the closeness of four definitions and one theorem's hypotheses to the OpenAI formal library, and the generated merge order.

## R01 (P2) — The Needs line of 3.4 cites two sections of BilinearComplexityAndBorderRank after a single section sign, so the edge to its §2.3 is not safe

The work is scheduled from the Needs lines, and a listed id with no sign of its own is read as possibly this roadmap's. In the Needs line of 3.4 (README line 260) the citation reads "BilinearComplexityAndBorderRank §2.1 (`IsBorderDecomp`, `isBorderDecomp_spec`) and 2.3 (`tensorRank_wTensor`)". Layer 2 here has sections 2.1 and 2.2, so 2.3 is the next free id.

I ran the content repository's citation reader (`read_citations` and `drop_ambiguous` of `.github/scripts/gen_umbrella.py`) on the README. Today it keeps all 68 citations. With a section 2.3 added to this roadmap's own ids it keeps 67: the one dropped is BilinearComplexityAndBorderRank 2.3 on line 260, the supplier of the border rank of W in 3.4. Nothing reports the loss.

Smallest change: write "BilinearComplexityAndBorderRank §§2.1 (`IsBorderDecomp`, `isBorderDecomp_spec`) and 2.3 (`tensorRank_wTensor`)". The Layer 3 Dependencies line (README line 301) already has this form.

## C01 — `metadata.toml` does not say that the roadmap is core

The file holds only `topic = "math.CO"`. The roadmap builds asymptotic spectra of tensors, convex geometry and set functions, which are core areas; its suppliers AsymptoticSpectra and BilinearComplexityAndBorderRank, with the same topic, carry `core = true`, and so does its consumer ArithmeticTensorPrices. Workers that choose a roadmap for themselves pass over one without the key. Add the line `core = true` after the topic.

## C02 — The "Sources" convention says 6.1–6.5 and 9.2 have no source, while the formal library the README lists has the definitions of 6.1 and a form of the hard half of 9.2

Conventions, "Sources" (README line 34) says that 6.1–6.5, 9.1 and 9.2 cite no published source, and names OAI26lib only at 1.6. A reader concludes that the upper price and the crossing criterion appear nowhere else. In the folder the reference list gives for OAI26lib (lean/OAI/NumberTheory/Transcendence/Tensor), the file Price.lean defines wire networks with their cost, an exact supply, a short supply with a bit budget, the asymptotic supply predicate with cost `(p + ε)·n` and `ε·n` bits, and widths: the notions of 6.1, over ℂ and for placements in the plane. The file Tropical/Crossing.lean derives, from the four-point condition for all prices of its kind on four sites, a resolution of the crossing into the two planar pairings, which is the direction "if" of 9.2 in another setting.

Smallest change: name these two files at 6.1 and 9.2 and in the "Sources" convention as context, in the way 1.6 names SliceRestriction.lean and 8.3 names EuclideanPrice.lean. No statement changes.

## C03 — The list of what ArithmeticTensorPrices uses is shorter than what that roadmap cites

"Downstream consumers" (README line 814) lists placed tensors (1.3), prices (4.1–4.4), price systems (5.1–5.3), the upper price (6.1–6.4), 9.1 and 8.1. ArithmeticTensorPrices on main also cites 1.1, 1.2, 1.4 and the four-point criterion 9.2 (its "Stated elsewhere and used here" list and the Needs line of its 9.3). Adding "grouping, labels and the restriction calculus (1.1, 1.2, 1.4)" and "the four-point criterion (9.2)" to the sentence makes it agree.

## N01 — Two supplier uses are missing from a Dependencies line and a Needs line

Carried from the earlier reviews. The Layer 1 Dependencies line (README line 148) gives 1.1 only AsymptoticSpectra §3.1, while the Needs line of 1.1 and its flattening-rank bullet use §3.2 as well. The first Check of 3.2 uses W of BilinearComplexityAndBorderRank §2.3, and the supplier list says 2.3 is "used in 3.2 and 3.4", but the Needs line of 3.2 (README line 226) does not list it. "AsymptoticSpectra §§3.1 and 3.2" in the first and "BilinearComplexityAndBorderRank §2.3 (Check only)" in the second would settle both.

## N02 — The Needs line of 1.2 attributes `Nat.unaryCast` to Tau Ceti

Carried from the earlier reviews. README line 61 reads "Tau Ceti `Nat.unaryCast` as the unit tensor"; `Nat.unaryCast` is Mathlib's (Mathlib/Data/Nat/Cast/Defs.lean), as the README's own Mathlib list says. "Mathlib `Nat.unaryCast`, the unit tensor by Tau Ceti `TauCeti.CoordTensor.coeff_unaryCast`" would be exact.

## N03 — In Conventions, "Units", a bare 3.3 after an AsymptoticSpectra citation reads as this roadmap's 3.3

README line 26 says "as in AsymptoticSpectra §1.1 (factors 2^f(n)) and 3.3". Section 3.3 here is border restriction and has no logarithm; the exponent ω to base 2 is AsymptoticSpectra §3.3. "AsymptoticSpectra §§1.1 (factors 2^f(n)) and 3.3" says so.

## Verified sound

Earlier remarks: the last full report (at 4b144f0) had no finding; its C01 (the description's border-rank bullet) is repaired, the description now says "at every spectral point F on at least two parties over K"; its N01 and N02 are written again above. The round after it stopped at the scope check and made no remark.

| target | claim tested | value on the README's side | value computed here | result |
|---|---|---|---|---|
| 1.4 (sample) | ordinary sum ≤ direct sum; moving a leg | e₀e₀ + e₁e₁ = ⟨2⟩ ≤ ⟨1⟩ ⊕ ⟨1⟩ | blocks mapped identically, mixed coordinates 0; T₂ = −T₁ gives 0, still a restriction | holds |
| 1.6 (sample) | T ≤ T^(C→u) ⊗ T^(B→u), field needed | slices span V_B ⊗ V_C | product slice at (k, γ, k′, β′) = column γ of T_k times row β′ of T_k′; over ℤ: 2 ∤ 4 fails | holds |
| 2.1 (headline) | aⁿ ≤ k·bⁿ | ℓ = 3: 8 ≤ 9 | (ℓ+1)φ(a) ≤ ℓφ(b) + r − ℓη − η; induction on q; k = N·max(1, r₁)^n₀; n = 0 needs k ≥ 1 | holds |
| 2.2 (sample) | strict comparison for tensors | Y nonzero; 1 ≤ F(T) ≤ R(T) | zero tensor: F = 0, ⟨1⟩ ≰ 0; two parties: rank multiplicative, k = 1 | holds |
| 3.1 (sample) | span and curve lemmas | 3a(1)² − 3a(2)² + a(3)² = e₀₀ | e₀₀: 3 − 3 + 1 = 1; e₀₁: 3 − 6 + 3 = 0; e₁₁: 3 − 12 + 9 = 0; 𝔽₂: {(1,1)} closed | holds |
| 3.3 (headline) | border restriction over any extension | 64 profiles at n = 1 | C(4,1)³ = 64; dimension 0 at a party: closure is one point, 0 ≤ F(S) | holds |
| 3.4 (headline; R01) | F ≤ border rank on ≥ 2 parties | W: border rank 2 | z^(−h)A(z)·S = T + zR; no party: 1/2 has sInf ∅ = 0 < 1/2; W coordinates (0,0,0), (0,1,1), (1,0,1) | holds |
| 3.5 | ⟨\|Φ_q\|⟩ degeneration of ⟨h,h,h⟩ | maxima 3, 7, 12, 19 | a + b + c = (x+y+z)²; rows 1,3,3,1 and 1,3,6,7,6,3,1; h = 4: 12; h = 5: 19 = ⌈75/4⌉ | holds |
| 4.1 (sample) | sum constant is needed | ranks (N,1), (1,N), sum (N,N) | row 0 of T + U contains e₁⊗e₁, rank N in every characteristic; square: 3 ≠ 2√2 | holds |
| 4.2 (sample, headline) | normalisation | P_k ≈ ⟨C(n,k)⟩ ⊗ T^k ⊗ U^(n−k) | max term ≤ F(T⊕U)ⁿ ≤ 2^(c(log₂(n+1)+1)/δ)(F(T)+F(U))ⁿ; zero tensors with nonzero dimensions get 0 | holds |
| 4.3 (sample) | laws of a price | cut price: δ ∈ {0, 1} | Δ_S(2) ≥ E_ab(2) gives diam ≤ δ; tree product restricts to the label; single party ≈ ⟨1⟩ | holds |
| 5.3 (sample) | pull-back, quotient | two points at distance 0: both zero | f(S) one point: value 0, and padded image is ≈ ⟨1⟩, price 0, so (i) holds | holds |
| 6.3 (sample) | R6–R8 | Kraft m = 2, ℓ = 1 | multinomial·Π 2^(−ℓ_i n_i) ≤ 1; (n+1)^m types; n = 0 control: 2ⁿ ≤ 2^(2εn) fails for ε < 1/2 | holds |
| 6.4 (sample, headline) | UP = d·log₂ rank | D·log₂ R_k ≤ cost | wire crosses A_ρ on length ≤ d(s,t); nD·log₂ rank ≤ εnD + (p+ε)n; a = b: rank 1, both sides 0 | holds |
| 6.5 (sample, headline) | half-perimeter width | E = Σ(β_i − β₀)² | c_(i+1) − c_i = β_(i+1); Σβ_i = α_n + (n+1)β_n − α₀; c_(q^k)/k → L·log₂ q; Lean sum parses as (Σ) + closing edge | holds |
| 7.1 (sample) | intersecting submodular ⟺ diminishing increments | tree: d(x,y) + 0 > 0 | B = I ∪ {z}: A ∩ B = I; converse telescopes to f(B) − f(A∩B) | holds |
| 7.2(b) | copying inequality | exponents sum ≤ 2r(q−1) | (g−h)² = g² − h² − 2h(g−h); Σ(v_j − v₁)² = Σv_j² − (r−1)v₁² on the support | holds |
| 7.3 (sample, headline) | δ intersecting submodular | cut: law holds | T = Δ_A(q), T′ = Δ_(A∪z)(q), q = 2; δ{x,y} + δ(∅) = d > 0, so not submodular | holds |
| 7.4 (sample, headline) | 2δ{a,b,c} ≤ perimeter | A = {a}: 2 ≤ 2 | δ·log₂(h(h+1)/2) ≤ P·log₂ h; a = b: 2d ≤ 2d; all equal: 0 ≤ 0 | holds |
| 8.1 | W of finite sets | tetrahedron ≈ 1.8245; cube 3 | 6·1.91063/6.28319 = 1.8245; c₁ = 2, c₂ = π, c₃ = 4 each give 1 on a unit segment | holds |
| 8.2 | triangle support functions dense | D = 1 spans ℝ² | b″ = 2φ, even coefficients nonzero; (1,−1) and (1,0) span | holds |
| 8.3 (sample, headline) | five laws force W on convex C | diameter: √3 + 1 > 2; star 1.577 > 1.5 | Q_k point = (1−t)y + (t−hR)s_k + hR·s_j, in the hull for hR ≤ t; integrand → h_(S−y) on N_k | holds |
| 9.1 | binor identity | six nonzero coordinates | supports: left {0000, 1111, 0101, 1010}, first term {0000, 1111, 0110, 1001}, ε-term ±1 on the four mixed | holds |
| 9.2 (headline; C02) | four-point criterion | cut sums 0; (2,0,2); (1,1,1) | F(Z_k) ≥ max(F(Y₁),F(Y₂))^k ≥ F(X_k), < 2F(Z_k); K₀·2^k·(2(k+1))^(w/k) ≤ 2^(w/D) | holds |
| 9.3 | three sites | θ = (1,0,0); ⟨n,n,n⟩ ↦ n² | 7.4 at scale 1 gives 2 ≤ 2s; exponent 2(θ_a+θ_b+θ_c) = 2 | holds |
| 1.1, 1.2, 3.2, Units (N01–N03) | Needs, Dependencies, Conventions lines | lines 26, 61, 148, 226 | Dependencies lacks §3.2; 3.2 Needs lacks §2.3; `Nat.unaryCast` is Mathlib's; bare 3.3 | form only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1 | AsymptoticSpectra §§1.1, 1.2 (`asympLE_iff_forall_mem_asymptoticSpectrum`), 1.3 (`isCompact_asymptoticSpectrum`) | yes, on main | yes | both for every Strassen preorder, no further hypothesis |
| 1.1, 6.4 | AsymptoticSpectra §§3.1, 3.2 (`flatRank`, `flatRank_mem_asymptoticSpectrum`) | yes | yes | spectral point for a nonempty proper set of parties; N01 |
| 1.2, 3.5 | AsymptoticSpectra §3.3 (`mmTensor`) | yes | yes | coordinate 1 at ((i,j),(j,k),(k,i)) |
| 2.2, 4.2 | AsymptoticSpectra §§1.2, 1.3, 3.1 (`isStrassenPreorder_restrictLE`, `abstractRank_restrictLE`), 3.2 | yes | yes | Strassen preorder needs at least two parties, as assumed |
| 5.1 (Check) | AsymptoticSpectra §3.2 (`asymptoticSpectrum_restrictLE_fin_two`) | yes | yes | |
| 3.4 | BilinearComplexityAndBorderRank §2.1 (`IsBorderDecomp`, `isBorderDecomp_spec`), §2.2 (`flatRank_le_borderRank`), §2.3 (`tensorRank_wTensor`) | yes | yes | R01 for the form of the citation of 2.3 |
| 3.2 (Check) | BilinearComplexityAndBorderRank §2.3 (W) | yes | yes | not on the Needs line (N01) |
| 8.1 | IntegralGeometryOfConvexBodies §§1.2, 1.3, 1.4, 2.1, 5.2, 5.3 (nine declarations) | yes | yes | 5.3: V₁ = d·κ_d/(2κ_(d−1))·mean width, so c_d = d·κ_d/κ_(d−1) |
| 8.1 | MeanWidthAndCauchyFormulas §1.1 (`realSupportFunction_spec`), §3.1 (`meanWidth_spec`) | yes | yes | twice the average support function, additive |
| Conventions | AsymptoticSpectra "Junk values"; BilinearComplexityAndBorderRank "Parties" | yes | yes | |
| Scope | ContinuumRandomTrees §1.3 | yes | yes | named as not a supplier |

Downstream use: a price system with its normalisation (5.1, 4.2; ArithmeticTensorPrices cites 4.1, 4.2, 5.1), 6 clauses: sites → Mathlib `PseudoMetricSpace`; tensor on a finite set of sites → Tau Ceti `TauCeti.CoordTensor` on the subtype; price → `IsPrice`; padding → `pad`; binary wire → `label`; spectral point → Tau Ceti `TauCeti.asymptoticSpectrum` of `restrictLE`.
Downstream use: the upper price on two sites (6.1, 6.4; ArithmeticTensorPrices cites 6.1, 6.2, 6.4), 5 clauses: supplies → `HasExactSupply`, `HasShortSupply`; cost → Mathlib `Real.logb`; powers → `npowRec`; infimum → `upperPrice`; rank → Tau Ceti `tensorRank`. A scratch statement "on two distinct points the price is dist·log₂ rank and equals the upper price" elaborates against these.
Downstream use: the consequence of 8.3 for a price system on a convex set, 5 clauses: system on C → `PriceSystem K C` on the subtype; W → `firstIntrinsicVolume` of the image in E; convexity → Mathlib `Convex`; joint convexity → explicit hypothesis; laws → `PriceSystem.sharedBitPrice_laws`. The scratch statement elaborates; it needs `DecidableEq E` and the image of a finite subset of C, which change no statement.
Downstream use: the four-point criterion (9.2; ArithmeticTensorPrices cites 9.1, 9.2), 5 clauses: wires on `Fin 4` → `label`; square term → Tau Ceti `restrictLE` of a product of powers; count → Mathlib real powers; all large w → `Filter.atTop`; spectral points → `TauCeti.asymptoticSpectrum`.

- Source locators checked against the text: every locator of the 15 sampled targets that has one, and those of 1.1–1.3, 3.2, 3.5, 4.4, 5.1, 7.2, 8.1, 8.2: OAI26 pp. 2–3, 7–11, 23–26; Str87 pp. 437–439; Fri21 Definition 2.4 and Corollary 2.18 (p. 9); CHNVZ25 Definition 2.1, Theorem 2.2, Lemma 2.3, Corollary 2.4; OAI26lib SliceRestriction.lean and EuclideanPrice.lean. 6.3, 6.4 and 6.5 cite none and were recomputed.
- Tau Ceti opened at the pin: LinearAlgebra/CoordTensor/Basic.lean (`CoordTensor`, `+`, `*`, `restrictLE`, `tensorRank`, `coeff_unaryCast`), CoordTensor/BorderRank.lean (`HasBorderDecomposition`, `borderRank`, `borderRank_le_iff`), Algebra/Order/AsymptoticSpectrum/StrassenPreorder.lean, Spectrum.lean, AsymptoticPreorder.lean, Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean, Order/Lattice/Submodular.lean, Analysis/Convex/MeanWidth.lean, SupportFunction.lean, Matrix/Kronecker/Pi.lean, RieszMarkovKakutani/Dual.lean. The pin has no duality theorem, no strict comparison, no degeneration and no intersecting submodularity.
- Mathlib opened at the pin: Topology/MetricSpace/GromovProduct.lean (base point first; `gromovProduct_add_gromovProduct₁₂`), LinearAlgebra/LinearIndependent/BaseChange.lean, Data/Sym/Card.lean, Data/Nat/Choose/Multinomial.lean, Algebra/Polynomial/Roots.lean, LinearAlgebra/Lagrange.lean, Analysis/LocallyConvex/Separation.lean, Topology/ContinuousMap/StoneWeierstrass.lean, Topology/MetricSpace/Basic.lean, MeasureTheory/Measure/Haar/OfBasis.lean.
- Cross-roadmap citations resolved: the 34 names of the four supplier lists exist in the suppliers' `Suggested.lean` on main; the 68 citations the reader finds all resolve; every section of this roadmap that ArithmeticTensorPrices (main) and ArithmeticTensorPricesPartII (open) cite exists here.
- Elaboration: `Suggested.lean` exits 0 with nine `sorry` warnings and nothing else; no `set_option`, no sorried data, no `lemma`. One-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, `aesop`): none of the nine theorems closes. The 22 elaborated types agree with the README statements; `pad` does not mention the field instance and needs none. The two names the citation search reports as found in no pinned source, the shared-bit price and its laws, are declared in this `Suggested.lean`.
- Dependency check: `depcheck: 62 roadmaps, 224 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5dcdba30f67e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Automatic checks: all passed at this head; nothing changed outside the folder; no open pull request changes this roadmap or drops an id it cites.
- Title and description read against the head: adds a roadmap (1266 lines, 59 headings, 22 declarations); the seven headline bullets, the supplier list and the consumers agree with the README; ContinuumRandomTrees, CATZeroSpaces and MatroidOptimization are on main and the three other roadmaps named in Scope are open pull requests, as it says.

Overlap check: read BilinearComplexityAndBorderRank, AsymptoticSpectra and ArithmeticTensorPrices (main), ArithmeticTensorPricesPartII and GroupTheoreticMatrixMultiplication (open). Shared objects, all cited and owned elsewhere: border rank and W (Tau Ceti and BilinearComplexityAndBorderRank §§2.1–2.3); coordinate tensors, flattening ranks and `mmTensor` (AsymptoticSpectra §§3.1–3.3); intrinsic volumes (IntegralGeometryOfConvexBodies §1.2). AsymptoticSpectra lists degeneration as not treated, and ArithmeticTensorPrices lists this roadmap's objects as stated elsewhere; this roadmap is the single owner of degenerations, prices, price systems, the upper price and intersecting submodularity.

Source independence: 22 passages compared with 5 sources (16 at verified locators; 6 further: the routes of 3.5, 4.2, 7.2(b), 8.2, step 4 of 8.3 and the docstring of `IsPrice.normalisation`), none shared beyond formulas; largest share OAI26, 32 of 65 locator mentions; contents compared with OAI26: independent (its Section 2 feeds Layers 1, 2, 4 and 5 and its Section 5 Layers 7 and 8; Layers 3, 6 and 9 have no section of it; its Sections 3, 4 and 6 onwards are not taken).

Research link: Layers 2–3 sharpen Strassen's spectral theorem (Strassen 1987, 1988; Fritz 2021) and the Zariski-closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); Layers 4–8 state the price laws and the first-intrinsic-volume theorem of OpenAI (2026, unrefereed), which its arithmetic tensor geometry preprints build on. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics for prices, the shared-bit and five laws, the upper price and the crossing criterion (OAI26; openai/math Tensor/Price.lean, Tropical/Crossing.lean). Field: mathematics. Strict comparison, border restriction: Str87, Str88 (J. reine angew. Math., GDZ scans), Fri21, CHNVZ25 (arXiv). No author matches CBirkbeck.

## Not verifiable

- The subfolder Tensor/Price of the OpenAI library (the rules of its supply predicate) is not among the texts read, so whether it states (R10) and the width of a closed path in the forms of 6.4 and 6.5 was not checked.
- The licence of the repository holding OAI26 and OAI26lib was not read in this review.
- The venues of Fri21, CHNVZ25, CVZ23, CVZ19 and SS07 are as the README's reference list gives them; the texts read are the arXiv versions.
- The locators of Str88, Str91, CVZ23, CVZ19 and SS07 are outside the sample and were not opened in this review.
- The description's count of review and red-team rounds was not checked.

## Source issues

- none

## For the human reviewers

- Formalisation: `HasExactSupply`, `HasShortSupply`, `upperPrice` and `IsWidth` have the statement shape of `Supply`, `ShortSupply`, `TP` and `Width` in openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Price.lean; names, carriers and field differ. The repository's licence was not read.
- Formalisation: the five hypotheses of `eq_firstIntrinsicVolume` correspond to the five fields of `DiagonalPriceLawsOn` in openai/math, lean/OAI/LinearAlgebra/SpectralBooks/EuclideanPrice.lean (README 8.3 names the file as context); names and binders differ.
- Merge order: the generated depends-on block makes this pull request wait for L1MetricsAndTheCutCone, InjectiveMetricSpacesAndTightSpans and HyperbolicGroups, which README line 838 names only as supplying nothing, while ArithmeticTensorPrices on main already cites this roadmap.
