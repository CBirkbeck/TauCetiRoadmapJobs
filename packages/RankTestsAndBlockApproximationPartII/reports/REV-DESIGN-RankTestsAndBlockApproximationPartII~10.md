<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7912172193 -->
Review (codex) of 4bae171

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; decision 1 covers their carried theory. The finite-field frame/extractor headline is explicitly absent from that development, and no refereed source for it was established in the inspected materials. Its mathematical route checks; the additional headline's scope qualification remains for the maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs; its module organisation and OAI26TCD's contents were compared with the dependency-driven layers and found independent.

**Research link:** OpenAI's 2026 formal code/frame/extraction theory accompanies its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, without identifying their different interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two supplier additions remain undelivered prerequisites.

   Re-raised: F01

   An implementer cannot obtain the algebra used in §§2.1, 2.3 and 2.4 from the supplier sections they cite. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, line 783 says the roadmap “adds each of them there as a new section at the end of a layer”; the needs at lines 137, 177 and 203 cite ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11. At main `8c9484b1fba1`, `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` ends Layer 2 with §2.4, line 285, before Examples at line 309. `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` ends Layer 7 with §7.10, line 1566, before Examples at line 1589. Its open revision, PR #3027, also ends this layer with §7.10, line 1539 in the same file at that head. Neither cited section is delivered in this package: there is no `additions.json` or addition unit. The plan retains four `gap:` prerequisites at lines 118, 213–214 and 276. The statements in the supplier-contract paragraphs, lines 844–871, do not create the cited supplier sections.

   The repair disputes the authority of a design repair to write addition artifacts and makes no edit. That is a staging objection, not evidence that the supplier sections now exist. This review's explicit no-gap requirement applies to these planned supplier statements, so the finding cannot be marked repaired. The smallest repair remains to deliver `packages/RankTestsAndBlockApproximationPartII/additions/length-test-for-freeness.md`, `packages/RankTestsAndBlockApproximationPartII/additions/monomial-ideals-of-truncated-polynomial-rings.md`, their records in `packages/RankTestsAndBlockApproximationPartII/additions.json`, and the latter's theorem signature required by its supplier's practice; replace the gap prerequisites with the delivered references. The designated ids remain free. The mathematical checks do not call for weakening either unit: over ℤ/9 the relevant lengths are 1 < 2, 3 < 4 and 4 = 4; in K[x,t]/(x³,t²), the ideal (x²,t) has annihilator span{xt,x²t}, whose common multiplication kernel is exactly (x²,t). Human resolution of the staging conflict is needed before repeating the same repair request.

**Summary.** Possibly out of scope: the finite-field extraction headline extends the cited formal development, and no refereed source for that extension was established. The previous supplier-delivery finding remains unresolved: two sections used by the corner theory exist only as planned additions. The fifteen sampled targets and their mathematical routes yielded no new finding; there are zero small corrections and zero format notes. The scope question and the disputed permission to deliver additions during a design repair are for human reviewers.

## Verified sound

### Previous review and extent

The three author files are identical to the round-9 reviewed head `c4170609eeac6ef4c8f65594ae352c7cc1b58889`. There are no changed or added mathematical passages. The single previous finding is checked individually below; there were no previous small corrections or format notes.

| previous finding | status | passage and verified evidence |
|---|---|---|
| F01, supplier delivery | not repaired | README line 783 still says “adds each of them there as a new section at the end of a layer”; line 842 still says “Section this roadmap adds”. The suppliers end before the proposed ids and no delivery artifacts exist, as detailed in R01. There is no repaired passage to quote. |

The earlier repaired patterns remain sound. “A finite product of good codes” is retained in the overview and in §§3.5, 6.4 and 6.5; the product clause no longer applies to arbitrary bad factors. The consumer descriptions at lines 767–768 describe TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII as planned names, not suppliers. The examples at lines 587, 614 and 755 are expressly boundary cases rather than discriminating tests.

I read all 28 numbered sections, their needs and dependency paragraphs, the plan's statements and hypothesis fields, and both proposed supplier units. For unchanged, unsampled material I retained the preceding review's computations only where both sides had explicit values; the fifteen seeded targets, headline routes and supplier units were independently checked again. No maintainer notes were supplied. This is Part I's extension, not a second plan of its tuple approximation theory. No route-specific field restriction, computational algorithm, upward supply, cycle, copied source passage or machine path was found in the design. The two algebra gaps are R01. No author file or recorded source entry is changed by this review.

