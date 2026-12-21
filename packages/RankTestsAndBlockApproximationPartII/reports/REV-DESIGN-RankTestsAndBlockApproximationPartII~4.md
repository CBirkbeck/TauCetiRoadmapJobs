<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7904624254 -->
Review (codex) of 4e7593e

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra, built on native formalised modules. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. Finite-field extraction is explicitly absent from that formal source, and no refereed source for the extension was established in the inspected texts. Its mathematical route checks; whether the scope exception extends to this additional headline remains a maintainer decision.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 28 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-group Locator paragraphs, with OAI26TCD additionally used in the manuscript comparison; its module organisation and the manuscript contents were compared: independent and dependency-driven.

**Research link:** OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, not on equality of their formulations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The corner layer still cites two supplier sections that have not been supplied.

   An implementer cannot resolve the algebra prerequisites at the cited suppliers. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, §2.1, line 137, and §2.4, line 203, need ZeroDimensionalIdeals §2.5; §2.3, line 177, also needs DeformationAndDerivedPatchingAlgebra §7.11. On main, `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` ends Layer 2 with §2.4 at line 285, followed by Examples, Dependencies and Layer 3 at line 321. `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` ends Layer 7 with §7.10 at line 1566 and starts Layer 8 at line 1597. Neither requested section exists. The plan retains four `gap:` prerequisites at lines 118, 213–214 and 276 and two proposed units under `gaps`, beginning at line 1352. The package has neither `additions.json` nor the two addition units.

   Re-raised: F01. The repair disputes the delivery stage, not the mathematical content, and makes no change to these prerequisites. Its proposed design-stage exception does not meet the explicit no-gap requirement governing this review: a correct proposed unit is not a supplied section. The smallest repair is to materialise the existing unit text in `additions/length-test-for-freeness.md` and `additions/monomial-ideals-of-truncated-polynomial-rings.md`, record both in `additions.json`, supply the signature required by ZeroDimensionalIdeals' practice, and resolve the plan prerequisites to those additions. Keep the settled supplier ownership. The proposed mathematics needs no change: over k[ε]/ε² the length/bound pairs are 1/2, 3/4 and 4/4 for k, A × k and A²; in k[x,t]/(x²,t²), Ann(x,t) = k·xt and Ann(x) = (x). If the design stage cannot deliver these files, maintainers must settle that staging conflict before another repair round.

**Summary.** Possibly out of scope: finite-field extraction extends beyond the approved formal source, and no refereed source for that extension was established. The design still needs the two materialised supplier additions; this is the single P2 finding, re-raised from the preceding review. The changed boundary examples are correct, and the sampled mathematics and source locators check out. There are no new small corrections or format notes.

## Verified sound

The comparison with the preceding reviewed head confirms exactly two README changes: the boundary labels and explanations in §§5.5 and 6.5. The plan and manifest are unchanged. No maintainer notes were supplied. All 28 target groups, their hypotheses, routes and dependencies, and the 64 plan tests were read. For unchanged material, the previous round's computed adversarial cases were used as permitted; the seeded groups and changed passages were checked again, with fresh calculations below.

| Earlier remark | Passage checked now | Status |
|---|---|---|
| F01, missing algebra additions | The supplier contracts still say “Section this roadmap adds”; the plan still says “Unit, as the package writes it into the supplier”. Neither section nor addition file is present. | Not repaired; R01. |
| C01, nondiscriminating comparison Checks | §5.5, line 587: “Boundary cases. These record what (a) and (b) say in trivial cases. Every candidate family of operators passes them, so they do not test the comparison.” | Repaired. Identity gives T(v) = T(v); the zero-subset case gives 0 = 0. |
| Same pattern elsewhere | §6.5, line 754: “Boundary case.” The identity example now ends “Every extractor passes it, so it does not test E.” | Repaired consistently. The nonempty-index negative control remains a Check. |

The earlier repairs remain intact: arbitrary source and finite equal-dimensional targets in §1.2; m ≥ 1 for the constant-zero staircase assertion in §2.1; mB > 0 in §§2.3–2.4; laws and finite-dimensional sections in code size in §3.2. No recurrence was found. Other identity and zero cases were read in context: for example, §5.7's one-summand statement transports a specified frame, and the zero-code cases test admission of rank zero.

