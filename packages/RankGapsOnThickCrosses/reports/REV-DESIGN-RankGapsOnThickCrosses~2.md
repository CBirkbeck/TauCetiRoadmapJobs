<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40878#issuecomment-7905411332 -->
Review (codex) of 3064d1e

Verdict: needs_changes

**Source independence:** 22 passages compared with 5 sources, including the 15 sampled targets and seven additional passages in §§0.2, 0.3, 0.4, 1.4, 2.1, 2.6 and 4.2; no copied expressive prose or reused tables found. Largest share: OAI26lib, 34 of 49 source mentions in the numbered targets' locator paragraphs. Its module families and the OAI26TCD contents were compared with the roadmap: independent grouping, with the order constrained by the explicit dependencies through §§1.3→2.8→2.9→4.1, 0.4→0.5→5.1, and 6.1→6.2→6.3→7.1.

**Research link:** OpenAI (2026), OAI26TCD §§3–7 and the OAI26lib master file, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies the uniform regularity and rank-one machinery used in that research program; this connection is stated in the sources, not inferred from background citations alone.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and estimates. The field is algebraic geometry; the formal source supplies boards, twisted bundles, regular alphabets and the threshold. Native scheme, line-bundle and coherent-cohomology APIs give contact with the pinned library. The published-mathematics and importance/fit exceptions are covered for these targets.

1. **F01** (P2) The bridge includes varying-rank modules which its matrix presentations cannot represent

   The headline bridge promises an equivalence with a larger category than §2.3 constructs. In `packages/RankGapsOnThickCrosses/design/README.md`, lines 15–16 omit “constant rank”, although §2.7(ii), lines 983–984, includes it; `packages/RankGapsOnThickCrosses/design/plan.json`, line 700, repeats the larger claim. Take `X = Spec k ⊔ Spec k`, `n = 1`, `g = 1`, and weight zero. The locally free module with ranks `(1,2)` is on the stated target side. A presentation indexed by one finite set `I` has ranks `(#I,#I)`, so none represents it. This is also why the route's assertion “Both sides are stacks for the étale topology” (README line 1008) is false for the category of all globally constant-rank objects: ranks 1 and 2 on the two disjoint opens give descent data without an object in that category. LIE08 Definition 3.1.1.1 and Remark 3.1.1.2 impose the inertial weight, not global constancy of rank; OAI26lib, `Gerbes/Model.lean`, lines 27 and 69–75, uses one fixed finite index type.

   Add “of finite constant rank” to the headline and plan, as the detailed theorem already does. In the route, perform descent separately for each fixed rank, or perform it in the ambient stack of locally free modules and then restrict to constant-rank objects. On the disjoint-union example the corrected theorem excludes `(1,2)` and includes `(r,r)`; it requires no connectedness restriction on `X`.

2. **F02** (P2) The vacuum route needs explicit uniform cohomological detection statements

   An implementer cannot recover the two evaluation-good conditions from the stated prerequisites without proving additional uniform theorems. In §6.3, README lines 1648–1650 say that `H¹` is detected by coordinate powers and the Frobenius cover, but the needs at line 1661 provide no such statement: §0.5 is negative vanishing, §0.6 is a divisor filtration, §0.8 is Frobenius, and §§6.1–6.2 concern sections and evaluation. The source makes these extra inputs explicit: OAI26lib, `CoherentSheaves/LineDetect.lean`, `line_detect_thick`, lines 60–66, and `CoherentSheaves/FiniteDetect.lean`, `cover_detect_thick`, lines 87–92; `UniformRankGap/Vacuum.lean`, lines 77–103, uses them. They assert an eventual thickness bound uniform over bounded bundles with the prescribed ambient cohomology vanishing, for multiplication by a generating family and for pullback by a finite flat surjection, respectively.

   State these general detection results, with the bound chosen before the bundle, and cite them from §6.3. They can be derived through the locally split section or unit map, its vector-bundle cokernel, and §0.5; that intermediate argument needs to be stated, rather than replaced by the word “detected”. This is substantive even for `X = ℙ²`, `M = O`: `H¹(X,O) = 0`, whereas on a divisor of degree 4, `h¹(O_{4D}) = h²(O(−4)) = 3` when `D` is a line. Ambient vanishing alone therefore does not dispose of the restriction group. The source's detection theorem applies to that nonzero group; it is not another instance of its vanishing.

