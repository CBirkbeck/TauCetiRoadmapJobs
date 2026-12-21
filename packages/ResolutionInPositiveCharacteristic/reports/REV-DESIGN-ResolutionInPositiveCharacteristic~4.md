<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40803#issuecomment-7907693346 -->
Review (codex) of ff14a12

Verdict: needs_changes

**Source independence:** 29 passages compared with 3 sources; no copied expression or reused source table found. OAI26lib has the largest share, appearing in all 33 target/addition locator blocks; Jan16 and Stacks additionally support the relevant blocks. The formal repository's module organisation was available and compared: the order is justified by the explicit dependencies above.

**Research link:** The conditional resolution and SNC compactification supply the two resolution hypotheses in Jannsen's Hasse-principle work (arXiv 2009; published 2016), Definition 4.18. Theorem 4.19 uses these hypotheses in the Kato-homology argument. This connection is supported by the source itself and by README §10.5.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Eight required supplier sections remain undelivered.

   Implementers cannot follow the prerequisites of the reduction and its consequences to the sections cited. In `packages/ResolutionInPositiveCharacteristic/design/README.md`, Conventions, line 21, says “Eight general statements this roadmap needs are new sections at the ends of layers of its suppliers”; lines 22–28 name them, and Exact supplier contracts, lines 878–900, states their intended contents. However, the suppliers on main end at the preceding sections shown below. The package has neither `additions.json` nor the corresponding `additions/` units, while `design/plan.json` retains eight `gaps` records and `gap:` prerequisites. Thus the statements have mathematical specifications but no delivered supplier sections.

   Re-raised: F01

   The previous repair disputes this finding because its design lane permits only design files and expects the package stage to write additions. That explains why nothing changed, but does not satisfy this review's explicit rule that a gap is blocking and that supplier additions form part of the reviewed work. A promised later copy of a specification is not a presently resolvable supplier citation. The smallest repair is to deliver the eight already specified units and their addition records, retire their gap prerequisites, and retain the citations to those units. No mathematical rewrite is requested. If the design lane cannot deliver these files, the maintainer must resolve that staging conflict rather than treating this as a conditional acceptance.

   | Intended addition | Last section actually present on main | Affected mathematical input |
   |---|---|---|
   | SchemeAndStackFoundations §4.26 | `TauCetiRoadmap/SchemeAndStackFoundations/README.md:9084`, §4.25 | Monomial ideals, marked SNC, and the stalk criterion |
   | SchemeAndStackFoundations §0.32 | Same README, line 2629, §0.31 | Local rings of flat monomorphisms |
   | LocalUniformization §0.5 | `TauCetiRoadmap/LocalUniformization/README.md:231`, §0.4 | Centres of arbitrary local subrings |
   | LocalUniformization §2.6 | Same README, line 508, §2.5 | Blow-up points of fractional submodules |
   | IntegralClosureOfIdealsAndReductionsPartII §6.8 | `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md:452`, §6.7 | Multi-Rees grading and polynomial form |
   | IntegralClosureOfIdealsAndReductionsPartII §6.9 | Same endpoint; §6.8 must precede it | Stable colons and normal-chart criterion |
   | IntegralClosureOfIdealsAndReductionsPartII §10.4 | Same README, line 1081, §10.3 | Fractional colons and factorial principality |
   | StableReduction §2.9 | `TauCetiRoadmap/StableReduction/README.md:551`, §2.8 | H-projectivity and its graph argument |

   A direct check after delivery is that these eight sections exist with the stated contents and that all 24 unresolved prerequisite occurrences listed below disappear. The calculations below test the contents themselves, including the exclusion of nonprincipal ideals from the parameter-monomial condition, the doubled origin, a valuation overring that is not a blow-up point, and the distinction between projectivity and H-projectivity.

**Summary.** The conditional reduction and its stated consequences withstand the sampled source checks and the mathematical tests below. One blocking finding remains: eight supplier sections are specified but have not been delivered, so their citations do not resolve. There is one small correction concerning a collision of supplier section numbers, and no format notes. The disagreement about which stage may deliver the additions needs a maintainer decision; this verdict does not claim that the mathematical statements need rewriting.

## C01 — The second addition of SchemeAndStackFoundations §0.32 must be renumbered when it merges.

The flat-monomorphism section proposed in `packages/ResolutionInPositiveCharacteristic/design/README.md:886` uses the next free number on main. Open pull request #4629 instead defines “0.32 G-rings under strict henselization” at `TauCetiRoadmap/SchemeAndStackFoundations/README.md:2661`. That section does not supply the flat-monomorphism statement. The second to merge must renumber its addition and all its citations to the next free number; do not make #4629 a dependency merely because the numbers coincide. Its head also has §0.33, so the replacement number should be determined at merge time.

## Verified sound

### Previous remarks and extent of this review

The previous repair changed none of the three reviewed inputs. There are consequently no repaired or newly added mathematical passages to isolate for a special adversarial pass. I reread all 25 target sections and all eight intended supplier units, checked all 15 seeded targets against their source declarations, and used the previous round's explicit computed rows only for untouched material outside that sample. The current report records fresh computations for the sample, headline conclusions, and the eight supplier units. No maintainer notes were supplied.

| Previous remark | Current passage or evidence | Status |
|---|---|---|
| F01, supplier delivery | Conventions still says “Eight general statements this roadmap needs are new sections”; Exact supplier contracts still introduces “Sections this roadmap adds”. The eight specifications remain in the plan, without addition files. | Not repaired; re-raised as R01, with the staging reason addressed above. |
| C01, §0.32 collision | The current proposed section is still “Flat monomorphisms and local rings”; the open revision's §0.32 is still “G-rings under strict henselization”. | Applied differently: retaining the main-compatible number is correct now; renumbering remains a merge-time small correction. |

