<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7928338248 -->
Red team round 2 pass a (claude) of acab89b

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (OAI26RHE at Definition 3.4, the opening of Section 3.10, Definitions 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154, the paragraph "One row and one tap" on p. 179 and the paragraph "Mask comparison" on p. 182; OAI26lib at HeckeWeil/Prism/Wire.lean, Wire/Conclusion.lean and three fields of HeckeWeil/T/VolAPI.lean), none shared; largest share OAI26lib, 49 of 49 locator lines, against 19 for OAI26RHE; contents compared with OAI26lib's module layout: Layers 1, 4, 6, 7, 8, 9, 10, 11, 13 have the scope of its interface classes WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, FeatureAPI, MaskAPI, WireAPI; the library has no order of these files beyond its imports, the README's order is the one its needs lines force (2.3 needs 1.3; 3.2 needs 2.3; 4.1 needs 3.3; 5.3 needs 3.3; 6.1 needs 5.2; 7.2 needs 6.2; 8.2 needs 7.1; 10.3 needs 4.1–4.5; 11.2 needs 9.1 and 11.1; 13.1 needs 11.7 and 12.1) except for the places of Layers 9 and 12, and the filed text fixes the thirteen sections; the manuscript puts masks and the Bose measure (pp. 177–182) before scores and volumes (pp. 301–305): independent of it.

**Research link:** The headline targets restate the tensor chapter of OpenAI (2026), OAI26RHE (Definition 3.4, Sections 3.10–3.11, Proposition 3.154) and its library OAI26lib, which use them toward that manuscript's arithmetic tensor product formula (Theorem 3.5). This rests on the manuscript and the library as read, not on refereed literature.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and fit tests for OAI26RHE and OAI26lib (openai/math, unrefereed; venue read from the manuscript's running head and the files' addresses). Field: mathematics (convex geometry, measure theory, tensor inequalities). The pull request's author is not the sources' author. Lowest rung: pinned Gaussian, sphere and intrinsic-volume declarations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. Every remark of round 1 (one finding, ten small corrections, five format notes over the two passes) is repaired at this head, one by the alternative the remark offered and one left for the port as its own text asks; no repair introduced an error. The full pass was run again: every line of `packages/ArithmeticTensorProductFormula/README.md` and of `packages/ArithmeticTensorProductFormula/Suggested.lean` was read, the three units for the suppliers were read, every cross-roadmap citation was resolved again against main or the open head, every library name was opened at the pins, and the numerical values were recomputed. No new finding (no S-numbered remark).

Source independence: 13 passages compared with 2 sources (OAI26RHE at Definition 3.4, the opening of Section 3.10, Definitions 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154, the paragraph "One row and one tap" on p. 179 and the paragraph "Mask comparison" on p. 182; OAI26lib at HeckeWeil/Prism/Wire.lean, Wire/Conclusion.lean and three fields of HeckeWeil/T/VolAPI.lean), none shared; largest share OAI26lib, 49 of 49 locator lines, against 19 for OAI26RHE; contents compared with OAI26lib's module layout: Layers 1, 4, 6, 7, 8, 9, 10, 11, 13 have the scope of its interface classes WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, FeatureAPI, MaskAPI, WireAPI; the library has no order of these files beyond its imports, the README's order is the one its needs lines force (2.3 needs 1.3; 3.2 needs 2.3; 4.1 needs 3.3; 5.3 needs 3.3; 6.1 needs 5.2; 7.2 needs 6.2; 8.2 needs 7.1; 10.3 needs 4.1–4.5; 11.2 needs 9.1 and 11.1; 13.1 needs 11.7 and 12.1) except for the places of Layers 9 and 12, and the filed text fixes the thirteen sections; the manuscript puts masks and the Bose measure (pp. 177–182) before scores and volumes (pp. 301–305): independent of it.

