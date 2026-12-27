<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47484#issuecomment-8113153386 -->
Review (codex) of f15e55f

Verdict: needs_changes

**Source independence:** 31 passages compared with 3 sources: 18 target locator blocks, five detailed routes (1.1a,1.2,2.6,2.8,3.12) and eight manuscript comparisons. No copied expressive passage, table or figure was found. Largest share OAI26lib, 18 of 29 locator occurrences, counting a source once per target locator block or manuscript-comparison occurrence and excluding bibliography/convention mentions. Its formal-module organization was compared: parameter → sampling → Schwarz → coefficients is forced by the stated needs; the four layers group the required local estimates, job arithmetic, native point interfaces and final local-factor/environment comparison, rather than reproduce a manuscript chapter sequence.

**Research link:** The README connects these estimates and interfaces to OpenAI's 2026 rank, completed-L-function zero and Tate–Shafarevich programmes. OAI26BSD §3.2 and OAI26TSF §2.2 supply the manuscript comparisons; OAI26lib carries the precise local statements. This review checks these inputs, not the programmes' global conclusions.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the OpenAI 2026 manuscripts are the identified sources, not refereed venues.

1. **F01** (P2) The Summary extends the bound 1/p to absolute values for which it is false.

   A reader of the first headline would apply its torsion bound outside the normalization that makes it true. In the Summary of `packages/EllipticCurveEnvironmentsPartIII/design/README.md`, line 9, the sentence “The same holds … over any field with a nonarchimedean absolute value” follows the bound ρ(P)⁴ ≥ 1/p without qualification. The new Check in §1.1a, line 99, already supplies a counterexample: over K = 𝔽₂((u)), with norm(u) = 1/2, the point P = (u⁻²,u⁻³) on y² = x³ is nonsingular because its x derivative is u⁻⁴ ≠ 0. Negation fixes P, so P is nonzero two-torsion, but ρ(P)⁴ = 1/16 < 1/2. The native conventions supporting this calculation are `Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Basic.lean`, lines 211–220, `Nonsingular` and `nonsingular_iff'`; `Affine/Formula.lean`, line 120, `negY`; and `Affine/Point.lean`, line 637, `neg_some`.

   Replace the final sentence of that headline with: “Over a field with a nonarchimedean absolute value and coefficients of absolute value at most one, the same parameter and scaling laws hold; for a prime p with norm(p) < 1, the torsion bound is norm(p) ≤ ρ(P)⁴.” This is precisely §1.1a(f), line 82. It gives 0 ≤ 1/16 in the example and specializes to 1/p at the normalized places of ℂ. Keep the general-field theorem and its characteristic-two Check.

2. **F02** (P2) The coordinate-radius supplier identities require a nonzero point.

   The contract currently asks the supplier for false identities at the identity point. In “From TauCetiRoadmap.EllipticCurveEnvironmentsPartII”, lines 588–589 of `packages/EllipticCurveEnvironmentsPartIII/design/README.md`, the two identities ρ²max(1,norm(x)) = 1 and ρ³max(1,norm(y)) = 1 are stated at finite places, and then repeated for general nonarchimedean fields, without P ≠ 0. The conventions give ρ(0) = x(0) = y(0) = 0, so both left sides are 0, not 1. The route in §1.1a, line 84, correctly includes “for P ≠ 0”. The original source has the same guard: OAI26lib EC/Disk.lean, `rho` and `rho_zero`, extraction lines 29–36, and `rho_x`, `rho_y`, lines 64–71.

   Add “for P ≠ 0” to the two coordinate identities in line 588 and explicitly carry that qualification into line 589. Leave the ultrametric inequalities quantified over all points: at P = Q = 0 they give 0 ≤ 0. The corrected coordinate identities hold, for example, at the characteristic-two point of R01: (1/2)²·4 = 1 and (1/2)³·8 = 1.

**Summary.** Two local repairs are needed: the Summary extends the normalized torsion bound to arbitrary absolute values, and the supplier contract states coordinate-radius identities without excluding the identity point. The previous two findings and the small correction are repaired. There are two P2 findings, no small corrections and no format notes; the dependency checks pass, and all fifteen sampled source locators were readable.

## Questions for the author

Which inspectable designs should resolve the supplier sections of EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings before an acceptance review? Their target records describe the intended contracts, but the supplied main, open-head and board material did not provide their design READMEs. The earlier repair's explanation that Part II has a target record but no design is consistent with what is available; this question is not re-raised as a finding or a demand to write a supplier addition in this design.

## Verified sound

The reviewed design has four layers, eighteen numbered sections and twenty-one plan targets, including the separately indexed generalization clauses. The plan contains forty-four tests and an empty `gaps` list. I read the whole design, checked the repairs first, revisited the sampled sections and their source statements, and searched the remaining text for the repaired patterns. I used the earlier computed witnesses only as leads and recomputed the witnesses below. No design, source entry, supplier file or merge-order file was changed.

### Previous findings and their repairs

| Previous remark | Repaired passage in the design README | Verification and status |
| --- | --- | --- |
| F01, characteristic-two two-torsion | §1.1a, line 80: “at the nonzero points with y(P) = 0, where … ρ(P) = 1”; “in characteristic 2 these need not be the points of order 2” | **Repaired.** The characterization is now by the vanishing coordinate. The new characteristic-two Check, line 99, gives y(P) ≠ 0 and ρ(P) = 1/2 for a point of order two. R01 concerns the separate, still overbroad Summary sentence. |
| F02, division by zero in the parameter route | §1.1a, line 84: “Hence, when y, v and Y are all nonzero” before the quotient identity; the proof of (b) says “so y, v and Y are nonzero and the quotient form … applies” | **Repaired.** The polynomial identity is unconditional under its stated chord assumptions; the quotient is guarded. The new Check, line 100, computes polynomial sides 0 = 0 but parameter defect 1 when yvY = 0. |
| C01, norm-density label | §1.3, line 151: “by rational powers of an element of absolute value greater than 1” | **Repaired.** Roots of cᵐ have norms norm(c)^(m/n); roots of unity have norm 1. The corrected label describes the actual argument. |

