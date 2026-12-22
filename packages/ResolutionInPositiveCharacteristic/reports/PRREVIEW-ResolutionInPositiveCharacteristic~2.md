# Review of ResolutionInPositiveCharacteristic (pull request #7690 at adf8bb9)
**Verdict:** needs changes

**Summary.** Changes are needed because the one-chart envelope Check omits a smoothness hypothesis and fails for a cuspidal chart with the unit marking. This was previously recorded as a small correction; its explicit false assertion warrants a P2 finding. There are two small corrections and no format notes; the supplier's unnecessary locality hypothesis has been repaired. The build and dependency checks pass, and one attribution/licence question remains for human review.

## R01 (P2) — The one-chart construction need not be smooth off its marking

The Check in §5.3, line 406 of `TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md`, claims an envelope “with chart A and marking a” without the hypothesis needed for its last defining property. Take k = 𝔽₅, A = k[u,v]/(v² − u³), and a = A. The proposed construction is B = A[t_∗,t₀,t₀′] and b = (t₀′). At the prime p = (u,v)B, bB_p = B_p, but B_p has dimension 1 and cotangent dimension 2 over k(t_∗,t₀,t₀′). It is therefore not regular, hence not formally smooth over k. Thus B is not smooth off b, contrary to the envelope definition at line 381.

Add “smooth off its marking a” after “chart A”. The existence theorem immediately above already has this hypothesis, as does OAI26lib, `AlgebraicGeometry/Resolution/Atlas/CoxEnvelope.lean`, `exists_coxEnvelope`, hypothesis `hs`. This repairs previous C01; it changes no theorem or proof route.

## C01 — The scope exclusion should name unconditional resolution in characteristic zero

Under “Not in this roadmap”, line 850 of `TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md` excludes “characteristic zero”, although §§7.2, 8.1 and 9 apply over every perfect field, including ℚ. Replace this phrase with “unconditional resolution in characteristic zero”, retaining the named owners. This is previous C02, still unrepaired.

## C02 — Several additions use SchemeAndStackFoundations §0.32

The section added here occupies the same id as three different additions in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2661 at their respective heads: #4629, G-rings under strict henselization; #7685, fibres and direct images along finite locally free morphisms; and #7710, monomial bases over R-th powers. The second to merge renumbers its addition and its citations. The description already provides for rebasing whichever merges second; this continues previous C04 and requires no premature renumbering.

## Verified sound

The previous review had no findings and four small corrections. Their disposition at this head is:

| previous remark | passage at this head | disposition |
|---|---|---|
| C01 | §5.3: “with chart A and marking a” | Not repaired; the counterexample is R01. |
| C02 | Scope: “characteristic zero, which is …” | Not repaired; C01. |
| C03 | Supplier §6.8(b): “if R ⊇ A is a subring of K” | Repaired: locality removed; R = A = k[x], M = A gives R[Mt] = R[t]. |
| C04 | Supplier heading “0.32 Flat monomorphisms induce isomorphisms of local rings” | Still a merge-time collision; C02, now also #7710. |