This Part II uses Part I's tuples, nearness and approximability, without reclaiming its later rank-test theory. No route-specific prime restriction, computational algorithm, copied passage, option override, sorry'd data, machine path, or deletion of an existing roadmap's tracked item was found in the design. R01 is the remaining supplier-contract defect.

### Seeded source sample

All fifteen seeded groups were checked in the cached author-repository files at OAI26lib commit 25d68c0, including standing binders and relevant proof steps. The locators are file/declaration locators: these Lean texts have no printed theorem or page numbers. No author-marked unverified locator was found. The README explicitly distinguishes the generalisations from what the source proves.

| Target | OAI26lib locator opened; extraction lines | Hypotheses and support |
|---|---|---|
| 1.1 Common complements | Extraction/Frame.lean, simultaneous, 33–62 | Source assumes an infinite field, finite-dimensional source and nonempty finite index type. README states those limitations and gives the cardinal-bound extension using the pinned avoidance theorem, with a separate empty-index case. |
| 1.2 Equal kernels | Extraction/Near.lean, gauge, 34–50 | Arbitrary source S; finite targets of equal dimension; equality of zero fibres. The conclusion has direction u ∘ α = β. |
| 2.1 Corners, laws and size | Codes.lean, Corner through Hom, 39–91; Extraction/Corner.lean, Laws.vanish/add and coarse, 41–50, 224–249 | Bare corners carry two operators; laws separately impose commutation and nilpotence; size separately imposes finite dimension, total dimension and the head bound. Generic truncated-ring algebra is the proposed addition in R01. |
| 2.2 Generation | Extraction/Corner.lean, Laws.generate, 60–78 | Only the corner laws and surjectivity modulo the head are needed; no finite-generation hypothesis on the source or corner is lost. |
| 2.4 Staircases and tails | Extraction/Corner.lean, Full.info/stair/tail, 130–219 | Full includes mB > 0. Source staircases are antitone and bounded by B; source tails have n ≤ m,B. README identifies and derives the hull and truncated-minimum extensions. |
| 3.4 Framing and agreement | Codes.lean, Frames/Agrees/Hom.agrees, 178–195, 251–255 | Three framing clauses, one-sided section codimension, and equality of all box-polynomial relation kernels agree. Site-injectivity supplies both implications. |
| 4.1 Goodness from layers | Extraction/Proof.lean, Code.of_layer, 113–133 | Size includes the laws. Descending correction uses u − u′, with x^m = 0 at the initial step. |
| 4.2 Extensions | Extraction/Extension.lean, ExactRows.right/correct/good and Ext.good, 79–143, 189–192 | Quotients are right exact; the correction needs the left code good; goodness of the middle code additionally assumes its laws. |
| 4.3 Direct sums/products | Extraction/Sum.lean, Direct.laws/good, Hom.Iso.direct, direct_pi, 26–81, 126–160 | Finite indexing, bijective assembly on sections and corners, summed ranks; the empty family is included. |
| 4.4 Iteration | Extraction/Proof.lean, Iter.good, 135–138; Codes.lean, Iter, 161–164 | Base is an isomorphism with one copy; additive step requires middle laws. Rank is n·r, and no zero-copy constructor is introduced. |
| 5.2 Blanks, strips, queries | Extraction/Strips.lean, 36–199 | External finite product/direct sum, not an internal sum; rank-nullity identity, strip bound, weight-zero surjectivity, low-letter vanishing and naturality all agree. |
| 5.4 Tuple of a frame | Extraction/Frame.lean, root through frames, 81–149 | Inverse root query defines the sections; coarse synthesis is bijective; its coefficients define operators, with low letters zero. |
| 5.7 Gluing frames | Extraction/Extension.lean, strips/sq/frame/Ext.frame, 116–203; Extraction/Sum.lean, square/frame, 35–40, 83–109 | Given frames suffice over every field. Quotient dimensions turn right exactness into short exactness; a lift on strips supplies the middle frame. |
| 6.1 Product isomorphisms | Extraction/Proof.lean, Iso.times/Near.pre/trivial_iso/prod_comm/assoc/copies_sum/SES.times, 31–82 | All tuple maps intertwine coordinatewise; the spectator belongs in the middle and right terms, not the left. |
| 6.2 Descent | Extraction/Proof.lean, Desc/Desc.app/swap/Desc.ses, 85–104 | A fixed finite nonempty I precedes all repertoire/error/spectator quantifiers. Extension descent preserves the error. |

