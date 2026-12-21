<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7926502121 -->
Review (codex) of 8387504

Verdict: needs_changes

**Source independence:** 20 section passages compared with 2 sources, with no copied explanatory passage found; largest share OAI26lib, 38 of 45 source-to-locator-block assignments (OAI26RHE 7). The manuscript's contents on printed p.16 and the library's module/import organization were compared: the nine layers do not reproduce a run of source sections. In the manuscript the relevant order is prices/width, metric geometry, sectors/devices, measures, one-row formula; here mixture inputs precede the formula. Library Bose files supply four layers, and the price layer draws from several module families. Needs force prices before geometry/sectors, these before the device consequences, then formula/doubling before width; Layer 2 is a comparison between developments rather than a copied module sequence.

**Research link:** The README and OpenAI (2026), OAI26RHE Definitions 3.54–3.59 and OAI26lib Bose/Assembly, place these probability and tensor-geometry results inside the programme for elliptic L-function zeros, rank and Tate–Shafarevich finiteness. The actual targets reviewed are the mixture, price, one-row, doubling and flat-width results, not those downstream end goals.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI tensor-geometry development's publication, personal-mathematics and fit tests. The opened sources carry the price, device, formula and width theory; Gaussian-mixture and finite-span extensions use ordinary analysis. The field is mathematics, with native measure, Gaussian and CAT(0) interfaces. OAI26RHE is a 2026 preprint and OAI26lib a formal repository, not a refereed venue.

1. **F01** (P2) The general CN theorem already belongs to ArithmeticTensorPricesPartII §6.2.

   An implementer would receive the same general theorem from two roadmaps. In `packages/ArithmeticTensorProductFormulaPartII/README.md`, §4.5, lines 594–615, the package makes it a target here; the ownership paragraph at line 1332 and the sentence at line 1338 expressly claim it as this roadmap's section. But `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md` in pull request 6991, head `571f6d5`, already states precisely this inequality in §6.2, route step 2, line 588. Its hypotheses at lines 569–575 are the same closed class, pull-backs, positive scaling, insertion and two wire laws. Step 2 concludes the inequality for every member d, not just for a Euclidean member. Both passages cite the same source theorem, OAI26lib `Transcendence/Tensor/WireGeometry/Comparison.lean`, `Family.cat`.

   Carry §4.5(f) as a citation of ArithmeticTensorPricesPartII §6.2, route step 2, and describe that roadmap as its owner in Scope and ownership. The citation can retain the displayed inequality and the Checks to explain the interface; it should no longer schedule another proof of the general theorem here. Keep §4.6, which applies it to distances of prices at arbitrary nonarchimedean absolute values. This also carries the requested CN clause of the filed text, board issue 40700, §4, by citation of its existing owner. The fact that the supplier is an open new roadmap prevents adding a section to it; it does not prevent consuming the result it already states. On the Euclidean witness x=(0,0), y=(2,0), o=(1,0), z=(1,1), t=1/2, both statements give 1 ≤ 1: the problem is duplicate ownership, not a different mathematical generality.

**Summary.** Changes are needed because the general CN theorem is planned here although the cited supplier already states it, with the same hypotheses, inside its proof of the tensor-free metric theorem. The mathematical tests below found no counterexample, and the ten Lean targets elaborate with only `sorry` warnings. There is one P2 finding, no small corrections and no format notes.

## Verified sound

I read the 38 numbered sections, the two supplier additions, the Lean file, metadata, source manifest and nine numbered sections of the filed text. The library pins examined were Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Source declarations were read at OAI26lib commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. No package mathematics was edited.

The generality is retained: arbitrary fields and nonarchimedean absolute values for prices, arbitrary absolute values and real charges for crude prices, arbitrary sets of sites, and s-finite mixing measures. The price geometry is derived for this larger class; the trivial-valuation statements of the other tensor roadmaps are not substituted for it. No algorithm, sorry-defined data, `set_option`, roadmap import or hidden instruction was found in the reviewed package files. The metadata's `core = true` fits its probability, analysis and tensor geometry content.

### Adversarial computations

