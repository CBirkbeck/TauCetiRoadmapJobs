<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41841#issuecomment-7932147131 -->
Review (codex) of 2623dc5

Verdict: accepted

**Source independence:** 16 passages compared with 4 sources; no copied prose or reused table, figure or example collection found. OAI26lib has the largest share: all 10 primary target Locator blocks, and 14 of the 24 explicit source-key mentions before References. Contents compared with OAI26TCD and the formal module grouping: independent mathematical layers, with the dependency chains stated above.

**Research link:** OpenAI (2026), OAI26TCD §8 and Theorem 1.1, uses a Hermitian endpoint in its programme for divisor Tate and function-field BSD. OAI26lib supplies the alternative positioning, pencil and endpoint route used here; the README assigns its assembly and transport to Part III.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers these statements in the OpenAI formal collection. It meets the non-refereed publication, personal-mathematics and importance tests for that source. The field is algebraic geometry; native schemes, invertible sheaves and blow-ups connect its foundations to the pins, while the resolved cohomology suppliers connect it to the Tate/BSD programme.

**Summary.** Both previous findings are repaired, including their copies in the plan. The ten sampled targets, their supplier interfaces and the four proposed supplier sections pass the mathematical review below. There are no findings, small corrections or format notes; this is acceptance of the design, without a claim of Lean elaboration.

## Verified sound

### Previous findings and the changed passages

The previous report calls its two findings F01 and F02, and R01 and R02 in its adversarial table. Neither was marked not actionable. There were no previous small corrections or format notes to carry forward, and no maintainer notes were supplied.

| previous finding | passage now in packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md | assessment |
|---|---|---|
| F01: blow-up charts need not be affine spaces | Proposed SchemeAndStackFoundations §4.27, line 1243: “The charts of b⁻¹(V) are étale over affine m-space over k, not affine spaces over the charts of X.” | repaired; the new multiplicative-group control distinguishes an étale chart from an affine-space isomorphism |
| F02: the blow-up morphism can be smooth in dimension one | Same route, lines 1244–1246: “For m ≥ 2, b is not smooth” and “for m = 1, I is invertible … and b is an isomorphism.” | repaired; the dimension-one control computes the Rees algebra and the identity morphism |

The `ssf-blowup-embedding` detail of `design/plan.json` has both qualifications and both new controls. The affine-space statement that remains earlier in the route concerns the charts of the blow-up of affine space itself, where it is true. The all-dimensional theorem concerns smoothness of X′ over k; the nonsmoothness sentence concerns b : X′ → X. The surface control keeps these two morphisms distinct. Searching the remaining design for the same patterns found no further unqualified identification of an étale chart with affine space or assertion that every point blow-up morphism is nonsmooth.

The previous report's broad assertions about auxiliary sources, the pins and overlaps were not treated as completed verification. Those interfaces were read afresh. Its explicit computed witnesses were recomputed for the sampled targets, which here comprise all ten numbered targets.

### Principles, scope of the design and completeness

The design contains four mathematical layers and ten targets, with 34 checks recorded in the plan, plus four fully stated supplier additions. It extends Part I: it consumes Kummer theory, root data and relative cohomology, and does not plan them again. General forms accompany the filed cases: arbitrary-base spectral covers and the local-isomorphism criterion; covers of the plane over a base; projection over infinite fields; connectedness without smoothness; the generic-point Chern criterion; and the finite-field extension of the endpoint parametrisation. The degree adjustment includes all sufficiently large degrees, and the characteristic-two controls are retained. There is no restriction to convenient primes and no computational algorithm target.

The plan's four `gaps` records describe the four written supplier sections, rather than leaving statements for an unspecified supplier to provide. Each has a mathematical statement and a route using named inputs. At this design stage those sections are specified under Exact supplier contracts; no separate package addition files or Lean declarations are represented as completed work. The targets, hypotheses, checks and proposed additions in the plan agree with the README. The baseline revisions agree with `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.

All ten sections have Needs clauses. The direction of each mathematical map is specified, including the characteristic-polynomial map X → X_P, the projected-sheet map, the attachment and containment squares, and the Frobenius factorisation. The ink is an actual pair, not an isomorphism class used as if it carried chosen sections. Triviality on D is stated as an isomorphism of invertible sheaves, with the comparison to the filed germ presentation explained. No source passage was treated as an instruction.

### Seeded source sample

All four manifest sources were readable in the supplied legal cache. The formal-source headers identify the same `openai/math` revision, `25d68c071b4859f800ddbe07a3d51f37830104d2`; auxiliary files were read at that revision, not at a moving branch. Formal-source locators below are declaration names, not page numbers. The manuscript's page citations were checked against printed page numbers. No author-marked unverified locator remains in the design.

