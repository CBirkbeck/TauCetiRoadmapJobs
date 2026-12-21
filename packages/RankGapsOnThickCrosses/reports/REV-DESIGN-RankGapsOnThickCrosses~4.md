<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40878#issuecomment-7907885015 -->
Review (codex) of 54d2d7b

Verdict: needs_changes

**Source independence:** 20 passages compared with 5 sources; no copied expressive wording or reused material found. Largest share OAI26lib, 35 of 50 source mentions in target locator paragraphs. Its module families and the OAI26TCD contents were compared: independent scope and grouping, with the principal order forced by dependencies.

**Research link:** OpenAI (2026), OAI26TCD §§3–7 and OAI26lib's uniform-rank-gap development, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies regularity, the rank-one threshold and comparison machinery. This connection is stated in the sources; the manuscript's main theorem is not a target here.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal development carrying these objects and estimates, meeting the published-mathematics and importance/fit tests for them. The subject is algebraic geometry; the source carries the bridge, bounds, threshold and alphabets. Native schemes, bundles, cohomology and Frobenius provide contact with the pins.

1. **F01** (P2) The uniqueness assertion for tilt data also needs x to be nonzero.

   An implementer cannot treat the tilt structure defined here as a property of the endomorphism under the stated hypotheses. In the API of §1.3, packages/RankGapsOnThickCrosses/design/README.md, lines 756–757, the text correctly proves that φ is determined on an integral X with y ≠ 0, but concludes “so being a tilt is a property of T”. The definition in lines 723–729 includes another isomorphism, φ_x. Take X = Spec 𝔽₃, H_x = H = O, x = 0, y = 1, w = 0, all marks zero, T = id and r = 1. This is a flag: its sections have no common zero. Set φ = id. Both φ_x = id and φ_x = 2·id satisfy φ_x(T* x) = 0 = x, and every remaining tilt condition is identical: T fixes every point, is finite flat and radicial, and has rank 1 = r². The two isomorphisms are distinct, since their values at 1 are 1 and 2. Thus uniqueness of φ does not establish uniqueness of the specified tilt data. OAI26lib, SurfaceFlags/Board.lean, lines 35–62, works on a panel; the general-flag extension here must retain this distinction.

   Keep the general flag definition and qualify this one API sentence: “On integral X with y ≠ 0, φ is determined by T. If also x ≠ 0, φ_x is determined as well, so the tilt data, when they exist, are unique; in particular this holds on a panel.” Two choices of φ_x then agree where x generates H_x, a dense open, and hence everywhere. Keep the point flag above as a negative-control Check: with x = 0 its two choices survive, whereas with x = 1 the equation forces the multiplier to be 1. This repairs the conclusion without narrowing the general definition or changing the panel results.

**Summary.** Both previous findings and both small corrections are repaired. One further qualification is needed: the uniqueness of tilt data on a general integral flag requires nonvanishing of x as well as y. The fifteen sampled targets have readable source evidence, and the supplier and section checks pass. There are no small corrections or format notes.

## Verified sound

The review covered the README's 38 numbered targets, their routes, Checks and dependencies; the plan's eight layers, 38 targets and 55 tests; and all five source entries. The previous findings were checked first, followed by every repaired passage and a search for the same patterns elsewhere. The prior review's computed rows were used for unchanged, unsampled material; its unsupported general assurances were not substituted for evidence. All fifteen targets in this round's seeded sample were checked against their locators. There were no maintainer notes or supplier additions.

The design retains the general geometric statements: arbitrary schemes for the cochain model, integral rather than only finite étale direct images, non-Gorenstein finite flat duality, imperfect-field controls, fixed-rank twisted descent, and separately quantified uniform bounds. Its continuations are explicitly proposed and are not suppliers. No computational algorithm, route-specific prime restriction, copied source passage, sorry'd data, set_option, or second plan of an existing roadmap was found. The author files were left unchanged.

### Previous findings and corrections

These quotations are from the revised design, not from its sources.

| Previous remark | Status | Repaired passage and verification |
|---|---|---|
| F01, characteristic-three Check | repaired | §1.3, lines 768–773: “if yw ≠ 0” and “differs from z² by 2yw ≠ 0, as 2 is invertible”. The point example now explicitly satisfies all three squaring equations and fails rank 1 versus 4. The plan's squares_char3 test agrees. |
| F02, field Brauer comparison | repaired | §2.7(iii), lines 1080–1082: “by the comparison of étale and Galois cohomology of a field (SchemeAndStackFoundations §2.15) followed by Tau Ceti's TauCeti.brauerCohomologyEquiv”. The route, needs, contracts and plan now name both inputs. Their field and coefficient generality matches; see the supplier and pinned-declaration tables below. |
| C01, coordinate flag described as a panel example | repaired | §1.4, lines 819–824, describes the base change of the coordinate flag's Frobenius and explicitly says it is not an instance of (ii). Its divisor map has degree 1, below the panel condition d ≥ 2. |
| C02, the two bundles in the trade proof | repaired | §3.2, lines 1358–1362: “let N₁ = f′*U·A_P and N₂ = f′*(U·i*A), two neutral classes on P”; “j*N₁ = j*N₂ = U·i*A”. Projection and nilpotent filtration now compare objects on the correct schemes. For dual numbers both Euler values are 2. |

