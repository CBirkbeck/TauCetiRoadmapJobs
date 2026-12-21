<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7920029110 -->
Review (codex) of 6d1758b

Verdict: accepted

**Source independence:** the preceding round's 20-passage comparison with 5 sources is retained for unchanged prose; the two repaired passages were additionally compared with the class quotient and filed motivation. No copied prose was identified. Largest share remains OAI26lib, 28 of 39 appearances in numbered-section Locator paragraphs. The source file organization and OAI26TCD contents, printed p.7, were compared: the manuscript begins with matrix rank tests and two-curve transitions, while this roadmap builds boards and their necessary cochain inputs. Dependencies force cochains before bounds, motions before alphabets and threshold before barrier.

**Research link:** OpenAI (2026), OAI26lib's Approx, RankOneProof and Supply, develops the inputs to its function-field argument; OAI26TCD §§3–6 gives the related two-curve construction. Lieblich (2008), §§2–3, connects weighted modules on gerbes to Brauer and period-index theory. This rests on the source texts and the README.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the OpenAI/math development underlying boards, alphabets and threshold. The field is algebraic geometry. Its lowest rung uses native schemes and cohomology; the gerbe bridge connects to Lieblich, Compositio Mathematica 144 (2008), as established in the preceding review. No uncovered scope failure was identified.

**Summary.** The previous finding is repaired, and no new blocking finding was identified. The empty-scheme Check now distinguishes equal and unequal index sizes, and the opening names the filed end goals with their conditional status. The consumer and integrated supplier Lean files elaborate; one small correction remains for colliding supplier identifiers, with no format notes.

## C01 — Three supplier identifiers also occur in another open addition.

