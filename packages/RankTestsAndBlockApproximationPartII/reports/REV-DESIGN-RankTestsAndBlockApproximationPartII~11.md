<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7913489679 -->
Review (codex) of 8fafac8

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; no refereed venue is stated in either inspected source. Maintainers' decision 1 covers their carried theory. The additional finite-field extractor headline is explicitly absent from that development, and no refereed source for it was established. Its mathematical route checks; the remaining scope qualification is for the maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 34 passages compared with 2 sources, with no copied expression or reused source material found; largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. Its ten-module organisation/import structure and the manuscript's §11 arrangement were compared with the roadmap: independent. Layer 1 separates general linear algebra; Layer 4 proves goodness before frames; §5.4 needs §§2.3,2.5, §5.7 needs §§4.2–4.3, and §6.4 needs §§5.6–5.7,6.3. These dependencies explain the order rather than a source chapter sequence.

**Research link:** OpenAI's 2026 formal code/frame/extraction theory accompanies its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's comparison, without identifying their different interfaces or claiming the manuscript's joint here.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The repair removes the two general algebra results required by the filed text.

   The design no longer supplies all the mathematics commissioned in §2 of the filed text, board issue 40600. Its Needs paragraph explicitly states two general additions: the finite-length freeness criterion assigned to DeformationAndDerivedPatchingAlgebra, and the reflected-monomial annihilator and free-module quotient theorem in arbitrarily many variables assigned to ZeroDimensionalIdeals. Its “Why it matters for the library” also names both as contributions. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, line 789 now says “Layer 2 above rests on no general theory of lengths or of monomial ideals”; §§2.1, 2.3 and 2.4 give only the two-variable corner ring and its dimension arguments. The supplier list at lines 816–848 omits both additions; `design/plan.json`, lines 1330–1355, lists only Part I and has no gaps or replacement targets. Neither owner's existing text supplies the missing statements: `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`, §7.5, line 1442, supplies nilpotent Nakayama, while Layer 7 ends at §7.10, line 1566; `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` ends Layer 2 at §2.4, line 285. The previous finding required delivery of the additions, not their deletion, and no recorded mathematical correction to these filed statements authorizes their withdrawal.

   Keep the valid direct proofs and restore the two general statements as delivered additions to their designated owners, with their supplier citations and plan entries. The proposed next ids remain §7.11 and §2.5 at the inspected main head. These are genuinely wider statements: over ℤ/9 the lengths of ℤ/3, (ℤ/9)⊕(ℤ/3), and (ℤ/9)² are respectively 1<2, 3<4, and 4=4 against the bounds from one, two, and two generators. In k[x,y,z]/(x²,y²,z²), the ideal (x,y,z) has annihilator span{xyz}, common multiplication kernel of dimension 7, and quotient dimension 1; its extension to a free module of rank 2 has quotient dimension 2. Both filed statements give these values, whereas the retained two-variable corner targets do not state either general result. This is a fidelity finding, not an objection to the new proof routes.

**Summary.** Possibly out of scope: the finite-field extraction headline extends the cited formal development, and no refereed source for that extension was established. Changes are needed because the repair withdraws two general algebra results expressly required by the filed text. The replacement corner arguments are mathematically sound and remove the nonexistent dependencies, but do not carry those results. There is one P2 finding, no small corrections and no format notes; the scope question does not affect the verdict.

## Verified sound

### Previous finding and extent of this review

| previous finding | status | repaired passage and verification |
|---|---|---|
| F01, undelivered supplier additions | partly repaired | The nonexistent prerequisites have gone. In §2.3, the lifted head basis identifies synthesis with the map from the free corner-ring module; §2.4, line 202, says “Hence dim J/stair_κ(J) = r·Σ_i κ̂(i).” Line 789 says “A corner of the right size is free by a count of dimensions (2.3)”. These arguments check, as the computations below show. Withdrawing the separately filed general results is the remaining defect, R01. |

There were no previous small corrections or format notes. I read all 28 numbered sections, their Checks, routes and needs, the plan's statements and hypotheses, the fourteen filed sections, and the repair's changed passages. I independently checked the fifteen seeded targets, the headlines and the altered algebra. For unchanged, unsampled material, the previous report was used only where it recorded explicit computed values, supplemented by the source and pinned-library readings below. No maintainer notes were supplied.