No repair was marked not actionable. The repeated-pattern search included §§1.1–1.4 for assertions transferred from panels to general flags, §§0.10, 2.3 and 2.7 for constant rank, §§2.7 and 2.10 for the field comparison, and §§3.2–3.3 for the domains of restriction and direct image. R01 is another occurrence of the first pattern. The characteristic-power identity, the thickening rank, the locally noetherian contractivity criterion and the corrected coordinate example withstand the same tests.

### Sources: the seeded sample

No current locator is labelled unverified. OAI26lib paths in this report are relative to lean/OAI/AlgebraicGeometry/FunctionFieldBSD at the manifest's revision 25d68c0. The mathematical manuscript is the December 19 edition recorded in the manifest. Printed pages, rather than extraction page markers, were used. A source's narrower theorem is distinguished below from a general statement derived in the design.

| Sampled target | Text opened | Result |
|---|---|---|
| 0.2 Étale direct images along finite and integral morphisms | StacksEtale 04C2, lines 2917–2927; 03QP, 3829–3850; 0959, 3853–3880; 0EYP, 3882–3913; 04FZ, 3213–3229; 04DZ, 3033–3040; 03SI, 3130–3139; 03QC, 3802–3804 | Integral exactness, finite stalk products, integral base change, radicial full faithfulness and topological invariance have the stated hypotheses. Algebraic closedness is correctly retained for same-field lifts. |
| 0.6 Divisor sequences and Euler characteristics along nilpotent ideals | OAI26lib CoherentSheaves/CutEuler.lean, IsHypersurface.euler_cut and VB.euler_thick, lines 40–49, 95–107 and 128–142; NilBound.lean, euler_eq_nil, lines 100–104 | The negative conormal twists and the formula for a bundle on the thickening agree. The general nilpotent-ideal formula is the finite filtration argument written in the design; the source's equality after restriction is its consequence. Properness supplies finite Euler characteristics. |
| 0.7 The diagonal of a universally injective morphism | OAI26lib Gerbes/ClassTrade.lean and ClassSlab.lean, especially the latter's lines 35–45 and 65–74; native diagonal criterion below | The source uses the finite-flat case. The design derives the broader separated locally-finite-type assertion from a surjective closed diagonal with finitely generated nil ideal locally. Global nilpotence retains the noetherian hypothesis. |
| 0.10 Direct images of twisted modules | LIE08, Definitions 2.2.1.6 and 3.1.1.1; proof of Lemma 3.1.3.5, lines 413–421, and proof of Proposition 4.1.1.1, lines 853–864 | These passages use finite locally free pushforward of twisted sheaves. The design gives the local descent derivation of the general weight, rank, projection and base-change API, rather than attributing that whole API to either proposition. Inertia weight stays a; rank becomes d·r. |
| 1.1 Flags | OAI26lib SurfaceFlags/Basic.lean, BFlag and its operations, lines 44–57; Spec.lean, D, K and generatesD | The source uses normalized raw stalk data. The design instead states intrinsic line bundles and sections, with generation on the thickening. The two presentations' mathematical content matches; no native carrier is falsely claimed to exist. |
| 1.2 Flags over a base, split flags and panels | OAI26lib SurfaceFlags/Spec.lean, lines 26–80; Point.lean, lines 21–79; OAI26TCD Definition 3.5, printed p. 19, lines 1000–1008 | Degree ≥ 2, flatness, the finite-flat curve map, split marks, ampleness and integrality are explicit. The manuscript's two-curve cross is identified as a different configuration, not invoked as the definition of this panel. |
| 2.1 The cochain rings | OAI26lib Gerbes/Rings.lean, R0, R1, R2 and the five cofaces, lines 15–100 | Coface order and multiplication match. The large algebraically closed point family is explicit; strict pullback and the resolution are targets of §0.3. |
| 2.5 Direct images of classes | OAI26lib Gerbes/ClassDirect.lean, lines 28–39; ClassPush.lean, lines 32–110 | Constant rank, finite flatness, nonempty target, charge transport, composition, projection, base change and rank multiplication agree. |
| 2.6 Bounds, readiness and subframes | OAI26lib Gerbes/ClassMeasures.lean, lines 23–31; ClassFrame.lean, lines 23–69 | Bound controls both the bundle and its dual; readiness controls the dual twist. Readiness monotonicity correctly adds generation of the polarizing line. |
| 2.7 The bridge to twisted modules | LIE08 Definitions 2.2.1.6 and 3.1.1.1, Remark 3.1.1.2, Lemma 3.1.1.12, printed pp. 5–8, lines 192–197, 232–254, 329–342; OAI26lib Gerbes/AbsClass.lean, lines 29–38 and 81–108 | Inertial action, band change and fixed-rank descent agree. The formal source's primitive-root restriction is disclosed. The root-gerbe sign matches the supplier's positive Kummer convention after inversion of the band. The repaired field clause now has both required comparison inputs. |
| 3.2 Trades | OAI26lib Gerbes/ClassTrade.lean, lines 26–79; ClassSlab.lean, lines 35–74; OAI26TCD Lemma 5.3, printed pp. 26–27, lines 1359–1405 | The bonus and the nilpotent-diagonal comparison match. The named N₁,N₂ repair supplies the two equal restrictions used by the Euler argument. The manuscript is cited as a counterpart in its own setting. |
| 4.2 Regular alphabets | OAI26lib UniformRankGap/Approx.lean, Batch, lines 247–251, finite_pool, 283–305, Approx, 325–336, eventual_approx, 496–520; HermitianEndpoint/Frob.lean; OAI26TCD Lemma 5.3, printed p. 26, with Lemmas 4.2–4.4, printed pp. 23–24 | The finite pool gives a quadratic compression cost, absorbed in n³−c. The alphabet precedes its exponent threshold, which precedes all thicknesses and rows. The manuscript's source-bundle theorem is expressly outside this plan. |
| 5.1 The rank-one threshold | OAI26lib BrauerRestriction/RankOne.lean, Slab.Threshold and Slab.RankOne, lines 34–58; RankOneProof.lean, lines 49–80; OAI26TCD Lemma 5.5, printed p. 28, lines 1442–1455 and its proof | The formal source carries the general threshold. The README retains equal matrix products on the same product index set, not just an unspecified isomorphism, and the dimension and CM conditions needed by the extension/minor argument. The manuscript counterpart has different hypotheses and is not used to justify the generality. |
| 6.3 Shadows and the vacuum | OAI26lib UniformRankGap/Vacuum.lean, lines 35–125; ShadowVac.lean, lines 22–40; the Shadow, GapData and Eval definitions cited by the section | Positive rank is retained for vacuum conclusions, while zero-rank normalized dimensions are defined separately. The two H¹ detection steps now have §0.11 as a provider. The choices of A and C precede the varying reservoir. |
| 6.4 Correction of rows | OAI26lib UniformRankGap/Correct.lean, lines 18–19, 34–50 and 58–70; OAI26TCD display (5.2), printed p. 27, lines 1406–1410 | Infinite field and positive thickness are explicit. A frame at finitely many marks follows from avoiding finitely many determinant zero sets; the displayed manuscript injection is only a counterpart. |

