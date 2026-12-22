<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42122#issuecomment-7933549064 -->
Red team round 1 pass b (claude) of 85831cd

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources (ACT Theorem A.1, Lemmas A.6, A.11; OAI26RHE Theorem 3.27, Definitions 3.25, 3.44; FritzVS2 Theorem 2.4; OAI26lib Defs.lean Coeff/Thermal), none shared beyond forced formulas; largest share OAI26lib, about 45 of 70 locators; contents compared with the library's HeckeWeil/T folder order: independent, the layer order is the one the *Needs:* lines force (anchor ← height inequality ← square devices; thermal family ← climate ← candidates ← eigenvector lemma).

**Research link:** the headline 14.1 and the statements of 15.1–15.2 are the arithmetic tensor prices that OAI26RHE Theorem 3.27 (OpenAI, 2026) uses toward the Riemann hypothesis for elliptic curves over ℚ, and that ACT Theorem A.1 (OpenAI, 2026) states for the plane; README Summary and 16.1–16.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments, the OpenAI mathematics collection…") meets the tests of published and personal mathematics and of importance and fit for OAI26lib (HeckeWeil/T: Defs, Core/Direct, ThermalPrice/Eigenvector, Parity/Correction), which carries 3.2(i), 8.1 and 14.1; field: number theory and tensor analysis; no author name matches CBirkbeck.

