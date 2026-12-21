<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41673#issuecomment-7921471791 -->
Review (codex) of 174e81a

Verdict: needs_changes

**Source independence:** 24 definition, statement and route passages compared with 2 sources; no copied prose identified in those comparisons. OAI26lib occurs in all 36 numbered locator blocks; OAI26RHE in 7, giving 36 of 43 source-to-block assignments. The manuscript's contents (printed p.16) do not map to the nine layers. The library's dependencies, rather than a book chapter sequence, explain mixtures → prices/sectors → devices → formula/doubling → width, subject to R03–R04. This does not certify every uninspected source proof's wording.

**Research link:** The README identifies these targets as tensor-geometry inputs to OpenAI's 2026 elliptic L-function and rank programme; OAI26RHE pp.178–180 links mixtures, hinge integrals and one-row pressure. OAI26lib Bose/Assembly supplies the doubling and flat-width theorems. This is the named formal-development connection, not a claim of refereed publication.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI tensor-geometry development's publication, personal-mathematics and fit tests. The opened source statements concern probability, tensor inequalities and metric geometry. They have native Gaussian, measure and CAT(0) library interfaces. The sources identify an OpenAI 2026 preprint and formal repository, not a refereed venue.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The two StandardDistributions additions remain proposed contracts rather than supplier sections.

   The implementer cannot resolve the mixture inputs to the sections which this design says it adds. In `packages/ArithmeticTensorProductFormulaPartII/design/README.md`, lines 1390 and 1411 call the units planned additions with proposed identifiers; sections 1.1, 1.3–1.5 and 9.1 cite a layer and a description instead of those identifiers. `design/plan.json` retains the three `gap:` prerequisites and its `gaps` array. The package has neither `additions.json` nor the two addition units. On main, `TauCetiRoadmap/StandardDistributions/README.md` has §3.10 at line 1479 and §11.5 at line 7985; §11.1 at line 7608 supplies a specific probability mixture, not the general s-finite mixture used here.

   Register the two actual additions, place their units in the addition files, and replace the descriptive layer citations with their allocated section identifiers. Register the already stated CN addition as this roadmap's §4.5, rather than leaving its ownership as a gap. Preserve the general s-finite statement: replacing it by a probability-mixture result would not suffice, since ρ∞((x,∞)) = √(2π)/x has infinite total mass.

2. **F02** (P1) The vector Laplace-mixture clause is false when b = 0.

   The proposed scalar-family addition asks for an impossible equality of laws at zero scale. Its clause (b), README line 1415, assumes x ≠ 0 but does not assume b ≠ 0; the latter hypothesis belongs only to clause (a). Take E = ℝ, x = 1 and b = 0. The left-hand random variable is identically zero, so its law assigns mass 1 to ℝ. The claimed right-hand law is `TauCeti.Probability.laplaceMeasure 0 0`, which assigns mass 0: at the pin, `TauCeti/Probability/Distributions/Laplace/Basic.lean:222` defines the measure and line 232 proves `laplaceMeasure_of_nonpos`. The characteristic-function formula at line 702 also requires positive scale.

   Add b ≠ 0 to clause (b), keeping clause (c) for the degenerate variable. With b = 0 the repaired statement makes only the correct assertion that the variable is zero; with b = x = 1 its upper tail at 1 remains e^(−1)/2 ≈ 0.183940.

3. **F03** (P2) The model bound and the increment are scheduled in a dependency cycle.

   The route cannot be implemented in the declared section order. Section 6.4 explicitly derives its bound using 6.5(g), README line 915, while the needs line of 6.5 names 6.4 (line 945); the needs line of 6.4 omits 6.5. This is a genuine proof dependency, not a forward pointer used only in a Check. OAI26lib `RankCircuits/Bose/Basic.lean`, model_increment (extraction line 80), model_attach_many (94) and model_bound (117), puts the increment before the attachment argument and the bound.

   Separate the preliminary model identities from the bound/attachment consequences, preserving the filed statements and their clause labels, and make the latter depend on the increment. The increment and masks must depend only on the preliminary identities they actually use. The resulting section graph must admit the order preliminary identities → increment → attachment bound. Merely adding 6.5 to the existing needs line exposes, rather than repairs, the cycle.

