<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41913#issuecomment-7932674415 -->
Review (codex) of 61dffae

Verdict: needs_changes

**Source independence:** 8 passage comparisons completed against 2 sources (1.5, 3.4, 4.1, 5.1, 6.2, 6.3, 7.4 and 8.2); no copied prose established. OAI26lib has the largest share: 38 of 45 source incidences across 38 Locators lines, versus 7 for OAI26RHE. The full required additional-prose and contents audit is not certified in this report.

**Research link:** the README and OAI26RHE §3.4.4 connect the Gaussian mixtures, one-row integral and width results to OpenAI's 2026 tensor-pressure approach to elliptic-curve L-functions. This is a statement of the documented research programme, not certification of its end results.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the OpenAI mathematics collection carries the tensor-price, sector, device, one-row and doubling statements. The decision covers its unrefereed publication status. The field is probability and tensor geometry, with native Gaussian and measure-theoretic carriers in Mathlib; no independent scope objection was established.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Dependency clauses must identify supplier sections with section markers

   The dependency clauses use a form that the scheduling contract explicitly excludes, leaving supplier section numbers ambiguous to the dependency reader. In `packages/ArithmeticTensorProductFormulaPartII/README.md`, the Needs line of 2.1, line 291, writes “ArithmeticTensorProductFormula 9.1; ArithmeticTensorProductFormula 9.3; ArithmeticTensorProductFormula 9.5; ArithmeticTensorProductFormula 11.5”. The same bare-number form occurs in Needs lines 333, 365, 770, 1111, 1234 and 1257 and in Dependencies lines 309, 491, 787, 1162 and 1280. In particular, the repaired Needs line of 7.4, line 1111, still writes “ArithmeticTensorProductFormula 11.5”. The intended theorem does exist: `TauCetiRoadmap/ArithmeticTensorProductFormula/README.md`, §11.5(7), line 1570 at pull request 7719, states the required hinge determination theorem. The defect is the representation of the dependency, not that theorem's ownership.

   Insert `§` before each single supplier section number, or consolidate a list with `§§`: for example, `ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 and 11.5`, and `ArithmeticTensorProductFormula §11.5` in 7.4. Apply the same correction to the dependency paragraphs. Keep the section numbers and suppliers unchanged. The current mechanical checks report no problems, but that does not waive the brief's explicit P2 rule on unsigned supplier references. This is separate from the previous missing-owner finding, which is repaired.

**Summary.** Changes are needed for one P2 finding: supplier references in the dependency clauses omit the section markers required for reliable dependency parsing. The two previous mathematical/supplier findings and the previous small correction are repaired. The acceptance file elaborates with only ten `sorry` warnings; there are no small corrections or format notes in this report. This report records a verified blocker and the checks completed below; the remaining acceptance-audit limits are explicit under Not verifiable.

## Verified sound

The substantive package files were not edited. No additional source entry was needed: the consulted source texts were already in the sources cache at the recorded commit. `metadata.toml` has `topic = "math.PR"` and `core = true`, appropriate for the probability and tensor geometry it builds. The two supplier additions have real mathematical statements and routes, no gap tokens and no claims of completed formalisation.

Previous findings, checked against the repaired passages:

| previous remark | repaired passage | disposition and evidence |
| --- | --- | --- |
| F01 / R01, hinge determination cited at a nonexistent supplier section | 7.4, line 1108: “The determination of a measure by its hinge integrals (ArithmeticTensorProductFormula §11.5(7)) gives μ = ν_T” | repaired mathematically. The current supplier's §11.5(7) assumes a separable real Hilbert space, s-finite measures null at zero, integrable hinges with equal integrals, and integrability of these integrals in the intercept. These cover the stated use. R01 above concerns dependency syntax only. |
| F02 / R02, multiplicative tap map need not preserve one | 6.3, line 867: “for a multiplicative map f with f(1) = 1” | repaired. OAI26lib, RankCircuits/Bose/Tap.lean, `tap_map`, extraction lines 41–44, assumes `MonoidHomClass`; its comparison uses `map_pow`. |
| C01, empty layout support and log of its cardinality | 3.1, line 321: “For finite nonempty X the support has at most log₂\|X\| sites, and for X = ∅ it is empty.” | repaired; the zero-cardinality case is separated from the logarithmic bound. |

