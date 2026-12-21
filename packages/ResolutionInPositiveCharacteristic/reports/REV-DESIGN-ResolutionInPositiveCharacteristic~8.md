<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40803#issuecomment-7912275843 -->
Review (claude) of e1c6b36

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources (OAI26lib, Jan16), none shared beyond formulas and standard names; largest share OAI26lib, 33 of 35 locator blocks; contents compared with the module tree of OAI26lib: independent (the order is forced by the dependency lines, and eight module subjects are moved to suppliers). The Stacks tags were not reopened this round.

**Research link:** The conditional resolution (R)_k and the compactification of 10.5 give both clauses of the hypothesis "resolution of singularities holds over L" of Jannsen (arXiv 2009, published 2016), Definition 4.18, which his Theorem 4.19 on Kato homology assumes. Rests on the source text read here and on README 10.5.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no statement, Check or route was found false or unsupported, the fifteen sampled targets agree with the source at their locators, and the supply runs in one direction. The previous round's one finding (the eight supplier sections exist only as planned units) is not upheld here: the design states each unit in full, at the next free id of its supplier on main, and writing the units into the suppliers is the package stage's work. There are six small corrections and one format note, none blocking.

Source independence: 21 passages compared with 2 sources (OAI26lib, Jan16), none shared beyond formulas and standard names; largest share OAI26lib, 33 of 35 locator blocks; contents compared with the module tree of OAI26lib: independent (the order is forced by the dependency lines, and eight module subjects are moved to suppliers). The Stacks tags were not reopened this round.

Research link: The conditional resolution (R)_k and the compactification of 10.5 give both clauses of the hypothesis "resolution of singularities holds over L" of Jannsen (arXiv 2009, published 2016), Definition 4.18, which his Theorem 4.19 on Kato homology assumes. Rests on the source text read here and on README 10.5.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

## C01 — Two changes add a section 0.32 to SchemeAndStackFoundations; the second to merge renumbers its addition and its citations.

The flat-monomorphism unit takes §0.32, the next free id of Layer 0 on main (the layer ends at §0.31, `TauCetiRoadmap/SchemeAndStackFoundations/README.md` line 2629). Open pull request #4629 adds "0.32 G-rings under strict henselization" there (line 2662 at its head), followed by 0.33 and 0.34. The two units share only the number. Nothing changes now; whichever merges second takes the next free id, and here that moves the citations in Conventions, 10.2, the Dependencies of Layer 10, Scope and the supplier contracts.

## C02 — The route of 6.3 uses 3.1(b), which its Needs line and the Dependencies of Layer 6 do not list.

Step 7 of the route ("so each R·M_ij = R·g_j is principal (3.1(b))", line 403) rests on 3.1, and the statement itself speaks of units and spans in the sense of 3.1. The Needs line (line 387) lists 3.2, 3.4, 5.1, 6.1, 6.2. The schedule is unaffected, since 3.2 needs 3.1, but an implementer who replaces 3.2 would lose the edge. Add 3.1 to the Needs line of 6.3 and to the sentence on 6.3 in the Dependencies paragraph.

## C03 — Step 2 of the route of 6.3 names the spaces V_i, which exist only in the construction of 6.2, while 6.3 is stated for every total-coordinate system.

The step reads "The generators of A_i lie in V_i ⊆ M_l,δ(i)" (line 393). A total-coordinate system as defined in 6.2 has no V_i; it has the clause A_i ⊆ k[⋂_l M_l,δ(i)]. The argument goes through with that clause: every x in ⋂_l M_l,δ(i) has x·t_δ(i) ∈ R_l, so ε(x) ∈ S once t_δ(i) is a unit of S, and these x generate an algebra containing A_i. Say that instead of naming V_i.

## C04 — The Scope section assigns the route of GAR_k to a roadmap that does not exist yet.

Under "Not in this roadmap" (lines 821 and 824) the text says the route of GAR_k "is ResolutionInPositiveCharacteristicPartII's" and that models over a curve are "the first statement of the Part II beyond GAR_k". No roadmap of that name is on main, in an open pull request or among the board's packages; the Downstream consumers section already calls it "planned". Say in the Scope section too that both are outside this roadmap and planned for a Part II, and that until it exists nobody owns GAR_k.