3. **F03** (P2) The proposed iterate proof applies the tensor bound to two potentially non-locally-free modules

   The uniform bound itself has a source, but the route given for it does not follow from the preceding API in its stated generality. In §0.4(e), README lines 341–344, the recurrence for `ω_{Q^n}` is deduced from `ω_Q ⊗ Q^*ω_{Q^{n−1}}`. The tensor rule in §0.4(c) requires a locally free factor. Section 0.1 only makes `ω_f` coherent, and its own rank-three algebra Check correctly demonstrates that it need not be locally free.

   Both factors can fail this requirement even for an endomorphism allowed by §0.4(e). Let `A = k[s,t]/(s,t)²`, and put `X = ℙ¹_k ⊔ ℙ¹_A ⊔ ℙ¹_{A⊗_k A}`. Map the first component to itself, the second to the first, and the third to the second, using the coefficient projections and a degree-two finite flat map of projective lines. With `L = O(1)` componentwise, this is finite flat and `Q^*L = L²`. At the generic artinian point of the third component, the two factors, up to invertible twists, are `A ⊗ D(A)` and `D(A) ⊗ A`, where `D(A) = Hom_k(A,k)`. Each has length 9 and needs two generators over the length-nine local algebra `A ⊗ A`; a free module of that length has rank one and needs one generator. Thus neither is an eligible locally free factor.

   Replace the recurrence for dualizing modules by iteration of the single-map bundle bound. OAI26lib, `CoherentSheaves/BoundPush.lean`, `regular_push_dual` and `bound_push`, lines 55–114, obtains the single-map bound using the exact functor `M ↦ (f_*M^∨)^∨` on vector bundles. `CoherentSheaves/IterBound.lean`, `bound_iter`, lines 22–43, iterates it with a uniform constant `2C`. This repair applies to the example above and preserves the general finite-flat statement; no Gorenstein hypothesis is necessary.

4. **F04** (P2) The locator in §0.1 does not support its finite-duality assertions

   The duality and composition formulas in §0.1, README lines 143–148, have no supporting result at their recorded locator. Line 161 names OAI26lib, `CoherentSheaves/BoundPush.lean`, `Regular.fwd` and `Map.IsPush.regular_iff`. Reading those declarations, lines 32–45, gives only the transport of regularity through affine pushforward. The rest of that file, lines 55–114, proves dual regularity bounds by an exact-functor argument; it neither defines `ω_f` nor states the displayed duality or composition isomorphisms. The cited SchemeAndStackFoundations §0.4 supplies quasi-coherent pushforward, not these duality formulas.

   Keep the finite-duality statements, but give a locator which actually supports them, or an explicit derivation using the finite-projective Hom identities and the affine equivalence. If using the relative-duality supplier in SchemeAndStackFoundations §2.20, identify the precise result and account for its noetherian hypotheses; §0.1 currently asserts the formulas without them. The algebra Check is sound: for `A = k[s,t]/(s,t)²`, `dim_k D(A) = 3` and `dim_k D(A)/𝔪D(A) = 2`, whereas `dim_k A/𝔪 = 1`. It verifies the need for `ω_f`, but it is not a source for the general formulas.

5. **F05** (P2) The identity can be contractive on a general flag

   The repair excludes exponent zero correctly for surfaces, but §1.3 defines tilts on an arbitrary flag (README line 647) and then states without that restriction that “`T^0`, the identity, is not” contractive (line 677). The corresponding Check in `plan.json`, lines 477–479, has the same issue. On `X = Spec k`, take both line bundles trivial, `x = y = 1`, `w = 0`, and all marks zero. This satisfies §1.1; the identity has scale 1, rank 1, and all the stated tilt compatibilities. The only maximal ideal is zero, so its image is `0 ⊆ 0² = 0`: the identity is contractive by the definition at lines 655–656. There are no marked points to obstruct it.

   Qualify only the negative assertion and its Check by “on a panel”, or by an explicit positive-dimensional smooth hypothesis. For a panel's smooth closed point, a local parameter has nonzero image in `𝔪/𝔪²`, so the identity is not contractive. Keep the general composition assertion and the positive-iterate assertion. The formal source's setting is a panel, not an arbitrary flag: OAI26lib, `SurfaceFlags/Board.lean`, `Panel.Tilt`.

**Summary.** Changes are needed for five findings: the bridge overstates its rank range, the vacuum proof leaves its uniform detection inputs unstated, the iterate-bound route exceeds its tensor hypothesis, the finite-duality locator does not support that claim, and the identity assertion is false for general flags. Ten earlier findings are repaired; the positive-iterate repair is correct but its accompanying negative assertion still needs a qualification. There are no small corrections or format notes.

## Verified sound

The review read all 37 numbered targets, their Checks and needs, the plan, and the manifest. The fifteen seeded targets were compared with the source files listed below. No locator was explicitly marked unverified in the current design. The eleven earlier findings were checked individually; the table below records ten repairs and one partial repair. None was marked not actionable by the repair report. There were no maintainer notes to adjudicate.

### Earlier findings and the corrected passages

All quoted passages in this table are from `packages/RankGapsOnThickCrosses/design/README.md`, not quotations from a source.

