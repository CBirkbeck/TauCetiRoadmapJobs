# Review of ArithmeticTensorProductFormulaPartIII (pull request #7833 at da1e5c2)
**Verdict:** accepted

**Summary.** Accepted with no finding: the four Lean headlines (3.2(i), 8.1, 14.1, 15.3(d)) state what the README states and agree with the collection's own theorems, every sampled locator was found as cited, and every supplier section the Needs lines cite states what is used. There are two small corrections, an edge to LargeDeviations §6.1 for a count that section does not state and one false sentence in the description, and one format note; none blocks. Two facts are left for the human reviewers: Lean definitions adapted from an Apache-2.0 library, and a planar headline that rests on another roadmap's provisional input.

## C01 — 3.2 lists LargeDeviations §6.1 as the supplier of a count of types that the section does not state

An implementer who follows the Needs line of 3.2 (line 242), its Dependencies (line 283) or the supplier contract (line 1102) will look in LargeDeviations §6.1 for "at most (n + 1)^|I| types of words of length n over I" and not find it. LargeDeviations §6.1 states the method-of-types bounds and Sanov's theorem for a finite alphabet. A count of types, at most (n + 2)^|α| for samples of size n + 1, appears only inside its proof route. Route step 2 of 3.2 (line 236) already proves the count it needs in one line, by injecting the types into {0, …, n}^I. So the edge points to nothing, and it ties 3.2 to a section it does not use.

One option is to drop LargeDeviations §6.1 from 3.2's Needs line, its Dependencies sentence and the contracts, keeping the existing sentence in the route as a comparison. The other is to keep the edge and say on the Needs line that the count is proved in the route.

## C02 — The description says everything the README names apart from roadmaps on main is a consumer, but five of the roadmaps it names are neither prerequisites nor consumers

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." This is false for five roadmaps:

- ArithmeticTensorProductFormulaPartII is named in 3.2 and in Scope only for comparison.
- GaussianModelsFromPlanarPrices is named under Conventions, "The word 'flat'", for terminology only. Both of these are board packages later in the merge order.
- RankAndOrderOfVanishingForRationalEllipticCurves, TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions and TorsorPointsAndPairingIncrementsForTateShafarevichClasses are named as end goals. The README's Downstream consumers says none of them cites this family.

The paragraph that opens "Dependencies (the roadmaps the README cites by name and section, …)" also promises a list that it never gives. Suggested text: "Roadmaps on main are cited by name. ArithmeticTensorProductFormulaPartIV, V, VIII, IX and X are consumers. ArithmeticTensorProductFormulaPartII, GaussianModelsFromPlanarPrices and the three end-goal roadmaps are named only for comparison or as end goals; none of them is a prerequisite."

## N01 — The module docstring's list of restated Part I definitions leaves out `mapData` and `powData`