The repair changes no numbered theorem's hypotheses or conclusion. Its correction of the quotient implication is recorded as `corrected: F02` for §1 of the filed text, board issue 42589. The two new negative controls and the restated zero-y control agree with the corresponding entries of `design/plan.json`.

### Sources and the seeded sample

The fifteen required sample sections are 1.1, 1.2, 1.3, 1.4, 2.5, 2.7, 2.8, 2.9, 3.10, 3.12, 3.13, 3.14, 4.15, 4.16 and 4.17. I also read 1.1a, 2.6 and 3.11 and the source material supporting their routes. No locator marked unverified remained unread. OAI26lib was read at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. In this table, EC, HW and Reef have the expansions given in the README; line numbers are those of the named file's source extraction, not public page numbers.

| Section | Source and locators opened | Hypotheses and result of comparison |
| --- | --- | --- |
| 1.1, 1.1a | OAI26lib EC/Parameter.lean: `param_key` (17), `param_bound` (29), `v_param` (59), `param_add` (64), `param_nsmul` (82), `rho_exact` (94), `rho_unit` (100), `rho_grid_unit` (104), `rho_grid` (111), `rho_exact_deep` (125), `rho_tors` (139) | The source is the theta-model statement at nonarchimedean places. The arbitrary-field extension is explicitly argued here, not attributed to a theorem in that generality. Its repaired route obtains nonvanishing before division. The normalized source bound is not evidence for the Summary's arbitrary-norm claim: R01. |
| 1.2 | EC/Sampling.lean: `avoidance` (24), `sample_bound` (38–45), `grid_max` (90), `packing` (107), `vanish_bound` (130), `Flat`, `Fills`, `fills_add`, `fills` (165–194) | Strict cardinality d⁺ < number of samples, L ≥ 1, pairwise separation and the weight are retained. The grid and filling clauses retain their standard-place assumptions; filling requires d ≥ 2. |
| 1.3 | EC/DiskMax.lean: `World.exists_between` (23), `Model.exists_between` (42), `rim` (56), `rim_neBot` (68), `rim_delta` (75), `rim_sec` (85), `cost_constant` (95), `rim_regular` (109), `Regular.divide_sigma` (120), `schwarz` (137), `ell_schwarz` (158), `ell_lipschitz` (165) | Density is available at every place for norms, and at finite places for the disc radius. Schwarz requires a standard place and 0 < r ≤ 1. The regularity and boundary-bound hypotheses agree. |
| 1.4 | EC/Coefficient.lean: `World.cauchy` (32–36), `v_two` (73), `y_big` (92), `part_bound` (118), `cauchy_delta` (137), `coeff_bound` (174–176), `mon_bound` (187–188) | The source assumes distinct exponents and a bound on the whole circle. The Weierstrass coefficient and monomial powers are s^(4d+2) and s^(2d), respectively. Both are retained. |
| 2.5 | EC/Relief.lean: `relief`, `allow`, `Clear`, `TwoWay` (19–30); allowance and loss laws (61–71) | Two-way clearness contains a nonzero condition and bounds the inverse. The nonnegative-level assumptions on the relevant inequalities are retained. |
| 2.6 | EC/Coin.lean: `d_exp` (26), `full_exp` (31), `clean_unit` (36), `coin_pow` (42), `two_v_full` (74), grid estimates (86–136), clearness (141–154) | k ≥ 100 is supplied by the definition of a job. The slope, zeta, x and y powers 4, 6, 5 and 11 match. The lower bounds exclude the zero grid point. |
| 2.7 | EC/Height.lean: height laws (19–42), level hypotheses (45), `height_auto`, `logN_inf`, `logN_fin`, `logN_level` (47–62); EC/SmallSeed.lean (19, 28, 33) | The base has positive rank and C > 0. The level statements require n ≥ 1. The seed argument uses 2C·e₁, yielding C² ≤ h(P) ≤ 9C². |
| 2.8 | EC/CoeffField.lean: `Model.mon_ratio` (19–21), `X_mem` (31), `Y_mem` (38), `mon_mem` (45), `coeff_mem` (49–65) | Membership of values is required on the full level Γ_N, which contains infinitely many seed points, not just the finite torsion grid. The transport factor is r^d. |
| 2.9 | EC/Fix.lean: `fixes` (22), `Stable` (30), `Stable.index` (47), `Stable.fixedField` (57), `Stable.arithmetic` (64–65), closure laws (80, 87), `fixes_finite` (91), `kill` (104–107), `radicals` (117–122) | Stability is retained for the Galois conclusion. Infinite natural-valued indices/cardinalities are zero. The radical clause has n ≥ 1, a finite family and a subgroup fixing the roots of unity. |
| 3.10 | EC/Standard.lean: `standard` (19), `Points` (22), discriminant (24), `standard.nonsingular` (32), `standard.curve` (74), finiteness (118) | Smoothness is required for identifying every solution with a nonsingular point. The native point type includes infinity and excludes singular affine points. |
| 3.11 | HW/Variable.lean: `VC.equation` (31), `VC.ns` (105), `VC.point` (108), `VC.point_add` (130), `VC.equiv` (151) | The direction is from c·E to E. The filed elliptic form is kept by citation of the stronger pinned implementation, valid without ellipticity. |
| 3.12 | Reef/Pt.lean: `Pt.gradient` (105), `Pt.dy_eq_zero_iff` (112), `Pt.Chord` (118–123), `Chord.secant`, `tangent_iff`, `eq_of_x`, `ne`, `unique`, `symm` (128–164), `Pt.chord` (179), coordinate formulas and `Chord.derivative` (208–224), finiteness (229) | Nonzero P is required in the two-torsion derivative test. Both chord equations are retained; the second fixes the tangent. The signs of the sum and third intersection agree. |
| 3.13 | Reef/Transport.lean: `Pt.map` (25), injectivity (28), `exists_map` (57), surjectivity (69), composition (72), `change` (85), inverse coordinates (88–103), `map_change` (112), `spread` (135), `act` (147), `spreadChange_act` (178) | Field maps are injective. Image recognition requires coordinates in the image. The inverse change and its compatibility with rational base change agree. |
| 3.14 | HW/Reduction.lean: `VC.good_of_iso` (23–25), `VC.iso_lift` (42–44), `VC.reduction_card` (85–90), `VC.point_card_congr` (111), `VC.point_card_bound` (117–141) | The source assumes invertibility of 2 and 3 in (b) and (c). These statements stay alongside the separate generalization (f), supported by the pinned minimal-model library. The elementary bound counts the nonsingular point group even on singular curves. |
| 4.15 | RankCircuits/Arithmetic.lean: `HW.pointRank` (24), `HW.localFactor` (30), `HW.Euler` (36), `HW.IsLFunction` (40), `HW.IsCompletion` (46–51), `HW.RankBound` (54), `HW.EllipticRH` (59), `HW.Radial` (63–69), `Arithmetic` (74), `CompletionExistence` (78) | These are definitions and identified supplier predicates. Part III does not claim to prove the global predicates. The local factor is a reciprocal evaluated at p^(−s), with total inverse. |
| 4.16 | HW/Local.lean: `HW.lp` (24), `HW.basePow` (27), `HW.den` (29), `HW.den_ne` (55), `HW.localFactor_reg` (90), `HW.Nice` (99–101) | The source proves Re s ≥ 1 without an ellipticity assumption. The larger open half-plane in (c) is expressly an added argument using Hasse and Frobenius factorization, not a changed source statement. |
| 4.17 | HW/Model.lean: `HW.exists_short` (32–34), `HW.eventually_large` (50), `HW.eventually_lp` (66–69), `HW.exists_env` (87–91) | The existence hypothesis, arbitrary fixed Hamel projection, cardinal inequality r ≤ rank, zero-rank disjunction, almost-all-primes quantifier and integral trace conclusion agree. Clause (d) separately makes the exceptional set explicit. |

