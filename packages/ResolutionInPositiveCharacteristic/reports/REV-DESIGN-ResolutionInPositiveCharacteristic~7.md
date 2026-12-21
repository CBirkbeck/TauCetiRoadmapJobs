<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40803#issuecomment-7911270321 -->
Review (codex) of 2e6508b

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources; no copied expression or reused source material found. Largest share: OAI26lib, all 33 target/supplier locator blocks, with Jan16 and Stacks additional. Its module organisation and imports were compared: the order is justified by the stated dependencies.

**Research link:** The conditional resolution and SNC compactification supply Jannsen's two resolution hypotheses in his Hasse-principle work (arXiv 2009, published 2016), Definition 4.18; Theorem 4.19 uses them in the Kato-homology argument. This connection is supported by the source text and README §10.5.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Eight required supplier sections remain undelivered.

   An implementer cannot obtain eight prerequisites from the supplier sections the design cites. In the Conventions of `packages/ResolutionInPositiveCharacteristic/design/README.md`, line 21 still says “Eight general statements this roadmap needs are new sections at the ends of layers of its suppliers”; lines 22–28 give their numbers. Exact supplier contracts, lines 878–900, and the eight `gaps` records of `packages/ResolutionInPositiveCharacteristic/design/plan.json` specify their contents, but `packages/ResolutionInPositiveCharacteristic/additions.json` and the addition units are absent. I opened the following endpoints on main: none defines the required section.

   | Required section | Existing endpoint in the supplier README | Required input |
   |---|---|---|
   | SchemeAndStackFoundations §0.32 | `TauCetiRoadmap/SchemeAndStackFoundations/README.md:2629`, §0.31 | Local rings of flat monomorphisms |
   | SchemeAndStackFoundations §4.26 | Same file, line 9084, §4.25 | Parameter monomials, marked SNC, stalk criterion |
   | LocalUniformization §0.5 | `TauCetiRoadmap/LocalUniformization/README.md:231`, §0.4 | Centres of arbitrary local subrings |
   | LocalUniformization §2.6 | Same file, line 508, §2.5 | Blow-up points of fractional modules |
   | IntegralClosureOfIdealsAndReductionsPartII §6.8 | `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md:452`, §6.7 | Fractional multi-Rees grading and polynomial form |
   | IntegralClosureOfIdealsAndReductionsPartII §6.9 | Same endpoint; §6.8 also awaits delivery | Stable colons and the normal-chart criterion |
   | IntegralClosureOfIdealsAndReductionsPartII §10.4 | Same file, line 1081, §10.3 | Fractional colons under localisation and factorial principality |
   | StableReduction §2.9 | `TauCetiRoadmap/StableReduction/README.md:551`, §2.8 | H-projectivity and the graph argument |

   Re-raised: F01

   The repair disputes this finding because the design lane cannot write addition files and expects them at the package stage. That explains why the files are unchanged; it does not make the cited supplier sections available or remove the plan's `gap:` prerequisites. This review's binding supplier rule still requires delivery, so I cannot treat the specifications as supplied sections or grant conditional acceptance. The smallest repair is to deliver the eight already written units with their addition records, replace the `gap:` prerequisites with delivered references, and retain their mathematics and supplier ownership. If the repair lane cannot do that, a maintainer must resolve the staging conflict. The computations below test all eight specifications; no new mathematical rewrite of them is requested. Delivery should resolve the 24 occurrences reported below.

**Summary.** One blocking finding remains: eight supplier sections are specified but undelivered, leaving their prerequisite citations unresolved. The conditional reduction passes this round's source sample and mathematical checks; there is one small correction concerning a supplier-number collision and no format notes. The reported conflict between design-stage permissions and supplier delivery needs a maintainer decision before another identical repair round.

## C01 — The second addition of SchemeAndStackFoundations §0.32 must be renumbered when it merges.