The scope remains conditional throughout: GAR_k is an input, not a proof of unrestricted positive-characteristic resolution. The implications are stated over every perfect field, with arbitrary dimension and a common arbitrary universe. Characteristic zero is not substituted for positive characteristic, and no exclusion of small primes appears. The characteristic-free routes are written out where the formal source has prime-characteristic or universe-zero restrictions. There is no computational algorithm in the design.

### Source verification

All three cited works have entries in `packages/ResolutionInPositiveCharacteristic/sources.toml`; no entry was changed and no additional work needed fetching. OAI26lib was read at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. Its locators are module paths and declaration names, not printed pages or extraction offsets. The abbreviations RES, FFR, BL, LA, CF, IC and GEO below are those defined in the README. No author-flagged unverified locator was found.

| Seeded target | Text opened at its locator | Comparison with the design |
|---|---|---|
| 2.1 Integrally closed ideal sheaves | OAI26lib RES/Statement.lean, `IntegrallyClosed`; IC, `IsIntegrallyClosedIdeal`; RES/Supported.lean, `integrallyClosed_of_stalk` | Affine sections and their localisations are the source predicate. The design's unrestricted scheme version uses the independently supplied localisation criterion, not the source's domain-only ambient context. Powers are checked stalkwise. |
| 2.2 Blow-ups in Rees-chart form | OAI26lib AG/Blowup.lean, `IsBlowup`, `LocalLiftCriterion`; BL/ReesModel.lean, `hasUniversalProperty_iff_isBlowup` | Rees charts and the universal-property comparison agree. The lifting assertion retains the nonzero pulled-back centre condition; mere principality of the zero ideal would be insufficient. |
| 3.1 Spans and principal spans | A = k[x], M = span_k{x,x²+1}; N = 0 | AM = A because (x²+1)−x·x = 1, but M contains no nonzero constant. The product (x,y)·0 is 0 and principal, while (x,y) is not principal. | Retain the distinction between the original subspace and its algebra-span, and the nonzero factor hypothesis. |
| 3.2 Domination | k[x]_(x) ⊂ k(x); identity inclusion | The field's maximal ideal contracts to 0, not (x), so inclusion alone is not domination. The identity contracts (x) to (x). | Retain the locality requirement. |
| 3.4 Resolving and regularity | Cusp and its maximal ideal; principal ideal (t²) on the cusp | Blowing up (t²,t³) gives regular charts of dimension and embedding dimension 1. Blowing up the invertible ideal (t²) leaves the cusp unchanged, with dimension 1 and embedding dimension 2 at its singular point. | Retain the resolving-point condition; being principal alone is insufficient. |
| 5.1 Homogeneous spans | Empty grading; ideal (x+y²) in the usual grading of k[x,y] | The empty grading has only degree 0. Modulo (x+y²), the homogeneous component x maps to −y² ≠ 0, also in characteristics 2 and 3. | Retain homogeneity; arbitrary ideals do not contain their homogeneous components. |
| 5.2 GAR_k | OAI26lib RES/Graded/AffineResolution.lean, `affine_resolution` | Finite grading index, finite type, homogeneous data, and smoothness off the marking agree. The source theorem assumes perfect prime characteristic. The design defines GAR_k for arbitrary fields and proves implications from it; it does not cite this theorem as an unconditional theorem over all fields. |
| 6.1 Birational atlases and markings | OAI26lib RES/Atlas/Basic.lean, `IsBirational`, `Compatible`, `IsMarking`, and marking operations | Common-field embeddings and localisation on overlaps are retained. The markings agree after extension, not by equality of their original subspaces. |
| 6.2 Total-coordinate systems | OAI26lib RES/Atlas/CoxSystem.lean, `CoxSystem`; RES/Atlas/PolarIdeals.lean, `exists_coxSystem` and its polar-ideal construction | The polar and double-polar factors, overlap inverses, and regular-local principality agree. The general fractional-colon input is explicitly assigned to the intended supplier unit. |
| 6.5 Lifts and descent | OAI26lib RES/Atlas/CenterDescent.lean, `CenterComparison`, `exists_patch`, `CoxCenter.resolves` | The lift, domination, intersection with the original field, and retraction are the relevant source steps. Evaluation sends the scaled auxiliary variables to 1; evaluation at 0 would break the required localisation. |
| 6.6 Resolving markings with integrally closed powers | OAI26lib RES/Atlas/ResolvingCenter.lean; RES/Atlas/NormalCenter.lean, `integrallyClosed_large_pow`, `exists_normal_center` | A common sufficiently large positive exponent is used across the finite atlas. Every positive power of the resulting marking is integrally closed; exponent 0 is not used to preserve support. |
| 7.1 Realisations | OAI26lib RES/Atlas/FunctionField.lean, `Realization`, `Center.unique`, `exists_center`, `exists_of_separated` | The scheme is integral and separated. Existence on affine charts and uniqueness of centres supply precisely the claimed realisation. |
| 7.2 Ideal sheaves as markings | OAI26lib RES/Atlas/IdealSheaves.lean, `exists_marking`, `exists_idealSheaf`; AG/IdealSheaf/Gluing.lean, `exists_of_stalks_agree` | Source existence plus the native unique gluing theorem supports the stated correspondence. Nonzero ideals and stalkwise comparisons are retained. |
| 7.3 Stalks of a blow-up as blow-up points | OAI26lib RES/Atlas/BlowupStalk.lean, `exists_stalkEquiv_of_blowup`; BL/Existence.lean, `exists_blowup` | The source gives the forward stalk comparison. The design supplies the converse through charts and lifting, and uniqueness through separated centres; it does not attribute that entire argument to the forward theorem. |
| 8.1 Principalisation, given GAR_k | OAI26lib RES/Principalization.lean, `exists_principalizing_blowup` | The nonzero marking, smoothness off it, and resulting resolving centre match. The design's arbitrary-perfect-field implication factors through its own preceding characteristic-free reductions. |
| 9.2 (R₀)_k and (R)_k ⇒ (R₀)_k | OAI26lib FFR/Spec.lean, `Available`; FFR/Instance.lean; FFR/Blowup.lean, `projective_of_blowup` | `Available` bundles perfect positive-characteristic fields in universe 0, as the design says. The design's own implication uses native projectivity of the blow-up over k and the H-projective graph argument. |
| 10.2 Regular locus and flat monomorphisms | OAI26lib FFR/Projective.lean, `projective`, `preserving` | Projective integral target, perfect base field and flat monomorphism are present. Regularity transfers through the isomorphism of local rings; the cartesian conclusion is stronger than merely producing a factorisation and is justified over the unchanged open. |
| 10.3 Relative forms | OAI26lib FFR/Relative.lean, `projective_closure`, `relative_modification`, `relative_model`, `smooth_model` | The flat, quasi-compact monomorphism and H-projective input remain explicit. The conclusion is smoothness over k, not smoothness over the possibly singular base B. |
| 10.5 Compactification and Jannsen's hypothesis | OAI26lib FFR/Compactify.lean, `smooth_compactify`; Jan16, Definition 4.18, arXiv v2 printed pp. 39–40 | The source compactification has no SNC-boundary conclusion; the design explicitly acknowledges this and obtains that clause from (R)_k. Both Jannsen clauses are represented, including nonintegral smooth affine U via its finitely many components. |

