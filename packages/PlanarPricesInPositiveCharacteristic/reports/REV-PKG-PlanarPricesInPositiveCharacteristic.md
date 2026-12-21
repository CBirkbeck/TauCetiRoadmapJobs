<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40911#issuecomment-7904395451 -->
Review (codex) of e50c9e3

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Decision 1 covers the OpenAI formal tensor-geometry development and its planar/residue constructions, despite the unrefereed repository and 2026 preprints. The field is mathematics and the arithmetic research use is explicit. Coverage of the stronger arbitrary-convex-subset headline §5.2 remains unverified: OAI26 Theorem 5.3 treats a whole Euclidean flat; the supplier calls its extension original. No refereed source for that strengthening is supplied by the three cited works.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 selected mathematical/prose passages compared with the three cited works and the resolved supplier passages, including the sampled targets and five additional passages (ShortEntry convention, §1.1 route, §3.2 outline, §4.2 construction and the Lean exact-resolution definition); no copied expressive passage or reused table/figure was identified. Largest share: OAI26lib, 12 of 18 source-attributed locator blocks, counting repeated comparison/reference blocks once per source per paragraph. Its code modules have no conventional contents page: the inspected module structure and dependency order were compared; OAI26's printed contents, p. 6, were also compared. The roadmap's comparison → residue obstruction → planar existence → geometric consequences organisation is independent, with §§2.3 → 3.3 → 4.3 and §§5.1 → 5.2 → 5.4 forced by its dependencies.

**Research link:** OpenAI (2026), OAI26TCD Theorem 2.20, p. 15, uses finite planar spectral functionals in its tensor comparison for divisors over finite fields. OAI26lib FF/Existence.lean constructs the characteristic-p planar price, consumed by RankTests/Rectangles/Shear.lean `shear_hard`. This connects the roadmap to asymptotic tensor spectra and function-field arithmetic, as its README states.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The residue proof leaves its disk, separator and polygon prerequisites without an owner.

   An implementer cannot complete the stated residue route using the planned library: its foundational inputs are expressly outside every roadmap. In `packages/PlanarPricesInPositiveCharacteristic/README.md`, §2.2, lines 170–174, assigns the proofs to external source modules, while Scope and ownership, lines 562–565, excludes both the proofs of these inputs and the polygon calculus used by §3.2. These are substantive missing prerequisites, not merely omitted exposition. In OAI26lib, D/GrammarStep.lean, `PatchImpliesCompression.stepFlavor`, lines 709–717, requires `HasPanelCert`, `HasOpenLift`, `SparseGenus` and `HasSeparator`; D/PhaseA.lean, lines 143–144, additionally requires `HasMeso`. FF/NoPatch.lean, lines 24–30, supplies these through separate assembly theorems before applying the four inputs. Neither §2.1 nor the cited ArithmeticTensorPricesPartII §8.1 states those disk/panel/separator results. That supplier's §8.1 states the dyadic assembly inputs, not their common foundational theory. Likewise, FF/Exact.lean, lines 80–110 and 143–174, uses the polygon child, energy, thinness and initial-polygon results underlying the outline in §3.2.

   Give these required constructions and bounds mathematical targets, with hypotheses and dependencies, here or in a named earlier owner, and cite those targets from §§2.2 and 3.2. The common theory should cover both readings rather than a residue-only replacement; remove the corresponding exclusions from the ownership paragraph once ownership is supplied. The alternative route does not repair this: §2.3 remains a promised theorem using the missing inputs, and the alternative route itself invokes the dyadic assembly. No defect in the external Lean proofs is alleged here; the defect is the proposed library's ownership boundary.