### Source verification

Both manifest works were readable. The nine further OAI26lib modules were obtained through the sources service from the author's repository at commit `25d68c0`, using the existing source key; the original manifest entries are preserved. No locator is marked unverified by the author. All fifteen seeded targets were opened at their locators. The formal source uses module/declaration locators, not numbered printed theorems or pages. Line numbers below are source-extraction lines within the named module.

| sampled target | source and locator opened | hypotheses and support |
|---|---|---|
| 1.1 Common complements | OAI26lib, Extraction/Frame.lean, `simultaneous`, lines 33–62 | Source: infinite field, finite-dimensional ambient space, finite nonempty family, surjective maps and common finite target dimension. The roadmap explicitly identifies its broader cardinality/ambient-space form; the induction uses pinned subspace avoidance, with the empty family separated. |
| 2.2 Generation | OAI26lib, Extraction/Corner.lean, `Laws.generate`, lines 60–78 | Commuting nilpotent actions and surjectivity onto the head; no finite-dimensional hypothesis is required. The descending induction in the roadmap proves the same statement. |
| 2.3 Free corners and opposite monomials | OAI26lib, Extraction/Corner.lean, `Full`, `Full.head`, `Laws.zero_coeff`, lines 80–129 | Positive mB and finite-dimensional size enter freeness. The coefficient test separately assumes the laws and bijective synthesis. The plan's common hypothesis field also retains the laws for clause (b). The source constructs one head lift; the roadmap's argument applies to every linear section. |
| 2.5 Coarse corners | OAI26lib, Extraction/Corner.lean, `Laws.coarse_bij`, lines 237–249 | Both spaces finite-dimensional, laws at (aP,bP), surjectivity modulo tail P, and dimension ab·dim V. No unstated positivity assumption is needed. |
| 3.1 Setups and allowed families | OAI26lib, Codes.lean, lines 15–37 and 99–102; Extraction/Taper.lean, lines 27–56 | All five parameters, the four inequalities, d≥2, antitonicity and the pointwise total budget agree. Natural subtraction is justified by the roadmap's lower bound. |
| 4.3 Direct sums and finite products | OAI26lib, Extraction/Sum.lean, `Direct`, `laws`, `good`, lines 26–81; `Hom.Iso.direct`, `single`, `direct_pi`, lines 126–160; Codes.lean, `Good.copies`, lines 279–281 | Finite family, bijective assembled maps on sections and corners, summed ranks. Empty products and singleton isomorphisms are included. |
| 4.4 Iterated extensions | OAI26lib, Extraction/Proof.lean, `Iter.good`, lines 135–138; Codes.lean, `Iter`, lines 161–164, `Good.iso`, lines 283–285 | Base rule is an isomorphism at multiplicity 1; additive rule includes the middle code's laws. The resulting rank is n·r. |
| 5.1 Sides, weights and strips | OAI26lib, Extraction/Taper.lean, lines 58–156 | Root W₀, payers Y₀/W₁, weights, two truncated subtractions, credit and the exact budget identity agree. The roadmap supplies a sharper intermediate taper sum, with the same final bound. |
| 5.2 Blanks, strips and queries | OAI26lib, Extraction/Strips.lean, `blank` through `Good.coarse_zero`, lines 38–173; `Hom` declarations, lines 179–199 | Goodness gives the quotient dimensions and surjective weight-zero queries. The source's finite product of blanks is the stated external finite direct sum. The reflected coarse monomial has the stated exponents. |
| 5.4 Tuple of a frame | OAI26lib, Extraction/Frame.lean, `root` through `frames`, lines 81–149 | The tuple carrier is memory; the coefficient maps use the inverse of bijective synthesis. Low letters vanish by the opposite-monomial test. |
| 5.7 Frames of extensions and direct sums | OAI26lib, Extraction/Extension.lean, `strips`, `sq`, `frame`, `Ext.frame`, lines 116–203; Extraction/Sum.lean, `square`, `frame`, lines 35–40 and 83–109; Frame.lean, `raw`, lines 186–196 | Supplied end frames and middle laws suffice over every field. Square exactness uses right exactness plus dimension equality; glued frames preserve the maps. Finite direct sums yield the asserted tuple isomorphism. |
| 6.1 Product isomorphisms | OAI26lib, Extraction/Proof.lean, `Iso.times`, `Near.pre`, `trivial_iso`, `prod_comm`, `assoc`, `copies_sum`, `SES.times`, lines 31–82 | Coordinatewise tuple operators, finite copy indices, and the spectator only in the middle and right terms. Map directions agree. |
| 6.2 Descent of tuples | OAI26lib, Extraction/Proof.lean, `Desc`, `Desc.app`, `swap`, `Desc.ses`, lines 84–104 | A finite nonempty witness is chosen before the repertoire, real error and spectator. Short-exact descent combines witnesses by disjoint union without adding error. |
| 6.3 Descent of frames | OAI26lib, Extraction/Proof.lean, `Iter.desc`, lines 140–150 | A supplied frame and positive iteration with the middle laws suffice; no infinite-field binder is in scope. |
| 6.4 Extraction | OAI26lib, Extraction/Proof.lean, `extract`, `Good.extract_spec`, `extractor`, lines 153–187 | The source introduces `[Infinite k]` at line 157. The roadmap expressly identifies the finite-field extension and derives it through §§1.1 and 5.3. All five extractor clauses retain their good-code hypotheses. |