The earlier repaired patterns remain sound: products require good factors; the two future jet roadmaps are expressly planned names, not suppliers; identity comparisons are labelled boundary cases rather than discriminating Checks. The general κ and n forms retain the filed bounded forms. The infinite-field extraction theorem remains an unconditional target alongside the stated finite-field extension. No upward supply, cycle, computational algorithm, sorry'd data, `set_option`, copied source passage or machine path was found in the design. This extends Part I rather than re-planning its tuple approximation theory.

### Source verification

Both manifest works were readable. I opened the ten cited OAI26lib modules at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, including every sampled declaration and its surrounding hypotheses and proof. No locator was marked unverified by the author. The formal source has declaration/module locators rather than printed theorem numbers and pages; the line numbers below identify the source extraction within the named module. The original source-manifest entries are unchanged.

| sampled target | source locator opened | hypotheses and support |
|---|---|---|
| 1.1 Common complements of finitely many subspaces | OAI26lib, Extraction/Frame.lean, `simultaneous`, lines 33–62 | Source assumes an infinite field, finite-dimensional ambient space and finite nonempty family. The roadmap explicitly distinguishes its cardinality and arbitrary-ambient-space extension; the pinned avoidance theorem covers that route. |
| 2.1 Corners, laws and size | OAI26lib, Codes.lean, lines 39–91; Extraction/Corner.lean, lines 41–56, 101–110, 224–249, 257–289 | Commuting actions, nilpotence, sizes, opposite monomials, coarse corners and morphisms agree. The new box-basis/locality argument is derived from the cited pinned results, not attributed to an absent formal theorem. |
| 2.4 Staircases and tails | OAI26lib, Extraction/Corner.lean, `Full.info`, lines 130–165; `Full.stair`, 185–200; `Full.tail`, 205–219 | Source has bounded antitone κ and bounded n. The roadmap identifies its extensions and proves them using the clipped running minimum and rectangular cutoff set. Positivity and finite dimension enter through full corners. |
| 3.2 Codes, layering and goodness | OAI26lib, Codes.lean, lines 112–132; Extraction/Strips.lean, `Good.full`, lines 29–32 | Size includes the laws and finite dimensions; goodness supplies interpolation for every allowed family. Layering has the stated degree bounds. |
| 3.3 Morphisms, extensions, iterated extensions and products | OAI26lib, Codes.lean, lines 134–176; CodeHom.lean, lines 25–97; Extraction/Sum.lean, lines 150–160 | Iteration starts at multiplicity 1; its extension constructor retains middle laws. Products are defined generally, with the finite hypotheses stated where goodness and dimensions use them. |
| 4.2 Extensions | OAI26lib, Extraction/Extension.lean, lines 34–67, 79–143, 189–192 | Right exactness and exactness are distinguished. The correction argument uses goodness of the left term; middle goodness additionally needs middle laws. |
| 4.3 Direct sums and finite products | OAI26lib, Extraction/Sum.lean, lines 26–81, 126–160; Codes.lean, `Good.copies`, lines 279–281 | Finite sums, bijective assembled maps and summed ranks agree. Empty and singleton cases are included. |
| 4.4 Iterated extensions | OAI26lib, Extraction/Proof.lean, `Iter.good`, lines 135–138; Codes.lean, `Good.iso`, lines 283–285 | Base is an isomorphism; additive step uses the middle laws and extension goodness. Rank is n times the starting rank. |
| 5.2 Blank spaces, strip spaces and queries | OAI26lib, Extraction/Strips.lean, lines 38–173, 179–199 | Goodness yields blank dimensions and surjective weight-zero queries. Its finite product of blank spaces is the roadmap's finite external direct sum. The reflected coarse monomial has the stated exponents. |
| 5.4 The tuple of a frame | OAI26lib, Extraction/Frame.lean, lines 81–149 | Carrier is memory. Coefficients use inverse synthesis; the low letters vanish by the opposite-monomial test. |
| 5.5 Comparison and functoriality | OAI26lib, Extraction/Frame.lean, lines 151–183 | The comparison equation and frame-preservation hypotheses imply the intertwining identity. The comparison map p need not itself be assumed linear in the general statement. |
| 5.7 Frames of extensions and of direct sums | OAI26lib, Extraction/Extension.lean, lines 116–203; Extraction/Sum.lean, lines 35–40, 83–109; Extraction/Frame.lean, `raw`, lines 186–196 | Given end frames and middle laws, the construction works over any field. Quotient exactness uses the dimension equality; glued frames preserve the maps. |
| 6.1 Isomorphisms of products of tuples | OAI26lib, Extraction/Proof.lean, lines 31–82 | Product operators are coordinatewise. The extra spectator occurs in the middle and right terms of the exact sequence; map directions and finite copy indices agree. |
| 6.2 Descent of tuples | OAI26lib, Extraction/Proof.lean, `Desc`, `Desc.app`, `swap`, `Desc.ses`, lines 84–104 | A finite nonempty witness is chosen before the repertoire, real error and spectator. Short-exact descent combines witnesses without increasing the error. |
| 6.3 Descent of frames | OAI26lib, Extraction/Proof.lean, `Iter.desc`, lines 140–150 | A supplied frame and positive iteration suffice. The infinite-field binder starts later, at line 157, and is not a hidden hypothesis here. |

