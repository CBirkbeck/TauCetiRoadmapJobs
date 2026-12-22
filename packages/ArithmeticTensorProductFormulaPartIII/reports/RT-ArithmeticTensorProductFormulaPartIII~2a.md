<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42122#issuecomment-7936842646 -->
Red team round 2 pass a (claude) of 978d1c0

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (ACT Theorem A.1 against 16.1(a); ACT Lemmas A.6 and A.11 against 16.1; OAI26RHE Theorem 3.27 and Definition 3.25 against 16.2; OAI26RHE Definition 3.44 against 4.3(i); FritzVS2 Theorem 2.4 against 8.1; the docstrings of `exists_isThermalFamily` and `exists_isExactPrice_isThermalFamily_of_finrank_le_two` against ACT Theorem A.1). Nothing is shared beyond formulas and phrases of five words or fewer that the mathematics forces. Largest share: OAI26lib, about 100 of about 130 locators. It is a code library with no table of contents, and its folders (Core, Exact, Coffer, Cube, Extract, Cloud, Parity) are split across the layers and recombined. The order of Layers 4–7 before 8–14 is forced by the *Needs:* lines (14.1 needs 11.3, which needs 4.2): independent.

**Research link:** the headline 14.1 and the statements 15.1–15.3 are the formal form of ACT Theorem A.1 (OpenAI, 2026) and of OAI26RHE Theorem 3.27 (OpenAI, 2026). By the README Summary, they enter that collection's route to the Riemann hypothesis and to order ≤ rank for elliptic curves over ℚ. This line rests on the README and on ACT and OAI26RHE, which I read.

**Scope:** in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: the headlines 3.2(i), 8.1, 14.1 and 15.1–15.3, and the notions of prices, anchors, flats and thermal families, are those of openai/math (lean/OAI/NumberTheory/HeckeWeil; preprints ACT, OAI26RHE). Field: number theory and analysis, passes. The authors are OpenAI; none matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: one small correction, no format note, none blocking. Every finding of round 1 is repaired at this head, or settled by a reason that holds, and no repair introduced an error. The new Lean headline `exists_isExactPrice_isThermalFamily_of_finrank_le_two` says what 15.3(d) says, at the README's generality. On this second pass I re-read all 1130 lines of the README, all 519 lines of `Suggested.lean`, the three supplier units and their two Lean files, and the filed text. I recomputed the Checks and ran the degenerate cases again, looking hardest at the classes round 1 did not cover: normalisation of the coefficient families, the measure-theoretic steps of 14.1, the placement of the Lean additions in their suppliers' files, and ownership against the board's packages. Only C01 survived.

## Round 1: finding by finding