The planned flat-monomorphism unit correctly takes the next free number on main. Open pull request #4629 instead defines “0.32 G-rings under strict henselization” in `TauCetiRoadmap/SchemeAndStackFoundations/README.md:2661`, followed by §0.33 at line 2679. Its G-ring result supplies no flat-monomorphism interface. The second to merge renumbers its addition and its citations; this collision creates no dependency on that revision.

## Verified sound

### Previous remarks and coverage

The three reviewed inputs have no diff against the previous reviewed head, 6a4920c4eeca6bcab21de2437819d5ea71ef7d2d. The repair changed none of their mathematical text, so there is no repaired passage to quote and no new repair-only passage to test. I reread all 25 numbered targets, their routes and Checks, and the eight supplier specifications. The 15 targets sampled for this round were checked afresh against their source locators. For the other ten unchanged targets, I used the preceding round's computed rows, checking their displayed computations against the unchanged statements. No maintainer notes were supplied.

| Previous remark | Current passage or evidence | Status |
|---|---|---|
| F01, supplier delivery | README line 21 still says “Eight general statements this roadmap needs are new sections”; line 803 says “Sections this roadmap adds to its suppliers”. Eight `gaps` entries remain; the addition files are absent. | Not repaired (the repair calls it disputed); R01 addresses the staging objection. |
| C01, numbering collision | The planned title is “Flat monomorphisms induce isomorphisms of local rings”; the open revision's title is “G-rings under strict henselization”. | Applied differently: retaining the main-compatible number is correct now; renumber the second addition at merge. |

The reduction is explicitly conditional: GAR_k is a named input, never a proved resolution theorem in this roadmap. Its trivial grading includes the affine resolution problem. The implications retain arbitrary dimension, every perfect field and a common arbitrary universe; no primes are discarded. Native blow-ups, regular local rings and projectivity are consumed. The routes are mathematical existence and descent arguments, not executable algorithms. No source text was treated as an instruction. This is a new roadmap, with no existing folder on main to preserve or duplicate.

### Source sample

All three cited works are recorded in `packages/ResolutionInPositiveCharacteristic/sources.toml`. I read the cached texts at the recorded versions, including the separately cached OAI modules at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. No new fetch or manifest change was needed. No author-flagged unverified locator occurs in either design file. OAI locators are module paths and declaration names; no theorem number or printed page is asserted for those code files. The abbreviations RES, FFR, BL, CF and LA are those in Conventions.

