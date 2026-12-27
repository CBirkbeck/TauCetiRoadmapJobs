<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47484#issuecomment-8111810235 -->
Review (codex) of 8335408

Verdict: needs_changes

**Source independence:** 31 passages compared with 3 sources, comprising 18 target blocks, five detailed proof routes and eight manuscript comparisons; no copied expressive passage or reused table found. OAI26lib has the largest share, 18 of 29 source-locator occurrences, counting each source occurrence in a target locator block or manuscript comparison once and excluding bibliography/convention mentions. The two manuscript contents and the formal files' module organisation were inspected: neither supplies a chapter sequence matching these four layers. The local-analysis order is forced by the cited parameter → sampling → Schwarz → coefficient dependencies; the remaining groups organise the constants, point interfaces and final environment theorem.

**Research link:** The README connects these local estimates and point interfaces to OpenAI's 2026 rank, completed-L-function zero and Tate–Shafarevich programmes. OAI26BSD §3.2 and OAI26TSF §2.2 provide the manuscript comparisons; OAI26lib supplies the precise theta-model versions. This review verifies these inputs and comparisons, not those programmes' global conclusions.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; the checked native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the two OpenAI 2026 manuscripts are the identified sources, not refereed venues.

1. **F01** (P2) In characteristic two, a nonzero point of order two need not have zero y-coordinate or disc radius one.

   The parenthesis defining t in §1.1a, line 80 of `packages/EllipticCurveEnvironmentsPartIII/design/README.md`, misdescribes the very points admitted by the section's arbitrary-characteristic, possibly singular curve. Take K = 𝔽₂((u)), with |u| = 1/2, a = b = 0 and P = (u⁻², u⁻³) on y² = x³. Both sides of the equation are u⁻⁶. The x derivative is u⁻⁴ ≠ 0, so P is a nonsingular point of this singular curve; negation fixes P, hence P has order two. Nevertheless y(P) ≠ 0, ρ(P) = 1/2 and t(P) = u. These are the native point and negation conventions: `Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Basic.lean`, lines 211–220 (`Nonsingular`, `nonsingular_iff'`), `Affine/Formula.lean`, line 120 (`negY`), and `Affine/Point.lean`, line 637 (`neg_some`), at the pin.

   Replace the parenthesis with: “At a nonzero point with y(P) = 0, the bounds on a and b force |x(P)| ≤ 1 and ρ(P) = 1; thus (a)–(c) do not use division by zero away from the identity.” Indeed, |x| > 1 would make |x³| strictly larger than |ax + b| in x³ + ax + b = 0. Add the characteristic-two point above as a negative control. Keep characteristic two and singular curves in the theorem: at this example |2| = 0, and clause (f)'s torsion inequality is the true inequality 0 ≤ 1/16.

2. **F02** (P2) The quotient identity for the parameter requires nonzero y-coordinates.

   The “Hence” sentence in the key-identity route of §1.1a, line 84 of `packages/EllipticCurveEnvironmentsPartIII/design/README.md`, divides by yvY although its stated assumptions only exclude the identity among P, Q and P + Q. Over ℚ₅ take y² = x³ + 3x, P = (0, 0) and Q = (1, 2). The discriminant is −1728 ≠ 0, both coefficients have norm at most one, m = 2, τ = 0 and P + Q = (3, −6). All three points are nonzero. The polynomial identity has values 0 = 0, but the asserted quotient identity has left side 0 + 1/2 − (−1/2) = 1 and right side 0/0 = 0 under the stated total-division convention.

   Qualify that sentence by yvY ≠ 0, or place the division inside step (b), after proving that the three nonzero points have radius below one and therefore nonzero y-coordinates. The polynomial identity stays unconditional. This is also how OAI26lib EC/Parameter.lean handles the step: `param_bound`, extraction lines 29–39, obtains all three nonvanishing facts before clearing denominators. The repair retains the original nonzero-denominator computation on y² = x³ + 17, where the parameter defect is −17/36, and leaves the counterexample above covered only by the polynomial identity. The erroneous implication was already in §1 of the filed text, board issue 42589; carrying it does not excuse it, and this finding does not allege an error in the formal source.

**Summary.** Changes are needed for two false sentences in the local-parameter discussion: the description of two-torsion in characteristic two, and a quotient identity asserted without nonzero denominators. Both admit local repairs that preserve the theorem statements and their generality. There is one small correction and no format notes; the dependency checks pass, and all sampled source files were ultimately accessible.

## C01 — The norm-density example takes roots of powers, not roots of unity.

The Check in §1.3, line 149 of `packages/EllipticCurveEnvironmentsPartIII/design/README.md`, calls its argument “by roots of unity”, but takes n-th roots of cᵐ with |c| > 1. Roots of unity all have absolute value one and cannot give the claimed dense set. The construction written after the label is correct: its norms are |c|^(m/n). Replace the label with “by rational powers of an element of norm greater than one”; no change to the argument is needed. OAI26lib EC/DiskMax.lean, `World.exists_between` and `Model.exists_between`, supports the density statements.

## Questions for the author

The available `packages/EllipticCurveEnvironmentsPartII/target.md` specifies the intended sections, including §2.7a, but no design README for that supplier was available. Which design or subsequent head should be used to resolve its nine supplier sections before the next acceptance review? This is a limitation of this review, not a claim that the supplier or its intended mathematics exists nowhere.

## Verified sound

The design has four layers, 18 numbered sections and 21 plan targets, counting the three separately indexed generalisation clauses. The plan contains 42 tests and no declared supplier additions. The README and plan retain the characteristic, place, rank and unit hypotheses of their filed statements, with the four expressly identified generalisations added alongside them. No computational algorithm, copied source passage, sorry'd data or `set_option` was found in the reviewed design. This review changes neither the design nor its sources manifest.

The seeded sample comprises 15 sections: 1.1a, 1.2, 1.3, 1.4, 2.5, 2.7, 2.9, 3.10, 3.11, 3.12, 3.13, 3.14, 4.15, 4.16 and 4.17. I also read the source statements for 1.1, 2.6 and 2.8. The source checks below are against commit 25d68c071b4859f800ddbe07a3d51f37830104d2, not a moving branch. The line numbers in this table refer to the named file's OAI26lib extraction; the declarations, rather than extraction pages, are the public locators.

| Section | Source opened and principal locators | Hypotheses and outcome |
| --- | --- | --- |
| 1.1, 1.1a | EC/Parameter.lean: `param_key`, `param_bound` (17–46), `v_param`, `param_add`, `rho_exact`, `rho_exact_deep`, `rho_tors` | Source proves the theta-model version at nonarchimedean places. The general K version is identified as argued here; its polynomial and valuation route was read, with R01–R02 on its prose. The source supplies the nonvanishing guard missing from the quotient sentence. |
| 1.2 | EC/Sampling.lean: `avoidance` (24), `sample_bound` (38), `grid_max` (90), `packing` (107), `vanish_bound` (130), `Flat`, `Fills`, `fills` (165–194) | Strict sample cardinality, L ≥ 1, separation and the place/slack assumptions agree. The negative-degree case uses d⁺, and the filling assertion requires d ≥ 2. |
| 1.3 | EC/DiskMax.lean: `World.exists_between` (23), `Model.exists_between` (42), `rim` (56), `rim_neBot` (68), `schwarz` (137), `ell_lipschitz` (165) | Density is not restricted to standard places; Schwarz is. The proper rim requires 0 < r ≤ 1. The README correctly distinguishes these scopes. |
| 1.4 | EC/Coefficient.lean: `World.cauchy` (32–36), `coeff_bound` (174–176), `mon_bound` (187–188) | Injective exponents, an entire circle of test values, and the factors s^(4d+2) and s^(2d) agree. |
| 2.5 | EC/Relief.lean: definitions (19–30), allowance laws (61–71) | Relief is zero or one; monotonicity and the loss estimate use the indicated nonnegative level. Two-way clearness excludes zero. |
| 2.6 | EC/Coin.lean: `d_exp`, `full_exp`, `coin_pow`, grid and clearness bounds | The job assumptions include k ≥ 100. The powers 4, 6, 5 and 11 in the slope, zeta, x and y bounds agree with the source. |
| 2.7 | EC/Height.lean (19–63); EC/SmallSeed.lean: `small_seed` (19), `zsmul_ne_of_height` (28), `infinite_of_seeds` (33) | The positive-rank base and n ≥ 1 level hypothesis are retained; the construction uses the vector 2C·e₁, giving C² ≤ h ≤ 9C². |
| 2.8 | EC/CoeffField.lean: `mon_ratio`, `X_mem`, `Y_mem`, `mon_mem`, `coeff_mem` | The field claim uses all points of the full level, not merely the finite torsion grid. The ratio exponent is d. |
| 2.9 | EC/Fix.lean: `Stable.arithmetic` (64–65), `kill` (104–107), `radicals` (117–122) | Stability is required for the Galois conclusion. Natural-valued indices and cardinalities take value zero when infinite; radical ratios force xᵢ ≠ 0. |
| 3.10 | EC/Standard.lean: `standard` (19), `standard.nonsingular` (32), `standard.curve` (74), `Curve.finite` (118) | The equation/nonsingularity identification is restricted to smooth pairs. The finite point type includes the identity and excludes singular affine solutions. |
| 3.11 | HW/Variable.lean: `VC.equation` (31), the ellipticity context (103), `VC.equiv` (151) | Direction is (c·E)(F) → E(F). The filed elliptic form is retained, while the cited pinned implementation has the stronger generality. |
| 3.12 | Reef/Pt.lean: `Pt.gradient` (105), `Pt.dy_eq_zero_iff` (112), `Pt.Chord` (118–123), `Chord.derivative` (221–222), finiteness (229) | Nonzero-point hypotheses matter for the coordinate criterion. Both chord equations, the tangent case and the derivative identity agree. |
| 3.13 | Reef/Transport.lean: `Pt.map` (25), injectivity (28), `exists_map` (57), `change` (85), coordinate formulas (96, 103), `spread` (135), `act` (147), naturality (178) | Field maps are injective; image recognition requires coordinates in the image. Rational changes commute with the characteristic-zero field action. |
| 3.14 | HW/Reduction.lean: `VC.good_of_iso` (23–25), `VC.iso_lift` (42–44), `VC.reduction_card` (85–90), `VC.point_card_congr` (111–115), `VC.point_card_bound` (117–141) | The source's unit hypotheses on 2 and 3 occur in (b)–(c), not (a), (d) or (e). The stronger clause (f) is separately supported by the pin. The finite-field bound covers singular curves through their nonsingular point group. |
| 4.15 | RankCircuits/Arithmetic.lean: `HW.pointRank` (24), `HW.localFactor` (30), `HW.Euler` (36), `HW.IsLFunction` (40), `HW.IsCompletion` (46–51), `HW.Radial` (63–69) | These are definitions and supplier comparisons, not an assertion that Part III proves the global rank, zero or completion statements. |
| 4.16 | HW/Local.lean: `HW.den_ne` (55–56), `HW.localFactor_reg` (90–91), `HW.Nice` (99–101) | The source's elementary half-plane is Re s ≥ 1 and does not require an elliptic curve. Clause (c), Re s > 1/2, is an explicit added result using pinned Frobenius factorisation. |
| 4.17 | HW/Model.lean: `HW.exists_short` (32–34), `HW.eventually_lp` (66–69), `HW.exists_env` (87–91) | The environment theorem has the existence hypothesis and r ≤ pointRank. Its zero-rank disjunction, almost-all-primes quantifier and integral trace conclusion agree. |

The manuscript comparisons were checked at their own printed locators: OAI26BSD §3.2, p. 24; Theorem 3.7, pp. 25–26; §3.2.2, pp. 26–27; §3.2.4, p. 28; OAI26TSF Definition 2.7, p. 20, §2.2 including the Minkowski discussion on p. 21, and Definition 2.9, p. 22. The design's p. 20 reference identifies the start of §2.2, not a claim that the whole subsection is on that page. The local metrics, finite-place evaluation constants, torsion discussion and signed height comparison agree with the comparisons made in the README.

The following table records independently computed adversarial witnesses. Absolute values in its entries are written as norms to avoid ambiguity with table separators. “Retain” means that this instance supports the statement with its stated hypotheses, not that a finite computation proves the general theorem.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), conventions | Q = (3,5) on y² = x³ − 2, P = 2Q | P = (129/100, −383/1000); at 2, ρ(P) = norm(t(P)) = 1/2; at 5 both equal 1/5 | Agrees at both primes | Retain |
| 1.1(b), key sign | P = (−2,3), Q = (−1,4), a = 0, b = 17 | m = 1, τ = 5, sum = (4,−9); polynomial sides −51 and −51; parameter defect and quotient both −17/36 | Sign agrees | Retain |
| 1.1(c), zero multiplier | n = 0 | norm(0·t(P) − t(0)) = 0 ≤ ρ(P)⁵ | Total-function value is harmless | Retain |
| 1.1(d), exact scaling | Double P = 2(3,5) again | x(2P) = 2340922881/58675600; v₂(x) = −4 and v₅(x) = −2; radii 1/4 = (1/2)(1/2), 1/5 = 1(1/5) | Both normalisations agree | Retain |
| 1.1(e) | (0,0) on y² = x³ − x over ℚ₅, n = 2 | ρ = 1, norm(2) = 1, 2P = O | Prime-to-p two-torsion is on the boundary | Retain |
| 1.1(f) | P above over 2 and 5 | ρ⁴ = 1/16 < 1/2; 1/625 < 1/5; the computed doubling radii are 1/4 and 1/5 | Deep-disc scaling agrees | Retain |
| 1.1(g) | Torus point [(1/2,0)], n = 2 | nρ = 2·(1/2) = 1 | Constant one attained | Retain |
| 1.1a, characteristic two | R01 point on y² = x³ | y² = x³ = u⁻⁶; ∂x = u⁻⁴ ≠ 0; 2P = O, y = u⁻³ ≠ 0, ρ = 1/2 rather than 1 | Parenthesis false | R01 |
| 1.1a, divided identity | R02 points on y² = x³ + 3x | Polynomial 0 = 0; divided identity 1 ≠ 0 | Missing denominator condition | R02 |
| 1.1a, coefficient hypothesis | Over ℚ₅, b = 5⁻⁶, x = 1/5, y² = 5⁻⁶(1 + 5³) | norm(y) = 125; norm(t) = 1/25; ρ = 1/√5 | Dropping integrality fails | Retain |
| 1.1a(f), characteristic p | char K = p | norm(p) = 0; radius premise ρ⁴ < 0 is false; torsion conclusion is 0 ≤ ρ⁴ | Characteristic-p clause is correctly weak | Retain |
| 1.2(a) | Empty obstacle set and singleton sample; then coincident singleton obstacle/sample | First case has 0 < 1 and no obstacle inequalities; second has δ(0)s²L = 0 < 1 | Strict cardinality prevents the second case | Retain |
| 1.2(b)–(c) | d = 0, z = 0, f = 1, R = L = s = 1, n = 1 | d⁺ = 0, B = 1, W = 1, value = 1; grid cardinality = 1 > 0 | Degree-zero bound attained | Retain |
| 1.2, negative degree and packing | d = −1, f = 0, R = 0; n = 0, k = 1 | B = 0, value = 0; n < k² reads 0 < 1 and distinct-grid-point conditions are empty | Degenerate cases coherent | Retain |
| 1.2(e) | Empty finite family; product of two normalised flat factors | Equality requirements on empty family are empty; factor bounds 1·1 = 1, degrees 1 + 1 = 2 | Product convention agrees | Retain |
| 1.3, density and rim | norm(c) = 2; m = 1, n = 2; r > 1 | New norm √2 ≠ 1; for 1 < a < r the annulus is empty since ρ ≤ 1, hence rim = ⊥ | Label needs correction; upper bound r ≤ 1 matters | C01 |
| 1.3(b)–(c) | f = σ, r = 1/2, ρ(P) = 1/4; constant elliptic g | norm(f)/W = 1/4 = (1/2)(1/4)/(1/2); constant difference 0 ≤ Bρ(P−Q)/r | Schwarz constant attained; Lipschitz boundary consistent | Retain |
| 1.4(a) | f = 1 + X, norm(x) = 1; x = 0; repeated exponents with coefficients 1,−1 | Circle maximum 2 ≥ 1; at zero constant contribution 1 and positive-degree terms 0; repeated-exponent sum 0 but coefficient norm 1 | Circle and injectivity assumptions matter | Retain |
| 1.4(b) | d = 0, I₀ = {0} | m₀ = W = 1; coefficient bound is norm(c₀) ≤ s²A from norm(c₀) ≤ A, and monomial bound 1 ≤ 1 | Constants coherent | Retain |
| 2.5 | Bad prime 2 at level log 2; good prime 11; x = 0 | A₂ = 2 = norm₂(1/2); A₁₁ = 1 < norm₁₁(1/11) = 11; zero norm 0 ≤ A but zero is not two-way clear | Relief and nonzero condition discriminate | Retain |
| 2.6 | ℓ = 11, k = 100; k = 99 negative control | log d ≈ 239.7895 ≤ 10000; log N ≈ 7676.7306 ≤ 1000000; 100·100³ = 100⁴; 100·99³ − 99⁴ = 970299 > 0 | k ≥ 100 is used | Retain |
| 2.6 grid constants | Write coin = c ≥ 1 and δ ≥ c⁻² | Slope bound c²c² = c⁴; zeta c·c⁴·c = c⁶; x bound c·c⁴ = c⁵; y bound c⁵c⁶ = c¹¹ | Exponents agree with route | Retain |
| 2.7 | ν(P) = C e₁; centre 2C e₁ with approximation error ≤ C | h(P) = C², h(2P) = 4C²; centre gives C ≤ norm(ν(P)) ≤ 3C and C² ≤ h ≤ 9C² | Positivity uses r ≥ 1 and C > 0 | Retain |
| 2.8 | d = 5, weights 0,2,3,4,5 | Pairs (a,b) = (0,0),(1,0),(0,1),(2,0),(1,1); (5−i)+2a+3b = 5 in all five cases | Transport exponent is d | Retain |
| 2.9(a)–(c) | S = ℚ; ℚ(i); ℚ(∛2) | First two have degrees and fixing indices 1,2, both stable/Galois; last has degree/index 3 but is not stable or Galois | Stability cannot be removed | Retain |
| 2.9(d) | Identity map S₃ → S₃, kernel {1}; infinite-index convention | Relative index 6 divides card S₃ = 6; in the infinite case the right side of divisibility is 0 | Nonabelian kernel argument and zero convention agree | Retain |
| 2.9(e) | H = Aut(ℂ), n = 2, x = √2; empty I; x = 0 negative control | Fixing index 2 divides 1·2; empty case 2⁰ = 1; at g = 1, (0/0)² = 0 ≠ 1 | Radical hypothesis excludes junk zero | Retain |
| 3.10 | y² = x³ + 1 over 𝔽₅ and 𝔽₃ | Δ = −432; over 5 total and nonsingular counts both 6; over 3 total count 4, nonsingular count 3 | Smoothness and point carrier matter | Retain |
| 3.11 | Scale u = 2 on y² = x³ − 16x + 16 | New coefficients −1,1/4; (0,1/2) maps to (0,4), with 16 = 16; wrong inverse maps to (0,1/16), with 1/256 ≠ 16 | Direction agrees | Retain |
| 3.12 | Chord through (−2,3),(−1,4) on y² = x³ + 17 | First equation −1 = −1; second 7 = 7; derivative identity (−1)(−6) = 12 − 6 = 6 | Signs agree | Retain |
| 3.12 tangent and inverse | P = (0,0) on y² = x³ − x in characteristic zero | ∂y = 0, ∂x = −1; tangent would require 0 = −1; P + P = O | A finite chord slope is correctly excluded | Retain |
| 3.13 | ℚ → ℂ on y² = x³ + 1; conjugation | (2,3) has 9 = 9 and transports to itself; (−∛2,i) has −1 = −2 + 1, conjugates to (−∛2,−i), and is outside the rational image | Image and action conventions agree | Retain |
| 3.14(a)–(c),(f) | Unit discriminant; u = π⁻¹; y² = x³ + p for p ≥ 5 | Minimal unit discriminants have valuation 0; scaling multiplies Δ by π¹²; v(−432p²) = 2 becomes 14 | Minimality direction agrees; comparison theorem needs no 2,3 units | Retain |
| 3.14(e) | All coefficient tuples over 𝔽₂, 𝔽₃ and 𝔽₅; singular cusp | Maximum nonsingular projective counts 5,7,10 versus 2q+1 = 5,7,11; cusp y²=x³ over 𝔽₅ has 5, not the all-solution count 6 | Bound includes singular curves and is attained at q = 2,3 | Retain |
| 4.15–4.16(b) | y² = x³ + 1 at p = 5,7, s = 1 | Counts 6,12; traces 0,−4; denominators 6/5,12/7; factors 5/6,7/12. Omitting p gives 26/25 at 5 | Local-factor convention agrees | Retain |
| 4.16(a),(c) | Good factor at 5 on the boundary Re s = 1/2 | For s = 1/2 + iπ/(2 log 5), 5·5^(−2s) = −1 and denominator = 0; at s = 1 denominator = 6/5 | Strict half-plane cannot be closed | Retain |
| 4.17(b),(d) | W:y²=x³+1, Δ = −2⁴3³ | At 3, nonsingular count 3 and tr = 1, but additive local polynomial 1 differs from 1−X+3X²; at 5 polynomial = 1+5X² | Exceptional set is necessary; all p not dividing Δ are covered | Retain |
| 4.17(c) | r = 0; r = 1 | First disjunct is 0 = 0 regardless of rₑ; for r = 1 the second requires rₑ = 1 and untwistedness. At p = 5 above, 2√5 cos(π/2) = 0 ∈ ℤ | Zero-rank and trace clauses retained | Retain |

Pinned-library inspection used Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. In addition to the point definitions used in R01, the following declarations were opened to resolve the important ownership and generality questions:

| Pinned file | Declaration / lines | What it supplies |
| --- | --- | --- |
| `Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean` | `WeierstrassCurve.localPolynomial`, 43 | Minimal-model local polynomial, with good, split multiplicative, nonsplit multiplicative and remaining cases; its definition does not require ellipticity. |
| `TauCeti/NumberTheory/Padics/Complex/Basic.lean` | `PadicComplex.denselyNormedField`, 231 | Density of positive norms in ℂ_p for §1.3. |
| `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean` | `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, 175 | Fixed field over a perfect subfield; ℚ and subfields of ℂ meet this hypothesis. |
| `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/VariableChange.lean` | `addEquivVariableChange`, 208; `pointEquivVariableChange`, 257; `map_pointEquivVariableChange`, 301 | Actual group isomorphisms and naturality, on native point carriers. No ellipticity needed. |
| `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Basic.lean` | `isMinimal_of_exp_neg_twelve_lt_valuation_Δ`, 183; `exists_smul_eq_minimal`, 240; `VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`, 463; `exists_smul_reduction_eq_of_isMinimal_smul`, 479 | Minimality, the chosen minimal equation, integral changes and reduction comparison. The latter theorems retain their ellipticity/minimality hypotheses and do not invert 2 or 3. |
| `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean` | `WeierstrassCurve.exists_minimalPairModel`, 341 | Integral short models for elliptic curves over ℚ; invert the supplied change for the direction of §4.17(a). |
| `TauCeti/AlgebraicGeometry/EllipticCurve/LocalPolynomial.lean` | `localPolynomial_eq_of_hasGoodReduction`, 194; `localPolynomial_eq_of_not_hasGoodReduction`, 205 | Good and bad local-polynomial formulas with the finite residue-field assumptions. |
| `TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.lean` | `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul`, 75–145 | Real angle and the two conjugate factors at good reduction; their reciprocal roots have norm √p. |

