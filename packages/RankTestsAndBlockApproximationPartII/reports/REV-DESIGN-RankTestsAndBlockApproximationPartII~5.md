<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7906103384 -->
Review (codex) of 2623937

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra, built on native formalised modules. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. Finite-field extraction is explicitly absent from that formal source, and no refereed source for the extension was established in the inspected texts. Its mathematical route checks; this additional headline's scope qualification remains for the maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 28 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 30 of 30 numbered-section Locator paragraphs, with OAI26TCD additionally used in the manuscript comparison; its module organisation and the manuscript contents were compared: independent and dependency-driven.

**Research link:** OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, not on equality of their formulations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two general algebra results remain in the consumer although their identified owners are active roadmaps on main.

   A reader looking in the stated owners still cannot find the general results, and the design assigns ownership in two places. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, §1.3, line 113, says, “This statement belongs at the end of DeformationAndDerivedPatchingAlgebra Layer 7”; §1.4, line 142, says, “This statement belongs at the end of ZeroDimensionalIdeals Layer 2”. The ownership list at lines 828–834 nevertheless includes both among this roadmap's own statements. These are general finite-length freeness and truncated-polynomial monomial-annihilator statements, not formulations special to codes. Both named suppliers are active roadmaps on main: `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`, §7.5, line 1442, has other local freeness criteria and its Layer 7 ends with §7.10, line 1566; `TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, Layer 2, line 199, ends with §2.4, line 285. Neither states these results. Neither is a completed or still-open supplier for which the local-placement exception applies.

   Re-raised: F01. The repair does remove the missing citations and supplies valid proofs from pinned inputs; that part is repaired. Its delivery explanation does not establish an exception to the more specific ownership rule: an active supplier on main receives a general addition, while a local statement is the alternative for a consumer-specific result or a completed/open supplier. The smallest repair is to stage these same two units as supplier additions at the ends of the named layers, and make the consumer's uses and supplier contracts cite those units. Preserve the statements, routes and Checks. The computations below already validate the proposed unit texts: over the dual numbers the length comparisons are 1 < 2, 3 < 4 and 4 = 4, and in the two-variable square-zero box the annihilators of (x,t) and (x) have dimensions 1 and 2. This finding asks for ownership and delivery to agree, not a change to that mathematics.

**Summary.** Possibly out of scope: the finite-field extraction extension is not carried by the cited formal development or an established refereed source. The repaired algebra statements are mathematically sound, and the former unresolved prerequisites now have statements, but placing them in this consumer conflicts with their expressly identified active suppliers on main. There is one blocking finding, one small correction and no format notes. The scope question is separate from the verdict; the maintainers' decision covers the theory actually carried by the OpenAI development.

## C01 — Three boundary examples are still presented as tests in the plan.

The README now correctly says of the identity and zero-subset examples in §5.5, line 643, “Every candidate family of operators passes them, so they do not test the comparison.” Section 6.5 similarly labels its identity example as a boundary case. In `packages/RankTestsAndBlockApproximationPartII/design/plan.json`, lines 1108–1115 and 1437–1439, the corresponding entries remain unqualified members of `tests`. Their conclusions are respectively the identity map, 0 = 0, and a tuple being (1/N)-near itself; replacing the intended operators by arbitrary operators leaves all three true. Carry the README's nondiscriminating-boundary designation into these plan entries so that they are not counted as evidence distinguishing the construction. Keep the examples in the README.

## Verified sound

### Repair verification and extent of this review

The preceding review had one blocking finding. It is **partly repaired**: the prior missing supplier statements are now explicit §§1.3–1.4, and §§2.1, 2.3 and 2.4 cite them. The repaired §2.3 route says, “This is the length test for freeness (1.3), for the local k-algebra A_(m,B) of 1.4, whose length over itself is its dimension mB.” Its needs include “1.3, 1.4, 2.1, 2.2”. Section 1.4 now explicitly states that “the annihilator of 𝔞 is spanned by the x^(e−1−a) with a ∈ N(𝔞)”. These supply the mathematics previously absent. The remaining ownership problem is R01. The plan has zero gap entries; searches of the revised statements and contracts found no surviving citation to an absent proposed supplier section. The earlier nondiscriminating-example issue is repaired in the README, with the plan discrepancy recorded as C01.