The other source passages were also read: generation and free synthesis in Corner.lean; setups, agreement and extractor definitions in Codes.lean; the taper and budget computations in Taper.lean; frame existence in Frame.lean; gauge, bill and nearness in Near.lean; layered goodness and extraction in Proof.lean. In particular, Proof.lean lines 153–187 state extraction under `[Infinite k]`, introduced at line 157. README §6.4 correctly says its finite-field extension is not in that source. The extraction instance closes the class used for the consequences; no unprovided class is substituted for the headline.

For the manuscript comparison I reopened OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, p. 54; Definitions 11.4–11.5 and Lemma 11.6, p. 55. Printed page numbers are visible at source lines 2638, 2691 and 2742. The six comparisons correctly distinguish its branch diagrams, jet-linear lifts, transition coefficients, orbit-closure reduction and jet comparison from the formal extractor interface.

### Adversarial values

Here A_(m,B) denotes k[x,t]/(x^m,t^B). Independent enumeration tested 278 staircases with m,B in {1,2,3} and κ valued in {0,…,B+1}; it found zero discrepancies among the generated staircase, reflected common kernel and predicted quotient dimension. Replacing the hull by the raw clipped cutoffs failed in 149 cases. Unit counts and nonstandard synthesis ranks were computed separately over the indicated finite fields.