The eight intended supplier units were also checked against their stated source declarations and their written derivations. In particular Stacks Definitions 01VW and 01W8 (printed pp. 93 and 101 of the cached Morphisms chapter) distinguish H-quasi-projectivity and H-projectivity from the broader projective-bundle convention. Lemmas 01W9, 01WC, 01WE and 01WF (printed pp. 102–103) support comparison, properness, composition and base change. The graph argument and comparison over an affine base use the pinned declarations below. Jan16's page numbers were read from the printed text, not the extraction page markers.

### Adversarial computations

Here k may be taken to be F₂ or F₃ unless another field is specified. Equality tests include both inclusion directions through the displayed generators or localisations. These computations are tests of the statements and conventions, not substitutes for the proof routes. “Retain” means no mathematical change is requested; “deliver” refers only to R01.

| Statement | Instances tried | Values computed on the two sides | Result and change |
|---|---|---|---|
| 1.1 Retraction descent | R′ = k[x]_(x), R = k[x,y]_(x,y), retraction y ↦ 0; cusp without retraction | (x²)R contracts to (x²); for k[t²,t³]_(t²,t³) ⊂ k[t]_(t), m′R = (t²), whereas m′/m′² has dimension 2 and is not principal | Retain; retraction excludes the counterexample. |
| 2.1 Stalk criterion and powers | Plane origin; dual numbers | xy ∉ (x²,y²) but (xy)² ∈ (x²,y²)², before and after localisation at (x,y). In k[ε]/ε², integral closure of 0 is (ε), both globally and at its sole stalk. Unit ideal and its stalk are both the whole ring. | Retain, including the nonreduced case. |
| 2.2 Rees charts and lifting | I = 0, I = A, and I = (x,y) in k[x,y] | Proj Rees(0) = ∅; Proj Rees(A) = Spec A. At the plane origin (x,y) needs 2 generators; on y = xv its pullback is (x), with x ≠ 0. | Retain the nonzero condition; the zero ideal's principality does not produce a lift to ∅. |
| 2.3 Perfectness and the headline predicate | k = F₃(t), y² = x³ − t; cusp over F₂ or F₃ | At (y), dimension and embedding dimension are 1. After adjoining α with α³ = t, the local equation is y² = (x−α)³, giving dimension 1 and embedding dimension 2. Cusp blow-up charts are k[t] and k[t,t⁻¹], regular in both small characteristics. | Retain perfectness in the regular-to-smooth implication. |
| 5.2 GAR_k | J = ∅, A = K = k, a = A; plane marking (x,y) | Empty grading has only degree 0; I = A has empty support and the field is formally smooth. The plane's x-chart has dimension 2 and transforms (x,y) to (x). | Retain; the universal statement is not restricted to the empty-grading example. |
| 6.1 Atlas compatibility | P¹ charts k[x], k[x⁻¹]; marks (x), (1) | Their common localisation is k[x,x⁻¹]; both marks extend to its unit ideal. Replacing the second by (x⁻¹−1) gives a proper ideal at x = 1, while the first remains a unit. | Retain; the wrong marking fails compatibility. |
| 6.2 Polar system | A₀ = k[x], A₁ = k[x⁻¹] | The relevant polar pair over A₀ is xA₀ and x⁻¹A₀, with product A₀. On the common Laurent chart both become units; the diagonal factor is 1. | Retain the direction of the polar factors. |
| 6.3 Envelope | One-chart model; two charts of P¹ | In B = k[x,xt*,t₀,t₀′], b = (xt₀′); inverting t₀′ gives b = (x). For the two-chart example the degree-zero intersection is k[x] ∩ k[x⁻¹] = k, not either whole chart. Clearing into (x²) requires exponent n ≥ 2. | Retain; both intersection and positive clearing matter. |
| 6.4 Homogeneous centre | D = (x), H = (xt*), clearing exponent 1 | The descended ideal is (x²); on the patch H is a unit and D²H = (x²). For H = B and exponent 0 the descended ideal is (x). | Retain the exponent shift. |
| 6.5 Lift and descent | R = k[x]_(x); S = R[z,u,v]_(x,z−1,u−1,v−1), z = xt* | z,u,v have residue 1 and are units; S ∩ k(x) = R. Evaluation z,u,v ↦ 1 retracts to R. Evaluation v ↦ 0 cannot extend through S because v is inverted. | Retain the specified retraction. |
| 6.6 Closed positive powers | Finite thresholds 2 and 5; unit threshold 0 | Choose d = 5, so dn ≥ 5 for every n ≥ 1. If all thresholds are 0, choose d = 1: (x)¹ has support V(x), whereas (x)⁰ = A has empty support. | Retain positivity and the common exponent. |
| 7.1 Realisations | P¹ and the affine line with doubled origin | k[x]_(x) has exactly 1 centre on P¹ and exactly 2 on the doubled line. The second origin's local ring contains the first chart's sections but the point is not in that chart. | Retain separatedness. |
| 7.2 Sheaves and markings | P¹, marks (x), (x⁻¹), and their squares | Both extend to the unit ideal on the overlap; supports glue to {0,∞}. Squares give (x²), (x⁻²), with the same support. At x = 1 the incompatible pair in the 6.1 row gives unit versus maximal ideal. | Retain gluing compatibility and the support convention. |
| 7.3 Stalks and blow-up points | Blow-up of (x,y), chart y = xv | At v = c, the local ring is k[x,v]_(x,v−c) and (x,y) becomes (x). Distinct c give distinct contracted primes and hence distinct points. Off the origin the ideal is a unit and the stalk is unchanged. | Retain both directions and uniqueness. |
| 8.1 Principalisation | Cusp A = k[t²,t³], a = (t²,t³); smooth unit case | The blow-up is Spec k[t]; a becomes (t²). For n ≥ 1, aⁿ contains exactly the monomials t^m with m ≥ 2n, and equals its integral closure in A. For a = O_X, I = O_X gives the identity. | Retain. |
| 8.2 GAR_k ⇒ (R)_k | a = (x,y), b = (x,y²); negative control b = (x) | ab = (x²,xy,y³) has support {0} = V(a). In the negative control ab = (x²,xy) has support V(x), strictly larger than {0}. | Retain the containment assumption on every extra mark. |
| 9.2 (R)_k ⇒ (R₀)_k | Smooth projective X, U = X; projective cusp y²z = x³ | I(X∖U) = O_X and the blow-up is X. For the cusp the blow-up at its singular point is P¹, and it is an isomorphism off that point. | Retain the prescribed-open clause and strong projectivity. |
| 10.2 Regular locus and flat monomorphisms | Smooth P¹; localisations; square map on A¹ | For smooth P¹, U = P¹ and f = id. A localisation gives identical local rings at corresponding points. k[x²] ⊂ k[x] is free of rank 2 but misses x, so its flat map alone does not give a local-ring isomorphism or a monomorphism. | Retain both flatness and monomorphism, also in characteristic 2. |
| 10.3 Relative image construction | Open A¹∖{0} → A¹; base change to 0; identity base change | The scheme-theoretic image is A¹. Its nonflat pullback is Spec k; the pulled-back source is ∅ and has empty image. For identity base change, Z = X and its pullback is X. | Retain flatness and quasi-compactness in the native image theorem. |
| 10.4 Models and valuation lifts | K = k, K = k(t); cusp over k[[t]] | Models are Spec k = P⁰ and P¹ respectively. The cusp point (t²,t³) lifts to the parameter t on A¹; composing again gives (t²,t³). | Retain. |
| 10.5 SNC compactification and RS | A¹, G_m, smooth projective X, and empty smooth affine U | Boundaries are {∞}, {0,∞}, and ∅ respectively. Each nonempty component has codimension 1; intersections of the distinct boundary points are empty. For U = ∅ the finite component family and its compactification are empty. | Retain; the integral compactification clause itself does not admit empty X. |
| Intended SSF §4.26 | Plane boundary xy = 0; three lines through the origin; mark (x,y) | x,y are 2 independent cotangent classes. The 3 distinct lines have 3 components through a point of dimension 2 and cannot be a parameter boundary, also over F₂. The ideal (x,y) has 2 generators and is not a principal parameter monomial. Empty parameter product is 1, not 0. | Content sound; deliver the unit. |
| Intended SSF §0.32 | Open immersion; square map | O_Y,f(x) → O_X,x for an open immersion is the identity on the corresponding localisation. The flat square map has rank 2 and is not surjective on these local rings. | Content sound; deliver the unit. |
| Intended LU §0.5 | Separated P¹ versus doubled origin | The same local subring k[x]_(x) has 1 versus 2 centres, respectively. | Content sound; deliver the separated-centre theorem. |
| Intended LU §2.6 | Plane ideal (x,y), its square, and an order valuation overring | The x-chart is k[x,y/x]; the x²-chart of (x,y)² is k[x,y/x,(y/x)²], the same ring. The order valuation ring dominates a chart local ring of dimension 2 but has dimension 1, although both make the ideal principal. | Content sound; deliver minimality, not only principality. |
| Intended ICII §6.8 | One principal module and a local extension | With M = A = k[x], R = k[x]_(x), g = (1+x)⁻¹, one has RM = Rg = R and R[t] = R[gt], although g ∉ M. Degree d is Rg^d t^d; degree 0 is R. | Content sound; generators may be in RM, as stated. |
| Intended ICII §6.9 | (ε) in k[ε]/ε²; I = (x²,y²) | For positive high powers I_ε^d = 0, but (0:ε) = (ε) ≠ 0, showing why a nonzerodivisor is needed for colon stability. For every d ≥ 1, x^(2d−1)y ∉ I^d but its square lies in I^(2d), so these powers are not integrally closed. | Content sound; retain the nonzerodivisor and normal-chart hypotheses, and deliver. |
| Intended ICII §10.4 | A = k[x,y], M = A + A(x/y) | (A:M) = yA and (A:(A:M)) = y⁻¹A, whose product is A. Clearing a common denominator b and taking the gcd g of finite numerators gives (A:M) = (b/g)A. | Content sound; factoriality and finite generation do work; deliver. |
| Intended StableReduction §2.9 | Disjoint base points with fibres Pⁿ; finite Segre factors; empty index | The fibre dimensions n are unbounded, so no fixed Pᴺ contains every fibre, although the morphism is projective by locally finite-type projective-bundle data. P¹×P¹ embeds in P³: 1·1+1+1 = 3. Empty coordinates give ∅, which embeds in P⁰. | Content sound; retain the H-projective distinction and deliver. |