Here hc(D,c)=−D ln(1−exp(−c/D)) for D,c>0. Values rounded below were recomputed from the displayed formulas. The equalities involving integrals use the elementary tail or geometric-series evaluations indicated, rather than a numerical quadrature assertion. These are separating tests and consistency checks, not proofs of the general theorems.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1, Gaussian mixture definition | E=ℝ, ρ=δ₂, f=absolute value, a=2 | mixture tail P(2\|Z\|>2)=2(1−Φ(1)); tail formula gives the same, about 0.317311 | agrees; using variance 2 instead of scale 2 would give about 0.157299 | none |
| 1.1, radial mixing and normalization | t=1, radial threshold 1 | 2Σₙ≥₁ exp(−n²/2)=1.506628288; inverse-law tail √(2π)=2.506628275 | deficit 0.999999987, between 0 and 1 | none |
| 1.1, zero-dimensional space and nonpositive t | E={0}; separately t=0 and t=−1 | restriction off 0 gives ν=Λ=0; ofReal(2/t)=0 gives ν_t=0 in both parameter cases | correct junk values | none |
| 1.2, theta equation | x=1/2,1,2 | direct and dual formulas give respectively 0.999986051, 0.913565189, 0.499993025 | agrees and decreases | none |
| 1.2, small-x bound | x=1/2 | 1−D=0.0000139494 ≤ exp(−2)=0.135335283 | bound holds | none |
| 1.3, decomposition and mass | E=ℝ and t=1; E={0} | defect mass 1 and bound 1; in dimension zero mass 0 and bound 1 | exact mass requires positive dimension, as stated | none |
| 1.4, radial tail and density | dimensions 1,2,3; radius 1 | density constants 1, 1/2, 1/π; radial integrals give 2, π, 4; √(2π)E\|G\| gives 2, π, 4 | constants and dimension dependence agree | none |
| 1.4, dilation | Λ on ℝ, multiplier 2, half-space (1,∞) | image mass Λ((1/2,∞))=2; 2Λ((1,∞))=2 | distinguishes push-forward from set dilation | none |
| 1.5 and Lean hinge target | \|x\|=a=t=1; x=0 | half-space tail 1/(e−1)=0.581976707; hinge integral Σₙ≥₁ e⁻ⁿ/n=0.458675145 equals RHS; x=0 gives integral 0 and totalized RHS 0 | positivity and zero-vector case agree | none |
| 2.1 and Lean Bose identification | Site, radius 1; unit half-space at 1 | Bose density 0.317083560; Bose and ν₁ half-space masses 0.581976707 and hinge values 0.458675145; Λ density 1/π and half-space mass 1 | the two measures ν₁ and Λ are not confused | none |
| 2.1, alternative limit route | A={\|x\|≥ε} in ℝ³ | ∫_A β* ≤4/ε; on the entire punctured space the integral is ∞ | retained annulus restriction makes the domination legitimate | none |
| 3.1, separating and gluing | two sites, two independent bits; one unseen bit | product layout has 4 distinguishable words and glues 4 choices; unseen-bit candidate identifies 2 distinct words | separation excludes the wrong model | none |
| 3.3–3.4 and both crude-price targets | ℓ¹ logarithmic price, flag off; T=e₀,U=e₁ | sum price ln 2=0.693147181; soft₁(0,0)=ln 2 | exact block rule | none |
| 3.4, folding without the block hypothesis | scalar T=1,U=−1 in characteristic 0 | price of sum −∞; soft₁(0,0)=ln 2 | inequality holds; equality would be false | none |
| 3.4, empty family | any nonempty supporting set | zero sum has price −∞; empty soft maximum is −∞ | both Lean targets include this case correctly | none |
| 3.5, conversion and charge | v=3-adic, k=2, scalar 3; k=0 | charged value −2 ln 3=−2.197224577 equals ln(v(3)²); at k=0 nonzero values are 1 and v′(0)=0 | zero at the origin must be stipulated; README does so | none |
| 3.5, dual-test units | binary cut wire of bit price 1 | nats price ln 2; width extraction (ln 2)/(ln 2)=1 | correct bit/nat conversion | none |
| 4.1, pull-back to one site | 3-adic scalar tensor 3 | original and pulled-back scalar prices −ln 3; nonempty image widths 0 | zero width does not assert zero scalar price | none |
| 4.2, Busemann law | ℓ¹ square with two midpoints | two midpoint distance 2, forced upper bound 0 | negative control excludes this table | none |
| 4.2, crossing law | square and choices in supplier §6.1 | ℓ¹ LHS 6 >3+√5=5.236068; Euclidean LHS 3√2=4.242641 ≤5.236068 | wrong metric is detected | none |
| 4.3, compactness | two-site cut widths i; then widths 1+1/(i+1) | first wire prices i ln 2 diverge; second converge to ln 2 while pair widths converge to 1 | boundedness hypothesis has content | none |
| 4.4, insertion | endpoints distance 1, t=0 and t=1/2 | inserted distances (0,1) and (1/2,1/2); both sums 1 | endpoint and midpoint cases agree | none |
| 4.5–4.6 and Lean CN target | Euclidean witness in R01; unit tripod; ℓ∞ square | respectively 1≤1, 1≤3, and false 4≤0 | mathematical statement sound on the positive tests; ownership duplicated | R01 |
| 5.1, histogram score | words 01 and 10; indicator of first letter being 1 | same counts (1,1); proposed non-score totals 0 and 1 | histogram invariance excludes that function | none |
| 5.2, scalar values, shift and degeneration | one letter, coefficient 3 at 3-adic v, score 2; then score 1; zero tensor | sector values 2−ln 3=0.901387711 and 1−ln 3=−0.098612289, difference 1; zero tensor gives −∞ | entry, shift and bottom conventions agree | none |
| 5.2, multiplier condition | scalar multiplier 3 at the 3-adic absolute value | multiplier changes logarithmic value by −ln 3; score compensation +ln 3 restores the original value | the score inequality cannot be omitted | none |
| 5.4, wires | two letters of scores 0,3 at distance 1; distance 0 | ln(1+e³)=3.048587352; max(0,3)=3 | positive-distance and zero-distance branches differ correctly | none |
| 5.4, infinite geometric wire | distance 1, scores −n | ln Σₙ≥₀e⁻ⁿ=−ln(1−e⁻¹)=0.458675145 | summability condition is met | none |
| 6.1–6.2, model and bill | one tap at distance 2, score gap 1 | tensor equals 1 on d=e and 0 off diagonal; geometric-wire sector −2ln(1−e⁻¹ᐟ²)=1.865504259 | direct model definition matches the device description | none |
| 6.3, tap union and repeated tap | two identical taps with sum exponent n | multiplication has n+1 presentations of xⁿ; stock equivalence keeps one model value hc, not 2hc | distinguishes device equivalence from word-set equality | none |
| 6.4 and 6.8, empty and repeated tap | F=∅; F=G={p} at distance 2, gap 1 | 0=0; union model 1.865504259 ≤3.731008518 | subadditivity is not additivity | none |
| 6.6 and 7.5, motion/convexity | distances/gaps (1,1),(3,3), midpoint (2,2) | hc(2,2)=0.917350291=(hc(1,1)+hc(3,3))/2; wrong midpoint gap 1 gives 1.865504259>0.917350291 | score condition is essential | none |
| 6.7, billing | gap 2 at temperature 2 versus gap 1 at temperature 1 | billed gaps both 1; values both 0.458675145 for distance 1 | temperature direction correct | none |
| 7.1, gains | r=(0,0), F={(1,−1)}, k=0,2 | maximum-profile differences 0,1; hinge (k−1)⁺ also 0,1 | row inclusion ensures nonnegativity | none |
| 7.2, convergence | one-tap distances 1+1/(i+1), temperature 1, gap 1 | hc(1+1/(i+1),1) tends to 0.458675145; predicted U same | limits fit the stated metric convergence | none |
| 7.3, extrusion | r=(0,0), F={r,(1,−1)}, shift (1,−1), T=1 | enlarged gain 2(k−1)⁺, integral 0.917350291; original integral plus hinge 0.458675145+0.458675145 | nontrivial equality, not just empty-profile case | none |
| 7.4 and Lean one-row target | one tap, gap=distance=T=1 | thermal 0.458675145; hinge integral 0.458675145; integral over a of hinge value π²/6=1.644934067 | formula and uniqueness integrability agree | none |
| 8.2 and Lean doubling target | one tap, gap=distance=t=1, b=−1 | f(2)=0.932752130, f(1)=0.458675145; error −0.219070196, absolute value ≤c/t=0.5 | sign and explicit constant agree | none |
| 8.2, zero-dimensional profile | F=∅, then F={r} | f=0, site width 0; c=0, respectively (score r−b)/2≥0 | no empty-site-width assumption is smuggled in | none |
| 9.1, cap and uniform error | s={0,1,2}, row 0, gap-2 probes | w=2; Λ cap integral 2ln 2=1.386294361; ν₁ cap integral 0.948153968, difference 0.438140393≤1; c=card s=3 | defect and score-only uniformity agree | none |
| 9.2 and Lean flat-width target | segment {0,1,2}; 3-4-5 triangle | √(2π)·2E(G⁺)=2 equals length; half perimeter=(3+4+5)/2=6 | Gaussian normalization and intrinsic volume agree | none |
| StandardDistributions addition 11.6 | ρ=δ₁+δ₂; dilation −1; E={0} | mixture mass 2 in positive dimension; reflected Gaussian unchanged; restriction off 0 gives mass 0 in dimension zero | additivity, absolute-value scaling and zero-dimensional convention agree | none |
| StandardDistributions addition 3.11 | b=1,x=1; b=0; x=0 | characteristic function at ξ=1 is 1/2; tail at 1 is e⁻¹/2=0.183939721; degenerate law has mass 1 versus zero-scale Laplace mass 0 | repaired nonzero hypotheses are present | none |