| Earlier item | Status | Current passage and verification |
|---|---|---|
| F01, geometric points and inseparable lifts | repaired | §0.2 requires algebraically closed fields; §0.3 uses “algebraically closed” in `P(X)`; §2.10 compares via `P(X) ∪ P′`. For the purely inseparable degree-three field extension, the algebraically closed fibre has one point and stalk `ℤ`, whereas the old same-field lift set was empty. Native étale points still accept these fields. |
| F02, thick-curve rank | repaired | §1.3, lines 670–673: “of rank `r²` at every point, as a base change of `T`.” The four-element basis in characteristic 2 gives rank 4; the reduced curve map has rank 2. §§3.3 and 7.2 use the square consistently. |
| F03, readiness monotonicity | repaired | §2.6, lines 934–936: “when `L` is globally generated, readiness is monotone too”. On an elliptic curve `O(P)` is not generated at `P`; `O` is ready at 0 and not at 1. On a panel the given three sections generate `H`. |
| F04, zero iterates | partly repaired | §1.3 now says “`e ≥ 1` when `T` is”; §1.4 separates `e = 0` and requires nonempty smooth relative dimension 2 for its Frobenius statement. These changes fix the former iterate claim. The following unconditional assertion that the identity is not contractive still fails on a zero-dimensional flag: R05. |
| F05, descent of infinitely many marks | repaired | §1.4 restricts the model to “the marks with `i < d`” and the `2d` sections. Arbitrary marks outside that finite range no longer have to descend. An unbounded sequence of finite-field degrees cannot be contained in one finite field; a finite set can. |
| F06, bounds for unbalanced looms | repaired | The overview says “whose balanced products, which are neutral, have the same bound on `X`”; §4.2 gives individual shore bounds and balanced loom bounds separately. The one-letter nonzero-weight loom is excluded from the latter. |
| F07, vacuous threshold | repaired | The overview now bounds “`A ⊗ B`, which is neutral”, and asks for neutral `E,F` with nonzero sections and bounded restrictions. §5.1 retains the matrix product equality on the same product index. It does not impose neutrality on a positive-rank bundle of nontrivial charge. |
| F08, normalization at rank zero | repaired | §6.3, lines 1615–1618, specifies zero for rank-zero normalized dimensions; §7.1 has the empty-index Check. The slot and graph expressions then have values `0 ≤ 0`. The positive-density reservoir used for a vacuum has positive rank when required. |
| F09, imperfect-field Frobenius ranks | repaired | The affected Checks now say “perfect field” (including §§0.4, 0.8, 1.3, 3.2 and 7.2). Over `𝔽₂(s)`, the affine-line absolute Frobenius has rank 4, not 2; the surface has rank 8, not 4. These are no longer asserted to be the perfect-field examples. |
| F10, Brauer group of projective space | repaired | The Layer 5 example now says “over an algebraically closed field”. Over `𝔽₃((t))`, the quaternion class `(2,t)` is nonzero and remains nonzero on `ℙ²` because a rational point splits pullback; that counterexample is excluded. |
| F11, nonexistent continuations | repaired | The overview calls them “proposed continuations”; the downstream descriptions and plan's consumers use proposed status rather than claiming existing suppliers. No needs edge points to them. |
| C01, vacuum versus distinguished row | repaired | §7.1 uses `V` for the vacuum and `E₀` for the distinguished row. The pair warp compares `V(T) ⊗ V(T)` with `E₀(T) ⊗ Eᵢ(T)`, rather than conflating them. |

### Source sample

The formal source is OAI26lib at the manifest revision `25d68c071b4859f800ddbe07a3d51f37830104d2`. Its locators are file/declaration locators, not printed pages. The manuscript's printed page numbers were distinguished from extraction page markers. The sources were read from the existing cache or obtained through the sources service from the author's repository; no source text was copied into the package.