4. **F04** (P2) Extrusion uses convexity hidden inside the later representation section.

   Section 7.3 cannot be proved from its listed inputs. Its route, README line 1052, expressly uses convexity of U stated in the route of 7.4; 7.4 in turn needs 7.3, both in its needs line and in its hinge-translation step. The convexity step at line 1078 has independent inputs, namely 6.6(j) and convergence, and should not be scheduled as part of the representation theorem that consumes extrusion.

   State that convexity result separately, with its precise hypotheses and its own needs, and cite it from extrusion and representation. Preserve the existing extrusion and formula targets. This breaks the cycle without weakening either theorem. In the single-tap test, extrusion still reads hc(1,1) = 0 + hc(1,1) ≈ 0.458675.

5. **F05** (P2) Colocating all legs does not make an arbitrary tensor's price zero.

   The Check in 4.1, README line 516, confuses zero width with zero value. Use its own entry-size price from 3.2 over ℚ with the 3-adic absolute value, and the one-entry tensor T = 3. There is only one site, but P(T) = ln|3|₃ = −ln 3 ≈ −1.098612, not 0. Also the assertion that the pull-back width vanishes on every set includes the empty set, on which a width function is unconstrained: W(∅) = 7 is permitted and remains 7 under pull-back.

   Replace the explanation by: “The pull-back width vanishes on every nonempty finite set, since its image is a singleton. In particular its pair distance and the price of an all-ones label at that site are zero.” The label test then gives 0 = W({a})·ln 2, without asserting a false value for T = 3.

6. **F06** (P2) The alternative convergence argument drops the restriction that the set stay away from zero.

   The alternative route in 2.1, README line 285, asserts the measure difference bound and dominated convergence on A without the condition which makes those expressions finite. For A = ℝ³ ∖ {0}, the proposed dominator β*(‖x‖) = 1/(π‖x‖⁴) has integral ∫₀∞ 4r^(−2) dr = ∞. Moreover Λ(A) = ν_t(A) = ∞, so the displayed real absolute difference is undefined; the finite defect does not turn it into subtraction of real masses. The filed text, board issue 40700, §2 route (c), explicitly takes a Borel A at positive distance from zero and then exhausts the punctured space.

   Restore that restriction and the exhaustion step. For A ⊆ {‖x‖ ≥ ε}, ε > 0, the dominator has integral at most 4/ε, so dominated convergence and the difference estimate apply. Equality on all Borel sets then follows by increasing exhaustion and the zero masses at the origin. This also repairs the departure from the filed argument.

**Summary.** Changes are needed: the supplier additions remain unregistered, one addition has a false zero-scale clause, and two written routes contain dependency cycles. A scalar-price Check is false, and a convergence argument loses a restriction present in the filed text. There are six findings, one small correction and no format notes; the verification limits below are not claims of acceptance.

## C01 — Specify that the book profile includes its row pair.

In 6.1, README line 803, “their profiles” could refer only to the lower-score pairs immediately preceding it. Say explicitly that the maximum is over the row together with those pairs. OAI26lib `RankCircuits/Chip/Book.lean`, pairs and profile (extraction lines 50 and 66), includes the row; a book with row (0,2) and no other pairs has constant profile 2, not an empty maximum.

## Questions for the author

The available board copy of ArithmeticTensorProductFormula contains its design, but not the packaged README or the addition to InfinitelyDivisibleLawsAndTriangularArrays §3.8 that this design consumes. Its cited design sections are identifiable. Which accessible supplier artifact is the intended contract for the general hinge-determination theorem? This review does not infer nonexistence of the roadmap from the section check's failure to see it.

