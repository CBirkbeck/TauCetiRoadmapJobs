<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7909646755 -->
Review (codex) of 0c507aa

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; decision 1 covers their carried theory. The additional finite-field frame/extractor headline is explicitly absent from that development, and no refereed source for it was established in the inspected materials. Its mathematical route checks, but that extra headline's scope qualification remains for the maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs; its module organisation and OAI26TCD's contents were compared with the dependency-driven layers and found independent.

**Research link:** OpenAI's 2026 formal code/frame/extraction theory accompanies its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, without identifying their different interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two supplier additions remain undelivered prerequisites.

   Re-raised: F01

   An implementer cannot obtain the algebra used in §§2.1, 2.3 and 2.4 from the sections those units cite. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the ownership paragraph, line 783, still says this roadmap “adds each of them there as a new section at the end of a layer”; the needs at lines 137, 177 and 203 name ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11. On main, `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` ends Layer 2 with §2.4 at line 285, before Examples at line 309; `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` ends Layer 7 with §7.10 at line 1566, before Examples at line 1589. The package has neither `additions.json` nor the two addition units. Its `design/plan.json` retains four `gap:` prerequisites at lines 118, 213–214 and 276, and two gap records starting at line 1353. The supplier contracts at README lines 844–870 give the intended mathematics but do not deliver sections to its owners. The open revision of DeformationAndDerivedPatchingAlgebra, PR #3027, likewise ends this layer with §7.10 (`TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`, line 1539 at that head).

   The repair response disputes which stage may write the artifacts, not these facts. That does not resolve the binding requirement for this review: the no-gap rule explicitly applies to designs and requires the additions to be delivered. Keep the statements and ownership, and supply `packages/RankTestsAndBlockApproximationPartII/additions/length-test-for-freeness.md`, `additions/monomial-ideals-of-truncated-polynomial-rings.md`, their records in `additions.json`, and the latter's theorem signature required by its supplier's practice. Replace the gap prerequisites with the delivered references. The proposed ids are still free. No mathematical weakening is needed: over ℤ/9 the length comparisons are 1 < 2, 3 < 4 and 4 = 4; in K[x,t]/(x³,t²), the ideal (x²,t) has reflected annihilator span{xt,x²t}, and the common kernel of those two multiplications is exactly (x²,t). The recurring staging conflict should be settled by a maintainer before another identical repair request.

**Summary.** Possibly out of scope: the finite-field extraction extension is absent from the cited formal development, and no refereed source for that extension was established. The design needs changes because its two supplier additions remain undelivered; the other two previous findings are repaired. This review has one P2 finding, no small corrections and no format notes; the scope question does not determine the verdict.

## Verified sound

### Previous findings and extent

The previous review had three P2 findings and no corrections or format notes. I checked them individually against the present text:

| previous finding | status | passage checked |
|---|---|---|
| F01, supplier delivery | not repaired | README line 783 still says “adds each of them there as a new section at the end of a layer”; the two supplier ids and four plan gap prerequisites remain as described in R01. |
| F02, unavailable jet consumer described as an existing owner | repaired | README line 792 now says “No roadmap of the repository states them. They are planned under the name TwistedBundlesAndHermitianPencils”; line 767 calls it a planned name and states the missing sheaf-to-code construction and jet-compression application. Line 768 similarly qualifies RankGapsOnThickCrossesPartII. The two plan consumer entries agree. |
| F03, product headline without good factors | repaired | README line 12 now says “E of a finite product of good codes is (1/N)-near the product of the values of E”. Sections 3.5, 6.4 and 6.5 retain the matching hypotheses. |

I read all 28 numbered sections, their needs, the proposed algebra units, the plan, and both manifest entries. The changed overview and consumer/ownership passages were reviewed anew. I searched their patterns elsewhere: the product assertions at lines 341, 722 and 739–740 retain good factors; neither planned jet consumer occurs as a prerequisite. Part I is a real board design, unlike those planned names. The older corrections at lines 587, 614 and 755 still label the nondiscriminating examples as boundary cases.

For unchanged material, the previous adversarial table contains computed values for every numbered section. Those rows remain supporting evidence; the 15 current sampled targets, headline routes and both proposed supplier statements were independently reopened and tested below. No earlier assertion merely summarised as sound was used instead of a computation or source check. There were no maintainer notes to adjudicate.

