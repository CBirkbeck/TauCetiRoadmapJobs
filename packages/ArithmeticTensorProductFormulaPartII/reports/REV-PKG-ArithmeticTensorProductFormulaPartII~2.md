<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7929485316 -->
Review (codex) of 02d81c3

Verdict: needs_changes

**Source independence:** 20 section passages compared with 2 sources: the fifteen sampled sections plus §§2.1, 3.3, 3.4, 4.5 and 8.2; no copied explanatory prose, source table or exercise list found. OAI26lib has the largest share, 38 of 45 source-to-locator-block assignments; OAI26RHE has 7. The manuscript's contents on printed p.16 and the library's module organization were compared. The nine layers do not follow a run of manuscript sections: mixture inputs precede the tensor formula, and source Bose modules are distributed over four layers. Dependencies force prices before geometry/sectors, devices before the formula and doubling, and these before width; Layer 2 is a cross-development comparison.

**Research link:** The README and OpenAI (2026), OAI26RHE Definitions 3.54–3.59 and OAI26lib Bose/Assembly, connect these probability and tensor-geometry results to the programme for elliptic L-function zeros, ranks and Tate–Shafarevich finiteness. The reviewed targets are the mixture, price, one-row, doubling and width results, not the downstream end goals.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and fit tests for the OpenAI tensor-geometry development. The opened sources carry the central notions and headlines; the density and finite-span extensions use ordinary analysis. The field is mathematics. OAI26RHE is a 2026 preprint and OAI26lib a formal repository, not a verified refereed venue.

1. **F01** (P2) The general CN inequality still has two scheduled owners.

   An implementer is still given the same general result as work of two roadmaps. In `packages/ArithmeticTensorProductFormulaPartII/README.md`, §4.5, lines 594–615, and Scope and ownership, line 1332, the package owns the CN inequality for every member of a closed class of finite pseudometrics stable under pullbacks, positive rescaling and insertion and satisfying the two wire laws. In pull request 6991 at `571f6d5`, `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md`, §6.2, lines 569–590, has exactly these hypotheses and explicitly states that general conclusion in route step 2, line 588. Both use OAI26lib `Transcendence/Tensor/WireGeometry/Comparison.lean`, `Family.cat`. On x=(0,0), y=(2,0), o=(1,0), z=(1,1), t=1/2, both give 1 ≤ (2+2)/2−4/4 = 1.

   Re-raised: F01. The new explanation at line 1332 says that “no statement of that roadmap carries it” and that a proof along the supplier's route also proves §4.5. The distinction between a headline and an intermediate result does not resolve ownership: the supplier's route already plans this exact intermediate theorem. Allowing a different proof of its headlines does not assign that planned result a second owner, and the acceptance file is not an exhaustive catalogue of supplier results. Carry §4.5(f), including its displayed statement and Checks, as a citation of ArithmeticTensorPricesPartII §6.2, route step 2; adjust the ownership sentence accordingly. Keep §4.6's application to general nonarchimedean prices. This preserves the CN statement requested in the filed text, board issue 40700, §4, through its existing owner and preserves the computed witness.

2. **F02** (P2) The Layer 6 example omits the hypothesis needed for its one-tap formula.

   The example would make an infinite model value equal to zero. In `packages/ArithmeticTensorProductFormulaPartII/README.md`, Layer 6, Examples, line 1025, “model(r, {p}) is the hinge cost hc(d(site p, site r), score r − score p)” is unconditional. Take one site a, the trivial absolute value on ℚ, and the zero-width entry-size price from the Conventions: nonzero finite tensors have price 0. Put r=(a,0), p=(a,1). The model tensor is 1 at (n,n), with score n, for every natural n. A trial with one position and one row at (n,n) therefore has value n; hence model(r,{p})=+∞. These are the actual definitions in `Suggested.lean`, lines 344–349 and 360–377. But the claimed right side is hc(0,−1)=0 by the README's D=0 convention, line 56.

   Add “If p has lower score than r, or p=r,” to this example, matching §6.4(f), line 910, and §6.8. For the corrected same-site case p=(a,−1), the scores on the diagonal are −n and their supremum is 0, agreeing with hc(0,1)=0; for p=r both sides are also 0. The positive-distance lower-score case remains the stated geometric-wire formula. No theorem signature needs changing.

**Summary.** Changes are needed: the previous duplicate-ownership finding remains, and the unqualified one-tap example is false for a higher-score tap. The ten headline signatures elaborate with only `sorry` warnings; the sampled source statements and computations are recorded below. There are two P2 findings, no small corrections and no format notes; the current base-package supplier addition could not be revalidated.

## Questions for the author

- Which current base-package head carries the claimed InfinitelyDivisibleLawsAndTriangularArrays §3.8 addition? The contract at `packages/ArithmeticTensorProductFormulaPartII/README.md:1492` attributes it to ArithmeticTensorProductFormula. On main, `TauCetiRoadmap/InfinitelyDivisibleLawsAndTriangularArrays/README.md` ends Layer 3 at §3.7, line 411. The available `packages/ArithmeticTensorProductFormula/design/README.md:1519` instead states the general hinge-uniqueness theorem in its own §11.5. The current base package README and addition are unavailable in the supplied heads. The earlier review read an addition, so absence from this checkout alone is not a verified deletion and is not a new finding.

## Verified sound

