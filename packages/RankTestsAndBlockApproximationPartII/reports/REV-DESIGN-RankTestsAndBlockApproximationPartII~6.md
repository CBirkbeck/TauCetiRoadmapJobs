<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7907486971 -->
Review (codex) of d6772fd

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. The finite-field extraction extension is explicitly absent from that formal source, and no refereed source for it was established in the cited texts. Its mathematical route checks; the additional headline's scope qualification remains for the maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs, with OAI26TCD additionally cited in the manuscript comparison; its module organisation and the manuscript contents were compared: independent and dependency-driven.

**Research link:** OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's comparison, not an identification of their different statements.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two supplier additions are still promises rather than delivered sections.

   An implementer following the new prerequisites cannot obtain the two general algebra results from their named owners. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the ownership paragraph, lines 783–785, says that this roadmap “adds each of them there as a new section at the end of a layer”; §§2.1, 2.3 and 2.4 consequently require ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11, at lines 137, 177 and 203. However, `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` still ends Layer 2's numbered units with §2.4, line 285, followed by Examples at line 309. `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` still ends Layer 7 with §7.10, line 1566, followed by Examples at line 1589. The package has neither `additions.json` nor the two addition units. Its `design/plan.json` instead introduces four `gap:` prerequisites at lines 118, 213–214 and 276 and two `gaps` records beginning at line 1353. Full mathematical statements in the consumer's supplier contracts, lines 844–870, do not install sections in those owners.

   Keep the ownership and mathematics now specified. Deliver the two units as `packages/RankTestsAndBlockApproximationPartII/additions/length-test-for-freeness.md` and `additions/monomial-ideals-of-truncated-polynomial-rings.md`, with their records in `additions.json`, at the stated layer endpoints; include the latter's supplier signature required by the supplier's existing practice. Replace the unresolved gap prerequisites with the delivered section references. The no-gap rule applies here too: postponing the units to a later package stage does not complete this repair. No mathematical weakening is needed: the length tests give 1 < 2, 3 < 4 and 4 = 4 over the dual numbers, and the reflected-annihilator and common-kernel equalities pass all 117 small monomial ideals tested below. Both proposed ids remain available on main, and the inspected open revision #3027 of DeformationAndDerivedPatchingAlgebra also ends Layer 7 at §7.10.

**Summary.** Possibly out of scope: the finite-field extraction extension is not carried by the cited formal development or an established refereed source. The mathematical statements and sampled proof routes checked below are sound, but the two supplier additions remain undelivered scheduling gaps. There is one P2 finding, no small corrections and no format notes; the scope question does not determine the verdict.

## Verified sound

### Previous findings and corrections

The preceding blocking finding F01 is **partly repaired**. Ownership is now unambiguous: the README says, “the length test for freeness over rings of finite length, with its local form, as DeformationAndDerivedPatchingAlgebra §7.11” (line 784), and assigns the monomial-ideal theorem to ZeroDimensionalIdeals §2.5 (line 785). The former local §§1.3–1.4 are no longer claimed as this roadmap's own work. The rewritten §2.3 route explicitly calls its argument “the length test for freeness of DeformationAndDerivedPatchingAlgebra §7.11” (line 172). The actual delivery remains incomplete, as R01 explains. This is not a request to undo the ownership correction or change either theorem.

The preceding small correction C01 is **repaired**. Section 5.5, line 587, says, “Every candidate family of operators passes them, so they do not test the comparison.” Section 6.5, line 755, similarly calls its identity example a boundary case. The corresponding plan entries are now under `boundaryCases`, at lines 974 and 1304. The same pattern was also corrected in §5.6, line 614, and its plan entry at line 1032: N = 1 is explicitly nondiscriminating. The plan has 28 targets, 60 tests, four boundary cases and two supplier-gap records. There were no previous format notes or maintainer notes requiring separate verification.

I read all 28 numbered sections, the two full supplier contracts, and the plan and manifest. I rechecked the changed ownership and prerequisite passages and searched for the repaired patterns elsewhere. For unchanged, unsampled material, the earlier review's explicit computed rows were used only as corroboration; the sampled targets, changed algebra statements and headline routes were reopened and recomputed below. No design, plan or manifest entry was changed.

The design retains arbitrary coefficient fields where its statements permit them, arbitrary staircases through the antitone hull, arbitrary tail parameters, and positive iteration with explicit middle-corner laws. No executable algorithm, good-prime restriction, sorry'd data, `set_option`, copied passage or second copy of this roadmap on main was found in the reviewed deliverables. The six layers have numbered units and explicit needs. There is no `Suggested.lean` or metadata file in this design deliverable.

### Seeded source verification