I read all 30 current numbered sections, the plan and manifest, and checked the changed passages and their consequences in §§2.1–2.4. The 15 seeded source targets were reopened. For unchanged, unsampled material I used the preceding review only where it recorded computed values, supplementing it with the computations below; a generic assertion of soundness was not used as evidence. There were no maintainer notes to verify. No design, plan or source entry was changed by this review.

The plan has 30 targets and 73 test entries. The mathematical statements retain general fields, arbitrary staircases, arbitrary tail parameters, and the stated degenerate cases. No executable algorithm, route-specific prime restriction, copied source passage, or new second copy of a roadmap on main was found. All numbered sections have needs. There is no `Suggested.lean` in this design deliverable, so there is no actual Lean declaration to certify for imports, padding, captured variables or elaboration.

### Seeded locators and their hypotheses

OAI26lib is cited at commit 25d68c0, using its own file and declaration names. It has no printed page numbering; the line references below identify the inspected extraction, not published-page substitutes. OAI26TCD was checked against its printed pages. No locator was marked unverified by the author. All 15 seeded targets were readable.

| target | source opened | comparison and result |
|---|---|---|
| 1.2 Transport along equal kernels | OAI26lib, Extraction/Near.lean, `gauge`, lines 34–50 | Arbitrary source space; equal kernels and equal finite target dimensions. The roadmap retains both hypotheses and does not assert uniqueness. |
| 1.3 The length test for freeness | OAI26lib, Extraction/Corner.lean, `Full.head`, lines 86–99 | The source supplies only the positive two-variable corner case. The locator explicitly says so. The general finite-length statement is instead derived from the seven pinned inputs listed below; no general theorem is attributed to the source. |
| 2.1 Corners, laws and size | OAI26lib, Codes.lean, lines 39–91; Extraction/Corner.lean, lines 41–50, 224–249, 257–290 | Bare corners, laws, finite-dimensional size, quotients and coarse operations agree. A module structure requires the laws; zero exponents force J = 0. |
| 2.5 Coarse corners | OAI26lib, Extraction/Corner.lean, lines 237–249 | The source has finite J and V, coarse nilpotence, surjectivity on the coarse head and the dimension equality. These are all present. |
| 3.1 Setups and allowed families | OAI26lib, Codes.lean, lines 15–37 and 99–102; Extraction/Taper.lean, lines 27–56 | The bounds on d,h,L,N,b and the cutoff budget agree. Natural subtraction is interpreted as truncated subtraction. |
| 3.2 Codes, layering and goodness | OAI26lib, Codes.lean, lines 112–132; Extraction/Strips.lean, lines 29–32 | Size includes the corner laws and section-space bound. Goodness means simultaneous interpolation for every allowed family, not separate surjectivity at each site. |
| 3.5 Extractors | OAI26lib, Codes.lean, lines 199–223 | All five interface clauses are present: dimension, framing, agreement, finite products and descent. The map is on all codes; its guarantees have goodness hypotheses. |
| 4.1 Goodness from layers | OAI26lib, Extraction/Proof.lean, lines 113–133 | The descending correction uses subtraction. Size and layering are both required; all allowed families are covered. |
| 4.3 Direct sums and finite products | OAI26lib, Extraction/Sum.lean, lines 26–81 and 126–160; Codes.lean, lines 279–281 | The sum is assembled by a bijection from the finite direct sum. Good ranks add; empty products and copies are included. |
| 5.1 Sides, weights and strips | OAI26lib, Extraction/Taper.lean, lines 58–156 | The distinguished root, two payer conventions, weights, credit and taper match. The budget includes c and uses the stated natural-number bounds. |
| 5.2 Blank spaces, strip spaces and queries | OAI26lib, Extraction/Strips.lean, lines 36–199 | Strip space is the external sum, followed by its total map. The dimension estimates, root memory, weight-zero surjectivity, low-letter vanishing and naturality match the source. |
| 5.5 Comparison and functoriality | OAI26lib, Extraction/Frame.lean, lines 151–183 | The comparison map p need not be linear; the site maps are linear and the stated monomial-relation tests are necessary. The functorial conclusion assumes preservation of the chosen frame spaces. |
| 5.6 Agreement gives near tuples | OAI26lib, Extraction/Near.lean, lines 67–97, 105–128, 132–243 | Equal relation kernels produce gauges; the memory comparison and one error bill yield 1/N-nearness. The roadmap does not charge that bill once per letter. |
| 6.1 Isomorphisms of products of tuples | OAI26lib, Extraction/Proof.lean, lines 31–82 | Product rearrangements and the spectator exact sequence have the indicated directions. The added spectator enters the middle and right terms, not the kernel. |
| 6.3 Descent of frames | OAI26lib, Extraction/Proof.lean, lines 140–150 | A supplied frame descends through a positive iterated extension over any field. Infinite-field existence is not silently required by this statement. |