| earlier remark | repaired passage at this head | state |
|---|---|---|
| a/F01 (P2): 15.3 is statable but absent, and the reason given for leaving it out was false | `Suggested.lean` lines 500–515: `theorem exists_isExactPrice_isThermalFamily_of_finrank_le_two … (hE₁ : 1 ≤ Module.finrank ℝ E) (hE₂ : Module.finrank ℝ E ≤ 2) : ∃ H : PriceFn K E, IsExactPrice H ∧ ∀ k : CoeffFamily K, k.DenseAtInfinity → ∀ (t : ℝ) (ht : 0 < t), ∃ μ, IsThermalFamily H k t ht μ`. The module docstring now says "Not statable at the pins: the anchors from a flat (README 7.2) and the arithmetic statements given flats (README 15.1 and … 15.2)" and lists the planar statement under "Stated here". README Conventions, "Formal statements": "Not statable at the pins: the anchors from flats 7.2(b) and the arithmetic statements given flats 15.1 and 15.2 … The planar statement 15.3(d) takes no flat as a hypothesis … so it is stated". 15.3 gains "Lean: `exists_isExactPrice_isThermalFamily_of_finrank_le_two`". | repaired. Tested on dim E = 1 (flat pulled back from (F_2) along t ↦ (t, 0)), on K = ℚ(√−3) with E = ℝ², and on K = ℚ(√2), whose ℂ-family is not dense at infinity and so falls outside the quantifier. Not vacuous: at x = 1 + i over ℚ(i), the upper bound together with the product inequality forces the gains t·ln √2 and −t·ln √2 exactly |
| a/C01: the count of types was cited from LargeDeviations §6.1, which has it only inside its route | 3.2, route step 2: "there are at most (n + 1)^|I| of them, since a type a has Σ_i a_i = n, so a ↦ a injects the types into {0, …, n}^I. This is the count of types that the route of LargeDeviations §6.1 uses (there for samples of size n + 1, at most (n + 2)^|α| types); its stated targets … are not used." The contract line was reworded the same way | repaired. LargeDeviations README line 758 has (n + 2) at sample size n + 1 |
| a/C02 = b/N02: a deprecated Mathlib name was cited | 1.1, the 1.1 *Needs:* line and the Mathlib contracts now cite `AbsoluteValue.Completion.denseRange_coe`. A grep finds no remaining `InfinitePlace.Completion.denseRange_coe` | repaired. Mathlib/Analysis/Normed/Field/WithAbs.lean has `denseRange_coe` in namespace `AbsoluteValue.Completion`, and the old name is a deprecated alias of it (Completion/InfinitePlace.lean) |
| a/C03 = b/C01: Parts VIII–X were named as users | "The planned Parts VIII–X of the family are to cite it as follows: … is to use …" | repaired |
| a/C04: soft_w was placed in Part I 2.3 | Conventions: "as in the Conventions of ArithmeticTensorProductFormula ("Units")"; the Lean module docstring reads "1.1, 2.1–2.3 and its Conventions (`soft`)" | repaired. Part I at its open head defines soft_w under "**Units.**" (its README line 29–31) |
| a/N01: FritzVS2's hypothesis 1 > 0 was missing | 8.1: "a preordered semiring with 1 > 0 and a power universal element" | repaired. FritzVS2 line 385, Theorem 2.4, printed p. 10 |
| a/N02: the title of a 7.2 Check was misleading | "*Dimension 0 needs no flat.*" | repaired |
| b/N01: the *Needs:* lines of 4.3, 10.1 and 13.2 cite a layer, not the added section | disputed in the repair: the section check cannot resolve sections that exist only as additions, and the Dependencies paragraphs already cite §11.4, §1.5 and §3.9 | settled; the reason holds |
| b/N03: the commit of the library text | disputed: `sources.toml` records the commit in `url`, `fetched_from` and `version_note` | settled; the reason holds |

No repair introduced an error. I compared the new theorem, the changed docstrings, the reworded 3.2 route, the renamed lemma and the reworded consumer lines with their README statements and with the pins.

## C01 — The extended family, built with the Mathlib declarations 1.1 cites, has the wrong normalisation at a finite place of local degree d_v > 1

