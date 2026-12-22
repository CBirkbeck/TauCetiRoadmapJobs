<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42200#issuecomment-7934370858 -->
Review (codex) of ae8ddf8

Verdict: needs_changes

**Source independence:** 15 passages compared with 3 source works (the ten sampled target passages, the three Stacks-based addition/route passages, the parametrisation docstring and the manuscript comparison); no copied prose found beyond forced mathematical expressions. OAI26lib has the largest share, 15 of 27 explicit source-key occurrences in the README (this count includes bibliography and convention mentions). The manuscript's §8 order, endpoints → semistable model → nodal pencils → weights, is not the roadmap's organisation. The formal collection is a module collection, not a book with a published contents table; its module interfaces were compared. The package groups what positioning, interpolation and the endpoint lattice require; the stated needs force covers before positioning/families and the endpoint before its Chern and lattice arguments.

**Research link:** The surface constructions supply the geometric deformation input used in OpenAI (2026), The Tate conjecture for divisors in positive characteristic, Theorem 3.11 and §8. Its first-page statements connect this to Tate divisor classes and function-field Birch–Swinnerton-Dyer. Evidence: the manuscript and the README's downstream-consumer chain.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the nonrefereed OpenAI formal collection carrying these constructions. The field is algebraic geometry; the named formal declarations above carry positioning, the pencil and endpoint lattice. The research connection is the Tate/BSD programme; native schemes, line bundles and surface intersection supply the lowest layer. No separate personal-mathematics scope objection is raised.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The degree-zero value of `endpointSurface` is not an endpoint model.

   The docstring of `endpointSurface`, in `packages/TwistedBundlesAndHermitianPencilsPartII/Suggested.lean`, lines 231–233, identifies its value with an endpoint model under projection from `(0 : 0 : 0 : 1)`, without the positive-degree hypothesis that README 4.1 imposes. The definition at line 234 accepts every natural number. At `d = 0`, its defining form is `1 − 1 + 1 − 1 = 0`, its ideal is zero, and its projective scheme is all of ℙ³. The centre belongs to this scheme, so that projection is not a morphism on it. A degree-zero spectral cover, by contrast, is empty. The following probe elaborates at the pins:

   ```lean
   open TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII in
   example (k : Type) [Field k] : endpointForm k 0 = 0 := by
     simp [endpointForm]
   ```

   Keep the total definition and qualify the second sentence of the docstring: “For d ≥ 1, projection from (0 : 0 : 0 : 1), together with T, makes this an endpoint model.” For positive degree the form evaluates to 1 at the centre, excluding it; at zero it evaluates to 0. Thus the qualification fixes exactly the failing instance. No change to the Frobenius theorem, whose degree is at least three, is needed.

**Summary.** The package needs one correction to a mathematical assertion in a definition's docstring: the degree-zero hypersurface is not an endpoint model. The five headline signatures elaborate, and the principal geometric constructions, the painting formula, the Frobenius factorisation and the digit argument survive the checks below. There is one small correction concerning colliding supplier section numbers and no format notes.

## C01 — Two supplier additions have section numbers also used by other open changes.