All 15 seeded targets were readable. No locator was explicitly marked unverified by the author. OAI26lib was read at commit 25d68c0 in the cached source-service texts, by module and declaration; it has no printed page numbers. Extraction line numbers below are evidence for this report, not replacement public locators. Both cited works already have manifest entries; no source fetch or manifest amendment was needed.

| target | source opened | hypotheses and support |
|---|---|---|
| 1.2 Transport along equal kernels | OAI26lib, Extraction/Near.lean, `gauge`, lines 34–50 | The source space is arbitrary; both targets are finite-dimensional with equal dimension, and the kernels agree. The extension is existential, not unique. |
| 2.3 Free corners and the opposite-monomial test | OAI26lib, Extraction/Corner.lean, `Full`, `Full.head`, `Laws.zero_coeff`, lines 80–128 | Positive mB, the laws, dimension and head bound are present. The source proves a bijective synthesis from a head lift; its proof works for every section. The separate coefficient test assumes bijective synthesis. The general length theorem is not attributed to this specialised source. |
| 3.2 Codes, layering and goodness | OAI26lib, Codes.lean, `Size`, `Layer`, `Good`, lines 112–132; Extraction/Strips.lean, `Good.full`, lines 29–32 | Size contains the laws and finite section bound. Layering and goodness quantify over all sites simultaneously and use the stated cutoff budgets. |
| 4.1 Goodness from layers | OAI26lib, Extraction/Proof.lean, `Code.of_layer`, lines 113–133 | Requires both size and layering. Descending correction subtracts the next-layer section; x^m = 0 supplies the endpoint. |
| 4.2 Extensions | OAI26lib, Extraction/Extension.lean, `ExactRows.right`, `correct`, `good`, `Code.Ext.good`, lines 79–143 and 189–192 | Exactness is on sections and corners. The middle laws are an additional hypothesis for goodness. Right exactness on tail quotients needs only the corner exactness; interpolation lifting needs goodness of the left term. |
| 4.3 Direct sums and finite products | OAI26lib, Extraction/Sum.lean, `Direct`, `Direct.good`, `Hom.Iso.direct`, `direct_pi`, lines 26–81 and 126–160; Codes.lean, `Good.copies`, lines 279–281 | Finite sums are bijective on sections and corners; ranks add. Empty families and single isomorphisms are included. |
| 4.4 Iterated extensions | OAI26lib, Codes.lean, `Iter`, lines 159–164; Extraction/Proof.lean, `Iter.good`, lines 135–138 | Starts at one copy, adds positive indices, and imposes the middle laws at each extension. Good rank becomes n·r. |
| 5.1 Sides, weights and strips | OAI26lib, Extraction/Taper.lean, definitions and `strip_cost`, `allowed`, `bump_allowed`, `sum_taper`, lines 58–156 | The root, distinct payer choices, natural subtraction, cutoff budget and taper estimate agree. |
| 5.2 Blank spaces, strip spaces and queries | OAI26lib, Extraction/Strips.lean, lines 36–199 | External finite sum, total map, memory quotient, rank–nullity, dimension bound, weight-zero surjectivity, coarse vanishing and naturality all have the stated hypotheses. |
| 5.4 The tuple of a frame | OAI26lib, Extraction/Frame.lean, `Frame.root` through `Frame.frames`, lines 81–149 | Root-query inverse followed by total defines the sections. Coarse synthesis is invertible before coefficients are read. Low letters vanish by the reflected-monomial test. |
| 5.5 Comparison and functoriality | OAI26lib, Extraction/Frame.lean, `compare`, `Hom.Preserves`, `Hom.Preserves.op`, lines 151–183 | p is an arbitrary function, site maps are linear, and all required monomial relations are assumed. Functoriality requires preservation of the chosen frame spaces. No linearity of p is smuggled into the coefficient argument. |
| 5.6 Agreement gives near tuples | OAI26lib, Extraction/Near.lean, `Agrees.link`, `Link.memory`, `Link.blank`, `cost_bound`, `test`, `bill_bound`, `near`, lines 67–243 | Equal relation kernels and equal dimensions produce the gauges. The common-section loss is one-sided. One combined error map, including the letter-indexed vertical tests, gives the total 1/N bound. |
| 6.3 Descent of frames | OAI26lib, Extraction/Proof.lean, `Iter.desc`, lines 140–150 | A supplied frame descends through a positive iterated extension over any field. Infinite-field frame existence is not an implicit hypothesis. |
| 6.4 The extraction theorem | OAI26lib, Extraction/Proof.lean, `extract`, `Good.extract_spec`, `extractor`, lines 153–187 | The source imposes `[Infinite k]` at line 157. The README explicitly identifies #k ≥ 2d as a new extension, deriving it from §§1.1 and 5.3 rather than attributing it to the source. All five extractor clauses are covered. |
| 6.5 Consequences for any extractor | OAI26lib, Codes.lean, `Tuple.Near.symm`, `Extractor.hom`, `app_pi`, `app_copies`, `app_of_copies`, lines 227–277 | Any field with a supplied extractor; good codes; finite products; nonempty index for reverse copy descent; real error e; exactly one added 1/N. |