The review covered the 38 numbered README sections, both supplier units, all 44 Lean declarations, metadata, the source manifest and the nine numbered sections of the filed text. It used Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, and OAI26lib source text at `25d68c071b4859f800ddbe07a3d51f37830104d2`. The package's mathematical files were not edited.

### Previous finding and changed text

| previous finding | repaired passage checked | disposition |
| --- | --- | --- |
| F01, also called R01 in the earlier tables | Scope, line 1332: “the inequality appears there inside their proof, as step 2 of its route” and “a proof of §6.2 along that route proves 4.5 with the same argument” | **Not repaired.** The equality of the two mathematical statements is confirmed; the new explanation does not remove duplicate ownership. Re-raised as R01. |

The repair changed the ownership paragraph, not the mathematical formulas. I checked its three claims against the supplier: §6.2's labelled conclusions are (a) and (b); its route also states general CN; §4.5 explicitly needs §6.2. The first and third are correct, while the inference that an intermediate theorem has no owner is R01. I searched the other ownership claims for the same pattern: Λ is explicitly attributed to PressureLawsAndTaggedPackets; the native Gaussian/Laplace interfaces and the base's layouts/Bose comparison are cited; §4.6's arbitrary-valuation application is distinct from the supplier's local-price setting. No additional duplicate was established.

For untouched material I retained only the earlier review's explicit computations, including the theta values, crossing controls, compactness/insertion examples, histogram and contraction tests, and infinite-wire calculation. I independently checked the new seeded sample, the headlines, the repaired ownership passage and its CN controls, and the portions previously described without numerical tests, notably products, billing, increments and the abstract doubling rules. R02 is in an example that the earlier positive-gap tests did not cover.

### Adversarial computations