Additional source comparisons covered §§2.3, 2.5, 3.1, 3.2, 5.3, 5.5 and 6.5. The changed §5.5 examples remain specialisations of Frame.compare and Hom.Preserves.op (Frame.lean, 151–183). The changed §6.5 example follows from Extractor.hom (Codes.lean, 257–260) and Part I §1.2. Source Good.frame (Frame.lean, 69–75) and extractor (Proof.lean, 157–187) assume an infinite field; the finite-field assertion is not silently attributed to them.

The manuscript comparison was checked at OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, p. 54; Definitions 11.4–11.5 and Lemma 11.6, p. 55. Printed page numbers were read from the running heads. These support the comparison with branch sections, frame choices, transition coefficients and jet descent, rather than an identification of the manuscript's reduction relation with this roadmap's approximability relation.

### Adversarial values

Write A_(m,B) = k[x,t]/(x^m,t^B). For a nonzero good-code model, take d=2,c=0,h=1,L=14,N=1,b=58 and four distinct α_σ over ℚ or 𝔽₄. At level j use polynomials f_j(z) of degree <2(s−j), with evaluation f_j(α_σ+t) modulo t^B. The distinct linear factors give independent prescribed jets whenever the total requested length is at most 2(s−j). This supplies the interpolation condition, rather than merely assuming a nonzero good code exists. Let D = P² = 11316496 and S = Σ_(j<m)2(s−j) = 147117812 in this model.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 | Coordinate projections ℚ² → ℚ; all three lines in 𝔽₂²; empty index set | Diagonal projects with ranks 1=1. Each of the three possible complement lines meets itself in dimension 1, not 0. Empty family admits dimension 0. | Cardinal hypothesis sufficient; excluded example fails. | None |
| 1.2 | α(z)=(z,0), β(z)=(0,z); unequal target dimensions | Kernels 0=0; swap·α(1)=(0,1)=β(1), whereas id·α(1)=(1,0). For targets k,k² dimensions are 1≠2. | Map direction and equal dimensions matter. | None |
| 2.1 | A_(2,2); k⁴ with zero operators; empty staircase | Total/head dimensions 4/1 and 4/4. The size bound is head ≤1. For m=0 the staircase sum on k has dimension 0; a nonempty constant-zero staircase has dimension 1. | Earlier size/boundary repairs hold. | R01 concerns supply only |
| 2.2 | f(1)=1 and f(1)=x in A_(2,2); m=0 | Head-map ranks 1 and 0; synthesis ranks 4 and 2. At m=0 the laws give source and target dimensions 0=0. | Head surjectivity distinguishes the two maps. | None |
| 2.3 | A_(2,2), r=1, z_11=1; m=0,r=1 | Synthesis dimensions 4=4 and head dimension 1=r. xt·xt=0 but opposite monomial 1 sends xt to xt≠0. At m=0, head dimension 0≠r. | Reflection and positive-window hypotheses correct. | R01 concerns supply only |
| 2.4 staircases | (m,B,κ)=(2,2,(0,1)), (2,2,(1,0)), (2,3,(3,1)), (2,3,(8,7)) | Hulls (0,0),(1,0),(3,1),(3,3); quotient dimensions 0,1,4,6 equal hull sums. Opposite-test kernel/ideal dimensions are 4/4,3/3,2/2,0/0. | Both membership directions and out-of-box cutoffs hold. | R01 concerns supply only |
| 2.4 tails | A_(2,3), n=0,1,2,3,4 | Quotient dimensions 0,1,4,6,6 equal min(n,2)min(n,3); at n=3, 6≠9. | Truncation essential. | None |
| 2.5 | A_(4,4), P=2, V=span{1,x,t,xt}; P=0 | The exponent map covers 16 distinct positions; 16=2·2·4. At P=0, laws and dimension hypothesis force both dimensions 0. | Coarse synthesis consistent. | None |
| 3.1 | Smallest setup, constant cutoff 1 at Y_0 | b=58, P=m=3364, B=47096, s=23548; ds=B. Minimum budget 2(23548−3363)=40370≥1. | Positivity and allowedness hold. | None |
| 3.2 | Polynomial model; free corners with S_A=0; identity operators | dim S_A=147117812, dim J=158430944=mB. Cutoff 1 requests 3364 dimensions; S_A=0 gives rank 0. Identity x has rank(x^m)=158430944≠0. | Interpolation and laws reject different wrong models. | None |
| 3.3 | A_(2m,B) between two A_(m,B); empty product | Middle dimension 2mB; rank(x^m)=mB≠0. Empty product dimension 0. Iter counts start at 1 and add positive counts. | Middle laws and positive copy count remain explicit. | None |
| 3.4 | Polynomial model; S′=0; identity site maps | Framed tuple dimension D=11316496, not 0. Low-letter operator ranks are 0. S′=0 requires 147117812≤r; identity has codimension 0≤r. | Framing and agreement have the stated content. | None |
| 3.5 | Empty family, nonzero model, N=2 | Empty product/output dimensions 0=0. Nonzero output dimension must be D, so the zero extractor gives 0≠D. At N=2, e=0 becomes 1/2. | Trivial extractor excluded. | None |
| 4.1 | Correction at j=0 in A_(2,2), v=1,u=1+x,u′=x; j=m | (u−v)−u′=x−x=0; u−u′=1=v. At j=m, x^m v=0. Adding the correction would leave 2x over ℚ. | Subtraction sign and endpoints correct. | None |
| 4.2 | Split good extension A → A×A → A; n=0 | Square dimensions D,2D,D; 2D=D+D, and kernel/image dimensions D=D. At n=0 all quotient dimensions are 0. | Rank addition and right exactness consistent. | None |
| 4.3 | Empty, one and two copies of rank-one model | Ranks 0,1,2; corner dimensions 0,158430944,316861888 equal (Σr_i)mB. | Empty product included. | None |
| 4.4 | Iter(A,1,A), Iter(A,2,A×A) | Ranks 1·1=1 and 2·1=2; dimensions mB and 2mB. | Constructors and conclusion agree. | None |
| 5.1 | H,a=0 and V,a=1 at j=0 | Strips (40310,6728,0,0) and (58,58,58,46864); each sums to 47038, with 47038+58=47096=ds. | Payer and subtraction conventions correct. | None |
| 5.2 | Cutoff 1 at Y_0 in polynomial model | Target/blank dimensions 3364 and 147114448; their sum is S=147117812. Memory dimension D; strip bound 11511608=D+195112. | Rank-nullity and memory bound agree. | None |
| 5.3 | d=2 over 𝔽₄; zero code over 𝔽₂ | H/V query counts 2<4 and 3<4. Zero frame and all query targets have dimensions 0=0. | Finite-field route and zero case work. | None |
| 5.4 | Rank-one polynomial model | hL·D=14·11316496=158430944=dim J; 28 letters, with the two (i,0,0) operators zero. | Coarse synthesis and framing dimensions agree. | None |
| 5.5 changed boundary cases | Identity data; W_H=W_V={0}, p(0)=0 | T(v)=T(v), also after replacing T by T+id on both sides; at zero, p(T0)=0=T′(p0). | True, nondiscriminating, correctly relabelled. | C01 repaired |
| 5.6 | N=1,b=58; N=2,b=116 | Bill bounds 11316496 and 90531968; N·bill equals P², respectively 11316496 and 181063936. | Single error cost and N>0 correct. | None |
| 5.7 | Split extension and two-term direct sum | Memory dimensions D,2D,D; inclusion kernel dimension 0; projection kernel dimension D equals image dimension D. Product query dimension 2D. | Glued frame dimensions agree. | None |
| 6.1 | Sequence dimensions 1→2→1; spectator dimension 3; copies indexed by sizes 1 and 2 | Spectator sequence dimensions 1→5→4, kernel/image dimensions 1=1. Copy dimension (1+2)·2=6=2+4. | Spectator placement and reindexing correct. | None |
| 6.2 | Two singleton descent witnesses; empty witness | Combined witness size 1+1=2; error remains e+0=e. Empty witness has dim v^∅=0 even when dim v=1; zero-template approximation preserves dimension 0. | Fixed nonempty witness essential. | None |
| 6.3 | One and two iterated copies | Witness sizes 1 and 2; memories D and 2D; error increment 0 in both induction steps. | Given-frame descent preserves error. | None |
| 6.4 | Zero and polynomial codes; d=2 over 𝔽₄; N=1,2 | Output dimensions 0 and rP². Query counts 2,3<4; final error e+1 and e+1/2, independent of the number of copies. | Five extractor clauses supplied by the internal route. | R01 remains prerequisite defect |
| 6.5 changed boundary and copies | Identity; two copies; empty I | Identity uses S=V, codimension 0, giving D≤D+0. Two-copy dimension 2D; with e=0,N=2 the bound is 1/2. Empty-copy dimension 0 for every r. | Boundary relabelling and nonempty reverse direction correct. | Repaired |
| Proposed length addition | A=k[ε]/ε²; M=k,A×k,A²; n=0; zero ring | Length/bound pairs 1/2,3/4,4/4,0/0; presentation-kernel lengths 1,1,0. Zero ring gives 0=n·0 and the unique basis map between zero modules. | Finite-length equality criterion correct. | R01 is delivery |
| Proposed residue-field form | A=k[ε]/ε²; 𝔽₄ viewed over 𝔽₂ | Minimal generator counts 1,2,2 versus lengths 1,3,4 above. length_𝔽₄(𝔽₄)=1 but dim_𝔽₂(𝔽₄)=2. | Residue degree one is needed and present. | None |
| Proposed monomial addition | A_(2,2), ideals (x,t),(x),0,A; empty variables | Quotient/annihilator dimensions 1/1,2/2,4/4,0/0. Ann(x,t)=kxt; Ann(x)=span{x,xt}. Empty-variable algebra dimension 1=empty product. | Reflection, both extremes and empty variables correct. | R01 is delivery |
| Monomial hypothesis | Ideal (x−t) in A_(2,2), including characteristic 2 | Ann(x−t)=span{x+t,xt}, dimension 2; its monomial subspace is span{xt}, dimension 1. In characteristic 2 the same product is (x+t)²=0. | Nonmonomial counterexample remains valid. | None |