Additional source checks covered §§1.1, 2.1–2.2, 2.4–2.5, 3.1, 3.3–3.5, 5.3, 5.7 and 6.1–6.2. In particular, Extraction/Frame.lean `simultaneous`, lines 33–62, has an infinite field, finite-dimensional source and nonempty index; the README's broader §1.1 has its own avoidance argument. The general staircases and out-of-window tails are likewise explicitly distinguished from `Full.stair` and `Full.tail` in Extraction/Corner.lean, lines 185–219.

The manuscript comparison was reopened at OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, printed p. 54; Definitions 11.4–11.5 and Lemma 11.6, printed p. 55, with its proof continuing on p. 56. The running page numbers are visible at extraction lines 2638, 2691, 2742 and 2788. Its branch-section diagram, transition coefficients, orbit-closure reduction and jet-filtration statement differ from the formal code/extractor interface as the README says. They are comparisons, not suppliers of the different theorem.

### Adversarial computations

For a nonzero good-code model take d = 2, c = 0, h = 1, L = 14, N = 1 and b = 58. Thus P = m = 3364, B = 47096, s = 23548 and D = P² = 11316496. At four distinct scalars α_σ over ℚ or 𝔽₄, put

`S = ⊕_(j<m) k[z]_(<2(s−j))`, with evaluation `Σ_j x^j f_j(α_σ+t)` into `A_(m,B)`.

For an allowed family, the distinct powers `(z−α_σ)^κ_σ(j)` are pairwise coprime and their total degree is at most 2(s−j). Polynomial remainders give simultaneous interpolation at each x coefficient. This supplies a nonzero good rank-one model, with dim S = 147117812 and dim J = 158430944. The large numbers are formula evaluations, not a purported enumeration of matrices of those dimensions. The same construction works for N = 2, b = 116.

