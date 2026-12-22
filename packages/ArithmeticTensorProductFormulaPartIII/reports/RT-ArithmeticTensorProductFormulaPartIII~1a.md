<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42122#issuecomment-7933103619 -->
Red team round 1 pass a (claude) of 85831cd

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (ACT Theorem A.1 clauses (1)–(4) against 16.1; ACT Lemma A.6 and A.11 against 16.1; OAI26RHE Definition 3.44 against 4.3(i); OAI26RHE Theorem 3.27 against 16.2; FritzVS2 Theorem 2.4 against 8.1; the docstrings of `exists_isThermalFamily` and `split_and_fold_of_crude` against ACT Theorem A.1 and OAI26RHE p. 127). The longest shared run is five words ("homogeneous of degree one under", ACT line 286–287; "of operator norm at most one", ACT line 291), forced by the mathematics. 16.1 restates the clauses of ACT Theorem A.1 in their order, as a statement of a theorem, in its own words. Largest share: OAI26lib, about 102 of about 130 locators. OAI26lib is a code library with no table of contents. The layers do not map onto its folders (Core, Exact, Coffer, Cube, Extract, Cloud and Parity are split across layers and recombined), and the order of Layers 4–7 before 8–14 is forced by the needs lines (14.1 needs 11.3, which needs 4.2): independent.

**Research link:** the headline 14.1 and the statements 15.1–15.3 are the formal form of ACT Theorem A.1 (OpenAI 2026) and of OAI26RHE Theorem 3.27 (OpenAI 2026). Per the README Summary, these enter that collection's proofs toward RH and order ≤ rank for elliptic curves over ℚ. This line rests on the README and on ACT and OAI26RHE, which I read.

**Scope:** in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published, personal and importance tests: headlines 14.1, 15.1–15.3, 3.2, 8.1 and the notions of prices, anchors, thermal families and flats are those of openai/math (lean/OAI/NumberTheory/HeckeWeil; preprints ACT, OAI26RHE). Field: number theory and analysis, passes. Authors OpenAI; none matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The planar statement 15.3 needs no flat as a hypothesis, so it is statable at the pins, but `Suggested.lean` leaves it out and says it "takes a flat"

   The acceptance test is missing the one arithmetic conclusion this roadmap asserts without a named hypothesis, and the reason given for the omission is untrue. A reader of the docstring would conclude that no arithmetic statement can be tested at the pins.

   How I know. 15.3(d) (README, Layer 15, "15.3 The plane") reads: for 1 ≤ dim E ≤ 2 and every number field K, there is an exact price H on E over K such that for every family k dense at infinity and every t > 0 a thermal family for (H, k, t) exists. The flat is not a hypothesis there: it is supplied by ArithmeticTensorPricesPartII §8.4(d) through 2.1(i). Every carrier in that conclusion is already declared in `Suggested.lean`: `IsExactPrice`, `CoeffFamily`, `CoeffFamily.DenseAtInfinity`, `IsThermalFamily`. `exists_isThermalFamily` already uses all of them together. Even so, the module docstring says "Not statable at the pins: … the planar statement 15.3. Each takes a flat, a dual-test price …". The README Conventions bullet "Formal statements" says the same of "15.1–15.3". The design reviews of this roadmap list §15.3 among the headline statements, so it is a headline and not an intermediate step. 7.2(b), 15.1 and 15.2 do take a flat as a hypothesis, and for those the docstring is right.

   The smallest repair is to add a theorem in Layer 15, for example `exists_isExactPrice_isThermalFamily_of_finrank_le_two`. Its binders would be E (with the instances of `exists_isThermalFamily`), `1 ≤ Module.finrank ℝ E` and `Module.finrank ℝ E ≤ 2`, and K a number field. Its conclusion: `∃ H : PriceFn K E, IsExactPrice H ∧ ∀ (k : CoeffFamily K), k.DenseAtInfinity → ∀ t (ht : 0 < t), ∃ μ, IsThermalFamily H k t ht μ`. Its docstring would carry the status that 15.3 gives (that of ArithmeticTensorPricesPartII §8.4(d)). Then drop 15.3 from the "not statable" sentences in the docstring and the Conventions. I tested this statement on the README's own instance K = ℚ(√−3), E = ℝ² (Check of 15.3). It says what the Check says, and every name it uses is already declared in the file with the types it needs. If the author judges the status of ArithmeticTensorPricesPartII §8.4(d) too uncertain for the acceptance test, the alternative is to keep it out. The docstring then has to give that true reason (the statement rests on a supplier section whose route cites inputs with locators only), not "takes a flat".

