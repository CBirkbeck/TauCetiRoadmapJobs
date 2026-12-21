<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7911086685 -->
Review (codex) of c417060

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

   An implementer cannot obtain the algebra used in §§2.1, 2.3 and 2.4 from the supplier sections they cite. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the ownership paragraph, line 783, says this roadmap “adds each of them there as a new section at the end of a layer”; the needs at lines 137, 177 and 203 cite ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11. At content main `8c9484b1fba1`, `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` still ends Layer 2 with §2.4, line 285, before Examples at line 309; `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` ends Layer 7 with §7.10, line 1566, before Examples at line 1589. The package has neither `additions.json` nor the two addition units. Its `design/plan.json` retains four `gap:` prerequisites at lines 118, 213–214 and 276. The full intended statements under the supplier contracts, README lines 844–871, do not deliver those sections. The open revision of DeformationAndDerivedPatchingAlgebra, PR #3027, also ends this layer with §7.10 (`TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`, line 1539 at that head).

   The repair disputes permission to create addition artifacts during a design repair; it makes no change and does not dispute these facts. Under this review's explicit no-gap requirement, which includes designs and supplier additions, that staging objection does not supply the missing sections. The smallest repair is to deliver `packages/RankTestsAndBlockApproximationPartII/additions/length-test-for-freeness.md`, `additions/monomial-ideals-of-truncated-polynomial-rings.md`, their records in `additions.json`, and the latter's theorem signature required by its supplier's practice, then replace the gap prerequisites with the delivered references. The proposed ids are still free. No mathematical weakening is needed: over ℤ/9 the length comparisons are 1 < 2, 3 < 4 and 4 = 4; in K[x,t]/(x³,t²), the ideal (x²,t) has annihilator span{xt,x²t}, and the common kernel of multiplication by those two reflected monomials is exactly (x²,t). The repeated disagreement about stage permissions needs a maintainer decision rather than another identical repair loop.

**Summary.** Possibly out of scope: the finite-field extraction headline extends the cited formal development, and no refereed source for that extension was established. The design needs changes because its two supplier additions remain undelivered, leaving the previous P2 finding unresolved. The sampled mathematics and source comparisons revealed no further finding; there are no small corrections or format notes. The scope and design-stage delivery dispute are recorded separately for human reviewers.

## Verified sound

### Previous finding and extent of this review

The previous review contains one P2 finding, no small corrections and no format notes. The three reviewed files are unchanged from `0c507aa`; their diff is empty. Consequently there are no repaired or added passages to audit this round.

| previous finding | status | current passage and evidence |
|---|---|---|
| F01, supplier delivery | not repaired | README line 783 still says “adds each of them there as a new section at the end of a layer”; line 842 says “Section this roadmap adds”; the cited sections and delivery artifacts are absent as established in R01. |

Earlier repairs remain intact: the overview says “a finite product of good codes” at line 12, and the same hypothesis appears in §§3.5, 6.4 and 6.5. The consumer paragraph at line 767 describes the part planned under TwistedBundlesAndHermitianPencils and says “no roadmap of the repository carries that name or states these objects”; line 768 similarly qualifies RankGapsOnThickCrossesPartII. Neither is used as a supplier. The existing labels “Boundary case” at lines 587, 614 and 755 still distinguish nondiscriminating examples from tests.

I read the 28 numbered sections, their needs, the two proposed algebra units, the plan and the manifest. For unchanged, unsampled material I retained only the earlier adversarial rows with explicit computed values, not bare assertions of soundness. The 15 seeded targets, headline routes and the two proposed additions were checked again below. There were no maintainer notes to adjudicate.

This is an extension of Part I, whose §§1.1–1.3 supply the tuple language. It does not replace Part I's later theory. The design retains arbitrary fields except for the explicit frame-existence bound, arbitrary staircase families through their hulls, all natural tail parameters, and positive iteration with explicit middle-corner laws. No computational algorithm, good-prime restriction, copied source passage, sorry'd data, `set_option`, machine path, or second copy of this roadmap on main was found. All six layers have numbered sections and dependency descriptions. No design text or author-recorded source entry was changed.

### Seeded source verification

