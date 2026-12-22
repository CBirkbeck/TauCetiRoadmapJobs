<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42200#issuecomment-7936111031 -->
Review (codex) of 00e6fd5

Verdict: accepted

**Source independence:** 18 passages compared across OAI26lib, OAI26TCD and the two Stacks chapters: the ten sampled sections, the three Stacks-based routes, the endpoint docstring, and four further definition/route comparisons (cover, sheet, family and digit argument). No copied expressive passage was found beyond forced formulas and standard terminology. OAI26lib has the largest share, 15 of 27 explicit source-key occurrences in the README (including conventions and bibliography). OAI26TCD's contents and §8 were opened: its semistable-model, two-cut and transport sequence is not this roadmap's organisation. OAI26lib is a module collection rather than a book with a contents table. The dependency lines force covers before positioning/families and endpoint geometry before Chern classes and the lattice; the layer scopes are the constructions needed by those endpoints.

**Research link:** The surface geometry supplies the deformation input in OpenAI (2026), The Tate conjecture for divisors in positive characteristic, Theorem 3.11 and §8, serving Tate divisor classes and the function-field Birch–Swinnerton-Dyer programme. This connection is stated in the README and the manuscript; the formal collection provides the separate positioning/pencil/lattice route.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the nonrefereed OpenAI formal collection carrying these targets. The field is algebraic geometry; positioning, pencil and endpoint lattice have the named formal declarations. The Tate/BSD programme supplies the research use, and native schemes, invertible sheaves and intersection numbers provide the foundational contact.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: the previous mathematical finding is repaired, and the review found no new blocking finding. The positive-degree endpoint model is now distinguished from the total degree-zero hypersurface definition. There is one small correction about colliding supplier section numbers and no format notes.

## C01 — Two supplier additions share numbers with different additions in open pull requests.

The second to merge renumbers its addition and its citations. In `packages/TwistedBundlesAndHermitianPencilsPartII/additions/amag-very-ample-composites.md`, line 1, §1.10 means powers and composites of relatively very ample bundles; pull request 7685 instead adds “Detection of cohomology on thickenings” at `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md`, §1.10, line 1059. In `additions/ssf-blowup-embedding.md`, line 1, §4.26 means the blow-up embedding; pull request 7690 adds “Ideal sheaves monomial along a strict normal crossings support” at `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §4.26, line 9129. I reopened both competing sections. They concern different objects, so this is a numbering collision, not mathematical duplication or a dependency on those revisions. Move the connectedness number and its citations too if the preceding blow-up number moves.

## Verified sound

The preceding finding F01 is **repaired**. The docstring of `endpointSurface` in `packages/TwistedBundlesAndHermitianPencilsPartII/Suggested.lean`, lines 231–235, now says “For `d ≥ 1` it is the endpoint surface” and “For `d = 0` … this is all of `ℙ³_k`”. README 4.1(f), lines 831–833, says the definitions exist for every natural degree and identifies the degree-zero hypersurface; its Check, lines 890–894, distinguishes it from the empty spectral cover of the degree-zero book. The defining polynomial is zero at degree zero, whereas its value at the projection centre is 1 in every positive degree. The former claim is independently proved by `simp [endpointForm]` in the signature probe. The repair preserves the positive-degree theorem and does not weaken a filed statement.

The preceding correction C01 is **not yet applied**, with the stated reason accepted: these are the next available supplier numbers on main, and the second merger renumbers. It remains the nonblocking correction above. There were no previous format notes or maintainer notes to adjudicate.

I read the README's ten numbered sections, conventions, headline statements, examples, contracts and ownership discussion, all four addition units, the Lean file, metadata, manifest and additions index. The search for the repaired pattern covered the total endpoint definitions, 4.1(a)–(f), 4.2(b), 4.3, the opening summary and the addition units. Other endpoint claims either stand under d ≥ 1 or use p^e+1 ≥ 3. No further unqualified degree-zero endpoint assertion was found.

The package develops general spectral covers and arbitrary-base local isomorphism, point blow-ups in arbitrary positive dimension, and the depth-two ample-divisor connectedness theorem. The characteristic restrictions on the endpoint are mathematical hypotheses, not a restriction to selected primes. There is no executable computational algorithm, admitted data definition, `set_option`, machine path in the mathematical files, or replacement plan for Part I. `core = true` agrees with the algebraic-geometric subject.

### Elaboration, signatures and headline coverage

Running `lake env lean` on the submitted `Suggested.lean` from the pinned content checkout returned exit code 0, with exactly five warnings, all “declaration uses `sorry`”, at lines 184, 196, 205, 245 and 263. No targeted dependency build was needed. A second successful elaboration appended `#check @name` for all twenty declarations and the degree-zero polynomial probe. The signatures retain algebraic closedness, the surface hypotheses, the very ample positive-square hypothesis, both characteristic instances, e > 0, the chart condition, finite C, the kernel condition, the degree-zero torsion hypothesis and positive degree of H. Nothing silently lost a section binder.

