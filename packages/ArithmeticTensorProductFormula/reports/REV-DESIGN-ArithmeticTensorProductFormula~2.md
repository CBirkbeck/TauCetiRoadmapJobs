<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41108#issuecomment-7909363124 -->
Review (codex) of 32c8ef5

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources; no copied expressive passage found. OAI26lib has the largest share, appearing in 48 of 49 section locator blocks. Its module headings/import structure and OAI26RHE's contents were compared with the layers: no unforced source-section arrangement found, and no source table, figure or dataset reused.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor geometry behind the arithmetic and Euclidean product formulas. This connection is supported by the manuscript and source declarations.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting the publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. Its bottom interfaces are the pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

1. **F01** (P2) The multiplexed-sum formula must tag the sum at the set whose width occurs in the formula.

   An implementer cannot choose the multiplexed feature from the formula as written. In `packages/ArithmeticTensorProductFormula/design/README.md`, §10.1, line 1316, the operation is F ⊕_t G and depends on t, but §10.4, line 1401, uses F ⊕ G without fixing t. Target 10.4 of `packages/ArithmeticTensorProductFormula/design/plan.json`, line 1834, has the same omission. Containment of the two original supports in u does not determine the new tags.

   For F = G = pure(1), u = {0,e}, and ‖e‖ = 1, the cold-tariff rules give two different answers. With t empty, the sum is a two-word atom at 0, of price 0, so the proposed equality reads 1 = 2. With t = u it is GHZ_u(0), of price ln 2, and the equality reads 2 = 2. These are computations under the price axioms used by the theorem. OAI26lib, `HeckeWeil/Prism/Sale/Mux.lean`, `mass_mux`, lines 48–51, explicitly uses `F.mux G u` and assumes both features local in u, 0 ∈ u and positive width. Write F ⊕_u G in the README and plan formula, and retain those hypotheses. The two computations above distinguish the required tag convention.

2. **F02** (P2) The plan's ball-width bounds require a nonnegative radius.

   Target 1.4 of `packages/ArithmeticTensorProductFormula/design/plan.json`, line 173, promises the ball estimates without R ≥ 0; its API entries at lines 198 and 203 repeat that omission. For S empty, R = −1 and y = 0, the hypothesis about points of S is vacuous, whereas both bounds require 0 ≤ −4.

   The README already has the correct radius condition in §1.4, line 161. OAI26lib, `HeckeWeil/T/WidthAPI.lean`, `width_ball` and `width_insert_ball`, lines 62–66, also requires nonnegative R. Carry R ≥ 0 into the plan's target statement and both ball-bound API entries. This preserves the empty-set estimate at R = 0, where it reads 0 ≤ 0, without narrowing the theorem to nonempty sets.

3. **F03** (P2) The plan's spectrum-integrability statement needs boundedness when the frequency is zero.

   Target 9.4 of `packages/ArithmeticTensorProductFormula/design/plan.json`, line 1645, says that squares of PL functions are integrable throughout the stated scope. At q = s = 0 and τ = 1, that scope includes the spectrum with density 1/(2(x² + 1)^(3/2)). The PL function f(x) = x has infinite square integral: its integral on [−M,M] is asinh(M) − M/√(1 + M²), which tends to infinity. Its values at M = 1, 10 and 100 are approximately 0.174267, 2.003186 and 4.298392.

   The README's §9.4, line 1227, already says “bounded ones if s = 0”. OAI26lib, `HeckeWeil/Prism/KernelAPI.lean`, `spectrum_integrable`, lines 46–48, requires precisely that implication. Copy it into the plan statement; no restriction is needed on PL functions for the positive-frequency case. For the zero-frequency control f = 1, the square integral is the finite mass 1, so the corrected statement retains the intended boundary case.

4. **F04** (P2) The cold-atom Check gives a supremum, which need not be a largest score.

   The Check in §10.3 of `packages/ArithmeticTensorProductFormula/design/README.md`, line 1393, asserts that an atom's price is its “largest score at a word of nonzero value”. Features explicitly allow infinitely many words (§10.1, line 1300). Take words n ∈ ℕ, coefficients all 1 and scores −1/(n + 1), seen at one site, at the cold tariff. The price is 0, but every word has strictly negative score; no largest score exists. The entry-size price at zero width supplies an actual instance of this example.

   The theorem immediately above the Check, line 1366, correctly uses a supremum, as does OAI26lib, `HeckeWeil/Prism/FeatureAPI.lean`, `sale_atom`, lines 72–73. Replace “largest score” in the Check by “supremum of the scores at words of nonzero value”, allowing the extended-real values. Alternatively, restrict that Check to a nonempty finite set of nonzero words. The example then has supremum 0 as required, without an attainment claim.

**Summary.** All six findings from the previous review are repaired. Four further findings require changes: the multiplexed-sum formula does not specify its tags, two plan records omit necessary domain hypotheses, and an infinite-atom Check asserts attainment of a supremum. There are no small corrections or format notes. The dependency gates pass; Lean elaboration is unavailable in this design lane.

## Verified sound