A nonzero good test code G uses four distinct scalars α_σ over ℚ or 𝔽₄, regular rank-one corners, and sections `⊕_(j<m) k[z]_(<2(s−j))`, evaluated as `Σ_j x^j f_j(α_σ+t)`. Coprime polynomial interpolation supplies every allowed set of residues, so this is not a vacuous good-code test. Set d=2,c=0,h=1,L=14,N=2,b=116. Then P=m=13456, B=188384, s=94192, D=P²=181063936, dim S=2353844624 and dim J=2534895104. Large dimensions below are exact counts and symbolic map calculations, not a claim to have built matrices of those sizes.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 | Coordinate projections on 𝔽₃² and U=span(1,1) | Both restrictions have image dimension 1=target dimension and kernel 0; family size 2<3. | Both bijective. | none |
| 1.1 bounds | Three line quotients of 𝔽₂²; zero target; empty family | The three lines cover all 4 vectors; every candidate line gives rank 0 instead of 1 in one quotient. For n=0, U=0 gives 0→0; empty family has 0 conditions. | Cardinal bound has content. | none |
| 1.2 | α(z)=(z,0), β(z)=(0,z), coordinate swap u | Both kernels are 0 and uα(z)=(0,z)=β(z). Unequal target dimensions 1 and 2 cannot be transported by an equivalence. | Direction and dimension hypothesis agree. | none |
| 2.1 size and basis | A_(2,2), versus k⁴ with x=t=0; A_(2,3) | First two dimensions are 4, but heads have dimensions 1 and 4>1. A_(2,3) has 6 box positions, not 12; xt²≠0 and x²=t³=0. | Size and strict box bounds distinguish the objects. | none |
| 2.1 locality | A_(2,2), A_(2,3) over 𝔽₂; A_(2,2) over 𝔽₃; A_(1,1) over 𝔽₂ | Units/elements: 8/16,32/64,54/81,1/2, equal to (q−1)q^(mB−1)/q^(mB). Nilpotence bounds are 3,4,3,1; corresponding powers vanish. | Exactly nonzero constant terms are units. | none |
| 2.1 zero bounds | m=0 or B=0 | Ideal contains 1; quotient and box basis both have size/dimension 0. The zero ring is not a local ring under the cited nontrivial convention. | Locality requires positive bounds. | none |
| 2.2 | A_(2,3), V=k, f(1)=1 or x | Head ranks 1 and 0; synthesis ranks 6 and 3 against target dimension 6. For m=0, source and target dimensions are 0. | Generation hypothesis excludes the failure. | none |
| 2.3 freeness | A_(2,3)² over 𝔽₂ and 𝔽₃, lifts g₁=(1+x,xt), g₂=(t,1+xt) | Head matrix is identity of rank 2. Both 12×12 synthesis matrices have rank 12; source=target=12=2mB. | New dimension and basis route works for nonstandard lifts. | none |
| 2.3 reflection | A_(2,2), p=(1,1), v=xt; zero m | Opposite monomial 1 gives xt≠0; the unreflected xt gives 0 while coefficient v_p=1. For m=0 the head dimension is 0, not r=1. | Reflection and positivity are necessary. | none |
| 2.4 hull | (m,B,κ)=(3,4,(3,1,5)),(2,3,(8,7)),(2,2,(0,1)),(2,2,(1,0)) | Hulls (3,1,1),(3,3),(0,0),(1,0); direct codimensions 5,6,0,1 equal their sums. Raw sums are 9,15,1,1. | Both inclusions in the new synthesis-coordinate argument check. | none |
| 2.4 tails and iff | A_(3,4), n=0,…,5; κ=(1,0) in A_(2,2) | Codimensions 0,1,4,9,12,12 equal min(n,3)min(n,4). Also xt·v=v₀₀xt, whose kernel is the 3-dimensional staircase, quotient dimension 1. | Both directions and out-of-range values work. | none |
| 2.5 | A_(4,4), a=b=P=2, V=span{1,x,t,xt} | Source dimension 2·2·4=16=dim J; exponents (2i+u,2j+v) give exactly 16 distinct box positions. For P=0 laws force J=0 and the stated dimension equality forces source dimension 0. | Coarse synthesis bijective. | none |
| 3.1 | d=2,c=0,h=1,L=14,N=1 | b=58,P=m=3364,B=47096,s=23548; ds=B. At j=m−1, d(s−j)=40370>40368=12P. | Positive budgets; no subtraction/division junk. | none |
| 3.2 | G versus its regular corners with zero sections | For cutoff 1 at one site, quotient dimension is m=13456; evaluation ranks are 13456 and 0. | Goodness excludes zero sections. | none |
| 3.3 and 4.2 middle laws | A_(2,2)→A_(4,2)→A_(2,2) via x² and quotient | Dimensions 4,8,4; image=kernel dimension 4. Middle x² has rank 4, while x²=0 on both ends. | Exactness does not supply middle laws. | none |
| 3.4 and 3.5 | G, its two-copy product and zero code | Memory dimensions D,2D,0 and ranks 1,2,0; nonzero G cannot be assigned a zero-dimensional output by the dimension clause. | Frame/extractor dimension is substantive. | none |
| 4.1 | Two-step correction in k[x]/x² over ℚ and 𝔽₃ | (1+x)−x=1 with residual 0; using the other sign leaves 2x≠0; x²=0 ends induction. | Correction sign and endpoint check. | none |
| 4.2 | Split G→G²→G, including tail-P quotients | Corner dimensions J,2J,J; memory dimensions D,2D,D; middle kernel and first image both D. | Rank sum and quotient exactness agree. | none |
| 4.3 | Products of 0,1,2,3 copies of G | Ranks 0,1,2,3; memory dimensions 0,181063936,362127872,543191808 equal rank·D. | Finite and empty cases agree. | none |
| 4.4 | Split iterations of 1,2,3 copies of G | Ranks 1,2,3=n·1; memories D,2D,3D. Neither constructor produces multiplicity 0. | Positive iteration differs from arbitrary finite product. | none |
| 5.1 budget | N=1 setup; horizontal a=0,j=0 and vertical a=1,j=0 | Cutoffs 40310,6728,0,0 and 58,58,58,46864 each sum to 47038; adding taper 58 gives 47096=ds. | Payer and weight conventions agree. | none |
| 5.1 taper | d=2,c=1,h=2,L=16,N=2 | b=780,P=608400; taper at P−1,P,P+1,P+b−1,P+b is 780,780,779,1,0. Sum 474856590≤475160400=Pb+P. | Truncation boundaries agree. | none |
| 5.2 | G | Blank dimension Pb=1560896; b blanks give dim St=181063936=D. Weight-zero query rank is D, equal to memory dimension; low coarse monomials give 0. | Query and dimension conclusions agree. | none |
| 5.3 | G over 𝔽₄; general family of weight-zero queries | G queries have full rank D, hence frame=St. There are 2d−1=3 nontrivial query restrictions, and 3<4. | Finite-field existence route applies at the claimed bound. | none |
| 5.4 | A frame of G | Tuple dimension D=181063936; synthesis source hL·D=28D=2534895104=dim J. There are 28 letters and the two letters with a+b<h are 0. | Carrier, indexing and low-letter condition agree. | none |
| 5.5 | G² and shear p(v,w)=(v+w,w) | p(Tv,Tw)=(Tv+Tw,Tw)=diag(T,T)p(v,w). For (v,0) both sides are (Tv,0). | Nonidentity functoriality test. | none |
| 5.6 | N=1 and N=2 test setups | Bills are 11316496 and 90531968; N·bill equals D=11316496 and 181063936 respectively. Codimension/D≤bill/D=1 and 1/2. | Normalisation is 1/N. | none |
| 5.7 | Split extension and two-copy direct sum of G | Frame dimensions D,2D,D; middle query rank 2D=D+D; image=kernel dimension D. | Glued frame and tuple sequence have the asserted dimensions. | none |
| 6.1 | Scalar operators 1,2 on k²; spectator k³; I of size 2, J of size 3 | Swap applied to diag(1,2)(3,4) and diag(2,1) applied to (4,3) both give (8,3). Spectator sequence dimensions are 1,5,4, with kernel=image dimension 1. Copy dimension for a 2-dimensional tuple is 10=4+6. | Directions, spectators and disjoint union agree. | none |
| 6.2 | Two singleton descent witnesses; forbidden empty witness | Combined witness size is 1+1=2 with error e unchanged. An empty witness has source dimension 0, while proposed target k has dimension 1; a zero-only repertoire supplies only dimension 0. | Nonemptiness and quantifier order matter. | none |
| 6.3 | Split iterations with 1,2,3 copies | Witness sizes 1,2,3; memory dimensions D,2D,3D; descent step adds 0 error. | Matches the induction, not an n/N loss. | none |
| 6.4 | G and G² over 𝔽₄, N=2 | Output dimensions D and 2D; 3<4 supplies frames; one frame comparison adds at most 1/2, and descent adds 0. | All extractor clauses fit the same error bound. | none |
| 6.5 | e=1/4,N=2; empty copy set | Output error 1/4+1/2=3/4. Empty-copy dimension 0 differs from dim E(G)=D>0. | Consequences use the stated error and nonempty descent hypothesis. | none |
| Filed length addition, R01 | A=ℤ/9; M=ℤ/3,A⊕ℤ/3,A² | Lengths 1,3,4 versus generator bounds 2,4,4; kernels of the corresponding free surjections have lengths 1,1,0. | The missing general test has content beyond corner dimensions. | restore target |
| Filed monomial addition, R01 | A=k[x,y,z]/(x²,y²,z²), I=(x,y,z), F=A² | Box size 8; ann(I)=span{xyz} has dimension 1; common kernel has dimension 7=dim I; dim A/I=1 and dim F/IF=2=2·1. | Arbitrary-variable statement is not the retained two-variable target. | restore target |