The manuscript comparison was checked against printed locators: OAI26BSD §3.2, p. 24; Theorem 3.7, pp. 25–26; §3.2.2, pp. 26–27; §3.2.4, p. 28; OAI26TSF §2.2 and Definition 2.7, p. 20, the Minkowski discussion on p. 21, and Definition 2.9, p. 22. The finite-place evaluation factor, local-parameter discussion, root-of-unity coefficient argument comparison, jet comparison and negative sign in the height formula agree with what the README says. The p. 20 locator identifies the start of §2.2; it does not misplace the subsequent Minkowski discussion on that page. All three cited works already have manifest entries, so no source fetch or manifest edit was needed.

### Adversarial computations

The following rows cover the sample, all four headlines, every repaired passage and both new findings. “Retain” means the computed instance agrees with the stated hypotheses; it does not mean a finite test proves the general result. Norm notation avoids confusing absolute-value bars with table separators.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, general torsion bound | K = 𝔽₂((u)), norm(u) = 1/2, P = (u⁻²,u⁻³), a = b = 0 | y² = x³ = u⁻⁶; derivative u⁻⁴ ≠ 0; 2P = 0; ρ⁴ = 1/16 but 1/p = 1/2 | False as summarized; norm(p) = 0 gives the correct 0 ≤ 1/16 | R01 |
| Supplier coordinate-radius identities | P = O; then the preceding nonzero P | At O both products are 0, RHS 1; at nonzero P the products are (1/4)·4 = 1 and (1/8)·8 = 1 | Nonzero hypothesis necessary | R02 |
| 1.1(a), parameter convention | Q = (3,5) on y² = x³ − 2, P = 2Q | P = (129/100,−383/1000), t(P) = −1290/383; norm(t(P)) = ρ(P) = 1/2 at 2 and 1/5 at 5 | Correct at both primes | Retain |
| 1.1(a), archimedean exclusion | Same P with the usual complex absolute value | norm(t(P)) = 1290/383 > 3; the torus radius is at most 1; the finite-place coordinate expression would be 1/√1.29 ≈ 0.88045 | Finite-place condition cannot be dropped | Retain |
| 1.1(b), key sign | P = (−2,3), Q = (−1,4) on y² = x³ + 17 | m = 1, τ = 5, sum = (4,−9); polynomial sides −51 and −51; defect and quotient −17/36 | Sign correct | Retain |
| 1.1(c) and (d), total-function boundaries | n = 0; P = O | Error norm is 0 ≤ ρ(P)⁵; exact-scaling premise at n = 0 is ρ(P)⁴ < 0, false; at O scaling reads 0 = norm(n)·0 | No hidden division or natural-subtraction issue | Retain |
| 1.1(d), exact scaling | Double the above point P = 2(3,5) | x(2P) = 2340922881/58675600, with valuations −4 at 2 and −2 at 5; radii 1/4 = (1/2)(1/2), 1/5 = 1·(1/5) | Constant-radius and ordinary-integer scaling give wrong answers | Retain |
| 1.1(e), prime-to-p torsion | P = (0,0) on y² = x³ − x over ℚ₅, n = 2 | 2P = O, norm(2) = 1, ρ(P) = 1 | Boundary value correct | Retain |
| 1.1(g), torsion grid | Nonzero two-torsion in the real torus | Radius 1/2, nρ = 2·(1/2) = 1 | Constant 1 attained | Retain |
| 1.1a(a), small coefficients | y² = x³ + p⁻⁶, x = p⁻¹, p odd | y² = p⁻⁶(1+p³), norm(y) = p³; norm(t) = p⁻², ρ = p⁻¹ᐟ² | Dropping norm(b) ≤ 1 is false | Retain |
| 1.1a, repaired zero-y statement | Nonzero (x,0), norm(a), norm(b) ≤ 1 | If norm(x) > 1, norm(x³) = norm(x)³ > max(norm(ax),norm(b)); equation would require equality; hence ρ = 1 and t = 0 | Repair excludes zero denominators from the small disc | Retain |
| 1.1a, repaired quotient | Over ℚ₅, a = 3,b = 0, P = (0,0),Q = (1,2) | m = 2, τ = 0, sum (3,−6); polynomial 0 = 0; defect 0+1/2+1/2 = 1, total quotient 0/0 = 0; all radii 1 | Guarded quotient is not asserted here | Retain F02 repair |
| 1.2(a), strict avoidance count | One sample and one obstacle at the same point; then no obstacles and one sample | Equal-cardinality variant requires 1 ≤ δ(0)s²L = 0; empty-obstacle conclusion has zero conditions and a sample exists | Strict count is necessary | Retain |
| 1.2(b),(c), degree zero | d = 0,z = 0,f = 1,R = L = s = 1,G₁ = {0} | Weight 1; cost 1; bound 1·(1³·1)⁰ = 1; sample count 1 > 0 | Bound attained; no positive-degree assumption smuggled in | Retain |
| 1.2(d),(e), standard-place products | Empty family; two unit-distance translates with a+b=z | Avoidance has zero constraints; normalized values of each factor at a selected point are 1, product 1·1 = 1; global product bound 1 | Empty family and degree-two filling are consistent | Retain |
| 1.3(a), repaired density example | norm(c) = 2, an n-th root of cᵐ | Norm 2^(m/n); m=1,n=2 gives √2 between 1 and 2; a root of unity instead has norm 1 | Corrected label distinguishes constructions | Retain C01 repair |
| 1.3(b), rim and Schwarz | f = σ,r = 1/2,ρ(P) = 1/4,B = r; then r = 2 | Cost 1/4, bound (1/2)(1/4)/(1/2) = 1/4; at r = 2 the annulus 1 < ρ < 2 is empty since ρ ≤ 1 | Sharp allowed case; forbidden radius makes rim improper | Retain |
| 1.3(c), elliptic difference | g constant equal to 1 | norm(g(P)−g(Q)) = 0 ≤ Bρ(P−Q)/r; at P=Q RHS 0 | Translation and diagonal case consistent | Retain |
| 1.4(a), whole-circle and injective-exponent conditions | f=1+X at radius 1; repeated exponent 0 with coefficients 1,−1 | Circle maximum 2, coefficients 1; one sample z=−1 gives 0; repeated-exponent sum 0 everywhere but coefficient norm 1 | Both hypotheses exclude false variants | Retain |
| 1.4(a), zero radius and empty index | x=0; exponents 0 and 2; empty sum | Monomial values 1 and 0; f(0)=c₀; empty sum 0 and zero coefficient conclusions | Total powers and empty case consistent | Retain |
| 1.4(b), weight zero | d=0,c₀=1,m₀=1,A=1 | Coefficient bound 1 ≤ s²; monomial bound 1 ≤ s⁰W = 1 | Exponents and d=0 correct | Retain |
| 2.5, allowance and inverse | Bad prime 2,t=log 2; good prime 11; x=0 | A₂=2=norm₂(1/2); A₁₁=1 < norm₁₁(1/11)=11; norm(0)=0 so clear, but nonzero condition fails for TwoWay | Good and bad places, and zero, distinguished | Retain |
| 2.6, numerical exponents | ℓ=11,k=100; negative control k=99 | log d≈239.7895≤10000; log N≈7676.7306≤1000000; 100·99³−99⁴=970299>0 | k≥100 is needed for coin^100≤A(k⁴) | Retain |
| 2.6, good full-grid place | Relief 0 and p∉𝔅 | Coin=A(k³)=1, norm(N)=1; ρ(P)=1 for nonzero P∈G_N; coordinate upper bounds 1⁵=1 and 1¹¹=1 | Good-prime specialization agrees | Retain |
| 2.7, quadratic height and seed | ν(P)=Ce₁; centre 2Ce₁ with error ≤C | h(P)=C²,h(2P)=4C²; parallelogram at P=Q gives 4C²+0=2C²+2C²; seed height interval [C²,9C²] | Positive C and positive base rank give a nonzero seed | Retain |
| 2.7, level zero control | n=0 versus n=1 | 0P=0∈Γ for every P, so Γ₀=T²; n²N=n²h becomes 0=0 and yields no equality; at n=1 cancellation is valid | n≥1 is essential | Retain |
| 2.8, ratio and coefficient descent | d=5, i=0,2,3,4,5; r=2 | (5−i)+2a(i)+3b(i)=5 in all five cases; r^d=32, while r^i=1 at i=0; for d=0 a constant's values are its coefficient | Correct exponent; descent uses the infinite full level | Retain |
| 2.9(a), stability | S=ℚ, ℚ(i), ℚ(∛2) in ℂ | Degrees and fixer indices 1,2,3 respectively; first two stable, third sent to ℚ(ζ₃∛2), hence not stable | Finite index alone would not imply Galois | Retain |
| 2.9(c),(d), nonabelian and infinite cases | Identity homomorphism S₃→S₃; trivial group; infinite index | Kernel indices 6 and 1 divide 1·6 and 1·1; infinite index is 0 and every natural divides 0 | Argument does not need an abelian group | Retain |
| 2.9(e), radical kernel | H=Aut(ℂ),n=2,x=√2; empty I; x=0 | Ratios ±1 square to 1, kernel index 2 divides 2; empty product gives index 1 dividing 1; at x=0 ratio power is 0≠1 | Fixed roots and nonzero radicands correctly enforced | Retain |
| 3.10, smoothness and singular points | y²=x³+1 over 𝔽₅ and 𝔽₃ | Δ=−432≡3 mod 5, point count 6; Δ≡0 mod 3, (2,0) solves equation with both derivatives 0; 4 projective solutions but 3 nonsingular-group points | Smooth-pair guard necessary | Retain |
| 3.11, change direction | u=2,r=s=t=0 | (0,1/2) on y²=x³−x+1/4 maps to (0,4) on y²=x³−16x+16: 16=16; reversed coordinate gives 1/256≠16 | Direction and u³ correct | Retain |
| 3.12, chord and tangent | Chord on x³+17 above; tangent at (0,0) on x³−x | Derivative identity (−2+1)(−2−4)=6=12−1·6; at (0,0), first tangent equation 0=0 but second demands 0=−1 | Second equation excludes a false finite tangent | Retain |
| 3.13, image and naturality | ℚ→ℂ on y²=x³+1; rational scaling | (2,3) maps to (2,3), 9=8+1; (−∛2,i) satisfies −1=−2+1 but is not rational; conjugation changes i to −i; inverse scaling sends 4 to 4/8=1/2 | Image condition and inverse map agree | Retain |
| 3.14(a)–(c),(f), valuations | y²=x³+p over ℤ_p,p≥5; u=p⁻¹; unit-discriminant models | v(Δ)=v(−432p²)=2<12; scaled valuation 14; two good minimal equations have valuations 0=0 | Discriminant scaling and minimality threshold agree; general comparison uses no units 2,3 | Retain |
| 3.14(e), finite-field bound | All coefficient tuples over 𝔽₂,𝔽₃,𝔽₅, counting nonsingular affine points plus infinity | Min/max counts (1,5),(1,7),(2,10); upper bounds 5,7,11. On y²=x³ over 𝔽₅: 6 projective solutions, 5 group points | Positivity and bound survive singular curves and small characteristics | Retain |
| 4.15, local factors | y²=x³+1 at 5 and 7 | Counts 6,12; traces 0,−4; polynomials 1+5X²,1+4X+7X²; L₅(1)=5/6,L₇(1)=7/12 | Normalization correct | Retain |
| 4.16(a),(b), denominator and bad primes | Same curve,p=5,s=1; p=3 | Good denominator 6/5 versus wrong 26/25; at 3 local polynomial 1 cannot equal 1−aX+3X² for all X: X=1 forces a=3, X=1/3 forces a=1 | Factor p necessary; “nice” not automatic at bad primes | Retain |
| 4.16(c), sharp half-plane | p=5, s=1/2+iπ/(2log5) | 5·5^(−2s)=−1, denominator 0; θ₅=π/2 gives trace 2√5cosθ₅=0 | Boundary excluded correctly | Retain |
| 4.17(b),(d), exceptional primes | W:y²=x³+1 | Δ=−432=−2⁴3³; at 3 tr_W=1 but lp=1≠1−X+3X²; at 5 and 7 the claimed quadratics agree | Explicit excluded primes are necessary | Retain |
| 4.17(c), rank-zero branch | r=0; r=1 | 0≤rank always, empty independent family; disjunction's first clause true without r_e=0. For r=1, first clause false, hence r_e=1 and untwistedness required | Does not confuse zero requested rank with the positive rank of a base | Retain |