### Source checks

The seeded sample was checked against the following declarations and printed locators. “Agrees” means that the definition or theorem statement and its standing hypotheses support the package's assertion; it does not claim that I built the external development. The source's finite-dimensional, Borel, finiteness, nonzero and positive-parameter hypotheses were read with the declaration, including surrounding variable blocks.

| sampled target | source read | outcome |
| --- | --- | --- |
| 1.1 | OAI26lib `Momentum/Defs.lean`, `intervalLaw`, `rayleigh`, `radialLaw`, `blend`, ν and Λ, extraction lines 16–47; OAI26RHE Definition 3.57, printed p.178 | agrees; source V-rayleigh scaling is √(2V), coefficient 2/t, and restriction is off 0 |
| 1.4 | `Momentum/Defect.lean`, `map_ν`; `Homogeneous.lean`, `map_Λ`, `Λ_tail`, lines 119–180; `Absolute.lean`, lines 31–54 | dilation, homogeneous tails and absolute continuity agree; the general density is expressly a derived addition, not attributed to an absent source theorem |
| 3.5 | `QPrice/Nonarch.lean`, `toPrice`, `ofPrice`, `ofPrice_width`, `exists_target`, lines 20–95 | charge k≥0 in the converse and the origin convention in the power absolute value are retained |
| 4.2 | `PriceGeometry/Assembly.lean`, `knot_convex`, `convex`, `laws`; `Crossing.lean`, `finite_cross`, `crossing`; `Cut`, `Landscape`, `Slant`, `Splice`, `Controls`, `Grid` declarations named in the README | crude-price convexity and nonarchimedean-price crossing have the stated scope; integer-entry bounds are the crossing input |
| 4.3 | `PriceGeometry/Compact.lean`, `compact`, lines 138–173 | fixed v, pointwise eventual pair bounds, arbitrary site set and nonempty finite width sets agree |
| 4.4 | `PriceGeometry/Insert.lean`, `insert_many`, lines 247–253; `Assembly.lean`, `insert_raw`, `insert_cl`, lines 164–200 | arbitrary insertion index set and extension along inclusion agree |
| 4.5 | `Transcendence/Tensor/WireGeometry/Comparison.lean`, `Family.cat`, lines 301–304 | exact general CN conclusion; also already stated by the supplier, R01 |
| 5.2 | `ScoreSector/Basic.lean`, `sector_const_score`, `entry_le_sector`, `sector_eq_bot`, `sector_add_const`; `Mono.lean`, `sector_le_of_pull_mul`, `sector_le_of_contract`, `sector_le_of_pull_contract'`, `sector_le_deg_zero`; `Slice.lean`, `sector_le_of_hist` | values, local equivalences, score compensation and contraction/degeneration agree; the shifted contraction is the primed pull-contract theorem |
| 5.4 | `ScoreSector/Wire.lean`, lines 110–185; `Move.lean`, lines 24–76 | D=0 supremum, positive-distance summable exponential formula, finite-support moving-leg and placement rules agree |
| 6.2 | `Bose/Device.lean`, `price`, `read`, `bill`, `Le`, `Same`; `Stock`, `Unit`, `Model`, `Basic.hingeCost`, `Flat.Good`; OAI26RHE Definitions 3.55–3.56, printed p.177 | agrees; manuscript has several row variables and this source development one, a distinction the README expressly preserves |
| 6.8 | `Bose/Basic.lean`, `model_subadd`, `model_via`, `model_attach_many`, `model_bound`, `model_real`, lines 80–129 | goodness is required for the finite bound; subadditivity and via inequalities are not made conditional on it |
| 7.1 | `Bose/Flat.lean`, `Air`, `Heat`, `U`, lines 78–106; `Profile.lean`, `linear`, `excess`, `gain`, lines 23–34 | distances converge along the ultrafilter; temperature has positive limiting value; gain includes the row |
| 7.2 | `Bose/Flat.lean`, `tendsto_thermal`, `U_empty`, `U_wire`, `U_mono`, `U_insert`, `U_increment`, `U_attach`, lines 124–185 | arbitrary pseudometric E, goodness and both increment conditions agree |
| 7.3 | `Bose/Extrusion.lean`, `tariff`, `rate`, extrusion theorem, especially lines 132–134; OAI26RHE Definition 3.59 and following paragraph, printed p.180 | arbitrary real normed E in the source, r∈F, goodness and negative translation score agree |
| 9.1 | `GWidth.lean`, `gwidth`; `Bose/Echo.lean`, `Echo`, `echo`, `defect_bound`, `pin`; `Width.lean`, `ridge_tail`, `integral_cap`, `Air.width_of_doubling`; `Assembly.lean`, `Air.width_limit`, lines 94–97 | nonempty finite s, all airs and uniform score-dependent error agree |