Both restate the push-forward and the power of data in ArithmeticTensorProductFormula §3.1, whose Lean file declares them under the same names. The docstring (lines 20–24) presents `mapData` as this file's own construction and does not mention `powData`. Adding both to the list, with §3.1, would make the list complete.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 coefficient fields, three families | ℚ(i) at v above 2; √2 over ℚ₂(i); ℂ-family of ℚ | Mathlib ‖1+i‖ = 1/2 (Nv = 2), normalised 2^(−1/2) ≈ 0.707107; spectral value at √2: 2^(−1/2) vs (1/4)^(1/2) = 1/2; closure of ℚ in ℂ is ℝ | holds | none |
| 1.2 costs, compatibility | Z = ∅ in the local-matrix Check; one-element layout | ‖A⊗1‖_op = 0, both sides −∞; exp P(x) = ‖x‖^t → 0 = exp(−∞) | holds | none |
| 1.3 / `IsThermalFamily` | field-by-field against library `Thermal`; ℚ(i), x = 1+i | six clauses match Defs.lean (OAI26lib line 213–230); t·ln√2 + t·(−ln√2) = 0 | holds | none |
| 1.4 bounds, compactness | one site, flag on, T = (3,4); 2-adic (3, 1/4); wire at W = 0 | ln 4 ≤ P = ln 5 ≤ ln 5; soft_(1/2)(ln 3, ln 4) = ½ln 25 = ln 5; ln 4 ≈ 1.386294; wire in [0, (λ/2)ln q] | holds | none |
| 3.1 rate | ℓ² size at one site; sign of ρ under the rules | label (1,1): λ·ln√2 gives ρ = λ/2; covector (1,0) and Crude give 0 ≤ ρ ≤ w | holds | none |
| 3.2(i) / `split_and_fold_of_crude` | ℓ² size, λ = 1; Crude with w < 0; library Rules.split, endogenous_fold | Fold(1): ln 2 ≤ ln 2; Fold(1/2) fails, 0.693147 > 0.346574; T = (1,0), I = 2 forces w ≥ 0; library recognition uses no law (6) | holds | none |
| 3.3 prices fold at their rate | wire on {a,b}, cold tariff; soft_1 vs soft_0 + ln 2 | ρ = ‖a−b‖; 0.693147 = 0.693147; soft_(v+d) ≤ soft_v + d·ln m since ∂_w soft = entropy ≤ ln m | holds | none |
| 4.1 / `HasAdelicHeightInequality` | Q ≡ −∞, K = ℚ, s = {∞, 2}, a ≡ −1; Z = 0 | Σ n_v a_v = −2 < 0, so −∞ fails; Z = 0 gives Σ_s n_v ln‖T‖_v ≥ 0 | holds | none |
| 4.2 anchors / `IsAnchor` | g = 0; f = g; wire; library `Anchor` | H° = 0 with legs at origin, equality; 2·H°(f) by homogeneity; triangle inequality times ln q; height clause = library's with a_v = b_v/t | holds | none |
| 4.3 comparisons | obstruction of ArithmeticTensorPrices §11.1 failing at (α,γ); T = (1,1) over ℚ | Σ_(w∣∞) n_w·(−α) = −α ≥ 0, a contradiction; arch(T) = log₂√2 = 1/2 | holds | none |
| 5.3 square devices ⇒ height | E = {0}; all legs at one site; ArithmeticTensorPricesPartII §9.0(c) "all large n" | no outline exists; Z = 0 forced so a_v ≥ ln‖T‖_v; "infinitely many n" hypothesis gives the stronger conclusion | holds | none |
| 6.1 CN inequality | ℓ¹ square; Euclidean plane; t = 0; library Family.cat | 4 > 0, so it fails; equality in ℝ²; d(o,z)² ≤ d(x,z)²; Family.cat states the same inequality | holds | none |
| 6.3 minimal flats have square devices | E = {0}; E = ℝ² | zero price minimal, no outline; ArithmeticTensorPricesPartII §9.0 route step 3 takes a minimal element | holds | none |
| 7.2 anchors from flats | E = {0}; rate −1 bit | zero price is an anchor (Z = 0 forced); −ln 2 ≈ −0.693147; library anchor_exists assumes Nontrivial E | holds | none |
| 8.1 / `exists_isDominated_monoidHom` | p(gⁿ) = (2ⁿ+1)/2; 2^(n²); p ≡ 0; p(gⁿ) = 0 for n ≥ 1 | (2ⁿ−1)(2^m−1) ≥ 0 and q(g) = 2; ratio 2^(2m+1) unbounded; q ≡ 0; q(g) = 0; same statement as OrbitCone.extract | holds | none |
| 12.1 summability | ℚ(i), x = (1+i)/3; T = (1/2) over ℚ | −0.752039 − 0.346574 + 1.098612 ≈ 0 (all weights 1); −t·ln2 + t·ln2 = 0 | holds | none |
| 13.1 grids, boards | n = 0; I of one point, n = 1 | board = all grids, probe = δ; check g(0) at loc(1) = x₁; probe (1,1) at 2x₁ | holds | none |
| 13.2 parity probe | I of two points, n = 1; I of one point, n = 1; syndrome count | free sums 5x₁+x₂ and x₁+5x₂ = 4x_i + (x₁+x₂); t·ln√2 on both sides; 2^(n^|I|)·2^((n+1)^|I|−n^|I|) = 2^((n+1)^|I|) | holds | none |
| 14.1 / `exists_isThermalFamily` | K = ℚ with completions; continuity bound, T = (3,4), T′ = (3,0); library Anchor.thermal | real place dense; ∣5 − 3∣ = 2 ≤ 4; same hypotheses as Anchor.thermal (number field, finite dimension, dense at infinity) | holds | none |
| 15.3(d) / `exists_isExactPrice_isThermalFamily_of_finrank_le_two` | ℚ(√−3), ℝ²; dim E = 0; a probe statement of (AP) at d = 2 | ℂ-family dense; dim 0 excluded, but the 7.2 Check gives an anchor there, and the route needs dim ≥ 1; probe elaborates | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.4, 9.1 | ArithmeticTensorProductFormula §2.1 | yes, head of its pull request | yes: tariffs, c_C, charge, ‖·‖_C, ‖·‖_op | Lean restates its definitions verbatim |
| 1.2, 1.4, 3.1, 4.1, 4.3, 13.1 | ArithmeticTensorProductFormula §2.2 | yes | yes: layouts, products, atoms, local matrices, the dictionary | |
| 1.2–1.4, 3.1–3.3, 4.2, 7.1, 9.1, 9.2, 10.1, 12.1, 13.2, 14.1 | ArithmeticTensorProductFormula §2.3 | yes | yes: laws (1)–(6), exact prices, topology | |
| 4.3, 7.1 | ArithmeticTensorProductFormula §2.4 | yes | yes: nonarchimedean dictionary (⇐) | |
| 1.3, 3.3, 7.1, 9.2, 13.2 | ArithmeticTensorProductFormula §1.3 | yes | yes: w = V₁, w({a,b}) = ‖a−b‖, invariance under isometries | |
| 3.1, 3.3, 9.2, 13.1 | ArithmeticTensorProductFormula §3.1 | yes | yes: views, copies_u | |
| 3.1–3.3, 9.2, 10.1 | ArithmeticTensorProductFormula §3.2 | yes | yes: expansions and the price of a view | |
| 3.2 | LargeDeviations §6.1 | yes, main | only in its proof route | C01 |
| 4.3 | ArithmeticTensorPrices §8.3 | yes, main | yes: flexible prices | |
| 4.3 | ArithmeticTensorPrices §11.1 | yes | yes: height inequality, archimedean obstruction | |
| 4.3 | ArithmeticTensorPrices §11.4 | yes, this pull request | yes: the predicate and both implications | supplier addition |
| 5.3, 11.3, 12.1 | ArithmeticTensorPrices §2.1 | yes | yes: product formula; sum over s ⊇ infinite places ≥ 0 | |
| 7.1 | ArithmeticTensorPrices §9.2 | yes | yes: (c) moving a leg | |
| 2.1, 5.1, 5.3, 6.1–6.3, 7.1, 15.3 | ArithmeticTensorPricesPartII §8.4 | yes, head of its pull request | yes: laws (a), change of field and compactness (c), the plane (d), route step 5 | |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | yes, head of its pull request (571f6d5) | yes: objects on sites, c-short entries, dual tests at precision and entropy, words over 𝒜, asymptotic spans, live sets; the composition itself is not stated there | stated here as 5.2, which says it belongs beside §8.4 |
| 5.1, 5.3, 6.3 | ArithmeticTensorPricesPartII §9.0 | yes | yes: outlines, devices, square devices, (b), (c) | |
| 6.1, 6.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes: the four class properties; route step 2 is the CN inequality | |
| 6.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes: Busemann convexity, crossing inequality | |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | yes | yes: (a) at W({a,b}) = ‖a−b‖ | |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes | yes: minimax lemma for means | |
| 2.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes, head of its pull request | yes: API "Pull-backs and multiples" | |
| 7.1 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes: local price at w_p | |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.1 | yes | yes: joint convexity | |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.2 | yes | yes: w_p = V₁ on convex C | |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3 | yes | yes: compactness, minimal elements, homogeneity | |
| 10.1 | PadicFunctionalAnalysis §1.5 | yes, this pull request | yes: descent of max-norm distances | supplier addition |
| 11.1 | ClassicalErgodicTheory §0.6 | yes, main | yes: Radon probabilities, weak-* compactness | |
| 11.1 | AmenableGroups §9.2 | yes, main | yes: Markov–Kakutani for commuting maps | |
| 13.2 | ConvexAnalysisAndDuality §3.9 | yes, this pull request | yes: tilt lemma; its group form is the library's sublinear_groups | supplier addition |

