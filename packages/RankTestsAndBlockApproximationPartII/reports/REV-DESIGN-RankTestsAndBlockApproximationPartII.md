<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7900842789 -->
Review (codex) of f2fcd6c

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The subject is algebra and linear algebra. OAI26lib is an OpenAI code repository (2026), and OAI26TCD an unrefereed OpenAI preprint (2026); decision 1 covers their carried theory. The finite-field extraction headline is explicitly absent from OAI26lib, and no refereed source or other approved formal development carrying that extension was established. Its mathematical derivation checks, but the scope exception cannot automatically be extended to it. The lowest prerequisites are present at the pins.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 27 passages compared with 2 sources; no copied prose or reused table found. OAI26lib supplies 30 of 30 numbered-section Locator paragraphs (the manuscript comparison is separate). Module headings/import structure compared with OAI26lib: independently organised around dependencies; no standalone contents page exists in the fetched modules.

**Research link:** The code, frame and extraction machinery is OpenAI's 2026 formal development accompanying its Tate-conjecture manuscript. OAI26TCD §11, especially Proposition 11.3 and Lemma 11.6, connects frame choice and tuple comparison to branch sections and jets. The README distinguishes this motivation from the formal library's actual theorem.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The plan's definition of code size omits the laws that goodness needs.

   An implementation following the plan would accept codes that cannot be modules over the truncated polynomial ring, invalidating the memory dimension and extraction conclusions. In `packages/RankTestsAndBlockApproximationPartII/design/plan.json`, target 3.2, line 534, size requires corner size and the section dimension bound, but not the laws. In contrast, the README's definition in 3.2, line 323, explicitly requires that the code obey the laws; OAI26lib, Codes.lean, Code.Size, lines 115–119, also includes them.

   For any setup, put J = k^(mB), x = t = id at every site and S = 0. Then dim J = mB, dim J/(xJ+tJ) = 0 ≤ 1 and dim S = 0. Every staircase is J because m > 0, so all interpolation conditions in the plan hold. This is therefore “good of rank 1” under its definition. But x^m = id ≠ 0, and J/tail_P = 0, contradicting the promised memory dimension P² > 0. Replace the size clause in target 3.2 by the README's complete clause, including the laws and finite-dimensional sections. The identity-operator example then fails the laws, as intended; retain it as a negative control.

2. **F02** (P2) The zero-staircase API in the plan needs a nonempty index range.

   The API promises an incorrect value for an empty staircase. In `packages/RankTestsAndBlockApproximationPartII/design/plan.json`, target 2.1, line 250, the assertion “κ = 0 gives J” has no restriction on m. For the corner J = k with x = t = 0 and m = 0, the staircase is the empty sum, hence 0, whereas J has dimension 1. Corners are defined without the laws, so this is a valid input to the staircase definition. This differs from a corner obeying laws with m = 0, which is necessarily zero.

   Copy the condition already present in the README's 2.1, line 184: “For m ≥ 1, the constant family κ = 0 gives J.” The corrected assertion gives J for m = 1 because its i = 0 summand is the identity image, while the m = 0 example remains the empty sum 0. Target 2.4's similar Check needs no change: its standing hypothesis mB > 0 already excludes this example.