**Summary.** One finding (P2): the planar statement 15.3 is a headline that is statable at the pins, and the module docstring of `Suggested.lean` (and the Conventions bullet "Formal statements") gives a false reason for leaving it out. Beyond that: four small corrections and two format notes, none blocking. The mathematics I computed held up, and so did the supplier citations, the three supplier additions and the source locators.

## C01 — The count of types is cited from LargeDeviations §6.1, but that section states it only inside the proof route of Sanov's theorem

In 3.2 (route step 2, and the Dependencies and supplier contract lines), "LargeDeviations §6.1 (the method of types: at most (n + 1)^|I| types of words of length n)" points to a section whose stated targets are the two-sided bound on the probability of a type class and Sanov's theorem. The bound "at most (n + 2)^{|α|} types" for samples of size n + 1 appears only in the *Proof route* paragraph. An implementer looking for a declaration to call will not find one. Either say "the count in the route of LargeDeviations §6.1", or note that the count, the number of compositions of n into |I| parts, is at most (n + 1)^|I| by an elementary injection into {0, …, n}^I and needs no supplier.

## C02 — `NumberField.InfinitePlace.Completion.denseRange_coe` is deprecated at the pinned Mathlib

1.1 and the Mathlib contracts cite it. At the pin it carries `@[deprecated AbsoluteValue.Completion.denseRange_coe (since := "2026-10-30")]` (Mathlib/NumberTheory/NumberField/Completion/InfinitePlace.lean). Cite `AbsoluteValue.Completion.denseRange_coe` instead, or both.

## C03 — The downstream consumers name Parts VIII, IX and X as users, but no such roadmap exists on main, among the open pull requests, or as a board package

"Downstream consumers" says ArithmeticTensorProductFormulaPartVIII, PartIX and PartX use Layer 2, 5.3, 7.2(b), 8.1, 10.1 and so on. I found Parts IV–VII on the board, as filed targets only, and no folder or filed target of VIII–X. A reader cannot check these uses. Would say "planned later parts (VIII–X) are expected to use …", or drop those three lines until the roadmaps exist.

## C04 — The Conventions place soft_w in ArithmeticTensorProductFormula 2.3, but Part I defines it in its Conventions

"Units and values" says "soft_w(x) = … as in ArithmeticTensorProductFormula 2.3". At the open head of Part I, soft_w is defined in its Conventions ("Units and values"), and 2.3 only uses it. The Lean docstring of `soft` already says "ArithmeticTensorProductFormula, Conventions (restated)". Use the same pointer in the README.

## N01 — The FritzVS2 comparison in 8.1 leaves out the hypothesis 1 > 0 of Theorem 2.4

FritzVS2 Theorem 2.4 (p. 10) is stated for preordered semirings with 1 > 0 and a power universal element (FritzVS2 line 385). The README mentions only the power universal element. One word.

## N02 — "Dimension 0 is excluded", the title of the second Check of 7.2, reads as if 7.2(b) failed at dim E = 0

The text of that Check shows the opposite: an anchor exists on E = {0} trivially, and only the route needs dim E ≥ 1. A title such as "Dimension 0 needs no flat" would match the text.


## Verified sound

Read in full: the README (1126 lines, 35 numbered sections in 16 layers), `Suggested.lean` (42 declarations), the filed text, `additions.json` and the three supplier units with the two Lean additions. I ran no Lean; I compared the elaborated type of each declaration, as the worker produced them, with the README. No declaration lost a binder its README statement needs.

**Declarations of `Suggested.lean` (context; README counterpart; values).**