Additional source checks covered §1.1, the new §1.4, §§2.2–2.4, frame existence §5.3 and extraction §6.4. In Extraction/Frame.lean, lines 33–75, the simultaneous-complement argument is over an infinite field and a finite-dimensional ambient space. The roadmap identifies its stronger finite-field/common-source statement as a new derivation. Extraction/Proof.lean, lines 153–187, likewise constructs the extractor under the infinite-field assumption; this is the scope distinction reported to the humans below.

The manuscript comparison was checked at OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, p. 54; Definitions 11.4–11.5 and Lemma 11.6, p. 55. The manuscript uses an algebraic closure, a tuple read from two frame maps and a Zariski-closure reduction relation. The README correctly distinguishes those from its sites, letter indexing, nearness and repertoire approximability. The manuscript is not used as a supplier of the different formal statement.

### Adversarial computations

For the nonzero code tests, use d = 2, c = 0, h = 1, L = 14, N = 1 and b = 58. Thus P = m = 3364, B = 47096, s = 23548 and D = P² = 11316496. At four distinct scalars α_σ over ℚ or 𝔽₄, take sections ⊕_(j<m) k[z]_(<2(s−j)) and evaluation Σ_j x^j f_j(α_σ+t) into A_(m,B). For every allowed family, the distinct powers (z−α_σ)^κ_σ(j) are pairwise coprime and their total degree is at most 2(s−j). Polynomial remainders therefore give the required simultaneous interpolation. This is a nonzero good rank-one test object: dim S = 147117812 and dim J = 158430944. The large numbers below are direct evaluations of the formulas, not enumeration of spaces of those dimensions.