| target | source opened at its locator | what the text supports |
|---|---|---|
| 1.1 Covers, books and spectral covers | OAI26lib, SurfaceDeformation/Cover.lean, `IsCover`, `pull`, `surjective`, `dim`; Book.lean, `Book`, `Casts`, `Spectral`; BookBasic.lean, scaling and product declarations; BookAffine.lean, `casts_AdjoinRoot`, `IsCover.of_basis`; BookCover.lean, `IsCover.of_local`, `Casts.cover`; Casts.lean, `exists_pullback`; CharpolyBook.lean, `IsCover.book`; LocalIso.lean, `local_iso`, `iso_cover` | The filed finite-flat constant-rank definition, universal property, book operations, characteristic polynomial and noetherian local-isomorphism case have the stated hypotheses. The arbitrary-base extension is separately derived using the pinned constant-rank finite-presentation theorem. |
| 1.2 Sheets and the flag of a cover | OAI26lib, Sheet.lean, `Sheet`; Plane.lean, plane, line and corner constructions; Projection.lean, `proper`, `over`, `ample`, `projective`, `IsCover.dim_two`, `IsCover.dim_D` | Integrality of both X and D, degree at least two, distinct values at rational corner points, projectivity, dimension and pullback flags are retained. The added relative statement uses relative ampleness; the source's absolute-ampleness declaration assumes an affine base. |
| 2.1 The degree adjusted by point blow-ups | OAI26lib, Surface.lean, `Surface`; Surgery.lean, `IsoOpen`, `step`; VeryPoint.lean, `IsVeryAmple.cuts_section`; Blowup.lean, `graph`, `exceptional`; Adjust.lean, `Saved.next`, `squares`, `adjust`; Transcendence/Geo/Proj/VeryAmple.lean, `IsVeryAmple.pow`, `IsVeryAmple.comp` | Algebraic closure, smooth integral projective surfaces, the sign E² = −1, the reached-pair induction and the threshold argument agree. The trivial finite projective-bundle convention is explicit rather than confused with arbitrary relative very ampleness. |
| 2.2 The projection and the positioning | OAI26lib, Triple.lean, `snc_sections`, `Surface.triple`; TripleCover.lean, `Plane.inter_O1`, `Surface.cover`, `Surface.projection`; Separate.lean, `IsCover.separating`; IntegralD.lean, `IsCover.integral_D`; Position.lean, `Surface.position`, `position` | The projection works over infinite fields; rational split corners use algebraic closure. The connected-divisor input is supplied separately. The final integer p ≥ 2 in the positioning statement need not be the field characteristic. |
| 2.3 The projected sheet | OAI26lib, Projected.lean, `integral_cover`, `integral_projected_D`, `projected`, `iso_corner` | The characteristic polynomial and spectral universal property construct ν; separation makes it an isomorphism near each corner. Flat pullback of a schematically dense open supplies the integrality argument for X and D. |
| 3.1 Gauges, families and contained sheets | OAI26lib, Gauge.lean, `Gauge`, `good`, `pull_good`, `pull_eq_one`, `of_reg`; Base.lean, `Base`, `Place`; Family.lean, `Family`, `Attaches`, `Contains`; Paint.lean, `split`, `painted_bc`, `panel`, `comp`, `flag` | The source's normalized germs are compared with actual invertible sheaves and their marked trivializations. Attachment need not be cartesian; containment does. The panel assertion uses the ink trivialization at a good point. |
| 3.2 The pencil | OAI26lib, Interpolate.lean, `base`, `base_book`, `base_corner`, `EndData`, `interpolate`; Ink.lean, `delta`, marks and `paint`; Pencil.lean, pencil existence; SurfaceFlags/Over.lean, the line's points | The two correction terms vanish on both corners; the ordered discriminant product clears every interpolation denominator. The explicit projective-line endpoints agree with the construction. |
| 4.1 The endpoint surface | OAI26lib, HermitianSurfaces/Model.lean, `form`, `book`, `Model`, `exists_model`, `lift`; Smooth.lean, `smooth`, `smooth_D`; Integral.lean, `conn`, `integral`; Sheet.lean, `roots`, `sheet`; Param.lean, `D`, `solve`, `change_vars`, `param_form`, `Model.factor` | Smoothness and integrality require d invertible. Split corner roots use algebraic closure. The pointwise factorisation is after absolute Frobenius, and the target field K need not be perfect. The D = 0 branch is separate. The extension to k containing 𝔽_(q²) follows because the constants needed by the route already split there. |
| 4.2 Chern classes of the endpoint surface | OAI26lib, HermitianSurfaces/Chern.lean, `z_generic`, `zero_field`, `c1`; Transcendence/PeriodRelations/FinitePlaces/EtaleRealization/GridDiagonal.lean, `affine_vanish`; Transcendence/Deep/ProjectiveLine/SmoothSpec.lean, `EtHomotopy`; FunctionFieldBSD/FinitelyGeneratedFields/Generic.lean, `Generic` | The endpoint result uses the stated classes. The broader noetherian regular-integral criterion is a displayed deduction from the resolved suppliers, not attributed to the endpoint declaration. H²(G_m), its n-torsion and the Azumaya Brauer group are distinguished. |
| 4.3 The digit lemma, the lattice and the endpoint specification | OAI26lib, HermitianSurfaces/Digits.lean, `digits`, `reps`, `correct`, `lattice_digits`; HermitianSpec.lean, `Sheet.Lattice`, `Hermitian`; HermitianSurfaces/Lattice.lean, `relative`, `pic_prod`, `lines`, `lattice`; Proof.lean, the Hermitian instance | The finite set of lines and c are chosen before t, r and α. The digit bound is ℓ^t, not a fixed bound. The degree-zero torsion hypothesis and the field algebraic over a finite field are used in the stated places. |

Auxiliary class witnesses were also opened: Spectral.lean's instance and Transcendence/PeriodRelations/TotalSpace/Existence.lean, `assemblyStepTotExists`; PicardSchemes/Bertini.lean, `bertini`; SharedResults.lean, `EtHomotopy.functionBSD` and `Finiteness.functionBSD`; Assembly/TateSurface.lean, `Spectral.functionBSD`, `Fld.Generic.functionBSD`, `Hermitian.functionBSD` and `GeometricDeformation.functionBSD`. The last assembles the deformation input outside this part. These are textual declarations with terms; their build was not replayed. CurveTorsion.lean, `torsion_of_degree_zero`, KummerCohomology/Finite.lean, `FiniteCoh.of_proper`, Kummer.lean, `c1_zero_iff`, and Coord.lean, `exp`, `exp_c1`, support the lattice route and its coefficient comparison.

The four supplier additions have independent checks. StacksVarieties Lemma 48.3, tag 0FD9, printed p. 111, has precisely properness, connectedness, an ample invertible sheaf, a regular section and depth at least two at closed points; its proof on p. 112 uses Lemma 48.2, tag 0FD8. StacksMorphisms Definition 39.1, tag 01VM, p. 86, permits an arbitrary quasi-coherent projective bundle, as the README says. Lemma 38.7, tag 0892, p. 85, gives the sufficiently large ample twist, not an arbitrary first twist. Lemma 44.7, tag 01WE, p. 103, supplies the closed-immersion Segre composition; the stated immersion version follows by composition and base change. The twisted Rees and spectral-cover additions give their own derivations from the cited constructions.