## Verified sound

The review read all 36 numbered design sections and the plan's target records, checked the 15 seeded targets against the source definitions or theorem statements listed below, and compared the nine numbered filed sections. The checks below are explicit witnesses, not proofs of every asserted theorem. In particular, proof verification and the unresolved supplier artifact are limited as stated under Not verifiable.

### Adversarial computations

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| 1.1 radial tail | t = x = 1 | 2Σₙ≥₁ exp(−n²/2) = 1.506628288 | √(2π) = 2.506628275 | Correct strict comparison |
| 1.1 and 1.3, rank zero | E = {0} | ν_t(E) = Λ(E) = ∂_t(E) = 0 | 0 + 0 = 0; 0 ≤ 1/t | Correct |
| 1.2 functional equation | x = 1/2, 1, 2 | D = 0.999986051, 0.913565189, 0.499993025 | 1 − 2Θ(1/x)/x gives the same three values | Correct; decreasing |
| 1.2 small-x bound | x = 1/2 | 1 − D = 0.0000139494 | e^(−2) = 0.135335283 | Correct |
| 1.3 defect | t = x = 1 | radial tail plus defect tail = 2.506628275 | √(2π) = 2.506628275 | Correct normalization |
| 1.4 density | n = 1,2,3; radius 1 | Γ((n+1)/2)π^(−(n−1)/2) = 1, 1/2, 1/π | asserted densities = 1, 1/2, 0.318309886 | Correct |
| 1.4 tail, dimension 3 | s = 1 | integral of density = 4 | √(2π)·2√(2/π) = 4 | Correct |
| 1.4 dilation | a = 2, t = 1, unit half-space | ν₁(z>1/2) = 1.541494083 | 2ν₂(z>1) = 1.541494083 | Correct |
| 1.5 half-space and hinge | t = a = ‖x‖ = 1 | mass 0.581976707; hinge 0.458675145 | 1/(e−1); −ln(1−e^(−1)) | Correct; Λ mass is 1 |
| 1.5 degeneracy | x = 0, a = t = 1 | empty half-space and zero hinge: 0 | stipulated zero: 0 | Correct |
| 2.1 Bose comparison | unit hinge | ν₁ hinge = 0.458675145 | ln Z₀(1) = 0.458675145 | Compatible normalization; supplier uniqueness still needs resolution |
| 2.1 alternative convergence | A = punctured ℝ³ | ∫_A β* = ∞; both measure masses ∞ | finite real subtraction and integrable dominator unavailable | R06 |
| 3.1 layouts | X = {0,1}², sites merged | four classes at merged site | atom on four elements: four classes | Correct |
| 3.1 labels | X = {0,1}, two distinct sites | values (1,0,0,1) | identity matrix: (1,0,0,1) | Correct |
| 3.2 entry price | T = (1,1), ordinary absolute value, all-ones contraction | output price ln 2 | input price 0 | Excludes archimedean value as required |
| 3.3 width | ℓ¹ price, binary label | P(Δ_s(2)) = ln 2 | w_P(s)·ln 2 = ln 2, including singleton s | Correct flag-off example |
| 3.4 folding/direct sums | ℓ¹, disjoint unit vectors | ln‖e₀+e₁‖₁ = ln 2 | soft₁(0,0) = ln 2 | Equality on blocks |
| 3.4 cancellation | ℓ¹, T = 1, U = −1 | −∞ | soft₁(0,0) = ln 2 | Inequality; not a block family |
| 4.1 scalar Check | one site, v = 3-adic, T = 3 | −ln 3 = −1.098612289 | claimed 0 | R05 |
| 4.5–4.6 CN | Euclidean x=(0,0), y=(2,0), m=(1,0), z=(1,1), t=1/2 | 1 | (2+2)/2−4/4 = 1 | Equality |
| 4.5–4.6 negative control | sup-norm a=(0,0), b=(2,0), m=(1,1), z=(1,−1) | 4 | (1+1)/2−4/4 = 0 | Excluded, correctly |
| 4.5 tree | unit tripod, centre midpoint | 1 | (4+4)/2−4/4 = 3 | Correct inequality |
| 5.1 scores | words 00,11 versus 01,10 | sum of product score = 1 | sum of product score = 0 | Product score fails; coordinate sums pass |
| 5.3 products | one-site tensors 1 with constant scores 2 and 3 | product sector price 5 | 2+3 = 5 | Correct |
| 5.3 empty sum | no tensors | sector price −∞ | empty soft maximum −∞ | Correct |
| 5.3–5.4 wire | D=1, scores 0,3 | ln(1+e³) = 3.048587352 | entry soft bound = 3.048587352 | Equality |
| 6.1 books | row (0,2), no other pair | source profile 2 | maximum including row 2 | C01 clarification |
| 6.2–6.4 model | one tap, D=2, gap 1 | hc(2,1) = 1.865504259 | geometric-series sector = 1.865504259 | Correct; dependency R03 |
| 6.5 increment | F=G=H=∅, q below r, D=gap=1 | 0 | model(r,{q}) = 0.458675145 | Correct inequality |
| 6.6 motion | t=0, m=p, one tap D=gap=1 | 0.458675145 | 1·0.458675145 + 0·model(r,{q}) | Correct endpoint |
| 6.6 approximate motion | coincident sites, score deficit 1 | δ²=0; extra hc(0,1)=0 | squared-distance expression 0 | Correct boundary |
| 6.7 billing | scores −1 at t=3 and −2 at t=6 | −1/3 | −2/6 = −1/3 | Correct |
| 7.3 extrusion | F={r}, shift distance 1, score −1, T=1 | 0.458675145 | 0+0.458675145 | Correct test; dependency R04 |
| 7.4 one-row formula | one tap, distance/gap/T all 1 | thermal value 0.458675145 | hinge integral 0.458675145 | Correct |
| 8.1 iteration | f(t)=w ln t, w=2, n=2, t=1 | f(4)−f(1)−4 ln 2 = 0 | 2c/t = 0 when c=0 | Correct |
| 8.2 doubling | one tap D=gap=t=1, b=score p | defect −0.219070196; absolute value 0.219070196 | c/t = 1/2 | Correct |
| 8.2 degeneracy | F=∅; F={r}, b=score r | defect 0, width 0 | c/t=0 | Correct |
| 8.2 jets | degree 1, nodes 0,−1, multiplicities 1,1 | det [[1,0],[1,−1]] = −1 | (−1)^(1·1)=−1; in characteristic 2 both are 1 | Correct, no good-prime restriction |
| 9.1 probe constant | |s|=3, all probe scores −2, row 0, b=−2 | max(0,6)/2 = 3 | |s| = 3 | Uniform in price |
| 9.2 line | s={0,1,2} | √(2π)·E max(0,G,2G) = 2 | segment length 2 | Correct |
| 9.2 rank zero | s={0} | Gaussian maximum 0 | W(singleton)=0 | Correct |
| Laplace addition | b=0, x=1, E=ℝ | law has total mass 1 | laplaceMeasure 0 0 has total mass 0 | R02 |

