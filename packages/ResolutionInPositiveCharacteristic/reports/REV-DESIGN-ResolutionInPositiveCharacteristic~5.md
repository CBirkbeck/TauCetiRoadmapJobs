<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40803#issuecomment-7908982836 -->
Review (codex) of 0193604

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources; no copied expression or reused source material found. Largest share: OAI26lib, all 33 target/supplier locator blocks, with Jan16 and Stacks additional. Its module organisation and imports were compared: the order is justified by the stated dependencies.

**Research link:** The conditional resolution and SNC compactification supply Jannsen's two resolution hypotheses in his Hasse-principle work (arXiv 2009, published 2016), Definition 4.18; Theorem 4.19 uses them in the Kato-homology argument. This connection is supported by the source text and README §10.5.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Eight required supplier sections remain undelivered.

   An implementer cannot obtain eight prerequisites from the supplier sections the design cites. In `packages/ResolutionInPositiveCharacteristic/design/README.md:21`, Conventions says “Eight general statements this roadmap needs are new sections at the ends of layers of its suppliers”; lines 22–28 give their numbers. The complete specifications appear in Exact supplier contracts, lines 878–900, and in the eight `gaps` records of `packages/ResolutionInPositiveCharacteristic/design/plan.json`. However, the package has neither `additions.json` nor the eight addition units. The following supplier endpoints were opened on main; none contains the required new section.

   | Required section | Existing endpoint in the supplier README | Input that remains undelivered |
   |---|---|---|
   | SchemeAndStackFoundations §0.32 | `TauCetiRoadmap/SchemeAndStackFoundations/README.md:2629`, §0.31 | Local rings of flat monomorphisms |
   | SchemeAndStackFoundations §4.26 | Same file, line 9084, §4.25 | Parameter monomials, marked SNC, stalk criterion |
   | LocalUniformization §0.5 | `TauCetiRoadmap/LocalUniformization/README.md:231`, §0.4 | Centres of arbitrary local subrings |
   | LocalUniformization §2.6 | Same file, line 508, §2.5 | Blow-up points of fractional modules |
   | IntegralClosureOfIdealsAndReductionsPartII §6.8 | `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md:452`, §6.7 | Fractional multi-Rees grading and polynomial form |
   | IntegralClosureOfIdealsAndReductionsPartII §6.9 | Same endpoint; the intended §6.8 also has to be delivered | Stable colons and normal-chart criterion |
   | IntegralClosureOfIdealsAndReductionsPartII §10.4 | Same file, line 1081, §10.3 | Fractional colons under localisation and factorial principality |
   | StableReduction §2.9 | `TauCetiRoadmap/StableReduction/README.md:551`, §2.8 | H-projectivity and the graph argument |

   Re-raised: F01

   The preceding repair disputes delivery because its design lane permits only design files and expects addition files at the package stage. That explains the unchanged files, but it does not discharge this review's explicit requirement that a supplier gap is blocking and that supplier additions are part of the reviewed deliverable. A complete specification in a plan is not a section presently available at the cited supplier. The smallest repair is to deliver the eight already written units and their addition records, replace the `gap:` prerequisites with the delivered references, and retain the mathematics and ownership. If the repair lane cannot make that delivery, a maintainer must resolve the staging conflict rather than another worker silently granting conditional acceptance. After delivery, the 24 unresolved occurrences below should disappear; the computations for all eight units below test the intended contents, rather than asking for different statements.

**Summary.** The conditional reduction and its consequences withstand this round's source sample and mathematical checks. One blocking finding remains: eight supplier sections are specified but not delivered, so their prerequisite citations still do not resolve. There is one small correction concerning a supplier-number collision and no format notes. The disagreement about delivery permissions at the design stage needs a maintainer decision; no new mathematical rewrite is requested.

## C01 — The second addition of SchemeAndStackFoundations §0.32 must be renumbered when it merges.

The proposed flat-monomorphism unit uses the next free number on main, correctly. Open pull request #4629 instead adds “0.32 G-rings under strict henselization” at `TauCetiRoadmap/SchemeAndStackFoundations/README.md:2661` and also defines §0.33. That theorem supplies no flat-monomorphism interface. The second to merge renumbers its addition and its citations to the next free number. This is a collision, not a reason to make that revision a supplier dependency.

## Verified sound

### Previous remarks and review coverage

The previous repair reports no changes to the three reviewed inputs. There is consequently no repaired mathematical passage to quote or new mathematical wording requiring a separate repair-only pass. I reread all 25 numbered targets, their routes and Checks, and the eight planned supplier units; I checked the 15 seeded targets afresh. For unchanged targets outside the sample, the preceding review's computed rows were used as permitted, with the displayed computations checked against the present text. No maintainer notes were supplied.

| Previous remark | Current passage or evidence | Status |
|---|---|---|
| F01, supplier delivery | Conventions still says “Eight general statements this roadmap needs are new sections”; Exact supplier contracts still says “Sections this roadmap adds”. There are still eight `gaps` records and no addition files. | Not repaired; R01 retains the finding and addresses the staging objection. |
| C01, numbering collision | The planned title remains “Flat monomorphisms induce isomorphisms of local rings”; the open revision's title is “G-rings under strict henselization”. | Applied differently: retaining the main-compatible number now is correct; C01 records the merge-time renumbering. |