| Sampled target | Source opened at its locator | Verification of hypotheses and conclusion |
|---|---|---|
| 1.1 Descent of monomial ideals along retractions | OAI26lib LA/MonomialIdeal.lean, `IsMonomial` and `IsMonomial.of_retract` (extraction lines 24–26, 105–124); LA/Parameters.lean, `PartialParameters` (30–32) | Positive exponents and cotangent independence, including the empty product, agree. The split local maps have the stated direction. The README supplies a separate prime-factor argument; no characteristic restriction is used. |
| 2.2 Blow-ups in Rees-chart form | OAI26lib AG/Blowup.lean, `IsBlowup`, `UniqueLiftWhen`, `LocalLiftCriterion` (38–63); BL/ReesModel.lean, `hasUniversalProperty_iff_isBlowup` (319–341) | Nonempty affine charts and cartesian comparison agree. The native comparison has no finiteness or reducedness assumption. The lifting clause retains injectivity, a local domain and nonzero centre; the zero ideal is a valid negative control. |
| 2.3 Log resolutions and (R)_k | OAI26lib RES/Statement.lean, `LogResolutionWithMonomials`, `SupportedLogResolution`, `SimpleNormalCrossingsWithMonomials` (55–109) | Properness, both density clauses, the unchanged open, integral smooth total space, finite supported marks, equal support and every positive integrally closed power are retained. The source quantifies over perfect positive-characteristic fields; the design defines a per-field proposition and proves a characteristic-free conditional implication. |
| 3.1 Spans and principal spans | OAI26lib CF/Span.lean, `extendSpan`, `Stable`, `ringSpan`, `principalSpan`, `FinitelyGenerated`, `Principal`, `UnitSpan` (39–57) | The subspace is distinguished from its A-span. Zero is principal and is not a unit span. Locality and nonzero product are retained in the two generator arguments. |
| 6.2 Total-coordinate systems | OAI26lib RES/Atlas/CoxSystem.lean, `CoxSystem` (33–44); RES/Atlas/PolarIdeals.lean, `exists_coxSystem` (209–238 and its polar construction) | Polar and double-polar factors, compatibility, the marking factor and distinguished indices agree. The source has a prime-characteristic hypothesis; the design replaces that use with pinned factoriality of every regular local ring and gives the argument. |
| 6.4 Total-coordinate centres | OAI26lib RES/Atlas/CoxSystem.lean, `CoxCenter` (68–78); RES/Atlas/HomogeneousCenter.lean, `exists_coxCenter` (85–131) | The source's abstract field has an existential exponent after extension. Its construction takes a common bound n (98–99), defines D and I (101–102), and uses n+1 (126). This supports the design's uniform exponent and its nonnegative subtraction. |
| 6.5 Lifts and descent | OAI26lib RES/Atlas/CenterDescent.lean, `CenterComparison`, `exists_patch`, `principal_iff`, `CoxCenter.resolves` (53–57, 86–96, 112–195) | The polynomial lift makes the distinguished generators units and evaluates them at 1. Minimality identifies the underlying blow-up point; monomial descent uses the local retraction. The source's characteristic input is replaced by the characteristic-free regular-local factoriality and §1.1. |
| 6.6 Resolving markings with integrally closed powers | OAI26lib RES/Atlas/ResolvingCenter.lean, `exists_resolving_center` (25–40), and RES/Atlas/NormalCenter.lean, `integrallyClosed_large_pow`, `exists_normal_center` (61–118) | The source uses its affine resolution theorem. Here GAR_k is the explicit replacement. Finitely many affine bounds yield one positive common exponent; the normal-chart and stable-colon requirements are specified in the proposed IntegralClosureOfIdealsAndReductionsPartII §6.9. |
| 7.1 Realisations | OAI26lib RES/Atlas/FunctionField.lean, `Realization`, `Center`, `Center.unique`, `exists_center`, `exists_of_separated` (40–56, 185–199, 211 onward, 295–316) | The finite nonempty affine cover and embeddings into the generic stalk retain the scalar structures. Separatedness supplies centre uniqueness and the converse chart-membership criterion. |
| 7.2 Ideal sheaves as markings | OAI26lib RES/Atlas/IdealSheaves.lean, `exists_marking`, `exists_idealSheaf` (53–99); AG/IdealSheaf/Gluing.lean, `exists_of_stalks_agree` | Source existence in both directions agrees. The design obtains bijectivity and the product/support clauses from pinned stalk detection and gluing, rather than assuming uniqueness from existence alone. Integral X, nonempty charts and nonzero ideals remain in scope. |
| 7.3 Stalks of a blow-up as blow-up points | OAI26lib RES/Atlas/BlowupStalk.lean, `Realization.exists_stalkEquiv_of_blowup` (116–138); BL/Existence.lean, `exists_blowup` | The source provides the forward comparison. The design separately derives the converse from the lifting criterion and minimality, and uniqueness from separated centres. |
| 8.1 Principalisation, given GAR_k | OAI26lib RES/Principalization.lean, `exists_principalizing_blowup` (131–161) | Nonzero ideal, finite compatible marking, support equality, monomial transforms and every positive integrally closed power match. The source's positive-characteristic affine resolution input becomes GAR_k; the descent and normality routes identify the additional suppliers. |
| 10.2 Regular locus and flat monomorphisms | OAI26lib FFR/Projective.lean, `projective`, `preserving` (40–66), with its standing `Available`, perfectness and positive-characteristic assumptions (37–38) | The smooth open contains all regular points. The preserving statement retains both flatness and monomorphism and gives the stated cartesian square. The design's conditional, arbitrary-perfect-field proof uses the native regular/smooth comparison. |
| 10.4 Models and valuation-ring points | OAI26lib FFR/Field.lean, `compactify`, `projective_field_model`, `field_model` (18–61); FFR/Compactify.lean, `lift_valuation` and its projective helper (37–77) | Essential finite type of the field extension, the flat monomorphism, H-quasi-projectivity, valuation domain and proper lift agree. The source uses universe 0; the displayed geometric route does not depend on that restriction. |
| 10.5 Compactification and Jannsen's hypothesis | OAI26lib FFR/Compactify.lean, `smooth_compactify` (27–35); Jan16 Definition 4.18, arXiv v2 printed pp. 39–40 (extraction 1889–1897) | The source compactification has no SNC-boundary clause; the design correctly adds it using (R)_k. Both RS clauses match Jan16. The finite-component argument includes disconnected and empty smooth affine schemes. |