| Target | Source read at its locator | Result of comparing hypotheses and conclusion |
|---|---|---|
| 0.1 Direct images | OAI26lib `CoherentSheaves/BoundPush.lean`, `Map.IsPush.regular_iff`, `Regular.fwd`, lines 32–45; native pushforward declarations below | Affine cohomology, projection formula and finite-flat local freeness agree with the native APIs. The duality addition has the unsupported locator recorded in R04. |
| 0.5 Negative vanishing | OAI26lib `CoherentSheaves/Negative.lean`, lines 67–94 | The pure Cohen–Macaulay, proper, ample hypotheses and degrees strictly below the dimension are retained. The bound is uniform over bounded vector bundles. |
| 0.7 Diagonal | OAI26lib `Gerbes/ClassSlab.lean`, lines 33–43, and `Gerbes/ClassTrade.lean`; native universal-injectivity diagonal criterion | The source's finite-flat application is narrower. The README supplies a valid general derivation from separatedness, local finite type, and universal injectivity: the finitely generated diagonal ideal lies in the nilradical. The noetherian global nilpotence qualification is retained. |
| 0.9 Top cohomology and Euler characteristics | OAI26lib `CoherentSheaves/SubframeEuler.lean`, lines 30–65 | The source treats its projective vector-bundle setting. The README's extension to the stated proper coherent situation follows from its named vanishing theorem and the long exact sequence; on curves the equal-rank quotient is zero-dimensional. |
| 1.2 Flags, split flags, panels | OAI26lib `SurfaceFlags/Spec.lean`, `BFlag.Over`, `BFlag.Split`, `BFlag.Surface`, `Panel`, lines 53–76; OAI26TCD Definition 3.5, printed p. 19 | Degree, flatness, integrality, dimension and the finite set of marked sections agree. The conic example has degree 4, not 2. |
| 1.3 Tilts and boards | OAI26lib `SurfaceFlags/Board.lean`, `Panel.Tilt` and its iterate API, lines 35–77 | Scale and thickening rank agree after repair. The README generalizes to flags and carries over an identity assertion that needs the panel hypothesis: R05. |
| 2.3 Twisted bundles | OAI26lib `Gerbes/TB.lean`, lines 25–79, and `Gerbes/Model.lean`, lines 27–107 | Matrix cocycle order, constant finite index, neutral bundle construction, morphisms and inverse-transpose dual match. These presentations have globally constant rank. |
| 2.5 Direct images of classes | OAI26lib `Gerbes/ClassDirect.lean`, lines 28–39, and `Gerbes/ClassPush.lean`, lines 58–110 | The charge compatibility, surjectivity/nonempty qualifications, rank multiplication, composition, base change and projection formula are retained. |
| 2.7 Bridge | OAI26lib `Gerbes/AbsClass.lean`, lines 29–38 and 81–98; LIE08 Definition 3.1.1.1, Remark 3.1.1.2 and Lemma 3.1.1.12 | Weight, change of band and cocycle sign agree. The primitive-root coefficient identification in the formal source is qualified in the README. The source does not justify omitting constant rank from the matrix-model headline, nor the stated descent route: R01. |
| 3.1 Regularity, applied | OAI26lib `Gerbes/ClassBound.lean`, lines 31–63; `CoherentSheaves/BoundPush.lean`, lines 106–114; `CoherentSheaves/IterBound.lean`, lines 22–43 | The bundle-level bounds, nonempty tensor-family restriction and uniform iterate theorem are supported. Their proposed foundational proof route still needs R03. |
| 4.1 Regularisation | OAI26lib `UniformRankGap/Approx.lean`, `Batch`, `finite_pool`, regularity result, lines 247–251, 283–305, 325–336 | Quantifier order and eventual cubic allowance agree: the constant is fixed before sufficiently large row length. Balanced products and shore bounds remain distinct. |
| 5.1 Rank-one threshold | OAI26lib `BrauerRestriction/RankOne.lean`, lines 34–58, and `RankOneProof.lean`, lines 49–80 | The surface/divisor dimension, Cohen–Macaulay, opposite-charge, matrix equality, nonzero-section and bound hypotheses are present in the detailed target. The proof uses negative vanishing on both `X` and `D`, with the same bound before the bundles. |
| 6.1 Pools, evaluation, reservoirs | OAI26lib `UniformRankGap/Reservoir.lean`, lines 35–40; `EvalComplete.lean`, lines 29–32; `EvalEventual.lean`, lines 35–37 | Evaluation-completeness is stronger than global generation. The two cohomology vanishings and density inequality are retained. |
| 6.3 Shadows and vacuum | OAI26lib `ThickenedCross/GapData.lean`, `nh`, `neuler`, `VacuumBase`; `EvaluationRecovery/Eval.lean`, lines 33–70; `UniformRankGap/Vacuum.lean`, lines 35–39 and 77–125; `ShadowVac.lean` | The totalized rank-zero normalization and the eventual order of `A,C` agree. The source has the missing detection inputs isolated explicitly: R02. |
| 7.2 Slot and graph comparisons | OAI26lib `UniformRankGap/ShoreEuler.lean`, lines 29–47; `Shift.lean`, lines 31–43; `MotionCompare.lean`, lines 51–58; `TiltPush.lean` | The thick-curve Euler sign, tilt rank-square normalization, and directions of the inequalities agree. Their use of vacuum data inherits R02, rather than proving detection itself. |

### Adversarial computations

These rows cover the sample, all four headline theorems, the findings, and the repaired patterns. A successful instance is a check, not a proof of the general assertion. The unchanged portions of the earlier pass were relied upon only for its rows with actual computed values; the remaining passages were read again.