Both source keys were readable. The nine additional formal modules were obtained through the sources service from OpenAI's own repository at the manifest's commit `25d68c0`; the existing OAI26lib key was reused, and its original entry was preserved. No source was missing and no locator is marked unverified by the author. Formal files use file/declaration locators, not printed theorem or page numbers. The following lines refer to the extraction of the named module.

| sampled target | source opened | hypotheses and support |
|---|---|---|
| 1.1 Common complements | OAI26lib, Extraction/Frame.lean, `simultaneous`, lines 33–62 | Infinite field, finite-dimensional ambient space and a nonempty finite family in the source. The README expressly identifies its arbitrary-ambient, strict-cardinality extension and derives it using pinned subspace avoidance. |
| 1.2 Equal kernels | OAI26lib, Extraction/Near.lean, `gauge`, lines 36–50 | Arbitrary source space; finite-dimensional equal-dimensional targets; equal kernels. The resulting equivalence has the stated composition direction. |
| 2.1 Corners | OAI26lib, Codes.lean, lines 39–91; Extraction/Corner.lean, `Laws.vanish`, `Laws.add`, `synth`, `flipMon`, coarse and morphism declarations | A corner itself imposes neither commutation nor nilpotence; these are laws. Size explicitly includes finite dimension. Module structure through the truncated ring is the separately explained algebra route. |
| 3.1 Setups | OAI26lib, Codes.lean, lines 15–37 and 99–102; Extraction/Taper.lean, lines 27–56 | All five natural parameters and four inequalities agree. Allowed families are antitone and satisfy the stated budget; the source's natural subtraction is harmless under the proved lower bound. |
| 3.3 Morphisms and constructions | OAI26lib, Codes.lean, lines 134–176; CodeHom.lean; Extraction/Sum.lean, `single`, lines 150–160 | Exactness on sections and corners; iteration starts at 1 and requires middle laws in the additive rule. Code products allow arbitrary index types; good-product theorems later require finiteness. |
| 3.5 Extractors | OAI26lib, Codes.lean, `Extractor`, lines 200–210 | All five clauses agree: equal good ranks for agreement, good factors for products, a supplied positive iteration for descent, every repertoire and real error. |
| 4.1 Goodness from layers | OAI26lib, Extraction/Proof.lean, `of_layer`, lines 113–133 | Size includes the laws; the descending induction subtracts the correction and ends with x^m=0. |
| 4.2 Extensions | OAI26lib, Extraction/Extension.lean, `ExactRows.right`, `correct`, `good`, `Ext.good`, lines 79–143 and 189–192 | Quotient sequence only right exact at this stage; correction uses the first good term; goodness additionally uses both ends and middle laws. |
| 4.3 Direct sums/products | OAI26lib, Extraction/Sum.lean, `Direct`, `laws`, `good`, lines 23–81; `single`, `direct_pi`, lines 150–160 | Finite sums, bijective assembled section/corner maps and summed ranks, including the empty family. |
| 5.4 Tuple of a frame | OAI26lib, Extraction/Frame.lean, `root` through `frames`, lines 81–149 | The carrier is memory; the synthesis inverse is used after bijectivity. Opposite coarse monomials give the low-letter zeros. |
| 5.5 Comparison | OAI26lib, Extraction/Frame.lean, `compare`, `Hom.Preserves`, `Hom.Preserves.op`, lines 151–183 | The memory map need not be linear in (a). The relation is required at the input on H and every operator image on V; (b) preserves both frame subspaces. |
| 6.1 Product isomorphisms | OAI26lib, Extraction/Proof.lean, `Iso.times`, `Near.pre`, `trivial_iso`, `prod_comm`, `assoc`, `copies_sum`, `SES.times`, lines 31–82 | Operators are componentwise. The spectator occurs in the middle and right terms, not the left. |
| 6.2 Tuple descent | OAI26lib, Extraction/Proof.lean, `Desc`, `Desc.app`, `swap`, `Desc.ses`, lines 84–104 | A finite nonempty witness is chosen before the repertoire, error and spectator. Short-exact descent combines witnesses by disjoint union and adds no error. |
| 6.3 Frame descent | OAI26lib, Extraction/Proof.lean, `Iter.desc`, lines 140–150 | A supplied frame and iteration with middle laws suffice over every field; no infinite-field assumption enters. |
| 6.5 Arbitrary extractors | OAI26lib, Codes.lean, `Tuple.Near.symm`, lines 227–234; `Extractor.hom`, `app_pi`, `app_copies`, `app_of_copies`, lines 257–277 | Supplied extractor over any field, good inputs, finite products, nonempty reverse-copy index, and exactly one added 1/N. |