2. **F02** (P2) The general price-system-to-local-price theorem must be a supplier addition to ArithmeticTensorPrices.

   Keeping this general local-price law in a later consumer gives its natural supplier an incomplete interface. The package itself identifies its owner as ArithmeticTensorPrices Layer 9 in §1.5, line 105, and Scope and ownership, line 553, but `packages/PlanarPricesInPositiveCharacteristic/additions.json`, line 2, records this roadmap as the supplier. ArithmeticTensorPrices is now an active roadmap on main: `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, lines 616–682, contains Layer 9 and its units 9.1–9.3. Section 9.3(b), line 656, supplies the forward construction only; it does not supply this converse. The main README has no unit or reserved reference 9.4. The open versions in pull requests #5447 and #7134 have the same local-price ownership in that file's Scope and ownership, lines 901–917, and do not supply the converse either.

   Represent this general theorem as the addition `price-systems-are-local-prices` to ArithmeticTensorPrices §9.4, at the end of Layer 9, with its native-carrier signature as required for that supplier. Cite it from this roadmap's comparisons and supplier contracts. Retain the mathematical content and its zero-tensor convention: on a two-site rank-one block pair the law remains `soft_g(0,0) = g`, and with a zero summand it remains `soft_g(g,−∞) = g`. The rule allowing a consumer-owned section for an open or completed supplier does not apply to this active supplier on main.

3. **F03** (P2) The summary's unrestricted tensor-product additivity contradicts the zero convention.

   The first sentence of `packages/PlanarPricesInPositiveCharacteristic/README.md`, line 3, defines a dual-test price as additive under tensor product without restricting the factors. Together with the stated value zero at zero tensors, this would force every price to vanish. For a binary wire T between sites at distance 1, the package requires p(T) = 1, whereas p(0 ⊗ T) = 0 and p(0) + p(T) = 1. ArithmeticTensorPricesPartII §8.4 explicitly restricts additivity to nonzero factors, as does this package's route in §1.3, line 77. The same summary sentence also drops the supplier's requirement that the transaction menu be live.

   Change the definition in that sentence to say “additive under tensor products of nonzero objects” and “a finite menu containing a nonzero object.” This restores the supplied definition and makes the zero-wire test read only the required statement p(0) = 0, rather than the false equality 0 = 1.

4. **F04** (P2) The three-corner Check uses the wrong corner for its upper bound of two.

   The Check in §6.2 of `packages/PlanarPricesInPositiveCharacteristic/README.md`, line 484, asserts a false distance sum under the cyclic numbering fixed in the Conventions. Put 1 = (0,0), 2 = (1,0), 3 = (1,1), 4 = (0,1). The two distances from corner 1 to corners 2 and 3 sum to `1 + √2 ≈ 2.4142`, not 2. The two distances from corner 2 to corners 1 and 3 do sum to 2. Change only “corner 1” to “corner 2”; then the intended test is `√2 ≤ (2 + √2)/2 ≤ 2`, with values approximately `1.4142 ≤ 1.7071 ≤ 2`.

**Summary.** Possibly out of scope: coverage of the arbitrary-convex-subset shared-bit headline by the maintainers' formal-development exception remains unverified. Changes are needed because the residue proof excludes foundational inputs from project ownership, and the general price-system comparison belongs in its supplier on main. Two prose statements also need mathematical corrections; there is one small correction and no format notes. The Lean file elaborates with only eight `sorry` warnings, but that does not resolve these findings.

## C01 — The straightening outline should say that the denominator doubles at each recursive level.

In §3.2, step 3, `packages/PlanarPricesInPositiveCharacteristic/README.md`, line 238, bounded depth alone does not explain the asserted total-count bound after using a resolution at 2D. FF/Exact.lean, `depth_lemma`, lines 105–141, applies both the crossing resolution and the child induction hypothesis at 2D; deeper children therefore use 4D, 8D, and so on. Add that sentence to the outline. The budget at one step is `⌊k/(2D)⌋ + ⌊w/(2D)⌋ ≤ ⌊w/D⌋` for k ≤ w; for w = 12, k = 3, D = 2 these are `0 + 3 ≤ 6`. This clarifies a correct theorem without changing it.

## Verified sound

All 22 numbered sections, their routes and Checks, the five package files, and the declared supplier addition were read. There is no earlier review or maintainer note to discharge. The package is not a second copy of a roadmap on main. No `set_option`, admitted data definition, foreign roadmap import, machine path, or executable computational procedure was found in the files under review. The residue definitions and straightening arguments are mathematical specifications and proof outlines. The two prime cases 2 and 3 are retained; the field statements do not impose perfectness, finiteness or a restriction to good primes.

The source checks below distinguish a directly stated source theorem from a new consequence of supplied results. “Supports” does not claim that external Lean code was rebuilt.

| Sampled target | Text opened and locator | Comparison |
|---|---|---|
| 1.2 Dual-test prices give price systems | OAI26lib FF/Existence.lean, `log`, lines 30–47, and `laws`, lines 49–62; SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | The source constructs the finite log price with width as penalty; the package supplies the padding/grouping passage. Nonzero multiplicativity is explicit in the source. |
| 1.3 Price systems are dual-test prices outside number fields | OAI26lib TensorPrice/Basic.lean, `ShortEntry`, lines 28–29; FF/NonTree.lean, `span`, lines 34–54; supplier §§4.4, 5.1 | This is a derived generalisation, not a quoted all-fields theorem. Outside number fields shortness imposes no condition; scalar coefficients do not change nonzero prices. The entropy error is δ(S)εn, so division by n and ε → 0 gives the transaction bound. |
| 1.4 Dual-test prices as local prices | This package §§1.2, 1.5; ArithmeticTensorPrices §8.4 | Correct composition after replacing the value at zero by −∞. No separate external theorem is claimed. |
| 1.5 Price systems as local prices | SpectralPointsOfPlacedTensors §§1.3–1.4, 4.1–4.2, 5.1; ArithmeticTensorPrices §§8.1–8.4 | Normalisation converts block sums to soft maxima. Zero width, a singleton site set, and zero summands are handled. Mathematical statement checked; ownership is R02. |
| 2.1 The residue reading at m | OAI26lib D/Flavor.lean, `cash`, `modulus`, `Expands`, lines 25–47; D/Near.lean, `Near`, lines 25–27; D/Soup.lean, `term`, `val`, lines 117–120 and 202–203; D/GrammarKnit.lean, `bundleValue`, lines 184–189; D/GrammarSpec.lean, `Compression`, lines 84–107; D/PatchSpec.lean, `PatchRule`, lines 65–83 | All five substitutions agree. In particular residue 2 is not the dyadic flavour, and the gate still accepts j and the total cost before the zero-exponent test. |
| 2.2 The inputs at m | OAI26lib D/Host.lean, `HostDiagonal`, lines 71–73; D/Final.lean, `PhaseA`, lines 28–35; D/SoupFast.lean, `PhaseB`, lines 116–119; D/GrammarSpec.lean, lines 118–127; assembly declarations in HostSimulate, GrammarStep, PhaseA and PhaseBOutput | Quantifier order, errors 1/4, and A/B size requirements agree. The assembly declarations have the additional foundational inputs documented in R01. |
| 2.3 The patch rule fails at every m | OAI26lib FF/NoPatch.lean, `no_patch`, lines 23–35; D/Final.lean, `diagonal_impossible`, lines 37–47 | Supports every residue flavour m ≥ 2. The two errors sum to 1/2, below the integer obstruction 1. |
| 3.1 Exact resolutions, prime factors and cheap resolutions | OAI26lib FF/Exact.lean, `Resolution`, lines 31–39; FF/NonTree.lean, `table`, lines 125–154; ArithmeticTensorPrices §5.1; SpectralPointsOfPlacedTensors §§9.1–9.2 | Natural D > 0, eventual w, floor count and integral-table bound agree. Divisor reduction and the converse lifting argument are derived here; using 2D absorbs the floor. |
| 3.3 No exact resolution modulo any m ≥ 2 | OAI26lib FF/Exact.lean, `impossible`, lines 163–188 | Exactly the modulus range claimed. The proof constructs a residue `Working` instance and derives PatchRule with M = 1 before contradicting `no_patch`. |
| 4.1 Non-tree dual-test prices and cheap resolutions | OAI26lib FF/NonTree.lean, `buy`, lines 74–87, and `non_tree`, lines 158–190; supplier four-point criterion | The source is over ZMod p. The package's extension to any non-number field is justified by unrestricted dual tests and absorption of coefficients into one local table. Relabelling supplies the chosen crossing pairing. |
| 4.3 Planar dual-test prices in characteristic p | OAI26lib FF/Spec.lean, `Existence`, lines 17–19; FF/Existence.lean, instance, lines 64–70; FF/NonTree.lean, `non_tree` | Supports every prime and every field of that characteristic, with no field-size restriction. The source explicitly extends along `ZMod.castHom`. |
| 5.2 The shared-bit price on convex sets | SpectralPointsOfPlacedTensors §8.3, its consequence for price systems, together with §§7.2–7.4 and this package §5.1 | The supplied consequence has precisely the arbitrary convex-subset generality needed. Grouped copies of a binary label have mutual 0/1 restrictions with a single binary label. External-source coverage of this strengthened headline is a human scope question below. |
| 6.1 The five forms and their equivalence | OAI26TCD Definition 2.18 and Theorem 2.20, printed p. 15, extraction lines 779–802; its TeX surrounding the theorem; OAI26lib FF/Spec.lean | The manuscript supplies the finite-set spectral-functional form, not the five-way equivalence. Its field is the algebraic closure of F_p, confirmed in the TeX because the extraction loses the overline. The equivalence is the six implications written in the package, using the resolved suppliers. |
| 6.2 Consequences over every field of characteristic p | ArithmeticTensorPrices §§9.2–9.3, SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2; this package §§5.4, 6.1 | The conditional conclusions follow from the listed planar form. The square normalisation is V₁ = 2; the false corner label in its Check is R04. |
| 6.3 The planar forms hold | OAI26lib FF/Existence.lean, lines 64–70; OAI26TCD Theorem 2.20, p. 15; this package §§4.3, 6.1 | Correct assembly. The second route's geometric price over Q and reduction to F_p are explicitly supplied by ArithmeticTensorPricesPartII §§9.2(b), 2.3(b). |

Additional source reading covered §1.1, all of the cited FF/Exact.lean straightening outline, Cube/Geodesic.lean `Geometry` and `plane`, and RankTests/Rectangles/Shear.lean `shear_hard`. The latter assumes `Prices.Existence`, confirming the stated research use without importing that consumer. The comparison with OAI26 Theorems 1.1–1.2 was checked on printed pages 2–3, and its spectral-space definition on page 8. No author-flagged unverified locator was found. All three works already have manifest entries; no entry was changed or added.

Adversarial computations follow. These are checks on conventions, implications and boundary cases, not finite evidence purporting to prove an asymptotic existence theorem. The table covers all sampled targets and all headlines; rows are also included for every finding touching a mathematical statement.

| Statement | Instances tried | Values on each side | Result and change |
|---|---|---|---|
| Summary additivity | Zero tensor and a length-one binary wire | p(0 ⊗ T) = 0; p(0) + p(T) = 1 | Fails as written; R03. |
| Conventions: wire units and four-point pairing | Level 4, length 3; cyclic unit square | 3 log₂4 = 6; crossing sum 2√2 = 2.828427, side sums 2 and 2 | Correct bits and pairing. |
| 1.1 dual test versus span | Q = {(1,5)}, t = (1,0), c = 1 over Q; over F₃; b < 0 | Over Q the bounded annihilator is {(0,0)}, but t is outside span(Q); over F₃, (1,1) pairs to 0 with Q and 1 with t; b < 0 gives #Q = 0 and span = {0} | Correct; distinguishes short dual tests from full duality. |
| 1.2 price system; pullback and scaling | Rank-one diagonal blocks at distance g; constant map; multiplier c = 0 | H(T₀) = H(T₁) = 0, H(T₀+T₁) = g; constant pullback has d = 0 and all prices 0; zero multiple gives 0 | Correct; sum constant is attained, including g = 0. |
| 1.3 inverse comparison | Flattening cut A = {1,2} over F₂ and F₃ | Pairing sums 0, 2, 2; reconstructed wire values 0 within a part and 1 across; reconstructed zero price 0 | Correct tree-like control and normalisation in both directions. |
| 1.4 local-price conversion | Two sites with g = 1; collapsed sites | F(I₂) = 1 = soft₁(0,0); collapsed nonzero values 0 = soft₀(0,0) | Correct, with F(0) = −∞. |
| 1.5 direct-sum law | I₂ and zero; two rank-one blocks; empty block family | soft_g(g,−∞) = g; wrong zero convention gives g log₂3 = 1.584963g; soft₀(0,0) = 0; empty sum has F = −∞ = soft_w(empty) | Correct theorem; R02 changes owner only. |
| 2.1 residue values and nearness | Pin 1 only; m = 3, (7,1), (7,2); ε < 0 | Dyadic value 1/2, residue value 0; 7−1−3·2 = 0; min over integers z of abs(5−3z) = 1 > 1/4; no absolute value ≤ negative ε | Correct distinctions. |
| 2.2 phase inputs | Error budgets at m = 2 and m = 3; diagonal output | 1/4+1/4 = 1/2; F(x)−B(x) = 1; distance of 1 from mZ is 1 | Assembly values consistent; establishing its hypotheses still needs R01. |
| 2.3 no patch | m = 1,2,3,6 | min_z abs(1−mz) = 0 at m = 1; equals 1 at each m ≥ 2, greater than 1/2 | Correct necessity of modulus bound. |
| 3.1 exact/cheap comparison | m = 1; F₃ lift −1; m = 6; w = 7,D = 2 | Empty sum equals crossing modulo 1; −1 = 2 mod 3 and 2 ≤ 2¹; congruence mod 6 implies mod 2 and mod 3; floor count 8, real count 11.313708, count at 2D 3.363586 | Correct both directions and floor adjustment. |
| 3.1 D = 1 control | One-bit crossing over F₂ and F₃ | At (0,1,1,0): left 0, right 1+(−1) = 0; at (0,1,0,1): left 1, right 0+1 = 1. All 16 coordinates agree over each field | Tensor powers give 2^w terms of load w; D = 1 cannot witness failure. |
| 3.2 straightening budget | w = 12,k = 3,D = 2; residue 4 modulo 5 | Child/crossing exponent budgets 3+0 ≤ 6; four unit digits sum to 4 modulo 5 | Correct with recursive doubling clarified in C01; ownership remains R01. |
| 3.3 no exact resolution | m = 2,3,6; contrast m = 1 and D = 1 | Contradiction requires 1 ≤ 1/2; m = 1 gives 0 ≤ 1/2 instead; known D = 1 decomposition has count exactly 2^w | No erroneous claim about every D or every w. |
| 4.1 non-tree criterion | Cut model and cyclic Euclidean square | Cut pairing sums 0,2,2; square sums 2√2,2,2, margin 0.828427 | Existential conclusion does not claim all prices are non-tree. |
| 4.2 finite sets to plane | Nearest-point example from §4.2; coincident points | Projected distance 1 ≤ D(x,y) = 5+√13 = 8.605551; coincident sites have distance 0 | Correct bound; finite sets containing the origin make the intersection index nonempty. |
| 4.3 field extension | F₂ → F₂(t), F₃ → algebraic closure | Images of entries 0,1 remain 0,1; binary-wire distance remains 1; square pairing sums remain 2√2,2,2 | Supports infinite and imperfect characteristic-p fields as well as finite ones. |
| 5.1 convexity | Wire ends (0,0),(2,0) and (0,0),(0,2), t = 1/2; t = 0; zero T | Middle value √2 ≤ (2+2)/2 = 2; endpoint gives H = H; zero gives 0 ≤ 0 | Correct. |
| 5.2 shared bit | Empty C; singleton; segment length 1; square; equilateral triangle; tetrahedron | No nonempty S in empty C; singleton 0 = V₁; segment 1 = V₁; square 2; triangle 1.5; tetrahedron 6(π−acos(1/3))/(2π) = 1.824520 | Correct normalisation; finite span suffices, not ambient finite dimension. |
| 5.2 exclusion of tree variant; repeated sites | Triangle plus centre; two binary legs at one site | Star diversity 1+1/√3 = 1.577350 versus V₁ = 1.5; grouped support {00,11} maps to {0,1}, mixed coordinates 01,10 map to 0 | The claimed tree variant is excluded; grouped label has two live entries, not four. |
| 5.3 minimality and dilation | Binary wire length 1, a = 1/2,1,2; triangle a = 1/2 | D_a q on wire = a⁻¹a = 1; triangle 1.707107 becomes 0.853553; a = 1 leaves values unchanged | Compactness plus nonemptiness is retained; no minimal point asserted in empty P. |
| 5.4 geometric prices | Square binary label, dilation 3; entry-size candidate | Label cost 2 becomes 6; length-one wire costs 1 while its trivial entry size is 0 | Width-zero candidate excluded. Inherited q ≥ 1 convention avoids applying logarithmic laws to zero-dimensional labels. |
| 6.1 five forms | Two sites distance ℓ; square with a = 2; flattening rank on a triangle | F(E(2)) = 2 and a = ℓ; side value √2 gives 2 log₂√2 = 1; diagonal value 2^(√2/2) = 1.632527 gives √2; flattening values 2,2,1 give prices a,a,0 | Correct scale and genuine negative control. Both branches of the stated equivalence connect through N_p. |
| 6.2 fieldwise conclusions | Square spectral point; corners 1,2,3 | Half-distance pairing sums √2,1,1; shared bit (2+√2)/2 = 1.707107; distances from corner 1 sum to 2.414214, from corner 2 to 2 | Conclusions consistent; false last clause of Check corrected by R04. |
| 6.3 unconditional forms | p = 2 and p = 3 | Residue obstruction margin 1−1/2 = 1/2 in both; square spectral pair values after scale 2 give sums √2 versus 1,1 | No exceptional prime. Routes establish the same N_p; finite numerical checks do not replace the existence proof. |
| 6.4 every field | Q, F₂; empty/singleton finite sets; fake square shared bit | Same wire length 1 and square shared bit 2; δ(empty) = δ(singleton) = 0 = V₁; fake value √2 differs from required 2 | Characteristic-zero supplier and characteristic-p result meet at the same normalisation. |

The simple Lean definitions were checked separately against positive and negative models:

| Definition(s) | Positive model and computed value | Negative or boundary model and computed value |
|---|---|---|
| `IsNonzero`, `label` | Binary two-site label has coordinates 1 at 00 and 11, 0 at 01 and 10; `IsNonzero` holds | Zero coordinate array has no nonzero coefficient; label on empty S has its one coefficient 1, while level zero on nonempty S has no coordinate tuples |
| `pad`, `moveSites` | Padding a binary wire by one unused site gives dimensions (2,2,1) and the same two nonzero coefficients; a bijection transports these coefficients unchanged | Padding does not create a third binary leg: across the new site the rank is 1, not 2 |
| `softMax` | soft₂(2,0) = 2 log₂3 = 3.169925; soft₁(0,0) = 1 | Empty or all-bottom family gives −∞; zero/negative width uses maximum; wrong exponent without division gives 2 log₂5 = 4.643856 |
| `IsIntegralRestriction` | Identity matrices have entries of trivial absolute value at most 1; output equals input | Rank-two identity is not a restriction of a rank-one tensor; a zero table produces the zero tensor |
| `IsBlockFamily` | e₀⊗e₀ and e₁⊗e₁ use disjoint indices at each site; sum has rank 2 | e₀⊗e₀ and e₀⊗e₁ share index 0 at the first site; predicate fails and sum has rank 1 |
| `IsPrice`, `PriceSystem`, `sharedBitPrice` | Two-site H = g log₂ rank has H(I₂) = g and δ = g; zero tensors have price 0 | Constant price 1 on nonzero tensors fails multiplicativity: 1 ≠ 1+1; a value 7 on zero tensors fails the price-system field |
| `toLocalPrice`, `IsFlexiblePrice`, `IsLocalPrice` | Conversion gives F(0) = −∞, F(rank one) = 0; block identity cost g equals soft_g(0,0) | Retaining 0 at zero produces soft_g(g,0) = g log₂3 rather than g; trivial entry-size price cannot have g > 0 |
| `firstIntrinsicVolume`, `IsGeometricPrice` | Zero-dimensional span gives V₁ = 0; segment gives 1; planar square gives 2; dilation 3 gives 6 | Zero-width price assigns the length-one binary wire 0, whereas geometric width requires 1 |
| `crossingTensor`, `squareTensor` | At w = 0 both products have all dimensions 1 and coefficient 1; at w = 1 crossing has dimension 2 at each site and coefficient [x₀=x₂][x₁=x₃] | A square pairing has different support: at 0101 crossing = 1 and Y₂ = 0; the second binor term accounts for the difference |
| `HasExactResolutionMod`, `HasCheapResolutions` | At D = 1 binor powers satisfy count 2^w, load w, table bound 1 ≤ 2^w | At D = 2 that family has 2^w > 2^(w/2) for w > 0; m = 1 accepts the empty sum, m ≥ 2 does not |

Library inspection and Lean validation:

- `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`, lines 99–103 and 251–252: the carrier has dimensions and coefficients, and restriction is an existential family of local matrices. It does not supply a grouping operation for arbitrary maps of party types. Its empty-party restriction behaves differently from a nonempty-party rank order (lines 298–308); this package's price system explicitly sets all empty/singleton prices to zero, and block-sum laws require a nonempty site set.
- `TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`, lines 28–43: the native spectrum requires preservation of addition, multiplication and one and monotonicity. Nonnegativity is not a separate field; for the nonempty tensor party sets used here it follows from the tensor preorder. Every spectral headline requires at least two sites.
- `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`, lines 95–115 and 193–206: intrinsic volume is the normalised coefficient of the Steiner interpolant, zero above the ambient dimension and on the empty set. Identification with classical intrinsic volume is supplied through SpectralPointsOfPlacedTensors §8.1, not silently assumed from the name of the native definition.
- `Mathlib/LinearAlgebra/Dual/Lemmas.lean`, lines 351–359: `Submodule.exists_dual_map_eq_bot_of_notMem` requires the quotient to be projective; over the fields used in §1.1 it is free. `Mathlib/Topology/Compactness/Compact.lean`, lines 314–325, requires a nonempty index type and directed nonempty compact closed sets. The finite-set construction uses sets containing the origin; in §5.3 the empty-chain case uses the stated nonemptiness of P.
- `Mathlib/Order/Zorn.lean`, line 112 and the following `zorn_le₀` declaration: `zorn_ge₀` is the generated order-dual theorem, not a missing name. `Mathlib/Data/ZMod/Basic.lean`, line 330, supplies `ZMod.castHom` with the characteristic/divisibility hypotheses used here.
- The definitions of `AbsoluteValue.trivial` (`Mathlib/Algebra/Order/AbsoluteValue/Basic.lean`, line 304), `AlgebraicClosure` (`Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`, line 127), `NumberField` (`Mathlib/NumberTheory/NumberField/Basic.lean`, line 47), `EuclideanSpace` (`Mathlib/Analysis/InnerProductSpace/PiL2.lean`, line 113), and `Convex` (`Mathlib/Analysis/Convex/Basic.lean`, line 53) were opened. No new-field or completeness assumption is smuggled into the corresponding signatures.

`lake env lean` on the package's `Suggested.lean`, run from the pinned content checkout, exited successfully. All imported object files were available; no targeted build was necessary. The only output was the eight warnings for admitted theorems at lines 323, 334, 347, 359, 372, 380, 388 and 397. A separate copy with `#check @name` for all 27 declarations also elaborated. The suspected lost binders on `pad` and `moveSites` are harmless: both merely rearrange coordinate data and need no field structure, and `moveSites` needs no decidable equality. No hypothesis or signature changed.

