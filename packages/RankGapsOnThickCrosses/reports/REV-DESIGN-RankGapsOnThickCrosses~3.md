<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40878#issuecomment-7906897665 -->
Review (codex) of 4583d25

Verdict: needs_changes

**Source independence:** 22 passages compared with 5 sources; no copied expressive wording or reused tables found. Largest share OAI26lib, 35 of 50 source mentions in numbered-target locator paragraphs. Its module families and the OAI26TCD contents were compared with the roadmap: independent scope and grouping, with the principal order forced by the stated dependencies.

**Research link:** OpenAI (2026), OAI26TCD §§3–7 and OAI26lib's uniform-rank-gap development, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies the uniform regularity and rank-one machinery in that program. The connection is stated in the sources; the manuscript's main theorem is not a target here.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and estimates. The field is algebraic geometry; that development carries boards, twisted bundles, regular alphabets and the threshold. Native scheme, line-bundle and cohomology APIs give contact with the pins. The published-mathematics and importance/fit exceptions are covered for these targets.

1. **F01** (P2) The characteristic-three Check needs the hypothesis that `yw` is nonzero.

   The Check excludes maps that actually exist on the flags defined here. In §1.3 of `packages/RankGapsOnThickCrosses/design/README.md`, lines 768–769 assert that sending `y,w` to their squares cannot send `z` to its square because `2yw ≠ 0`. Take the flag immediately above it, on `Spec 𝔽₃`, with trivial line bundles, `x = y = 1`, `w = 0`, and zero marks. For the identity map, the three equations are `1 = 1²`, `0 = 0²`, and `1 = (1+0)²`; the alleged nonzero difference is `0`. This is a counterexample to the sentence about a map, not a claim that the identity has scale 2 and rank 4.

   Qualify this Check by `yw ≠ 0`, and retain the point flag as its negative control. For example: “In characteristic 3, if `yw ≠ 0`, the first two squaring equations exclude the third, since their difference is `2yw`.” Multiplication by 2 is invertible, so this is true on the stated hypothesis; for independent coordinates its difference is the nonzero section `2yw`. Make the same qualification in the `squares_char3` test of `packages/RankGapsOnThickCrosses/design/plan.json`, line 525. The previous finding about contractivity of the identity is repaired; this is another instance of transferring a panel argument to general flags without its nonvanishing hypothesis.