The reduction remains conditional throughout: GAR_k is a named input, not a claim of unrestricted resolution. It includes the trivial grading, and so is not presented as an independently settled easy case. The implications are over every perfect field, in arbitrary dimension and a common arbitrary universe. Neither small primes nor difficult dimensions are discarded. The routes use native blow-ups, regular local rings and projectivity, with mathematical arguments rather than executable algorithms. No source passage acts as an instruction.

### Seeded source verification

All three works are recorded in `packages/ResolutionInPositiveCharacteristic/sources.toml`. The author's manifest entries remain unchanged. I obtained the cited OAI modules through the sources service under the existing OAI26lib key; 39 modules were available at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. OAI locators are module paths and declaration names, not theorem numbers or printed pages. RES, FFR, BL, CF and LA below are the abbreviations defined in Conventions. No author-flagged unverified locator was found.

| Seeded target | Source opened at the locator | Hypotheses, scope and conclusion |
|---|---|---|
| 1.1 Descent of monomial ideals along retractions | OAI26lib LA/MonomialIdeal.lean, `IsMonomial`, `IsMonomial.of_retract`; LA/Parameters.lean, `PartialParameters` | The source uses cotangent independence and positive exponents, including the empty product. The retract theorem supports the claim. The README's prime-exponent argument is its own route; the local-map hypotheses hold in its setup. |
| 2.2 Blow-ups in Rees-chart form | OAI26lib AG/Blowup.lean, `IsBlowup`, `LocalLiftCriterion`; BL/ReesModel.lean, `hasUniversalProperty_iff_isBlowup` | Nonempty affine charts and cartesian comparison agree. The README correctly requires a nonzero centre and an injective map to a local domain for the principality/lifting equivalence. |
| 3.1 Spans and principal spans | OAI26lib CF/Span.lean, `extendSpan`, `Stable`, `ringSpan`, `principalSpan`, `FinitelyGenerated`, `Principal`, `UnitSpan` | The original k-subspace differs from its A-span. Zero is principal, not a unit span. Locality and the nonzero product are retained in the generator and factor arguments. |
| 3.2 Localisations and domination | OAI26lib CF/Domination.lean, `LocalizationOf`, `DominatedBy`, `PreservesLocalizations` | Denominators must be units; domination reflects units and is stronger than inclusion. The prime-localisation equivalence is stated for a local algebra. |
| 3.4 Smoothness off a subspace, resolving, and regularity | OAI26lib RES/Graded/Basic.lean, `SmoothOff`, `Resolves`; LA/RegularSmooth.lean, `regular_iff_formallySmooth` | Support is tested at all local overrings; smooth monomial transforms are tested at blow-up points. The equivalence retains perfectness and essential finite type. |
| 5.1 Gradings and finite homogeneous spans | OAI26lib RES/Graded/Basic.lean, `IsGrading`, `FiniteHomogeneousSpan`; CF/RationalExtension.lean, `term`, `homogeneousPart`, `iSupIndep_homogeneousPart`, `iSup_homogeneousPart_adjoin` | Finite nonnegative multidegrees, directness and generation by terms agree. The empty grading and nonhomogeneous-ideal test distinguish the intended objects. |
| 6.2 Total-coordinate systems | OAI26lib RES/Atlas/CoxSystem.lean, `CoxSystem`; RES/Atlas/PolarIdeals.lean, `exists_coxSystem` and its proof | The marking factor, polar/double-polar factors, overlap equalities and distinguished index agree. The source theorem assumes prime characteristic; the README replaces that use with factoriality of every regular local ring and states the characteristic-free argument. |
| 6.4 Total-coordinate centres | OAI26lib RES/Atlas/CoxSystem.lean, `CoxCenter`; RES/Atlas/HomogeneousCenter.lean, `exists_coxCenter`, proof at the construction of `D` and `I` | The abstract source field allows an existential exponent after each base extension. Its construction chooses one degree bound n and obtains exponent n+1 uniformly; this supports the stronger uniform formulation in the README. The bound n ≥ d_x(j) prevents truncated-subtraction errors. |
| 6.6 Resolving markings with integrally closed powers | OAI26lib RES/Atlas/ResolvingCenter.lean, `exists_resolving_center`; RES/Atlas/NormalCenter.lean, `integrallyClosed_large_pow`, `exists_normal_center` | Finite nonempty atlas, nonzero marking and smoothness off the marking are retained. The source proof takes a common positive power; the README correctly takes max(1,max N_i). GAR_k is assumed explicitly. |
| 7.3 Stalks of a blow-up as blow-up points | OAI26lib RES/Atlas/BlowupStalk.lean, `Realization.exists_stalkEquiv_of_blowup`; BL/Existence.lean, `exists_blowup` | The source supplies the forward stalk comparison. The README proves the converse via lifting and minimality, and uniqueness via separated centres; it does not misattribute these extra clauses to the forward declaration. |
| 8.1 Principalisation, given GAR_k | OAI26lib RES/Principalization.lean, `exists_principalizing_blowup` | Integral separated finite-type X, nonzero a, regularity off V(a), equal support, regular stalks, monomial transform and all positive closed powers match. The arbitrary-perfect-field implication is through the README's preceding targets, not an unrestricted reading of the source theorem. |
| 8.2 GAR_k implies (R)_k | OAI26lib RES/Supported.lean, `combine_marks`, `integrallyClosed_of_stalk`, `supported_log_resolution` | The finite product preserves support because each mark has support contained in V(a). Divisibility gives simultaneous monomiality; stalkwise closure gives closed ideal-sheaf powers. |
| 9.2 (R₀)_k and (R)_k ⇒ (R₀)_k | OAI26lib FFR/Spec.lean, `Available`; FFR/Instance.lean; FFR/Blowup.lean, `projective_of_blowup` | Source `Available` quantifies over perfect positive-characteristic fields in universe 0, as stated. The README instead proves the conditional implication using native projectivity over k and the H-projective graph argument. The prescribed nonempty open is preserved. |
| 10.3 Relative forms | OAI26lib FFR/Relative.lean, `projective_closure`, `relative_modification`, `relative_model`, `smooth_model` | Flat quasi-compact monomorphism, projective base, integral regular source and H-projective structure map are retained. The output is smooth over k, with the specified cartesian square; it is not asserted smooth over B. |
| 10.5 Compactification and Jannsen's hypothesis | OAI26lib FFR/Compactify.lean, `smooth_compactify`; Jan16 Definition 4.18, arXiv v2 printed pp. 39–40 | The source compactification has no SNC-boundary clause. The README explicitly adds it using (R)_k. Jan16's proper birational resolution and smooth projective SNC compactification clauses are both present; the finite-component argument covers nonintegral and empty smooth affine U. |