Here h(D,c)=−D ln(1−exp(−c/D)) for D,c>0, with the README's h(0,c)=0. Decimal values are rounded. A successful instance is a consistency test, not a proof of the general theorem. The following table covers all fifteen sampled sections, every Lean headline and both findings.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 mixture and its homogeneous tail | E=ℝ, ρ=δ₂, f=absolute value, a=2 | P(2∣Z∣>2)=2(1−Φ(1))≈0.317310508 on both sides; variance 2 instead would give ≈0.157299 | scale, not variance, is mixed | none |
| 1.1 radial normalization | t=x=1 | 2Σₙ≥1 exp(−n²/2)=1.506628288; inverse-law tail √(2π)=2.506628275; deficit 0.999999987 | coefficient 2/t and inverse scale agree | none |
| 1.1 degenerate parameters | E={0}; separately t=0 and t=−1 | restriction off 0 gives ν=Λ=0; ofReal(2/t)=0 gives ν_t=0 for both nonpositive t | totalized definitions agree with conventions | none |
| 1.2 theta defect, unchanged control | x=1/2,1,2 | direct/dual values respectively 0.999986051, 0.913565189, 0.499993025; at 1/2, 1−D=0.0000139494 ≤ exp(−2)=0.135335283 | sign and normalization consistent | none |
| 1.3 finite defect and Lean existence theorem | t=1, E=ℝ; then E={0} | masses 1 and 0, each ≤1; Λ−ν=∂ in the radial-tail construction | positive dimension is needed for mass equality, not for the bound | none |
| 1.4 density and Lean density theorem | dimensions 1,2,3, outside radius 1 | density coefficients 1,1/2,1/π; radial integrals 2,π,4 equal √(2π)E∥G∥ | Gamma factor and exponent agree | none |
| 1.4 dilation | E=ℝ, pushforward by multiplication by 2, set (1,∞) | Λ((1/2,∞))=2=2Λ((1,∞)) | pushforward direction correct | none |
| 1.5 tails and Lean hinge theorem | ∥x∥=a=t=1; then x=0 | half-space mass 1/(e−1)=0.581976707; hinge Σe⁻ⁿ/n=0.458675145=h(1,1); at x=0 both hinge sides 0 | positive thresholds and zero-vector extension correct | none |
| 2.1 Lean Bose identification | Site, radius 1 and unit half-space at 1 | B₀ density ≈0.317083560; ν₁ and B₀ tails 0.581976707 and hinges 0.458675145; Λ density 1/π and tail 1 | ν₁ and Λ are distinguished | none |
| 3.4 Lean folding and block-sum targets | two rank-one diagonal blocks for a cut price, width 1; then cancellation T+(−T) | block sum price ln2=0.693147181=soft₁(0,0); cancellation price −∞≤ln2 | equality needs blocks | none |
| 4.5–4.6, changed ownership claim and Lean CN | Euclidean x=(0,0), y=(2,0), o=(1,0), z=(1,1), t=1/2; unit tripod | Euclidean 1≤1; tripod 1≤3; same results in both roadmaps | mathematics agrees; ownership duplicated | R01 |
| 4.5 negative control and endpoints | ℓ∞: endpoints (0,0),(2,0), midpoint (1,1), z=(1,−1); also t=0,1 | ℓ∞ gives false 4≤0; endpoints give d(x,z)²≤d(x,z)² and d(y,z)²≤d(y,z)² | two wire laws have content; fraction convention correct | none |
| 5.3 products | scalar coefficient 3 at the 3-adic absolute value, score 2; coefficient 1, score −1 | factors 2−ln3=0.901387711 and −1; product 1−ln3=−0.098612289 equals their sum | tensor product and added score agree | none |
| 5.3 sums, with 5.4 wire control | two finite wire entries of scores 0,3, D=1 and D=0 | soft₁=ln(1+e³)=3.048587352; soft₀=3 | finite-support sum bound has the correct zero-width branch | none |
| 5.3 zero product and zeroth power | zero tensor times any tensor; n=0 | product sector −∞, agreeing with the specified EReal multiplication convention; unit tensor has sector 0=0·sector | junk values are explicit | none |
| 6.2 devices and bills | reader coefficient 2, score 3; device coefficient 3, score 2, at the 3-adic absolute value | read coefficient 6, total score 5: bill 5−ln3=3.901387711; factors give 3+(2−ln3), same value | coefficient evaluation and score signs agree | none |
| 6.2 model tensor | one tap, D=2, score gap 1 | tensor 1 on n=e and 0 otherwise; score −n; sector −2ln(1−e⁻¹ᐟ²)=1.865504259 | device model agrees with concrete Lean model | none |
| 6.4 model identities | empty taps; repeated tap p at D=2, gap 1; common score shift 7 | empty 0; union of the same tap 1.865504259, not twice that; shift changes score by 7(n−e)=0 on the support | set union and support cancellation correct | none |
| Layer 6 example, line 1025 | one site, zero-width entry-size price, r=(a,0), p=(a,1) | one-row trials give 0,1,2,…, so model=+∞; h(0,−1)=0 | false without goodness/lower-score condition | R02 |
| corrected Layer 6 example | same price, p=(a,−1), or p=r | diagonal scores −n, supremum 0=h(0,1); for p=r, 0=h(0,0) | proposed qualifier passes the counterexample family | R02 |
| 6.5 increment/via consistency | r=(0,0), q=(0,−1), p=(1,−2), H={q}, G={p} on a Euclidean line | model(r,H∪G)=h(1,2)=0.145413458; model(r,H)+model(q,G)=0+h(1,1)=0.458675145 | bound has the stated direction | none |
| 6.7 thermal scaling | one tap D=1, gap 2, T=2; compare gap 1,T=1 | billed gaps both 1; both thermal values 0.458675145 | division by temperature correct | none |
| 6.8 subadditivity and bound | F=G={p}, D=2, gap 1; equal score and D=1 | repeated-tap union 1.865504259≤3.731008518; equal-score restriction to N letters has value ln N→∞ | goodness is needed for the finite bound, as stated | none |
| 7.3 extrusion | r=(0,0), F={r,(1,−1)}, shift (1,−1), T=1 | new gain 2(k−1)⁺, integral 0.917350291; old value plus hinge 0.458675145+0.458675145 | nontrivial extrusion equality | none |
| 7.4 Lean one-row formula and threshold integrability | single tap ∥y∥=gap=T=1; empty F | thermal=hinge integral=0.458675145; integral of hinge values over threshold is π²/6=1.644934067; empty values 0=0 | positive-temperature formula and integrability agree | none |
| 7.5 convexity | endpoint distance/gap pairs (1,1),(3,3), midpoint (2,2) | h(2,2)=0.917350291=(h(1,1)+h(3,3))/2; wrong midpoint gap 1 gives 1.865504259>0.917350291 | score interpolation is essential | none |
| 8.1 doubling and iteration | f(t)=2ln t+4/t, width 2,c=2,t=1; n=3 and n=0 | doubling defect −2, absolute value 2=c/t; iterated error −3.5 with bound 4; n=0 error 0≤4 | signs and geometric error sum agree | none |
| 8.1 differences | preceding f minus g(t)=ln t−2/t, width 1,c=1 | g doubling defect 1; f−g defect −3, absolute value 3=(2+1)/1 | constants add under subtraction | none |
| 8.2 Lean uniform doubling | one tap D=gap=t=1,b=−1 | f(2)=0.932752130, f(1)=0.458675145; error f(2)−f(1)−ln2=−0.219070196; bound c/t=1/2 | explicit score-only constant works | none |
| 8.2 empty/zero profile | F=∅, then F={r} | f=0 and width 0; c=0, respectively (score r−b)/2≥0 | no extra nonempty-tap assumption | none |
| 9.1 cap and air width | s={0,1,2}, row 0, threshold-1/2 cap | width 2; Λ cap=2ln2=1.386294361; ν₁ cap=h(2,1)−h(2,2)=0.948153968; difference 0.438140393≤1 | defect controls error; c=card(s)=3 is uniform in price | none |
| 9.2 Lean flat width and finite-span clause | segment {0,1,2}; 3-4-5 triangle; singleton | √(2π)·2E(G⁺)=2; half perimeter 6; singleton Gaussian expectation 0 | widths 2,6,0 match intrinsic volume, independently of ambient embedding | none |
| addition 11.6 | ρ=δ₁+δ₂, positive-dimensional E; dilation −1; zero-dimensional E | mixture mass 2=1+1; reflection leaves Gaussian unchanged; off-zero restriction has mass 0 in dimension 0 | countable-mixture construction and absolute-value dilation fit | none |
| addition 3.11 | b=x=1; b=0 or x=0 | characteristic function at ξ=1 is 1/2; tail at 1 is e⁻¹/2=0.183939721; degenerate law mass 1, zero-scale Laplace mass 0 | nonzero-scale hypotheses and Dirac exception correct | none |

