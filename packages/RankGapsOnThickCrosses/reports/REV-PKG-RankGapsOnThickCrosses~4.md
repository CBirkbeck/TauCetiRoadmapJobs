<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7917900786 -->
Review (codex) of 7961953

Verdict: needs_changes

**Source independence:** 20 passages compared with 5 sources, with no copied prose found; largest share OAI26lib, 28 of 39 source appearances in numbered-section Locator paragraphs (10 OAI26TCD, 1 LIE08). OAI26lib's file organization and OAI26TCD's contents, printed p.7, were compared with the layers: independent. Dependencies force cochains before bounds, motions before regular alphabets, and threshold before barrier; the manuscript instead begins with rank tests and two-curve matrices.

**Research link:** OpenAI (2026), OAI26lib's `Approx`, `RankOneProof` and `Supply`, develops these inputs for its function-field argument; OAI26TCD §§3–6 gives the related two-curve construction. Lieblich (2008), §§2–3, connects weighted modules on gerbes to Brauer and period-index theory. This rests on the source text read.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the OpenAI/math development underlying boards, alphabets and threshold. The field is algebraic geometry. Its lowest rung uses native schemes and cohomology; the gerbe bridge connects to Lieblich, Compositio Mathematica 144 (2008), as established in the preceding review. No uncovered scope failure was identified.

1. **F01** (P2) The empty-scheme Check needs unequal index sizes for its classes to be distinct.

   The Check contradicts the equivalence relation it is meant to test. In §2.4 of `packages/RankGapsOnThickCrosses/README.md`, lines 572–574, arbitrary indices `I` and `J` give isomorphic bundles on the empty scheme, followed by “Their classes are distinct because the index sizes are kept”. Take `I = {0}` and `J = {1}`: both sizes are 1, all matrix entries lie in the zero ring, and the unique maps in either direction are inverse. The definition immediately above therefore identifies their classes. OAI26lib, `Gerbes/Classes.lean`, `TC.Rep`'s setoid and `TB.cls_eq_iff` (lines 40–56), likewise impose isomorphism **and equality of cardinalities**, not equality of index sets.

   Change only the Check to say “Their classes are distinct when `#I ≠ #J`”. With sizes 1 and 2, the bundles are still isomorphic but their classes differ; with sizes 1 and 1 their classes agree. Both cases then agree with the intended quotient and rank map. The definition and headline statements need no change.

**Summary.** The previous affine-projection-formula finding is repaired, and both the consumer file and the integrated supplier signatures elaborate. One P2 finding remains: the empty-scheme Check asserts distinct classes without requiring different index sizes. There are two small corrections and no format notes.

## C01 — Three supplier identifiers also occur in another open addition.