The object search distinguished the present targets from existing owners. Raw point transport, changes of variables and minimal-model comparison are already library material and are explicitly carried as citations, as the filed text requires. EllipticCurves owns formal groups, reduction and the Hasse bound; those do not replace the precise arbitrary-absolute-value parameter estimate or the elementary bound for singular Weierstrass curves. The global Euler products of RankAndOrderOfVanishing §2.1 and EllipticCurvePeriodsAndModularParametrizations §3.2 require ellipticity and are different from the all-Weierstrass single-factor assertion here. Their local nonvanishing argument is correctly acknowledged. No second copy of a roadmap on main was found.

Overlap check: read EllipticCurveEnvironments, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, ExplicitConsequencesOfAbc, EllipticLegendreCharacterInterfaces, GenusOneCurvesAndJacobians and EllipticCurves; theta-model/environment carriers belong to EllipticCurveEnvironments, global rank/L-function notions to RankAndOrderOfVanishing, completion/RH notions to ZerosOfEllipticLFunctions, Legendre-specific arithmetic to EllipticLegendreCharacterInterfaces, genus-one models/Jacobians to GenusOneCurvesAndJacobians, formal groups/reduction/Hasse to EllipticCurves, and valuation/Szpiro/Tamagawa estimates to ExplicitConsequencesOfAbc. Part III imports the shared objects; its local estimates are not claimed by those nearby scopes.