Five further passages were compared with source wording and signatures: §§1.2, 2.1, 2.4, 3.2 and 5.6, against `gauge`, the corner definitions, `Full.stair`/`Full.tail`, `Size`/`Layer`/`Good`, and `Link`/`bill_bound`/`near`, respectively. In §2.4 the arbitrary κ and n extensions are explicitly distinguished from the source's bounded antitone κ and n≤m,B forms. The extra frame-existence passage was also inspected at Frame.lean lines 64–75. The headline goodness route was inspected at Proof.lean lines 113–138 and Extension.lean lines 79–143. These comparisons introduced no additional source requirement.

The six numbered manuscript comparisons were reopened: OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, p. 54; Definitions 11.4–11.5 and Lemma 11.6, p. 55. The printed page numbers are visible at source lines 2638, 2691 and 2742. The source's diagrams, jet-linear lifts, transition coefficients, orbit-closure reduction and jet comparison differ from the formal extractor interface as the roadmap explains.

### Adversarial values

For a nonzero good code G, take d=2, c=0, h=1, L=14, N=2, b=116. Thus P=m=13456, B=188384, s=94192 and D=P²=181063936. At four distinct scalars α_σ over ℚ or 𝔽₄, use regular corners A_(m,B) and sections

`S_G = ⊕_(j<m) k[z]_(<2(s−j))`, with evaluation `Σ_j x^j f_j(α_σ+t)`.