## C05 — The comparison with the source misdescribes the source's descent argument.

The Scope section says the descent of 1.1 "counts prime factors, where the source argues through cotangent spaces" (line 840). The source's proof (OAI26lib, LA/MonomialIdeal.lean, lines 82–123 of the extraction) shows by induction on divisibility that a prime factor of an element fixed by an idempotent local endomorphism is fixed up to a unit, and only then transfers independence in the cotangent space, as step 3 of 1.1 also does. The difference is the middle step: an exponent count here, an induction on divisibility there. Reword the sentence accordingly.

## C06 — The colon (A : M) of the planned unit on fractional colons is Mathlib's quotient of submodules and should be named as such.

The unit for IntegralClosureOfIdealsAndReductionsPartII §10.4 defines (A : M) = {x ∈ K : x·M ⊆ A} afresh. Mathlib already has this object: the division of `Submodule R A` (`Mathlib/Algebra/Algebra/Operations.lean`, with `Submodule.mem_div_iff_forall_mul_mem`: x ∈ I / J exactly when x·y ∈ I for all y ∈ J), so (A : M) is `1 / M` in `Submodule A K`, and the D_ij of 6.2 are the quotients of the subspace A_i by V_j in `Submodule k K`. On A = k[x, y], M = A + A·(x/y), both give y·A. Name the Mathlib operation in the unit and in 6.2, so that the implementation states (a) and (b) about it and does not introduce a second colon.

## N01 — The numbering skips Layer 4 and sections 3.3, 9.1 and 10.1 without saying so.

A reader looks for the missing units. As the roadmap is new, the ids could run consecutively, or one sentence in Conventions could say that these numbers are not used.

## Questions for the author

None.

## Verified sound

### The previous round's remarks

The three reviewed files are unchanged since the previous round; the repair changed no text.

| Previous remark | Passage now | Status |
|---|---|---|
| F01: eight supplier sections undelivered | Conventions, line 21: "Eight general statements this roadmap needs are new sections at the ends of layers of its suppliers, stated under Exact supplier contracts (below)"; the eight units are written in full at lines 878–900 and in the plan | Not repaired, and not upheld by this review (below) |
| C01: collision on §0.32 | "SchemeAndStackFoundations §0.32 (end of Layer 0)" | Stands as C01 above; correct as it is until one of the two merges |

On F01. I read the eight units as supplier additions under review, not as gaps. The README contains no gap token and no "must provide" contract; it states each unit completely (title, statement, route, Checks, locator), names the supplier, the layer and the id, and cites that id. I confirmed on main that each id is the next free one of its layer (table below) and that no supplier README mentions any of the eight ids. The units cannot be written into the suppliers' folders from a design, which holds only its README, its plan and its manifest; the plan records each unit for the stage that writes it. A design that states its supplier units in this form is complete as a design. The mathematics of all eight units was checked (rows below and the previous round's computed rows, which I reread against the unchanged text).

### Principles

The reduction is conditional throughout: GAR_k, (R)_k and (R₀)_k are named propositions and are never asserted (Conventions, line 15). No dimension bound, no restriction on the characteristic, every perfect field; perfectness is used where the Check of 2.3 shows it is needed. Blow-ups, normal crossings, scheme-theoretic images, projectivity and regular-versus-smooth are consumed from Tau Ceti, integral closure from its two roadmaps. Routes are existence arguments; there is no algorithm. No source text was read as an instruction. There is no folder of this name on main, so nothing is re-planned.

### Source sample

All in OAI26lib at commit 25d68c0, read in the cached extractions; module names as in Conventions.