Research link: The headline targets restate the tensor chapter of OpenAI (2026), OAI26RHE (Definition 3.4, Sections 3.10–3.11, Proposition 3.154) and its library OAI26lib, which use them toward that manuscript's arithmetic tensor product formula (Theorem 3.5). This rests on the manuscript and the library as read, not on refereed literature.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and fit tests for OAI26RHE and OAI26lib (openai/math, unrefereed; venue read from the manuscript's running head and the files' addresses). Field: mathematics (convex geometry, measure theory, tensor inequalities). The pull request's author is not the sources' author. Lowest rung: pinned Gaussian, sphere and intrinsic-volume declarations.

## Round 1, remark by remark

"a" and "b" are the two passes of round 1.

| remark of round 1 | status | the repaired passage at this head |
|---|---|---|
| a/F01 and b/F01 (P2): the Summary gave the increase at the far point as J + W(S)/2 | repaired | Summary, first headline (README line 6): "for a unit e orthogonal to S, the first intrinsic volume of S ∪ {J·e} is J + W(S)/2 + o(1) as J → ∞". On S = {(0,0),(1,0)}, e = (0,1), J = 10: (1 + 10 + √101)/2 = 10.524938 against 10.5, the difference (√(1 + J²) − J)/2 → 0. It agrees with 1.2(c), 1.4(b), the route of 7.5 and the docstring of `tendsto_firstIntrinsicVolume_insert_smul_sub` |
| a/C01: the two-wire instance listed as taking no arguments | repaired | Conventions (lines 25–26): "the feature, mask and two-wire instances take only the classes of earlier layers: the width, score, feature and kernel classes, and for the two-wire instance also the mask and volume classes". Opened again: OAI26lib HeckeWeil/Prism/Wire/Conclusion.lean has `wireAPI` under the six classes KernelAPI, WidthRules, SaleAPI, ScoreRules, MaskAPI, VolRules, which is also what the Locators line of 13.1 says |
| a/C02: the Check "One tap mask" of 11.7 outside the hypothesis of (5) | repaired | line 1665: "This bank is not below the intercept of r_i, since its main intercept is that intercept, so the second statement does not apply; its right side would still be [0]" |
| a/C03 and b/C05: later parts written as existing owners | repaired | "are planned to state" (Summary), "is to be proved there" (Conventions, line 57), "is planned for ArithmeticTensorProductFormulaPartII" (9.1), "is planned to own", "are planned to own", "are planned to be stated there" (Scope), "The planned PressureLawsAndTaggedPacketsPartII, PartIII and PartIV are to use" (Downstream consumers) |
| a/C04: the letter t used twice in the route of 4.4 | repaired | line 611: "For θ ∈ (0, 1], apply the joint clause, with both scores equal to s, to the placement f with weight 1 − θ and to the constant placement at e/θ with weight θ" |
| b/C01: "Implications" too broad | repaired | Conventions (lines 53 and 58) list exactly the statements about prices on Site at w, those at every (S, W), and those that mention no price; the Scope's "Status of the statements" refers to that list. Each listed section was checked against its standing hypothesis |
| b/C02: end-goal names | repaired | Summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, the names of the filed text; all three are folders of open roadmap pull requests |
| b/C03: translation clause ill-typed for a view on S′ ≠ E′ | repaired | 4.4(h): "P((f + e)_*V, s; T) = P(f_*V, s; T) for every e ∈ E′, where f + e is c ↦ f(c) + e. For a separating view V on E′ itself and f the identity, this reads P((· + e)_*V, s; T) = P(V, s; T)". The filed form stays as the stated case. The route was rechecked: f_*V separates when V does, the atom value max(s(x) + λ·ln\|T_x\|) is at most P(f_*V, s; T) by single entries and boxes, and the relocation cost Σ_a θ‖f(a)‖·ln\|X/~_a\| tends to 0 |
| b/C04: 13.1 uses 10.3 without listing it | repaired | Needs and Dependencies of 13.1 list §10.3; 10.3 needs 4.1–4.5 and 10.2, so no cycle (the section check reports none) |
| b/C06: the hinge determination as a unit of a roadmap on the line | repaired by the offered alternative | stated here as 11.5(7) on every separable real Hilbert space, with its route, four Checks and the Lean theorem `measure_eq_of_integral_hinge_eq`; the unit files are gone and the record in `additions.json` names this roadmap and 11.5. InfinitelyDivisibleLawsAndTriangularArrays on main lists multivariate laws as outside its scope, so the reason given in 11.5 holds. The new text was reviewed in full below |
| a/N01: `width` without `[BorelSpace E]` | repaired | `width … [MeasurableSpace E] [BorelSpace E] (S : Finset E)` |
| a/N02: 5.2 missing from the needs of 7.5 and 8.1 | repaired | both Needs lines and both Dependencies paragraphs list 5.2 |
| a/N03: 11.5 without the manuscript's locator | repaired | Locators of 11.5: "the paragraph "One row and one tap" after Definition 3.57 (p. 179)"; read at OAI26RHE lines 9193–9215, the running head reads 179 |
| b/N02: "the tap of 11.2" inside 11.2 | repaired | "This is the tap defined above" |
| b/N01: needs lines of the form "ArithmeticTensorPrices Layer 8 (its section on …)" | not changed, as the remark itself asks for the port | the layer form stands in the Needs of 2.5, 7.4 and 9.2 while the units are not on main; prose cites §8.6, §8.7 and §3.4, the ids the units carry, which are free on main |