The second to merge renumbers its addition and its citations. The addition `packages/TwistedBundlesAndHermitianPencilsPartII/additions/amag-very-ample-composites.md`, line 1, uses §1.10, whereas pull request 7685 has “Detection of cohomology on thickenings” at `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md`, §1.10, line 1059. Likewise `additions/ssf-blowup-embedding.md`, line 1, uses §4.26, whereas pull request 7690 has “Ideal sheaves monomial along a strict normal crossings support” at `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §4.26, line 9129. These are different mathematical objects, not duplicate ownership of the new theorems. The package explicitly identifies its own additions, so its citations are not reliance on the unrelated statements at those open heads. Renumber the associated connectedness addition too if the preceding blow-up addition moves.

## Verified sound

The review read the ten numbered sections, the conventions, supplier contracts, four addition units and the Lean file. The metadata correctly marks this algebraic-geometry roadmap `core = true`. No sorry-bodied data, `set_option`, executable mathematical algorithm, change to a supplier's existing text, or machine path was found in the submitted mathematical files. The definitions in the Lean file have real bodies. Its three headline groups are positioning, the pencil, and the endpoint with its Chern classes and lattice; its five formal theorems additionally expose the degree adjustment, Frobenius factorisation and digit lemma needed for those groups.

Elaboration from the pinned content checkout succeeded, exit code 0, with exactly five warnings, all “declaration uses `sorry`”. No missing Tau Ceti object file required a build. A separate copy tried `simp`, `rfl` and `infer_instance` against every one of the five admitted theorems; none closed. The scratch copy also checked the fully elaborated types of all twenty declarations. In particular `hS`, algebraic closedness, characteristic, the chart hypothesis, finiteness of C, the kernel condition and the torsion/positive-degree conditions are retained. The two fields of the Frobenius statement have characteristic p, and the theorem composes the Frobenius on the source in the correct contravariant direction. No headline was replaced by a free predicate or an assumed conclusion.

The nonstatable headline groups are explicitly named in the module docstring: books with evaluation and their spectral-cover functor, and the Kummer Chern map from native line-bundle classes. The present file does not pretend that the big-site Kummer sequence already supplies the comparison between native Picard classes and small-site H¹. The formal positioning statement actually uses `PlaneSheet`, and the parametrisation actually uses the homogeneous quotient, rather than scalar stand-ins. The digit statement is the abstract group theorem itself, not a boundary-case Check.

Pinned declarations opened include:

- `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`, `Mathlib/RingTheory/LocalProperties/Invertible.lean`, line 39; it needs finite flat modules and constant rank, not merely flatness.
- `Scheme.Hom.locallyOfFinitePresentation_of_finrank_eq`, `TauCeti/AlgebraicGeometry/Morphisms/Flat/Rank.lean`, line 194; this also supplies the finite-presentation consequence of 1.1(e).
- `Scheme.Hom.flat_of_locallyQuasiFinite_to_projectivePlane`, `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectivePlane.lean`, line 40; its normal integral source, dimension bound and locally finite type hypotheses cover the use on a smooth projective surface in 2.2.
- `Chow.classIntersectionNumber`, `TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Basic.lean`, line 141, and `classIntersectionNumber_mk_mk`, line 154; the pairing descends the invertible-sheaf pairing, rather than treating an arbitrary function on Picard classes as intersection.
- `totalSpaceHomIso`, `TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/FunctorOfPoints.lean`, line 183; it supplies the vector-bundle functor of points, not a spectral polynomial and its evaluation.
- `Scheme.kummerSequence_shortExact`, `TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean`, line 267; its topology and unit hypothesis must be retained.

The successfully elaborated bodies also resolve `Proj.toTwistingSheaf`, `Proj.isInvertible_twistingSheaf_of_iSup_eq_top`, `Proj.iSup_basicOpen_X_eq_top`, `Scheme.Hom.pullbackSections`, `InvertibleSheaf.zeroIdealSheaf`, the quotient grading and all generated `PlaneSheet` projections used in the README. In particular the eight field names flagged by name searching really are declared by the structure.

The source checks used the recorded commit of OAI26lib, fetching its individual files through the source service with the existing key. The original cache entry was only Main.lean; it was not mistaken for the contents of its imports. The following table records the principal statements at all ten seeded targets. Source line numbers here are extraction line numbers, not proposed roadmap locators.

| Target | Source opened and evidence | Comparison |
|---|---|---|
| 1.1 | OAI26lib Cover.lean, IsCover and pull, lines 23–45; Book.lean, Book/Casts/Spectral, lines 23–41; BookAffine.lean, casts_AdjoinRoot, line 30; BookCover.lean, Casts.cover, line 57; Spectral.lean, instance, line 16; Casts.lean, exists_pullback, line 42; CharpolyBook.lean, IsCover.book, line 43; LocalIso.lean, iso_cover, line 125 | Constant rank, universal property and base change match. The source's characteristic-polynomial statement assumes finite presentation; its local isomorphism theorem assumes a locally noetherian base. The README retains those filed forms and adds their justified finite-locally-free extensions. |
| 1.2 | OAI26lib Sheet.lean, Sheet, line 27; Plane.lean, corner_x/corner_axis/corner_z, lines 249–255; Projection.lean, over/ample/projective/dim_two/dim_D, lines 39–81 | Integral X and D, degree at least two, distinct corner values and the base morphism are retained. Relative ampleness is checked affine-locally on the base. |
| 2.1 | OAI26lib Surface.lean, Surface, line 20; Surgery.lean, step, line 155; Adjust.lean, Saved, line 44, squares, line 80, adjust, line 110 | The very ample class has positive square; the conclusion is eventual in d and birational over the same field. The four-square argument is an existence argument. |
| 2.2 | OAI26lib TripleCover.lean, Surface.projection, line 65; Separate.lean, IsCover.separating, line 67; IntegralD.lean, IsCover.integral_D, line 26; Position.lean, Surface.position and position, lines 27 and 47 | Projection already permits infinite fields; separation of rational corner values uses algebraic closedness. The stated positioning quantifiers agree, including arbitrary integer base at least two for the power-plus-one degree. |
| 2.3 | OAI26lib Projected.lean, projected, line 98, iso_corner, line 115 | The proof chooses the characteristic equation and obtains the local isomorphism at the corners. Density is used scheme-theoretically, so nonreduced components cannot be silently discarded. |
| 3.1 | OAI26lib Family.lean, Family/Attaches/Contains, lines 28, 56 and 63; Gauge.lean and Paint.lean | The cartesian condition is additional to attachment; marks become functions only after trivialising the ink. RankGapsOnThickCrosses §1.2 tests marks only at indices below d, as this package does. |
| 3.2 | OAI26lib Interpolate.lean, corner_eq/interpolate, lines 84 and 146; Ink.lean, color_at/paint_family, lines 36 and 83; Pencil.lean, pencil, line 25 | The two corrections preserve the monic term. Painting uses ordered pairs and the full discriminant product; the endpoints are contained fibres, not just maps into a total space. |
| 4.1 | OAI26lib HermitianSurfaces/Model.lean, book/Model/lift, lines 47, 70 and 148; Smooth.lean, smooth/smooth_D, lines 119 and 127; Integral.lean, integral, line 77; Sheet.lean, sheet, line 42; Param.lean, change_vars/param_form/Model.factor, lines 100, 129 and 160 | Positive degree and invertibility for smoothness are retained in the README. The field-point factorisation assumes no perfectness of K. Extension to a base containing F_(q²) follows from the displayed trace equation and splitting of T^q+T. R01 concerns the broader domain of the Lean definition's docstring only. |
| 4.2 | OAI26lib HermitianSurfaces/Chern.lean, zero_field/c1, lines 51 and 80, with standing variables at lines 46–49 | The source needs EtHomotopy and generic-point injectivity, exactly the separately owned theorems the package cites. The finite coefficient and prime-to-characteristic restrictions agree. |
| 4.3 | OAI26lib HermitianSurfaces/Digits.lean, lattice_digits, lines 82–91; HermitianSpec.lean, Sheet.Lattice/Hermitian, lines 25 and 35; Lattice.lean, lattice, line 117; Proof.lean, instance, lines 14–27 | The multiplier is chosen before t,r,x,y; the finite group and torsion hypotheses agree. The endpoint instance has the named spectral, generic, homotopy and finiteness inputs. |

The named supplying terms are present in OAI26lib: Assembly/TateSurface.lean lines 74–76, 177–186 for Bertini, Spectral and Generic, and SharedResults.lean lines 440–445 and 527–532 for homotopy and finiteness. This checks the stated assembly interfaces as text; it is not a rebuild of that external development.

StacksMorphisms tag 01VM, Definition 39.1, printed p. 86, permits a quasi-coherent projective bundle; the package explicitly selects the finite free case. Tag 0892, Lemma 38.7(2), printed p. 85, supplies ample pullback under quasi-affine morphisms and hence under the finite morphisms here. Tag 01WE, Lemma 44.7, printed p. 103, gives the closed-immersion Segre composition argument; the addition correctly identifies that as its closed-immersion case and proves the immersion case by composition and base change. StacksVarieties tag 0FD9, Lemma 48.3, printed p. 111 (lines 5173–5178), has precisely properness, connectedness, regular section and depth at closed points used in the connectedness addition.

The adversarial calculations below include every sampled target, all headline groups and the finding. “Pass” records the particular computation and the inspected argument; finite examples alone are not proofs of the general theorem.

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
| endpointSurface docstring | d=0 versus d>0 at centre | F₀=0 and F₀(centre)=0; F_d(centre)=1 for d>0 | Fails at 0 | R01 |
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

Supplier citations in the changed sections resolve as follows. “Main” means the repository's supplied main checkout. A numbered addition means the unit supplied in this package, not the unrelated open-head unit sharing its number. Rows list each cross-roadmap prerequisite; internal needs were also compared with the layer dependency paragraphs.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §4.1 | main, line 659 | yes | Weight grading and linear schemes; total-space functor of points is pinned. |
| 1.1 | AlgebraicVectorBundles §4.2 | main, line 693 | yes | Relative Spec adjunction; its qcqs restriction does not restrict the separate total-space functor of points. |
| 1.1 | AlgebraicVectorBundles Layer 4 / §4.3 | package addition | yes | Full general-base spectral and characteristic-polynomial statements. |
| 1.2 | RankGapsOnThickCrosses §1.1 | open 7685, §1.1 | yes | H_x,H,x,y,w and marks on U_z. |
| 1.2 | RankGapsOnThickCrosses §1.2 | open 7685, §1.2 | yes | Flat separated flag over base, rank-d line cover; panel conditions. |
| 1.2 | StableReduction §2.5 | main, line 477 | yes | Relative ampleness and projective morphisms. |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | Relative very ampleness and projective embeddings. |
| 2.1 | SchemeAndStackFoundations §0.3 | main, line 294 | yes | Proj and degree-one generators. |
| 2.1 | SchemeAndStackFoundations §4.11 | main | yes | Modifications and strict transforms. |
| 2.1 | SchemeAndStackFoundations §5.9 | main | yes | Surface intersection pairing. |
| 2.1 | SchemeAndStackFoundations Layer 4 / §4.26 | package addition | yes | Blow-up embedding with the H twist. |
| 2.1 | StableReduction §4.1 | main | yes | Rees blow-up and exceptional ideal. |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | Specified finite free version of relative very ampleness. |
| 2.1 | AlgebraicModuliForArithmeticGeometry Layer 1 / §1.10 | package addition | yes | Powers and composites, not the open head's thickening detection. |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | main, line 682 onward | yes | Numerical intersection polynomial and projection formula. |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | main, lines 8710–8711 | yes | E²=−1, pullback orthogonal to E. |
| 2.2 | SchemeAndStackFoundations §4.13 | main | yes | Smooth Bertini over infinite fields. |
| 2.2 | SchemeAndStackFoundations Layer 4 / §4.27 | package addition | yes | Proper connected depth-two ample divisor theorem. |
| 2.2 | ModularCurves §0.9 | main, line 893 onward | yes | Quasi-finite miracle flatness with equal local dimensions. |
| 2.2 | StableReduction §2.5 | main | yes | Ample pullback criterion; finite-morphism conclusion also pinned. |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | Degree times the plane intersection number. |
| 3.1 | RankGapsOnThickCrosses §1.1 | open 7685 | yes | Pulled-back flags and marks. |
| 3.1 | RankGapsOnThickCrosses §1.2 | open 7685 | yes | Split flag and panel. |
| 4.1 | SchemeAndStackFoundations §0.9a | main, lines 944–996 | yes | Homogeneous Jacobian certificate and geometric integrality for positive-dimensional complete intersections. |
| 4.2 | TwistedBundlesAndHermitianPencils §1.1 | open 7673, line 230 | yes | Kummer exactness and functoriality. |
| 4.2 | TwistedBundlesAndHermitianPencils §1.2 | open 7673, line 273 | yes | Adic finiteness. |
| 4.2 | TwistedBundlesAndHermitianPencils §1.3 | open 7673, line 308 | yes | Kernel of κ under finite generation. |
| 4.2 | TwistedBundlesAndHermitianPencils §3.1 | open 7673, line 536 | yes | Generic-point injectivity for regular integral noetherian schemes. |
| 4.2 | RankGapsOnThickCrosses §1.1 | open 7685 | yes | U_z and the flag. |
| 4.2 | EtaleCohomologyFoundations §F.0.4 | main, line 423 | yes | Universal-homeomorphism invariance. |
| 4.2 | EtaleCohomologyFoundations §F.3 | main, lines 1082–1088 | yes | Proper finite-coefficient finiteness. |
| 4.2 | EtaleCohomologyFoundations §F.10.2 | main, lines 1417–1426 | yes | Absolute Frobenius, distinguished from relative/Galois Frobenius. |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | main, lines 1882–1889 | yes | Affine cone cohomology, including affine space. |
| 4.2 | SchemeAndStackFoundations §2.22 | main, line 6227 onward | yes | Brauer group and cohomological Kummer sequence. |
| 4.2 | PurityForFlatCohomology §7.9 | main, line 2608 | yes | Generic-point injection. |
| 4.2 | PurityForFlatCohomology §8.10 | main, line 3249 | yes | Its codimension-one description; not an extra assumption here. |
| 4.3 | TwistedBundlesAndHermitianPencils §1.1 | open 7673 | yes | Kernel of c₁ equals the multiples. |
| 4.3 | TwistedBundlesAndHermitianPencils §4.3 | open 7673, line 726 | yes | Pair exact sequence and restriction kernel. |
| 4.3 | SchemeAndStackFoundations §3.3 | main, line 6861 | yes | Degree on proper curves. |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | main, line 327 | yes | Positive degree of ample line bundles. |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | main, line 594 | yes | Numerically trivial classes are torsion over algebraic extensions of finite fields. |
| 4.3 | EtaleCohomologyFoundations §F.3 | main | yes | Finite group C for the digit argument. |
| AVB addition 4.3 | AlgebraicVectorBundles §4.1 | main | yes | Linear scheme convention V(L)=Spec Sym(L dual). |
| AVB addition 4.3 | AlgebraicVectorBundles §4.2 | main | yes | Relative Spec and its affine charts. |
| SSF addition 4.26 | SchemeAndStackFoundations §0.3 | main | yes | Graded quotient gives a closed immersion. |
| SSF addition 4.26 | SchemeAndStackFoundations §0.8 | main, line 699 onward | yes | Étale coordinates at a smooth rational point. |
| SSF addition 4.26 | SchemeAndStackFoundations §4.11 | main | yes | Blow-ups in the modifications framework. |
| SSF addition 4.26 | StableReduction §4.1 | main | yes | Exceptional ideal is O(1) of the Rees Proj. |
| SSF addition 4.27 | SchemeAndStackFoundations §4.13 | main | yes | Normality and S₂; the connectedness theorem itself is supplied by 0FD9. |
| AMAG addition 1.10 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | Relative very ample definition. |
| AMAG addition 1.10 | SchemeAndStackFoundations §0.3 | main | yes | Proj quotient construction; Veronese and Segre maps are pinned inputs. |

The dependency command returned:

```text
depcheck: 73 roadmaps, 270 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against a03e5850d142 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The supplier additions are general statements, not just the particular surface construction. They retain arbitrary bases for spectral covers and relative embeddings, arbitrary dimension for the rational-point blow-up, and the proper depth-two connectedness theorem. Their numbering is available on main; C01 records the separately verified collision at open heads. No second copy of this Part II on main was found.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, DynamicalDegreesOfRationalMaps, LogCalabiYauPairs and AlgebraicModuliForArithmeticGeometryPartII; Kummer/root data/relative classes belong to Part I, flags and panels to RankGapsOnThickCrosses, their later jet and rank theory to its Part II, numerical Picard torsion to AlgebraicModuliForArithmeticGeometryPartII, and general blow-ups/intersection theory to the cited foundations. The present positioning, interpolation with prescribed corners, Frobenius point factorisation and endpoint lattice are distinct from the birational dynamics, log-pair and resolution programmes. The two shared addition numbers are C01, not a shared construction. The results/headings closest-roadmap list had no further entries.