### Source sample

All paths in this table are under OAI26lib's `lean/OAI/NumberTheory` at commit 25d68c0. Extraction line numbers below identify the named file, not a different release. Source files newly needed for the sample were fetched through the sources service from the author's repository; the manifest's original entries were preserved.

| Target | Source opened | Outcome |
| --- | --- | --- |
| 1.1 | Momentum/Defs.lean, lines 17–47; OAI26RHE Definition 3.57, printed p.178 | Same restricted Gaussian mixture; manuscript exponential radius and inverse-radius Λ agree by the stated tail computation |
| 1.2 | Momentum/Theta.lean, D_dual 76, D_anti 173, D_error 197, D_atTop 202, D_atZero 211; Defect.lean, D_nonneg 28 | Positive-x hypotheses and constants agree |
| 1.4 | Momentum/Defect.lean, map_ν 217; Homogeneous.lean, map_Λ 135 and Λ_tail 139; Absolute.lean | Positive dilation/tail hypotheses agree; general density is an added derivation, tested above |
| 1.5 | Momentum/Tails.lean, ν_halfspace 57, Λ_halfspace 92, integral_hinge_ν 161; Momentum/Laplace.lean | a,t>0 and norm normalization agree; zero vector handled separately |
| 3.1 | Transcendence/Tensor/Layout.lean, Layout 39, map 117, Pure 173, Res 180; ExtendedRiemannHypothesis/Price/Defs.lean, IsBlock 33 | Arbitrary layouts are permitted; kernel application in the source uses a finite-support sum, ordinary sum on finite formats |
| 3.2 | ExtendedRiemannHypothesis/Price/Defs.lean, FlexPrice 41 and Price 58 | Five laws match; nonarchimedeanness is an actual field of the source structure |
| 3.3 | QPrice/Defs.lean, ColumnBound 17, QPrice 22, width 50; Crude.lean, crude 55 | Both flags, arbitrary charge, and uniformity in layouts agree |
| 4.6 | PriceGeometry/Interface.lean; Assembly.lean, family 217 and geometry 234; WireGeometry/Comparison.lean, Family.cat 301 | Geometry is supplied by a term; not a leftover hypothesis in the final formula |
| 5.1 | ScoreSector/Defs.lean, SameHist 21, IsScore 26, Trial 36, sector 92; OAI26RHE Definition 3.54, p.176 | The source library uses all flat trials; manuscript degree sectors correctly distinguished |
| 5.3 | ScoreSector/Product.lean, sector_tmul 101; Sum.lean, sector_sum_le_soft 66 and sector_le_soft_entry 114 | Score and finite-support hypotheses agree; no finite-X requirement on product rule |
| 6.1 | Chip/Book.lean, Pair 20, Book 39, pairs 50, profile 66; Bose/Device.lean; Row.lean; Mask.lean | One-row carriers supported; C01 clarifies the row in a book's profile |
| 6.6 | Bose/Motion.lean, model_extend 74, model_convex 83, model_approx 114 | Fraction and strict-score-gap hypotheses agree; model_approx uses Geometry, supplied in 4.6 |
| 6.7 | Bose/Flat.lean, Good.image 35 and coe_thermal 47 | Positivity of temperature preserved; equality with model requires goodness |
| 8.2 | Bose/Assembly.lean, doubling 43–86; Doubling.lean; Jet.lean, reconstruction 247 | Source theorem is existential in c, but its proof chooses exactly the displayed maximum/2 |
| 9.2 | Bose/Assembly.lean, width_formula 100; OAI26RHE p.130 | Source requires the distance equality on all of E; design preserves it. Arbitrary-dimensional clause is added by restriction to span(s) |

