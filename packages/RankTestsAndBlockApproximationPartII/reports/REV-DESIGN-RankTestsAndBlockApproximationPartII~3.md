<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7902952812 -->
Review (codex) of c55d440

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The field is algebra and linear algebra, built on native formalised linear algebra. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. The finite-field extraction headline is explicitly absent from that formal source, and no refereed source for this extension was supplied or established in the inspected texts. Its proof route checks; extending the scope exception to this additional headline requires a maintainer decision.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 27 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-group Locator paragraphs; its module organisation and OAI26TCD's contents were compared: the roadmap's arrangement is independent and dependency-driven.

**Research link:** OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, not a claim that the two formulations coincide.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two algebra prerequisites are still planned additions rather than supplied sections.

   The corner layer still cites prerequisites that its suppliers do not contain. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the Needs lines of §§2.1, 2.3 and 2.4 (lines 137, 177 and 203) now cite ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11 explicitly. I opened the suppliers on main: `TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, line 285, starts its last Layer 2 unit, §2.4, on joint eigenvectors; `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`, line 1566, starts its last Layer 7 unit, §7.10, on the coefficient spectral sequence. Neither supplies the proposed section. The plan still uses `gap:` prerequisites at lines 118, 213–214 and 276, and retains the two entries beginning at line 1352. Their `detail` fields now contain substantial unit text, but there is still no `additions.json` or addition unit in the package.

   Re-raised: F01. The design-stage objection does not satisfy the governing rule of this review, which expressly makes a planned supplier gap a finding and requires a record for each planned addition. The smallest repair is to materialise the already-written units as `additions/length-test-for-freeness.md` and `additions/monomial-ideals-of-truncated-polynomial-rings.md`, with their records in `additions.json`, and the signature addition required by ZeroDimensionalIdeals' practice. Resolve the plan's gap prerequisites to the supplied sections; keep the two results in their settled supplier ownership. This requires no new mathematical design. For the length criterion, the test pairs over k[ε]/ε² remain 1 < 2, 3 < 4 and 4 = 4; for the monomial addition in k[x,y]/(x²,y²), Ann(x,y) = k·xy and Ann(x) = (x). The new unit text gives the correct statements on these instances. If the design lane cannot materialise these files, the staging conflict requires a maintainer decision rather than another change of citation wording.

**Summary.** Possibly out of scope: the finite-field extraction headline extends beyond the approved formal source, with no refereed source supplied for that extension. The mathematical repair is sound, but the two supplier additions remain embedded plans rather than supplied sections. There is one P2 finding, one small correction and no format notes; the scope question does not determine the verdict.

## C01 — The two Checks in §5.5 do not test the comparison construction.

In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, lines 589–590, the identity substitution gives op(λ)v = op(λ)v for every candidate family of operators, including an incorrectly chosen family; the zero substitution gives 0 = 0 for every linear candidate with p(0) = 0. Both are true, but neither detects a wrong comparison. They can remain as boundary examples; label them that way rather than as tests distinguishing the construction. This does not affect the theorem, whose hypotheses and source were checked.

## Verified sound

### Previous finding and repair

The previous round has one blocking finding, F01, and no small corrections or format notes. There are no maintainer notes to adjudicate.

| Earlier finding | Repaired passage and verification | Status |
|---|---|---|
| F01: algebra prerequisites remain gaps | README line 137 now says “ZeroDimensionalIdeals §2.5 (monomial ideals of truncated polynomial rings)”; line 177 names “DeformationAndDerivedPatchingAlgebra §7.11 (the length test for freeness)”. Both plan entries now include “Unit, as the package writes it into the supplier” followed by the proposed unit. The numbering and proposed mathematical text are present; the sections and addition records are not. | Partly repaired; R01 |

I also checked that the earlier repaired patterns have not returned: plan §3.2 includes the laws and finite-dimensional sections in size; §2.1 restricts the constant-zero staircase assertion to m ≥ 1; §2.4 assumes mB > 0; §1.2 keeps an arbitrary source and finite equal-dimensional targets. The two generic algebra statements remain assigned to their settled suppliers, rather than being renamed as corner-specific results.

All 28 numbered target groups and the 64 plan Checks were read. For unchanged targets, the preceding round's actual numerical adversarial rows were retained as evidence, not its unsupported summaries. The 15 seeded groups were checked again against the source. §§3.1, 3.4, 3.5 and 5.5, which lacked their own numerical rows in that report, received the computations below. The new unit text was checked in full, including zero and empty cases and the monomial hypothesis. No source was fetched or manifest entry changed.

No computational algorithm, route-specific prime restriction, copied passage, option override, sorry'd data, machine path or change of an existing roadmap's tracked layer was found in the design. This Part II imports Part I's tuples, nearness and approximability and develops corners, codes and extraction. Its general finite-field statements are mathematical extensions, not restrictions to selected primes.

### Seeded source sample

All locations below were read in OAI26lib at commit 25d68c0, with their standing binders and relevant proof steps. File paths in this table are relative to its RankTests folder. These are declaration locators in formal source files, not printed theorem/page references. The README explicitly identifies the extensions beyond the source. No author-marked unverified locator was found.

| Target | Source opened | What the source supplies |
|---|---|---|
| 1.1 Common complements | Extraction/Frame.lean, simultaneous, lines 33–62 | Infinite field, finite-dimensional source, finite nonempty family, surjections to equal-dimensional finite targets. The design explicitly generalises this using the pinned cardinal-bound avoidance lemma, and handles the empty family separately. |
| 2.1 Corners, laws and size | Codes.lean, Corner through Corner.Hom, lines 39–91; Extraction/Corner.lean, Laws.vanish, Laws.add and coarse | Bare corners have two operators; Laws imposes commutation/nilpotence; Size imposes finite dimension, the total dimension and the head bound. The generic polynomial-ring addition is separate. |
| 2.2 Generation | Extraction/Corner.lean, Laws.generate, lines 60–78 | Surjectivity modulo xJ+tJ and both nilpotence laws; no finite-generation assumption on V or J. |
| 3.1 Setups and allowed families | Codes.lean, Setup and Allowed, lines 15–37 and 99–102; Extraction/Taper.lean, lines 27–56 | All five numerical bounds, P=b², finite sites/letters, antitone cutoffs and the layerwise budget. The positivity deductions in the README are valid. |
| 3.2 Codes, layering and goodness | Codes.lean, Size/Layer/Good, lines 115–132; Extraction/Strips.lean, Good.full, lines 29–32 | Laws and finite-dimensional sections are part of size; goodness quantifies over every allowed family and every family of corner values. |
| 3.3 Morphisms, extensions, iteration and products | Codes.lean, lines 134–176; CodeHom.lean, id/comp/symm/pi; Extraction/Sum.lean, single | Exactness on sections and corners; middle laws in the additive Iter constructor; Iter begins at one copy; arbitrary products are defined without claiming finite-dimensionality for them. |
| 3.5 Extractors | Codes.lean, Extractor, lines 200–210 | All five clauses, good inputs for product comparison, common rank for agreement, and real error e in descent. No infinite-field condition in the definition. |
| 4.2 Extensions | Extraction/Extension.lean, ExactRows.right/correct/good and Ext.good, lines 79–143 and 189–192 | Right exactness on square quotients, correction using the left good code, and goodness of the middle code with its laws explicitly assumed. |
| 4.3 Direct sums and finite products | Extraction/Sum.lean, Direct.laws/good, Hom.Iso.direct, direct_pi; Codes.lean, Good.copies | Finite sums, bijective assembly on sections and corners, summed ranks, and the empty family. |
| 4.4 Iterated extensions | Extraction/Proof.lean, Iter.good, lines 135–138 | Base isomorphism through a one-term direct sum; additive step uses extension goodness with middle laws. |
| 5.1 Sides, weights and strips | Extraction/Taper.lean, root through sum_taper, lines 58–146 onward | The root/payer directions, H/V weights, truncated taper, credit and budget identity agree. |
| 5.3 Frames | Extraction/Frame.lean, Frame and Good.frame, lines 64–75 | Goodness plus simultaneous bijectivity of weight-zero queries. The source existence theorem assumes an infinite field; the design supplies its cardinal-bound extension. |
| 5.6 Agreement gives near tuples | Extraction/Near.lean, gauge, Agrees.link, Link.memory/blank/test/bill_bound/near | Equal rank, all box-polynomial relations, one-sided section codimension, one common kernel for all letters and positive N. The source constructs the same error map. |
| 5.7 Frames of extensions and direct sums | Extraction/Extension.lean, ExactRows.strips/sq/frame and Ext.frame; Extraction/Sum.lean, Direct.frame | Given frames suffice over every field. Exact square dimensions and a lift on strips supply compatible middle frames and the claimed tuple maps. |
| 6.3 Descent of frames | Extraction/Proof.lean, Iter.desc, lines 140–150 | Induction over Iter using already-given frames. The infinite-field binder begins later, at line 157; it is not required here. |

Further source checks covered §1.2 (Near.lean, gauge), §2.4 (Corner.lean, Full.info/stair/tail), §5.2 (Strips.lean), §5.4 (Frame.lean, sections/synth_bij/frames), §5.5 (Frame.compare and Hom.Preserves.op), and §§6.2–6.5 (Proof.lean and Codes.lean). In particular, Proof.lean, Desc, lines 85–87, puts a fixed finite nonempty witness before the universal quantifiers over repertoire, error and spectator. The extractor theorem at lines 163–187 is in the infinite-field section. Nothing in that file certifies the finite-field generalisation as a theorem of that source.

### Adversarial values

Write A_(m,B)=k[x,t]/(x^m,t^B), with monomial basis. For a genuine nonzero good-code model take d=2,c=0,h=1,L=14,N=1,b=58, and four distinct points α_σ over k=ℚ or 𝔽₄. At level j use polynomials f_j(z) of degree <2(s−j), evaluated as f_j(α_σ+t) modulo t^B. Every allowed family's total requested coefficients at that level is at most 2(s−j), so the coprime powers of z−α_σ give the required interpolation. This is a good code, not an arbitrary code assumed good. Large dimensions below are computed from these spaces, without constructing matrices of that size.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 common complements | Coordinate projections k²→k; three lines of 𝔽₂²; empty family | Diagonal projects with ranks 1=1; each of the three possible candidate lines meets itself in dimension 1 rather than 0; empty family admits U=0, dim 0 | Cardinal condition works; excluded example fails | None |
| 1.2 equal kernels | α(z)=(z,0), β(z)=(0,z) | Both kernels 0; swap·α(1)=(0,1)=β(1), while id·α(1)=(1,0)≠β(1); dimensions 1≠2 obstruct unequal target variant | Direction and hypotheses correct | None |
| 2.1 size and staircases | A_(2,2); k⁴ with zero operators; m=0 and m=1 | Total/head dimensions 4/1 and 4/4; size needs head ≤1. Empty staircase on k has dim 0, while constant-zero nonempty staircase has dim 1 | Correct repaired boundary | None |
| 2.2 generation | f(1)=1 or x in A_(2,2); m=0 | Head-map ranks 1 or 0; synthesis ranks 4 or 2; zero-window source and target both dim 0 | Head surjectivity essential | None |
| 2.3 free corners and opposite monomial | A_(2,2), r=1, z₁₁=1 | Head dim 1=r; synthesis dimensions 4=4. xt·xt=0, but the opposite monomial 1 sends xt to xt≠0 | Correct reflection direction | None |
| 2.4 staircases | (m,B,κ)=(2,2,(0,1)), (2,2,(1,0)), (2,3,(3,1)), (2,3,(8,7)) | Hulls (0,0),(1,0),(3,1),(3,3); quotient dimensions 0,1,4,6 equal hull sums 0,1,4,6 | Arbitrary and out-of-box cutoffs correct | None |
| 2.4 tails | A_(2,3), n=0,1,2,3,4 | Quotient dimensions 0,1,4,6,6 equal min(n,2)min(n,3); at n=3, 6≠9 | Truncation correct | None |
| 2.5 coarse corners | A_(4,4), P=2, V=span{1,x,t,xt}; P=0 | 16 distinct exponent positions; 16=2·2·4. At P=0 laws force J=0 and the assumed equality forces ab·dim V=0 | Bijectivity and boundary correct | None |
| 3.1 setup and allowed family | Smallest setup, constant cutoff 1 at Y₀ | b=58, P=m=3364, B=47096, s=23548; ds=47096=B. Minimum budget is 2(23548−3363)=40370≥1; hull of cutoff 1 is 1 | Bounds and allowedness correct | None |
| 3.2 goodness | Polynomial model; free corners with S=0; identity operators | dim S=147117812; dim J=158430944=mB. Cutoff 1 at Y₀ requests 3364 dimensions, while S=0 gives rank 0. Identity x has rank(x^m)=158430944≠0 | Interpolation and laws reject different wrong models | None |
| 3.3 extensions and iteration | A_(2m,B) between two A_(m,B); empty product | Middle dim 2mB; rank(x^m)=mB≠0. Empty product dim 0. Iter constructors give 1 and n′+n″≥2, never 0 | Middle laws and positive copy count matter | None |
| 3.4 framing and agreement | Polynomial good code of rank 1; S′=0; site-injective identity | Framed tuple dim P²=11316496, not 0; low letters (i,0,0) have rank 0. With S′=0, codimension test is 147117812≤0+r; identity has codimension 0≤r and identical relation kernels | Dimensions and one-sided cost consistent | None |
| 3.5 extractor clauses | Empty family; one copy; N=2 | Empty product/output dims 0=0; one-copy dims rP²=rP²; e=0 becomes 0+1/2=1/2. A zero output on the nonzero good model would have dim 0≠rP² | Definition rules out trivial extractor | None |
| 4.1 layer correction | End levels j=m and j=0; zero rank | x^m v=0; x^0 v=v. Subtracting the correcting section leaves only staircase terms; zero-rank source/target dims 0=0 | Sign and endpoints agree | None |
| 4.2 extensions | Split good code A→A×A→A | Square dimensions 11316496,22632992,11316496; middle equals sum of ends. At n=0 all square dimensions 0 | Rank addition and quotient exactness consistent | None |
| 4.3 products | Empty, one and two copies | Ranks 0,1,2; corner dimensions 0,158430944,316861888=(Σr_i)mB | Empty family included | None |
| 4.4 iteration | One and two copies | Ranks 1·1=1 and 2·1=2; dimensions mB and 2mB | Base and additive rules agree | None |
| 5.1 strip conventions | Smallest setup, j=0, H/a=0 and V/a=1 | H=(40310,6728,0,0); V=(58,58,58,46864). Both sum to 47038; 47038+58=47096=ds | Payers and subtraction directions correct | None |
| 5.2 dimensions and queries | Polynomial model; cutoff 1 at Y₀ | Target/blank dims 3364 and 147114448; sum 147117812=dim S. Memory dim 11316496=P²; strip bound 11511608, excess 195112 | Rank-nullity and memory bound agree | None |
| 5.3 frames | d=2 over 𝔽₄; zero code over 𝔽₂ | H/V query counts 2<4 and 3<4. Zero frame and all its query targets have dimensions 0=0 | Cardinal extension passes both instances | None |
| 5.4 tuple of a frame | Polynomial model | 14·11316496=158430944=dim J; 28 letters, including 2 forced zero letters | Coarse synthesis and low-letter conditions agree | None |
| 5.5 comparison Checks | Identity substitution with any operator; zero substitution | T(v)=T(v), even after replacing T by T+id; at v=0 both sides 0 | True but nondiscriminating | C01 |
| 5.6 agreement error | N=1,b=58; N=2,b=116 | Bill bound 11316496=P² at N=1; bill bound 90531968 at N=2, and 2·90531968=181063936=13456² | Cost paid once; N>0 used | None |
| 5.7 glued frames | Split extension and two-term direct sum | Memory dimensions P²,2P²,P²; inclusion kernel 0, projection kernel dimension P²=image dimension; product query dimension 2P² | Given frames glue over any field | None |
| 6.1–6.2 spectators and descent | Dimensions 1→2→1, spectator dimension 3; empty witness | Spectator sequence 1→5→4, kernel/image dim 1. Witness sizes 1+1=2; error e+0=e. Empty witness gives dim v^∅=0 even when dim v=1 | Spectator placement and nonempty witness correct | None |
| 6.3 frame descent | Iter(A,1,A), Iter(A,2,A×A) | Witness sizes 1 and 2; memory dims P² and 2P²; descent preserves e, adding 0 | Quantifier order and zero-cost induction agree | None |
| 6.4 extraction | Zero code; polynomial model; d=2 over 𝔽₄ | Output dims 0 and rP²; query counts 2,3<4. Final comparison changes e to e+1 for N=1, e+1/2 for N=2, independently of copy count | Five clauses supplied internally | R01 concerns prerequisite delivery |
| 6.5 consequences | Two copies, e=0,N=2; empty copies | Product dim 2rP²; both nonempty-copy implications have error 1/2. Empty product dim 0 for every r | Reverse implication correctly excludes empty I | None |
| Length addition | A=k[ε]/ε²; M=k,A⊕k,A²; n=0; zero ring | Length/bound pairs 1/2,3/4,4/4,0/0; presentation-kernel lengths 1,1,0. Zero ring gives 0=n·0, all generators represent the unique basis map between zero modules | Equality criterion correct | R01 concerns delivery |
| Length local/residue forms | Same A; 𝔽₄ over 𝔽₂ | Residue generator counts 1,2,2; lengths 1,3,4. length_𝔽₄(𝔽₄)=1 whereas dim_𝔽₂(𝔽₄)=2 | Residue-degree-one condition necessary | None |
| Monomial addition | A_(2,2), ideals (x,t),(x),0,A; empty variables | Outside-box counts/annihilator dimensions (1,1),(2,2),(4,4),(0,0); Ann(x,t)=kxt, Ann(x)=(x). Empty-variable algebra has dim 1=empty product | Both membership directions and extremes correct | R01 concerns delivery |
| Monomial free-module and negative control | F=A_(2,2)², ideal (x,t); ideal (x−t) | dim F/(x,t)F=2=2·1; xt kills exactly vectors with zero constant terms. Ann(x−t)=span{x+t,xt}, dim 2; its monomials span only kxt, dim 1 | Monomial hypothesis cannot be dropped | None |

An independent finite enumeration checked all 27 monomial ideals in boxes (), (1), (2), (3), (2,2), (2,3): the reflected complement equalled the annihilator's monomial set, and the common-kernel test recovered the original ideal. A separate calculation checked 192 strip endpoint instances with d=2,3; c=0,1; h=1,2; N=1,2; both sides and endpoint strip indices. Budget equality, credit ≥ P ≥ taper and adjacent antitonicity all held. These support the examples; the general theorems use the stated proofs.

### Pinned declarations and duplication

The manifest pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins. Paths are library-relative.

| File | Declaration and line | Content used |
|---|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean | Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt:33; exists_forall_notMem_of_forall_ne_top:90 | Field; arbitrary ambient module; strict bound on finite family size; infinite-field corollary |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean | Submodule.exists_linearEquiv_restrict_eq:89 | Extension of a linear equivalence on finite-dimensional subspaces |
| Mathlib/LinearAlgebra/Isomorphisms.lean | LinearMap.quotKerEquivRange:38 | Quotient-to-range equivalence |
| Mathlib/LinearAlgebra/Dimension/Free.lean | LinearEquiv.ofFinrankEq:260 | Finite free modules of equal finite rank |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean | LinearMap.finrank_range_add_finrank_ker:173; injective_iff_surjective_of_finrank_eq_finrank:204 | Finite source for rank-nullity; finite equal-dimensional spaces for bijectivity |
| Mathlib/Algebra/Module/Projective.lean | LinearMap.exists_rightInverse_of_surjective:106 | Projective target and surjective map; applicable over a field |
| Mathlib/LinearAlgebra/Basis/VectorSpace.lean | LinearMap.exists_leftInverse_of_injective:240 | Kernel zero; provides the needed projection/retraction |
| Mathlib/Algebra/MvPolynomial/Eval.lean; Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean; Mathlib/Algebra/Module/RingHom.lean | MvPolynomial.aeval:576; Algebra.isMulCommutative_adjoin:760; Module.compHom:57 | Evaluation in the commutative generated algebra, then restriction of the action |
| Mathlib/RingTheory/Length.lean | Module.length_eq_zero_iff:47; length_eq_add_of_exact:168; length_pi:245; length_of_free_of_finite:271; length_eq_finrank:292 | Exact-sequence additivity, finite free lengths, and finite-dimensional field modules |
| Mathlib/RingTheory/LocalRing/Module.lean; Mathlib/RingTheory/LocalRing/Length.lean | IsLocalRing.map_mkQ_eq_top:68; IsLocalRing.length_restrictScalars:55 | Nakayama for finite modules; local scalar tower and residue-degree factor |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean; Mathlib/RingTheory/MvPolynomial/Basic.lean | MvPolynomial.mem_ideal_span_monomial_image:44; basisMonomials:201 | Monomial-by-monomial membership and polynomial basis; not the truncated annihilator theorem |
| Mathlib/LinearAlgebra/Prod.lean; Mathlib/LinearAlgebra/Pi.lean | LinearEquiv.prodComm:655; prodAssoc:683; prodUnique:841; sumArrowLequivProdArrow:505 | Native product/reindexing equivalences underlying tuple isomorphisms |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean | Submodule.exists_isCompl_isCompl_of_finrank_eq:39 | Two subspaces, finite ambient dimension, arbitrary division ring; already cited rather than reclaimed |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean | MonomialOrder.IsGroebnerBasis.basisQuotient:183 | Basis indexed by standard monomials, requiring a Gröbner basis and unit leading coefficients; does not state reflected annihilators |

Object searches covered main, the readable board designs and current open heads through `roadmaps grep`, including common complements, length/freeness, truncated polynomial rings, monomial annihilators, good codes and extraction. No second owner of the family-complement, equal-kernel transport, code/frame or extraction targets was found. Generic standard-monomial bases are already supplied by Tau Ceti and recorded in GroebnerGeometry §1.2, lines 176–189; the proposed addition specialises the monomial presentation and adds its reflected annihilator and free-module tests. It does not need a second generic normal-form theory.

BabaiInvariantGroups, open pull request 7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md` §4.1, line 260, treats complements of finite-group subgroups and coset representatives. LieGroupoidsPoisson §G0.4, lines 353–361, uses two equal-dimensional real subspaces. Neither owns the finite-family statement. JetSchemesAndArcSpaces' overview and scope (lines 3–24 and 1134 onward) concern jets/arcs and one-variable truncated discs, not the multivariable reflected-annihilator theorem. The two active algebra suppliers' relevant layers were read, along with these main-roadmap examples of house style.