### Pins, duplication and ownership

The inspected pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations were opened at those pins, including their binders; paths in this table are library-relative.

| declaration(s) | file and line | relevance and limits checked |
|---|---|---|
| `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`; `Submodule.exists_forall_notMem_of_forall_ne_top` | Mathlib/Algebra/Module/Submodule/Union.lean:33,90 | Finite family; cardinal bound or infinite field; no finite ambient dimension needed. |
| `Submodule.exists_linearEquiv_restrict_eq` | Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89 | Extends an equivalence of finite-dimensional subspaces. |
| `LinearMap.quotKerEquivRange`; `LinearEquiv.ofFinrankEq` | Mathlib/LinearAlgebra/Isomorphisms.lean:38; Dimension/Free.lean:260 | Quotient-to-range and equal finite dimension provide the transport route. |
| `LinearMap.finrank_range_add_finrank_ker`; `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` | Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173,204 | Finite-dimensional rank–nullity and equal-dimension bijectivity. |
| `LinearMap.finrank_le_finrank_of_surjective` | Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean:544 | Source finiteness is required and holds for synthesis. |
| `LinearMap.exists_rightInverse_of_surjective`; `LinearMap.exists_leftInverse_of_injective` | Mathlib/Algebra/Module/Projective.lean:106; LinearAlgebra/Basis/VectorSpace.lean:240 | Projective target for the former; field vector spaces satisfy it. |
| `MvPolynomial.aeval`; `Algebra.isMulCommutative_adjoin`; `Module.compHom` | Mathlib/Algebra/MvPolynomial/Eval.lean:576; Algebra/Algebra/Subalgebra/Lattice.lean:760; Algebra/Module/RingHom.lean:57 | Evaluation is into the commutative subalgebra, not all of End(J). |
| `Ideal.Quotient.liftₐ` | Mathlib/RingTheory/Ideal/Quotient/Operations.lean:486 | Requires that the algebra map kill the ideal. Nilpotence gives this. |
| `MvPolynomial.mem_ideal_span_monomial_image`; `MonomialOrder.degree_mem_support` | Mathlib/RingTheory/MvPolynomial/Ideal.lean:44; MonomialOrder.lean:290 | Support domination and leading exponent for a nonzero polynomial give the strict box. |
| `IsNilpotent.isUnit_add_left_of_commute`; `IsNilpotent.not_isUnit` | Mathlib/RingTheory/Nilpotent/Basic.lean:80,98 | Commutation in the first; nontrivial ring in the second. |
| `IsLocalRing.of_nonunits_add` | Mathlib/RingTheory/LocalRing/Basic.lean:37 | Nontriviality required; excluded zero-bound cases do not satisfy it. |
| `LinearEquiv.prodComm`, `prodAssoc`, `prodUnique`, `sumArrowLequivProdArrow` | Mathlib/LinearAlgebra/Prod.lean:655,683,841; Pi.lean:505 | Native linear equivalences underlying tuple isomorphisms; they do not themselves state the tuple laws. |
| `MonomialOrder.isGroebnerBasis_self` | TauCeti/RingTheory/MvPolynomial/Groebner/Basic.lean:284 | An ideal as its own Gröbner basis. |
| `MonomialOrder.standardMonomials`; `MonomialOrder.IsGroebnerBasis.basisQuotient` | TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:69,183 | Standard exponents exclude domination by any nonzero ideal member's leading exponent. Basis theorem requires unit leading coefficients, supplied by the field. |
| `Submodule.exists_isCompl_isCompl_of_finrank_eq` | TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39 | Two equal-dimensional subspaces, finite ambient dimension, division ring: narrower than §1.1. |
| `LinearMap.equivOfSurjectiveOfKerEq` | TauCeti/LinearAlgebra/Submodule/Quotient.lean:233 | Requires surjectivity; does not subsume the arbitrary-map transport statement of §1.2. |