For H-projectivity I also read Stacks Definitions 01VW and 01W8, and Lemmas 01W9, 01WC, 01WE and 01WF: the quasi-compact immersion convention, strong projectivity, comparison, properness, composition and base change agree. The printed page 102 actually contains 01W9 and 01WC, as the manifest records. Jan16's page 39 footer precedes the two RS clauses on page 40. No source page was inferred solely from extraction markers.

### Adversarial computations

The following 33 rows cover all 25 numbered targets and all eight supplier specifications. I recomputed the sampled and headline cases; the other unchanged rows retain the preceding review's explicit values, checked against the present text. Unless specified otherwise, k may be F₂ or F₃. An example verifies its displayed clauses; it is not evidence that the universal resolution hypothesis has been proved.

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

The pins in `lake-manifest.json` are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. I opened the native definitions and signatures, including their standing hypotheses. The evidence below records the important interfaces; library paths are relative to their own repositories.

| Declaration or object | Pinned file and line | What the signature supplies |
|---|---|---|
| `AlgebraicGeometry.Scheme.IdealSheafData`, `.support`, `.equivOfIsAffine`, `.vanishingIdeal` | `Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean:65,328,487,566` | Compatible affine ideals; support and the affine equivalence. The carrier itself imposes neither finite generation nor integrality on X. |
| `.comap`, `.support_comap`; `Scheme.Hom.image` | `Mathlib/AlgebraicGeometry/IdealSheaf/Functorial.lean:39,73`; `Subscheme.lean:659` | Inverse-image ideals and supports; scheme-theoretic image as the kernel subscheme. |
| `Scheme.functionField`; `Scheme.Hom.smoothLocus` | `Mathlib/AlgebraicGeometry/FunctionField.lean:41`; `Morphisms/Smooth.lean:299` | Generic stalk, with field structure for integral X; open smooth locus with local finite presentation. |
| `Algebra.FormallySmooth.of_perfectField`, `.of_split`, `.comp`, `.of_isLocalization` | `Mathlib/RingTheory/Smooth/Field.lean:54`; `Basic.lean:336,406,481` | Field extension needs essential finite type; the split-surjection criterion yields retract descent by composing the section with the quotient map. Localisation and composition carry their scalar towers. |
| `TauCeti.formallySmooth_of_isRegularLocalRing`; `TauCeti.IsRegularLocalRing.of_formallySmooth` | `TauCeti/RingTheory/RegularLocalRing/Smooth.lean:118`; `TauCeti/RingTheory/Smooth/Regular.lean:121` | Essential finite type and formally smooth residue field in the first direction; regular base and essential finite type in the second. §3.4 supplies them. |
| `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`, `.quotient_span_singleton`, `.span_singleton_isPrime_of_notMem_sq` | `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:117`; `Basic.lean:183,226` | All regular local rings, without a characteristic restriction; nonzero cotangent classes give prime regular quotients. |
| `Scheme.IdealSheafData.stalkIdeal`, `.stalkIdeal_eq_map`, `.stalkIdeal_mul`, `.stalkIdeal_pow`, `.stalkIdeal_comap`, `.le_iff_forall_stalkIdeal_le`, `.stalkIdeal_eq_bot_iff` | `TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.lean:94,99,186,208,400,258,281` | Stalk computation, products, powers, inverse images and detection. The last equivalence uses integral X, as §7.2 does. |
| `.existsUnique_comap_ι_eq` | `TauCeti/AlgebraicGeometry/IdealSheaf/Gluing.lean:259` | Unique gluing with cover and compatibility hypotheses. |
| `.blowup`, `.blowupToBase`, `.isPullback_blowupChart`, `.isProper_blowupToBase_of_isLocallyNoetherian` | `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean:125,129,187,224` | Native blow-up and affine charts; properness for locally Noetherian X. |
| `.isEffectiveCartier_comap_blowupToBase`, `.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` | `TauCeti/AlgebraicGeometry/Blowup/EffectiveCartier.lean:90`; `UniversalProperty.lean:389` | Cartier transform and universal lifting; §2.2 supplies the nonzero principal ideal needed on its local domain. |
| `.isIntegral_blowup`, `.isIso_blowupToBase_restrict_compl_support`, `.isProjectiveOver_blowup` | `TauCeti/AlgebraicGeometry/Blowup/Modification.lean:105`; `Restriction.lean:94`; `Ample.lean:80` | Proper support, unchanged complement, and projectivity over a ring when the blow-up morphism is proper. |
| `Scheme.Hom.isIntegral_image`, `.range_imageι_of_isReduced`, `.isDominant_toImage_of_isReduced` | `TauCeti/AlgebraicGeometry/SchemeTheoreticImage/Basic.lean:95,103,114` | Integral image; underlying closure and density for reduced source. |
| `.ker_eq_comap_of_isPullback_of_flat`, `.imagePullbackIso` | `TauCeti/AlgebraicGeometry/SchemeTheoreticImage/FlatBaseChange.lean:40,63` | Flat base change of a quasi-compact morphism; both assumptions are retained. |
| `Scheme.SNCData`, `.IsTransverse.exists_stalkIdeal_eq_span`; `Scheme.IsSNCSupport` | `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean:74,245`; `Support.lean:62` | Finite component data and local parameter equations; the empty support is allowed. The marked comparison remains additional work. |
| `TauCeti.AlgebraicGeometry.IsProjective`, `.isProper`; `Scheme.IsProjectiveOver` | `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37,56`; `ProjectiveSpectrum/ProjectiveOver/Basic.lean:76` | Finite-type quasi-coherent projective-bundle convention versus projectivity over a ring. No global bound on the number of generators is implicit in the first. |
| `Scheme.isProjectiveOver_proj`, `Scheme.IsProjectiveOver.of_isClosedImmersion`, `.exists_isClosedImmersion_pi`, `.sigma` | `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean:84,89,161`; `Coproduct.lean:41` | Projective embeddings and finite coproducts, including the empty family. |
| `GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`; `Proj.isPullback_baseChange`; `Proj.isClosedImmersion_segre` | `TauCeti/AlgebraicGeometry/RelativeProj/BaseChange/Basic.lean:305`; `ProjectiveSpectrum/BaseChange.lean:156`; `Segre.lean:535` | Relative Proj, coefficient change and Segre inputs for the planned H-projectivity unit. |
| `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`; `Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`, `.smooth_of_isRegularLocalRing_stalk` | `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean:63,98,118` | Smooth-to-regular over a regular locally Noetherian base; the reverse direction over a perfect field for locally finite-type schemes. |
| `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`; `IsClosedImmersion.of_comp`; `ext_of_isDominant_of_isSeparated`; `IsProper.eq_valuativeCriterion` | `Mathlib/AlgebraicGeometry/Morphisms/FlatMono.lean:28`; `Separated.lean:238,289`; `Mathlib/AlgebraicGeometry/ValuativeCriterion.lean:331` | Flat qc surjective monomorphisms, the separated graph argument, uniqueness on dense reduced sources, and proper valuative lifting. |
| `IsLocalization.map_colon`; `Ideal.exists_pow_inf_eq_pow_smul`; `IsIntegrallyClosed.of_localization_maximal` | `TauCeti/RingTheory/Localization/Colon.lean:24`; `Mathlib/RingTheory/Filtration.lean:387`; `Mathlib/RingTheory/LocalProperties/IntegrallyClosed.lean:69` | Ideal colons, Artin–Rees and local normality. The fractional-module extension and stable-colon argument are new specifications. |
| `LocalSubring`, its domination order; `reesAlgebra` | `Mathlib/RingTheory/LocalRing/LocalSubring.lean:38,70,77`; `Mathlib/RingTheory/ReesAlgebra.lean:38` | Local subring bundles a local-ring instance; the order requires local inclusion, not just inclusion. Rees coefficients in degree i lie in I^i, also for the zero ideal. |
| `DirectSum.Decomposition`, `Ideal.toCotangent`, `PerfectField` | `Mathlib/Algebra/DirectSum/Decomposition.lean:55`; `Mathlib/RingTheory/Ideal/Cotangent.lean:44,56`; `Mathlib/FieldTheory/Perfect.lean:288` | Direct-sum inverse with both inverse laws; I/I² and its quotient map; separability of irreducibles. |
| `Submodule.span`, `Subalgebra` | `Mathlib/LinearAlgebra/Span/Defs.lean:48`; `Mathlib/Algebra/Algebra/Subalgebra/Basic.lean:29` | Smallest containing submodule and subalgebra containing the scalar image, respectively. |