### Pinned declarations and duplication by object

The libraries read were Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. I opened the cited declarations, their binders and relevant section hypotheses. The following table records the principal interfaces supporting the sample and headline routes; paths are relative to the relevant library repository. The native carriers are not stronger than the design assumes: `Scheme` does not imply integrality or separatedness; `IdealSheafData` supplies quasi-coherent ideal data, not integral closedness; `IsSNCSupport` alone is not the design's entire marked condition with ambient regularity.

| Object or fact opened | Pinned file and line | What it supplies, and its limit |
|---|---|---|
| `AlgebraicGeometry.Scheme` | Mathlib/AlgebraicGeometry/Scheme.lean:39 | Locally affine locally ringed spaces; extra geometric hypotheses remain explicit. |
| `Scheme.IdealSheafData`, `support`, `equivOfIsAffine`, `vanishingIdeal` | Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean:65, 328, 487, 566 | Native ideal-sheaf carrier, support and affine description. |
| `IdealSheafData.comap`, `support_comap` | Mathlib/AlgebraicGeometry/IdealSheaf/Functorial.lean:39, 73 | Pullback means generated inverse-image ideal. |
| `Scheme.functionField` | Mathlib/AlgebraicGeometry/FunctionField.lean:41 | Generic stalk; integrality supplies its field structure. |
| `LocalSubring`, `LocalSubring.le_def` | Mathlib/RingTheory/LocalRing/LocalSubring.lean:38, 77 | Inclusion with locality, not arbitrary subring inclusion. |
| `Algebra.FormallySmooth`, `of_split`, `comp`, `of_isLocalization` | Mathlib/RingTheory/Smooth/Basic.lean:69, 336, 406, 481 | Native smoothness and descent/composition/localisation, with the formally smooth source in the split case. |
| `Algebra.FormallySmooth.of_perfectField` | Mathlib/RingTheory/Smooth/Field.lean:54 | Essentially finite-type field extensions of a perfect field. |
| `Scheme.Hom.smoothLocus` | Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:299 | Open locus under local finite presentation. |
| `Flat.isIso_of_surjective_of_mono` | Mathlib/AlgebraicGeometry/Morphisms/FlatMono.lean:28 | Flat, quasi-compact, surjective monomorphism; not yet the general local-ring assertion. |
| `IsClosedImmersion.of_comp`, `ext_of_isDominant_of_isSeparated` | Mathlib/AlgebraicGeometry/Morphisms/Separated.lean:238, 289 | Graph argument and uniqueness on a dense generic source, with separatedness and reducedness as required. |
| `IsProper.eq_valuativeCriterion` | Mathlib/AlgebraicGeometry/ValuativeCriterion.lean:331 | Proper valuation-ring lifting. |
| `Ideal.exists_pow_inf_eq_pow_smul` | Mathlib/RingTheory/Filtration.lean:387 | Artin–Rees input under Noetherian and finite-module hypotheses. |
| `IsIntegrallyClosed.of_localization_maximal` | Mathlib/RingTheory/LocalProperties/IntegrallyClosed.lean:69 | Local criterion for an integrally closed domain. |
| `Ideal.toCotangent`; `IsRegularLocalRing` | Mathlib/RingTheory/Ideal/Cotangent.lean:56; Mathlib/RingTheory/RegularLocalRing/Defs.lean:52 | Cotangent classes and the Noetherian regular-local predicate. |
| `ReesAlgebra` | Mathlib/RingTheory/ReesAlgebra.lean:38 | Ordinary ideal Rees algebra, not the fractional multi-module theorem. |
| `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` | TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:117 | Factoriality of regular local rings. |
| `TauCeti.formallySmooth_of_isRegularLocalRing`; `TauCeti.IsRegularLocalRing.of_formallySmooth` | TauCeti/RingTheory/RegularLocalRing/Smooth.lean:118; TauCeti/RingTheory/Smooth/Regular.lean:121 | Regular/smooth comparison with the stated finite-type and residue-field conditions. |
| `quotient_span_singleton`, `span_singleton_isPrime_of_notMem_sq` | TauCeti/RingTheory/RegularLocalRing/Basic.lean:183, 226 | Regular parameter quotients and primality. |
| `isRegularLocalRing_stalk_of_smooth`, `mem_smoothLocus_of_isRegularLocalRing_stalk`, `smooth_of_isRegularLocalRing_stalk` | TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean:63, 98, 118 | Scheme-level regular/smooth comparisons, retaining the field and finiteness hypotheses. |
| `IdealSheafData.stalkIdeal`, `_eq_map`, `_mul`, `_pow`, `le_iff_forall_stalkIdeal_le`, `stalkIdeal_eq_bot_iff`, `stalkIdeal_comap` | TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.lean:94, 99, 186, 208, 258, 281, 400 | Stalk comparisons; the zero-detection use is on integral schemes. |
| `IdealSheafData.existsUnique_comap_ι_eq` | TauCeti/AlgebraicGeometry/IdealSheaf/Gluing.lean:259 | Unique compatible gluing along an open cover. |
| `IdealSheafData.blowup`, `blowupToBase`, `isPullback_blowupChart`, `isProper_blowupToBase_of_isLocallyNoetherian` | TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean:125, 129, 187, 224 | Native blow-up, charts and properness; local Noetherianity is retained. |
| `isEffectiveCartier_comap_blowupToBase`; `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` | TauCeti/AlgebraicGeometry/Blowup/EffectiveCartier.lean:90; UniversalProperty.lean:389 in the same directory | Cartier transform and universal property. |
| `isIntegral_blowup`; `isIso_blowupToBase_restrict_compl_support`; `isProjectiveOver_blowup` | TauCeti/AlgebraicGeometry/Blowup/Modification.lean:105; Restriction.lean:94; Ample.lean:80 | Integral blow-up when support is not top, unchanged complement, and projectivity over the ring base. |
| `Scheme.Hom.isIntegral_image`, `range_imageι_of_isReduced`, `isDominant_toImage_of_isReduced` | TauCeti/AlgebraicGeometry/SchemeTheoreticImage/Basic.lean:95, 103, 114 | Image geometry for integral/reduced sources. |
| `Scheme.Hom.ker_eq_comap_of_isPullback_of_flat`, `imagePullbackIso` | TauCeti/AlgebraicGeometry/SchemeTheoreticImage/FlatBaseChange.lean:40, 63 | Flat base change of a quasi-compact morphism's image. |
| `SNCData`, `IsTransverse.exists_stalkIdeal_eq_span`; `Scheme.IsSNCSupport` | TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean:74, 245; Support.lean:62 | Native strict normal crossings and local equations; the marked ideal comparison remains additional work. |
| `TauCeti.AlgebraicGeometry.IsProjective`, `.isProper` | TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37, 56 | Projective-bundle definition, potentially weaker than H-projectivity over general bases. |
| `Scheme.IsProjectiveOver`, `isProjectiveOver_proj`, `IsProjectiveOver.of_isClosedImmersion`, `.exists_isClosedImmersion_pi` | TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean:76, 84, 89, 161 | Projectivity over a ring and finite-coordinate embeddings. |
| `Scheme.IsProjectiveOver.sigma` | TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Coproduct.lean:41 | Finite coproducts, sufficient for RS2. |
| `GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`; `Proj.isPullback_baseChange`; `Proj.isClosedImmersion_segre` | TauCeti/AlgebraicGeometry/RelativeProj/BaseChange/Basic.lean:305; ProjectiveSpectrum/BaseChange.lean:156; ProjectiveSpectrum/Segre.lean:535 | Relative Proj comparison, polynomial projective-space base change and Segre embedding. |
| `IsLocalization.map_colon` | TauCeti/RingTheory/Localization/Colon.lean:24 | Localisation of colons by a finitely generated ideal; finite fractional modules require the denominator reduction supplied by the proposed unit. |