| Statement | Instances tried | Computed values on the two sides | Result | Change |
|---|---|---|---|---|
| 0.1 fibre/rank | Split degree-two cover; rank-three bundle on each sheet | Push rank `3+3=6`; degree-times-rank `2·3=6` | agrees | none |
| 0.1 duality | `A=k[s,t]/(s,t)²`; dual numbers | `dim D(A)=3=dim A`, but minimal generators `2 ≠ 1`; for dual numbers both are 1 | Check sound; citation missing | R04 |
| 0.2–0.3 radicial lifts | `k=𝔽₃(t)^sep`, `k′=k(t^(1/3))`, then algebraic closure `Ω` | Over `k`: lifts 0, constant-sheaf stalk `ℤ`; over `Ω`: fibre `Ω[u]/(u−a)³`, one point, product `ℤ=ℤ` | repaired | none |
| 0.3 torsion cochains | Same radicial map, algebraically closed point family | Exactly one lift per point; pullback is reindexing by a bijection, kernel on `μ₂` is `{1}` | repaired | none |
| 0.4 uniform push | `ℙ¹`, perfect characteristic 2, Frobenius and `O(1)` | Push rank 2, `χ=2`, `h¹((F_*O(1))(−1))=h¹(O(−1))=0`; splitting `O⊕O` has the same values | agrees | none |
| 0.4 iterate route | Three-component nilpotent example in R03 | Each relevant dualizing factor has length 9 and 2 minimal generators; a length-nine free module has 1 | tensor hypothesis unavailable | R03 |
| 0.4 iteration repaired route | Single-map error `C`, `q=2`; induction allowance `2C` | Induction needs `2d+2C≤2(d+C)`, equality; the new bound is `d+C+C=d+2C` | uniform constant works | R03 |
| 0.5 negative vanishing | `ℙ²`, `O`, bound `b=−2`, choose `C=3`, `n≤−1` | `h⁰(O(n))=h¹(O(n))=0`; at `n=−3`, excluded top group `h²=1` | strict degree cutoff necessary and present | none |
| 0.6 thickening sign | Double line in `ℙ²` | `χ(O_D)+χ(O_D(−1))=1+0=1`; wrong positive twist gives `1+2=3` | correct negative sign | none |
| 0.7 diagonal | Frobenius on affine line, characteristic 2; split double cover | Diagonal generator `ε` has `ε²=0`, `ε≠0`; split-cover diagonal has 2 points versus 4 in the product | nilpotence and radicial condition tested | none |
| 0.8 absolute Frobenius | `𝔸¹`, perfect char. 2 versus `𝔽₂(s)` | Ranks `2` versus `4`, basis in latter `1,s,t,st`; on a surface `4` versus `8` | perfect-field qualification repaired | none |
| 0.9 injection and Euler | `O(−2) → O` on `ℙ¹` with length-two quotient | Top dimensions `1≥0`; Euler characteristics `−1≤1`; difference 2 equals quotient length | correct inequality directions | none |
| 1.1–1.2 flags/panels | Three coordinates, then three conics in `ℙ²` | `deg O(1)|line=1`, excluded by `d≥2`; `deg O(2)|conic=4`, and `2d=8` marks | agrees | none |
| 1.3 thickening rank | Perfect char. 2, local surface with `D=(u)` | Thick pullback basis `1,u,v,uv`: rank `4=2²`; reduced curve basis `1,v`: rank `2` | repaired | none |
| 1.3 identity contractivity | `Spec k` flag versus smooth surface closed point | On field `id(𝔪)=0=𝔪²`; on surface parameter `u mod 𝔪²≠0` | claimed universal negative fails | R05 |
| 1.4 finite descent | Marks with unbounded degrees, then finite required set | Degrees `i!` unbounded, no single extension degree divisible by all; finite set has finite least common multiple | repaired finite-data assertion | none |
| 2.3 dual convention | `U=[[1,1],[0,1]]`, `V=[[1,0],[1,1]]` over `ℚ` | `(VU)^t=[[1,1],[1,2]]`, but `V^tU^t=[[2,1],[1,1]]`; inverse-transpose gives `(VU)^(−t)=V^(−t)U^(−t)` | ordinary transpose fails; stated dual works | none |
| 2.3 zero index | Empty matrix index | Rank 0, section space 0, empty identity matrix unique; charge equation holds for every `g` | no positive-rank inference made from it | none |
| 2.5 direct image | Split finite-flat degree 2; neutral rank `m=3` | Rank `2·3=6`; weight `a` on each summand remains `a`, not `2a` | agrees | none |
| 2.6 readiness | Elliptic curve `L=O(P)`, `A=O` | At 0, evaluation onto fibre has rank 1; at 1 over `P`, unique section vanishes, rank 0 versus fibre dimension 1 | repaired monotonicity hypothesis | none |
| 2.7 bridge | Disjoint two points, `n=1`, neutral gerbe | Target module ranks `(1,2)`; every matrix model ranks `(r,r)` | headline and stack route fail | R01 |
| 2.7 band/weight sign | Root gerbe of `O(1)`, `n=3`; automorphism `ζ` | Root class `1`, band inverse class `−1=2 mod 3`; weight-one action `ζ`, not `ζ²` | convention agrees with supplier | none |
| 2.8–2.9 trade identity | Identity map, rank-one input | Trade cost 0, bonus 1; output rank `1·1=1`, charge unchanged | agrees | none |
| 3.1 tensor bounds | Two nonempty neutral factors, bounds 0, tensor error 3 | Displayed allowance `2·(0+3)=6`; iterated subadditivity gives at most 3, hence ≤6 | agrees | none |
| 3.1 empty tensor warning | Elliptic curve, empty product `O` | Empty sum of allowances 0; `h¹(O)=1`, so `O` does not have bound 0 | nonempty restriction necessary and present | none |
| 4.1 eventual cubic bound | Required quadratic allowance `12n²+1` versus `n³` | At 12: `1729>1728`; at 13: `2029≤2197` | eventual quantifier matters | none |
| 4.2 balanced products | `q=2`, full warp weights `(1,−1,−1)` with scaling; unbalanced row | Weighted sum `2−1−1=0`, charge 1; row `n=2,a=3` has `2a−n²=2`, not 0 | repaired distinction | none |
| 5.1 threshold | `g=1`, `A=B=E=F=O`, projective-plane conic and sufficiently large thickness | Product charge `1·1=1`; both section spaces contain 1; conclusion `curv(1)=1` | corrected headline nonvacuous | none |
| 5.1 generic rank one | Matrix `[[2,4],[3,6]]` over `ℚ` | Determinant `12−12=0`; `(1,3/2)^t·(2,4)` reproduces matrix, rank 1 | minor/factorization direction tested | none |
| Layer 5 Brauer example | `k=𝔽₃((t))`, quaternion `(2,t)` | Norm valuations from `𝔽₉((t))` are even; `v(t)=1`; class nonzero of order 2, and rational-point pullback splits | repaired algebraically closed qualification | none |
| 6.1 evaluation | `O(1)` on `ℙ¹`, and `O` | `H⁰(O(1))` dimension 2, fibre 1, kernel 1; `Hom(O(1),O)=0` but `Hom_k(k²,k)` dimension 2. For `O`, evaluation is `k→k`, rank 1 | global generation alone is insufficient | none |
| 6.3 normalized quantities | Zero bundle; rank 2 with `h⁰=6`; double direct sum | Values `0`; `6/2=3`; `12/4=3` | repaired totalization and invariance | none |
| 6.3 restriction cohomology | `ℙ²`, `O`, divisor of degree 4 | Ambient `h¹=0`; restricted `h¹=h²(O(−4))=3` | detection is a separate input | R02 |
| 7.1 empty comparisons | Both index sets empty | Slot `0≤0`, graph `0≤0` | repaired | none |
| 7.1 pair warp | Distinguished row and a different row | Weight `1−1=0`; left object `V(T)⊗V(T)`, right `E₀(T)⊗Eᵢ(T)` | notation repair preserves actual comparison | none |
| 7.2 Euler shift | Degree-four polarization on a conic, thickness 2 | Change under one positive twist is `2·4=8`; negative twist changes it by `−8` | sign agrees | none |
| 7.2 tilt normalization | Scale 2 surface tilt, rank `m` input | Output rank `4m`; normalized slot is `χ(W)/(4m)`, matching division by 4 of the input rank-normalized expression | rank-square convention agrees | none |