The design extends Part I rather than replacing it. It keeps general fields, arbitrary staircases through their antitone hulls, all natural tail parameters, and positive iteration with explicit middle-corner laws. No computational algorithm, good-prime restriction, copied source passage, sorry'd data, `set_option`, machine path, or second copy of this roadmap on main was found. All six layers have numbered sections and dependency descriptions. No design file or source entry was changed by the review.

### Source verification

Both source keys were readable. The nine additional formal modules were retrieved through the sources service from OpenAI's own repository at the manifest's commit, using the existing OAI26lib key; its recorded entry was preserved. No missing reference remains. The author marks no locator unverified. These formal files have declaration locators, not theorem numbers or printed pages.

| sampled target | source opened at commit 25d68c0 | hypotheses and support |
|---|---|---|
| 1.1 Common complements | OAI26lib, Extraction/Frame.lean, `simultaneous`, lines 33–62 | Source: infinite field, finite-dimensional source, nonempty finite family. The README explicitly distinguishes its arbitrary-source, strict-cardinality extension, whose induction uses pinned subspace avoidance. |
| 2.2 Generation | Extraction/Corner.lean, `Laws.generate`, lines 60–78 | Commuting nilpotent actions and surjectivity on the head; no extra finiteness hypothesis is introduced. Descending monomial induction supplies the result. |
| 2.3 Free corners and opposite test | Extraction/Corner.lean, `Full`, `Full.head`, `Laws.zero_coeff`, lines 80–128 | Positive mB, size and laws; synthesis bijectivity for the coefficient test. The argument works for every section of the head quotient, as the roadmap claims. |
| 2.4 Staircases and tails | Extraction/Corner.lean, `Full.info`, `Full.stair`, `Full.tail`, lines 130–219 | Source staircase is antitone and bounded by B; source tail has n≤m,B. The README labels its general forms and derives them from monomial ideals, rather than attributing them to these restricted signatures. |
| 2.5 Coarse corners | Extraction/Corner.lean, `Laws.coarse_bij`, lines 237–249 | Both spaces finite-dimensional, coarse laws, surjective small-square map and the exact dimension equality. No hidden positivity of P is required. |
| 3.4 Framing and agreement | Codes.lean, `Frames`, `Agrees`, lines 179–195; `Hom.agrees`, lines 251–255 | Two families of bijections, the coefficient expansion and low-letter vanishing; agreement has one-sided loss and equality of all monomial relation kernels. Site injectivity suffices. |
| 4.3 Direct sums and products | Extraction/Sum.lean, `Direct`, `laws`, `good`, lines 26–81; `single`, `direct_pi`, lines 150 onward | Finite sums, exact componentwise evaluations, summed ranks; the empty product is included. |
| 5.4 Tuple of a frame | Extraction/Frame.lean, `root` through `frames`, lines 81–149 | The tuple carrier is the memory; synthesis is inverted only after bijectivity; coarse opposite monomials force the low coefficients to vanish. |
| 5.5 Comparison and functoriality | Extraction/Frame.lean, `compare`, `Hom.Preserves`, `Hom.Preserves.op`, lines 151–183 | The comparison map p need not be linear. The hypotheses cover H at v and V at every operator image. Functoriality requires preservation of both frame subspaces. |
| 5.7 Frames of extensions and sums | Extraction/Extension.lean, `ExactRows.sq`, `frame`, `Ext.frame`, lines 145–203; Extraction/Sum.lean, `Direct.frame`, lines 83–109 | Given end frames, exactness and middle laws, the lifted frame exists over every field. The source also proves preservation of the supplied end frames and exactness of memory maps. |
| 6.1 Product isomorphisms | Extraction/Proof.lean, `Iso.times`, `Near.pre`, `trivial_iso`, `prod_comm`, `assoc`, `copies_sum`, `SES.times`, lines 31–82 | Coordinatewise tuple operators; spectator in the middle and right terms, not the left. Copies use disjoint union. |
| 6.2 Descent of tuples | Extraction/Proof.lean, `Desc`, `Desc.app`, `swap`, `Desc.ses`, lines 84–104 | A finite nonempty witness is chosen before the repertoire, real error and spectator. Short-exact descent combines witnesses by disjoint union without an error increment. |
| 6.3 Descent of frames | Extraction/Proof.lean, `Iter.desc`, lines 140–150 | A supplied frame, positive iteration, and middle laws; no infinite-field assumption here. |
| 6.4 Extraction | Extraction/Proof.lean, `extract`, `Good.extract_spec`, `extractor`, lines 153–187 | Infinite-field hypothesis starts at line 157. The finite-field extension is explicitly identified and follows through §§1.1 and 5.3; its separate scope question is recorded below. |
| 6.5 Arbitrary-extractor consequences | Codes.lean, `Extractor.hom`, `app_pi`, `app_copies`, `app_of_copies`, lines 257–277 | Supplied extractor over any field, good inputs, finite products, nonempty reverse-copy index, arbitrary real error; exactly one added 1/N. |