The port must preserve unambiguous supplier citations. `packages/RankGapsOnThickCrosses/additions.json`, line 1, assigns SchemeAndStackFoundations §§0.32–0.34 to direct images, the diagonal and Frobenius thickenings. PR 4629 assigns those identifiers to G-rings under strict henselization, universal injectivity tested at closed points, and weakly normal rings (`TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2662, 2680 and 2706 at its head). Those headings were reopened and their subjects differ. The second to merge renumbers its additions and their citations. No pre-emptive renumbering of this package is required.

## Verified sound

This is an incremental review. The previous finding and both small corrections were checked first. The fifteen seeded sections were revisited, together with the three headlines, the repaired Summary and §2.4, and the eleven supplier additions. Computed rows from the preceding review are retained below for unchanged material; they are not represented as newly executed formal proofs. No maintainer notes were supplied. The package's `core = true` matches its algebraic geometry subject.

| previous remark | disposition | repaired passage and verification |
|---|---|---|
| F01 (also called R01 in the preceding tables) | repaired | §2.4, lines 579–582: “Their classes are equal exactly when `#I = #J`”. Over the zero ring all rectangular zero matrices give inverse maps, but the quotient also compares cardinalities. Sizes (1,1) therefore agree and (1,2) do not. OAI26lib, Gerbes/Classes.lean, `TC.Rep` setoid and `TB.cls_eq_iff`, lines 40–56, expressly keep both conditions. |
| C01 | still applicable, nonblocking | The supplied identifiers remain 0.32–0.34; main still precedes those additions. The other head has different subjects under those identifiers: C01 above. |
| C02 | repaired | Summary, lines 3–13, now names Frobenius-fixed divisor classes and function-field Ш/rank/leading-coefficient results, says DivisorClassesOnSurfacesOverFiniteFields states them “given named inputs”, and says this part “proves neither end goal, nor the gap”. This carries the motivation of the filed text, board issue 40650. |

The equal-size pattern was checked against the class definition, the rank-zero bundle of §2.3 and the nonempty-target hypothesis of §2.5. None asserts that different index sets alone give different classes. The Summary introduces no supplier edge to a downstream roadmap. The general affine projection formula, dual-sided bounds, balanced-only ambient bounds and distinction between manuscript counterparts and formal-source statements remain intact. There is no computational algorithm, sorry-valued data, option override, route-specific prime restriction or newly replanned roadmap in the reviewed package.

### Source sample

OAI26lib paths below are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` at commit `25d68c0`. The cached files identify that commit. These are source-text checks, not a compilation of OAI26lib. The manuscript counterparts are explicitly different formulations, not substitutes for the board theorems. No author-marked unverified locator was identified.

| sampled target | source locator | result of comparison |
|---|---|---|
| 1.1 Flags | SurfaceFlags/Basic.lean, `BFlag`, lines 44–57; §1.5 comparison | The source uses normalized germ families. The native flag is distinguished from that presentation, which remains in §1.5; normalization is not silently discarded. |
| 1.3 Tilts and boards | SurfaceFlags/Board.lean, `Tilt`, `Over`, `Contractive`, `Board`, lines 35–89 | Positive scale, marked points, rank r², contraction and smoothness retained; the thickening map is distinguished from the reduced curve map. |
| 2.1 Cochain rings | Gerbes/Rings.lean, `R0`, `prodR0`, `R1`, `R2`, lines 159–193; SSF §2.27 | Product rings and successive stalk terms agree. The native Godement construction is supplied by the new general unit. |
| 2.6 Bounds and readiness | Gerbes/ClassFrame.lean, `Ready`, `Subframe`, `Ready.subframe`, lines 23–47 | Dual generation and generic isomorphism with rank equality are retained. The integral hypothesis covers the readiness implication. |
| 2.7 Bridge | Gerbes/AbsClass.lean, `HasClass`, `exists_class`, `br_zero_iff`, `zero_iff`; LIE08 Definitions 2.2.1.6, 3.1.1.1, Remark 3.1.1.2, Lemma 3.1.1.12 | The OAI comparison assumes a primitive root; the broader native bridge is correctly labelled an outline. LIE08 uses pullback inertia and change of band, consistent with the weight and inverse-band Check. |
| 2.8 Roots and levels | Gerbes/LiftRoot.lean, `r0_lift_root`, `lift_curv`; Gerbes/LiftGerb.lean, `gerbMap_lift_root`; UniformRankGap/Level.lean | Invertibility of n and integral universal injectivity retained; reflection uses surjectivity. The level relation has the inverse Q*g factor. |
| 2.9 Warps, looms, batches | ThickenedCross/Warp.lean; UniformRankGap/Approx.lean, `loom`, lines 170–171, `Batch`, lines 247–251 | A plain position is required. Individual bounds are on the shore; ambient bounds apply to balanced looms only. |
| 2.10 Point systems | Gerbes/Rings.lean; SSF §2.27 | The source supplies the large rings, not this new comparison. The roadmap labels the comparison an outline and uses the common union, not an isomorphism of raw product rings. |
| 3.3 Motions | UniformRankGap/Motion.lean, lines 87–113; MotionBasic.lean, `Motion.rank`; MotionCompression.lean | The residual omits the spindle; the bonus is pulled back; rank multiplies by r^(2·#J). Finite-flat hypotheses avoid arbitrary junk push values. |
| 4.2 Regular alphabets | UniformRankGap/Approx.lean, `Approx`, lines 325–336, `eventually_approx`, lines 496–520 | Perfectness, eventual n, the cubic bound, and the choice of exponent after the alphabet but before thickness and row data agree. |
| 6.1 Pools and reservoirs | UniformRankGap/Reservoir.lean, lines 32–40; EvalComplete.lean, lines 29–32; EvalEventual.lean, lines 35–37 | Rank density, two H¹ vanishings and the direction of section realization agree. |
| 6.2 Split evaluation and supply | EvalEventual.lean, `VB.eventually_evalSplit`, lines 122–128; EvalComplete.lean, `of_probes`, `fwd_of_probes`; Supply.lean, lines 125–138 | Algebraic closure, contraction and vector-bundle pushes retained. The supply chooses u,m,b,ρ before T,n,c, with density q^(−2m). |
| 6.3 Shadows and vacuum | UniformRankGap/Shadow.lean, `Shadow`, lines 25–27; Vacuum.lean, `vacuum`, lines 105–125 | Restriction, positive-rank normalization and successive eventual choices A then C agree; detection is supplied by AMAG §1.10. |
| 6.4 Correction | UniformRankGap/Correct.lean, `marked_frame`, `correctable`, lines 34–37, 58–64 | Readiness gives a frame at finitely many marked points; infinite-field avoidance supplies simultaneous invertibility. |
| 7.2 Comparisons | UniformRankGap/TiltPush.lean, `rank_tcPush`, `Over.eulerD_push`; Shift.lean, lines 31–55; MotionCompare.lean, lines 51–57; Gerbes/ClassFrame.lean, lines 61–69 | Rank, Euler identity, shifted H¹/H² and the direction of the subframe inequality agree. |

StacksEtale tags 03PO, 04HX, 04C2, 04FZ and 03QP were reopened: they give algebraically closed geometric points, strict henselization stalks, integral exactness, fully faithful integral radicial pushforward, and the finite stalk formula. In particular a finite fibre gives a finite product/direct sum, not a count of the underlying points alone. LIE08 Lemma 3.1.3.5's proof supplies finite locally free pushforward of twisted sheaves. Nitsure Lemma 2.1(b), printed p.10, supplies the shifted vanishing in the regularity comparison. The sources service added its missing Nit05 manifest entry; no pre-existing entry was rewritten.

### Adversarial computations

The following preserves the preceding round's explicit computations for unchanged statements, with the corrected §2.4 result and a new explicit coface witness. The seeded targets and headlines are all represented. All values are small mathematical calculations; none is a Lean proof of an admitted theorem.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1–1.2 flags and panel degree | coordinate plane; conic polarization | Three coordinates have common zero ∅; `(x,y,y)` has `[0:0:1]`. Polarization O(a) gives degree a²: 1 for a=1, 4 for a=2, with 8 marks. | Separates flags and panels | none |
| 1.3 thick-map rank | characteristic 2, D=V(u) in the affine plane | `k[u,v]/u²` over `k[v²]` has basis `1,u,v,uv`, rank 4; reduced `k[v]` has basis `1,v`, rank 2. | r² versus r | none |
| 1.3 zero exponent and power condition | identity; characteristic 3, scale 2 | Identity rank 1=1²; at a smooth closed surface point m/m² has dimension 2, so m≠m². `(y+w)²−y²−w²=2yw≠0`. | Contractivity and power condition substantive | none |
| 1.4 Frobenius scalars | k=𝔽₄, p=2, e=0,1,2 | Surface ranks 1,4,16; scalar squaring is nonidentity, fourth power identity. Contraction begins at e=1. | Correct scalar and exponent qualifications | none |
| 2.2 curvature sign | Čech triple, units L01=2,L12=3,L02=5 over ℚ | ∂L=6/5; curv L=5/6. A coboundary with ratios 2,3,6 has curvature 6/(3·2)=1. | Inverse convention fixed | none |
| 2.3 dual and zero rank | noncommuting matrices; empty index | `(AB)^T=B^TA^T`; inverse transpose restores the charge order. The unique 0-by-0 matrix satisfies every charge relation and has rank 0. | No charge uniqueness inferred at rank 0 | none |
| 2.4 classes on ∅ | singleton I and singleton J; sizes 1 and 2 | In both cases raw bundles are isomorphic. Rank tags are (1,1), hence equal classes, versus (1,2), hence distinct classes. | Repaired Check agrees in both cases | none |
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
| 2.1 cofaces | Čech vertices 0,1,2 with u=(2,3,5) | d₀₂d₀u=d₀₁d₀u=2; d₁₂d₀u=d₀₁d₁u=3; d₀₂d₁u=d₁₂d₁u=5. Wrong second identity gives 5 versus 2. | Names and directions agree | none |
| Repaired Summary | fixed vectors of σ and σ⁻¹ | σv=v implies σ⁻¹v=v, and conversely; fixed subspaces equal. | Frobenius convention does not change this end goal | none |

### Suppliers and ownership

SSF, AMAG and HRPO abbreviate SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry and HeightsRationalPointsAndObstructions only in this report. Main is `c1c913c51960`. The following resolutions retain the supplier table and were checked against the supplier texts and the supplied units. “Addition” means the unit in this package, not an already proved result. Layer-and-subject citations resolve through the consumer's explicit table and exact contracts.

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

Same-supplier prerequisites are SSF §§0.2, 0.4, 0.9, 0.12, 0.23, 0.29, 2.1–2.3, 2.5–2.6, 2.11, 2.15 and 2.20; AMAG §1.5; and HRPO §2.6a. In particular `relativeSpec_modulesEquiv`, quasi-coherent direct images, and `cm_serre_duality` cover the module equivalence, affine calculation and proper pure-dimensional CM duality used by the additions. The eleven units have dependencies and retain their general supplier subjects.

The required checks returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward or cyclic edge was reported. The object search through the roadmap service distinguishes the existing topological Godement resolution from the small étale construction here. The board index was read before the ownership conclusions. No second copy on main, dropped cited identifier or conflicting head of this roadmap was identified. The three apparent open-revision dependencies are the collisions in C01, not dependencies on those unrelated new sections.

Overlap check: read PressureLawsAndTaggedPackets (PR 7656), TateShafarevichFiniteness (PR 7619), SchemeAndStackFoundations (main and the additions at PR 4629; the unchanged PR 2450/5447 comparison is retained from the preceding review), PurityForFlatCohomology and StackPointsAndResidualGerbes. Shared scheme/site, Frobenius and coherent-sheaf foundations belong to SchemeAndStackFoundations; gerbe classification belongs to AlgebraicModuliForArithmeticGeometry and weighted modules to HeightsRationalPointsAndObstructions. Purity with supports and residual gerbes remain with their named roadmaps. Pressure laws and number-field Ш reductions do not own these boards or motions. The results/headings list has no further entry.

### Lean acceptance and pinned carriers

`lake env lean` on `packages/RankGapsOnThickCrosses/Suggested.lean` exited 0 with no warnings. The supplier addition was appended to a copy of main's `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/Suggested.lean`, with its imports in the header; this also exited 0, with only `sorry` warnings. No object-file build was needed. Running the isolated fragment without the supplier's imports reports unknown properness/finite-map identifiers; that is not the integrated acceptance test.

The consumer has zero declarations and no padding to probe. Its module docstring names all three summary headlines: the bridge, the threshold/barrier, and regular alphabets. Their missing étale Godement cochains, twisted modules, boards and batches are substantial constructions, not simple definitions that should be replaced by predicates. The five added regularity theorems were each probed with `simp`, `rfl` and `infer_instance`; none closed. The final guarded probe elaborated with the admitted theorem and unused-tactic warnings. The available individual vanishing and projection formulas do not state these uniform estimates in one lemma.

`#check @name` was run on all seven added declarations: two definitions and five theorems. No needed Noetherian, properness, ampleness, local-freeness or positive-scale binder disappeared. The pullback constant precedes the varying map and scale; the push constant may depend on the fixed map; the iterate constant precedes n. The bodies of both definitions are real predicates on native module sheaves.

Pinned declarations opened include:

| file (relative to its library repository) | declaration and line | content checked |
|---|---|---|
| `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean` | `InvertibleSheaf`, 170 | Full subcategory of invertible module sheaves; does not itself impose properness or ampleness. |
| `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean` | `Scheme.Modules.Cohomology`, 73 | Native module-sheaf cohomology. |
| `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean` | `GeometricPoint.ofPoint`, 199 | Point through a separable closure, as used in the alternative point family. |
| `TauCeti/Topology/Sheaves/Godement/Basic.lean` | `godementResolution`, 437 | Topological-space sheaves, iterated-cokernel resolution; does not supply the étale cochain rings. |
| `TauCeti/Algebra/CrossedProduct/Comparison.lean` | `TauCeti.brauerCohomologyEquiv`, 274 | Additive Brauer group as continuous H² with separable-closure units. |
| `TauCeti/LinearAlgebra/Matrix/Rank.lean` | `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`, 330 | Finite matrices over a field, minors of size p+1. |

Downstream use: bridge, 8 clauses: noetherian X and invertible n → §2.7; unit cocycle → §§2.1–2.2 and SSF §2.27; local primitives → §2.7(i); band and class → AMAG §§4.2 and 4.20; finite constant rank and weight → §2.7(ii) and HRPO §2.6a; tensor/dual/push → §§2.3, 2.5 and HRPO §2.30; generic restriction → §2.2; Brauer comparison → SSF §2.15 and `TauCeti.brauerCohomologyEquiv`.

Downstream use: threshold/barrier, 7 clauses: proper integral CM scheme and integral CM divisor → §5.1; dual-sided bounds → AMAG §1.8; opposite charges and tensor equality → §5.1; nonzero thin sections → §5.1; negative vanishing and divisor layers → AMAG §1.9 and SSF §2.28; generic rank one → §5.1 and the pinned minor criterion; eventual no-sections alternative → §5.2.

Downstream use: regular alphabets, 7 clauses: perfect-field board → §§1.2–1.4; level and weights → §2.8; finite-range alphabet → §4.1; exponent before thickness and gauge → §4.1; n²-fold row → §4.1; transported badness → §2.8; shore and balanced-loom bound n³−c → §§2.9, 3.3 and 4.2.

### Filed text

| filed section of board issue 40650 | location | comparison |
|---|---|---|
| §1 | §§1.1–1.5 | Native formulation and normalized family presentation retained, including the comparison restriction on the specified isomorphisms; earlier mathematical corrections retained. |
| §2 | §§2.1–2.10; SSF §§0.32, 2.26–2.27; HRPO §2.30 | Cochain operations, weights, bridge, roots and looms retained. The general affine projection formula is now carried, moved into SSF §0.32. The repaired empty-scheme Check concerns an addition, not the filed definition. |
| §3 | §§3.1–3.3; AMAG §1.8; SSF §§0.33, 2.28 | Uniform estimates, trades and motions retained with source statuses and the repaired vector-bundle iterate proof. |
| §4 | §§4.1–4.2 | Alphabet quantifier order and T2/proved status retained; the earlier correction restricts ambient bounds to balanced looms. |
| §5 | §§5.1–5.2; AMAG §1.9; SSF §2.28 | Threshold and barrier retained, including their different proof-route statuses and class/instance distinction. |
| §6 | §§6.1–6.4; AMAG §1.10; SSF §0.34 | Supply, vacuum, correction and statuses retained. The split-evaluation Check retained from the earlier repair is consistent. |
| §7 | §§7.1–7.2; SSF §2.29 | Charged/vacuum data and comparisons retained, including distinct row zero and vacuum, totalized rank-zero counts, and the negative conormal twist. |

Filed text: 7 sections compared; departures: none.

### Beyond the filed text

The corrected equal/unequal-size Check and the expanded opening motivation are the present changes. Earlier additions retained include native-carrier comparisons, change of point system, band-sign and arbitrary-charge Brauer comparisons, uniform regularity routes, finite duality, affine projection and negative controls. The repaired bounds and presentation distinctions remain as corrected; no filed headline was replaced with a weaker assertion.

Source independence: the preceding round's 20-passage comparison with 5 sources is retained for unchanged prose; the two repaired passages were additionally compared with the class quotient and filed motivation. No copied prose was identified. Largest share remains OAI26lib, 28 of 39 appearances in numbered-section Locator paragraphs. The source file organization and OAI26TCD contents, printed p.7, were compared: the manuscript begins with matrix rank tests and two-curve transitions, while this roadmap builds boards and their necessary cochain inputs. Dependencies force cochains before bounds, motions before alphabets and threshold before barrier.

Research link: OpenAI (2026), OAI26lib's Approx, RankOneProof and Supply, develops the inputs to its function-field argument; OAI26TCD §§3–6 gives the related two-curve construction. Lieblich (2008), §§2–3, connects weighted modules on gerbes to Brauer and period-index theory. This rests on the source texts and the README.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the OpenAI/math development underlying boards, alphabets and threshold. The field is algebraic geometry. Its lowest rung uses native schemes and cohomology; the gerbe bridge connects to Lieblich, Compositio Mathematica 144 (2008), as established in the preceding review. No uncovered scope failure was identified.

## Not verifiable

- OAI26lib was inspected as text, not compiled or audited axiom by axiom. A source's closed proof term is not a proof in the pinned Tau Ceti.
- The published LIE08 text was not compared with arXiv v4; the manifest explicitly records the version used.
- Object searches and the preceding overlap comparison do not constitute an exhaustive theorem-equivalence decision across all libraries.

Automatic checks set aside as false positives: the three “only an open revision defines” interpretations for SSF §§0.32–0.34 are collisions of this package's own additions (C01). SSF §§2.26–2.29 and HRPO §2.30 resolve in the supplied units. The reported `sheaf` signature-extraction error does not reproduce on the actual consumer file.

## Source issues

- **Misprint** in Nit05 at Lemma 2.1(c), proof, printed p.11: the source says spaces of global sections are generated by their global sections; it should be the twisted sheaves are globally generated; affects the proof.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6d1758bcda4b8a411cd4943866fb3558a7af4947", "job": "REV-PKG-RankGapsOnThickCrosses~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