| Target | Opened | Result |
|---|---|---|
| 1.1 | LA/MonomialIdeal.lean `IsMonomial` (positive exponents, `PartialParameters`), `IsMonomial.of_retract`; LA/Parameters.lean `PartialParameters` | Same direction of the two maps, regular target of the section; the source needs no Noetherian hypothesis on the small ring, the README adds one (harmless). See C05 |
| 2.1 | RES/Statement.lean `IntegrallyClosed` | Both clauses (affine opens and germs) as in the definition |
| 2.3 | RES/Statement.lean `LogResolutionWithMonomials`, `SupportedLogResolution`, `SimpleNormalCrossingsWithMonomials` | All ten fields of LR and the three conclusions match; the source restricts to positive characteristic, the README does not |
| 3.1 | CF/Span.lean `Stable`, `ringSpan`, `principalSpan`, `FinitelyGenerated`, `Principal` ("including zero"), `UnitSpan`; CF/Domination.lean `UnitIn` | Agree, zero allowed in principal |
| 3.2 | CF/Domination.lean `LocalizationOf`, `DominatedBy`, `PreservesLocalizations` | Agree, including which ring dominates |
| 5.1 | RES/Graded/Basic.lean `IsGrading`, `FiniteHomogeneousSpan`; CF/RationalExtension.lean `term`, `homogeneousPart`, `iSupIndep_homogeneousPart`, `iSup_homogeneousPart_adjoin` | Agree |
| 6.1 | RES/Atlas/Basic.lean `IsBirational`, `Compatible`, `IsMarking`, closure lemmas | Agree |
| 6.3 | RES/Atlas/CoxSystem.lean `CoxEnvelope` (ten fields); RES/Atlas/CoxEnvelope.lean `exists_coxEnvelope` | The six bullets carry the ten fields |
| 6.4 | `CoxCenter`; RES/Atlas/HomogeneousCenter.lean `exists_coxCenter` | The source's field has an exponent chosen per S; its proof gives the uniform n + 1, as the README states |
| 6.5 | RES/Atlas/CenterDescent.lean `CenterComparison`, `exists_patch`, `CoxCenter.resolves` | The lift, its minimality clause and the retraction agree |
| 6.6 | RES/Atlas/ResolvingCenter.lean `exists_resolving_center`; RES/Atlas/NormalCenter.lean `integrallyClosed_large_pow`, `exists_normal_center` | Source applies its affine theorem where the README assumes GAR_k; exponent m + 1 ≥ 1 there, max(1, max N_i) here |
| 8.1 | RES/Principalization.lean `exists_principalizing_blowup` | Same hypotheses and three conclusions |
| 9.2 | FFR/Spec.lean `Available`; FFR/Blowup.lean `projective_of_blowup` | (R₀)_k is one instance of the class, in universe 0 there |
| 10.3 | FFR/Relative.lean `projective_closure`, `relative_modification`, `relative_model`, `smooth_model` | Agree; flat, quasi-compact monomorphism kept |
| 10.4 | FFR/Field.lean `compactify`, `projective_field_model`, `field_model`; FFR/Compactify.lean `lift_valuation` | Agree; essential finite type and valuation domain kept |

Jan16, Definition 4.18 (extraction lines 1889–1897; the printed page number 39 stands before the two clauses, which are on page 40): both clauses as in 10.5. No locator is flagged as unverified by the author.

### Adversarial pass