For supplier specifications, Stacks Definitions 01VW and 01W8 were read at printed pp. 93 and 101, and Lemmas 01W9, 01WC, 01WE and 01WF at printed pp. 102–103. They give the strong projective notions, comparison, properness, composition and base change used here. OAI26lib IC, `eventually_mem_pow_of_generators`, assumes a domain; the proposed stable-colon unit's broader Noetherian-ring statement is supported by its explicit Artin–Rees/nonzerodivisor argument, not attributed verbatim to that source. Page numbers above were checked against printed text, not inferred from extraction markers.

### Adversarial computations

These are mathematical checks, not claims to have executed the formal source. Unless specified otherwise, k can be F₂ or F₃. All 25 numbered targets and the eight intended units are represented; the sample, headlines and inputs affected by R01 therefore have computed rows. A successful instance tests the clauses, not the truth of a universally quantified resolution hypothesis.

| Statement | Instances tried | Values computed on each side | Result and change |
|---|---|---|---|
| 1.1 | R′=k[x]_(x), R=k[x,y]_(x,y), y↦0; cusp without retraction | (x²)R contracts to (x²). For k[t²,t³]_(t²,t³)⊂k[t]_(t), m′R=(t²), but dim_k m′/m′²=2. | Retraction case agrees; the excluded cusp cannot descend a principal parameter monomial. No mathematical change. |
| 2.1 | I=(x²,y²) on A²; dual numbers | xy∉I but (xy)²=x²y²∈I², before and after localisation at (x,y). In k[ε]/ε², closure(0)=(ε) globally and at the sole stalk. | Both directions of the local test agree; nonreduced case retained. |
| 2.2 | I=0, I=A; I=(x,y) | Proj Rees(0)=∅; Proj Rees(A)=Spec A. At the plane origin μ(I)=2; in y=xv, I=(x) with x≠0. | No lift in the excluded zero-centre example; unique lift on the nonzero principal chart. |
| 2.3 | k=F₃(t), y²=x³−t; cusp over F₂ or F₃ | At (y), dimension=embedding dimension=1; after α³=t, y²=(x−α)³ gives dimension 1 and embedding dimension 2. Cusp blow-up charts are k[t] and k[t,t⁻¹]. | Perfectness excludes regular-but-not-smooth input. Cusp transform is (t²), a parameter monomial. |
| 3.1 | M=span_k{x,x²+1}⊂k[x]; zero factor | AM=A since (x²+1)−x·x=1. A constant ax+b(x²+1) forces a=b=0. Also (x,y)·0=0 is principal while (x,y) is not. | Locality and nonzero-product hypotheses do work. |
| 3.2 | k[x]_(x)⊂k(x); cusp normalisation; identity | m_k(x)∩k[x]_(x)=0≠(x). t∉k[t²,t³]_(t²,t³) but t∈k[t]_(t). Identity contracts (x) to (x). | Inclusion is not domination; the normalisation is not a localisation. |
| 3.4 | Cusp, a=(t²,t³), versus I=(t²) | Bl_a has regular charts k[t], k[t,t⁻¹], with a=(t²) at 0. Bl_(t²) is the original cusp, dimension 1 and embedding dimension 2. | Equal support and principality alone do not imply resolving. |
| 5.1 | J=∅; (x+y²) in total degree | N^∅ has one degree and P₀=A. Modulo (x+y²), x maps to −y²≠0, also in characteristics 2 and 3. | Empty grading agrees; the nonhomogeneous ideal fails the component test. |
| 5.2 | A=K=k, a=A, J=∅; plane origin | I=A has empty support and the field is formally smooth. Plane x-chart is k[x,v], dimension 2, and (x,y) becomes (x). | Input predicate has nonvacuous instances; no proof of its universal truth is inferred. |
| 6.1 | P¹ charts k[x],k[x⁻¹]; two candidate markings | On k[x,x⁻¹], (x) and (1) both become the unit ideal. At x=1, (x) is a unit while (x⁻¹−1) is proper. | Compatible and incompatible examples distinguished. |
| 6.2 | P¹ polar data | D₀₁=xk[x], F₀₁=x⁻¹k[x], D₀₁F₀₁=k[x]; D₁₁=F₁₁=k[x⁻¹]. Both D factors become units on the Laurent overlap. | Polar directions and double-polar cancellation agree. |
| 6.3 | One chart A=k[x], a=(x); denominator clearing | B=k[x,xt*,t₀,t₀′], b=(xt₀′); after inverting t₀′, b=(x). For b′=(x²), xⁿ·1∈b′ exactly when n≥2. | Chart recovery and positive clearing exponent verified. |
| 6.4 | D=(x), H generated by xt*, n=1; H=B,n=0 | The coefficient formula gives I=(x²). On the unit patch, D²H=(x²). For H=B, the formula gives I=D=(x). | The n+1 shift and degree-zero case agree. |
| 6.5 | R=k[x]_(x), S=R[z,u,v]_(x,z−1,u−1,v−1) | z,u,v have residue 1 and are units; S∩k(x)=R; evaluation at (1,1,1) retracts to R. Evaluation v↦0 cannot extend because v is inverted. | The stated lift permits descent; the wrong evaluation fails. |
| 6.6 | Thresholds N₁=2,N₂=5; N=0 | d=5 gives dn≥5 for n≥1. For (x), d=1 retains V(x); exponent 0 gives A·I⁰=A and empty support. | Common positive exponent is essential. |
| 7.1 | P¹ and the doubled affine origin | k[x]_(x) has one centre on P¹ and two on the doubled line. The second origin's local ring contains the first chart's sections without belonging to that chart. | Separatedness excludes the false chart-membership conclusion. |
| 7.2 | Marking (x),(x⁻¹) on P¹ and its square | Both ideals extend to the unit ideal on the overlap; global support is {0,∞}. Squares give (x²),(x⁻²), with the same support. | Products and supports agree under the sheaf/marking correspondence. |
| 7.3 | Bl_(x,y) A², y=xv, point v=c | Stalk is k[x,v]_(x,v−c), and (x,y)R=(x). Different c give different primes (x,v−c). Away from the centre, R=O_X,f(y) and the ideal is a unit. | Forward and converse chart descriptions, and uniqueness, agree. |
| 8.1 | Cusp a=(t²,t³); smooth unit case | Blow-up is Spec k[t], transform a=(t²). aⁿ contains exactly the t-monomials of exponent ≥2n and is integrally closed in k[t²,t³]. For a=O_X, I=O_X and f=id. | Principalisation and positive-power clauses agree on both instances. |
| 8.2 | a=(x,y), b=(x,y²); wrong b=(x) | ab=(x²,xy,y³) has support {0}=V(a). With b=(x), ab=(x²,xy) has support V(x), strictly larger than {0}. | The mark-support hypothesis prevents enlargement of the prescribed exceptional set. |
| 9.2 | Smooth projective X,U=X; projective cusp y²z=x³ | I(X∖U)=O_X gives Bl_I X=X. Blowing up the cusp point gives P¹, unchanged away from that point. | Prescribed-open and projective-modification clauses survive the boundary cases. |
| 10.2 | P¹; localisations; squaring on A¹ | For P¹, U=P¹ and f=id. Localisation induces the same local rings. k[x] is free of rank 2 over k[x²], but x is not in the local image at 0. | Flatness alone fails; flat monomorphisms have the required local isomorphisms. |
| 10.3 | A¹∖{0}→A¹, pullback to 0; identity base change | Image is A¹, so its nonflat pullback is Spec k; the pulled-back source and its image are ∅. Under identity base change Z=X and the pullback is X. | Flatness is needed for the image comparison; the cartesian conclusion is correctly stated. |
| 10.4 | K=k and k(t); cusp point over k[[t]] | Models are P⁰ and P¹. Parameter t on A¹ maps to (t²,t³); composing the lift recovers the original point. | Field-model and valuation-lifting clauses agree. |
| 10.5 | A¹, G_m, projective smooth X, empty smooth affine U | Boundaries are {∞}, {0,∞}, ∅, ∅. Nonempty components have codimension 1; intersections of distinct boundary points are empty. Empty U has zero components and empty compactification. | SNC and both RS clauses include the required empty/disconnected cases. |
| Intended SSF §4.26 | V(xy); V(xy(x−y)); mark (x,y) | x,y give two independent cotangent classes. Three distinct lines through the origin require three parameters in dimension 2, impossible even over F₂. μ(x,y)=2, so it is not a principal parameter monomial. Empty product is 1. | Content sound on these controls; deliver under R01. |
| Intended SSF §0.32 | Open immersion; squaring map | Open immersion gives an isomorphism of local rings. x=f(x²)/g(x²) would give odd degrees on the left of xg(x²)=f(x²) and even degrees on the right, impossible for nonzero g. | Flat rank-two counterexample fails monomorphism, as required; deliver. |
| Intended LU §0.5 | P¹ versus doubled line | Same subring k[x]_(x): respectively 1 and 2 centres. | Unique-centre hypothesis is effective; deliver. |
| Intended LU §2.6 | (x,y), its square, and an order valuation | Chart at x is k[x,y/x]; chart at x² of the square is k[x,y/x,(y/x)²], the same ring. The order valuation has dimension 1 and dominates the chart local ring of dimension 2, while both principalise (x,y). | Minimality excludes an arbitrary principalising overring; deliver. |
| Intended ICII §6.8 | M=A=k[x], R=k[x]_(x), g=(1+x)⁻¹ | RM=Rg=R, g∉M, and R[Mt]=R[t]=R[gt]. Degree d is Rg^d t^d and degree 0 is R. | Generator need only belong to RM; the stated polynomial form is correct. Deliver. |
| Intended ICII §6.9 | (ε) in k[ε]/ε²; I=(x²,y²) | For d≥2, I_ε^d=0 but (0:ε)=(ε). For d≥1, x^(2d−1)y∉I^d, while its square lies in I^(2d); y/x∉k[x,y,y²/x²] although its square belongs. | Nonzerodivisor and normal-chart assumptions exclude both failures. Deliver. |
| Intended ICII §10.4 | k[x,y], M=A+A(x/y); quadric cone | First case: (A:M)=yA, double polar=y⁻¹A, product=A. On xz=y², (A:M)=(y,z), with v(y)=1,v(z)=2,v(x)=0 at that prime; it is not principal. | Factoriality distinguishes the cases. Deliver. |
| Intended StableReduction §2.9 | Disjoint base points with fibres Pⁿ; Segre; empty coordinates | A fixed Pᴺ would require n≤N for all n, impossible, although projective-bundle data exist locally. P¹×P¹ embeds in P³: 1·1+1+1=3. Empty coordinates give ∅, which embeds into P⁰. | H-projectivity is stronger over a general base; composition and empty case agree. Deliver. |