Every one of the five sorried theorems was also tried with `simp`, `rfl` and `infer_instance` in a separate copy, requiring the chosen tactic to close the goal. All five failed those probes; there was no successful padding case. Reading their conclusions against the native library interfaces found no single library lemma supplying any of these five existence conclusions. The probe's errors belong to the deliberate replacement proofs, not the submitted file.

| README headline or deep endpoint | Acceptance test |
|---|---|
| 2.1(b), eventual degree adjustment | `exists_birational_veryAmple_selfIntersection_eq`; actual surface, birational morphism and native intersection pairing |
| 2.2(d), positioning for every sufficiently large degree | `exists_planeSheet_birational`; actual `PlaneSheet` and smooth zero scheme |
| 2.2(d), power-plus-one degree | `exists_planeSheet_birational_pow_add_one`; n ≥ 2 and positive exponent retained |
| 4.1(f), Frobenius factorisation | `exists_frobenius_factorization`; actual homogeneous quotient and the chart y+w ≠ 0 |
| 4.3(a), uniform digit theorem | `exists_digit_decomposition`; multiplier and generators precede t,r,x,y |
| 1.1(d), 2.3, 3.1(e), 3.2(d), 4.1(c), spectral constructions and pencil | Explicitly named in the module docstring; books, their evaluation and spectral-cover universal property are not native carriers supplied by the pins |
| 4.2(a)–(c), Chern surjectivity and its consequence | Explicitly named in the docstring; the native Picard-class to small-étale H¹ comparison and Kummer Chern map are missing |
| 4.3(b)–(e), geometric lattice and endpoint specification | Explicitly named in the docstring; depends on those same spectral and Chern carriers |

The pins provide total spaces and big-site Kummer exactness, which are ingredients rather than the missing constructions themselves. No arbitrary predicate replaces a geometric headline. The twenty declared names match the prose; `PlaneSheet` field names are generated projections, not missing declarations.

Pinned declarations opened for the substantive interfaces include:

- `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`, `Mathlib/RingTheory/LocalProperties/Invertible.lean`, line 39: finite flat modules with constant rank at maximal ideals are finitely presented.
- `Scheme.Hom.locallyOfFinitePresentation_of_finrank_eq`, `TauCeti/AlgebraicGeometry/Morphisms/Flat/Rank.lean`, line 194: finite flat scheme morphisms of constant rank are locally finitely presented.
- `Scheme.Hom.flat_of_locallyQuasiFinite_to_projectivePlane`, `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectivePlane.lean`, line 40: normal integral source, dimension at least two, locally quasi-finite and locally finite type. The smooth projective surface projection has these properties.
- `Chow.classIntersectionNumber` and `classIntersectionNumber_mk_mk`, `TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Basic.lean`, lines 141 and 154: the pairing descends the invertible-sheaf Euler-characteristic pairing.
- `totalSpaceHomIso`, `TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/FunctorOfPoints.lean`, line 183: morphisms into the total space over X correspond to sections of the pulled-back bundle, naturally in both arguments.
- `Scheme.kummerSequence_shortExact`, `TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean`, line 267: a statement on `Over S`, with the topology comparison and invertibility hypothesis, not the missing Picard/small-site comparison.

### Source sample

The source cache includes the individual OAI26lib modules at the recorded commit, beyond its manifest entry for Main.lean. I opened the principal declarations for all ten seeded targets, including their hypothesis blocks and the substantive proofs of the degree, projected-sheet, factorisation, Chern and digit arguments. The following locator ledger preserves the precise module references of the preceding round, checked against those texts. No locator is flagged unverified in the package. These formal sources have declaration locators, not printed theorem pages.

