<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41714#issuecomment-7926773422 -->
Review (codex) of becb9dc

Verdict: accepted

**Source independence:** 20 passages compared with 15 readable sources, including all sampled entries and five further passages (§§2.1, 2.2, 3.1, 5.1 and 7.2); no copied expository passage or reused figure/table identified. Largest share HKRS24, 11 of 99 source-key occurrences (including references and consumer entries). Its sections on local-global statements, residues and reciprocity obstructions do not map to the seven dictionary layers. Definition-to-use dependencies force the local order. McM26 wording and contents remain untested.

**Research link:** GJKV25 §2.1 uses generic rigidity in highly connected orientations; HKRS24 §1.2 uses admissible and missing curvatures for local-global counterexamples; BFS26 Appendix A.4 uses normalized periodic charges and Gaussian mixtures. These opened sources substantiate the research uses named in the README.

**Scope:** mainstream mathematics — GJKV25, Forum of Mathematics, Pi 13 (2025); BFS26, Pi 14 (2026); GLMWY03, Journal of Number Theory 100 (2003); GLMWY05, Discrete & Computational Geometry 34 (2005); McM26, Inventiones mathematicae 244 (2026). Publisher records and author bibliographies support the venues; native geometry, matrices and measures supply the lowest layers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The two previous findings and the Bernstein-interface correction are repaired. The repaired mathematics, sampled definitions and supplier interfaces support acceptance of this design. There are no new findings, small corrections or format notes; the source-access and design-stage elaboration limitations are recorded below.

## Verified sound

This is an incremental review of seven layers and 37 targets. The previous round's computed adversarial rows are retained for unchanged material; sampled targets, changed statements and their uses were checked again. The plan's three changed entries agree with the README. No route-specific restriction, computational algorithm target, source-derived layer arrangement, circular supply, or unowned supplier request was identified. The convex-polygon record in the plan is discharged by §1.6 itself, not a request for future work elsewhere.

### Previous findings and changed passages

| Previous remark | Repaired passage in packages/DiscreteAndEuclideanGeometryDictionary/design/README.md | Disposition and witness |
|---|---|---|
| F01, Minkowski sums | §3.1: “one summand P is full-dimensional and the other summand Q is nonempty” | Repaired. P=[0,1]², Q=∅ gives ∅; Q={(2,3)} gives [2,3]×[3,4], area 1. The proof uses P+q⊆P+Q. The new Check and the plan carry the same restriction. |
| F02, ellipse attribution | §1.10: “the meridional eccentricity of that spheroid, in EllipsoidalFiguresOfEquilibrium (Conventions), is the eccentricity defined here” | Repaired as a filed attribution. R=2, e=3/5 gives b=8/5, c=6/5 and c/a=3/5. It adds no supplier edge. The unavailable attributed text remains uncertified. |
| C01, Bernstein interface | §7.2: “Bernstein's theorem on the open half-line … gives a positive measure ν … possibly infinite” | Repaired. The native definition, shift implications and representation theorem are now cited, including in the contract and plan. For p(s)=1/s, ν=Lebesgue measure is infinite; tilting by m=1 has mass 1. |

The full-dimensionality pattern was checked in §3.5: its added segment contains 0, so that application has the required nonemptiness. The positive-radius and positive-semiaxis conventions exclude the degenerate ellipse. No other named filed attribution was removed by these repairs. The new complete-monotonicity formulation is independent of the arbitrary values of an extension of p outside (0,∞): all lattice arguments are positive and all shifts used have positive shift parameter.

### Seeded sources

Locators below are for the arXiv versions named in References, not the differently paginated journal versions. The sampled material consists of 15 targets. McM26 is the only settled unread source; it was not requested again.