All eight admitted theorems were probed on a copy, each with separate single-tactic alternatives `simp`, `rfl`, and `infer_instance`; none closed. Inspection of the pinned declarations and the listed near-matches found no single library lemma with any of these eight conclusions. In particular the log-base identities, subtype-embedding identities and trivial-absolute-value lemmas do not provide spectral points, prices, or obstruction theorems. No padding deletion is requested.

Headline coverage: the four headline groups in the opening are (i) nonexistence of exact resolutions and cheap resolutions, (ii) planar dual-test prices, (iii) local/geometric comparison and the V₁ shared-bit theorem, and (iv) equivalence and truth of the planar forms. The file states eight substantive theorems covering all presently encoded conclusions: §§1.5, 3.3, 5.2, 6.3(P′), and 6.4(b),(c),(d),(f). The docstring, lines 51–66, specifically names the missing dual-test/grouping carrier for §§4.3, 5.4, 6.1 and 6.4(a). The non-tree spectral point in 6.4(e) is the square specialisation of the stronger 6.4(d), and 6.2 is the characteristic-p instance of 6.4. The companion definitions have real bodies on native carriers; no free predicate stands in for an unstated condition. All README names attributed to this package resolve to declarations in that file.

Supplier citations were checked at main for ArithmeticTensorPrices and AsymptoticSpectra, at pull request #6991 for ArithmeticTensorPricesPartII, and at #6836 for SpectralPointsOfPlacedTensors. The line numbers below use the suppliers' repository files, not a renamed numbering. Their relevant sections are respectively ArithmeticTensorPrices §§5.1, 8.1–8.5, 9.2–9.3; ArithmeticTensorPricesPartII §§1.1, 2.3, 6.1–6.2, 8.1, 8.4, 9.2–9.3; SpectralPointsOfPlacedTensors §§1.1–1.4, 4.1–4.4, 5.1–5.2, 7.2–7.4, 8.1, 8.3, 9.1–9.3; and AsymptoticSpectra §§3.1–3.2.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Shortness, dual tests, words and asymptotic spans; README lines 779–808. |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Nonzero laws, colocation, sum law and transports. |
| 1.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | yes | yes | Grouped tensors, prices and padding-compatible systems. |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Transaction definition and finite live menus. |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | yes | yes | Scalar invariance and sum bounds; zero normalisation explicit. |
| 1.3 Check | AsymptoticSpectra §3.2 | yes | yes | Proper nonempty flattening cuts are spectral points; README lines 667–678. |
| 1.4 | ArithmeticTensorPrices §8.4 | yes | yes | Local-price definition on nonempty block-family site sets. |
| 1.5 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | yes | yes | Product/grouping, block restrictions and spectral normalisation. |
| 1.5 | ArithmeticTensorPrices §§8.1–8.4 | yes | yes | Soft maxima, blocks, flexible/local prices; converse belongs here by R02. |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes for definitions | Full dyadic scale/host/soup/patch/kit specifications are present. |
| 2.2 | ArithmeticTensorPricesPartII §8.1 | yes | not the shared proof infrastructure | Supplies inherited definitions and dyadic assembly inputs; R01 concerns unstated prerequisites of their proofs. |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | Scales with arbitrarily large T, obtained with fixed f and T large. |
| 3.1 | ArithmeticTensorPrices §5.1 | yes | yes | Integral square tables and contraction, with bounded entries. |
| 3.1 | SpectralPointsOfPlacedTensors §§9.1–9.2 | yes | yes | Square terms, exact 2^w expansion and cheap-resolution quantifiers. |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | definitions only | Patch definitions are supplied; polygon proof infrastructure is R01. |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | yes | yes | The four-table crossing and square terms. |
| 3.3 second route | ArithmeticTensorPricesPartII §§9.2(b), 2.3(b) | yes | yes | One geometric price over Q with product formula, then reduction along Z → F_p. |
| 3.3 second route | ArithmeticTensorPrices §9.3(d) | yes | yes | Geometric price excludes cheap resolutions over its field. |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Separation on finite nonempty sites and finite live sets. |
| 4.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | yes | yes | Positive normalisation scale, square terms and relabelled criterion. |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | Wire laws, four-property metric class, compactness and insertion. |
| 4.2 Check | SpectralPointsOfPlacedTensors §9.3 | yes | yes | Tripod decomposition of three-point pseudometrics. |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Extension along any field embedding, preserving old objects. |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | yes | yes | Joint convexity for any nonarchimedean local price at W; pair-width hypotheses match. |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | yes | yes | Five-law characterisation on convex C and its price-system consequence. |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Compact bounded price sets and colocation at zero. |
| 5.4 | ArithmeticTensorPrices §8.5 | yes | yes | Geometric means local at V₁ and positively homogeneous. |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3 | yes | yes | Geometric-price form, associated system, and no cheap resolutions. |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Change of field used in N_p ⇒ P_L. |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2 | yes | yes | Positive scales, finite models and crossing obstruction. |
| 6.1 | AsymptoticSpectra §3.1 | yes | yes | Spectrum on the actual coordinate-tensor carrier. |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3 | yes | yes | Wires, finite spectral normalisation and geometric consequences. |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | yes | yes | V₁ ≥ diameter, square normalisation and criterion. |
| 6.3 second route | ArithmeticTensorPricesPartII §§9.2(b), 2.3(b) | yes | yes | Product-formula price and residue geometric price. |
| 6.3 second route | ArithmeticTensorPrices §9.3 | yes | yes | Residue geometric price gives the planar price-system form. |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3 | yes | yes | Exactly the characteristic-zero inputs; no positive-characteristic theorem is silently attributed to them. |
| 6.4 | ArithmeticTensorPrices §9.3 | yes | yes | Local-to-spectral and crossing consequences over arbitrary K. |
| 6.4 | SpectralPointsOfPlacedTensors §9.2 | yes | yes | Negating cheap resolutions negates the universal tree condition. |
| Scope comparison | ArithmeticTensorPricesPartII §9.0(a) | yes | yes | The separate profile route over C, distinguished from §5.4 here. |