The manuscript comparisons were checked at OAI26TCD §8, pp. 40–45: Definition 8.1 and display (8.1), p. 40; Definition 8.2 and Proposition 8.3, p. 41; Lemmas 8.4 and 8.5, pp. 42 and 44. The degree-zero correction at the end of Lemma 10.3 starts on p. 49 and finishes on p. 50; Remark 10.4 is on p. 50. They support the six stated differences between the manuscript and the formal construction, without substituting the manuscript's theorem for the filed formal theorem.

### Adversarial computations

Each row records values or explicit algebraic objects on both sides. The checks include nonreduced and disconnected schemes, ranks zero and one, characteristic two, non-split corners, and the total-function boundary cases. No mathematical statement or check in the design was found false.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a)–(c), cover and spectral universal property | P = 1, T−a, T² over R | Quotients are 0, R, R[T]/T²; ranks are 0, 1, 2. The last has one geometric point but length two. | Empty and nonreduced covers are correctly distinguished from point counts. | none |
| 1.1, base change and constant rank | R = k[ε]/ε², P = T²; base change ε ↦ 0 | Bases before and after are (1,T); both ranks are 2 although ε and T are nilpotent before base change. Over a disconnected base, ranks (1,2) are not one constant d. | No reducedness or hidden connectedness is used. | none |
| 1.1(d)(iii), scaling and products | P = T²+aT+b; s = 0,1; d = 0 | Coefficients become (1,sa,s²b); results T² and P. At d = 0 the empty product is 1 and the leading coefficient stays 1. | Correct exponent and boundary value. | none |
| 1.1(d)(iv), characteristic polynomial | k × k, u = (0,1); u = (0,0) | Characteristic polynomials T(T−1), T²; both annihilate u. In the second case the minimal polynomial is T, so replacing characteristic by minimal would give the wrong degree. | The construction fixes degree, including repeated roots. | none |
| 1.1(d)(v), (f), local isomorphism | Values 0,1 versus 0,0 | Evaluation matrices have determinants 1 and 0. On k[T]/T², T ↦ 0 is noninvertible and gives only the value 0. | Separation excludes the collapsing map; the determinant-unit locus gives the required open. | none |
| 1.1(e), finite local freeness | Rank-one algebra and zero-rank algebra | A rank-one unital algebra has basis 1 and is R; a rank-zero algebra is 0. On the zero ring the spectral scheme is empty and every fibre condition has no points to test. | Correct degree-zero/one interpretation, with no rank-uniqueness claim over the empty base. | none |
| 1.2, sheet versus smooth sheet | T² = y²+w² over an algebraically closed field of characteristic ≠ 2 | Corner polynomials T²−1 have two distinct roots; at (x:y:w:T) = (1:0:0:0) all derivatives vanish. D is a smooth conic. | A sheet need not be smooth. | none |
| 1.2, non-sheet controls | T² = yw; squaring projection of ℙ² | Corner polynomial T² has one root, length two. Under squaring, D is x² = 0 rather than a reduced line. | Split corners and integrality of D exclude the wrong models. | none |
| 1.2(a), flag pullbacks | p = identity and disjoint union of d identities | D is ℙ¹ and d copies of ℙ¹; a corner fibre is Spec k and d copies of Spec k. Dimensions are 1 and 0; ranks are 1 and d. | The rank-one computation checks the ambient cover identities, though sheets require d ≥ 2. | none |
| 2.1, intersection normalization | O(1) on ℙ² | χ(O)−2χ(O(−1))+χ(O(−2)) = 1−0+0 = 1; χ(O(2))−2χ(O(1))+χ(O) = 6−6+1 = 1. | Both Euler conventions give the same bilinear pairing. | none |
| 2.1, exceptional sign | Blow-up of ℙ² at a rational point | H² = 1, H·E = 0, E² = −1; (H−E)² = 0. O(−E) has degree +1 on E. | Relative very ampleness does not assert ampleness over k. | none |
| 2.1(b), reached-pair step | h = 1, d = 65 | m = 9; 81−65 = 16 = 4²; 4 < 9. A = 9H−4E has square 81−16 = 65. | The threshold and subtraction step agree. | none |
| 2.1(b), threshold inequality | m > 8h, h ≥ 1 | 4h(2m−1) < 8hm < m², so the sum of four nonnegative square roots is < m. For n = 0 the step subtracts 0 and changes no reached pair. | No negative natural subtraction or zero-power positivity assumption is needed. | none |
| 2.2(a),(e), degree | ℙ² with O(2); ℙ¹ × ℙ¹ with O(1,1) | Squares 4 and 2, hence cover ranks 4 and 2; O(1)² on the target is 1. | Projection formula has the right normalization. | none |
| 2.2, characteristic-two branch control | F = T²+xT+yw | Gradient in (x,y,w,T) is (T,w,y,x); ∂F/∂T = x. Discriminant x²−4yw becomes x² in characteristic two; reduced branch support is x = 0. | Smooth source, separable double cover and branch line coexist. | none |
| 2.2, bad choices of first coordinate | Same quadric, first x or first y | At the two x-corners the equation is T² = 0. With y first, D is T(T+x) = 0, two intersecting lines. | The generality requirement in choosing the flag is substantive. | none |
| 2.2(f), connected and normal | Two disjoint planes; spectral T²−x² | First D has two components. In the second example D has algebra k[y,w,T]/T² on its homogeneous presentation, so T is a nonzero nilpotent. | Connectedness of X and normality of D are not dispensable. | none |
| 2.2(d), positioning degree | p = 2 and threshold 64 | Choose e = 7: 2⁷+1 = 129 > 64. | The degree subsequence is unbounded; p is an integer parameter here. | none |
| 2.3, projected sheet | A spectral cover R[T]/P | Multiplication by T has companion characteristic polynomial P; the resulting algebra map sends T to T. | Projection returns this sheet itself. The general map is fixed by the two compatibility equations. | none |
| 3.1(a), gauges | (O,2) on Spec ℤ and (O,0) on Spec k | Good loci D(2) and ∅; residue at 2 is 0. Aut(O,0) = k×, whereas Aut(O,1) = {1}. | The pair, its class and its marked trivialization are not conflated. | none |
| 3.1(a), products and pullback | Gauges (O,2),(O,3) on Spec ℤ | Product (O,6); D(6) = D(2) ∩ D(3). Pullback to Spec 𝔽₂ gives zero for the first and a unit for the second. | Good-locus and pullback laws have the right direction. | none |
| 3.1(c)–(e), panels | A good corner with u = a_i, ink value 1 | Pulled-back marks are 1 at index i and 0 at other indices. Spectral uniqueness equates the family's corner section with the attached corner point. | The actual flag is split; attachment alone is not asserted to identify the whole fibre. | none |
| 3.2(a),(b), axes | c_Y = (0:0:1), c_W = (0:1:0) | w a_Y + y a_W evaluates to a_Y and a_W respectively. | The axes have not been interchanged. | none |
| 3.2(c), ordered discriminant and marks | d = 2, a_Y = (0,1), a_W = (2,3), z = 1 over ℚ | δ = (−1)(1)(−1)(1) = 1; m_(Y,0) = 1−u; values are 1 and 0. | The ordered-product signs and deleted factors agree. | none |
| 3.2(c), characteristic two and collisions | Both root lists (0,1) over 𝔽₂; then collide one pair | In 𝔽₂, δ = 1 and m_0 = u+1, values 1,0. A collision makes δ = 0 and removes the point from the good locus. | No division by two or by a vanishing root difference occurs. | none |
| 3.2(c), tensor weights | General d | The first product has weight H^(d−1)N^(d−1); multiplication by z^(1−d) and the remaining N-factors gives N^(2d(d−1)). | Marks lie in the ink's line on U_z, with no pole there. | none |
| 3.2(d), endpoints | (μ_A,μ_Z) = (1,0),(0,1) | base(a_A)+(P_A−base(a_A))+(T^d−T^d) = P_A; interchanging A,Z gives P_Z. | The two specified fibres and corner lists are correct. | none |
| 4.1(a),(b), degree boundaries | d = 1; d = p in characteristic p | F_1 = T−x+y+w, a hyperplane. F_p = (T−x+y+w)^p, all partial derivatives zero. | Invertibility of d is essential; degree one is allowed for models. | none |
| 4.1(c), split roots | d = 2 over 𝔽₃ | T²+1 takes values 1,2,2 at 0,1,2, so the W-corner has no rational root. Over a field containing i, roots are ±1 and ±i. | Smoothness alone does not produce the required sheet markings. | none |
| 4.1(d), characteristic-two identity | q = 2, c²+c = 1 | (X+cb+b)³−(X+cb)³ = X²b+Xb²+(c²+c+1)b³ = X²b+Xb². | The signs survive characteristic two. | none |
| 4.1(d), zero denominator | D = 0, q > 1 | v^q+v = 0; choose r = v and b′ = −U. Then r+Db′ = v and −(0^(q−1)b′^q+b′) = U. | The zero branch uses no division; q−1 is positive. | none |
| 4.1(d),(e), nonzero denominator and imperfect field | D ≠ 0; K containing k(a) | With r = 0, b′ = v/D, the equation v^q+v+DU = 0 gives −(D^(q−1)(v/D)^q+v/D) = U. After Frobenius the needed q-th root is the original value of T−x. | No perfectness assumption on K is hidden. | none |
| 4.2(a), Chern criterion | ℙ² over algebraically closed k, n invertible | Pic/n = ℤ/n = H²(μ_n), generated by O(1); H²(G_m)[n] = 0. | The affine-chart factorisation gives the expected answer. | none |
| 4.2(a), negative control | Spec ℝ, n = 2 | Pic/2 = 0, H²(μ₂) = ℤ/2 and Br[2] = ℤ/2. | The factorisation through H²-zero Y cannot hold; it is not a vacuous hypothesis. | none |
| 4.2(b),(c), coefficients | n = 1 and prime ℓ ≠ p | At n = 1 both finite coefficient groups are zero. If every H²(G_m)[ℓ^t] is zero, their inverse limit is zero and the Kummer cokernel vanishes. | Finite-level and ℓ-adic conclusions agree. | none |
| 4.3(a), integer example | A = B = ℤ, j = deg = identity | ker j = 0; x = ℓ^t y gives x = r·0+ℓ^t y, with c = 1. | Correct base control. | none |
| 4.3(a), nontrivial digit | A = ℤ², B = ℤ, j = first projection; ℓ = 3,t = 2,r = 2,x = (9,5) | 2⁻¹ mod 9 = 5; choose v = 7. Then 2(0,7)+9(1,−1) = (9,5). | The range 0 ≤ v < 9 supplies the required residue. | none |
| 4.3(b)–(e), quantifiers and boundary | t = 0; ℓ = char k | ℓ⁰ = 1, only digit 0, coefficient group 0. At the characteristic and t ≥ 1 there is no invertible-order root datum; the definition is then empty. | The substantive endpoint assertion is correctly restricted to ℓ ≠ p. | none |
| AVB addition §4.3 | P = T²; split rank-two algebra | Spectral algebra has rank 2 and nilpotent T. For u = (α,β), determinant polynomial is (T−α)(T−β). | General spectral construction does not assume reducedness. | none |
| SSF addition §4.27, twist | Blow-up of ℙ², H = O(1) | Two linear generators lie in I(1); Γ(I) = 0. Twisted O(1) is H−E, square 0; untwisted O(1) is −E, square −1. | The twisted Rees algebra is necessary. | none |
| SSF addition §4.27, dimension one | X = A¹, I = (t) | Rees = k[t][U], U of degree one; relative Proj = A¹; b = identity and E = Spec k = ℙ⁰. | F02 repaired on its refuting instance. | none |
| SSF addition §4.27, étale rather than affine chart | X = Spec k[t,t⁻¹], I = (t−1) | Rees = R[U], Proj = X; t−1 maps X to A¹ minus {−1}. A¹ → X sends t to a constant unit of k[s], hence cannot be an open immersion. | F01 repaired on its refuting instance. | none |
| SSF addition §4.27, m ≥ 2 | A² chart (u,v) ↦ (u,uv); A³ exceptional fibre | Fibres over (0,0),(1,0),(0,1) are A¹, a point, ∅. For m = 3, E = ℙ² has dimension 2 while off E fibres have dimension 0. | X′ is smooth over k; b is not smooth for m ≥ 2. | none |
| SSF addition §4.28 | Two disjoint planes; degree-two divisor on a smooth curve | Zero schemes have two components. The first X is disconnected; the second has depth 1 at its closed points. A line in ℙ² has H⁰(O) = k and is connected. | Both hypotheses exclude genuine failures. | none |
| AMAG addition §1.11 | Veronese of ℙ¹; blow-up of ℙ² | Pullback of hyperplane is O(2); (H−E)+H = 2H−E has square 4−1 = 3. | The power and composite formulas agree with their immersions. | none |