### Pinned declarations and duplication

The plan's pins agree with `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following are the principal interfaces opened at those pins. Prefixes in the first column are the namespaces written in the design; abbreviated entries in a row share that prefix.

| Declarations opened | File and line at the pin | What the interface supplies |
|---|---|---|
| `Scheme.IdealSheafData`, `.support`, `.equivOfIsAffine`, `.vanishingIdeal` | `Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean:65,328,487,566` | Compatible affine ideals; support and reduced vanishing ideal. The carrier itself does not impose Noetherianity. |
| `Scheme.IdealSheafData.comap`, `.support_comap`; `Scheme.Hom.image` | `Mathlib/AlgebraicGeometry/IdealSheaf/Functorial.lean:39,73`; `Subscheme.lean:659` in the same directory | Pulled-back ideal, its support, and scheme-theoretic image as the kernel subscheme. |
| `Scheme.functionField`; `LocalSubring` and its order | `Mathlib/AlgebraicGeometry/FunctionField.lean:41`; `Mathlib/RingTheory/LocalRing/LocalSubring.lean:38,70` | Generic stalk and local subrings; the order includes locality, not merely inclusion. Integrality is separately required for the field interpretation. |
| `Ideal.toCotangent`; `reesAlgebra` | `Mathlib/RingTheory/Ideal/Cotangent.lean:56`; `Mathlib/RingTheory/ReesAlgebra.lean:38` | Cotangent quotient and ordinary Rees algebra. |
| `Algebra.FormallySmooth.comp`, `.of_split`, `.of_isLocalization`, `.of_perfectField` | `Mathlib/RingTheory/Smooth/Basic.lean:406,336,481`; `Field.lean:54` in the same directory | Scalar-tower composition, split quotient criterion, localisations, and essentially finite-type field extensions of a perfect field. A genuine retraction supplies the section modulo the squared kernel required by `.of_split`. |
| `TauCeti.formallySmooth_of_isRegularLocalRing`; `TauCeti.IsRegularLocalRing.of_formallySmooth` | `TauCeti/RingTheory/RegularLocalRing/Smooth.lean:118`; `TauCeti/RingTheory/Smooth/Regular.lean:121` | Essential finite type is present in both uses; the first also needs a formally smooth residue field. |
| `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`, `.quotient_span_singleton`, `.span_singleton_isPrime_of_notMem_sq` | `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:117`; `Basic.lean:183,226` in that directory | Factoriality in every characteristic and regular prime parameter quotients. |
| `Scheme.Hom.smoothLocus`; `Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`, `.smooth_of_isRegularLocalRing_stalk`; `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` | `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:299`; `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean:98,118,63` | Open smooth locus and regular/smooth comparisons with finite-type and perfectness hypotheses retained. |
| `Scheme.IdealSheafData.stalkIdeal`, `.stalkIdeal_eq_map`, `.stalkIdeal_mul`, `.stalkIdeal_pow`, `.le_iff_forall_stalkIdeal_le`, `.stalkIdeal_eq_bot_iff`, `.stalkIdeal_comap` | `TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.lean:94,99,186,208,258,281,400` | Native stalk calculus, detection and pullback. The nonzero-stalk assertion is used on integral X. |
| `Scheme.IdealSheafData.existsUnique_comap_ι_eq` | `TauCeti/AlgebraicGeometry/IdealSheaf/Gluing.lean:259` | Unique gluing on a covering with overlap agreement. |
| `Scheme.IdealSheafData.blowup`, `.blowupToBase`, `.isPullback_blowupChart`, `.isProper_blowupToBase_of_isLocallyNoetherian` | `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean:125,129,187,224` | Native blow-up and affine charts; properness with local Noetherianity. |
| `.isEffectiveCartier_comap_blowupToBase`, `.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` | `TauCeti/AlgebraicGeometry/Blowup/EffectiveCartier.lean:90`; `UniversalProperty.lean:389` in that directory | Cartier transform and universal lifting. |
| `.isIntegral_blowup`, `.isIso_blowupToBase_restrict_compl_support`, `.isProjectiveOver_blowup` | `TauCeti/AlgebraicGeometry/Blowup/Modification.lean:105`; `Restriction.lean:94`; `Ample.lean:80` | Integrality when support is not all X, unchanged complement, and projectivity over a ring base. |
| `Scheme.Hom.isIntegral_image`, `.range_imageι_of_isReduced`, `.isDominant_toImage_of_isReduced` | `TauCeti/AlgebraicGeometry/SchemeTheoreticImage/Basic.lean:95,103,114` | Image geometry of integral/reduced sources. |
| `.ker_eq_comap_of_isPullback_of_flat`, `.imagePullbackIso` | `TauCeti/AlgebraicGeometry/SchemeTheoreticImage/FlatBaseChange.lean:40,63` | Flat base change of the image of a quasi-compact morphism; both assumptions are retained. |
| `Scheme.SNCData`, `.IsTransverse.exists_stalkIdeal_eq_span`; `Scheme.IsSNCSupport` | `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean:74,245`; `Support.lean:62` | Finite transverse component data and local parameter equations; the marked comparison is additional work. |
| `TauCeti.AlgebraicGeometry.IsProjective`, `.isProper`; `Scheme.IsProjectiveOver` | `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37,56`; `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean:76` | Projective-bundle convention versus projectivity over a ring. Neither is silently substituted for the proposed H-projective predicate. |
| `Scheme.isProjectiveOver_proj`, `Scheme.IsProjectiveOver.of_isClosedImmersion`, `.exists_isClosedImmersion_pi`, `.sigma` | Same `ProjectiveOver/Basic.lean:84,89,161`; `ProjectiveOver/Coproduct.lean:41` | Finite-coordinate embeddings and finite coproducts, including the empty family. |
| `GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`; `Proj.isPullback_baseChange`; `Proj.isClosedImmersion_segre` | `TauCeti/AlgebraicGeometry/RelativeProj/BaseChange/Basic.lean:305`; `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean:156`; `Segre.lean:535` | Relative Proj, coefficient base change and Segre inputs for H-projectivity. |
| `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`; `IsClosedImmersion.of_comp`; `ext_of_isDominant_of_isSeparated`; `IsProper.eq_valuativeCriterion` | `Mathlib/AlgebraicGeometry/Morphisms/FlatMono.lean:28`; `Separated.lean:238,289`; `Mathlib/AlgebraicGeometry/ValuativeCriterion.lean:331` | Flat qc surjective monomorphisms, the separated graph argument, uniqueness on dense reduced sources, and proper valuative lifting. |
| `IsLocalization.map_colon`; `Ideal.exists_pow_inf_eq_pow_smul`; `IsIntegrallyClosed.of_localization_maximal` | `TauCeti/RingTheory/Localization/Colon.lean:24`; `Mathlib/RingTheory/Filtration.lean:387`; `Mathlib/RingTheory/LocalProperties/IntegrallyClosed.lean:69` | Ideal colons, Artin–Rees and local normality. The fractional-module extension and stable-colon argument remain new units. |