Further source statements opened include QPrice/Direct.fold and direct, PriceGeometry/Compact.compact and Insert.insert_many, Bose/Basic.model_increment and model_bound, Bose/Extrusion.extrusion, Bose/Formula.Heat.formula and thermal_formula, and Bose/Width.Air.width_of_doubling. The source routes show why the dependencies in R03–R04 matter. Reading a closed proof term here is not a Lean build or an audit of its entire import closure.

Pinned declarations opened: `Real.tsum_exp_neg_mul_int_sq`, `Mathlib/Analysis/SpecialFunctions/Gaussian/PoissonSummation.lean:123`, requires a>0 and has the reciprocal-square-root factor; `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`, `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:143`, identifies the product Gaussian; `TauCeti.Probability.laplaceMeasure_of_nonpos`, `TauCeti/Probability/Distributions/Laplace/Basic.lean:232`, and `charFun_laplaceMeasure`, line 702, resolve R02.

### Ownership and suppliers

The object search covered the open-roadmap service and main, not just proposed Lean names. StandardDistributions §11.1 concerns a probability mixture, and the finite normal-mixture identifiability search result does not supply the s-finite mixture laws. ArithmeticTensorPrices owns the local-price laws; ArithmeticTensorPricesPartII owns joint convexity, wire laws and dual-test prices; the extension here is to crude prices and to the sector/device construction. RankTestsAndBlockApproximation's matrix layouts and finite-field books have different carriers and purposes. The CN fact retained here is the explicitly assigned local addition associated with ArithmeticTensorPricesPartII §6.2, not a proposed change of owner.