The three supplied closest-roadmap lists are empty. No second copy on main, conflicting change to this roadmap, dropped cited id or dependency on an id defined only by an open revision was identified. The Part I design is present on the board and precedes this one; it is not absent merely because it has no main/open-roadmap entry.

Overlap check: the three closest-roadmap lists contain no names; additionally read RankTestsAndBlockApproximation, DeformationAndDerivedPatchingAlgebra, ZeroDimensionalIdeals, GroebnerGeometry, JetSchemesAndArcSpaces, LieGroupoidsPoisson and BabaiInvariantGroups. Part I owns tuples/nearness/approximability; Tau Ceti owns two-subspace complements and generic standard-monomial normal forms; the two proposed algebra additions belong to the suppliers named in R01. No shared ownership of codes, frames or extraction was found.

### Supplier-order and section audit

The altered supplier citations were checked individually against main. The unchanged Part I citations were all resolved again against `packages/RankTestsAndBlockApproximation/design/README.md`: §1.1 begins at line 36, §1.2 at line 56 and §1.3 at line 78. The following table records the changed citations and each section's other external prerequisites. A reference to a range includes each section of that range.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | No supplied section; proposed text in plan | Proposed text does | Positive exponents for locality; R01 |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | No supplied section; proposed text in plan | Proposed text does | Finite length and residue degree one; R01 |
| 2.3 | ZeroDimensionalIdeals §2.5 | No supplied section; proposed text in plan | Proposed text does | mB>0 supplies positive exponents; R01 |
| 2.4 | ZeroDimensionalIdeals §2.5 | No supplied section; proposed text in plan | Proposed text does | Free module, monomial staircase/tail ideals; R01 |
| 3.4 | RankTestsAndBlockApproximation §1.1 | Yes, board design | Yes | Finite-dimensional tuples and tuple maps |
| 3.5 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Tuples, finite products and repertoires |
| 3.5 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | One common subspace defines nearness |
| 3.5 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | Real-error approximability and five rules |
| 5.4 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Tuple carrier and operators |
| 5.5 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Intertwining maps of tuples |
| 5.6 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Codimension relative to total memory dimension |
| 5.7 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Tuple short exact sequences and products |
| 6.1 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Product tuples and coordinate maps |
| 6.1 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Nearness and its isomorphism case |
| 6.2 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Spectators, products and copies |
| 6.2 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | Splitting direction and descent from nonempty copies |
| 6.4 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Nearness for the final comparison |
| 6.4 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | Near rule increases error once |
| 6.5 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Symmetry used in reverse-copy implication |
| 6.5 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | Products and nonempty-copy descent |