Supplier resolution covered EllipticCurveEnvironments at pull request 9292, head 597216f; RankAndOrderOfVanishing at pull request 7620, head 12317da; and ZerosOfEllipticLFunctions at pull request 7622, head a88d793. The base's §§1.1, 1.3, 2.5–2.7, 3.8–3.10 and 4.11–4.14 provide the grids, theta sections, chord identities, places, bases, jobs, matching and existence hypothesis actually used. In particular §4.11(b) defines tr using nonsingular points: its value at 3 in the example is 1, whereas the all-solution Frobenius trace is 0. RankAndOrderOfVanishing §§2.1–2.2, 5.1–5.3 and ZerosOfEllipticLFunctions §§1.3, 2.1–2.2 supply the definitions cited by §4.15; Part III does not import a conditional theorem as an unconditional proof.

LocalDifferentsThroughEmbeddings was resolved in the submitted design at head 8c82c94: `packages/LocalDifferentsThroughEmbeddings/design/README.md`, §§1.1(d)–(e), 1.2(b)–(c), 4.10, lines 58–113 and 430–442. They provide fixed fields, the fixing-subgroup index and the world absolute-value/loss laws. This supplier uses the base environment roadmap, not Part III. Part II's target specification supplies the intended subject and numbering, but its design-level contract was not available, as recorded below.