| Target | Source opened and evidence | Comparison |
|---|---|---|
| 1.1 | OAI26lib Cover.lean, IsCover and pull, lines 23–45; Book.lean, Book/Casts/Spectral, lines 23–41; BookAffine.lean, casts_AdjoinRoot, line 30; BookCover.lean, Casts.cover, line 57; Spectral.lean, instance, line 16; Casts.lean, exists_pullback, line 42; CharpolyBook.lean, IsCover.book, line 43; LocalIso.lean, iso_cover, line 125 | Constant rank, universal property and base change match. The source's characteristic-polynomial statement assumes finite presentation; its local isomorphism theorem assumes a locally noetherian base. The README retains those filed forms and adds their justified finite-locally-free extensions. |
| 1.2 | OAI26lib Sheet.lean, Sheet, line 27; Plane.lean, corner_x/corner_axis/corner_z, lines 249–255; Projection.lean, over/ample/projective/dim_two/dim_D, lines 39–81 | Integral X and D, degree at least two, distinct corner values and the base morphism are retained. Relative ampleness is checked affine-locally on the base. |
| 2.1 | OAI26lib Surface.lean, Surface, line 20; Surgery.lean, step, line 155; Adjust.lean, Saved, line 44, squares, line 80, adjust, line 110 | The very ample class has positive square; the conclusion is eventual in d and birational over the same field. The four-square argument is an existence argument. |
| 2.2 | OAI26lib TripleCover.lean, Surface.projection, line 65; Separate.lean, IsCover.separating, line 67; IntegralD.lean, IsCover.integral_D, line 26; Position.lean, Surface.position and position, lines 27 and 47 | Projection already permits infinite fields; separation of rational corner values uses algebraic closedness. The stated positioning quantifiers agree, including arbitrary integer base at least two for the power-plus-one degree. |
| 2.3 | OAI26lib Projected.lean, projected, line 98, iso_corner, line 115 | The proof chooses the characteristic equation and obtains the local isomorphism at the corners. Density is used scheme-theoretically, so nonreduced components cannot be silently discarded. |
| 3.1 | OAI26lib Family.lean, Family/Attaches/Contains, lines 28, 56 and 63; Gauge.lean and Paint.lean | The cartesian condition is additional to attachment; marks become functions only after trivialising the ink. RankGapsOnThickCrosses §1.2 tests marks only at indices below d, as this package does. |
| 3.2 | OAI26lib Interpolate.lean, corner_eq/interpolate, lines 84 and 146; Ink.lean, color_at/paint_family, lines 36 and 83; Pencil.lean, pencil, line 25 | The two corrections preserve the monic term. Painting uses ordered pairs and the full discriminant product; the endpoints are contained fibres, not just maps into a total space. |
| 4.1 | OAI26lib HermitianSurfaces/Model.lean, book/Model/lift, lines 47, 70 and 148; Smooth.lean, smooth/smooth_D, lines 119 and 127; Integral.lean, integral, line 77; Sheet.lean, sheet, line 42; Param.lean, change_vars/param_form/Model.factor, lines 100, 129 and 160 | Positive degree and invertibility for smoothness are retained in the README. The field-point factorisation assumes no perfectness of K. Extension to a base containing F_(q²) follows from the displayed trace equation and splitting of T^q+T. The total Lean definition now explicitly distinguishes degree zero. |
| 4.2 | OAI26lib HermitianSurfaces/Chern.lean, zero_field/c1, lines 51 and 80, with standing variables at lines 46–49 | The source needs EtHomotopy and generic-point injectivity, exactly the separately owned theorems the package cites. The finite coefficient and prime-to-characteristic restrictions agree. |
| 4.3 | OAI26lib HermitianSurfaces/Digits.lean, lattice_digits, lines 82–91; HermitianSpec.lean, Sheet.Lattice/Hermitian, lines 25 and 35; Lattice.lean, lattice, line 117; Proof.lean, instance, lines 14–27 | The multiplier is chosen before t,r,x,y; the finite group and torsion hypotheses agree. The endpoint instance has the named spectral, generic, homotopy and finiteness inputs. |

For the additions and classical routes, StacksVarieties Lemma 48.3 (0FD9), printed p. 111, explicitly assumes properness, an ample invertible module, a regular section, depth at least two at closed points and connectedness. StacksMorphisms Definition 39.1 (01VM), printed p. 86, permits arbitrary quasi-coherent projective bundles; this package explicitly selects the finite trivial bundle case. Lemma 38.7(2) (0892), printed p. 85, permits ample pullback along quasi-affine maps, including the finite maps here. Lemma 44.7 (01WE), printed p. 103, states the H-projective composition result; the addition expressly identifies that closed-immersion case and gives the base-change/composition argument for immersions.