A fresh finite enumeration checked all 62 upward-closed monomial subsets in boxes [m]×[B] with 1≤m,B≤3. In every case the reflected complement was exactly the annihilator's monomial set, and the common-kernel test recovered the original ideal. This verifies small instances of the proposed addition, not its general proof.

### Pinned library and duplication audit

The pins read from `lake-manifest.json` are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The cited declarations below were opened at those pins; these paths are library-relative.

| File | Declarations and lines opened | What is supplied |
|---|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean | `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`:33; `Submodule.exists_forall_notMem_of_forall_ne_top`:90 | Proper-subspace avoidance; finite family and strict field-cardinality bound, with no ambient finite-dimension requirement. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean | `Submodule.exists_linearEquiv_restrict_eq`:89 | Extension of a linear equivalence between finite-dimensional subspaces. |
| Mathlib/LinearAlgebra/Isomorphisms.lean; Dimension/Free.lean | `LinearMap.quotKerEquivRange`:38; `LinearEquiv.ofFinrankEq`:260 | Quotient/range equivalence and isomorphism of finite free modules of equal dimension. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean | `LinearMap.finrank_range_add_finrank_ker`:173; `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`:204 | Finite-source rank-nullity and equal finite-dimensional target/source criterion. |
| Mathlib/Algebra/Module/Projective.lean; LinearAlgebra/Basis/VectorSpace.lean | `LinearMap.exists_rightInverse_of_surjective`:106; `LinearMap.exists_leftInverse_of_injective`:240 | Splittings; projectivity for the right inverse, automatic over fields. |
| Mathlib/Algebra/MvPolynomial/Eval.lean; Algebra/Algebra/Subalgebra/Lattice.lean; Algebra/Module/RingHom.lean | `MvPolynomial.aeval`:576; `Algebra.isMulCommutative_adjoin`:760; `Module.compHom`:57 | Evaluate in the commutative generated algebra and restrict its action. |
| Mathlib/RingTheory/Length.lean | `Module.length_eq_zero_iff`:47; `length_eq_add_of_exact`:168; `length_pi`:245; `length_of_free_of_finite`:271; `length_eq_finrank`:292 | Length additivity, finite free lengths and finite-dimensional field modules. |
| Mathlib/RingTheory/LocalRing/Module.lean; LocalRing/Length.lean | `IsLocalRing.map_mkQ_eq_top`:68; `IsLocalRing.length_restrictScalars`:55 | Nakayama for finite modules; local algebra homomorphism, scalar tower and residue-degree factor. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean; MvPolynomial/Basic.lean | `MvPolynomial.mem_ideal_span_monomial_image`:44; `basisMonomials`:201 | Monomial membership and polynomial basis; not the truncated reflected-annihilator theorem. |
| Mathlib/LinearAlgebra/Prod.lean; Pi.lean | `LinearEquiv.prodComm`:655; `prodAssoc`:683; `prodUnique`:841; `sumArrowLequivProdArrow`:505 | Product/reindexing maps; the trivial-factor equivalence uses a unique type. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean | `Submodule.exists_isCompl_isCompl_of_finrank_eq`:39 | Two equal-dimensional subspaces in a finite-dimensional space over a division ring, without a cardinal restriction. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean | `MonomialOrder.IsGroebnerBasis.basisQuotient`:183 | Standard-monomial quotient basis for a Gröbner basis with unit leading coefficients; no reflected-annihilator assertion. |

