<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7901641184 -->
Review (codex) of eeefbcc

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The subject is algebra and linear algebra, with native linear-algebra prerequisites at the pins. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; decision 1 covers their carried theory. The finite-field extraction headline is expressly absent from that formal source, and no refereed source carrying this extension is supplied or was established in the inspected sources. Its derivation checks, but the exception does not automatically cover a new headline generalisation.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 27 passages compared with 2 sources; no copied prose or reused source material found. Largest share OAI26lib, 28 of 28 numbered-section Locator paragraphs; its module headings/import structure and OAI26TCD's contents were compared, and the organisation is independent and dependency-driven.

**Research link:** OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6, relates frame choice and tuple comparison to branch sections and jets. The README correctly distinguishes the manuscript formulation from the formal library theorem.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two algebra prerequisites remain planned gaps rather than supplied sections.

   The corner layer cannot consume the promised supplier sections as written. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the Needs lines of §§2.1, 2.3 and 2.4 (lines 137, 177 and 203) cite sections this roadmap adds, while the supplier contracts (lines 840–848) only describe them. In `packages/RankTestsAndBlockApproximationPartII/design/plan.json`, lines 118, 213–214 and 276 still use `gap:` prerequisites, and lines 1352–1377 retain two planned gaps. The package has neither `additions.json` nor the two addition units. I opened the suppliers on main: `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` §7.5, line 1442, supplies local freeness and lifted residue bases, but not the finite-length equality criterion; its Layer 7 ends at §7.10, line 1566. `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` Layer 2 ends at §2.4, line 285, without the general reflected-annihilator result.

   Materialise the already-written general statements as `additions/length-test-for-freeness.md` for DeformationAndDerivedPatchingAlgebra §7.11 and `additions/monomial-ideals-of-truncated-polynomial-rings.md` for ZeroDimensionalIdeals §2.5, with the corresponding records in `additions.json` and the declarations required by the suppliers' signature files. Cite those numbered sections in the Needs lines and contracts, and resolve the plan's gap prerequisites to them. Keep the existing statements and examples: over k[ε]/ε² the lengths are 1 < 2 and 3 < 4, while in k[x,y]/(x²,y²) the annihilator of (x,y) is k·xy. These computations validate the proposed mathematics; they do not supply the missing sections. Avoiding a section-check diagnostic by citing a future section only by title does not complete this repair.

**Summary.** Possibly out of scope: the finite-field extraction extension is not carried by the approved formal source, and no refereed source for it is supplied. The two mathematical omissions in the plan are repaired, but the two supplier additions remain planned gaps rather than supplied sections. There is one P2 finding, no small corrections and no format notes; the scope question is separate from the verdict.

## Verified sound

### Previous findings and repair checks

The earlier mathematical computations are retained only for unchanged statements where the earlier report supplied actual values. I reread all 28 numbered groups, checked the changed passages and their repeated patterns, and independently checked the 15 seeded targets below. The JSON plan contains 28 targets and 64 Checks. There were no maintainer notes to adjudicate.

| Earlier remark | Repaired passage and verification | Status |
|---|---|---|
| F01, code size omits laws | Plan §3.2, line 416: “it has size (q, r) if it obeys the laws of q” and “S is finite-dimensional”. README §3.2, line 285, now tests identity operators. Codes.lean, Code.Size, requires both fields. The identity example has x^m = id ≠ 0 and is excluded. | Repaired |
| F02, empty zero staircase | Plan §2.1, line 132: “for m ≥ 1, κ = 0 gives J”. For m = 0 on J = k, the empty sum is 0, of dimension 0 rather than 1; for m = 1 the identity-image summand gives J. All remaining constant-zero staircase claims in §2.4 have mB > 0. | Repaired |
| F03, ownership of general algebra | README lines 840 and 846 say “Section this roadmap adds”; the plan names DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5. Ownership and the general statements are now recorded, but no addition units or records are present. | Partly repaired; R01 |
| C01, equal-kernel transport source generality | README line 48: “Transport along equal kernels (1.2) is the library's general statement Extraction/Near.lean, gauge, with the same hypotheses.” Near.lean, lines 34–40, has arbitrary source, finite equal-dimensional targets and equal kernels. | Repaired |