For the uniform-regularity headline, the bound convention and iterate recurrence were also checked in OAI26lib CoherentSheaves/Bound.lean and IterBound.lean, lines 22–43. Nit05 Lemma 2.1(b), printed p. 10, lines 403–409, gives the CM shift used in §0.4(g). The additional comparison passages were §0.4's regularity convention, §0.11's detection route, §1.3's tilt conventions, §1.4's Frobenius construction and §2.2's curvature convention. UnitDetect.lean, lines 42–70, and Gerbes/Gerb.lean, lines 55–77, were opened for detection and curvature respectively. No new source or missing-reference request was needed.

### Adversarial computations

The rows record values and separating examples, not proofs by testing. Source and supplier checks supply the general proof-route evidence. Unchanged rows below retain computations from the prior review after checking their applicability to this text. The sampled targets, four headlines, all repairs and R01 have fresh checks.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 ranks and duality | Split degree-two map, rank-three bundle; A = k[s,t]/(s,t)² | Pushed rank 2·3 = 6; dim D(A) = 3 but dim D(A)/𝔪D(A) = 2, versus dim A/𝔪 = 1 | Finite-projective derivation does not assume Gorenstein | none |
| 0.2 stalk formula and radicial case | Spec ℂ → Spec ℝ; cubic purely inseparable extension of 𝔽₃(t)^sep | First stalk ℤ²; second same-field lift set empty but stalk ℤ; after algebraic closure, one lift gives ℤ | Algebraically closed field condition is necessary | none |
| 0.3 resolution and points | One algebraically closed point; omit a closed point of a curve | Augmented differentials id,0,id,0 give H⁰ = k, Hⁱ = 0 for i > 0; omitted skyscraper has ℤ → 0 | Resolution and conservative-family control agree | none |
| 0.4 regularity | O(−1) on ℙ¹ | At bound 0, h¹(O(−1)) = 0; at bound −1, h¹(O(−2)) = 1; CM regularity = 1 | Convention and CM shift agree | none |
| 0.4 uniform iterate error | q = 2,c = 3,d = −5; q = 3,c = 2,d = 1 | Bounds −20 → −4 → 1 = d+2c; 9 → 5 → 4 ≤ d+2c = 5 | Error stays uniform, including negative d | none |
| 0.5 negative vanishing | ℙ², O, bound −2 and C = 3 | For n ≤ −1, h⁰(O(n)) = h¹(O(n)) = 0; h²(O(−3)) = 1 | i < dimension is essential | none |
| 0.6 Cartier filtration | Double line in ℙ² | χ(O_D)+χ(O_D(−1)) = 1+0 = 1; wrong positive twist gives 1+2 = 3 | Sign correct | none |
| 0.7 diagonal | Frobenius on 𝔸¹ in characteristic 2; split two-point cover | Diagonal ideal (u−t) is nonzero with square 0; split diagonal has 2 points versus 4 in product | Radicial hypothesis distinguishes the cases | none |
| 0.8 Frobenius | Perfect characteristic 2 versus 𝔽₂(s) | Line bases have sizes 2 and 4: (1,t) versus (1,s,t,st); surface ranks 4 versus 8 | Absolute rank needs perfectness | none |
| 0.9 top cohomology | O(−2) → O on ℙ¹ | h¹: 1 ≥ 0; χ: −1 ≤ 1 | Directions correct | none |
| 0.10 twisted direct image | Split cover of degree 2, rank 3, weight 1 | Rank 6; inertia on each summand ζ, not ζ² | Weight is preserved, independently of rank | none |
| 0.11 detection | Fourth thickening of a line in ℙ² | Restriction h¹ = 3, ambient h¹ = 0; three linear-form targets have dimension 1 each; joint map rank 3, lone y rank 1 and kernel dimension 2 | Detection is not an incorrect vanishing claim | none |
| 1.1 flags | Coordinate triple and (x,y,y) on ℙ²; thickness zero | First common-zero set empty; second contains [0:0:1]; D₀ = V(1) = ∅ | Generation and zero-thickening conventions correct | none |
| 1.2 panels | Linear and quadratic flags on ℙ² | Degrees 1 and 4; quadratic split configuration has 8 marks | Degree-one flag is excluded from panels | none |
| 1.3 contractivity | Point, dual numbers, panel closed point | 0 = 0²; (ε) ≠ (ε)² = 0; on panel dim O = 2 and 𝔪/𝔪² ≠ 0 | Existing qualified criterion correct | none |
| 1.3 squaring | Characteristic 3, y = 1,w = 0; independent y,w; characteristic 2 | Point difference 2yw = 0 and three equations 1=1,0=0,1=1; independent difference 2yw ≠ 0 in char 3; difference 0 in char 2 | Previous F01 repaired | none |
| 1.3 uniqueness | Spec 𝔽₃, x = 0,y = 1,w = 0,T = id,r = 1 | φ_x multipliers 1 and 2 both send 0 to 0; φ sends 1 to 1; rank 1 = 1². With x = 1, multiplier 2 gives 2 ≠ 1 | Full tilt data not unique under the stated hypothesis | R01 |
| 1.3 thickening rank | Characteristic-2 surface Frobenius, D = V(u) | k[v] → k[u,v]/u², v ↦ v² has basis 1,u,v,uv, rank 4; reduced curve map has rank 2 | Thickening and reduced maps distinguished | none |
| 1.4 corrected coordinate example | Coordinatewise p-power map on ℙ² over an algebraic closure | Pullback O(1) = O(p), map rank p²; divisor degree 1 < 2 | Valid tilt, not an instance of the panel theorem | previous C01 repaired |
| 2.1 cofaces | Three scalar coordinates 2,3,5 | Three cosimplicial comparisons give 2=2,3=3,5=5; reversed last map would require 5=2 | Direction fixed by a nonconstant test | none |
| 2.2 curvature | Unit coordinates 2,3,5 | First boundary (3/2,5/2,5/3); (5/3)(3/2)/(5/2) = 1 | Curvature of a boundary is 1 | none |
| 2.3 dual convention | U = [[1,1],[0,1]], V = [[1,0],[1,1]] | (VU)ᵗ = [[1,1],[1,2]], while VᵗUᵗ = [[2,1],[1,1]] | Inverse transpose, not transpose, preserves the required order | none |
| 2.4 class rank | Empty scheme, index sizes 1 and 2 | Both underlying modules zero, while retained class ranks are 1 and 2 | Rank-preserving class convention has content | none |
| 2.5 push rank | Degree 2 with bundle rank 3; empty source of degree 0 | 2·3 = 6; 0·3 = 0 | Nonempty-target convention permits the degree-zero case | none |
| 2.6 bound versus readiness | O(−1) on ℙ¹; O on elliptic curve with L = O(P) | First bound 0, dual twist generated for t ≥ −1; second ready at 0 but at 1 unique section vanishes at P | Readiness monotonicity needs generated L | none |
| 2.7 rank and signs | Two disjoint points; n = 3; root of O(1) | Constant index gives (r,r), never (1,2); weight ζ versus wrong ζ²; inverted-band class −1 = 2 mod 3 versus +1 | Fixed rank and band sign agree | none |
| 2.7 repaired field comparison | ℝ and ℂ | ℝˣ/Nℂˣ = {±1}: split class +1, quaternion −1; over ℂ both H² and Br are 0 | Both comparison inputs and the new Check agree | previous F02 repaired |
| 2.8 roots | Dual numbers with 2 invertible; exponent N = 1 | (1+ε/2)² = 1+ε; for N = 1, g = 1 and the neutralization is 1 | Nilpotent lifting and trivial exponent agree | none |
| 2.9 balancing | Full warp, q = 2; weights (2,−1,−1) and (1,−1,−1) | Weighted sums 2·2−1−1 = 2 and 2·1−1−1 = 0 | Only the second is balanced; the twisted-position scale factor matters | none |
| 2.10 point-system comparison | One algebraically closed point, duplicated | H² is 0 for either system; endomorphisms of a trivial rank-r object are Mat_r(k) in either presentation | Comparison preserves descended objects, not raw cochain rings | none |
| 3.1 product bound | Two factors, b = 0,c = 3; empty product on an elliptic curve | Tensor error 3 ≤ 2(0+3) = 6; empty product O has h¹ = 1, so bound 0 fails | Empty-product exclusion is meaningful | none |
| 3.2 repaired trade route | Dual numbers over a point; k[t]/t³ | N₁,N₂ restrict to k; Euler values 1+1 = 2 = rank bonus; cubic case 1+1+1 = 3 | Restriction and projection formulas now compare the correct objects | previous C02 repaired |
| 3.3 motion | Scale 2, two factors; compression cost 3 | Rank multiplier 2⁴ = 16; upper endpoint 8 maps to 3+ceil(8/2) = 7 ≤ 8 | Rank exponent and compression direction agree | none |
| 4.1 rows | n = 2, four slots, three letters of weight 1 and one of weight −1 | Row length 4; total weight 3−1 = 2; empty tensor is the unit | Individual shore bounds do not assert neutrality of every row | none |
| 4.2 eventual estimate | q = 2,x = 3,c = 0 | n=12: 1+12n² = 1729 > 1728; n=13: 2029 ≤ 2197; n²(n−12) ≥ 169 for n ≥ 13 | Eventual cubic bound, not a bound for every n | none |
| 5.1 threshold and rank one | [[2,4],[3,6]]; dimension-one contrast | Determinant 12−12 = 0; matrix = (1,3/2)ᵗ(2,4); h¹(ℙ¹,O(−d)) = d−1 for d ≥ 1 | Factorization correct; surface-dimension hypothesis is essential to extension | none |
| 5.2 barrier | Neutral charge, both unit bundles | Both h⁰ equal 1, product 1 | Excluded by the no-generic-line hypothesis | none |
| 6.1 evaluation notions | O(1) on ℙ¹ | Evaluation k² → k has kernel dimension 1; Hom(O(1),O) = 0 versus Hom_k(k²,k) dimension 2 | Split evaluation and evaluation-completeness are substantive | none |
| 6.2 field hypothesis | ℙ¹ over 𝔽_{p²}, viewed over 𝔽_p | Kernel vector (ω^(p^n),−1) has image ω^(p^(2n))−ω = 0 at every n | Algebraic closedness in the supply assertion is not dropped | none |
| 6.3 normalization and detection | Rank 2, six sections; double direct sum; zero rank | 6/2 = 12/4 = 3; zero-rank value defined 0; detection still sees the dimension-3 group of §0.11 | Normalization and positive-rank restriction consistent | none |
| 6.4 finite-field control | ℙ¹ over 𝔽₂ with all three rational points | Three nonzero linear forms, each vanishing at one point; number nonvanishing at all three = 0 | Infinite-field hypothesis does real work | none |
| 7.1 comparisons | Empty ranks; pair warp | Normalized quantities 0 ≤ 0; pair weight 1−1 = 0 | Zero convention and balance consistent | none |
| 7.2 Euler and push normalization | Conic degree 4, thickness 2; scale-2 tilt | One-twist Euler difference 2·4 = 8; rank m pushes to 4m | Thickness factor and rank normalization agree | none |