Overlap check: read ArithmeticTensorPricesPartII (pull request 6991), PlanarPricesInPositiveCharacteristic (7654), RankTestsAndBlockApproximation (7661), and ArithmeticTensorPrices on main; local prices belong to ArithmeticTensorPrices, joint convexity/wire-law classes/dual-test prices to ArithmeticTensorPricesPartII, the dual-test-to-local comparison to PlanarPricesInPositiveCharacteristic; no shared owned object found with RankTestsAndBlockApproximation. ArithmeticTensorPrices revisions 5447 and 7134 are not taken as suppliers. This is not a claim that the unavailable packaged base roadmap was checked at its head.

The following table records the external needs clauses. “Design only” means that a board design is visible but the intended package head was not available; it is not a declaration that the roadmap is absent.

| section | cites | found | states what is used? | note |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 1.5 | StandardDistributions §3.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 2.1 | ArithmeticTensorProductFormula §9.1 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 2.1 | ArithmeticTensorProductFormula §9.3 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 2.1 | ArithmeticTensorProductFormula §9.5 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 2.1 | ArithmeticTensorProductFormula §11.5 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 3.1 | ArithmeticTensorProductFormula §2.2 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 3.1 | ArithmeticTensorProductFormula §3.1 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 3.2 | ArithmeticTensorProductFormula §2.1 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 3.2 | ArithmeticTensorProductFormula §2.3 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 3.2 | ArithmeticTensorProductFormula §2.4 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 3.2 | ArithmeticTensorPrices §8.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 3.2 | ArithmeticTensorPrices §8.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 3.2 | ArithmeticTensorPrices §8.3 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 3.2 | ArithmeticTensorPrices §8.4 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 3.4 | LargeDeviations §6.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 3.5 | ArithmeticTensorPrices §9.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 4.1 | ArithmeticTensorPrices §9.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 4.5 | CATZeroSpaces §1.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 4.5 | CATZeroSpaces §6.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 5.2 | LargeDeviations §6.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 5.3 | ArithmeticTensorPrices §9.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 5.4 | ArithmeticTensorProductFormula §7.4 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 5.4 | LargeDeviations §6.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 7.4 | InfinitelyDivisibleLawsAndTriangularArrays §3.8 | not certified | not certified | See Not verifiable |
| 8.2 | ArithmeticInterpolationDeterminants §1.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 8.2 | ArithmeticInterpolationDeterminants §1.3 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 9.1 | ArithmeticTensorProductFormula §1.1 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 9.1 | ArithmeticTensorProductFormula §1.3 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 9.2 | ArithmeticTensorProductFormula §1.2 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 9.2 | ArithmeticTensorProductFormula §1.3 | design only | not certified at intended package head | Available base design contains the named subject; see question above |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | Main, or the new-roadmap head recorded by the section check; bits/nats conversion used where needed |
| 1.1 | StandardDistributions Layer 11, proposed mixture section | proposed text only | not a registered section | R01 |
| 1.3 | StandardDistributions Layer 11, proposed mixture section | proposed text only | not a registered section | R01 |
| 1.4 | StandardDistributions Layer 11, proposed mixture section | proposed text only | not a registered section | R01 |
| 1.5 | StandardDistributions Layer 11, proposed mixture section | proposed text only | not a registered section | R01 |
| 9.1 | StandardDistributions Layer 11, proposed mixture section | proposed text only | not a registered section | R01 |
| 1.5 | StandardDistributions Layer 3, proposed Laplace section | proposed text only | clause (b) false at zero scale | R01–R02 |
| 7.4 | InfinitelyDivisibleLawsAndTriangularArrays Layer 3 / §3.8 | absent from main; described as base package's addition | not certified | Supplier artifact unavailable |
| proposed §11.6 | StandardDistributions §11.1 | yes | probability-mixture background only | New general statement supplied by the proposed unit itself |
| proposed §3.11 | StandardDistributions §3.1 | yes | positive-scale Laplace law | R02 |