The overlap concerning DeligneWeightsAndPurity §0.20(vii) is real: that section is in the GlobalAndLocalRegisters revision, pull request 9167, rather than main. The design explicitly attributes the addition to GlobalAndLocalRegisters in §2.9's route and its supplier contract. The actual characteristic-zero input is the pinned fixed-field theorem above, so this proof does not wait on that revision. No dropped cited id or conflicting second head requiring a repair was found in the supplied overlap evidence after checking the indicated text.

The comparison-only citations were also opened: RestrictedPowerSeries §§1.2, 2.4 (rescaling and the root-of-unity maximum principle); HeightsRationalPointsAndObstructions §§1.16, 1.18 (formal logarithms and torsion specialisation); HyperellipticCurves §3.3 (genus-one minimal models); EllipticCurveModularity Layer R29.4; and EllipticCurvePeriodsAndModularParametrizations §3.2. These are comparisons, not substitute proofs of the new targets.

The requested dependency command returned:

```text
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

The requested section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against 888ab322be77 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no UPWARD or CYCLE output. I read the Needs and Dependencies paragraphs as well as those outputs; the success of the tools is not treated as verification of the unavailable Part II design.

The four Summary headlines are the local-parameter estimates, sampling, polynomial coefficient bounds, and the conditional existence of environments for all elliptic curves over ℚ. This is a design review: no `Suggested.lean` is supplied, so import checks, one-tactic padding probes and `#check @name` probes do not apply to an existing file. At package stage the general local-parameter statement can use the native point carrier with simple coordinate/radius definitions; the polynomial coefficient assertion can use native fields and absolute values. Sampling and the environment assertion need the suppliers' theta-section and environment carriers; they must not be replaced by free predicates. The plan's proposed names are not presented as existing Lean declarations.