The headline implications are §7.2, §8.1, §§9.1(a,b), 9.2(a,c), 9.3(a,b), 9.4(a,b,c); the additional Lean comparison is §2.2(a). All twelve have signatures. GAR itself remains a named input, not an asserted theorem. The table includes the seeded sample, the other sections, the headline clauses, the supplier additions, and each mathematical remark. Here k is a field; examples using smoothness take k perfect unless stated otherwise.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 monomial descent | R = k[x]_(x), S = k[x,y]_(x,y), y ↦ 0 | (x²)S ↦ (x²)R; x mod m² nonzero in both; empty product = 1 in both | retraction preserves example | none |
| 1.1 retraction hypothesis | k[t²,t³]_(t²,t³) ⊂ k[t]_(t) | extended maximal ideal = (t²); original maximal ideal needs two generators; no retraction sends t to a square root of t² | hypothesis matters | none |
| 2.1 integral closure | I = (x²,y²) in k[x,y] | xy satisfies T² − x²y²; x²y² ∈ I²; xy ∉ I | detects nonclosed ideal | none |
| 2.1 powers, zero and unit | (x,y)ⁿ; field k; zero ring | order inequality forces ord(f) ≥ n; field ideals 0,1 closed; zero ring has only 0 = 1 | boundaries consistent | none |
| 2.2(a), Lean comparison | I = O_X; I = 0 on Spec k; X empty | Proj R[t] = Spec R; Proj k in degree zero = empty; both constructions empty for empty X | same blow-up objects | none |
| 2.2(b) lifting | plane origin; chart R = k[x,y/x]_(x,y/x) | (x,y) in base stalk needs two generators; (x,y)R = (x), giving a unique lift | nonzero ideal hypothesis retained | none |
| 2.3 log resolution | smooth integral X, a = O_X, finite B supported in empty set | I = O_X; blow-up = X; boundary empty; every mark = O_X; every Iⁿ = O_X | identity witness | none |
| 2.3 perfectness | k = 𝔽₂(s), L = k(s^(1/2)) | local dimension 0, maximal ideal 0; Ω_(L/k) has dimension 1, so not smooth | regular does not imply smooth here | none |
| 3.1 principal and unit spans | R = k[x], M = span_k{x,x²+1}; M = 0 | RM = R, but M has no nonzero constant; zero is principal, not a unit span | locality and nonzero distinctions retained | none |
| 3.1 products and powers | DVR R, M = t²R, N = t⁻¹R | MN = tR; M³ = t⁶R; each nonzero product principal; M⁰ = R | positive exponent restriction matters | none |
| 3.2 localisations and domination | R = k[x]_(x) ⊂ K = k(x) | fraction denominators avoid (x) for R; x nonunit in R, unit in K | inclusion is not domination | none |
| 3.3 resolving | cusp A = k[t²,t³], a = (t²,t³) | blow-up charts k[t], k[t,t⁻¹]; a extends to (t²); blowing up principal (t²) leaves the singular cusp | separates resolving centres | none |
| 3.3 regular/formally smooth | perfect k; k[x]_(x); inseparable L/k above | dim = cotangent dimension = 1 for k[x]_(x); inseparable field has Ω dimension 1 despite local dimension 0 | perfectness used | none |
| 4.1 gradings | J empty; standard grading on k[x,y] | ℕ^∅ has one element and P₀ = A; x+y² has components x,y² | trivial grading included | none |
| 4.1 finite homogeneous spans | ideal (x+y²) | x ∉ (x+y²), although x is its degree-one component | rejects nonhomogeneous ideal | none |
| 4.2 GAR | a = A; a = (x,y) in k[x,y] | unit case I = A; plane chart k[x,y/x] has a = (x), a parameter | input has intended special cases | none |
| 5.1 atlas compatibility | standard two charts of P¹ | join = k[x,x⁻¹]; localisations from either chart give identical subrings on the overlap | gluing condition nonvacuous | none |
| 5.2 colons | P¹, V₀ = span{1,x}, V₁ = span{1,x⁻¹} | D₀₁ = xk[x], F₀₁ = x⁻¹k[x]; product = k[x]; both become units on overlap | directions agree | none |
| 5.3 envelope existence | A = k[x], a = A | B = k[x,t_∗,t₀,t₀′]; b = (t₀′); B is smooth, including where b is a unit | theorem's hypotheses sufficient in test | none |
| 5.3 one-chart Check | A = 𝔽₅[u,v]/(v²−u³), a = A | bB_(u,v) = B_(u,v); local dimension 1, cotangent dimension 2 | not an envelope | R01 |
| 5.3 clearing denominators | B′ = k[x], b′ = (x²), d = x, element 1 | 1 ∈ b′[1/x]; xⁿ ∈ (x²) iff n ≥ 2 | exponent direction correct | none |
| 5.4 centres | one chart k[x], a = (x), H = xB | D = xA; I = x²A satisfies exponent 1; I′ = xA satisfies exponent 0 | construction stronger than definition | none |
| 5.5 lift and retraction | R = k[x]_(x), u = xt_∗ | localise at (x,u−1,t₀−1,t₀′−1); evaluation gives u,t₀,t₀′ ↦ 1; S ∩ K = R | units and intersection retained | none |
| 5.5 descent of principality | same lift, N = x²R | NS = x²S; evaluation gives x²R; x is a nonunit in both | faithful local descent in example | none |
| 5.6 closed powers | cusp marking (t²,t³); unit marking | aⁿ contains precisely monomials of order ≥ 2n; unit powers remain A; positive powers have the same blow-up | no exponent-zero substitution | none |
| 6.1 realisation and centres | P¹; line with doubled origin | P¹ has its two standard charts; doubled origin gives two centres for k[x]_(x) | separatedness needed for uniqueness | none |
| 6.2 ideal sheaves/markings | divisors 0 and 0+∞ on P¹ | markings (xk[x],k[x⁻¹]) and (xk[x],x⁻¹k[x⁻¹]); both extend to units on overlap | both directions match | none |
| 6.2 incompatible family | (xk[x],(x⁻¹−1)k[x⁻¹]) | at x=1 the first ideal is the unit ideal, the second is maximal | excluded by compatibility | none |
| 6.3 blow-up stalks | blow-up of (x,y) in A² | R = k[x,y/x]_(x,y/x), ideal = (x); original stalk has nonprincipal (x,y); off origin blow-up is identity | points are the chart localisations | none |
| 7.1 principalisation | regular X with unit ideal; cusp with maximal ideal | unit centre gives identity; cusp centre gives k[t] and marked ideal (t²) | both required conclusions realised | none |
| 7.2 / logResolutionByOneBlowup_of_gar | a = (x,y), b = (x,y²) on A² | ab = (x²,xy,xy²,y³); V(ab) = V(a) = {0} | product preserves support | none |
| 7.2 support hypothesis | same a, b = (x) | ab = (x²,xy); V(ab) = V(x), strictly larger than {0} | excluded by V(b) ⊆ V(a) | none |
| 8.1 / projective-modification implication | smooth projective X, U = X; cuspidal cubic | unit centre gives identity; normalisation of cubic is P¹, isomorphic away from cusp | nonempty smooth open retained | none |
| 8.2 very ample sheaf | identity P¹; conic embedding; n = 0 | pullbacks are O(1), O(2); P⁰_S = S; O on P¹ has one section versus two for O(1) | specified embedding matters | none |
| 9.1(a) / regular-point resolution | smooth projective X | regular locus = X; resolution can be id_X, with all restrictions isomorphisms | headline clauses agree | none |
| 9.1(b) / flat monomorphism | open immersion; closed origin in A¹ | open immersion induces equal stalks; k[x]_(x) → k kills x and is not flat | flatness cannot be omitted | none |
| 9.2(a) / relative model | base map id, X smooth projective | model Y = X; pullback X ×_B B = X | comparison square agrees | none |
| 9.2(b) image base change | punctured line ↪ A¹; base change to origin | original schematic image = A¹, fibre = point; base-changed source/image empty | nonflat counterexample excluded | none |
| 9.2(c) / curve model | B = P¹_k, K = k(t), X = P¹_K or Spec K | Y = P¹×P¹ has dimension 2 = 1+1; Y = B has dimension 1 = 1+0 | flatness and dimension compatible | none |
| 9.2(c) geometric connectedness | X = Spec 𝔽_(p²)(t) over 𝔽_p(t) | after adjoining constants, algebra splits into two factors; geometric fibre disconnected | hypothesis excludes this example | none |
| 9.3(a) / field model | K = k | model Spec k, function field k; dimension and transcendence degree both 0 | zero-dimensional case covered | none |
| 9.3(b) / valuation lift | cusp map to k[[t]] | (u,v) ↦ (t²,t³) lifts along normalisation by t; generic maps coincide | valuative conclusion realised | none |
| 9.3(b) nonreduced target | X = Spec k[ε]/(ε²), valuation ring k | ε maps to 0; map factors through smooth projective Spec k | target need not be integral | none |
| 9.4(a) / SNC compactification | A¹; G_m; already projective smooth X | boundaries {∞}; {0,∞}; empty; one local parameter per boundary point | prescribed open and boundary retained | none |
| 9.4(b) / Jannsen hypothesis | smooth proper X; empty smooth affine U | first clause witnessed by id_X; second by empty projective compactification, empty boundary | RS1 and RS2 both covered | none |
| 9.4(c) / smooth compactification | A¹; disjoint union of two affine lines | compactifications P¹; P¹ ⊔ P¹; inverse-image open equals original in each case | disconnected case covered | none |
| Scope exclusion | k = ℚ | PerfectField holds; §§7.2–9 apply; exclusion says characteristic zero | wording misleading | C01 |
| SchemeAndStackFoundations §0.32 | open immersion; origin closed immersion | first stalk map is identity; second k[x]_(x) → k has kernel (x) | hypotheses necessary | none |
| SchemeAndStackFoundations §4.26 | (xy); (xy(x+y)) in k[x,y]_(x,y) | two independent parameters; three distinct primes but cotangent dimension only 2 | distinguishes SNC from three crossing branches | none |
| SchemeAndStackFoundations §4.26 marked condition | D = {0,1} on A¹, mark (x²(x−1)) | exponents (2,1), allowed; no common power of x(x−1) has these exponents | independent component exponents retained | none |
| LocalUniformization §0.5 | separated affine line; doubled origin | k[x]_(x) has one centre on first, two on second | uniqueness scoped correctly | none |
| LocalUniformization §2.6 | M = (x,y); chart k[x,y/x] | M becomes (x); localisation at (x) has dimension 1, at (x,y/x) dimension 2 | all points, not only valuation centres | none |
| IntegralClosureOfIdealsAndReductionsPartII §6.8 | A = R = k[x], M = R; plane maximal ideal | R[Mt] = R[t] without locality; degree-two plane piece = (x,y)²t² | repaired generality works | previous C03 repaired |
| IntegralClosureOfIdealsAndReductionsPartII §6.9(a) | DVR ideal (t); dual numbers ideal (ε) | (t^(d+m):t^m) = (t^d); for d≥2,m=1, (0:ε)=(ε) ≠ 0 | nonzerodivisor hypothesis matters | none |
| IntegralClosureOfIdealsAndReductionsPartII §6.9(b) | I = (x²,y²) in k[x,y] | y/x integral over chart k[x,y,y²/x²], absent there; x^(2d−1)y integral over I^d, absent | normal-chart hypothesis excludes example | none |
| IntegralClosureOfIdealsAndReductionsPartII §10.4 | A = k[x,y], M = A + A(y/x) | (A:M) = xA; (A:xA) = x⁻¹A; product = A; localisation preserves these fractions | colon directions correct | none |
| StableReduction §2.9 | empty X; A¹; disjoint Pⁿ over disjoint points | empty embeds in P⁰; A¹ not proper; unbounded n admits no uniform ambient Pᴺ | H-projectivity distinguished | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §4.26 | added | yes: monomial stalks and marked SNC, (a)–(d) | — |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes: integrality over an ideal | — |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes: integral closure under localisation | — |
| 2.3 | SchemeAndStackFoundations §4.26 | added | yes: monomial stalks and marked SNC, (a)–(d) | — |
| 3.3 | SchemeAndStackFoundations §4.26 | added | yes: monomial stalks and marked SNC, (a)–(d) | — |
| 3.3 | LocalUniformization §2.6 | added | yes: blow-up points, charts, powers and essential finite type | — |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | added | yes: fractional colons and factorial principality | — |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | added | yes: multi-Rees grading and polynomial presentation | — |
| 5.5 | LocalUniformization §2.6 | added | yes: blow-up points, charts, powers and essential finite type | — |
| 5.6 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes: integrality over an ideal | — |
| 5.6 | LocalUniformization §2.6 | added | yes: blow-up points, charts, powers and essential finite type | — |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | added | yes: normal charts give closed large powers | — |
| 6.1 | LocalUniformization §0.5 | added | yes: centres and uniqueness on separated schemes | — |
| 6.2 | LocalUniformization §0.5 | added | yes: centres and uniqueness on separated schemes | — |
| 6.3 | LocalUniformization §0.5 | added | yes: centres and uniqueness on separated schemes | — |
| 6.3 | LocalUniformization §2.6 | added | yes: blow-up points, charts, powers and essential finite type | — |
| 7.1 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes: integrality over an ideal | — |
| 7.1 | SchemeAndStackFoundations §4.26 | added | yes: monomial stalks and marked SNC, (a)–(d) | — |
| 7.1 | LocalUniformization §0.5 | added | yes: centres and uniqueness on separated schemes | — |
| 7.1 | LocalUniformization §2.6 | added | yes: blow-up points, charts, powers and essential finite type | — |
| 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes: integral closure under localisation | — |
| 7.2 | SchemeAndStackFoundations §4.26 | added | yes: monomial stalks and marked SNC, (a)–(d) | — |
| 8.1 | StableReduction §2.9 | added | yes: H-projectivity, affine comparison, graph and base change | — |
| 8.2 | StableReduction §2.5 | main | yes: relative Proj, twists and base change | — |
| 8.2 | StableReduction §2.9 | added | yes: H-projectivity, affine comparison, graph and base change | — |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.1 | main | yes: projective bundles and twisting sheaves | — |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes: relative very ampleness | — |
| 9.1 | SchemeAndStackFoundations §0.32 | added | yes: flat monomorphism induces stalk isomorphism | C02 concerns id collision only |
| 9.1 | StableReduction §2.9 | added | yes: H-projectivity, affine comparison, graph and base change | — |
| 9.2 | SchemeAndStackFoundations §0.8 | main | yes: flatness over a Dedekind base | — |
| 9.2 | SchemeAndStackFoundations §4.9 | main | yes: Stein factorisation and geometric connectedness | — |
| 9.2 | SchemeAndStackFoundations §0.32 | added | yes: flat monomorphism induces stalk isomorphism | C02 concerns id collision only |
| 9.2 | StableReduction §2.9 | added | yes: H-projectivity, affine comparison, graph and base change | — |
| 9.3 | StableReduction §2.9 | added | yes: H-projectivity, affine comparison, graph and base change | — |
| 9.4 | SchemeAndStackFoundations §4.26 | added | yes: monomial stalks and marked SNC, (a)–(d) | — |
| 9.4 | StableReduction §2.9 | added | yes: H-projectivity, affine comparison, graph and base change | — |
| SchemeAndStackFoundations §4.26 addition | SchemeAndStackFoundations §4.17 | main | yes: strict normal crossings divisors | own prerequisite |
| LocalUniformization §0.5 addition | LocalUniformization §0.1 | main | yes: domination and centres | own prerequisite |
| LocalUniformization §2.6 addition | LocalUniformization §2.1 | main | yes: local blow-ups and charts | own prerequisite |
| IntegralClosureOfIdealsAndReductionsPartII §6.8 addition | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main | yes: multi-Rees algebras | own prerequisite |
| IntegralClosureOfIdealsAndReductionsPartII §6.9 addition | IntegralClosureOfIdealsAndReductions §1.1 | main | yes: integrality over an ideal | external prerequisite |
| StableReduction §2.9 addition | StableReduction §2.5 | main | yes: relative Proj and projective morphisms | own prerequisite |