| declaration | section / context | README | instances and values computed | result |
|---|---|---|---|---|
| `Tariff`, `corr`, `charge`, `vecNorm`, `opNorm`, `coldTariff` | Layer 1, `{K} [Field K]` | Part I 2.1 restated | empty X: `vecNorm` = ⨆ over ∅ = 0, so `opNorm` = 0, as Part I says; cold tariff, A ≠ 0: entries of Ax have abv ∈ {0,1}, so ‖A‖_op = 1; `charge 0 = ⊥` | agrees |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `mapData` | `{ι}` | Part I 2.2–2.3; f_*L | `IsLocalMatrix` with u not containing the supports: extend with all-ones factors, so it is the same class as Part I's; `mapData` along a non-injective f keeps separation (intersection of relations) and gluing (family a ↦ g(f a)) | agrees |
| `soft` | — | Conventions | empty family: `w>0` gives sum 0 ↦ ⊥, `w≤0` gives sup ∅ = ⊥; (0,0) at w=1: ln 2 = `TauCeti.softMaximum 1 (0,0)` | agrees |
| `ObeysRules`, `IsPrice` | `{ι} {K} [Field K]` | Part I 2.3 laws (1)–(6) | law (3) at c=0: ⊥ = ⊥ + P; law (6) with X′ empty: ln 0 = 0 junk harmless | agrees |
| `Crude`, `Fold`, `Split`, `labelData`, `sharedLabel`, `rate` | Layer 3, `{K ι : Type}` | 3.1 | one site: label expansion (1,1); ℓ² size λ=1 gives ln√2, so `rate` = 1/2; ρ ≥ 0 since the coordinate covector has norm 1 | agrees |
| `split_and_fold_of_crude` | explicit C, W | 3.2(i) | ℓ² size, one site, λ=1: Split at ½: soft_{½}(0,0)=½ln2 = value of (1,1) ✓; Fold at ½+1·½ = 1: ln‖ΣT_i‖ ≤ ln Σ‖T_i‖ ✓; Fold at ½ fails (ln 2 > ½ ln 2), as the README's Check says; empty I: both sides ⊥ | true as typed |
| `IsDominated`, `exists_isDominated_monoidHom` | `{M} [CommMonoid M]` | 8.1 | trivial M: q=1 dominated, p(1)=1<bⁿ for b>1 ✓; p = indicator of 1 on {gⁿ}: q = p is a dominated hom ✓; p(gⁿ)=n·2ⁿ (p(1)=1): two-sided tests force q(g)=2 = lim p^{1/n} ✓; q ≥ 0 from test a=−1, so q(x₀)<b forces b>0 | true as typed |
| `width` | `[FiniteDimensional ℝ E] [BorelSpace E]` | Part I 1.1 | {a,b}: √(2π)·E max(⟨g,a⟩,⟨g,b⟩) = √(2π)·‖b−a‖/√(2π) = ‖a−b‖ | agrees |
| `IsExactPrice` | E, K | Part I 2.3 | dilate uses `map (r * ·)`, r>0 | agrees |
| `placeAbv`, `weight`, `tensorNorm` | `{K} [NumberField K]` | Conventions | ℚ(i), v above 2: `relativeAbsValue` = (Mathlib value)^{1/localDegree}, localDegree = e·f = 2; |1+i| = (1/2)^{1/2} ≈ 0.707107 ✓; n_v = 2/2 = 1; complex place n = 2/2 = 1 | agrees |
| `powData`, `HasAdelicHeightInequality` | `{ι}` | 4.1 | one element, x integral: Z must be 0 (n≥1), a_v ≥ ln|x|_v, Σ_{v∈s} n_v ln|x|_v ≥ 0 ✓; Q ≡ ⊥: ⊥+nδ ≤ n•⊥ = ⊥, a_v=−1, K=ℚ, s={∞,2}: sum −2 < 0, fails as the README's Check says | agrees |
| `IsAnchor` | E, K | 4.2 | wires: triangle inequality ×ln q; f=g: equality by homogeneity at 2; g=0: legs at origin, H°=0 | agrees |
| `CoeffField`, `CoeffField.tariff`, `CoeffFamily`, `DenseAtInfinity` | K, v | 1.1 | `arch := v.isRight`; finite v ultrametric field required (and forced, Check 4) | agrees |
| `PriceSpace` (+3 instances), `CostsAtMost`, `IsCompatible`, `IsThermalFamily` | E, K | 1.2–1.3 | one element x=1+i over ℚ(i): gains t ln√2 and −t ln√2, sum 0 ✓; stationarity formula on non-layouts: (·+e) is a bijection of sites, so ⊥-region is preserved | agrees |
| `exists_isThermalFamily` | E, K | 14.1 | E={0}: anchor = zero price exists (7.2 Check), statement not vacuous; ℚ completions dense at ∞ | true as typed |