Downstream use: general local-parameter theorem, 5 clauses: field/absolute value and native points → Mathlib `AbsoluteValue`, `IsNonarchimedean`, `WeierstrassCurve.Affine.Point`; coefficient bounds and radius → §1.1a and intended Part II §2.7a; polynomial chord identity → §1.1a and EllipticCurveEnvironments §3.9; defect and scaling → §1.1a(a)–(e); torsion lower bound → §1.1a(f). R01–R02 concern explanatory steps; the Part II design contract remains unverified.

Downstream use: sampling and coefficient control, 6 clauses: sections and their degree/label → EllipticCurveEnvironments §2.5; metric/places → EllipticCurveEnvironments §4.11; disc, weight and factorisation → intended Part II §§2.7, 4.14–4.15; finite separated samples and explicit bound → §1.2(a)–(b); polynomial coefficients at a place → §1.4(a); Weierstrass coefficient bound → §1.4(b) with intended Part II §1.6. The numerical factors agree with the source; the named Part II design interface remains unverified.

Downstream use: environments for every elliptic curve over ℚ, 7 clauses: elliptic curve and cardinal point rank → §4.15(a) and native carriers; integral admissible short model → §4.17(a) and `exists_minimalPairModel`; transport of independent points → §3.11 and `Module.le_rank_iff`; existence hypothesis for each Hamel projection → EllipticCurveEnvironments §4.14(d); rank-zero/untwisted alternative and matching → EllipticCurveEnvironments §4.14(b), §4.17(c); almost-all-primes local polynomial → §4.17(b), strengthened by (d); niceness and integral angle trace → §§4.16(b), 4.17(c) and EllipticCurveEnvironments §4.14(a)–(b). The existence hypothesis is expressly retained.