k is any field unless a row says otherwise.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 1.1 | R = k[x,y]_(x,y) → R′ = k[x]_(x), y ↦ 0; an idempotent ψ with ψ(x) = y; cusp | (x²)R′ extends to (x²): exponent equation 2·1 = 2. ψ(x) = y forces ψ(y) = y, ψ(xy) = y², not an associate of xy, so (xy) is not extended. Cusp: m′R = (t²), dim m′/m′² = 2 | Holds; retraction needed |
| 2.1 | (x², y²) at the origin and at (1, 0); (x, y)ⁿ | (xy)² ∈ I², xy ∉ I at the origin; at (1, 0) the stalk is the unit ideal. Order argument gives ord f ≥ n | Every stalk is needed; Checks true |
| 2.3 | y² = x^p − t over 𝔽_p(t), p odd; cusp, n = 2 | m = (y) at y = 0, both partials vanish. (t², t³)² = (t⁴, t⁵, t⁶) ∋ t⁷ = t⁴·t³: all orders ≥ 4 | (R)_k fails over this imperfect field; cusp witness holds |
| 3.1 | R = k[x]_(x), M = span{x, x²}, N = span{x⁻¹}; R = k[x], M = span{x, x²+1} | R·MN = R, R·M = Rx, R·N = Rx⁻¹. Non-local: R·M = R, ax + b(x²+1) constant only for a = b = 0 | (a), (b) hold; locality needed |
| 3.2 | k[x] ⊆ k[x]_(x), k(x); k[t², t³] ⊆ k[t]_(t) | 𝔭 = (x), resp. 0, A_𝔭 = R. Cusp: t ∉ A_𝔭. m_k(x) ∩ k[x]_(x) = 0 ≠ (x) | (a), (b) hold |
| 5.1 | J = {1}, B = k[x·t]; J = ∅; (x + y²) | B_d = k·x^d t^d; the term x·t² ∉ B. One degree, P₀ = A. Component x ∉ (x + y²) | Holds |
| 6.1 | ℙ¹; B = k[x], M = (x), N = (x²) | Both members of (x·k[x], k[x⁻¹]) extend to k[x, x⁻¹]. R·M ≠ R·N only at k[x]_(x) | (a), (c) hold |
| 6.2, 6.3 | ℙ¹ with marking (x·k[x], k[y]), y = x⁻¹ | D₀₁ = x·k[x], F₀₁ = x⁻¹k[x], D₁₀ = y·k[y], F₁₀ = x·k[y] ∋ 1; products x·k[x] = a₀ and k[y] = a₁; k[x] ∩ x·k[y] = span{1, x} generates A₀; in R₁, x = (x·t₀′)/t₀′ once t₀′ is inverted | System and chart recovery as stated |
| 6.3 | One chart; clearing | B = A[a·t_∗][t₀, t₀′], S·b = S·ε(a) when t₀′ is a unit; xⁿ ∈ (x²) iff n ≥ 2 | Holds |
| 6.4 | A = k[x], a = D = (x); H = B·(x·t_∗), n = 1; H = B, n = 0 | I = (x)·(x) = (x²) and S·ε(D)²·H = S·x²; I = D | Formula with n + 1 holds |
| 6.5 | R = k[x]_(x), g_∗ = x, lift S | u = x·(x t_∗), v = x t_∗: u/v = x = u(1)/v(1). I = (x²): a unit at k[x]_(x−1) and not at R, like a | (a)–(c) hold |
| 6.6 | Bounds (0, 3); exponent 0 | d = 3, dn ≥ 3. I⁰ = k, A·I⁰ = A: support lost | d ≥ 1 needed |
| 8.1 | Node y² = x²(x + 1), char ≠ 2, a = (x, y) | With t = y/x: a·k[t] = (t² − 1), a parameter at t = ±1; (x, y)ⁿ is an ideal of k[t], hence integrally closed | Holds with I = a |
| 8.2 | a = (x, y), B = {(x, y²)}, {(x)} | c = (x², xy, xy², y³), V(c) = {0}; c = (x², xy), V(c) = V(x) | Hypothesis V(b) ⊆ V(a) needed |
| 9.2 | Smooth X, U = X; cuspidal cubic | a = O_X, I = O_X, Y = X. Blow-up of the cusp point is ℙ¹, a·O = (t²) | Holds |
| 10.2 | Z = ℙ¹, j the generic point; squaring on 𝔸¹ | Local ring k(t) on both sides. x ↦ x² is flat of rank 2, not an isomorphism at 0 | Monomorphism needed |
| 10.3 | 𝔸¹ ∖ {0} → 𝔸¹ pulled back to 0; u = id | Image 𝔸¹ pulls back to a point, the pulled-back source is ∅. Z = X | Flatness needed |
| 10.4 | K = k(t); cusp over k[[t]] | A = k[t], X̄ = ℙ¹ = Y. t ↦ (t², t³) lifts by t ↦ t; (f, [1 : t]) is a closed immersion into X × ℙ¹ | Holds |
| 10.5 | 𝔸¹, 𝔾_m, Spec k, ∅ | Boundaries {∞}, {0, ∞}, ∅, ∅ | Holds |
| Unit §10.4 | Quadric cone xz = y², M = A + A·(x/y) | (A : M) = (y) : x = (y, z), since A/(y) = k[x, z]/(xz) has ann(x) = (z); not principal | Factoriality needed |
| Unit §2.6 (b) | A[M/g] ⊆ R, S·M = S·h | g/h ∈ S, h/g ∈ R, so g/h is a unit of R, hence of S | Holds |
| Unit §6.9 | (x², y²), d = 1 | x·y integral, (xy)² ∈ I², xy ∉ I; chart k[x, y, y²/x²] ∌ y/x | Normal charts needed |