OAI26TCD §8, Definition 8.1 and display (8.1), pp. 40–41, distinguish the manuscript's projection-with-added-planes route and its Brauer/purity argument from this package's degree adjustment and chart factorisation. The end of Lemma 10.3 and Remark 10.4, pp. 49–50, support the comparison of degree-zero correction and divisor spanning. These are comparison citations, not replacement proofs of the formal collection's targets.

### Adversarial mathematics

For unchanged text I retain the preceding round's computed rows, as permitted for this re-review, and checked them against the present statements. The seeded targets and the repaired passages were reread. The table includes every seeded section, every headline group, all four additions and the repaired pattern. A passing finite calculation tests conventions and boundaries; it does not purport to prove the general theorem.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| Conventions: corners | c_Y=(0:0:1), c_W=(0:1:0) | (x,y,w,z)=(0,0,1,1) and (0,1,0,1); each own axis is 0, other axis is 1 | Pass | none |
| 1.1(a), fixed degree | Two base components, ranks 1 and 2 | rank function=(1,2), no constant d; dimension of each nonempty finite field fibre=0 | Pass | none |
| 1.1(b)–(d), degree 0/1 | P=1; P=T+a | quotient=0 ring/empty Spec; quotient R with T=−a | Pass | none |
| 1.1 spectral nonreduced example | P=T² over a field | basis=(1,T), dimension=2, T≠0 and T²=0; one prime ideal | Pass | none |
| 1.1 scaling | P=T²+a₁T+a₀, s=0 | prescribed coefficients=(1,0,0); wrong s^i coefficients=(0,0,a₀) | Pass | none |
| 1.1 characteristic polynomial | u=(2,3) on k×k, characteristic 0; u=(2,2) | T²−5T+6; T²−4T+4 versus minimal polynomial T−2 | Pass | none |
| 1.1(f), addition AVB 4.3(c) | two distinct roots 2,3; dual numbers T↦0 | Vandermonde determinant=3−2=1; dual-number map has kernel kT and rank 1<2 | Pass | none |
| 1.2 sheet | T²=y²+w², char≠2 | gradient in (x,y,w,T)=(0,−2y,−2w,2T); unique projective singularity=(1:0:0:0); on x=0 no singular projective point | Pass | none |
| 1.2 negative sheet | T²=yw | both corner polynomials=T²; number of distinct roots=1<2 | Pass | none |
| 1.2 nonreduced D | squaring map of planes, char≠2 | degree=4, pullback ideal of line=(x²), x mod x²≠0 with square 0 | Pass | none |
| 2.1 intersection convention | O(1) on P² | χ(O)−2χ(O(−1))+χ(O(−2))=1−0+0=1; alternative finite difference=6−6+1=1 | Pass | none |
| 2.1(a), exceptional sign | blow-up of P², H'=p*H | H'²=1, H'·E=0, E²=−1; (H'−E)²=0 | Pass | none |
| 2.1(b), degree adjustment | h=1,d=65 | m=9, 81−65=16=4²; (9H'−4E)²=81−16=65; r=4<9 | Pass | none |
| 2.2 projection | P² with O(2); P¹×P¹ with O(1,1) | squares=4 and 2, equal to ranks of finite projections; O(1) on P² gives rank 1 and cannot be a sheet | Pass | none |
| 2.2, characteristic 2 | t²+xt+yw=0 | partials=(t,w,y,x), no projective simultaneous zero; derivative in t=x; x=0 gives two corner fibres k[t]/t² | Pass | none |
| 2.2(f), connectedness | disjoint planes; double line | D has 2 connected components in first case; in second D has 1 component but nilpotent t≠0, t²=0 | Pass | none |
| 2.3 projected spectral sheet | already spectral R[T]/(T²+aT+b) | multiplication matrix [[0,−b],[1,−a]] has characteristic polynomial T²+aT+b; induced map sends T to T | Pass | none |
| 3.1 gauge | (O,2) on Spec Z, reduction mod 2 | good locus D(2); residue section at 2 equals 0, not unit 1 | Pass | none |
| 3.1 panel marks | d=2 and nonvanishing ink | restriction matrix after division by ink=[[1,0],[0,1]], matching split-flag definition | Pass | none |
| 3.2 painting | roots Y=(0,1), W=(0,2), z=1, characteristic 0 | δ=(−1)(1)(−2)(2)=4; m_Y0=−4(u−1), hence values 4 and 0 at u=0,1 | Pass | none |
| 3.2 endpoints | (μ_A,μ_Z)=(1,0),(0,1) | P at first=base_A+(P_A−base_A)+(T^d−T^d)=P_A; second=P_Z | Pass | none |
| 3.2 example ink | μ=(1,−1),(1,i), i²=−1 | respectively first difference 2−2=0 and second difference 2+2i²=0; δ=0 at both | Pass | none |
| 4.1 smooth endpoint | d=1; d=p | F₁=T−x+y+w, nonzero constant derivative; F_p=(T−x+y+w)^p, all derivatives=0 | Pass | none |
| 4.1 corner roots | d=2 over F₃ | at W, T²+1 evaluated at 0,1,2 gives 1,2,2; no rational corner point | Pass | none |
| 4.1, q=2 identity | c²+c=1 in F₄ | difference of cubes=X²b+Xb²+(c²+c+1)b³=X²b+Xb² | Pass | none |
| 4.1 parametrisation, D=0 | a∈F_(q²), v^q+v=0, b'=−U | D=0, ans=−b'=U, r=v; v^q+v+D U=0 | Pass | none |
| 4.1 parametrisation, D≠0 | b'=v/D, v^q+v+D U=0 | D·ans=−(v^q+v)=D U; cancellation gives ans=U | Pass | none |
| endpointSurface docstring | d=0 versus d>0 at centre | F₀=0 and F₀(centre)=0; F_d(centre)=1 for d>0 | Positive-degree qualification now correct; zero case explicitly distinguished | repaired F01 |
| 4.2 generic-point criterion | X=P² over algebraically closed k, n invertible | Pic/n=Z/n, H²(μ_n)=Z/n, c₁(O(1))=1, Brauer n-torsion=0 | Pass | none |
| 4.2 excluded factorisation | Spec R, n=2 | Pic=0; H²(μ₂)=Br(R)[2]=Z/2; cannot inject this into H²(Y,Z/2)=0 | Pass | none |
| 4.2(c), endpoint quartic | q=3, ℓ≠3 | all ℓ^t-torsion in H²(G_m)=0, inverse limit=0; b₂=22 and divisor span has dimension 22 | Pass | none |
| 4.3(a), rank-one control | A=B=Z, ℓ=2,t=2,r=3,x=8,y=2 | m=0,c=1,b=2 gives 8=0+4·2 | Pass | none |
| 4.3(a), nontrivial digit | A=Z²,B=Z,j=pr₁, ℓ=2,t=2,r=3,x=(8,5),y=2 | L=(0,1),v=3,b=(2,−1),c=1: 3(0,3)+4(2,−1)=(8,5) | Pass | none |
| 4.3 lattice boundary | t=0 | coefficient group Z/1=0; digit bound v<1 forces v=0; both class sides=0 | Pass | none |
| 4.3 endpoint existence | p=2,e=1 | d=3, d mod p=1; over F₄, T³−1 has 3 distinct nonzero roots; over F₂ only 1 | Pass | none |
| blow-up addition | A², origin; A¹, origin | chart (u,t)↦(u,ut): fibres A¹, point, empty over (0,0),(1,0),(0,1); dimension-one blow-up=identity, E=P⁰ | Pass | none |
| connectedness addition | P², s=xy; smooth curve with 2 simple zeros | pair of lines has one intersection point and is connected; curve zero scheme has 2 components, excluded by depth=1 | Pass | none |
| very ample addition | blow-up of P², L=H'−E,N=H | L²=0; (L+p*N)²=(2H'−E)²=3; Veronese degree 2 pulls O(1) to O(2) | Pass | none |