### Pinned declarations and duplication by object

The following declarations were opened at the pins, including their hypotheses. File paths in this table are relative to the respective library repository. Basic scheme predicates are not silently supplemented by properties they do not contain: `IsIntegral` includes nonemptiness and integral section rings, while `IsProper` contains separatedness, universal closedness and local finite type. Neither makes an arbitrary scheme smooth. `LineBundleClass.IsAmple` includes quasi-compactness and an affine nonvanishing-locus condition; relative ampleness over a non-affine base is not identified with that absolute predicate.

| pinned file and line | declarations checked and use |
|---|---|
| Mathlib/AlgebraicGeometry/Morphisms/Finite.lean:42; Flat.lean:42; Etale.lean:37; Smooth.lean:58; Proper.lean:40; Immersion.lean:44; Mathlib/AlgebraicGeometry/Properties.lean:240 | `IsFinite`, `Flat`, `Etale`, `Smooth`, `IsProper`, `IsImmersion`, `IsIntegral`; native carriers and morphism hypotheses |
| Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:89,157,202,232 | `Scheme.Hom.finrank`, `finrank_pullback_snd`, `one_le_finrank_iff_surjective`, `isLocallyConstant_finrank`; the last requires local finite presentation |
| Mathlib/RingTheory/LocalProperties/Invertible.lean:39; Mathlib/RingTheory/Spectrum/Prime/FreeLocus.lean:376 | `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`, `Module.rankAtStalk_eq`; constant fibre rank supplies finite presentation |
| Mathlib/AlgebraicGeometry/Morphisms/SchemeTheoreticallyDominant.lean:37,88,112 | `IsSchemeTheoreticallyDominant`, `.isReduced`, `.of_isPullback`; quasi-compactness and flatness are available in the projected-sheet application |
| Mathlib/RingTheory/AdjoinRoot.lean:742; Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean:233; Mathlib/LinearAlgebra/Vandermonde.lean:223 | `AdjoinRoot.powerBasis'`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`; monicity, Cayley–Hamilton and the product of differences |
| Mathlib/NumberTheory/SumFourSquares.lean:202; Mathlib/FieldTheory/IsAlgClosed/Basic.lean:62 | `Nat.sum_four_squares`, `IsAlgClosed`; the four-square theorem includes zero, and splitting does not itself assert distinctness |
| TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170; VectorBundle/FiniteLocallyFree.lean:117 | `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `FiniteLocallyFreeSheaf`; actual sheaf objects |
| TauCeti/AlgebraicGeometry/VectorBundle/Geometric/Basic.lean:221; VectorBundle/TotalSpace/FunctorOfPoints.lean:183 | `TauCeti.AlgebraicGeometry.totalSpace`, `totalSpaceHomIso`; total space uses Sym of the dual and represents sections |
| TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140; ProjectiveBundle/Basic.lean:76; Morphisms/Projective.lean:37 | `LineBundleClass.IsAmple`, `ProjectiveBundles.projectiveBundle`, `IsProjective`; absolute ampleness and projective-bundle conventions |
| TauCeti/AlgebraicGeometry/LineBundle/FinitePullback.lean:39; ProjectiveSpectrum/ProjectivePlane.lean:40 | `Scheme.Hom.isFinite_of_isAmple_pullback`, `flat_of_locallyQuasiFinite_to_projectivePlane`; properness in the first, normal integral source of dimension at least two and local finite type in the second |
| TauCeti/AlgebraicGeometry/Blowup/Projective.lean:68; Blowup/Pullback.lean:231; Blowup/EtaleCoordinates.lean:113 | `IdealSheafData.isProjective_blowupToBase`, `isPullback_blowupMap_of_flat`, `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap`; finite-type ideal, flat base change, and étale chart conclusion |
| TauCeti/AlgebraicGeometry/Blowup/Point/Smooth.lean:40; Blowup/Point/ExceptionalCurve.lean:127 | `Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint`, `IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`; the existing dimension-two results are cited, not planned again |

