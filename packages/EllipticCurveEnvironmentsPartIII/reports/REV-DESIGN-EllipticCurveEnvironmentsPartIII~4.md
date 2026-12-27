<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47484#issuecomment-8116503209 -->
Review (codex) of b2de5b1

Verdict: accepted

**Source independence:** 28 passages compared with 3 sources; no copied passage found. Largest share OAI26lib, 18 of 29 locator lines; contents compared using its module headings and import structure: independent mathematical grouping and dependency-forced order.

**Research link:** The local estimates and interfaces serve the rank, zero and Tate–Shafarevich results attributed to OpenAI (2026), through the environment and torsor-point roadmaps. This rests on the README and OAI26BSD §3.2/Theorem 3.7 and OAI26TSF §2.2/Definition 2.9, read alongside their formal library.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the OpenAI 2026 manuscripts are the identified sources, not refereed venues.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The round-3 finding is repaired: all three supplier contracts now require n ≥ 1. The changed passages, the fifteen sampled sections, the four headlines, and their suppliers support acceptance of this design. There are no new findings, small corrections or format notes; Lean elaboration is unavailable in this design lane.

## Previous remarks

The passages below are in `packages/EllipticCurveEnvironmentsPartIII/design/README.md`. I checked the repairs before reviewing the remaining text.

| Previous remark | Repaired passage or resolution | Assessment |
| --- | --- | --- |
| F01, roots of unity | From Mathlib: “ℂ has exactly n n-th roots of unity for n ≥ 1” | Repaired. `Complex.card_rootsOfUnity` requires `NeZero n`; its declaration is at Mathlib/RingTheory/RootsOfUnity/Complex.lean:132. |
| F01, grids | From EllipticCurveEnvironments: “the grids G_n (n ∈ ℕ), and, for n ≥ 1, #G_n = n² and n·\|P\| ≥ 1 for nonzero P ∈ G_n” | Repaired. The supplier's §1.1(b) has this guard. |
| F01, integer absolute values | From LocalDifferentsThroughEmbeddings: “1/n ≤ \|n\|_w ≤ n for n ≥ 1” | Repaired. Its §4.10(a) supplies the bound for nonzero integers, with ordinary absolute values on the endpoints. |
| C01, DeligneWeightsAndPurity §0.20 | The repair records the defining revision for the worker's merge-order paragraph. | Applied differently, adequately. Clause (vii) exists in the GlobalAndLocalRegisters pull request 9167, at TauCetiRoadmap/DeligneWeightsAndPurity/README.md:429. The mathematical prerequisite is independently supplied by the pinned Tau Ceti declaration. The publication must retain that revision attribution. |
| N01, minimality Check | 3.14: “which is not minimal, the original equation having smaller v(Δ)” | Repaired. This identifies the competing integral equation, without claiming that every valuation ≥ 12 is nonminimal. |
| N02, manuscript comparison | Item 2: “bounds below, at the archimedean place, the distance to the origin of a nonzero n-torsion point by a fixed multiple of 1/n” | Repaired. Compared with OAI26BSD §3.2.2, printed p. 26. For order m dividing n, c/m ≥ c/n. |
| N03, process wording | 3.14: “clauses (b) and (c) keep that hypothesis”; 4.16: “Clause (a) keeps its elementary route through 3.14(e).” | Repaired. Both descriptions fit the statements and routes. |
| N04, board-only supplier sections | The Needs lines name the suppliers and explicitly refer to the layer Dependencies, where the section ids occur. | The earlier “not actionable” disposition remains settled. Both accepted board designs were read; their cited sections exist and supply the required statements. This is not an unowned mathematical prerequisite. |

The repaired pattern was checked throughout: 1.1(g) explicitly has n ≥ 1; 1.2(c) has norm(n) = 1, excluding zero; the full level N in 2.6 is positive; and 2.9(e) has n ≥ 1. The earlier repairs also persist: the Summary uses norm(p) over a general valued field, and the coordinate identities in the Part II contracts require P ≠ 0. No surviving instance of either dropped guard was found.

## Verified sound

I read the four layers and eighteen numbered sections, their routes and Checks, the conventions, manuscript comparisons, ownership and supplier contracts, all twenty-one plan targets, the six plan suppliers, seven consumers and empty `gaps` list. The source manifest has the three cited works. There are no maintainer notes to adjudicate. The design files and manifest are unchanged by this review.

The source review covered all fifteen seeded sections, as well as 1.3, 1.4 and 3.12. OAI26lib was read at commit 25d68c0, including the eighteen cited component files. In the table, EC, HW and Reef abbreviate the paths defined in the README; line numbers identify the source extraction, not a published page. The formal source uses declaration locators, not theorem or page numbers.