- Source locators: the 15 sampled targets and the headlines, against 53 files of OAI26lib at 25d68c0. Every named declaration was found, among them Rules.split, Fold/Crude/Split, Book.rate, Anchor, fence_flat, fence_square, Fence, exit_zero, Base.certified, reduction, square, chord, Family.cat, anchor_exists, OrbitCone.extract, Climate.arithmetic, probe, balance, correct and Anchor.thermal. Also checked: ACT, 8 locators (pp. 6, 12, 20–25); OAI26RHE, 5 locators (pp. 124–127, 157); FritzVS2 Theorem 2.4 (p. 10). The README flags no locator as unverified.
- Library declarations: 36 Mathlib and Tau Ceti names cited by the README elaborated with `#check` at the pins. The two instances 14.1 relies on (a finite measure inner regular for compact sets on a T2 space is regular, and a finite regular measure is inner regular for compact sets) are found by `infer_instance`. Read in full: Mathlib `NumberField.FinitePlace.norm_embedding` and Tau Ceti `NumberField.FinitePlace.relativeAbsValue`, `NumberField.FinitePlace.localDegree`, `TauCeti.GlobalNumberFields.normAbs` and `TauCeti.softMaximum`.
- Cross-roadmap citations resolved: 29 rows above, against main and the open heads 571f6d5 (ArithmeticTensorPricesPartII), d367250 (ArithmeticTensorProductFormula) and 36ed10d (PlanarPricesInPositiveCharacteristic). The board packages named for comparison (ArithmeticTensorProductFormulaPartII, GaussianModelsFromPlanarPrices) and as consumers (Parts IV, V, VIII, IX and X) exist.
- Automatic checks: the full gate passed with every counter at 0 (gaps, depcheck, section-check, outside-folder, sorry-data, set_option, …). Dependency check: `depcheck: 76 roadmaps, 269 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`. Supplier-gap check: 0.
- Elaboration: `lake env lean` on Suggested.lean gives only the four `declaration uses sorry` warnings (lines 264, 286, 494, 509). The elaborated types of all 43 declarations were compared with the README, and none has lost a binder. The one-tactic probe (simp, rfl, infer_instance, trivial, aesop) closes none of the four theorems. A downstream probe elaborates; it builds the ℂ-family's infinite component as a `CoeffField` and derives (AP) at d = 2 from 15.3(d).
- Filed text: 16 sections compared; departures: none (PlanarPricesInPositiveCharacteristic §4(a), (b) followed to its present §§1.2, 1.4, 5.1–5.3; ArithmeticTensorProductFormulaPartII §§3–4, later in the order, stated here as 3.2 and 6.1; the five additions carried as ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5, ConvexAnalysisAndDuality §3.9, and 5.2 and 11.1 here; beyond the filed text: 1.4, 3.2–3.3 at every (S, W) and tariff with the filed normed-space form as a special case, 15.2(c), 15.3(d), the Lean statements).
- Metadata: `topic = "math.NT"` with `core = true`, which is correct for a number-theory roadmap.