Searches by spectral polynomial, characteristic polynomial, blow-up generators, ample-divisor connectedness and lattice objects were made in the pinned libraries, main, board packages and the indexed open roadmaps. Tau Ceti's Hilbert-family predicate in `TauCeti/AlgebraicGeometry/Hilbert/Basic.lean`, lines 41–78, is a finite-flat closed-family interface, not the sheet, family or endpoint specification of this design. The existing finite-flat and constant-rank facts are inputs to the cover formulation. The proposed spectral section adds the twisted-polynomial universal property and local-isomorphism criterion, rather than a second total-space construction.

The spectral curves in `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/README.md`, §3.8, line 1318 on main, are over the curve of its Hitchin setup. This design's comparison identifies that specialization and its new arbitrary-base statement. `TauCetiRoadmap/TopologicalMirrorSymmetryForHitchinSystems/README.md`, lines 529 and 1033, imports that spectral carrier for its moduli problem. Neither owns the arbitrary-base supplier theorem here. The rational-surface blow-up and pairing work in LogCalabiYauPairs and DynamicalDegreesOfRationalMaps does not state the all-dimensional twisted-Rees embedding or the sufficiently-large-degree positioning theorem.

No second copy of this roadmap on main, dropped cited id or conflicting change to this roadmap was found. The two new supplier-numbering overlaps are placement references: RankGapsOnThickCrosses, pull request 7685, adds AlgebraicModuliForArithmeticGeometry §§1.8–1.10; ResolutionInPositiveCharacteristic, pull request 7690, adds SchemeAndStackFoundations §4.26. The design explicitly names both adders at lines 1049–1050 and places its additions after them; it does not consume either new section as a mathematical premise. The supplier additions therefore do not create an upward mathematical edge. Their eventual numbering is subject to the normal addition-placement check at packaging and porting.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, ResolutionInPositiveCharacteristic, RankGapsOnThickCrossesPartII, MinimalModelProgramDictionary, LogCalabiYauPairs, DynamicalDegreesOfRationalMaps and AlgebraicModuliForArithmeticGeometryPartII. Shared Kummer and relative-class theory belongs to Part I; flags, split flags and panels to RankGapsOnThickCrosses; blow-ups and relative Proj to StableReduction and SchemeAndStackFoundations, with the cited surface cases in Tau Ceti; intersection numbers to SchemeAndStackFoundations and CyclotomicClassGroupsAndStickelberger; positivity and finite-field numerical torsion to AlgebraicModuliForArithmeticGeometryPartII. This roadmap owns the positioned sheets, pencil, endpoint factorisation and lattice combination. No competing owner of those combinations was found.