For each j, allowed cutoffs prescribe polynomial residues at distinct points with total length at most 2(s−j); coprime interpolation gives all those residues. Consequently this is a good rank-one code, with dim S_G=2353844624 and dim J=2534895104. The following are exact counts and symbolic linear-map computations, not a claimed construction of matrices of these dimensions. The finite monomial enumeration covered 75 upward-closed ideals in eight boxes, testing both the annihilator and double-annihilator membership statements.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 | Coordinate projections on 𝔽₃², U=span(1,1) | Each restriction a(1,1)↦a has image dimension 1=dim target and kernel dimension 0; 2<3. | Both restrictions bijective. | none |
| 1.1 boundaries | Three lines of 𝔽₂²; n=0; empty family | Their union has 4 vectors. Every candidate line has restricted rank 0 instead of 1 for one quotient. For n=0, U=0 gives 0→0; empty family has 0 conditions. | Cardinal bound has content; degenerate choices work. | none |
| 1.2 | α(z)=(z,0), β(z)=(0,z), u the coordinate swap | ker α=ker β=0; uα(z)=(0,z)=β(z). Changing one target to k gives dimensions 1≠2. | Direction and equal-dimension hypothesis checked. | none |
| 2.1 | A_(2,2), versus k⁴ with x=t=0 | Dimensions 4=1·2·2 in both; head dimensions 1 versus 4>1. Staircase dimensions for (1,0) and (0,1) are 3 and 4. | Size excludes the wrong actions. | none |
| 2.2 | A_(2,3), V=k, f(1)=1 or x | Synthesis ranks 6 or 3, while target dimension is 6. Head-map ranks 1 or 0, target dimension 1. With m=0, source and J have dimension 0. | Surjectivity hypothesis is necessary. | none |
| 2.3, free-corner headline | A_(2,3), rank 1; coefficient at (1,2); m=0,r=1 | Head dimension 1=r and synthesis rank 6=dim J. Opposite monomial 1 sends xt² to xt²≠0; xt² itself sends xt² to 0 despite coefficient 1. At m=0 the head dimension is 0≠r. | Reflection and positivity are necessary. | none |
| 2.4, staircase headline | (m,B,κ)=(3,4,(3,1,5)), (2,3,(8,7)), (2,2,(0,1)), (2,2,(1,0)) | Hulls (3,1,1), (3,3), (0,0), (1,0); direct quotient counts 5,6,0,1 equal hull sums 5,6,0,1. Raw sums are 9,15,1,1. | Arbitrary cutoffs require the hull. | none |
| 2.4 tails and iff | A_(3,4), n=0,…,5; κ=(1,0) in A_(2,2) | Tail quotient dimensions 0,1,4,9,12,12 equal min(n,3)min(n,4). Also xt·f=f₀₀xt, whose kernel is the 3-dimensional staircase, quotient dimension 1. | Out-of-range n and both membership directions checked. | none |
| 2.5 | A_(4,4), P=a=b=2, V=span{1,x,t,xt} | Source dimension 2·2·4=16=dim J. The exponents (2i+u,2j+v) give 16 distinct positions, exactly the 4×4 box; head square dimension is 4. At P=0 laws force J=0 and the dimension equality forces the synthesis source to be 0. | Coarse synthesis bijective, including the zero case. | none |
| 3.1 | Minimal d=2,c=0,h=1,L=14,N=1 setup | b=58, P=m=3364, B=47096, s=23548; ds=47096=B. At j=m−1, d(s−j)=40370>40368=12P; the one-site cutoff 1 fits. | Bounds avoid subtraction and division junk values. | none |
| 3.2, 3.4, 3.5 | G, the same corners with zero sections, and the zero code | For cutoff 1 at one site, quotient dimension m=13456; evaluation ranks are 13456 and 0. A framed G has dimension D>0; the zero code has dimension 0. | Goodness and framing do not admit the zero substitute. | none |
| 3.3 and 4.2 laws | A_(m,B)→A_(2m,B)→A_(m,B) | On the middle corner rank(x^m)=mB>0; on both ends x^m=0. Dimensions are mB,2mB,mB. | Exactness does not imply the middle laws. | none |
| 4.1 | Two-step correction in k[x]/x² over ℚ and 𝔽₃ | (1+x)−x=1 with residual 0; adding the correction gives residual 2x≠0. The terminal term x² is 0. | Sign and induction endpoint checked. | none |
| 4.2 | Split G→G²→G, including tail-P quotients | Corner dimensions J,2J,J; section dimensions S,2S,S. Quotient dimensions D,2D,D, with middle kernel and first image both dimension D. | Rank sum and quotient exactness agree. | none |
| 4.3 | Products of 0,1,2,3 copies of G | Ranks 0,1,2,3; memory dimensions 0,181063936,362127872,543191808 equal rank·D. | Finite and empty products checked. | none |
| 4.4 | Split iterations of 1,2,3 copies of G | Ranks 1,2,3 equal n·1; memory dimensions D,2D,3D. The two constructors produce no multiplicity 0. | Positive iteration differs correctly from arbitrary finite products. | none |
| 5.1 budget | Minimal setup; H,a=0,j=0 and V,a=1,j=0 | H cutoffs: 40310,6728,0,0. V cutoffs: 58,58,58,46864. Both sums are 47038, and 47038+58+0=47096=ds. | Payer/weight conventions and budget agree. | none |
| 5.1 taper | d=2,c=1,h=2,L=16,N=2 | b=780,P=608400. Taper at P−1,P,P+1,P+b−1,P+b is 780,780,779,1,0. Sum 474856590≤475160400=Pb+P. | Both truncated subtractions and the boundary are correct. | none |
| 5.2 | G and its strip spaces | Each blank dimension is Pb=1560896; b blanks give dim St=D=181063936. At minimal setup the stated upper bound is 11316496+195112=11511608, against memory dimension 11316496. | Dimension bound is consistent; surjective queries on G have rank D. | none |
| 5.3 | G over 𝔽₄ | H and V have 2 and 3 weight-zero queries; 2,3<4. All targets and St have dimension D. | The finite-field use of §1.1 is valid. | none |
| 5.4 | A frame of G | Coarse source dimension hLD=14·181063936=2534895104=dim corner. Alphabet size 2·1·14=28; the two (i,0,0) operators are 0. | Memory, coefficients and low-letter vanishing agree. | none |
| 5.5 | Product frame and shear p(v,w)=(v+w,w) | p(Tv,Tw)=(Tv+Tw,Tw)=diag(T,T)p(v,w). Both synthesis expressions evaluate to the same corner element. | Nonidentity intertwining test; coefficient equality follows from injectivity. | none |
| 5.6 | G and the nonzero-c setup above | Bill upper bounds 90531968 and 185075280000; twice these equal P²=181063936 and 370150560000. For self-comparison T=S and U=St on G, actual error dimensions are 0,0. | The combined map pays at most one 1/N. | none |
| 5.7 | Split extension/product frames on G² | Memory dimensions D,2D,D; middle kernel and first image both D. Query ranks D,2D,D give 2D=D+D. | Frame gluing and exact tuple maps fit. | none |
| 6.1 | Scalar operators 1,2 on k; a 3-dimensional spectator | Swap after diag(1,2) and diag(2,1) after swap both send (3,4) to (8,3). For k→k²→k with spectator, dimensions are 1,5,4 and kernel/image dimensions 1,1. | Isomorphism directions and spectator placement agree. | none |
| 6.2 | Two singleton witnesses; zero-only repertoire | Combined witness size is 1+1=2, and error remains e+0=e. Zero templates generate only dimension 0; an empty witness would wrongly descend to a dimension-1 tuple. | Quantifier order and nonemptiness are substantive. | none |
| 6.3 | Split iterations of 1,2,3 copies of G | Witness sizes 1,2,3; memory dimensions D,2D,3D; each descent step adds 0 error. | No repeated error charge or extra field hypothesis. | none |
| 6.4 | G and G² over 𝔽₄; n=1,2,3 | Query counts 2,3<4; output dimensions D,2D. Frame comparison costs at most 1/2 for every n, followed by descent at cost 0. | All extractor clauses fit the construction. | none |
| 6.5 | e=1/4,N=2; empty and nonempty copies | Concluding error is 1/4+1/2=3/4. Empty-copy output dimension is 0 while E(G) has dimension D>0. | One error increment; reverse empty case excluded. | none |
| Proposed DeformationAndDerivedPatchingAlgebra §7.11 | A=ℤ/9; M=ℤ/3,A⊕ℤ/3,A² | Lengths 1,3,4 against generator bounds 2,4,4; kernel lengths 1,1,0. Over ℤ, ∞=2∞ with nonzero torsion. For 𝔽₄/𝔽₂, length 1 differs from dimension 2. | Equality test and its two hypotheses checked. | delivery: R01 |
| Proposed §7.11 boundaries | A=ℤ/6,M=ℤ/2; n=0; zero ring | Nonlocal length comparison 1<2. With no generators, 0=0·length(A). Over the zero ring 0=n·0, and A^n→0 is bijective. | General commutative-ring and zero cases hold. | delivery: R01 |
| Proposed ZeroDimensionalIdeals §2.5 | Boxes (1),(2),(3),(2,2),(2,3),(3,2),(3,3),(2,2,2) | Respectively 2,3,4,6,10,10,20,20 monomial ideals. For all 75, Ann(I) equals the reflected complement and the common multiplication kernel equals I: 0 mismatches. | Both directions checked by exponent supports. | delivery: R01 |
| Proposed §2.5 concrete/free cases | I=(x²,t) in A_(3,2), rank-2 free module | N={(0,0),(1,0)}; reflection gives x²t,xt. Ann has dimension 2; common kernel dimension 4=dim I; dim F/IF=4=2·#N. | Annihilator, membership and free-module form agree. | delivery: R01 |
| Proposed §2.5 controls | I=(x−y) in A_(2,2); I=0,A; empty variables | Ann(x−y)=span{x+y,xy}, dimension 2, with only one nonzero box monomial xy. Ann(0)=A, Ann(A)=0. No variables gives dimension 1=empty product; e_i=0 gives the zero ring. | Monomial generation and positive exponents matter. | delivery: R01 |