2. **F02** (P2) The bridge's identification with the field Brauer group needs its existing comparison inputs.

   The generic-line clause ends with a comparison that its scheduled prerequisites do not supply. In §2.7(iii), README line 1071 identifies `H²(Spec K, 𝔾_m)` with `Br(K)`, and the route repeats that assertion at line 1096. The needs at lines 1122–1123 provide Godement cohomology, torsors, banded gerbes and twisted modules, but neither the field étale–Galois comparison nor the comparison with central simple algebras. The same omission occurs in the supplier contracts and the plan's prerequisites for 2.7. Exactness of the Godement resolution proves the curvature/zero-cohomology equivalence, but not this additional identification.

   Both inputs already have owners. `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.15, lines 5602–5606 states `etale_galois_comparison` for every field and every abelian étale sheaf. At the pin, `TauCeti/Algebra/CrossedProduct/Comparison.lean`, lines 267–277 defines `TauCeti.brauerCohomologyEquiv` from `Additive (BrauerGroup K)` to continuous degree-two Galois cohomology with separable-closure units; its record is `TauCetiRoadmap/QuadraticFormInvariants/README.md`, §7B, lines 2024–2033. Cite the former section and the latter pinned declaration in §2.7's route and needs, and add them to the contracts and plan. No new construction is needed. The composite has the required coefficient and field generality: for `K = ℝ`, it identifies the nonzero quaternion class with `−1` in `ℝˣ/N(ℂˣ) = {±1}`, while the split class maps to `+1`.

**Summary.** All five previous findings are repaired. Changes are needed for a false characteristic-three Check on general flags and an unnamed prerequisite of the bridge's Brauer-group clause. There are two small corrections and no format notes.

## C01 — The coordinate flag is not an instance of the panel theorem in §1.4(ii).

The first Check of §1.4, README lines 815–817, calls coordinatewise Frobenius on the coordinate flag of `ℙ²` “the tilt of (ii)”. Its divisor is a line and `[y:w]` has degree 1, whereas (ii) assumes a panel, whose degree is at least 2. Section 1.2's own Check, lines 710–711, correctly excludes this example from panels. The map itself is a valid tilt. Describe it as the base change of Frobenius of the coordinate flag over `𝔽_p`, illustrating the descent construction used in (ii), without calling it an instance of that theorem.

## C02 — The trade proof should name the two bundles on the thickening before restricting them.

The referent of “`j^*` of both” in §3.2, README line 1341, is unclear: the immediately preceding expression `U·i^*A·f′_*O_P` lives on `S`, whereas `j^*` takes bundles on `P` to bundles on `S`. Name the two neutral bundles on `P` as `N₁ = f′^*U·A_P` and `N₂ = f′^*(U·i^*A)`. Both restrict to `U·i^*A`; the projection formula identifies the Euler characteristic of `N₂` with that of the displayed expression on `S`. This is the comparison in OAI26lib, `Gerbes/ClassSlab.lean`, lines 59–63. For `P = Spec k[ε]/(ε²)` over a point and unit classes, both bundles on `P` have rank 1 and restrict to `k`, while the bonus on `S` is `k²`; the clarification preserves the Euler value 2 on both sides.

## Verified sound

I read the README's 38 numbered targets, their routes, Checks and dependencies, the plan and all five manifest entries. The five previous findings were checked first; no repair was marked not actionable. There were no maintainer notes. The changed passages were tested again, and the repaired patterns were sought in the remaining text. Prior computations were reused only where the previous report actually supplied values; the fifteen seeded targets were rechecked against their sources in this round.

The design retains the general geometric statements, including arbitrary schemes for the cochain model, the finite constant-rank qualification, imperfect-field negative controls, non-Gorenstein finite flat maps, and the distinction between ordinary and balanced products. Its proposed continuations are identified as proposed, not used as suppliers. It plans mathematics rather than the computational constructions occurring elsewhere in the source collection. There is no supplier addition, no declared gap, and no existing roadmap with this name on main to be replanned. The author files were left unchanged.

### Previous findings

The quotations below are from the current design, not from its sources.

| Previous finding | Status | Repaired passage and verification |
|---|---|---|
| F01, varying rank in the bridge | repaired | Overview, lines 15–16: “locally free twisted modules of finite constant rank”; §2.7: “The equivalence is proved for each `r ≥ 0` separately”. The plan agrees. On two disjoint points, ranks `(1,2)` are excluded and `(r,r)` represented; fixed-rank descent is effective. |
| F02, missing uniform detection | repaired | New §0.11: “In each case `m₀` is chosen before `M`.” Section 6.3 now says “The two `H¹` conditions are §0.11” and applies (b) to the three generating sections and (c) to `Q`. The locally split cokernel argument gives the required uniform threshold. On the fourth thickening of a line in `ℙ²`, the restriction group still has dimension 3; detection does not incorrectly replace it by zero. |
| F03, dualizing modules in the iterate argument | repaired | §0.4(e), lines 355–360: “`qd + 2c`, which is at most `q(d + c)` since `q ≥ 2`” and “Only vector bundles are pushed”. This uses the single-map bundle bound and yields the uniform error `2c`, without requiring any iterate's dualizing module to be locally free. |
| F04, unsupported finite duality | repaired | §0.1, lines 149–160 gives `Hom(B,G) ≅ Hom(B,O_Y) ⊗ G`, the coinduction adjunction, and its composition. “No noetherian hypothesis enters these formulas.” Finite projectivity justifies the tensor–Hom identity; noetherianity is used only for coherence. The rank-three non-Gorenstein algebra remains covered. |
| F05, contractive identity | repaired | §1.3, lines 753–755: “The identity is contractive exactly when `𝔪 = 𝔪²` in every local ring of `X`”; “So on a panel `T^0`, the identity, is not contractive”. Nakayama gives the stated locally noetherian criterion. The new point-flag Check computes `0 = 0²`; the panel assertion uses a two-dimensional closed local ring. |

For the repeated-pattern search, §§0.10, 2.3 and 2.7 consistently retain constant rank where the matrix presentation needs it; §§3.1 and 3.3 use the repaired single-map iterate bound; §§6.3 and 7.1–7.2 use the new detection theorem; and §1.4(i) retains nonempty smooth relative dimension 2 for its negative identity assertion. R01 records the remaining general-flag nonvanishing issue.

### Source verification

No locator is explicitly marked unverified in the current design. Formal-source paths below are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` at the recorded OAI26lib revision. A source declaration in a narrower setting is distinguished from the design's own general derivation. All fifteen seeded targets are covered.