| Section | Source opened at its locator | Hypotheses and conclusion verified |
| --- | --- | --- |
| 1.1 | OAI26lib EC/Parameter.lean, param, v_param, param_add, param_nsmul, rho_exact, rho_unit, rho_grid_unit, rho_grid, rho_exact_deep, rho_tors; lines 17–139 | Nonarchimedean place in the parameter estimates; strict fourth-power inequality; nonzero torsion; n > 0 in the all-place grid bound. |
| 1.1a | Same file, param_key and param_bound, lines 17–58; README's algebraic route | The quotient needs nonzero y, v, Y. The algebra and ultrametric estimates use only small coefficients, the field laws, and the cited Part II disc identities. No smoothness of the entire curve or good-reduction assumption enters. |
| 1.2 | EC/Sampling.lean, avoidance, sample_bound, grid_max, packing, avoid_points, vanish_bound, pair_unit, Flat, Fills, fills_add, fills; lines 24–180 | Strict cardinality inequalities, L ≥ 1, d.toNat, standard-place hypotheses, and d ≥ 2 for filling agree. |
| 1.3 | EC/DiskMax.lean, exists_between, rim, rim_neBot, schwarz, ell_schwarz, ell_lipschitz | Positive radii, r ≤ 1, standard place, and the factor ρ/r are retained; the rim is a nontrivial pulled-back filter. |
| 1.4 | EC/Coefficient.lean, cauchy, part_bound, cauchy_delta, coeff_bound, mon_bound | Injectivity of exponents on the finite set; bound on the entire circle; constants s^(4d+2) and coin^(2d). |
| 2.5 | EC/Relief.lean, relief, allow, Clear, TwoWay, allow_pos through allow_loss; lines 19–71 | TwoWay includes nonzeroness; the loss estimate has t ≥ 0 and r ≤ exp(t). |
| 2.6 | EC/Coin.lean, d_exp through sigma_twoWay; lines 26–154 | Full level 32d^32, k ≥ 100 from the job, and the stated powers 100, 4, 6, 5, 11 and 2. Lower bounds exclude zero points where necessary. |
| 2.7 | EC/Height.lean, nonneg, quadratic and scalar laws, automorphism invariance, logNinf, finiteness and level; EC/SmallSeed.lean, small and infinitude | The height is norm(ν(P))², integer multiples scale quadratically, level membership and n ≠ 0 are retained, and infinitude concerns seed points. |
| 2.8 | EC/CoeffField.lean, mon_ratio, X_mem, Y_mem, mon_mem, coeff_mem; lines 19–56 | The ratio has total exponent d; membership is required on the full group, and the route selects d+1 distinct seed points to determine the section. |
| 2.9 | EC/Fix.lean, fixes, Stable, restrict, index, fixed, arithmetic, stable_closure, fixes_closure, fixes_finite, kill, radicals; lines 22–117 | Nonzero finite index, stability, finite families and n ≠ 0 occur where required. The kernel argument allows a nonabelian finite target group. |
| 3.10 | EC/Standard.lean, standard, shortCurve_delta, standard.nonsingular, standard.curve, Curve.finite | Bare short equation is separated from smoothness; finiteness is transported through the group equivalence. |
| 3.11 | HW/Variable.lean, X, Y, equation, X_bij, Y_bij, dy, dx, point, bij_point, add_point, equiv | Coordinate-map direction and derivative factors agree. The native pinned equivalence supplies the generality beyond the source's elliptic instance. |
| 3.12 | Reef/Pt.lean, gradient, dy_eq_zero_iff, Chord, secant, tangent_iff, unique, chord, x_add, y_add, derivative; lines 102–221 | P ≠ 0 and both equations defining a chord are present. The tangent clause is not replaced by the vacuous secant equation at equal points. |
| 3.13 | Reef/Transport.lean, map, map_injective, exists_map, map_surjective, map_map, change, map_change, spread, act, spreadChange_act | Image is characterized by both coordinates lying in the field-map image. Inverse changes, rational base change and naturality have the stated directions. |
| 3.14 | HW/Reduction.lean, good_of_iso:23, iso_lift:42, reduction_card:85, point_card_congr:111, point_card_bound:117 | DVR/fraction field, unit discriminant and minimality hypotheses agree; 2 and 3 are units in the source's lifting route. Clause (f) is separately derived from the pinned general theorem. |
| 4.15 | Arithmetic.lean, HW.pointRank:24, HW.localFactor:30 and the named predicates through CompletionExistence | Cardinal rank; reciprocal local polynomial; ellipticity in the global arithmetic predicates; no assertion here proving those predicates. |
| 4.16 | HW/Local.lean, lp:24, den:29, res_card:32, den_ne:55, localFactor_reg:90, Nice:99 | Re s ≥ 1 and prime p, with no ellipticity assumption on the input equation. Clause (c) is explicitly an additional argument using native good-reduction factorization. |
| 4.17 | HW/Model.lean, exists_short:32, eventually_lp:66, exists_env:87 | Ellipticity for existence of the short model; nonzero discriminant for the cofinite formula; the environment-existence hypothesis; cardinal rank bound and zero-rank disjunction. Clause (d) is separately argued. |