### Supplier citations and order

Every external item on the needs lines was resolved at the current main version of its supplier. All four supplier roadmaps are on main, so no open revision is being consumed. In the following table, line numbers refer to TauCetiRoadmap/<supplier>/README.md. Grouped source-section ranges in the design are expanded to individual citations here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §0.4 | yes, 362 | yes | Quasi-coherent direct images and affine module equivalence. |
| 0.2 | SchemeAndStackFoundations §2.1 | yes, 4650 | yes | Small étale sites and sheaf operations. |
| 0.2 | SchemeAndStackFoundations §2.11 | yes, 5389; statement 5407–5414 | yes | Finite exactness and integral base change are imported. |
| 0.2 | EtaleCohomologyFoundations §F.0.4 | yes, 423; 442–453 | yes | Topological invariance, via SchemeAndStackFoundations §0.23a. |
| 0.3 | SchemeAndStackFoundations §2.1 | yes, 4650 | yes | Étale sheaf framework. |
| 0.3 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Topological Godement comparison; the strict étale construction is additional. |
| 0.4 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Coherent finiteness and Serre vanishing. |
| 0.4 | AlgebraicModuliForArithmeticGeometry §1.5 | yes, 551; regularity 620–630 | yes | Projective-space CM regularity, compared with the different coarse bound here. |
| 0.5 | SchemeAndStackFoundations §2.20 | yes, 6064; duality 6140–6143 | yes | Proper pure-dimensional CM Serre duality. |
| 0.6 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Finite-dimensional coherent cohomology for Euler characteristics. |
| 0.7 | SchemeAndStackFoundations §0.23 | yes, 2046 | yes | Universal-homeomorphism criteria. |
| 0.8 | SchemeAndStackFoundations §0.29 | yes, 2458 | yes | Absolute/relative Frobenius and the native rank theorem. |
| 0.9 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Dimension vanishing. |
| 0.9 | SchemeAndStackFoundations §3.3 | yes, 6861 | yes | Curve degree and Euler characteristic. |
| 0.10 | HeightsRationalPointsAndObstructions §2.6a | yes, 1018–1028 | yes | Weight-module carrier and finite-pushforward framework. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, 1672 | yes | Gerbes. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, 1746 | yes | Bands and inertia. |
| 1.4 | SchemeAndStackFoundations §0.9 | yes, 767 | yes | Descent of finitely presented data. |
| 1.4 | SchemeAndStackFoundations §0.29 | yes, 2458 | yes | Frobenius base change. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, 1672 | yes | Gerbe carrier. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, 1746 | yes | Banded morphisms. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, 1873 | yes | Neutralizations. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, 6952; conventions 6964–6972 | yes | Derived class; positive class of the root gerbe. |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes, 1018 | yes | Weight-a twisted modules; bridge restricts to finite constant rank. |
| 2.7 | SchemeAndStackFoundations §2.3 | yes, 4762 | yes | Torsors and their classes. |
| 2.7 | SchemeAndStackFoundations §2.15 | yes, 5597; statement 5602–5606 | yes | Every field and abelian étale sheaf; coefficients here are separable-closure units. |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes, 423 | yes | Universal-homeomorphism invariance. |
| 6.2 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Coherent finiteness and Serre vanishing. |
| 7.2 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Top-degree vanishing. |

