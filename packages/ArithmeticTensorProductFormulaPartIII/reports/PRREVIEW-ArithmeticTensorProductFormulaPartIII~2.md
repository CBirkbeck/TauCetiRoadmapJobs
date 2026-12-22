# Review of ArithmeticTensorProductFormulaPartIII (pull request #7833 at 0bce930)
**Verdict:** accepted

**Summary.** Accepted with no finding. The one change since the last review, the Check of 4.3 over ℚ(√2), is correct (arch(T) = 1/2 against 1/4 for the weighted reading); the four Lean headlines state what the README states and agree with the collection's theorems, the fifteen sampled locators were found as cited, and every supplier section cited states what is used. Three small corrections and one format note remain, none blocking; two of the corrections and the note were raised last round and are unchanged. Three facts are left for the human reviewers.

Earlier remarks, at this head:

- C01 of the last review (3.2 and LargeDeviations §6.1): not repaired; lines 242, 283 and 1102 are unchanged. Raised again as C01.
- C02 of the last review (the description's sentence on consumers): not repaired; the description is unchanged. Raised again as C02.
- N01 of the last review (the module docstring's list): not repaired; `Suggested.lean` is unchanged. Raised again as N01.

## C01 — 3.2 lists LargeDeviations §6.1 as the supplier of a count of types that the section does not state

An implementer who follows the Needs line of 3.2 (line 242), its Dependencies (line 283) or the supplier contract (line 1102) looks in LargeDeviations §6.1 for "at most (n + 1)^|I| types of words of length n over I" and does not find it. That section states the method-of-types bounds on a type class and Sanov's theorem for a finite alphabet; a count of types, at most (n + 2)^|α| for samples of size n + 1, appears only inside its proof route. Route step 2 of 3.2 (line 236) already proves the count it needs in one line, by injecting the types into {0, …, n}^I, and says that the stated targets of that section are not used. So the edge ties 3.2 to a section from which it takes nothing.

One option is to drop LargeDeviations §6.1 from the Needs line of 3.2, its Dependencies sentence, the contracts and the Summary's list of suppliers (line 13), keeping the sentence of the route as a comparison. The other is to keep the edge and say on the contract line that the count is proved in the route.

## C02 — The description names no prerequisite, and says everything not on main is a consumer, while three suppliers are roadmaps that only open pull requests add

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README's Needs lines cite ArithmeticTensorProductFormula (§§1.3, 2.1–2.4, 3.1, 3.2), ArithmeticTensorPricesPartII (§§1.2, 4.1, 6.1, 6.2, 8.4, 9.0) and PlanarPricesInPositiveCharacteristic (§§1.2, 1.4, 5.1–5.3). None of the three is on main: they are added by the open pull requests #7719, #6991 and #7654. They are prerequisites, and the paragraph that opens "Dependencies (the roadmaps the README cites by name and section, …)" promises a list it does not give. The sentence is also false for five further roadmaps: ArithmeticTensorProductFormulaPartII and GaussianModelsFromPlanarPrices are named only for comparison and terminology, and the three end-goal roadmaps are named as end goals which, as Downstream consumers says, do not cite the family.

Suggested text: "Prerequisites not on main: ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic, each added by an open pull request. The other suppliers are on main. ArithmeticTensorProductFormulaPartIV, V, VIII, IX and X are consumers. ArithmeticTensorProductFormulaPartII, GaussianModelsFromPlanarPrices and the three end-goal roadmaps are named only for comparison or as end goals."

## C03 — The description's validation line says the diff outside the folder has no path, while the pull request changes five files in three other folders

The Validation paragraph ends by saying that the diff outside the roadmap's folder has 0 paths. Against main the pull request also changes `TauCetiRoadmap/ArithmeticTensorPrices/README.md` and `Suggested.lean` (§11.4 and `AdelicHeightInequality`), `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` and `Suggested.lean` (§3.9 and `le_of_forall_sum_sub_le`) and `TauCetiRoadmap/PadicFunctionalAnalysis/README.md` (§1.5). The paragraph "Supplier additions" names the three folders, so the two sentences disagree. Suggested ending: "outside the folder the diff has only the supplier additions named above: three new sections and the Lean statements of two of them."

## N01 — The module docstring's list of restated Part I definitions leaves out `mapData` and `powData`

Both restate the push-forward and the power of data of ArithmeticTensorProductFormula §3.1, whose Lean file declares them under the same names with the same bodies. The docstring (lines 20–24) presents `mapData` as this file's own and does not mention `powData`; README line 41 does the same. Adding both to the list, with §3.1, would make it complete.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 coefficient fields, three families | ℚ(i) above 2; √2 over ℚ₂(i); ℚ in ℂ; library Coeff, completion, big | normalised ‖1+i‖ = 2^(−1/2) ≈ 0.707107, Mathlib's 1/2; spectral 2^(−1/2) vs (1/4)^(1/2) = 1/2; closure ℝ ≠ ℂ | holds | none |
| 2.1 flats, pull-backs | one-point space; dilation by 2; constant map; line in plane | zero price has d = 0; wire pseudometric 2‖a−b‖, c = 1/2 restores; zero price; 3·log₂ q | holds | none |
| 3.2(i) / `split_and_fold_of_crude` | ℓ² size, λ = 1, one site; I = ∅; Crude with w < 0 | ρ = 1/2; Fold(1): ln 2 ≤ ln 2; Fold(1/2): 0.693147 > 0.346574 fails; both sides −∞; T₂ = 0 forces w ≥ 0 | holds | C01 on its Needs line |
| 3.3(ii) | tags on I^s, m = \|I\|; x = (0,0), d = 1 | covector norm m^(\|s\|/2), charge \|s\|·c_C·ln m; soft₁ = 0.693147 = soft₀ + ln 2 | holds | none |
| 4.1 / `HasAdelicHeightInequality` | Q ≡ −∞, K = ℚ, s = {∞, 2}; Z = 0; n = 0 | a ≡ −1 gives Σ n_v·a_v = −2 < 0; a_v = ln‖T‖_v gives sum ≥ 0; 0 • ⊥ = 0, harmless | holds | none |
| 4.2 / `IsAnchor` | g = 0; f = g; wire E_ab(q); library Anchor | bounds of 1.4 both 0, equality; 2·H° both sides; triangle inequality × ln q; height field with a_v = b_v/t | holds | none |
| 4.3 comparisons, changed Check | ℚ(√2), T = (1,1); ℚ, T = (1,1); obstruction at (α, γ) | n_w = 1/2, ‖T‖_w = √2: Σ n_w·a_w = 1/2 = arch(T); weighted reading 1/4; over ℚ both 1/2; −α ≥ 0 contradiction | holds | none |
| 5.1 square devices | E = {0}; E = ℝ²; library Outline, Good, Square | no two points at distance 1, no outline; equals ArithmeticTensorPricesPartII §9.0; four clauses match | holds | none |
| 5.2 composition of spans | J = 1, 𝒜 = {(1, x)}; V not live; c > 0 vs every c | x^⊗n tests itself at entropy 0; hypothesis forces x = 0; larger precision is stronger, so equivalent; library Laws.splice identical | holds | none |
| 6.1 CN inequality | ℓ¹ square, t = 1/2; Euclidean o = (1−t)x + ty; t = 0 | 4 > 1/2 + 1/2 − 1 = 0 fails; equality; d(o,z)² ≤ d(x,z)² | holds | none |
| 6.2 minimal flats homogeneous | label at (0,0), (1,0), (0,1), then ×3; r = 0; E = {0} | (2+√2)/2 ≈ 1.707107, 5.121320 = 3 × 1.707107; 0 = 0·H; only the zero price | holds | none |
| 7.2 anchors from flats | E = {0}; rate −1 bit; library anchor_exists | zero price is an anchor, Z = 0 forced; −ln 2 ≈ −0.693147; assumes Nontrivial E and a seed over ℚ | holds | none |
| 8.1 / `exists_isDominated_monoidHom` | p(gⁿ) = (2ⁿ+1)/2; 2^(n²); p ≡ 0; p(gⁿ) = 0 for n ≥ 1 | (2ⁿ−1)(2^m−1) ≥ 0, q(g) = 2; ratio 2^(2m+1) unbounded; q ≡ 0, q(1) ≠ 1; q(g) = 0 | holds | none |
| 10.1 extraction | T = 0; T = x on one element, A < 0; library candidate_for | Z = 0, both −∞; Z = 0 forced, t·ln\|x\|_v < A + B < B; s = {0} ∪ supp L, w > pad + 2c | holds | none |
| 11.1 invariant probability | X a point; −1 ∈ S; PSL₂(ℤ) on the projective line; X = ∅ | point mass; no probability; fixed pairs (1±√5)/2 and (3±√5)/2 disjoint; 0 ∈ S excludes it | holds | none |
| 11.2 cloud, climates | integral T at finite v; unit | q_v ≤ H + t·ln‖T‖_v ≤ H, surplus ≤ 0; n_v·(0 − 0) = 0; library Climate has the four fields | holds | none |
| 12.1 summability | ℚ(i), x = (1+i)/3; T = (1/2) over ℚ | −0.752039 − 0.346574 + 1.098612 ≈ 0; −t·ln 2 + t·ln 2 = 0 | holds | none |
| 13.2 parity probe | \|I\| = 1, n = 1; n = 0; bit positions | t·ln√2 = 2t·ln√2 − (t/2)·ln 2; equality by law (5); x_i + loc(touch_i(y)) = loc(y+1) | holds | none |
| 14.1 / `exists_isThermalFamily` | K = ℚ; continuity bound T = (3,4), T′ = (3,0); dim E = 0 | completions dense, ℂ-family not; \|5 − 3\| = 2 ≤ 4; anchor exists trivially, statement still applies | holds | none |
| 15.2 (AP), (BAP) | ℚ(i); d = 1; library TargetAPI | totally complex, both families dense; outside (AP); instance uses anchor, thermal, completion_dense, big_dense | holds | none |
| 15.3(d) / `exists_isExactPrice_isThermalFamily_of_finrank_le_two` | ℚ(√−3), ℝ²; probe statement at E = ℝ² | ℂ-family dense; probe elaborates from the theorem with `by simp` for both dimension bounds | holds, on ArithmeticTensorPricesPartII §8.4(d) | none |
| 16.2 Euclidean product formula | upper bound and product inequality over K; units | finite terms ≤ 0, infinite terms ≤ n_v·t·ln‖T‖_v, sum t·h_∞; λ·log₂ = λ·ln / ln 2 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.4, 9.1 | ArithmeticTensorProductFormula §2.1 | yes, head of #7719 | yes: tariffs, c_C, charge, ‖·‖_C, ‖·‖_op, cold tariff | |
| 1.2, 1.4, 3.1, 4.1, 4.3, 13.1 | ArithmeticTensorProductFormula §2.2 | yes | yes: layouts, separation and gluing, products, atoms, local matrices | |
| 1.2–1.4, 3.1–3.3, 4.2, 7.1, 9.1, 9.2, 10.1, 12.1, 13.2, 14.1 | ArithmeticTensorProductFormula §2.3 | yes | yes: laws (1)–(6), exact prices, the topology | |
| 4.3, 7.1 | ArithmeticTensorProductFormula §2.4 | yes | yes: the nonarchimedean dictionary, both directions | |
| 1.3, 3.3, 7.1, 9.2, 13.2 | ArithmeticTensorProductFormula §1.3 | yes | yes: w = V₁, w({x, y}) = ‖x − y‖, isometries | |
| 3.1, 3.3, 9.2, 13.1 | ArithmeticTensorProductFormula §3.1 | yes | yes: views, push-forward, powers | |
| 3.1–3.3, 9.2, 10.1 | ArithmeticTensorProductFormula §3.2 | yes | yes: expansions | |
| 3.2 | LargeDeviations §6.1 | yes, main | only inside its proof route | C01 |
| 4.3 | ArithmeticTensorPrices §8.3 | yes, main | yes: flexible prices | |
| 4.3 | ArithmeticTensorPrices §11.1 | yes | yes: both predicates | |
| 4.3 | ArithmeticTensorPrices §11.4 | yes, this pull request | yes: the predicate and both implications | supplier addition |
| 5.3, 11.3, 12.1 | ArithmeticTensorPrices §2.1 | yes | yes: product formula, sign for algebraic integers | |
| 7.1 | ArithmeticTensorPrices §9.2 | yes | yes: (c) moving a leg | |
| 2.1, 5.1, 5.2, 5.3, 6.1, 6.2, 6.3, 7.1, 15.3 | ArithmeticTensorPricesPartII §8.4 | yes, head of #6991 | yes: definitions, (a)–(d), route step 5; the composition of spans is not there | stated here as 5.2 |
| 5.1, 5.3, 6.3 | ArithmeticTensorPricesPartII §9.0 | yes | yes: outlines, devices, square devices, (b), (c) | |
| 6.1, 6.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes: the four class properties; route step 2 with the same fraction convention | |
| 6.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes: Busemann convexity, crossing inequality | |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | yes | yes: (a) at W({a, b}) = ‖a − b‖ | |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes | yes: the minimax lemma for means | |
| 2.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes, head of #7654 | yes: API "Pull-backs and multiples" | |
| 7.1 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes: local price at w_p | |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.1 | yes | yes: joint convexity along fractions | |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.2 | yes | yes: w_p = V₁ on convex C | |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3 | yes | yes: (a) compactness and minimal elements, (c) homogeneity | |
| 10.1 | PadicFunctionalAnalysis §1.5 | yes, this pull request | yes: descent of max-norm distances | supplier addition |
| 11.1 | ClassicalErgodicTheory §0.6 | yes, main | yes: Radon probabilities, compactness, push-forward | |
| 11.1 | AmenableGroups §9.2 | yes, main | yes: Markov–Kakutani for commuting affine maps | |
| 13.2 | ConvexAnalysisAndDuality §3.9 | yes, this pull request | yes: the tilt lemma on abelian groups | supplier addition |

- Source locators: the 15 sampled targets against 26 files of OAI26lib at 25d68c0, with the declarations Coeff, Coeff.tariff, completion, big, Cost, Compatible, Thermal, ArithmeticPrices, BigArithmeticPrices, actual, completion_dense, big_dense, anchor, TargetAPI, API, Price.d, Price.pull, Anchor, Fence, Outline, Good, Square, Device, Laws.splice, Base, Homog, base, Base.homog, exists_fence, extend_field, anchor_exists, OrbitCone, extract, step, find, candidate_for, Climate, exists_climate, Climate.arithmetic, Anchor.thermal; ACT, 8 locators (pp. 6, 12, 20–25); OAI26RHE, 5 locators (pp. 124–127, 157); FritzVS2 Theorem 2.4 (p. 10). All found as cited. The README flags no locator as unverified.
- Library: `lake env lean` on `Suggested.lean` gives only four `declaration uses sorry` warnings (lines 264, 286, 494, 509). `#check` of the theorems and predicates shows every binder of the README statements. Tau Ceti `relativeAbsValue` and `localDegree` located in `NumberTheory/NumberField/PlacesOver`.
- One-tactic probe: `simp`, `rfl`, `infer_instance`, `trivial`, `aesop`, `exact?` close none of the four theorems. Nothing is padding.
- Cross-roadmap citations: 28 rows above, against main and the heads 571f6d5 (#6991), d367250 (#7719), 36ed10d (#7654), all unchanged since the last review; ArithmeticTensorProductFormulaPartII at b5ce270 (#7877) cites this roadmap's §§3.2(i), 3.3(ii) and 6.1(a), which exist with those statements.
- Automatic checks: all passed. Dependency check: `depcheck: 77 roadmaps, 276 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`. Targeted build and supplier-gap check: passed.
- Filed text: 16 sections compared; departures: none. PlanarPricesInPositiveCharacteristic §4(a), (b) is followed to its present §§1.2, 1.4, 5.1–5.3; ArithmeticTensorProductFormulaPartII §§3–4, later in the order, are stated here as 3.2 and 6.1; the five additions are ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5, ConvexAnalysisAndDuality §3.9, and 5.2 and 11.1 here. Beyond the filed text: 1.4, 3.2–3.3 on every (S, W) with the filed normed-space form as a case, 15.2(c), 15.3(d), the FritzVS2 comparison, the Lean statements.
- Metadata: `topic = "math.NT"`, `core = true`, right for number theory.

Downstream use: 14.1 (thermal families from an anchor; Summary; consumers Parts V and IX), 9 clauses: number field → Mathlib `NumberField`; E → Mathlib inner product space, finite-dimensional; exact price → ArithmeticTensorProductFormula §2.3, `IsExactPrice`; anchor → 4.1–4.2, `IsAnchor`, `HasAdelicHeightInequality`; family dense at infinity → 1.1, `CoeffFamily.DenseAtInfinity`; t > 0 → hypothesis; space of prices → 1.3–1.4, `PriceSpace`; compatibility → 1.2, `IsCompatible`; thermal family → 1.3, `IsThermalFamily`.

Downstream use: (AP) at d given (F_d) (15.2(c), the filed end use), 5 clauses: totally complex K → Mathlib `NumberField.IsTotallyComplex`; ℝ^d → Mathlib `EuclideanSpace`; (F_d) → 2.1 on ArithmeticTensorPricesPartII §8.4, no Lean carrier at the pins, as the docstring says; ℂ-family → 1.1 (a probe builds its infinite component as a `CoeffField` from `NumberField.InfinitePlace.norm_embedding_eq`); thermal family → 1.3; at d = 2 → 15.3(d) in Lean.

Downstream use: 8.1 (consumer Part X), 4 clauses: commutative monoid → Mathlib `CommMonoid`; p ≥ 0, p(1) = 1, growth → hypotheses; p-dominated → `IsDominated`; homomorphism → Mathlib `MonoidHom`.

Overlap check: read ArithmeticTensorProductFormulaPartII (#7877), ArithmeticTensorProductFormula (#7719), ArithmeticTensorPricesPartII (#6991), PlanarPricesInPositiveCharacteristic (#7654) and ArithmeticTensorPrices (main and #7719). The CN inequality for classes of pseudometrics: owner this roadmap, 6.1; Part II cites it. Folding and direct sums: 3.2 here for books at a tariff with law (6), Part II §3.4 for crude prices without law (6); different statements that agree only at a nonarchimedean tariff, and both READMEs say so. Flats, anchors, thermal families: Part I's scope leaves them to this part. Nothing else shared.

Source independence: 8 passages compared with 4 sources (OAI26lib, ACT, OAI26RHE, FritzVS2): 1.1, 1.3, 4.1, 5.2, 8.1, 11.2, 16.1 and 16.2 against their locators. None reproduces a sentence; 16.1(a) and 16.2(b) compress the theorems' clauses, keeping the noun phrases that name each law. Largest share: OAI26lib, 102 of 121 locators. Contents compared with the library's folder tree (Core, Exact, Coffer, Cube, Extract, Cloud, Parity) and ACT's Sections A1–A10: independent; the layer order is the one the Needs lines force (5.3 ← 5.2; 7.2 ← 5.3, 6.2, 6.3; 10.1 ← 8.1, 9.2; 14.1 ← 11.3, 12.1, 13.2).

Research link: Layers 4–15 restate the OpenAI collection's (2026) formal route from a flat over ℚ to arithmetic tensor prices, which its manuscripts ACT (2026, Theorem A.1) and OAI26RHE (2026, Theorem 3.27) state on the way to the Riemann hypothesis for elliptic curves over ℚ. No refereed source states the headlines. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests: the headlines 3.2(i), 8.1, 14.1, 15.3(d) and the notions anchor, thermal family, flat are carried by openai/math's Lean library. Field: number theory. No cited author or repository owner matches CBirkbeck.

## Not verifiable

- Whether the library's Rules.split, extract, anchor_exists and Anchor.thermal are closed terms: the library was read as text at 25d68c0, not built.
- The Summary's sentence that the collection's formal proofs of the three end goals take its modular prices as a hypothesis, and that the arithmetic statements enter order ≤ rank: those files of openai/math were not opened.
- The consumers' clause citations: Parts IV, V, VIII, IX and X were not read.
- The T2 routes of 5.3, 6.3, 10.1 and 13.2(i) were checked against the statements of the files they name, not their proofs.

## Source issues

- none

## For the human reviewers

- `CoeffField`, `IsCompatible`, `IsThermalFamily`, `IsAnchor`, `IsDominated` and `exists_isDominated_monoidHom` follow, field by field under new names, the Apache-2.0 library openai/math: lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean, T/Exact/Anchor.lean and ExtendedRiemannHypothesis/Price/Envelope/Extract.lean.
- 15.3(d) and its Lean headline rest on ArithmeticTensorPricesPartII §8.4(d). The filed text (§2 Remark, board issue 40701) says nothing in this part uses that statement; the planar corollary was added after filing.
- The README cites three roadmaps that are not on main (pull requests #7719, #6991, #7654), while the description's merge-order block says no open pull request must merge first.