The finite-field computation enumerated the five coefficients and the affine pairs, checked the curve equation and its two partial derivatives, and added infinity once. It therefore tested the native point object, not all solutions indiscriminately. The rational chord and duplication computations used exact fractions. The bounds and proof routes were also read symbolically: tests alone were not used to certify them.

### Pinned libraries and ownership

The pins inspected are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Native definitions were read with their surrounding hypotheses. In particular, `Nonsingular` includes the equation and a nonzero partial derivative; `Affine.Point` includes infinity and nonsingular pairs even when the whole curve is singular. `HasGoodReduction` extends minimality and uses multiplicative valuation 1, which corresponds to additive valuation 0. `localPolynomial` is defined for every Weierstrass curve and uses natural cardinalities, with their infinite-cardinality junk values; its use here has the finite residue field 𝔽_p.

The following opened declarations provide the substantive interfaces, rather than merely matching a proposed name. Paths beginning with Mathlib or TauCeti refer to those pinned libraries.

| Use | Opened declaration and pinned file | Evidence |
| --- | --- | --- |
| Absolute values and dense norms | `AbsoluteValue`, Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:36; `IsNonarchimedean`, Mathlib/Algebra/Order/Ring/Basic.lean:108; `NormedField.exists_lt_norm_lt`, Mathlib/Analysis/Normed/Field/Basic.lean:295; `PadicComplex.denselyNormedField`, TauCeti/NumberTheory/Padics/Complex/Basic.lean:231 | The general-field parameter is not restricted to ℚ_p; norm density is a separate assumption supplied for ℂ and ℂ_p. |
| Native points and signs | `Nonsingular`, `equation_iff_nonsingular_of_Δ_ne_zero`, `map_nonsingular`, Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Basic.lean:211,243,292; `negY`, `Y_eq_of_X_eq`, `slope_of_X_ne`, `addX`, `addY`, Affine/Formula.lean:120,131,197,245,262; `neg_some`, `add_some`, `add_of_Y_ne`, `add_of_X_ne`, Affine/Point.lean:637,674,690,710 | Nonzero-point, slope-branch and discriminant hypotheses checked. |
| Short equation and finite point type | `WeierstrassCurve.shortCurve`, `instIsShortNFShortCurve`, TauCeti/AlgebraicGeometry/EllipticCurve/ShortWeierstrass.lean:110,134; `Δ_of_isShortNF`, Mathlib/AlgebraicGeometry/EllipticCurve/NormalForms.lean:216; `Affine.finite_point`, TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FinitePoint.lean:33 | Short curve and finiteness are already library objects; the design cites them. |
| Coordinate changes | `VariableChange`, `variableChange_Δ`, `map_variableChange`, Mathlib/AlgebraicGeometry/EllipticCurve/VariableChange.lean:57,218,305; `Affine.variableChange_equation`, `variableChange_nonsingular`, TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Formula/VariableChange.lean:145,206 | u is a unit; equation and nonsingularity comparison works over a commutative ring. |
| Change on point groups | `equivVariableChange`, `equivVariableChange_some`, `equivVariableChange_symm_some`, `addEquivVariableChange`, TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/VariableChange.lean:139,147,165,208; `pointEquivVariableChange`, `map_pointEquivVariableChange`, `map_pointEquivVariableChange_symm`:257,301,312 | Equivalence and additivity already exist; the latter naturality statements cover base change. |
| Transport | `mapAlong_id`, `mapAlong_surjective`, `mapAlongHom`, `mapAlongHom_injective`, `mapAlongAddEquiv`, TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/MapAlong.lean:137,165,243,256,269, with its `mapAlong` and composition definitions | Injective ring maps suffice for point transport; fields supply injectivity; bijective maps give the additive equivalence. |
| Minimality and reduction | `integralModel`, `variableChange_integral_of_u_integral`, `exists_isMinimal`, `minimal`, `reduction`, `HasGoodReduction`, Mathlib/AlgebraicGeometry/EllipticCurve/Reduction.lean:62,240,286,300,317,324 | These are the intended native notions, including the minimality argument required by reduction. |
| General minimal-model comparison | `isMinimal_of_exp_neg_twelve_lt_valuation_Δ`, `isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`, `exists_smul_eq_minimal`, `valuation_Δ_eq_of_isMinimal_smul`, `VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`, `exists_smul_reduction_eq_of_isMinimal_smul`, TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Basic.lean:183,211,240,301,463,479 | DVR and ellipticity/minimality hypotheses retained; no assumption that 2 or 3 is invertible. These supply 3.14(f). |
| Point counts | `variableChange_pointCount`, TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean:123; `hasse_bound`, HasseBound.lean:83 | The former counts projective solutions, including singular solutions. The native nonsingular-point comparison also follows from the point equivalence in 3.11, so the two counts were not identified on singular curves. Hasse is used only on elliptic reductions. |
| Rational integral short model | `exists_minimalPairModel`, TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean:341; `Module.le_rank_iff`, Mathlib/LinearAlgebra/Dimension/Basic.lean:146 | The model theorem assumes ellipticity; the rank theorem gives an independent Fin r family, including the empty family. |
| Local polynomial and residue field | `localPolynomial`, Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean:43; `PadicInt.residueField`, Mathlib/NumberTheory/Padics/RingHoms.lean:348 | The polynomial's four reduction cases agree with 4.15. |
| Good primes and local factors | `HasGoodReductionAt`, `hasGoodReductionAt_smul`, `hasGoodReductionAt_baseChange_of_not_dvd`, TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/GoodPrimes.lean:66,77,162; `localPolynomial_eq_of_hasGoodReduction`, `localPolynomial_eq_of_not_hasGoodReduction`, LocalPolynomial.lean:194,205 | The condition p∤Δ supplies good reduction without an added p≥5 restriction. |
| Frobenius angle | `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul`, TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.lean:75,98,127 | The angle factorization supplies the stronger open half-plane; its use retains good reduction. |
| Fixed fields and kernels | `FixedPoints.finrank_eq_card`, Mathlib/FieldTheory/Fixed.lean:342; `IsGalois.of_fixed_field`, `IntermediateField.fixingSubgroup`, Mathlib/FieldTheory/Galois/Basic.lean:91,226; `Subgroup.index_ker`, `relIndex_mul_index`, Mathlib/GroupTheory/Index.lean:286,106; `card_subgroup_dvd_card`, Mathlib/GroupTheory/Coset/Card.lean:75 | Finite faithful action is supplied by the restriction image, not assumed of the whole automorphism group. |
| Fixed elements in an algebraically closed field | `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean:175 | The base must be perfect; every subfield of ℂ is of characteristic zero, so this applies. |
| Roots and coefficient comparisons | `Complex.isPrimitiveRoot_exp`, `Complex.card_rootsOfUnity`, Mathlib/RingTheory/RootsOfUnity/Complex.lean:95,132; `Complex.norm_le_of_forall_mem_frontier_norm_le`, Mathlib/Analysis/Complex/AbsMax.lean:404; `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq`, TauCeti/Analysis/Complex/PowerSeries/MultiIndex.lean:126; `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm`, TauCeti/RingTheory/MvPowerSeries/TateAlgebra/MaximumModulus.lean:129 | The root count is used with n≥1. The complex declaration concerns a homogeneous multilinear term, so it is a comparison input, not literally the univariate inhomogeneous statement. The direct finite Fourier argument in 1.4 supplies that statement. |
| Formal-group comparison | `formalPointFiltration`, `mem_formalPointFiltration_iff_valuation_xCoord`, TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean:70,125 | This is a comparison at completions of height-one primes, with k≥1. It is not substituted for the general-field parameter theorem. |

The duplication search used the objects as well as their names: native short curves and nonsingular points, coordinate changes, integral minimal models, fixed fields, polynomial coefficient bounds, sampling and local factors. The general native constructions are assigned to their pinned owners. The retained new material concerns the theta model, the explicit constants and the comparisons with that model. No second copy of this roadmap was found on main, and no open-head ownership conflict was verified.

### Roadmap citations and order

The supplier scopes and quoted sections were read, rather than inferred from their names. Main was at 41ded93226f8a887dd0b39c1b2eb177c40bcc2dd when the section check and final library checks ran. The following records the resolved substantive citations and the two inspection limits.

| Supplier or comparison | Sections opened | What they provide |
| --- | --- | --- |
| EllipticCurveEnvironments, pull request 9292, head 597216f | 1.1,1.3,2.5–2.7,3.8–3.10,4.11–4.14 | Torus and torsion grids, a parameterized Hamel projection, theta spaces and factorization, chord coordinates, places, positive-rank bases, full levels, adequate fields, environments, matching and the conditional existence statement. In `TauCetiRoadmap/EllipticCurveEnvironments/README.md`, 4.13 begins at line 383 and 4.14 at line 407; 4.14(d), line 415, is a hypothesis, not a theorem proved there. |
| EllipticCurveEnvironmentsPartII | Target record for 1.1,1.3,1.6,2.7,2.7a,2.8,3.11,4.14,4.15 | Intended disc, weight, basis and metric contracts are recorded; design-head verification is unavailable. R02 is independently refuted by Part III's own definitions and the source, not by assuming a supplier statement. |
| LocalDifferentsThroughEmbeddings | Target record for 1.1,1.2,4.10 | Intended fixed-field and place contracts are recorded; design-head verification is unavailable. The crucial fixed-element assertion also has the direct pinned provider above. |
| RankAndOrderOfVanishing, pull request 7620, head 12317da | Conventions,2.1,2.2,5.1–5.3 | Local polynomial, rank, L-function characterization, RB, ZF, radial statement and arithmetic joint statement. Part III imports their meanings. |
| ZerosOfEllipticLFunctions, pull request 7622, head a88d793 | 1.3,2.1,2.2 | Same local polynomial, completion with its level and sign, and RH/zero-free comparison. |
| EllipticCurves on main | 1.10,4.1,4.2, Layers 3 and 8 | Formal group and reduction filtration, local reduction, Hasse and minimal-pair models. The general coordinate and minimal-model infrastructure remains here and in its pinned realization. |
| HeightsRationalPointsAndObstructions on main | 1.16,1.18 | Formal-logarithm radius and prime-to-p torsion specialization; their hypotheses are not silently used to narrow 1.1a. |
| RestrictedPowerSeries on main | 1.2,2.4 | Rescaling radii and the maximum principle at roots of unity; 1.4 states the finite-polynomial application and retains the x=0 case. |
| HyperellipticCurves and EllipticCurveModularity on main | 3.3 and R29.4 respectively | Comparison with integral changes of genus-one models and transported minimal equations; neither replaces the native point-group interface. |
| EllipticCurvePeriodsAndModularParametrizations on main | 3.2 | The global Euler-product half-plane comparison; Part III's claim is about a single local factor on a larger half-plane. |
| DeligneWeightsAndPurity, revision in pull request 9167 | 0.20(vii), `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, lines 424–430 | Perfect-subfield fixed elements. This numbered addition is supplied by GlobalAndLocalRegisters. Part III explicitly names that addition in its route and contract, and uses the pinned `mem_range_algebraMap_iff_fixed` as its actual proof input. |