3. **F03** (P2) The two general algebra prerequisites need supplier additions in the roadmaps identified as their homes.

   Keeping these results solely in the consumer leaves the acknowledged general-library ownership outside the supplier contracts. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, 1.1, line 69, places the length criterion in DeformationAndDerivedPatchingAlgebra Layer 7; 1.2, line 101, places the truncated-polynomial ideal theory in ZeroDimensionalIdeals Layer 2. Both are existing, unfinished roadmaps on main, not new roadmaps awaiting their first merge. The former's §7.5, `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`, line 1442, treats local freeness and lifted residue bases, but does not state this length criterion. The latter's §2.1, `TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, line 204, treats local rings at points; its Layer 2 ends with §2.4, line 285, without the monomial-annihilator theorem. These general statements do not mention codes, setups or extraction. Nevertheless the plan's supplier list, line 1426, contains only Part I and its gaps list is empty.

   Plan the missing results as additions at the ends of those existing layers, using the next available supplier ids, and cite those sections from the corner targets and supplier contracts. Preserve the general hypotheses and the useful examples: over k[ε]/ε² the lengths remain 1 < 2 and 3 < 4; in k[x,y]/(x²,y²), Ann(x,y) remains k·xy. No mathematical narrowing or reorganisation of the other layers is needed. The exception permitting a local section for a completed or not-yet-merged supplier does not apply to these two active roadmaps on main.

**Summary.** Possibly out of scope: the finite-field extraction extension lacks a refereed citation or established coverage under the maintainers' exception. Changes are needed for two hypotheses lost in the JSON plan and for the placement of general algebra prerequisites in their acknowledged suppliers. The mathematical routes in the README, including the finite-field complement argument, survived the checks below. There are three P2 findings, one small correction and no format notes; scope is a separate human decision.

## C01 — Equal-kernel transport already has its stated generality in the cited formal library.

The source guide in `packages/RankTestsAndBlockApproximationPartII/design/README.md`, line 44, says the library has only special cases of all four statements 1.1–1.4. OAI26lib, Extraction/Near.lean, gauge, lines 34–40, allows an arbitrary source S and finite-dimensional targets X and Y of equal dimension, with precisely the equal-kernel condition. That is the full statement of 1.4. Replace the source-guide bullet by: “The general statements 1.1–1.3 extend special cases in the library; 1.4 is the general equal-kernel transport statement of Extraction/Near.lean, gauge.” Keep 1.4 as a target: this source is not one of the pinned libraries.

## Verified sound

I read all 30 numbered target groups in the README and every target statement, hypothesis, API clause and Check in the JSON plan. The README routes were checked against their inputs, including the quantifiers for arbitrary staircase functions, arbitrary tail indices, empty products, positive iteration lengths, arbitrary characteristic and finite fields. The plan has 69 Checks; the two plan discrepancies above are not present in the corresponding README statements. No computational algorithm, route-specific prime restriction, copied source passage, sorry'd data, option override or upward dependency was found in the design. This is an extension of Part I's tuples and approximation theory, not a second plan for Part I.

### Source verification

All ten cited OAI26lib modules were read at commit 25d68c0 through the sources service, as text, and OAI26TCD §11 was read from the recorded extraction. The manifest's original entries were preserved. All 15 seeded targets were checked. No target is labelled unverified; assertions explicitly extending the source were checked by their supplied derivations rather than attributed to a theorem the source does not contain. Formal-library locators use module/declaration names and have no printed page numbers.

| Target | Source opened | What the source supplies and what was checked independently |
|---|---|---|
| 1.1 | OAI26lib, Extraction/Corner.lean, Full.head, lines 86–99 | The two-variable corner case, with positive mB, finite dimension and the generator bound. The general finite-length criterion follows from exact-sequence additivity, finite cancellation and Nakayama at the pin; it is correctly marked as an extension. |
| 1.2 | Extraction/Corner.lean, Full.info, lines 130–165; Full.stair, 185–200; Full.tail, 205–219 | The source gives the indicated two-variable coordinate cases. The general box basis, reflection description of Ann(I), double-annihilator test and free-module formula were checked by monomial support and top coefficients. |
| 1.3 | Extraction/Frame.lean, simultaneous, lines 33–62 | Infinite field, finite-dimensional X and a nonempty index type. The design handles the empty family separately and obtains its larger generality from the pinned cardinal-bound avoidance lemma. |
| 1.4 | Extraction/Near.lean, gauge, lines 34–50 | Exactly the stated arbitrary-source, equal-finite-target-dimension theorem; C01 corrects only the source guide. |
| 2.1 | Codes.lean, Corner through Corner.Hom, lines 39–91; Extraction/Corner.lean, Laws.vanish, Laws.add, coarse and Hom.sq | The native corner has no laws until Laws is imposed; Size explicitly includes finite dimension. Powers, quotient maps, opposite positions and morphism directions agree. R02 concerns the plan's extra API clause. |
| 2.2 | Extraction/Corner.lean, Laws.generate, lines 60–78 | No finite-generation assumption on V or J is needed. Nilpotence makes descending induction terminate, including zero-window cases. |
| 2.3 | Extraction/Corner.lean, Full.head and Laws.zero_coeff, lines 86–128 | Positivity and finite dimension are retained. The head proof works for every section; the reflection argument isolates the coefficient at the top position. |
| 2.4 | Extraction/Corner.lean, Full.stair and Full.tail | The source assumes antitone bounded cutoffs and n ≤ m,B. The design's hull and minimum formulas correctly extend both boundaries; the opposite-monomial tests have the same direction. |
| 3.2 | Codes.lean, Code.Size, Code.Layer, Code.Good, lines 115–132; Extraction/Strips.lean, Good.full, 29–32 | The README agrees, including the laws in Size and the common rank. The JSON omission is R01. |
| 3.4 | Codes.lean, Code.Frames, Code.Agrees, lines 178–195, and Code.Hom.agrees, 251–255 | Three framing clauses, one-sided codimension, and equality of all box-polynomial relations are retained. |
| 4.2 | Extraction/Extension.lean, ExactRows.right, correct, good and Ext.good, lines 79–143, 189–192 | Right exactness uses only corner exactness; correction uses goodness of the left term; middle goodness additionally uses its laws. The subtraction in the lifting argument has the right sign. |
| 4.4 | Extraction/Proof.lean, Iter.good, lines 135–138 | Base case is an isomorphism; extension case adds ranks. No zero-copy constructor is present. |
| 5.1 | Extraction/Taper.lean, root through sum_taper, lines 58–156 | Both payers, zero-weight sites, natural subtraction, strip budget and taper estimate agree. The design's sharper intermediate taper sum is also valid. |
| 5.3 | Extraction/Frame.lean, Frame and Good.frame, lines 64–75 | The source supplies frames over infinite fields. The finite-field extension follows from 1.3: query-family sizes d and 2d−1 are both less than 2d. |
| 5.7 | Extraction/Extension.lean, ExactRows.strips, sq, frame and Ext.frame; Extraction/Sum.lean, Direct.square and Direct.frame | Given frames suffice over every field. The middle laws, quotient exactness, compatible frame inclusions and tuple maps are all retained. |

I also checked the sources for 2.5, 3.1, 3.3, 3.5, 4.1, 4.3, 5.2, 5.4–5.6 and 6.1–6.5. In particular, Proof.lean places the infinite-field instance only after the arbitrary-field goodness and frame-descent results. No `sorry` or `axiom` occurs in the ten fetched modules; this is a text check, not a build claim.

The manuscript comparison has the right printed locators: Definition 11.1 and Lemma 11.2 on p. 53, Proposition 11.3 on p. 54, Definitions 11.4–11.5 and Lemma 11.6 on p. 55. The discussion continues on p. 56. The design distinguishes the manuscript's two-branch, Zariski-closure comparison from its own 2d-site approximation relation; it does not import the former as a proof of the latter.

### Adversarial computations

Here A_(m,B) denotes k[x,t]/(x^m,t^B). Except where a row explicitly tests the faulty plan, hypotheses are those of the README. For a nonzero good-code model used below, take k = ℚ, the smallest setup q₀ = (d,c,h,L,N,b) = (2,0,1,14,1,58), and four distinct evaluation points α_σ. At x-level j let the sections be polynomials f_j(z) of degree less than 2(s−j), evaluated as f_j(α_σ+t) modulo t^B. Chinese remaindering at the four distinct points interpolates every allowed family, level by level. Thus this gives a genuine rank-one good code A, with the dimensions calculated below, rather than an arbitrary space merely labelled good.

| Statement | Instances tried | Computed values on the two sides | Result | Change |
|---|---|---|---|---|
| 1.1 length criterion | k[ε]/ε²; M=k, A⊕k, A²; empty family; zero ring | lengths/bounds: 1/2, 3/4, 4/4; kernel lengths 1,1,0; empty and zero-ring cases 0=0 | Equality singles out a basis; infinite-length ℤ⊕ℤ/2 instead gives ∞=2∞ with torsion | Supplier placement, R03 |
| 1.2 monomial ideals | A_(2,2), I=(x,y),(x),0,A; n=0 | (#N, dim Ann)=(1,1),(2,2),(4,4),(0,0); n=0 gives A=k, dim=1=empty product | Ann(x,y)=kxy; Ann(x)=(x); both directions of membership test hold | Supplier placement, R03 |
| 1.2 nonmonomial control | I=(x−y), characteristic 2 and 3 | (x+y)(x−y)=0; x(x−y)=−xy≠0; dim Ann=2 but monomial span has dim 1 | Monomial-generation hypothesis matters in both characteristics | None |
| 1.3 common complements | coordinate quotient maps on k²; all three lines of 𝔽₂²; empty I | diagonal U maps (a,a)↦a under both projections, ranks 1=1; each of the 3 possible lines meets itself in dimension 1, not 0; empty I uses U=0 | Positive and negative cases agree with field bound | None |
| 1.4 transport | α(z)=(z,0), β(z)=(0,z) in k²; unequal target dimensions | swap∘α(1)=(0,1)=β(1); identity∘α(1)=(1,0)≠β(1); unequal targets have dimensions 1≠2 | Equal kernels alone do not remove the dimension requirement | C01 only |
| 2.1 corners and size | A_(2,2); k⁴ with x=t=0; m=0 staircase on k | algebra: dim=4, head=1; zero operators: dim=4, head=4>1; empty staircase dim=0≠dim k=1 | Correct README; plan's unconditional zero-staircase value fails | R02 |
| 2.2 synthesis | f(1)=1 and f(1)=x in A_(2,2); m=0 with laws | ranks of synthesis 4 and 2; head-map ranks 1 and 0; zero-window source and target dimensions 0=0 | Surjective head map is essential | None |
| 2.3 freeness and reflection | A_(2,2), z₁₁=1; m=0,r=1 | syn(z)=xt; xt·xt=0 but opposite monomial 1 gives xt≠0; head dimension 1=r; at m=0 head=0≠r | Reflection and positivity are correct | None |
| 2.4 arbitrary staircase | m=B=2, κ=(0,1),(1,0); m=2,B=3, κ=(3,1),(8,7) | hulls (0,0),(1,0),(3,1),(3,3); quotient dimensions 0,1,4,6 equal hull sums | Non-antitone and out-of-box inputs covered | None |
| 2.4 arbitrary tails | A_(2,3), n=0,1,2,3,4 | quotient dimensions 0,1,4,6,6 equal min(n,2)min(n,3); at n=3 the incorrect square formula gives 9 | Truncation and empty opposite tests correct | None |
| 2.5 coarse corners | A_(4,4), P=2, V=span{1,x,t,xt}; P=0 | 16 distinct exponent pairs; source dimension 2·2·4=16=target; at P=0 laws and dimension identity force both dimensions 0 | Coarse exponents cover the box once | None |
| 3.1 setup | q₀; j=m−1 | P=m=3364, B=47096, s=23548; ds=47096=B; d(s−j)=40370>40368=12P | All required differences and 1/N have valid domains | None |
| 3.2 goodness | polynomial code A; same free corners with S=0 | dim S=147117812=Σ_j2(s−j); each corner dim=158430944=mB; cutoff 1 at Y₀ has quotient dimension m=3364 and S=0 gives image dimension 0 | Size alone is not goodness | None in README |
| 3.2 faulty plan | J=k^(mB), x=t=id, S=0, rank 1 | corner head=0≤1; stair=J and interpolation quotient=0; memory dimension 0≠11316496=P² | Plan's missing laws admit a false positive | R01 |
| 3.3 extensions and iteration | A→A×A→A; doubled x-window; empty product | ranks 1+1=2; x^m·1=x^m≠0 in A_(2m,B); empty product has dimensions 0; Iter starts at n=1 and addition never gives 0 | Middle laws and positive copy count matter | None |
| 3.4 framing/agreement | good code A; h=1; S′=0 | framed dimension P²=11316496; op(i,0,0)=0; agreement bound becomes dim S_A≤r when S′=0, e.g. 0≤0 for zero sections | Bijectivity fixes memory size; codimension is one-sided | None |
| 3.5 extractor laws | zero code; one-copy isomorphism | dim E(0)=0·P²=0; empty-product comparison has error budget δ·0=0; one-copy cost 1/N=1 at q₀ | No constraint on nongood outputs is accidentally used | None |
| 4.1 layers imply goodness | polynomial code A; zero rank | at j=m residual x^m v=0; at j=0 residual x⁰v=v; zero rank gives section/corner dimensions 0=0 | Descending correction gives the advertised interpolation | None |
| 4.2 extensions | split A→A×A→A; n=0,P; missing-laws corner | tail-quotient dimensions 0,0,0 at n=0 and P²,2P²,P² at n=P; middle corner dim=316861888=2mB; doubled-window x^m has rank mB≠0 | Right exactness and rank addition correct; middle laws needed | None |
| 4.3 finite sums | zero, one and two copies of A | ranks 0,1,2; corner dimensions 0,158430944,316861888 equal (Σr_i)mB | Includes empty family | None |
| 4.4 iterated extensions | one and two copies of A | n·r=1,2; middle corner dimensions mB,2mB | Base and additive induction agree with 4.3 | None |
| 5.1 strips | q₀, H:a=0,j=0; V:a=1,j=0 | H=(40310,6728,0,0), V=(58,58,58,46864); each sum 47038 and sum+58=47096=ds | Payers and subtraction correct | None |
| 5.1 taper | q₀; endpoints P,P+1,P+b in setups with h≥2 | sum at q₀=195112≤198476=Pb+P; endpoint values b,b−1,0 | Antitonicity and truncation correct | None |
| 5.2 strips/queries | polynomial code A; κ=0 | blank dimension 147117812=dim S; memory P²=11316496; strip upper bound 11511608, excess 195112; weight-zero query rank P² | Dimension and surjectivity routes agree | None |
| 5.3 frames | d=2, k=𝔽₄; zero code over 𝔽₂ | query counts 2<4 and 3<4; zero-code frame dimension 0=memory dimension | Cardinal bound suffices; no claim over smaller fields | None |
| 5.4 tuple of frame | polynomial code A at q₀ | hL·dim M=14·11316496=158430944=dim J; 28 letters, 2 forced zero letters | Coarse synthesis and low-letter vanishing agree | None |
| 5.5 comparison | zero memories and p(0)=0; scalar morphism 2·id on a fixed frame over ℚ | p(op(0))=0=op(p(0)); (2 id)op(v)=2op(v)=op(2v) | Functoriality retains operator intertwining | None |
| 5.6 nearness | q₀, rank 1; N=2, b=116 | pay bound 29·58·3364·2=11316496=P²; for N=2, 2·90531968=181063936=13456² | Error is paid once, with exact denominator and bound | None |
| 5.7 frames of sums/extensions | split rank-1 endpoints | memory dimensions 11316496,22632992,11316496; kernel and image dimensions both 11316496 | Quotient right exactness becomes short exactness; compatible frame construction works | None |
| 6.1 tuple products | dimensions dim t=2,dim u=3,dim v=1; |I|=2,|J|=3; spectator dim=4 | associativity 6=6; copies 5·2=4+6=10; exact triple dims 2,3,1 becomes 2,7,5 with 7=2+5 | Product maps and directions correct | None |
| 6.2 descent | zero repertoire; hypothetical empty I; extension of two copies | empty I gives dim v^I=0 even when dim v=1; actual nonempty copies have |I|dim v=0⇒dim v=0; extension witness cardinal 1+1=2 | Nonempty witness prevents vacuity | None |
| 6.3 frame descent | Iter(A,1,A), Iter(A,2,A×A) | witness cardinalities 1,2; dimensions P²,2P² | Spectator rule gives descent without extra error | None |
| 6.4 extraction | q₀ over ℚ; d=2 over 𝔽₄; zero code | nonzero framed dimension 11316496=1·P²; finite-field query counts 2,3<4; zero output dimension 0=0·P² | Five clauses assemble with one cost 1/N | None |
| 6.5 consequences | two copies; empty family; e=0,N=2 | copy dimension 2rP²; error 0+1/2=1/2 in each direction for nonempty copies; empty product dimension 0, not rP² for r>0 | Nonempty condition on reverse implication retained | None |

In addition to these rows, I enumerated all monomial ideals in boxes with exponent bounds (), (1), (2), (3), (2,2), (2,3): 27 ideals. In each, reflected outside monomials equalled the annihilator's monomial basis and the second annihilator returned the original ideal. I checked 432 strip endpoint instances with d=2,3; c=0,1; h=1,2; N=1,2; and boundary values of a and j. Budget equality, nonnegative credit, bounded values and antitonicity held. These computations supplement the algebraic routes; they do not prove the general theorems.

### Pinned declarations and duplication

The pins agree with plan.json: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. I opened the following declarations and checked their hypotheses, not just their names.

| Pinned file | Declarations and lines read | Use |
|---|---|---|
| Mathlib/RingTheory/Length.lean | Module.length:30; length_eq_zero_iff:47; length_eq_add_of_exact:168; length_pi:245; length_of_free_of_finite:271; length_eq_finrank:292 | Finite length is required for cancellation; length_eq_finrank requires finite dimension. The design supplies both. |
| Mathlib/RingTheory/LocalRing/Length.lean | IsLocalRing.length_restrictScalars:55, standing tower/local-hom assumptions at 27–33 | Residue extension degree is 1 in 1.1. |
| Mathlib/RingTheory/LocalRing/Module.lean | IsLocalRing.map_mkQ_eq_top:68 | Finite generation for local Nakayama is explicit. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean | MvPolynomial.mem_ideal_span_monomial_image:44 | Membership is componentwise divisibility of supported monomials. |
| Mathlib/RingTheory/MvPolynomial/Basic.lean | MvPolynomial.basisMonomials:201 | Polynomial basis, not yet a basis of a quotient. |
| Mathlib/Algebra/Module/Submodule/Union.lean | Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt:33; exists_forall_notMem_of_forall_ne_top:90 | Strict cardinal inequality; arbitrary source module. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean | Submodule.exists_linearEquiv_restrict_eq:89 | Extension of an isomorphism between finite-dimensional subspaces. |
| Mathlib/LinearAlgebra/Isomorphisms.lean; Dimension/Free.lean | LinearMap.quotKerEquivRange:38; LinearEquiv.ofFinrankEq:260 | Transport between ranges and equal-dimensional targets. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean | LinearMap.finrank_range_add_finrank_ker:173; injective_iff_surjective_of_finrank_eq_finrank:204 | Source/target finite-dimensional assumptions are met. |
| Mathlib/Algebra/Module/Projective.lean; LinearAlgebra/Basis/VectorSpace.lean | LinearMap.exists_rightInverse_of_surjective:106; exists_leftInverse_of_injective:240 | Projective targets and vector spaces supply sections and retractions. |
| Mathlib/Algebra/MvPolynomial/Eval.lean; Algebra/Algebra/Subalgebra/Lattice.lean; Algebra/Module/RingHom.lean | MvPolynomial.aeval:576; Algebra.isMulCommutative_adjoin:760; Module.compHom:57 | Commuting x,t generate a commutative subalgebra; scalar restriction uses its actual ring homomorphism. |
| Mathlib/LinearAlgebra/Prod.lean; Pi.lean | LinearEquiv.prodComm:655; prodAssoc:683; prodUnique:841; sumArrowLequivProdArrow:505 | Underlying linear maps used by 6.1. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean | Submodule.exists_isCompl_isCompl_of_finrank_eq:39, assumptions at 34–35 | Two subspaces, finite ambient dimension, arbitrary division ring; correctly consumed rather than replanned. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean | MonomialOrder.IsGroebnerBasis.basisQuotient:183; basisQuotient_apply:189 | Existing standard-monomial quotient basis requires a Gröbner basis and unit-leading-coefficient hypotheses. The design's new work includes identifying the truncated box and the annihilator; no identical general annihilator theorem was found at the pin. |

Object searches covered length/freeness, common complements, equal-kernel transport, truncated polynomial rings, monomial ideals and their annihilators in both pinned libraries and through the roadmap service on main/open heads. A progress document mentioned a pure-power quotient declaration, but the named PurePower.lean file and declaration are absent at this pin; I did not treat that progress claim as evidence of duplication. The existing general quotient-basis infrastructure above remains available to the supplier addition.

I read scope and relevant sections of ZeroDimensionalIdeals, DeformationAndDerivedPatchingAlgebra and JetSchemesAndArcSpaces on main; the first two are active and are the homes relevant to R03. GroebnerGeometry §1.2 supplies general normal-form theory, not the reflected-annihilator statement. LieGroupoidsPoisson §G0.4, lines 357–362, uses the two-real-subspace complement lemma; it does not own the finite-family theorem. BabaiInvariantGroups, open pull request 7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md`, §4.1, line 260, concerns complements of finite groups, a different object. No second copy of this roadmap, conflicting head, dropped cited id, or cycle of ownership was found. The three automatically supplied closest-roadmap lists were empty.

