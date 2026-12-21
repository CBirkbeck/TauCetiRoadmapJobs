<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7929269118 -->
Red team round 2 pass b (claude) of acab89b

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (OAI26RHE at Definitions 3.4, 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154 and the paragraph "One row and one tap" after Definition 3.57; OAI26lib, HeckeWeil/T/Defs.lean, the docstrings and statements of width, Tariff, c, charge, F, op, IsLocal and Price), no prose shared (longest common run 3 words); the body of one Lean definition coincides (see the human reviewers' section); largest share OAI26lib, 48 of the 49 sections carry a locator into it against 21 for OAI26RHE; contents compared with OAI26lib's module layout: Layers 1, 4, 6, 7, 8, 9, 10, 11, 13 have the scope of its interface classes WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, SaleAPI, MaskAPI, WireAPI; the order is the one the needs lines force (2.3←1.3, 3.1←2.2, 4.1←3.3, 5.3←3.3, 6.1←5.2, 7.2←6.2, 8.2←7.1, 10.3←4.1–4.5, 11.2←9.1 and 11.1, 13.1←11.7 and 12.1) except for the places of Layers 9 and 12, which the filed text's numbering fixes; the manuscript arranges the material differently (masks and its measure at Definitions 3.55–3.61, scores and volumes in Sections 3.10–3.11): independent.

**Research link:** The layers restate the Lean development behind the tensor chapter of OpenAI, "The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers" (2026 preprint, unrefereed), toward its arithmetic tensor product formula (Theorem 3.5); this rests on the README's Summary and on OAI26RHE Definition 3.4, Sections 3.10–3.11 and Proposition 3.154 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26RHE (openai/math, unrefereed; venue read from the manuscript's running head and the file's address). Field: mathematics (convex geometry, measure theory, tensor inequalities). No cited author matches the pull request's author. Lowest rung: pinned Gaussian, sphere and intrinsic-volume declarations.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every remark of the first round is repaired at this head, and the repairs introduced no false statement. Two small corrections (one a sentence left out of date by the repair) and two format notes, none blocking. The whole README (49 numbered sections, 13 layers), the whole `Suggested.lean` (60 declarations), the three units under `additions/` with their Lean declaration, and the filed text were read again; every numerical Check was recomputed; the new target 11.5(7) and the rewritten translation clause of 4.4(h) were rederived step by step.

Source independence: 15 passages compared with 2 sources (OAI26RHE at Definitions 3.4, 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154 and the paragraph "One row and one tap" after Definition 3.57; OAI26lib, HeckeWeil/T/Defs.lean, the docstrings and statements of width, Tariff, c, charge, F, op, IsLocal and Price), no prose shared (longest common run 3 words); the body of one Lean definition coincides (see the human reviewers' section); largest share OAI26lib, 48 of the 49 sections carry a locator into it against 21 for OAI26RHE; contents compared with OAI26lib's module layout: Layers 1, 4, 6, 7, 8, 9, 10, 11, 13 have the scope of its interface classes WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, SaleAPI, MaskAPI, WireAPI; the order is the one the needs lines force (2.3←1.3, 3.1←2.2, 4.1←3.3, 5.3←3.3, 6.1←5.2, 7.2←6.2, 8.2←7.1, 10.3←4.1–4.5, 11.2←9.1 and 11.1, 13.1←11.7 and 12.1) except for the places of Layers 9 and 12, which the filed text's numbering fixes; the manuscript arranges the material differently (masks and its measure at Definitions 3.55–3.61, scores and volumes in Sections 3.10–3.11): independent.

Research link: The layers restate the Lean development behind the tensor chapter of OpenAI, "The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers" (2026 preprint, unrefereed), toward its arithmetic tensor product formula (Theorem 3.5); this rests on the README's Summary and on OAI26RHE Definition 3.4, Sections 3.10–3.11 and Proposition 3.154 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26RHE (openai/math, unrefereed; venue read from the manuscript's running head and the file's address). Field: mathematics (convex geometry, measure theory, tensor inequalities). No cited author matches the pull request's author. Lowest rung: pinned Gaussian, sphere and intrinsic-volume declarations.

## Earlier findings, one by one

Round 1 had one finding (the same in both passes), ten small corrections and five format notes.

| earlier remark | repaired passage at this head | status |
| --- | --- | --- |
| F01 of both passes (P2): the Summary gave the increase as J + W(S)/2 + o(1) | Summary, first headline (line 6): "for a unit e orthogonal to S, the first intrinsic volume of S ∪ {J·e} is J + W(S)/2 + o(1) as J → ∞". On S = {(0,0), (1,0)}, e = (0,1), J = 10: 10.524938 against 10.5, difference (√101 − 10)/2 → 0 | repaired |
| pass a, C01: two-wire instance listed as taking no arguments | Conventions (line 26): "the feature, mask and two-wire instances take only the classes of earlier layers … and for the two-wire instance also the mask and volume classes"; agrees with the Locators line of 13.1 (Layers 1, 4, 7, 9–11) | repaired |
| pass a, C02: the Check "One tap mask" of 11.7 used clause (5) outside its hypothesis | Check (line 1665): "This bank is not below the intercept of r_i … so the second statement does not apply; its right side would still be [0]" | repaired |
| pass a, C03 and pass b, C05: later parts written as existing owners | "is to be proved there" (line 57), "is planned for ArithmeticTensorProductFormulaPartII" (line 1181), "is planned to own", "are planned to own", "are planned to be stated there" (lines 1858–1870), "The planned PressureLawsAndTaggedPacketsPartII, PartIII and PartIV" (line 1828) | repaired |
| pass a, C04 and pass b, C03: the letter t used twice in the route of 4.4; the translation clause ill-typed for a view on S′ | (h), line 604: "P((f + e)_*V, s; T) = P(f_*V, s; T) for every e ∈ E′ … For a separating view V on E′ itself and f the identity, this reads P((· + e)_*V, s; T) = P(V, s; T)"; route with the weight θ (lines 611–613) | repaired; rederived below |
| pass b, C01: "every statement of Layers 4–13 is an implication" | Implications (lines 53–58) now lists Layers 5–8 other than 7.4, 10.3(4), the last clause of 10.4, 11.6, 11.7 and 13.1, and says which statements mention no price; the Scope refers to that list (line 1874) | repaired |
| pass b, C02: end-goal roadmaps under names no roadmap carries | Summary (line 3): ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, the folder names of the three open pull requests that add them, and the names of the filed text | repaired |
| pass b, C04: 13.1 did not list 10.3 | needs line (line 1776) and Dependencies (line 1793) list 10.3 | repaired |
| pass b, C06: the unit for InfinitelyDivisibleLawsAndTriangularArrays was that roadmap's only statement off the line | stated here as 11.5(7) (lines 1568–1588), with its route, two Checks on the line and the Lean theorem `measure_eq_of_integral_hinge_eq`; the unit files are gone and `additions.json` records 11.5 as a section of this roadmap; that roadmap on main is indeed on ℝ (its Layer 1 is "characteristic functions on the line", and it lists the multivariate theory under what lies beyond it) | repaired by the alternative the remark offered; sound, see below |
| pass a, N01 | `width` carries `[BorelSpace E]` (`Suggested.lean` line 76) | repaired |
| pass a, N02 | 7.5 and 8.1 list §5.2 (lines 1072, 1116, 1092, 1157) | repaired |
| pass a, N03 | Locators of 11.5 (line 1592) cite the paragraph "One row and one tap" after Definition 3.57 (p. 179); verified: OAI26RHE line 9193, running head 179 at line 9189, the determination off zero at lines 9210–9215 | repaired; N01 below on the References list |
| pass b, N02 | Check of 11.2: "This is the tap defined above" (line 1517) | repaired |
| pass b, N01: the needs lines cite the three units as "Layer 8 (its section on …)" | unchanged, as the remark itself asked: it is the form to rewrite as §8.6, §8.7 and §3.4 at the port | settled, not re-raised |

No repair introduced a false statement. One sentence of commentary was left behind by the move of the hinge determination into 11.5 (C01 below).

## C01 — The Scope's paragraph "Lean statements" lists the theorems of `Suggested.lean` without 11.5(7), which the file now states

The paragraph (README line 1876) says that `Suggested.lean` states "the headline theorems 1.2(c), 2.4(d) (its first three clauses), 2.5(e), 9.5(f) and (h), 11.5(6), 12.1 and 13.1". Since the determination of a measure by its hinge integrals moved into 11.5, the file has a tenth theorem, `measure_eq_of_integral_hinge_eq` (line 568), which 11.5 and the module docstring both name. A reader who matches the paragraph against the file finds a declaration the paragraph does not account for. Add "11.5(6) and (7)" to the list.

## C02 — 7.4 says the entropy bound is the Gibbs variational formula "at θ = 0", and no θ is in sight

The third statement of 7.4(m) (README line 1040) reads: "This is the Gibbs variational formula of OnlineConvexOptimization §3.2 at θ = 0." The README defines no θ here (elsewhere θ is a weight in 4.4 and a setting in 13.1), and OnlineConvexOptimization §3.2 states its formula with a learning rate η and loss vectors g: the minimum of Σ_a q_a·log q_a + η·Σ_(s<t) g_s·q over the simplex is −log Σ_a exp(−η·Σ_(s<t) g_s a). The θ is the one of the filed text (board issue 40657, §7, Needs), which restated the formula with a vector θ before specialising; the README dropped that restatement and kept the letter. The mathematics is right: at η = 0 (or t = 0) the minimum of Σ q·log q is −log|ι|, which is −Σ p·ln p ≤ ln|I|. Write "at η = 0 (zero losses)", or restate the formula with θ as the filed text does.

## N01 — The References list of OAI26RHE omits two paragraphs the sections cite

"Cited by printed number" (lines 1956–1962) lists the numbered items only; 11.5 also cites the paragraph "One row and one tap" after Definition 3.57 (p. 179) and 11.6 the paragraph "Mask comparison" (p. 182). `sources.toml` has both. Add them to the bullet for Definitions 3.55–3.61.

## N02 — "the planar-prices family" in the Scope names no roadmap

The last paragraph before "Status of the statements" (line 1872) compares scored prices with "the weighted type-class values of the planar-prices family". A reader cannot search for that; the roadmaps meant are GaussianModelsFromPlanarPrices and its continuation (leg valuations are theirs). Name them.

## Adversarial pass

Declarations of `Suggested.lean` (60: 10 theorems, 50 definitions, structures and abbreviations). No `variable` carries a hypothesis; `pad`, `groupAlong` and `toBits` do not mention the section's `[Field K]` and need none; every theorem carries its binders in its own signature.

| declaration | README | instances tried, values on each side | result |
| --- | --- | --- | --- |
| `width` | 1.1 | S = ∅: 0; S = {x}: 0; S = {0, e}: √(2π)·0.398942 = 1 = ‖e‖; now with `[BorelSpace E]` | agrees |
| `firstIntrinsicVolume` | 1.2 | same body as the definition in the Lean file of SpectralPointsOfPlacedTensors at its open head (`TauCeti.intrinsicVolume 1` of the hull in the coordinates of `stdOrthonormalBasis` of the span) | agrees, restated |
| `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` | 1.2(c) | V = 0, S = {0}: 0 = 0; chi means 0.797885, 1.253314, 1.595769 times 2.506628 give c_d = 2, π, 4 = d·κ_d/κ_(d−1); S = {0, e}, d = 3: 4·(1/4) = 1 | true |
| `tendsto_firstIntrinsicVolume_insert_smul_sub` | 1.2(c) | S = {0}: J − J → 0; right triangle with legs 1 and J: (1 + J + √(1 + J²))/2 − J = 0.524938 at J = 10, → 1/2 = W(S)/2; the route's identity max(J·g, Y) = J·g + (Y − J·g)⁺ and the limit E[Y; g < 0] = E[Y]/2 rederived | true |
| `Tariff`, `corr`, `charge`, `vecNorm`, `opNorm` | 2.1 | X empty: `vecNorm` 0, `opNorm` 0; flag on: ratio bounded by the Frobenius size for every absolute value (Cauchy–Schwarz), so the real supremum is not junk; cold tariff: `opNorm` 1 for A ≠ 0; compared with Tariff, c, charge, F, op of OAI26lib HeckeWeil/T/Defs.lean | agrees |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice` | 2.2, 2.3, Conventions | X = ∅ is a layout; {00, 01, 10} separates and does not glue; atom_b(X′) × L is a layout whenever L is; law (6) with X′ = ∅: both sides −∞; law (5) with I = ∅: −∞ = −∞; `soft` at w = 0, at all entries −∞, at soft₁(0, 0) = ln 2; the six fields against Price of OAI26lib (direct: nonempty s containing the support; move: dist a b·log of the cardinality) | agrees |
| `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` | 2.4 | compared field by field with `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean` on main (there `softMax`, `IsBlockFamily`): same bodies | restatement of the owner |
| `groupAlong`, `l2OpNorm`, `IsArchLocalPrice` | 2.5 | ℓ² size at (3, 4): soft in bits at width λ/2 of (λ log₂ 3, λ log₂ 4) = λ log₂ 5; `move` with `T.dim none = 0`: both tensors have no entries, −∞ ≤ −∞; `move` from law (6): the index type at b of the grouped tensor is in data-preserving bijection with Fin(q) × Fin(d_b) | agrees with the unit 8.6 |
| `coordData`, `toBits` | 2.2, 2.4 | S = ∅: one index, all relations full; a dimension 0: empty index type, value −∞ on both sides | agrees |
| `isPrice_iff_isLocalPrice` | 2.4(d) | clause 1: each field of `IsLocalPrice` from laws (1)–(5), with m = 0 in the sum law (−∞ = −∞) and a site of dimension 1 in a block family (at most one nonzero member on both sides); clause 2: P well defined by invariance under index permutations, law (4) through ‖A‖_op = \|μ\| (A = 3·diag(1, 3) at \|·\|₃: 1/3); clause 3 through the gluing bijection; flag on over 𝔽₂: ½ against 0, so `hC` is needed and present | true as typed |
| `isPrice_iff_isArchLocalPrice` | 2.5(e) | `Tariff.opNorm` with the flag on is `l2OpNorm` of the same absolute value; widths W(u) + λ/2 = W(u) + c_C; x-space empty: U = 0 and −∞ ≤ −∞ | true as typed |
| `mapData`, `powData`, `IsBox`, `ClassTuple`, `denseData`, `expand`, `viewPrice`, `scoredPriceReal` | 3.1–3.3 | push-forward of a separating view separates (intersection of relations); a box with no nonzero entry admits every b but its member is −∞; X = ∅ with one site: no tuple, expansion 0 | agrees |
| `Site`, `Plane`, `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow` | 5.3 | wire_a, \|R\| = 2, r‖a‖ = 1, J = 100: (√10001 − 100)·ln 2 = 0.0034656 → 0; R empty: 0 | agrees |
| `boseDensity`, `cappedBoseDensity`, `boseMeasure`, `occupationPartition` | 9.1 | β(1) = 0.3170836 by the closed form and by the series; β(0) = 0 by division by zero; q = 0: β − 0; β₂(0.01) = 0.0198937 against 15/(240π) = 0.0198944; β(2) = 0.0189139 | agrees |
| `integral_hinge_boseMeasure` | 9.5(f) | u = 0: 0 = 0·ln(junk); a = 1, q = 0: ln Z₀(1) = 0.4586751 = Σ e^(−n)/n; q ≥ 1, a = 0: ln q; q = 1: 0 = ln 1 | true |
| `integral_boseMeasure_of_homogeneous` | 9.5(h) | 4π·∫ r³β₂ = 2.7725887 = 4 ln 2 (quadrature); f = x₁²/‖x‖: (4/3) ln 2 = 0.9241962 = √(2π)·0.5319230·ln 2; q = 1: 0 = 0 | true |
| `eq_boseMeasure_zero_of_integral_hinge_eq` | 11.5(6) | B₀ + δ₀ has the same hinges and is excluded by `h0`; ∫₀^∞ ln Z₀ = π²/6, so (7) applies | true given (7) |
| `measure_eq_of_integral_hinge_eq` (new) | 11.5(7) | every hypothesis of (7) is a binder (both no-mass conditions, both integrabilities, the common integral, integrability in a on `Set.Ioi 0`); H = 0: both measures 0; route rederived (row below) | true as typed |
| `boseDensity_bound` | 12.1 | steps 1–6 rederived (2δ(U − u) = u² − p₁²; δν ≤ 1; τ(1/4) = 80/27; (1 + 4ν)(1 + 8ν) ≤ 1 + 20ν; (2 + u)⁷ ≤ 7!·e^(2+u)); values 0.6510112, 0.0228634, 0.7391853, 9.2785061; grid maxima 8.6220, 28.1004, 39.1008 at d = 1, 10³, 10^30; bound 189666.05; p = (−δ, 0): 3.98·10^10 at d = 10³, 68.29 at d = 1 | true |
| `switchTags`, `switchData`, `switchScore`, `switchMatrix` | 13.1 | the concatenation within ∅ of wire_a and wire_b − s by 5.2: tags {0} ∪ supports, support {a} exactly when \|R\| ≥ 2; \|R\| = 1: only 0 sees the branch | agrees |
| `exists_abs_volumePerRow_switch_sub_le` | 13.1 | a = b = 0: both sides (−s)⁺; \|R\| = 1: L = 0, atom value max(0, −s), error 0; ∫_(p₁>0)(1 + ‖p‖)⁻⁴ dp = 3π·B(3, 1) = π; ρ = 595853.48, C = 2383470.95; E max(X_a, X_b − s) = E(σ r‖a − b‖ z − s)⁺; √(L + D) − √L ≤ √D ≤ D | statement as the library's; truth rests on the library (Not verifiable) |

README statements beyond the Lean rows.

| statement | instances tried | values | result |
| --- | --- | --- | --- |
| 4.4(h), translation, as rewritten | S′ one point; f constant; the route with weight θ | constant placements: all three views are atoms, and the joint clause is convexity of max_x(λ ln\|T_x\| + s(x)) in s; combined placement (1 − θ)f + e; the atom value max_x(s(x) + λ ln\|T_x\|) is at most P(f_*V, s; T) by singleton boxes and 4.1(b); (g) costs Σ_a θ‖f(a)‖·ln\|X/~_a\| → 0; the cut price across {p₁ < 0}: ln 2 against 0, excluded by the norm hypothesis | sound |
| 11.5(7), route | each step | step 1: ρ_x((t, ∞)) finite for t > 0 (else f(x, a) = ∞ for a < t), right-continuous, the right derivative of −f(x, ·); Mathlib's layer-cake lemma asks no σ-finiteness; step 2: ∫₀^∞ (t − a)⁺ da = (t⁺)²/2; step 3: \|e^(iθ) − 1 − iθ\| ≤ θ²/2; step 4: the constant and linear terms cancel and e^(i⟨y,k⟩)(1 − cos⟨z, k⟩) remains, μ_z finite; step 5: d ∈ D₀ near k has ⟨d, k⟩ > 0 and a rational multiple lands in (0, 2π) | sound |
| 11.5 Checks | exponential Lévy measure; k^(−5/2) on (1, ∞); the remark on ℝ | e⁻¹ − E₁(1) = 0.3678794 − 0.2193839 = 0.1484955; ½∫k·e^(−k) = ½; 2 − 2/3 = 4/3 with ∫k²/2 dν = ∞; (xk − a)⁺ ≤ x²k²/a since t − a ≤ t ≤ t²/a for t ≥ a | sound |
| 1.3, 1.4 | triangle (0,0), (3,0), (0,4); {x, −x}; ball | 6 ≤ 7; 2‖x‖; 4R ≤ 10R; V₁ of the unit ball 3·(4π/3)/π = 4 | sound |
| 2.1, 2.3, 2.4, 2.5 Checks | forced c_C; entry size; cut price; 𝔽₂ with the flag on | p + c ln 2 = p + λ ln √2; entry size at W = 0 and S = ∅ (laws (5), (6) vacuous); ½·ln 2 against 0 | sound |
| 4.3, 4.6 | copies on the cut price | soft₁(0, 0) = ln 2; a₁ = 1, a₂ = 2, a₃ = 3.098612, a₁₀/10 = 1.1806662, a₁₀₀₀/1000 = 1.3097017, ln(1 + e) = 1.3132617 | sound |
| 5.3, 7.1, 7.3(j), 7.5, 8.1, 8.2 | wires | hub price (√(J² + r²‖a‖²) + c_C)·ln\|R\|; t = −ln 3 for diag(1, 3) at \|·\|₃ and (j) reads −0.549 ≤ 0; two one-row wires tagged at {a}: \|r\|‖a‖ ln 2 both ways, bound 2(\|r\|‖a‖ + 3c_C) ln 2; fee bound 1 ≤ 1 at J = 1 | sound |
| 7.4 and the unit 8.7 | q = (1/2, 1/2), c = (0, 2); c_i = −i | nats: 1.0049999, 1.0005000; bits: 1.0034657, 1.0003466; 0.4586751 and 0.4586297; log₂(2 − 2⁻⁹) = 0.9985904 | sound |
| 9.3, 9.4 | β ≤ β*; scaling; splitting; lens | t³ cosh t ≤ sinh³ t; s⁴·s⁻³ = s; the two density identities; v₀′(a) = −cosh(a/2)/(4 sinh³(a/2)) = −2πa·β(a); lens mass 1/τ²; spectrum density π/(2c³)·(1/π) = 1/(2c³); v₀(1) = 0.9206736; 0.1742668 and 4.2983924 | sound |
| 10.3, 10.4, 11.6, 11.7 Checks | EReal conventions; the tag; taps | −∞ + ∞ = −∞ agrees with P̂(F·G) when F = 0; tagged at u: 2 = 1 + 1; at ∅: 1 ≠ 2; tap·tap = tap; top pairs: 0.4586751, ∞, not integrable | sound |
| the unit 8.6 | forced width; contraction norm | F(e₁ + e₂) = p + λ/2 = soft in bits at width λ/2 of (p, p); √2 over ℝ, 1 over 𝔽₂; wire value (W + λ/2)·log₂ q, so the wire route gives (W + λ)·log₂ q | sound |
| the unit 3.4 | Gaussian; point masses; d = 0, 1 | 1.5957691/4 = 0.3989423; 1 against 1/4; δ₂ + δ₋₂: 2 = 4·½ against 1; ∞·δ₀: both sides 0 | sound |

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | yes, main | yes | `gaussianWidth K` = E sup⟨g, u⟩ in ℝⁿ |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes, open head | yes | W through `TauCeti.intrinsicVolume 1`; W = c_d·∫ h_S dσ with c_d = d·κ_d/κ_(d−1); that section says the Gaussian formula is not used there |
| 1.2 | StandardDistributions §§10.4 and 12.1 | yes, main | yes | chi mean; uniform sphere and the polar decomposition |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | monotone, pairs, triangles, positive homogeneity, affine isometric embeddings |
| 1.4 | StandardDistributions §10.4 | yes | yes | |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors, grouped tensors, products |
| 2.3 | ArithmeticTensorPrices §§8.1 and 8.4 | yes, main | yes | soft maxima in bits; width functions, cut prices, entry size at width 0 only |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 and 9.2 | yes | yes | flexible, local, geometric prices; 9.2(c) proved from the local-price laws |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | yes, open head | yes | (a), under W({a, b}) = ‖a − b‖ |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | |
| 2.5 | ArithmeticTensorPrices §§8.1 and 8.4 | yes | yes | |
| 2.5 | ArithmeticTensorPrices Layer 8 (archimedean local prices) | the unit of this package, id 8.6; Layer 8 on main ends at 8.5 and no text there mentions 8.6 | yes | |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes | yes | grouping along a map, padding as the injective case |
| unit 8.6 | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes, open head | yes | ArithmeticTensorPrices on main already cites both in its Conventions |
| 4.1 | ArithmeticTensorPrices §9.1 | yes | yes | value at one site |
| 4.3 | ArithmeticTensorPrices §§8.4 and 9.2 | yes | yes | (a), (b) |
| 4.3 | LargeDeviations §6.1 | yes, main | yes | method of types, size of a type class |
| 4.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) |
| 4.4 | ArithmeticTensorPricesPartII §§1.1 and 1.2 | yes | yes | joint convexity under the two identities for W, and its form on a normed space; the route of §1.2(a) is the one 4.4 follows |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | yes, main | yes | superadditive form; the route uses Mathlib's bounded form, whose hypothesis it supplies |
| 7.4 | ArithmeticTensorPrices §8.1 | yes | yes | |
| 7.4 | ArithmeticTensorPrices Layer 8 (soft maxima at large width and countable families) | the unit of this package, id 8.7, free | yes | |
| 7.4, 7.5 | OnlineConvexOptimization §3.2 | yes, main | yes | the minimiser statement at zero losses; C02 on the letter θ |
| 9.1, 9.5 | StandardDistributions §1.3 | yes | yes | geometric law |
| 9.2 | MeanWidthAndCauchyFormulas Layer 3 (integrals of positively homogeneous functions) | the unit of this package, id 3.4; Layer 3 on main ends at 3.3 | yes | |
| 9.2 | StandardDistributions §12.1 | yes | yes | |
| 9.5 | StandardDistributions §10.4 | yes | yes | |
| 9.4 (route, a comparison, no need) | RadonTransform §6.1 | yes, the open pull request of another author that adds it | yes | the route derives the case from Mathlib |
| 12.1 (remark, no need) | AsymptoticExpansions §§5.2 and 5.9 | yes, main | yes | |

11.5 cites no other roadmap any more. The three units stand at the end of their layers (after 8.5 and after 3.3, before Examples), in the form of the last unit there (a `###` heading; for 3.4 the supplier's "Prove …", "(Proved here.) *Route.*", Checks, needs line), with the next free ids; they state no gap, carry no record line and cite no source beyond OAI26lib, which this README gives. `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` (Tau Ceti, Probability/Distributions/Uniform/Sphere/Rotation.lean) takes an s-finite measure on the sphere invariant under the unitary group, which the route of 3.4 supplies.

## Dependency and section checks

```text
depcheck: 70 roadmaps, 256 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or moved line. The roadmap stands in the merge order right after SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and ArithmeticTensorPricesPartII; its other suppliers are on main.

## Headline theorems and padding

Headlines of the Summary: the Gaussian formula and the far point (1.2(c)); the nonarchimedean dictionary (2.4(d)); the hinge integrals, the homogeneous integrals and the determination of B₀ (9.5(f), (h), 11.5(6)); the two-wire estimate (13.1) with the density bound (12.1). All are stated in `Suggested.lean`, with the archimedean dictionary 2.5(e) and the general determination 11.5(7); none through a stand-in. By reading: none of the ten theorems follows from one library lemma or one tactic or restates a definition, and each definition occurs in the statement of a theorem of the file. No `set_option`, no `lemma`, no sorry'd data, no `example`, no `#` command. Every Lean name is in the README, and every backticked name of the roadmap's own is declared.

## Filed text

| filed section (board issue 40657) | in the roadmap | outcome |
| --- | --- | --- |
| Scope, statuses, notation | Summary, Conventions, Scope and ownership | reworded; "nine parts" reads ten; T1 and T2 as filed |
| §1 | 1.1–1.4; the filed addition to SpectralPointsOfPlacedTensors §8.1 is 1.2(c), stated here because that roadmap is an open pull request | same; the bounds with 4 beside the filed 10 |
| §2 | 2.1–2.5, on every set of sites and width function, the filed Euclidean prices being the case S = E, W = w; the filed addition to ArithmeticTensorPrices §8.4 is the unit 8.6 | carried, stated more generally with the filed case named; T1 as filed |
| §3 | 3.1–3.3 | same |
| §4 | 4.1–4.5; 4.6 added | same; (h) corrected: C03 of round 1, pass b, with the filed form kept as the case of a view on E′ and f the identity, checked above |
| §5 | 5.1–5.4 | same |
| §6 | 6.1, 6.2 | corrected: F01 of the second repair round of the package (the premise of the shift and product rules); the control in the Checks of 6.2 refutes the unpremised form |
| §7 | 7.1–7.3, 7.5; 7.4 reads the filed addition to ArithmeticTensorPrices §8.1, the unit 8.7 | same, with R nonempty written out in (a) and (j); T2 as filed |
| §8 | 8.1, 8.2 | same |
| §9 | 9.1–9.5; (h) for Borel functions with the filed PL case said to follow; the filed addition to MeanWidthAndCauchyFormulas §3.1 is the unit 3.4; RadonTransform §6.1 cited in the route of 9.4; the paragraph "Other copies" is the forward remark of 9.1, the filed Scope giving its subject to Part II | T2 as filed |
| §10 | 10.1–10.4, (1)–(3) at every (S, W) | same |
| §11 | 11.1–11.4, 11.6, 11.7; the determination by hinge integrals named in the filed route is 11.5(6), with its general form 11.5(7) | same |
| §12 | 12.1 | same; T1 as filed |
| §13 | 13.1 | same; T2 as filed |
| Why it matters | Summary | the three end goals under the filed names |

## Beyond the filed text

Prices on any set of sites at any width function; 1.2 as a section; the bounds with 4 in 1.4; the three-clause form of 2.4(d) and 2.5(e); the translation clause of 4.4(h) for a placement f; 4.6(m); 9.2(i) as the case on Site of the unit 3.4; the Borel form of 9.5(h); 11.5(6) and 11.5(7); the Checks; the units 8.6, 8.7 and 3.4; the Lean file.

## Verified sound

- Declarations read: 60 of 60, each against its README statement (table above).
- README targets read: 49 sections of 49, the Conventions, the Scope and the supplier contracts, and the 3 units with their 1 Lean declaration.
- Locators verified: 18 of OAI26RHE, each with the printed page read from the running head (Definition 3.4 and Theorem 3.5, p. 114; Theorem 3.27, p. 125; Definitions 3.55 and 3.56, p. 177; 3.57, p. 178; the paragraph "One row and one tap", p. 179; 3.60, p. 181; 3.61 and "Mask comparison", p. 182; Section 3.10, from p. 301; Definition 3.149 and Lemma 3.150, p. 302; Definition 3.151, Lemma 3.152 and (3.26), p. 304; Section 3.11, Definition 3.153 and Proposition 3.154, p. 305), and each supports what it is cited for (the letter-count sectors, J·log d, the half span, the error C·w with its sharpness clause for d = 1). Of OAI26lib, HeckeWeil/T/Defs.lean was read line by line against 1.1, 2.1 and 2.3.
- Checks tested: all 49 Checks blocks of the README and the Checks of the 3 units; every numerical value in them recomputed (tables above). None false, none vacuous.
- Sibling citations checked: 29 rows (table above). Pinned names: 25 of Mathlib and 11 of Tau Ceti searched at the pins, all found (`isLUB_hasSum` is the additive form of `isLUB_hasProd`; `MeasureTheory.Measure.ext_of_charFun` asks a complete second-countable Borel inner product space and finite measures, as 11.5 says; `Subadditive.tendsto_lim` asks u n/n bounded below, as 4.6 supplies).
- Ownership: searched by object over main and the open pull requests at their heads (hinge integrals, Gaussian formula of the first intrinsic volume, scored prices, Bose measure, volume per row): no other roadmap states them; PressureLawsAndTaggedPackets at its open head defines no Gaussian width, hinge or Bose measure. No declaration shares a fully qualified name with another roadmap's file.
- Policy: the pull request changes only the package folder; no pull-request number, process word, machine path or line number of an extraction in the README, the Lean file or the units; no gap.
- Filed text: 13 sections compared; departures: none

## Not verifiable

- The truth of the T2 statements of Layers 4, 6–8, 10, 11 and 13 beyond their agreement with the instances computed above and with the first round's comparison against the library's interface classes: in this pass only HeckeWeil/T/Defs.lean of the library was reread, and the library was not built.
- Whether a price on Site at the Gaussian width exists at any tariff; the README says none is constructed here.
- The elaboration of `Suggested.lean` and of the declaration of the unit 3.4: no Lean was run in this pass; the signatures were read.
- That the family has ten parts where the filed text says nine: the board shows branches for Parts II and III only.

## Source issues

- none

## For the human reviewers

- Licence: `width` in `packages/ArithmeticTensorProductFormula/Suggested.lean` (line 75) has the name and, up to notation, the body of `width` in openai/math, lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean; the fields `abv` and `arch` of `Tariff` have the names they have there. The manifest records Apache-2.0.
- Arrangement: nine of the thirteen layers have the scope of one interface class of OAI26lib each; the order is forced by the needs lines except for Layers 9 and 12, and the filed text (board issue 40657) fixes the thirteen sections.
- Sources: both sources are machine-written and unrefereed (OpenAI, 2026). The dictionaries 2.4(d) and 2.5(e), the Gaussian formula 1.2(c) and the determination 11.5(7) are the roadmap's own statements with complete routes and no refereed citation.
- 11.5(7) is stated here although its subject is general measure theory; the README says why it is not a unit of InfinitelyDivisibleLawsAndTriangularArrays. Whether another roadmap should own it is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "acab89b441ed0b0f48bfd787594405e0c540ef94", "job": "RT-ArithmeticTensorProductFormula~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