The monomial check separately enumerated all upward-closed subsets of nine small exponent boxes, computed the annihilator exponent set by truncated multiplication, and compared the common-kernel set with the ideal itself. There were 117 ideals: respectively 2, 2, 3, 4, 6, 10, 20, 20 and 50 for boxes (), (1), (2), (3), (2,2), (2,3), (3,3), (2,2,2), (3,2,2). All set equalities held. Multiplication by one monomial has distinct surviving monomial images, so this verification is independent of characteristic.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 common complements | x, y, x+y on 𝔽₂² and 𝔽₄² | Over 𝔽₂ each candidate line is one kernel: one restricted rank is 0, not 1. Over 𝔽₄, on k(1,α), α²=α+1, the three values 1, α, 1+α are nonzero: ranks 1,1,1; 3<4. Empty I or n=0 gives U=0. | Cardinality condition gives a valid sufficient bound. | none |
| 1.2 transport | Constant coefficients k[z]→k², onto the two axes; unequal targets | Both kernels are (z); the swap sends (1,0) to (0,1). Identity k→k and inclusion k→k² have kernels 0,0 but target dimensions 1,2. Zero maps admit every automorphism. | Equal target dimensions are necessary; uniqueness is not claimed. | none |
| Proposed §7.11 length test | A=k[ε]/ε²; M=k, A×k, A²,0 | Module lengths 1,3,4,0 versus n·length A = 2,4,4,0; presentation-kernel lengths 1,1,0,0. Residue generator counts 1,2,2,0. | Equality exactly in the free cases and exactly for a basis of the specified presentation. | R01 concerns delivery |
| Proposed §7.11 boundaries | ℤ×ℤ/2; 𝔽₄ over 𝔽₂; zero ring | ∞=2∞ but 2(0,1)=0. Residue extension example: length 1, dimension 2. Zero ring: length 0=n·0, and every indexed zero family is a basis. | Finite length and residue degree one cannot be dropped. | none |
| Proposed §2.5 bases and locality | No variables; e=(2,2); e=(2,0) | Dimensions 1=empty product, 4=2·2, 0=2·0. In e=(2,2), (x,t)³=0. With e_i=0 the quotient has 1=0. | Positive exponents ensure nonzero locality; no-variable case is k. | R01 concerns delivery |
| Proposed §2.5 annihilators and tests | Ideals (x,t),(x),0,A in A_(2,2), then F=A² | Quotient dimensions 1,2,4,0 equal annihilator dimensions 1,2,4,0; reflected common-kernel dimensions 3,2,0,4 equal ideal dimensions. For F they double to 6,4,0,8. | Both directions and both ideal extremes hold. | none |
| Proposed §2.5 monomial hypothesis | Ideal (x−t), characteristic 0 and 2 | Ideal span{x−t,xt}; annihilator span{x+t,xt} has dimension 2, but the contained monomials span only k·xt, dimension 1. | Monomial generation is essential. | none |
| 2.1 corners and laws | A_(2,2); k⁴ with x=t=0; m=0 | Regular corner: dimension 4 and head 1. Zero operators: dimension 4 and head 4>1. m=0 forces id=0 and J=0. | Size and laws distinguish the models. | none |
| 2.2 synthesis | A_(2,2), f(1)=1 or x | Synthesis ranks 4 and 2 respectively; head-map ranks 1 and 0. For m=0 source and target dimensions are 0. | Head surjectivity is needed. | none |
| 2.3 free corner and reflected coefficient | Regular A_(2,2), residue k, and z_11=1 | Regular synthesis rank 4=1·2·2, head 1; residue dimension 1≠4. For syn(z)=xt, (xt)(xt)=0 but opposite monomial 1 gives xt≠0 and coefficient 1. | Positivity, size and reflection convention agree. | none |
| 2.4 arbitrary staircase | (m,B,κ)=(2,2,(0,1)), (2,2,(1,0)), (2,3,(3,1)), (2,3,(8,7)) | Hulls (0,0),(1,0),(3,1),(3,3); quotient dimensions 0,1,4,6 equal hull sums 0,1,4,6. The first raw sum would be 1. | Hull and truncation are necessary. | none |
| 2.4 arbitrary tails | A_(2,3), n=0,1,2,3,4 | Quotient dimensions 0,1,4,6,6 equal min(n,2)min(n,3). | Zero and out-of-window values agree. | none |
| 2.5 coarse corners | A_(4,4), P=2, V=span{1,x,t,xt}, a=b=2 | Sixteen distinct synthesis monomials; 16=2·2·4. P=0 forces J=0 and ab·dim V=0. | Coarse indexing and degenerate cases agree. | none |
| 3.1–3.2 setup and goodness | Nonzero model; zero code; regular corners with S=0 | b=58=2·29; mB=158430944. Cutoff 1 at Y₀ has target dimension m=3364: model evaluation rank 3364, empty-section evaluation rank 0. Zero code has rank 0→0. | Size alone is insufficient; simultaneous interpolation has content. | none |
| 3.2 laws in size | Identity endomorphisms on k^(mB) | Head dimension 0 and every staircase J, but rank x^m=mB=158430944 rather than 0. | Laws exclude a false good-code model. | none |
| 3.3 extension laws | A_(2m,B) between two A_(m,B)'s | End dimensions mB,mB; middle 2mB; middle x^m has rank mB>0. | Exactness does not imply the common nilpotence law. | none |
| 3.4 framing and agreement | Model and S′=0; self-agreement | Memory dimension D=11316496; h=1 gives two zero low letters. S′=0 costs dim S=147117812>1; self-agreement costs 0≤1. | Framing excludes a zero-memory rank-one output; empty common sections are not enough here. | none |
| 3.5 extractor | Constant zero-output candidate on model | Required output dimension D=11316496, candidate dimension 0. Empty product requires dimension 0=0. | Dimension clause excludes the trivial candidate. | none |
| 4.1 goodness from layers | u=1+x, u′=x in k[x]/x² over ℚ | u−u′=1, residual x−x=0; u+u′=1+2x has nonzero residual 2x. At the final layer x^m=0. | Correction sign and endpoint agree. | none |
| 4.2 extension goodness | Split extension of two model codes; wrong middle corner above | Memories D,2D,D, with image and kernel dimensions D; wrong middle has rank x^m=mB>0. | Additivity and the separate middle-law hypothesis are correct. | none |
| 4.3 finite sums and products | 0,1,2 copies | Ranks 0,1,2; corner dimensions 0,158430944,316861888; section dimensions 0,147117812,294235624. | Empty product and rank addition agree. | none |
| 4.4 iterated extensions | Iteration lengths 1,2 | Ranks 1,2 and memory dimensions D,2D; the inductive rules produce no length 0. | Positive iteration and multiplicative rank agree. | none |
| 5.1 weights and budget | Model, H with a=0 and V with a=1, j=0 | Cutoffs [40310,6728,0,0] and [58,58,58,46864]; each sums to 47038, then +58+0=47096=d·s. Weight-zero query counts 2 and 3. | Both payer conventions pass. | none |
| 5.1 taper breakpoints | d=3,c=1,h=2,L=24,N=2,b=1740 | At j=P−1,P,P+1,P+b−1,P+b: taper 1740,1740,1739,1,0. Budgets 63579603,63579600,63579597,63574383,63574380 equal d(s−j). Sum taper 5269538670≤5271051600=Pb+P. | Truncated subtraction and nonzero c pass. | none |
| 5.2 blanks, strips and queries | Model; cutoff 1 at Y₀ | 147114448+3364=147117812. Each strip blank has dimension m·b=195112; external strip dimension b·195112=D. Bound D+58·3364=11511608. Weight-zero query rank D, kernel 0. | Rank–nullity, external sum and query dimensions fit. | none |
| 5.3 frame existence | d=2,k=𝔽₄; zero code | Query counts 2<4 and 3<4. For zero code both frame spaces and all query targets have dimension 0. | Field threshold and supplied-frame boundary agree. | none |
| 5.4 tuple of a frame | Model | Coarse source dimension 14·11316496=158430944=dim J; 28 letters; two low-letter operators are 0. | Synthesis dimensions and low-letter normalisation agree. | none |
| 5.5 comparison and functoriality | Zero morphism between framed codes; identity and zero subsets | Zero memory map gives p(op(v))=0=op(p(v)); identity gives T(v)=T(v); zero subsets give 0=0. | These are boundary checks only; general comparison is verified by the injective-synthesis proof above. The relabelling is correct. | former C01 repaired |
| 5.6 single error budget | N=1,b=58; N=2,b=116 | First: bill=D=11316496. Second: bill=90531968, D=181063936, and 2·bill=D. | Total cost is 1/N, with no second letter factor. | none |
| 5.7 compatible frames | Split extension and direct sum of model codes | D→2D→D has image dimension D=kernel dimension; end dimensions add to 2D. | Glued memory exactness agrees with quotient dimensions. | none |
| 6.1 products and spectator | Exact dimensions 1→2→1; spectator dimension 3; tuple dimension 2, index sizes 1,2 | Spectator sequence 1→5→4 has kernel=image dimension 1. Copy dimension 2(1+2)=6=2+4. | Spectator belongs only in the middle and right terms. | none |
| 6.2 descent | Two singleton witnesses; attempted empty witness | Combined copy count 1+1=2, fixed independently of repertoire and e; e unchanged. Empty copies have dimension 0, versus nonzero tuple dimension 1. | Nonempty witness is necessary. | none |
| 6.3 frame descent | Iterations of model of lengths 1,2 | Copy witnesses 1,2; memory dimensions D,2D; descent error increment 0 in both. | Induction uses given frames over any field. | none |
| 6.4 extraction | Model over 𝔽₄, N=1 and 2 | Query counts 2,3<4; output dimensions 11316496 and 181063936; final losses 1 and 1/2, independent of iteration length. | Finite-field route meets the numerical hypotheses. | scope question only |
| 6.5 consequences | Empty and two-element copy sets; identity | Copy dimensions 0 and 2D=22632992. At N=2 the permitted increment is 1/2, not twice that. Identity disagreement codimension is 0≤D/N. | Reverse copy descent needs nonempty I; identity is nondiscriminating. | former C01 repaired |