The eight manuscript comparisons and their closing exclusion were checked against OAI26BSD §3.2, printed p. 24; Theorem 3.7, pp. 25–26; §3.2.2, pp. 26–27; §3.2.4, p. 28; and OAI26TSF §2.2, Definition 2.7, p. 20, and Definition 2.9, p. 22. They distinguish the manuscript's metric, jet and product-formula statements from the formal library's statements. No flagged unverified locator remains unread.

### Adversarial values

These are computations, not evidence from successful elaboration. The small finite-field counts were independently enumerated using the equation and its two partial derivatives; infinity contributes one. Unchanged nonsampled statements were also compared with the previous round's computed rows, rather than relying on its prose assurances.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Repaired grid contract | n = 0, 1, 2, 3; torus points [(1/2,0)], [(2/3,0)] | G₀ is the whole infinite torus, now excluded; #G₁ = 1, #G₂ = 4 = 2², #G₃ = 9 = 3²; 2·(1/2) = 1 and 3·(1/3) = 1 | Guard correct | none |
| Repaired integer and root contracts | n = −1, 0, 1, 2, 12 | −1 and 0 excluded; 1 ≤ 1 ≤ 1; over 2, 1/2 ≤ norm(2) = 1/2 ≤ 2; over 3, 1/12 ≤ norm(12) = 1/3 ≤ 12. μ₁ = {1}, μ₂ = {1,−1}, while μ₀ is infinite | Both endpoint controls and exclusions correct | none |
| 1.1(a),(d), parameter sign and scaling | Q = (3,5) on y² = x³−2; double twice | 2Q = (129/100,−383/1000); x(4Q) = 2340922881/58675600. At 2, x-valuations −2,−4 give ρ = 1/2,1/4 and norm(2)ρ = 1/4; at 5 they are −2,−2, giving 1/5 = norm(2)/5. t(2Q) = −1290/383 has the same norms | Equalities hold; unscaled and ordinary-integer scaling fail | none |
| 1.1a key identity and quotient | P = (−2,3), Q = (−1,4), a = 0, b = 17 | m = 1, τ = 5, P+Q = (4,−9); −(xvY+uyY−Xyv) = −51 = 2amτ−3bm²; t(P)+t(Q)−t(P+Q) = −17/36 = −(−51)/(3·4·(−9)) | Sign and denominator correct | none |
| 1.1a quotient guard | P = (0,0), Q = (1,2) on y² = x³+3x over ℚ₅ | P+Q = (3,−6); numerator and denominator are 0, but parameter defect = 1. All radii = 1 | Guard excludes the invalid 0/0 identity; small-disc theorem unaffected | none |
| 1.1a, characteristic 2 | y² = x³ over 𝔽₂((u)), norm(u)=1/2; P=(u⁻²,u⁻³) | 2P=0, y(P)≠0, ρ=norm(t)=1/2; ρ⁴=1/16 ≥ norm(2)=0. The x derivative is u⁻⁴≠0 | Nonsingular point, though whole curve is singular; general torsion bound correct | none |
| 1.1a(b), defect; trivial point | Cusp y²=x³ over ℚ₅, parameters 5 and 10; P=0 | Parameter of the sum is 15; defect 5+10−15=0 ≤ (1/5)^5=1/3125. At 0, t=ρ=0; scaling gives 0=norm(n)·0 | Boundary and singular-model cases hold | none |
| 1.1a coefficient hypothesis | y²=x³+5⁻⁶, x=1/5 | norm(y)=125, norm(t)=1/25, but ρ=1/√5; norm(b)=5⁶>1 | The excluded large-coefficient variant fails | none |
| 1.2 avoidance and sampling | K=I with P_i=X_i; degree 0 with one sample; empty sample | δ(X_i−P_i)=0, so 1≤0 fails if strict cardinality is dropped. For degree 0, B=R(s³L)^0=R; empty I fails 0<#I | Strict counts and positive sample size are substantive | none |
| 1.2 grid and filling boundaries | n=1; d=0; empty product | d<1 permits d=0; G₁={0}, weight=1, constant value bounded by R gives global bound R. Empty product has degree 0 and value 1 | No zero-level division or empty-product error | none |
| 1.3 rim and Schwarz | f=σ at a standard place; r≤1; r>1 negative control | Bound B=r gives ρ≤r·ρ/r=ρ. For r>1 an outer annulus beyond radius 1 is empty, allowing the false B=0 conclusion at a point with ρ>0 | r≤1 and nontrivial rim are necessary and present | none |
| 1.4 coefficient headline | f=1+z; cubic roots of unity; repeated exponent negative control | Σ f(ζ^k)=3 and Σ ζ^(−k)f(ζ^k)=3; over 2, norm(3)=1, so both coefficient norms are 1. With repeated exponent, 1−1=0 would have bound 0 but individual coefficient norm 1 | Injectivity excludes cancellation counterexample | none |
| 1.4 coefficient constants | d=0; limiting radius s⁴ | s²A(s⁴)^d=s^(4d+2)A; at d=0 both equal s²A | Constants agree | none |
| 2.5 relief and allowance | x=1/2, t=log 2; an unexceptional prime 11 and x=1/11 | Norms of 1/2 are 2 over 2 and 1/2 at infinity, both ≤exp(t)=2; over 11, norm(1/11)=11>A=1 | Clear and two-way conditions distinguish the intended places | none |
| 2.6 coin and full level | ℓ=11, k=100, d=11^100, N=32d^32; k=99 control | log d≈239.790≤10⁴; log N≈7676.731≤10⁶; 100k³=k⁴ at k=100, whereas 100·99³=97029900>96059601=99⁴ | Job threshold supports constants; N>0 | none |
| 2.6 monomial/coin powers | Upper coordinate bounds coin⁴, coin⁶; weight 2a+3b=i | (coin⁴)^a(coin⁶)^b=coin^(2i); combining σ^(d−i) gives coin^(2d) | Powers fit the weighted degree | none |
| 2.7 height | Collinear ν(P)=1, ν(Q)=2; scalar −2; torsion | h(P+Q)+h(P−Q)=9+1=10=2(1+4); h(−2P)=4=4h(P); torsion ν=0 gives h=0 | Quadratic, sign and torsion conventions agree | none |
| 2.8 coefficient descent | d=5, weights i=0,2,3,4,5 | (5−i)+2a(i)+3b(i)=5 in every case; six distinct samples exceed degree 5, while the zero section has all coefficients 0 | Total ratio exponent and interpolation count agree | none |
| 2.9 fixed fields and kernels | ℚ(i)/ℚ; trivial finite group; sign map S₃→C₂; adjoining √2 | Degree and stabilizer index are 2; trivial kernel index 1 divides 1; sign kernel index 2 divides #C₂=2; radical index 2 divides 1·2¹. Empty radical family gives 1 dividing 1 | Both degenerate and nonabelian kernel cases fit | none |
| 3.10 short curve | y²=x³+1 over 𝔽₅ and 𝔽₃ | Δ=−432 gives 3 mod 5 and 0 mod 3; counts (all,nonsingular) are (6,6) and (4,3) | Smoothness hypothesis distinguishes equation solutions from points | none |
| 3.11 change direction | c=(2,0,0,0), E:y²=x³−16x+16 | c·E has coefficients −1,1/4; (0,1/2) maps to (0,4), satisfying 4²=16; inverse returns (0,1/2) | Forward map is (c·E)(K)→E(K) | none |
| 3.12 chord and tangent | The slope-1 chord above; P=(3,5) on y²=x³−2 | Derivative identity (−2+1)(−2−4)=6=12−1·6; at the tangent, m=27/10 and m·2y=27=3x² | Both defining equations carry information | none |
| 3.13 transport and its image | ℝ→ℂ, W:y²=x³−x, P=(−2,i√6); identity and scale-2 change | P satisfies y²=−6=x³−x, but y∉ℝ, so it is outside the image; x alone lies in ℝ. Identity and the two orders of rational scale/base change give (0,4) | Both coordinates needed; naturality direction correct | none |
| 3.14 minimality Check | y²=x³+p, p≥5; scale u=p⁻¹; y²+xy=x³+p¹² | Discriminant valuations 2→14, so the latter scaled equation loses to valuation 2. In the second example Δ=−p¹²(1+432p¹²), c₄=1, so valuation 12 is minimal | Repaired wording distinguishes the two situations | none |
| 3.14(e), including characteristics 2,3 | All 32,243,3125 coefficient tuples over 𝔽₂,𝔽₃,𝔽₅ | Maximum nonsingular counts 5,7,10 against bounds 5,7,11. The stated examples attain 5 and 7. Cusp over 𝔽₅ has all-point count 6 but nonsingular count 5 | Bound and all three Checks hold | none |
| 4.15 local factors | y²=x³+1 at 5 and 7, s=1 | Counts 6,12 give traces 0,−4; denominators 6/5,12/7; reciprocals 5/6,7/12 | Normalization correct | none |
| 4.16 nonvanishing and sharpness | a=±p,z=±1/p with matching signs; p=5 at the stated boundary s | Quadratic value 1−1+1/p=1/p>0. At s=1/2+iπ/(2 log 5), 5·5^(−2s)=−1, hence denominator 0. At additive p=3 it is constantly 1 | Re s>1/2 is strict; bad-reduction branch retained | none |
| 4.17 model comparison and rank-zero clause | W:y²=x³+1; p=3,5; r=0 | Δ=−432 has prime support {2,3}. At 5 both polynomials are 1+5X²; at 3 tr_W=1 and 1−X+3X²≠1=lp. For r=0, 0≤rank and the first disjunct is true | Exceptional set and rank disjunction are correct | none |