Additional tests of the repaired passages:

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Positive-degree projection in the repaired docstring | d=1 | F₁=T−x+y+w, F₁(0,0,0,1)=1; the plane maps isomorphically to ℙ², rank 1 | correct endpoint model, not a sheet | none |
| Total hypersurface definition and new README clause | d=0 | polynomial 1−1+1−1=0; ideal (0); Proj of quotient=ℙ³; degree-zero book=1, quotient ring=0, spectral cover=∅ | distinction correct | F01 repaired |
| Positive degree without smoothness | d=p in characteristic p | F_p=(T−x+y+w)^p; centre value=1, all first derivatives=0 | spectral cover exists, smoothness does not; (b) excludes it | none |

### Suppliers, ownership and dependency order

The current supplier heads retain the mathematical contracts below. Part I §§1.1–1.3 supply Kummer and the adic span, §3.1 generic-point injectivity, and §4.3 the restriction-kernel statement for pairs. RankGapsOnThickCrosses §§1.1–1.2 retain exactly the flag, regular x, finite flat line-cover, marking and panel hypotheses used here. In particular marks are tested for j < d, matching 3.1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §4.1 | main | yes | Weight grading and linear schemes; total-space functor of points is pinned. |
| 1.1 | AlgebraicVectorBundles §4.2 | main | yes | Relative Spec adjunction; its qcqs restriction does not restrict the separate total-space functor of points. |
| 1.1 | AlgebraicVectorBundles Layer 4 / §4.3 | package addition | yes | Full general-base spectral and characteristic-polynomial statements. |
| 1.2 | RankGapsOnThickCrosses §1.1 | open 7685, §1.1 | yes | H_x,H,x,y,w and marks on U_z. |
| 1.2 | RankGapsOnThickCrosses §1.2 | open 7685, §1.2 | yes | Flat separated flag over base, rank-d line cover; panel conditions. |
| 1.2 | StableReduction §2.5 | main | yes | Relative ampleness and projective morphisms. |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | Relative very ampleness and projective embeddings. |
| 2.1 | SchemeAndStackFoundations §0.3 | main | yes | Proj and degree-one generators. |
| 2.1 | SchemeAndStackFoundations §4.11 | main | yes | Modifications and strict transforms. |
| 2.1 | SchemeAndStackFoundations §5.9 | main | yes | Surface intersection pairing. |
| 2.1 | SchemeAndStackFoundations Layer 4 / §4.26 | package addition | yes | Blow-up embedding with the H twist. |
| 2.1 | StableReduction §4.1 | main | yes | Rees blow-up and exceptional ideal. |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | Specified finite free version of relative very ampleness. |
| 2.1 | AlgebraicModuliForArithmeticGeometry Layer 1 / §1.10 | package addition | yes | Powers and composites, not the open head's thickening detection. |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | Numerical intersection polynomial and projection formula. |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | main | yes | E²=−1, pullback orthogonal to E. |
| 2.2 | SchemeAndStackFoundations §4.13 | main | yes | Smooth Bertini over infinite fields. |
| 2.2 | SchemeAndStackFoundations Layer 4 / §4.27 | package addition | yes | Proper connected depth-two ample divisor theorem. |
| 2.2 | ModularCurves §0.9 | main | yes | Quasi-finite miracle flatness with equal local dimensions. |
| 2.2 | StableReduction §2.5 | main | yes | Ample pullback criterion; finite-morphism conclusion also pinned. |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | Degree times the plane intersection number. |
| 3.1 | RankGapsOnThickCrosses §1.1 | open 7685 | yes | Pulled-back flags and marks. |
| 3.1 | RankGapsOnThickCrosses §1.2 | open 7685 | yes | Split flag and panel. |
| 4.1 | SchemeAndStackFoundations §0.9a | main | yes | Homogeneous Jacobian certificate and geometric integrality for positive-dimensional complete intersections. |
| 4.2 | TwistedBundlesAndHermitianPencils §1.1 | open 7673 | yes | Kummer exactness and functoriality. |
| 4.2 | TwistedBundlesAndHermitianPencils §1.2 | open 7673 | yes | Adic finiteness. |
| 4.2 | TwistedBundlesAndHermitianPencils §1.3 | open 7673 | yes | Kernel of κ under finite generation. |
| 4.2 | TwistedBundlesAndHermitianPencils §3.1 | open 7673 | yes | Generic-point injectivity for regular integral noetherian schemes. |
| 4.2 | RankGapsOnThickCrosses §1.1 | open 7685 | yes | U_z and the flag. |
| 4.2 | EtaleCohomologyFoundations §F.0.4 | main | yes | Universal-homeomorphism invariance. |
| 4.2 | EtaleCohomologyFoundations §F.3 | main | yes | Proper finite-coefficient finiteness. |
| 4.2 | EtaleCohomologyFoundations §F.10.2 | main | yes | Absolute Frobenius, distinguished from relative/Galois Frobenius. |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | main | yes | Affine cone cohomology, including affine space. |
| 4.2 | SchemeAndStackFoundations §2.22 | main | yes | Brauer group and cohomological Kummer sequence. |
| 4.2 | PurityForFlatCohomology §7.9 | main | yes | Generic-point injection. |
| 4.2 | PurityForFlatCohomology §8.10 | main | yes | Its codimension-one description; not an extra assumption here. |
| 4.3 | TwistedBundlesAndHermitianPencils §1.1 | open 7673 | yes | Kernel of c₁ equals the multiples. |
| 4.3 | TwistedBundlesAndHermitianPencils §4.3 | open 7673 | yes | Pair exact sequence and restriction kernel. |
| 4.3 | SchemeAndStackFoundations §3.3 | main | yes | Degree on proper curves. |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | main | yes | Positive degree of ample line bundles. |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | main | yes | Numerically trivial classes are torsion over algebraic extensions of finite fields. |
| 4.3 | EtaleCohomologyFoundations §F.3 | main | yes | Finite group C for the digit argument. |
| AVB addition 4.3 | AlgebraicVectorBundles §4.1 | main | yes | Linear scheme convention V(L)=Spec Sym(L dual). |
| AVB addition 4.3 | AlgebraicVectorBundles §4.2 | main | yes | Relative Spec and its affine charts. |
| SSF addition 4.26 | SchemeAndStackFoundations §0.3 | main | yes | Graded quotient gives a closed immersion. |
| SSF addition 4.26 | SchemeAndStackFoundations §0.8 | main | yes | Étale coordinates at a smooth rational point. |
| SSF addition 4.26 | SchemeAndStackFoundations §4.11 | main | yes | Blow-ups in the modifications framework. |
| SSF addition 4.26 | StableReduction §4.1 | main | yes | Exceptional ideal is O(1) of the Rees Proj. |
| SSF addition 4.27 | SchemeAndStackFoundations §4.13 | main | yes | Normality and S₂; the connectedness theorem itself is supplied by 0FD9. |
| AMAG addition 1.10 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | Relative very ample definition. |
| AMAG addition 1.10 | SchemeAndStackFoundations §0.3 | main | yes | Proj quotient construction; Veronese and Segre maps are pinned inputs. |