The sole open-revision overlap was checked: the README names GlobalAndLocalRegisters' addition of DeligneWeightsAndPurity §0.20, so it does not silently present that number as a section already on main. No dropped cited id, conflicting Part III head or shared new addition id was verified. The other closest scopes were also read: ExplicitConsequencesOfAbc concerns discriminant/conductor and Szpiro-type consequences; GenusOneCurvesAndJacobians concerns genus-one models, Jacobians and torsors. EllipticLegendreCharacterInterfaces' main scope, `TauCetiRoadmap/EllipticLegendreCharacterInterfaces/README.md`, lines 610–618, assigns Legendre coefficient models and character-sum/twist identities to that roadmap and leaves general local factors to their owners.

Overlap check: read EllipticCurveEnvironments, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, ExplicitConsequencesOfAbc, EllipticLegendreCharacterInterfaces, GenusOneCurvesAndJacobians and EllipticCurves; theta carriers and environments are owned by EllipticCurveEnvironments, global analytic predicates by RankAndOrderOfVanishing and ZerosOfEllipticLFunctions, native elliptic/reduction infrastructure by EllipticCurves and the pinned libraries, Legendre specializations by EllipticLegendreCharacterInterfaces, and genus-one torsors/Jacobians by GenusOneCurvesAndJacobians. No additional shared object with ExplicitConsequencesOfAbc was identified.