The repair also added finite dimension to corner size in plan §2.1, matching README line 120 and Codes.lean, Corner.Size. The renumbering of the two remaining Layer 1 sections is consistent: §5.3 consumes common complements (§1.1), and §5.6 consumes equal-kernel transport (§1.2). No residual reference treats either as the former length or monomial-ideal section.

No route-specific prime restriction, computational algorithm, copied passage, option override or sorry'd data occurs in the reviewed design. Part I's tuples, nearness and approximation rules are cited as inputs; the new mathematics develops corners, codes and extraction. No existing main-roadmap layer is removed by this design.

### Seeded source sample

The source is OAI26lib at commit 25d68c0 throughout this table. Paths are relative to its RankTests folder. These are formal source files with declaration locators, not numbered printed pages. I read the relevant declarations, standing binders and proof steps. The ten named modules were available in the recorded source cache; no fetch or manifest change was needed. No locator was marked unverified by the author. Explicit generalisations are distinguished from what the source proves.

| Target | Locator opened | Support and hypotheses |
|---|---|---|
| 1.2 Transport along equal kernels | Extraction/Near.lean, gauge, lines 34–50 | Arbitrary source S, finite-dimensional targets of equal finrank, equality of zero fibres. Exactly the generality claimed. |
| 2.1 Corners, laws and size | Codes.lean, lines 39–91; Extraction/Corner.lean, Laws.vanish, Laws.add, coarse, Laws.coarse, Hom.sq | Bare corners carry two operators; commutation and nilpotence belong to Laws, finite dimension to Size. Quotient-map and coarse-power directions agree. |
| 2.2 Generation | Extraction/Corner.lean, Laws.generate, lines 60–78 | No finite-generation assumption on V or J. Surjectivity modulo xJ+tJ and both nilpotence laws give the descending argument. |
| 2.4 Staircases and tails | Extraction/Corner.lean, Full.info, lines 130–165; Full.stair, 185–200; Full.tail, 205–219 | The source requires antitone bounded cutoffs and n ≤ m,B. The design labels arbitrary cutoffs and n as extensions; the hull and minimum formulas were checked independently below. |
| 2.5 Coarse corners | Extraction/Corner.lean, Laws.coarse_bij, lines 237–249 | Both spaces finite-dimensional, laws (aP,bP), surjectivity modulo tail_P and the dimension equality; no positivity restriction on a,b,P. |
| 3.2 Codes, layering and goodness | Codes.lean, Code.Size/Layer/Good, lines 115–132; Extraction/Strips.lean, Good.full, 29–32 | Laws and finite-dimensional sections are part of size; interpolation quantifies over every allowed family and every corner-value family. |
| 3.3 Morphisms, extensions, iterated extensions and products | Codes.lean, lines 134–176; CodeHom.lean, id/comp/symm/pi; Extraction/Sum.lean, single | Exactness on both sections and corners; middle laws in the additive Iter constructor; Iter starts at one copy; componentwise products also make sense for arbitrary index types. |
| 4.3 Direct sums and finite products | Extraction/Sum.lean, Direct, laws, good, frame, Hom.Iso.direct, direct_pi; Codes.lean, Good.copies | Finite sums, bijective assembly on sections and corners, summed ranks, including the empty family. |
| 5.2 Blank spaces, strip spaces and queries | Extraction/Strips.lean, lines 38–199, especially Good.blank/strip_dim/query/coarse_zero | The strips are external sums, preserving their components. Dimension formula, weight-zero surjectivity, low-letter vanishing and naturality use the stated laws and goodness. |
| 5.6 Agreement gives near tuples | Extraction/Near.lean, Agrees.link, Link.memory/blank/test/bill_bound/near, Frame.near_of_agrees | Equal rank, one-sided section codimension, equality of all box-polynomial relations, and one common kernel for all letters. The bound uses N > 0. |
| 5.7 Frames of extensions and direct sums | Extraction/Extension.lean, ExactRows.strips/sq/frame and Ext.frame, lines 116–203; Extraction/Sum.lean, Direct.frame, 83–109 | Given frames suffice over every field. Middle laws and quotient dimensions supply exactness; the lifted frame respects the maps on strips. |
| 6.1 Product isomorphisms | Extraction/Proof.lean, lines 31–82 | Coordinatewise isomorphisms; the spectator is added to the middle and right terms, not to the kernel term. |
| 6.2 Descent of tuples | Extraction/Proof.lean, Desc/Desc.app/Desc.ses, lines 84–104 | A fixed finite nonempty I precedes the universal quantifiers over repertoire, real error and spectator. Splitting has the required direction. |
| 6.3 Descent of frames | Extraction/Proof.lean, Iter.desc, lines 140–150 | Arbitrary field; induction uses already-given frames and compatible extension frames. The infinite-field binder starts later, at line 157. |
| 6.5 Consequences for any extractor | Codes.lean, Extractor.hom/app_pi/app_copies/app_of_copies, lines 257–277 | Arbitrary field once an extractor is given; reverse descent from copies requires a nonempty index type. |