I also opened the declarations that the Route detail paragraphs had only cited: the QPrice width/block/direct/bounds declarations; the cut, crossing, landscape, slant, splice, control and grid declarations; insertion; ScoreSector basic/slice/mono/refine/product/sum/wire/move; the device, stock, unit, atom, tap, bundle, row, model and mask declarations; and the profile, linearization, representation and echo declarations. The source theorem `Bose/Assembly.lean:43` only quantifies existentially over c, but its proof at lines 45–86 chooses exactly the maximum of the two score sums divided by 2, as the package claims for every admissible lower score bound.

Additional source comparisons covered the theta defect, the Bose comparison and hinge uniqueness, folding/direct sums, the one-row formula and doubling. In `Bose/Hinge.lean:188–193`, `Transform.unique` has second countability and completeness; these hold for the finite-dimensional use here and are included in the separable Hilbert-space supplier addition. `HeckeWeil/Prism/Root/Unique.lean:188–192` is the B₀ specialization, not general uniqueness. The base package correctly supplies the general version separately.

The manuscript locators were checked by printed page numbers: Definition 3.54 on p.176, Definitions 3.55–3.56 on p.177, Definition 3.57 on p.178, Definition 3.58 and the one-row/one-tap discussion on p.179, and Definition 3.59 and general profile on p.180. Its §3.3.3 begins on p.158, and the Euclidean-width paragraph of §3.2.1.2 is on p.130. The latter explicitly assumes an infinite residue field in that proof; the README uses the different, more general formal-library theorem, and does not attribute that generality to the manuscript proof.

### Pinned declarations and duplication

The following native declarations were opened, rather than inferred from their names. File names here are relative to the relevant library repository.