For the blank-space model above, each x coefficient has 2(s−j) polynomial coefficients, while a strip imposes total order 2(s−j)−b. Thus its residual dimension is b at each j, explaining the computed m·b. The equality of query rank with D uses the independently checked interpolation-and-bump argument in §5.2(c), not a rank computation on a materialised D-by-D matrix. Boundary computations do not replace the source/proof checks.

### Library and ownership audit

The plan pins agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations and their surrounding hypotheses were opened at those pins. Paths in this table are relative to the named library.

| pinned file and line | declaration and checked interface |
|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean:33,90 | `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `Submodule.exists_forall_notMem_of_forall_ne_top`: finite family, field-cardinality bound, no finite-dimensional ambient requirement. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89 | `Submodule.exists_linearEquiv_restrict_eq`: extension from a finite-dimensional subspace; no finite ambient assumption is necessary. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38 | `LinearMap.quotKerEquivRange`: actual kernel quotient and actual image. |
| Mathlib/LinearAlgebra/Dimension/Free.lean:260 | `LinearEquiv.ofFinrankEq`: finite free modules, satisfied over a field. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173,204 | `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`: finiteness and equality hypotheses retained. |
| Mathlib/Algebra/Module/Projective.lean:106 | `LinearMap.exists_rightInverse_of_surjective`: projective target, as vector spaces are. |
| Mathlib/LinearAlgebra/Basis/VectorSpace.lean:240 | `LinearMap.exists_leftInverse_of_injective`: kernel zero over the field. |
| Mathlib/Algebra/MvPolynomial/Eval.lean:576; Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean:760; Mathlib/Algebra/Module/RingHom.lean:57 | `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin`, `Module.compHom`: evaluation in a commutative subalgebra and restriction along a ring homomorphism, not direct commutative evaluation into an arbitrary endomorphism ring. |
| Mathlib/LinearAlgebra/Prod.lean:655,683,841; Mathlib/LinearAlgebra/Pi.lean:505 | `LinearEquiv.prodComm`, `prodAssoc`, `prodUnique`, `sumArrowLequivProdArrow`: vector-space rearrangements; tuple intertwining remains §6.1's assertion. |
| Mathlib/RingTheory/Length.lean:30,47,168,245,271,292 | `Module.length`, `length_eq_zero_iff`, `length_eq_add_of_exact`, `length_pi`, `length_of_free_of_finite`, `length_eq_finrank`: extended-natural length; injectivity, surjectivity and exactness for additivity; finite dimension for finrank. |
| Mathlib/RingTheory/LocalRing/Module.lean:68 | `IsLocalRing.map_mkQ_eq_top`: Nakayama requires finite generation, present in the local theorem. |
| Mathlib/RingTheory/LocalRing/Length.lean:28–33,55 | `IsLocalRing.length_restrictScalars`: local homomorphism and scalar tower; the residue-degree factor is explicitly one here. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean:44; Mathlib/RingTheory/MvPolynomial/Basic.lean:201 | `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials`: supportwise monomial membership and ambient basis, not the reflected-annihilator theorem. |
| Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | `Module.finrank`: cardinal rank converted to a natural; it does not impose finite dimension. The README supplies that convention. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39 | `Submodule.exists_isCompl_isCompl_of_finrank_eq`: two subspaces in a finite-dimensional space over a division ring, rather than the finite-family theorem. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183 | `MonomialOrder.IsGroebnerBasis.basisQuotient`: standard-monomial basis under Gröbner and unit-leading-coefficient hypotheses. The pure-power monomial generators meet those conditions; the annihilator test is additional. |
| TauCeti/RingTheory/Length/Free.lean:23,41 | `Module.length_eq_rank_mul_length_of_free`, `Module.toNat_length_eq_finrank_mul_of_free`: restriction-of-scalars formulas assuming freeness, not a numerical converse detecting freeness. |

Object searches covered the pinned libraries, main, the accessible open-head index and board designs. They looked for common complements, equal-kernel transport, length/freeness comparisons, truncated polynomial rings, monomial annihilators, staircases, good codes and frame extraction. No second owner of the code/frame/extractor construction or of the two proposed general converses was found. Existing standard-monomial bases and two-subspace complements are cited rather than asserted to be new.

I read the scope of `TauCetiRoadmap/MultivariateSignDetermination/README.md`, line 273, and its finite-box statement §1.2, line 61. It uses standard-monomial coordinates for Hermite/Tarski signatures and sign reconstruction, not reflected annihilators. ZeroDimensionalIdeals §§2.1–2.4 own the surrounding finite-algebra multiplication-map theory; its §2.4 Check, lines 301–302, already computes the socle k·xy in one example, not the general monomial-ideal theorem. These objects meet at the existing Tau Ceti basis API.

The nearby subjects named by the design were also distinguished: open #7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md`, §4.1, line 260, treats group complements; `TauCetiRoadmap/LieGroupoidsPoisson/README.md`, §G0.4, lines 352–360, uses two equal-dimensional real subspaces; `TauCetiRoadmap/JetSchemesAndArcSpaces/README.md`, §0.1, lines 100–119, treats one-variable truncated rings over an arbitrary base. None owns the new finite-family complement or reflected-annihilator theorem. No conflicting copy of this roadmap, dropped cited id, or citation dependent on an unnamed revision was established. The addition ids have no competing adder in the inspected search results.