The dependency command returned:

```text
candidate: ArithmeticTensorProductFormulaPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

The section command returned the following unresolved citations, all to ArithmeticTensorProductFormula, at the README lines indicated: line 289: §§11.5, 9.1, 9.3, 9.5; line 331: §§2.2, 3.1; line 363: §§2.1, 2.3, 2.4; line 773: §7.4; line 1181: §§1.1, 1.3; line 1204: §§1.2, 1.3. Every diagnostic says `no roadmap has that name`. Its output was:

```text
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §11.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §9.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §9.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §9.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:331: ArithmeticTensorProductFormula §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:331: ArithmeticTensorProductFormula §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:363: ArithmeticTensorProductFormula §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:363: ArithmeticTensorProductFormula §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:363: ArithmeticTensorProductFormula §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:773: ArithmeticTensorProductFormula §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1181: ArithmeticTensorProductFormula §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1181: ArithmeticTensorProductFormula §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1204: ArithmeticTensorProductFormula §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1204: ArithmeticTensorProductFormula §1.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 14 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE diagnostic was emitted. R03–R04 concern dependencies omitted from the machine-readable lines, so that result does not refute them. The 14 unresolved citations are not treated as 14 independent mathematical findings; their supplier artifact remains unresolved.

### Headlines and downstream use

The README's headline results are the finite defect and hinge formula (with the Bose comparison), folding and direct sums for crude prices, the one-row formula, doubling, and Gaussian width on flats. Its proposed acceptance list also includes CN. There is no Suggested.lean at this design stage, so there is no one-tactic padding result, binder inspection, import validation or elaboration claim. Elaboration: **not available (this lane does not elaborate; say so in the report)**. A package must implement the stated acceptance tests or identify genuinely missing carriers; this review does not approve an unexamined stand-in encoding.

Downstream use: one-row formula, 6 clauses: price and width → 3.2; pairs/goodness → 6.1–6.2; positive-temperature billing → 6.7; Euclidean distance map → 7.4(d); measure and integrability → 1.1, 1.5, 7.4(c); equality → 7.4(d). Its route still has R03–R04 and the unresolved hinge-determination supplier.

Downstream use: doubling, 5 clauses: finite good pair set → 6.2; common score lower bound → 8.2; constant independent of price → 8.2's displayed maximum; thermal function → 6.7; estimate → 8.1–8.2. The two-node integral Hermite input is supplied by ArithmeticInterpolationDeterminants §§1.1 and 1.3, read on main at README lines 408 and 487.

Downstream use: flat-width formula, 5 clauses: nonempty finite set → Layer 9 convention; Gaussian width → ArithmeticTensorProductFormula §§1.1–1.3 (visible design only); exact pair distances on all E → 9.2(b); limiting width → 9.1 using 7.4 and 8.2; arbitrary-dimensional restriction → 9.2(c), with intrinsic volume from SpectralPointsOfPlacedTensors §8.1. The conclusion is not claimed from distances on the finite test set alone.

Filed text: 9 sections compared; departures: R06.

### Filed comparison