Additional reopened passages include the five-clause extractor definition (Codes.lean lines 200–210), equal-kernel transport (Extraction/Near.lean lines 36–50), strip dimensions and the combined error map (Extraction/Strips.lean lines 63–90 and Extraction/Near.lean lines 132–230), and goodness by layers (Extraction/Proof.lean lines 113–133). The field-size bound is used only for existence of frames, not for transporting or gluing supplied frames.

The manuscript comparison was checked at OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, printed p. 54; Definitions 11.4–11.5 and Lemma 11.6, printed p. 55. The visible page numbers occur at extraction lines 2638, 2691 and 2742. The manuscript's branch-section diagrams, transition coefficients, orbit-closure reduction and jet comparison differ from the formal extractor interface as the README says; they are not claimed as identical source theorems.

### Adversarial computations

For the nonzero code examples, use d=2, c=0, h=1, L=14, N=2, b=116, P=m=13456, B=188384, s=94192 and D=P²=181063936. At four distinct scalars α_σ over ℚ or 𝔽₄, put

`S_G = ⊕_(j<m) k[z]_(<2(s−j))`, with evaluation `Σ_j x^j f_j(α_σ+t)` into each A_(m,B).

For each x coefficient, the prescribed residues at the four distinct points have total degree at most 2(s−j); the coprime polynomial ideals give simultaneous interpolation. The monomial staircase description shows that these are precisely the required quotient coordinates. Thus G is good of rank one, with dim S_G=2353844624 and corner dimension 2534895104. These numbers are finite-sum evaluations, not a purported computation with matrices of those sizes. Since c=0 and h=1, each strip blank has dimension Pb=1560896, and the strip space has dimension bPb=D. Its weight-zero queries are therefore bijective on the full strip space.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 1.1, common complement | Over 𝔽₃, projections (x,y)↦x and (x,y)↦y; U=span(1,1) | Each restriction sends a(1,1) to a: image dimension 1=target dimension, kernel dimension 0. Family size 2<3. | Both restrictions bijective. | none |
| 1.1, failed and boundary models | Three kernels x=0, y=0, x+y=0 over 𝔽₂; n=0 or empty family | Their union has 4=4 vectors. Each of the 3 possible lines equals one kernel, giving restricted rank 0 rather than 1 there. At n=0, U=0 gives 0→0. | Cardinal condition has content; degenerate cases consistent. | none |
| 1.2, equal kernels | α(z)=(z,0), β(z)=(0,z) into k² | Both kernels 0; coordinate swap gives uα(z)=(0,z)=β(z). Replacing α's target by k gives target dimensions 1≠2. | Equality of target dimensions is needed. | none |
| 2.2, generation | A_(2,3), lifts f(1)=1 and f(1)=x | Head-map ranks 1 and 0; synthesis ranks 6 and 3. For m=0, laws give J=0 and synthesis rank 0. | Surjectivity on the head is essential. | none |
| 2.3, free corner and reflection | A_(2,3), coefficient at xt²; zero actions on k⁶ | Regular head dimension 1, total dimension 6=1·2·3. For z supported at xt²: opposite monomial 1 gives xt²≠0; the unreflected xt² gives 0 despite coefficient 1. Zero actions give head dimension 6>1. | Correct reflection and size distinguish the free model. | none |
| 2.4, arbitrary κ | (m,B,κ)=(3,4,(3,1,5)), (2,3,(8,7)), (2,2,(0,1)), (2,2,(1,0)) | Hulls (3,1,1), (3,3), (0,0), (1,0); counted quotient dimensions 5,6,0,1 equal hull sums 5,6,0,1. Raw sums 9,15,1,1 fail in the first three. | Hull and truncation are necessary. | none |
| 2.4, arbitrary n and membership | A_(3,4), n=0,…,5; A_(2,2), κ=(1,0) | Tail quotient dimensions 0,1,4,9,12,12 equal min(n,3)min(n,4). Multiplication by xt kills f iff its constant coefficient is 0, giving staircase dimension 3 and quotient dimension 1. | Both directions and out-of-window n agree. | none |
| 2.5, coarse synthesis | A_(4,4), P=2, a=b=2, V=span{1,x,t,xt} | Exponents (2i+i′,2j+j′) enumerate 16 distinct box monomials; 16=ab·dim V=4·4. At P=0, id_J=0 and ab·dim V=0. | Coarse indexing and degeneracy agree. | none |
| 3.1–3.2, setup and goodness | G; same corners with S=0 | b=2·29·2=116; memory D=181063936. One cutoff 1 at Y₀ has quotient dimension m=13456; evaluation ranks 13456 from G and 0 from S=0. | Size alone is insufficient. | none |
| 3.4, framing and agreement | G and its frame; self-agreement; S′=0 | Frame dimension D=181063936, excluding zero. Self-agreement loses 0≤1; empty common sections lose 2353844624>1. At h=1 the two letters (i,0,0) have operator 0. | Neither rank-one framing nor agreement is vacuous. | none |
| 3.5 and repaired overview product | G×0, G×G, and empty product | Extracted dimensions D+0=D, D+D=362127872, and 0=0. Direct-sum frames give exactly these dimensions and isomorphic product tuples. | Repaired good-factor clause agrees with §§4.3 and 5.7. | repaired F03 |
| Old unrestricted product as a negative control | H has zero corners and S_H=k; G×H | dim S_H=1>0; dim S_(G×H)=2353844625>2353844624. Chosen-frame/zero extraction gives dim E(G×H)=0, versus dim(E(G)×E(H))=D. | Different dimensions forbid nearness; good factors cannot be omitted. | already repaired |
| 4.1, layering correction | Two-step nilpotent model k[x]/x² | (1+x)−x=1, residual 0; addition gives residual 2x over ℚ. Endpoint x²=0. | Sign and induction endpoint agree. | none |
| 4.2, exactness and middle laws | Split G→G²→G; regular A_(m,B)→A_(2m,B)→A_(m,B) | Split section dimensions S,2S,S and corner dimensions J,2J,J. In the thickened middle corner, rank(x^m)=mB>0 despite end actions x^m=0. | Rank addition works; exactness cannot replace middle laws. | none |
| 4.3–4.4, products and iteration | 0,1,2,3 copies of G | Good product ranks 0,1,2,3; memory dimensions 0,181063936,362127872,543191808. Iteration rules produce indices 1,2,3, never 0. | Empty products and positive iteration are distinct and consistent. | none |
| 5.1, strip budget | d=2,c=0,h=1,L=14,N=1,b=58; H,a=0,j=0 and V,a=1,j=0 | H cutoffs (40310,6728,0,0); V cutoffs (58,58,58,46864). Both sums 47038, plus taper 58 equals 47096=d·s. | Payer signs and weights match. | none |
| 5.1–5.2, nonzero c and taper transition | d=2,c=1,h=2,L=16,N=2,b=780,P=608400 | Taper at P−1,P,P+1,P+b−1,P+b: 780,780,779,1,0. Sum 474856590≤475160400=Pb+P. | Both truncated subtractions and the falling part work. | none |
| 5.2–5.3, strips and frames | G over 𝔽₄ | Each strip blank dimension 1560896; b blanks give 181063936=D. Weight-zero query counts 2,3<4, target dimensions D. | Full strip spaces are frames in this model; finite-field bound is sufficient. | none |
| 5.4, tuple of a frame | G | Coarse synthesis source dimension hLD=14·181063936=2534895104=dim J. Alphabet size 28, with 2 low-letter zeros. | Actual memory carrier and coefficient normalization agree. | none |
| 5.5, comparison and functoriality | Product frame F²; code automorphism (v,w)↦(v+w,w) on all components | For each operator T, p(Tv,Tw)=(Tv+Tw,Tw)=diag(T,T)(v+w,w). The coefficient expansions on both sides are Φ applied to that same family. | A nonidentity frame-preserving map intertwines; injectivity of Φ gives the general coefficient comparison. | none |
| 5.6, combined error bound | G; the nonzero-c setup above | Bill bounds 90531968 and 185075280000; multiplying by N=2 gives 181063936 and 370150560000, respectively P². For G self-agreement, T=S and U=St make both error spaces 0. | One combined map gives the claimed relative error; self-comparison has zero defect. | none |
| 5.7, extension and sum frames | Split G→G²→G with product frames | Memory dimensions D,2D,D; middle kernel and first image both have dimension D. Query ranks D,2D,D, so 2D=D+D. | Supplied-frame exactness and product isomorphism agree. | none |
| 6.1, products and spectator | Scalar tuple operators 1,2 on k; k→k²→k with spectator k³ | Swap after the operator on (3,4) gives (8,3), as does the swapped operator after swap. Spectator dimensions are 1,5,4 with kernel/image dimensions 1,1. For dim t=2 and sizes 1,2, copy dimensions 6=2+4. | Map directions and spectator placement agree. | none |
| 6.2, descent | Singleton witnesses for both ends; zero-only repertoire | Combined witness size 1+1=2, independent of C,e,x; error remains e+0. An empty witness would imply approximation of dimension 1 from a relation generating only dimension 0. | Existential order and nonemptiness are essential. | none |
| 6.3, iterated frame descent | Split iterations of 1,2,3 copies of G | Witness sizes 1,2,3; extracted memory dimensions D,2D,3D; splitting and reordering add 0 at each step. | No repeated error charge or extra field assumption. | none |
| 6.4, extraction | G and G² over 𝔽₄; n=1,2,3 | Query counts 2,3<4; outputs D,2D. Comparison adds 1/N=1/2 once at the root for each n, followed by zero-cost descent. | All five clauses have a compatible route. | none |
| 6.5, any extractor | e=1/4,N=2; I empty or nonempty | Product and reverse nonempty-copy conclusions have error 1/4+1/2=3/4. Empty-copy output has dimension 0 while E(G) has dimension D>0. | Exactly one error increment; empty reverse-copy case is correctly excluded. | none |
| Proposed §7.11 | A=ℤ/9; M=ℤ/3, A⊕ℤ/3, A² | Lengths 1,3,4 versus n·length A=2,4,4; presentation-kernel lengths 1,1,0. Over ℤ, ∞=2∞ with nonzero torsion. For 𝔽₄/𝔽₂, length 1≠dimension 2. | Equality criterion and necessary hypotheses check. | deliver unit, R01 |
| Proposed §2.5 | A_(3,2), ideal (x²,t), and its free-rank-two form | Outside exponents (0,0),(1,0); reflected annihilator span{x²t,xt}, dimension 2. Tests kill f iff f₀₀=f₁₀=0, giving ideal dimension 4=6−2. Rank-two quotient dimension 4=2·2. | Annihilator and common-kernel directions both check. | deliver unit, R01 |
| Proposed §2.5 boundaries | Zero/unit ideal, no variables, exponent 0, nonmonomial (x−t) in A_(2,2) | Ann(0)=A, Ann(A)=0; empty box dimension 1; exponent 0 gives the zero ring. Ann(x−t)=span{x+t,xt}, dimension 2, but its nonzero box monomials span only dimension 1, also in characteristic 2. | Positive exponents and monomial generation have content. | none |
| Repaired consumer field | k=𝔽̄_p, any finite d | For some n, p^n≥2d, and 𝔽_(p^n)⊆k; at d=2 the required bound is 4. | The planned application satisfies the extraction field hypothesis. | repaired F02 |