| Target | Source opened | Verification |
|---|---|---|
| 1.2 Obtuse triangle | JM20 §1 p.1, Theorem 13.4 p.27, lines 24–43 and 1302–1323 | Obtuseness and the application agree. JM20 excludes vertices from its use of “critical point” (footnote 2); the README's parenthetical is read with that source convention. The geometric criterion uses Mathlib's law of cosines. |
| 1.3 Sub-/superequilateral | CGY26 §1.1 p.3, lines 102–106; JM20 Conjecture 13.6 p.28, lines 1342–1343 | Strict apex-angle inequalities agree. The equilateral boundary is excluded. |
| 1.5 Rectangle | Hag26 §2 p.3, lines 85–95 | Open rectangles and a longest-side direction; arbitrary positions and aspect ratios. The square ambiguity is correctly retained. |
| 1.10 Eccentricity | DLMF §19.30(i), 19.30.4 and paragraph after 19.30.5, lines 161–164 and 228–237 | k²=1−b²/a², with k called the eccentricity. Focal and spheroid comparisons were checked algebraically. |
| 2.3 Aperiodic tile | GT24 §1.1 pp.1–2, lines 33–44 and 63–76 | Existence of a tiling and nonexistence of a periodic tiling are separate quantifiers. General subsets in the dictionary include the paper's finite discrete and bounded measurable cases. |
| 3.3 Affinely Voronoi | Gar25 §1 p.3, lines 104–118 | Affine image of a lattice Dirichlet–Voronoi cell; not a claim that the conjecture is proved. Basis matrix B gives A=BᵀB and the stated pullback metric. |
| 4.2 Autocorrelation | AKKV25 Definition 2.8(2) p.7, lines 317–325 | Both points are cut off and the pair sum is divided by ball volume. The additional van Hove formulation explicitly requires positive volume. |
| 4.4 Hyperuniformity | BH24 Theorem 1.1 p.2 and Definitions 3.1–3.2 pp.11–12, lines 63–78 and 504–539; TS03 equations (3), (41) | BH24 supplies the spectral small-ball normalization and variance formulation for locally square-integrable invariant processes. TS03 (3) describes the stronger surface-growth case; BH24 supports the general o(R^d) formulation. AKKV25's damaged displays are not certified here. |
| 5.2 Descartes quadruple | HKRS24 §1.1 p.3, lines 1848–1858; LMW02 Theorem 1.1 p.1, lines 33–37 | Quadratic equation and positive-sum convention agree with HKRS24. LMW02 allows either compatible orientation, explicitly distinguished by the dictionary. |
| 5.3 Descartes configuration | LMW02 §1 pp.1–2, lines 49–60; GLMWY05 §4 pp.18–20 | Disjoint interiors select the positive orientation; swaps and circle inversions agree. The strip example includes tangency at infinity. |
| 5.4 Apollonian packing | GLMWY05 §4, Theorem 4.2 pp.19–20, lines 1249–1267; Proposition 8.1 pp.35–36, lines 1888–1957; HKRS24 §1.1 | Closure equals residual set, and has measure zero. The source's fourth circle has centre −2i/3; a swap gives the README's +2i/3 circle, hence the same packing and gasket. The stated matrices agree. |
| 5.6 Integral/root packing | HKRS24 §1.1 p.3; GLMWY03 Definition 3.2 p.15 and Theorem 3.2 p.16, lines 1589–1634 | Integer and primitive conventions, sorted root inequalities and uniqueness agree, including the strip case and multiplicity. The source's two sign slips do not enter the design. |
| 6.1 Edge function | GJKV25 §2.1 p.4, lines 129–138 | Squared edge lengths on unordered edges, polynomial in coordinates. |
| 6.3 Row matroid | GJKV25 §2.1 p.4, lines 137–143; GradedPosetsAndGeometricLattices §2.4 | GJKV25 uses a row matroid; the general construction is correctly imported from the supplier. |
| 6.5 Generic rigidity | GJKV25 §2.1 p.4, lines 144–157 | Spanning in the complete-graph rigidity matroid; complete-graph rank formula valid for n≥d. The infinitesimal-motion interpretation is restricted to n≥d+1. |

### Adversarial computations