The four addition units are mathematical statements at supplier generality. The blow-up proof twists the Rees algebra by H, so the pulled-back O(1) is b*H⊗O(−E); its smoothness assertion is about the blow-up over k, not the blow-up morphism over X. The connectedness proof retains regularity of the section and the depth condition. The very ample composition proof composes base changes of immersions with Segre. The spectral local-isomorphism proof uses the full rank-d Vandermonde matrix and finite locally free modules, so arbitrary-base neighbourhood lifting is justified by Nakayama and equal rank.

The dependency command returned:

```text
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 04079ef5c2d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge or cycle was reported. The package's own additions explain the apparently absent supplier sections; they are not promises left for another worker. Searches by object across main and the open roadmap index distinguish spectral curves on a curve, topological spectral covers, and automorphic spectral covers from the arbitrary-base polynomial construction here. The native library supplies the foundational geometry used in the definitions, rather than any of the five headline existence results. No second copy of this Part II on main, dropped cited id, or conflicting open revision of this Part II was found.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, DynamicalDegreesOfRationalMaps, LogCalabiYauPairs and AlgebraicModuliForArithmeticGeometryPartII; Kummer/root data/relative classes belong to Part I, flags and panels to RankGapsOnThickCrosses, jets and rank gaps to its Part II, numerical Picard torsion to AlgebraicModuliForArithmeticGeometryPartII, and foundational blow-ups and intersection to the cited suppliers. None of the resolution, minimal-model, dynamical-degree or log-pair targets owns this positioning, marked pencil or endpoint lattice. The two shared addition numbers are C01.

### Downstream use and filed text

Downstream use: positioning and projected sheet, 6 clauses: smooth projective integral input → 2.1; arbitrary sufficiently large degree → 2.1(b); finite flat plane cover and smooth D → 2.2(a),(c); distinct corner values → 2.2(b); birational morphism → 2.2(d); spectral replacement isomorphic near corners → 2.3 and AlgebraicVectorBundles addition 4.3(c). Positioning is stated on native carriers in Lean; the spectral replacement is named among the unstatable headlines.

Downstream use: common family and panel attachment, 5 clauses: equal-degree spectral sheets → 1.2; base ℙ¹ with distinct endpoint places → 3.2(d); corner roots and separating marks → 3.2(a)–(c); cartesian endpoint fibres → 3.1(d) and 3.2(c); panel and pullback compatibility → 3.1(e) and RankGapsOnThickCrosses §1.2. Books and spectral families are the docstring's stated missing carriers.

Downstream use: endpoint with uniform lattice, 7 clauses: degree p^e+1 and e>0 → 4.3(d); smooth integral X and D → 4.1(b); split corners → 4.1(c); prime-to-p Chern surjectivity → 4.2(b); finite coefficient group → EtaleCohomologyFoundations §F.3; degree-zero torsion → AlgebraicModuliForArithmeticGeometryPartII §2.12(b); fixed multiplier, trivialisation along D and all t and coprime r → 4.3(a)–(c), Part I §§1.1 and 4.3. The abstract digit theorem is in Lean; the geometric lattice's missing Chern and spectral carriers are explicit.

Filed text: 10 sections compared; departures: none.

The comparison is to the filed text of board issue 40708, §§7–16. Sections 7 and 8 are 1.1 and 1.2; 9–11 are 2.1–2.3; 12–13 are 3.1–3.2; 14 is 4.1; 15 is 4.2(b), with its adic consequence in 4.2(c); and 16 is 4.3. The filed statuses are retained. The invertible-sheaf presentation, specified trivialisations and z factors explicitly implement the comparison with the filed germ presentation. The repaired degree-zero comment is an added boundary Check; the filed endpoint already assumed d ≥ 1. The supplier additions carry the filed inputs, with already native finiteness cited rather than added again.

### Beyond the filed text

Added general forms are 1.1(e),(f), 1.2(a), 2.2(e),(f), 4.1(e),(f), 4.2(a), and the explicit 4.2(c) consequence. The four supplier units include the general depth-two connectedness theorem. Added Checks distinguish characteristic two, nonreduced covers, the two-dimensional digit example and the degree-zero hypersurface; none replaces a filed target.

Source independence: 18 passages compared across OAI26lib, OAI26TCD and the two Stacks chapters: the ten sampled sections, the three Stacks-based routes, the endpoint docstring, and four further definition/route comparisons (cover, sheet, family and digit argument). No copied expressive passage was found beyond forced formulas and standard terminology. OAI26lib has the largest share, 15 of 27 explicit source-key occurrences in the README (including conventions and bibliography). OAI26TCD's contents and §8 were opened: its semistable-model, two-cut and transport sequence is not this roadmap's organisation. OAI26lib is a module collection rather than a book with a contents table. The dependency lines force covers before positioning/families and endpoint geometry before Chern classes and the lattice; the layer scopes are the constructions needed by those endpoints.

Research link: The surface geometry supplies the deformation input in OpenAI (2026), The Tate conjecture for divisors in positive characteristic, Theorem 3.11 and §8, serving Tate divisor classes and the function-field Birch–Swinnerton-Dyer programme. This connection is stated in the README and the manuscript; the formal collection provides the separate positioning/pencil/lattice route.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the nonrefereed OpenAI formal collection carrying these targets. The field is algebraic geometry; positioning, pencil and endpoint lattice have the named formal declarations. The Tate/BSD programme supplies the research use, and native schemes, invertible sheaves and intersection numbers provide the foundational contact.

## Not verifiable

The external formal development was read as source text, not rebuilt or transitively audited through all its imported proofs. This report does not certify the whole Tate/BSD development. Successful elaboration with `sorry` checks signatures, not proofs of the five targets. The library inspection identifies the substantive interfaces above; it is not an independent proof audit of every imported foundational theorem.

Automatic checks set aside as false positives: AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §4.27 are supplied by the addition units. The `PlaneSheet` fields are actual generated projections. The two overlaps described as sections defined only by open revisions concern different additions sharing numbers; they are C01, not dependencies on those revisions.

## Source issues

- none

## For the human reviewers

- OAI26lib is a nonrefereed formal repository consulted as text. The degree-adjustment and digit signatures follow its mathematical statements on native carriers with new names; no external proof body is imported. The recorded Apache-2.0 status remains for human licence assessment.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "00e6fd57e8effe2bf8fd046253fd07ea67000631", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