Five further passages were compared: §§2.3–2.4 against Extraction/Corner.lean (`Full.head`, `zero_coeff`, `Full.info`, `Full.stair`, `Full.tail`); §3.2 against Codes.lean (`Size`, `Layer`, `Good`); §5.3 against Frame.lean (`Frame`, `Good.frame`); §5.6 against Near.lean (`Link.Error`, `test`, `bill_bound`, `near`). The general κ and n statements are explicitly distinguished from the source's antitone/bounded κ and n≤m,B forms. The extraction headline itself was reopened at Proof.lean lines 153–187: the infinite-field binder begins at line 157, while the README identifies the finite-field extension and its route through §§1.1 and 5.3.

The six manuscript-comparison entries were checked against OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, p. 54; Definitions 11.4–11.5 and Lemma 11.6, p. 55. Printed page numbers are visible at OAI26TCD lines 2638, 2691 and 2742. The manuscript's branch diagrams, transition coefficients, orbit-closure reduction and jet comparison differ from the formal extractor interface as the README says; they are not identified as the same theorem.

### Adversarial computations

For the nonzero code tests, take d=2, c=0, h=1, L=14, N=2, b=116, P=m=13456, B=188384, s=94192, and D=P²=181063936. At four distinct scalars α_σ over ℚ or 𝔽₄, use the code G with regular corners A_(m,B) and

`S_G = ⊕_(j<m) k[z]_(<2(s−j))`, evaluated by `Σ_j x^j f_j(α_σ+t)`.