In particular the native definitions say `comap I f = (pullback.fst f I.subschemeι).ker`, and `IsSNCSupport X Z` is existence of a strict normal crossings ideal sheaf with support Z. Neither defines the finite collection of marked monomial ideals needed here. Native `SNCData` is a finite family of ideal sheaves, with transversality a separate predicate. Native projectivity uses a finite-type quasi-coherent module, not a fixed global projective space; this is precisely the distinction retained in the design.

Object searches covered ordinary and weighted blow-ups, local-subring centres, monomial ideals and marked SNC, fractional colons, multi-Rees grading, normal charts and large powers, homogeneous spans, polar envelopes and H-projectivity. §2.2 compares a source predicate with the native blow-up rather than rebuilding the blow-up. §7.2 adds a correspondence with markings to native ideal sheaves. IntegralClosureOfIdealsAndReductionsPartII §6.6 concerns stability of the integral-closure filtration, not the colon conclusion of the proposed §6.9. WeightedBlowUps restricts its closure theory to graded Rees subalgebras, which does not duplicate §2.1. No second owner of the graded common-field reduction was found.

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

The other two intended units use pinned library inputs. There is no changed supplier file or added supplier-list entry in this round. The specifications fit their named owners and layers and require no later roadmap. They remain specifications, not delivered interfaces.