Overlap check: read RankTestsAndBlockApproximation, DeformationAndDerivedPatchingAlgebra, ZeroDimensionalIdeals, GroebnerGeometry, JetSchemesAndArcSpaces, LieGroupoidsPoisson and BabaiInvariantGroups; Part I owns tuples/nearness/approximability, GroebnerGeometry owns standard-monomial normal forms, Tau Ceti owns the two-subspace complement theorem, and the general algebra additions belong to the two suppliers named in R03. No shared code/frame/extractor construction was found.

### Supplier resolution and order

Part I is available as `packages/RankTestsAndBlockApproximation/design/README.md`, not yet as a main/open-roadmap folder. Its §1.1, lines 36–49, supplies tuples, maps, exact sequences and products; §1.2, lines 56–76, supplies nearness, symmetry and its large-error case; §1.3, lines 78–97, supplies all five approximation rules, isomorphism/error/copy stability, and the empty-product rule even for negative error. It precedes this design in the merge order. The table lists every cross-roadmap prerequisite in the numbered sections; ranges are expanded so no supplier section is hidden.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | Tuple carrier and operators. |
| 3.5 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | Tuples, products, repertoires. |
| 3.5 | RankTestsAndBlockApproximation §1.2 | board design, line 56 | yes | Nearness. |
| 3.5 | RankTestsAndBlockApproximation §1.3 | board design, line 78 | yes | Approximation relation. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | Tuple formed from memory. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | Intertwining maps. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | board design, line 56 | yes | One common subspace for all letters. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | Products and short exact tuples. |
| 6.1 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | Coordinatewise products and exact sequences. |
| 6.1 | RankTestsAndBlockApproximation §1.2 | board design, line 56 | yes | Isomorphism then nearness. |
| 6.2 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | Spectators, copies and exact sequences. |
| 6.2 | RankTestsAndBlockApproximation §1.3 | board design, line 78 | yes | Splitting rule points from middle to product of ends. |
| 6.4 | RankTestsAndBlockApproximation §1.2 | board design, line 56 | yes | Frame comparisons. |
| 6.4 | RankTestsAndBlockApproximation §1.3 | board design, line 78 | yes | Transfer with one error increment. |
| 6.5 | RankTestsAndBlockApproximation §1.2 | board design, line 56 | yes | Symmetry. |
| 6.5 | RankTestsAndBlockApproximation §1.3 | board design, line 78 | yes | Products and nonempty-copy descent. |