All Needs lines and supplier contracts were read. The new units cite pinned declarations, not later roadmaps. The plan assigns the additions the next ids after the suppliers' existing final units. Their proposed content has the appropriate generality; actual insertion and the required Lean signature remain unreviewable until supplied.

The prescribed dependency command returned:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 188 edges, 0 problem(s)
```

The prescribed section command returned:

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
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:631: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 19 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED line was emitted. The four unresolved algebra-section lines describe R01; the fifteen Part I lines are false positives for a supplier present as an earlier board design.

### Headline statements and downstream use

The overview names free corners/staircase dimensions (§§2.3–2.4), goodness from layers (§4.1), stability under extensions/products/iteration (§§4.2–4.4), extraction (§6.4), and common complements (§1.1). Conventions also names §6.5 for the planned Lean acceptance file. This is a design with no Suggested.lean, so actual headline coverage, imports, binder capture, warning status and padding cannot be certified. No sorried theorem exists here on which to run a one-tactic probe. The prospective definitions listed at lines 51–54 are a plan, not evidence that the final file passes; its size and its handling of the unavailable Part I carriers must be assessed at the package stage. No Lean declaration was copied or elaborated in this review.

Downstream use: goodness and stability, 5 clauses: setup/laws/size → §§3.1–3.2; layerwise interpolation → §4.1; exact extension with middle laws → §§3.3,4.2; finite product with summed rank → §4.3; positive iterated copies with multiplied rank → §4.4.

Downstream use: extracted tuple, 7 clauses: field bound and setup → §§1.1,3.1,5.3; alphabet and tuples → §3.1 and RankTestsAndBlockApproximation §1.1; output for every code → §6.4; dimension rP² → §§2.4,5.2,5.4; three framing requirements → §§3.4,5.4; equal-rank agreement gives nearness → §§3.4,5.6 and RankTestsAndBlockApproximation §1.2; product compatibility → §§4.3,5.7,6.1,6.4. The internal clauses fit; their algebra prerequisite delivery remains R01.

Downstream use: descent of approximation along iterated extensions, 6 clauses: positive Iter with middle laws → §3.3; goodness of D → §4.4; repertoire and real error → RankTestsAndBlockApproximation §§1.1,1.3; fixed nonempty witness independent of repertoire/error/spectator → §6.2; compatible frames and zero-cost descent → §§5.7,6.3; a single increment e+1/N → §§5.6,6.4. These are the algebraic statements identified by the overview and consumer list; no construction of geometric input codes is asserted here.

### Wording, arrangement, research and scope

I compared the fifteen sampled groups, six additional passages (§§1.2,2.4,5.2,5.4,5.5,6.2), and six manuscript-comparison entries (diagrams, estimates, frames, tuples, reductions, comparison/descent) with the two recorded sources. The formal-source declarations supply mathematical content, but their prose is not reproduced. No copied table, figure, exercise list or numerical dataset was found. There is no Lean file to compare for adapted declaration names and binders.

All 28 numbered-group Locator paragraphs cite OAI26lib. Its ten module headings and import structure were compared with the roadmap's six layers; OAI26TCD's contents at lines 324–342 were also read. Layer 1 gathers two inputs located in different source modules, Layer 2 generalises corners, Layer 3 defines the interfaces, Layer 4 groups stability results drawn from Extension/Sum/Proof, and Layers 5–6 assemble the comparison and extraction. The order is forced by §§2.1→2.3→2.4, §§3.1–3.3→4.1–4.4, §§5.1→5.2→5.3→5.4→5.6 and §§5.7→6.3→6.4, rather than a source chapter order. Neither a layer-to-chapter copy nor an unforced source sequence was found.

The manuscript locators in the comparison are correct: Definition 11.1 and Lemma 11.2 are on printed page 53, Proposition 11.3 on page 54, and Definitions 11.4–11.5 and Lemma 11.6 on page 55. The manuscript's branch-section and Zariski-closure language differs from the code/repertoire theorem, as the README explicitly explains.

Source independence: 27 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-group Locator paragraphs; its module organisation and OAI26TCD's contents were compared: the roadmap's arrangement is independent and dependency-driven.

Research link: OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, not a claim that the two formulations coincide.

Scope: POSSIBLY OUT OF SCOPE — The field is algebra and linear algebra, built on native formalised linear algebra. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. The finite-field extraction headline is explicitly absent from that formal source, and no refereed source for this extension was supplied or established in the inspected texts. Its proof route checks; extending the scope exception to this additional headline requires a maintainer decision.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; say so in the report). No Suggested.lean accompanies this design. Consequently no passing build, sorry-only warning status, one-tactic probe or `#check @name` binder comparison is claimed. No Lean process was started.
- The two proposed addition texts were reviewed as mathematics, but actual supplier insertion and the monomial addition's required Lean declaration cannot be checked because the files are absent. This is R01, not a condition attached to acceptance.
- The readable board index and named open-head list did not supply designs for TwistedBundlesAndHermitianPencils or RankGapsOnThickCrossesPartII. DivisorClassesOnSurfacesOverFiniteFields has target/report material but no design README here. Assertions about their current contents and the “only use” assertion for the source's JetCompression folder were not independently certified; none is a prerequisite used above.
- The source formalisation was read, not independently built. The manifest records Apache-2.0; the original repository licence text was not independently inspected. No formal source code was copied into the deliverables.
- The target author's identity was not supplied, so personal-authorship comparison is not independently established. The approved-source theory falls under decision 1; the extra finite-field headline is separately flagged.

Automatic checks set aside as false positives: exactly the fifteen quoted UNRESOLVED lines concerning RankTestsAndBlockApproximation §§1.1–1.3, at lines 327, 346, 565, 585, 608, 631, 665, 691, 726 and 748 (multiple citations on some lines). The required sections were opened in the earlier board design and resolved in the supplier table. No other automatic diagnostic was set aside.

## Source issues

- none

## For the human reviewers

- README §§5.3 and 6.4 extend frames/extraction to finite fields with at least 2d elements. OAI26lib Frame.lean, Good.frame, and Proof.lean, extractor, assume an infinite field. No refereed source for the extension was established.
- The manifest records Apache-2.0 for OAI26lib and OAI26TCD. The original licence text was not inspected; any eventual adaptation of formal declarations needs its licence checked.
- The complete proposed units remain in plan.json, while this review requires materialised addition records. R01 is re-raised: settle any design-lane restriction that prevents supplying those records before another mathematical repair cycle.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "c55d44008490e5485289019fc5bdc8507cc0e3e1", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~3", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