I also read Mathlib's length definition and exact-sequence/free-module formulas in `Mathlib/RingTheory/Length.lean`, lines 30, 47, 168, 245, 271 and 292. They provide ingredients for the filed addition, not a citation carrying its complete general statement. Natural finite rank was checked against `Mathlib/LinearAlgebra/Dimension/Finrank.lean:61`; the design supplies finiteness whenever it identifies that number with dimension.

The object searches covered pinned carriers and operations, main, the supplied open heads through `roadmaps grep`/`roadmaps show`, and board packages. No code, strip, frame or extractor construction duplicating this plan was found. There is no existing main folder constituting a second copy, no conflicting open head for this roadmap and no dropped or revision-only cited id. GroebnerGeometry §1.2, `TauCetiRoadmap/GroebnerGeometry/README.md:176`, records the standard-monomial basis already realised in Tau Ceti; the new ring computation cites that native basis rather than re-planning it.

Overlap check: read PlanarPricesInPositiveCharacteristic (open pull request 7654, its README scope), ZeroDimensionalIdeals, MultivariateSignDetermination and ComprehensiveGroebnerSystemsAndCovers (main README scopes); none owns these codes, strips, frames or extractors. The shared standard-monomial basis is owned by the pinned Tau Ceti/GroebnerGeometry §1.2 record; the filed general monomial addition belongs to ZeroDimensionalIdeals and must be restored there under R01. The results/headings closest-roadmap list is empty.