No repair introduced an error. The one trace a repair left is C01 below.

## C01 — The paragraph "Lean statements" of the Scope does not list 11.5(7), which the Lean file now states

A reader who checks the Lean file against that paragraph (README line 1876) finds one theorem more than it lists: the paragraph names "the headline theorems 1.2(c), 2.4(d) (its first three clauses), 2.5(e), 9.5(f) and (h), 11.5(6), 12.1 and 13.1", while `Suggested.lean` also states `measure_eq_of_integral_hinge_eq`, which section 11.5 and the module docstring both give as 11.5(7). The sentence describes the file before the last repair. Write "11.5(6) and (7)". No statement is affected.

## N01 — Three bare section signs mean ArithmeticTensorPrices where this roadmap has a section of the same number

In the (⇐) step of the route of 2.4 (line 331), "Law (5) is §8.4's law read back. Law (6) is §9.2(c)" cites ArithmeticTensorPrices, named two lines above; this roadmap has its own 9.2, whose only clause is (i). Likewise "its §8.6" in 2.5 (line 374) and in the Scope (line 1876). Writing the roadmap's name each time ("ArithmeticTensorPrices §9.2(c)") removes the doubt. None of these stands on a needs line.

## N02 — "Each layer keeps one series of clause labels" does not describe Layers 10 and 11

The Conventions (line 69) say each layer has one series, letters or numbers. Layer 10 labels its definitions (a), (b) and its statements (1)–(4); Layer 11 has (a)–(d), then (1)–(7). Every label is still unique within its layer, so "each layer's clause labels are unique within the layer" would be exact.

## N03 — The References entry for OAI26RHE omits two places the sections cite

The list of printed numbers under [OAI26RHE] has neither the paragraph "One row and one tap" (p. 179), cited in 11.5, nor the paragraph "Mask comparison" (p. 182), cited in 11.6; `sources.toml` has both.

## Adversarial pass

Declarations of `Suggested.lean` (60: 11 theorems, 49 definitions, structures and abbreviations), with their context:

| declarations | section, context | instances and values | result |
|---|---|---|---|
| `width`, `firstIntrinsicVolume` | Layer 1; own binders | S = {0, e}: √(2π)·0.398942 = 1; S = {0}: span of dimension 0, `TauCeti.intrinsicVolume 1` is 0 there since 1 > 0 (read at the pin); body equal to the definition at the open head of SpectralPointsOfPlacedTensors, in another namespace | agree with 1.1, 1.2 |
| `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` | own binders, V a submodule with `[FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]` | c₁, c₂, c₃ = 2, π, 4 from √(2π)·(0.797885, 1.253314, 1.595769) and from d·κ_d/κ_(d−1); V = 0 gives 0 = 0 | true on instances |
| `tendsto_firstIntrinsicVolume_insert_smul_sub` | own binders, S nonempty | S = {0}: J − J = 0; triangle: 10.524938 − 10, limit 1/2; the bound \|(Y − J g)⁺ − J(−g)⁺\| ≤ \|Y\| and the limits Y, 0 on the two half-spaces rederived | true |
| `Tariff`, `corr`, `charge`, `vecNorm`, `opNorm` | `variable {K} [Field K] (C : Tariff K)` | X = ∅: supremum over the empty family is 0; x = 0: 0/0 = 0; cold tariff: every ratio is 0 or 1 | agree with 2.1 |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice` | `variable {ι}` | a factor family on any finite u gives the same matrices as one on u ⊇ supports (pad with the factor 1); `soft` at I = ∅: −∞ in both branches; law (5) with I = ∅: −∞ = −∞; law (6) with X′ = ∅: ln 0 read as 0, both sides −∞ | agree with 2.2, 2.3 |
| `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` | `variable {K} [Field K] {ι}` (`pad` does not need the field) | against ArithmeticTensorPrices §§8.1–8.4 on main, law by law | same statements |
| `groupAlong`, `l2OpNorm`, `IsArchLocalPrice` | same section | against the unit for ArithmeticTensorPrices §8.6; `move` at T.dim none = 0: both sides −∞ | agree |
| `coordData`, `toBits`, `isPrice_iff_isLocalPrice` | `variable {K : Type} [Field K] {ι : Type}` | λ·ln r/ln 2 = log₂ r^λ; soft_w(ln 2·F)/ln 2 = bit soft maximum; S = ∅ and a dimension 0; the price built from F does not depend on the numbering; 𝔽₂ with the flag on gives ½ ≠ 0 at e₁ + e₂ | true as typed |
| `isPrice_iff_isArchLocalPrice` | hypothesis `C.arch = true`, no fullness | `Tariff.opNorm` equals `l2OpNorm` when the flag is on; law (6) against `move` through the bijection X′ × X ≅ grouped indices; width W(u) + λ/2 on both sides | true as typed |
| `mapData`, `powData`, `IsBox`, `ClassTuple`, `denseData`, `expand`, `viewPrice`, `scoredPriceReal` | Layer 3 | `denseData` separates and glues; Mathlib's supremum in `WithBot ℝ` is ⊥ on a set that is unbounded or has no real member (instance read at the pin), so the real supremum of the real members is its real value in all three cases | agree with 3.1–3.3 |
| `Site`, `Plane`, `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow` | Layer 5 | wire: (√(J² + r²‖a‖²) + c_C)·ln\|R\|, difference 0.0034656 at J = 100, r‖a‖ = 1, \|R\| = 2 | agree with 5.3 |
| `boseDensity`, `cappedBoseDensity`, `boseMeasure`, `occupationPartition` | Layer 9 | β(1) = 0.3170836 by the closed form and by the series; β(2) = 0.0189139; β_2(0.01) = 0.0198937 against 15/(240π) = 0.0198944; expansion 1/(πr⁴) − 1/(240π) rederived from t³cosh t/sinh³ t = 1 − t⁴/15 + … | agree with 9.1 |
| `integral_hinge_boseMeasure` | hypothesis `0 < a ∨ (1 ≤ q ∧ 0 ≤ a)` | q = 0, a = 1: 0.458675; q ≥ 1: ln(Z_0(a)/Z_0(qa)) = ln Z_q(a) from 9.3(b), (c); q = 1: 0 = ln 1; u = 0: a/0 read as 0, both sides 0, also at q = 0 where the diverging `tsum` is 0 | true |
| `integral_boseMeasure_of_homogeneous` | q ≥ 1 | 4·ln 2 = 2.772589; f = x₁²/‖x‖: 0.924196 on both sides (0.531923·√(2π)·ln 2) | true |
| `eq_boseMeasure_zero_of_integral_hinge_eq`, `measure_eq_of_integral_hinge_eq` | own binders; `[CompleteSpace H] [SecondCountableTopology H] [MeasurableSpace H] [BorelSpace H]`, both measures s-finite with no mass at 0, both integrabilities, the common integral, `IntegrableOn … (Set.Ioi 0)` | H = 0: both measures 0; ν = e^(−k)k⁻¹dk: E₁(1) = 0.219384, f(1, 1) = 0.148496, ∫ f = 1/2; ν = k^(−5/2)dk on (1, ∞): 4/3 and ∞; ∞·δ_k fails integrability of the hinge at x = k; μ + δ_0 has the same hinges; B_0: π²/6 = 1.644934; steps 1–5 rederived (the second difference leaves e^(i⟨y,k⟩)(1 − cos⟨z,k⟩); `ext_of_charFun` at the pin asks finite measures on a complete second-countable Borel inner product space) | true; README 11.5(6), (7) clause by clause |
| `boseDensity_bound` | 1 ≤ d, 0 ≤ p₁ | 0.651011 (d = 1, p = 0); 0.022863, 0.739185, 9.278506 (d = 10³); grid maxima 8.6220, 28.1004, 39.1008; bound 189666.05; p = (−δ, 0): 3.98·10^10 at d = 10³, 68.29 at d = 1; steps 1–6 rederived (2δ(U − u) = u² − p₁², τ(1/4) = 80/27, (1 + 4ν)(1 + 8ν) ≤ 1 + 20ν) | true on instances, route sound |
| `switchTags`, `switchData`, `switchScore`, `switchMatrix`, `exists_abs_volumePerRow_switch_sub_le` | Layer 13; all binders in the statement | against `WireAPI.vol_sub_call` (same quantifiers; the concatenation within ∅ of wire_a and wire_b shifted by −s); a = b = 0: both sides (−s)⁺; one row: error 0; ρ = 595853.48, C = 2383470.95; ∫_(p₁>0)(1 + ‖p‖)⁻⁴ = 3π·B(3, 1) = π | agrees with the source; truth rests on the source (Not verifiable) |

README targets (49 sections), the instances beyond those above:

| target | instances and values | result |
|---|---|---|
| 1.3, 1.4 | triangle (0,0), (3,0), (0,4): 6 ≤ 7; {x, −x}: 2‖x‖; r = 0 and S = ∅ in the cloud law and the ball bounds; 4R from √(2π)·2√(2/π) | true |
| 2.1 Checks | c_C·ln 2 = λ·ln √2 gives c_C = λ/2; cold tariff norm 1 | true |
| 2.2 | {00, 01, 10}; X = {0, 1} on ℕ; S = ∅ forces \|X\| ≤ 1; support ≤ log₂\|X\| | true |
| 2.3 Checks | entry size at W = 0, all six laws; diagonal on q letters refutes it at W(u) > 0; cut price; neither is Euclidean on E ≠ 0 | true |
| 2.4, 2.5 Checks | \|3\|₃·diag(1, 3): 1/3; (1, 1) over ℚ: 2; 𝔽₂ with the flag on: law (5) at width 1/2 gives ln √(Σ n_i); ℓ² size at (3, 4): λ·ln 5 | true |
| 3.1–3.3 | boxes of {00, 01, 10}; second difference of x₁x₂ is 1; entry-size scored price 3 and 0 | true |
| 4.1–4.5 | statements against the filed text clause by clause; sum bound follows from the route's width W(u) + c_C + \|u\|c_C because soft_w grows in w by at most ln m per unit; ℓ² size at T₁ = T₂ = e₁: λ·ln 2 with equality; (l) at a = 0: 0 = 0 | statements exact |
| 4.6 | copies on {1, 2} at the cut price: a₁ = 1, a₂ = 2, a₃ = 3.098612, a₁₀/10 = 1.180666, a₁₀₀₀/1000 = 1.309702, ln(1 + e) = 1.313262 | true |
| 5.1–5.4, 6.1, 6.2 | unit at s₀ = {(1,0)}: 1 + 3c_C; tiled by 1 iff constant score, also for X = ∅; test at A = 0, B = 0 is −∞ without separation; the control of 6.2 fails by confinement | agree |
| 7.1–7.3, 7.5 | two one-row wires at s₀ = {a}: correction \|r\|‖a‖·ln 2 both ways and bound 2(\|r\|‖a‖ + 3c_C)·ln 2; diag(1, 3) at the 3-adic tariff: −ln 3; `collapse_le` in the library has no hypothesis on R, and for R empty both sides are 0, as (j) says; (3.26) of the manuscript is (k) per row | agree |
| 7.4 | 1.0050000 and 1.0005000; v = 1.581977, w·ln v = 0.458675, ten terms 0.458630 | true |
| 8.1, 8.2 | wire fee is the soft sum at width J + c_C; J = 0: hub and cloud coincide; one class reduces to 7.1(a); two one-row wires with q = (1/2, 1/2): M = 0 = fee | agree |
| 9.2–9.5 | flux scaling s⁴·s⁻³ = s; splitting identities; lens mass 1/τ² and s²·v_q(sτ) by the substitution z = z′/s; v_0(1) = 0.920674; asinh(M) − M/√(1 + M²) = 0.174267, 4.298392 | agree |
| 10.1–10.4, 11.1–11.4, 11.6, 11.7 | 10.3(3) at I = ∅: −∞ ≤ −∞; tag ∅ against tag u: 1 ≠ 2; N(m), ex(profile m, f) and ex(raise_b r, r) have integrands vanishing near 0 under the stated strict inequalities; top-pair cases 0.458675, ∞, not integrable | agree |
| units for the suppliers | §8.6: ℓ² size is a price at width λ/2 for every absolute value; covector norm ≤ √q, equal to √2 over ℝ and 1 over 𝔽₂ at q = 2; forced value p + λ/2; §8.7: 1.003466, 1.000347, log₂(2 − 2⁻⁹) = 0.998590, routes (a), (b) rederived; §3.4: d = 0 both sides 0, δ₁ + δ₋₁ and δ₂ + δ₋₂, 1.595769/4 = 0.398942 | true |

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | yes (main) | yes | `gaussianWidth` as the expected supremum in ℝⁿ |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes (open head) | yes | W through `intrinsicVolume 1`; W = c_d·∫ h_S dσ in dimension d ≥ 1; the section says it does not use the Gaussian formula |
| 1.2 | StandardDistributions §§10.4 and 12.1 | yes (main) | yes | chi mean; direction independent of the radius |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | monotone, pairs, triangles, homogeneity, affine isometric embeddings |
| 1.4 | StandardDistributions §10.4 | yes | yes | |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors, grouped tensors, products |
| 2.3 | ArithmeticTensorPrices §§8.1 and 8.4 | yes (main) | yes | soft maxima in bits; width functions, local prices, cut prices |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 and 9.2 | yes | yes | flexible, local and geometric prices; 9.2(c) |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | yes (open head) | yes | (a), under W({a, b}) = ‖a − b‖ |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | |
| 2.5 | ArithmeticTensorPrices §§8.1 and 8.4 | yes | yes | |
| 2.5 | ArithmeticTensorPrices Layer 8 (archimedean local prices) | the unit of this package, id 8.6 | yes | Layer 8 on main ends at 8.5 and mentions neither 8.6 nor 8.7 |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes | yes | grouping along a map, padding |
| 8.6 (unit) | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes | yes | ArithmeticTensorPrices on main already names that roadmap |
| 4.1 | ArithmeticTensorPrices §9.1 | yes | yes | value at one site |
| 4.3 | ArithmeticTensorPrices §§8.4 and 9.2 | yes | yes | (a) sum bound, (b) labels |
| 4.3 | LargeDeviations §6.1 | yes (main) | yes | method of types |
| 4.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) |
| 4.4 | ArithmeticTensorPricesPartII §§1.1 and 1.2 | yes | yes | joint convexity, its form on a normed space, translation |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | yes (main) | yes | superadditive form; the route uses Mathlib's bounded form |
| 7.4 | ArithmeticTensorPrices §8.1 | yes | yes | |
| 7.4 | ArithmeticTensorPrices Layer 8 (soft maxima at large width and countable families) | the unit of this package, id 8.7 | yes | |
| 7.4, 7.5 | OnlineConvexOptimization §3.2 | yes (main) | yes | the minimiser statement with zero losses gives −Σ p·ln p ≤ ln\|I\| |
| 9.1 | StandardDistributions §1.3 | yes | yes | geometric law, mean q/p and variance q/p² |
| 9.2 | MeanWidthAndCauchyFormulas Layer 3 (integrals of positively homogeneous functions) | the unit of this package, id 3.4 | yes | Layer 3 on main ends at 3.3 |
| 9.2 | StandardDistributions §12.1 | yes | yes | |
| 9.5 | StandardDistributions §§1.3 and 10.4 | yes | yes | |
| 9.4 (route only) | RadonTransform §6.1 | yes (open pull request that adds the roadmap) | yes, n = 3 gives 2π·∫ r·f₀(r) dr | not a need: the route derives the case from Mathlib |
| 12.1 (remark only) | AsymptoticExpansions §§5.2 and 5.9 | yes (main) | yes | endpoint in one variable; interior minimum in several |

The three units stand at the end of their layers (after 8.5 and 3.3, before Examples), carry the next free ids, take the form of the last unit there, state no gap, carry no record line and cite no source beyond those their roadmaps already give. The declaration added to MeanWidthAndCauchyFormulas stands after the file's last `end`, with its full name, and uses only notation that the file opens at its head. Pinned names opened: 22 of Mathlib and 11 of Tau Ceti; all exist (`isLUB_hasSum` is the additive form of `isLUB_hasProd`).

## Dependency and section checks

```
depcheck: 70 roadmaps, 256 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line.