For each x-coefficient, the allowed quotient coordinates prescribe polynomial residues at four distinct points with total length at most 2(s−j). Coprime interpolation therefore gives the required simultaneous values. The finite sums give dim S_G=2353844624 and dim J=2534895104. As h=1,c=0, each strip blank has dimension Pb=1560896, and the b blanks have total dimension D; surjective weight-zero queries are therefore bijective on these strip spaces. These are arithmetic counts and exact polynomial descriptions, not experiments with matrices of those dimensions.

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| 1.1 | Coordinate projections from 𝔽₃²; U=span(1,1) | Each restriction sends a(1,1) to a: image dimension 1=1, kernel dimension 0; 2<3. | Both restrictions bijective. | none |
| 1.1, negative/degenerate | Three lines of 𝔽₂²; n=0; empty family | The three lines cover all 4 vectors; any candidate line has restricted rank 0 instead of 1 for one quotient. For n=0, U=0 gives 0→0; empty family imposes 0 conditions. | Cardinal bound has content. | none |
| 1.2 | α(z)=(z,0), β(z)=(0,z) in k²; swap u | ker α=ker β=0 and uα(z)=(0,z)=β(z). With target k for α, dimensions become 1≠2. | Direction correct; dimension assumption necessary. | none |
| 2.1 | A_(2,2), and k⁴ with x=t=0 | Regular corner: dim=4=1·2·2, head dimension 1; zero actions: head dimension 4>1. Staircases (1,0) and (0,1) have dimensions 3 and 4, respectively. | Size distinguishes free from trivial actions. | none |
| 2.2–2.3, free-corner headline | A_(2,3), lifts 1 and x; z supported at xt² | Synthesis ranks 6 and 3, head-map ranks 1 and 0. Opposite monomial 1 sends xt² to xt²≠0; the unreflected xt² sends it to 0 despite coefficient 1. At m=0,r=1, head dimension 0≠1. | Surjectivity, reflection and positivity are necessary. | none |
| 2.4, staircase headline | (m,B,κ)=(3,4,(3,1,5)), (2,3,(8,7)), (2,2,(0,1)), (2,2,(1,0)) | Hulls (3,1,1), (3,3), (0,0), (1,0); direct monomial counts 5,6,0,1 equal hull sums 5,6,0,1. Raw sums are 9,15,1,1. | Hull handles non-antitone and excessive cutoffs. | none |
| 2.4, tails and membership | A_(3,4), n=0,…,5; κ=(1,0) in A_(2,2) | Tail quotient dimensions 0,1,4,9,12,12 equal min(n,3)min(n,4). In the second example xt·f=f₀₀xt, so its kernel is exactly the 3-dimensional staircase, quotient dimension 1. | Both directions and out-of-window values agree. | none |
| 3.1 | Minimal setup d=2,c=0,h=1,L=14,N=1 | b=58, P=m=3364, B=47096, s=23548; ds=47096=B. At j=m−1, d(s−j)=40370>40368=12P; a single cutoff 1 fits. | No subtraction or denominator junk value. | none |
| 3.2 and 3.5 | G, zero-section code with the same corners, zero code | Single-site cutoff 1 has quotient dimension m=13456: evaluation ranks are 13456 and 0. Extracted dimensions of G and zero code are D and 0; zero tuple cannot frame G. | Goodness and framing are nonvacuous. | none |
| 3.3 | A_(m,B)→A_(2m,B)→A_(m,B); split products | In the middle, rank(x^m)=mB>0; on both ends x^m=0. Iteration rules give n=1,2,3 but never 0. Empty product has corner/section dimensions 0,0. | Exactness cannot replace middle laws. | none |
| 3.5, product clause | G×G and empty family | Product memory 2D=362127872 equals D+D; empty output dimension 0 equals the empty sum. All factors meet goodness. | Five-clause extractor has compatible product dimensions. | none |
| 4.1 | Two-step correction in k[x]/x², over ℚ and 𝔽₃ | (1+x)−x=1, residual 0; using addition gives residual 2x≠0. At terminal step x²=0. | Subtraction and endpoint correct. | none |
| 4.2 | Split G→G²→G, including tail quotients | Corner dimensions J,2J,J and section dimensions S,2S,S. At n=P the quotient dimensions D,2D,D have middle kernel/image dimensions D,D. | Rank sum and exactness agree. | none |
| 4.3–4.4 | 0,1,2,3 copies of G | Good product ranks 0,1,2,3; memory dimensions 0,181063936,362127872,543191808 equal rank·D. Positive iteration has ranks 1,2,3. | Products and iteration have the advertised different boundaries. | none |
| 5.1–5.3 | Minimal setup; then d=2,c=1,h=2,L=16,N=2 | Minimal H cutoffs sum to 47038 and taper is 58: 47038+58=47096. With b=780,P=608400, taper at P−1,P,P+1,P+b−1,P+b is 780,780,779,1,0; sum 474856590≤475160400=Pb+P. | Both truncated subtractions and taper transition agree. | none |
| 5.3 | G over 𝔽₄ | H and V query counts are 2 and 3, both <4; strip dimension b·1560896=181063936 equals memory dimension D. | Finite-field application of §1.1 is valid. | none |
| 5.4 | The resulting frame of G | Coarse synthesis source dimension hLD=14·181063936=2534895104 equals corner dimension. Alphabet has 28 letters, and the two (i,0,0) operators are 0. | Memory and coefficient indexing agree. | none |
| 5.5 | Product frame F² and shear p(v,w)=(v+w,w) | For every tuple operator T, p(Tv,Tw)=(Tv+Tw,Tw)=diag(T,T)p(v,w). Applying synthesis to either coefficient family gives the same corner value. | A nonidentity frame-preserving map intertwines; injectivity identifies coefficients. | none |
| 5.6, extraction error | G and the nonzero-c setup above | Bill bounds 90531968 and 185075280000; twice these equal P²=181063936 and 370150560000. Self-comparison with T=S,U=St gives actual error-space dimensions 0,0. | One combined map pays 1/N. | none |
| 5.7 | Split extension and product frames on G² | Memory dimensions D,2D,D; middle kernel and first image both D. Query ranks D,2D,D satisfy 2D=D+D. | Glued frame and tuple exactness fit. | none |
| 6.1 | Scalar tuple operators 1,2 on k; spectator k³ | On (3,4), swap after diag(1,2) and diag(2,1) after swap both give (8,3). For k→k²→k with spectator, dimensions are 1,5,4 and kernel/image dimensions 1,1. | Directions and spectator placement agree. | none |
| 6.2 | Two singleton descent witnesses; zero-only repertoire | Combined witness size 1+1=2, error e+0=e. The zero-only repertoire generates only dimension 0; allowing an empty witness would falsely yield a dimension-1 tuple. | Quantifier order and nonemptiness matter. | none |
| 6.3 | Split iterations of 1,2,3 copies of G | Descending witness sizes 1,2,3; memory dimensions D,2D,3D; each splitting step adds 0 error. | No extra field hypothesis or repeated charge. | none |
| 6.4 | G and G² over 𝔽₄, iterations n=1,2,3 | Query counts 2,3<4, output dimensions D,2D; root comparison costs 1/2 for every n and subsequent descent costs 0. | All extractor clauses fit the construction. | none |
| 6.5 | e=1/4,N=2; I empty or nonempty | Product and nonempty reverse-copy conclusions have error 1/4+1/2=3/4. Empty-copy output has dimension 0 while E(G) has dimension D>0. | Exactly one increment; reverse empty case excluded. | none |
| Proposed §7.11 | A=ℤ/9; M=ℤ/3,A⊕ℤ/3,A² | Lengths 1,3,4 against generator bounds 2,4,4; kernel lengths 1,1,0. Over ℤ, ∞=2∞ with nonzero torsion. For 𝔽₄/𝔽₂, length 1 differs from dimension 2. | Equality test and necessary hypotheses agree. | deliver unit, R01 |
| Proposed §2.5 | A_(3,2), ideal (x²,t), free rank 2 | Outside exponents (0,0),(1,0); reflected annihilator span{x²t,xt}, dimension 2. Tests give f₀₀=f₁₀=0, ideal dimension 4=6−2. Free-rank-two quotient dimension 4=2·2. | Both annihilator and membership directions agree. | deliver unit, R01 |
| Proposed §2.5, boundaries | Zero/unit ideal, no variables, exponent 0, ideal (x−t) in A_(2,2) | Ann(0)=A, Ann(A)=0; no variables gives K and dimension 1. Exponent 0 gives the zero ring. Ann(x−t)=span{x+t,xt} has dimension 2, but its box monomials span only dimension 1, also in characteristic 2. | Positive exponents and monomial generation are essential. | none |