Downstream use: positioning and projected sheet, 6 clauses: smooth projective integral input → 2.1 definition; arbitrary sufficiently large degree → 2.1(b); plane cover and smooth D → 2.2(a),(c); separating values → 2.2(b); birational map → 2.2(d); spectral replacement isomorphic near corners → 2.3 and AVB addition 4.3(c). Positioning is stated on native carriers in Lean; spectral replacement is named as not statable in the docstring.

Downstream use: common family with panel attachment, 5 clauses: common degree and spectral endpoint data → 1.2; base P¹ and distinct endpoint places → 3.2(d); prescribed corner roots and marks → 3.2(a)–(c); cartesian endpoint fibres → 3.1(d), 3.2(c); panel and compatibility with the projection → 3.1(e) and RankGapsOnThickCrosses §1.2. The family carrier is explicitly excluded from Lean pending books and spectral covers.

Downstream use: endpoint with uniform lattice, 7 clauses: p^e+1 with e>0 → 4.3(d); smooth integral surface and D → 4.1(b); split corners → 4.1(c); prime-to-p Chern surjectivity → 4.2(b); finite C → EtaleCohomologyFoundations §F.3; degree-zero torsion → AlgebraicModuliForArithmeticGeometryPartII §2.12(b); fixed multiplier, trivialisation along D, every t and coprime r → 4.3(a)–(c), using Part I §§1.1 and 4.3. The algebraic digit theorem is in Lean; the geometric lattice is correctly named among the nonstatable headlines.