Object searches covered current main and open roadmaps with `roadmaps grep`, readable board designs, and the pinned linear-algebra/ring-theory files. The searches distinguished vector-space complements from group complements, equal-kernel transport from finite-group quotient identifications, and corner codes from error-correcting codes. No second owner of the family-complement, arbitrary equal-kernel transport, code/frame or extraction targets was located. Generic quotient normal forms already belong to Tau Ceti, recorded in GroebnerGeometry §1.2, lines 176–190. The proposed monomial addition adds the explicit truncated presentation and reflection test, not a second generic normal-form theory.

The nearby scopes opened were Part I §§1.1–1.3, both algebra suppliers, GroebnerGeometry's overview and §1.2, JetSchemesAndArcSpaces' overview and scope at lines 1134–1154, LieGroupoidsPoisson's overview and §G0.4 at lines 352–362, and open pull request 7623, `TauCetiRoadmap/BabaiInvariantGroups/README.md` §4.1 at line 260. The latter concerns complements of finite-group subgroups and coset representatives; LieGroupoidsPoisson uses two real subspaces; JetSchemesAndArcSpaces constructs jet/arc objects. These do not supply this roadmap's finite-family or reflected-annihilator statements. The supplier overviews also provided the requested comparison with the repository's existing prose style.

The supplied three closest-roadmap lists contain no names. No second copy on main, conflicting change to this roadmap, dropped cited id, or dependence on an id defined only by an open revision was identified. The board index was read before resolving Part I: its §§1.1–1.3 exist in `packages/RankTestsAndBlockApproximation/design/README.md`, although that design is not a main-roadmap folder.