### Supplier resolution and order

All actual cross-roadmap prerequisites resolve to Part I at `packages/RankTestsAndBlockApproximation/design/README.md`: §1.1 line 36, §1.2 line 56 and §1.3 line 78. They were reopened in this round. The supplier is earlier in `merge-order/ORDER.txt`, line 513. In particular its nearness comparison subspace need not be invariant, its splitting rule is the one the proof uses, and descent requires a nonempty finite copy index. Its product compatibility does not already state all the explicit structural tuple isomorphisms of §6.1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankTestsAndBlockApproximation §§1.1–1.3 | yes, lines 36,56,78 | yes | Tuple carriers, nearness and approximability. |
| 2.1, 2.3, 2.4, changed | no other roadmap now | not applicable | pinned/internal arguments checked | Withdrawal of separate filed targets is R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Tuples and maps. |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes, lines 36,56,78 | yes | Extractor clauses use these three interfaces. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Tuple on finite memory. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Intertwining maps and isomorphisms. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Ambient equivalence, comparison subspace and error. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Short exact sequences and products. |
| 6.1 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Tuple products and exact sequences. |
| 6.1 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Composition with isomorphism. |
| 6.2 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Spectators, products and copies. |
| 6.2 | RankTestsAndBlockApproximation §1.3 | yes, line 78 | yes | Splitting and nonempty-copy descent. |
| 6.4 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Frame comparison and product nearness. |
| 6.4 | RankTestsAndBlockApproximation §1.3 | yes, line 78 | yes | Near rule and descent. |
| 6.5 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Symmetry. |
| 6.5 | RankTestsAndBlockApproximation §1.3 | yes, line 78 | yes | Products, copies, near rule and descent. |
| Scope, supplier contracts and layer Dependencies | RankTestsAndBlockApproximation §§1.1–1.3 | yes, lines 36,56,78 | yes | Repeated citations resolve to the same inspected statements. |