The README cites these existing objects instead of rebuilding them. In particular §2.2 is a comparison with the source's Rees-chart predicate, not a second construction of native blow-ups; §7.2 is the additional atlas correspondence, not a second ideal-sheaf carrier. The total-coordinate systems here are polar data for common-field affine charts, not divisor-class Cox rings of Mori dream spaces.

### Supplier citations and order

I resolved the citations anew against main and the available open heads. In the table, “specification only” means that the proposed statement was read in this design but is absent from the supplier; it does not count as a supplied theorem. Every external prerequisite of a target is represented, with a separate row for each supplier section. The last rows also cover the prerequisites of the intended units in the plan.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §4.26 | specification only | specified, not delivered | Parameter monomials; R01 |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, README:68 | yes | Integral closure of ideals in commutative rings |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, README:171 | yes | Localisation and local criterion, including non-domains |
| 2.3 | SchemeAndStackFoundations §4.26 | specification only | specified, not delivered | Marked SNC; R01 |
| 3.4 | SchemeAndStackFoundations §4.26 | specification only | specified, not delivered | Monomial local ideals; R01 |
| 3.4 | LocalUniformization §2.6 | specification only | specified, not delivered | Blow-up points; R01 |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | specification only | specified, not delivered | Polar colons; R01 |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | specification only | specified, not delivered | Grading and local polynomial form; R01 |
| 6.5 | LocalUniformization §2.6 | specification only | specified, not delivered | Charts and essential finite type; R01 |
| 6.6 | LocalUniformization §2.6 | specification only | specified, not delivered | Powers have the same blow-up points; R01 |
| 6.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | specification only | specified, not delivered | Stable large powers; R01 |
| 7.1 | LocalUniformization §0.5 | specification only | specified, not delivered | Centres and affine localisations; R01 |
| 7.2 | LocalUniformization §0.5 | specification only | specified, not delivered | Affine membership from centres; R01 |
| 7.3 | LocalUniformization §0.5 | specification only | specified, not delivered | Unique centre; R01 |
| 7.3 | LocalUniformization §2.6 | specification only | specified, not delivered | Point/chart correspondence; R01 |
| 8.1 | SchemeAndStackFoundations §4.26 | specification only | specified, not delivered | Monomial stalk condition; R01 |
| 8.1 | LocalUniformization §0.5 | specification only | specified, not delivered | Realisation; R01 |
| 8.1 | LocalUniformization §2.6 | specification only | specified, not delivered | Resolving blow-up points; R01 |
| 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, README:171 | yes | Integral closure at stalks |
| 8.2 | SchemeAndStackFoundations §4.26 | specification only | specified, not delivered | Marked SNC from monomial stalks; R01 |
| 9.2 | StableReduction §2.9 | specification only | specified, not delivered | Strong projectivity over X; R01 |
| 10.2 | SchemeAndStackFoundations §0.32 | specification only | specified, not delivered | Local-ring isomorphisms; R01, C01 |
| 10.2 | StableReduction §2.9 | specification only | specified, not delivered | H-projectivity; R01 |
| 10.3 | StableReduction §2.9 | specification only | specified, not delivered | Composition and base change; R01 |
| 10.4 | StableReduction §2.9 | specification only | specified, not delivered | Models and projective lifts; R01 |
| 10.5 | SchemeAndStackFoundations §4.26 | specification only | specified, not delivered | SNC support comparison; R01 |
| 10.5 | StableReduction §2.9 | specification only | specified, not delivered | Compactification projectivity; R01 |
| Intended SSF 4.26 | SchemeAndStackFoundations §4.17 | main, README:8487 | yes | Strict normal crossings divisor background |
| Intended LU 0.5 | LocalUniformization §0.1 | main, README:134 | yes | Domination of local rings |
| Intended LU 2.6 | LocalUniformization §2.1 | main, README:387 | yes | Local blow-ups along a valuation |
| Intended ICII 6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main, README:320 | yes | Ideal multi-Rees algebras; fractional extension is new |
| Intended ICII 6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main, README:68 | yes | Integral closure; remaining route uses named native algebra |
| Intended StableReduction 2.9 | StableReduction §2.5 | main, README:477 | yes | Relative Proj and projective morphisms |