| declaration/interface | file and line at the pin | what it supplies and what it does not |
| --- | --- | --- |
| `StieltjesFunction`, `StieltjesFunction.measure` | `Mathlib/MeasureTheory/Measure/Stieltjes.lean:113`, 521 | bundled monotonicity and right continuity; explains why the defect-law construction itself precedes its use |
| `InnerProductSpace.ofNorm` | `Mathlib/Analysis/InnerProductSpace/OfNorm.lean:206` | a compatible inner product from the full parallelogram identity |
| `Ultrafilter` | `Mathlib/Order/Filter/Ultrafilter/Defs.lean:44` | a proper filter: empty index sets cannot create vacuous air limits |
| `AbsoluteValue`, `IsNonarchimedean` | `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:36`; `Mathlib/Algebra/Order/Ring/Basic.lean:108` | multiplicativity, positive definiteness and triangle inequality; the ultrametric inequality is a separate predicate |
| `Polynomial.taylor` | `Mathlib/Algebra/Polynomial/Taylor.lean:40` | substitution by X+r, valid over a semiring without factorial division |
| `ProbabilityTheory.expMeasure` | `Mathlib/Probability/Distributions/Exponential.lean:96` | Gamma shape 1, positive rate; rate 1 is the required mean-one exponential |
| `ProbabilityTheory.stdGaussian` | `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64` | finite-dimensional Gaussian as image of coordinate Gaussians; Borel compatibility is required for its probability and invariance results |
| `stdGaussian_map`, `stdGaussian_eq_map_pi_orthonormalBasis` | same file, lines 125 and 143 | linear isometry equivalence invariance and orthonormal-basis density route; not arbitrary linear-map invariance |
| `gaussianReal`, `gaussianReal_of_var_ne_zero` | `Mathlib/Probability/Distributions/Gaussian/Real.lean:222`, 225 | variance-zero Dirac convention and nonzero-variance density |
| `Measure.prod_sum_right`, `Measure.map_prod_map` | `Mathlib/MeasureTheory/Measure/Prod.lean:556`, 875 | countable s-finite additivity and measurable product push-forward; suitable for the proposed s-finite mixture |
| `Measure.addHaar_smul` | `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean:362` | dimension-dependent Haar scaling used in absolute continuity |
| `Measure.integral_comp_smul` | `Mathlib/MeasureTheory/Measure/Haar/NormedSpace.lean:94` | scalar change of variables, not the claimed mixture-density theorem itself |
| `Measure.ext_of_generateFrom_of_iUnion` | `Mathlib/MeasureTheory/Measure/Restrict.lean:491` | equality on a generating π-system with finite spanning sets |
| `Measure.ext_of_charFun` | `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259` | finite measures on a complete second-countable inner product space; the Laplace use is on ℝ |
| `integral_rpow_mul_exp_neg_mul_rpow` | `Mathlib/MeasureTheory/Integral/Gamma.lean:46` | Gamma integral with p>0, q>−1, b>0; density calculation uses p=2, q=n and x≠0 |
| `lintegral_comp_eq_lintegral_meas_lt_mul` | `Mathlib/MeasureTheory/Integral/Layercake.lean:494` | layer cake with measurability and positivity hypotheses |
| `Real.tsum_exp_neg_mul_int_sq` | `Mathlib/Analysis/SpecialFunctions/Gaussian/PoissonSummation.lean:123` | theta transformation for a>0, applied at a=x² |
| `riesz_extension` | `Mathlib/Analysis/Convex/Cone/Extension.lean:144` | positive extension with the majorization hypothesis; representation remains a target here |
| `RealRMK.rieszMeasure` | `Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66` | locally compact Hausdorff Borel carrier and positive functional |
| `geometric_hahn_banach_compact_closed` | `Mathlib/Analysis/LocallyConvex/Separation.lean:198` | separation of disjoint compact/closed convex sets |
| `TauCeti.softMaximum` | `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51` | real finite log-partition divided by inverse temperature β; width w uses β=1/w in nats, without supplying the −∞/zero-width extension |
| `TauCeti.IsGeodesicSegment.dist_sq_le` | `TauCeti/Topology/MetricSpace/CATZero.lean:101` | CN along an existing geodesic in a CAT(0) space; does not prove that a price's distances have that geometry |
| `TauCeti.Probability.laplaceMeasure`, `laplaceMeasure_of_nonpos`, `charFun_laplaceMeasure` | `TauCeti/Probability/Distributions/Laplace/Basic.lean:222`, 232, 702 | zero measure at nonpositive scale, characteristic function at positive scale; not the Gaussian variance-mixture representation |