| Sampled target | Text opened at its locator | Support and hypotheses |
|---|---|---|
| 0.1 Direct images | OAI26lib `CoherentSheaves/BoundPush.lean`, `Regular.fwd`, `Map.IsPush.regular_iff`, lines 32–45; pinned affine pushforward, projection and base-change files below | These declarations support affine regularity transport, as the revised locator now says. The extra finite-duality formulas are justified by the explicit finite-projective derivation, not attributed to those declarations. |
| 0.2 Étale direct images | StacksEtale 04C2, lines 2917–2927; 03QP, 3829–3850; 0959, 3853–3880; 0EYP, 3882–3913; 04FZ, 3213–3229; 04DZ, 3033–3040; 03SI, 3130–3139; 03QC, 3802–3804 | Integral exactness, finite stalk products, integral base change, radicial counit and topological invariance have the stated hypotheses. Same-field lifts correctly require an algebraically closed geometric field. |
| 0.7 Diagonal | OAI26lib `Gerbes/ClassSlab.lean`, lines 35–45 and 65–74, and `ClassTrade.lean`; native diagonal criterion below | The source uses the finite-flat radicial case. The general separated locally-finite-type assertion follows from the design's own argument: the diagonal is a surjective closed immersion with locally finitely generated ideal. The global nilpotence assertion retains the noetherian condition. |
| 0.8 Frobenius | OAI26lib `HermitianEndpoint/Frob.lean`, `thickFrob`, `thickFrob_sq`, `thickFrob_lineMap`, lines 33–63, and `frobD`, line 76; `SurfaceFlags/Frobenius.lean`, `absTilt`, lines 81–94 | Thickening exponent and scalar-twisted fibre agree. The rank conclusion retains perfectness and pure relative dimension, using the named native relative-Frobenius theorem. |
| 1.1 Flags | OAI26lib `SurfaceFlags/Basic.lean`, `BFlag`, lines 44–57 | The source uses normalized raw stalk data; the design supplies the intrinsic line bundles, sections and marked data. Its comparison with the normalized presentation is a change of representation, not a copy of the source carrier. |
| 1.2 Relative/split flags and panels | OAI26lib `SurfaceFlags/Spec.lean`, lines 26–76, and `SurfaceFlags/Point.lean`; OAI26TCD Definition 3.5, printed p. 19, lines 1000–1008 | Degree at least 2, the finite-flat map, split sections, dimensions, ampleness and integrality agree. The manuscript's two-curve cross is correctly distinguished from the design's one-curve configuration. C01 concerns a later mislabelled example. |
| 2.1 Cochain rings | OAI26lib `Gerbes/Rings.lean`, `R0`, `R1`, `R2`, `v0`, `v1`, `e01`, `e02`, `e12`, lines 15–100 | Coface order and multiplication agree. The higher-universe product and algebraically closed indexing family are explicit. Strict functoriality and root existence have the §0.3 construction as their prerequisite. |
| 2.5 Class direct images | OAI26lib `Gerbes/ClassDirect.lean`, lines 28–39; `ClassPush.lean`, lines 32–110 | The finite-flat constant-rank and nonempty-target qualifications, charge transport, rank multiplication, composition, projection formula and base change agree. |
| 2.6 Bounds, readiness, subframes | OAI26lib `Gerbes/ClassFrame.lean`, lines 23–69, and `ClassMeasures.lean`, lines 23–31 | Bounds control a bundle and its dual; readiness controls generation of the dual twist. Monotonicity of readiness explicitly requires global generation of the line bundle. |
| 2.7 Bridge | OAI26lib `Gerbes/AbsClass.lean`, lines 29–38, 81–98; LIE08 Definitions 2.2.1.6 and 3.1.1.1, Remark 3.1.1.2, Lemma 3.1.1.12, printed pp. 5–8, lines 192–197, 232–254, 329–342 | Weight is the pullback inertial action, not its inverse. The source's primitive-root restriction is disclosed. The root-gerbe sign is checked against the supplier's convention. Fixed-rank descent repairs F01. R02 concerns the final field Brauer identification, not the cocycle/gerbe comparison. |
| 2.10 Change of points | OAI26lib `Gerbes/Rings.lean`, lines 15–100, and §0.3's conservative-point and resolution inputs | The source locator supplies the large-point model, as the locator says; it does not purport to state the comparison theorem. The design derives comparison through the union of point systems, morphisms of Godement monads, the cohomology identification and locally neutral bundle descent. It does not assert a canonical pullback on independently chosen single-point systems. |
| 3.2 Trades | OAI26lib `Gerbes/ClassTrade.lean`, lines 26–79; `ClassSlab.lean`, lines 35–74; OAI26TCD Lemma 5.3 and its diagonal-filtration proof, printed pp. 26–27, lines 1359–1384 | Bonus, tensor stability and the radicial filtration agree. The manuscript is expressly a counterpart in its own setting. The two-bundle comparison is sound after the notational clarification C02. |
| 4.1 Regularisation | OAI26lib `UniformRankGap/Approx.lean`, `Batch`, lines 247–251, `Approx`, lines 325–336; `UniformRankGap/Master.lean` | The eventual exponent is chosen after the finite-range alphabet, and works for all later thicknesses and row choices. The batch separates individual shore bounds from bounds on neutral balanced products. |
| 4.2 Regular alphabets | OAI26lib `UniformRankGap/Approx.lean`, `finite_pool`, lines 283–305, and `eventual_approx`, lines 496–520; `HermitianEndpoint/Frob.lean`; OAI26TCD Lemma 5.3, printed p. 26, with Lemmas 4.2–4.4, printed pp. 23–24 | The finite pool, torsion cochain powers and uniform compression give a quadratic cost before the cubic allowance. Perfectness is retained. The source-bundle theorem of the manuscript is not silently imported as the board theorem. |
| 6.1 Pools and reservoirs | OAI26lib `UniformRankGap/Reservoir.lean`, lines 35–40; `EvalComplete.lean`, lines 29–32; `EvalEventual.lean`, lines 35–37 | The evaluation-complete and split-evaluation conditions are distinct. Both ambient `H¹` vanishings and the rank-normalized density inequality are retained. |

Additional changed-source checks: OAI26lib `CoherentSheaves/UnitDetect.lean`, `detect_thick`, lines 42–47, has the fixed bound before the bundle and the locally split section condition; `LineDetect.lean`, lines 60–82, and `FiniteDetect.lean`, lines 87–106, give the two specializations. `UniformRankGap/Vacuum.lean`, lines 77–103, uses exactly these inputs. `CoherentSheaves/IterBound.lean`, lines 22–43, supports the constant `2c`. `SurfaceFlags/Board.lean`, lines 35–62, works on panels, explaining why general-flag conclusions require fresh checks. Nit05 Lemma 2.1(b), printed p. 10, lines 403–409, gives the Castelnuovo–Mumford comparison used in §0.4(g), with the shift `m−1`, not `m`.

### Adversarial computations