These computations also check characteristics 2 and 3 where relevant: the reflected-support argument is characteristic-independent, and Ann(x−y)=span{x+y,xy} remains valid when −1=1. The finite-field existence argument uses cardinality alone. No issue involving ramification, topology or analytic normalization enters these statements.

### Pinned declarations and ownership

The pins agree with the plan: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. I opened the following declarations and their surrounding hypotheses; these are library-source line numbers at those pins.

| provider | declarations opened | consequence and limit |
|---|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean:33,90 | `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `Submodule.exists_forall_notMem_of_forall_ne_top` | Finite union of proper subspaces, strict finite-cardinality bound; no finite-dimensional ambient hypothesis. The latter uses an infinite field. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89 | `Submodule.exists_linearEquiv_restrict_eq` | Extends an equivalence of finite-dimensional subspaces, used after passing to ranges. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38; Dimension/Free.lean:260 | `LinearMap.quotKerEquivRange`, `LinearEquiv.ofFinrankEq` | Quotient/range equivalence and equal-rank equivalence of finite free modules. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173,204 | `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` | Finite-dimensional rank–nullity and equal-dimension injective/surjective comparison. |
| Mathlib/Algebra/Module/Projective.lean:106; LinearAlgebra/Basis/VectorSpace.lean:240 | `LinearMap.exists_rightInverse_of_surjective`, `LinearMap.exists_leftInverse_of_injective` | Linear sections/retractions; projectivity holds for vector spaces. |
| Mathlib/Algebra/MvPolynomial/Eval.lean:576; Algebra/Algebra/Subalgebra/Lattice.lean:760; Algebra/Module/RingHom.lean:57 | `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin`, `Module.compHom` | Evaluate in the commutative subalgebra generated by the commuting actions, then restrict scalars. Evaluation does not itself impose nilpotence. |
| Mathlib/LinearAlgebra/Prod.lean:655,683,841; LinearAlgebra/Pi.lean:505 | `LinearEquiv.prodComm`, `prodAssoc`, `prodUnique`, `sumArrowLequivProdArrow` | Native linear isomorphisms; the tuple intertwining statements remain this roadmap's §6.1. |
| Mathlib/RingTheory/Length.lean:30,47,168,245,271,292 | `Module.length`, `length_eq_zero_iff`, `length_eq_add_of_exact`, `length_pi`, `length_of_free_of_finite`, `length_eq_finrank` | Length is extended-natural-valued; exact-sequence additivity and finite free length supply the proposed test. Equality cancellation needs finite ring length. Finrank comparison needs finite-dimensionality. |
| Mathlib/RingTheory/LocalRing/Module.lean:68; LocalRing/Length.lean:55 | `IsLocalRing.map_mkQ_eq_top`, `IsLocalRing.length_restrictScalars` | Finite Nakayama and the residue-degree factor in restriction of scalars. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean:44; Basic.lean:201 | `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials` | Membership is controlled by exponents; monomials give the polynomial basis. These are inputs to, not declarations of, the truncated-ring annihilator theorem. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39 | `Submodule.exists_isCompl_isCompl_of_finrank_eq` | Two subspaces in a finite-dimensional space over a division ring; no family-cardinality theorem. |
| TauCeti/LinearAlgebra/Submodule/Quotient.lean:233 | `LinearMap.equivOfSurjectiveOfKerEq` | Equal kernels identify codomains when both maps are surjective. It does not subsume §1.2 for non-surjective maps into equal-dimensional targets. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183 | `MonomialOrder.IsGroebnerBasis.basisQuotient` | Standard-monomial basis given a Gröbner basis with unit leading coefficients. No reflected annihilator or free-module membership test. |

Object searches used the pinned libraries, main, the indexed open heads through `roadmaps grep`/`roadmaps show`, and the board packages after reading their index. No second copy of this roadmap on main or second owner of its full code/frame/extractor theory was found. The two general algebra results retain the designated owners in R01. GroebnerGeometry §1.2, main line 176, records the native standard-monomial basis; the proposed monomial unit cites that native input and adds locality, reflected annihilators and the membership/free-module forms.

Other nearby objects were resolved rather than conflated: BabaiInvariantGroups PR #7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md`, §4.1 at line 260, treats complements of finite-group subgroups; LieGroupoidsPoisson, `TauCetiRoadmap/LieGroupoidsPoisson/README.md`, line 359, uses two equal-dimensional real subspaces; JetSchemesAndArcSpaces, `TauCetiRoadmap/JetSchemesAndArcSpaces/README.md`, §0.1 at line 100, treats one-variable truncations over general rings. None states the multi-variable reflected-annihilator theorem. Part I's extra product-compatible isomorphisms do not state the spectator sequence and disjoint-copy identifications supplied here in §6.1.