### Suppliers and direction of supply

Every cross-roadmap needs citation was resolved against its main text, not remembered from an earlier review. The rows cover the revised sections as well as the other supplier edges. “Yes” means the cited input is present with adequate hypotheses; it does not assert that every subsequent deduction in this design is sound.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §0.4 | yes, line 362 | yes, quasi-coherent pushforward | Not a locator for the extra finite-duality formulas: R04. |
| 0.2 | SchemeAndStackFoundations §2.1 | yes, line 4650 | yes | Site cohomology. |
| 0.2 | SchemeAndStackFoundations §2.11 | yes, line 5389 | yes | Finite/integral étale pushforward and base change; README specializes its geometric fields correctly. |
| 0.2 | EtaleCohomologyFoundations §F.0.4 | yes, line 423 | yes | Universal-homeomorphism invariance, lines 442–453. |
| 0.3 | SchemeAndStackFoundations §2.1 | yes, line 4650 | yes | Derived cohomology interface. |
| 0.3 | SchemeAndStackFoundations §2.5 | yes, line 4827 | yes | Godement and vanishing background; site-specific construction remains here. |
| 0.4 | SchemeAndStackFoundations §2.6 | yes, line 4913 | yes | Coherent cohomology and Serre vanishing. |
| 0.4 | AlgebraicModuliForArithmeticGeometry §1.5 | yes, line 551 | yes | Castelnuovo–Mumford regularity; README distinguishes its convention. |
| 0.5 | SchemeAndStackFoundations §2.20 | yes, line 6064 | yes | Cohen–Macaulay Serre duality, including lines 6140–6143. |
| 0.6 | SchemeAndStackFoundations §2.6 | yes, line 4913 | yes | Finiteness needed for Euler characteristics. |
| 0.7 | SchemeAndStackFoundations §0.23 | yes, line 2046 | yes | Universal-homeomorphism background. |
| 0.8 | SchemeAndStackFoundations §0.29 | yes, line 2458 | yes | Scheme Frobenius. |
| 0.9 | SchemeAndStackFoundations §2.5 | yes, line 4827 | yes | Dimension vanishing. |
| 0.9 | SchemeAndStackFoundations §3.3 | yes, line 6861 | yes | Curve degree/Riemann–Roch. |
| 0.10 | HeightsRationalPointsAndObstructions §2.6a | yes, line 1018 | yes | Twisted-module carrier; the new statement makes the weight/rank/base-change API explicit. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, line 1672 | yes | Gerbes. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, line 1746 | yes | Bands. |
| 1.4 | SchemeAndStackFoundations §0.9 | yes, line 767 | yes | Finite-presentation descent; no infinite mark descent is inferred. |
| 1.4 | SchemeAndStackFoundations §0.29 | yes, line 2458 | yes | Frobenius and base change. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, line 1672 | yes | Gerbe carrier. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, line 1746 | yes | Banded morphisms and inertia. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, line 1873 | yes | Neutrality. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, line 6952 | yes | Derived `H²` classification and root-gerbe sign, including line 6972. |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes, line 1018 | yes | Weight modules; it does not impose constant rank for this matrix comparison. |
| 2.7 | SchemeAndStackFoundations §2.3 | yes, line 4762 | yes | Torsors and first cohomology. |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes, line 423 | yes | Universal-homeomorphism invariance. |
| 6.2 | SchemeAndStackFoundations §2.6 | yes, line 4913 | yes | Serre vanishing and finiteness. |
| 7.2 | SchemeAndStackFoundations §2.5 | yes, line 4827 | yes | Dimension vanishing for the curve comparison. |