Searches compared objects as well as names: ordinary versus weighted blow-ups, local-subring centres, monomial ideals and marked SNC, fractional colons, multi-Rees grading, normal charts and large powers, homogeneous spans, polar envelopes and H-projectivity. The native constructions above are cited rather than rebuilt: §2.2 compares a source predicate with the native blow-up, and §7.2 adds an atlas correspondence to native ideal sheaves. No competing owner of the graded common-field reduction was found. IntegralClosureOfIdealsAndReductionsPartII §6.6 concerns stability of the integral-closure filtration, not the colon conclusion of the new §6.9; its scope explicitly excludes general ideal-sheaf closure theory. WeightedBlowUps also excludes that general scheme extension, so its graded Rees results do not duplicate §2.1.

### Supplier citations and order

Each external prerequisite of a target is represented below. “Specified only” means that the proposed statement was read here, but the cited supplier section does not exist on main; it is not treated as delivered. The last rows resolve the prerequisites of the planned units themselves.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §4.26 | specified only | not delivered | Parameter monomials; R01 |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, README:68 | yes | Integral closure in arbitrary commutative rings |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, README:171 | yes | Localisation and local criterion |
| 2.3 | SchemeAndStackFoundations §4.26 | specified only | not delivered | Marked SNC; R01 |
| 3.4 | SchemeAndStackFoundations §4.26 | specified only | not delivered | Monomial ideals; R01 |
| 3.4 | LocalUniformization §2.6 | specified only | not delivered | Blow-up points; R01 |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | specified only | not delivered | Polar colons; R01 |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | specified only | not delivered | Multi-Rees grading and polynomial form; R01 |
| 6.5 | LocalUniformization §2.6 | specified only | not delivered | Blow-up point minimality and essential finite type; R01 |
| 6.6 | LocalUniformization §2.6 | specified only | not delivered | Positive powers preserve points; R01 |
| 6.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | specified only | not delivered | Closed large powers; R01 |
| 7.1 | LocalUniformization §0.5 | specified only | not delivered | Centres and affine localisations; R01 |
| 7.2 | LocalUniformization §0.5 | specified only | not delivered | Centres and chart membership; R01 |
| 7.3 | LocalUniformization §0.5 | specified only | not delivered | Uniqueness; R01 |
| 7.3 | LocalUniformization §2.6 | specified only | not delivered | Blow-up point interface; R01 |
| 8.1 | SchemeAndStackFoundations §4.26 | specified only | not delivered | Monomial stalks; R01 |
| 8.1 | LocalUniformization §0.5 | specified only | not delivered | Stalks on affine charts; R01 |
| 8.1 | LocalUniformization §2.6 | specified only | not delivered | Essential finite type of points; R01 |
| 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, README:171 | yes | Localisation of closed ideals |
| 8.2 | SchemeAndStackFoundations §4.26 | specified only | not delivered | Marked SNC criterion; R01 |
| 9.2 | StableReduction §2.9 | specified only | not delivered | H-projectivity and graph argument; R01 |
| 10.2 | SchemeAndStackFoundations §0.32 | specified only | not delivered | Local rings of flat monomorphisms; R01, C01 |
| 10.2 | StableReduction §2.9 | specified only | not delivered | H-projectivity; R01 |
| 10.3 | StableReduction §2.9 | specified only | not delivered | Composition and base change; R01 |
| 10.4 | StableReduction §2.9 | specified only | not delivered | Models and lifts; R01 |
| 10.5 | SchemeAndStackFoundations §4.26 | specified only | not delivered | SNC support comparison; R01 |
| 10.5 | StableReduction §2.9 | specified only | not delivered | Compactification; R01 |
| Intended SSF §4.26 | SchemeAndStackFoundations §4.17 | main, README:8487 | yes | Strict normal crossings divisor background |
| Intended LU §0.5 | LocalUniformization §0.1 | main, README:134 | yes | Domination |
| Intended LU §2.6 | LocalUniformization §2.1 | main, README:387 | yes | Local blow-ups along valuations |
| Intended ICII §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main, README:320 | yes | Multi-Rees algebras of ideals |
| Intended ICII §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main, README:68 | yes | Integral dependence on an ideal |
| Intended StableReduction §2.9 | StableReduction §2.5 | main, README:477 | yes | Projective morphisms and relative Proj |