The two closest-roadmap scopes were opened: PR #7654's `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md`, Scope and ownership at line 608, owns planar price statements and crossing obstructions; main's `TauCetiRoadmap/MultivariateSignDetermination/README.md`, Scope and ownership at line 273, owns trace/sign-query and sparse sign-counting statements. Its §1.2, line 61, uses standard-monomial boxes and imports their basis. No conflicting change, dropped supplier id, open-revision-only id or duplicate addition was established. The third, results/headings closest-roadmap list is empty.

Overlap check: read PlanarPricesInPositiveCharacteristic and MultivariateSignDetermination; no shared owned code/frame/extraction object. Standard-monomial quotient bases are a shared input owned by Tau Ceti and recorded by GroebnerGeometry §1.2; the proposed reflected-annihilator extension belongs to ZeroDimensionalIdeals. The results/headings list contains no additional roadmap.

### Supplier resolution and order

Part I is an earlier board design at `packages/RankTestsAndBlockApproximation/design/README.md`: §§1.1, 1.2 and 1.3 begin at lines 36, 56 and 78. They supply finite-dimensional tuples, intertwining maps, exact sequences and products; nearness with a possibly non-invariant comparison subspace, symmetry and additive error composition; and all five approximation rules, including arbitrary real error and nonempty reverse copies. Part I is at line 513 of the merge order. The three supplier sections were reread this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Truncated-ring basis and locality; R01. |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | no delivered unit | intended text does | Finite-length equality criterion; R01. |
| 2.3 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Truncated-ring dimension; R01. |
| 2.4 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Quotient bases, reflection tests and free-module form; R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Tuple carrier and intertwining. |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | Tuples, nearness and approximability. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Tuples on Λ. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Maps of tuples. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | board line 56 | yes | Ambient equivalence, common comparison subspace and relative codimension. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Exact tuple sequences and finite products. |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | board lines 36,56 | yes | Componentwise operators and nearness after isomorphism. |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | board lines 36,78 | yes | Products, splitting, isomorphism transport and nonempty copies. |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | A single nearness transfer followed by descent. |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | Symmetry, products and reverse copies. |
| Conventions, dependencies and contracts | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | The same interfaces; no later Part I sections are used. |
| Addition placement | DeformationAndDerivedPatchingAlgebra §7.5 | main line 1442 | yes, as context | Local freeness, but not the proposed finite-length equality criterion. |
| Monomial addition's ownership comparison | GroebnerGeometry §1.2 | main line 176 | yes | Standard-monomial bases, not annihilators. |