The conventions, layer dependency paragraphs and supplier contracts repeat these same three resolved sections. No supplier addition is currently declared; R03 identifies the additions the plan needs. All internal Needs edges were read, including the distinction between the forward-looking framing Check in 3.4 and the prerequisites used to define framing.

Dependency-check output:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 54 roadmaps, 187 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:379: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:398: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:398: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:617: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:637: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:660: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:683: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:717: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:717: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:743: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:743: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:778: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:778: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:800: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:800: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 15 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headlines and downstream use

The overview headlines are free corners and their staircase dimensions (§§2.3–2.4), goodness from layers and its stability (§§4.1–4.4), extraction with its five clauses (§§3.5,6.4), and common complements (§1.3). The design additionally plans general algebra signatures and extractor consequences. There is no Suggested.lean in the supplied design: no import, binder, one-tactic-padding or elaboration verdict is claimed. In particular the free-corner headline must be checked against the actual signature file when it is produced; a list of planned signatures is not evidence that it is stated.

Downstream use: goodness and stability, 5 clauses: setup/laws/size → §§3.1–3.2; layerwise interpolation → §4.1; exact extension with middle laws → §§3.3,4.2; finite product with summed rank → §4.3; positive iterated copies with multiplied rank → §4.4. R01 is the discrepancy in the plan's first clause.