The reflected-support and common-kernel identities were also enumerated on every upward-closed monomial subset of boxes (), (1), (2,3), (3,2), (1,4), (2,2,2): respectively 2,2,10,10,5,20 ideals, 49 total, with zero mismatches. These finite checks support, rather than replace, the coefficient argument. In the zero ring every proposed generating family is a basis of the zero module, and both lengths are 0; with n=0 the bound also reads 0=0.

### Pinned declarations and duplication audit

The manifest pins remain Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations and relevant hypotheses were opened at those pins. Paths in this table are relative to the named library.

| file and line | declarations | verified use |
|---|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean:33,90 | `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `Submodule.exists_forall_notMem_of_forall_ne_top` | Strict-cardinality avoidance needs no finite-dimensional ambient space; second form assumes an infinite field. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89 | `Submodule.exists_linearEquiv_restrict_eq` | Extends an equivalence of finite-dimensional subspaces. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38; Mathlib/LinearAlgebra/Dimension/Free.lean:260 | `LinearMap.quotKerEquivRange`, `LinearEquiv.ofFinrankEq` | Quotient-range comparison and equal finite ranks. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173,204 | `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` | Finite-dimensional rank–nullity and bijectivity. |
| Mathlib/Algebra/Module/Projective.lean:106; Mathlib/LinearAlgebra/Basis/VectorSpace.lean:240 | `LinearMap.exists_rightInverse_of_surjective`, `LinearMap.exists_leftInverse_of_injective` | Linear splittings; projectivity is available over a field. |
| Mathlib/Algebra/MvPolynomial/Eval.lean:576; Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean:760; Mathlib/Algebra/Module/RingHom.lean:57 | `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin`, `Module.compHom` | Evaluate in the commutative subalgebra generated by x,t and restrict scalars. No commutativity of the whole endomorphism ring is assumed. |
| Mathlib/LinearAlgebra/Prod.lean:655,683,841; Mathlib/LinearAlgebra/Pi.lean:505 | `LinearEquiv.prodComm`, `LinearEquiv.prodAssoc`, `LinearEquiv.prodUnique`, `LinearEquiv.sumArrowLequivProdArrow` | Coordinatewise isomorphisms; the zero factor satisfies the required unique-type assumption. |
| Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | `Module.finrank` | Defined as `Cardinal.toNat (Module.rank R M)`; this definition does not assert finiteness. README line 24 explicitly provides it whenever dimensions are used. |
| Mathlib/RingTheory/Length.lean:47,168,245,271,292 | `Module.length_eq_zero_iff`, `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank` | Exact additivity, zero-kernel criterion, free-module formulas and finite-dimensional field comparison. Finite length permits cancellation. |
| Mathlib/RingTheory/LocalRing/Module.lean:68; Mathlib/RingTheory/LocalRing/Length.lean:55 | `IsLocalRing.map_mkQ_eq_top`, `IsLocalRing.length_restrictScalars` | Nakayama lifting and the residue-extension factor. The algebra form uses factor 1. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean:44; Mathlib/RingTheory/MvPolynomial/Basic.lean:201 | `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials` | Membership by monomial support and the polynomial basis. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39 | `Submodule.exists_isCompl_isCompl_of_finrank_eq` | Two equal-dimensional subspaces over a division ring, not an arbitrary finite family. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183 | `MonomialOrder.IsGroebnerBasis.basisQuotient` | Standard-monomial quotient basis with Gröbner and unit-leading-coefficient hypotheses; no reflected-annihilator conclusion. |
| TauCeti/RingTheory/Length/Free.lean:23,41 | `Module.length_eq_rank_mul_length_of_free`, `Module.toNat_length_eq_finrank_mul_of_free` | Restriction-of-scalars formulas assuming freeness, not the numerical converse for specified generators. |

Object searches covered main, the indexed open heads using `roadmaps grep` and `roadmaps show`, the board packages and the pinned libraries. Common subspace complements were distinguished from subgroup complements; equal-kernel transport from group quotients and inner-product comparisons; annihilators of ideals inside a ring from annihilators of monomial spans in a linear dual. No second owner of the full family-complement, equal-kernel transport or code/frame/extractor theory was located. The general length and truncated-monomial results retain their designated main-roadmap owners in R01.

Part I's actual earlier board design is `packages/RankTestsAndBlockApproximation/design/README.md`: §1.1 at line 36 supplies tuples, maps, exact sequences and products; §1.2 at line 56 supplies nearness, including symmetry and non-invariant comparison subspaces; §1.3 at line 78 supplies all five approximation rules. Its product compatibility does not state the additional spectator and disjoint-copy identities of Part II §6.1. Part I occurs at line 513 of the merge order.

I read the scope and relevant objects of both closest roadmaps: PlanarPricesInPositiveCharacteristic at PR #7654, `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md`, and MultivariateSignDetermination on main, `TauCetiRoadmap/MultivariateSignDetermination/README.md`, especially §1.2, line 61, and Scope and ownership, line 273. The former owns positive-characteristic planar prices and crossing obstructions, not corners or code extraction. The latter uses standard-monomial boxes for finite-algebra sign determination, not reflected annihilators. The results/headings closest list is empty. No dropped citation, conflicting change of this roadmap, or second copy on main was identified.

Other nearby passages checked were BabaiInvariantGroups PR #7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md` §4.1, line 260 (finite-group complements); LieGroupoidsPoisson on main, `TauCetiRoadmap/LieGroupoidsPoisson/README.md` §G0.4, line 352 (two real subspaces); and JetSchemesAndArcSpaces on main, `TauCetiRoadmap/JetSchemesAndArcSpaces/README.md` §0.1, line 100 (one-variable truncations over general rings). None supplies the new general statements. The designated suppliers' existing layer boundaries and freeness subject were read directly, rather than inferred from the absence of a search hit.