The zero-score example in §6.8 already correctly exhibits an infinite model. The error in R02 is the later unconditional summary of the wire formula, not a defect in that Check, in the lower-score theorem or in the Lean goodness predicate.

### Sources and locators

Both recorded sources were accessible in the legal cache. All fifteen sampled targets were checked at their declarations, including surrounding variable blocks; the source's finite-dimensional, Borel, positive-parameter, goodness and finite-set assumptions were compared with the README. Source paths below are relative to OAI26lib's `lean/OAI/NumberTheory`; line numbers refer to the cached extraction when supplied. The source development was read, not built.

| sampled target | text opened | result |
| --- | --- | --- |
| 1.1 | `RankCircuits/Momentum/Defs.lean`, intervalLaw, rayleigh, radialLaw, blend, ν, Λ, lines 17–47; OAI26RHE Definition 3.57, printed p.178 | matching 2/t factor, √(2V) scaling and off-zero restriction; inverse mixing description agrees |
| 1.3 | `RankCircuits/Momentum/Defect.lean`, CDF, law, tail, homogeneousLaw_eq, defect, Λ_eq, mass, lines 41–246 | probability defect, scaling, decomposition and mass bound agree; equality of mass uses positive dimension |
| 1.4 | `Momentum/Defect.lean`, map_ν; `Momentum/Homogeneous.lean`, map_Λ, Λ_tail, Λ_finite, Λ_zero, lines 135–176; `Momentum/Absolute.lean`, lines 34–54 | dilation, tails, σ-finiteness and absolute continuity agree; density is the package's explicitly derived Gamma-integral addition |
| 1.5 | `Momentum/Tails.lean`, ν_halfspace, Λ_halfspace, hinge integrability and ν_hinge, lines 57–165; `Momentum/Laplace.lean` | half-space and hinge formulas use positive thresholds and temperatures; zero vector is separately harmless |
| 5.3 | `RankCircuits/ScoreSector/Product.lean`, sector_tmul, sector_tpi, sector_tpow, lines 101–150; `Sum.lean`, sector_sum_soft, sum_bound, single, soft bounds, lines 66–116 | product, finite-family, support and extended-value conventions agree |
| 6.2 | `RankCircuits/Bose/Device.lean`, Device, Reader, pure, join, price, read, bill, Le, Same; Stock, Unit.Scalar, Model.model_val/model/model_index, Basic.hingeCost, Flat.Good | native model tensor and price agree; OAI26RHE Definitions 3.55–3.56, printed p.177, have multiple row variables, explicitly distinguished in the README |
| 6.4 | `Bose/Basic.lean`, model_empty, model_nonneg, model_wire, model_adjust, lines 35–56 and 133–134; `Model.lean`, mono, fit, insert, lines 56–66 | model_wire needs a lower-score tap or equality with the row; theorem has the condition, line 1025 does not (R02) |
| 6.7 | `Bose/Flat.lean`, billPair, thermal, Good.image, coe_thermal, lines 26–50 | positive temperature preserves goodness and makes the EReal-to-real passage legitimate |
| 6.8 | `Bose/Basic.lean`, increment, model_subadd, model_via, model_attach_many, model_bound, model_real, lines 80–129 | unconditional extended-real inequalities; goodness for finiteness, as in the README |
| 7.3 | `Bose/Extrusion.lean`, tariff, rate, geometry instance and extrusion, lines 21–54 and 107–134; OAI26RHE Definition 3.59, printed p.180 | r∈F, goodness and negative translation score retained; source permits a real normed space, with the required geometry |
| 7.4 | `Bose/Formula.lean`, Heat.formula, Air.formula, Air.const, thermal_formula, model_formula, lines 61–128; manuscript one-row paragraphs, printed pp.179–181 | positive limiting temperature, finite dimension, Borel structure and goodness retained; representation and hinge identification route matches |
| 7.5 | `Bose/FlatMix.lean`, mix_strict, mix_eq, U_mix, lines 45–53, 87–95, 132–137 | same convex combination parameter for sites and scores; collinear norm calculation does not require an unmentioned inner product |
| 8.1 | `Bose/Doubling.lean`, definitions and subtraction/nonnegativity/iteration results, lines 17–53 | positive-t quantifier and 2c/t iteration bound agree |
| 9.1 | `Bose/Width.lean`, ridge_tail, integral_cap, Air.width_of_doubling, lines 106–206; `Echo.lean`, Echo, defect_bound, pin; `Assembly.lean`, Air.width_limit, lines 94–97 | nonempty finite set and the error uniform in the price index are retained |
| 9.2 | `Bose/Assembly.lean`, width_formula, lines 100–102 | exact-flat formula agrees; arbitrary-dimensional consequence uses the finite span and is identified as an addition |

The earlier “Route detail” qualifications were not treated as source certification. The source declarations behind products, models, flat mixing, extrusion, formula, doubling and width were opened. In particular, `Bose/Assembly.lean`, lines 43–86, states existence of a doubling constant but its proof gives precisely max(Σ(p.score−b),Σ(r.score−p.score))/2 for any admissible lower bound b. This supports the stronger explicit signature here. The density calculation uses the pinned Gamma integral, not an invented external density theorem.