This is an incremental review of 49 numbered targets in 13 layers. Every previous finding was checked against the repair, its cited source and its counterexample. The 15 seeded targets were read afresh, as were the changed passages and the related empty-family, positive-parameter and integrability statements. For unchanged targets outside this sample, the previous review's computed adversarial rows were retained; its unsupported general assurances were not substituted for calculations. The README, plan and manifest were read together. No supplier additions are declared.

The previous findings reconcile as follows. Quotations in this table are from the repaired README, not from a source.

| Earlier remark | Repaired passage in `packages/ArithmeticTensorProductFormula/design/README.md` | Result and fresh witness |
|---|---|---|
| F01, empty layout | §2.2, lines 229–237: “if X is nonempty”; “the empty layout is not a product of classes”; “corresponds to the zero placed tensor with no legs” | Repaired. Empty carrier has 0 elements; product over its empty support has 1. No bijection is now claimed. OAI26lib `Transcendence/Tensor/Layout.lean`, `Layout`, lines 39–43, makes gluing conditional on an element of X. |
| F02, countable soft maximum/GHZ | §7.4, line 996: “nonempty countable family”; §10.4, line 1400: “For I = ∅ … −∞” | Repaired. Empty family is −∞, not the total real value log 0 = 0; the geometric-series control gives 0.458675145. `Prism/Ghz.lean`, `ghz_hasSum`, lines 42–49, includes nonemptiness. |
| F03, fee denominator | §8.1, line 1068: “For J > 0, nonempty I, nonzero g_i” | Repaired. The shifted one-row wire gives 1 ≤ 1 at J = 1; the excluded J = 0 expression gives 1 ≤ 0. `T/FeeAPI.lean`, `fee_concat`, lines 41–48, requires J > 0. |
| F04, radial domain | §9.3, line 1189: “antitone on (0, ∞)”; assigned value at zero “lies outside that domain” | Repaired. β(0) = 0, β(1) = 0.317083560, β(2) = 0.018913944. `Prism/KernelAPI.lean`, `scaled_anti`, line 20, uses Ioi 0. |
| F05, empty/singleton rows | §5.3, line 733: “nonempty R”; lines 737–738 give the empty value and restrict the nonzero residual to “\|R\| ≥ 2” | Repaired. Empty hub price −∞ and volume 0 are separate; singleton residual is 0; two-row residual at J = 100 and r‖a‖ = 1 is 0.003465649. The added restrictions in §§6.2, 7.1, 7.3 and 8.1 preserve these cases. |
| F06, top tap | §11.7, line 1593: “c is one of the a_i”, and every other pair has intercept “strictly below” c's | Repaired. Pairs {c,(e,−1)} give a finite hinge integral 0.458675145; {c,(e,0)} gives an infinite positive-part integral; omitting c gives integrand −1 at zero. `Prism/Root/Scalar.lean`, `TopTap`, lines 68–98, has both conditions. |
| C01, scored magnitude | §3.3, line 421: “the real number” followed by the weighted square-sum or maximum formula | Repaired. Over 𝔽₂, coefficient 1, score 1 and λ = 1 give magnitude e; no real weight is treated as an element of the coefficient field. |

No earlier finding is re-raised. The remaining plan omissions in R02 and R03 concern different statements, not an unsuccessful application of an earlier repair.

**Source verification.** Both recorded sources were available from the authors' repository at the recorded commit. The manuscript's printed page numbers were checked against its running heads; the formal-source locators were checked by declaration, including their binders. No locator was explicitly marked unread or unverified by the author. The statement that the external Lean development was not built is a separate limitation, recorded below.

In the following table, library paths are within OAI26lib's `lean/OAI/NumberTheory`; line numbers refer to the supplied source extraction. They are evidence locators, not proposed replacements for the README's declaration locators.