Source sample, checked against the cited definitions, theorem statements and the proof steps used. OAI26lib locators below are relative to `lean/OAI` at commit 25d68c0; RES, CF, FFR and the other abbreviations have the meanings in the README's References. These are source-code locators without printed pages.

| sampled target | source locators compared | hypothesis/comparison result |
|---|---|---|
| 2.1 | RES/Statement.lean: IntegrallyClosed; RingTheory/IdealClosure.lean: IsIntegrallyClosedIdeal, localization; RES/Supported.lean: integrallyClosed_of_stalk | affine and stalk conditions agree; supplier localisation provides generality |
| 2.3 | RES/Statement.lean: LogResolutionWithMonomials, SupportedLogResolution, SimpleNormalCrossingsWithMonomials | density, smoothness, finite marks, support and positive powers retained |
| 3.1 | CF/Span.lean: extendSpan, Stable, ringSpan, principalSpan, Principal, UnitSpan; CF/Domination.lean: UnitIn | zero spans distinguished from unit spans; local-generator argument retains locality |
| 3.3 | RES/Graded/Basic.lean: SmoothOff, Resolves; BL/LocalRings.lean: IsPoint, chart; LA/RegularSmooth.lean: regular_iff_formallySmooth | localisations and minimality agree; general perfect-field comparison uses pinned Tau Ceti |
| 4.1 | RES/Graded/Basic.lean: IsGrading, FiniteHomogeneousSpan; CF/RationalExtension.lean: term, homogeneousPart | finite index and direct sum retained, including empty grading |
| 5.3 | RES/Atlas/CoxSystem.lean: CoxEnvelope; RES/Atlas/CoxEnvelope.lean: exists_coxEnvelope | theorem has smooth-off hypothesis; Check lacks it, R01 |
| 5.4 | RES/Atlas/CoxSystem.lean: CoxCenter, extension_eq; RES/Atlas/HomogeneousCenter.lean: exists_coxCenter | uniform n+1 construction implies existential exponent definition |
| 6.2 | AlgebraicGeometry/IdealSheaf/Gluing.lean: exists_of_stalks_agree; RES/Atlas/IdealSheaves.lean: exists_marking, exists_idealSheaf | compatibility, nonzero ideal, support and stalk identifications agree |
| 7.1 | RES/Principalization.lean: exists_principalizing_blowup | finite atlas, regularity off marking, support and closed positive powers agree |
| 8.1 | FFR/Spec.lean: Available; FFR/Instance.lean; FFR/Blowup.lean: projective_of_blowup | nonempty smooth open and H-projective modification agree; alternative projectivity route supplied |
| 8.2 | Stacks 01VM, Definition 39.1, printed p. 86 | very ampleness belongs to specified pullback of O(1) |
| 9.1 | FFR/Projective.lean: projective, preserving | isomorphism over regular points; flat monomorphism hypotheses retained |
| 9.2 | FFR/Relative.lean: projective_closure, relative_modification, relative_model, smooth_model; FFR/Curve.lean: curve_model | flat quasi-compact monomorphism, proper model, curve and dimension hypotheses retained |
| 9.3 | FFR/Field.lean: compactify, projective_field_model, field_model; FFR/Compactify.lean: lift_valuation | essential finite type, smooth field model and valuation lift agree |
| 9.4 | Jan16 Definition 4.18, arXiv v2 pp. 39–40; §2 p. 14; FFR/Compactify.lean: smooth_compactify | RS1/RS2 agree; SNC boundary is separately derived from (R), not attributed to smooth_compactify |