The monomial tests were also enumerated on every upward-closed subset of boxes (), (1), (2,3), (3,2), (1,4), and (2,2,2): respectively 2,2,10,10,5,20 ideals, 49 in total. In each case the annihilator's monomial support equalled the reflected complement and the intersection of the indicated kernels equalled the ideal. This finite check corroborates the coefficient proof; it does not replace that proof or claim coverage of all fields by enumeration.

### Pinned declarations and ownership

The pins read from the manifest are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations and surrounding hypotheses were opened. Paths are relative to the named library.

| file and line | declaration | verified use |
|---|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean:33,90 | `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `exists_forall_notMem_of_forall_ne_top` | Strict cardinal avoidance over any field; no finite-dimensional ambient assumption; infinite-field specialization. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89 | `Submodule.exists_linearEquiv_restrict_eq` | Extension from a finite-dimensional subspace. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38; Dimension/Free.lean:260 | `LinearMap.quotKerEquivRange`, `LinearEquiv.ofFinrankEq` | Quotient-range comparison and equal-finite-rank isomorphism. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173,204 | `LinearMap.finrank_range_add_finrank_ker`, `injective_iff_surjective_of_finrank_eq_finrank` | Rank–nullity and bijectivity at equal finite dimensions. |
| Mathlib/Algebra/Module/Projective.lean:106; LinearAlgebra/Basis/VectorSpace.lean:240 | `LinearMap.exists_rightInverse_of_surjective`, `exists_leftInverse_of_injective` | Linear splittings; projectivity is available for vector spaces. |
| Mathlib/Algebra/MvPolynomial/Eval.lean:576; Algebra/Algebra/Subalgebra/Lattice.lean:760; Algebra/Module/RingHom.lean:57 | `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin`, `Module.compHom` | Evaluate into the commutative subalgebra generated by x,t, then restrict scalars. No commutativity of the entire endomorphism ring is assumed. |
| Mathlib/LinearAlgebra/Prod.lean:655,683,841; LinearAlgebra/Pi.lean:505 | `LinearEquiv.prodComm`, `prodAssoc`, `prodUnique`, `sumArrowLequivProdArrow` | Coordinatewise product isomorphisms. |
| Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | `Module.finrank` | Cardinal rank converted to a natural; does not itself assert finite dimension. The standing convention supplies finiteness where dimensions are used. |
| Mathlib/RingTheory/Length.lean:47,168,245,271,292 | `Module.length_eq_zero_iff`, `length_eq_add_of_exact`, `length_pi`, `length_of_free_of_finite`, `length_eq_finrank` | Additivity, zero-kernel criterion, finite-free formula and field comparison; finite length makes cancellation valid. |
| Mathlib/RingTheory/LocalRing/Module.lean:68; LocalRing/Length.lean:55 | `IsLocalRing.map_mkQ_eq_top`, `IsLocalRing.length_restrictScalars` | Nakayama lifting and the residue-degree factor. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean:44; Basic.lean:201 | `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials` | Membership by support and monomial basis. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39 | `Submodule.exists_isCompl_isCompl_of_finrank_eq` | Two equal-dimensional subspaces over a division ring, not an arbitrary finite family. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183 | `MonomialOrder.IsGroebnerBasis.basisQuotient` | Standard-monomial quotient basis under the Gröbner and leading-coefficient assumptions; no reflected-annihilator conclusion. |
| TauCeti/RingTheory/Length/Free.lean:23,41 | `Module.length_eq_rank_mul_length_of_free`, `Module.toNat_length_eq_finrank_mul_of_free` | Restriction-of-scalars formulas assuming freeness, not the specified-generator numerical converse. |

Object searches covered main, the indexed open heads, the board packages, and the pinned libraries. Searches distinguished common subspace complements from subgroup complements, equal-kernel linear transport from group-quotient and volume comparisons, and monomial annihilators from standard-monomial bases. No duplicate owner of the full family-complement, transport, or code/frame/extractor results was located. The general length and monomial-ideal results retain the main-roadmap owners in R01.

Part I's actual board text is `packages/RankTestsAndBlockApproximation/design/README.md`: §1.1 at line 36 supplies tuples, maps, exact sequences and products; §1.2 at line 56 supplies nearness, including symmetry and non-invariant comparison subspaces; §1.3 at line 78 supplies the five approximation rules. Its product-isomorphism compatibility is present, but it does not state the additional spectator and disjoint-copy identities of Part II §6.1. The source of those identities is identified and no same-name Lean declaration is added here.

I read the scope and relevant objects of MultivariateSignDetermination on main, together with the existing prose and layer boundaries of ZeroDimensionalIdeals and DeformationAndDerivedPatchingAlgebra. MultivariateSignDetermination §1.2 (`TauCetiRoadmap/MultivariateSignDetermination/README.md`, line 61) uses finite standard-monomial boxes and its ownership paragraph at line 273 assigns it sign determination, not reflected annihilators. LieGroupoidsPoisson §G0.4 (line 352) uses two real subspaces; JetSchemesAndArcSpaces §0.1 (line 100) treats one-variable truncations over general rings. BabaiInvariantGroups PR #7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md`, §4.1 at line 260, treats complements of finite-group subgroups through coset actions. None owns the new finite-family vector-space theorem. No conflicting second adder of either supplier id, dropped cited id, conflicting revision of this roadmap, or second copy on main was found.