The two other intended units use pinned library inputs, listed above, rather than external roadmap prerequisites. Each intended unit belongs to the advertised supplier layer and has general hypotheses appropriate to that supplier. No unit was found duplicated by object in another available roadmap or the pinned libraries. Main's existing §6.6 in IntegralClosureOfIdealsAndReductionsPartII concerns stability of the integral-closure filtration, not the colon statement of intended §6.9.

The dependency command returned:

```text
candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 214 edges, 0 problem(s)
```

The section command returned:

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
sections: 24 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are 24 occurrences of the single delivery issue R01, not 24 independent mathematical findings. There is no UPWARD or CYCLE report, and no missing Needs line or unsectioned layer report. All Needs paragraphs and layer Dependencies were read; no ambiguous singular-opener supplier list was found.

### Cross-roadmap ownership

The roadmap is not a second copy of a roadmap on main. No other supplied open head changes this roadmap, and no cited id was reported dropped by an open revision. The board-package index was read before searching for competing packages. Searches used objects as well as names: ordinary and weighted blow-ups, centres and domination, monomial ideals and marked SNC, fractional colons, multi-Rees algebras, total-coordinate constructions, and H-projectivity.

The closest open scopes read were NormalizedLinksAndModelFunctions #4796 (`README.md:1324`), MinimalModelProgramDictionary #6482 (`README.md:2235`), AdicCoefficientsAndComparisonsPartII #7211 (`README.md:1644`), and the SchemeAndStackFoundations heads #5447 (`README.md:10101`) and #6898 (`README.md:9958`), each under its named `TauCetiRoadmap/` folder. Main's LocalUniformization (`README.md:1292`), WeightedBlowUps (`README.md:1564`) and NashBlowups (`README.md:1455`) were also read. The results-and-headings closest list contained no further roadmap.