These are computations and separating examples, not claims that examples prove the general theorems. They cover every numbered target, the four headlines, all repairs and both findings. The source and supplier checks above supply the general proof-route evidence.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 rank and finite duality | Split degree-two map; `A=k[s,t]/(s,t)²` | Rank 3 pushes to `2·3=6`; `dim D(A)=3`, but `dim D(A)/𝔪D(A)=2`, versus `dim A/𝔪=1` | Rank formula and noninvertible dualizing-module control hold | none |
| 0.1 composition | Two extensions by a square-zero variable | Both composite dual and tensor of relative duals have dimension 4 and are generated as modules by the functional on `εδ`; unit map gives dimension 1 | Affine Hom derivation preserves the composition formula | F04 repaired |
| 0.2 finite stalks | `Spec ℂ→Spec ℝ`; inseparable degree-three extension of `𝔽₃(t)^sep` | First geometric stalk is `ℤ²`, not `ℤ`; separably closed same-field lift set in the second example is empty but stalk is `ℤ`; algebraically closed fibre has one point and product `ℤ` | Correct geometric-field hypothesis | none |
| 0.3 Godement | One-point system on an algebraically closed field; omit a closed point of a curve | One-point augmented differentials are `id,0,id,0,…`, giving `H⁰=k`, `Hⁱ=0` for `i>0`; omitted skyscraper has stalk `ℤ→0` | Resolution and conservative-family control agree | none |
| 0.4 regularity convention | `O(−1)` on `ℙ¹` | At bound 0, smallest twist has `h¹(O(−1))=0`; at bound −1, `h¹(O(−2))=1`; CM regularity is 1 | Shift by −1 is necessary | none |
| 0.4 iterate bound | `q=2,c=3,d=−5`, two steps; `q=3,c=2,d=1` | Bounds `−20→−4→1=d+2c`; in the second case `9→5→4≤5=d+2c` | Negative `d` causes no failure; error stays uniform | F03 repaired |
| 0.5 negative vanishing | `ℙ²`, `O`, bound −2 and `C=3` | For `n≤−1`, `h⁰(O(n))=h¹(O(n))=0`; `h²(O(−3))=1` | Degree `i<2` is essential | none |
| 0.6 Cartier filtration | Double line in `ℙ²` | Graded Euler values `χ(O_D)+χ(O_D(−1))=1+0=1`; erroneous positive twist gives `1+2=3` | Negative twist sign correct | none |
| 0.7 diagonal | Frobenius on `𝔸¹`, `p=2`; split two-point cover | Diagonal ideal `(u−t)` has square 0 and is nonzero; split diagonal has 2 points versus 4 in the product | Radicial hypothesis separates the cases | none |
| 0.8 Frobenius rank | `𝔸¹`, perfect characteristic 2 versus `𝔽₂(s)` | Fibre bases have sizes 2 and 4 (`1,t` versus `1,s,t,st`); surface sizes are 4 and 8 | Perfectness and scalar twist retained | none |
| 0.9 top cohomology | `O(−2)→O` on `ℙ¹` | `h¹`: `1≥0`; Euler: `−1≤1`, difference 2 | Both inequality directions correct | none |
| 0.10 twisted direct image | Split cover of degree 2, rank 3, weight 1 | Rank becomes 6; each summand's inertia is `ζ`, so weight remains 1, not 2 | Rank and weight are independent | none |
| 0.11 detection | Fourth thickening of a line in `ℙ²`, `M=O`, `i=1` | Ambient `h¹=0`; restriction dimension 3; each linear-form target dimension 1; joint map for `x,y,w` has rank 3, single `y` has rank 1 and kernel dimension 2 | Nonvacuous uniform detection; one section with zeros is insufficient | F02 repaired |
| 0.11 cover/unit degeneracies | Empty cover; `P=O,σ=1`; zero bundle | Empty-cover map has rank 0 on a 3-dimensional source; unit-section map is identity and cokernel is 0; zero bundle gives `0→0` | Surjectivity and fibrewise nonvanishing have real content | none |
| 1.1 flags | Coordinate triple versus `(x,y,y)` on `ℙ²`; thickness 0 | Coordinate common-zero set is empty; second triple vanishes at `[0:0:1]`; `D₀=V(1)=∅`, `D₁` is a line | Generation and zero-thickening conventions agree | none |
| 1.2 panels | Linear versus quadratic flag on `ℙ²` | Degrees of `D→ℙ¹` are 1 and 4; quadratic split flag has `2·4=8` marked points | Linear flag is not a panel | C01 |
| 1.3 identity | Point flag; dual numbers; panel closed point | Maximal ideals: `0=0²`; `(ε)≠(ε)²=0`; on a panel `dim O_{X,p}=2`, hence `𝔪/𝔪²≠0` | Corrected contractivity criterion separates all three | F05 repaired |
| 1.3 square Check | `𝔽₃`, `y=1,w=0`; independent coordinates | `z²−y²−w²=1−1−0=0`; for independent coordinates it is nonzero `2yw` | Unqualified Check is false | R01 |
| 1.3 thickening rank | Surface Frobenius, characteristic 2 | `k[v]→k[u,v]/(u²)`, `v↦v²`, basis `1,u,v,uv`, rank 4; reduced curve rank 2 | `r²` retained | none |
| 1.4 finite descent | Scalars in `𝔽_{p²}`; finitely many versus unbounded-degree marks | Absolute Frobenius sends `ω→ω^p≠ω` and its square fixes `ω`; finite degrees fit in their lcm, unbounded degrees fit in no finite extension | Absolute and relative maps, and finite descent, distinguished | C01 only labels the example |
| 2.1 cofaces | Čech vertices with values `2,3,5` | `d₀₂d₀=d₀₁d₀=2`, `d₁₂d₀=d₀₁d₁=3`, `d₀₂d₁=d₁₂d₁=5`; reversed naming gives the false equality `5=2` | Convention pinned | none |
| 2.2 curvature | Same vertices | `∂u=(3/2,5/2,5/3)`; `(5/3)(3/2)/(5/2)=1`, and inverse curvature is also 1 | Coboundary curvature trivial | none |
| 2.3 dual and multiplication | `U=[[1,1],[0,1]]`, `V=[[1,0],[1,1]]`; empty index | `(VU)ᵗ=[[1,1],[1,2]]`, but `VᵗUᵗ=[[2,1],[1,1]]`; inverse-transpose preserves product order; empty index has rank 0 | Noncommutative control excludes transpose-only dual | none |
| 2.4 classes | Empty scheme, index sizes 1 and 2 | Both associated modules are zero, but recorded class ranks are 1 and 2 | Rank-retaining equivalence does not identify them | none |
| 2.5 push | Degree 2/rank 3; degree 0 with empty source | Ranks `6=2·3` and `0=0·3`; in the second case all charge equations hold on the zero object | Nonempty/rank qualifications matter | none |
| 2.6 readiness | `O(−1)` on `ℙ¹`; `O` with polarization `O(P)` on an elliptic curve | First dual twist is `O(t+1)`, generated iff `t≥−1`; second is generated at `t=0`, but at `t=1` its unique section vanishes at `P` | Readiness monotonicity needs generated polarization | none |
| 2.7 bridge/rank | Two points, `n=1,g=1` | Matrix index `r` gives ranks `(r,r)`; module `(1,2)` cannot occur; ranks `(0,0)` occur | Fixed-rank theorem and descent route match | F01 repaired |
| 2.7 band and class | `n=3`, root of `O(1)` | Inertia on `Φ₁` is `ζ`, not `ζ²`; root gerbe has class 1, band inversion gives `−1=2 mod 3`, matching `[g]` | Sign and weight conventions agree | none |
| 2.7 field clause | `K=ℝ` and `K=ℂ` | Over `ℝ`, norm quotient `ℝˣ/ℝ_{>0}={±1}` has two classes; quaternion gives −1, split algebra +1. Over `ℂ`, both groups are 0 | True comparison, but missing from scheduled inputs | R02 |
| 2.8 roots/levels | Dual numbers, 2 invertible; level order 1 | `(1+ε/2)²=1+ε`; at order 1, `g=c=1`, so no bad generic class | Nilpotent lifting and order-one control agree | none |
| 2.9 balanced looms | `q=2`, weights `(2,−1,−1)` and `(1,−1,−1)` | Weighted sums `2·2−1−1=2` and `2·1−1−1=0` | Only second has the guaranteed neutral ambient bound | none |
| 2.10 point change | Algebraically closed field, one point versus duplicate copies | Both cohomologies have `H²=0`; neutral rank-`r` endomorphisms are `Mat_r(k)` in both models; projection fixes scalar sections | Union comparison preserves the presented category | none |
| 3.1 bounds | Two factors with bound 0, tensor error 3; empty product on an elliptic curve | Allowance `2·3=6` covers actual error 3; empty product is `O` with `h¹=1`, so bound 0 fails | Nonempty-product qualification is necessary | none |
| 3.2 trade | Frobenius fibre in characteristic 2; identity map | `P=k[ε]/(ε²)` has two graded pieces of dimension 1: Euler 2 equals bonus rank 2; identity bonus/rank is 1 and cost 0 | Euler trade holds | C02 clarifies its proof |
| 3.3 motion/compression | Scale 2, two positions; recurrence with cost 3 | Rank multiplier `2^(2·2)=16`; upper endpoint 8 maps to `3+ceil(8/2)=7≤8` | Rank and uniform ceiling bound agree | none |
| 4.1 regularisation | Row length `n²=4`, three positive letters; `n=0` | Row weight `3−1=2`, so not generally neutral; empty row is unit class, not automatically of every negative bound | Individual shore and balanced ambient conditions are distinct; eventual theorem avoids the zero-length obstruction | none |
| 4.2 cubic allowance | `q=2`, compression cost 3, `c=0` | At `n=12`, `1+12n²=1729>1728`; at 13, `2029≤2197`; difference grows thereafter | Correct eventual threshold | none |
| 5.1 threshold | Neutral line bundles and unit sections; rank-one tensor matrix | Product section `1⊗1=1≠0`, generic curvature `1`; `[[2,4],[3,6]]` has minor `12−12=0` and factors `(1,3/2)ᵗ(2,4)` | Nonvacuous neutral case; rank-one factorization uses the actual product object | none |
| 5.2 barrier | Neutral charge on line thickenings in `ℙ²` | Each shore unit has `h⁰=1`, product of counts 1; generic line exists | The no-generic-line hypothesis excludes this counterexample | none |
| 6.1 evaluation | `O(1)` and `O` on `ℙ¹` | Evaluation for `O(1)` is fibre map `k²→k`, kernel dimension 1; `Hom(O(1),O)=0` but `Hom_k(k²,k)` has dimension 2; unit evaluation is `k→k` | Completeness and splitting are substantive | none |
| 6.2 field hypothesis | `X=Spec 𝔽_{p²}` over `k=𝔽_p`, coefficient basis `1,ω` | In a Frobenius-pushed evaluation map, `(ω^(p^n),−1)` maps to `ω^(p^(2n))−ω=0`; the vector is nonzero | Algebraic closedness in split evaluation is not expendable | none |
| 6.3 normalization and vacuum input | Rank 2, six sections; doubled bundle; rank 0 | Ratios `6/2=12/4=3`; rank-zero normalization is defined as 0; detection group in the new route can have dimension 3 | Normalization and repaired detection are compatible | F02 repaired |
| 6.4 simultaneous correction | All three points of `ℙ¹(𝔽₂)` and sections of `O(1)` | Three nonzero linear forms, each vanishing at one marked point: zero forms nonvanishing at all three; over an infinite field finitely many proper linear conditions do not exhaust the section space | Infinite-field hypothesis has content | none |
| 7.1 comparisons | Empty index sets; pair warp | Empty sums give `0≤0`; pair weight `1−1=0`, comparing `V(T)²` to `E₀(T)Eᵢ(T)` | Vacuum and distinguished row are not conflated | none |
| 7.2 Euler and graph normalization | Degree-four polarization on a conic, thickness 2; scale-2 tilt | Twist changes Euler by `2·4=8`, negative twist by −8; rank `m` becomes `4m`, matching division by 4 in normalized comparison | Signs and rank-square factors agree | none |