An implementer who takes the spectral norm of the algebraic closure of Mathlib's `v`-adic completion, as the cited declarations do, does not get a coefficient field. In 1.1, the first bullet says that the norm of Mathlib's completion is |·|_v^(d_v) (`NumberField.FinitePlace.norm_embedding`, in Mathlib's `adicAbv` normalisation), and that its 1/d_v power is used. The third bullet, "*The extended family*", then takes "an algebraic closure of K_v (Mathlib `AlgebraicClosure`) with its spectral norm … whose norm extends that of K_v (`spectralNorm_extends`)". Mathlib's `spectralNorm.nontriviallyNormedField` and `spectralNorm_extends` extend the norm instance of K_v, which is the d_v-th power. Example: K = ℚ(i), v above 2, d_v = 2. Mathlib's spectral norm gives ‖ι(1 + i)‖ = 1/2, while a coefficient field at v needs |1 + i|_v = 2^(−1/2), which is the README's own second Check of 1.1. The spectral norm commutes with taking powers, so the repair is one clause: "with the 1/d_v power of its spectral norm (the spectral norm over K_v with the normalised norm of the first bullet)". This matters to (BAP), which is stated with this family.

## Verified sound

### Declarations of `Suggested.lean` (43 read; context and values)

Header: `namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII`, `open scoped Classical`. The sections are `Tariffs` (`{K : Type*} [Field K]`), `Layouts` (`{ι : Type*}`), `Books` (`{K ι : Type} [Field K]`), `Eigenvector`, `Width` and `Places` (`{K : Type} [Field K] [NumberField K]`). I compared the worker's elaborated signatures of all 43 declarations with the README. No declaration lost a binder its statement needs. I ran no Lean (this pass is read-only).

| declaration | context | README | instances, with values computed | result |
|---|---|---|---|---|
| `Tariff`, `corr`, `charge`, `vecNorm`, `opNorm`, `coldTariff` | `{K} [Field K]` | Part I 2.1 | empty X: `vecNorm` = 0, `opNorm` = 0. Cold tariff, A ≠ 0: entries of Ax have abv ≤ max abv(x), so the operator norm is 1. `charge 0 = ⊥`. ℓ² at (3, 4): 5 | agrees |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `mapData`, `soft`, `PriceFn` | `{ι}` | Part I 2.2–2.3, Conventions | finite X forces finite support: X ≅ ∏_a X/~a by separation and gluing. soft_1(0, 0) = ln 2; soft over ∅ = ⊥ for every w. `mapData (· + e)` of a non-layout is a non-layout | agrees |
| `ObeysRules`, `IsPrice` | `{ι}`, K | 2.3 laws (1)–(6) | law (3) at c = 0: ⊥ = ⊥ + P. Law (5) with u larger than the support: at a site of u off the support a block family has at most one nonzero member, so both sides equal that member's value | agrees |
| `Crude`, `Fold`, `Split`, `labelData`, `sharedLabel`, `rate` | Books | 3.1 | label at one site = (1, 1). ℓ² size λ = 1: rate 1/2. ρ ≥ 0, since the lower bound of 1.4 at a 0/1 tensor is 0 | agrees |
| `split_and_fold_of_crude` | explicit C, W | 3.2(i) | ℓ² size on two sites with W = 0: ρ = 1/2; Split at 1/2 holds by orthogonality of block supports; Fold at 3/2 holds by the triangle inequality. One site: Fold at 1/2 fails, ln 2 ≈ 0.693147 > 0.346574, as the Check says, and the theorem does not claim it | true as typed |
| `IsDominated`, `exists_isDominated_monoidHom` | `{M} [CommMonoid M]` | 8.1 | M = ℤ (as g^n), p(g^n) = 2^|n|: the tests at z → ±∞ give the dominated q(g^n) = 2^n for x₀ = g and q = 2^(−n) for x₀ = g⁻¹. Doubling: q(g) = 2. p(g^n) = 0 for n ≥ 1: q(g) = 0. q ≥ 0 by the test a = −1 with I empty, so b > q(x₀) forces b > 0 | true as typed |
| `width`, `IsExactPrice` | E `[BorelSpace E]` | Part I 1.1, 2.3 | {a, b}: √(2π)·E max(⟨g, a⟩, ⟨g, b⟩) = ‖a − b‖ | agrees |
| `placeAbv`, `weight`, `tensorNorm`, `powData` | `[NumberField K]` | Conventions | ℚ(i), v \| 2: `relativeAbsValue` gives (1/2)^(1/2) ≈ 0.707107 at 1 + i; n_v = 2/2 = 1; complex place: n = 1, ‖(1, i)‖ = √2 | agrees |
| `HasAdelicHeightInequality` | Places | 4.1 | Q ≡ ⊥, ℚ, s = {∞, 2}, a_v = −1: hypothesis holds with Z = T^⊗n, and the sum −2 < 0, so it fails, as the Check says. One element, x integral: Z = 0 forced, a_v ≥ ln\|x\|_v, Σ ≥ 0 | agrees |
| `IsAnchor` | E, K | 4.2 | wires: triangle inequality × ln q; g = 0: H° = 0 at legs at the origin (both bounds of 1.4 are 0) | agrees |
| `CoeffField`, `CoeffField.tariff`, `CoeffFamily`, `CoeffFamily.DenseAtInfinity` | K, v | 1.1 | `arch := v.isRight`; ultrametric required only at `.inl` | agrees |
| `PriceSpace` + 3 instances, `CostsAtMost`, `IsCompatible` | | 1.2–1.3 | the induced topology is injective (a price is ⊥ exactly at zero tensors and non-layouts), so Hausdorff; Z = ∅ in `inherit`: both sides ⊥ | agrees |
| `IsThermalFamily` | E, K | 1.3(d) | six clauses; `stationary` asks for some continuous τ with the formula, as the README says | agrees |
| `exists_isThermalFamily` | E, K | 14.1 | E = {0}: the zero-price anchor exists (7.2 Check), so the statement is not vacuous | true as typed |
| `exists_isExactPrice_isThermalFamily_of_finrank_le_two` | E, K | 15.3(d) | above (round 1 table); hE₁ is not needed for truth (dim 0 also holds) but matches the README | true as typed |

No padding: every definition feeds one of the four theorems. No `lemma`, `set_option`, sorry'd data or `True`.

### Targets (39 numbered sections and clauses read) and the adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 three families | ℚ(i), v \| 2 | Mathlib \|1 + i\| = 1/2, root 0.707107; (1 + i)² = 2i; spectral norm of Mathlib's K_v gives 1/2 | completions right; extended family | C01 |
| 1.2 Checks | A local, Z = ∅ and ≠ ∅ | ‖A ⊗ 1‖ = 0 and 1; exp P(x) = ‖x‖^t → 0 | sound | none |
| 1.3 Check | x = 1 + i | t·0.346574 − t·0.346574 = 0 | sound | none |
| 1.4 bounds and compactness | 2-adic (3, 4), (3, 1/4); flag on (3, 4); W = 0 | 0; ln 4 ≈ 1.386294; ln 4 ≤ ln 5 ≈ 1.609438 = soft_(1/2)(ln 3, ln 4); wire ∈ [0, (λ/2)·ln q] | sound | none |
| 2.1(i) and Checks | dilation ×2; constant map; line, wire 0–3 | 2‖a − b‖; 0; 3·log₂ q | sound | none |
| 3.2(i) | ℓ² size, one and two sites; entry size, nonarchimedean | above | sound | none |
| 3.3(ii) | tag erasure, \|s\| sites | (1, …, 1) has ℓ² norm √m per site, charge \|s\|·c·ln m; d/dw soft_w = entropy ∈ [0, ln m], so soft_(v+d) ≤ soft_v + d·ln m | sound | none |
| 4.1, 4.3 | Q ≡ ⊥; T = (1, 1) over ℚ; obstruction | −2; arch = 1/2; −α ≥ 0 false since α > 0 | sound | none |
| 5.2 | J = 1; V with no nonzero member | entropy 0; x forced to 0 | sound | none |
| 6.1(a) | Euclidean identity; ℓ¹ x = (0, 0), y = (1, 1), o = (1, 0), z = (0, 1); t = 0 | 4 > 0; d(o, z) ≤ d(x, z) | sound | none |
| 6.2 | triangle label, dilated ×3 | 1.707107; 5.121320 | sound | none |
| 7.1, 7.2 | wire; point; rates | ‖a − b‖·ln q; zero price exact; −0.693147 | sound | none |
| 8.1 | doubling; 2^(n²); p ≡ 0; Fritz witness | (2^n − 1)(2^m − 1) ≥ 0; ratio 2^(2m+1); q ≡ 0 not a hom; q(g) = 0 from both signs | sound | none |
| 9.1, 9.2 | burst ℓ²; label rate bound | √2·‖U‖; (w(s) + t/2)·ln 2 | sound | none |
| 10.1 | T = 0; x ∈ K^×, A ≥ 0 and A < 0 | Z = 0; Z = x^n; t·ln\|x\| < A + B < B | sound | none |
| 11.1(a) | X = {∗}; S ∋ −1; PSL₂(ℤ) | point mass; fixed points (1 ± √5)/2 and (3 ± √5)/2, disjoint | sound | none |
| 11.3 | one element; products over s ∪ s′ | Σ n_v·t·ln\|x\|_v ≥ 0; the extra finite terms are ≤ 0 | sound | none |
| 12.1 | x = (1 + i)/3 over ℚ(i); T = (1/2) over ℚ | −0.752039t − 0.346574t + 1.098612t ≈ 0; ∓t·ln 2 | sound | none |
| 13.1, 13.2 | n = 0; \|I\| = 1, n = 1; counting | probe (1, 1) at 2x₁; 0.346574·t both sides; 2^(n^\|I\|)·2^((n+1)^\|I\| − n^\|I\|) = 2^((n+1)^\|I\|) | sound | none |
| 14.1 route | regularity of the image measure | Regular ⇒ `InnerRegularCompactLTTop` (Mathlib/MeasureTheory/Measure/Regular.lean, the instance from `Regular`); `InnerRegularCompactLTTop.map_of_continuous`; finite on an R1 Borel space ⇒ regular (the instances there) | sound | none |
| 14.1 continuity Check | (3, 4), (3, 0) | 2 ≤ 4 | sound | none |
| 15.1–15.3 | ℚ(√2); ℝ via (F_2); ℚ(√−3) | as above | sound | none |
| 16.1, 16.2 | scalars; bits and nats | λ·log₂\|c\| = λ·ln\|c\|/ln 2 | sound | none |
| addition ArithmeticTensorPrices §11.4 | Z_v = 0; (1, 1) over ℚ; obstruction; Lean exponent | Σ n_v·log₂‖T‖_v ≥ 0; 1/2; −α ≥ 0 false. ‖E‖_w ≤ 2^(n·a_w) ⟺ ‖E‖_w^(n_w) ≤ 2^(n·β_w) and normAbs = \|·\|_v^(n_v) ≤ 2^(n·β_v), with β = n·a and n_v > 0 | sound | none |
| addition PadicFunctionalAnalysis §1.5 | ℚ → ℚ₃, T = (1, 0), U = (3, 1); ℤ → ℚ_p; pivot equality | 3 vs 1; \|1 − bp\| = 1; ‖c·u₁ + y‖ = max(\|c\|, ‖y‖) when y_(x₁) = 0 and \|u₁\| ≤ 1 = u₁(x₁) | sound | none |
| addition ConvexAnalysisAndDuality §3.9 | ℤ with \|·\|; ℝ² e₁, e₂; tilt steps | 2 ≤ 2, 0 ≤ 0; √2; √2 − 1 ≈ 0.414214 < 0.707107. The tilt is monotone in n, bounded below by −φ(−z), keeps additivity along w, and passes the slope premise to the limit | sound | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1–3.3, 7.1, 9.1, 9.2, 10.1, 13.1, 13.2, 14.1 | ArithmeticTensorProductFormula 1.3, 2.1–2.5, 3.1, 3.2 | yes (open head #7719) | yes | "Units" bullet at its line 29 |
| 2.1, 5.1, 5.3, 6.1, 6.2, 6.3, 7.1, 15.3 | ArithmeticTensorPricesPartII §8.4 | yes (open head #6991) | yes | (d): "Over every field K of characteristic 0 some dual-test price on ℝ² has the Euclidean distance as wire pseudometric" (its line 786) |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | yes (open head #6991) | yes | its definitions (its line 777): objects, live sets, dual-tested at precision c and entropy b, words of length n over 𝒜, asymptotically spanned. It does not state the composition of spans, which 5.2 says and states itself |
| 5.1, 5.3, 6.3 | ArithmeticTensorPricesPartII §9.0 | yes | yes | |
| 6.1, 6.3 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes | yes | |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | yes | yes | (a) |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes | yes | |
| 2.1, 6.2, 7.1 | PlanarPricesInPositiveCharacteristic §§1.2, 1.4, 5.1, 5.2, 5.3 | yes (open head #7654) | yes | |
| 4.3, 5.3, 7.1, 11.3, 12.1 | ArithmeticTensorPrices §§2.1, 8.3, 9.2, 11.1 | yes (main) | yes | 11.1 (main lines 737–751) has both predicates as 4.3 reads them |
| 4.3 | ArithmeticTensorPrices §11.4 (added) | unit under additions/ | yes | Layer 11 ends at 11.3; next free id |
| 10.1 | PadicFunctionalAnalysis §1.5 (added) | unit under additions/ | yes | Layer 1 ends at 1.4; the form follows 1.3–1.4 ("Target:", inline *Needs:*). The supplier's Lean file states only headlines of Layers 4–5, so no declaration is owed |
| 13.2 | ConvexAnalysisAndDuality §3.9 (added); §3.1 | unit; yes | yes | Layer 3 ends at 3.8; the form follows 3.8 (bold bullet with its Lean name, *Proof route.*, *Needs:*, **Checks.**) |
| 3.2 | LargeDeviations §6.1 | yes (main) | yes, in its route | as the repaired text says |
| 11.1 | ClassicalErgodicTheory §0.6; AmenableGroups §9.2 | yes (main) | yes | |

**Lean additions in their suppliers.** ArithmeticTensorPrices' `Suggested.lean` opens `TauCeti Filter IsDedekindDomain NumberField` before its namespace (its line 61). So, appended after its last line, the §11.4 definition resolves `InfinitePlace`, `GlobalNumberFields.Place`, `atTop` and `CoordTensor`, and it names `TauCetiRoadmap.ArithmeticTensorPrices.archNorm` in full. Its shape matches `HeightInequality` and `HasArchObstruction` there. `TauCeti.GlobalNumberFields.Place K` is `HeightOneSpectrum (𝓞 K) ⊕ InfinitePlace K` (Tau Ceti NumberTheory/NumberField/Global/Places/Basic.lean), so the `.inl`/`.inr` match is well typed. Neither `le_of_forall_sum_sub_le` nor `AdelicHeightInequality` is declared in its supplier already. The package report records that both elaborate appended to their suppliers.

**Gates.**

- `gate --depcheck … --movable … --pr 42122`: `depcheck: 74 roadmaps, 265 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- `gate --sections`: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)` and `sections: 0 finding(s) against 2f071e3d6c44 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Citation leads: PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 are this package's own additions. `CoeffFamily.DenseAtInfinity`, `CoeffField.tariff` and `Tariff.vecNorm` are declared in this `Suggested.lean`.

**Library names opened at the pins.** `relativeAbsValue` (Tau Ceti PlacesOver/Relative.lean); `localDegree_def` (PlacesOver/FinitePlace.lean); `Place`, `normAbs`, `finprod_normAbs_eq_one` (Global/Places/Basic.lean); `softMaximum_eq_zero_of_isEmpty`; Mathlib `FinitePlace.norm_embedding` (Completion/FinitePlace.lean, `‖embedding v x‖ = adicAbv K v x`); `AbsoluteValue.Completion.denseRange_coe`; `surjective_extensionEmbedding_of_isComplex`; `spectralNorm.nontriviallyNormedField`; `support_mem_ae_of_regular`; `InnerRegularCompactLTTop.map_of_continuous`. All exist.

**Ownership.** No open pull request changes this roadmap, and none drops an id it cites (overlap report, checked). The board package GaussianModelsFromPlanarPrices, later in the merge order, plans "flats" as tensor valuations, and the CN inequality for their pair distance (its design README, Summary). The Conventions of this README name that package's term and say it is a different object. Its CN statement overlaps 6.1 here. Since this roadmap is earlier, citing 6.1 is that package's task, not this one's. ArithmeticTensorProductFormulaPartII, also later, is named only as a comparison.

**Counts.** 43 declarations; 39 numbered targets and clauses; 3 supplier units and 2 Lean additions; 62 Checks and instances recomputed; 14 sibling citations checked (table); 10 locators re-verified against the texts in this pass: ACT Theorem A.1 (p. 6, ACT line 283), Lemma A.6 (p. 12, line 588), Lemma A.10 (p. 21, line 1061), Lemma A.11 (p. 23, line 1135), "Simultaneous selection" (p. 24, line 1213); OAI26RHE Definition 3.25 (p. 124, line 6307), Theorem 3.27 (p. 125, line 6342), "Recognizing the direct sum rule" (p. 127, line 6478), Definition 3.44 (p. 157, line 8045); FritzVS2 Theorem 2.4 (p. 10, line 385). Printed pages equal the page positions in each.

**Filed text.** 16 filed sections compared (board issue 40701, sections 1–16, with the Needs additions). Each is carried with its status. The filed additions to PadicFunctionalAnalysis §1.3 and ConvexAnalysisAndDuality §3.1 sit at the next free ids, §1.5 and §3.9, of the same roadmaps and layers, as the addition rules require. The additions to ArithmeticTensorPricesPartII §§8.4 and 4.1, a roadmap not on main, are 5.2 and 11.1 here. The CN clause filed for ArithmeticTensorProductFormulaPartII §4, a later roadmap, is 6.1 here (recorded as corrected in the design reports).

Filed text: 16 sections compared; departures: none

## Beyond the filed text

The compactness 1.4; 3.3 at every tariff; 4.3(ii); 15.2(c) dimension by dimension; 15.3 and its Lean statement; the FritzVS2 comparison in 8.1; the numerical Checks. Each was reviewed above.

## Not verifiable

- The library files of OAI26lib beyond `HeckeWeil/T/Defs.lean` are not in the sources cache, so the "Route detail" lines and the T2 statuses rest on the package's reading of them.
- I ran no Lean in this pass, which is read-only. The elaboration of `Suggested.lean` and of the two Lean additions in their suppliers rests on the worker's signatures and the package's report.
- The truth of ArithmeticTensorPricesPartII §8.4(d), on which 15.3 rests, depends on inputs that its §8.1 states with locators only.

## Questions for the author

- The Summary says this is "the third of ten parts". The filed text says "third of nine parts". Parts I–VII exist on main, in open pull requests or as board packages, and Parts VIII–X are only planned. Which count is meant? I could not confirm either.

## Source issues

- none

Source independence: 10 passages compared with 3 sources (ACT Theorem A.1 against 16.1(a); ACT Lemmas A.6 and A.11 against 16.1; OAI26RHE Theorem 3.27 and Definition 3.25 against 16.2; OAI26RHE Definition 3.44 against 4.3(i); FritzVS2 Theorem 2.4 against 8.1; the docstrings of `exists_isThermalFamily` and `exists_isExactPrice_isThermalFamily_of_finrank_le_two` against ACT Theorem A.1). Nothing is shared beyond formulas and phrases of five words or fewer that the mathematics forces. Largest share: OAI26lib, about 100 of about 130 locators. It is a code library with no table of contents, and its folders (Core, Exact, Coffer, Cube, Extract, Cloud, Parity) are split across the layers and recombined. The order of Layers 4–7 before 8–14 is forced by the *Needs:* lines (14.1 needs 11.3, which needs 4.2): independent.

Research link: the headline 14.1 and the statements 15.1–15.3 are the formal form of ACT Theorem A.1 (OpenAI, 2026) and of OAI26RHE Theorem 3.27 (OpenAI, 2026). By the README Summary, they enter that collection's route to the Riemann hypothesis and to order ≤ rank for elliptic curves over ℚ. This line rests on the README and on ACT and OAI26RHE, which I read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: the headlines 3.2(i), 8.1, 14.1 and 15.1–15.3, and the notions of prices, anchors, flats and thermal families, are those of openai/math (lean/OAI/NumberTheory/HeckeWeil; preprints ACT, OAI26RHE). Field: number theory and analysis, passes. The authors are OpenAI; none matches the pull request's author.

## For the human reviewers

- Licence: openai/math is Apache-2.0 (filed text, "Licence class of the sources"). `Suggested.lean` restates that library's notions (coefficient fields, compatible prices, thermal families, anchors) under its own names, and the README cites library files by path. Whether the Apache notice applies is yours to decide.
- Not tested: about 100 locators into OAI26lib, the source with the largest share, were not opened file by file at commit 25d68c0; only `HeckeWeil/T/Defs.lean` is in the cache.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "978d1c0930eb264070c9735e0d606c7e4c8cfda6", "job": "RT-ArithmeticTensorProductFormulaPartIII~2a", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