Filed text: 10 sections compared; departures: none.

The comparison is with board issue 40708, §§7–16. The dictionary in Convention (v) carries §§7,8 to 1.1,1.2; §§9,10,11 to 2.1,2.2,2.3; §§12,13 to 3.1,3.2; and §§14,15,16 to 4.1,4.2(b),4.3. Their filed statuses remain. The germ normalisations are expressed using invertible sheaves and chosen trivialisations, with the comparison stated explicitly; the z factors in painting implement that comparison. The filed supplier additions are carried by the four units, with the already pinned finite-morphism input cited. The manuscript/formal-library distinction is retained. R01 does not alter a filed statement: the filed endpoint statement already assumes positive degree.

## Beyond the filed text

The explicit added forms are the finite-locally-free equivalence and arbitrary-base local isomorphism criterion, 1.1(e),(f); the relative-base cover geometry, 1.2(a); the infinite-field projection and arbitrary-field connectedness forms, 2.2(e),(f); the finite-subfield version and native hypersurface statement, 4.1(e),(f); and the generic-point Chern criterion and explicit adic consequence, 4.2(a),(c). The connectedness addition also states the proper depth-two theorem from which its filed geometric form follows. Additional Checks include inseparability in characteristic two, nonreduced covers and the two-dimensional digit example. These strengthen the library while retaining the filed cases as targets.