### Pinned declarations

All 75 backticked library names of the README resolve at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c). Signatures opened for their hypotheses: `TauCeti.formallySmooth_of_isRegularLocalRing` (`TauCeti/RingTheory/RegularLocalRing/Smooth.lean`: essentially of finite type, formally smooth residue field), `TauCeti.IsRegularLocalRing.of_formallySmooth` (`TauCeti/RingTheory/Smooth/Regular.lean`: regular base, essentially of finite type), `isRegularLocalRing_stalk_of_smooth`, `mem_smoothLocus_of_isRegularLocalRing_stalk`, `smooth_of_isRegularLocalRing_stalk` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`: perfect field, locally of finite type), `isIntegral_blowup` (support ≠ ⊤), `isProjectiveOver_blowup` (`TauCeti/AlgebraicGeometry/Blowup/Ample.lean`: blow-up morphism proper), `stalkIdeal_eq_bot_iff` (integral X), `IsProjectiveOver.sigma`, `IsSNCSupport`, `SNCData`, `SNCData.IsTransverse` (`TauCeti/AlgebraicGeometry/NormalCrossings/`), `Algebra.FormallySmooth.of_split`, `Algebra.FormallySmooth.of_perfectField`, `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`. Each is used within its hypotheses.

### Supplier citations and order

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §4.26 | planned unit, stated in the design; next free id (Layer 4 ends at §4.25) | yes | monomial ideals, (a) |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integral closure of an ideal |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | localisation, local criterion |
| 2.3 | SchemeAndStackFoundations §4.26 | planned unit | yes | SNC(D, M) |
| 3.4 | SchemeAndStackFoundations §4.26 | planned unit | yes | monomial ideals |
| 3.4 | LocalUniformization §2.6 | planned unit; next free id (Layer 2 ends at §2.5) | yes | blow-up points, charts |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | planned unit; next free id (Layer 10 ends at §10.3) | yes | (a), (b); see C06 |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | planned unit; next free id (Layer 6 ends at §6.7) | yes | (b) |
| 6.5 | LocalUniformization §2.6 | planned unit | yes | (d) |
| 6.6 | LocalUniformization §2.6 | planned unit | yes | (b), (c) |
| 6.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | planned unit, after the planned §6.8 | yes | (b) |
| 7.1 | LocalUniformization §0.5 | planned unit; next free id (Layer 0 ends at §0.4) | yes | (a)–(c) |
| 7.2 | LocalUniformization §0.5 | planned unit | yes | (c) |
| 7.3 | LocalUniformization §0.5 | planned unit | yes | (b) |
| 7.3 | LocalUniformization §2.6 | planned unit | yes | definition, (b) |
| 8.1 | SchemeAndStackFoundations §4.26 | planned unit | yes | monomial stalks |
| 8.1 | LocalUniformization §0.5 | planned unit | yes | (c) |
| 8.1 | LocalUniformization §2.6 | planned unit | yes | (d) |
| 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | localisation |
| 8.2 | SchemeAndStackFoundations §4.26 | planned unit | yes | (c) |
| 9.2 | StableReduction §2.9 | planned unit; next free id (Layer 2 ends at §2.8) | yes | (a), (c), (d) |
| 10.2 | SchemeAndStackFoundations §0.32 | planned unit; next free id on main; C01 | yes | local rings |
| 10.2 | StableReduction §2.9 | planned unit | yes | definition |
| 10.3 | StableReduction §2.9 | planned unit | yes | (b), (c) |
| 10.4 | StableReduction §2.9 | planned unit | yes | (b), (c) |
| 10.5 | SchemeAndStackFoundations §4.26 | planned unit | yes | (b) |
| 10.5 | StableReduction §2.9 | planned unit | yes | definition |
| unit §4.26 | SchemeAndStackFoundations §4.17 | main, line 8487 | yes | `SNCData`, transversality |
| unit §0.5 | LocalUniformization §0.1 | main, line 134 | yes | domination |
| unit §2.6 | LocalUniformization §2.1 | main, line 387 | yes | local blow-ups |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main, line 320 | yes | multi-Rees algebras of ideals |
| unit §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | integral dependence |
| unit §2.9 | StableReduction §2.5 | main, line 477 | yes | projective morphisms, relative Proj |

The four suppliers are active roadmaps on main, all earlier in the merge order; none is on the list of roadmaps never to be cited. The eight units are general statements in their supplier's subject (K3SurfacesAndSymplecticBoundedness already distinguishes H-projective from projective in what it takes from StableReduction, line 1318, without stating the notion). They carry no record line, and their locators are those the README gives.

Dependency check:

```text
candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
```

Section check: 24 lines, no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Each has the form

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:52: SchemeAndStackFoundations §4.26: not in the README
```