| Seeded target | Text opened at locator | Hypotheses, normalization and support |
|---|---|---|
| 1.1 Gaussian width | OAI26RHE Definition 3.4, printed p. 114; OAI26lib `HeckeWeil/T/Defs.lean`, `width`, lines 25–30 | Finite-dimensional real Gaussian; √(2π) factor and empty convention agree. Existing Gaussian width is rescaled, not redeclared as a new independent object. |
| 1.4 Site width | `HeckeWeil/T/WidthAPI.lean`, lines 54–66; `T/Width/Hub.lean`, `large_pair`, `hub_rule`, lines 38–77, 111–123 | Nonempty cloud for the limit; R ≥ 0 for ball bounds. Source constant is 10; README's improvement to 4 follows from √(2π)E‖G₃‖ = 4. R02 concerns the plan. |
| 2.3 Prices | `HeckeWeil/T/Defs.lean`, `Price`, lines 111–136; `ExtendedRiemannHypothesis/Price/Defs.lean`, `soft`, `IsBlock`; OAI26RHE §3.10, pp. 301–302 | Zero detection, tensor product, scalar charge, local operator bound, nonempty block support and relocation are distinguished. The manuscript supplies the trivial-valuation context; the formal source supplies tariffs. |
| 2.4 Nonarchimedean dictionary | Same `Price` and local-price definitions; ArithmeticTensorPrices §§8.3–8.5, 9.2; ArithmeticTensorPricesPartII §1.2 | Positive scale and ultrametric inequality give the same valuation ring after raising the absolute value to λ. Conversion is P/ln 2, with no width rescaling. Both directions and the archimedean negative control were checked. |
| 3.2 Scores/boxes/expansion | `HeckeWeil/T/Generator.lean`, score and box definitions, lines 29–32, 90–100; `ExtendedRiemannHypothesis/Price/View/Expansion.lean`, `Space`, `layout`, `expand` | Scores are finite sums of visible functions; box closure and the injection into local-class data agree. Expansion is zero off the image. |
| 4.3 Sums/copies | `HeckeWeil/T/ScoreAPI.lean`, `score_direct`, `score_sum_le`, `score_ghz`, lines 111–134; OAI26RHE Lemma 3.150, pp. 302–303 | Nonempty finite support set; full tariff; extra ordinary-sum term is \|u\|c_C ln m. The formal API is Euclidean; the README identifies the width laws used to extend these rules to (S,W). |
| 4.5 Bounds/local maps/expansion/homogeneity | `HeckeWeil/T/ScoreAPI.lean`, lines 164–197, `score_bound`, `score_mv`, `score_expand`, `score_hom` | Separating finite view, admissible score extensions and locality retained; homogeneity uses an exact cold price. Zero dilation agrees with the atom value. |
| 8.2 Partition fees | `HeckeWeil/T/FeeAPI.lean`, `fee_lower`, `fee_upper`, lines 58–76 | Positive weights on rows, row-weight sum 1, fullness on each fibre and label visible at 0; lower bound J > 0, upper bound eventually in J. |
| 9.3 Bose rules | `HeckeWeil/Prism/KernelAPI.lean`, lines 18–43; `Prism/Pupil/Kernel.lean` instance | Positive-radius monotonicity, s > 0 pushforward, q ≥ 1 splitting, integrability away from zero or for capped density. The Jacobian leaves the factor s, not s⁴, after pushforward. |
| 10.4 GHZ/multiplexing | `HeckeWeil/Prism/Ghz.lean`, `ghz_hasSum`, lines 42–49; `Prism/Sale/Mux.lean`, `mass_mux`, lines 48–51 | Countable nonempty case has a positive sum; empty case separate. Multiplexing requires the same u as tag set: R01. |
| 11.2 Taps/masks/banks | `HeckeWeil/Prism/Mask.lean`, `Mask`, `raw`, `profile`, `normer`, `Bank`, `tapFeat`; OAI26RHE Definitions 3.55–3.56, p. 177 | The formal source gives the minimum-profile mask, multinomial coefficient and subtraction of normalization. Manuscript tap profiles and its more general masks are related context, not silently equated with the library's representation. |
| 11.3 Muting/reads | `HeckeWeil/Prism/Mask.lean`, `Mute`, `Read`; `Prism/Sensor.lean`, `ValGE`, `Infers`, lines 55–56, 102–113; OAI26RHE Definitions 3.60–3.61, pp. 181–182 | All seven closure rules agree, including the direction c ≤ ω(a), the a = 0 implication and the two-variable condition for a product read. |
| 11.4 Roots/excess | `HeckeWeil/Prism/MaskAPI.lean`, `roots`, `excess`, lines 19–27 | Finite variable set, coefficient-extraction value and negative row-score sign agree. Excess is the integral of a positive part. |
| 11.5 Hinge uniqueness | `HeckeWeil/Prism/Root/Unique.lean`, determination on Site off 0, especially lines 186–219 | Source proves the Site case. README supplies its own separable-Hilbert extension: positive-threshold tails, scalar second moments, finite weighted characteristic functions, countable cover off 0. No direct application of finite-measure uniqueness to an infinite measure. |
| 12.1 Weighted density bound | `HeckeWeil/Prism/Wire/Radial.lean`, `radial`, `radialC`, `geometry`, `adj_error`, `adj_diff`; `Prism/Wire/Equation.lean`, constants | Integer d ≥ 1 and p₁ ≥ 0; Euclidean norm for x and max norm for p; constant 32e²7!/(2π). README's direct estimates were recomputed, including δν ≤ 1 and τ(1/4) = 80/27. |

The source checks also covered the repaired layout, norm, volume, fee and top-tap passages; §§9.2 and 9.5; and the terminal `WireAPI.vol_sub_call` and `Wire/Conclusion.wireAPI`. The latter states the logarithmic error bound actually planned here. OAI26RHE Proposition 3.154, printed p. 305, has a different switch and sharper error; §13.1 explicitly distinguishes it and does not promise that sharper theorem.

**Adversarial computations.** Values below were recomputed from the definitions, with numerical values used only for the small controls. They are not a claim that testing proves the general theorems. The analytic proofs of §§1.2, 2.4, 9.2, 11.5 and 12.1 were also read step by step.