**Bold and numbered README targets (pass table).**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 coefficient fields | ℚ(i): weights, (1,i); v|2 normalisation; ℚ ℂ-family | n=1,1; ‖T‖_∞=√2≈1.414214; |1+i|_v=2^{-1/2}≈0.707107, (1+i)²=2i; closure of ℚ in ℂ is ℝ | sound | none |
| 1.2 costs, compatibility | A local, Z=∅ | ‖A⊗1‖_op = 0, Z≠∅: 1; exp P(x)=‖x‖^t→0 | sound | none |
| 1.3 thermal family | x=1+i, (AP)/(BAP) as filed | t ln√2 + (−t ln√2) = 0 | sound | none |
| 1.4 bounds, compactness | one site flag off 2-adic (3,4),(3,1/4); flag on (3,4); W=0 wire | ln max(1,1/4)=0; ln 4≈1.386294; ln 4 ≤ ln 5≈1.609438 = soft_{½}(ln3,ln4)=½ln25; wire ≤ (λ/2)ln q | sound | none |
| 2.1(i) pull-backs | dilation ×2, constant map, line t↦(t,0), (F_0) | d=2‖a−b‖; d=0; wire 0–3 costs 3log₂q; zero price satisfies transaction law (0≤0) | sound | none |
| 3.1 | Fold⇒Crude; ℓ² rate | soft_w ≤ max + w ln m; ρ=λ/2 | sound | none |
| 3.2(i) | entry size nonarch; ℓ² size | ρ=0, c=0; Fold({a},1) holds, Fold({a},½) fails: ln2≈0.693147 > 0.346574 | sound | none |
| 3.3(ii) | two points cold; soft comparison | ρ=‖a−b‖; soft_1(0,0)=ln2 = soft_0(0,0)+ln2; soft_{v+d} ≤ soft_v + d ln m (power mean monotone) | sound | none |
| 4.1 | one element; Q≡⊥ | as above | sound | none |
| 4.3 remarks | T=(1,1) over ℚ; obstruction with a_w=−α | arch=½; −α·Σn_w = −α <0 | sound | none |
| 5.2 composition | J=1, one letter; V with no nonzero member | entropy 0; e_x 0-short annihilates zero words, forces x=0 | sound | none |
| 5.3 | one site | H(T)=0, Q(Z) ≤ −nδ forces Z=0 (cold lower bound 0) | sound | none |
| 6.1(a) CN | Euclidean; ℓ¹ x=(0,0),y=(1,1),o=(1,0),z=(0,1); t=0 | identity holds; 4 > ½+½−1 = 0; d(o,z) ≤ d(x,z) | sound | none |
| 6.2 | label at (0,0),(1,0),(0,1), dilated ×3 | (2+√2)/2≈1.707107; 5.121320 | sound | none |
| 6.3 | E={0} | zero price, no outline | sound | none |
| 7.1 | wire; point | ‖a−b‖ ln q; zero price exact on a point | sound | none |
| 7.2 | rates; dim 0 | −ln2≈−0.693147; anchor exists trivially | sound | N02 |
| 8.1 | doubling; n²-growth; p≡0 | (2ⁿ+1)/2 ≤ q(g)ⁿ ≤ 2ⁿ ⇒ q(g)=2; ratio 2^{2m+1} unbounded; q≡0 not a hom | sound | none |
| 9.1 | burst ℓ² | √2‖U‖, bonus (t/2)ln2 | sound | none |
| 9.2(i) | label on s | ≤ w(s)ln2 + t ln√2 = (w(s)+c)ln2 | sound | none |
| 10.1 | T=0; x∈K^×, A≥0 and A<0 | Z=0; Z=xⁿ error 0; t ln|x| < A+B < B | sound | none |
| 11.1(a) | X={∗}; S∋−1; PSL₂(ℤ) | point mass; fixed pairs (1±√5)/2 vs (3±√5)/2 disjoint | sound | none |
| 11.2 | finite v surplus; units | ≤ 0; 0 | sound | none |
| 11.3 | one element; products | Σ n_v t ln|x|_v ≥ 0; sums over s∪s′ ≤ sum of sums (extra finite terms ≤ 0) | sound | none |
| 12.1 | x=(1+i)/3 over ℚ(i); T=(1/2) over ℚ | −0.752039t −0.346574t +1.098612t ≈ 0; ∓t ln2 | sound | none |
| 13.1 | n=0; |I|=1,n=1 | board = all grids; probe (1,1) at 2x₁ | sound | none |
| 13.2 | n=0; |I|=1,n=1 infinite v | t ln√2 = 2t ln√2 − (t/2)ln2; 0 ≥ 0 | sound | none |
| 14.1 | ℚ; continuity bound ℓ² | |5−3|=2 ≤ 4 | sound | none |
| 15.1–15.3 | ℚ(√2); ℝ via (F_2); ℚ(√−3), ℝ² | ℂ-family not dense at real places; 15.3 conclusion has no flat | sound | R01 (Lean) |
| 16.1–16.2 | scalars; bits vs nats | λ log₂|c| = λ ln|c|/ln2 | sound | none |
| Addition AP §11.4 | Z_v=0; (1,1) over ℚ; obstruction | Σ n_v log₂‖T‖_v ≥ 0; ½; −α ≥ 0 false | sound | none |
| Addition PFA §1.5 | T=(1,0),U=(1,x), |x|_3 ≤ 1 and > 1; ℤ→ℚ_p | optimum |x| at a=1∈ℚ, 1 at a=0∈ℚ; pivot equality ‖c u₁+y‖ = max(|c|,‖y‖) checked | sound | none |
| Addition CAD §3.9 | m=1; ℝ² e₁,−e₁; e₁,e₁; e₁,e₂ | f(x) − f(0) ≤ b; sup 0 so b≥0 ≥ f(0); sup 2 = f(2e₁); √2 ≤ √2; √2−1≈0.414214 < 1/√2≈0.707107 | sound | none |