The monomial check separately enumerated all upward-closed exponent subsets in nine small boxes, using truncated monomial multiplication. There are 117 ideals: 2, 2, 3, 4, 6, 10, 20, 20 and 50 for exponents (), (1), (2), (3), (2,2), (2,3), (3,3), (2,2,2), (3,2,2), respectively. In each, both the annihilator's exponent set and the common-kernel exponent set were compared with the claimed sets, not just their dimensions. Multiplication by a fixed monomial has distinct surviving monomial images, so these checks are independent of characteristic.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 common complements | Three maps on 𝔽₂²; x,y,x+y on 𝔽₄² | Over 𝔽₂ every line is one of the three kernels, so one restriction has rank 0 instead of 1. Over 𝔽₄ take U = k(1,α), α² = α+1: values 1,α,1+α are all nonzero, giving ranks 1,1,1; 3 < 4. | The cardinality hypothesis separates failure from success. | none |
| 1.1 empty family | I = ∅ | U = 0; there are 0 restriction conditions. | Valid existential boundary case. | none |
| 1.2 transport | Constant-coefficient maps on k[z] to the two axes of k²; targets k and k² | First pair has both kernels (z), and coordinate swap sends α(1) to β(1) = (0,1). The unequal-target example has kernels 0,0 but target dimensions 1,2. | Equality of kernels alone does not remove equal-dimension hypothesis. | none |
| 1.3 bound and local equality | A = k[ε]/ε²; M = k, A×k, A²,0 | Lengths 1,3,4,0 versus n·length A = 2,4,4,0; presentation-kernel lengths 1,1,0,0. Residue generator numbers 1,2,2,0. | Equality exactly in the free cases, and for a basis of the specified presentation. | R01 concerns location only |
| 1.3 hypotheses and boundaries | ℤ×ℤ/2; 𝔽₄ over 𝔽₂; zero ring | ∞ = 2∞ but 2(0,1) = 0; residue example has length 1 versus dimension 2; zero ring gives 0 = n·0 and every indexed zero family is a basis. | Finite length and residue degree 1 are needed; zero-ring claim is correct. | none |
| 1.4 basis, locality | No variables; e=(2,2); e=(2,0) | Dimensions 1 = empty product, 4 = 2·2, 0 = 2·0. In the middle example (x,t)³ = 0; in the last, 1 = 0. | Positive exponents ensure nonzero local algebra; empty variables give k. | R01 concerns location only |
| 1.4 annihilator and common-kernel test | Ideals (x,t),(x),0,A in A_(2,2) | Quotient dimensions 1,2,4,0 equal annihilator dimensions 1,2,4,0; reflected tests have common-kernel dimensions 3,2,0,4, exactly the ideal dimensions. For A² these kernel dimensions double to 6,4,0,8. | Both directions, both extremes and free-module form hold. | none |
| 1.4 monomial requirement | Ideal (x−t), over ℚ and characteristic 2 | Ideal dimension 2; annihilator span{x+t,xt} dimension 2, but its span of contained monomials has dimension 1. | The monomial hypothesis is essential. | none |
| 2.1 laws and zero exponents | Regular A_(2,2); m=0 | On the regular corner x²=t²=0 and head dimension 1; m=0 gives x⁰=id=0 and dim J=0. | Laws carry the module action and force the zero boundary. | none |
| 2.3 free corner | J=A_(2,2), r=1; J=k as negative control | Regular: dim J=4=rmB, head dimension 1, synthesis rank 4. Residue module: dim J=1≠4 and length 1<4. | The dimension assumption excludes the smaller nonfree module. | none |
| 2.4 arbitrary staircase | (m,B,κ)=(2,2,(0,1)), (2,2,(1,0)), (2,3,(3,1)), (2,3,(8,7)) | Hulls (0,0),(1,0),(3,1),(3,3); quotient dimensions 0,1,4,6 equal hull sums 0,1,4,6. The first raw sum would be 1, falsely. | Antitone hull and truncation are necessary. | none |
| 2.4 tails | m=2,B=3,n=0,1,2,3,4 | Quotient dimensions 0,1,4,6,6 equal min(n,2)min(n,3). | Out-of-range and zero parameters agree. | none |
| 2.5 coarse synthesis | A_(4,4), P=2, a=b=2, V=span{1,x,t,xt}; P=0 | The 4 coarse translates of 4 basis vectors give 16 distinct monomials: 16=2·2·4. At P=0 the laws force J=0 and both dimensions are 0. | Synthesis and its boundary agree. | none |
| 3.1 setup; 3.2 goodness | Nonzero model above; zero code; S=0 with nonzero regular corners | b=58=2(1+2·14), mB=158430944; cutoff 1 at Y₀ has target dimension 3364. Model interpolation rank 3364; S=0 has rank 0; zero code has 0→0 surjective and rank 0. | Goodness distinguishes the empty section-space impostor. | none |
| 3.2 laws in size | Identity endomorphisms on the nonzero corner space | Rank x^m = 158430944, whereas the required zero map has rank 0. | A dimension-only definition of size is excluded. | none |
| 3.4 frames and agreement | Nonzero model and S′=0; self-agreement | Memory dimension D=11316496; two low letters at h=1 are zero. S′=0 has codimension 147117812>1; self-agreement has codimension 0≤1 and equal relation kernels. | Agreement is not automatic for arbitrary section subspaces. | none |
| 3.5 extractor | Zero-output candidate on the good model | Required dimension 11316496, candidate dimension 0. | Dimension clause excludes the trivial extractor. | none |
| 4.1 subtraction in layering | u=1+x, correction u′=x in k[x]/x² over ℚ | u−u′=1 and error x−x=0; u+u′=1+2x has error 2x≠0. At final layer x^m=0. | Sign and termination agree. | none |
| 4.2 extensions | Split extension of two model codes; A_(2m,B) as wrong middle corner | Memory dimensions D,2D,D; image and kernel dimensions D. The wrong middle has rank x^m=mB>0 instead of 0. | Middle laws cannot be inferred merely from end laws. | none |
| 4.3 sums; 4.4 iteration | 0,1,2 copies; iterations n=1,2 | Ranks 0,1,2 and corner dimensions 0,158430944,316861888; positive iterations have ranks 1,2 and memories D,2D. | Empty product and positive-iteration conventions fit. | none |
| 5.1 weights and strip budget | H,a=0 and V,a=1,j=0 in model | Cutoffs [40310,6728,0,0] and [58,58,58,46864]; each sum plus taper 58 equals 47096=d·s. Weight-zero query counts are 2 and 3. | Both payer conventions give the exact budget. | none |
| 5.1 natural subtraction | d=3,c=1,h=2,L=24,N=2,b=1740 | P=3027600; at j=P−1,P,P+1,P+b−1,P+b the taper is 1740,1740,1739,1,0. Corresponding strip budgets including taper+c are 63579603,63579600,63579597,63574383,63574380, equal to d(s−j). Taper sum 5269538670≤5271051600. | Breakpoints and nonzero c pass. | none |
| 5.2 blanks, strips, queries | Model; one cutoff at Y₀ | Blank dimension 147114448 plus target 3364 equals dim S=147117812. Memory D=11316496; strip bound D+58·3364=11511608. Model strip dimension D; weight-zero queries have rank D and kernel 0 after choosing a frame. | Rank–nullity and the external strip construction fit. | none |
| 5.3 field threshold | d=2,k=𝔽₄ | Query counts 2<4 and 3<4. | §1.1 applies at the claimed finite-field boundary. | none |
| 5.4 tuple of a frame | Model | Coarse synthesis source dimension hL·D=14·11316496=158430944=dim J; 28 letters, with the 2 letters below total degree h equal to 0. | Dimensions and low-letter normalisation agree. | none |
| 5.5 comparison | Zero morphism preserving frame spaces; identity and W={0} | Both operator composites under the zero memory map are 0; identity gives T(v)=T(v); W={0} gives 0=0. | Boundary claims true but last two do not distinguish operators. | C01 |
| 5.6 error budget | N=1,b=58; N=2,b=116, other parameters unchanged | First: bill=11316496=D and N·bill=D. Second: D=181063936, bill=90531968, N·bill=181063936=D. | One bill gives 1/N, without multiplying by the number of letters. | none |
| 5.7 exact memories | Split extension of model codes | D→2D→D has image dimension D=kernel dimension; sum of end dimensions 2D equals middle dimension. | Extension and direct-sum frame interfaces agree. | none |
| 6.1 products and spectator | Exact dimensions 1→2→1; spectator dimension 3; tuple dimension 2 and index sizes 1,2 | Spectator sequence dimensions 1→5→4, kernel=image=1. Product rearrangement dimensions 2·3=6=2+4. | Arrows and indexing preserve exactness and tuple dimensions. | none |
| 6.2 descent witness | Two induction witnesses of size 1; empty attempted witness | Combined witness has size 1+1=2, independent of repertoire and e; e is unchanged. Empty copies have dimension 0, whereas a nonzero tuple has dimension 1. | Fixed nonempty witness is necessary for copy descent. | none |
| 6.3 frame descent | Iterations of length 1 and 2 | Witness copy counts 1,2; memory dimensions D,2D; error increment 0. | Matches the positive iteration convention and supplied-frame hypothesis. | none |
| 6.4 extraction | The model over 𝔽₄, N=1 and N=2 | Query counts 2,3<4; output dimensions 11316496 and 181063936; final losses 1 and 1/2, independent of iteration length. | The numerical finite-field route fits the clauses. | scope question only |
| 6.5 consequences | Empty and two-element copy sets; identity | Copy dimensions 0 and 2D=22632992; reverse copy descent requires nonempty I. Identity has disagreement codimension 0≤D/N for every operator family. | Nonempty condition correct; identity nondiscriminating. | C01 |