| Statement | Instances tried | Computed sides or discriminating values | Result | Change |
|---|---|---|---|---|
| 1.1 width | empty, singleton, segment {0,e}, ‖e‖ = 1 | widths 0, 0, √(2π)/√(2π) = 1; unscaled segment width 0.398942280 | normalization agrees | none |
| 1.2 Gaussian/intrinsic-volume formula | segment; 3–4–5 triangle; S = {0} with an orthogonal hub | 1 = V₁(segment); (3+4+5)/2 = 6; hub width J gives residual 0 = W(S)/2 | agrees | none |
| 1.4 cloud/hub | two points distance 1, r = −2; J = 100 for r = 1 | cloud width 2 = 2·1; hub residual (1+√10001−100)/2 = 0.502499938 → 0.5 | agrees | none |
| 1.4 plan radius | empty S, R = −1, y = 0; then R = 0 | 0 ≤ −4 is false; at R = 0 both bounds read 0 ≤ 0 | nonnegative radius missing | R02 |
| 2.2 repaired layout | empty X and sites; singleton; full and missing-corner bit squares | carrier/product sizes 0/1 kept distinct; singleton 1/1; full square 4/4; {00,01,10} cannot glue 11 | corrected definition distinguishes the cases | none |
| 2.3 price laws | cold entry size at W = 0; cold cut wire on two sites; ℓ² size with λ = 1 | nonzero 0/1 entries cost 0; cut wire I₂ costs ln2 = 0.693147181; blocks (3,0),(0,4) give (1/2)ln25 = ln5 = 1.609437912 | actual example prices; archimedean correction necessary | none |
| 2.4 dictionary | 3-adic 3·diag(1,3), λ = 1; real covector (1,1) | norm 1/3 and charge −ln3; bits −log₂3 times ln2 = −ln3; real max-norm covector norm 2 despite entries ≤1 | both conversion and negative control agree | none |
| 3.2 boxes/scores | missing-corner square; dense bit square | {00,01} is closed; {01,10} forces 00; mixed difference of x₁+x₂ is 0, of x₁x₂ is 1 | definitions distinguish wrong models | none |
| 3.3 repaired norm | 𝔽₂ coefficient 1, s = λ = 1; real vector (3,4), scores (0,ln2) | nonarchimedean magnitude e; archimedean magnitude √73; zero/empty vector magnitude 0 | weights are real magnitudes | none |
| 4.3 sums/copies | cold cut copies on two letters; cancellation over 𝔽₂ and 𝔽₃ | copies price ln2 = soft₁(0,0); scalar 1+1 is 0 over 𝔽₂, giving −∞ ≤ 0 at W = 0, and 2 over 𝔽₃, giving 0 ≤ 0 | equality requires blocks; ordinary bound handles cancellation | none |
| 4.5 bound/local map | cold entry T=(1,1), s=(0,3); projection retaining first entry; zero dilation | original price 3 = charge of scored magnitude e³; projected price 0 ≤ 3+0; zero-dilation price 0 = 0·3 | signs and zero convention agree | none |
| 4.6 limit | cut copies, scores (0,1), nonzero entries | a₁=1, a₂=2, a₃=2+ln3=3.098612; a₁₀/10=1.180666; limiting soft maximum ln(1+e)=1.313262 | nontrivial limit; superadditivity 3.098612 ≥ 3 | none |
| 5.3 repaired hub | empty, one and two rows; J=100, r‖a‖=1 | empty −∞ and volume 0; one-row residual 0; two-row residual (√10001−100)ln2=0.003465649 | cardinality restrictions correct | none |
| 6.2/7.1/7.3 repaired boundaries | no rows; I₂ collapsed; coefficient scalar zero | empty total 0 and determinant 1 with charge 0; cold collapse 0≤0; archimedean collapse ln√2−(ln2)/2=0; zero scalar gives zero tensor | real per-row bounds retain needed nonemptiness | none |
| 7.4 countable maximum | I empty; c_n=−n, w=1 | empty −∞; nonempty exponential sum 1.581976707, logarithm 0.458675145 | repair and positivity correct | none |
| 8.1 repaired fee | one row, one shifted wire, shift 1 | J=1 gives fee 1 and bound ln(e)=1; excluded J=0 gives RHS 0 | positive denominator necessary | none |
| 8.2 partition fee | two-row wire, one class, q=1/2 per row | sum of row weights 1; fee (J+c_C)ln(2·1/2)=0; weighted volume M=0 and error ln1=0 | agrees | none |
| 9.2 invariant integration | δ₁+δ₋₁ in dimension 1; Gaussian dimension 3; noninvariant δ_e | 1=2·1/2; 0.398942280=1.595769122·1/4; δ_e would give 1≠1/4 | theorem and negative control agree | none |
| 9.3 positivity/splitting | r=1,2; q=1,2; s=2 | β(1)=0.317083560 ≤ 1/π=0.318309886; β(2)=0.018913944; β₂(1)+16β(2)=0.014460460+0.302623101=0.317083560; pushforward density factor 2⁴/2³=2 | agrees on stated domains | none |
| 9.3 integrability | uncapped positive-part linear function; hinge at threshold 1; q=1 | first integral ∞ from radial behavior dr/r near 0; thresholded hinge 0.458675145; B₁=0 gives every integral 0 | vanishing near zero/capping is necessary | none |
| 9.4 plan square integrability | q=s=0, τ=1; f=x and f=1 | f=x gives truncations 0.174267,2.003186,4.298392 and limit ∞; f=1 gives mass 1 | missing boundedness at s=0 | R03 |
| 9.5 hinge/homogeneous formulas | unit u,a=1,q=0; u=0; q=1,2 | hinge ln Z₀(1)=0.458675145; u=0 gives 0=0; q=1 gives 0=ln1; ∫‖x‖dB₂=4ln2=2.772588722 | normalizations and junk values agree | none |
| 10.3 infinite atom | s_n=−1/(n+1), coefficients 1 | finite first N words have maximum −1/N; supremum over N is 0, attained by no word | theorem correct, Check false | R04 |
| 10.4 GHZ/multiplexing | finite two-word GHZ; geometric countable scores; pure 1 with empty/u tags | exp(ln2)=2; countable value 0.458675145; empty-tag LHS 1 versus RHS 2, u-tag LHS 2 versus RHS 2 | tag must be specified | R01 |
| 11.2 mask | main (0,0), one branch (e,1), d=(1,2) | total degree 3; score −2; multinomial coefficient 3; profile min(0,⟨e,x⟩+1); normalization 0.458675145 | minimum and score signs agree | none |
| 11.3 read scaling | 3-adic a=3, c=ln3; a=0 | ω(3)=ln3, so c≤ω(3) is equality; c=2ln3 fails; for a=0 the implication is true for every c | coefficient inequality oriented correctly | none |
| 11.4 roots/excess | pair intercept 2, word degree 2, polynomial 1+3X²; equal profiles | extraction value 3 and score −4; ex(f,f)=0; unit hinge threshold1 gives 0.458675145 | correct source/target and signs | none |
| 11.5 uniqueness | μ=δ_e; add δ₀; scalar projection and second difference | f(e,a)=(1−a)⁺, ∫₀∞f da=1/2; adding δ₀ changes mass by1 but changes every positive-threshold hinge by0; at y=0,z=e Fourier difference is 1−cos1=0.459697694 on both sides | exclusion of zero and finite weighting work | none |
| 11.7 repaired top tap | c=(0,0), alternatives (e,−1), (e,0), or omit c | finite 0.458675145; infinite; integrand −1 at zero, respectively | both top-pair conditions necessary | none |
| 12.1 density bound | p=(0,0), d=1,10,1000; p=(2,3e), d=10³⁰ | weighted LHS 0.651011,0.065436,0.022863,3.081192; RHS 189666.054616 in every case | agrees | none |
| 12.1 negative control | d=1000, p=(−δ,0) | cone0, ideal=e^δ/(2π); weighted LHS 3.981090874·10¹⁰ > 189666.054616 | p₁≥0 excludes failure | none |
| 13.1 two-wire estimate | one row, any destinations, s=−2 or 2; a=b=0, any row count | Gaussian coefficient √ln1=0; volume/call 2/2 or 0/0; at a=b=0 error and RHS both0 | boundary cases agree; not a replacement for the theorem | none |
| 13.1 constant | max-norm half-space radial integral | integral π; ρ=16e²7!≈595853.483818; C≈2383470.948528 | source constant and README agree | none |