The unchanged rows below retain the previous round's explicit values, as permitted for incremental review; the sampled rows were reconsidered against the present text. The repaired rows and the additional rows following the table are this round's checks. No assertion is certified merely by a gate result.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1–1.3 triangle classes | (0,0),(2,0),(1,3); right isosceles | legs² = 10, base² = 4, apex cosine = 4/5 > 1/2; right-isosceles base² = 2 > 1 and apex π/2 > π/3 | Sub-/superequilateral inequalities have the correct direction | none |
| 1.2 obtuseness | (0,0),(1,0),(−1,1); side lengths 2,3,4; 3,4,5 | angle at 0 = 3π/4; 16 > 4+9; 25 = 9+16 gives a right angle, not an obtuse one | Strict criterion and uniqueness agree | none |
| 1.4 regularity and repaired width | n = 2,3,4,6, r = 1; w = 0; n = 3,w = 1 | chord lengths 2,√3,√2,1 = 2sin(π/n); w = 0 gives radius 0; positive example radius 1/√3 | Degenerate family excluded by repaired comparison | none |
| 1.5 rectangle | sides 2 and 1; square at angle π/4 distorted by diag(2,1) | area 2, aspect 2, circumradius² = 5/4; distorted adjacent edge dot product −3 rather than 0 | Orthonormality is essential; square direction ambiguity retained | none |
| 1.6 polygon | square; three collinear vertices | square has 4 extreme points and 4 sides; collinear hull has empty plane interior and affine dimension 1 | The full-dimensional condition excludes the wrong boundary model | none |
| 1.7 incircle | 3–4–5 triangle; rhombus in the README; 1×2 rectangle | inradius 1; rhombus inradius 2/√5; opposite sums in the rectangle are 2 and 4 | Tangency and negative control agree | none |
| 1.8 bicentric kite | (0,1),(√3/2,1/2),(0,−1),(−√3/2,1/2) | all vertex norms 1; side lengths 1,√3,√3,1; centre (0,2−√3) has distance (3−√3)/2 to all four side lines | Positive inradius and cyclicity, without being a square | none |
| 1.9 hypocycloid headline | n = 3, z = ±1; n = 4,z = i | Φ₃(1)=3/2, Φ₃(−1)=−1/2; (3/4)Φ₄(i)=i; cusp derivative 1−1=0 | Injectivity proof's equality case forces z=w for n≥3; n=2 would identify z and z⁻¹ on the circle | none |
| 1.10 ellipse and filed comparison | a=2,b=√3; a=b=1; spheroid R=2,e=3/5 | c=1,e=1/2, focal sum at (2,0) =1+3=4; circle e=0; meridian b=8/5,c=6/5,c/a=3/5 | Mathematics agrees; attribution restored | none |
| 2.1–2.2 tiling and periodicity | 2ℤ with {0,1}; {0,1,3}; ℤ×{0} | residues 0 and 1 occur once; the three possible translates covering 2 intersect the original at 0,1,3; horizontal stabiliser has infinite index | Unique representation and full/one-periodicity distinguished | none |
| 3.1 Minkowski full dimensionality | P=[0,1]², Q=∅; Q={q} | interior(P)≠∅ but P+∅=∅ has empty interior; P+{q}=P+q has area 1 | Empty Q is excluded by the repaired hypothesis; nonempty example passes | none |
| 3.1–3.2 faces and tiles | [−1,1]²; triangle; unit hexagon | square: 4 vertices, 4 facets, b=0; triangle b=(1/3,1/3) is not a vertex; hexagon area=3√3/2=tiling covolume | Centre/face and tiling checks agree | none |
| 3.3–3.5 affine cells, facet vectors and free directions | centred square; hexagonal lattice; hexagon plus unit horizontal segment | facet vectors ±2e₁,±2e₂ give covolume 4=area; hexagonal Gram determinant 27/4 gives covolume 3√3/2; enlarged hexagon area and lattice determinant both 5√3/2 | Correct scaling and full-dimensional examples | none |
| 4.1 ball conventions | Λ=ℤ, R=2 and 5/2; sparse dyadic blocks | at R=2: open count 3, closed count 5, ratios 3/4 and 5/4; at R=5/2 both counts 5 and ratio 1; sparse-block limiting ratios 1/3 and 1/6 | Open/closed finite counts differ; limits and nonexistence example agree | none |
| 4.2 autocorrelation | Λ=ℤ, fixed difference k; finite Λ | coefficient max(2⌈R⌉−1−abs(k),0)/(2R) →1; finite numerator divided by volume →0 | Both points must be truncated | none |
| 4.2 positive van Hove windows | [−k,k], k>r; empty window; thin rectangles | boundary ratio 4r/(2k)=2r/k→0; empty volume=0 fails hypothesis; width-one rectangle ratio≥1 for r≥1/2 | F01 repair passes and tests the intended condition | none |
| 4.2 new sequence-only counterexample | R=256 and 65536; N=R^(3/2) equally spaced circle points | ordered circle pairs at distance<1: 20480 and 1358954496; divided by πR²: 0.09947184 and 0.10071524, tending to 1/π²≈0.10132118; earlier-circle pairs are O(R), giving O(1/R) after normalisation | Open radii omit the current circle; closed radii have a nonvanishing excess. Deleting occasional points already in ℤ² changes only the lower-order error | none |
| 4.3 Fourier normalisation | Λ=2ℤ; finite Λ | γ=(1/2)δ₂ℤ; its Fourier transform is (1/4)δ_(ℤ/2); finite Λ gives γ=μ=0 | Density is squared in the central Bragg weight | none |
| 4.3 repaired uniform bound | Λ=ℤ, z=0; R=1/2,1/4,1/8; R≥1 | small-radius masses 1,2,4; large-radius mass (2⌈R⌉−1)/(2R)≤3/2 | Bound is correctly restricted to R≥1 | none |
| 4.4–4.5 spectral gap | Λ=2ℤ∪(1+2ℤ)=ℤ; empty union | amplitudes on (1/2)ℤ are 2 at integers and 0 at half-integers; weights 1 and 0; empty union central mass 0 | Nonempty periodic union is stealthy; zero measure is not | none |
| 5.1 orientation | unit interior/exterior circles; a line; inversion | bends +1,−1,0; inversion 2↦1/2 and 1+i↦(1−i)/2 | Signs, zero bend and complex-conjugation convention agree | none |
| 5.2–5.3 Descartes configurations | (−1,2,2,3); (1,1,1,1); strip configuration | 2·18=6²=36; 2·4=8≠16; replacing a strip boundary line gives bend 4 and centre (1,7/4), distances 5/4=1+1/4 to the two neighbouring unit-circle centres | Arithmetic condition and geometric replacement agree | none |
| 5.5 Apollonian headline | swap first entry of (−1,2,2,3), then repeat | new entry 15; 2·242=22²=484; repeat returns −1; gcd is 1 on both sides; a nontrivial slot permutation can change the fixed mod-24 coordinate class | Form, integrality, gcd and ordered-orbit convention agree | none |
| 5.6 circle multiplicity | packing of (−1,2,2,3), distinct circles through bend 30 | bend/count: −1/1, 2/2, 3/2, 6/4, 11/4, 14/4, 15/2, 18/4, 23/4, 26/4, 27/4, 30/4 | Four smallest bends with multiplicity are −1,2,2,3, not the four smallest distinct values | none |
| 5.7 admissibility versus occurrence | roots (−1,2,2,3) and (−3,5,8,8), modulo 24 and bends≤60 | each ordered mod-24 orbit has 40 elements; coordinate residues respectively {2,3,6,11,14,15,18,23} and {0,5,8,12,20,21}; second packing misses 24,36,60 despite their allowed residues | Direct finite orbit and decreasing-bend checks reproduce the README examples without a local-global assumption | none |
| 6.2 matrix factor | one edge with p=(0,1); noncollinear planar triangle; collapsed placement | row (−1,1), Jacobian row (−2,2); triangle rank 3 and nullity 3; collapse rank 0 | Half-Jacobian convention and degeneracy agree | none |
| 6.3 imported row matroid | rows (1,0),(0,1),(1,1); empty/zero rows | pair determinants 1,1,−1; total rank 2; 7 independent subsets; empty rank 0 and zero row a loop | Same objects under supplier and matrix specialisation | none |
| 6.4–6.5 generic rigidity headline | one edge; cycle in dimension 1; K₂ in dimension 3 | edge minor a−b is a nonzero polynomial but vanishes at collapse; cycle row rank n−1; K₂ rank 1 while 3·2−6=0 | Genericity is essential; the n≥d restriction on the usual rank formula is essential | none |
| 7.1 admissibility | alternating charges on ℤ, periods 2 and 4; period 1 | sums 0 and 0; square sums 2 and 4 equal N; period 1 neutrality forces square sum 0≠1 | Period enlargement and forbidden period-one case agree | none |
| 7.2 period and Gaussian headline | t=1, ℤ and ℤ² rock salt; N=2 and 4 | θ₄≈0.300625800869; C₁≈−0.699374199131; C₂≈−0.909624127852; each period gives the same values; adding p(0)=1 restores the diagonal convention | Gaussian product, period normalisation and diagonal term agree; sums through abs(k)=12 suffice for these digits | none |
| 7.2 Bernstein mixture | p(s)=1/s, shifted by m=1 | finite shifted mass ∫e⁻ᵗdt=1; unshifted ∫e⁻ˢᵗdt=1/s; the same integral represents every lattice interaction argument s≥m | Existing native representation is now explicitly cited | none |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 aperiodicity quantifiers | F={0,1} in ℤ; row-shifted square tiling | stabilizer of 2ℤ is 2ℤ, index 2; row-shift example has horizontal period (2,0), but no vertical period; periodic square tiling has index 4 | An aperiodic tiling does not make its tile aperiodic | none |
| 3.3 metric pullback | B=diag(2,1), A=diag(4,1) | coordinate cell [−1/2,1/2]² maps to [−1,1]×[−1/2,1/2], the cell of 2ℤ×ℤ; areas 1 and 2 | coordinate and metric conventions agree | none |
| 4.4 small-ball normalization | μ=δ_ℤ; μ=Lebesgue measure; μ=0 | for ε<1 ratios respectively 0, 1, 0 | zero diffraction is hyperuniform, but not stealthy; diffuse positive background fails | none |
| 5.3 tangency and sign | centres 1/2, 2i/3, radii 1/2, 1/3; simultaneous reversal | squared centre distance 25/36=(5/6)²; bends sum 6 becomes −6, and exterior interiors overlap | selects the intended orientation | none |
| 5.4 geometric swaps and parabolic matrices | strip packing; bounded configuration; P₁,P₂ | new strip radius 1/4, centre 1+7i/4; squared distances to i and 2+i are 25/16; bounded swap centre changes 2i/3 to −2i/3 with bend 3; traces 2,2,−2 | geometric and arithmetic swaps agree; source normalization gives same gasket | none |
| 6.1 measurement covariance | right triangle and doubled placement | (1,2,1) becomes (4,8,4)=4(1,2,1); coincident endpoints give 0 | square, not unsquared length | none |
| 6.5 small complete graphs | d=1,n=0; d=3,n=2,3,4 | actual ranks 0,1,3,6; integer expressions dn−d(d+1)/2 are −1,0,3,6 | formula used only for n≥d; empty graph spanning definition remains meaningful | none |
| 7.2 open-half-line representation | p(s)=1/s, s=1,2; shift m=1 | ∫e^(−t)dt=1, ∫e^(−2t)dt=1/2; representing measure has infinite mass; tilted mass 1=p(1) | infinite measure allowed; finite shifted measure is an application | none |
| 7.2 shift equivalence | p(s)=−1/s versus 1/s | n=0 at s=1 gives −1 versus 1; alternating derivatives of 1/s at 1 are 1,1,2 | sign and smoothness conditions exclude wrong model | none |
| 7.2 energy interchange | alternating charges on ℤ, p(s)=1/s | absolute sum ∑(k≠0)1/k²=π²/3; ∫∑(k≠0)e^(−tk²)dt=π²/3; signed energy −π²/6 | Tonelli supplies absolute interchange in this infinite-measure example | none |