No additional upward citation, cycle, forbidden supplier or unowned prerequisite was found in the needs or routes. Supplier citations use full names and section signs. The planned jet consumers are not prerequisites. `packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`, lines 91 and 242, records J7 and the manuscript's frames, not a supplier code interface.

The dependency check output is:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
```

The section check output is:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:137: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:203: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:327: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:565: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:585: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:608: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:632: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 19 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The first four lines correspond to R01's verified absent sections. The other fifteen resolve to the earlier Part I board design. There is no UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

### Headlines and downstream use

The README's four headline groups are: common complements (§1.1); free corners and arbitrary staircase dimensions (§§2.3–2.4); goodness from layering and stability under extensions, finite products and iteration (§§4.1–4.4); and extraction with approximation consequences (§§6.4–6.5). The Formal statements paragraph plans signatures for §§1.1, 2.4, 4.1–4.4 and 6.4–6.5. This design has no `Suggested.lean` or metadata file. Actual headline coverage, the free-corner signature, permitted definitions, imports, binder retention, name agreement, core metadata and padding therefore remain package-stage checks. A nonexistent file is not evidence that a package signature elaborates or is absent from a finished acceptance test.

Elaboration: **not available (this lane does not elaborate)**. No Lean command, `#check @name` probe or one-tactic probe was run. There are no sorried theorems here on which to perform that probe, and no claim that `sorry` was the only warning. The README's cited library names were opened at the pins; proposed plan names are not represented as an implemented local API.

Downstream use: goodness and its stability, 7 clauses: setup and budgets → §3.1; laws, size and simultaneous interpolation → §3.2; free corners → §§2.1–2.3 and the supplier deliveries missing in R01; layering implies goodness → §4.1; extensions with middle laws → §§3.3 and 4.2; finite products with summed rank → §4.3; positive iteration with multiplied rank → §§3.3 and 4.4.