Counts: 42 declarations read; 35 numbered targets and 3 supplier additions read; 33 Checks and instances recomputed (as above); 14 source locators verified (ACT Theorem A.1 p. 6, Lemma A.6 p. 12, Section A7 p. 20, Lemma A.10 p. 21, Section A8 p. 22, Lemma A.11 p. 23, "Simultaneous selection" p. 24, Section A9 p. 25; OAI26RHE Definition 3.25 p. 124, Theorem 3.27 p. 125, Section 3.2.1.2 p. 126, "Recognizing the direct sum rule" p. 127, Definition 3.44 p. 157; FritzVS2 Theorem 2.4 p. 10; printed pages equal the page markers in all three texts); every needs edge to another roadmap checked (30 rows below).

**Supplier citations.** Read at main (ArithmeticTensorPrices, LargeDeviations, ClassicalErgodicTheory, AmenableGroups, PadicFunctionalAnalysis, ConvexAnalysisAndDuality) and at the open heads of ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.4, 9.1 | ArithmeticTensorProductFormula §2.1 | yes | yes | tariffs, c_C, charge, norms |
| 1.2, 1.4, 3.1, 4.1, 13.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts, atoms, local matrices |
| 1.2, 1.3, 1.4, 3.1–3.3, 4.2, 7.1, 9.1, 9.2, 10.1, 12.1, 13.2, 14.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (1)–(6), exact prices, topology |
| 1.3, 3.3, 7.1, 9.2, 13.2 | ArithmeticTensorProductFormula §1.3 | yes | yes | w({a,b})=‖a−b‖, w = W = V₁, isometry invariance |
| 3.1, 3.3, 9.2, 13.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, copies_u |
| 3.1–3.3, 9.2, 10.1 | ArithmeticTensorProductFormula §3.2 | yes | yes | expansions |
| 4.3, 7.1 | ArithmeticTensorProductFormula §2.4 | yes | yes | (⇐) and law (6) from the others |
| 3.2 | LargeDeviations §6.1 | yes | in its route only | C01 |
| 2.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual-test prices, d_p |
| 2.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | API "Pull-backs and multiples" |
| 4.3 | ArithmeticTensorPrices §8.3 | yes | yes | flexible prices |
| 4.3 | ArithmeticTensorPrices §11.1 | yes | yes | both predicates |
| 4.3 | ArithmeticTensorPrices §11.4 (added) | unit under additions/ | yes | id after 11.3 correct |
| 5.1, 5.3, 6.3 | ArithmeticTensorPricesPartII §9.0 | yes | yes | outlines, devices, (c) height property |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | the definitions only: objects, words, dual tests at a precision and an entropy, asymptotic span, live sets; the composition itself is not stated there, and 5.2 says so |
| 5.1, 5.3, 6.1, 6.2, 6.3, 7.1, 15.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a)–(c) laws, compactness, change of field; (d) plane |
| 5.3, 11.3, 12.1 | ArithmeticTensorPrices §2.1 | yes | yes | product formula, integral sign |
| 6.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes | Busemann convexity, crossing |
| 6.1, 6.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | CN inequality derived in route step 2 for every member |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3 | yes | yes | (a) compact + minimal, (c) homogeneous |
| 7.1 | ArithmeticTensorPrices §9.2 | yes | yes | (c) moving a leg |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | yes | yes | (a) translation invariance at W({a,b})=‖a−b‖ |
| 7.1 | PlanarPricesInPositiveCharacteristic §§1.4, 5.1, 5.2 | yes | yes | local price at w_p; joint convexity; w_p = V₁ |
| 10.1 | PadicFunctionalAnalysis §1.5 (added) | unit under additions/ | yes | id after 1.4 correct; no "1.5" mention in the supplier |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes | yes | hypotheses 0∈S, sums, sup ≥ 0 match |
| 11.1 | ClassicalErgodicTheory §0.6 | yes | yes | RMK identification, compactness, convexity |
| 11.1 | AmenableGroups §9.2 | yes | yes | Markov–Kakutani for commuting continuous affine maps |
| 13.2 | ConvexAnalysisAndDuality §3.9 (added) | unit under additions/ | yes | id after 3.8 correct; Lean added at end of file, fully qualified |
| addition §11.4 | ArithmeticTensorPrices §§2.1, 8.3, 11.1 | yes | yes | — |
| addition §3.9 | ConvexAnalysisAndDuality §3.1 | yes | yes | directional derivatives |