Downstream use: extraction of a tuple, 7 clauses: field cardinality and setup → §§1.3,3.1,5.3; tuple alphabet → §3.1 and Part I §1.1; chosen output for every code → §6.4; dimension rP² → §§2.4,5.2,5.4; three framing requirements → §§3.4,5.4; equal-rank agreement gives one-error nearness → §§3.4,5.6 and Part I §1.2; finite-product compatibility → §§4.3,5.7,6.1,6.4. Every clause is specified in the README.

Downstream use: approximation descent from a jet-like iterated extension, 6 clauses: positive Iter(A,n,D) with middle laws → §3.3; good A and D → §4.4; repertoire and real error → Part I §§1.1,1.3; fixed nonempty witness independent of repertoire, error and spectator → §6.2; compatible frame and zero-cost descent → §§5.7,6.3; single error increment e+1/N → §§5.6,6.4. The design supplies this algebraic statement; a geometric construction of the input code is expressly outside its scope.

### Source wording, arrangement and scope

I compared the 15 sampled passages and five further passages (§§2.5,3.1,3.3,5.2,5.6) with their formal-library declarations/proofs, and the seven manuscript-comparison rows with §11. No passage reproducing source prose or a source table was found. Definitions and forced formulas agree mathematically; the exposition supplies its own routes, boundary cases and generalisations. There is no supplied Lean file whose binder names could be checked for adaptation.