### Native library interfaces and ownership

The pins agree with the plan: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Declaration names were searched by object and then their definitions or signatures opened. In particular, these readings settle the potentially consequential generality and convention questions:

| Pinned location | Declaration read | What the declaration supplies |
| --- | --- | --- |
| Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Point.lean:477,674 | `WeierstrassCurve.Affine.Point`, `Point.add_some` | Infinity and nonsingular affine points; no global ellipticity hypothesis. |
| Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Formula.lean:131,175 | `Y_eq_of_X_eq`, `slope` | At most two y-coordinates; tangent/secant/vertical branches, with the exact sign convention. |
| TauCeti/AlgebraicGeometry/EllipticCurve/ShortWeierstrass.lean:110,134 | `shortCurve`, `instIsShortNFShortCurve` | Short coefficients over a commutative ring, not an implicit assertion of ellipticity. |
| TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/VariableChange.lean:139,147,165,208,257,301,312 | `equivVariableChange`, its coordinate formulas, `addEquivVariableChange`, `pointEquivVariableChange`, and both naturality laws | Maps from the changed curve to the original, with the inverse and compatibility with scalar extension. |
| TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/MapAlong.lean:96,144,152,165,243,269 | `mapAlong`, `mapAlong_mapAlong`, injectivity, surjectivity, `mapAlongHom`, `mapAlongAddEquiv` | Injective ring maps transport nonsingular points; field maps preserve the group; bijective field maps give equivalences. |
| Mathlib/AlgebraicGeometry/EllipticCurve/Reduction.lean:58,62,240,275,286,300,317,324 | `IsIntegral`, `integralModel`, integral descent, `IsMinimal`, `exists_isMinimal`, `minimal`, `reduction`, `HasGoodReduction` | Distinguishes an equation from its chosen minimal equation. Good reduction extends minimality. |
| TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Basic.lean:183,211,240,301,463,479 | Small-discriminant criterion, unit Δ/c₄ criterion, minimal orbit, discriminant comparison, descent and reduction comparison | General DVR forms; descent between minimal equations assumes ellipticity, but does not invert 2 or 3. |
| TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean:123; Affine/FinitePoint.lean:33 | `variableChange_pointCount`, `finite_point` | The former counts all equation solutions, the latter the native nonsingular point type. They agree in the elliptic applications in 3.14(c). |
| Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean:43 | `localPolynomial` | Four branches after minimizing; `Nat.card` for residue and point counts. Here the residue field is finite. |
| TauCeti/AlgebraicGeometry/EllipticCurve/LocalPolynomial.lean:194,205; FrobeniusAngle.lean:75,98,127 | Good/bad local-polynomial formulas, `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul` | Good reduction is explicit in the angle identities; no hidden ellipticity assumption on the original rational equation. |
| TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/GoodPrimes.lean:66,77,162 | `HasGoodReductionAt`, invariance under change, good reduction away from Δ | The curve-level predicate is evaluated on a minimal equation. |
| TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean:341; Mathlib/LinearAlgebra/Dimension/Basic.lean:68,146 | `exists_minimalPairModel`, `Module.rank`, `Module.le_rank_iff` | Admissible integral short model for elliptic E/ℚ; cardinal rank and finite independent families. |
| TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean:70,125 | `formalPointFiltration`, `mem_formalPointFiltration_iff_valuation_xCoord` | The comparison is a formal filtration over a completion, with positive filtration index in the valuation theorem; it is not the arbitrary-valued-field defect estimate of 1.1a. |
| TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean:175 | `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` | Fixed elements over a perfect subfield; applies to every subfield of ℂ. |
| Mathlib/FieldTheory/Fixed.lean:342; FieldTheory/Galois/Basic.lean:91,226 | `FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`, `IntermediateField.fixingSubgroup` | Finite faithful automorphism action, fixed field and stabilizer. |
| Mathlib/GroupTheory/Index.lean:56,106,286; Coset/Card.lean:75 | `Subgroup.index`, `relIndex_mul_index`, `index_ker`, `card_subgroup_dvd_card` | Index is 0 for infinite index; multiplicativity and the kernel formula need no commutativity. |
| Mathlib/RingTheory/RootsOfUnity/Complex.lean:95,132 | `Complex.isPrimitiveRoot_exp`, `Complex.card_rootsOfUnity` | Nonzero n is required in both uses. |
| Mathlib/NumberTheory/Padics/RingHoms.lean:348 | `PadicInt.residueField` | Ring equivalence with ZMod p. |
| TauCeti/NumberTheory/Padics/Complex/Basic.lean:231; Mathlib/Analysis/Normed/Field/Basic.lean:295 | `PadicComplex.denselyNormedField`, `NormedField.exists_lt_norm_lt` | Density of positive norm values, not the discrete value group of ℚ_p. |
| Mathlib/Order/Filter/Defs.lean:271,427 | `Filter.NeBot`, `Filter.comap` | Comap alone does not assert nontriviality; 1.3 proves it separately. |
| TauCeti/Analysis/Complex/PowerSeries/MultiIndex.lean:126; RingTheory/MvPowerSeries/TateAlgebra/MaximumModulus.lean:129 | `norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq`, `exists_norm_restrictedEval₂_eq_norm` | Native complex coefficient and restricted-series comparisons have their own carriers and hypotheses; neither supplies the all-place theta-section constants owned here. |