Source independence: 15 passages compared with 3 source works (the ten sampled target passages, the three Stacks-based addition/route passages, the parametrisation docstring and the manuscript comparison); no copied prose found beyond forced mathematical expressions. OAI26lib has the largest share, 15 of 27 explicit source-key occurrences in the README (this count includes bibliography and convention mentions). The manuscript's §8 order, endpoints → semistable model → nodal pencils → weights, is not the roadmap's organisation. The formal collection is a module collection, not a book with a published contents table; its module interfaces were compared. The package groups what positioning, interpolation and the endpoint lattice require; the stated needs force covers before positioning/families and the endpoint before its Chern and lattice arguments.

Research link: The surface constructions supply the geometric deformation input used in OpenAI (2026), The Tate conjecture for divisors in positive characteristic, Theorem 3.11 and §8. Its first-page statements connect this to Tate divisor classes and function-field Birch–Swinnerton-Dyer. Evidence: the manuscript and the README's downstream-consumer chain.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the nonrefereed OpenAI formal collection carrying these constructions. The field is algebraic geometry; the named formal declarations above carry positioning, the pencil and endpoint lattice. The research connection is the Tate/BSD programme; native schemes, line bundles and surface intersection supply the lowest layer. No separate personal-mathematics scope objection is raised.

## Not verifiable

The external OAI26lib development was read as source text, not rebuilt and not audited transitively down every imported proof. Its assembly terms were inspected, but this report is not a certification of the entire Tate/BSD development. Likewise, a passing `sorry` elaboration certifies these signatures, not the unfinished proofs.

The review does not claim an exhaustive independent proof of every ancillary library declaration appearing in the long supplier inventory. The principal interfaces opened are identified above; successful elaboration checks the Lean file's actual dependencies. No unavailable source is being used as a reason to change a statement, and no missing-source request was needed for the principal locators fetched in this review.

Automatic checks set aside as false positives: AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §4.27 are supplied by this package's addition units. The eight `PlaneSheet` names are generated structure projections and elaborate. The two “only an open revision defines” overlaps refer to unrelated units sharing numbers, not to the intended supplier statements; C01 records their collision.

## Source issues

- none

## For the human reviewers

- OAI26lib is a nonrefereed formal repository consulted as text. The degree-adjustment and digit signatures closely follow its mathematical statements with new names and native carriers; no external proof body was imported. The repository's recorded Apache-2.0 status remains for human licence assessment.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "ae8ddf8ba9395f797c1c79ad82473cda45ab59f1", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