## Headline theorems and padding

Headlines of the Summary: the Gaussian formula and the far point (1.2(c)); the nonarchimedean dictionary (2.4(d)); the hinge integrals, the homogeneous integrals and the determination of B_0 (9.5(f), 9.5(h), 11.5(6)); the two-wire estimate (13.1) with the density bound (12.1). All are stated in `Suggested.lean`, with the archimedean dictionary 2.5(e) and the general determination 11.5(7); none is forced through a stand-in, and the module docstring says that all are statable. No declaration is padding: none of the eleven theorems follows from one library lemma or one tactic (11.5(6) needs 9.5 and 9.3 besides 11.5(7)), and every definition occurs in the statement of a theorem of the file. No `set_option`, no `lemma`, no sorry'd data, no `#` command. Three definitions (`pad`, `groupAlong`, `toBits`) do not take the section's `[Field K]`; none needs it.

## Verified sound

- Declarations read: 60 of 60, each against its README statement and its elaborated type.
- README targets read: 49 sections of 49, and the 3 units for the suppliers with their one Lean declaration.
- Locators verified: 19 of the manuscript, each with the printed page read from the running head (Definition 3.4 and Theorem 3.5, p. 114; Theorem 3.27, p. 125; Definitions 3.55 and 3.56, p. 177; 3.57, p. 178; the paragraph on p. 179; 3.60, p. 181; 3.61 and "Mask comparison", p. 182; Section 3.10, pp. 301–302; Definition 3.149 and Lemma 3.150, p. 302; Definition 3.151, Lemma 3.152 and (3.26), p. 304; Section 3.11, Definition 3.153 and Proposition 3.154, p. 305). What the README says each of these states was read there: the same formula for w (Definition 3.4), the trivial valuation in Section 3.10, the limit of Lemma 3.150, J·ln d in Definition 3.151, the half span in (3.26), the error C·\|y₁ − y₂\| with sharpness in Proposition 3.154, the determination off zero on p. 179. Of the library, 3 files were opened again at commit 25d68c0 (HeckeWeil/Prism/Wire.lean, HeckeWeil/Prism/Wire/Conclusion.lean and HeckeWeil/T/VolAPI.lean); the field-by-field comparison of the other classes is round 1's and was not redone.
- Checks tested: the 110 bullets under **Checks.** in the README and the 11 in the units were read against their sections; every numerical value was recomputed (tables above). None false, none vacuous.
- Sibling citations checked: 29 rows (table above).
- Ownership: searched by object on main, at the open heads and in the board's packages: no other text states the Gaussian width with the factor √(2π), tariffs, scored prices, the volume per row, the Bose measure, the determination by hinge integrals or the two-wire estimate; PressureLawsAndTaggedPackets at its open head has none of them. No declaration shares a fully qualified name with another roadmap's file.
- Policy: the pull request changes only the package folder; no pull-request number, process word, machine path or line number of a source in the README, the Lean file or the units.
- Filed text: 13 sections compared; departures: none. Three places follow dispositions recorded in the earlier reports under `packages/ArithmeticTensorProductFormula/reports/` and were checked against the filed text (board issue 40657): the paragraph "Other copies" of the filed §9 is carried as a citation of ArithmeticTensorProductFormulaPartII, where the filed Scope itself puts it; RadonTransform §6.1 of the filed §9 is cited in the route of 9.4 and the case is derived from Mathlib, that roadmap being outside the merge order; "nine parts" reads "ten parts", by the ten filed targets of the family. The filed additions to SpectralPointsOfPlacedTensors §8.1, ArithmeticTensorPrices §§8.1 and 8.4 and MeanWidthAndCauchyFormulas §3.1 are 1.2(c) and the units 8.7, 8.6 and 3.4. Beyond the filed text: prices at any (S, W), 4.6(m), the bounds with 4 in 1.4, the Borel form of 9.5(h), 11.5(7), the Checks and the Lean file; each was reviewed above.