`packages/RankGapsOnThickCrosses/additions.json`, line 1, assigns SchemeAndStackFoundations §§0.32–0.34 to direct images, the diagonal and Frobenius thickenings. PR 4629 assigns those same identifiers to G-rings under strict henselization, universal injectivity tested at closed points, and weakly normal rings (`TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2662, 2680 and 2706 at that head). The second to merge renumbers its additions and their citations. These are different objects; this package need not depend on that revision. This carries forward the previous correction, whose repair report correctly explains why the package cannot pre-emptively choose other identifiers.

## C02 — The opening summary stops at the next consumer rather than naming the filed end goals.

The Summary of `packages/RankGapsOnThickCrosses/README.md`, lines 3–9, names the uniform gap and its proposed Part II. The filed text's “Why it matters for the library”, board issue 40650, names the further conditional end goals: divisor classes spanning Frobenius-fixed ℓ-adic H²(1) for smooth projective schemes of dimension at most two over finite fields, and finiteness of Ш with the rank and leading-coefficient formula for abelian varieties over global function fields, in DivisorClassesOnSurfacesOverFiniteFields. Add those goals and the intended route through Part II to the opening, preserving the qualification that this part supplies machinery and proves neither manuscript headline. This is a correction to the motivation, not a missing mathematical target or a new supplier edge.

## Verified sound

The review revisited the repaired addition and the changed §6.2 Check, the fifteen seeded sections, all eleven supplier units, both Lean contributions, metadata and source manifest, and the seven filed sections. For unchanged, unsampled material the previous round's explicitly computed adversarial rows were retained; an uncomputed assertion of soundness was not used as a replacement for the sample. No maintainer notes were supplied. `core = true` matches the algebraic geometry built here.

The edits inspected introduce a general affine formula, not a route-specific special case. There is no computational algorithm, sorry-valued definition, option override or upward dependency. The consumer owns the boards, cochain presentation and rank-gap machinery; the general additions retain their supplier ownership. The proposed continuation remains separate.

### Previous remarks and repeated patterns

| previous remark | disposition | repaired passage and verification |
|---|---|---|
| F01, narrowed affine projection formula | repaired | The direct-image addition, lines 19–25, now states “for `f` affine, `M` quasi-coherent on `X` and `G` quasi-coherent on `Y`” and “Neither flatness nor finiteness is asked of `G`”. For `ℤ → ℤ[t]`, `G = ℤ/2`, both sides are `𝔽₂[t]`; the canonical map sends `1 ⊗ t^i` to `(1 ⊗ 1) ⊗ t^i`. |
| C01, supplier identifier collisions | remains applicable | The addition identifiers remain 0.32–0.34. Their subjects still differ from the three headings read in PR 4629; see C01. |
| C02, zero-only split-evaluation example | repaired | §6.2 now uses “two projective lines over `k` meeting in one rational point” and says “the evaluation `O_X → O_X`, `e_1 ↦ 1`, is the identity”. The normalization sequence gives `H⁰(O_X) = ker(k² → k) = {(a,a)} ≅ k`; the realization map is the identity on `H⁰(N)`. The concluding two-point observation correctly has kernels `W` and `V`. |

The projection-formula pattern was checked in §§2.5, 3.2, 3.3, 6.2 and 7.2 and the regularity, detection and twisted-direct-image additions: their bundle coefficients satisfy the finite-locally-free formula, while the new affine theorem includes torsion coefficients. The new non-affine negative control is correct: for the punctured plane and `G = O/(x)`, sections are `k[y]` on the source of the projection map and `k[y,y⁻¹]` on its target. The earlier global-section-generation repair remains in the regularity addition: it chooses module generators of H⁰, not merely sheaf generators. The normalized-presentation comparison, balanced-only ambient bounds and source proof-status distinctions remain present.

### Source sample

OAI26lib file names in this table are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, at the recorded commit `25d68c0`. They were read as source text. Statements about the manuscript are counterparts, not claims that it proves the different board formulation. No author-marked unverified locator was found.

| sampled target | source locator read | comparison |
|---|---|---|
| 1.3 Tilts and boards | `SurfaceFlags/Board.lean`, `Panel.Tilt`, `Tilt.Over`, `Tilt.Contractive`, `Tilt.onD`, `Board`, lines 35–89 | The source requires positive scale, finite-flat rank, fixed marks and contraction. The README distinguishes thick-map rank r² from reduced-curve rank r. |
| 1.4 Frobenius tilts and the existence of boards | `SurfaceFlags/Frobenius.lean`, `absTilt`, `high_tilt`, `high_board`, lines 81–94, 132–182 | Perfectness and smoothness for the rank computation are retained. The source's panel formulation and the native extension are distinguished; only finitely many marks are descended. |
| 2.2 Twisted lines, curvature and gerbes | `Gerbes/Gerb.lean`, `curb`, `IsGerb`, `TL.curv`, lines 55–77, 132–137 | Curvature is the inverse multiplicative coboundary; local curvature is stable under arbitrary base change. The additional cocycle criterion uses the explicit Godement supplier. |
| 2.4 Classes | `Gerbes/Classes.lean`, `TC.Rep`, `TB.cls_eq_iff`, `rank`, `Charge`, lines 30–56, 112–129 | The definition includes a cardinality tag, as required on ∅. The Check omits the unequal-size qualification: R01. |
| 2.6 Bounds, readiness and subframes | `Gerbes/ClassFrame.lean`, `Ready`, `eventually_ready`, `Subframe`, `Ready.subframe`, lines 23–47 | Readiness uses the twisted dual; subframes include the rank equality and a generic isomorphism. The README's integral hypothesis covers its readiness implication. |
| 2.7 The bridge to twisted modules | `Gerbes/AbsClass.lean`, `HasClass`, `exists_hasClass`, `exists_class`, `HasClass.br_zero_iff`; LIE08 Definitions 2.2.1.6, 3.1.1.1, Remark 3.1.1.2, Lemma 3.1.1.12 | The OAI statement uses a chosen primitive root; the README explicitly describes its gerbe equivalence as an outline beyond that source. LIE08 uses pullback inertia and describes twisted descent and change of band. The weight sign and inverse band in the root-gerbe Check agree. |
| 2.8 Lifting of roots, and levels | `Gerbes/LiftRoot.lean`, `r0_lift_root`, `lift_curv`, lines 27–86; `Gerbes/LiftGerb.lean`, `gerbMap_lift_root`, lines 23–69; `UniformRankGap/Level.lean`, `Level`, lines 27–36 | Integral universally injective maps suffice for lifting; surjectivity is used for reflection and uniqueness. Level equations retain the inverse `Q* g` factor. OAI26TCD §3.5.1, printed p.22, concerns the different pointed-gerbe configuration. |
| 2.9 Warps, looms and batches | `ThickenedCross/Warp.lean`, `Warp`, `scale`, lines 25–36; `UniformRankGap/Approx.lean`, `loom`, `Batch`, lines 170–171, 247–251 | The plain pivot and weighted balancing are present. A batch bounds members on the shore and only balanced looms on X. |
| 2.10 Change of point system | `Gerbes/Rings.lean`, `R0`, `prodR0`, `R1`, `R2`, lines 159–193; SSF addition 2.27 | The source supplies cochain rings, not the new union-system comparison. The latter is explicitly an outline via the supplier's monad projections and cohomology comparison, not an isomorphism of raw product rings. |
| 3.1 Regularity, applied | `Gerbes/ClassBound.lean`, `eventually_prod_bound`, `bound_nil`, lines 36–63; `CoherentSheaves/IterBound.lean`, `bound_iter`, lines 22–35 | Nonempty products and q≥2 are retained. The native addition proves the iterate claim on vector bundles. OAI26TCD Definition 4.1 and Lemma 4.2, printed pp.22–23, use the disclosed shifted regularity convention. |
| 3.3 Motions | `UniformRankGap/Motion.lean`, `residual`, `Motion`, `bonus`, `Compress`, lines 87–113; `MotionBasic.lean` | The bonus is pulled back and residual factors omit the spindle. The README restricts pushes to finite-flat constant-rank maps instead of using junk push values. |
| 4.1 The regularisation condition | `UniformRankGap/Approx.lean`, `Approx`, lines 325–336 | The exponent is chosen after the finite-range alphabet, before thickness, gauge and row index. The row has n² factors and equality is equality of classes. |
| 4.2 Regular alphabets | `UniformRankGap/Approx.lean`, `eventually_approx`, lines 496–520 | Perfectness, eventual n and bound n³−c match. The constant cost is chosen before the alphabet. OAI26TCD Lemma 5.3, printed p.26, has a related neutral-product estimate, not the same theorem. |
| 5.1 The rank-one threshold | `BrauerRestriction/RankOne.lean`, `Threshold`, `RankOne`, lines 34–58; `RankOneProof.lean`, instance at 49–66 | Positive thickness, opposite charges, exact tensor equality, thin bounds and nonzero sections match. The proof uses the stated CM dimensions and constants `2c_D + 2c_X + c_tensor`. OAI26TCD Lemma 5.5, p.28, is properly distinguished. |
| 6.2 Split evaluation and the supply | `UniformRankGap/EvalEventual.lean`, `EvalSplit`, `VB.eventually_evalSplit`, lines 35–37, 122–128; `EvalComplete.lean`, `of_probes`, `fwd_of_probes`, lines 49–67, 105–114; `Supply.lean`, `supply`, lines 125–138 | Algebraic closure, contraction and vector-bundle pushes appear in the source. Supply has the stated uniform choices and density q^(−2m). OAI26TCD Lemma 5.4, printed pp.27–28, supplies its reference-bundle counterpart. |

StacksEtale tags 03PO, 04C2, 03QP, 04FZ and 04HX were reopened: they support algebraically closed geometric points, integral exactness, the finite stalk formula, fully faithful integral universally injective pushforward and the strict-local-ring identification. LIE08 Lemma 3.1.3.5 works under the Noetherian convention at the beginning of §3.1.3; its proof and Proposition 4.1.1.1's proof support the finite-push route. Nitsure Lemma 2.1(b), printed p.10, has the bound `r ≥ m−i`, as used in the regularity comparison. The sources service added the missing Nit05 manifest entry; the author's four entries were not rewritten.

### Adversarial computations

These rows cover all fifteen sampled targets, the headlines, the repaired passages and the finding. Numerical rows for untouched, unsampled material are carried from the previous round where explicitly computed; no row below substitutes “checked” for a value.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1–1.2 flags and panel degree | coordinate plane; conic polarization | Three coordinates have common zero ∅; `(x,y,y)` has `[0:0:1]`. Polarization O(a) gives degree a²: 1 for a=1, 4 for a=2, with 8 marks. | Separates flags and panels | none |
| 1.3 thick-map rank | characteristic 2, D=V(u) in the affine plane | `k[u,v]/u²` over `k[v²]` has basis `1,u,v,uv`, rank 4; reduced `k[v]` has basis `1,v`, rank 2. | r² versus r | none |
| 1.3 zero exponent and power condition | identity; characteristic 3, scale 2 | Identity rank 1=1²; at a smooth closed surface point m/m² has dimension 2, so m≠m². `(y+w)²−y²−w²=2yw≠0`. | Contractivity and power condition substantive | none |
| 1.4 Frobenius scalars | k=𝔽₄, p=2, e=0,1,2 | Surface ranks 1,4,16; scalar squaring is nonidentity, fourth power identity. Contraction begins at e=1. | Correct scalar and exponent qualifications | none |
| 2.2 curvature sign | Čech triple, units L01=2,L12=3,L02=5 over ℚ | ∂L=6/5; curv L=5/6. A coboundary with ratios 2,3,6 has curvature 6/(3·2)=1. | Inverse convention fixed | none |
| 2.3 dual and zero rank | noncommuting matrices; empty index | `(AB)^T=B^TA^T`; inverse transpose restores the charge order. The unique 0-by-0 matrix satisfies every charge relation and has rank 0. | No charge uniqueness inferred at rank 0 | none |
| 2.4 classes on ∅ | singleton I and singleton J; sizes 1 and 2 | In both cases raw bundles are isomorphic. Rank tags are (1,1), hence equal classes, versus (1,2), hence distinct classes. | Check false for equal sizes | R01 |
| 2.6 readiness and bounds | O(−1) on ℙ¹; O(P) on an elliptic curve | Readiness threshold −1; bound threshold 0. Elliptic h⁰(O)=h⁰(O(P))=1, but O(P)'s section vanishes at P. | Monotonicity needs globally generated L | none |
| 2.7 weights and band | μ₃, weight 1; root of O(1) | Inertia ζ versus wrong ζ²; root-gerbe inverse band has class −1=2 mod 3, matching inverse coboundary. | Signs agree | none |
| 2.7 constant rank and Brauer | two points; ℝ | Fixed index r gives (r,r), never (1,2). Norm quotient ℝ×/N(ℂ×)={±1}; split class +1, quaternion −1. | Both equivalence and zero criterion distinguish examples | none |
| 2.8 roots | dual numbers in characteristic 3, n=2 | `(1+2ε)²=1+ε`, reduction 1; other root reduces to −1. For n=3, `(1+ε)³=1` and both 1,1+ε reduce to 1. | Invertibility of n necessary for uniqueness | none |
| 2.9 loom | q=2, weights (1,−1,−1) and (2,−1,−1) | Weighted sums 0 and 2; charges 1 and g². Without correction the first charge is Q*g/g². | Balance and correction used | none |
| 2.10 point systems | algebraically closed point with one or two points in the family | C⁰=k versus k²; equalizers k versus diagonal k; higher cohomology 0 in each. | Comparison does not identify raw rings | none |
| 3.1 bounds | O(5), O(1)⊗O(1) on ℙ¹ | O(5) regularity starts at −6, its dual at 4. Each O(1) has bound 0, their tensor has least bound 1. | Dual and tensor error term needed | none |
| 3.2 trade | Frobenius fibre k[t]/t³ | Graded lengths 1+1+1=3; bonus rank 3 and Euler value 3=1·3. | Nilpotent Euler route | none |
| 3.3 motion | scale 2, two positions, cost 3 | Rank multiplier 2⁴=16; bounded recurrence excess 8 maps to 3+ceil(8/2)=7≤8, and 0 maps to 3≤8. | Square rank and uniform accumulation agree | none |
| 4.1 rows | p=2,e=1,n=2, rank-one input | Push rank 4; four factors; rank of row and ambient restriction both 4⁴=256. At n=0 row rank is 1, no eventual theorem is claimed there. | Quantifiers and rank agree | none |
| 4.2 cubic bound | q=2,x=3,c=0 | n=12:1729>1728; n=13:2029≤2197. | Eventual qualification essential | none |
| 5.1 threshold | matrix [[2,6],[1,3]]; neutral bundle on 4D in ℙ² | Determinant 0, factor `(1,1/2)^T(2,6)`; replace 3 by 4 and determinant is 2. On 4D, 1 restricts to 1; H⁰(O(−4))=H¹(O(−4))=0. | Rank-one and extension tests | none |
| 5.2 barrier | neutral charge and O on every thickening | 1=curv(1); section 1 persists on both sides. | No-generic-line hypothesis indispensable | none |
| 6.1 evaluation | O(1) on ℙ¹ | Section dimension 2, fibre rank 1; Hom(O(1),O)=0 while Hom_k(k²,k) has dimension 2. | Evaluation-completeness not automatic | none |
| 6.2 repaired Check | nodal union of two projective lines, M=O | H⁰=ker(k²→k)=k; evaluation O→O is id; realization Hom(O,N)→Hom_k(k,H⁰N) is id on H⁰N. | Positive-rank nonintegral example | none |
| 6.2 removed Check | (V,W) on two points | Fibre kernels W and V; split forces V=W=0. | Retained observation true | none |
| 6.2 Frobenius/supply | ℙ¹ in char 2; q=2,m=1 | F_*O(1)=O², evaluation dimensions 2→2. Extra surface push multiplies rank by 4; density ≥r/(4r)=1/4. | Splitting and density | none |
| 6.2 field hypothesis | ℙ¹ over 𝔽_(p²), viewed over 𝔽_p | `(ω^(p^n),−1)` maps to `ω^(p^(2n))−ω=0`. | Nonzero kernel without algebraic closure | none |
| 6.3 detection and normalization | fourth plane line; rank 2 bundle with 6 sections | H¹ dimension 3; three coordinate targets dimension 1, joint rank 3. `6/2=12/4=3`; rank-zero value 0. | Joint detection and totalization | none |
| 6.4 finite-field avoidance | x,y,x+y | At (1,1) over ℚ:1,1,2; over 𝔽₂ at least one is 0 for each vector. | Infinite-field hypothesis used | none |
| 7.1–7.2 comparisons | pair warp; double/fourth plane line | Pair weight 1−1=0. χ(O_2D)=1+0=1, wrong positive twist gives 3. h¹(O_4D)=h²(O(−4))=3. | Balance, conormal sign and shift | none |
| SSF 0.32 affine formula | ℤ→ℤ[t], G=ℤ/2,M=B | Both tensors 𝔽₂[t], monomials map identically. For f=id both sides G⊗M; for M=0 both 0. | Previous F01 repaired | none |
| SSF 0.32 non-affine control | punctured affine plane, G=O/(x) | Source sections k[y], target k[y,y⁻¹]; y⁻¹ absent from image. | Affineness cannot simply be dropped | none |
| SSF 0.32 duality | k[s,t]/(s,t)²; k[t]/t² | First algebra and its dual both dimension 3 but minimum generators 1 versus 2; second dual is free of rank 1. | Dualizing module necessary | none |
| SSF 0.33–0.34 | characteristic 3 diagonal; imperfect char-2 affine line | Diagonal ideal (u−t) has cube 0 and nonzero square. Over 𝔽₂(s) absolute Frobenius has basis 1,s,t,st, rank 4. | Nilpotence and perfectness distinctions | none |
| SSF 2.26–2.27 | ℂ→ℝ; inseparable degree 3; one-point complex | Two complex lifts give ℤ². Over 𝔽₃(t)^sep same-field lift set empty gives 0 versus actual stalk ℤ; algebraic closure gives one lift. Differentials 0,id,0,id give H⁰=ℤ, higher 0. | Indexing fields and acyclicity | none |
| SSF 2.28–2.29 | dual numbers; O(−2)→O on ℙ¹ | Euler 2=1+1; top dimensions 1≥0, Euler difference 1−(−1)=2=cokernel length. | Filtration and inequality directions | none |
| AMAG 1.8 resolutions | degree 4/6 on ℙ¹ | Endpoint sections span 2<5 and 6<7; full H⁰ generators span 5 and 7, making H¹ of the kernel zero. | Earlier repair retained | none |
| AMAG 1.8 tensor/pullback | O(2)⊗O(−3); degree-3 pullback of O(−2) | Regularity thresholds −3,2,0; −3+2+1=0. Pullback threshold 5, while 3·1=3 fails and 3·(1+1)=6 suffices. | Constants substantive, no padding | none |
| AMAG 1.9 | O(a) on ℙ¹, dual regular at b=a−1 | At n=−b−2 the twist is O(−1), h⁰=0; next twist O has h⁰=1. | Negative threshold sign | none |
| HRPO 2.30 | degree-2 cover, μ₃-weight 2 | Rank 1 pushes to 2; inertia remains ζ², not ζ⁴=ζ; empty-cover rank 0=0·1. | Degree does not multiply weight | none |

### Suppliers and ownership

SSF abbreviates SchemeAndStackFoundations, AMAG AlgebraicModuliForArithmeticGeometry, and HRPO HeightsRationalPointsAndObstructions only in this report. Main is `c1c913c51960`. The following table records the resolved consumer citations and the additions' cross-roadmap needs. “Addition” means the supplied unit, not an already proved library result. Layer-and-subject citations resolve by the README's explicit input table and supplier contracts.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §0.9 | main, line 767 | yes | finite-presentation descent |
| 1.4 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | absolute/relative Frobenius |
| 1.4 | SchemeAndStackFoundations §0.34 | addition | yes | line powers and smooth rank |
| 1.5 | SchemeAndStackFoundations §2.5 | main, line 4827 | yes | sheaf of families of germs, topological Godement term |
| 2.1 | SchemeAndStackFoundations §2.27 | addition | yes | cochain rings |
| 2.2 | SchemeAndStackFoundations §2.27 | addition | yes | local primitives |
| 2.3 | SchemeAndStackFoundations §2.27 | addition | yes | local GL cocycles |
| 2.5 | SchemeAndStackFoundations §0.32 | addition | yes | ordinary push and ranks |
| 2.5 | SchemeAndStackFoundations §2.26 | addition | yes | finite stalks |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | generation and bounds |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | main, line 1672 | yes | gerbes |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | main, line 1746 | yes | specified band |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | main, line 1873 | yes | neutralization |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | main, line 6952 | yes | derived class on arbitrary sites |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | main, line 1018 | yes | weighted modules |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | addition | yes | weighted push |
| 2.7 | SchemeAndStackFoundations §2.3 | main, line 4762 | yes | torsors |
| 2.7 | SchemeAndStackFoundations §2.15 | main, line 5597 | yes | field/Galois comparison |
| 2.7 | SchemeAndStackFoundations §2.27 | addition | yes | Godement cohomology |
| 2.8 | SchemeAndStackFoundations §2.26 | addition | yes | unique lifts |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | main, line 423 | yes | invariance; imports SSF §§0.23a and 2.1 |
| 2.10 | SchemeAndStackFoundations §2.27 | addition | yes | point-system comparison |
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | uniform estimates |
| 3.2 | SchemeAndStackFoundations §0.33 | addition | yes | nilpotent section |
| 3.2 | SchemeAndStackFoundations §2.28 | addition | yes | filtration Euler characteristic |
| 4.1 | SchemeAndStackFoundations §0.34 | addition | yes | cartesian thickening square |
| 4.2 | SchemeAndStackFoundations §0.34 | addition | yes | same square |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | tensor estimate |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | negative vanishing |
| 5.1 | SchemeAndStackFoundations §2.28 | addition | yes | divisor filtration |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | vanishing of kernel layers |
| 5.2 | SchemeAndStackFoundations §2.28 | addition | yes | restriction kernel |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | generation and push |
| 6.2 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | Serre vanishing |
| 6.2 | SchemeAndStackFoundations §0.32 | addition | yes | fibres |
| 6.2 | SchemeAndStackFoundations §0.34 | addition | yes | Frobenius fibres |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | negative vanishing |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | addition | yes | detection |
| 6.3 | SchemeAndStackFoundations §0.32 | addition | yes | finite flat cover |
| 6.3 | SchemeAndStackFoundations §0.34 | addition | yes | Frobenius cover |
| 6.3 | SchemeAndStackFoundations §2.28 | addition | yes | restriction sequences |
| 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | lower-degree vanishing |
| 7.2 | SchemeAndStackFoundations §2.5 | main, line 4827 | yes | dimension vanishing |
| 7.2 | SchemeAndStackFoundations §2.28 | addition | yes | Euler filtration |
| 7.2 | SchemeAndStackFoundations §2.29 | addition | yes | top cohomology under subframes |
| AMAG addition 1.8 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | finiteness and Serre vanishing |
| AMAG addition 1.8 | SchemeAndStackFoundations §0.32 | addition | yes | affine comparison and finite duality |
| AMAG addition 1.9 | SchemeAndStackFoundations §2.20 | main, `cm_serre_duality`, line 6140 | yes | proper CM duality |
| AMAG addition 1.10 | SchemeAndStackFoundations §0.32 | addition | yes | finite flat fibres |
| AMAG addition 1.10 | SchemeAndStackFoundations §2.28 | addition | yes | divisor sequences |
| HRPO addition 2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | main, line 1672 | yes | gerbes |
| HRPO addition 2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | main, line 1746 | yes | bands |
| HRPO addition 2.30 | SchemeAndStackFoundations §0.32 | addition | yes | rank/projection formula |
| SSF addition 0.32 | SchemeAndStackFoundations §0.2 | main, line 196; module equivalence at 212 | yes | Relative spectrum module equivalence for duality. |
| SSF addition 0.32 | SchemeAndStackFoundations §0.4 | main, line 362 | yes | Quasi-coherent direct images for the new affine projection route. |

The same-supplier prerequisites were located in their main READMEs: SSF §§0.2, 0.4, 0.9, 0.12, 0.23, 0.29, 2.1–2.3, 2.5–2.6, 2.11, 2.15 and 2.20; AMAG §1.5; HRPO §2.6a. In particular SSF §0.2's `relativeSpec_modulesEquiv` supplies the module equivalence, §0.4 supplies quasi-coherent pushforward for qcqs maps, and §2.20's `cm_serre_duality` explicitly includes proper CM schemes of pure dimension. The additions use these at their stated generality. All eleven units have dependencies and live in the indicated supplier layers.

Required checks returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward or cyclic edge was reported. The new affine formula adds no supplier edge. The roadmap service's object search found the derived prestack projection formula in QuasicoherentSheavesOnPrestacks §4.2 (PR 2450) and PrismaticCohomologyPartII §4.0; those use derived QCoh and, in the classical context, flat affine morphisms. They do not replace the underived, arbitrary affine formula for every quasi-coherent coefficient. The finite-locally-free formula already in Tau Ceti is cited. No second copy of this roadmap on main or other conflicting head changing it was identified.

Overlap check: read PressureLawsAndTaggedPackets (PR 7656), TateShafarevichFiniteness (PR 7619), SchemeAndStackFoundations (main and PRs 2450, 4629, 5447), PurityForFlatCohomology and StackPointsAndResidualGerbes. Shared scheme/site, Frobenius and coherent-sheaf foundations belong to SchemeAndStackFoundations; gerbe classification belongs to AlgebraicModuliForArithmeticGeometry and weighted modules to HeightsRationalPointsAndObstructions. Purity with supports and residual gerbes are different constructions owned by their named roadmaps. Pressure and Sha terminology does not identify their objects with boards, motions or the threshold. The results/headings list contains no further roadmap. The three collisions are C01.

### Pinned declarations and Lean acceptance test

The changed affine route was checked against these declarations at the pin; paths here are relative to the Tau Ceti library repository:

| file and line | declaration | verified content |
|---|---|---|
| `TauCeti/AlgebraicGeometry/Modules/Pullback/Basic.lean`, 793 | `AlgebraicGeometry.Scheme.Hom.tensorPushforwardHom` | Canonical map G⊗f_*M→f_*(f*G⊗M), built from the adjunction unit and tensor comparison. |
| same file, 1167 | `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_pullback` | Pullback preserves quasi-coherence. |
| `TauCeti/AlgebraicGeometry/Modules/Tensor/AffineSections.lean`, 131 | `AlgebraicGeometry.Scheme.Modules.bijective_μ_sectionsFunctor` | Tensor comparison on an affine open for quasi-coherent modules. |
| `TauCeti/AlgebraicGeometry/Modules/Tilde/PullbackSections.lean`, 102 | `AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackTildeSections` | Sections of a pulled-back tilde module over an affine open are scalar extension. |
| `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean`, 137, 187 | `AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom`, `pushforwardTensorPullbackIso` | Finite locally free coefficient, arbitrary scheme morphism; does not already state the new affine generality. |
| `TauCeti/Topology/Sheaves/Godement/Basic.lean`, 437 | `TauCeti.Topology.godementResolution` | Carrier is sheaves on a topological space, not the small étale cochain rings. |
| `TauCeti/Algebra/CrossedProduct/Comparison.lean`, 274 | `TauCeti.brauerCohomologyEquiv` | Field Brauer group as continuous H² with separable-closure units. |
| `TauCeti/LinearAlgebra/Matrix/Rank.lean`, 330 | `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` | Finite row/column types over a field; minors of size p+1. |

`lake env lean` on the actual consumer `Suggested.lean` exited 0 without warnings. It declares nothing; its docstring names the bridge, threshold/barrier and regular alphabets with the missing Godement, twisted-module, board and batch carriers. The three summary headlines therefore have no surrogate or missing statable signature. The substantial site and twisted-bundle constructions cannot be replaced by a bare matrix or an arbitrary predicate.

The regularity addition was appended to a copy of the supplier's main `Suggested.lean`, with imports in the header. Elaboration exited 0 with only `sorry` warnings. `#check @name` for all seven added declarations retained the Noetherian bases, properness, ampleness, local-freeness and positive scale assumptions. The pullback constant precedes the varying map and scale; the push constant may depend on its fixed map; the iterate constant precedes n. The two definitions have real bodies and use only parameters in their types.

Every one of the five added sorried theorems was probed with `simp`, `rfl` and `infer_instance`, using `fail_if_success solve` on a copy. That probe elaborated, so none closed with those tactics. The available individual Serre vanishing and projection/base-change declarations do not provide the uniform generation, tensor, pullback, push or iterate statements in one lemma. The consumer has zero sorried theorems to probe. No padding was found.

Downstream use: bridge, 8 clauses: noetherian X and invertible n → §2.7; unit cocycle → §§2.1–2.2 and SSF §2.27; local primitives → §2.7(i); band and class → AMAG §§4.2 and 4.20; finite constant rank and weight → §2.7(ii) and HRPO §2.6a; tensor/dual/push → §§2.3, 2.5 and HRPO §2.30; generic restriction → §2.2; Brauer comparison → SSF §2.15 and `TauCeti.brauerCohomologyEquiv`.

Downstream use: threshold/barrier, 7 clauses: proper integral CM X and integral CM divisor → §5.1; dual-sided bounds → AMAG §1.8; opposite charges and tensor equality → §5.1; nonzero thin sections → §5.1; negative vanishing and divisor layers → AMAG §1.9 and SSF §2.28; generic rank one → §5.1 and the pinned minor criterion; eventual no-sections alternative → §5.2.

Downstream use: regular alphabets, 7 clauses: perfect-field board → §§1.2–1.4; level and weights → §2.8; finite-range alphabet → §4.1; exponent before thickness and gauge → §4.1; n²-fold row → §4.1; transported badness → §2.8; shore and balanced-loom bound n³−c → §§2.9, 3.3 and 4.2.

The consumer docstring identifies the unavailable native carriers of these three statements. The supplier signatures, rather than an artificial predicate encoding of those carriers, were elaborated.

### Filed text

| filed section of board issue 40650 | location | comparison |
|---|---|---|
| §1 | §§1.1–1.5 | Native formulation and normalized family presentation retained, including the comparison restriction on the specified isomorphisms; earlier mathematical corrections retained. |
| §2 | §§2.1–2.10; SSF §§0.32, 2.26–2.27; HRPO §2.30 | Cochain operations, weights, bridge, roots and looms retained. The general affine projection formula is now carried, moved into SSF §0.32. R01 concerns an added Check, not the filed definition. |
| §3 | §§3.1–3.3; AMAG §1.8; SSF §§0.33, 2.28 | Uniform estimates, trades and motions retained with source statuses and the repaired vector-bundle iterate proof. |
| §4 | §§4.1–4.2 | Alphabet quantifier order and T2/proved status retained; the earlier correction restricts ambient bounds to balanced looms. |
| §5 | §§5.1–5.2; AMAG §1.9; SSF §2.28 | Threshold and barrier retained, including their different proof-route statuses and class/instance distinction. |
| §6 | §§6.1–6.4; AMAG §1.10; SSF §0.34 | Supply, vacuum, correction and statuses retained. Only the split-evaluation Check changed in this repair. |
| §7 | §§7.1–7.2; SSF §2.29 | Charged/vacuum data and comparisons retained, including distinct row zero and vacuum, totalized rank-zero counts, and the negative conormal twist. |

Filed text: 7 sections compared; departures: none. C02 concerns the separately specified end-goal summary.

## Beyond the filed text

The new affine projection route and its torsion/non-affine controls, and the nonintegral nonzero split-evaluation example, are the additions of this repair. Earlier additions retained include native-carrier comparisons, change of point system, the explicit band-sign computation, arbitrary-charge Brauer criterion, general uniform regularity routes, finite duality and negative controls. R01 corrects an added Check.

Source independence: 20 passages compared with 5 sources, with no copied prose found; largest share OAI26lib, 28 of 39 source appearances in numbered-section Locator paragraphs (10 OAI26TCD, 1 LIE08). OAI26lib's file organization and OAI26TCD's contents, printed p.7, were compared with the layers: independent. Dependencies force cochains before bounds, motions before regular alphabets, and threshold before barrier; the manuscript instead begins with rank tests and two-curve matrices.

Research link: OpenAI (2026), OAI26lib's `Approx`, `RankOneProof` and `Supply`, develops these inputs for its function-field argument; OAI26TCD §§3–6 gives the related two-curve construction. Lieblich (2008), §§2–3, connects weighted modules on gerbes to Brauer and period-index theory. This rests on the source text read.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the OpenAI/math development underlying boards, alphabets and threshold. The field is algebraic geometry. Its lowest rung uses native schemes and cohomology; the gerbe bridge connects to Lieblich, Compositio Mathematica 144 (2008), as established in the preceding review. No uncovered scope failure was identified.

## Not verifiable

- OAI26lib was inspected as text, not compiled or audited axiom by axiom. Source proof status is not a proof in the pinned Tau Ceti.
- The published LIE08 text was not compared with arXiv v4; the package explicitly cites the latter's numbering.
- Object searches establish the stated ownership comparison, not an exhaustive theorem-equivalence decision across all libraries.

Automatic checks set aside as false positives: the three “only an open revision defines” interpretations for SSF §§0.32–0.34 are collisions of this package's own additions, covered by C01. The unresolved SSF §§2.26–2.29 and HRPO §2.30 citations resolve in the supplied units. The reported `sheaf` signature-extraction error does not reproduce on the actual consumer file, which elaborates.

## Source issues

- **Misprint** in Nit05 at Lemma 2.1(c), proof, printed p.11: the source says spaces of global sections are generated by their global sections; it should be the twisted sheaves are globally generated; affects the proof.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "79619530dbfe83550ccaa38347f8b695a62a197e", "job": "REV-PKG-RankGapsOnThickCrosses~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