Overlap check: the three closest-roadmap lists are empty; additionally read RankTestsAndBlockApproximation, DeformationAndDerivedPatchingAlgebra, ZeroDimensionalIdeals, GroebnerGeometry, JetSchemesAndArcSpaces, LieGroupoidsPoisson and BabaiInvariantGroups. Part I owns tuples/nearness/approximability; Tau Ceti owns two-subspace complements and generic standard-monomial normal forms; the two proposed algebra additions have the settled supplier owners named in R01. Codes, frames and extraction remain here.

### Supplier citations and order

Every Needs line and supplier contract was read. Part I citations were resolved again at its readable board design: §1.1 at line 36 supplies tuples/maps/exact sequences/products; §1.2 at line 56 supplies nearness, symmetry and monotonicity; §1.3 at line 78 supplies the five approximation rules. The two other suppliers were checked on main, not at an open revision.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | No; proposed text only | Proposed text does | Positive-exponent locality; R01. |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | No; proposed text only | Proposed text does | Finite length and residue degree one; R01. |
| 2.3 | ZeroDimensionalIdeals §2.5 | No; proposed text only | Proposed text does | mB>0 supplies positive exponents; R01. |
| 2.4 | ZeroDimensionalIdeals §2.5 | No; proposed text only | Proposed text does | Monomial ideals on a finite free module; R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Tuples and tuple maps. |
| 3.5 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Tuples, finite products and repertoires. |
| 3.5 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | One common subspace for nearness. |
| 3.5 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | Real errors and approximation rules. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Tuple carrier/operators. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Intertwining maps; changed boundary case. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Error normalised by total memory dimension. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Short exact sequences/products. |
| 6.1 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Product tuples and coordinate maps. |
| 6.1 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Isomorphism case and composition. |
| 6.2 | RankTestsAndBlockApproximation §1.1 | Yes | Yes | Spectators, products and copies. |
| 6.2 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | Splitting direction and nonempty-copy descent. |
| 6.4 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Final frame comparison. |
| 6.4 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | One error increment. |
| 6.5 | RankTestsAndBlockApproximation §1.2 | Yes | Yes | Symmetry and increasing-error rule, including changed boundary case. |
| 6.5 | RankTestsAndBlockApproximation §1.3 | Yes | Yes | Products, empty product and nonempty-copy descent. |