at lines 52, 142, 240 (twice), 352, 387, 446, 475 (twice), 512, 531, 552 (twice), 587 (three times), 609, 648, 685 (twice), 706, 729 and 758 (twice), and names one of the eight planned ids (§§0.32 and 4.26; §§0.5 and 2.6; §§6.8, 6.9 and 10.4; §2.9) and nothing else.

Every internal reference was compared with its Needs line: one omission (C02). A reference to 2.3 in 3.4 and 8.1 is in Checks only. Every cross-roadmap citation on a Needs line or in a Dependencies paragraph carries the roadmap's full name and a section sign.

### Duplication and ownership

Searched by object on main and at the open heads: H-projective morphisms, flat monomorphisms, log resolution, blow-up points, birational atlases, monomial ideals in parameters, integrally closed ideal sheaves, multi-Rees algebras, centres on schemes, principalisation. No other roadmap states the graded common-field reduction, the units, or (R)_k without a bound on the dimension. ResolutionOfSingularitiesCharacteristicZero §§6.1 and 6.2, AdicCoefficientsAndComparisonsPartII §§0.11 and 0.12, LogicAndDefinabilityInNumberTheoryPartII §1.3b and SchemeAndStackFoundations §4.19 exist as the Scope section cites them, and LogicAndDefinabilityInNumberTheoryPartII's Conventions (line 26) state RS(𝔽₂) with both clauses of 10.5. In the pinned libraries the only shared object found is the colon of C06. No open pull request changes this roadmap or drops an id it cites. Ownership against the open pull requests was checked through the search of their heads.