The new tap Check gives the required separating example. For `f(c) = (c,0)` and input zero, word zero has values `(1,0)` and `(1,1)` on the two sides. The second-coordinate reader gives bills −∞ and at least 0. A unital map instead gives `f(x⁰) = 1 = f(x)⁰`. The other stock-image rule already requires a K-algebra map. The README no longer mentions InfinitelyDivisibleLawsAndTriangularArrays.

The changed supplier citation was resolved at the current open head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes, pull request 7656 | yes | TauCetiRoadmap/PressureLawsAndTaggedPackets/README.md, §1.2 defines the same off-origin Gaussian image and states σ-finiteness, isometry invariance, scaling and unit half-space masses. |
| 1.1 | StandardDistributions Layer 11, addition §11.6 | yes, packaged addition | yes | packages/ArithmeticTensorProductFormulaPartII/additions/gaussian-scale-mixtures-sfinite.md, §11.6(a)–(d) supplies all four mixture laws for finite-dimensional real E and s-finite mixing measures supported on positive radii. |
| 1.3 | StandardDistributions Layer 11, addition §11.6 | yes, packaged addition | yes | §11.6(a) transfers the radial decomposition to the spatial measures; restriction of the image of a probability measure has mass at most one. |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes, pull request 7656 | yes | The scaling identity Λ(aU)=Λ(U)/a for a>0 is exactly the Λ input; the unit half-space normalization is also stated there. |
| 1.4 | StandardDistributions Layer 11, addition §11.6 | yes, packaged addition | yes | §11.6(b)–(d) supplies dilation, absolute continuity and homogeneous tails; f=norm satisfies the tail formula hypotheses. |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes, pull request 7656 | yes | The unit-vector half-space formula applies to x/‖x‖ at threshold a/‖x‖ when x≠0 and a>0; the zero-vector case is separate. |
| 1.5 | StandardDistributions §3.1 | yes, main | yes | TauCetiRoadmap/StandardDistributions/README.md, §3.1 gives the positive-scale Laplace cdf and characteristic function; its upper tail at location zero is exp(−a/b)/2 for a>0. |
| 1.5 | StandardDistributions Layer 3, addition §3.11 | yes, packaged addition | yes | packages/ArithmeticTensorProductFormulaPartII/additions/laplace-gaussian-variance-mixture.md, §3.11(b) applies with b=t/n≠0 and x≠0; clause (c) separates the degenerate cases. |
| 1.5 | StandardDistributions Layer 11, addition §11.6 | yes, packaged addition | yes | §11.6(a) and (d) allow the countable mixture and homogeneous tail calculation on positive radii; the positive-part linear functional is Borel and degree-one homogeneous. |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes, pull request 7719 | yes | TauCetiRoadmap/ArithmeticTensorProductFormula/README.md, §9.1 defines β, B_q, β*, F_(q,s) and Z_q on Site with the stated conventions. |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes, pull request 7719 | yes | Clauses (a)–(d) give positivity, density domination, scaling for s>0, splitting for q≥1 and off-origin integrability used in the identification. |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes, pull request 7719 | yes | Clauses (f) and (g) give the B_0 hinge integral and Z_0(a)=1/(1−exp(−a)) for a>0; u=0 is explicitly separated. |
| 2.1 | ArithmeticTensorProductFormula §11.5(6) | yes, pull request 7719 | yes | Determination of B_0 assumes an s-finite Borel measure null at zero and integrable hinges of the same value; §1.4(d) and §1.5(f) provide these for ν_1. |
| 3.1 | ArithmeticTensorProductFormula §2.2 | yes, pull request 7719 | yes, for the imported finite-layout case | Separation, gluing, products, atoms and local matrices are stated there, including empty layouts. The present section explicitly extends layouts to arbitrary sets; the supplier itself assumes a finite set. |
| 3.1 | ArithmeticTensorProductFormula §3.1 | yes, pull request 7719 | yes | Views may have arbitrary carriers and finite support; push-forward groups all source data over a target site, as used here. |
| 3.2 | ArithmeticTensorProductFormula §2.1 | yes, pull request 7719 | yes | At flag off and scale one, the tariff has charge ln, correction zero and the maximum vector norm; the absolute value is nonarchimedean. |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes, pull request 7719 | yes | The price laws apply to arbitrary site sets and width functions; the present price is the flag-off, scale-one specialization. |
| 3.2 | ArithmeticTensorProductFormula §2.4 | yes, pull request 7719 | yes | The dense-layout dictionary identifies P/ln 2 with local prices and derives the moving-leg law; the route normalizes local matrix factors by maximal entries. |
| 3.2 | ArithmeticTensorPrices §8.1 | yes, main | yes | TauCetiRoadmap/ArithmeticTensorPrices/README.md, §8.1 defines bit soft maxima, including width zero and empty families; multiplying values by ln 2 gives the nat convention here. |
| 3.2 | ArithmeticTensorPrices §8.2 | yes, main | yes | Block families have disjoint grouped supports at each site; this matches the layout description through the supplier dictionary. |
| 3.2 | ArithmeticTensorPrices §8.3 | yes, main | yes | Flexible prices require a field and nonarchimedean absolute value, with monotonicity under valuation-ring restrictions; these match the hypotheses here. |
| 3.2 | ArithmeticTensorPrices §8.4 | yes, main | yes | Local prices impose the exact direct-sum law at a width function; P/ln 2 is precisely the bit-valued price used in the dictionary. |
| 3.4 | LargeDeviations §6.1 | yes, main | yes, for the method-of-types input | TauCetiRoadmap/LargeDeviations/README.md, §6.1 gives finite-alphabet type-class bounds and at most (n+2)^(alphabet size) types for words of length n+1. Reindexing word length yields the logarithmic error; it does not itself assert a tensor folding theorem. |
| 3.5 | ArithmeticTensorPrices §9.2 | yes, main | yes | Clauses (a) and (b) give the sum bound and label values, transported from bits through §3.2(b), for the converse crude-price construction. |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes, pull request 6991 | yes | TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md, §8.4 defines dual-test prices, their width and wire values on arbitrary site sets over every field. |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, pull request 7654 | yes | TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md, §1.4 turns every dual-test price over any field into a local price for the trivial absolute value, with −∞ at zero; multiplying by ln 2 gives the claimed price. |
| 4.1 | ArithmeticTensorPrices §9.2 | yes, main | yes | Clauses (b) and (d) give wire values and the pair pseudometric; §3.2(b) converts the wire formula from log₂ to ln. |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes, pull request 6991 | yes, for the cited laws and factorisation route | The section states Busemann convexity and the crossing inequality and gives integer-entry crossing factorisations over every field. The consumer explicitly does not apply the unrestricted-monotonicity theorem to nontrivial valuations; it supplies the integral-kernel adaptation in its own route. |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes, pull request 6991 | yes | The two wire laws are exactly the laws required of members of the pseudometric class. |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes, pull request 6991 | yes | The same closedness, pull-back, positive-scaling and insertion assumptions occur there; route step 2 explicitly concludes CN for every member at any fraction t. |
| 4.5 | CATZeroSpaces §1.1 | yes, main | yes, for the CN formulation | TauCetiRoadmap/CATZeroSpaces/README.md, §1.1 states midpoint CN on complete pseudometric spaces. Here it identifies the t=1/2 formula; the class theorem comes from ArithmeticTensorPricesPartII §6.2, not a claim of completeness for each finite member. |
| 4.5 | CATZeroSpaces §6.2 | yes, main | yes, for the normed-space characterization | The section identifies real normed CAT(0) spaces with norms satisfying the parallelogram identity; its converse uses InnerProductSpace.ofNorm, the characterization cited in the sector route. |
| 5.2 | LargeDeviations §6.1 | yes, main | yes, for the method-of-types input | Finite-word type-class bounds supply the asymptotic histogram refinement. The local-map, multiplier and degeneration statements remain targets of §5.2, rather than claims supplied by LargeDeviations. |
| 5.3 | ArithmeticTensorPrices §9.2 | yes, main | yes | Clause (a) bounds sums at the finite set of sites; applying it to each finite trial and converting to nats gives the cited input. |
| 5.4 | ArithmeticTensorPrices §9.2 | yes, main | yes | Clause (c) bounds moving a finite-dimensional leg by pair width times log₂ of its dimension; after conversion to nats this is the finite-class moving cost used here. |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes, pull request 7719 | yes | Clause (m) identifies the supremum over finite subfamilies with D·ln of the exponential sum when D>0 and the sum is positive and finite; the empty and zero-width cases are separate. |
| 5.4 | LargeDeviations §6.1 | yes, main | yes, for finite alphabet truncations | The type-count and multinomial bounds apply to the finite wire alphabets. Passing through finite subsets and the countable soft-maximum result is separately specified for the series cases. |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes, pull request 6991 | yes | Joint convexity holds for local prices at nonarchimedean absolute values when each moved leg lies at fraction t. The §3.2(b) dictionary and §5.4(h) pass it to sector prices; the row placement is fixed. |
| 7.4 | ArithmeticTensorProductFormula §11.5(7) | yes, pull request 7719 | yes | finite-dimensional E is separable and complete; the constructed measures are s-finite and null at zero; the common hinge integral has intercept integral T‖x‖²π²/6 |
| 8.2 | ArithmeticInterpolationDeterminants §1.1 | yes, main | yes | TauCetiRoadmap/ArithmeticInterpolationDeterminants/README.md, §1.1 gives Hermite interpolation through Hasse jets over every field with distinct nodes and arbitrary multiplicities; 0 and −1 are distinct over every field. |
| 8.2 | ArithmeticInterpolationDeterminants §1.3 | yes, main | yes | The confluent Vandermonde determinant is stated over every commutative ring. For nodes 0,−1 it is (−1)^(mn), a unit in ℤ; the integer inverse used here follows by the adjugate identity. |
| 9.1 | ArithmeticTensorProductFormula §1.1 | yes, pull request 7719 | yes | The supplied Gaussian width is √(2π) times the expected support function on finite-dimensional E, with the same normalization. |
| 9.1 | ArithmeticTensorProductFormula §1.3 | yes, pull request 7719 | yes | Clause (a) identifies Gaussian width with the first intrinsic volume and supplies its finite-set laws, including singleton and pair normalization. |
| 9.1 | StandardDistributions Layer 11, addition §11.6 | yes, packaged addition | yes | Clause (d) applies to the nonnegative homogeneous function ρ(k)=max(x in s)⟨x−o,k⟩, since o∈s; the radial tail √(2π)/a gives Λ{ρ>a}=w(s)/a. |
| 9.2 | ArithmeticTensorProductFormula §1.2 | yes, pull request 7719 | yes | Clause (c) gives the Gaussian formula for the first intrinsic volume in every finite-dimensional subspace containing a nonempty finite set, including the zero-dimensional case. |
| 9.2 | ArithmeticTensorProductFormula §1.3 | yes, pull request 7719 | yes | The equality w=W and pair and triangle values match the finite-dimensional conclusion and its examples. |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes, pull request 6836 | yes | TauCetiRoadmap/SpectralPointsOfPlacedTensors/README.md, §8.1 defines W for nonempty finite sets in arbitrary real inner product spaces by a finite-dimensional span and proves independence of that span. |
| addition 3.11 | StandardDistributions §3.1 | yes, main | yes | The addition’s internal Needs citation names the supplier’s positive-scale Laplace law and characteristic function; b=0 or x=0 is excluded from that case and handled by the point mass at zero. |