The generic native constructions are cited in the scope and contracts, rather than assigned a second owner. The owned extensions are the explicit arbitrary-place theta estimates, job constants and coefficient descent, the general-valued-field parameter estimate, the nonsingular point bound for arbitrary Weierstrass curves, and the conditional environment comparison. The mathematical content of the statements is retained where required by the filed text.

### Supplier and overlap audit

I resolved the supplier sections anew at main, at the supplied open heads, or in the accepted board designs. The scope comparisons on main included EllipticCurves, GenusOneCurvesAndJacobians and EllipticLegendreCharacterInterfaces; the open comparisons included EllipticCurveEnvironments, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, ExplicitConsequencesOfAbc and EllipticLegendreCharacterInterfaces. Searches by the parameter, coefficient-field, coin, sampling and transport objects found no second owner for this design's extensions. No copy of this roadmap is on main and no other open pull request changes its folder.

| Consumer sections | Supplier sections resolved | What is actually supplied |
| --- | --- | --- |
| 1.1–1.4 | EllipticCurveEnvironments §§1.1,2.5–2.7,3.8–3.10,4.11 | Grids with n≥1, section factorization/division, chord identities, the coordinate-preserving group identification, places and good primes. |
| 1.1–1.4 | EllipticCurveEnvironmentsPartII §§1.1,1.3,1.6,2.7,2.7a,4.14,4.15 | Weierstrass basis, disc identities for nonzero points, ultrametric law over general valued fields, slack and weighted factorization. |
| 1.1–1.4,2.5–2.6 | LocalDifferentsThroughEmbeddings §4.10 | Integer norms, loss and the normalization norm(p)=1/p at the specified places. |
| 2.5–2.8 | EllipticCurveEnvironments §§4.11–4.13; EllipticCurveEnvironmentsPartII §§2.8,3.11,4.14 | Finite exceptional set, base, environment/job thresholds, height quadratic form and transport ratio. |
| 2.8 | EllipticCurveEnvironments §§2.7,4.13; EllipticCurveEnvironmentsPartII §§1.1,1.6 | Section uniqueness, full-group value and fixed-element conditions, basis coefficients. |
| 2.9 | LocalDifferentsThroughEmbeddings §§1.1–1.2 | Fixed fields, fixing subgroups, lattice laws and finite-degree/index correspondence. |
| 3.10 | EllipticCurveEnvironments §3.9 | Smooth curves of type (a,b) and comparison with Mathlib's nonsingular points. |
| 3.14,4.16,4.17 | EllipticCurves §4.1, Layers 3 and 8 | Reduction predicates and minimal discriminant; Hasse; minimal-pair model. Main README locations include lines 1062,834,2122. |
| 4.15 | RankAndOrderOfVanishing §§2.1,2.2,5.1–5.3; ZerosOfEllipticLFunctions §§1.3,2.1–2.2 | Local polynomials and L-function predicates, completions and the stated equivalence between the zero-free and completed-zero formulations. |
| 4.17 | EllipticCurveEnvironments §§4.11,4.13–4.14 | Trace, environment, angle, matching, admissibility, and the explicitly hypothetical existence statement at β. |