Overlap check: read MultivariateSignDetermination, the only roadmap in the three closest-roadmap lists; both open lists were empty. The shared standard-monomial quotient basis belongs to pinned Tau Ceti/GroebnerGeometry, sign determination to MultivariateSignDetermination, reflected monomial annihilators to the proposed ZeroDimensionalIdeals §2.5, and code/frame extraction to this roadmap.

### Supplier citations and dependency checks

Every cross-roadmap needs citation was resolved again. Ranges group only citations whose individual sections were all opened; the repeated Dependencies and contract citations have the same meaning.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Truncated algebra basis and locality; R01. |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | no delivered unit | intended text does | Length equality and local algebra form; R01. |
| 2.3 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Truncated-ring dimension; R01. |
| 2.4 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Quotient dimensions and reflected tests on free modules; R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Tuple carrier and maps. |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | Tuples, nearness and all five approximation rules. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Tuple on the fixed alphabet. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Intertwining maps. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | board line 56 | yes | Ambient isomorphism and common subspace, without invariance. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Exact sequences and product tuples. |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | board lines 36,56 | yes | Coordinatewise operators, isomorphism/nearness composition. |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | board lines 36,78 | yes | Spectators, splitting, isomorphism transport and nonempty-copy descent. |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | One comparison followed by the near rule. |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | Symmetry, product approximation and nonempty-copy rule. |
| Conventions and contracts | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | Same alphabet, arbitrary real error and the zero tuple at every error. |
| Placement of the length addition | DeformationAndDerivedPatchingAlgebra §7.5 | main line 1442 | yes, as context only | Local freeness is its subject; it does not state this finite-length numerical converse. |