Object searches distinguished the existing multivariate t probability mixture (`TauCetiRoadmap/StandardDistributions/README.md:7608`) from an arbitrary s-finite mixing measure, and Gaussian location-mixture/conditional-law APIs from scale mixtures. No existing native theorem was found that proves one of the ten package headline signatures outright. The already supplied Gaussian, Laplace, soft-maximum, intrinsic-volume, layout and local-price interfaces are cited. Their small native-carrier definitions in Suggested.lean are needed to state the headline tests and do not claim new ownership.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation and ArithmeticTensorPrices from the three closest-roadmap lists; local prices/soft maxima and their standard laws belong to ArithmeticTensorPrices; joint placement convexity, wire laws, dual-test prices and the general metric-class CN theorem belong to ArithmeticTensorPricesPartII (R01); the dual-test/local-price identification and positive-characteristic planar theory belong to PlanarPricesInPositiveCharacteristic; RankTestsAndBlockApproximation owns matrix-tuple tests and approximation bounds, not these sector/device/mixture targets. I also read SpectralPointsOfPlacedTensors and PressureLawsAndTaggedPackets: they own placed tensors/intrinsic volume and Λ respectively. No second copy on main, conflicting change of this package, dropped supplier id or colliding supplier-addition id was found.

### Supplier resolution

Supplier READMEs on main were checked directly. The new open suppliers were read at these heads: ArithmeticTensorPricesPartII, pull request 6991 at `571f6d5`; PressureLawsAndTaggedPackets, pull request 7656 at `4300cfd`; PlanarPricesInPositiveCharacteristic, pull request 7654 at `36ed10d`; SpectralPointsOfPlacedTensors, pull request 6836 at `ccb2323`; and RankTestsAndBlockApproximation, pull request 7661. The base ArithmeticTensorProductFormula is a board package, read at board pull request 41351, head `19366ec7af389a1c894474f2a5ce43475b724a42`, including its `additions.json` and hinge-uniqueness addition. In the table, “base” means that package's `packages/ArithmeticTensorProductFormula/README.md`; other roadmap paths are `TauCetiRoadmap/<name>/README.md`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes, line 118 | yes | Λ, invariance, scaling, half-spaces |
| 1.1 | StandardDistributions Layer 11, s-finite mixture addition | yes, addition §11.6 | yes | generic construction and mixture laws |
| 1.3 | StandardDistributions Layer 11, s-finite mixture addition | yes, §11.6 | yes | additive decomposition |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes, line 118 | yes | existing Λ normalization |
| 1.4 | StandardDistributions Layer 11, s-finite mixture addition | yes, §11.6 | yes | dilations, absolute continuity, homogeneous tails |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes, line 118 | yes | unit half-space mass |
| 1.5 | StandardDistributions §3.1 | yes, line 1071 | yes | Laplace law and characteristic function |
| 1.5 | StandardDistributions Layer 3, variance-mixture addition | yes, §3.11 | yes | scalar/vector law, nonzero scales |
| 1.5 | StandardDistributions Layer 11, s-finite mixture addition | yes, §11.6 | yes | mixture evaluation |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes, base line 1160 | yes | Bose densities and measures |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes, base line 1215 | yes | scaling, splitting and integrability |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes, base line 1283 | yes | hinge integrals and partition values |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes, base line 1556 | yes | B₀ uniqueness, not arbitrary measure uniqueness |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes, base line 235 | yes | layouts, products and local matrices |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes, base line 403 | yes | views and push-forward |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes, base line 203 | yes | tariff at nonarchimedean flag and charge 1 |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes, base line 269 | yes | six tariff-price laws |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes, base line 304 | yes | local-price dictionary and redundant sixth law |
| 3.2 | ArithmeticTensorPrices §§8.1–8.4 | yes, Layer 8 | yes | bits versus nats conversion retained |
| 3.4 | LargeDeviations §6.1 | yes, line 750 | yes | multinomial type bounds and polynomial count of types |
| 3.5 | ArithmeticTensorPrices §9.2 | yes, line 631 | yes | sum, wire and label laws |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes, line 775 | yes | dual-test prices |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, line 88 | yes | dual-test prices are local prices for trivial v |
| 4.1 | ArithmeticTensorPrices §9.2 | yes | yes | pseudometric and moving-leg laws |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes, as the stated laws and comparison route | generic crude-price proof remains here |
| 4.5 | ArithmeticTensorPricesPartII §§6.1 and 6.2 | yes, §6.2 line 567, route line 588 | yes | already includes the exact CN theorem; R01 |
| 4.5 | CATZeroSpaces §§1.1 and 6.2 | yes, lines 73 and 630 | yes | CN and norm rigidity |
| 5.2 | LargeDeviations §6.1 | yes | yes | histogram/type refinement |
| 5.3 | ArithmeticTensorPrices §9.2 | yes | yes | finite sum law |
| 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | wire and placement estimates |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes, base line 1034 | yes | countable soft maximum; itself cites ArithmeticTensorPrices §8.7 addition |
| 5.4 | LargeDeviations §6.1 | yes | yes | finite alphabet type step |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes, line 43 | yes | joint convexity at a common fraction |
| 7.4 | InfinitelyDivisibleLawsAndTriangularArrays Layer 3, hinge determination | yes, base package addition §3.8 | yes | separable Hilbert space, s-finite, atom-free at 0, integrable hinges and integrability in threshold |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1 and 1.3 | yes, lines 408 and 487 | yes | Hasse jets and confluent determinant, all characteristics |
| 9.1 | ArithmeticTensorProductFormula §1.1 | yes, base line 77 | yes | normalized Gaussian width |
| 9.1 | ArithmeticTensorProductFormula §1.3 | yes, base line 133 | yes | identification with intrinsic volume |
| 9.1 | StandardDistributions Layer 11, s-finite mixture addition | yes, §11.6 | yes | homogeneous cap-tail calculation |
| 9.2 | ArithmeticTensorProductFormula §1.2 | yes, base line 98 | yes | finite-span formula in any real inner product space |
| 9.2 | ArithmeticTensorProductFormula §1.3 | yes, base line 133 | yes | normalization and small examples |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | first intrinsic volume |
| addition 3.11 | StandardDistributions §3.1 | yes, line 1071 | yes | native Laplace law, including invalid-scale convention |