Comparison-only citations were also located: HeightsRationalPointsAndObstructions §§1.16,1.18; RestrictedPowerSeries §§1.2,2.4; HyperellipticCurves §3.3; EllipticCurveModularity Layer R29.4; EllipticCurvePeriodsAndModularParametrizations §3.2; EllipticCurves §§1.10,4.2. Their stronger, narrower or differently represented statements do not replace the targets here.

Ids only an open revision defines: DeligneWeightsAndPurity §0.20(vii), in GlobalAndLocalRegisters pull request 9167. Its three mentions preserve the filed citation's destination. The worker's publication description and merge-order paragraph should name that revision, as the repair already records; no new correction is counted for that settled instruction.

Overlap check: read EllipticCurveEnvironments, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, ExplicitConsequencesOfAbc, EllipticLegendreCharacterInterfaces, GenusOneCurvesAndJacobians and EllipticCurves, plus EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings. Theta models, places, bases and environments belong to EllipticCurveEnvironments; discs, weights and slack to Part II; worlds and fixing subgroups to LocalDifferentsThroughEmbeddings; rank and L-function predicates to RankAndOrderOfVanishing; completions to ZerosOfEllipticLFunctions; generic Weierstrass arithmetic, Hasse and minimal-pair models to EllipticCurves and its pinned declarations. Genus-one Jacobian comparisons, Legendre character interfaces and abc consequences are not claimed here. No shared object has two owners in this design.