## Not verifiable

- The truth of the T2 statements of Layers 4–11 and 13 beyond agreement with the library's classes and the instances computed above: the library was read as text and not built, and its proofs are not refereed. The README says so.
- Whether a price on Site at the Gaussian width exists at any tariff. The README says that none is constructed here; if the class were empty at a tariff, the statements listed under "Implications" would hold vacuously there. No contradiction among the six laws at the Gaussian width was found.
- That the library's routes use the width in three ways only (the paragraph before 4.1): checked in round 1 by the names of the width lemmas its files cite, not by reading every proof, and not redone here.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates, under other names, declarations of github.com/openai/math, folder lean/OAI/NumberTheory (for example `WireAPI.vol_sub_call` in HeckeWeil/Prism/Wire.lean, `Price` in HeckeWeil/T/Defs.lean); the manifest records Apache-2.0, with an unfilled copyright line per the filed text.
- Arrangement: nine of the thirteen layers have the scope of one interface class of that library each (pairs in the `Source independence:` line); the order is forced by the needs except for Layers 9 and 12, and the filed text fixes the thirteen sections.
- Sources: four stated results are the roadmap's own derivations and cite no refereed source: the Gaussian formula 1.2(c), the dictionaries 2.4(d) and 2.5(e), and the general determination 11.5(7), whose case for B_0 the library has.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "acab89b441ed0b0f48bfd787594405e0c540ef94", "job": "RT-ArithmeticTensorProductFormula~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