The proposed units' routes derive from the pinned declarations listed above. Their failure is delivery, not a false algebraic statement. All internal needs and dependency paragraphs were read: no section cycle, upward supplier, forbidden supplier, or additional unnamed theorem needed by these routes was found. Supplier references use full roadmap names and section signs.

The dependency check output was:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 226 edges, 0 problem(s)
```

The section check output was:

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
sections: 19 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The four unresolved addition citations are R01. The other fifteen lines refer to the real earlier board design of Part I, whose sections are resolved in the table. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line appears.

### Headlines, signatures and downstream use

The overview has four headline groups: free corners and arbitrary staircase dimensions (§§2.3–2.4); goodness from layering and stability under extensions, finite products and iteration (§§4.1–4.4); extraction and its approximation consequences (§§6.4–6.5); and finite-family common complements (§1.1). The design's Formal statements paragraph plans signatures for §§1.1, 2.4, 4.1–4.4 and 6.4–6.5. There is no `Suggested.lean` in this design deliverable. Headline coverage, retained hypotheses, imports, and the one-tactic probe of every sorried theorem cannot be assessed on a nonexistent package file. No padding or missing-signature finding is manufactured at the design stage. The free-corner assertion and the limit on definitions needed to express the extraction headline must be checked when that file exists.

Elaboration: **not available (this lane does not elaborate)**. No Lean command, binder-retention probe or external-source build was run. There is consequently no claim of a passing build or of `sorry` being the only warning. The README's cited backticked library declarations were opened at the pins; its planned names are not treated as an implemented local API. There is no metadata file in this design on which to assess a core key.

I selected the following downstream statements from the overview, §3.5 and the named uses. Their clauses are supplied as follows; the supplier-delivery defect remains R01, rather than a condition on an acceptance.

Downstream use: goodness and its stability, 7 clauses: setup and budgets → §3.1; laws, size and simultaneous interpolation → §3.2; free corners → §§2.1–2.3 and the missing supplier deliveries in R01; layer-to-good implication → §4.1; extension with middle laws → §§3.3 and 4.2; finite product with summed rank → §4.3; positive iteration with multiplied rank → §§3.3 and 4.4.

Downstream use: existence of a five-clause extractor, 9 clauses: field and setup with #k≥2d → §§1.1, 3.1 and 5.3; good-rank input → §3.2; tuple/nearness/approximation language → RankTestsAndBlockApproximation §§1.1–1.3; map on all codes → §6.4's chosen-frame/zero definition; dimension rP² → §§5.2–5.4; framing → §§3.4 and 5.4; agreement comparison → §5.6; product of good codes → §§4.3, 5.7 and 6.1; descent for every repertoire and real error through positive iteration → §§6.2–6.4. The corner route still needs the two deliveries in R01; no further clause gap was found.

Downstream use: consequences for an arbitrary extractor, 6 clauses: supplied extractor over any field → §3.5; good inputs and site-injective map → §§3.2–3.4; near conclusion → §6.5(a); finite-product approximation at common error e → §6.5(b) and RankTestsAndBlockApproximation §1.3; forward copies including empty index → §6.5(c); reverse copies with finite nonempty index and exactly one added 1/N → §6.5(c) and RankTestsAndBlockApproximation §§1.2–1.3.

These are mathematical interface checks against the README and available suppliers, not elaboration results. The planned sheaf and jet applications are now correctly distinguished from available supplier interfaces. DivisorClassesOnSurfacesOverFiniteFields has a board target document naming the manuscript's frames and joint input, but no available design with a detailed frame interface; it is not consumed here.

### Source independence and scope

I compared the 15 sampled passages, five further passages (§§1.2, 3.2, 3.5, 4.1 and 5.6), and six manuscript-comparison entries with the located source text: 26 passages across two source keys. No copied prose, translated passage, source table, figure, exercise list or numerical dataset was found. Standard terminology, formulas and declaration names were distinguished from copied expression. There is no Lean signature file here on which to assess identical-name/binder reuse from the external formalization.

OAI26lib supplies all 28 numbered-target Locator paragraphs. Its module partition does not map one-to-one onto the six roadmap layers: the roadmap separates general linear algebra, corner algebra and code interfaces; puts goodness stability before frames; and finishes with descent. The necessary order is explicit in the needs: §3.2 uses §2.3, §4.2 uses §3.3, §5.7 uses §§4.2–4.3, and §6.4 uses §§5.6–5.7 and §6.3. OAI26TCD's contents, extraction lines 324–342, put §11 within a much larger geometric construction; that contents sequence is not reproduced here. The comparison table is an independently organised comparison of different interfaces.

The subject is algebra and linear algebra, starting directly from finite-dimensional vector spaces, module length and polynomial quotients at the pins. The inspected sources are OpenAI's own 2026 formal repository and unrefereed preprint, with no refereed venue asserted for either. The formal code/frame/extraction theory and its role in the Tate-conjecture manuscript are covered by maintainers' decision 1. However, the finite-field existence headline is expressly absent from that formal development: README lines 535 and 725 identify the extension, while OAI26lib `Good.frame` and `extractor` assume an infinite field. No inspected refereed source carries this added headline. Its mathematical route checks, but the decision explicitly covers what those developments carry; this remaining scope question is for the maintainers. The available information does not identify the other operator well enough to establish a personal-authorship match.

Source independence: 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs; its module organisation and OAI26TCD's contents were compared with the dependency-driven layers and found independent.

Research link: OpenAI's 2026 formal code/frame/extraction theory accompanies its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, without identifying their different interfaces.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; decision 1 covers their carried theory. The additional finite-field frame/extractor headline is explicitly absent from that development, and no refereed source for it was established in the inspected materials. Its mathematical route checks, but that extra headline's scope qualification remains for the maintainers.

## Not verifiable

- Lean elaboration, `#check @name`, import validation, completed headline coverage and one-tactic probes: not available in this lane; the design has no `Suggested.lean`.
- The external formal library was read as text, not built against its own toolchain. This report verifies its located signatures and the mathematical routes, not an external compilation.
- The detailed interfaces of the planned TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII consumers do not exist in the available main/open/board inventory. The repaired wording no longer claims otherwise.
- No refereed source carrying the added finite-field extractor headline was established from the inspected materials. This is a human scope question, not a mathematical finding or a request to weaken the statement.
- A match between the other operator's identity and a source author could not be assessed from the supplied identity information. Both works identify OpenAI as author.

Automatic checks set aside as false positives: the fifteen section-check lines saying that no roadmap named RankTestsAndBlockApproximation exists, at README lines 327, 346, 565, 585, 608, 632, 666, 692, 727 and 749. Its board design supplies §§1.1–1.3 at lines 36, 56 and 78 and is earlier in the merge order. The four unresolved citations at lines 137, 177 and 203 are not set aside.

## Source issues

- none

## For the human reviewers

- README §6.4's finite-field extractor headline extends OAI26lib's infinite-field theorem. Decision 1 covers the formal source's carried theory; no inspected refereed source establishes scope qualification for this additional headline.
- The repair response disputes design-stage authorization to deliver supplier additions. README lines 137, 177 and 203 still cite absent sections. The no-gap rule keeps R01 open; please settle the staging conflict before another identical repair round.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0c507aa2d8ee2c732706f9aa69f48ccf76515876", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~8", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