All 30 numbered sections have an OAI26lib Locator paragraph; the other substantive source group is the manuscript comparison. The formal library has no standalone table of contents in these files: its module headings and import structure were compared instead. The design separates general algebra from corners, and separates goodness from frame construction even where the source puts them in one module. The main chain is forced by §2.3→§2.4, §3.2→§4.2, §5.1→§5.2→§5.3→§5.4, and §§5.6–5.7→§6.4. The source's placement of goodness-from-layers in Proof.lean does not dictate this roadmap's earlier Layer 4. No source-arrangement finding results.

Source independence: 27 passages compared with 2 sources; no copied prose or reused table found. OAI26lib supplies 30 of 30 numbered-section Locator paragraphs (the manuscript comparison is separate). Module headings/import structure compared with OAI26lib: independently organised around dependencies; no standalone contents page exists in the fetched modules.

Research link: The code, frame and extraction machinery is OpenAI's 2026 formal development accompanying its Tate-conjecture manuscript. OAI26TCD §11, especially Proposition 11.3 and Lemma 11.6, connects frame choice and tuple comparison to branch sections and jets. The README distinguishes this motivation from the formal library's actual theorem.

Scope: POSSIBLY OUT OF SCOPE — The subject is algebra and linear algebra. OAI26lib is an OpenAI code repository (2026), and OAI26TCD an unrefereed OpenAI preprint (2026); decision 1 covers their carried theory. The finite-field extraction headline is explicitly absent from OAI26lib, and no refereed source or other approved formal development carrying that extension was established. Its mathematical derivation checks, but the scope exception cannot automatically be extended to it. The lowest prerequisites are present at the pins.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No Suggested.lean was supplied, so binder retention, imports and the one-tactic probe on every admitted theorem could not be run. No Lean process was started.
- The current texts of TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII were not available among the supplied board packages, main roadmaps or open-head results. Their proposed consumer relationship is described in the target material, but the detailed claims about their present contents were not certified. DivisorClassesOnSurfacesOverFiniteFields has board material, but no current design README in this checkout. None is used as a prerequisite.
- Source-library formal verification was not rerun. Reading complete proofs without admissions is not an independent elaboration of that repository.
- The source manifest records Apache-2.0; the fetched module texts contain no licence notices, and the repository licence text was not independently inspected. No source code was copied into either deliverable.
- The pull-request author's identity was not supplied, so the personal-authorship comparison could not be made independently. The approved-source portion remains covered by the maintainers' decision; the extra finite-field headline is flagged separately.

Automatic checks set aside as false positives: all 15 quoted UNRESOLVED lines concerning RankTestsAndBlockApproximation §§1.1–1.3. The supplier exists in its board design, with the exact contents and locations resolved above, and is earlier in the merge order. No other automatic check was set aside.

## Source issues

- none

## For the human reviewers

- The finite-field extraction headline in README §§5.3 and 6.4 is expressly not carried by OAI26lib; no refereed citation for it is supplied. Decide whether this extension is covered by the scope decision or needs separate source support.
- The manifest attributes Apache-2.0 to OAI26lib and OAI26TCD. The original repository licence text was not inspected; the design supplies no Lean file yet, so any eventual adaptation of source declarations still needs its licence check.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f2fcd6c84f8b45e65efcf44f91efb10bf85a1856", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-30"} -->