Downstream use: GAR_k ⇒ (R)_k, from the Summary and §7.2, 12 clauses: perfect field → Mathlib `PerfectField`; grading → §4.1; homogeneous input → §4.2; integral separated finite-type X → native scheme classes; nonzero a → native ideal sheaf; regularity off support → §2.3 and native stalks; finite marks supported there → §2.3; prescribed centre support → §7.1; blow-up → §2.2; smooth integral source and dense-open isomorphism → §7.2; marked SNC → SchemeAndStackFoundations §4.26; closed positive powers → §§2.1 and 5.6. The Lean implication and all these conditions elaborate on the native carriers.

Downstream use: (R₀)_k, from §8.1 and the stated DivisorClassesOnSurfacesOverFiniteFields input, 8 clauses: perfect k → Mathlib; integral X → `IsIntegral`; projective over k → Tau Ceti `Scheme.IsProjectiveOver`; nonempty smooth open → native `Opens`, `Nonempty`, `Smooth`; integral Y → `IsIntegral`; smooth Y → `Smooth`; H-projective f → StableReduction §2.9 and `IsHProjective`; dominance and isomorphism over the chosen open → native `IsDominant` and restriction `IsIso`. The signature retains the same open and quantifier order.

Downstream use: (RS)_k, from §9.4 and LogicAndDefinabilityInNumberTheoryPartII's RS(𝔽₂), 7 clauses: integral proper X → native classes; proper birational resolution → §9.1 and dense-open restriction isomorphism; smooth source → native `Smooth`; affine smooth U → native classes; open immersion over k → native scheme morphisms; smooth projective compactification → §9.4(a), Tau Ceti `IsProjectiveOver`; SNC boundary → SchemeAndStackFoundations §4.26 and Tau Ceti `IsSNCSupport`. Both clauses are in `ResolutionHypothesis`, and its implication is stated in Lean.