The remaining comparison citations were also resolved: ThetaSeries Layer 1 supplies lattice Poisson summation (its §1.1, line 261), while the one-dimensional Gaussian instance here uses Mathlib directly; SpectralPointsOfPlacedTensors §§4.2, 4.4 and 8.3 give the trivial-valuation normalization and width comparisons; PlanarPricesInPositiveCharacteristic §5.2 is the current shared-bit width statement. The base's §11.7 supplies the feature-calculus comparison, rather than an input to the one-variable device construction.

The two new StandardDistributions units belong in their named layers. On main Layer 3 ends at §3.10 and Layer 11 at §11.5; the proposed ids §3.11 and §11.6 are free. The statements are general probability/measure statements, not special tensor-price contracts. Their routes use the pinned measure-product, Gaussian-invariance and characteristic-function results listed above. Their unit files carry no record line pretending that new targets are already implemented. No supplier Lean fragment is required by these layers' existing acceptance signatures.

The dependency check returned:

```text
depcheck: 69 roadmaps, 256 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no upward edge or cycle. In particular 6.8 follows the increment without making 6.4 depend back on 6.5, and 7.3/7.4 consume the separately scheduled convexity in 7.5. The base-package citations were resolved manually as above; their current absence from the content repository does not establish a missing supplier.

### Lean acceptance and downstream use

`lake env lean` on `packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, run from the content checkout, succeeded. The only output was ten warnings that declarations use `sorry`. No Tau Ceti import required a build. A second elaboration with `#check @name` for all 44 declarations confirmed all binders against the prose; no needed hypothesis disappeared. The concrete carrier definitions are real definitions, including the flat-trial sector supremum and the diagonal one-row model.

All ten admitted theorems were probed individually on a copy with `simp`, `rfl` and `infer_instance`, with each branch required to close the goal. None closed. The inspected native near-matches above do not give an exact one-lemma proof of a headline: Gaussian invariance is not the mixture identity, and CN in a CAT(0) space presupposes the geometry that the price theorem establishes. None of the ten is a boundary computation or a README Check restated as a target.

| headline | Lean acceptance theorem |
| --- | --- |
| finite defect in Λ−ν_t | `exists_lambdaMeasure_eq_nuMeasure_add` |
| Λ density | `lambdaMeasure_eq_withDensity` |
| integrable hinge formula | `integral_hinge_nuMeasure` |
| ν₁=B₀ | `nuMeasure_one_eq_boseMeasure` |
| crude-price folding | `crudePrice_fold` |
| exact crude-price block sum | `crudePrice_direct` |
| price-distance CN | `price_dist_sq_le_of_between` |
| one-row thermal formula at a price on a flat | `thermalValue_eq_integral_profileGain` |
| uniform doubling estimate | `isDoubling_thermalValue` |
| width on a Euclidean flat | `width_image_eq_gaussianWidth` |

These are the headlines explicitly identified in the Summary and the Lean-statements paragraph. No listed headline is replaced by a free predicate or bounded stand-in. The explicit distribution-function construction of the defect remains in the README; the Lean existential has exactly the Summary's finite-defect conclusion. The general air and heat theorems remain readable targets in §§7.2–7.4 and 9.1; the acceptance file selects the stated single-price headline consequences.

All backticked names presented as this roadmap's definitions or theorem targets resolve to this file. The extra definitions in the file are the direct layout, trial, model and measure constructions needed by those signatures. The zero-width and empty-family clauses of softMax are actual definitions, and the use of `EReal.toReal` is protected by goodness where finiteness is needed.

Three separate consumer signatures were elaborated using the actual finite-defect, one-row and width declarations. They required Borel compatibility and finite dimension for Gaussian integration, the `IsPrice` predicate, the full pair-distance hypothesis on σ, goodness and positive temperature, and nonempty s, exactly as the README specifies. Finite-set insertions and images required classical decidable equality in the test context; enabling the classical scope resolved that representation detail without adding a mathematical hypothesis.

Downstream use: finite-defect/hinge interface for the pressure continuation, 5 clauses: finite-dimensional Borel E → Conventions and native stdGaussian; ν_t and Λ → §1.1 and PressureLawsAndTaggedPackets §1.2; t>0 → §1.3; finite defect with mass bound → §1.3(b) and its Lean theorem; integrable hinge and normalization → §1.5(f) and its Lean theorem.