The gates returned:

```text
depcheck: 56 roadmaps, 193 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All `Needs` paragraphs and the layer dependency paragraphs were read, including the second-route supplier references in the Dependencies text. There is no upward edge or cycle in this package's declared graph. These successful checks do not detect the unowned prerequisites in R01 or the misplaced addition in R02.

Duplication was searched by object in both pinned libraries and through the roadmap search service. The library provides tensors, restriction, spectra and intrinsic volumes, but no price-system/local-price comparison, exact-resolution obstruction, dual-test price or shared-bit theorem matching the new targets. The copied supplier predicates are elementary native-carrier definitions needed to state the headlines, in this package's own namespace; the package does not claim their mathematical ownership. ArithmeticTensorPricesPartII owns the characteristic-zero route and the general metric theorem; the new characteristic-p extension cites them. SpectralPointsOfPlacedTensors owns the five-law criterion, not the unconditional joint-convexity hypothesis supplied here. No conflicting second owner or dropped cited identifier was found. The main ArithmeticTensorPrices scope, and the scopes in both named open revisions, were compared; they agree on the relevant local-price boundary.

Overlap check: read ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPrices (main, #5447 and #7134), GaussianModelsFromPlanarPricesPartII (#7258), BilinearComplexityAndBorderRank (main), and ComparisonSortingAndSelection (main). Owners: dual-test laws/characteristic-zero existence/tensor-free metric theorem — ArithmeticTensorPricesPartII; placed tensors/prices/five-law V₁ criterion/crossing criterion — SpectralPointsOfPlacedTensors; local/geometric price laws and the required converse addition — ArithmeticTensorPrices; underlying coordinate tensors/spectra — AsymptoticSpectra and pinned Tau Ceti. BilinearComplexityAndBorderRank shares those supplied tensors but owns border-rank results not planned here; ComparisonSortingAndSelection shares no construction; GaussianModelsFromPlanarPricesPartII owns the later Gaussian construction, not these planar-price results.

Downstream use: exact crossing obstruction from the summary and §3.3, 6 clauses: m ≥ 2 → §3.3; every D ≥ 1 → §3.1; eventual w and its negation → `HasExactResolutionMod`; bounded integral local tables → ArithmeticTensorPrices §5.1 and `HasExactResolutionMod`; count/load bounds → §3.1; coordinatewise congruence → `ZMod` cast in `HasExactResolutionMod`. The Lean signature states the whole negation. R01 concerns its construction, not missing clauses in its statement.

Downstream use: Euclidean spectral points for finite planar sets, summary and §§6.3–6.4(d), 6 clauses: arbitrary field → §6.4 with ArithmeticTensorPricesPartII §8.4(d) in characteristic zero; finite S with at least two sites → §6.4(d); actual spectral point → AsymptoticSpectra §3.1 and `TauCeti.asymptoticSpectrum`; binary wire → SpectralPointsOfPlacedTensors §1.2 and `label`; scale V₁(S) → §5.2 and supplier §8.1; all distinct endpoint pairs → §6.4(d). The algebraic-closure form is separately stated in §6.3 with a > 0.

Downstream use: price systems as geometric inputs, summary and §§1.5, 5.2, 5.4, 7 clauses: arbitrary K and pseudometric X → SpectralPointsOfPlacedTensors §5.1; normalised zero value → `PriceSystem`; replacement by −∞ → `toLocalPrice`; trivial absolute value → `AbsoluteValue.trivial`; local block law → §1.5; shared-bit V₁ on convex C → §5.2 through supplier §8.3; homogeneous planar minimal price → §§5.3–5.4. R02 concerns the owner of the local block law. The local and spectral downstream signatures were elaborated directly; the missing dual-test carrier is explicitly documented.

For example, the following downstream statement elaborated on a copy of the package file, using the actual carrier rather than an arbitrary spectral predicate:

```lean
example (K : Type*) [Field K] (S : Finset (EuclideanSpace ℝ (Fin 2)))
    (hS : 2 ≤ S.card) :
    ∃ F ∈ TauCeti.asymptoticSpectrum (TauCeti.CoordTensor.restrictLE :
      TauCeti.CoordTensor K S → _ → Prop), ∀ x y : S, x ≠ y →
      firstIntrinsicVolume S * Real.logb 2 (F (label {x, y} 2)) = dist x.val y.val :=
  exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist K S hS