### Supplier citations and order

Main was used for existing roadmaps. The new Part I and RankGapsOnThickCrosses interfaces were read at their open heads, respectively pull request 7673 at `825b153` and pull request 7685 at `2ce376f`. The table includes every external-roadmap Needs citation of the ten targets and of the proposed supplier units, with repeated uses recorded. Comparison-only citations are recorded separately below it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §§4.1, 4.2 | yes, main, lines 659, 693 | yes | Linear schemes and relative Spec; native total-space comparison covers the actual construction. |
| 1.1 | AlgebraicVectorBundles Layer 4, proposed §4.3 | yes, design lines 1171–1202 | yes | Full spectral, characteristic-polynomial and local-isomorphism statements are written. |
| 1.2 | RankGapsOnThickCrosses §§1.1, 1.2 | yes, open head | yes | Flags, regular x, finite-flat D and split corner marks; panel adds integral X,D and ampleness. |
| 1.2 | StableReduction §2.5 | yes, main, line 477 | yes | Relative ampleness and projectivity. |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main, line 516 | yes | Relative very ampleness, with its projective-bundle convention. |
| 2.1 | SchemeAndStackFoundations §§0.3, 4.11, 5.9 | yes, main, lines 294, 7822, 9711 | yes | Relative Proj, modifications and symmetric bilinear surface pairing. |
| 2.1 | SchemeAndStackFoundations Layer 4, proposed §4.27 | yes, design lines 1213–1268 | yes | Twisted-Rees embedding and point blow-up smoothness over k. |
| 2.1 | StableReduction §4.1 | yes, main, line 813 | yes | Rees blow-up, exceptional ideal O(1), projectivity and complement of centre. |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 and Layer 1, proposed §1.11 | yes, main and design lines 1285–1311 | yes | Powers and composites for the explicitly chosen trivial finite projective bundles. |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main, line 682 | yes | Numerical intersection and projection formula; degree one for a birational morphism. |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, main, lines 8687, 8708 | yes | E² = −1, pullback orthogonality and preservation of the surface pairing. |
| 2.2 | SchemeAndStackFoundations §4.13 | yes, main, line 8027 | yes | Bertini smoothness over an infinite field and the regular/normal criteria used. |
| 2.2 | SchemeAndStackFoundations Layer 4, proposed §4.28 | yes, design lines 1269–1283 | yes | The connected proper depth-two form and its geometrically normal corollary. |
| 2.2 | ModularCurves §0.9 | yes, main, lines 893, 918 | yes | Miracle flatness with the source/target hypotheses in this application. |
| 2.2 | StableReduction §2.5 | yes, main, line 477 | yes | Ample/projective input; finiteness itself is cited from the pin. |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main, lines 721–731 | yes | Finite-flat projection degree equals the intersection ratio. |
| 3.1 | RankGapsOnThickCrosses §§1.1, 1.2 | yes, open head | yes | The pulled-back marks satisfy its split-flag and panel conditions. |
| 4.1 | SchemeAndStackFoundations §0.9a | yes, main, lines 805, 948–995 | yes | Projective hypersurface smoothness certificate and integrality with codimension below ambient dimension. |
| 4.2 | TwistedBundlesAndHermitianPencils §§1.1, 1.2, 1.3, 3.1 | yes, open head | yes | Kummer exactness, limit, kernel of κ and generic-point injectivity for H²(G_m). |
| 4.2 | RankGapsOnThickCrosses §1.1 | yes, open head | yes | The chart U_z and normalization comparison. |
| 4.2 | EtaleCohomologyFoundations §§F.0.4, F.3, F.10.2 | yes, main, lines 423, 1059, 1398 | yes | Universal-homeomorphism invariance, proper finiteness, absolute Frobenius on constant coefficients. |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes, main, lines 1864, 1884 | yes | Affine-space vanishing over an algebraically closed field for invertible torsion coefficients. |
| 4.2 | SchemeAndStackFoundations §2.22 | yes, main, lines 6227, 6262–6285 | yes | Azumaya/cohomological Brauer distinction and Kummer sequence. |
| 4.2 | PurityForFlatCohomology §§7.9, 8.10 | yes, main, lines 2608, 3249 | yes | Generic injectivity and unramified comparison; Part I states the precise consumed interface. |
| 4.3 | TwistedBundlesAndHermitianPencils §§1.1, 4.3 | yes, open head | yes | Kummer divisibility kernel and the pair sequence with forgetful π. |
| 4.3 | SchemeAndStackFoundations §3.3 | yes, main, line 6861 | yes | Euler degree on proper integral curves. |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §§1.7, 2.12 | yes, main, lines 327, 594 | yes | Positive degree of an ample class and torsion of numerically trivial classes over algebraic extensions of finite fields. |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes, main, line 1059 | yes | Proper finite-coefficient finiteness over the algebraically closed endpoint field. |
| AVB proposed §4.3 | AlgebraicVectorBundles §§4.1, 4.2 | yes, main, lines 659, 693 | yes | Total spaces and relative Spec; the remaining algebra is cited at the pin. |
| SSF proposed §4.27 | SchemeAndStackFoundations §§0.3, 0.8, 4.11 | yes, main, lines 294, 699, 7822 | yes | Graded closed immersion, étale coordinates and modifications. |
| SSF proposed §4.27 | StableReduction §4.1 | yes, main, line 813 | yes | Blow-up of the finite-type ideal and its tautological line. |
| SSF proposed §4.28 | SchemeAndStackFoundations §4.13 | yes, main, line 8027 | yes | Normality gives S₂; connectedness itself is proved by Stacks 0FD9. |
| AMAG proposed §1.11 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main, line 516 | yes | Definition and projective-bundle context; the new composite is proved by the stated embeddings. |