### Supplier citations and direction

Every cross-roadmap needs citation was reopened on main. The table gives line numbers in `TauCetiRoadmap/<cited roadmap>/README.md`. The open revisions of SchemeAndStackFoundations were checked for overlap; no open revision is used as the provider. R02 identifies an omitted edge, not a broken existing citation.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §0.4 | yes, 362 | yes | Quasi-coherent direct images; finite duality is derived here. |
| 0.2 | SchemeAndStackFoundations §2.1 | yes, 4650 | yes | Site cohomology transport. |
| 0.2 | SchemeAndStackFoundations §2.11 | yes, 5389 | yes | Finite exactness and integral base change. |
| 0.2 | EtaleCohomologyFoundations §F.0.4 | yes, 423 | yes | Universal-homeomorphism invariance, 442–453. |
| 0.3 | SchemeAndStackFoundations §2.1 | yes, 4650 | yes | Site cohomology. |
| 0.3 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Topological Godement background; the étale algebra model is additional. |
| 0.4 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Coherent finiteness and Serre vanishing. |
| 0.4 | AlgebraicModuliForArithmeticGeometry §1.5 | yes, 551 | yes | Projective-space CM regularity, including 620. |
| 0.5 | SchemeAndStackFoundations §2.20 | yes, 6064 | yes | CM Serre duality, 6140–6143. |
| 0.6 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Finiteness for Euler characteristics. |
| 0.7 | SchemeAndStackFoundations §0.23 | yes, 2046 | yes | Universal-homeomorphism properties. |
| 0.8 | SchemeAndStackFoundations §0.29 | yes, 2458 | yes | Relative and absolute Frobenius, with native declarations. |
| 0.9 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Dimension vanishing. |
| 0.9 | SchemeAndStackFoundations §3.3 | yes, 6861 | yes | Curve Euler characteristic and degree. |
| 0.10 | HeightsRationalPointsAndObstructions §2.6a | yes, 1018 | yes | Weight-module carrier and direct-image framework; explicit weight/rank/base-change API developed here. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, 1672 | yes | Gerbes. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, 1746 | yes | Bands and inertia. |
| 1.4 | SchemeAndStackFoundations §0.9 | yes, 767 | yes | Descent of finitely presented data. |
| 1.4 | SchemeAndStackFoundations §0.29 | yes, 2458 | yes | Frobenius and its base changes. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, 1672 | yes | Gerbe carrier. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, 1746 | yes | Banded morphisms. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, 1873 | yes | Neutralizations. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, 6952 | yes | Derived class and positive root-gerbe convention, 6964–6972. |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes, 1018 | yes | Twisted modules of weight `a`; constant rank is imposed by this bridge. |
| 2.7 | SchemeAndStackFoundations §2.3 | yes, 4762 | yes | Torsors; does not provide R02's degree-two field comparison. |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes, 423 | yes | Invariance under universal homeomorphisms. |
| 6.2 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Serre vanishing and coherent finiteness. |
| 7.2 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Top-degree vanishing. |