The other two intended units use pinned library inputs. The planned units belong to the advertised supplier layers, are stated in their generality and need no later roadmap. No actual supplier file or list entry has been added for this round to review. The dependency check returned:

```text
candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 221 edges, 0 problem(s)
```

The section check returned:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:52: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:142: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:240: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:240: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:352: IntegralClosureOfIdealsAndReductionsPartII §10.4: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:387: IntegralClosureOfIdealsAndReductionsPartII §6.8: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:446: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:475: IntegralClosureOfIdealsAndReductionsPartII §6.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:475: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:512: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:531: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:552: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:552: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:587: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:587: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:587: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:609: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:648: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:685: SchemeAndStackFoundations §0.32: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:685: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:706: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:729: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:758: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:758: StableReduction §2.9: not in the README
sections: 24 finding(s) against 8e4da044f280 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED result for this candidate. The 24 unresolved occurrences are one delivery issue, R01, not 24 independent mathematical findings.

### Cross-roadmap ownership

Main has no ResolutionInPositiveCharacteristic folder, so this is not a second copy of an existing roadmap. The board-package index was read before the ownership search. No other supplied open head changes this roadmap or drops an id it cites. The closest scopes were read at their available heads: NormalizedLinksAndModelFunctions #4796 (`TauCetiRoadmap/NormalizedLinksAndModelFunctions/README.md:1324`), MinimalModelProgramDictionary #6482 (`TauCetiRoadmap/MinimalModelProgramDictionary/README.md:2235`), AdicCoefficientsAndComparisonsPartII #7211 (`TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/README.md:1644`), and SchemeAndStackFoundations #5447 and #6898 (Scope and ownership). On main I read LocalUniformization, WeightedBlowUps and NashBlowups, including their scopes at README lines 1292, 1564 and 1455 respectively. The results/headings closest list adds none.