NormalizedLinksAndModelFunctions owns normalized links and model functions; its use of resolution does not own this conditional reduction. MinimalModelProgramDictionary owns divisor/class-group Cox constructions, not the common-field polar envelope here. AdicCoefficientsAndComparisonsPartII on main, §§0.11–0.12 (`README.md:298,318`), has low-dimensional resolution inputs and alteration predicates. SchemeAndStackFoundations §4.19 (`README.md:8813`) is de Jong alteration, which allows a generically finite change and does not give the present birational resolution assertion. ResolutionOfSingularitiesCharacteristicZero §§6.1–6.2 (`README.md:854,866`) has the characteristic-zero compactification and SNC results. LogicAndDefinabilityInNumberTheoryPartII §1.3b (`README.md:475`) uses threefold resolution and its Conventions name the two RS clauses. None owns the arbitrary-dimensional implication from GAR_k. The current design supplies the conditional bridge rather than replanning these results.

Overlap check: read NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations, LocalUniformization, WeightedBlowUps and NashBlowups; ordinary blow-ups are owned by pinned Tau Ceti, SNC foundations by SchemeAndStackFoundations and Tau Ceti, valuation blow-ups by LocalUniformization, weighted blow-ups by WeightedBlowUps, Nash modifications by NashBlowups, divisor-class Cox theory by MinimalModelProgramDictionary, and the graded common-field reduction by this roadmap. No second owner of that reduction was found; the eight general additions retain the owners listed in R01.

### Headline statements and downstream use

The overview names: GAR_k ⇒ (R)_k; (R)_k ⇒ (R₀)_k with strong projectivity and a prescribed unchanged open; the regular-locus, relative-model, field-model and valuation-lifting consequences of (R₀)_k; and SNC compactification plus both RS clauses from (R)_k. Conventions additionally names the Rees-chart comparison §2.2 as an acceptance target. These promises match the layers and the plan's consumers. The source's unconditional affine-resolution theorem is deliberately not a headline promised by this roadmap.