The natural-home references in §§0.5 and 0.11 to AlgebraicModuliForArithmeticGeometry §1.5 also resolve. That section supplies projective-space CM regularity; these paragraphs expressly retain the more general statements here. There are no supplier-addition files to review.

Dependency check output:

```text
candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 215 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check reports an upward dependency or a cycle. These successful checks do not detect the unnamed input in R02.

### Pinned declarations and overlap

The pins agree with the plan: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations were opened at those pins; searches were by the objects and hypotheses as well as by names.

| Declaration/object | File and line at the pin | Relevant boundary |
|---|---|---|
| `AlgebraicGeometry.Scheme.Hom.finrank` | `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:89` | Pointwise rank of the native finite-flat map; general multiplication with bundle rank is still an additional statement. |
| `AlgebraicGeometry.Flat`, `IsFinite`, `UniversallyInjective` | `Mathlib/AlgebraicGeometry/Morphisms/Flat.lean:42`; `Finite.lean:42`; `UniversallyInjective.lean:48` | Flatness is affine-locally flat algebra; finite extends affine; universal injectivity is universal topological injectivity, not surjectivity. |
| `universallyInjective_eq_diagonal` | `Mathlib/AlgebraicGeometry/Morphisms/UniversallyInjective.lean:60` | Exactly the surjective-diagonal criterion. |
| `Scheme.pointSmallEtale` | `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:64` | Separably closed suffices for being a point; not for arbitrary same-field radicial lifts. |
| `Point.skyscraperSheafAdjunction` | `Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean:222` | Native stalk/skyscraper adjunction. |
| `HasEnoughPoints` | `Mathlib/CategoryTheory/Sites/Point/Conservative.lean:259` | A small conservative family; does not construct the design's strict functorial cochain rings. |
| `CategoryTheory.Sheaf.H` | `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | Ext from the constant integer sheaf, with natural-number degree. |
| `Matrix.rank`, `Matrix.kronecker` | `Mathlib/LinearAlgebra/Matrix/Rank.lean:132`; `Kronecker.lean:273` | Rank is cardinal rank converted to a natural; Kronecker is the product-entry matrix on product indices. |
| Affine cohomology/Euler comparison | `TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean:41`, `:113` | Euler comparison includes the field/base compatibility. |
| `Scheme.Hom.pushforwardTensorPullbackIso` | `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187` | Existing formula for locally free target factor; cited, not owned anew. |
| `Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom` | `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147` | Affine quasi-coherent base change. |
| `Scheme.Modules.isFiniteLocallyFree_pushforward` | `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236` | Finite, flat, locally finitely presented morphism. |
| `FiniteLocallyFreeSheaf.rank_pushforward_unit_apply` | `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:517` | Rank of the pushed unit. |
| `TauCeti.IsStrictlyHenselianLocalRing` | `TauCeti/RingTheory/Henselian/Strict.lean:99` | Henselian local ring with separably closed residue field. |
| `CategoryTheory.NatTrans.resolution`, `quasiIso_toResolution_app` | `TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean:128`, `:225` | Resolution and augmentation use the mono-unit condition. |
| `Scheme.GeometricPoint.ofPoint` | `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean:199` | Uses the separable closure of the residue field. |
| `LineBundleClass.IsAmple` | `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140` | Includes compactness and affine nonvanishing loci for positive powers; does not imply that the line itself is generated. |
| `InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple` | `TauCeti/AlgebraicGeometry/Cohomology/Ample.lean:75` | Existing coherent Serre vanishing on the proper noetherian base. |
| `Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le` | `TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean:100` | Finite affine cover and affine diagonal give the dimension bound. |
| `Scheme.IdealSheafData.shortExact_mulSequence` | `TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean:213` | Existing ideal-product sequence. |
| `FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul` | `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Cohomology.lean:131` | Existing pulled-back-bundle Euler formula; a bundle living only on the thickening is additional generality. |
| `TauCeti.AlgebraicGeometry.InvertibleSheaf` | `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170` | Full subcategory on the invertibility predicate. |
| `Scheme.Modules.Cohomology` | `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73` | Zariski sheaf cohomology after forgetting module structure. |
| `finrank_relativeFrobenius_of_smoothOfRelativeDimension` | `TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95` | Relative rank `p^n`; absolute version needs the perfect-base identification. |
| `isUniversalHomeomorphism_frobenius` | `TauCeti/AlgebraicGeometry/Frobenius/UniversalHomeomorphism.lean:122` | Native absolute Frobenius statement. |
| `TauCeti.brauerCohomologyEquiv` | `TauCeti/Algebra/CrossedProduct/Comparison.lean:274` | Existing field Brauer comparison omitted from §2.7: R02. |