**Summary.** No finding. One small correction and three format notes, none blocking. The three Lean headline statements (3.2(i), 8.1, 14.1) say what the README says, at the README's generality. Their definitions agree with Part I's own `Suggested.lean` (#7719 head), and an anchor exists in dimension 0, so the thermal-family statement is not vacuous. Every supplier section cited exists at the head it is cited from and states what is used. All locators into ACT, OAI26RHE and FritzVS2 hold. The three supplier additions are true, are placed at the next free id, and do not duplicate anything in the tree.

## C01 — Three of the named downstream consumers exist nowhere

In "Downstream consumers" (lines 1030–1032), Parts VIII, IX and X are each said to use particular layers and sections of this roadmap ("ArithmeticTensorProductFormulaPartIX uses Layers 1 and 2 with 2.1(i), the adelic height inequality of 5.3, 7.2(b) at K = ℚ, 14.1, and Layers 15 and 16"). No roadmap of any of these three names is on main, in an open roadmap pull request, in the merge order or among the board's packages: the family's packages stop at Part VII, and Parts IV–VII hold only filed text. A reader therefore cannot check these uses. The Part IV and Part V lines can be checked, and they match the filed texts of those parts: Part IV cites "Part III §2", and Part V cites §§1, 2, 3(ii), 7(b) and 14. The smallest change would be to say that Parts VIII–X are planned, for example "The planned Parts VIII–X are to use …", or to drop those three lines until the roadmaps exist.

## N01 — Needs lines name a whole layer for one added section

The *Needs:* lines of 4.3 (line 328), 10.1 (line 668) and 13.2 (line 832) cite "ArithmeticTensorPrices Layer 11 (…)", "PadicFunctionalAnalysis Layer 1 (…)" and "ConvexAnalysisAndDuality Layer 3 (…)". In each case only the added section (§11.4, §1.5, §3.9) is used, and the Dependencies paragraphs already cite those ids. Citing the ids on the *Needs:* lines as well would keep the two lists the same. No cycle results either way.

## N02 — A cited Mathlib name is deprecated at the pin

Section 1.1 and the Mathlib contracts cite `NumberField.InfinitePlace.Completion.denseRange_coe`. At the pinned Mathlib this name is deprecated (since 2026-10-30, Completion/InfinitePlace.lean) in favour of `AbsoluteValue.Completion.denseRange_coe`. Citing the current name would avoid pointing readers at a deprecated alias.

## N03 — Locator commit of the library text

The References give OAI26lib at commit 25d68c0. The cached text of HeckeWeil/T/Defs.lean that I compared was fetched from the repository's `main` branch. The structures `Coeff`, `Compatible` and `Thermal` there match 1.1–1.3 clause by clause. Recording the fetched commit in `sources.toml` would make the locator reproducible.

## Declarations of Suggested.lean (all 42 read)

Context: `namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII`, `open scoped Classical`. The sections are Tariffs (`{K} [Field K]`), Layouts (`{ι}`), Books (`{K ι : Type} [Field K]`), Eigenvector, Width, and Places (`{K : Type} [Field K] [NumberField K]`). The elaborated types (scratch signatures) were compared with the README statements; no binder is lost. I did not run Lean: the brief makes this pass read-only, and the worker's elaborated signatures were used instead.

| declaration | README | instances / values computed | result |
|---|---|---|---|
| `Tariff`, `corr`, `charge`, `vecNorm`, `opNorm`, `coldTariff` | Part I 2.1 | identical, field by field, to Part I's Suggested.lean at #7719. Cold tariff: opNorm of A ≠ 0 is 1, since the ratios lie in {0, 1}; charge(1) = 0 | same |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice` | Part I 2.2–2.3 | identical to Part I. soft_1(0, 0) = ln 2; soft over the empty family = ⊥ for both w > 0 and w ≤ 0 | same |
| `ObeysRules` | 3.1 | `IsPrice` without `map_sum`. `move` checked against law (6): moving from a₀ to a gives the upper bound of 1.4 | sound |
| `mapData` | Conventions | (· + e) sees L at b − e. Along a non-injective f + g, a layout stays a layout: separation holds because every a lies over some b, and gluing holds sitewise | sound |
| `Crude`, `Fold`, `Split` | 3.1 | I = ∅: ⊥ ≤ soft(∅) = ⊥. All members zero: ⊥ ≤ ⊥ + ... | sound |
| `labelData`, `sharedLabel`, `rate` | 3.1 | labelData is a layout. ℓ² size at one site: value λ·ln √2, so rate λ/2, matching 3.3: W({a}) + c = λ/2 | sound |
| `split_and_fold_of_crude` | 3.2(i) | ℓ² size, λ = 1: ρ = 1/2, Fold at width 1 holds; T₁ = T₂ = (1): ln 2 ≰ (1/2)·ln 2, so Fold at 1/2 fails, as the conclusion allows. Entry size at a nonarchimedean C: ρ = 0, Split by max | true as typed |
| `IsDominated` | 8.1 | test a = −1, I = ∅ gives q ≥ 0. Idempotent monoid {1, e} with p(e) = 1/2: dominated cone {λ(1, 1/2) + μ(1/2, 1/2)}, q(1) = 1 gives q(e) ∈ [1/2, 1], and the homomorphism is q(e) = 1 | sound |
| `exists_isDominated_monoidHom` | 8.1 | doubling: q(g) = 2. p(g^n) = 0 for n ≥ 1: q(g) = 0 and the rate holds. {1, e} with p(e) = 2: q(e) = 1, p(e^n) = 2 < b^n for large n when b > 1 | true as typed |
| `width` | Part I 1.1 | {a}: 0. {a, b}: √(2π)·E(⟨g, a − b⟩)⁺ = ‖a − b‖ | same as Part I |
| `IsExactPrice` | Part I 2.3 | dilation and translation via `mapData` | sound |
| `placeAbv`, `weight`, `tensorNorm` | Conventions | relativeAbsValue over ℚ: (p^(−ef))^(1/ef) = 1/p. Weights over ℚ(i): 1 and 1. tensorNorm (1, i) at ∞ = √2 | sound |
| `powData`, `HasAdelicHeightInequality` | 4.1 | Q ≡ ⊥ violates it: Z = T^⊗n with a_v = −1 gives −2 over ℚ with s = {∞, 2}. Q(Z) + nδ ≤ n•Q(T) is the README inequality | sound |
| `IsAnchor` | 4.2 | dimension 0: H = 0 off zero satisfies every field (laws (1)–(6), dilation, and height via Z = 0), so the class is inhabited | not vacuous |
| `CoeffField`, `CoeffField.tariff`, `CoeffFamily`, `DenseAtInfinity` | 1.1 | match the library's `Coeff`/`Coeff.tariff` (Defs.lean, OAI26lib line 180–197) | sound |
| `PriceSpace` + 3 instances | 1.3, 1.4 | ⊥ off finite layouts. Topology induced by real values, as in the library's `coords` | sound |
| `CostsAtMost`, `IsCompatible` | 1.2 | match the library's `Cost`/`Compatible` | sound |
| `IsThermalFamily` | 1.3(d) | six clauses match the library's `Thermal` (lines 214–230) | sound |
| `exists_isThermalFamily` | 14.1 | hypotheses as in the README; E = 0 example above | true as typed (library theorem) |

No padding: every definition is used by one of the three theorems. No `set_option`, `lemma`, sorry'd data or `True`.

## Targets read and the adversarial pass (all 35 read)

| target | instances | values | result |
|---|---|---|---|
| 1.1 Checks | ℚ(i): ∞ and 1 + i | ‖(1, i)‖ = 1.414214. Mathlib norm of 1 + i = 1/2, whose square root is 0.707107 | correct |
| 1.2 Checks | composition; one-site continuity | ‖x‖^t → 0 | correct |
| 1.3 Check | x = 1 + i | t·ln √2 − t·ln √2 = 0 | correct |
| 1.4 bounds, Checks | (3, 4) flag on; 2-adic (3, 1/4); W = 0 | ln 4 ≤ ln 5 = price; soft_(1/2)(ln 3, ln 4) = ln 5; ln 4 = 1.386294; wire value in [0, (λ/2)·ln q] | correct |
| 2.1 Checks | dilation by 2; line | 2‖a − b‖; 3·log₂ q | correct |
| 3.2 Checks | ℓ² size | 0.693147 vs 0.346574 | correct |
| 3.3(ii) route | tag erasure | op norm m^(|s|/2), charge c_C·|s|·ln m | correct |
| 4.1 Checks | Q ≡ −∞, ℚ, s = {∞, 2} | −2 < 0 | correct |
| 4.2 Check | g = 0 | both 1.4 bounds are 0 at the trivial absolute value | correct |
| 5.2 Checks | J = 1; V with no nonzero member | entropy 0; x forced to 0 | correct |
| 6.1 Checks | ℓ¹: x = (0, 0), y = (1, 1), o = (1, 0), z = (0, 1) | 4 vs 1/2 + 1/2 − 1 = 0 | correct |
| 6.2 Check | triangle (0, 0), (1, 0), (0, 1) | V₁ = (2 + √2)/2 = 1.707107; ×3 = 5.121320 | correct |
| 7.1 Checks | wire | ln 2·‖a − b‖·log₂ q = ‖a − b‖·ln q | correct |
| 8.1 Checks | doubling; 2^(n²); p ≡ 0 | (2^n − 1)(2^m − 1) ≥ 0; ratio 2^(2m+1) | correct |
| 9.1 Check | (U, U), ℓ² | P(U) + (t/2)·ln 2 | correct |
| 10.1 Checks; A < 0 at ∞ with |X| > 1 | needs q(L, ιT) ≥ t·ln‖T‖₂ | follows from 8.1's rate at x₀: q ≥ lim (1/n)·p_w(T^⊗n) ≥ t·ln‖T‖₂ | sound |
| 11.1 Checks | PSL₂(ℤ): z ↦ (2z + 1)/(z + 1) | fixed points (1 ± √5)/2; the conjugate's are (3 ± √5)/2, disjoint | correct |
| 11.1 statement | S = {n·f} | the Dirac mass at argmax f; rational-to-real convex combinations by continuity | true |
| 11.3(i) route | δ = ε/2, a_v = b_v/t | Σ n_v·b_v ≥ 0, then ε → 0 | sound |
| 12.1 Check | x = (1 + i)/3 | −0.752039 − 0.346574 + 1.098612 = −0.000001 ≈ 0 (rounding) | correct |
| 13.1 Checks | n = 0; |I| = 1, n = 1 | bits at x₁, 2x₁; check g(0) | correct |
| 13.2 Checks and counting | |I| = 1, n = 1, ∞ | 0.346574·t on both sides. 2^(n^|I|)·2^((n+1)^|I| − n^|I|) = 2^((n+1)^|I|) | correct |
| 13.2(iv) support argument | each s separately | a nonnegative continuous function of integral 0 vanishes on the support, for each s; no countability needed | sound |
| 14.1 route and Check | (3, 4), (3, 0) | 2 ≤ 4 | correct |
| 16.2 derivation | weights over p sum to 1 | Σ_finite n_v·(H − E P_v) ≤ t·Σ_∞ n_w·ln‖T‖_w = t·h_∞ | correct |
| additions §11.4, §1.5, §3.9 | ℚ (1, 1); ℚ → ℚ₃; ℤ → ℚ_p; ℝ² with e₁, e₂ | arch = 1/2. Residuals 3 vs 1. \|1 − bp\|_p = 1. √2 − 1 = 0.414214 < 0.707107; the tilt route checked step by step: decrease, lower bound −φ(−z), passage of the premise | true |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1–3.3, 9.x, 14.1 | ArithmeticTensorProductFormula 1.3, 2.1–2.5, 3.1, 3.2 | yes (#7719) | yes | definitions match the Lean restatements |
| 2.1 | ArithmeticTensorPricesPartII §8.4 | yes (#6991) | yes | |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | yes (#6991) | yes | the definitions only: dual tests at precision and entropy, words over 𝒜, asymptotic spans, live sets; 5.2 states the composition that §8.4 does not |
| 15.3 | ArithmeticTensorPricesPartII §8.4 | yes (#6991) | yes | (d), a dual-test price on ℝ² with Euclidean wire pseudometric over every field of characteristic 0, which covers every number field K |
| 2.1, 6.2, 7.1 | PlanarPricesInPositiveCharacteristic §§1.2, 1.4, 5.1, 5.2, 5.3 | yes (#7654) | yes | §1.2 API "Pull-backs and multiples"; §5.3(a), (c) |
| 3.2 | LargeDeviations §6.1 | yes (main) | yes | |
| 4.3, 5.3, 11.3, 12.1 | ArithmeticTensorPrices §§2.1, 8.3, 9.2, 11.1 | yes (main) | yes | §2.1 gives the integral sign with finite places plus all infinite places |
| 4.3 | ArithmeticTensorPrices §11.4 (added) | addition | yes | next free id after 11.3 |
| 5.1, 5.3, 6.3 | ArithmeticTensorPricesPartII §9.0 | yes | yes | (b), (c), route steps 3 and 5 |
| 6.1, 6.3 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes | yes | the CN inequality is in §6.2 route step 2, unstated, as the README says |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | yes | yes | (a) |
| 7.1 | ArithmeticTensorPrices §9.2 | yes (main) | yes | (c), moving a leg raises the price by at most W({a, b})·log₂ q: the moving law (6) of the route's "A price" step |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes | yes | hypotheses: 0 ∈ S, sums, sup ≥ 0 |
| 11.1 | ClassicalErgodicTheory §0.6; AmenableGroups §9.2 | yes (main) | yes | |
| 10.1 | PadicFunctionalAnalysis §1.5 (added) | addition | yes | Layer 1 ends at 1.4 |
| 13.2 | ConvexAnalysisAndDuality §3.9 (added); §3.1 | addition; yes | yes | Layer 3 ends at 3.8 |

Dependency check output: `depcheck: 73 roadmaps, 265 edges, 0 problem(s)`.
Section check output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)`; `sections: 0 finding(s) against dc5b74c88388 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- 42 Lean declarations and 35 README targets read in full. The three supplier units and their two Lean files were read and checked by instance.
- 20 locators verified at their printed pages: ACT Theorem A.1 (p. 6), Lemma A.6 (p. 12), §A7 (p. 20), Lemma A.10 (p. 21), §A8 (p. 22), Lemma A.11 (p. 23), "Simultaneous selection" (p. 24), §A9 (p. 25); OAI26RHE Definition 3.25 (p. 124), Theorem 3.27 (p. 125), §3.2.1.2 (p. 126), "Recognizing the direct sum rule" (p. 127), Definition 3.44 (p. 157); FritzVS2 Theorem 2.4 (p. 10); OAI26lib Defs.lean (Coeff, Coeff.tariff, Cost, Compatible, Thermal, completion, big, ArithmeticPrices, BigArithmeticPrices).
- 60 Checks computed (table above). 20 sibling citations checked (table above). 15 pinned names opened, including `relativeAbsValue`, `localDegree`, `softMaximum` (log(Σ e^(βx))/β, 0 on the empty family), `finprod_normAbs_eq_one`, `FinitePlace.norm_embedding`, `support_mem_ae_of_regular`, `spectralNorm.nontriviallyNormedField` and `surjective_extensionEmbedding_of_isComplex`.
- Ownership: Suggested.lean's names lie in this roadmap's own namespace. Part I's same-named definitions are in `TauCetiRoadmap.ArithmeticTensorProductFormula`, so no fully qualified name is shared. The 3.2 and 6.1 statements that Part II (later in the merge order) also has are recorded by the package for the maintainers.
- Filed text: 16 sections compared (board issue 40701); departures: none. Generalisations (3.3 to every tariff and set of sites, with the Euclidean case kept; 15.3 added) and the additions' ids follow the accepted design and its report.

## Not verifiable

- Whether OAI26RHE Theorem 3.27 is for functionals over ℚ or over ℚ̄ (16.2 says ℚ̄). The text extraction loses overlines; the theorem's mention of places over p of every number field supports ℚ̄.
- The library files beyond Defs.lean: only that file is cached. The "Route detail" lines and the T2 statuses rest on the package's reading.
- Parts VIII–X (C01): not found anywhere on the board.

## Source issues

- none

Source independence: 9 passages compared with 4 sources (ACT Theorem A.1, Lemmas A.6, A.11; OAI26RHE Theorem 3.27, Definitions 3.25, 3.44; FritzVS2 Theorem 2.4; OAI26lib Defs.lean Coeff/Thermal), none shared beyond forced formulas; largest share OAI26lib, about 45 of 70 locators; contents compared with the library's HeckeWeil/T folder order: independent, the layer order is the one the *Needs:* lines force (anchor ← height inequality ← square devices; thermal family ← climate ← candidates ← eigenvector lemma).

Research link: the headline 14.1 and the statements of 15.1–15.2 are the arithmetic tensor prices that OAI26RHE Theorem 3.27 (OpenAI, 2026) uses toward the Riemann hypothesis for elliptic curves over ℚ, and that ACT Theorem A.1 (OpenAI, 2026) states for the plane; README Summary and 16.1–16.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments, the OpenAI mathematics collection…") meets the tests of published and personal mathematics and of importance and fit for OAI26lib (HeckeWeil/T: Defs, Core/Direct, ThermalPrice/Eigenvector, Parity/Correction), which carries 3.2(i), 8.1 and 14.1; field: number theory and tensor analysis; no author name matches CBirkbeck.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "85831cdb0ec392049acb80590bcc142615e324b9", "job": "RT-ArithmeticTensorProductFormulaPartIII~1b", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