The proposed addition units need only the pinned declarations recorded above. Their statements, scope and proof routes were read as part of the design. No addition file or added supplier-list line exists to inspect. Their section numbers are the next ones after the suppliers' existing final units; actual insertion and the required Lean signature remain outstanding.

The prescribed dependency command returned:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 57 roadmaps, 196 edges, 0 problem(s)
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

No UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED diagnostic was emitted. The four missing algebra citations are R01; the fifteen Part I diagnostics are resolved by the readable earlier board design, as shown above.

### Headline statements and downstream use

The overview names free corners and staircase dimensions (§§2.3–2.4), goodness from layers (§4.1), stability under extensions/products/iteration (§§4.2–4.4), extraction (§6.4), and common complements (§1.1). Conventions also names §6.5 for the planned Lean acceptance file. This is a design with no `Suggested.lean`: there are no sorried theorems to probe, no declaration binders to inspect with `#check @name`, and no imports or warning output to certify. The proposed file's definitions and restatement of Part I carriers must be assessed when that file exists; the prospective prose is not a passing acceptance test. No absence-of-headline or padding finding is inferred from the absence of a package-stage file.

The downstream check took the three statements named by the overview and the target's extraction description: goodness/stability, extracted tuples, and descent along iterated extensions. Their mathematical clauses fit the currently readable Part I interfaces. The generic algebra delivery issue remains R01.

Downstream use: goodness and stability, 5 clauses: setup/laws/size → §§3.1–3.2; layerwise interpolation → §4.1; exact extension with middle laws → §§3.3,4.2; finite product with summed rank → §4.3; positive iterated copies with multiplied rank → §4.4.

Downstream use: extracted tuple, 7 clauses: field bound and setup → §§1.1,3.1,5.3; alphabet/tuples → §3.1 and RankTestsAndBlockApproximation §1.1; map on every code → §6.4; dimension rP² → §§2.4,5.2,5.4; all three framing requirements → §§3.4,5.4; equal-rank agreement gives nearness → §§3.4,5.6 and RankTestsAndBlockApproximation §1.2; finite-good-product compatibility → §§4.3,5.7,6.1,6.4.

Downstream use: approximation descent along iterated extensions, 6 clauses: positive Iter and middle laws → §3.3; goodness of D → §4.4; repertoire and real error → RankTestsAndBlockApproximation §§1.1,1.3; witness independent of repertoire/error/spectator → §6.2; compatible frames and zero-cost descent → §§5.7,6.3; exactly one increment e+1/N → §§5.6,6.4 and RankTestsAndBlockApproximation §1.3.