Comparisons cited without a needs edge (8.1 "Known or new": ProbabilisticAndMetricNumberTheoryPartII §3.1, AsymptoticSpectra §§1.2–1.3, ConesOfRankKAndMonotoneFlows) were opened and say what 8.1 reports.

**Gates.**

- `gate --depcheck`: `depcheck: 73 roadmaps, 265 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- `gate --sections`: "citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)"; "0 finding(s) against e16f8fe5984f".
- The citation leads (PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 "found nowhere") are this package's own additions. `CoeffField.tariff`, `Tariff.vecNorm` and `CoeffFamily.DenseAtInfinity` are declared in this `Suggested.lean`.

**Ownership.** ArithmeticTensorProductFormulaPartII (merge order 525, after this roadmap at 523) is named only as a comparison in 3.2 and in the scope, never in a needs line. Its filed text owns the nonarchimedean recognition and the CN clause. This roadmap states both (3.2, 6.1) because that roadmap is later. When ArithmeticTensorProductFormulaPartII is written, it should cite 3.2 and 6.1 of this roadmap rather than state them again; that is for its review, not this one. The other open roadmaps were searched (overlap report, sibling heads): no second owner of thermal families, anchors, the eigenvector lemma or the parity probe.

**Library.** Opened at the pins: `TauCeti.softMaximum` and `softMaximum_eq_zero_of_isEmpty` (value 0 on ∅, as the Conventions say), `NumberField.FinitePlace.relativeAbsValue` (root by `localDegree`), `localDegree` (= e·f), `TauCeti.GlobalNumberFields.Place` (finite ⊕ infinite), `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`, `support_mem_ae_of_regular`, `spectralNorm.nontriviallyNormedField`, `isNonarchimedean_spectralNorm`, `spectralNorm_extends`, the `extensionEmbedding` lemmas, `ProbabilityTheory.stdGaussian`, `geometric_hahn_banach_point_closed`, `RealRMK.rieszMeasure`. All exist. One is deprecated (C02).

**Filed text.** All 16 filed sections are carried: §1→1.1–1.4, §2→2.1, §3→3.1–3.3, §4→4.1–4.3, §5→5.1–5.3, §6→6.1–6.3, §7→7.1–7.2, §8→8.1, §9→9.1–9.2, §10→10.1, §11→11.1–11.3, §12→12.1, §13→13.1–13.2, §14→14.1, §15→15.1–15.2, §16→16.1–16.2. Statuses are as filed. The five filed additions were placed by the accepted design as follows:
- the adelic height inequality → ArithmeticTensorPrices §11.4;
- the descent of max-norm distances → PadicFunctionalAnalysis §1.5;
- the tilt lemma → ConvexAnalysisAndDuality §3.9;
- the composition of spans → 5.2 here, because ArithmeticTensorPricesPartII is not on main;
- the invariant probability → 11.1 here, for the same reason.

The CN clause is 6.1 here rather than ArithmeticTensorProductFormulaPartII, which is later in the merge order. The design report records it as `corrected`.

Filed text: 16 sections compared; departures: none

## Beyond the filed text

Added by the package and reviewed above: the compactness 1.4; the general-tariff form of 3.3; the comparison 4.3(ii); the dimension-by-dimension 15.2(c); the planar statement 15.3 (sourced to ArithmeticTensorPricesPartII §8.4(d), with its status; see R01); numerical Checks throughout; the FritzVS2 comparison in 8.1.

## Not verifiable

- The library proofs behind the T2 routes (3.2, 3.3, 5.2, 5.3, 6.1, 6.3, 9.2(iii), 10.1, 13.2(i)). The formal library was not opened here, so the locators into lean/OAI/NumberTheory (102 file locators) were not checked against the repository at commit 25d68c0. The `OAI26lib` extraction in the sources cache was not opened file by file.
- Elaboration of `Suggested.lean` and of the two `.lean` additions. This lane runs no Lean. I read the elaborated signatures the worker produced.
- The truth of ArithmeticTensorPricesPartII §8.4(d), on which 15.3 rests. Its route cites inputs of its §8.1 with locators only.

## Source issues

- none

Source independence: 9 passages compared with 3 sources (ACT Theorem A.1 clauses (1)–(4) against 16.1; ACT Lemma A.6 and A.11 against 16.1; OAI26RHE Definition 3.44 against 4.3(i); OAI26RHE Theorem 3.27 against 16.2; FritzVS2 Theorem 2.4 against 8.1; the docstrings of `exists_isThermalFamily` and `split_and_fold_of_crude` against ACT Theorem A.1 and OAI26RHE p. 127). The longest shared run is five words ("homogeneous of degree one under", ACT line 286–287; "of operator norm at most one", ACT line 291), forced by the mathematics. 16.1 restates the clauses of ACT Theorem A.1 in their order, as a statement of a theorem, in its own words. Largest share: OAI26lib, about 102 of about 130 locators. OAI26lib is a code library with no table of contents. The layers do not map onto its folders (Core, Exact, Coffer, Cube, Extract, Cloud and Parity are split across layers and recombined), and the order of Layers 4–7 before 8–14 is forced by the needs lines (14.1 needs 11.3, which needs 4.2): independent.

Research link: the headline 14.1 and the statements 15.1–15.3 are the formal form of ACT Theorem A.1 (OpenAI 2026) and of OAI26RHE Theorem 3.27 (OpenAI 2026). Per the README Summary, these enter that collection's proofs toward RH and order ≤ rank for elliptic curves over ℚ. This line rests on the README and on ACT and OAI26RHE, which I read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published, personal and importance tests: headlines 14.1, 15.1–15.3, 3.2, 8.1 and the notions of prices, anchors, thermal families and flats are those of openai/math (lean/OAI/NumberTheory/HeckeWeil; preprints ACT, OAI26RHE). Field: number theory and analysis, passes. Authors OpenAI; none matches the pull request's author.

## For the human reviewers

- Licence: openai/math is under Apache-2.0 (filed text, "Licence class"). `Suggested.lean` restates notions of that library (prices, anchors, thermal families) under its own names, and the README cites library files by path. Whether that reuse needs the Apache notice is yours to decide.
- Not tested: the locators into the formal library OAI26lib (about 102 file paths, the largest share) were not opened at commit 25d68c0 in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "85831cdb0ec392049acb80590bcc142615e324b9", "job": "RT-ArithmeticTensorProductFormulaPartIII~1a", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