```

The analogous local-price and exact-resolution statements also elaborated. The only extra explicit instance for the local-price statement was decidable equality on K, required by the native trivial absolute value and obtainable classically; it imposes no mathematical hypothesis. These interface probes use admitted headlines and are not proofs of them.

## Not verifiable

- External OAI26lib modules were read as source text, not rebuilt. Their imports and assembly declarations support the locators, but this review does not certify their complete axiom closure or all internal proofs.
- The actual GaussianModelsFromPlanarPrices consumer text was unavailable on main and among the accessible open heads. Its name is in the merge order; the board package index supplies no readable package head for it. Consequently the claimed conversion of that consumer's tensor valuations was not independently checked. This is not a supplier of the package and is not treated as an ownership finding.
- The arbitrary-convex-subset strengthening in §5.2 is stated and argued by SpectralPointsOfPlacedTensors §8.3, but its coverage by the formal-development scope exception was not established. OAI26 Theorem 5.3, printed p. 25, states the whole Euclidean-flat case. The supplier describes the convex-subset strengthening as original to its roadmap. This is a human scope decision, not a finding about the mathematical derivation.
- The package author's identity is not supplied in the reviewed metadata; no personal-authorship comparison beyond the named OpenAI source authors is asserted.

Automatic checks set aside as false positives: the four apparently unresolved `PriceSystem.*` names are declarations of this package, not claimed pinned-library declarations; the allegedly dropped field/decidable-equality binders of `pad` and `moveSites` are unnecessary for their coordinate-only bodies. The independently elaborated 27 signatures confirm both points.

Source independence: 20 selected mathematical/prose passages compared with the three cited works and the resolved supplier passages, including the sampled targets and five additional passages (ShortEntry convention, §1.1 route, §3.2 outline, §4.2 construction and the Lean exact-resolution definition); no copied expressive passage or reused table/figure was identified. Largest share: OAI26lib, 12 of 18 source-attributed locator blocks, counting repeated comparison/reference blocks once per source per paragraph. Its code modules have no conventional contents page: the inspected module structure and dependency order were compared; OAI26's printed contents, p. 6, were also compared. The roadmap's comparison → residue obstruction → planar existence → geometric consequences organisation is independent, with §§2.3 → 3.3 → 4.3 and §§5.1 → 5.2 → 5.4 forced by its dependencies.

Research link: OpenAI (2026), OAI26TCD Theorem 2.20, p. 15, uses finite planar spectral functionals in its tensor comparison for divisors over finite fields. OAI26lib FF/Existence.lean constructs the characteristic-p planar price, consumed by RankTests/Rectangles/Shear.lean `shear_hard`. This connects the roadmap to asymptotic tensor spectra and function-field arithmetic, as its README states.

Scope: POSSIBLY OUT OF SCOPE — Decision 1 covers the OpenAI formal tensor-geometry development and its planar/residue constructions, despite the unrefereed repository and 2026 preprints. The field is mathematics and the arithmetic research use is explicit. Coverage of the stronger arbitrary-convex-subset headline §5.2 remains unverified: OAI26 Theorem 5.3 treats a whole Euclidean flat; the supplier calls its extension original. No refereed source for that strengthening is supplied by the three cited works.

## Source issues

- **Misprint** in OAI26lib at D/SoupFast.lean, docstring of `PhaseB` (source-code module, no printed page): the source describes approximation modulo 2; it should describe approximation modulo the selected flavour's modulus; affects nothing.
- **Misprint** in OAI26lib at D/GrammarSpec.lean, docstring of `HasCompression` (source-code module, no printed page): the source describes errors up to even integers; it should describe multiples of the selected flavour's modulus; affects nothing.

## For the human reviewers

- Confirm scope coverage of §5.2's arbitrary-convex-subset strengthening. SpectralPointsOfPlacedTensors §8.3 describes an original extension; OAI26 Theorem 5.3, p. 25, requires a whole Euclidean flat. Decision 1 settles the other identified publication/fit concerns.
- The manifest attributes Apache-2.0 to OAI26lib and the preprints. No external formal declaration was identified as copied verbatim here, but the repository-wide licence assertion was not independently audited against its licence file.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "e50c9e34dc96cbf14b2b172d81faf34fcba5ec52", "job": "REV-PKG-PlanarPricesInPositiveCharacteristic", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-30"} -->