Overlap check: read PlanarPricesInPositiveCharacteristic and MultivariateSignDetermination, the complete three closest-roadmap lists. No code/frame object is shared with the former. The standard-monomial quotient basis shared with the latter belongs to pinned Tau Ceti/GroebnerGeometry; sign determination belongs to MultivariateSignDetermination; reflected monomial annihilators belong to the proposed ZeroDimensionalIdeals §2.5; extraction belongs to this roadmap.

### Supplier citations and order

Every cross-roadmap needs citation was resolved again. Grouped ranges below contain only individually opened sections. The repeated Dependencies and contract citations use the same contents.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Basis and locality; R01. |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | no delivered unit | intended text does | Length criterion and local algebra form; R01. |
| 2.3 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Truncated-ring dimension; R01. |
| 2.4 | ZeroDimensionalIdeals §2.5 | no delivered unit | intended text does | Quotient bases and reflected membership tests; R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Tuple carrier and maps. |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | Tuples, nearness and all five approximation rules. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Tuple on the fixed alphabet. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Intertwining maps. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | board line 56 | yes | Ambient equivalence and common subspace, without invariance. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Exact sequences and product tuples. |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | board lines 36,56 | yes | Coordinatewise operators and isomorphism/nearness composition. |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | board lines 36,78 | yes | Spectators, splitting, isomorphism transport and nonempty copies. |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | Near rule after one comparison. |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | Symmetry, products and reverse-copy descent. |
| Conventions and contracts | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | Arbitrary real error and the zero tuple at every error. |
| Addition placement | DeformationAndDerivedPatchingAlgebra §7.5 | main line 1442 | yes, as context | Local freeness is its subject, but it does not state the proposed finite-length converse. |