The manuscript's printed locators were distinguished from extraction page markers: Definition 3.54 is on p.176, Definitions 3.55–3.56 on p.177, Definition 3.57 on p.178, Definition 3.58 and the one-tap discussion on p.179, and Definition 3.59 and the general one-row discussion on p.180. The width discussion on pp.130–131 uses an infinite-residue-field argument; the README explicitly compares it with the formal library's different general-valuation route rather than attributing that extra generality to the manuscript.

### Pinned interfaces and duplication audit

The following declarations were opened at the pins. Paths are relative to the respective library repositories. They establish the native inputs, not one-lemma proofs of the package's headlines.

| interface | declaration, file and line | scope checked |
| --- | --- | --- |
| absolute values and ultrametric condition | `AbsoluteValue`, `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:36`; `IsNonarchimedean`, `Mathlib/Algebra/Order/Ring/Basic.lean:108` | triangle inequality is part of the former; ultrametric inequality is a separate predicate |
| genuine ultrafilter and CDF carriers | `Ultrafilter`, `Mathlib/Order/Filter/Ultrafilter/Defs.lean:44`; `StieltjesFunction`, `Mathlib/MeasureTheory/Measure/Stieltjes.lean:113`, measure at 521 | ultrafilter is proper; CDF requires monotonicity and right continuity, explaining why no sorry-defined defect CDF is introduced |
| Gaussian construction | `stdGaussian`, `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64`; invariance at 125; basis description at 143 | finite dimension; Borel compatibility for its probability and invariance statements |
| scalar Gaussian/exponential | `gaussianReal_of_var_ne_zero`, `Mathlib/Probability/Distributions/Gaussian/Real.lean:225`; `expMeasure`, `Mathlib/Probability/Distributions/Exponential.lean:96` | variance density versus Dirac convention; rate 1 gives mean one |
| s-finite products and pushforwards | `Measure.prod_sum_right`, `Mathlib/MeasureTheory/Measure/Prod.lean:556`; `Measure.map_prod_map`, same file at 875 | countable s-finite summands and measurable maps |
| scalar measure changes | `Measure.addHaar_smul`, `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean:362`; `Measure.integral_comp_smul`, `Mathlib/MeasureTheory/Measure/Haar/NormedSpace.lean:94` | nonzero scalar, finite-dimensional Haar normalization |
| Gamma integration and layer cake | `integral_rpow_mul_exp_neg_mul_rpow`, `Mathlib/MeasureTheory/Integral/Gamma.lean:46`; `lintegral_comp_eq_lintegral_meas_lt_mul`, `Mathlib/MeasureTheory/Integral/Layercake.lean:494` | p>0, q>−1, b>0; measurable nonnegative integrands |
| measure uniqueness | `Measure.ext_of_generateFrom_of_iUnion`, `Mathlib/MeasureTheory/Measure/Restrict.lean:491`; `Measure.ext_of_charFun`, `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259` | finite spanning sets for the first; finite measures on complete second-countable inner product spaces for the second |
| theta transformation | `Real.tsum_exp_neg_mul_int_sq`, `Mathlib/Analysis/SpecialFunctions/Gaussian/PoissonSummation.lean:123` | positive Gaussian parameter |
| positive extension and representation | `riesz_extension`, `Mathlib/Analysis/Convex/Cone/Extension.lean:144`; `RealRMK.rieszMeasure`, `Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66` | majorization for extension; positive functional on a locally compact Hausdorff Borel carrier for representation |
| separation and norm rigidity | `geometric_hahn_banach_compact_closed`, `Mathlib/Analysis/LocallyConvex/Separation.lean:198`; `InnerProductSpace.ofNorm`, `Mathlib/Analysis/InnerProductSpace/OfNorm.lean:206` | compact/closed convex separation; full parallelogram identity |
| characteristic-free Taylor input | `Polynomial.taylor`, `Mathlib/Algebra/Polynomial/Taylor.lean:40` | substitution by X+r over a semiring, no factorial division |
| Laplace law | `laplaceMeasure`, `laplaceMeasure_of_nonpos`, `charFun_laplaceMeasure`, `TauCeti/Probability/Distributions/Laplace/Basic.lean:222`, 232, 702 | invalid scale gives zero measure; positive-scale characteristic function does not itself state the Gaussian mixture representation |
| existing special Gaussian mixture | `multivariateTMeasure`, `TauCeti/Probability/Distributions/MultivariateT/Basic.lean:65`; law theorem at 126; bind formula at 143 | chi-squared probability mixing, not arbitrary s-finite mixing |
| soft maximum | `TauCeti.softMaximum`, `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51` | real finite partition function; no extended-real/zero-width sector theory |
| existing CN | `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti/Topology/MetricSpace/CATZero.lean:101` | presupposes CAT(0) geometry and a geodesic, so does not establish the price-distance theorem |

Object searches in both libraries, the roadmaps on main, the supplied open heads and board packages distinguished these inputs from s-finite scale mixtures, arbitrary-valuation crude prices, scored-sector suprema and the one-row model formula. No native theorem found supplies one of the ten headline conclusions outright. The two new StandardDistributions units are not duplicates of the existing multivariate-t probability-mixture and Laplace-law interfaces. The package is not a second copy of a roadmap on main.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation and ArithmeticTensorPrices from the three closest-roadmap lists. ArithmeticTensorPrices owns local prices, soft maxima and their standard laws; ArithmeticTensorPricesPartII owns placement convexity, wire laws, dual-test prices and the general metric-class CN step (R01); PlanarPricesInPositiveCharacteristic owns the dual-test/local-price identification and its positive-characteristic planar results; RankTestsAndBlockApproximation owns matrix-tuple tests and approximation bounds. The present package owns its general-valuation extension, sectors and devices. Also read SpectralPointsOfPlacedTensors (placed tensors and intrinsic volume) and PressureLawsAndTaggedPackets (Λ). No conflicting head, dropped cited id or colliding addition id was established.