Overlap check: read MultivariateSignDetermination, the sole entry across the three closest-roadmap lists; its shared standard-monomial basis is owned by pinned Tau Ceti (`MonomialOrder.IsGroebnerBasis.basisQuotient`). The open-vocabulary and result-heading lists are empty. Also read ZeroDimensionalIdeals: it owns the planned general monomial-ideal addition, whose delivery is R01.

### Supplier citations and order

RankTestsAndBlockApproximation is available at `packages/RankTestsAndBlockApproximation/design/README.md` and occurs at line 513 of the supplied merge order. Its §§1.1–1.3 were reopened at lines 36, 56 and 78. They supply finite-dimensional tuples, intertwining maps and short exact sequences; nearness on one common, possibly non-invariant subspace; and the least approximation relation closed under five rules. Empty products and nonempty reverse-copy descent agree with this design. The two other suppliers are active roadmaps on main, but their proposed sections are not delivered.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | no section or staged addition | no delivered supplier; full intended statement is in consumer contract line 859 | R01; positive e used for locality, zero exponents treated separately. |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | no section or staged addition | no delivered supplier; intended local length test is at consumer line 844 | R01. |
| 2.3 | ZeroDimensionalIdeals §2.5 | no section or staged addition | no delivered supplier; intended basis/locality statement is at consumer line 859 | R01; mB>0 ensures both exponents positive. |
| 2.4 | ZeroDimensionalIdeals §2.5 | no section or staged addition | no delivered supplier; intended free-module test is at consumer line 863 | R01; staircase and tail ideals are monomial. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes, board line 36 | yes | Tuple carrier and maps. |
| 3.5 | RankTestsAndBlockApproximation §1.1 | yes, board line 36 | yes | Products, copies, repertoires and exact sequences. |
| 3.5 | RankTestsAndBlockApproximation §1.2 | yes, board line 56 | yes | Nearness and its real error. |
| 3.5 | RankTestsAndBlockApproximation §1.3 | yes, board line 78 | yes | Approximation and its closure rules. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | yes, board line 36 | yes | Tuple on the memory space. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | yes, board line 36 | yes | Intertwining maps of tuples. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes, board line 56 | yes | Common-subspace nearness, including the N=1 boundary. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | yes, board line 36 | yes | Product and exact-sequence carriers. |
| 6.1 | RankTestsAndBlockApproximation §1.1 | yes, board line 36 | yes | Products/copies; the additional rearrangements are proved here. |
| 6.1 | RankTestsAndBlockApproximation §1.2 | yes, board line 56 | yes | Isomorphism gives zero-nearness; errors add. |
| 6.2 | RankTestsAndBlockApproximation §1.1 | yes, board line 36 | yes | Finite copy and spectator carriers. |
| 6.2 | RankTestsAndBlockApproximation §1.3 | yes, board line 78 | yes | Splitting and nonempty-copy descent. |
| 6.4 | RankTestsAndBlockApproximation §1.2 | yes, board line 56 | yes | Nearness composition and symmetry. |
| 6.4 | RankTestsAndBlockApproximation §1.3 | yes, board line 78 | yes | Single final approximation loss. |
| 6.5 | RankTestsAndBlockApproximation §1.2 | yes, board line 56 | yes | Symmetry and product comparison. |
| 6.5 | RankTestsAndBlockApproximation §1.3 | yes, board line 78 | yes | Finite products and reverse copies. |

