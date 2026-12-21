<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7925786162 -->
Red team round 1 pass a (claude) of 19366ec

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources (the manuscript at Definitions 3.4, 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154 and the paragraph on hinge uniqueness, p. 179; the library's docstrings in T/Defs, ScoreAPI, VolAPI, FeeAPI, Compare, Mask, KernelAPI, Wire), none shared; largest share OAI26lib, 48 of 49 sections against 20 for OAI26RHE; contents compared with OAI26lib's modules: Layers 1, 2, 3–4, 5, 6, 7, 8, 9, 10, 11, 12, 13 ↔ WidthAPI, Defs, ScoreAPI, Generator with Compare, GetsAPI, VolAPI, FeeAPI, KernelAPI, FeatureAPI, MaskAPI, Wire/Radial, Wire, an order the needs force except for the places of Layers 9 and 12 (2.3 needs 1.3; 3.2 needs 2.3; 4.1 needs 3.3; 5.3 needs 3.3; 6.1 needs 5.2; 7.2 needs 6.2; 8.2 needs 7.1; 10.3 needs 4.1–4.5; 11.2 needs 9.1 and 11.1; 13.1 needs 11.7 and 12.1), and the numbering the filed text fixes; the manuscript puts masks and the Bose measure before scores and volumes.

**Research link:** The headline targets restate the tensor chapter of OpenAI (2026), OAI26RHE (Definition 3.4, Sections 3.10–3.11, Proposition 3.154) and its library OAI26lib, which use them toward that manuscript's arithmetic tensor product formula (Theorem 3.5). This rests on the manuscript and the library as read, not on refereed literature.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and fit tests for OAI26RHE and OAI26lib (openai/math, unrefereed; venue read from the manuscript's running head and the files' addresses). Field: mathematics (convex geometry, measure theory, tensor inequalities). The pull request's author is not the sources' author. Lowest rung: pinned Gaussian, sphere and intrinsic-volume declarations.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary says that adding the far point J·e raises W(S) by J + W(S)/2 + o(1); the increase is J − W(S)/2 + o(1)

   A reader who takes the first headline bullet of the Summary at its word gets a first intrinsic volume of J + 3·W(S)/2 for S ∪ {J·e}, which contradicts 1.2(c), the Lean statement `tendsto_firstIntrinsicVolume_insert_smul_sub` and the far-hub width that 7.5 and 13.1 use. The sentence (README line 6) reads: the first intrinsic volume W(S) is the Gaussian mean, and "adding J·e, for a unit e orthogonal to S, raises it by J + W(S)/2 + o(1)", where "it" is W(S). What 1.2(c) proves is W(S ∪ {J·e}) − J → W(S)/2, that is W(S ∪ {J·e}) = J + W(S)/2 + o(1), so the increase W(S ∪ {J·e}) − W(S) is J − W(S)/2 + o(1). The README's own Check of 1.2 is the witness: S = {(0, 0), (1, 0)}, e = (0, 1), W(S) = 1, and at J = 10 the hull is the right triangle of half-perimeter (1 + 10 + √101)/2 = 10.524938 (recomputed). The increase is 9.524938 = J − 1/2 + 0.0249, while the Summary's sentence gives J + 1/2 = 10.5. For S = {0} both readings agree (W(S) = 0), which is why the slip does not show there.

   Smallest repair: "adding J·e, for a unit e orthogonal to S, makes it J + W(S)/2 + o(1) as J → ∞" (or "raises it to"). On the witness this gives 10.5 + o(1) against the true 10.524938. No other sentence of the README or of `Suggested.lean` has the slip: 1.2(c), 1.4(b), the routes of 7.5 and 13.1 and both docstrings state the limit of W − J.

**Summary.** One finding (P2): a sentence of the Summary states the far-point limit of 1.2(c) with the wrong sign of the W(S)/2 term. Four small corrections and three format notes, none blocking. Everything else that was computed, opened in the sources or opened at the pins was found correct; the tables below give the values.

## C01 — The Conventions say the two-wire instance takes no arguments; 13.1 and the library say it takes six

In the Conventions, under "Sources and status" (README line 25), the two-wire instance is listed with the width, score, comparison, volume, fee and kernel instances as taking no arguments. The Locators line of 13.1 (line 1753) says the opposite, "The arguments of the instance are the instances of Layers 1, 4, 7 and 9–11", and that is what the library has: in OAI26lib HeckeWeil/Prism/Wire/Conclusion.lean the instance `wireAPI` stands under `variable [KernelAPI] [WidthRules] [SaleAPI] [Price.ScoreRules] [MaskAPI] [Law.VolRules]`. (The other items of the list are right: the instances of Scored.lean, Volume.lean, Comparison.lean, Width/Hub.lean, Volume/Partition.lean and Pupil/Kernel.lean are declared without instance arguments, and those of Sale/Proof.lean and Mask/Proof.lean take `[WidthRules] [Price.ScoreRules]` and `[WidthRules] [Price.ScoreRules] [SaleAPI] [KernelAPI]`.) Move the two-wire instance to the second bullet: "the feature, mask and two-wire instances take only the classes of the earlier layers".

## C02 — The Check "One tap mask" of 11.7 evaluates clause (5) at a bank that does not satisfy its hypothesis

The second statement of (5) asks each bank b_i to be below the intercept of r_i: every main intercept strictly less than it (11.2; OAI26lib HeckeWeil/Prism/Mask.lean, `Bank.Below`). The Check (README line 1640) takes b_i the tap mask of r_i, whose main intercept is the intercept of r_i itself, so the bank is not below it, and (5) says nothing there. The two values the Check compares are both right (the excess is ex(r_i, r_i) = 0, and the first statement at x = 1 gives ρ∘Π tap(X_i, r_i) = ρ∘1 = [0]), so nothing false is asserted; but a reader takes the Check as an instance of (5). Say so: "The bank of the tap mask of r_i is not below the intercept of r_i, so (5) does not apply; its right side would still be [0], the value the first statement gives." If an instance inside the hypothesis is wanted, the first Check of "Top pairs" (the pairs c = (0, 0) and (e, −1), value ln Z_0(1) ≈ 0.458675) is one.

## C03 — The later parts of the family are written as owners and as the place where non-emptiness "is proved"; they are filed targets only

Parts II–X are neither on main, nor open pull requests, nor packages on the board (the board's packages under this family's name are this one only). The README mostly says "planned parts", but three places speak of them as existing texts: the Conventions, "a class whose non-emptiness is proved there" (line 57); 9.1, "Their relation to B_0 belongs to ArithmeticTensorProductFormulaPartII" (line 1180); and the Scope section, "ArithmeticTensorProductFormulaPartII owns: …", "Parts III–X own: …", "It relates its forms … and cites 2.3 and 11.5" (lines 1834–1838). Write them as plans ("is planned for", "is to be proved in the planned parts"). The same holds for "PressureLawsAndTaggedPacketsPartII, PartIII and PartIV use …" in the Downstream consumers. No stated result changes.

## C04 — In the route of 4.4, the letter t is at once the second score of the joint clause and the weight in (0, 1]

The translation step (README line 610) reads "For t ∈ (0, 1], apply the joint clause with s = t to the view's own placement, with weight 1 − t, and to the constant placement at e/t, with weight t". In the joint clause just above, s and t are the two scores, so "s = t" is meant as "both scores equal to s", while the same t is the real weight. Rename the weight (θ, say): "For θ ∈ (0, 1], apply the joint clause, both scores equal to s, to the view's own placement with weight 1 − θ and to the constant placement at e/θ with weight θ"; the cost in the last step is then Σ_a θ‖a‖·ln|X/~_a|.

## N01 — `width` in `Suggested.lean` takes any σ-algebra on E

`width` carries `[MeasurableSpace E]` without `[BorelSpace E]` (it elaborates because `ProbabilityTheory.stdGaussian` is defined before Mathlib's `variable [BorelSpace E]`). The README's w is the Borel one, and the library's `width` fixes `borel E`. The only use, `IsPrice C width P` in 13.1, is at `Site`, where the instance is Borel, so no statement is affected; adding `[BorelSpace E]` makes the definition the README's object.

## N02 — 7.5 and 8.1 use the tagged sums and concatenations of 5.2 without listing it

The statements of 7.5(k) and 8.1(2) are about Σ_(s₀) g_i and ∥_(s₁) g_i, defined in 5.2; their `*Needs:*` lines reach 5.2 only through 7.1 and 5.4. Adding §5.2 to both lines (and to the Dependencies paragraphs) costs nothing and creates no cycle.

## N03 — 11.5 could carry the manuscript's locator

The determination of the measure off zero by its hinge integrals is stated in the manuscript, in the paragraph "One row and one tap" after Definition 3.57 (p. 179; OAI26RHE lines 9210–9215). 11.5 gives only the library locator.

## Adversarial pass

Declarations of `Suggested.lean` (59: 9 theorems, 50 definitions, structures and abbreviations), by section, with their context:

| declarations | section, context | compared with | result |
|---|---|---|---|
| `width`, `firstIntrinsicVolume` | Layer 1; own binders, E any real inner product space (`width`: finite-dimensional, `[MeasurableSpace E]`) | README 1.1, 1.2; SpectralPointsOfPlacedTensors `firstIntrinsicVolume` (same body) | agree; N01 |
| `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` | own binders: V a submodule, `[FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]`, S nonempty, S ⊆ V | S = {0, e}: √(2π)·(1/√(2π)) = 1 = ‖e‖; V = 0, S = {0}: 0 = 0; dimension 3: c₃·(1/4) = 1; constants c₁, c₂, c₃ = 2, π, 4 from both formulas | true on instances |
| `tendsto_firstIntrinsicVolume_insert_smul_sub` | own binders; e unit, ⟪e, s⟫ = 0 on S | S = {0}: J − J = 0 = W/2; triangle: 10.524938 − 10 → 1/2; the derivation max(J g, Y) = J g + (Y − J g)⁺ recomputed | true; R01 is the Summary's misstatement of it |
| `Tariff`, `Tariff.corr`, `Tariff.charge`, `Tariff.vecNorm`, `Tariff.opNorm` | Layer 2; `variable {K} [Field K] (C : Tariff K)`, all used | library `Tariff`, `c`, `charge`, `F`, `op`; empty X: ⨆ over one x of 0/0 = 0; cold tariff: ‖A‖_op = 1 for A ≠ 0 | agree |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice` | `variable {ι}`; nothing dropped | X = ∅ and ι = ∅ (layout, both laws vacuous); ι = ∅, X a point; u not containing the supports in `IsLocalMatrix` (factor all-ones, same matrices); `soft` at w = 0, at an empty family, at all entries −∞: −∞; library `Price` (six laws, same hypotheses) | agree |
| `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` | `variable {K} [Field K] {ι}`; `pad` does not use `[Field K]` (harmless) | ArithmeticTensorPrices' own Lean definitions on main, field by field | same statements |
| `groupAlong`, `l2OpNorm`, `IsArchLocalPrice` | same section; `groupAlong` does not use `[Field K]` (harmless) | the unit for ArithmeticTensorPrices §8.6, law by law; ℓ² size at (3, 4): soft_(λ/2)(λ log₂ 3, λ log₂ 4) = λ log₂ 5 | agree |
| `coordData`, `toBits` | `variable {K : Type} [Field K] {ι : Type}` | `coordData` is a layout (separates; glues by x s = f s s); a dimension 0 gives the empty index type, value −∞ on both sides | agree |
| `isPrice_iff_isLocalPrice` | hypotheses `C.arch = false`, `v x = C.abv x ^ C.scale` | each field of `IsLocalPrice` derived from `IsPrice` and back: λ ln r/ln 2 = log₂ r^λ; ‖A‖_op ≤ 1 for entries in O; soft_w(ln 2·F) = ln 2·(bit soft maximum); law (6) with X′ = ∅ and with a = b; clause 3 through the gluing bijection (permutation matrices, charge 0). Flag on, 𝔽₂: P/ln 2 = 1/2 ≠ 0, so the flag hypothesis is needed | true as typed |
| `isPrice_iff_isArchLocalPrice` | hypothesis `C.arch = true` | `Tariff.opNorm` = `l2OpNorm` when the flag is on; `move` against law (6) with X′ = Fin (T.dim none), also at dimension 0 and 1; width W(S) + λ/2 = W(u) + c_C | true as typed |
| `mapData`, `powData`, `IsBox`, `ClassTuple`, `denseData`, `expand`, `viewPrice`, `scoredPriceReal` | Layer 3; `variable {K : Type} [Field K] {ι X : Type}` | library `Box`, `vval`, `score`, `scoreReal`; Mathlib's `sSup` on `WithBot ℝ` is ⊥ on unbounded sets, so the real `sSup` of the real members is its real value in all three cases; X = ∅ with one site: 0 tuples, expansion 0 | agree |
| `Site`, `Plane`, `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow` | Layer 5; `[Fintype R]` on `volumePerRow` | library `hub`, `cloud`, `place`, `hubPrice`, `vol`; wire: (√(J² + r²‖a‖²) + c_C)·ln\|R\|, difference 0.0034656 at J = 100, r‖a‖ = 1, \|R\| = 2 | agree |
| `boseDensity`, `cappedBoseDensity`, `boseMeasure`, `occupationPartition` | Layer 9; no variables | library `fullBeta`, `beta`, `bose`, `partition`; β(1) = 0.3170836 by the closed form and by the series; β_2(0.01) = 0.0198937 against 15/(240π) = 0.0198944; q = 1: β_1 = 0 | agree |
| `integral_hinge_boseMeasure` | own binders, `0 < a ∨ (1 ≤ q ∧ 0 ≤ a)` | q = 0: projected density Σ n e^(−n\|t\|), hinge Σ e^(−na)/n = ln Z_0(a), 0.458675 at a = 1; q ≥ 1: ln((1 − e^(−qa))/(1 − e^(−a))) = ln Z_q(a), ln q at a = 0; q = 1: 0 = ln 1; u = 0: 0 = 0·ln(…) | true |
| `integral_boseMeasure_of_homogeneous` | own binders, q ≥ 1, f measurable, homogeneous, bounded on the sphere | 4/(2√(2/π)) = √(2π); f = x₁²/‖x‖: 0.9241962 on both sides; 4π∫ r³β_2 = 2.7725887 = 4 ln 2 (numerical quadrature) | true |
| `eq_boseMeasure_zero_of_integral_hinge_eq` | own binders, `[SFinite μ]`, μ {0} = 0 | hypotheses of the unit for InfinitelyDivisibleLawsAndTriangularArrays §3.8 for B_0: ∫₀^∞ ln Z_0 = 1.64493 = π²/6; μ + δ_0 has the same hinges | true given §3.8 |
| `boseDensity_bound` | own binders, 1 ≤ d, 0 ≤ p₁ | steps 1–6 of the route rederived; values 0.651011 (d = 1, p = 0), 0.022863, 0.739185, 9.278506 (d = 10³); grid maxima 8.6220 and 28.1004, and at d = 10^30 39.22 in double precision, where the factor e^ℓ is lost, about 39.1 with it; bound 189666.05; p = (−δ, 0): 3.98·10^10 at d = 10³, 68.29 at d = 1 | true on instances, route sound |
| `switchTags`, `switchData`, `switchScore`, `switchMatrix` | Layer 13; `[Fintype R]` | library `tags`, `sumView`, `concat` for wire_a and wire_b − s: tags {0} ∪ supp, supp(wire_a) = {a} exactly when \|R\| ≥ 2; a = b; a = 0 | agree |
| `exists_abs_volumePerRow_switch_sub_le` | all binders inside the statement; `IsPrice C width P` at `Site` | library `WireAPI.vol_sub_call` (same quantifiers, `dist a b`, `Finite R`); a = b = 0: both sides (−s)⁺, recomputed from 4.3(f) and 4.1(b); one row: error 0; ρ = 16e²·7! = 595853.5, C = 2383470.9 | agrees with the source; truth rests on the source (Not verifiable) |

README targets (49 sections), the instances beyond those above:

| target | instances and values | result |
|---|---|---|
| 1.3, 1.4 | triangle (0,0), (3,0), (0,4): 6 ≤ 7; {x, −x}: 2‖x‖; √(2π)·2√(2/π) = 4; S = ∅ in the ball bounds; r = 0 in the cloud law | true |
| 2.1 Checks | c_C·ln 2 = λ·ln √2 forces c_C = λ/2; cold tariff norm 1 | true |
| 2.2 | {00, 01, 10} separates and does not glue; X = {0, 1} on ℕ; empty layout; support ≤ log₂\|X\| | true |
| 2.3 Checks | entry size at W = 0 (all six laws); fails law (5) at W(u) > 0, q ≥ 2; cut price is a price at the cut width; neither is Euclidean on E ≠ 0 (one side of A has two points) | true |
| 2.4, 2.5 | as in the Lean rows; \|3\|₃·diag(1, 3): 1/3; (1, 1) over ℚ: norm 2 | true |
| 3.1–3.3 | boxes of {00, 01, 10}; x₁x₂ has second difference 1; entry-size scored price max(λ ln\|T_x\| + s(x)) = 3 and 0 | true |
| 4.1–4.5 | against `ScoreRules`, `ScoreAPI` field by field (hypotheses: separating view, scores, full tariff, flag off for the joint and translation clauses); ℓ² size, K = ℂ, T₁ = T₂ = e₁: sum bound λ ln 2 with equality; the width lemmas used in the library's Score and Core folders are `width_nonneg`, `width_singleton` and `width_pair` (the last in Score/Joint.lean only) | statements exact |
| 4.6 | a₁ = 1, a₂ = 2, a₃ = 3.098612, a₁₀/10 = 1.180666, a₁₀₀₀/1000 = 1.309702, ln(1 + e) = 1.313262; T = 0 | true |
| 5.1–5.4 | against `Gen`, `tags`, `sum`, `concat`, `Law`, `Tiles`, `Tiled`, `tariffUnit`, `Good`; unit at s₀ = {(1,0)}: 1 + 3c_C; tiled by 1 iff constant score | agree |
| 6.1, 6.2 | against `test`, `Gets`, `Step`, `GetsRules` (22 rules); k = 0 and I = ∅ | agree |
| 7.1–7.3, 7.5 | against `VolRules`, `VolAPI` (26 rules); two one-row wires: correction \|r\|‖a‖ ln 2 both ways; diag(1, 3) at the 3-adic tariff: −ln 3; (j) at the wire, both flags: 0 ≤ 0 | agree |
| 7.4 | 1.0050000 and 1.0005000 at w = 100, 1000; v = 1.581977, w ln v = 0.458675, ten terms 0.458630; I = ∅ | true |
| 8.1, 8.2 | against `FeeAPI` (6 rules); J = 0: 1 ≤ 0 false, J = 1: equality; one class reduces to 7.1(a) | agree |
| 9.1–9.5 | against `KernelAPI` (29 fields); expansion β = 1/(πr⁴) − 1/(240π) + O(r²) rederived; lens mass 1/τ², v_0(1) = 0.920674; asinh(M) − M/√(1 + M²) = 0.174267, 4.298392; flux scaling s⁴·s⁻³ = s; splitting identities | agree |
| 10.1–10.4 | against `SaleRules`, `MatchFeatures`, `Routes`, `ghz_Fin`, `ghz_hasSum`, `mass_mux`; tag ∅ against tag u: 1 ≠ 2 | agree |
| 11.1–11.7 | against `Mask`, `Bank`, `Mute`, `Read`, `roots`, `excess`, `MaskRules` (18 rules); π²/3 two ways | agree; C02 |
| 12.1, 13.1 | as in the Lean rows; ∫_(p₁>0)(1 + ‖p‖)⁻⁴ dp = 3π·B(3, 1) = π | true |
| units for the suppliers | §8.6: non-example λ/2 ≠ 0, contraction norm √2 over ℝ and 1 over 𝔽₂; §8.7: 1.003466, 1.000347, log₂(2 − 2⁻⁹) = 0.998591; §3.4: δ₁ + δ₋₁ and δ₂ + δ₋₂; §3.8: steps (1)–(5) rederived, e⁻¹ − E₁(1) = 0.148496 | true |

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | yes (main) | yes | `gaussianWidth` of a set in ℝⁿ |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes (open head) | yes | W through `TauCeti.intrinsicVolume 1`, and W = c_d·∫ h_S dσ in every subspace of dimension d ≥ 1 containing S |
| 1.2 | StandardDistributions §§10.4 and 12.1 | yes (main) | yes | chi mean √2·Γ((k + 1)/2)/Γ(k/2); direction and norm of the Gaussian independent |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | monotone, pairs, triangles, homogeneity, affine isometric embeddings |
| 1.4 | StandardDistributions §10.4 | yes | yes | chi mean in dimension 3 |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors and their grouped tensors |
| 2.3 | ArithmeticTensorPrices §§8.1 and 8.4 | yes (main) | yes | soft maxima in bits; width functions, cut prices |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 and 9.2 | yes | yes | flexible, local, geometric prices; 9.2(c) moving a leg |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | yes (open head) | yes | (a), translation invariance when W({a, b}) = ‖a − b‖ |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | |
| 2.5 | ArithmeticTensorPrices §§8.1 and 8.4 | yes | yes | |
| 2.5 | ArithmeticTensorPrices Layer 8 (archimedean local prices) | the unit of this package, id 8.6 | yes | Layer 8 on main ends at 8.5; no id 8.6 or 8.7 is mentioned there |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes | yes | grouping along a map, padding |
| 8.6 | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes (open head) | yes | the unit for ArithmeticTensorPrices: §1.1 gives grouping along a map and padding to a larger finite set of sites; §1.3 gives placed tensors, their grouped tensors and their products; ArithmeticTensorPrices on main already names this roadmap |
| 4.1 | ArithmeticTensorPrices §9.1 | yes | yes | value at one site |
| 4.3 | ArithmeticTensorPrices §§8.4 and 9.2 | yes | yes | direct-sum law; (a) sum bound, (b) labels |
| 4.3 | LargeDeviations §6.1 | yes (main) | yes | method of types, size of a type class |
| 4.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) |
| 4.4 | ArithmeticTensorPricesPartII §§1.1 and 1.2 | yes | yes | joint convexity (and its form on a normed space), translation |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | yes (main) | yes | superadditive form; the route also uses Mathlib's bounded form, whose hypothesis holds |
| 7.4 | ArithmeticTensorPrices §8.1 | yes | yes | |
| 7.4 | ArithmeticTensorPrices Layer 8 (soft maxima at large width and countable families) | the unit of this package, id 8.7 | yes | |
| 7.4, 7.5 | OnlineConvexOptimization §3.2 | yes (main) | yes | the minimiser statement at η = 0 gives −Σ p ln p ≤ ln\|I\| |
| 9.1 | StandardDistributions §1.3 | yes | yes | geometric law, mean and variance |
| 9.2 | MeanWidthAndCauchyFormulas Layer 3 (integrals of positively homogeneous functions) | the unit of this package, id 3.4 | yes | Layer 3 on main ends at 3.3 |
| 9.2 | StandardDistributions §12.1 | yes | yes | uniform law on the sphere |
| 9.5 | StandardDistributions §§1.3 and 10.4 | yes | yes | |
| 11.5 | InfinitelyDivisibleLawsAndTriangularArrays Layer 3 (determination by hinge integrals) | the unit of this package, id 3.8 | yes | Layer 3 on main ends at 3.7 |
| 9.4 (route only) | RadonTransform §6.1 | yes (open pull request of another author that adds the roadmap) | yes, n = 3: 2π·∫ r f₀(r) dr | not on a `*Needs:*` line; the route derives the case from Mathlib |
| 12.1 (remark only) | AsymptoticExpansions §§5.2 and 5.9 | yes (main) | yes | endpoint in one variable; interior minimum in several |

The four units are placed at the end of their layers (after 8.5, 3.3 and 3.7, before Examples), carry the next free ids, state no gap, carry no record line and cite sources only by locators the READMEs give. `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` (Tau Ceti, Probability/Distributions/Uniform/Sphere/Rotation.lean), `MeasureTheory.Measure.ext_of_charFun` (complete, second-countable, finite measures) and `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` exist at the pins with hypotheses that cover the routes.

## Dependency and section checks

```
depcheck: 69 roadmaps, 253 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The roadmap is at position 517 of the merge order, after SpectralPointsOfPlacedTensors (514), ArithmeticTensorPrices (515) and ArithmeticTensorPricesPartII (516); its other suppliers are on main.

## Headline theorems and padding

Headlines of the Summary: the Gaussian formula and the far point (1.2(c)); the nonarchimedean dictionary (2.4(d)); the hinge integrals, the homogeneous integrals and the determination of B_0 (9.5(f), 9.5(h), 11.5(6)); the two-wire estimate (13.1) with the density bound (12.1). All are stated in `Suggested.lean`, together with the archimedean dictionary 2.5(e); none is forced through a stand-in. No declaration is padding: none of the nine theorems follows from one library lemma or one tactic, and each of the fifty definitions occurs in the statement of a theorem of the file. No `set_option`, no `lemma`, no sorry'd data, no `#` command. Every Lean name is in the README and every backticked name of the roadmap's own is declared.

## Filed text

| filed section (board issue 40657) | where | outcome |
|---|---|---|
| Scope, statuses, notation | Summary, Conventions, Scope and ownership | reworded; "nine parts" is ten, by the board's filed parts; statuses T1 and T2 as filed |
| §1 | 1.1–1.4 | same; the bounds with 4 added beside those with 10; the addition to SpectralPointsOfPlacedTensors §8.1 is 1.2(c), stated here because that roadmap is an open pull request |
| §2 | 2.1–2.5 | reworded: stated on any set of sites at any width function, the filed Euclidean prices being the case S = E, W = w; the filed addition to ArithmeticTensorPrices "§8.4" is the unit 8.6 |
| §3 | 3.1–3.3 | same |
| §4 | 4.1–4.5, and 4.6 added | same |
| §5 | 5.1–5.4 | same |
| §6 | 6.1, 6.2 | corrected: F01 of the second repair round (the premise g ← h (c) of the shift and product rules), checked against `GetsRules.shift` and `GetsRules.prod`, which take it |
| §7 | 7.1–7.5 | same (R = ∅ split off in (a) and (j): both sides 0); the filed addition to ArithmeticTensorPrices "§8.1" is the unit 8.7 |
| §8 | 8.1, 8.2 | same |
| §9 | 9.1–9.5 | same; (h) stated for Borel functions with the filed PL case said to follow; the filed addition to MeanWidthAndCauchyFormulas "§3.1" is the unit 3.4; RadonTransform §6.1 cited in the route of 9.4; the paragraph "Other copies" is the forward remark of 9.1, the filed Scope giving its subject to Part II |
| §10 | 10.1–10.4 | same |
| §11 | 11.1–11.7 | same; the determination by hinge integrals, named in the filed route, is the target 11.5 |
| §12 | 12.1 | same |
| §13 | 13.1 | same |
| Why it matters | Summary | the three end goals, under the names the board gives those texts now |

## Beyond the filed text

Prices on any set of sites at any width function; 1.2 as a section of its own; the bounds with 4 in 1.4; the three-clause form of 2.4(d) and 2.5(e); 4.6(m); 9.2(i) and 11.5(6) as cases of the units; the Borel form of 9.5(h); the Checks; the units 8.6, 8.7, 3.4 and 3.8; the Lean file.

## Verified sound

- Declarations read: 59 of 59, each against its README statement and its elaborated type. Three definitions (`pad`, `groupAlong`, `toBits`) do not use the section's `[Field K]`; none needs it.
- README targets read: 49 sections of 49, and the 4 units for the suppliers with their 2 Lean declarations.
- Locators verified: 18 of the manuscript (Definition 3.4 and Theorem 3.5, p. 114; Theorem 3.27, p. 125; Definitions 3.55 and 3.56, p. 177; 3.57, p. 178; 3.60, p. 181; 3.61 and "Mask comparison", p. 182; Section 3.10, p. 301; Definition 3.149 and Lemma 3.150, p. 302; Definition 3.151, Lemma 3.152 and (3.26), p. 304; Section 3.11, Definition 3.153 and Proposition 3.154, p. 305), each with the printed page read from the running head. 18 files of the library read at commit 25d68c0: T/Defs, WidthAPI, Generator, Compare, Sum, ScoreAPI, GetsAPI, VolAPI, FeeAPI; Prism/Therm, KernelAPI, FeatureAPI, Mask, MaskAPI, Ghz, Sale/Mux, Wire, Wire/Conclusion; and the instance heads of Scored, Volume, Comparison, Width/Hub, Volume/Partition, Pupil/Kernel, Sale/Proof and Mask/Proof. Every rule of Layers 1, 4, 6, 7, 8, 9, 10, 11 and 13 was compared with its field.
- Checks tested: all 108 bullets under **Checks.** in the README and the 13 in the units were read against the statements of their sections, and every numerical value in them was recomputed (table above). None false, none vacuous; C02 is the one that steps outside a hypothesis.
- Sibling citations checked: 30 rows (table above). Pinned names: 28 of Mathlib and 11 of Tau Ceti opened at the pins (`isLUB_hasSum` is the additive form of `isLUB_hasProd`; `Setoid.ker` and `Setoid.comap` are in Order/Setoid/Basic.lean; `Subadditive.tendsto_lim` asks u n/n bounded below, as the route of 4.6 supplies).
- Ownership: searched by object with the roadmaps search over main and the open pull requests at their heads, and in the board's packages: none states the Gaussian width with the factor √(2π), tariffs, scored prices, the volume per row, the Bose measure or the two-wire estimate, and the Gaussian formula of the first intrinsic volume is a target nowhere else (the Conventions of ArithmeticTensorPricesPartII mention its case in the plane as a remark). No declaration shares a fully qualified name with another roadmap's file (the restated ones live in this roadmap's namespace).
- Policy: the pull request changes only the package folder; no pull-request number, process word, machine path or `line N` in the README, the Lean file or the units.
- Filed text: 13 sections compared; departures: none.

Source independence: 16 passages compared with 2 sources (the manuscript at Definitions 3.4, 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154 and the paragraph on hinge uniqueness, p. 179; the library's docstrings in T/Defs, ScoreAPI, VolAPI, FeeAPI, Compare, Mask, KernelAPI, Wire), none shared; largest share OAI26lib, 48 of 49 sections against 20 for OAI26RHE; contents compared with OAI26lib's modules: Layers 1, 2, 3–4, 5, 6, 7, 8, 9, 10, 11, 12, 13 ↔ WidthAPI, Defs, ScoreAPI, Generator with Compare, GetsAPI, VolAPI, FeeAPI, KernelAPI, FeatureAPI, MaskAPI, Wire/Radial, Wire, an order the needs force except for the places of Layers 9 and 12 (2.3 needs 1.3; 3.2 needs 2.3; 4.1 needs 3.3; 5.3 needs 3.3; 6.1 needs 5.2; 7.2 needs 6.2; 8.2 needs 7.1; 10.3 needs 4.1–4.5; 11.2 needs 9.1 and 11.1; 13.1 needs 11.7 and 12.1), and the numbering the filed text fixes; the manuscript puts masks and the Bose measure before scores and volumes.

Research link: The headline targets restate the tensor chapter of OpenAI (2026), OAI26RHE (Definition 3.4, Sections 3.10–3.11, Proposition 3.154) and its library OAI26lib, which use them toward that manuscript's arithmetic tensor product formula (Theorem 3.5). This rests on the manuscript and the library as read, not on refereed literature.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and fit tests for OAI26RHE and OAI26lib (openai/math, unrefereed; venue read from the manuscript's running head and the files' addresses). Field: mathematics (convex geometry, measure theory, tensor inequalities). The pull request's author is not the sources' author. Lowest rung: pinned Gaussian, sphere and intrinsic-volume declarations.

## Not verifiable

- The truth of the T2 statements of Layers 4–11 and 13 beyond agreement with the library's classes and the instances computed above: the library was read as text and not built, and its proofs are not refereed. The README says so.
- Whether a price on Site at the Gaussian width exists at any tariff. The README says that none is constructed here; if the class were empty, the statements of Layers 4–13 would hold vacuously. No contradiction among the six laws at the Gaussian width was found, and none was looked for beyond the Checks.
- The claim before 4.1 that the library's routes use the width in three ways only was checked by the names of the width lemmas that the files of the library's Score and Core folders cite (`width_nonneg`, `width_singleton`, `width_pair`; `width_isometry` occurs in Core/Shift.lean for pull-backs that no file of Score uses), not by reading every proof.

## Source issues

- none

## For the human reviewers

- Licence: nine theorems and the definitions of `Suggested.lean` restate, under other names, declarations of github.com/openai/math, folder lean/OAI/NumberTheory (for example `WireAPI.vol_sub_call`, `KernelAPI.bose_hinge`, `Price`); the filed text reports Apache-2.0 with an unfilled copyright line.
- Arrangement: the thirteen layers correspond one to one, in order, to interface files of that library (pairs in the `Source independence:` line); the order is forced by the needs except for Layers 9 and 12, and the numbering is the filed text's.
- Three headline statements are the roadmap's own and not statements of the library: the dictionaries 2.4(d) and 2.5(e), and the Gaussian formula 1.2(c), a classical fact for which the README cites no refereed source.
- The unit for InfinitelyDivisibleLawsAndTriangularArrays §3.8 is stated on separable Hilbert spaces in a roadmap whose other sections are on the real line; whether it belongs in that layer is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "19366ec7af389a1c894474f2a5ce43475b724a42", "job": "RT-ArithmeticTensorProductFormula~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