### Supplier resolution and ordering

Open suppliers were read at ArithmeticTensorPricesPartII, pull request 6991, `571f6d5`; PressureLawsAndTaggedPackets, pull request 7656, `4300cfd`; PlanarPricesInPositiveCharacteristic, pull request 7654, `36ed10d`; SpectralPointsOfPlacedTensors, pull request 6836, `ccb2323`; and RankTestsAndBlockApproximation, pull request 7661. Existing suppliers were read on main, including the scope and dependencies of ArithmeticTensorPrices, CATZeroSpaces and StandardDistributions. Revisions of ArithmeticTensorPrices were compared for overlap, not consumed as replacement suppliers.

In the table, “base design” means the available `packages/ArithmeticTensorProductFormula/design/README.md`. It is useful mathematical evidence but is not represented as the missing current package head. Other named supplier files are `TauCetiRoadmap/<name>/README.md`. This distinction applies to every base citation below, not only to uniqueness.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes, line 118 | yes | Gaussian inverse-scale Λ, invariance, scaling, unit half-space masses |
| 1.1 | StandardDistributions Layer 11, addition | yes, proposed §11.6 | yes | generic s-finite scale mixture |
| 1.3 | StandardDistributions Layer 11, addition | yes, proposed §11.6 | yes | additivity transports the radial decomposition |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ invariance and scaling |
| 1.4 | StandardDistributions Layer 11, addition | yes, proposed §11.6 | yes | tails and absolute continuity |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ half-spaces |
| 1.5 | StandardDistributions §3.1 | yes, line 1071 | yes | native Laplace law, positive scale |
| 1.5 | StandardDistributions Layer 3, addition | yes, proposed §3.11 | yes | Gaussian variance mixture, with Dirac degeneracies |
| 1.5 | StandardDistributions Layer 11, addition | yes, proposed §11.6 | yes | evaluation of scale mixtures |
| 2.1 | ArithmeticTensorProductFormula §9.1 | base design, line 1123 | design: yes; package not revalidated | Bose measures and densities |
| 2.1 | ArithmeticTensorProductFormula §9.3 | base design, line 1183 | design: yes; package not revalidated | scaling and integrability |
| 2.1 | ArithmeticTensorProductFormula §9.5 | base design, line 1250 | design: yes; package not revalidated | hinge and partition formulas |
| 2.1 | ArithmeticTensorProductFormula §11.5 | base design, line 1519 | design: yes; package not revalidated | design has general uniqueness, including the B₀ case |
| 3.1 | ArithmeticTensorProductFormula §2.2 | base design, line 225 | design: yes; package not revalidated | layouts and local matrices |
| 3.1 | ArithmeticTensorProductFormula §3.1 | base design, line 369 | design: yes; package not revalidated | views and pushforwards |
| 3.2 | ArithmeticTensorProductFormula §2.1 | base design, line 195 | design: yes; package not revalidated | tariff |
| 3.2 | ArithmeticTensorProductFormula §2.3 | base design, line 257 | design: yes; package not revalidated | price laws |
| 3.2 | ArithmeticTensorProductFormula §2.4 | base design, line 290 | design: yes; package not revalidated | local-price dictionary |
| 3.2 | ArithmeticTensorPrices §§8.1–8.4 | yes, Layer 8 | yes | soft maxima, blocks and local prices; bits converted to nats |
| 3.4 | LargeDeviations §6.1 | yes, line 750 | yes | multinomial/type bounds and polynomial number of types |
| 3.5 | ArithmeticTensorPrices §9.2 | yes, line 631 | yes | sum, wire, label and moving-leg laws |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual-test prices |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, line 88 | yes | local-price interpretation at the trivial absolute value |
| 4.1 | ArithmeticTensorPrices §9.2 | yes | yes | pair pseudometric and moving legs |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | two wire laws; generic crude-price proof remains here |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes | yes | hypotheses on the class members |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes, line 567, route line 588 | yes | same general CN theorem; R01 |
| 4.5 | CATZeroSpaces §1.1 | yes, line 73 | yes | metric-space CN comparison |
| 4.5 | CATZeroSpaces §6.2 | yes, line 630 | yes | norm rigidity |
| 5.2 | LargeDeviations §6.1 | yes | yes | type refinement |
| 5.3 | ArithmeticTensorPrices §9.2 | yes | yes | finite sum bound |
| 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | wires and placement estimates |
| 5.4 | ArithmeticTensorProductFormula §7.4 | base design, line 992 | design: yes; package not revalidated | countable soft maximum |
| 5.4 | LargeDeviations §6.1 | yes | yes | finite-alphabet type argument |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes, line 43 | yes | joint placement convexity with one fraction |
| 7.4 | InfinitelyDivisibleLawsAndTriangularArrays Layer 3, claimed §3.8 | not on main; current base addition unavailable | not revalidated | main ends at §3.7; base design §11.5 states the required mathematics; see question |
| 8.2 | ArithmeticInterpolationDeterminants §1.1 | yes, line 408 | yes | Hasse jets with arbitrary multiplicities |
| 8.2 | ArithmeticInterpolationDeterminants §1.3 | yes, line 487 | yes | confluent determinant without characteristic restriction |
| 9.1 | ArithmeticTensorProductFormula §1.1 | base design, line 73 | design: yes; package not revalidated | Gaussian width normalization |
| 9.1 | ArithmeticTensorProductFormula §1.3 | base design, line 127 | design: yes; package not revalidated | intrinsic-volume identification |
| 9.1 | StandardDistributions Layer 11, addition | yes, proposed §11.6 | yes | homogeneous ridge/cap tail |
| 9.2 | ArithmeticTensorProductFormula §1.2 | base design, line 94 | design: yes; package not revalidated | finite-span extension |
| 9.2 | ArithmeticTensorProductFormula §1.3 | base design, line 127 | design: yes; package not revalidated | normalization and small-dimensional examples |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes, line 672 | yes | first intrinsic volume, with Gaussian formula deliberately not used there |
| addition 3.11 | StandardDistributions §3.1 | yes, line 1071 | yes | Laplace law and zero-measure convention at nonpositive scale |