Downstream use: 14.1 (thermal families from an anchor; README Summary; consumers Parts V and IX), 9 clauses: number field → Mathlib `NumberField`; E → Mathlib finite-dimensional inner product space; exact price → ArithmeticTensorProductFormula §2.3, `IsExactPrice`; anchor → 4.1–4.2, `IsAnchor`, `HasAdelicHeightInequality` (Tau Ceti `Place`, `placeAbv`, `weight`, `tensorNorm`); family dense at infinity → 1.1, `CoeffField`, `CoeffFamily.DenseAtInfinity`; t > 0 → hypothesis; space of prices → 1.3–1.4, `PriceSpace`; compatibility → 1.2, `IsCompatible`, `CostsAtMost`; thermal family → 1.3, `IsThermalFamily` (Mathlib `Measure.Regular`, `Measure.support`, `Integrable`, `HasSum`).

Downstream use: (AP) at d given (F_d) (15.2(c), the filed end use), 5 clauses: totally complex K → Mathlib `NumberField.IsTotallyComplex`; ℝ^d → Mathlib `EuclideanSpace`; the flat (F_d) → 2.1 on ArithmeticTensorPricesPartII §8.4, with no Lean carrier at the pins, as the docstring says; the ℂ-family → 1.1 (a probe statement builds its infinite component as a `CoeffField`); thermal family → 1.3, and at d = 2 → 15.3(d) in Lean.