The dependency check returned:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 65 roadmaps, 231 edges, 0 problem(s)
```

The section check returned:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:333: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:352: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:352: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:571: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:591: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:614: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:638: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:672: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:672: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:698: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:698: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:733: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:733: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:755: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:755: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 15 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These fifteen messages concern the board supplier resolved above. No actual UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED line remains. There are no current `gap:` prerequisites; this does not discharge the independently filed additions in R01.

### Headlines, downstream use and filed fidelity

The headline results are common complements (§1.1), free-corner synthesis and staircase dimensions (§§2.3–2.4), goodness from layers and its stability under extensions/products (§§4.1–4.4), and extraction with comparison/product/descent consequences (§§6.4–6.5). This is a design: there is no `Suggested.lean` to test for padding, missing declarations, forbidden imports or dropped binders. The native vector-space common-complement statement is statable; code/frame/extractor signatures require the planned carriers. No stand-in or sorry'd carrier has been supplied. Acceptance testing of the future Lean file is not claimed here.

Downstream use: free-corner and staircase theorem from the overview, 5 clauses: commuting nilpotent actions → §2.1; positive size and head bound → §2.1; generation → §2.2; bijective synthesis/free module → §2.3; arbitrary cutoff quotient and reflected kernel → §2.4.

Downstream use: goodness and closure needed by the planned jet construction, 5 clauses: setup and allowed budgets → §3.1; layering and interpolation predicate → §3.2; layered goodness → §4.1; exact extension with middle laws → §§3.3,4.2; finite products and positive iterates → §§4.3–4.4.

Downstream use: extractor existence requested by the filed text and overview, 8 clauses: field bound and frames → §§1.1,5.3; setup/codes → §§3.1–3.3; tuple/repertoire types → Part I §1.1; dimension and chosen-frame identification → §5.4; agreement → §§3.4,5.6; finite good products → §§4.3,5.7,6.1; iterated descent with a uniform nonempty witness → §§4.4,6.2–6.3; error e+1/N and approximation consequences → Part I §§1.2–1.3 and §§6.4–6.5.

The planned compression of jets remains an external consumer, not a promised theorem proved by this roadmap. Its cited requirements are exactly the goodness and extractor interfaces above. The manuscript's joint is not asserted here.

| section of the filed text, board issue 40600 | where carried | result |
|---|---|---|
| 1 Corners | §2.1 | reworded; all carriers and laws retained |
| 2 Corner algebra | §§2.2–2.5 | core corner statements retained; two general additions NOT CARRIED, R01 |
| 3 Setup | §3.1 | reworded |
| 4 Codes and their operations | §§3.2–3.3 | reworded |
| 5 Framing and agreement | §3.4 | reworded |
| 6 Extractors | §3.5, §§4.1–4.4, §§6.4–6.5 | definition and all clauses carried; infinite-field case retained alongside added extension |
| 7 Layered goodness | §4.1 | reworded |
| 8 Extensions and sums | §§4.2–4.4 | reworded; middle laws retained |
| 9 Strips | §§5.1–5.2 | reworded |
| 10 Frames and tuple | §1.1, §§5.3–5.5 | moved and reworded; filed finite-dimensional infinite-field case retained |
| 11 Agreement comparison | §1.2, §5.6 | moved and reworded |
| 12 Extension and sum frames | §5.7 | reworded |
| 13 Descent and extraction | §§6.1–6.4 | reworded; nonempty witness and error order retained |
| 14 Manuscript account | Scope and ownership, lines 795–812 | moved; source distinctions and locators retained |

The source-status assertions inspected in the formal files are retained: the carried formal results have proof terms, while the general additions were filed as statements without such declarations. No earlier recorded `corrected:` finding changes those two additions into deletions. The source's bounded staircase/tail statements remain targets, not merely Checks. Direct native citations for the already-realised standard-monomial basis identify its implementation; they do not supply the missing general annihilator theorem.

Filed text: 14 sections compared; departures: R01.

Source independence: 34 passages compared with 2 sources, with no copied expression or reused source material found; largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. Its ten-module organisation/import structure and the manuscript's §11 arrangement were compared with the roadmap: independent. Layer 1 separates general linear algebra; Layer 4 proves goodness before frames; §5.4 needs §§2.3,2.5, §5.7 needs §§4.2–4.3, and §6.4 needs §§5.6–5.7,6.3. These dependencies explain the order rather than a source chapter sequence.

Research link: OpenAI's 2026 formal code/frame/extraction theory accompanies its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's comparison, without identifying their different interfaces or claiming the manuscript's joint here.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; no refereed venue is stated in either inspected source. Maintainers' decision 1 covers their carried theory. The additional finite-field extractor headline is explicitly absent from that development, and no refereed source for it was established. Its mathematical route checks; the remaining scope qualification is for the maintainers.

## Beyond the filed text

The design adds the cardinality-bound/arbitrary-ambient-space common-complement form, the finite-field frame/extractor form, arbitrary κ and n with clipped-hull formulas, explicit equal-kernel transport, expanded checks and supplier comparisons. The new §2.1 box-basis/locality route and rewritten §§2.3–2.4 coordinate proofs were checked above. These additions do not replace the filed special cases; only the two withdrawals in R01 depart from the specification.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No `Suggested.lean` exists at the design stage, so no one-tactic probe, `#check @name` binder inspection or Lean downstream scratch statement was run. Pinned source signatures were read instead; no build success is asserted.
- The external formal collection was read at the cited commit, not rebuilt. The claims above about declarations and their binders concern the inspected source text.
- No refereed source was established for the additional finite-field extraction headline. This is the human scope question, not a mathematical finding.

Automatic checks set aside as false positives: all fifteen UNRESOLVED lines reproduced above say that RankTestsAndBlockApproximation does not exist. Its board design §§1.1–1.3 exists at the inspected path and states the required interfaces; its merge-order entry permits the dependency. The tool's main/open-roadmap view omits that board supplier.

## Source issues

- none

## For the human reviewers

- README §6.4, lines 723 and 731, extends extraction to finite fields. OAI26lib Extraction/Proof.lean:157 assumes an infinite field. No refereed source for the extension was established; decision 1 expressly covers theory carried by the named formal developments.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8fafac8bc1541239bbb00e346c707b6dcc23fee2", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~11", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-31"} -->