The supplier filenames in that table are `TauCetiRoadmap/<roadmap>/README.md`. No supplier addition is declared. No forbidden supplier, upward edge, section cycle, or literal supplier-gap contract was found. R02 concerns a missing mathematical prerequisite inside a route, which a graph check cannot detect.

The dependency check returned:

```text
candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 58 roadmaps, 201 edges, 0 problem(s)
```

The section check returned:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Pinned library and ownership audit

The pins checked were Mathlib `9a422…` and Tau Ceti `f98bd9…`, as recorded by the content manifest. Searches used objects—finite-flat pushforward, strict local rings, étale Godement resolutions, regularity, Frobenius, twisted modules, cohomological detection and thick-curve comparisons—not only proposed declaration names. The following declarations and definitions were opened at the pins:

| Object or declaration | Pinned file and line | Boundary relevant here |
|---|---|---|
| `Scheme.Hom.finrank` | `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:89` | Native pointwise rank; does not by itself prove the design's general rank multiplication. |
| `Scheme.pointSmallEtale` | `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:64` (hypotheses at 33–39) | Allows separably closed fields; its lifting lemma assumes an étale map. It does not justify same-field lifts across arbitrary radicial maps. |
| Point/skyscraper adjunction | `Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean:222` | Supplies the native point functors. |
| Enough points | `Mathlib/CategoryTheory/Sites/Point/Conservative.lean:259` | Small conservative family; not an already constructed strict scheme-functorial Godement algebra. |
| Matrix rank | `Mathlib/LinearAlgebra/Matrix/Rank.lean:132` | Native finite rank, using cardinal rank converted to a natural number. |
| Affine pushforward cohomology and Euler comparison | `TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean:41`, `:113` | Euler comparison includes the field/base compatibility. |
| `pushforwardTensorPullbackIso` | `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187` | Existing projection formula is cited rather than owned again. |
| Affine quasi-coherent base change | `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147` | Existing base-change input. |
| `isFiniteLocallyFree_pushforward` | `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236` | Finite flat, locally finitely presented map. |
| `rank_pushforward_unit_apply` | `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:517` | Rank of the pushed unit, not the general rank-`m` assertion. |
| Strict henselian residue field | `TauCeti/RingTheory/Henselian/Strict.lean:99` | Separably closed residue field; need not equal a chosen separably closed geometric field after inseparable base change. |
| Functorial resolution | `TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean:128`, `:225` | Resolution/quasi-isomorphism use the monomorphism condition; do not supply the desired cochain multiplication. |
| Chosen geometric point | `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean:199` | Uses a separable closure; README §2.10 therefore uses a union comparison. |
| `InvertibleSheaf` | `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170` | Full subcategory on the invertibility predicate. |
| `LineBundleClass.IsAmple` | `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140` | Includes compactness and affine nonvanishing loci for positive powers; does not assert that `L` itself is globally generated. |
| Ample Serre vanishing | `TauCeti/AlgebraicGeometry/Cohomology/Ample.lean:75` | Existing eventual vanishing for coherent modules on the stated proper noetherian base. |
| Finite-cover cohomology bound | `TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean:100` | Supplies the affine-cover dimension bound used by regularity. |
| `IdealSheafData.shortExact_mulSequence` | `TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean:213` | Existing ideal-product exact sequence. |
| Euler characteristic of thickened divisors | `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Cohomology.lean:131` | Existing pulled-back bundle case; the README's bundle living only on the thickening is an additional generality. |

The roadmap tools were used for ownership searches and to read the open heads, including the SchemeAndStackFoundations revisions in pull requests #2450, #4629, #5447, #6898 and #7182. The relevant cited main sections remain usable; no dropped cited id, second copy of this roadmap on main, conflicting owner of its board/cochain/threshold targets, or newly introduced supplier numbering dependency was confirmed. The board-package inventory was read before assessing proposed continuations. The ordinary gerbe and twisted-module carriers are owned by the named suppliers; this roadmap's matrix/cochain comparison is additional work. The native pushforward and divisor lemmas above are explicitly consumed. None of the review's findings asks to remove a completed roadmap's record.