Overlap check: read NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations (main and #4629), LocalUniformization, WeightedBlowUps, NashBlowups; nothing shared (the id §0.32 of SchemeAndStackFoundations is claimed twice for different subjects, C01).

### Headline theorems and downstream use

Headlines, from the Summary: GAR_k ⇒ (R)_k (8.2); (R)_k ⇒ (R₀)_k (9.2); the consequences 10.2–10.4 of (R₀)_k and 10.5 of (R)_k. Each is stated in its section with the Summary's hypotheses. A design has no `Suggested.lean`: there is nothing to probe for padding, and Conventions (lines 35–40) lists what the Lean file will state, on native carriers.

Statements taken: the reduction (Summary and the planned Part II), resolution by projective modifications (Summary), and (RS)_k (the hypothesis of LogicAndDefinabilityInNumberTheoryPartII).

Downstream use: GAR_k ⇒ (R)_k, 8 clauses: perfect k → Conventions, 3.4; X integral, separated, of finite type → 2.3, 7.1; a ≠ 0 regular off V(a), finite B inside V(a) → 2.3, 8.2 step 1; GAR_k → 5.2 (with 3.4, 5.1); I with V(I) = V(a) → 6.6, 7.2, 8.1; blow-up proper, integral, isomorphism off V(a) → 2.2 and Tau Ceti's blow-up declarations; Y smooth with SNC boundary and monomial marks → 8.1, 8.2, planned SchemeAndStackFoundations §4.26, `smooth_of_isRegularLocalRing_stalk`; Iⁿ integrally closed → 2.1, 6.6, planned IntegralClosureOfIdealsAndReductionsPartII §6.9.

Downstream use: (R)_k ⇒ (R₀)_k, 5 clauses: X integral, projective over k → `IsProjectiveOver`, planned StableReduction §2.9 (c); U nonempty, smooth → `isRegularLocalRing_stalk_of_smooth`; Y integral, smooth → 2.3; f dominant, isomorphism over U → 2.3; f H-projective → `isProjectiveOver_blowup`, planned StableReduction §2.9 (c), (d).

Downstream use: (RS)_k given (R)_k, 4 clauses: integral proper X has a proper birational smooth modification → 10.5 step 4, 2.3; affine smooth U of finite type → 10.5 step 5 (finitely many integral pieces); smooth projective compactification → 10.5 (a), `IsProjectiveOver.sigma`; boundary a strict normal crossings support → planned SchemeAndStackFoundations §4.26 (b), `IsSNCSupport`.

### Completeness, wording and arrangement

Every target has its hypotheses, a locator, a Needs line and a route; every layer has Examples and Dependencies. Every Check was evaluated and is true, and each separates the statement from a named wrong variant. No machine path, pull-request number or process word occurs in the README or the plan.

Wording: besides the fifteen sampled statements I set six passages beside the source (the Summary beside the docstring of `SupportedLogResolution`; the condition SNC beside that of `SimpleNormalCrossingsWithMonomials`; 6.2 beside `CoxSystem`; the openings of Layers 3 and 6 beside the module texts of RES/Graded/Basic.lean and RES/Atlas/Basic.lean; 10.5 beside Jan16 Definition 4.18). Shared: formulas, field lists that the mathematics forces, and the wording "proper birational morphism".

Arrangement: OAI26lib has a module tree, not a table of contents. Sections 6.1–6.6, 7.1–7.3 and 8.1–8.2 each match one or two modules, in orders their Needs lines force (6.2 needs 6.1, 6.3 needs 6.2, and so on to 6.6; 7.2 needs 7.1, 7.3 needs 7.2; 8.1 needs 6.6 and 7.1–7.3). The scopes differ: the subjects of LA/MonomialIdeal.lean, BL/LocalRings.lean, RES/Atlas/PolarIdeals.lean, RES/NormalCrossings.lean and GEO/Proj/Defs.lean go to four suppliers, 2.2 compares with Tau Ceti's blow-up, and 10.5 adds the boundary clause and Jannsen's hypothesis. No layer is named after a module, and the README does not say it follows the source.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). A design has no `Suggested.lean`, so nothing was built and no one-tactic probe was run.
- The Stacks Project tags cited for the planned StableReduction §2.9 were not reopened this round; they are outside the sample, and the previous round read them with their printed page.
- OAI26lib was read as text; whether its proofs compile was not checked, and nothing here depends on it.
- The venue of Jan16 (Annals of Mathematics 183, 2016) is taken from the manifest; only the arXiv text was read.

Automatic checks set aside as false positives: the 24 unresolved lines of the section check, which are the citations of the eight planned supplier sections at the ids they take on main; and the lead that #4629 must merge first for SchemeAndStackFoundations §0.32, which matches the number only (C01).

## Source issues

- none

## For the human reviewers

- Rounds 4 to 7 held the eight planned supplier sections as a blocking finding; this review accepts them as stated units to be written into the suppliers at the package stage. A maintainer may wish to confirm that reading.
- Licence: the plan's proposed names follow OAI26lib's declaration names (for example `IsMonomial.of_retract`); the library is Apache-2.0 per the manifest. Whether the later Lean file needs an attribution is a human's call.
- Authorship: the cited works are by OpenAI, U. Jannsen and the Stacks Project authors; none matches the submitting account.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e1c6b36c88b6a7afba07a1aa76c0cc00bbfe4803", "job": "REV-DESIGN-ResolutionInPositiveCharacteristic~8", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