Additional current-head checks: ArithmeticTensorPricesPartII §6.2 states the closedness, pull-back, positive-scaling and insertion hypotheses used in 4.5; its route supplies the CN comparison. Its §6.1 supplies the two wire laws. The scope of ArithmeticTensorProductFormula distinguishes its box-based scored prices and features from the present trial-based sector prices and devices. PlanarPricesInPositiveCharacteristic §1.4 concerns dual-test prices as local prices, rather than crude prices at arbitrary absolute values.

Adversarial computations follow. Decimal values are rounded; the formulas and elementary exact cases, rather than the decimals alone, determine the conclusions. These are checks on the indicated statements, not a claim that numerical instances prove their generality.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.3, finite-defect headline | t = x = 1 in radial tails; dim E = 0 | ρ₁ tail = 1.506628288; defect tail = 0.999999987; sum = 2.506628275 = √(2π); in dimension zero both spatial measures and defect are 0 | compatible with mass ≤ 1/t, including dimension zero | none |
| 1.4(g), density headline | dimensions 1, 2, 3 | Γ((n+1)/2)π^(-(n−1)/2) = 1, 1/2, 1/π | constants match line, plane and three-dimensional formulas | none |
| 1.5, half-spaces and hinges | t = a = ‖x‖ = 1; x = 0 | ν tail = 1/(e−1) = 0.581976707; Λ tail = 1; ∫₁∞ du/(eᵘ−1) = −ln(1−e⁻¹) = 0.458675145; at x = 0 both hinge sides are 0 | normalization agrees | none |
| 2.1, Bose headline | radius 1, t = 1 | β(1) = cosh(1/2)/(8π sinh³(1/2)); differentiating projected density gives radial density −h′(1)/(2π) = the same β(1) | correct three-dimensional radial normalization | none |
| 3.1, repaired support bound | empty, singleton and two-element layouts | support sizes 0, 0, at most 1; log₂1 = 0, log₂2 = 1 | no logarithm of zero needed | none |
| 3.3, crude width | ℓ¹ crude price, two unit entries | price ln 2; width ln 2/ln 2 = 1; one-site width is also 1 with flag off | flag-on hypothesis cannot be omitted | none |
| 3.4, folding/direct sums | disjoint vectors (2,0), (0,3); cancelling scalars 1,−1 | disjoint price ln 5 = 1.609437912 = soft₁(ln 2,ln 3); cancelling sum price −∞ ≤ ln 2 | equality needs blocks | none |
| 4.1, pull-back and powers | constant site map; one-entry tensor 3 at 3-adic norm | pair width 0; tensor price −ln 3; after exponent 1/2, price −(ln 3)/2 | zero geometric width does not force every tensor price to zero | none |
| 4.5 and CN headline | Euclidean midpoint, tripod, ℓ∞ four-point example | Euclidean 1 = 1; tripod 1 ≤ 3; ℓ∞ would give 4 ≤ 0 | excludes the wrong metric class | none |
| 5.1, histograms/scores | opposite diagonals of {0,1}²; product score | each coordinate histogram has one 0 and one 1; product-score sums 1 and 0 | product score is correctly excluded | none |
| 5.2, sector values | singleton, coefficient 1, score 3; zero tensor | every nonzero flat-trial payoff (0+3n)/n = 3; zero tensor has no admissible row and supremum −∞ | nonempty trial index and nonzero-row condition matter | none |
| 5.4, wires | two scores 0,3 at D = 1 and D = 0; geometric scores −n | ln(1+e³) = 3.048587352; max = 3; ln Σe⁻ⁿ = 0.458675145 | positive-width and zero-width conventions agree with stated cases | none |
| 6.1, tap and row definitions | zero tap at words 0,1; row score 2 and tap score 1 at degree 2 | values 1,0; total score 2−4 = −2; coefficient of X² in X² is 1 | zero power and row-score sign fixed | none |
| 6.2, model and hinge cost | one tap at D = 2, gap 1; D = 0 | 2·ln Σe⁻ⁿ/² = 1.865504259 = hc(2,1); zero-distance value 0 | agrees with wire calculation | none |
| 6.3, repaired tap map | f(c)=(c,0), x=0; unital identity | word-zero values (1,0) versus (1,1), bills −∞ versus ≥0; identity gives 1 versus 1 | repair excludes counterexample | none |
| 6.5, increment and mask | F=G=H=∅; mask with empty bundles | increment becomes 0 ≤ model(r,{q}); empty mask has only a nonzero degree-zero coefficient, price 0 | inequality and empty case agree | none |
| 6.6, motion | singleton tap, r at 0, tap endpoints −1 and 3, midpoint 1, all gaps 1 | midpoint value 0.458675145 ≤ (hc(1,1)+hc(3,1))/2 = 2.120317980; CN residual ½·4+½·4−¼·16 = 0 | exact interpolation has δ=0 | none |
| 7.4, one-row headline and repaired uniqueness step | one unit tap; x=0 | gain integral = 0.458675145 = thermal value; intercept integral π²/6 = 1.644934067; at x=0 integral 0 | supplier integrability hypothesis met | none |
| 8.1, doubling definition | f(t)=w ln t; n=0 | f(2t)−f(t)−w ln2 = 0; iterated difference at n=0 is 0 | c=0 works; c<0 fails at t=1 | none |
| 8.2, doubling headline | unit distance/gap, t=1; empty F | 0.932752130−0.458675145−0.693147181 = −0.219070196, absolute value ≤ 1/2; empty case 0 ≤ 0 | sign and factor 1/2 agree | none |
| 9.2, width headline | singleton and {0,x} | singleton Gaussian mean 0; √(2π)E[max(0,⟨x,G⟩)] = ‖x‖ = pair width | normalization agrees | none |
| supplier addition 11.6 | ρ=δ₁, dilation −1; E={0} | reflected standard normal = standard normal; all restricted zero-dimensional masses 0 | absolute value of dilation and restriction correct | none |
| supplier addition 3.11 | b=1, a=1; b=0 | Laplace upper tail e⁻¹/2 = 0.183939721; at b=0 point-mass total 1 versus scale-zero Laplace total 0 | degeneracy is correctly separated | none |