Downstream use: existence of a five-clause extractor, 9 clauses: field/setup with #k≥2d → §§1.1, 3.1 and 5.3; good-rank inputs → §3.2; tuple/nearness/approximation language → RankTestsAndBlockApproximation §§1.1–1.3; map on all codes → §6.4's chosen-frame/zero definition; dimension rP² → §§5.2–5.4; framing → §§3.4 and 5.4; agreement comparison → §5.6; products of good codes → §§4.3, 5.7 and 6.1; every repertoire and real error through positive iteration → §§6.2–6.4. The corner route still needs R01's deliveries; no further clause gap was found.

Downstream use: consequences for an arbitrary extractor, 6 clauses: supplied extractor over any field → §3.5; good inputs and site-injective morphisms → §§3.2–3.4; nearness → §6.5(a); common-error approximation of finite products → §6.5(b) and RankTestsAndBlockApproximation §1.3; forward copies including the empty index → §6.5(c); reverse copies with finite nonempty index and exactly one added 1/N → §6.5(c) and RankTestsAndBlockApproximation §§1.2–1.3.

These are clause-by-clause mathematical interface checks, not elaboration claims. No detailed sheaf/jet consumer statement was invented where only a planned consumer name exists.

### Independence, research and scope

The wording comparison covered the fifteen seeded passages, five further passages named above and six numbered manuscript comparisons: 26 passages across two source keys. No copied prose, translated passage, source figure, table, exercise collection or numerical dataset was found. Shared formulas, standard terms and declaration names are mathematically forced material. There is no companion Lean file on which to assess identical-name/binder reuse.

OAI26lib supplies all 28 numbered-target Locator paragraphs. Its module partition does not map one-to-one onto these six layers. Codes.lean provides definitions distributed across several layers; Proof.lean provides goodness and the final descent/extractor results in different layers. The mathematical needs force §3.2 after §2.3, §4.2 after §3.3, §5.7 after §§4.2–4.3, and §6.4 after §§5.6–5.7 and §6.3. OAI26TCD's contents, source lines 324–342, put §11 between geometric constructions and interpolation; that chapter sequence is not reproduced here.

The field is algebra and linear algebra, starting at native vector spaces, module length and polynomial quotients. The source text identifies OpenAI's formal development and its 2026 preprint; neither supplies a verified refereed venue. Maintainers' decision 1 covers the code/frame/extraction theory that the formal development carries and its use in the Tate-conjecture work. The finite-field existence headline is expressly outside that development: README lines 535 and 725 identify the extension, and `Good.frame`/`extractor` have an infinite-field hypothesis. No inspected refereed source establishes scope qualification for that extra headline. The supplied identity information does not establish a match between the other operator and the source author.

Source independence: 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs; its module organisation and OAI26TCD's contents were compared with the dependency-driven layers and found independent.

Research link: OpenAI's 2026 formal code/frame/extraction theory accompanies its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, without identifying their different interfaces.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; decision 1 covers their carried theory. The finite-field frame/extractor headline is explicitly absent from that development, and no refereed source for it was established in the inspected materials. Its mathematical route checks; the additional headline's scope qualification remains for the maintainers.

## Not verifiable

- Lean elaboration, retained-binder probes, import validation, completed headline coverage and one-tactic probes: not available in this lane; the design has no `Suggested.lean`.
- The external formal library was read as text, not built against its own toolchain. Located signatures and mathematical routes were checked, not external compilation.
- Detailed interfaces for the planned TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII consumers were not available in the main/open/board inventory. They are correctly described as planned names.
- No inspected refereed source carries the added finite-field extractor headline. This is a human scope question, not a mathematical finding or a request to narrow the theorem.
- A match between the other operator's identity and a source author could not be established from the supplied information.

Automatic checks set aside as false positives: the fifteen section-check lines saying “no roadmap has that name” for RankTestsAndBlockApproximation, at README lines 327, 346, 565, 585, 608, 632, 666, 692, 727 and 749. Its earlier board design supplies §§1.1–1.3 at lines 36, 56 and 78. The four unresolved addition citations at lines 137, 177 and 203 are not set aside.

## Source issues

- none

## For the human reviewers

- README §6.4's finite-field extractor headline extends OAI26lib's infinite-field theorem. Decision 1 covers the formal source's carried theory; no inspected refereed source establishes scope qualification for this additional headline.
- The repair disputes design-stage permission to deliver supplier additions. README lines 137, 177 and 203 still cite absent sections. The no-gap review requirement keeps R01 open; please settle the staging conflict before another identical repair round.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "4bae171ee2b4ea64ec35080b7d5d88b891b96622", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~10", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-31"} -->