The dependency command returned:

```text
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs line and its layer's dependency list was read. The forward edge 1.1 → 1.1a is explicit and not cyclic; 1.1a uses the base chord and Part II disc inputs, not 1.1 as its proof. No unlisted `gap:` token or “must provide” contract was found. The empty planned-additions list calls for no supplier unit at this stage. The mechanical success does not certify the unavailable supplier designs noted below.

### Headlines, downstream use and Lean

The four Summary headlines are local parameter and torsion separation, sampling, the circle coefficient bound, and conditional environments for every rational elliptic curve. The README states them in 1.1/1.1a, 1.2, 1.4(a) and 4.17(c), respectively; R01 concerns the Summary's formulation of the first. The field-of-coefficients result in 2.8 is also a substantial downstream endpoint. These are not algorithms or tables of proposed API lemmas.

This is a design review: there is no `Suggested.lean` acceptance file under review. Elaboration: **not available (this lane does not elaborate)**. Accordingly, one-tactic padding probes, expanded-binder `#check` probes, import checks and missing-statable-headline findings against a Lean file do not apply here. No Lean command was run, and no successful elaboration is claimed. The formal-source declaration names in plain type are locators; the backticked mathematical names attributed to the libraries were resolved as library names, not mistaken for promised declarations of this design.