Sources directly reopened include OAI26lib at commit 25d68c0: Momentum/Tails (`ν_halfspace`, extraction 57–59; `Λ_halfspace`, 92–93; `integral_hinge_ν`, 161–163); Momentum/Laplace (`rayleigh_laplace`, 104–106); QPrice/Defs, Crude, Width and Bounds; QPrice/Direct (`fold`, 92–94; `direct`, 112–114); PriceGeometry/Basic (`pull`, `Extends`, `scalePow`); ScoreSector/Defs, Basic, Move and Wire; Bose/Tap, Model, Motion, Flat, Formula, Doubling and Assembly. In particular, Assembly extraction 43–86 proves the displayed doubling estimate using exactly the two score sums and their maximum divided by two. Formula extraction 109–122 includes the positive-temperature, good-set and isometric-placement hypotheses. The source code was read, not executed.

OAI26RHE printed pages 176–180 were reopened: Definition 3.54 is the degree-sector definition, not the flat-trial definition; Definitions 3.55–3.56 use several row variables; Definition 3.57 restricts its measures off the origin; the one-tap formula on page 179 and the general-profile argument on page 180 support the comparisons made in 5.1, 6.2 and 7.4. Printed running heads 177, 178, 179 and 180 were visible, rather than inferred from extraction page markers.