Other comparison citations were checked: ThetaSeries §1.1, line 261, states lattice Poisson summation, while the one-dimensional Gaussian instance here is native; SpectralPointsOfPlacedTensors §§4.2, 4.4 and 8.3 describe trivial-valuation normalization, sums and the five-law width characterization; PlanarPricesInPositiveCharacteristic §5.2 is its convex-set shared-bit width theorem. They are comparisons, not substitutes for this package's arbitrary-valuation result. The base's feature-calculus comparison remains subject to the same current-head limitation.

For the two additions, StandardDistributions Layer 3 ends at §3.10 and Layer 11 at §11.5. The proposed §3.11 and §11.6 are the next free ids. The units state general distribution/measure results, with their own hypotheses and routes using the native inputs above. No implementation record line, hidden instruction or unresolved supplier demand occurs in either unit. No supplier Lean fragment is required by those layers' present signature practice. The additions were checked without applying them to the read-only supplier.

The dependency check returned:

```text
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge or cycle was reported. Every Needs line and layer dependency paragraph was read. The order 6.4 identities → 6.5 increment → 6.8 bound → 6.6/6.7 is coherent. Convexity §7.5 precedes its uses in §§7.3–7.4 without a cycle. Mechanical success does not certify the unavailable base-package addition.

### Lean acceptance and downstream use

`lake env lean` on `packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, from the pinned content checkout, succeeded with exactly ten `sorry` warnings and no other diagnostic. No missing Tau Ceti object required a build. A separate elaboration with `#check @name` for all 44 declarations confirmed the relevant binders: Borel/finite-dimensional hypotheses in integration theorems, arbitrary field and absolute value in crude prices, nonarchimedean price laws through `IsPrice`, full-domain distance preservation, goodness, positive temperature and nonempty finite width set. No hypothesis was lost from a definition that needs it.

All ten admitted theorems were tested on a copy with goal-closing branches for `simp`, `rfl` and `infer_instance`; all ten failed those probes. The native candidates inspected above give input theorems, not an exact one-lemma proof of a headline. In particular, native CN assumes CAT(0), and native Gaussian invariance does not identify either mixture or the Bose density. None of the retained targets is a small-value computation, a boundary case or a definition restatement.

| headline in the README | Lean declaration |
| --- | --- |
| finite defect with mass bound | `exists_lambdaMeasure_eq_nuMeasure_add` |
| general-dimensional Λ density | `lambdaMeasure_eq_withDensity` |
| integrable hinge formula | `integral_hinge_nuMeasure` |
| ν₁=B₀ | `nuMeasure_one_eq_boseMeasure` |
| crude-price folding | `crudePrice_fold` |
| exact block sum | `crudePrice_direct` |
| CN for price distances | `price_dist_sq_le_of_between` |
| one-row thermal formula on a flat | `thermalValue_eq_integral_profileGain` |
| uniform doubling estimate | `isDoubling_thermalValue` |
| width on a Euclidean flat | `width_image_eq_gaussianWidth` |

The 34 supporting declarations have real bodies and provide native-carrier constructions for these ten signatures. The finite-defect existential states the advertised conclusion; it does not pretend to define the heavy CDF construction. No `set_option`, sorry-defined data, inappropriate import, free predicate standing for an unstated condition or admitted example was found. Backticked identifiers attributed to this package were matched with their declarations. The core classification is appropriate for probability, analysis and tensor geometry.

Three consumer signatures were independently elaborated against the concrete definitions and the admitted finite-defect, one-row and width theorems. They required precisely the hypotheses listed above. Classical decidable equality for finite-set expressions is a representation requirement, not an extra mathematical assumption. This tests the statement interfaces, not the unproved conclusions or the unavailable supplier addition.

Downstream use: finite-defect/hinge interface, 5 clauses: finite-dimensional Borel E → Conventions and native `stdGaussian`; ν_t and Λ → §1.1 and PressureLawsAndTaggedPackets §1.2; t>0 → §1.3; finite defect and mass bound → §1.3(b) and its Lean theorem; integrable hinge normalization → §1.5(f) and its Lean theorem.