### Source independence and scope

The wording comparison covered the fifteen seeded groups, five further groups (§§2.3,2.5,3.1,3.2,5.3), the two changed groups (§§5.5,6.5), and six manuscript-comparison entries (frames, tuples, reduction, agreement, jets, sums): 28 passages across two source keys. No source prose, example list, table, figure or dataset was reproduced. There is no Lean file whose names and binders could be compared for formal-source adaptation.

All 28 numbered-group Locator paragraphs cite OAI26lib. Its module headings/import structure and the manuscript's contents (OAI26TCD, extraction lines 324–342) were compared with the six roadmap layers. Layer 1 gathers inputs from Frame and Near, Layer 2 develops corners and their algebraic generalisations, Layer 3 specifies the interfaces, Layer 4 groups stability results from Extension/Sum/Proof, and Layers 5–6 build frames and extraction. The prerequisites force the substantive order: §§2.1→2.3→2.4, §§3.1–3.3→4.1–4.4, §§5.1→5.2→5.3→5.4→5.6 and §§5.7→6.3→6.4. This is not a one-to-one run through a source's sections or modules.

The field is algebra and finite-dimensional linear algebra. The basic interfaces are close to the pinned libraries, as the declaration table shows. OAI26lib is an OpenAI formal repository and OAI26TCD is its December 2026 preprint, not a verified refereed publication. Maintainers' decision 1 covers the code/frame/extraction theory actually carried by that formal development. The proposed finite-field extraction theorem is explicitly beyond the source (README lines 535 and 724; source Good.frame and extractor require an infinite field). Its proof route works, but no refereed source for that additional headline was established from the supplied texts. The target author's identity is not specified sufficiently for an independent personal-authorship comparison.

Source independence: 28 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-group Locator paragraphs, with OAI26TCD additionally used in the manuscript comparison; its module organisation and the manuscript contents were compared: independent and dependency-driven.

Research link: OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frame choices, tuple comparison and jet descent. This rests on the inspected manuscript and the README's explicit comparison, not on equality of their formulations.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra, built on native formalised modules. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. Finite-field extraction is explicitly absent from that formal source, and no refereed source for the extension was established in the inspected texts. Its mathematical route checks; whether the scope exception extends to this additional headline remains a maintainer decision.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No `Suggested.lean` accompanies this design. No passing elaboration, sorry-only warning status, one-tactic probe, or `#check @name` binder comparison is claimed. No Lean process was started.
- The addition texts were reviewed as proposed mathematics. Their actual insertion and ZeroDimensionalIdeals' required signature cannot be checked because the files are absent; this is R01, not a condition attached to acceptance.
- The source formalisation was read, not independently built. The manifest records Apache-2.0, but its original licence file was not independently inspected. No formal source code was copied into the deliverables.
- The named consumer designs TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII were not supplied in the readable board/open-head lists. The claimed exclusive downstream use of the source's JetCompression folder was not independently certified. Neither claim supplies a prerequisite of this roadmap.
- No independent author-identity comparison or refereed venue for the finite-field extension was established. This is the human scope question above, not a second mathematical finding.

Automatic checks set aside as false positives: exactly the fifteen quoted UNRESOLVED lines concerning RankTestsAndBlockApproximation §§1.1–1.3 at README lines 327, 346, 565, 585, 608, 631, 665, 691, 726 and 748, with multiple citations on some lines. Those sections were opened and resolved in the supplier table. No other automatic diagnostic was set aside.

## Source issues

- none

## For the human reviewers

- README §§5.3 and 6.4 add finite-field frames/extraction. OAI26lib Frame.lean, Good.frame, and Proof.lean, extractor, require an infinite field. No refereed source for this extension was established; decision 1 covers the formal source's carried theory.
- Both proposed units remain in `design/plan.json`. R01 repeats F01 because no additions exist. The repair disputes design-stage authority to materialise them; settle that delivery-stage conflict before another repair cycle.
- `sources.toml` records Apache-2.0 for OAI26lib and OAI26TCD. The original licence file was not independently inspected; no source code was reused in this review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "4e7593e33a1ae56208da6865e3b106b0c42af026", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~4", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-30"} -->