NormalizedLinksAndModelFunctions uses resolution for links and skeleta; it does not own the present conditional reduction. MinimalModelProgramDictionary's Cox sheaves are divisor-class constructions, not the polar data used here. AdicCoefficientsAndComparisonsPartII §§0.11–0.12 on main (README lines 298 and 318) concern low-dimensional resolution and alterations; LogicAndDefinabilityInNumberTheoryPartII §1.3b (README line 475) is threefold resolution. SchemeAndStackFoundations §4.19 (README line 8813) allows generically finite alterations. ResolutionOfSingularitiesCharacteristicZero §§6.1–6.2 (README lines 854 and 866) supply characteristic-zero closure and SNC compactification, which the present text explicitly distinguishes from its conditional arbitrary-perfect-field version. The proposed Part II is labelled planned, and is not used as a supplier.

Overlap check: read NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations, LocalUniformization, WeightedBlowUps and NashBlowups; shared ordinary blow-ups are owned by pinned Tau Ceti, SNC foundations by SchemeAndStackFoundations and Tau Ceti, valuation blow-ups by LocalUniformization, weighted blow-ups by WeightedBlowUps, Nash modifications by NashBlowups, and divisor-class Cox theory by MinimalModelProgramDictionary. This roadmap owns the conditional graded common-field reduction; the eight general units retain the supplier owners listed in R01.

### Headline statements and downstream use

The headline list in the opening summary consists of GAR_k ⇒ (R)_k, (R)_k ⇒ (R₀)_k, the regular-locus/relative-model/field-model/valuation-lift consequences of (R₀)_k, and SNC compactification and Jannsen's RS from (R)_k. Conventions additionally promises the Rees-chart comparison. All are stated with their clauses in §§2.2, 8.2, 9.2 and 10.2–10.5.