Downstream use: one-row formula, 7 clauses: field/absolute value/price → §§3.1–3.2 and `IsPrice`; full-domain placement and pair distances → §4.1 and the σ hypothesis; row and finite taps → §§6.1–6.2; goodness and finiteness → §§6.7–6.8; positive temperature → §6.7; gain and mixture → §§7.1 and 1.1; thermal integral equality → §7.4(d) and `thermalValue_eq_integral_profileGain`. Its proof's general hinge-identification provider is the claimed InfinitelyDivisibleLawsAndTriangularArrays §3.8 addition, not revalidated at the current base head; see Questions and Not verifiable.

Downstream use: width and air limit, 6 clauses: nonempty finite s → Layer 9 conventions; Gaussian width → ArithmeticTensorProductFormula §§1.1–1.3 (available design, current package not revalidated); distance convergence → §7.1; price-independent error → §8.2; convergence of widths → §9.1 using §§7.4 and 1.3; constant-air equality → §9.2(b) and `width_image_eq_gaussianWidth`. The arbitrary-dimensional extension restricts to the finite span, as in the available base §1.2.

### Filed text

Filed text: 9 sections compared; departures: none.

| filed section, board issue 40700 | package location | comparison |
| --- | --- | --- |
| §1 | §§1.1–1.5 and StandardDistributions additions | definitions, constants, source statuses and supplier requests retained; density added |
| §2 | §2.1 | Bose comparison, hinge uniqueness reference and annular limit argument retained; current supplier-head limitation recorded separately |
| §3 | §§3.1–3.5 | tariff/crude-price definitions and six consequences retained; PlanarPrices citation follows its current §1.4 |
| §4 | §§4.1–4.6 | limits, insertion, wire laws and CN retained; ownership of the requested general CN clause requires R01, without deleting that clause |
| §5 | §§5.1–5.4 | scores, trials and clauses (a)–(h) retained with support and infinite-wire hypotheses |
| §6 | §§6.1–6.8 | device and model statements retained; clause (f) split according to dependence on increment; R02 concerns an additional summary example |
| §7 | §§7.1–7.5 | convergence, extrusion and formula retained with T2 status; finite-dimensional filed forms stay beside broader source forms; convexity made explicit |
| §8 | §§8.1–8.2 | uniform quantifiers and explicit score constant retained; interpolation route remains stated |
| §9 | §§9.1–9.2 | air-limit and exact-flat statements retained; finite-span extension added; planar comparison follows §5.2 |

The existing corrections concerning zero-scale Laplace, the model-bound dependency cycle, convexity and annulus domination remain in place. No filed headline is replaced by a weaker status. The opening preserves the stated end goals and explicitly says that this package does not prove those distant results.

### Beyond the filed text

The package adds the general-dimensional density §1.4(g), explicit presentation of the general CN clause §4.5(f), convexity §7.5(e), the finite-span extension §9.2(c), additional Checks and examples, and ten Lean acceptance signatures with their necessary definitions. Its two supplier units make the filed distribution contracts concrete. R01 concerns ownership of the CN interface; R02 concerns one added explanatory sentence.

Source independence: 20 section passages compared with 2 sources: the fifteen sampled sections plus §§2.1, 3.3, 3.4, 4.5 and 8.2; no copied explanatory prose, source table or exercise list found. OAI26lib has the largest share, 38 of 45 source-to-locator-block assignments; OAI26RHE has 7. The manuscript's contents on printed p.16 and the library's module organization were compared. The nine layers do not follow a run of manuscript sections: mixture inputs precede the tensor formula, and source Bose modules are distributed over four layers. Dependencies force prices before geometry/sectors, devices before the formula and doubling, and these before width; Layer 2 is a cross-development comparison.

Research link: The README and OpenAI (2026), OAI26RHE Definitions 3.54–3.59 and OAI26lib Bose/Assembly, connect these probability and tensor-geometry results to the programme for elliptic L-function zeros, ranks and Tate–Shafarevich finiteness. The reviewed targets are the mixture, price, one-row, doubling and width results, not the downstream end goals.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and fit tests for the OpenAI tensor-geometry development. The opened sources carry the central notions and headlines; the density and finite-span extensions use ordinary analysis. The field is mathematics. OAI26RHE is a 2026 preprint and OAI26lib a formal repository, not a verified refereed venue.

## Not verifiable

- The current ArithmeticTensorProductFormula package README and its supplier additions were unavailable in the supplied package/open-head inventory. Its accepted design was read, and the earlier review's package/addition verification was not silently promoted to a fresh head check. In particular, the claimed general hinge-uniqueness addition at InfinitelyDivisibleLawsAndTriangularArrays §3.8 remains unverified this round. Main's §3.2, on Lévy triplets, is not a substitute for it.
- OAI26lib was read as source text, not built with its own toolchain. This review checks the located declarations, hypotheses and relevant proof steps; it does not certify every external proof body or the absence of admissions there.
- The remote RH, rank and Tate–Shafarevich conclusions in the motivation were not independently audited. They are not these acceptance targets.
- No cited source text required a new reference request. The two supplier additions were reviewed as units, not applied to the read-only supplier. No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "02d81c3609a999d22b403ec388d02062bd92b453", "job": "REV-PKG-ArithmeticTensorProductFormulaPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