The incorrect plan rows are not source defects: the source and README retain their hypotheses. The unknown existence of a Gaussian-width price is expressly separated from the conditional theorems; no theorem here proves existence by assuming its own conclusion. The ordinary-width entry, cut and ℓ² prices provide concrete controls without being substituted for the Gaussian-width target.

**Pinned libraries and duplication by object.** The following declarations were opened at the supplied pins. Paths in this table are library-repository paths. Core carriers and existing operations are imports, not targets to recreate. In particular, the native intrinsic-volume definition is an interpolated Steiner coefficient; it does not itself prove the Gaussian formula. The finite convex hull and the spherical formula supplied by SpectralPointsOfPlacedTensors are essential inputs.

| Declaration(s) opened | File and line at the pin | Relevant content or limitation |
|---|---|---|
| `AbsoluteValue`, `IsNonarchimedean` | `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:36`; `Mathlib/Algebra/Order/Ring/Basic.lean:108` | Multiplicative absolute value and its separate ultrametric predicate; no ultrametric property is inferred merely from the first structure. |
| `RingEquiv`, `Matrix`, `EuclideanSpace`, `EReal` | `Mathlib/Algebra/Ring/Equiv.lean:70`; `Mathlib/LinearAlgebra/Matrix/Defs.lean:56`; `Mathlib/Analysis/InnerProductSpace/PiL2.lean:113`; `Mathlib/Data/EReal/Basic.lean:36` | Native carriers; Matrix is a function type and adds no finiteness hypothesis. |
| `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map` | `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64`, line 125 | Gaussian on finite-dimensional real inner-product spaces, invariant under linear isometry equivalence. |
| `ProbabilityTheory.gaussianReal` | `Mathlib/Probability/Distributions/Gaussian/Real.lean:222` | Mean and nonnegative variance; variance zero is a Dirac measure. |
| `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` | `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:68` | Countably generated filter, eventual measurability and domination, integrable bound, a.e. convergence; applicable to the real atTop limit in §1.2. |
| `Isometry.affineIsometryOfStrictConvexSpace` | `Mathlib/Analysis/Convex/StrictConvexBetween.lean:143` | Affine isometry associated to an isometry into a strictly convex real space. |
| `Subadditive.tendsto_lim` | `Mathlib/Analysis/Subadditive.lean:158` | Fekete limit with the required lower bound; §4.6 applies it to −a_n. |
| `Filter.limUnder`, `tsum` | `Mathlib/Topology/Defs/Filter.lean:270`; `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean:144` | Choice of a limit does not assert convergence; tsum is generated additively from tprod and returns zero for a nonsummable family. |
| `Matrix.diagonal_transvection_induction_of_det_ne_zero` | `Mathlib/LinearAlgebra/Matrix/Transvection.lean:732` | Square finite matrices over a field with nonzero determinant. |
| `ConvexOn.map_sum_le`, `convexOn_exp` | `Mathlib/Analysis/Convex/Jensen.lean:66`; `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:62` | Nonnegative weights of total one for the finite convexity argument. |
| `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le` | `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`; `Mathlib/Analysis/Complex/Exponential.lean:564` | Positive logarithm argument; local exponential remainder estimate. |
| `Real.add_one_le_exp`, `Real.pow_div_factorial_le_exp` | `Mathlib/Analysis/Complex/Exponential.lean:659`, line 284 | Estimates used in §12.1; factorial bound applied at 2+u ≥ 0. |
| `isLUB_hasSum` | `Mathlib/Topology/Algebra/InfiniteSum/Order.lean:102` | Generated by to_additive from isLUB_hasProd; requires nonnegative terms and HasSum. |
| `MeasureTheory.Measure.map`, `MeasureTheory.Measure.withDensity` | `Mathlib/MeasureTheory/Measure/Map.lean:98`; `Mathlib/MeasureTheory/Measure/WithDensity.lean:38` | Pushforward requires a.e. measurability for its intended meaning; density uses ENNReal. Neither supplies finiteness automatically. |
| `MeasureTheory.integral_fun_norm_addHaar` | `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:299` | Radial integral formula used for the plane slices. |
| `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` | `Mathlib/MeasureTheory/Integral/Layercake.lean:494` | Nonnegative layer-cake identity. |
| `MeasureTheory.Measure.ext_of_charFun` | `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259` | Complete second-countable real inner-product space and finite measures; §11.5 constructs those finite measures first. |
| `riesz_extension`, `RealRMK.rieszMeasure` | `Mathlib/Analysis/Convex/Cone/Extension.lean:144`; `Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66` | Positive-functional extension and representation; Site supplies the locally compact Hausdorff Borel carrier. |
| `integrable_one_add_norm`, `Nat.multinomial` | `Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:134`; `Mathlib/Data/Nat/Choose/Multinomial.lean:69` | Integrability for exponent greater than dimension, here 4 > 3; natural multinomial coefficient. |
| `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum`, `TauCeti.softMaximum_le_sup'_add_log_card_div` | `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51`, lines 219 and 235 | Real soft maximum, used at inverse temperature 1/w. The extended-real empty value must be supplied separately. |
| `TauCeti.intrinsicVolume` | `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109` | Definition via Steiner interpolation; Gaussian representation is additional mathematics. |
| `TauCeti.Probability.stdGaussian_map_norm`, `TauCeti.Probability.integral_id_chiMeasure` | `TauCeti/Probability/Distributions/Chi/Gaussian.lean:60`; `TauCeti/Probability/Distributions/Chi/Moments.lean:98` | Chi norm distribution and mean, with nonnegative degrees and positive scale. |
| `TauCeti.Probability.uniformSphereMeasure`, `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` | `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean:85`, line 283 | Sphere probability and Gaussian direction/radius product law; positive dimension supplies a sphere point. |
| `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` | `TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82` | S-finite invariant sphere measure; the measure constructed in §9.2 is finite. |