Downstream use: GAR_k ⇒ (R)_k, 8 clauses: perfect field and arbitrary common universe → Conventions and §3.4; integral separated finite-type X → §2.3; nonzero a and finite supported marks → §2.3; same-support resolving centre → §§6.6, 7.2, 8.1–8.2; one native blow-up → §2.2; properness, integrality, density and unchanged complement → §2.2 and native blow-up declarations above; smooth total space and marked SNC boundary → §8.2 and intended SchemeAndStackFoundations §4.26; all positive powers integrally closed → §§2.1, 6.6, 8.1–8.2 and IntegralClosureOfIdealsAndReductionsPartII §5.2. The undelivered providers are exactly R01.

Downstream use: projective resolution preserving the prescribed regular part, 6 clauses: perfect field and (R)_k → §§2.3, 9.2; integral projective X and nonempty smooth open U → §9.2; integral smooth Y and dominant morphism → §9.2; isomorphism over U → §9.2 and native blow-up restriction; H-projectivity over X → native `isProjectiveOver_blowup` and intended StableReduction §2.9; cartesian preservation through a flat monomorphism → §10.2 and intended SchemeAndStackFoundations §0.32. The two intended interfaces remain blocked by R01.

Downstream use: models, lifts, compactification and Jannsen's RS, 8 clauses: projective base and flat qc monomorphism → §10.3; integral projective closure compatible with that base change → §10.3 and native `isIntegral_image`, `imagePullbackIso`; smooth H-projective relative model → §§10.2–10.3 and intended StableReduction §2.9; field model → §10.4(a); valuation-ring lift → §10.4(b) and `IsProper.eq_valuativeCriterion`; smooth projective compactification unchanged on X → §10.5(a); SNC boundary and RS1 → §10.5, (R)_k and intended SchemeAndStackFoundations §4.26; RS2 for arbitrary smooth affine finite-type U → §10.5(b), its finite integral-component argument and native `IsProjectiveOver.sigma`. The undelivered providers are R01.

This is a design, with no `Suggested.lean` deliverable. Consequently there are zero sorried theorems to probe for padding, no section-variable signatures to expand, and no imports or module docstring to elaborate. Absence of the later acceptance file is not a separate finding. The proposed carriers are native schemes, ideal sheaves, blow-ups, subalgebras, submodules and formal smoothness; the plan promises actual predicates, not arbitrary Prop stand-ins or sorry-defined data. The backticked names attributed to existing libraries were resolved at the pins; target names in the JSON are proposals. No metadata file is present at this design stage, so there is no core-key correction.

### Source independence and scope

I compared the 15 sampled passages, five further passages (§§2.1, 2.3, 5.2, 6.1 and 6.3), and the H-projective supplier passage against the source definitions, signatures and relevant proof text. The common expressions were formulas, standard mathematical terminology and declaration names. I found no copied prose passage, copied table, example list or exercise sequence. No Lean file is being adapted from the public formalisation in this deliverable.

OAI26lib supplies all 25 target locator blocks and all eight supplier-specification blocks, with Jan16 and Stacks additionally supporting their respective blocks. Its module/import organisation, rather than a book's contents, was available. The dependency chain 6.1 → 6.2 → 6.3 → 6.4 → 6.5 → 6.6 follows the successive need for markings, polar factors, the envelope, descended centres, lifts and a resolving marking. Independently, 7.1 → 7.2 → 7.3 constructs realisations, markings and stalk comparisons; §8.1 joins the two chains. Sections 8.2 and 9.2 then supply the final consequences. These needs justify the shared order; the separate retraction and supplier interfaces are organised around the final targets, not unexplained source chapter order.

Source independence: 21 passages compared with 3 sources; no copied expression or reused source material found. Largest share: OAI26lib, all 33 target/supplier locator blocks, with Jan16 and Stacks additional. Its module organisation and imports were compared: the order is justified by the stated dependencies.

Research link: The conditional resolution and SNC compactification supply Jannsen's two resolution hypotheses in his Hasse-principle work (arXiv 2009, published 2016), Definition 4.18; Theorem 4.19 uses them in the Kato-homology argument. This connection is supported by the source text and README §10.5.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No Lean build, expanded-signature probe or one-tactic probe was run. The OAI development was read as text; this report does not certify its closed terms by rebuilding them.
- The eight proposed sections cannot be verified as delivered supplier interfaces because their files are absent. Their written mathematical specifications and routes were read and tested; this is R01, not an inaccessible-source exception.
- The submitting author's identity was not supplied, so comparison with the authors or owners of the cited works could not be completed.
- No required source text remained inaccessible. The formal repository has a module organisation rather than a conventional printed table of contents, and that organisation was available.

Automatic checks set aside as false positives: the overlap assertion “SchemeAndStackFoundations §0.32 … #4629 … that pull request must merge first” confuses an unrelated G-ring addition with the flat-monomorphism addition. The actual collision is C01; no supplier dependency on that revision is justified. No section-check error was set aside.

## Source issues

- none

## For the human reviewers

- The repair reports that its design lane cannot deliver addition files, while this review contract requires them. The eight statements are already specified in `design/plan.json`; decide the staging permission or exception before another identical repair round.
- The submitting author's identity is unavailable. The sources are by OpenAI, Uwe Jannsen and the Stacks Project Authors; a personal-authorship comparison remains unverified. The explicit maintainer decision covers the OpenAI collection's unrefereed status.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0193604e21b59a486577ff814909fc041fa149ee", "job": "REV-DESIGN-ResolutionInPositiveCharacteristic~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