Overlap check: read SchemeAndStackFoundations (main and the five open revisions), PurityForFlatCohomology, and StackPointsAndResidualGerbes, covering the three closest-roadmap lists; scheme, site and coherent-cohomology foundations belong to SchemeAndStackFoundations; flat-cohomology purity belongs to PurityForFlatCohomology; residual gerbes belong to StackPointsAndResidualGerbes. The latter two objects are not rebuilt here. Boards, explicit cochain presentations and their thick-cross estimates are this roadmap's work; banded gerbes and weight-module carriers are imported from AlgebraicModuliForArithmeticGeometry and HeightsRationalPointsAndObstructions.

### Headline and downstream-use checks

The four headline theorems are the bridge, uniform regularity, the rank-one threshold and regular alphabets (README lines 11–32). This is a design review: no `Suggested.lean` is present, so there are zero sorried declarations to probe for padding, no binder-context comparison to run, and no existing acceptance signature to certify. At packaging, the native coherent-module and line-bundle APIs can support simple predicates for regularity; the cochain gerbe, board and twisted-presentation carriers still need the constructions described here. This observation is not a waiver for the package's headline-signature check.

Downstream use: bridge, 6 clauses: cochain gerbe and charge → §§0.3, 2.1–2.2; banded `μ_n` gerbe → §2.7(i) and AlgebraicModuliForArithmeticGeometry §§4.1–4.3; derived class → §2.7(i) and supplier §4.20; constant-rank matrix equivalence → §§2.3, 2.7(ii), with R01 required in the headline and descent route; functorial tensor/dual/push compatibility → §§0.10, 2.3–2.5; generic Brauer obstruction → §2.7(iii).

Downstream use: rank-one threshold, 7 clauses: proper integral Cohen–Macaulay geometry and ample divisor → §§0.5–0.6, 5.1; opposite-charge bundles → §2.3; neutral product and its bound → §§2.6, 3.1; same-index tensor equality on `dD` → §5.1; bounds on the reduced divisor and nonzero sections → §5.1; uniform threshold before bundle choices → §5.1 using §0.5 on `X` and `D`; generic curvature conclusion → §§2.2, 2.7(iii), 5.1. The source's strict matrix equality is retained in the detailed statement.

Downstream use: regular alphabets and the later slot/graph interface, 8 clauses: board and synchronized tilts → §§1.3–1.4; alphabets and pushed letters → §§2.8–2.9; regularity transport → §§0.4, 3.1–3.3, with R03 required in the foundational route; eventual batch bounds → §§4.1–4.2; reservoirs and evaluation → §§6.1–6.2; uniform detection on thick curves → missing explicit prerequisite, R02; vacuum and normalized quantities → §6.3; slot/graph inequalities → §§7.1–7.2. The uniform gap theorem itself is explicitly outside Part I, in a proposed continuation, rather than falsely supplied here.

The design contains mathematical constructions and small Checks, not computational algorithms. It has no sorry-defined data, `set_option`, acceptance-file stand-ins, machine paths or source passages copied into its prose. Its layer order is driven by the required constructions: tilts and trades precede alphabets, regularity and negative vanishing precede the threshold, and evaluation precedes vacuum comparisons. No source chapter is used as a layer name.

Source independence: 22 passages compared with 5 sources, including the 15 sampled targets and seven additional passages in §§0.2, 0.3, 0.4, 1.4, 2.1, 2.6 and 4.2; no copied expressive prose or reused tables found. Largest share: OAI26lib, 34 of 49 source mentions in the numbered targets' locator paragraphs. Its module families and the OAI26TCD contents were compared with the roadmap: independent grouping, with the order constrained by the explicit dependencies through §§1.3→2.8→2.9→4.1, 0.4→0.5→5.1, and 6.1→6.2→6.3→7.1.

Research link: OpenAI (2026), OAI26TCD §§3–7 and the OAI26lib master file, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies the uniform regularity and rank-one machinery used in that research program; this connection is stated in the sources, not inferred from background citations alone.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and estimates. The field is algebraic geometry; the formal source supplies boards, twisted bundles, regular alphabets and the threshold. Native scheme, line-bundle and coherent-cohomology APIs give contact with the pinned library. The published-mathematics and importance/fit exceptions are covered for these targets.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No `Suggested.lean` exists in the design under review; no passing elaboration is claimed.
- The complete external OpenAI formal development was read as source text at its recorded revision, not rebuilt. Its textual statements and selected proof dependencies were checked; this report does not certify its full build.
- The roadmap-author identity was not supplied, so a personal-identity comparison with source authors was not possible. The central formal source is OpenAI's collection and falls under the express maintainers' decision above.
- The citation resolver reported no unresolved names but also said it did not inspect pinned Lake packages on its host. The library evidence in this report comes from the actual local pins opened separately, not that automatic result.

No requested source text remained unread for lack of a legal copy. No automatic dependency or section-check finding was set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3064d1ed96bb35c2b369c9ecb71d255899320c77", "job": "REV-DESIGN-RankGapsOnThickCrosses~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