The dependency check returned:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 214 edges, 0 problem(s)
```

The section check returned:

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
sections: 19 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED diagnostic. The first four unresolved references are the two gaps in R01. The other fifteen are lookup false positives for the board-only Part I, resolved in the table. Reading every needs line and the layer dependency paragraphs found no additional upward edge, ambiguous singular-section list or cycle. The proposed supplier units depend on pinned algebra, not on this consumer, so staging them in the specified owners preserves supply direction.

### Headline acceptance plan and downstream use

The README overview names four headline families: common complements (§1.1), free corners and general staircase dimensions (§§2.3–2.4), goodness and stability (§§4.1–4.4), and extraction (§6.4). Section 6.5 supplies approximation consequences. The formal-statements paragraph, lines 50–54, plans §§1.1, 2.4, 4.1–4.4, 6.4 and 6.5 with supporting definitions. There is no actual companion file to test. In particular, eventual coverage of the free-corner implication §2.3 and the proposed re-expression of Part I carriers must be assessed on that file, not assumed from the prose. The common-complement theorem is directly statable on pinned native carriers; the code theorems have fully specified mathematical carriers here, but their acceptance-file definitions have not been supplied. No actual declaration-level padding or duplicated fully qualified name was introduced by these design files.

The downstream-use check takes the three central conclusions from the overview, with the following clause providers. The first chain has the delivery defect R01; naming its mathematically correct contract does not certify that the supplier section exists.

Downstream use: free corners and staircase dimensions, 6 clauses: field and finite-dimensional carrier → Conventions and §2.1; commuting nilpotent action → §2.1; positive mB, size and head bound → §§2.1 and 2.3; freeness and lifted head bases → §2.3 with proposed DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5 (R01); arbitrary cutoffs and antitone hull → §2.4; quotient dimension and reflected tests → §§2.3(b), 2.4 and proposed ZeroDimensionalIdeals §2.5 (R01).

Downstream use: goodness and stability, 6 clauses: setup inequalities and allowed families → §3.1; size, layering and goodness → §3.2; interpolation for every allowed cutoff → §4.1; exact extensions with explicit middle laws → §§3.3 and 4.2; finite sums/products and added ranks → §§3.3 and 4.3; positive iterated extensions and multiplied rank → §§3.3 and 4.4.

Downstream use: extraction and approximation transfer, 8 clauses: field cardinality and setup → §§1.1, 3.1 and 5.3; map on all codes with good-code guarantees → §§3.5 and 6.4; memory dimension and framing → §§3.4, 5.2 and 5.4; agreement implies 1/N-nearness → §5.6 and RankTestsAndBlockApproximation §1.2; finite-product comparison → §§4.3, 5.7 and 6.1; fixed nonempty descent witness → §6.2 and RankTestsAndBlockApproximation §1.3; iteration/frame descent → §§4.4 and 6.3; final error e+1/N and consequences → §§6.4–6.5 and RankTestsAndBlockApproximation §§1.2–1.3.

These chains specify all-code versus good-code quantifiers, arbitrary repertoires, real errors, nonempty copy descent and one final error loss. No interface forces a choice of exceptional primes. No Lean elaboration, one-tactic probe, captured-variable check or downstream Lean probe is available in this lane, and no passing build is claimed.

### Source independence and scope

I compared the 15 sampled passages, five further passages (§§1.1, 2.1, 2.4, 3.4 and 5.3), and six manuscript-comparison entries against the texts. Mathematical formulas, standard terms and necessary hypotheses recur; no copied sentence, clause-by-clause rewritten prose, figure, source table or exercise list was found. The formal source's modules separate Codes, Corner, Taper, Strips, Frame, Near, Extension, Sum and Proof. The roadmap instead groups the objects and results needed for goodness and extraction. Its dependencies force the chains §§2.1→2.3→2.4, §§3.1–3.3→4.1–4.4, §§5.1→5.2→5.3→5.4→5.6, and §§5.7→6.3→6.4. The six layers do not reproduce the manuscript's chapter sequence or the scope of its three §11 subsections. Its contents were inspected at OAI26TCD lines 324–342.

The subject is algebra and linear algebra, built immediately on formalised vector spaces, finite module lengths and polynomial quotients. The source identities establish OpenAI's 2026 formal repository and unrefereed Tate-conjecture preprint, not a refereed venue. Maintainers' decision 1 covers publication, personal-mathematics and importance/fit concerns for the code/frame/extraction theory actually carried by that development. The inspected `[Infinite k]` declarations do not carry the added finite-field existence headline; §6.4 explicitly acknowledges this. No refereed source for that extension was established in the cited texts. Its stated route is mathematically supported, but this separate scope qualification remains for the maintainers. The supplied material does not identify an author whose personal authorship could be compared beyond those source identities.

Source independence: 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs, with OAI26TCD additionally cited in the manuscript comparison; its module organisation and the manuscript contents were compared: independent and dependency-driven.

Research link: OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's comparison, not an identification of their different statements.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. The finite-field extraction extension is explicitly absent from that formal source, and no refereed source for it was established in the cited texts. Its mathematical route checks; the additional headline's scope qualification remains for the maintainers.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; say so in the report). No `Suggested.lean` exists in the design deliverable. No one-tactic probe, `#check` signature capture, import validation, warning classification or downstream Lean probe was run. Actual headline coverage and supporting-definition size remain package-stage checks.
- The detailed designs of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields were not available in the supplied board/open-head material. The board index was read before making that determination, and the roadmap lookup was attempted. Detailed consumer integration claims remain unverified; they are not prerequisites of the checked extraction statement.
- The external formalisation's actual licence text was not independently inspected. The README and manifest record Apache-2.0. There is no companion Lean file here on which to assess declaration-level adaptation.

Automatic checks set aside as false positives: the 15 section-check UNRESOLVED lines concerning RankTestsAndBlockApproximation at README lines 327, 346 (two), 565, 585, 608, 632, 666 (two), 692 (two), 727 (two) and 749 (two). Its board design §§1.1–1.3 supplies the cited content. The four unresolved addition references were not set aside.

## Source issues

- none

## For the human reviewers

- README §6.4, line 725, explicitly extends OAI26lib's infinite-field theorem to finite fields. Decision 1 covers the carried formal theory; a scope basis for this extra headline generality was not established in the cited works.
- OAI26lib is an external formalisation, recorded as Apache-2.0 in `sources.toml`. Its licence text was not independently inspected; no companion Lean file exists here to assess declaration-level reuse.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d6772fd76ea1523026b70a25c5639e9997a1544c", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~6", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-30"} -->