The roadmap search was run on current main and open heads for Godement objects, finite locally free pushforward, Brauer comparisons, uniform regularity, radicial trades, evaluation-completeness and thickening detection. The board-package inventory was read before making absence claims. The closest-roadmap scopes and ownership sections were read in SchemeAndStackFoundations on main and in open revisions #2450, #4629, #5447, #6898 and #7182, and in PurityForFlatCohomology and StackPointsAndResidualGerbes on main. None makes this roadmap a second copy, drops one of its cited IDs, or introduces a competing owner of the board/letter/threshold constructions. The five open revisions' foundational ownership paragraphs occur respectively at `TauCetiRoadmap/SchemeAndStackFoundations/README.md` lines 10161, 9969, 10112, 9969 and 10145. The plan cites the main versions of its suppliers.

Overlap check: read SchemeAndStackFoundations (main and #2450, #4629, #5447, #6898, #7182), PurityForFlatCohomology and StackPointsAndResidualGerbes; shared scheme Frobenius, cohomology, duality and topological Godement foundations belong to SchemeAndStackFoundations or the pinned declarations it records and are imported here; PurityForFlatCohomology owns its supported/punctured-spectrum purity statements and shares no target here; StackPointsAndResidualGerbes owns residual gerbes and point-stack geometry, not the banded cochain gerbes here. Banded-gerbe classification belongs to AlgebraicModuliForArithmeticGeometry; weight modules belong to HeightsRationalPointsAndObstructions. The field Brauer comparison belongs to the pinned Tau Ceti library, with its record in QuadraticFormInvariants, and requires R02's citation.

### Headlines, downstream use and Lean boundary

The overview names four headlines: the cochain-to-twisted-module bridge (§2.7), uniform regularity (§0.4), the rank-one threshold (§5.1), and eventual regular alphabets (§4.2). All four have detailed statements with quantifiers and hypotheses. Their source counterparts were checked, including the threshold in OAI26lib `BrauerRestriction/RankOne.lean`, lines 34–58, and its construction in `RankOneProof.lean`, lines 49–80. The actual gap theorem is explicitly outside this part.

This is a design, with no `Suggested.lean`. Consequently there are no sorried theorems to probe for padding, no binder-elaboration output to compare, and no Lean imports, sorry'd data or `set_option` to audit in a package acceptance file. Elaboration: **not available (this lane does not elaborate)**. This report does not give a package-build acceptance. The future acceptance file must assess all four headlines against the pins; the existing scheme/module carriers alone do not provide the charged cochain, board and batch carriers. No substitute scalar theorem is proposed here.

For the downstream-use check I chose the bridge, the threshold and regular alphabets from the overview and the proposed consumers in the plan. Uniform regularity is separately checked above as their shared input.

Downstream use: bridge, 8 clauses: noetherian `X` and invertible `n` → §2.7; Godement `μ_n` cocycle and `g^n=1` → §§0.3, 2.1–2.2; banded gerbe and derived class → §2.7(i) with AlgebraicModuliForArithmeticGeometry §§4.1–4.3, 4.20; weight action → §2.7(ii) with HeightsRationalPointsAndObstructions §2.6a; finite constant rank and fixed-rank descent → §§2.3, 2.7(ii); tensor/dual/push compatibility → §§0.10, 2.3, 2.5; generic curvature iff zero étale class → §§0.3, 2.2, 2.7(iii); identification of that field class with `Br(K)` → SchemeAndStackFoundations §2.15 and `TauCeti.brauerCohomologyEquiv`, present at their providers but not cited by the design (R02).

Downstream use: rank-one threshold, 8 clauses: integral proper CM `X`, integral CM divisor and ample line → §5.1; dimension at least 2 and divisor dimension at least 1 → §5.1 with §0.6; opposite charges → §2.3; bound of neutral product → §§0.4, 2.6; neutral factors on the same thickening and the same matrix product indices → §§2.3, 5.1; bounded restrictions and nonzero sections → §§2.6, 5.1; constant chosen before the bundles and thickness inequality → §5.1 using §§0.4–0.6; generic line conclusion → §2.2 and §5.1's minor/factorization argument. No untied arbitrary comparison object is used.

Downstream use: regular alphabets, 8 clauses: perfect positive-characteristic board → §§1.2–1.4; arbitrary level → §2.8; finite-range alphabet of charges `g^z` → §4.1; exponent chosen after alphabet but before thickness and rows → §4.1; pushed bundles on `D_h` → §§0.8, 2.5; transported level preserving badness → §2.8(ii); row classes and batch with shore bounds and balanced ambient bounds → §§2.9, 3.1–3.3, 4.1; eventual `n³−c` with threshold depending only on the board and `c` → §4.2. The finite-pool/compression route gives precisely this quantifier order.

### Wording, arrangement and scope

The wording comparison covered the fifteen sampled targets and seven further passages: the Godement route (§0.3), the CM comparison (§0.4), negative vanishing (§0.5), new detection (§0.11), tilt conventions (§1.3), finite descent (§1.4) and the vacuum route (§6.3). No expressive passage, table or list of exercises was copied. The formal source's universe-zero normalized carriers are not transcribed as purported native Tau Ceti data.

There are 38 numbered-target locator paragraphs and 50 source mentions within them: OAI26lib 35, OAI26TCD 10, StacksEtale 2, LIE08 2 and Nit05 1. OAI26lib is a collection of modules, not a monograph with a chapter table; its named module families were compared with the layers. The manuscript contents, OAI26TCD lines 324–342, were also opened. Its sequence includes matrix-rank testing, cross matrices, root-stack source estimates, Frobenius graphs, a geometric construction and BSD; this roadmap neither reproduces that scope nor follows that sequence. Its dependencies force the chains §§1.3→2.8→2.9→4.1, 0.4→0.5→5.1 and 6.1→6.2→6.3→7.1, and the new detection input feeds §6.3. The grouping is mathematical, not a renamed run of source chapters.

Source independence: 22 passages compared with 5 sources; no copied expressive wording or reused tables found. Largest share OAI26lib, 35 of 50 source mentions in numbered-target locator paragraphs. Its module families and the OAI26TCD contents were compared with the roadmap: independent scope and grouping, with the principal order forced by the stated dependencies.

Research link: OpenAI (2026), OAI26TCD §§3–7 and OAI26lib's uniform-rank-gap development, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies the uniform regularity and rank-one machinery in that program. The connection is stated in the sources; the manuscript's main theorem is not a target here.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and estimates. The field is algebraic geometry; that development carries boards, twisted bundles, regular alphabets and the threshold. Native scheme, line-bundle and cohomology APIs give contact with the pins. The published-mathematics and importance/fit exceptions are covered for these targets.

## Not verifiable

- Lean elaboration, the one-tactic probe and the `#check` binder comparison: not available (this lane does not elaborate); there is no design-stage `Suggested.lean`.
- The external OpenAI development was read as text at its recorded revision, not rebuilt. This review checks the cited statements and proof inputs, not the entire external build.
- LIE08 was read in arXiv v4, and Nit05 in arXiv v1. The manifest explicitly records those versions; the published versions and their numbering were not independently checked. No claim here relies on an unexamined published numbering.
- The roadmap author's identity was not supplied, so an identity comparison with source authors was not possible. The central formal source is covered by the express maintainers' decision.

No source required for the sample was unavailable for lack of a legal copy. No automatic check was set aside as a false positive.

## Source issues

- **Error** in LIE08 at the paragraph after Definition 2.2.2.3, printed p. 5 (lines 212–214): the source says optimality over a regular scheme identifies generic period `n` with division-algebra degree `n`; it should be generic period `n`, while the index may exceed `n`; affects nothing.

For that source-only issue, take `K = ℂ((s))((t))((u))((v))` and the tensor of quaternion algebras `(s,t) ⊗ (u,v)`. Its sixteen basis monomials have distinct half-integral valuation classes modulo `ℤ⁴`, so a nonzero product has nonzero leading term: it is a division algebra of dimension 16 and degree 4. Its Brauer class is nonzero and killed by 2, hence has period 2. `Spec K` is regular. The design does not use the erroneous period/index identification.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "4583d255d1a9fcea9051f791a13c2dba0d998416", "job": "REV-DESIGN-RankGapsOnThickCrosses~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