Filed text: 18 sections compared; departures: none.

The comparison is with §§1–18 of the filed text, board issue 42589. Sections 1–17 retain their clauses in §§1.1–4.17, and §18 is the Relation to the manuscripts section. Sections 10–11, 13–14 and the definitions of §15 are carried with their existing owners and pinned declarations, rather than assigned a second owner. The broader clauses are added beside the filed forms, not substituted for them. The GlobalAndLocalRegisters citation follows the same addition from its former §0.5 description to DeligneWeightsAndPurity §0.20(vii). The forbidden LinearFormsInLogarithms supplier name is omitted in accordance with the brief's explicit never-cite rule; the Cauchy comparison itself is retained through Mathlib. No T1 theorem has been recast as conjectural, and §17(c) remains conditional exactly as filed. The false quotient implication inherited from filed §1 is the subject of R02.

## Beyond the filed text

The additions are §1.1a (arbitrary nonarchimedean valued fields), §3.14(f) (reduction comparison without inverting 2 and 3), §4.16(c) (the open half-plane Re s > 1/2 and Frobenius-angle factorisation), §4.17(d) (every prime not dividing the integral discriminant), and the additional Checks and explicit native-library comparisons. Their original filed counterparts remain. The general parameter route was examined directly; the three other additions use the pinned comparison, good-prime and local-polynomial results named above.