The four headline groups are generic rigidity independence and the dimension-one cycle comparison (§6.4), Apollonian reflection preservation and the ordered orbit (§5.5), hypocycloid injectivity and the Jordan region (§1.9), and period independence with Gaussian mixtures (§7.2). The genericity argument uses nonzero rational minors, the reflection argument uses integral involutions, the hypocycloid equality case forces consecutive unit terms to agree, and the energy interchange has its absolute-convergence condition. These arguments do not assume their conclusions.

This is a design, with no Suggested.lean, no admitted data, no set_option and no imports to test. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No binder-expansion or one-tactic Lean probe was run; headline signatures and padding must be checked when the package supplies its acceptance file. Prospective names in plan.json are not claims of existing declarations.

### Supplier and ownership checks

The supplier sections were opened again at main or, for the new linear-matroid supplier, its open head. The reference copies of EllipticIntegrals, MathematicalBilliards and SpecialFunctionsTheta also provide the main-roadmap style comparisons. Cross-roadmap comparison notes are not new supplier contracts.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes, lines 553–563 | yes | Simple polygon and its boundary/table interpretation; convex ordering is the local supporting target. |
| 1.9 | ConformalMapping §5.3 | yes, lines 787–809 | yes | Jordan separation and the region; injectivity of the particular rational map is proved locally. |
| 1.10 | EllipticIntegrals §8.1 | yes, lines 925–938 | yes | Ellipse semiaxes and modulus with 0<b≤a; the eccentricity identification fits these hypotheses. |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes, lines 714–725 | yes | Voronoi cell and its lattice-tiling interpretation. |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes, lines 714–725 | yes | Positive-definite quadratic forms and cells; pulling back the inner product gives the stated affine formulation. |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes, lines 75–90 | yes | Locally finite measures and integer-valued point measures; simplicity is additional, as explicitly required here. |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes, lines 104–122 | yes | Vague topology tested by continuous compactly supported functions. Euclidean spaces satisfy the supplier's topological hypotheses. |
| 4.3 | ThetaSeries §1.1 | yes, lines 261–276 | yes | Lattice Poisson summation with the character convention used here; the native lattice theorem supplies the same normalisation. |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, lines 418–443; pull request 6060, head b831d87 | yes | Finite vector families over division rings; specialise to real rows. Its existence and span-rank targets cover the use. |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes, lines 391–410 | yes | Cycle matroid on the edge set, forest independence and rank = vertices minus components. |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes, lines 391–410 | yes | The same rank formula yields the dimension-one connectivity statement, with the empty case treated separately. |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, lines 149–158 | yes | Bilateral θ₄ series and q=exp(iπτ); τ=it/π gives q=e⁻ᵗ. |