### Pinned declarations and duplication by object

The plan's pins agree with the content manifest: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following are the library declarations opened, including their assumptions. Paths are relative to the named library. No claim is based on a newer library version.

| pinned file and line | declaration(s) and checked interface |
|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean:33,90 | `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`; `Submodule.exists_forall_notMem_of_forall_ne_top`. Field-cardinality avoidance; the ambient space need not be finite-dimensional. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89 | `Submodule.exists_linearEquiv_restrict_eq`; finite-dimensional subspace, without a finite-dimensional ambient-space requirement. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38 | `LinearMap.quotKerEquivRange`; quotient by the actual kernel and target the actual range. |
| Mathlib/LinearAlgebra/Dimension/Free.lean:260 | `LinearEquiv.ofFinrankEq`; finite free modules and the ambient rank assumptions, satisfied over the field. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173,204 | `LinearMap.finrank_range_add_finrank_ker`; `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`. The uses here have finite spaces and equal dimensions where required. |
| Mathlib/Algebra/Module/Projective.lean:106 | `LinearMap.exists_rightInverse_of_surjective`; projective target, satisfied for vector spaces. |
| Mathlib/LinearAlgebra/Basis/VectorSpace.lean:240 | `LinearMap.exists_leftInverse_of_injective`; injective linear map over the field. |
| Mathlib/Algebra/MvPolynomial/Eval.lean:576; Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean:760; Mathlib/Algebra/Module/RingHom.lean:57 | `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin`, `Module.compHom`. Pairwise commutation gives a commutative subalgebra before evaluation and restriction of the module action. |
| Mathlib/LinearAlgebra/Prod.lean:655,683,841; Mathlib/LinearAlgebra/Pi.lean:505 | `LinearEquiv.prodComm`, `LinearEquiv.prodAssoc`, `LinearEquiv.prodUnique`, `LinearEquiv.sumArrowLequivProdArrow`; these provide vector-space rearrangements, with tuple intertwining checked separately in §6.1. |
| Mathlib/RingTheory/Length.lean:30,47,168,245,271,292 | `Module.length`, `Module.length_eq_zero_iff`, `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank`. Length is extended-natural, not automatically a natural number. Cancellation in §1.3 uses the finite-length hypothesis. |
| Mathlib/RingTheory/LocalRing/Module.lean:68 | `IsLocalRing.map_mkQ_eq_top`; Nakayama requires finite generation, present in §1.3. |
| Mathlib/RingTheory/LocalRing/Length.lean:55 | `IsLocalRing.length_restrictScalars`; local homomorphism, local rings and compatible scalar tower. Residue degree 1 is explicitly retained in §1.3. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean:44; Mathlib/RingTheory/MvPolynomial/Basic.lean:201 | `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials`; membership is supportwise for monomial generators. Neither states the reflected annihilator theorem. |
| Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | `Module.finrank`; the roadmap's standing finite-dimensional convention is needed when using it as dimension. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39 | `Submodule.exists_isCompl_isCompl_of_finrank_eq`; two subspaces in a finite-dimensional space over a division ring. It is not the finite-family, cardinality-bounded theorem. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183 | `MonomialOrder.IsGroebnerBasis.basisQuotient`; standard monomials with the Gröbner-basis/unit-leading-coefficient hypotheses. This supplies the existing basis construction, not the annihilator or common-kernel test. |