Downstream use: conditional environments for every elliptic E/ℚ, 7 clauses: fixed β and existence hypothesis → EllipticCurveEnvironments 1.3(a),4.14(d); elliptic E and admissible integral short model → 4.17(a) and pinned `exists_minimalPairModel`; r≤rank and independent family → 4.15(a),3.11 and `Module.le_rank_iff`; environment at β → EllipticCurveEnvironments 4.13(c),4.14(d); zero-rank/untwisted disjunction → its 4.14(b); almost-all local polynomial identity → 4.17(b),(d),3.14; angle identity and integral trace → 4.16(b),4.17(c), EllipticCurveEnvironments 4.11(b),4.14(a),(b).

Downstream use: quantitative sampling and polynomial coefficients, 7 clauses: theta section and its degree/label → EllipticCurveEnvironments 2.5; disc and weight → Part II's recorded 2.7,4.15 contracts, whose designs remain unverified; strict finite sample count and separation → 1.2(a),(b); common bound at samples → 1.2(b); factor R(s³L)^d⁺ at every point → 1.2(b); polynomial with distinct natural exponents and whole-circle bound → 1.4(a); individual coefficient bound → 1.4(a), with its direct root-of-unity averaging route and pinned complex/ultrametric comparison inputs.

Downstream use: coefficients of a job lie in its field, 6 clauses: job and field S_k → EllipticCurveEnvironments 4.13(c); full group Γ_N and its field-valued coordinates → its 4.13(d); infinitely many seeds → 2.7; monomials and injectivity → Part II's recorded 1.6 contract, design unverified; equality from d+1 distinct points → EllipticCurveEnvironments 2.7(b); fixed coefficients imply membership in S_k → 2.8 using EllipticCurveEnvironments 4.13(d) and pinned `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`.