Object searches in both pins and the roadmap collection found the Gaussian-width owner already cited in §1.1 and the spherical/intrinsic-volume owner cited in §1.2. They did not find an existing tariff/scored-view/Bose-density/switch construction to import instead. The related pinned `TauCeti.lintegral_ofReal_sub_sub_eq`, `TauCeti/MeasureTheory/Integral/LayerCake.lean:589`, is a quadrant-tail identity on ℝ², not the separable-Hilbert measure-determination theorem. Likewise characteristic-function uniqueness and sphere-law uniqueness are genuine inputs to §§11.5 and 9.2, not duplicates of those targets. The other Gaussian-width search hits concern comparison inequalities or widths of Gaussian laws, not this new Gaussian/intrinsic-volume identity.

**Supplier resolution.** Main was used for existing roadmaps, including ArithmeticTensorPrices; its open revisions were inspected for drift, not substituted for main. The two new supplier roadmaps were read at SpectralPointsOfPlacedTensors #6836, head 811058e, and ArithmeticTensorPricesPartII #6991, head 571f6d5. File references below mean `TauCetiRoadmap/<roadmap>/README.md` at that main or head. This table includes all cross-roadmap Needs citations, including unchanged ones, resolved again in this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | yes, main line 324 | yes | Gaussian width as Gaussian expectation of the support supremum. |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes, #6836 lines 670–677 | yes | Intrinsic volume and spherical normalization; Gaussian conversion is proved here. |
| 1.2 | StandardDistributions §§10.4 and 12.1 | yes, main lines 5776 and 8132 | yes | Chi mean and Gaussian polar decomposition; d ≥ 1 retained. |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | yes, #6836 line 670 | yes | Finite-set intrinsic-volume laws. |
| 1.4 | StandardDistributions §10.4 | yes, main line 5776 | yes | Chi mean in dimension three gives the constant four. |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes, #6836 line 78 | yes | Grouped finite-leg placed tensors, including zero tensors. |
| 2.3 | ArithmeticTensorPrices §§8.1 and 8.4 | yes, main lines 525 and 577 | yes | Bit soft maximum and local-price/block laws. |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 and 9.2 | yes, main lines 557, 577, 596 and 631 | yes | Nonarchimedean local/geometric prices, sums and movement. |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | yes, #6991 line 67 | yes | Translation invariance with pair width equal to distance. |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | yes, #6836 line 78 | yes | Tensor/layout dictionary on grouped legs. |
| 2.5 | ArithmeticTensorPrices §§8.1 and 8.4 | yes, main lines 525 and 577 | yes | Existing bit units and block framework; archimedean operator-norm variant is new here. |
| 4.1 | ArithmeticTensorPrices §9.1 | yes, main line 618 | yes | Simple tensors and entry bound. |
| 4.3 | ArithmeticTensorPrices §§8.4 and 9.2 | yes, main lines 577 and 631 | yes | Constant-score direct sums, copies and ordinary sums. |
| 4.3 | LargeDeviations §6.1 | yes, main line 750 | yes | Finite-alphabet type counts and multinomial estimates. |
| 4.4 | ArithmeticTensorPrices §9.2 | yes, main line 631 | yes | Relocation cost. |
| 4.4 | ArithmeticTensorPricesPartII §§1.1 and 1.2 | yes, #6991 lines 43 and 67 | yes | Joint convexity and translation at distance pair widths. |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | yes, main line 139 | yes | Fekete limit with the finiteness/boundedness established here. |
| 7.4 | ArithmeticTensorPrices §8.1 | yes, main line 525 | yes | Existing soft maximum, including its empty extension. |
| 7.4 | OnlineConvexOptimization §3.2 | yes, main line 336 | yes | Finite Gibbs entropy variational formula. |
| 7.5 | OnlineConvexOptimization §3.2 | yes, main line 336 | yes | Entropy of the finite row fractions. |
| 9.1 | StandardDistributions §1.3 | yes, main line 504 | yes | Geometric occupation law and moments. |
| 9.2 | StandardDistributions §12.1 | yes, main line 8132 | yes | Uniform sphere and its Gaussian realization. |
| 9.5 | StandardDistributions §§1.3 and 10.4 | yes, main lines 504 and 5776 | yes | Geometric cumulants and Gaussian radial mean. |