Downstream use: one-row formula, 7 clauses: field/absolute value/price → §§3.1–3.2 and IsPrice; complete placement domain E and pair distances → §4.1 and the explicit σ hypothesis; scored row and finite taps → §§6.1–6.2; goodness/finiteness → §§6.7–6.8; positive temperature → §6.7; gain and representing measure → §§7.1, 7.4 and §1.1; equality of thermal value with integral → §7.4(d), thermalValue_eq_integral_profileGain. The general heat version additionally uses §§7.1–7.3 and the base package's InfinitelyDivisibleLawsAndTriangularArrays §3.8 addition.

Downstream use: flat-width and air-limit interface, 6 clauses: nonempty finite s → Layer 9 convention; Gaussian width → ArithmeticTensorProductFormula §§1.1–1.3; pair-distance convergence → §7.1; uniform error independent of the price index → §8.2; convergence of widths → §9.1 using §7.4(d) and the §1.3 defect; constant-air equality → §9.2(b) and width_image_eq_gaussianWidth. The arbitrary-dimensional clause uses the finite span and ArithmeticTensorProductFormula §1.2(c).

### Filed text comparison

Filed text: 9 sections compared; departures: none.

| filed section, board issue 40700 | carried in package | comparison |
| --- | --- | --- |
| §1 | §§1.1–1.5 and StandardDistributions additions | reworded, with the same definitions, constants, statuses and nonzero hypotheses; ThetaSeries citation retained as a remark; density §1.4(g) added |
| §2 | §2.1 | statements and T1 status retained; hinge uniqueness cited from the base's §11.5 and its general §3.8 supplier addition; annulus/exhaustion argument retained |
| §3 | §§3.1–3.5 | definitions and six consequences retained; the PlanarPrices citation follows the same text to §1.4 |
| §4 | §§4.1–4.6 | limits, insertion, wire laws and CN retained; requested general class clause is present in §4.5, with ownership needing R01 |
| §5 | §§5.1–5.4 | score/trial definitions and clauses (a)–(h) retained, including the infinite-wire and finite-support hypotheses |
| §6 | §§6.1–6.8 | all device and model clauses retained; identities and consequences of clause (f) separated by their dependency on the increment |
| §7 | §§7.1–7.5 | convergence, extrusion and formula retained with statuses; finite-dimensional filed forms explicitly retained beside wider source forms; convexity made an explicit target |
| §8 | §§8.1–8.2 | same uniform quantifiers and explicit score constant; interpolation paragraph moved out of the needs list into the route |
| §9 | §§9.1–9.2 | both the air limit and exact-flat equality retained; arbitrary-dimensional clause added; PlanarPrices comparison follows §5.2 |

The earlier corrections to zero-scale Laplace, the model-bound cycle, hidden convexity and annulus domination have not been undone. The opening carries the filed end goals as goals served through later roadmaps, and does not claim this package proves elliptic RH, the rank formula or finiteness of Tate–Shafarevich groups. Replacing extraction line numbers with source declaration names/printed locators does not change the mathematical statements or their statuses.

## Beyond the filed text

The additions are the general-dimensional density §1.4(g), the separate generic-CN interface §4.5(f), explicit convexity §7.5(e), the finite-span extension §9.2(c), further computed Checks, and the ten Lean headline signatures with their supporting definitions. The two StandardDistributions units make the filed supplier statements concrete. R01 concerns ownership of the generic-CN interface, not the truth of an added theorem.

Source independence: 20 section passages compared with 2 sources, with no copied explanatory passage found; largest share OAI26lib, 38 of 45 source-to-locator-block assignments (OAI26RHE 7). The manuscript's contents on printed p.16 and the library's module/import organization were compared: the nine layers do not reproduce a run of source sections. In the manuscript the relevant order is prices/width, metric geometry, sectors/devices, measures, one-row formula; here mixture inputs precede the formula. Library Bose files supply four layers, and the price layer draws from several module families. Needs force prices before geometry/sectors, these before the device consequences, then formula/doubling before width; Layer 2 is a comparison between developments rather than a copied module sequence.

Research link: The README and OpenAI (2026), OAI26RHE Definitions 3.54–3.59 and OAI26lib Bose/Assembly, place these probability and tensor-geometry results inside the programme for elliptic L-function zeros, rank and Tate–Shafarevich finiteness. The actual targets reviewed are the mixture, price, one-row, doubling and flat-width results, not those downstream end goals.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI tensor-geometry development's publication, personal-mathematics and fit tests. The opened sources carry the price, device, formula and width theory; Gaussian-mixture and finite-span extensions use ordinary analysis. The field is mathematics, with native measure, Gaussian and CAT(0) interfaces. OAI26RHE is a 2026 preprint and OAI26lib a formal repository, not a refereed venue.

## Not verifiable

- OAI26lib was read as source text, not built against its own toolchain. This report verifies declarations, hypotheses, selected proof steps and the displayed mathematical tests, not the absence of admissions or correctness of every proof body in that external development.
- The three remote end goals named in the Summary were not independently proved or audited. They are motivation, not the package's acceptance theorems.
- Supplier additions were checked as units against the current supplier text; they were not applied to that read-only text. Future changes of the supplier heads can require re-resolving their citations.
- No requested source text remained inaccessible. There is no outstanding reference request. No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8387504e9e28969ed4a02472e780a3402a53201e", "job": "REV-PKG-ArithmeticTensorProductFormulaPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