| Filed section, board issue 40700 | Design location | Result |
| --- | --- | --- |
| §1 | 1.1–1.5 | Definitions and clauses carried; Λ facts cited to PressureLawsAndTaggedPackets; density added |
| §2 | 2.1 | Clauses carried; alternative route loses the away-from-zero condition, R06 |
| §3 | 3.1–3.5 | Laws and clauses carried; arbitrary layouts support the already filed infinite-format sector construction |
| §4 | 4.1–4.6 | Clauses carried under their letters; CN general class statement separated |
| §5 | 5.1–5.4 | Histogram, trial, sector and API clauses carried |
| §6 | 6.1–6.7 | Device, model, increment, motion and thermal clauses carried; R03 is a scheduling defect |
| §7 | 7.1–7.4 | Filed formula carried; wider convergence/extrusion forms retain the finite-dimensional cases; R04 is a scheduling defect |
| §8 | 8.1–8.2 | Estimate and explicit constant carried; nonarchimedeanness made explicit as already required by Price |
| §9 | 9.1–9.2 | Both filed width results carried; arbitrary-dimensional clause added |

No status downgrade to a conjecture or an extra Geometry hypothesis was found. The special charge convention at c=0 agrees with the source's scaleBot rather than ordinary EReal multiplication. This resolves the documented notational slip without eliminating charge-zero crude prices.

### Beyond the filed text

The design adds the general density 1.4(g), the separate CN target 4.5(f), the arbitrary-dimensional extension 9.2(c), wider explicitly recorded convergence/extrusion forms, the full proposed mixture units, additional Checks, and a proposed Lean acceptance list. R02 concerns an added supplier clause; R05 concerns an added Check. R06 concerns the handling of filed material.

Source independence: 24 definition, statement and route passages compared with 2 sources; no copied prose identified in those comparisons. OAI26lib occurs in all 36 numbered locator blocks; OAI26RHE in 7, giving 36 of 43 source-to-block assignments. The manuscript's contents (printed p.16) do not map to the nine layers. The library's dependencies, rather than a book chapter sequence, explain mixtures → prices/sectors → devices → formula/doubling → width, subject to R03–R04. This does not certify every uninspected source proof's wording.

Research link: The README identifies these targets as tensor-geometry inputs to OpenAI's 2026 elliptic L-function and rank programme; OAI26RHE pp.178–180 links mixtures, hinge integrals and one-row pressure. OAI26lib Bose/Assembly supplies the doubling and flat-width theorems. This is the named formal-development connection, not a claim of refereed publication.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI tensor-geometry development's publication, personal-mathematics and fit tests. The opened source statements concern probability, tensor inequalities and metric geometry. They have native Gaussian, measure and CAT(0) library interfaces. The sources identify an OpenAI 2026 preprint and formal repository, not a refereed venue.

## Not verifiable

- ArithmeticTensorProductFormula's packaged head and the purported InfinitelyDivisibleLawsAndTriangularArrays §3.8 addition were not available in the supplied board index or this checkout. The visible base design is not silently treated as that packaged artifact. Consequently its uniqueness and normalization supplier contracts remain uncertified here.
- The complete proof bodies and import closure of OAI26lib were not formally verified. The sampled locators above were read as source statements; fetching the additional route files does not establish that every step of every proof has been checked.
- Not every Mathlib and Tau Ceti name in the full supplier catalogue was independently opened. The pinned declarations actually used as evidence in this report are identified above; no global library-completeness certification is made.
- No Lean acceptance file exists in the reviewed design, and this lane does not elaborate. Padding, complete headline statability, declaration binders and package imports must be checked on the actual package.
- Ownership against the unavailable base package head remains open. The closest-roadmap checks above do not resolve it.

## Source issues

- none

## For the human reviewers

- The intended base package and its hinge-determination addition could not be inspected at their package head. The visible design and merge-order entry establish context, but do not certify that supplier contract.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "174e81a20e3c7ed5303319bdefcc62207c84e460", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