Downstream use: GAR_k ⇒ (R)_k, 7 clauses: perfect field and graded input → §§3.4, 5.2; integral separated finite-type X → §§2.3, 7.1; nonzero ideal and regular complement → §8.1; finite extra marks with contained support → §8.2's product; centre with the same support and all positive powers closed → §§6.6, 7.2, 8.1 and IntegralClosureOfIdealsAndReductionsPartII §5.2; smooth integral proper blow-up unchanged off the support → §§7.3, 8.1–8.2 and native blow-up/smoothness declarations; marked SNC boundary → §§1.1, 8.2 and intended SchemeAndStackFoundations §4.26 (delivery blocked by R01).

Downstream use: (R)_k ⇒ (R₀)_k and preservation of regular points, 6 clauses: perfect field and (R)_k → §§2.3, 9.2; projective integral X and nonempty smooth U → §9.2; smooth integral Y and dominant morphism → §9.2; isomorphism over the prescribed U → §9.2 and native blow-up restriction; H-projectivity over X → native `isProjectiveOver_blowup` and intended StableReduction §2.9(c,d); preservation through a flat monomorphism → §10.2 and intended SchemeAndStackFoundations §0.32 (the last two supplier deliveries are blocked by R01).

Downstream use: models, lifts, compactification and Jannsen's RS, 8 clauses: projective base and flat quasi-compact monomorphism → §10.3; integral closure in projective space compatible with that base change → §10.3 and native `isIntegral_image`, `imagePullbackIso`; projective smooth model → §§10.2–10.3 and intended StableReduction §2.9; field model → §10.4(a); valuation-ring lift → §10.4(b) and `IsProper.eq_valuativeCriterion`; smooth projective compactification unchanged on X → §10.5(a); SNC boundary and RS1 → §10.5, (R)_k and intended SchemeAndStackFoundations §4.26; RS2 for possibly disconnected or empty smooth affine U → §10.5(b), finite component decomposition and native `IsProjectiveOver.sigma`. The two intended supplier sections still require delivery under R01.

This is a design, with no `Suggested.lean` deliverable. The plan proposes native ideal-sheaf, blow-up, subalgebra and submodule carriers, plus genuine definitions of the three predicates; it proposes no free predicate stand-ins or sorry-defined data. There are no sorried declarations to run through a one-tactic padding probe, no section-variable signatures to expand, and no import header to check. The package-stage acceptance file must state the named implications and comparison on these carriers; their absence from this design is not a separate finding.

### Source independence and scope

I compared the 15 sampled target passages, six additional passages (§§1.1, 3.2, 5.1, 6.3, 6.4 and 8.2), and the eight intended supplier specifications with their cited text. The common material was mathematical formulae, conventional terms, hypotheses and formal declaration names; no copied prose passage, copied example list or imported source table was found. There is no Lean file adapted from the public formalisation in this deliverable.

The dominant source is a formal repository, not a book with chapters. Its module organisation and imports were compared with the design. The atlas chain 6.1 → 6.2 → 6.3 → 6.4 → 6.5 → 6.6 is forced by the stated needs for polar factors, the envelope, descended centres, lifts and the final regularising marking. The independent realisation chain 7.1 → 7.2 → 7.3 joins it at 8.1; 8.2 combines markings and 9.2 then feeds 10.2–10.4. This is a dependency organisation, with a separate local retraction input and explicit general supplier units, rather than an unexplained chapter-by-chapter arrangement. The names missing from the consecutive numbering do not change that conclusion and are not a format defect.

Source independence: 29 passages compared with 3 sources; no copied expression or reused source table found. OAI26lib has the largest share, appearing in all 33 target/addition locator blocks; Jan16 and Stacks additionally support the relevant blocks. The formal repository's module organisation was available and compared: the order is justified by the explicit dependencies above.

Research link: The conditional resolution and SNC compactification supply the two resolution hypotheses in Jannsen's Hasse-principle work (arXiv 2009; published 2016), Definition 4.18. Theorem 4.19 uses these hypotheses in the Kato-homology argument. This connection is supported by the source itself and by README §10.5.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No Lean build or one-tactic probe was run, and this report makes no elaboration claim. The OAI formal development was read as text, not executed or certified by rebuilding it.
- The eight proposed sections cannot be verified as delivered supplier interfaces because their files do not exist; their complete mathematical specifications were nevertheless read and tested. This is R01, not an inaccessible-source exception.
- The submitting author's identity was not supplied, so comparison of that identity with the authors or owners of the cited works could not be completed.
- No cited source needed for this review remained unread. OAI has a module organisation rather than a conventional printed table of contents; that organisation was available.

Automatic checks set aside as false positives: the overlap assertion that “SchemeAndStackFoundations §0.32 … #4629 … must merge first” conflates an unrelated G-ring addition with the flat-monomorphism addition. The actual collision is C01, not an upward supply or revision dependency. The citation resolver did not inspect the pinned Lake names on its host; those names were checked directly in the supplied pins instead. No section-gate error was set aside.

## Source issues

- none

## For the human reviewers

- The design repair reports that its lane cannot write addition files, while this review contract requires their delivery. The eight statements are already specified in `design/plan.json`; decide the staging permission or exception before another identical repair round.
- The submitting author's identity is unavailable. The recorded sources are by OpenAI, Uwe Jannsen and the Stacks Project Authors; a personal-authorship comparison remains unverified. The explicit maintainer decision covers the OpenAI collection's unrefereed status.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "ff14a1234e63582ad822f4c585c511e06cb8a989", "job": "REV-DESIGN-ResolutionInPositiveCharacteristic~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