Dependency-check output:

```text
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 174 roadmaps, 1016 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against a3f4a5780503 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The accepted board suppliers are present even though the section resolver does not load them as content roadmaps. The plan records their individual sections. No upward or cyclic supply was found, no supplier addition is planned, and acceptance is not conditional on an unowned gap.

### Headlines and downstream use

The four Summary headlines are the local parameter/torsion theorem (1.1 and 1.1a), sampling (1.2(b)), coefficient bounds (1.4(a)), and environments for every elliptic E/ℚ under the stated existence hypothesis (4.17(c)). Their quantifiers agree with their sections. This is a design with no `Suggested.lean`; signature elaboration, binder probes, imports and one-tactic padding probes therefore do not apply to a submitted Lean file. The package stage must make its own acceptance file against the pins; this review does not certify a future file.

Downstream use: environments for every elliptic E/ℚ, 7 clauses: β and its existence hypothesis → EllipticCurveEnvironments §§1.3(a),4.14(d); admissible W and change of E → 4.17(a), `WeierstrassCurve.exists_minimalPairModel`; r≤rank and independent points → 4.15(a),3.11, `Module.le_rank_iff`; environment e → EllipticCurveEnvironments §4.13(c); zero-rank or untwisted rank-r disjunction → EllipticCurveEnvironments §4.14(b); almost-all-prime niceness → 4.16(b),4.17(b); integer angle trace → matching in EllipticCurveEnvironments §4.14(b). The hypothesis has not been silently converted into a theorem.

Downstream use: local parameter and torsion separation for the torsor-point consumers, 5 clauses: theta model and group identification → EllipticCurveEnvironments §3.10; place and absolute value → EllipticCurveEnvironments §4.11 and LocalDifferentsThroughEmbeddings §4.10; disc → EllipticCurveEnvironmentsPartII §§2.7,2.7a; grids → EllipticCurveEnvironments §1.1(b); defect, scaling and nonzero torsion bound → 1.1a and its specialization 1.1. The characteristic-p bound uses norm(p), not a silently normalized 1/p.

Downstream use: coefficients of a job lie in S_k, 5 clauses: job, field and full group → EllipticCurveEnvironments §4.13; monomial basis → EllipticCurveEnvironmentsPartII §1.6; prescribed full-group values and fixed elements → EllipticCurveEnvironments §4.13(d); enough distinct seed points → 2.7; coefficient uniqueness and descent → 2.8, using EllipticCurveEnvironments §2.7. The sampled values determine the actual section, not a free function with unrelated coefficients.

### Filed text

The specification is the filed text of board issue 42589, §§1–18. Each statement, hypothesis, status and owner citation was compared with the design; the earlier mathematical correction is carried as corrected.

| Filed section | Design location | Result |
| --- | --- | --- |
| §1 | 1.1, route through 1.1a | Reworded; corrected: F02 of the first review, guarding the quotient by nonzero y,v,Y. |
| §2 | 1.2 | Same statements; standard place spells out the filed prime-place/slack-one condition. |
| §3 | 1.3 | Carried; density cited to its native providers, with the filed argument kept as a Check. |
| §4 | 1.4 | Carried; the comparison mathematics is retained without making the forbidden LinearFormsInLogarithms roadmap a supplier. |
| §5 | 2.5 | Same. |
| §6 | 2.6 | Same, including numerical constants. |
| §7 | 2.7 | Same. |
| §8 | 2.8 | Same. |
| §9 | 2.9 | Same; the filed added item (vii) follows its actual placement to DeligneWeightsAndPurity §0.20. |
| §10 | 3.10 | Carried through the named native short-curve and point interfaces. |
| §11 | 3.11 | Carried through native variable-change equivalences. |
| §12 | 3.12 | Same chord statements with native points and addition. |
| §13 | 3.13 | Carried through native transport and naturality. |
| §14 | 3.14(a)–(e) | Same; the original 2,3-unit hypotheses remain beside added (f). |
| §15 | 4.15 | Local factor unchanged; arithmetic predicates cited to their existing owners. |
| §16 | 4.16(a),(b) | Same; added (c) does not replace the filed half-plane. |
| §17 | 4.17(a)–(c) | Same, including the existence hypothesis and conditional status of (c); (d) is additional. |
| §18 | Relation to the manuscripts | All eight comparisons and the closing discriminant/Minkowski distinction retained and reworded. |

Filed text: 18 sections compared; departures: none.

### Source independence and scope

The wording comparison covered the fifteen sampled sections, five additional source-facing passages (the coefficient route, the rim route, the coin estimates, coefficient descent and transport), and eight manuscript comparisons. Formulae and necessary hypotheses agree; no copied expository passage, example catalogue or source table was found. The main formal source has modules rather than a book's table of contents: its module headings and imports were compared with the design. The four layers regroup EC, HW and Reef material by the objects required by the headlines. Their dependencies include 1.1→1.2→1.3→1.4, 2.5→2.6, 2.7→2.8, 3.11→3.13/3.14, and 3.14 plus 4.15→4.16→4.17. The ordering thus has a mathematical reason independent of the source's file listing.

Source independence: 28 passages compared with 3 sources; no copied passage found. Largest share OAI26lib, 18 of 29 locator lines; contents compared using its module headings and import structure: independent mathematical grouping and dependency-forced order.

Research link: The local estimates and interfaces serve the rank, zero and Tate–Shafarevich results attributed to OpenAI (2026), through the environment and torsor-point roadmaps. This rests on the README and OAI26BSD §3.2/Theorem 3.7 and OAI26TSF §2.2/Definition 2.9, read alongside their formal library.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the OpenAI 2026 manuscripts are the identified sources, not refereed venues.

## Beyond the filed text

The additions are 1.1a over arbitrary nonarchimedean valued fields, 3.14(f) without inverting 2 and 3, 4.16(c) on Re s > 1/2 with the Frobenius angle, 4.17(d) at every prime not dividing Δ(W), plus convention witnesses, negative controls and supplier contracts. Their arguments and native inputs were reviewed above. None removes a filed special case or changes its status.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; say so in the report). There is no submitted `Suggested.lean`, so no one-tactic or elaborated-binder result is claimed. Source declarations and proofs were read, not rebuilt.
- The identity of individual manuscript or formal-library authors relative to the roadmap's operator is not established by the files. The source attribution is OpenAI; the scope disposition follows the stated maintainers' decision.
- Automatic checks set aside as false positives: the unresolved-name leads for EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings. Their accepted board designs contain the cited sections, which were opened. The two mechanical gates themselves reported no findings.

## Source issues

- none

## For the human reviewers

- OAI26lib is the Apache-2.0 openai/math development at commit 25d68c0. No Lean source is reproduced here; if the later acceptance file adapts declaration names, binders and statements from it, its licence compatibility remains a human decision.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b2de5b1e4cdf2a562e02e6e3e5a58cfcbdd56a25", "job": "REV-DESIGN-EllipticCurveEnvironmentsPartIII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
