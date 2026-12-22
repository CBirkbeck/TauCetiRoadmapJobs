<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7934986710 -->
Review (codex) of 84fd5b4

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources, with no borrowed non-forced prose or reused table/figure found; largest share OAI26lib, 38 of 45 source occurrences in the 38 explicit locator paragraphs. The fifteen sampled targets and five further passages (1.1, 5.1, 8.2, 9.1 and the radialMixing docstring) were compared. Contents compared with OAI26RHE and the OAI26lib module organization: independent; the measure/price/sector/device/thermal/width dependencies determine the build, not the manuscript's chapter sequence.

**Research link:** The README and OpenAI (2026), OAI26RHE §3.3 and OAI26lib's Bose/Formula and Bose/Assembly, place the one-row and flat-width identities in the tensor-geometric inputs to the programme for elliptic-curve Riemann hypotheses and arithmetic consequences. This review verifies those intermediate identities and their interfaces, not the ultimate conjectures.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI mathematics collection and its tensor geometry here. The field is probability, convex geometry and arithmetic tensor mathematics. The formal source carries the central notions and headline routes; native Gaussian measures, linear algebra and convex analysis connect the lowest layers to the pins. The decision supplies the publication/personal-mathematics/fit tests.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The previous blocking finding is repaired: the base-roadmap dependencies now have explicit section signs and resolve at its current head. The mathematical review found no blocking finding; the fifteen sampled targets, both supplier additions and all ten Lean headline statements passed the checks below. There is one small correction to a proof-outline reference and one format note about auxiliary declaration names. Elaboration succeeds with only the ten expected `sorry` warnings.

## C01 — The closure step in 4.6 needs compactness of distance tables across fields.

The reference to 4.3(e) in the insertion bullet of 4.6, line 629 of `packages/ArithmeticTensorProductFormulaPartII/README.md`, sends an implementer to a narrower compactness statement: 4.3 fixes both the field and its absolute value, whereas 4.6 closes the distance tables from all fields and absolute values. The cited source already supplies the required step. OAI26lib, RankCircuits/PriceGeometry/Assembly.lean, `insert_cl`, lines 177–215, takes an ultrafilter of distance tables, inserts a point in each table, bounds every new distance through the endpoint a, and takes limits in compact real intervals. It does not take a limit of prices over a common field. Thus the theorem and its cited proof are supported; only the internal reference is misleading.

Replace that bullet by: “it allows insertion by 4.4(d), passed to the closure by compactness of bounded distance tables (OAI26lib, RankCircuits/PriceGeometry/Assembly.lean, insert_cl): the new distance to x is at most d(x,a) + t·d(a,b), and the insertion equations persist under coordinatewise limits.” This gives exactly the source's argument and still works when the approximating fields differ.

## N01 — Sixteen auxiliary Lean names are absent from the README.