The dependency check returned:

```text
candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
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
sections: 24 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED result for this candidate. The 24 unresolved occurrences are one supplier-delivery issue, R01, rather than 24 separate mathematical findings. No section-check line is set aside.

### Ownership against main and open work

I read the board-package index and searched the supplied open heads and main by object using the roadmap tools. Main has no ResolutionInPositiveCharacteristic folder. No listed open head changes this roadmap or drops an id it cites. The one overlap involving §0.32 is the unrelated addition of C01, not an available flat-monomorphism theorem.

The closest scopes read were NormalizedLinksAndModelFunctions #4796 (`TauCetiRoadmap/NormalizedLinksAndModelFunctions/README.md:1324`), MinimalModelProgramDictionary #6482 (`TauCetiRoadmap/MinimalModelProgramDictionary/README.md:2235`), AdicCoefficientsAndComparisonsPartII #7211 (`TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/README.md:1644`), and SchemeAndStackFoundations #4629 and #5447 (Scope and ownership). On main I read LocalUniformization, WeightedBlowUps and NashBlowups, including their scopes at README lines 1292, 1564 and 1455. The results/headings list supplied no further roadmap.

NormalizedLinksAndModelFunctions uses resolution for links and skeleta. MinimalModelProgramDictionary's Cox sheaves are divisor-class constructions, distinct from the polar factors here. AdicCoefficientsAndComparisonsPartII §§0.11–0.12 on main (README lines 298 and 318) concern low-dimensional resolution and alterations; LogicAndDefinabilityInNumberTheoryPartII §1.3b (README line 475) is threefold resolution. SchemeAndStackFoundations §4.19 (README line 8813) allows generically finite alterations. ResolutionOfSingularitiesCharacteristicZero §§6.1–6.2 (README lines 854 and 866) supply characteristic-zero closure and SNC compactification; the present design explicitly distinguishes the conditional arbitrary-perfect-field version. The Part II consumer is labelled planned and is not used as a supplier. LogicAndDefinabilityInNumberTheoryPartII's Conventions, line 26, actually requires both clauses of RS(F₂), matching §10.5.

Overlap check: read NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations, LocalUniformization, WeightedBlowUps and NashBlowups; ordinary blow-ups are owned by pinned Tau Ceti, SNC foundations by SchemeAndStackFoundations and Tau Ceti, valuation blow-ups by LocalUniformization, weighted blow-ups by WeightedBlowUps, Nash modifications by NashBlowups, and divisor-class Cox theory by MinimalModelProgramDictionary. This roadmap owns the conditional graded common-field reduction; the eight general specifications retain the supplier owners listed in R01.

### Headline statements and downstream use

The headline list in the opening summary consists of GAR_k ⇒ (R)_k, (R)_k ⇒ (R₀)_k, the regular-locus/relative-model/field-model/valuation-lift consequences of (R₀)_k, and SNC compactification and Jannsen's RS from (R)_k. Conventions additionally promises the Rees-chart comparison. All are stated with their clauses in §§2.2, 8.2, 9.2 and 10.2–10.5.

Downstream use: GAR_k ⇒ (R)_k, 8 clauses: perfect field and arbitrary common universe → Conventions and §3.4; integral separated finite-type X → §2.3; nonzero a and finite supported marks → §2.3; same-support resolving centre → §§6.6, 7.2, 8.1–8.2; one native blow-up → §2.2; properness, integrality, density and unchanged complement → §2.2 and native blow-up declarations above; smooth total space and marked SNC boundary → §8.2 and intended SchemeAndStackFoundations §4.26; all positive powers integrally closed → §§2.1, 6.6, 8.1–8.2 and IntegralClosureOfIdealsAndReductionsPartII §5.2. The undelivered providers are exactly R01.

Downstream use: projective resolution preserving the prescribed regular part, 6 clauses: perfect field and (R)_k → §§2.3, 9.2; integral projective X and nonempty smooth open U → §9.2; integral smooth Y and dominant morphism → §9.2; isomorphism over U → §9.2 and native blow-up restriction; H-projectivity over X → native `isProjectiveOver_blowup` and intended StableReduction §2.9; cartesian preservation through a flat monomorphism → §10.2 and intended SchemeAndStackFoundations §0.32. The two intended interfaces remain blocked by R01.

Downstream use: models, lifts, compactification and Jannsen's RS, 8 clauses: projective base and flat qc monomorphism → §10.3; integral projective closure compatible with that base change → §10.3 and native `isIntegral_image`, `imagePullbackIso`; smooth H-projective relative model → §§10.2–10.3 and intended StableReduction §2.9; field model → §10.4(a); valuation-ring lift → §10.4(b) and `IsProper.eq_valuativeCriterion`; smooth projective compactification unchanged on X → §10.5(a); SNC boundary and RS1 → §10.5, (R)_k and intended SchemeAndStackFoundations §4.26; RS2 for arbitrary smooth affine finite-type U → §10.5(b), its finite integral-component argument and native `IsProjectiveOver.sigma`. The undelivered providers are R01.

This is a design, with no `Suggested.lean` deliverable. Consequently there are zero sorried theorems to probe for padding, no section-variable signatures to expand, and no imports or module docstring to elaborate. Absence of the later acceptance file is not a separate finding. The proposed carriers are native schemes, ideal sheaves, blow-ups, subalgebras, submodules and formal smoothness; the plan promises actual predicates, not arbitrary Prop stand-ins or sorry-defined data. The cited native interfaces were inspected at the pins as recorded above; target names in the JSON are proposals. No metadata file is present at this design stage, so there is no core-key correction.

### Source independence and scope

I compared the 15 sampled passages, five further passages (§§2.1, 3.4, 5.1, 6.1 and 9.2), and the H-projectivity specification with the cited definitions, signatures and relevant proof text. Shared expressions are formulas, standard mathematical terminology and declaration names; no copied prose passage, table, example list or exercise sequence was found. There is no Lean file adapted from the public formalisation in this design deliverable.

OAI26lib occurs in all 25 numbered-target locator blocks and all eight supplier-specification blocks, with Jan16 and Stacks additional. The formal repository has a module/import organisation, not a conventional book contents page. I compared that organisation with the design: §§6.1–6.6 form the forced chain from marking to polar factors, envelope, descended centre, lift and resolving marking; §§7.1–7.3 form the separate chain from realisation to ideal correspondence to stalk comparison. §8.1 needs both chains, §8.2 assembles the log-resolution clauses, and §9.2 precedes the consequences of (R₀)_k. The shared order is justified by those dependencies. No layer is named for a source chapter or claims to follow the source's exposition.

Source independence: 21 passages compared with 3 sources; no copied expression or reused source material found. Largest share: OAI26lib, all 33 target/supplier locator blocks, with Jan16 and Stacks additional. Its module organisation and imports were compared: the order is justified by the stated dependencies.

Research link: The conditional resolution and SNC compactification supply Jannsen's two resolution hypotheses in his Hasse-principle work (arXiv 2009, published 2016), Definition 4.18; Theorem 4.19 uses them in the Kato-homology argument. This connection is supported by the source text and README §10.5.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No Lean build, expanded-signature probe or one-tactic probe was run. There is no `Suggested.lean` deliverable in this design; no sorried theorem or import was available to test. The OAI development was read as text, not rebuilt.
- The eight proposed sections are not available as delivered supplier interfaces. Their mathematical specifications and routes were read and tested; this is R01, not an inaccessible-source exception.
- The submitting author's identity was not supplied, so comparison with the authors or owners of the cited works could not be completed.
- No required source text remained inaccessible. The formal source's module organisation was available for the arrangement comparison.
- The citation resolver did not inspect pinned Lean packages in its own run. I used the actual pinned source files for the library evidence above, rather than interpreting its empty missing-name list as a successful pin check.

Automatic checks set aside as false positives: the overlap assertion “SchemeAndStackFoundations §0.32 … #4629 … that pull request must merge first” matches an unrelated G-ring addition to the flat-monomorphism unit. The collision is C01; no supplier dependency on that revision is justified. No section-check error was set aside.

## Source issues

- none

## For the human reviewers

- The repair reports that its design lane cannot deliver addition files, while the review contract requires delivery. The eight statements are already specified in `packages/ResolutionInPositiveCharacteristic/design/plan.json`; decide the staging permission or exception before another identical repair round.
- The submitting author's identity is unavailable. Sources are by OpenAI, Uwe Jannsen and the Stacks Project Authors; personal-authorship comparison remains unverified. The explicit maintainer decision covers the OpenAI collection's unrefereed status.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2e6508b5c31258343c6734cb4ebacf852d525f0f", "job": "REV-DESIGN-ResolutionInPositiveCharacteristic~7", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