The natural-home references, including AlgebraicModuliForArithmeticGeometry §1.5 in §§0.5 and 0.11, also resolve. The general inputs retained here explicitly distinguish their new generality from the cited supplier statements. No supplier addition or “must provide” contract is introduced. There is no upward or cyclic citation.

Dependency check output:

    candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 61 roadmaps, 219 edges, 0 problem(s)

Section check output:

    sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These successful structural checks do not decide the uniqueness assertion in R01.

### Pinned declarations and duplication by object

The plan's pins agree with lake-manifest.json: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The declarations below were opened at those pins. Prefixes omitted in a row are supplied by the named file's namespace.

| Declaration or object | Pinned file and line | Boundary checked |
|---|---|---|
| AlgebraicGeometry.Scheme.Hom.finrank | Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:89 | Pointwise rank; does not itself state the general bundle-rank multiplication rule. |
| AlgebraicGeometry.Flat, IsFinite, UniversallyInjective | Mathlib/AlgebraicGeometry/Morphisms/Flat.lean:42; Finite.lean:42; UniversallyInjective.lean:48 | Flatness is local algebraic flatness; finite includes affineness; universally injective does not include surjectivity. |
| universallyInjective_eq_diagonal | Mathlib/AlgebraicGeometry/Morphisms/UniversallyInjective.lean:60 | Surjective-diagonal criterion used in §0.7. |
| Scheme.pointSmallEtale | Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:64 | Separably closed suffices for a site point, not for the same-field lift formula. |
| Point.skyscraperSheafAdjunction | Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean:222 | Stalk/skyscraper adjunction. |
| HasEnoughPoints | Mathlib/CategoryTheory/Sites/Point/Conservative.lean:259 | Small conservative family; not the design's strictly functorial cochain rings. |
| CategoryTheory.Sheaf.H | Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60 | Ext from constant ℤ, natural-number degrees. |
| Matrix.rank, Matrix.kronecker | Mathlib/LinearAlgebra/Matrix/Rank.lean:132; Kronecker.lean:273 | Cardinal rank converted to ℕ; matrix product indices are explicit. |
| cohomologyPushforwardIsoOfIsAffineHom; eulerCharBelow_pushforward_of_isAffineHom | TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean:41,113 | Affine quasi-coherent comparison; Euler version retains the field/base compatibility. |
| pushforwardTensorPullbackIso | TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187 | Finite locally free target factor; imported. |
| isIso_pushforwardBaseChange_app_of_isAffineHom | TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147 | Arbitrary affine quasi-coherent base change. |
| isFiniteLocallyFree_pushforward; rank_pushforward_unit_apply | TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236,517 | Finite, flat, locally finitely presented; rank of the pushed unit. |
| TauCeti.IsStrictlyHenselianLocalRing | TauCeti/RingTheory/Henselian/Strict.lean:99 | Henselian local ring and separably closed residue field. |
| CategoryTheory.NatTrans.resolution; quasiIso_toResolution_app | TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean:128,225 | Mono-unit hypothesis is present. |
| Scheme.GeometricPoint.ofPoint | TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean:199 | Residue-field separable closure, as used in the comparison model. |
| LineBundleClass.IsAmple | TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140 | Compactness and affine nonvanishing loci for positive powers; generation of L itself is not included. |
| InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple | TauCeti/AlgebraicGeometry/Cohomology/Ample.lean:75 | Proper noetherian coherent Serre vanishing. |
| subsingleton_cohomology_of_isAffineOpen_of_card_le | TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean:100 | Finite affine cover and affine diagonal. |
| IdealSheafData.shortExact_mulSequence | TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean:213 | Native ideal-product sequence. |
| FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul | TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Cohomology.lean:131 | Formula for an ambient bundle; §0.6 also handles bundles living only on the thickening. |
| TauCeti.AlgebraicGeometry.InvertibleSheaf | TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170 | Full subcategory on the invertibility predicate. |
| Scheme.Modules.Cohomology | TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73 | Zariski cohomology after forgetting module structure. |
| finrank_relativeFrobenius_of_smoothOfRelativeDimension | TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95 | Relative rank p^n; absolute rank needs the perfect-base identification. |
| isUniversalHomeomorphism_frobenius | TauCeti/AlgebraicGeometry/Frobenius/UniversalHomeomorphism.lean:122 | Native absolute Frobenius theorem. |
| TauCeti.brauerCohomologyEquiv | TauCeti/Algebra/CrossedProduct/Comparison.lean:274 | Additive Brauer group of any field is isomorphic to continuous H² with separable-closure unit coefficients. The repaired bridge uses the inverse direction after étale–Galois comparison. |