For the other headlines, I also opened Frame.lean, simultaneous and Good.frame (lines 33–75), Corner.lean, Full.head and Laws.zero_coeff (86–128), Extension.lean, ExactRows.good (126–143), and Proof.lean, of_layer/Iter.good/extractor (113–138, 163–187). The latter extractor theorem has an infinite-field binder. The design's finite-field version replaces only the simultaneous-complement input by its cardinal-bound generalisation.

### Adversarial computations

Write A_(m,B) = k[x,t]/(x^m,t^B). For a nonzero good-code model, take q₀ = (d,c,h,L,N,b) = (2,0,1,14,1,58), and four distinct points α_σ over ℚ (also available over 𝔽₄). At x-level j use polynomials f_j(z) of degree < 2(s−j), evaluated as f_j(α_σ+t) modulo t^B. For any allowed staircase, the required total number of coefficients at that level is ≤ 2(s−j); the pairwise coprime powers of z−α_σ give surjectivity. Thus these are actual good-code examples. The dimensions below come from these polynomial spaces, not from assuming an arbitrary code good.

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| 1.1 common complements | Two coordinate quotients of k²; all three lines of 𝔽₂²; empty family | Diagonal U maps (a,a) to a under each quotient, ranks 1=1; each of the three possible lines meets itself in dimension 1, not 0; empty family permits dim U=0 | Cardinal condition sufficient; excluded small-field case fails | None |
| 1.2 transport | α(z)=(z,0), β(z)=(0,z); unequal targets | Both kernels 0; swap·α(1)=(0,1)=β(1), while id·α(1)=(1,0); dimensions k and k² are 1≠2 | Equal target dimensions matter | None |
| 2.1 corner size and zero staircase | A_(2,2); k⁴ with zero operators; m=0 and m=1 on k | First head dimension 1 and total 4=1·2·2; second head dimension 4>1; zero staircase dimensions 0≠1 at m=0 and 1=1 at m=1 | Repaired plan excludes both wrong cases | F02 repaired |
| 2.2 generation | f(1)=1 and f(1)=x in A_(2,2); m=0 under laws | Synthesis ranks 4 and 2; head-map ranks 1 and 0; zero-window source and target dimensions 0=0 | Head surjectivity necessary | None |
| 2.3 freeness and reflection | A_(2,2), z₁₁=1; m=0,r=1 | Head dimension 1=r, synthesis 4→4 bijective; xt·xt=0 but opposite monomial 1 gives xt≠0; zero window head 0≠1 | Opposite direction and positivity correct | None |
| 2.4 arbitrary staircase | (m,B,κ)=(2,2,(0,1)), (2,2,(1,0)), (2,3,(3,1)), (2,3,(8,7)) | Hulls (0,0),(1,0),(3,1),(3,3); quotient dimensions 0,1,4,6 equal hull sums 0,1,4,6 | Non-antitone and out-of-box cases covered | None |
| 2.4 arbitrary tails | A_(2,3), n=0,1,2,3,4 | Quotient dimensions 0,1,4,6,6 equal min(n,2)min(n,3); n=3 gives 6≠9 | Truncated formula correct | None |
| 2.5 coarse corners | A_(4,4), P=2, V=span{1,x,t,xt}; P=0 | Exponents 2i+i′,2j+j′ cover 16 distinct positions, 16=2·2·4; P=0 laws force J=0 and ab·dim V=0 | Bijection and zero case agree | None |
| 3.2 repaired code size | q₀, J=k^(mB), x=t=id, S=0 | dim J=158430944=mB; head 0; every staircase J; x^m=id has rank 158430944≠0 | Laws now reject the old false-positive good code | F01 repaired |
| 3.2 genuine goodness | Polynomial model above; free corners with S=0 | dim S=147117812=Σ_j2(s−j), corner dim=158430944=mB; cutoff 1 at Y₀ has quotient dimension 3364, but zero sections map with rank 0 | Size alone still does not imply goodness | None |
| 3.3 exactness and iteration | A_(2m,B) between two A_(m,B); empty product | Middle dimension 2mB, x^m has rank mB≠0; empty product dimension 0; Iter constructors give 1 and n′+n″≥2, never 0 | Middle-laws and positive-copy conditions retained | None |
| 4.1 layer correction | q₀ polynomial model; rank 0 | Residual at j=m is x^m v=0; at j=0 it is v; correction u−u′ subtracts the x^(j+1)y term; zero rank has dimensions 0=0 | Sign and endpoints agree | None |
| 4.2 extensions | Split A→A×A→A, q₀ rank 1 | Tail_P dimensions 11316496,22632992,11316496; middle = sum of ends. At n=0 all are 0 | Exactness, rank addition and middle laws consistent | None |
| 4.3 direct sums | Empty, one and two copies of the model | Ranks 0,1,2; corner dimensions 0,158430944,316861888 = (Σr_i)mB | Includes empty family | None |
| 4.4 iteration | One and two copies | Ranks 1·1=1 and 2·1=2; dimensions mB and 2mB | Base and additive constructors agree | None |
| 5.1 strip conventions | q₀, j=0; H,a=0 and V,a=1 | H cutoffs (40310,6728,0,0); V (58,58,58,46864); each sums to 47038 and 47038+58=47096=ds | Payers and subtraction directions correct | None |
| 5.2 blanks, memory and queries | Model above, cutoff 0 and cutoff 1 at Y₀ | Bl(0) dimension 147117812; latter target/blank dimensions 3364 and 147114448, sum 147117812; memory 11316496=P²; strip bound 11511608, excess 195112 | Rank-nullity and memory dimensions agree; surjective query rank P² | None |
| 5.3 finite-field frames | d=2, k=𝔽₄; zero code over 𝔽₂ | H and V query counts 2<4 and 3<4; zero frame and memory dimensions 0=0 | Cardinal-bound extension works in these cases | None |
| 5.4 tuple of frame | Model at q₀ | hL·dim M=14·11316496=158430944=dim J; 28 letters, including 2 forced zero letters | Coarse synthesis and low-letter vanishing agree | None |
| 5.6 error estimate | q₀; N=2,b=116 | N=1: 29·58·3364·2=11316496=P². N=2: bill bound 90531968, twice this =181063936=13456² | Error is paid once, with N>0 | None |
| 5.7 glued frames | Split extension and two-summand direct sum of model | Frame-query dimensions P²+P²=2P²; memory sequence dimensions 11316496,22632992,11316496; inclusion (v,0) and projection (v,w)↦w have kernel/image dimension P² | Given frames glue without an infinite-field assumption | None |
| 6.1 products and spectator | dim t=1, dim u=2, dim v=1, dim x=3; two plus three copies | Spectator sequence dimensions 1→5→4, kernel dimension 1=dim image; copies 5·1=2·1+3·1 | Correct location of spectator and sum indexing | None |
| 6.2 descent | Split extension of two copies of w; empty proposed witness | Singleton witnesses combine to size 1+1=2, error e+0=e; empty witness has dim v^∅=0 even when dim v=1, whereas every tuple generated from zero templates has dim 0 | Nonempty witness excludes false descent | None |
| 6.3 frame descent | Iter(A,1,A), Iter(A,2,A×A) | Witness sizes 1 and 2; dimensions P² and 2P²; error remains e rather than e+1/N at the descent step | Induction retains quantifier order | None |
| 6.4 extraction | Zero code; model at q₀ and at N=2; d=2 over 𝔽₄ | Output dimensions 0 and rP²; query counts 2,3<4; one comparison changes e to e+1 and e+1/2, respectively, independently of copy count | All five extractor clauses supplied by the route | None |
| 6.5 consequences | Two copies, e=0,N=2; empty copies | Product dimension 2rP²; error 0+1/2=1/2 in both nonempty-copy directions; empty product dimension 0 regardless of r | Reverse implication correctly excludes empty I | None |
| Proposed length addition | A=k[ε]/ε²; M=k,A⊕k,A²; n=0; zero ring | Length/bound pairs 1/2,3/4,4/4; kernel lengths 1,1,0; empty and zero-ring equations 0=0. Over ℤ, ∞=2∞ with torsion | Finite-length equality criterion sound | R01 concerns supply |
| Proposed monomial addition | A_(2,2), ideals (x,t),(x),0,A; empty variable type | (#outside,dim Ann)=(1,1),(2,2),(4,4),(0,0); Ann(x,t)=kxt, Ann(x)=(x); empty box gives dim k=1=empty product | Reflection and membership tests agree | R01 concerns supply |
| Monomial hypothesis | Ideal (x−t) in A_(2,2), characteristics 2 and 3 | (x+t)(x−t)=0; x(x−t)=−xt≠0; annihilator dimension 2, contained monomials span only kxt of dimension 1 | Nonmonomial ideal is excluded | None |

I independently enumerated all 27 monomial ideals in boxes (), (1), (2), (3), (2,2), (2,3). In each case the reflected complement equalled the annihilator monomial set and taking the annihilator twice returned the ideal. I also checked 288 strip endpoint cases with d=2,3; c=0,1; h=1,2; N=1,2; both sides and endpoint strip indices: budget equality, credit ≥ P ≥ taper and adjacent antitonicity all held. These finite computations support the examples; the general assertions still require their stated proofs.

### Pinned declarations and ownership

The manifest pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008, matching the plan. I opened these declarations at those pins:

| File | Declarations and lines | Relevant conditions |
|---|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean | iUnion_ssubset_of_forall_ne_top_of_card_lt:33; exists_forall_notMem_of_forall_ne_top:90 | Field, arbitrary ambient module, strict cardinal bound; infinite-field corollary. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean | Submodule.exists_linearEquiv_restrict_eq:89 | Isomorphism of finite-dimensional subspaces extends to ambient automorphism. |
| Mathlib/LinearAlgebra/Isomorphisms.lean; Dimension/Free.lean | LinearMap.quotKerEquivRange:38; LinearEquiv.ofFinrankEq:260 | Quotient by actual kernel; finite free equal-rank targets. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean | finrank_range_add_finrank_ker:173; injective_iff_surjective_of_finrank_eq_finrank:204 | Finite source for rank-nullity; finite equal-dimensional source and target for the equivalence. |
| Mathlib/Algebra/Module/Projective.lean; LinearAlgebra/Basis/VectorSpace.lean | LinearMap.exists_rightInverse_of_surjective:106; exists_leftInverse_of_injective:240 | Projective target for a section; vector-space injection for a retraction. |
| Mathlib/Algebra/MvPolynomial/Eval.lean; Algebra/Algebra/Subalgebra/Lattice.lean; Algebra/Module/RingHom.lean | MvPolynomial.aeval:576; Algebra.isMulCommutative_adjoin:760; Module.compHom:57 | Pairwise commuting generators give a commutative subalgebra; restriction uses a ring homomorphism. |
| Mathlib/LinearAlgebra/Prod.lean; Pi.lean | prodComm:655; prodAssoc:683; prodUnique:841; sumArrowLequivProdArrow:505 | Coordinate maps underlying tuple isomorphisms, with the zero factor represented by a unique module. |
| Mathlib/RingTheory/Length.lean | Module.length:30; length_eq_zero_iff:47; length_eq_add_of_exact:168; length_pi:245; length_of_free_of_finite:271; length_eq_finrank:292 | Exactness binders at 162–166; finite length permits cancellation; finite dimension for finrank comparison. |
| Mathlib/RingTheory/LocalRing/Length.lean; LocalRing/Module.lean | IsLocalRing.length_restrictScalars:55; map_mkQ_eq_top:68 | Compatible scalar tower and local algebra map; finite generation for Nakayama. The proposed residue-field degree is one. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean; Basic.lean | mem_ideal_span_monomial_image:44; basisMonomials:201 | Monomial membership by support; polynomial basis before taking the quotient. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean | Submodule.exists_isCompl_isCompl_of_finrank_eq:39 | Two equal-dimensional subspaces in a finite-dimensional ambient space over a division ring. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean | MonomialOrder.IsGroebnerBasis.basisQuotient:183; basisQuotient_apply:189 | Existing standard-monomial quotient basis requires a Gröbner basis and unit leading coefficients. It does not itself identify the proposed reflected annihilator. |

Object searches covered common complements, equal kernels, length/freeness, truncated polynomial rings, monomial annihilators, good codes, strip spaces and extractors in the pinned libraries, board packages, and the roadmap service's main/open-head results. No second owner of the family-complement, corner, frame or extractor constructions was found. Part I owns the tuple/approximation language. GroebnerGeometry §1.2 (README line 176) records the standard-monomial infrastructure already in Tau Ceti. JetSchemesAndArcSpaces §0.1 (line 100) treats a single truncated variable over arbitrary base rings, not the multivariable reflected-annihilator result. LieGroupoidsPoisson §G0.4 (line 357) uses a common complement for two real subspaces. BabaiInvariantGroups, pull request 7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md` §4.3 (line 296), concerns complements of finite groups, not subspaces.

The three supplied closest-roadmap lists were empty. No conflicting change to this roadmap, dropped cited section, revision-only citation, or second copy on main was reported; the actual supplier boundaries were read as above. The board index was read before checking unavailable consumers.

Overlap check: the three closest-roadmap lists contain no names; additionally read RankTestsAndBlockApproximation, DeformationAndDerivedPatchingAlgebra, ZeroDimensionalIdeals, GroebnerGeometry, JetSchemesAndArcSpaces, LieGroupoidsPoisson and BabaiInvariantGroups. Part I owns tuples/nearness/approximability; Tau Ceti owns two-subspace complements and standard-monomial normal forms; the two general algebra additions belong to the suppliers named in R01. No shared ownership of codes, frames or extraction was found.

### Supplier citations and order

Every cross-roadmap Needs citation is listed below, including the changed supplier references. Part I is the readable board design `packages/RankTestsAndBlockApproximation/design/README.md`; its §§1.1, 1.2 and 1.3 start at lines 36, 56 and 78. They supply the exact carriers and rules used. It appears at line 513 of `merge-order/ORDER.txt`. The two algebra suppliers are on main. The conventions, layer dependency paragraphs and contracts repeat these same dependencies.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals, proposed monomial-ideal section | Only proposed contract here; no addition unit | Not supplied | R01; intended §2.5. |
| 2.3 | DeformationAndDerivedPatchingAlgebra, proposed length section | Only proposed contract here; no addition unit | Not supplied | R01; intended §7.11. |
| 2.3 | ZeroDimensionalIdeals, proposed monomial-ideal section | Only proposed contract here; no addition unit | Not supplied | R01. |
| 2.4 | ZeroDimensionalIdeals, proposed monomial-ideal section | Only proposed contract here; no addition unit | Not supplied | R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | Board design, line 36 | Yes | Tuples and operators. |
| 3.5 | RankTestsAndBlockApproximation §1.1 | Board design, line 36 | Yes | Tuples, products, repertoires. |
| 3.5 | RankTestsAndBlockApproximation §1.2 | Board design, line 56 | Yes | Nearness. |
| 3.5 | RankTestsAndBlockApproximation §1.3 | Board design, line 78 | Yes | Five approximation rules. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | Board design, line 36 | Yes | Memory tuple. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | Board design, line 36 | Yes | Intertwining maps. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | Board design, line 56 | Yes | Common comparison subspace. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | Board design, line 36 | Yes | Products and short exact tuples. |
| 6.1 | RankTestsAndBlockApproximation §1.1 | Board design, line 36 | Yes | Coordinatewise operators. |
| 6.1 | RankTestsAndBlockApproximation §1.2 | Board design, line 56 | Yes | Compose nearness after an isomorphism. |
| 6.2 | RankTestsAndBlockApproximation §1.1 | Board design, line 36 | Yes | Copies, products and exact sequences. |
| 6.2 | RankTestsAndBlockApproximation §1.3 | Board design, line 78 | Yes | Splitting middle term into its ends. |
| 6.4 | RankTestsAndBlockApproximation §1.2 | Board design, line 56 | Yes | Compare frames. |
| 6.4 | RankTestsAndBlockApproximation §1.3 | Board design, line 78 | Yes | One-error transfer and nonempty-copy descent. |
| 6.5 | RankTestsAndBlockApproximation §1.2 | Board design, line 56 | Yes | Symmetry. |
| 6.5 | RankTestsAndBlockApproximation §1.3 | Board design, line 78 | Yes | Finite products and copies. |

Dependency-check output:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 188 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:327: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:565: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:585: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:608: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:631: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 15 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headline coverage and downstream use

The overview headlines are free corners and staircase dimensions (§§2.3–2.4), goodness from layers and its stability (§§4.1–4.4), extraction (§§3.5,6.4), and common complements (§1.1). Extractor consequences (§6.5) are also in the planned signature list. This design has no Suggested.lean: there are no admitted theorems to probe, retained binders to inspect, or imports to validate. No missing-signature finding is inferred from the absence of a package-stage file. In particular, the planned list of headlines is not evidence that the free-corner assertion or extraction has already been stated formally.

Downstream use: goodness and stability, 5 clauses: setup/laws/size → §§3.1–3.2; layerwise interpolation → §4.1; exact extension with middle laws → §§3.3,4.2; finite product with summed rank → §4.3; positive iterated copies with multiplied rank → §4.4. The F01 discrepancy is repaired.

Downstream use: extracted tuple, 7 clauses: field bound and setup → §§1.1,3.1,5.3; alphabet and tuples → §3.1 and RankTestsAndBlockApproximation §1.1; output for every code → §6.4; dimension rP² → §§2.4,5.2,5.4; three framing requirements → §§3.4,5.4; equal-rank agreement gives nearness → §§3.4,5.6 and RankTestsAndBlockApproximation §1.2; product compatibility → §§4.3,5.7,6.1,6.4. The internal statements specify these clauses; their general algebra supply remains R01.

Downstream use: approximation descent from iterated extensions, 6 clauses: positive Iter with middle laws → §3.3; goodness of the iterated extension → §4.4; repertoire and real error → RankTestsAndBlockApproximation §§1.1,1.3; fixed nonempty witness independent of repertoire/error/spectator → §6.2; compatible frame and zero-cost descent → §§5.7,6.3; single error increment e+1/N → §§5.6,6.4. No geometric construction of the input code is claimed here.

### Source independence and scope

For wording, I compared the 15 sampled passages, five further passages (§§1.1,2.3,3.4,4.1,5.3), and the seven manuscript-comparison rows with their source locations. No copied prose, source table, figure or example list was found. The mathematical formulas and formal signatures impose much of the terminology; the prose routes and boundary cases are independently expressed.

OAI26lib supplies all 28 numbered-section Locator paragraphs. Its module headings/import structure has no standalone contents page. The roadmap separates general linear algebra, corners, code definitions, goodness, frames and extraction; in particular, goodness-from-layers is moved out of the source's final Proof.lean module. Dependencies §2.3→§2.4, §3.2→§4.2, §5.1→§5.2→§5.3→§5.4 and §§5.6–5.7→§6.4 force the main sequence. This is not a one-to-one adoption of source sections. OAI26TCD's contents and §11 were also read: its three subsections concern branch diagrams, frames and transition coefficients, with different scope from these six layers. Printed pages 53–55 support the comparison's definition/proposition/lemma locators.

Source independence: 27 passages compared with 2 sources; no copied prose or reused source material found. Largest share OAI26lib, 28 of 28 numbered-section Locator paragraphs; its module headings/import structure and OAI26TCD's contents were compared, and the organisation is independent and dependency-driven.

Research link: OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6, relates frame choice and tuple comparison to branch sections and jets. The README correctly distinguishes the manuscript formulation from the formal library theorem.

Scope: POSSIBLY OUT OF SCOPE — The subject is algebra and linear algebra, with native linear-algebra prerequisites at the pins. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint; decision 1 covers their carried theory. The finite-field extraction headline is expressly absent from that formal source, and no refereed source carrying this extension is supplied or was established in the inspected sources. Its derivation checks, but the exception does not automatically cover a new headline generalisation.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No Suggested.lean accompanies this design. The one-tactic probe, `#check @name` binder comparison, import validation and warning check therefore cannot be performed; no Lean process was started.
- The general algebra statements are mathematically specified, but supplier-unit placement, numbering, Needs lines and signatures cannot be reviewed as additions because no addition files are present. This is R01, not a condition attached to acceptance.
- Current designs for TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII were not available in the supplied board index, readable packages or named open-roadmap list. DivisorClassesOnSurfacesOverFiniteFields has board target/report material but no design README here. Claims about those consumers' current contents were not certified; none supplies a prerequisite.
- The source development was inspected as text, not independently built. The manifest records Apache-2.0, but its original repository licence text was not independently inspected. No source code was copied into the deliverables.
- The target pull-request author's identity was not supplied, so personal-authorship comparison is not independently established. The approved-source theory falls under decision 1; the extra finite-field headline is separately flagged above.

Automatic checks set aside as false positives: the 15 quoted UNRESOLVED lines concerning RankTestsAndBlockApproximation §§1.1–1.3. Those sections exist in the earlier board design at the locations resolved in the supplier table, with the required statements. No CYCLE, UPWARD, HELD, NO-NEEDS or UNSECTIONED line was reported. No other automatic diagnostic was set aside.

## Source issues

- none

## For the human reviewers

- README §§5.3 and 6.4 extend extraction to finite fields with at least 2d elements; OAI26lib Frame.lean, Good.frame, and Proof.lean, extractor, assume an infinite field. No refereed source for the extension was established.
- The manifest records Apache-2.0 for OAI26lib and OAI26TCD. The original licence text was not inspected; any eventual adaptation of formal declarations needs its licence checked.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "eeefbccbd63e203d9422e5e3b41f2fc8b60a9a19", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~2", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