### Fidelity to the filed text

All eighteen numbered sections of the filed text, board issue 42589, were compared. The rows below refer to that filed text by its section, not to a substitute source statement. T1 statements retain their status; §17(c) remains T1 given the existence hypothesis, as filed. Existing library constructions are carried by explicit citations, and the named generalizations remain additional clauses alongside the filed forms.

| Filed section, board issue 42589 | Design location | Result |
| --- | --- | --- |
| §1, local parameter | 1.1; key-identity route in 1.1a | Statements reworded without changed quantifiers; route `corrected: F02`, with nonzero y,v,Y before division. |
| §2, sampling | 1.2 | Same constants, strict counts and filling conditions. |
| §3, rim and Schwarz | 1.3 | Reworded; density and standard-place Schwarz have their separate scopes. Corrected label C01 does not change the filed construction. |
| §4, coefficients | 1.4 | Same two bounds and monomial bound. Cited native complex and restricted-series inputs carry the comparison; no forbidden roadmap is used as supplier. |
| §5, relief and allowances | 2.5 | Same definitions and inequalities. |
| §6, coins and grid | 2.6 | Same numerical powers and nonzero guards. |
| §7, heights | 2.7 | Same level condition, seed bounds and infinitude. |
| §8, coefficient field | 2.8 | Same full-level quantifier and ratio exponent. |
| §9, fixed fields | 2.9 | Same stable-field, kernel and radical statements; GlobalAndLocalRegisters' fixed-field addition is identified at its current section number, with the direct pinned provider. |
| §10, short curve | 3.10 | Cited native short curve and nonsingularity, with the comparison retained. |
| §11, changes | 3.11 | Cited pinned coordinate and point equivalences, which also supply the stronger nonelliptic form already described as known in the filing. |
| §12, chords | 3.12 | Same two equations, signs, derivative identity and point-count convention. |
| §13, transport | 3.13 | Cited native maps and naturality, with the image criterion retained. |
| §14, reduction | 3.14(a)–(e) | Filed forms retained; (f) additionally removes the assumptions on 2 and 3, as the pinned general comparison permits. |
| §15, arithmetic notions | 4.15 | Cited owners and explicit local factor; no global theorem substituted for these definitions. |
| §16, local factors | 4.16(a),(b) | Filed closed half-plane retained; (c) additionally supplies the larger open half-plane and good-prime angle. |
| §17, short models and environments | 4.17(a)–(c) | Same hypothesis, rank disjunction and almost-all-primes conclusion; (d) additionally specifies primes not dividing Δ. |
| §18, manuscript comparison | Relation to the manuscripts | Moved and reworded; all eight comparisons and the absence of discriminant/Minkowski material retained with the corresponding public locators. |

Filed text: 18 sections compared; departures: none.

## Beyond the filed text

The four stated additions are 1.1a (general nonarchimedean fields, including singular curves), 3.14(f) (all residue characteristics), 4.16(c) (Re s > 1/2 and the Frobenius angle) and 4.17(d) (every prime not dividing Δ). The design also supplies convention witnesses, additional negative controls, ownership comparisons and precise supplier lists. The two repairs add characteristic-two and zero-denominator controls. These additions were checked as mathematics in their own right; R01 and R02 concern new summary/contract wording, not fidelity departures.

The general-field parameter uses only the short equation, native chord identities, coefficient bounds and the disc law. Its proof neither divides by 2 or 3 nor assumes a nonsingular whole curve. The reduction extension uses pinned integral changes between minimal models; the local-factor extension uses Frobenius factorization and the linear bad-prime factors; the explicit exceptional set uses good reduction at p∤Δ and invariance under rational changes. None selects a special route's “good primes” in place of the general theorem.

Source independence: 31 passages compared with 3 sources: 18 target locator blocks, five detailed routes (1.1a,1.2,2.6,2.8,3.12) and eight manuscript comparisons. No copied expressive passage, table or figure was found. Largest share OAI26lib, 18 of 29 locator occurrences, counting a source once per target locator block or manuscript-comparison occurrence and excluding bibliography/convention mentions. Its formal-module organization was compared: parameter → sampling → Schwarz → coefficients is forced by the stated needs; the four layers group the required local estimates, job arithmetic, native point interfaces and final local-factor/environment comparison, rather than reproduce a manuscript chapter sequence.

Research link: The README connects these estimates and interfaces to OpenAI's 2026 rank, completed-L-function zero and Tate–Shafarevich programmes. OAI26BSD §3.2 and OAI26TSF §2.2 supply the manuscript comparisons; OAI26lib carries the precise local statements. This review checks these inputs, not the programmes' global conclusions.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the OpenAI 2026 manuscripts are the identified sources, not refereed venues.

## Not verifiable

- EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings: target records were readable, but their design READMEs were not present in the supplied main/open-head/board material. Their section-level delivery cannot be certified from a target record. The previous explanation of Part II's stage is not contradicted by the available files.
- Lean elaboration and one-tactic probes: not available (this lane does not elaborate). This design has no `Suggested.lean` under review. The external formal library was read as source; it was not rebuilt, and no independent global proof audit is claimed.
- The reviewed material does not identify the design author's personal identity sufficiently to compare it with manuscript authorship. Scope is assessed under the explicit maintainers' decision covering the identified OpenAI development.
- No source-text access request remains. No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f15e55f2face544998150c0335e770cf07c3b477", "job": "REV-DESIGN-EllipticCurveEnvironmentsPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