The prose ownership comparisons were also opened: MeanWidthAndCauchyFormulas §3.1, main line 233, states mean width of convex bodies, not §9.2's arbitrary invariant-measure statement; InfinitelyDivisibleLawsAndTriangularArrays §3.2, main line 313, states Lévy representation, not §11.5; AsymptoticExpansions §§5.2 and 5.9, main lines 731 and 964, concern fixed-amplitude asymptotic expansions, not the weighted pointwise estimate. Thus none supplies the new clauses verbatim. No missing section, upward edge, mutual ownership or new supplier gap was found.

Dependency-check output:

```text
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no second copy on main, no dropped cited id, no citation depending solely on an open revision, and no competing open change to this roadmap identified by the overlap check and the inspected heads. The board package index was consulted before checking absence. The closest-roadmap scopes were read: the revisions of ArithmeticTensorPrices retain its local-price ownership; GaussianModelsFromPlanarPricesPartII §Scope and ownership, lines 833–862, concerns normal forms and leg valuations, while this design's scores are on views. PortfolioTheory's scope, main lines 596–625, and DiscriminantAnalysisAndLogisticRegression's scope, main lines 535–564, have no common owned construction with this design.

Overlap check: read ArithmeticTensorPricesPartII (#6991), ArithmeticTensorPrices (main, #5447 and #7134), SpectralPointsOfPlacedTensors (#6836), GaussianModelsFromPlanarPricesPartII (#7258), PortfolioTheory and DiscriminantAnalysisAndLogisticRegression; local prices/soft maxima belong to ArithmeticTensorPrices, placement convexity/translation to ArithmeticTensorPricesPartII, placed tensors/intrinsic volume to SpectralPointsOfPlacedTensors, and Gaussian-model leg valuations to GaussianModelsFromPlanarPricesPartII and its suppliers. Scored views, tariff comparisons and the Bose/switch constructions here are distinct. Nothing is shared with the last two roadmaps; the results/headings list was empty.

**Headlines and downstream use.** The overview names five headline groups: the Gaussian first-intrinsic-volume formula; the price/local-price dictionary; Bose hinge and homogeneous integrals with hinge uniqueness; the weighted Bose-density bound; and the two-wire estimate. The additional invariant-measure formula is needed for the Bose headline. These correspond respectively to §§1.2, 2.4–2.5, 9.2/9.5/11.5, 12.1 and 13.1. The two larger product formulas named by the family are explicitly outside this part.

This is a design package: it contains no Suggested.lean. Thus there are zero sorried declarations to probe for padding, no imports or section-variable signatures to elaborate, and no module docstring to certify. The native Gaussian, intrinsic-volume, measure and real-analysis carriers make §§1.2, 9.2, 9.5, 11.5 and 12.1 candidates for direct headline signatures with concrete definitions. The dictionary and switch additionally need the tariff/layout/price/view/generator definitions planned here. Their eventual signatures must use those actual carriers; this review does not certify a future encoding or a stand-in. The backticked library identifiers in the README resolve to the pins; names in plan records are proposals, not declarations already present.

Downstream use: Gaussian first-intrinsic-volume formula, 5 clauses: finite nonempty set and intrinsic volume → SpectralPointsOfPlacedTensors §8.1; ambient finite-dimensional subspace → §1.2 and native subspaces; standard Gaussian → `ProbabilityTheory.stdGaussian`; normalization → §1.2 with StandardDistributions §§10.4 and 12.1; orthogonal far-point limit → §1.2's dominated-convergence argument.

Downstream use: Bose hinge/homogeneous formulas and measure determination, 6 clauses: densities and parameter scope → §9.1; integrability → §9.3(d); occupation partition function → §9.1 and StandardDistributions §1.3; hinge and homogeneous values → §9.5(f)–(h); invariant-measure reduction → §9.2; s-finite separable-Hilbert uniqueness, no mass at zero and integrable hinge tails → §11.5 with finite weighted-measure characteristic-function uniqueness at the pin. R03 corrects the plan's separate zero-frequency square-integrability overclaim.

Downstream use: two-wire estimate, 8 clauses: finite nonempty rows and field → §13.1; nonarchimedean tariff and conditional price → §§2.1 and 2.3; switch → §§5.2 and 13.1; volume and its limit → §§5.3 and 7.1; positive r and arbitrary destinations/scores → §13.1; Gaussian call → §13.1 and `ProbabilityTheory.gaussianReal`; one universal constant independent of all those parameters → §§12.1 and 13.1; packet comparison → §§10.4, 11.6 and 11.7. R01 fixes the tag choice needed by the multiplexing clause of that comparison. Planned consumers do not supply a prerequisite back to this part.

**Source expression and arrangement.** The 15 sampled passages were compared with their sources, together with the repaired layout and scored norm, tagged-generator sum, fee, homogeneous-integral and top-tap passages: 21 passage comparisons in all. Formulae, standard terminology and short unavoidable statements agree, but no copied expressive paragraph, example list, table or figure was found. The manuscript's contents and relevant section headings were read. It places its mask material in §3.4 before scored prices and volumes in §3.10; this roadmap instead puts the definitions and limits needed by the switch first. Its layers do not reproduce a run of manuscript sections. The library's corresponding modules are connected by the same mathematical necessities made explicit in the Needs lines: §§3.3→4.1–4.5→5.3→7.1; §§9.1→9.3/9.5→11.2–11.7; and §§10.4/11.7/12.1→13.1. Independent ingredients such as finite-width limits and invariant-measure reduction have their own derivations. No claim is made that every admissible topological ordering is uniquely forced.

Source independence: 21 passages compared with 2 sources; no copied expressive passage found. OAI26lib has the largest share, appearing in 48 of 49 section locator blocks. Its module headings/import structure and OAI26RHE's contents were compared with the layers: no unforced source-section arrangement found, and no source table, figure or dataset reused.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor geometry behind the arithmetic and Euclidean product formulas. This connection is supported by the manuscript and source declarations.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting the publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. Its bottom interfaces are the pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; no Suggested.lean is supplied). No one-tactic probe, #check audit or claim of a sorry-only elaboration was made.
- OAI26lib was read as source text, not built. This review does not certify the complete transitive proof/axiom dependency of its instances, or the manuscript's global Riemann-hypothesis claim.
- The historical random sampling reported in §12.1 has no recorded seed or sampling distribution and was not reproduced. The deterministic numerical controls and the displayed analytic bound were checked instead.
- The later product-formula parts are described as planned consumers. Their future implementations and the existence proofs they are to provide were not certified here; no current prerequisite was assigned to them.
- No requested source text was inaccessible. Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "32c8ef5a50ed5f3e239444861a441cd10f4b8821", "job": "REV-DESIGN-ArithmeticTensorProductFormula~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