Pinned library evidence reopened: `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:125` states `ProbabilityTheory.stdGaussian_map` for a linear isometry equivalence with Borel target; line 143 states the orthonormal-basis representation. `TauCeti/Probability/Distributions/Laplace/Basic.lean:232` makes nonpositive-scale Laplace measures zero, and line 702 states `TauCeti.Probability.charFun_laplaceMeasure` with positive scale. These match the additions' use and boundary conventions.

Overlap check: read ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation and ArithmeticTensorPrices; base layouts, tariffs, Gaussian width and Bose measures belong to ArithmeticTensorProductFormula; local prices and soft maxima to ArithmeticTensorPrices; wire laws, the class CN comparison and placement convexity to ArithmeticTensorPricesPartII; dual-test/local-price comparison to PlanarPricesInPositiveCharacteristic. RankTestsAndBlockApproximation's matrix layouts are different objects. No duplicate ownership was established in this scope comparison.

Mechanical dependency output:

```text
depcheck: 73 roadmaps, 267 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 6ebd343c78b2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`lake env lean` on the package's `Suggested.lean` exited zero, with ten warnings, all declarations using `sorry`. On a scratch copy, all ten theorems also failed the individual `simp`, `rfl` and `infer_instance` alternatives; this found no padding by those tactics. There are ten headline theorems: finite defect, density, hinge integral, Bose identification, folding, block equality, CN, one-row formula, doubling and Euclidean-flat width. Each has a matching declaration and mathematical hypotheses in the file. The general air version is in the README; the file gives the single-price one-row and width headlines. No data body is admitted and no `set_option` occurs.

Downstream use: one-row formula, 7 clauses: price → 3.2 and `IsPrice`; isometric placement → 4.1 and the explicit σ hypothesis; good finite pairs → 6.2 and `IsGood`; thermal value → 6.7 and `thermalValue`; integrable gain → 7.4; Gaussian scale mixture → 1.1 and `nuMeasure`; uniqueness of representing measure → ArithmeticTensorProductFormula §11.5(7).

Downstream use: doubling, 5 clauses: good pairs → 6.2; arbitrary positive temperature → 8.1; site image width → 3.2 and 8.2; uniform score constant → 8.2 and Assembly `doubling`; comparison of thermal values → 6.7 and 8.2.

Downstream use: flat width, 4 clauses: global isometric placement → 9.2; finite nonempty set → 9.2; Gaussian width → ArithmeticTensorProductFormula §1.1; equality → 9.1–9.2 and `width_image_eq_gaussianWidth`.

Filed text: 9 sections compared at the statement level; departures: none identified. This does not certify the complete citation/status comparison listed as outstanding below. The unitality change in board issue 40700, §6(c), is `corrected: F02`, not a new departure. The hinge-determination citation in §§2 and 7 follows its owner to ArithmeticTensorProductFormula §11.5(7).

Source independence: 8 passage comparisons completed against 2 sources (1.5, 3.4, 4.1, 5.1, 6.2, 6.3, 7.4 and 8.2); no copied prose established. OAI26lib has the largest share: 38 of 45 source incidences across 38 Locators lines, versus 7 for OAI26RHE. The full required additional-prose and contents audit is not certified in this report.

Research link: the README and OAI26RHE §3.4.4 connect the Gaussian mixtures, one-row integral and width results to OpenAI's 2026 tensor-pressure approach to elliptic-curve L-functions. This is a statement of the documented research programme, not certification of its end results.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the OpenAI mathematics collection carries the tensor-price, sector, device, one-row and doubling statements. The decision covers its unrefereed publication status. The field is probability and tensor geometry, with native Gaussian and measure-theoretic carriers in Mathlib; no independent scope objection was established.

## Not verifiable

- This is not a completed acceptance audit. The entire unchanged text was not independently rechecked statement by statement beyond the evidence above; earlier rows without computations have not all been replaced. No acceptance is claimed.
- The seeded source check is incomplete at the level of every named auxiliary declaration, notably the full proof routes for 4.5 and 6.5 and all the files named only in Route detail lines. These are not missing legal texts; no source request is filed for them.
- Every cross-roadmap citation and every cited pinned declaration has not been independently reopened this round. The mechanical checks and the explicit current-head checks above do not substitute for that work.
- The complete one-library-lemma padding search, the fresh 44-declaration `#check` comparison, and the full library near-match audit are not certified. An exploratory `exact?` run was interrupted; it supplies no evidence of success or failure.
- The filed comparison above covers the nine sections' statements and the repaired exceptions, not every status and citation. The complete wording/arrangement/reuse audit remains outstanding.
- OAI26lib's proofs were not built. Their correctness and absence of admissions are not certified by reading signatures; the successful package elaboration checks its signatures only.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` includes definitions corresponding closely to OAI26lib's `blend`, `radialLaw`, `sector` and `thermal`. The manifest records Apache-2.0; attribution and reuse compliance should be checked before publication.
- **Not tested.** The full contents/arrangement comparison against OAI26lib, the dominant source, remains incomplete. The evidence above is insufficient for acceptance even after R01 is repaired.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "61dffae112a64ce35960a69a60756c72352b312f", "job": "REV-PKG-ArithmeticTensorProductFormulaPartII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