The object searches covered main, the available open heads and board designs. They distinguished group complements from vector-space complements, the two-subspace theorem from the finite-family theorem, and one-variable jet rings from the several-variable monomial-annihilator statement. In particular, open pull request #7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md`, §4.1, line 260, treats complements of finite groups. `TauCetiRoadmap/LieGroupoidsPoisson/README.md`, §G0.4, lines 352–359, uses two equal-dimensional real subspaces. `TauCetiRoadmap/JetSchemesAndArcSpaces/README.md`, §0.1, line 100, treats one-variable truncated rings over a general base. None owns the new finite-family or reflected-annihilator theorem. No second owner of the code/frame/extractor construction was found in the accessible heads.

`TauCetiRoadmap/MultivariateSignDetermination/README.md`, §1.2, line 61, and its scope at line 273, concerns standard-monomial coordinate arithmetic, Hermite/Tarski forms and sign reconstruction. `TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, §§2.1–2.4 and scope at lines 683–719, concerns finite quotient algebras and multiplication maps. Standard-monomial bases are already supplied by pinned Tau Ceti; the README cites that fact. The additional annihilator theorem's placement is R01, rather than a claim that the existing basis itself is new. There was no confirmed second copy, dropped cited id, conflicting revision, or citation using an id available only in an unnamed open revision.

Overlap check: read MultivariateSignDetermination and ZeroDimensionalIdeals, the two entries across the three closest-roadmap lists; the open-vocabulary and result-heading lists were empty. Shared standard-monomial bases are owned by pinned Tau Ceti; the general monomial-annihilator addition is assigned to ZeroDimensionalIdeals Layer 2 by this design and is the subject of R01. No shared code/frame/extractor owner was found.

### Supplier citations and order

The base roadmap is present as a board design at `packages/RankTestsAndBlockApproximation/design/README.md`. I opened its §§1.1–1.3 at lines 36, 56 and 78. They provide tuples and exact sequences; nearness on one common, possibly non-invariant subspace; and the least approximation relation generated by five rules, respectively. Finite products include the empty family; descent from copies requires a nonempty index set. This matches the uses below. The base is earlier in the supplied merge order.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes, board design line 36 | yes | Tuple carrier, maps and framing target. |
| 3.5 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Tuples, products, copies and repertoires. |
| 3.5 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Nearness in the extractor clauses. |
| 3.5 | RankTestsAndBlockApproximation §1.3 | yes, line 78 | yes | Approximation and its error parameter. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Tuple on the memory space. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Intertwining maps of tuples. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Single common agreement subspace and nearness. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Products and exact sequences of tuples. |
| 6.1 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Product/copy carriers and spectator exact sequence. |
| 6.1 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Isomorphism implies zero-nearness. |
| 6.2 | RankTestsAndBlockApproximation §1.1 | yes, line 36 | yes | Fixed finite nonempty copy index and products. |
| 6.2 | RankTestsAndBlockApproximation §1.3 | yes, line 78 | yes | Induction on the five approximation rules. |
| 6.4 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Composition and symmetry of nearness. |
| 6.4 | RankTestsAndBlockApproximation §1.3 | yes, line 78 | yes | Descent and addition of the final error. |
| 6.5 | RankTestsAndBlockApproximation §1.2 | yes, line 56 | yes | Nearness under morphism agreement/products. |
| 6.5 | RankTestsAndBlockApproximation §1.3 | yes, line 78 | yes | Transfer of approximability and nonempty-copy descent. |
| 1.3 ownership prose | DeformationAndDerivedPatchingAlgebra Layer 7 | yes, main | not asserted as a prerequisite | Its existing §7.5 has different freeness criteria; R01. |
| 1.4 ownership prose | ZeroDimensionalIdeals Layer 2 | yes, main | not asserted as a prerequisite | Existing §§2.1–2.4 do not supply the annihilator result; R01. |

The dependency check returned:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 59 roadmaps, 206 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The section check returned:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:383: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:402: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:402: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:621: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:641: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:664: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:687: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:721: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:721: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:747: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:747: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:782: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:782: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:804: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:804: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 15 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 15 lines concern the same board-only base roadmap, whose actual sections are resolved in the table above. They are lookup false positives, not missing mathematical prerequisites. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line was emitted. All other internal needs, including the revised §§2.1–2.4, resolve. Reading the needs and dependencies found no singular-section list that loses an edge, no upward supplier citation and no cycle hidden by those false positives.

### Headline acceptance plan and downstream use

The overview names four headline families: common complements (§1.1), free corners and arbitrary staircase dimensions (§§2.3–2.4), goodness and its stability (§§4.1–4.4), and extraction (§6.4). Section 6.5 gives the promised approximation consequences. The formal-statements paragraph plans signatures for §§1.1, 2.4, 4.1–4.4, 6.4 and 6.5 and supporting definitions. This is a plan, not an inspected acceptance file. In particular, actual coverage of the free-corner implication in §2.3, the size of the supporting definitions, and the proposed restatement of Part I carriers cannot be certified without that file. No duplicate fully qualified Lean declaration has been introduced in the design files reviewed here.

The downstream-use check took the three central conclusions from the overview, not an inferred later application. The local providers in the first two lines below are mathematically stated; R01 still governs their placement.

Downstream use: free corners and staircase dimensions, 6 clauses: field and finite-dimensional carrier → Conventions and §2.1; commuting nilpotent action → §2.1; positive mB, size and head bound → §§2.1 and 2.3; freeness and every lifted head basis → §2.3 using §§1.3–1.4 and 2.2; arbitrary cutoff family and its antitone hull → §2.4; quotient dimension and opposite-monomial tests → §§1.4, 2.3(b) and 2.4.

Downstream use: goodness and stability, 6 clauses: setup inequalities and allowed families → §3.1; size, layering and goodness → §3.2; interpolation of all allowed cutoffs → §4.1; exact extensions with middle corner laws → §§3.3 and 4.2; finite sums/products with added ranks → §§3.3 and 4.3; positive iterated extensions and multiplied rank → §§3.3 and 4.4.

Downstream use: extraction and approximation transfer, 8 clauses: field cardinality and setup → §§1.1, 3.1 and 5.3; all-code map with guarantees on good codes → §§3.5 and 6.4; memory dimension and framing → §§3.4, 5.2 and 5.4; agreement implies 1/N-nearness → §5.6 and RankTestsAndBlockApproximation §1.2; finite-product comparison → §§4.3, 5.7 and 6.1; fixed nonempty descent witness → §6.2 and RankTestsAndBlockApproximation §1.3; iteration/frame descent → §§4.4 and 6.3; final error e+1/N and consequences → §§6.4–6.5 and RankTestsAndBlockApproximation §§1.2–1.3.

These provider chains specify quantifier order, positive iteration, arbitrary repertoire and a single final error loss. The common-complement statement also has a direct route at the pins: cardinality-bounded subspace avoidance followed by a finite-dimensional transversal construction; it does not depend on the missing future code carriers. No theorem was forced through an arbitrary Prop-valued stand-in in the files supplied.

### Wording, arrangement, research connection and scope

I compared the 15 sampled passages, seven further passages (§§1.1, 1.4, 2.2, 2.3, 2.4, 5.3 and 6.4), and six manuscript-comparison entries with the two source texts. The source formulas and standard mathematical names recur, but I found no copied sentence or clause-by-clause rewritten source prose, and no reused source figure, table or list of exercises. The code source is organised by Codes, Corner, Taper, Strips, Frame, Near, Extension, Sum and Proof modules. The roadmap instead groups the targets by the interfaces needed for goodness and extraction. In particular, §§2.1→2.3→2.4, §§3.1–3.3→4.1–4.4, §§5.1→5.2→5.3→5.4→5.6 and §§5.7→6.3→6.4 are forced by the stated needs. Neither those layers nor their scopes reproduce a run of the manuscript's contents, inspected at OAI26TCD lines 324–342.

The subject is algebra and linear algebra, close to the native module, finite-dimensional and polynomial APIs listed above. The source headers identify OpenAI's 2026 formal repository and its Tate-conjecture preprint, rather than a refereed journal or academic monograph. Decision 1 meets the publication, personal-mathematics and importance/fit concerns for the code/frame/extraction theory actually carried by that formal development. The inspected infinite-field existence declaration does not carry the strengthened finite-field existence headline; the README expressly acknowledges that distinction in §6.4. No refereed source for that extra generality was established in the two cited works. The explicit route and numerical tests support its mathematics, but do not by themselves establish the requested scope qualification. No identity of the roadmap author was supplied from which to draw a separate personal-authorship conclusion.

Source independence: 28 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 30 of 30 numbered-section Locator paragraphs, with OAI26TCD additionally used in the manuscript comparison; its module organisation and the manuscript contents were compared: independent and dependency-driven.

Research link: OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, not on equality of their formulations.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra, built on native formalised modules. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. Finite-field extraction is explicitly absent from that formal source, and no refereed source for the extension was established in the inspected texts. Its mathematical route checks; this additional headline's scope qualification remains for the maintainers.

## Not verifiable

- Lean elaboration: **not available (this lane does not elaborate; say so in the report)**. No `Suggested.lean` was supplied at this design stage. No one-tactic probe, `#check` signature capture, import check or Lean downstream probe was run, and no claim that `sorry` was the only warning is made. Those are package-stage checks, including explicit coverage of §2.3 and compliance of the planned Part I carrier restatements with the acceptance-file rules.
- The full intended consumers TwistedBundlesAndHermitianPencils, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields were not available as complete readable designs in the supplied board/open-head material. Their detailed integration claims remain unverified. They are consumers, not prerequisites; the downstream-use test above checks this roadmap's own promised conclusions and current suppliers.
- The actual licence text for the external formalisation was not independently inspected. The manifest/README identify Apache-2.0; this review found no copied formal declaration in a supplied Lean file because there is no such file yet.

Automatic checks set aside as false positives: all 15 section-check UNRESOLVED lines at README lines 383, 402 (two), 621, 641, 664, 687, 721 (two), 747 (two), 782 (two) and 804 (two). Each claims that RankTestsAndBlockApproximation does not exist; its board design §§1.1–1.3 was opened and supplies the cited content, as the supplier table records. No other automatic diagnostic was set aside.

## Source issues

- none

## For the human reviewers

- The finite-field headline in README §6.4, line 780, is explicitly beyond OAI26lib's infinite-field existence statement. Decision 1 covers the carried formal theory; a scope basis for this extra generality was not established in the cited works.
- OAI26lib is an external formalisation, recorded as Apache-2.0 in `sources.toml`. Its licence text was not independently inspected; no companion Lean file exists here to assess declaration-level reuse.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2623937f1141648d50e6f18334b871c5fd63ccf7", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~5", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