The changed §1.10 uses EllipticIntegrals §8.1, which permits 0<b≤a; changed §7.2 uses SpecialFunctionsTheta §1.1 with τ=it/π and q=e^(−t). Changed §3.1 uses no other roadmap. The open linear-matroid supplier is pull request 6060, head b831d87; its README §2.4, lines 418–426, constructs the finite-family matroid over any division ring, including the real matrix rows here. The planar-framework comparison and the Reuleaux-family comparison retain their earlier verified meaning; neither is an upward prerequisite.

Object searches across the roadmap index and pinned geometry identify the existing angle, polygon, convex-hull and matrix interfaces rather than second dictionary constructions. There is no second main roadmap under this dictionary's name. No conflicting head or dropped cited identifier was reported. The five nearby open scopes were read: CombinatorialConvexPolytopes (pull request 4859, scope lines 423–440), PlanarLinkagesAndPolygonSpaces (4790, 450–468), DelaunayTriangulations (4857, 638–660), BodiesOfConstantWidth (3360, 651–678), and CotangentLaplacianOfPlanarTriangulations (6247, 652–675). The three main scopes were read as well. The generic barycentre, rigidity, point-set diffraction and energy definitions were not reassigned to an unrelated owner merely because searches found the same words.

Overlap check: read CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces, DelaunayTriangulations, BodiesOfConstantWidth, CotangentLaplacianOfPlanarTriangulations, RandomTessellations, MathematicalBilliards, TemperedDistributionsHomogeneousAndPrincipalValue. Convex hulls/faces belong to native convex geometry and CombinatorialConvexPolytopes; the specific boundary-polygon interface is §1.6 here. Simple polygons belong to native polygon theory and polygonal tables to MathematicalBilliards. Reuleaux families belong to BodiesOfConstantWidth; linkage spaces, triangulations, cotangent weights and random tessellations stay with their respective roadmaps. General Dirac-comb transforms belong to TemperedDistributionsHomogeneousAndPrincipalValue and native Poisson theory; §4.3 applies those to point-set diffraction. No competing owner was identified. The results/headings list was empty.