Downstream use: 8.1 (consumer Part X), 4 clauses: commutative monoid → Mathlib `CommMonoid`; p ≥ 0, p(1) = 1 and growth → hypotheses; p-dominated → `IsDominated`; homomorphism → Mathlib `MonoidHom`.

Overlap check: read ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPrices (main, and the heads of the pull requests adding ArithmeticTensorProductFormula and PlanarPricesInPositiveCharacteristic, which add §§8.6, 8.7 and 9.4 but no §11.4); sums of prices: ArithmeticTensorProductFormula §4.3(f) for scored prices at full tariffs (owner Part I) and 3.3 here for unscored prices at every tariff, different statements compared in 3.3; minimal homogeneous dual-test prices: owner PlanarPricesInPositiveCharacteristic §5.3, which 6.2 cites, adding only non-emptiness over K; nothing else shared.

Source independence: 9 passages compared with 4 sources (OAI26lib, ACT, OAI26RHE, FritzVS2). The longest shared run is 11 words (ACT line 284), the noun phrase that names the laws of ACT Theorem A.1, kept in 16.1(a) to identify the object compared; the rest is compressed restatement. Largest share: OAI26lib, 95 of 112 locators. Contents compared with ACT's contents (Sections A1–A10) and the library's folder tree: independent; the layer order is the one the Needs lines force.

Research link: Layers 4–15 restate the OpenAI collection's (2026) formal route from flats over ℚ to arithmetic tensor prices, which its manuscripts ACT (2026, Theorem A.1) and OAI26RHE (2026, Theorem 3.27) state on the way to the Riemann hypothesis for elliptic curves over ℚ; no refereed source states the headlines; rests on the README and the sources read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests: the headlines 3.2(i), 8.1, 14.1 and 15.3(d), and anchors, thermal families and flats, are carried by openai/math's Lean library (OAI26lib). Field: number theory, math.NT. No cited author or repository owner matches CBirkbeck.

## Not verifiable

- Whether Rules.split, OrbitCone.extract, anchor_exists and Anchor.thermal are closed terms: the library was read as text at 25d68c0, not built.
- The Summary's claim that the collection's formal proofs of the three end goals take its modular prices as a hypothesis, and that these arithmetic statements enter order ≤ rank: those files of openai/math were not opened.
- The consumers' clause citations: Parts IV, V, VIII, IX and X are board packages at the filed-text stage.
- The T2 routes of 5.2, 5.3, 6.3, 10.1 and 13.2(i) were checked only against the statements of the files they name.

## Source issues

- none

## For the human reviewers

- `CoeffField`, `IsCompatible`, `IsThermalFamily`, `IsAnchor`, `IsDominated` and `exists_isDominated_monoidHom` follow, field by field and under new names, the Apache-2.0 library openai/math: lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean (Coeff, Compatible, Thermal), T/Exact/Anchor.lean (Anchor) and ExtendedRiemannHypothesis/Price/Envelope/Extract.lean (OrbitCone, extract).
- 15.3(d) and its Lean headline rest on ArithmeticTensorPricesPartII §8.4(d), whose route rests on inputs stated there with locators only; the filed text (§2 Remark, board issue 40701) kept this part free of it, and the triage added 15.3.