Overlap check: read NormalizedLinksAndModelFunctions (#4796), MinimalModelProgramDictionary (#6482), SchemeAndStackFoundations (main, #2450 and #4629), AdicCoefficientsAndComparisonsPartII (#7211), LocalUniformization, NashBlowups and WeightedBlowUps. Scheme foundations own SNC divisors and flat-monomorphism stalks; LocalUniformization owns local blow-ups and centres; AdicCoefficientsAndComparisonsPartII owns the dimension-bounded unconditional resolution theorems. This roadmap cites those owners and owns the conditional graded-to-global reduction. NormalizedLinksAndModelFunctions owns normalised links and model functions, NashBlowups the Nash construction, and WeightedBlowUps weighted blow-ups; none duplicates that reduction or its envelopes. The shared addition id is C02. Object searches also checked K3SurfacesAndSymplecticBoundedness's H-projective Check, which does not claim the construction.

Filed-text comparison (board issue 40622): §§1–13 respectively map to §§2.1–2.3; StableReduction §2.9 and §8.2; §8.1; §§9.1–9.4; Layers 3–4 and §5.1 with LocalUniformization §2.6; §4.2; §§5.2–5.5; §5.6 with IntegralClosureOfIdealsAndReductionsPartII §6.9; Layer 6 and §2.2; §7.1; §7.2 with SchemeAndStackFoundations §4.26; Scope's characteristic comparison; Downstream consumers. Supplier additions follow the filed general statements to their newly assigned ids; native blow-up, ampleness and regular-local results are carried by citations. The filed distinction between closed source terms read as text and conditional targets here is retained. Beyond the filed text: the native blow-up comparison as a Lean theorem; §9.4(a,b)'s SNC compactification and Jannsen packaging; the general graph clause of StableReduction §2.9(d); the explicit nonzerodivisor/colon formulation in IntegralClosureOfIdealsAndReductionsPartII §6.9(a).

- Coverage: all 26 numbered sections, twelve Lean theorems and eight supplier additions read; all 15 seeded targets and their named source locators checked; no locator marked unverified was left unresolved.
- Library evidence: opened `isPullback_blowupChart` (TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean:187), the blow-up universal property (UniversalProperty.lean:389), projectivity (Ample.lean:80), `SNCData` (NormalCrossings/Strict.lean:74), its stalk equations (:245), `IsSNCSupport` (Support.lean:62), regular/formally smooth comparison (RingTheory/RegularLocalRing/Smooth.lean:118,168), integral images (SchemeTheoreticImage/Basic.lean:95), and flat image comparison (FlatBaseChange.lean:63); native SNC data do not themselves require irreducible components.
- Cross-roadmap citations: 36 external Needs citations resolved above, plus six supplier-prerequisite rows; ownership and comparison citations read at main or the identified open heads. No new supplier gap or duplicate owner found.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check. Independently rerun outputs: `depcheck: 70 roadmaps, 258 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` succeeds with twelve `sorry` warnings only; all 35 `#check @` signatures retain the required binders. The twelve theorems remain open under individual `rfl`, `simp`, `infer_instance`, and `assumption` attempts; no matching one-lemma result was found in the pinned object search.
- PR and files: new folder, no base items removed; title, prose and roadmap-summary match this head and its four supplier folders; no other changed path; `core = true`; no fingerprint entry required. The new LocalUniformization consumer entry correctly names §§0.5 and 2.6.
- Filed text: 13 sections compared; departures: none. The false envelope Check is an added example, not a filed statement.
- Venue: Jannsen, Annals of Mathematics 183 (2016), no. 1, pp. 1–71, verified on the [publisher's page](https://annals.math.princeton.edu/2016/183-1/p01); the README consistently uses arXiv v2's internal pagination.

Source independence: 20 passages from the sampled sections and §§1.1, 3.2, 5.1, 5.2, 5.5 compared with 3 sources; no copied exposition found beyond mathematically forced wording. OAI26lib has the largest share, 42 of 48 explicitly keyed citation groups before References. Its module organisation was compared with the layers: no one-to-one contents sequence; Needs force 3→4→5→7, 6→7 and 2.3→8.1→9. The retraction argument and scheme reconstruction serve those dependencies rather than the source's directory order.

Research link: the conditional resolution statements supply the function-field route named in the README. The SNC compactification supplies Jannsen's (RS), used in his Hasse-principle results for higher-dimensional fields (Jannsen 2016, Definition 4.18 and Theorem 4.19; arXiv v2 pp. 39–40).

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published and personal mathematics and importance for 7.2, 8.1, 9.1–9.3, 9.4(c): openai/math lean/OAI at 25d68c0, its FunctionFieldBSD resolution input, consumed by the Tate-divisor route built on its tensor geometry. Field: algebraic geometry. (RS)_k: Jannsen, Annals of Mathematics 183 (2016), publisher's page.

Scope evidence: the principal source is OpenAI's unrefereed formal repository, covered by Decision 1; Jannsen supplies the additional (RS) formulation, and the Stacks Project supplies the standard projectivity definitions. None of the cited authors or repository owners matches CBirkbeck. The lowest layer uses already formalised ideals, cotangent spaces, schemes and regular local rings. The revised supplier statement only removes an unnecessary locality assumption; it introduces no personal target.

## Not verifiable

- OAI26lib's closed proof terms were read at commit 25d68c0, not rebuilt; this review verifies their stated interfaces and the roadmap's conditional route, not the external library's build.
- Some semantic library-search responses were unavailable; direct searches and inspection of the pinned source files supplied the duplication audit instead.

## Source issues

- none

## For the human reviewers

- Licence/attribution: the predicates `IsGrading`, `IsIntegrallyClosedIdeal` and `Resolves` in `Suggested.lean` closely follow OAI26lib's corresponding formal definitions in Resolution/Graded/Basic.lean and RingTheory/IdealClosure.lean. The source repository is Apache-2.0; confirm attribution requirements for this adaptation.