The definitions have accurate section docstrings, but their names are missing from the README: `gaussianScaleMixture`, `radialMixing`, `inverseMixing`, `boseDensity`, `prodData`, `IsSupportedIn`, `logCharge`, `labelData`, `labelTensor`, `IsLocalMap`, `SectorTrial`, `modelData`, `modelScore`, `modelTensor`, `billedPair` and `IsGood` (`packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, lines 62–392). The existing definition sentences could name these helpers inline to complete the README–Lean correspondence; no new mathematical target or catalogue is needed.

## Verified sound

The review covers all 38 numbered sections, their routes and Checks, the two addition units, metadata, the source manifest, the Lean file and the nine numbered sections of the filed text. No mathematical statement changed in the latest repair. Earlier computed witnesses were retained only after checking their formulas against the present text; sections not supported by those witnesses were reviewed afresh. No package statement was edited. The metadata classifies this probability/geometry roadmap as core, correctly using `core = true`; both cited works have one manifest key each.

The previous finding was checked first, passage by passage:

| previous item | repaired passage in the README | disposition |
| --- | --- | --- |
| F01/R01, unsigned supplier citations: 2.1 and Layer 2 | line 291: “ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 and 11.5”; the same signed list at line 309 | repaired; all four subjects remain at those ids |
| F01/R01: 3.1, 3.2 and Layer 3 | line 333: “ArithmeticTensorProductFormula §§2.2 and 3.1”; line 365: “ArithmeticTensorProductFormula §§2.1, 2.3 and 2.4”; the corresponding lists at line 491 | repaired; the supplier's 3.1 is views, while this roadmap's 3.1 is layouts |
| F01/R01: 5.4 and Layer 5 | line 770: “ArithmeticTensorProductFormula §7.4”; the same citation at line 787 | repaired; this is the supplier's countable soft maximum, not this roadmap's one-row formula |
| F01/R01: 7.4 and Layer 7 | line 1111: “ArithmeticTensorProductFormula §11.5”; repeated at line 1162 | repaired; clause (7) supplies determination by hinges |
| F01/R01: 9.1, 9.2 and Layer 9 | line 1234: “ArithmeticTensorProductFormula §§1.1 and 1.3”; line 1257: “ArithmeticTensorProductFormula §§1.2 and 1.3”; the corresponding lists at line 1280 | repaired; these are the supplier's widths, not this roadmap's measures |
| earlier F01/R01, hinge determination | line 1108: “ArithmeticTensorProductFormula §11.5(7)” | remains repaired; separability, s-finiteness, zero mass at zero, hinge integrability and integrability in the intercept are all available |
| earlier F02/R02, tap maps | line 867: “for a multiplicative map f with f(1) = 1” | remains repaired; the source uses `MonoidHomClass`, including preservation of one |
| earlier C01, empty layouts | line 321: “For finite nonempty X the support has at most log₂\|X\| sites, and for X = ∅ it is empty.” | remains repaired; no logarithm of zero is needed |

All twelve changed dependency lines were inspected, together with every other Needs line and layer dependency paragraph. No unsigned supplier list or shorthand of the repaired kind remains. The stock-image rule independently requires a K-algebra map; the lower-score restrictions remain on the one-wire formulas, examples and finite-model bounds.

The source sample was read at commit 25d68c0. In the next table, module paths are under lean/OAI/NumberTheory in OAI26lib; abbreviated Momentum, QPrice, PriceGeometry, Chip and Bose paths have the prefix RankCircuits/. Numbers are the source extraction's line numbers, not manuscript pages. The whole declaration, its standing binders and the indicated proof inputs were read.

| sampled target | source checked | hypotheses and conclusion verified |
| --- | --- | --- |
| 1.2 The theta defect | RankCircuits/Momentum/Theta.lean: `D_dual` 76, `D_anti` 173, `T_large` 182, `D_le_one` 193, `D_error` 197, `D_atTop` 202, `D_atZero` 211; Defect.lean: `D_nonneg` 28 | positive arguments; continuity, reciprocal identity, antitonicity, both limits, and the error bound for x≤1/2. The README's elementary derivative estimates also hold at the join x=2. |
| 1.3 The defect and decomposition | Momentum/Defect.lean: `defectCDF` 41, `defectLaw` 90, tail 98, small-ball bound 102, radial-law tail 165, `Λ_eq` 230, mass bound 233, nonpositive ν 243, comparison 248 | positive t for the decomposition and small-ball estimate; arbitrary real t for ν≤Λ; finite-dimensional Borel E; mass bounded by 1/t rather than asserted equal in dimension zero |
| 3.1 Layouts, labels, wires and blocks | Transcendence/Tensor/Layout.lean: `Layout` 39–43, `atom` 66, `prod` 84, `map` 117, `supp` 158, `At` 164, `Local` 168, `Pure` 173–175, `Res` 180–186, `shared` 224–225; ExtendedRiemannHypothesis/Price/Defs.lean: `IsBlock` 33–35 | separation and gluing, empty carriers allowed; sitewise locality; finite products for pure kernels; disjointness at every named site. The general layout definition does not assume finite support. Price operations use finite carriers. |
| 3.3 Crude prices and width | RankCircuits/QPrice/Defs.lean 17–39, 50–56; Crude.lean: `crude` 55–60; Width.lean: `width_nonneg` 85, `width_empty` 90, `val_shared` 98; Bounds.lean: `width_singleton_na` 88–90 | arbitrary absolute value, real charge and either flag; the binary constant is uniform over layouts supported in s; singleton width zero requires the entrywise flag |
| 3.4 Folding and direct sums | QPrice/Block.lean: `val_copies` 31–35, `val_block_subtype` 72–74; Direct.lean: `soft_expand` 66–70, `pot_eq` 73–76, `fold` 92–94, `direct` 112–114 | finite family and finite tensor carrier, nonempty support set; all charges and flags; exact equality only with the block-family hypothesis. Types of words give the vanishing logarithmic error. |
| 3.5 Crude prices and prices | QPrice/Nonarch.lean: `toPrice` 27–29, `ofPrice` 47–49, width 62, unit-price conversions 72–75, `exists_target` 78; Bounds.lean: `na_kernel` 61–64 | the transformed absolute value is nonarchimedean and has log v′=k log v; the converse uses k≥0; the zero argument is treated separately, including k=0 |
| 4.1 Distances, pull-backs, powers and extensions | PriceGeometry/Basic.lean: pull-back 53–61, `Extends` 85–87, width preservation 89 onward, `scalePow` 154–162, trivial-value scaling 177 | every site map; positive power; same valuation for an extension; preservation of widths on nonempty finite images and hence pair distances |
| 4.2 Wire laws | PriceGeometry/Cut.lean 51–53, 107–111; Crossing.lean: `finite_cross` 24–33, `crossing` 53–59; Landscape.lean 162–173; Assembly.lean: `convex` 111–142, `laws` 144–162; Transcendence/Tensor/WireGeometry/Defs.lean: `Between`, `WireLaws` | the applied price is nonarchimedean, so all integer entries have absolute value≤1, as required by `crossing`; Busemann comparison uses the fraction equations; the limit class consists of pseudometrics |
| 4.6 CN for prices | PriceGeometry/Interface.lean: `Geometry` 24–35; Assembly.lean: raw class 23–25, pseudometric closure 47 onward, `insert_cl` 177–215, `family` 217, `geometry` 234–245 | all fields and valuations are included; the assembled term supplies the geometry hypothesis used later. The finite set containing a,b,m,z suffices. C01 only corrects the internal pointer for the closure step. |
| 6.1 Pairs, books and devices | Chip/Book.lean: Pair 20–22, Fits 27–28, profile 33–34, Book 39–42, book profile 66–67; Bose/Device.lean 21–81; Tap.lean 28–29; Row.lean 37–38; Model.lean 30–36, 77–81; Bundle.lean and Mask.lean definitions | strict score inequality in a book; its profile includes the row; a device carries a genuine score; taps have n=0 value one; rows have the negative row-degree score; the model uses equality of total tap degree and row degree |
| 6.6 Motion | Bose/Motion.lean: extension 74, convexity 83–112, approximation 114–145 | fixed row, finite family, t∈[0,1]; exact fraction equations for convexity; strictly positive score gaps for the approximation cost; Geometry supplies insertion and CN |
| 6.7 Thermal values | Bose/Flat.lean: billed pair 25–30, Good 32–33, image 35, `coe_thermal` 47 | scores divided by positive temperature, with goodness preserved; conversion to a real is justified by the finite bound, not applied to an infinite model |
| 6.8 Subadditivity and model bound | Bose/Basic.lean: increment 80, subadditivity 86, via 90, attachment 94–109, bound 117–123, real-valuedness 125–129 | q∈F for the via rule; all attachment bases lie in H∪{r}; lower score or equality with the row for finiteness; the two nonnegative model values permit the empty cases |
| 7.2 Convergence and rules of U | Bose/Flat.lean: Air 78–84, Heat 87–92, U 106, `tendsto_thermal` 124–142, empty 144, wire 148, monotonicity 157, insertion 164, increment 168–183, attachment 185–203 | ultrafilter, limiting T>0, pointwise distance convergence, goodness for each finite model in the increment; compact intervals give limits of bounded real thermal values |
| 7.4 The one-row formula | Bose/Profile.lean: `U_excess_mono` 182–184; Linearize.lean: `linearize` 73–76, `representing` 121–125; Represent.lean 165–169; Formula.lean: `Heat.formula` 61–69, `Air.formula` 88–94, `thermal_formula` 109–115, `model_formula` 119–125 | finite-dimensional real inner product space with Borel structure; good F; positive T; isometric pair distances for the single-price corollary. The representation is s-finite, null at zero, and has integrable hinges, so the supplier's uniqueness theorem applies. |

The manuscript is a comparison source, not a substitute for the stronger formal statements. Its printed locators were checked: the direct-sum discussion starts on p.127 and continues on p.128; §3.3.3 starts on p.158 and continues the midpoint argument on p.159; Definitions 3.54, 3.55–3.56, 3.57, 3.58 and 3.59 are on pp.176, 177, 178, 179 and 180 respectively. The one-tap and general-profile paragraphs start on pp.179 and 180. Their finite-place/trivial-valuation and several-row formulations are distinguished correctly from the package's statements. OAI26RHE extraction lines 6478–6507, 8124–8179 and 9063–9295 are the corresponding witnesses. No locator is flagged as unverified in the package, and neither manifest work was missing or fetched from an unapproved host.

The following adversarial table includes every sampled target and headline, as well as the remaining sections' independent boundary and convention checks. Values are exact where written symbolically; decimals are rounded evaluations, not proofs of universal claims. The declarations and routes above supply the general arguments.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| conventions; 1.1 mixture definition | t=0, t<0; E={0}; positive unit radius | max(2/t,0)=0 in the first two cases; restriction to E∖{0} gives mass 0 in dimension zero; radius one gives standard Gaussian off zero | correct total-function and zero-dimensional cases | none |
| 1.2 reciprocal identity and monotonicity | x=1/2,1,2 | D=0.999986050631, 0.913565188787, 0.499993025315; reciprocal expression gives the same three values; 1−D(1/2)=0.000013949369≤e⁻²=0.135335283 | sign, reciprocal factor and error direction agree | none |
| 1.2 derivative route | n=1,x=2, A=4π | A/2=2π≈6.283185≥2x+n+1=6; 4xAe⁻ᴬ≈0.000350586≤2⁻¹e⁻²≈0.067667642 | joins the two monotonicity ranges with the required inequality | none |
| 1.3 finite-defect headline | t=x=1; dimensions zero and one | radial ν tail 1.506628288043 plus defect tail 0.999999986588 equals √(2π)=2.506628274631; spatial defect masses 0 and 1 | mass bound, rather than unconditional equality, is correct | none |
| 1.4 density headline and scaling | n=1,2,3; t=2,a=1/2 | density constants 1,1/2,1/π; three-dimensional tail 4/s; ν₂ mapped by x↦x/2 is ν₁/2, with half-space tail 1/[2(e−1)] at threshold 1 on both sides | dimension and dilation constants agree | none |
| 1.5 hinge headline | t=a=‖x‖=1; x=0 | ν half-space 1/(e−1)=0.581976707; Λ half-space 1; hinge integral ∫₁∞du/(eᵘ−1)=0.458675145; x=0 gives 0 on both sides | nonzero-vector divisions and zero-vector convention agree | none |
| 2.1 Bose identification | radius one; q=1 | β(1)=cosh(1/2)/(8πsinh³(1/2))=0.317083560; differentiating the projected density gives −h′(1)/(2π)=0.317083560; B₁=0 and 0+ν₁=ν₁ | radial density and splitting normalization agree | none |
| 3.1 layouts and support | empty, singleton, full Boolean square; square with 11 removed | supports 0,0,2 and log₂4=2; the three-point set still separates but cannot glue the coordinate choices (1,1) | separation alone is not a layout; empty support statement is repaired | none |
| 3.1 pure kernels and blocks | identity kernel versus a two-site diagonal selection; two disjoint tensor entries | identity factors as δ(x₁,y₁)δ(x₂,y₂); a local-factor product must satisfy f₀₀f₁₁=f₀₁f₁₀, while diag(1,1) on two independent coordinates gives 1≠0; disjoint entries share no local nonzero class | the pure-kernel and every-site block conditions distinguish the intended objects | none |
| 3.2 price conventions | unit tensor; zero tensor; cut wire with two labels at width one | prices 0,−∞,ln2; multiplication of two units gives 0=0+0; (ln2)·log₂2=ln2 | zero, multiplicativity and bit-to-nat conversion agree | none |
| 3.3 crude width | ℓ¹ price at the ordinary absolute value; two unit entries | ln‖(1,1)‖₁=ln2, so width=1, including at a singleton with flag off; a flag-on constant kernel would force ln2≤0 and is unavailable | singleton-zero assertion has the right flag | none |
| 3.3 logarithmic sum bound | m=1,2,3; c_s=ln2 | c=2; bounds b,b+2ln2,b+2ln3; ℓ¹ sums of m unit entries have ln1=0,ln2,ln3 | binary-to-logarithmic bound covers m=1 without ln0 | none |
| 3.4 folding/direct-sum headlines | disjoint (2,0),(0,3); cancelling 1,−1; empty family | ln5=soft₁(ln2,ln3)=1.609437912; cancellation gives −∞≤ln2; empty sum and empty soft maximum both −∞ | blocks give equality; cancellation and empty families allowed in the inequality | none |
| 3.5 valuation conversion | v=3-adic absolute value, k=1/2; k=0 | log v′(3)=−ln3/2=k log v(3); at k=0, v′(3)=1 and v′(0)=0, not 0⁰=1 | transformed valuation and separate zero convention agree | none |
| 4.1 pull-backs and powers | constant site map; tensor coefficient 3 | every nonempty image width is W({a})=0; pulled-back scalar price −ln3; half-power price −ln3/2 | zero geometric width does not erase scalar charge | none |
| 4.2 wire laws | ℓ¹ square; Euclidean square in the supplier crossing test | ℓ¹ midpoint separation 2 would have to be≤0; crossing gives 6≤3+√5≈5.236068, false; Euclidean crossing gives 3√2≈4.242641≤5.236068 | rules exclude the wrong metric and retain the Euclidean case | none |
| 4.3 compactness | cut widths 1+1/n; unbounded cut widths n | wire prices (1+1/n)ln2→ln2; nln2→+∞, outside WithBot ℝ | pairwise boundedness is necessary for the stated conclusion | none |
| 4.4 insertion | endpoint distance 2; t=1/4 and t=0 | new distances 1/2+3/2=2; at t=0, 0+2=2 and moving cost 0·ln2=0 | fractions and pseudometric copies agree | none |
| 4.5 and 4.6 CN headline | Euclidean midpoint, tripod, ℓ∞ example | respectively 1=1, 1≤3, and the forbidden 4≤0 | correct sign and t(1−t) coefficient | C01 changes a reference only |
| 5.1 histograms, scores and trials | opposite diagonals of Boolean square; product score | each coordinate histogram is {0,1} on both rows, but product-score sums are 1 and 0; a one-letter trial has denominator 1 | wrong score excluded; no zero denominator | none |
| 5.2 sector values, shifts and degeneration | one coefficient 1 at score 3; zero tensor; two entries 1,3 at v₃ | trial payoffs (0+3n)/n=3; zero tensor gives empty supremum −∞; entry-size price max(0,−ln3)=0, and deleting the lower-weight entry leaves 0 | support, score and bottom conventions agree | none |
| 5.3 products and sum bound | singleton scores 2 and 3; two unit entries at width one | product score 5=2+3; sum price ln2=soft₁(0,0); tensoring with zero gives −∞ on both sides, including −∞+∞ convention | algebra and finite sum normalization agree | none |
| 5.4 wires and motion | scores 0,3; D=1 and D=0; geometric scores −n | ln(1+e³)=3.048587352, max(0,3)=3, and lnΣₙe⁻ⁿ=0.458675145; moving a two-letter leg distance 2 costs at most 2ln2 | width-zero and summable cases separated correctly | none |
| 6.1 pairs, books, taps, rows and masks | row (0,0), empty book; tap value 0; degree two | book profile 0; tap powers at n=0,1 are 1,0; tap score 1 and row score 2 give 2−4=−2, with coefficient [X²]X²=1; empty mask gives [Xᵉ]1=δₑ₀ | profile includes row; degree and sign conventions fixed | none |
| 6.2 stocks, scalar bills and model | pure(1); degree pair (2,2) versus (2,1); D=2,gap=1 | unit reader bill 0; model coefficients 1 and 0; hc(2,1)=1.865504259 | scalar unit and degree-balance definitions distinguish zero/trivial alternatives | none |
| 6.3 repaired tap map and characteristic two | f(c)=(c,0), c=0; unital identity; binomial degree two | at word zero, (1,0) versus (1,1); second-coordinate bills −∞ versus≥0; identity gives 1=1; in characteristic two (X+Y)²=X²+Y² because the middle coefficient is 0 | f(1)=1 repairs the defect; integer-coefficient rules include characteristic two | none |
| 6.4 model identities | F=∅, F={r}, one tap at gap one | 0,0,hc(1,1)=0.458675145; shifting both scores by 3 leaves gap 1 and the same value | insertion of the row and common score shifts are consistent | none |
| 6.5 increment and masks | F=G=H=∅; empty bundles | 0≤model(r,{q}); empty mask has degree-zero value 1 and price 0 | boundary inequality is the established nonnegativity law | none |
| 6.6 motion | row at 0; taps −1 and 3, midpoint 1, all gaps one | hc(1,1)=0.458675145≤[hc(1,1)+hc(3,1)]/2=2.120317980; squared residual ½·4+½·4−¼·16=0 | exact fraction gives δ=0; strict score gap keeps hc finite | none |
| 6.7 thermal billing | gap one at t=1; gap two at t=2 | billed gaps 1/1=2/2=1; thermal values both 0.458675145; gap one at t=2 gives 0.932752130 | reciprocal-temperature convention verified | none |
| 6.8 model bound | opposite taps at distance 2 and gap 1; equal-score tap at positive distance | first value and bound are 2hc(2,1)=3.731008518 by symmetry; equal-score finite restrictions have DlnN→∞ | goodness is needed for finiteness | none |
| 7.1 gain and heat | r=(0,0), p=(1,−1); k=0,1,2 | gain=max(0,k−1) gives 0,0,1; inserting r again leaves those values unchanged | gain is nonnegative and has the intended row subtraction | none |
| 7.2 convergence and U laws | constant unit-distance air along a nonprincipal ultrafilter, t_n=1+1/n; F=∅ and F={r} | thermal values 0.515654466,0.464482742,0.459257000 at n=10,100,1000 tend to 0.458675145; empty and row-only limits both 0 | bounded-ultrafilter and one-wire formulas agree | none |
| 7.3 extrusion | r=0, q=(1,−1), F={r,q}, shift q | enlarged gain=max(0,k−1,2k−2)=2(k−1)⁺; integral 0.917350291=0.458675145+0.458675145 | extrusion sign and added hinge cost agree | none |
| 7.4 one-row headline and uniqueness | one unit tap, T=1; x=0 | gain integral and thermal value both 0.458675145; integral over positive intercepts π²/6=1.644934067; x=0 gives 0 | source and supplier integrability hypotheses match | none |
| 7.5 convexity of U | same Euclidean interpolation as 6.6; coincident endpoints | 0.458675145≤2.120317980; coincident endpoints give a=a; CN residual zero on an exact affine segment | passage to strict gaps and then their limit is consistent | none |
| 8.1 doubling definition and iteration | f(t)=wln t; n=0,1,2 | one-step defect 0; n=0 defect 0; sum of error bounds for n=2 is c/t+c/(2t)=3c/(2t)≤2c/t | signs, geometric sum and endpoint n=0 correct | none |
| 8.2 doubling headline | one unit-distance/gap tap, t=1; empty F; jets degree 0,1,2 | defect 0.932752130−0.458675145−ln2=−0.219070196, absolute value≤1/2; empty defect 0; jet determinants 1,−1,1, all units also mod2 | explicit c and all-characteristic Hermite step verified | none |
| 9.1 air-width limit | s={0,1}; capped ridge; b=−2 | Λ{ridge>a}=1/a; ∫₁² da/a=ln2=0.693147181; two score sums 0 and 4 give c=2=\|s\| independent of i | tail, cap and uniform error constants agree | none |
| 9.2 width headline and infinite-dimensional reduction | singleton; {0,x}; {0,1,2}; tetrahedron with only finite-site data | Gaussian widths 0,‖x‖,2; four unit-side tetrahedral vertices give V₁≈1.8245, whereas a four-leaf tree cut-price width is 2 with the same pair distances | restricting to a finite-dimensional span is valid; the hypothesis that σ is defined on all E is essential | none |
| addition 11.6 | ρ=δ₁, a=−1; ρ=2δ₁; E={0} | reflection leaves the normal law unchanged; two positive-radius atoms give twice every off-zero Gaussian mass; dimension zero gives mass 0 on both sides | absolute-value dilation, additivity and restriction agree | none |
| addition 3.11 | b=±1, unit x; b=0 or x=0 | characteristic function 1/(1+ξ²), upper tail e⁻¹/2=0.183939721; degeneracy gives δ₀ of mass 1, whereas the pinned scale-zero Laplace law has mass 0 | nonzero parameters and point-mass exception are correct | none |

For the nonnumeric parts of the pass: denominators in the mixture and hinge laws have positive radius, temperature and (where used) norm; the zero cases are explicitly separate. The trial denominator is nonzero by `Nonempty I`. `IsPrice` contains its nonarchimedean assumption, width positivity and singleton normalization, rather than leaving them in unused section variables. Empty site types cannot supply a row pair, while all headline image sets contain the row or a nonempty s. No theorem assumes its own conclusion, no condition is an uninterpreted Prop field, and no data definition contains `sorry`.

The supplier audit resolves the following prerequisites. “Found” refers to the supplier README on main, or the named open head for a new roadmap; addition numbers refer to the two units packaged here. Each section number is a heading or numbered unit, not a guessed correspondence.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes, 4300cfd | yes | off-zero Gaussian/inverse-radius measure; lines 118–140 |
| 1.1 | StandardDistributions Layer 11, new §11.6 | yes, addition | yes | general s-finite mixing, not just a probability mixture |
| 1.3 | StandardDistributions Layer 11, new §11.6 | yes, addition | yes | positive linearity transports the radial decomposition |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | dilation and normalization of Λ |
| 1.4 | StandardDistributions Layer 11, new §11.6 | yes, addition | yes | density and dilation of the mixture |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | half-space mass of Λ |
| 1.5 | StandardDistributions §3.1 | yes, main, lines 1071–1106 | yes | positive-scale Laplace law and transform |
| 1.5 | StandardDistributions Layer 3, new §3.11 | yes, addition | yes | exponential Gaussian mixture; zero cases separated |
| 1.5 | StandardDistributions Layer 11, new §11.6 | yes, addition | yes | mixture tails |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes, d367250 | yes | definitions of β, B_q, F_(q,s), β* |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes | yes | positivity, scaling, splitting and integrability |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes | yes | hinge and homogeneous-function integrals |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes, lines 1560–1604 | yes | clauses (6) and (7) determine the measures |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | finite layouts, including the empty case |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes, lines 404–428 | yes | views, finite support and grouping |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes | yes | flags and absolute-value tariffs |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | price axioms at arbitrary S and W |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes | yes | bits/nats dictionary |
| 3.2 | ArithmeticTensorPrices §8.1 | yes, main, line 525 | yes | soft maxima in bits |
| 3.2 | ArithmeticTensorPrices §8.2 | yes, line 545 | yes | blocks |
| 3.2 | ArithmeticTensorPrices §8.3 | yes, line 557 | yes | flexible nonarchimedean prices |
| 3.2 | ArithmeticTensorPrices §8.4 | yes, line 577 | yes | width and locality |
| 3.4 | LargeDeviations §6.1 | yes, main, lines 750–776 | yes | finite type counts and multinomial entropy bounds |
| 3.5 | ArithmeticTensorPrices §9.2 | yes, main, lines 631–654 | yes | price operations and widths |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes, open 6991 | yes | dual-test prices and extension |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, 36ed10d, lines 88–101 | yes | dual systems induce local prices at the trivial absolute value |
| 4.1 | ArithmeticTensorPrices §9.2 | yes | yes | pullback, powers and pseudometrics |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | wire laws; the stronger archimedean conclusions are proved here |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes | yes | inequalities used by the class theorem |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes, line 567 | yes | route (2), closed classes with insertion and the stated wire laws |
| 4.5 | CATZeroSpaces §1.1 | yes, main, lines 73–109 | yes | form of the CN inequality; no completeness of a price space is inferred |
| 4.5 | CATZeroSpaces §6.2 | yes, lines 630–645 | yes | normed parallelogram comparison |
| 5.2 | LargeDeviations §6.1 | yes | yes | histogram multiplicity bound |
| 5.3 | ArithmeticTensorPrices §9.2 | yes | yes | product and sum operations |
| 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | wires and movement |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes, lines 1035–1054 | yes | countable soft maximum, with positivity and finiteness as used |
| 5.4 | LargeDeviations §6.1 | yes | yes | finite alphabets in the trial argument |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes, line 42 | yes | joint convexity for finite families with the stated nonarchimedean finite-leg restriction |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes | yes | clause (7), all hinges plus integrability in their intercept |
| 8.2 | ArithmeticInterpolationDeterminants §1.1 | yes, main, lines 408–453 | yes | Hasse jets, valid in arbitrary characteristic |
| 8.2 | ArithmeticInterpolationDeterminants §1.3 | yes, lines 487–531 | yes | confluent Vandermonde; nodes 0 and −1 have unit separation |
| 9.1 | ArithmeticTensorProductFormula §1.1 | yes | yes | Gaussian definition of V₁ |
| 9.1 | ArithmeticTensorProductFormula §1.3 | yes | yes | equivalent width formulas |
| 9.1 | StandardDistributions Layer 11, new §11.6 | yes, addition | yes | Λ tail integration |
| 9.2 | ArithmeticTensorProductFormula §1.2 | yes | yes | finite-set width laws |
| 9.2 | ArithmeticTensorProductFormula §1.3 | yes | yes | intrinsic finite-span formulation |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes, ccb2323 | yes | V₁ for finite sets in a real inner product space |
| addition 3.11 | StandardDistributions §3.1 | yes, main | yes | positive-scale Laplace law, including the pinned zero-measure convention at scale zero |

These references use files `TauCetiRoadmap/<supplier>/README.md`. The comparison citations outside Needs were also resolved: SpectralPointsOfPlacedTensors §§4.2, 4.4 and 8.3, PlanarPricesInPositiveCharacteristic §5.2, ArithmeticTensorPricesPartII §9.0, ArithmeticTensorProductFormula §11.7, and ThetaSeries Layer 1. They compare existing notions; they do not assign their construction to this roadmap. In particular the binary-trivial spectral comparison is not claimed for every absolute value, and the dual-system comparison does not identify the general sector-price construction with the earlier scored-price definition.

Both additions are genuinely general probability statements. StandardDistributions Layer 3 ends at 3.10 and Layer 11 at 11.5; 3.11 and 11.6 are the next available ids. The additions preserve the supplier's generality and use its own Laplace and Gaussian carriers. Its existing Suggested.lean does not give signatures for the completed scalar/Gaussian layers, so there is no missing addition signature. The characteristic-function derivation of 3.11 and the product/map/Tonelli derivation of 11.6 use the declarations below; neither introduces a supplier gap, a completed-work record line or an instruction hidden in prose.

The dependency check returned:

```text
depcheck: 73 roadmaps, 267 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 050d535bf60b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs paragraph was also read independently of these checks. The forward references 6.6→6.8 and 7.3→7.5 are acyclic: 6.8 depends on 6.4–6.5, and 7.5 depends on motion, thermal values and 7.1–7.2, not extrusion. No supplier later in the merge order is consumed. No forbidden supplier is named as a prerequisite.

The ownership search covered main, the supplied open heads and the board package index, searching objects as well as proposed names. ArithmeticTensorProductFormula is the base, not a second copy of this Part II. Its existing price axioms, finite views, Bose laws and hinge-determination theorem are imported. Part II owns the general crude-price calculus, trial-based sector prices, device/thermal construction and resulting flat-width theorem. RankTestsAndBlockApproximation owns rank tests, repertoires and block approximation; PlanarPricesInPositiveCharacteristic owns positive-characteristic planar dual systems. ArithmeticTensorPricesPartII owns the class CN theorem and dual-test price system, which are cited rather than reconstructed here. The supplied overlap facts contain no dropped supplier ids, conflicting second copy, or addition-id collision.

Overlap check: read ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation and ArithmeticTensorPrices, covering all three closest-roadmap lists; price axioms/finite views/Bose determination belong to ArithmeticTensorProductFormula, basic price operations to ArithmeticTensorPrices, class CN and dual tests to ArithmeticTensorPricesPartII, planar systems to PlanarPricesInPositiveCharacteristic, rank/block approximation to RankTestsAndBlockApproximation, and the general sector/device/thermal and flat-width construction to this Part II.

Pinned declarations were opened at Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following are the principal object-level comparisons and hypothesis checks, with file and line at those pins:

| pinned file and line | declaration or construction | comparison and hypotheses |
| --- | --- | --- |
| Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64,125,143 | stdGaussian, stdGaussian_map, stdGaussian_eq_map_pi_orthonormalBasis | finite-dimensional real Gaussian; Borel hypotheses retained in laws |
| Mathlib/Probability/Distributions/Gaussian/Real.lean:225,228 | gaussianReal_of_var_ne_zero, gaussianReal_zero_var | density requires nonzero variance; zero variance is handled separately |
| Mathlib/MeasureTheory/Measure/Map.lean:98,209 | Measure.map, map_map | map has a junk branch without a.e. measurability; actual mixture maps are measurable |
| Mathlib/MeasureTheory/Measure/Prod.lean:172,556,875,1040 | prod, prod_sum_right, map_prod_map, lintegral_prod | s-finite/countable hypotheses match the mixture operations |
| Mathlib/MeasureTheory/Measure/Sum.lean:35 | Measure.sum | countable sum measure used for ν; no claim of finite total mass |
| Mathlib/MeasureTheory/Measure/Restrict.lean:50,491 | restrict, ext_of_generateFrom_of_iUnion | off-zero restriction explicit; uniqueness requires the finite covering conditions |
| Mathlib/MeasureTheory/Measure/Stieltjes.lean:521,529 | StieltjesFunction.measure, measure_Ioc | monotonicity and right continuity must first be proved; no sorry-defined distribution function |
| Mathlib/MeasureTheory/Measure/Haar/NormedSpace.lean:94 | Measure.integral_comp_smul | nonzero scaling is separate from the zero case |
| Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean:362 | addHaar_smul | finite-dimensional Jacobian gives the density exponent |
| Mathlib/MeasureTheory/Integral/Gamma.lean:46 | integral_rpow_mul_exp_neg_mul_rpow | positive p and b, exponent q greater than −1; supplies the radial density calculation |
| Mathlib/MeasureTheory/Integral/Layercake.lean:494 | lintegral_comp_eq_lintegral_meas_lt_mul | measurable nonnegative layer-cake integrand; the hinge is obtained only after tail evaluation |
| Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259 | Measure.ext_of_charFun | finite Borel measures on the stated complete second-countable space |
| Mathlib/Analysis/SpecialFunctions/Gaussian/PoissonSummation.lean:123 | Real.tsum_exp_neg_mul_int_sq | positive Gaussian parameter, matching the theta route |
| Mathlib/Analysis/Convex/Cone/Extension.lean:144 | riesz_extension | positive extension on the cone; not a pre-existing one-row formula |
| Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66 | RealRMK.rieszMeasure | locally compact Hausdorff realization used after the finite-dimensional reduction |
| Mathlib/Analysis/LocallyConvex/Separation.lean:198 | geometric_hahn_banach_compact_closed | convex compact/closed separated sets; no missing separation hypothesis introduced |
| Mathlib/Analysis/InnerProductSpace/OfNorm.lean:206 | InnerProductSpace.ofNorm | requires the parallelogram identity, which the price argument must establish |
| Mathlib/Algebra/Polynomial/Taylor.lean:40 | Polynomial.taylor | composition with X+C r, matching the translated stock convention |
| Mathlib/Topology/Defs/Filter.lean:270 | Filter.limUnder | chosen limit alone proves no convergence; 7.2 supplies it |
| Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:36 | AbsoluteValue | multiplicative, definite and triangular; does not include the ultrametric inequality |
| Mathlib/Algebra/Order/Ring/Basic.lean:108 | IsNonarchimedean | separately included by IsPrice |
| Mathlib/Probability/Distributions/Exponential.lean:96 | expMeasure | gamma shape one; the parameter in the addition is 1 |
| Mathlib/Data/EReal/Basic.lean:148,214 | multiplication, zero_mul | zero times either infinite value is zero, as needed by sector conventions |
| TauCeti/Probability/Distributions/Laplace/Basic.lean:222,232,702 | laplaceMeasure, laplaceMeasure_of_nonpos, charFun_laplaceMeasure | positive scale gives the probability law; nonpositive scale gives zero measure |
| TauCeti/Topology/MetricSpace/CATZero.lean:101 | IsGeodesicSegment.dist_sq_le | assumes a CAT(0) space and a geodesic; it does not already prove CN for arbitrary prices |
| TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51 | softMaximum | inverse-temperature real-valued convention; not the present WithBot, width-zero maximum wrapper |
| TauCeti/Probability/Distributions/Gaussian/Mixture/Basic.lean:48 | finite Gaussian mixture | finite probability weights, not arbitrary s-finite radial mixing |
| TauCeti/Probability/Distributions/MultivariateT/Basic.lean:65,74 | multivariate t mixture | specific Gaussian/chi-square probability construction, not addition 11.6 |

SecondOrderRandomFields also has a Schoenberg probability-mixture kernel in its Suggested.lean, lines 500–504; it does not own an off-zero s-finite Gaussian scale-mixture law. None of these native or roadmap results is the ten headline assertions in this file under another name. The general measure and transform lemmas are cited as inputs, not advertised as new results.

All 44 declarations were checked with `#check @name` on a copy against the pins. No section hypothesis disappeared. In particular the Gaussian laws retain finite dimension and Borel compatibility, crude-price statements retain their flag/absolute-value parameters, CN retains IsPrice and the between equality, and the thermal/width statements retain goodness, positivity and the global isometry condition. There are 34 supporting declarations with real bodies and ten theorems with `sorry`; no sorry-defined data, set_option, imported roadmap module, free placeholder predicate or executable algorithm occurs.

The ten headline assertions match the README's summary and end results:

| README headline | Suggested.lean theorem | result of headline and padding review |
| --- | --- | --- |
| 1.3 finite remainder Λ=ν_t+∂ | exists_lambdaMeasure_eq_nuMeasure_add | finite mass bound, t>0; states the headline without pretending the Stieltjes construction is already data |
| 1.4 density of Λ | lambdaMeasure_eq_withDensity | positive dimension, exact constant and singular power |
| 1.5 hinge integral | integral_hinge_nuMeasure | positive temperature and intercept; nonzero vector case |
| 2.1 Bose comparison | nuMeasure_one_eq_boseMeasure | native three-dimensional carrier and explicitly defined density |
| 3.4 folding | crudePrice_fold | arbitrary finite layout, crude price and pure kernel |
| 3.4 direct sums | crudePrice_direct | exact finite soft maximum, including zero summands |
| 4.6 price CN | price_dist_sq_le_of_between | between condition and full IsPrice hypothesis |
| 7.4 one-price one-row formula | thermalValue_eq_integral_profileGain | good row, global distance-preserving placement, T>0 |
| 8.2 doubling | isDoubling_thermalValue | lower score bound and the stated explicit c |
| 9.2 width on a flat | width_image_eq_gaussianWidth | nonempty finite set and placement on all of E |

Each of these ten was tried with `simp`, `rfl` and `infer_instance` on a copy. All ten probes failed to close their target. The native near-matches above were then read for a possible `exact` with one library theorem; none has the same statement or supplies the missing price/mixture construction. None merely restates a definition, computes a Check, or isolates a boundary case. The module docstring correctly lists all statable headlines; the generalized heat and infinite-dimensional consequences stay as README targets, with the finite-dimensional headline signatures sufficient to express the principal acceptance tests.

`lake env lean` on Suggested.lean succeeded with only ten `sorry` warnings. The signature copy and three downstream application probes also elaborated with those same warnings and no errors. The probes specialized the one-row, doubling and width theorems to a real line and rational coefficient field while keeping the arbitrary price, global placement, goodness and score-bound assumptions explicit. No additional mathematical assumption was required by the carrier interfaces.

Downstream use: the one-row formula of 7.4(d), selected from the summary and Layer 7, 7 clauses: finite-dimensional real Gaussian space → 1.1 and pinned stdGaussian; price → 3.2; globally isometric placement → 4.1 and 7.4; good finite row → 6.1–6.2; positive temperature and thermal value → 6.7; gain → 7.1; integrability and equality → 7.4 and thermalValue_eq_integral_profileGain. The wider heat version uses the convergence and convexity of 7.2 and 7.5 and the supplier's hinge determination.

Downstream use: the doubling estimate of 8.2, selected from the summary and the width proof, 6 clauses: row and finite book → 6.1; goodness → 6.2; lower score bound b → 8.2; arbitrary price → 3.2; thermal function → 6.7; uniform doubling defect and explicit c → 8.2 and isDoubling_thermalValue. The Hermite step comes from ArithmeticInterpolationDeterminants §§1.1 and 1.3 and works in characteristic two as well.

Downstream use: the flat-width theorem of 9.2(b), selected from the summary and final layer, 6 clauses: real inner product space → 1.1; nonempty finite set → 9.2; placement on all E preserving pair distances → 9.2; price width → 3.2; Gaussian first intrinsic volume → ArithmeticTensorProductFormula §§1.1–1.3 and SpectralPointsOfPlacedTensors §8.1; equality and extension by finite spans → 9.1–9.2 and width_image_eq_gaussianWidth. The finite-site tetrahedron test above verifies why the global-placement clause cannot be dropped.

The filed text was compared section by section, including statuses and citations, as board issue 40700. The following table records the comparison rather than replacing the specification by the source's organization.

| filed section | carried in this package | disposition |
| --- | --- | --- |
| §1, measures | 1.1–1.5, additions 11.6 and 3.11 | reworded; normalization, defect, density, tails and hinge constants retained |
| §2, Bose comparisons | 2.1 | cited: ArithmeticTensorProductFormula §11.5 for determination, following the owner recorded by the earlier F01 repair; the comparisons remain targets |
| §3, prices and crude prices | 3.1–3.5 | reworded; full flags, widths and finite-block rules retained |
| §4, price geometry | 4.1–4.6 | cited: ArithmeticTensorPricesPartII §6.2 route (2) for the class theorem; price specialization retained |
| §5, sectors | 5.1–5.4 | reworded; trial, finiteness, local-map and empty-value conventions retained |
| §6, devices and models | 6.1–6.8 | corrected: F02, tap maps preserve one; this is the recorded earlier repair, not a new departure |
| §7, one-row formula | 7.1–7.5 | reworded; general heat statement and one-price formula retained, with hinge determination cited at its recorded owner |
| §8, doubling | 8.1–8.2 | reworded; quantifiers, lower bound b and explicit constant retained |
| §9, width | 9.1–9.2 | reworded; air limit, price-flat equality and finite-span formulation retained |

The filed status of the formal results is retained. The manuscript's proof outline is not substituted for the formal development, and the package does not claim to prove the three ultimate elliptic-curve consequences at this stage. The overview names those end goals with their intervening inputs. The repaired tap condition is verified by the nonunital negative control above and by the source's MonoidHomClass. No filed statement was silently reduced to a Check.

Filed text: 9 sections compared; departures: none.

Source independence: 20 passages compared with 2 sources, with no borrowed non-forced prose or reused table/figure found; largest share OAI26lib, 38 of 45 source occurrences in the 38 explicit locator paragraphs. The fifteen sampled targets and five further passages (1.1, 5.1, 8.2, 9.1 and the radialMixing docstring) were compared. Contents compared with OAI26RHE and the OAI26lib module organization: independent; the measure/price/sector/device/thermal/width dependencies determine the build, not the manuscript's chapter sequence.

Research link: The README and OpenAI (2026), OAI26RHE §3.3 and OAI26lib's Bose/Formula and Bose/Assembly, place the one-row and flat-width identities in the tensor-geometric inputs to the programme for elliptic-curve Riemann hypotheses and arithmetic consequences. This review verifies those intermediate identities and their interfaces, not the ultimate conjectures.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI mathematics collection and its tensor geometry here. The field is probability, convex geometry and arithmetic tensor mathematics. The formal source carries the central notions and headline routes; native Gaussian measures, linear algebra and convex analysis connect the lowest layers to the pins. The decision supplies the publication/personal-mathematics/fit tests.

## Beyond the filed text

The explicit general-dimensional Λ density in 1.4(g), the separately stated limiting convexity in 7.5(e), the finite-span extension in 9.2(c), additional negative controls and the ten Lean acceptance signatures make consequences or proof ingredients explicit. They introduce no new supplier ownership. The two probability additions were already requested by the filed text.

## Not verifiable

All texts needed for the seeded locator sample and supplier audit were accessible; no source request remains. The external OpenAI formal development was read at its recorded commit, not rebuilt in this review. This is a statement, hypothesis and proof-input review, not an independent verification of every imported proof in that repository or of its ultimate elliptic-curve applications. Remote semantic library search was incomplete; no absence claim rests on that search, and candidate declarations and object matches were checked directly at the pins.

Automatic checks set aside as false positives: StandardDistributions §§3.11 and 11.6 are absent from the unchanged supplier checkout because they are precisely the two packaged supplier additions; their units, placement, numbering and prerequisites were read above.

## Source issues

- none

## For the human reviewers

- Licence: the mixture definitions in Suggested.lean, lines 62–85, adapt the construction in OAI26lib, RankCircuits/Momentum/Defs.lean. The manifest records Apache-2.0; attribution and compatibility of this formal-source adaptation remain for human review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "84fd5b48a90b335e6deb939609c66cc30af1cf35", "job": "REV-PKG-ArithmeticTensorProductFormulaPartII~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