The proposed units derive from the pinned declarations listed above. Their problem is delivery, not a false algebraic statement. All internal needs and dependency paragraphs were read: no section cycle, upward supplier, forbidden supplier or additional unowned prerequisite was found. Supplier references use full roadmap names and section signs. The planned jet consumers are not prerequisites; `packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`, lines 91 and 242, records the manuscript joint J7 and frames, rather than supplying a code interface.

The dependency check output was:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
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
sections: 19 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The four unresolved addition citations are R01. The other fifteen refer to the earlier board design of Part I, resolved in the table. No UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED line appears.

### Headlines, signatures and downstream use

The overview has four headline groups: free corners and arbitrary staircase dimensions (§§2.3–2.4); goodness from layering and stability under extensions, finite products and iteration (§§4.1–4.4); extraction and approximation consequences (§§6.4–6.5); and finite-family common complements (§1.1). The Formal statements paragraph plans signatures for §§1.1, 2.4, 4.1–4.4 and 6.4–6.5. This design deliverable has no `Suggested.lean`. Completed signature coverage, retained hypotheses, imports, and the one-tactic probe of every sorried theorem cannot be checked on a nonexistent package file. No padding or missing-signature finding is manufactured at the design stage. The free-corner headline and the restriction to simple definitions needed for the extraction theorem remain checks for the actual companion file.

Elaboration: **not available (this lane does not elaborate)**. No Lean command, binder-retention probe or external-source build was run. There is no claim of a passing build or of `sorry` being the only warning. The README's cited backticked library declarations were opened at the pins; its planned names are not treated as an implemented local API. There is no metadata file in this design on which to assess a core key.

Downstream use: goodness and its stability, 7 clauses: setup and budgets → §3.1; laws, size and simultaneous interpolation → §3.2; free corners → §§2.1–2.3 and the missing supplier deliveries in R01; layer-to-good implication → §4.1; extensions with middle laws → §§3.3 and 4.2; finite products with summed rank → §4.3; positive iteration with multiplied rank → §§3.3 and 4.4.

Downstream use: existence of a five-clause extractor, 9 clauses: field/setup with #k≥2d → §§1.1, 3.1 and 5.3; good-rank input → §3.2; tuple/nearness/approximation language → RankTestsAndBlockApproximation §§1.1–1.3; map on all codes → §6.4's chosen-frame/zero definition; dimension rP² → §§5.2–5.4; framing → §§3.4 and 5.4; agreement comparison → §5.6; products of good codes → §§4.3, 5.7 and 6.1; descent for every repertoire and real error through positive iteration → §§6.2–6.4. The corner route still needs R01's deliveries; no further clause gap was found.