The additional comparison citations resolve as well: RankGapsOnThickCrosses §1.5 compares germ presentations; EndoscopicTransferAndUnitaryTraceComparison §3.8 is at main line 1316; K3Surfaces §0.2 contains sub-target (i), spanning and Picard rank 22 for unirational K3 surfaces; EllipticSurfacesAndUniruledness §1.5, lines 473–477, records the Fermat example; SchemeAndStackFoundations §5.11, line 9991, records a Hermitian curve rather than claiming the endpoint surface; EtaleCohomologyFoundations §0.9, lines 1832–1836, supplies the projective-bundle formula used only in the 4.2 Check. The downstream Part III and DivisorClassesOnSurfacesOverFiniteFields targets exist on the board and have the claimed consumer roles; neither is used as a supplier here.

The prescribed dependency check returned:

```text
candidate: TwistedBundlesAndHermitianPencilsPartII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 72 roadmaps, 270 edges, 0 problem(s)
```

The prescribed section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against ce5ae0f4a2ec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The candidate's absence from the existing order is handled by the design-stage insertion rule. No automatic check was set aside as a false positive.

### Headline statements and downstream use

The README's three headline groups are positioning, the pencil, and the endpoint's Chern/lattice conclusions. The deep intermediate results include the degree-adjustment theorem, the explicit Frobenius factorisation and the digit lemma. This is a design, with no `Suggested.lean` delivered: no missing-signature, padding, import or section-variable finding is asserted against a nonexistent package file. The package-stage acceptance test must distinguish those geometric carriers from the readily statable abelian-group digit theorem; names proposed in the plan are not existing Lean declarations. All backticked library identifiers used by this README were resolved at the pins as above.

Downstream use: positioning, 6 clauses: algebraically closed field and smooth integral projective surface → 2.1 conventions; every sufficiently large degree → 2.1(b); finite-flat cover and smooth line/corners → 2.2(a); distinct values → 2.2(b); integral D → 2.2(c); birational map and p^e+1 specialization → 2.2(d). The degree adjustment precedes the projection, so no consumer must choose the degree after constructing its endpoint.

Downstream use: pencil and attached panel, 6 clauses: spectral endpoints of one degree → 1.1–1.2; base ℙ¹ with distinct rational places → 3.2(d); interpolated book with correct corners → 3.2(a)–(b); ink and marks → 3.2(c), 3.1(c); cartesian endpoint fibres → 1.1(d)(ii), 3.2(d); attached original sheet and panel through ν → 2.3, 3.1(e), RankGapsOnThickCrosses §1.2. This is exactly the interface Part III needs before its own transport theory.

Downstream use: endpoint with lattice, 7 clauses: p^e+1 model → 4.1(a); smooth integral X and D → 4.1(b), SchemeAndStackFoundations §0.9a; split corners → 4.1(c); Frobenius factorisation → 4.1(d); finite-level Chern surjectivity → 4.2, Part I §§1.1 and 3.1; finite cohomology and degree-zero torsion → EtaleCohomologyFoundations §F.3 and AlgebraicModuliForArithmeticGeometryPartII §2.12; fixed lines trivial on D, fixed c and all t,r,α → 4.3(a)–(c), Part I §4.3. Section 4.3(e) assembles these for every e > 0. No line-bundle trivialization or root datum is replaced by an unspecified predicate.

### Filed text

The numbered sections §7–§16 of the filed text, board issue 40708, were compared individually, including hypotheses, quantifier order, statuses, source locators and supplier ownership. The native-sheaf presentation is an explicit comparison with the filed germ presentation, not a weaker replacement. The additions in the Needs paragraphs retain their mathematical statements while being moved to the ends of the appropriate supplier layers.