Source independence: 31 passages compared with 3 sources, comprising 18 target blocks, five detailed proof routes and eight manuscript comparisons; no copied expressive passage or reused table found. OAI26lib has the largest share, 18 of 29 source-locator occurrences, counting each source occurrence in a target locator block or manuscript comparison once and excluding bibliography/convention mentions. The two manuscript contents and the formal files' module organisation were inspected: neither supplies a chapter sequence matching these four layers. The local-analysis order is forced by the cited parameter → sampling → Schwarz → coefficient dependencies; the remaining groups organise the constants, point interfaces and final environment theorem.

Research link: The README connects these local estimates and point interfaces to OpenAI's 2026 rank, completed-L-function zero and Tate–Shafarevich programmes. OAI26BSD §3.2 and OAI26TSF §2.2 provide the manuscript comparisons; OAI26lib supplies the precise theta-model versions. This review verifies these inputs and comparisons, not those programmes' global conclusions.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; the checked native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the two OpenAI 2026 manuscripts are the identified sources, not refereed venues.

## Not verifiable

- EllipticCurveEnvironmentsPartII has a filed text and target specification, including the proposed §2.7a, but no design README was available in its package or the listed open roadmap heads. Thus the final supplier wording and dependencies of §§1.1, 1.3, 1.6, 2.7, 2.7a, 2.8, 3.11, 4.14 and 4.15 could not be verified against a design. Their intended statements were compared with the available target specification. This report does not certify that missing design contract.
- Lean elaboration: not available (this lane does not elaborate). No Lean command was run. The source declarations and relevant contexts were read, but the external formal development was not rebuilt and no kernel-verification claim is made here.
- No source text remains missing. HW/Reduction.lean initially failed with HTTP 503, then fetched successfully through the sources service and was read. The obsolete missing-source request was cleared after its requested text had also been recovered.
- The identity of the pull-request author was not supplied in the review brief, so an author-name comparison for the personal-mathematics test could not be made. The cited works identify OpenAI as their author; decision 1 applies to that development independently of this missing attribution.
- Automatic checks set aside as false positives: none. The dependency commands' success does not resolve the Part II limitation above.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8335408c2b4eaba907d28d1614b1c89c605c15a9", "job": "REV-DESIGN-EllipticCurveEnvironmentsPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