Downstream use: arbitrary-extractor consequences, 6 clauses: supplied extractor over any field → §3.5; good inputs and site-injective morphism → §§3.2–3.4; near conclusion → §6.5(a); finite-product approximation at common error e → §6.5(b) and RankTestsAndBlockApproximation §1.3; forward copies including empty index → §6.5(c); reverse copies with finite nonempty index and exactly one added 1/N → §6.5(c) and RankTestsAndBlockApproximation §§1.2–1.3.

These are mathematical interface checks against the README and available suppliers, not elaboration results. The planned sheaf and jet applications remain distinguished from available supplier interfaces.

### Source independence and scope

I compared the 15 seeded passages, five further passages (§§2.3, 2.4, 3.2, 5.3 and 5.6), and six manuscript-comparison entries with the located source texts: 26 passages across two source keys. No copied prose, translated passage, source table, figure, exercise list or numerical dataset was found. Standard terminology, formulas and declaration names were distinguished from copied expression. There is no companion Lean file on which to assess identical-name/binder reuse.

OAI26lib supplies all 28 numbered-target Locator paragraphs. Its module partition does not map one-to-one onto these six layers: general linear algebra and corner algebra precede the code interface; goodness precedes frames; descent finishes the construction. The needs force §3.2 after §2.3, §4.2 after §3.3, §5.7 after §§4.2–4.3, and §6.4 after §§5.6–5.7 and §6.3. OAI26TCD's contents, lines 324–342, place §11 inside a larger geometric construction; that sequence is not reproduced here.

The subject is algebra and linear algebra, starting at native vector spaces, module length and polynomial quotients. The inspected sources are OpenAI's 2026 formal repository and unrefereed preprint, with no refereed venue asserted for either. Maintainers' decision 1 covers the code/frame/extraction theory carried by that formal development and its role in the Tate-conjecture work. The finite-field existence headline is expressly absent from it: README lines 535 and 725 identify the extension, while OAI26lib `Good.frame` and `extractor` assume an infinite field. No inspected refereed source carries that added headline. The available identity information does not establish a personal-authorship match with the other operator.

Source independence: 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs; its module organisation and OAI26TCD's contents were compared with the dependency-driven layers and found independent.

Research link: OpenAI's 2026 formal code/frame/extraction theory accompanies its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, without identifying their different interfaces.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; decision 1 covers their carried theory. The finite-field frame/extractor headline is explicitly absent from that development, and no refereed source for it was established in the inspected materials. Its mathematical route checks; the additional headline's scope qualification remains for the maintainers.

## Not verifiable

- Lean elaboration, `#check @name`, import validation, completed headline coverage and one-tactic probes: not available in this lane; the design has no `Suggested.lean`.
- The external formal library was read as text, not built against its own toolchain. This report verifies located signatures and mathematical routes, not external compilation.
- Detailed interfaces for the planned TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII consumers do not exist in the available main/open/board inventory. The wording correctly describes them as planned names.
- No refereed source carrying the added finite-field extractor headline was established from the inspected materials. This is a human scope question, not a mathematical finding or a request to weaken the statement.
- A match between the other operator's identity and a source author could not be established from the supplied information; both works identify OpenAI as author.

Automatic checks set aside as false positives: the fifteen section-check lines saying that no roadmap named RankTestsAndBlockApproximation exists, at README lines 327, 346, 565, 585, 608, 632, 666, 692, 727 and 749. Its earlier board design supplies §§1.1–1.3 at lines 36, 56 and 78. The four unresolved addition citations at lines 137, 177 and 203 are not set aside.

## Source issues

- none

## For the human reviewers

- README §6.4's finite-field extractor headline extends OAI26lib's infinite-field theorem. Decision 1 covers the formal source's carried theory; no inspected refereed source establishes scope qualification for this additional headline.
- The repair disputes design-stage permission to deliver supplier additions. README lines 137, 177 and 203 still cite absent sections. The review's no-gap rule keeps R01 open; please settle the staging conflict before another identical repair round.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "c4170609eeac6ef4c8f65594ae352c7cc1b58889", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~9", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