The dependency command returned:

```text
candidate: DiscreteAndEuclideanGeometryDictionary is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 255 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at b831d87)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs paragraph was read. The nine supplier contracts are present, with no upward edge, section cycle or unresolved request. No supplier addition edits another folder at this stage.

### Library evidence at the pins

Mathlib is pinned at 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti at f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened, with the repaired Bernstein interface checked in full:

| Declaration | File and line | Content used |
|---|---|---|
| EuclideanGeometry.law_cos; angle_eq_angle_of_dist_eq | Mathlib/Geometry/Euclidean/Triangle.lean:251,281 | cosine sign and equal base angles; no new base-angle theorem |
| Polygon; Polygon.boundary | Mathlib/Geometry/Polygon/Basic.lean:28,71 | finite vertex family and union of edges; simplicity is not built in |
| Sphere.IsTangent | Mathlib/Geometry/Euclidean/Sphere/Tangent.lean:151 | existential tangency point; positive radius is separately required |
| convexHull_empty | Mathlib/Analysis/Convex/Hull.lean:84 | empty finite hull is empty |
| TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull | TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean:124 | finite hull iff bounded convex polyhedron in finite dimension |
| Matrix.finrank_span_range_row | Mathlib/LinearAlgebra/Matrix/Rank.lean:596 | finite rows/columns over a field; row-span dimension equals matrix rank |
| SchwartzMap.tsum_eq_tsum_dual_fourier | TauCeti/Analysis/Fourier/Poisson/Lattice.lean:341 | reciprocal covolume and positive translation phase |
| TauCeti.IsCompletelyMonotoneOnIoi | TauCeti/Analysis/CompletelyMonotone/Basic.lean:329 | smoothness and alternating derivatives on positive arguments |
| closed-to-open, positive-shift, converse shift declarations cited in §7.2 | TauCeti/Analysis/CompletelyMonotone/Basic.lean:421,430,454 | exactly the claimed equivalence, with strictly positive shifts |
| TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi | TauCeti/Analysis/CompletelyMonotone/Bernstein/OpenHalfLine.lean:214 | positive measure on ℝ≥0, not required finite |
| TauCeti.RepresentsLaplaceOnIoi | TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean:614 | exponential kernel integrable at every positive argument; transform equals p |

Downstream use: generic rigidity matroid, 5 clauses: finite graph/placement → §6.1 and native SimpleGraph/EuclideanSpace; rigidity rows → §6.2; matroid → GradedPosetsAndGeometricLattices §2.4 via §6.3; generic invariance → §6.4 and rational minors; dimension-one identification → §6.4 and TuttePolynomialAndArrangements §4.1.

Downstream use: diffraction and stealthy periodic point sets, 5 clauses: simple locally finite counting measure → §4.1/native point measures; real-radius vague limit → §4.2 and SpatialPointProcessFoundations §1.2; positive temperate Fourier measure → §4.3's explicit definition and hypotheses; lattice weights → ThetaSeries §1.1/native Poisson; positive central atom and punctured gap → §4.5 with m≥1.

Downstream use: ionic energy and its Gaussian mixture, 6 clauses: lattice/period quotient → conventions and §7.1; normalized neutral charge → §7.1; off-diagonal absolute sums → §7.2; period independence → §7.2; positive representing measure → native open-half-line Bernstein theorem; integral/sum exchange → §7.2 under joint absolute convergence. The p(s)=1/s witness tests the infinite-measure case that motivated the repair.

Filed text: 32 sections compared; departures: none.

The filed text of board issue 41460 is a definition dictionary, not a request to prove the research theorems mentioned as motivation. All 32 entries remain, including the comparisons, examples and source-status distinctions. The earlier explicit corrections to averaging windows, large-radius bounds, nonempty stealthy unions, positive-width Reuleaux comparisons and linear-matroid ownership remain in force. The only attribution previously missing, in “Eccentricity of an ellipse”, is restored. The informal dimension-one/rank and ordered-orbit descriptions remain precisely stated; no headline is downgraded to a hypothesis. The end goal remains supplying the definitions needed by the listed research works, with prospective research consumers described as prospective.

## Beyond the filed text

Supporting §§1.6, 3.1, 4.4, 5.3 and 6.3 supply polygon boundaries, vertex barycentres, the spectral hyperuniformity predicate, oriented Descartes configurations and the matrix specialization of a linear matroid. Additional covariance and uniqueness statements, the hypocycloid injectivity argument, van Hove comparisons and negative controls make the definitions usable. This repair adds the nonempty-summand hypothesis and uses native open-half-line Bernstein theory; it changes no ownership or mathematical end goal.

Source independence: 20 passages compared with 15 readable sources, including all sampled entries and five further passages (§§2.1, 2.2, 3.1, 5.1 and 7.2); no copied expository passage or reused figure/table identified. Largest share HKRS24, 11 of 99 source-key occurrences (including references and consumer entries). Its sections on local-global statements, residues and reciprocity obstructions do not map to the seven dictionary layers. Definition-to-use dependencies force the local order. McM26 wording and contents remain untested.

Research link: GJKV25 §2.1 uses generic rigidity in highly connected orientations; HKRS24 §1.2 uses admissible and missing curvatures for local-global counterexamples; BFS26 Appendix A.4 uses normalized periodic charges and Gaussian mixtures. These opened sources substantiate the research uses named in the README.

Scope: mainstream mathematics — GJKV25, Forum of Mathematics, Pi 13 (2025); BFS26, Pi 14 (2026); GLMWY03, Journal of Number Theory 100 (2003); GLMWY05, Discrete & Computational Geometry 34 (2005); McM26, Inventiones mathematicae 244 (2026). Publisher records and author bibliographies support the venues; native geometry, matrices and measures supply the lowest layers.

Publication evidence was refreshed for [GJKV25](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A453E69733A17E576589B5B6EE77E7B4/S2050508625000046a.pdf/highly_connected_orientations_from_edgedisjoint_rigid_subgraphs.pdf), [BFS26](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/variational-principle-for-gaussian-lattice-sums/32BFCFF6F2378F378ECCB25388A7C060) and McMullen's bibliography, entry Mc71; the unchanged Apollonian publication evidence is retained from the preceding review. The energy statements are mathematics of convergent sums, not a physical-model claim. No personal mathematical construction was identified; no author identity supplied by the brief permits a conclusive identity comparison.

## Not verifiable

- McM26 remains settled as uncertified. Its text, exact internal locator and source wording were not verified or requested again. The explicit local hypocycloid argument is independently checkable.
- AKKV25 Definition 2.8(2), p.7, has an unreadable spectral-limit display in the extraction (lines 326–327), and the physical-space display is damaged. The surrounding autocorrelation definition is readable. BH24 supplies an independently readable spectral convention; no erratum based only on the damaged display is certified here.
- EllipsoidalFiguresOfEquilibrium (Conventions) is retained as a filed attribution, not an available supplier. No accessible text was supplied in the current indexes; the geometric meridian computation is verified independently.
- Elaboration is not available in this design lane. There is no Suggested.lean to elaborate or probe for one-tactic padding; no successful Lean test is claimed.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in GLMWY03 at Theorem 3.2(1), printed p.16: the source says an enclosing negative-bend circle has radius 1/a; it should be −1/a; affects the proof.
- **Misprint** in GLMWY03 at Theorem 3.2(2), printed p.16: the source says the nonnegative square root is (a+b+c−d)/2 in a decreasing step; it should be (d−a−b−c)/2; affects the proof.
- **Misprint** in GT24 at §1.1, printed p.2: the source says the translates are indexed by all of ℝᵈ; it should be the specified translation set Λ; affects nothing.
- **Misprint** in GT24 at §1.1, printed p.2: the source says Λ is a tiling set by Λ; it should be a tiling set by Σ; affects nothing.

## For the human reviewers

- McM26 is settled as uncertified. Its publication venue appears in the author's bibliography, but its text and contents remain unavailable for wording and arrangement checks; no renewed request was made.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "becb9dc96cda6a81dfd4bd0470c6241cdb810ce0", "job": "REV-DESIGN-DiscreteAndEuclideanGeometryDictionary~3", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-4"} -->