| filed section, board issue 40708 | location in design | assessment |
|---|---|---|
| §7 Covers, books and spectral covers | 1.1(a)–(d) | reworded; the filed finite-presentation and noetherian cases remain alongside the more general (e),(f) |
| §8 Sheets | 1.2, especially (b) | reworded; the filed field case remains alongside the added arbitrary-base case |
| §9 Degree adjustment | 2.1 | reworded; both one-step and sufficiently-large-degree statements, the four-square bound and the finite trivial-projective-bundle convention remain |
| §10 Projection and positioning | 2.2(a)–(d) | reworded; infinite-field projection is additionally explicit in (e), connectedness is generalized separately in (f) |
| §11 Projected sheet | 2.3 | reworded; same corner values and isomorphism neighbourhoods retained |
| §12 Gauges and families | 3.1 | reworded through the native invertible-sheaf comparison; the actual gauge, good-locus trivialization, attachment, containment and panel statements remain |
| §13 Pencil | 3.2 | reworded; existential base statement retained, with the construction specifying ℙ¹ and its two places |
| §14 Endpoint surface | 4.1(a)–(d) | reworded; smoothness, integrality, corners and pointwise Frobenius factorisation remain; (e) adds a wider base field |
| §15 Chern classes | 4.2(b), (c) | reworded; the filed endpoint theorem remains beside general criterion (a), with H²(G_m) distinguished from the Azumaya Brauer group |
| §16 Digits, lattice and endpoint specification | 4.3(a)–(e) | reworded; fixed multiplier/lines precede t,r,α, and the endpoint class has its stated instance |

The filed supplier additions are carried as follows: §7's spectral construction → proposed AlgebraicVectorBundles §4.3; §9's embedding addition → proposed SchemeAndStackFoundations §4.27; §9's very-ample composite → proposed AlgebraicModuliForArithmeticGeometry §1.11; §10's connected divisor → proposed SchemeAndStackFoundations §4.28(b). The more general depth-two statement is additional. The filed finiteness-through-ample-pullback addition is carried by citation of the existing `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`, whose hypothesis only asks that the pulled-back line be ample. This is at least the filed case, and avoids replanning a pinned theorem. The K3 reference remains a comparison, not a premise needed to obtain the finite-coefficient endpoint result.

The six manuscript comparisons and the final relation to Part III are retained in Scope and ownership and Downstream consumers. The filed status “proved in the collection's Lean development” remains a textual provenance statement, with the explicit qualification that the collection was not built here. The earlier repairs change added controls and explanatory blow-up prose, not the filed headline statements. No further weakening of a filed status was found.

Filed text: 10 sections compared; departures: none.

## Beyond the filed text

The design adds arbitrary-universe native-sheaf formulations with their comparison to the filed presentation; 1.1(e),(f); 1.2(a); 2.2(e),(f); the explicit ℙ¹ choice in 3.2(d); 4.1(e); the general criterion 4.2(a); the depth-two form of connectedness; and additional negative controls. These are reviewed above. It also resolves source references by declaration names and replaces the already-proved finiteness addition by its pinned citation. No added statement is presented as if it were a theorem of the manuscript.

## Source independence, research and scope

The ten primary target passages were compared with their formal definitions and statements. Six further prose passages were compared: the five class inputs in Conventions; the degree-adjustment route; the gauge comparison; the denominator split in the endpoint parametrisation; the depth-two connected-divisor addition; and the manuscript comparison paragraph. Standard mathematical formulae and forced hypotheses account for their common terminology; no copied prose passage or imported list of examples was established.

The manuscript's contents divide its programme into matrix-rank material (§§2–7), geometric construction (§§8–12), and BSD consequences (§§13–14). They do not map onto this design's four layers. Its §8 semistable tower is explicitly not planned here. In the formal collection, the dependencies cover→sheet, degree-adjustment/projection→positioning, cover→family→pencil, and endpoint-factorisation→Chern→lattice account for the design's mathematical grouping. The branches do not claim a forced total order; they are assembled by the later deformation consumer. No source chapter is used as a layer name, and no source arrangement or figure is reproduced.

Source independence: 16 passages compared with 4 sources; no copied prose or reused table, figure or example collection found. OAI26lib has the largest share: all 10 primary target Locator blocks, and 14 of the 24 explicit source-key mentions before References. Contents compared with OAI26TCD and the formal module grouping: independent mathematical layers, with the dependency chains stated above.

Research link: OpenAI (2026), OAI26TCD §8 and Theorem 1.1, uses a Hermitian endpoint in its programme for divisor Tate and function-field BSD. OAI26lib supplies the alternative positioning, pencil and endpoint route used here; the README assigns its assembly and transport to Part III.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers these statements in the OpenAI formal collection. It meets the non-refereed publication, personal-mathematics and importance tests for that source. The field is algebraic geometry; native schemes, invertible sheaves and blow-ups connect its foundations to the pins, while the resolved cohomology suppliers connect it to the Tate/BSD programme.

The formal and manuscript source is credited to OpenAI, not the roadmap pull-request author; its preprint/formal-repository status is not mistaken for peer review. The added general forms are deductions from the cited foundational statements and Stacks results. This acceptance makes no judgement about the unreviewed ultimate Tate or BSD proofs. No Lean code or source figure has been copied into this design.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; say so in the report). There is no package `Suggested.lean` to elaborate or probe with `#check` and one-tactic attempts. Package acceptance, including all such probes and missing-headline checks, is not claimed here.
- The OpenAI formal collection's proof terms and class instances were inspected as source text. Its build and transitive axiom dependencies were not replayed. This is the limitation expressly attached to the filed provenance status, not a replacement of that status by a conjecture.
- No source needed for this design was unreadable. No missing-reference request or source-manifest alteration was necessary.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2623dc5e19f70a9fc86f831b0e944a10758ef377", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