Object searches covered main, the available open heads, the board inventory and pinned libraries: Godement constructions, finite pushforward, regularity, rank-one statements, cochain rings, radicial trades, evaluation-completeness and regular alphabets. The foundational matches are imported. The native projective-bundle rank-one equivalence is not a rank-one threshold for charged matrices. SchemeAndStackFoundations §2.20's derived dualizing construction and its noetherian module specialization do not replace §0.1's explicitly derived, non-noetherian finite-projective tensor–Hom formulas. Its topological Godement resolution is distinguished from the étale cochain construction. HeightsRationalPointsAndObstructions supplies weight modules; the new bridge does not construct a second general weight-module theory.

The board-package inventory contains no competing package entry. This roadmap is absent from main; there is no second copy or removed main-roadmap layer to reconcile. The five closest open heads preserve SchemeAndStackFoundations §2.15 and the cited foundational section subjects. Their scope paragraphs were read, as were the main scope sections of SchemeAndStackFoundations, PurityForFlatCohomology and StackPointsAndResidualGerbes. No cited ID is supplied only by an open revision, and no competing head edits this roadmap.

Overlap check: read SchemeAndStackFoundations (main and open revisions #2450, #4629, #5447, #6898, #7182), PurityForFlatCohomology and StackPointsAndResidualGerbes; shared scheme Frobenius, coherent cohomology, duality and topological Godement foundations belong to SchemeAndStackFoundations or its pinned library providers and are imported here. PurityForFlatCohomology owns supported and punctured-spectrum flat purity, with no shared target here. StackPointsAndResidualGerbes owns residual gerbes and point-stack geometry, with no shared construction here. Banded-gerbe classification belongs to AlgebraicModuliForArithmeticGeometry, weight modules to HeightsRationalPointsAndObstructions, and the field Brauer comparison to pinned Tau Ceti.

### Headlines, downstream use and Lean boundary

The four overview headlines are the bridge (§2.7), uniform regularity (§0.4), the rank-one threshold (§5.1), and eventual regular alphabets (§4.2). Their detailed clauses and hypotheses are present in those sections. The actual rank-gap theorem is explicitly assigned to a proposed continuation; this design does not claim to prove it.

There is no Suggested.lean at this design stage. Consequently there are no sorried signatures to probe, binder outputs to compare, or package imports and docstrings to audit. Elaboration: not available (this lane does not elaborate). No package-build acceptance is claimed. At the package stage all four headlines must be assessed; schemes, line bundles and module cohomology exist at the pins, but the charged cochain, board and batch carriers used by three headlines are constructions of this roadmap. This design does not insert a scalar stand-in for them. The plan's proposed Lean identifiers are not existing declarations.

For the downstream-use check, the bridge, threshold and alphabet theorem were taken from the overview and the plan's proposed consumers. Uniform regularity is the shared headline input checked separately above.

Downstream use: bridge, 8 clauses: noetherian X and invertible n → §2.7; Godement cocycle with g^n = 1 → §§0.3, 2.1–2.2; banded gerbe and derived class → §2.7(i), AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20; weight action → §2.7(ii), HeightsRationalPointsAndObstructions §2.6a; finite constant rank and fixed-rank descent → §§2.3 and 2.7(ii); tensor/dual/push compatibility → §§0.10, 2.3 and 2.5; generic curvature iff zero étale class → §§0.3, 2.2 and 2.7(iii); field Brauer identification → SchemeAndStackFoundations §2.15 and TauCeti.brauerCohomologyEquiv, now both cited.

Downstream use: rank-one threshold, 8 clauses: integral proper CM X and ample line → §5.1; integral CM effective divisor and dimensions ≥ 2 and ≥ 1 → §§0.6 and 5.1; opposite charges → §2.3; bound of neutral product → §§0.4 and 2.6; neutral factors with the same matrix product indices on dD → §§2.3 and 5.1; bounded restrictions and nonzero sections → §§2.6 and 5.1; C chosen before bundles with d ≥ 2b+C → §5.1 using §§0.4–0.6; generic line conclusion → §2.2 and §5.1's extension, minors and factorization argument.

Downstream use: regular alphabets, 8 clauses: perfect positive-characteristic board → §§1.2–1.4; arbitrary level → §2.8; finite-range alphabet of charges g^z → §4.1; exponent chosen after alphabet but before thickness and rows → §4.1; pushed bundles on D_h → §§0.8 and 2.5; transported level preserving badness → §2.8(ii); row classes and batch with shore and balanced ambient bounds → §§2.9, 3.1–3.3 and 4.1; eventual n³−c with threshold depending only on the board and c → §4.2.

### Wording, arrangement, licences and scope

The wording comparison covered the fifteen sampled targets and the five additional passages listed above, using all five recorded sources. Formulas and standard terminology coincide where forced by the mathematics, but no expressive sentence, proof plan, exercise list or table was reproduced. No external Lean declaration is copied into a Suggested.lean file, because this is still a design.

There are 38 numbered-target locator paragraphs, with 50 source mentions: OAI26lib 35, OAI26TCD 10, StacksEtale 2, LIE08 2 and Nit05 1. OAI26lib is organized as module families rather than a book's chapters; those families and the manuscript's contents (OAI26TCD lines 324–342) were compared with the roadmap. The manuscript proceeds through matrix rank tests, two-curve crosses, root-stack source estimates, Frobenius graphs, a geometric construction and BSD. That scope is not reproduced here. The chains §§0.4 → 0.5 → 5.1, §§1.3 → 2.8 → 2.9 → 4.1 and §§6.1 → 6.2 → 6.3 → 7.1 are forced by the stated inputs; the roadmap's grouping is derived from these mathematical needs.

The five texts are legally cached from the Stacks project, arXiv and the source authors' repository. LIE08 and Nit05 are explicitly cited by the preprint versions actually read. The central notions and headline estimates occur in the OpenAI formal development: cochains and the bridge in Gerbes, uniform bounds in CoherentSheaves, the threshold in BrauerRestriction and alphabets in UniformRankGap. Their non-refereed status is disclosed and falls within the maintainers' first scope decision. The field is algebraic geometry, and the pinned schemes, line bundles, cohomology and Frobenius APIs supply the starting layer.

Source independence: 20 passages compared with 5 sources; no copied expressive wording or reused material found. Largest share OAI26lib, 35 of 50 source mentions in target locator paragraphs. Its module families and the OAI26TCD contents were compared: independent scope and grouping, with the principal order forced by dependencies.

Research link: OpenAI (2026), OAI26TCD §§3–7 and OAI26lib's uniform-rank-gap development, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies regularity, the rank-one threshold and comparison machinery. This connection is stated in the sources; the manuscript's main theorem is not a target here.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal development carrying these objects and estimates, meeting the published-mathematics and importance/fit tests for them. The subject is algebraic geometry; the source carries the bridge, bounds, threshold and alphabets. Native schemes, bundles, cohomology and Frobenius provide contact with the pins.

## Not verifiable

- Lean elaboration, the one-tactic probe and the binder comparison: not available (this lane does not elaborate); there is no design-stage Suggested.lean.
- The external OpenAI development was read as text at the recorded revision, not rebuilt. This report does not certify its entire build.
- LIE08 was read in arXiv v4 and Nit05 in arXiv v1. Their published versions and numbering were not independently checked; the manifest discloses the versions used.
- The roadmap author's identity was not supplied, so a comparison of that identity with source authors was not possible. The central OpenAI source is covered by the express maintainers' decision.

No sampled source was unavailable for lack of a legal text. No automatic check was set aside as a false positive.

## Source issues

- **Error** in LIE08 at the paragraph after Definition 2.2.2.3, printed p. 5 (lines 212–214): the source says generic period n on a regular scheme determines division-algebra degree n; it should be generic period n, while the index can be larger; affects nothing.

For this source-only issue, over K = ℂ((s))((t))((u))((v)), the quaternion tensor (s,t) ⊗ (u,v) has sixteen basis monomials with distinct half-integral valuation classes modulo ℤ⁴. Leading terms show it is division, of dimension 16 and degree 4. Its nonzero Brauer class is killed by 2, so its period is 2. Spec K is regular. The design does not use this erroneous period/index identification.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "54d2d7b134beaf9183b0041b70ee712555bdd582", "job": "REV-DESIGN-RankGapsOnThickCrosses~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
