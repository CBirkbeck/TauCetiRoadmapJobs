<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41657#issuecomment-7922264711 -->
Review (codex) of 52ae167

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, OAI26lib, including the sampled definitions and statements and the semilinear and local p-basis additions; no copied nonmathematical passage established. Largest share OAI26lib, all external-source citations, 34 key occurrences including conventions and bibliography. Its module organization, rather than a book contents page, was compared: the dependency edges 3.3→5.3, 4.7→5.5, and 5.5→6.2→7.3 explain the principal order; no independent source-arrangement defect established.

**Research link:** OpenAI (2026), OAI26lib G/AffineResolution.lean, composes the anchored presentation, ample presentation and resolving-centre results in its graded affine resolution argument. The README connects this supplier chain to log resolution and the named arithmetic consumers; no independent proof of those arithmetic goals is claimed here.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematics collection carrying these definitions and composed headline. The subject is algebraic geometry; valuation rings, regular local rings and Frobenius provide contact with the pins. The decision covers the unrefereed formal collection's publication and importance tests.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Refinement does not preserve inactivity of auxiliary axes.

   The API of §4.2 would let an implementer apply the inactive-set inclusion beyond its valid domain. In `packages/ResolutionInPositiveCharacteristicPartV/design/README.md`, line 610, it says “every index inactive at x for F′ is inactive for F”; `design/plan.json`, line 207, repeats the unrestricted assertion. Section 4.1 explicitly includes the axes among the indices. Take X and J singleton, Γ = ℚ, T = T′ = {1,2}, v(j) = 0 and deg_j = deg′_j = (0,0). Give F radii (1,0) and F′ radii (0,1). Both have bounds and F′ refines F: both weights are 0, the zero-radius implication has false antecedent, and every character condition holds. Axis 2 is inactive in F′ (value 0, weight 1), but active in F (value and weight 0). Thus the asserted implication is false even with identical axis sets.

   Restrict that sentence, and its plan API entry, to “every j ∈ J inactive …”. This is exactly the contrapositive of §4.2(b), line 605, proved by v ≤ w′ ≤ w. On the example J is active in both frames, so the corrected assertion holds. OAI26lib, G/Cox/Frame.lean, Refines (extraction lines 78–84) compares weights on J and imposes no coordinatewise implication on axis radii. The repaired §5.5 route uses only J and needs no change. This is a remaining instance of the index-domain issue examined in the previous subdivision and refinement repairs, not a retraction of those repairs.

**Summary.** The previous mathematical repairs hold, and the supplier package confirms the disputed §3.3 citation. One unrestricted assertion about inactive indices remains false: refinement preserves the relevant implication on J, not on auxiliary axes. There are two small locator corrections and no format notes.

## C01 — The subdivision definition is in Cox/Ray.lean.

The locator in §4.3, README line 636, and the corresponding plan locator put `Subdivision` in G/Cox/Subdivision.lean. Its structure and all six fields are in G/Cox/Ray.lean, extraction lines 118–126. Move that declaration to the Ray.lean part of the locator; retain `exists_subdivision` and `refinesComparisons` under Subdivision.lean. Both files are already cited, and the repaired definition agrees with the structure.

## C02 — The local-ring p-basis statement has its own source declaration.

The proposed DerivedDeRhamCohomology §0.27(c), in the supplier contracts and the plan's addition text, permits local rings without a domain hypothesis but lists `isPBasis_of_isPSpanning`. OAI26lib, FR/RegularLocalRing.lean, lines 152–153, gives that declaration an `IsDomain R` hypothesis; lines 169–173 give the advertised local-ring version as `isPBasis_of_isPSpanning_local`, first deriving regularity and hence a domain. Add the latter declaration to this locator. Keep the former for §7.3, whose rings are subalgebras of a field. No mathematical statement needs narrowing.

## Previous findings and repairs

The previous report numbered its findings F01–F07. Each was checked independently against the repaired text.

| Previous item | Disposition | Repaired passage and verification |
|---|---|---|
| F01, supplier numbering | dispute upheld; settled | Conventions: “§3.3, smoothness off a subspace, resolving, and regularity.” Opened `packages/ResolutionInPositiveCharacteristic/README.md` at the package head f12922e: §3.1 starts at 169, §3.2 at 202, §3.3 at 227. Lines 233–238 give both resolving clauses. The earlier design's §3.4 is not the package numbering. |
| F02, unit boundary | repaired | §1.2: “It is the unit ideal when some mark is a unit of A. The converse can fail when A is not local.” The new local criterion and {t,1−t} Check agree: (t,1−t) = A, neither polynomial is a unit, but at each prime at least one becomes a unit. |
| F03, subdivision indices | repaired | §4.3: “every old index active for F′ was active for F.” With zero old radius, new radii are (0,0); the old axis stays active and the new star is allowed. Ray.lean's `embedIndex` restriction agrees. |
| F04, orthogonality Check | repaired | §3.2: “h_c … for c ∈ k^×”. For c ≠ 0, h_c(t−c) = −1 < 0; for c = 0, h_0(1+t) = 0 = max(0,−1). |
| F05, active-set direction | repaired | §5.5: “The indices inactive for the new frame are among them”. Here the exponents and indices belong to J. For the identity refinement, both inactive sets are {j₁}; admissibility and the scalar inequality are correctly taken in F₀. R01 concerns the broader API elsewhere. |
| F06, Archimedean order | repaired | §1.3: “the term of the smallest class dominates”. In lexicographic ℤ², (1,0) dominates every multiple of (0,1); ε dominates every real multiple of ε². The embedding uses positive powers beginning at ε. |
| F07, ownership records | repaired for design; alternate repair accepted | The plan supplies full units for “PurityForFlatCohomology §5.11” and “DerivedDeRhamCohomology §0.27”, with prerequisites. Vocabulary entries specify “this roadmap's own sections”. No prerequisite retains a gap token. The repair's explanation that the package stage creates additions files is consistent with the design-only deliverable; this is not re-raised. |

Previous C01, C02 and N01 are repaired: the subdivision Check says “zero coordinate remainders”; the common-maximum API says “scalar multiples of parameters”; the empty-point index pair is explicitly (0,0). The additional §6.2 repair uses the argument on the finite generating set rather than incorrectly selecting a generator merely from its span.

## Verified sound

Read the 29 numbered targets and the two proposed supplier units. The unchanged computed cases from the previous review were used as permitted; the repaired statements, the seeded sample and the index-domain pattern were recomputed below. No route-specific prime restriction, computational algorithm, copied source passage or re-planning of a roadmap on main was established. The design has no Suggested.lean: padding, signature elaboration, binder retention and import probes do not apply at this stage. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No Lean process was launched.

The headline results are §4.7 (ample refinement), §§5.4–5.5 (anchored and ample presentations), and §§7.2–7.4 (Frobenius generation and the resolving centre). The package must test their statability against the pins; no substitute signature is approved by this design review.

### Source sample

All fifteen sampled targets were checked against OAI26lib at commit 25d68c0. These are source-code declaration locators, not numbered theorems with printed pages. The cached companion files were readable. No separate unverified locator was flagged in the design. Values in the following source references are extraction line numbers, used only in this report.

| Target | Locator opened | Result |
|---|---|---|
| 1.1 | G/Weight/Basic.lean, Weight, 36–52 | Real-valued weight, leading map and coefficient axioms match; finite decomposition is required on A only. |
| 1.2 | G/MarkedAlgebra/Basic.lean, MarkedAlgebra, 39–54 | Finite type, fraction ring, nonzero homogeneous generators, nonempty marks and smooth-off premise match. |
| 1.4 | G/MarkedAlgebra/Tilt.lean, tilt, 86–104 and le_weight | Leading-part correction and restriction of the comparison to A agree. |
| 2.1 | S/CartierFrame/Basic.lean, 29–47; Denominators.lean, IsDenominator, 35–46; FR/PBasis.lean, coeff | Coordinates, nonzero denominator, orthogonality and coefficient convention agree. |
| 3.2 | S/CartierFrame/Adaptation.lean, exists_spanning_set_of_semilinear, 31–89; exists_adapted_spanning_set, 98–107 | Source fixes Γ in the signature, but its pool and chosen bases depend only on the semilinear system. The stronger uniform quantifier is supported by this construction. |
| 4.2 | G/Cox/Frame.lean, Refines, 78–84; RefinesComparisons, 121–124 | Definitions match; R01 isolates the unsupported API extension to axes. |
| 4.3 | G/Cox/Ray.lean, Subdivision, 118–126; G/Cox/Subdivision.lean, exists_subdivision and refinesComparisons | Old-index correction matches. C01 corrects only the file locator. |
| 4.7 | G/Cox/Refinement.lean, Frame.exists_ample_refinement, 100–119 | Finite J, axes and D; bounds and anchoring; all three conclusions agree. The two minimizations are existence arguments. |
| 5.4 | G/ValuationFamily/ScalarPresentation.lean, 66–83, 146–149 | Ideal values give radii −b/N; finite cover supplies both required inputs. |
| 5.5 | G/Center/AmplePresentation.lean, exists_of_anchored, 56–98 | Line 69 retains presentation P; lines 89–98 establish admissibility over the old frame, as repaired. |
| 6.1 | G/Center/AmplePresentation.lean, value_monomial_pair, 176–201; dot_zero_iff, 203–214 | Equality requires support on the active set; strict negativity of θ and nonnegative radii give the zero criterion. |
| 7.1 | G/Center/AmplePresentation.lean, exists_cartierExpansion, 271–277 and its preceding construction | P is Y together with all axes; axis exponents correct the character without changing the monomial. |
| 7.2 | G/Center/FrobeniusGenerators.lean, exists_frobenius_generators, 240–253 | Locality, saturation and Cartier expansion are present; Q contains P minus the active set and satisfies the cardinal bound. |
| 7.3 | G/Center/Resolution.lean, formallySmooth_and_isMonomial, 131–164; resolves_boundary, 168–177 | Essential finite type is used for blow-up points. The small p-spanning family and boundary factorization give the asserted result. |
| 7.4 | G/AffineResolution.lean, affine_resolution, 64–73 | Lines 69–71 compose anchored presentation, ample presentation and resolves_boundary. The design correctly claims no separate source declaration for this composition. |

Also read the semilinear equivariant-map, saturated-subspace and chain statements (LA/Semilinear.lean, 38–42, 93–96, 190–196), the strong p-basis definition (FR/PBasis.lean, 107–122), formal smoothness (FR/Etale.lean, 115–123), and the domain/local distinction (FR/RegularLocalRing.lean, 152–173). They support the proposed units, with C02's locator correction.

### Adversarial values

Passing examples below are tests of the instances, not proofs of universal claims. The table covers the sample, headline results and R01; supplementary unchanged cases retain the computed values established in round 1.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weight | k[t], 1+t; trivial weight | degree components t and 1; lead=t; W(1)=0<1; trivial lead(1+t)=1+t | passes | none |
| 1.2 boundary | marks {t,1−t}; localize at (t) | global ideal=A although both unit predicates false; locally 1−t is a unit and ideal=R | repaired | none |
| 1.3 domination | rank two | x(s/t^m)=−ε+mε²<0; x(t)=−ε²<0; units have value 0 | repaired ordering | none |
| 1.4 tilt | t and 1/t | 1−δ≤1; −1+δ>−1 | correctly restricts bound to A | none |
| 2.1 frame | cusp, p=3 | C₀(t³)=t∉A; t²C₀(t³)=t³∈A | denominator needed | none |
| 2.2 common maxima | parameter 2, scalar −1/2 | equal pair (2,2) becomes (−1,−1) | passes | none |
| 2.3 family | marked line, t³ | g(t³)=−3δ, tilt(t³)=−3δ≤0; at δ=0 both 0 | passes | none |
| 2.4 ideal values | same line | N=1, b={t³}, b′={1}; b−b′=−3δ=r(t³) | passes | none |
| 3.1 filtration | p=2, B=0 | C₀(t⁴)=t²; degree 4 maps to degree 2 | passes | none |
| 3.2 spanning | c=1 versus c=0 | h₁(t−1)=−1<max(0,0)=0; h₀(1+t)=0=max(0,−1) | repaired | none |
| 3.3 monomials | p=2, N=0,1,2 | q=2,2,4 ≤ 2,4,6; exponents 0; 0,1; 0,1,2 | passes | none |
| 4.1 bounds | one-axis anchored frame | weights 0,−δ; values 0,−δ; active set {j₀,m} | passes | none |
| 4.2 inactive API | radii (1,0) → (0,1), zero coordinate characters | J weights 0=0; axis 2 value 0, weight 0→1; inactive false→true | fails | R01 |
| 4.2 comparison direction | deg=(−1,−1), halve radii | weight −2→−1; −1≤−2 false | negative control passes | none |
| 4.3 subdivision | zero radius, q=1; index-two example | new radii (0,0); old axis active both times. Second: radii (0,0,2), weights −2,0 unchanged | repaired | C01 locator |
| 4.4 conflict | δ=(−1,2), radii (1,1) | dot=1; r=(2,1), s=1/2; new radii (0,1/2,1/2), conflict 1→0 | passes | none |
| 4.5 ampleness | active characters (−1,−1),(1,−1) | determinant 2; e₁ not in lattice; no lift of e₁ | full lattice needed | none |
| 4.6 index | index-two example; X empty | indices 2→1, pairs (2,1)→(1,1); empty pair (0,0) | repaired convention | none |
| 4.7 refinement headline | anchored one-axis, D empty | θ=−1; active character −1 generates ℤ; weights unchanged | passes | none |
| 5.1 compatibility | z=(1,t,t), radii δ | characters 0,0,−1; weights 0,0,−δ; mark value −δ | passes | none |
| 5.2 bounds | Y={m}, D={0,e_m} | expansions 1,t,t; exponent weights 0,−δ,−δ ≤ 0,0,−δ | passes | none |
| 5.3 scalar bounds | line frame t,d=1 | residual values on Z={1,t}: 0,−δ; finite D={0,e_m} | passes | none |
| 5.4 anchored presentation | N=1, b={t}, b′={1} | radii δ,0; character e_b′−e_b has weight −δ=r(t) | passes | none |
| 5.5 repaired proof | identity refinement of line frame | inactive J={j₁} on both sides; a=e_m; (e_j₁−a)·w₀=δ≥0 | passes | none |
| 6.1 equality criterion | z^(e_j₁+e_m)=t², δ>0 | −2δ<−δ; pivot t gives −δ=θ·ρ | passes both equality tests | none |
| 6.2 centre and generator | line at origin; generators t+t²,t | C=(t); t+t²=t(1+t) with unit 1+t; both generate; boundary and C nonunits | repaired argument | none |
| 7.1 characters | line at origin | P={m,τ}, size 2=1+1; char(e_m+e_τ)=−1+1=0 | passes | none |
| 7.2 generators | same point | B={m}, Q={τ}; size 1+1=2; u′_τ=t; R=R^p[t] | passes | none |
| 7.3 smooth/monomial | perfect k, k[t]_(t) | p-basis {t}; embdim=1=trdeg; boundary (t); imperfect k leaves s outside R^p[t] | passes | none |
| 7.4 resolving | marked line; marks {1} | S={t}, C=(t)≠0; for {1}, depth=0, boundary=R and C a unit | passes | none |
| local p-basis unit | cusp; dual numbers | cusp derivation dimension 2>1=trdeg; in k[ε]/ε², ε^p=0 so coefficient map is not injective | excludes wrong smooth model | C02 locator |
| semilinear unit | Frobenius on F̄_p², p=2,3 | fixed lines p+1 plus 0,E: totals 5,6; identity over infinite k gives infinitely many lines | finite fixed field needed | none |

### Suppliers and ownership

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ResolutionInPositiveCharacteristic §3.1 | package f12922e:169 | yes | span vocabulary |
| Conventions | ResolutionInPositiveCharacteristic §3.2 | package:202 | yes | localization and domination |
| Conventions | ResolutionInPositiveCharacteristic §3.3 | package:227 | yes | dispute settled |
| Conventions | LocalUniformization §2.6 | base package supplier contracts | yes, proposed addition | not yet in main supplier |
| Conventions | SchemeAndStackFoundations §4.26 | base package supplier contracts | yes, proposed addition | not yet in main supplier |
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | package:169 | yes | argument applies to the actual generators |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | package:227 | yes | smooth-off and resolving |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main:1285 | yes | arbitrary-rank Abhyankar inequality, trivial base allowed |
| 2.1 | DerivedDeRhamCohomology §0.23 | main:296 | yes | field p-bases and differentials |
| 3.2 | PurityForFlatCohomology Layer 5 / §5.11 | full proposed unit in plan | yes | §5.10 is last on main; §5.6 is a different Katz theorem |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.1 | main:450 | yes | lattice multiplicity and box points |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.2 | main:486 | yes | replacement-generator index, primitive qualification retained |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | package:169 | yes | local principal spans |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | package:227 | yes | blow-up points |
| 6.2 | LocalUniformization Layer 2 / §2.6 | base package proposed unit | yes | minimality and chart description |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | package:227 | yes | both resolving clauses |
| 7.3 | LocalUniformization Layer 2 / §2.6 | base package proposed unit | yes | essential finite type of points |
| 7.3 | SchemeAndStackFoundations Layer 4 / §4.26 | base package proposed unit | yes | monomiality and independent cotangent classes |
| 7.3 | DerivedDeRhamCohomology Layer 0 / §0.27 | full proposed unit in plan | yes | §0.26 is last on main; C02 |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | package:227 | yes | resolving |
| proposed §0.27 | DerivedDeRhamCohomology §0.23 | main:296 | yes | field p-basis criterion; regularity is the addition's work |

The base package's supplier contracts explicitly state the two additional sections it owns; this review does not mistake those for completed main sections. The two additions owned by this design likewise remain package work. No gap is being accepted as an unspecified future contract.

Library declarations opened at the pins include `LocalSubring.exists_le_valuationSubring`, Mathlib/RingTheory/Valuation/LocalSubring.lean:115; `hahnEmbedding_isOrderedAddMonoid`, Mathlib/RingTheory/HahnSeries/HahnEmbedding.lean:58; `Hyperreal.archimedeanClassMk_epsilon_pos`, Mathlib/Analysis/Real/Hyperreal.lean:256; and `AddCommGroup.equiv_directSum_zmod_of_finite'`, Mathlib/GroupTheory/FiniteAbelian/Basic.lean:154. The Hahn theorem takes an ordered additive group; it does not supply finite rank, which is obtained from the cited Abhyankar inequality. The smallest nonzero Archimedean class dominates, as repaired.

`TauCeti.formallySmooth_of_isRegularLocalRing`, TauCeti/RingTheory/RegularLocalRing/Smooth.lean:118, requires essential finite type and formally smooth residue field. `TauCeti.IsRegularLocalRing.of_formallySmooth`, TauCeti/RingTheory/Smooth/Regular.lean:121, requires a regular base, locality and essential finite type. The supplier's perfect-field setting supplies these hypotheses; neither theorem is re-planned here.

The object search across main and open roadmaps distinguished Cartier operators and semilinear systems from crystalline filtrations, and saturated coordinate rings here from saturated log blow-ups. No competing owner of the arbitrary-point Cox-frame construction was found. The supplied overlap comparison reports no dropped cited id, conflicting revision or second copy; the available main tree contains no second copy of this roadmap.

Overlap check: read NormalizedLinksAndModelFunctions (open pull request 4796), AdicCoefficientsAndComparisonsPartII (now on main), LocalUniformization, ToroidalEmbeddings, ToroidalSemistableReduction; normalized real valuation links belong to the first, prime-controlled alterations and valuative spaces to the second, local blow-ups to LocalUniformization, toroidal monoids and modifications to ToroidalEmbeddings, semistable alterations to ToroidalSemistableReduction. The character frames over arbitrary point sets, Cartier bounds and saturated ample centres are owned here; the compared cone multiplicities are owned by ConeComplexesAndSubdivisions.

Dependency-order output:

```text
candidate: ResolutionInPositiveCharacteristicPartV is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 245 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1064: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1064: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1175: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1201: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
sections: 6 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: ample refinement (§4.7), 4 clauses: finite axes and bounds → §4.1; anchoring → §4.1; finite comparisons and preservation → §§4.2–4.4; ample degree → §§4.5–4.6. R01 does not affect the correctly restricted J implication used in this construction.

Downstream use: smooth monomial blow-up points (§7.3), 5 clauses: saturated point → §6.2; character expansion → §7.1; at most n Frobenius generators → §7.2; p-basis and smoothness → proposed DerivedDeRhamCohomology §0.27; boundary factorization and monomiality → §7.3 and the base's proposed SchemeAndStackFoundations §4.26.

Downstream use: resolving centre from finite cover (§7.4), 6 clauses: perfect prime-characteristic base → Conventions; marked algebra → §1.2; finite cover → §2.3; anchored then ample presentation → §§5.4–5.5; finite nonzero homogeneous centre → §6.2; support and smooth-monomial clauses → §7.3 and base package §3.3.

Filed text: 7 sections compared; departures: none. In the filed text, board issue 40705, §1 maps to §§4.1–4.2, 4.5, 5.1–5.2; §2 to §§3.1–3.3 and 5.3–5.4; §3 to §§4.3–4.6; §4 to §§4.7 and 5.5; §5 to §§6.1–6.2; §6 to §§7.1–7.3; §7 to §7.4. The statuses and conditional inputs remain. The repaired subdivision clause is corrected: F03, and the repaired vector-bound route is corrected: F05. The essential finite-type premises in §§5–6 follow from the marked-algebra hypotheses rather than being discarded. R01 concerns an added API sentence.

## Beyond the filed text

Layers 1–2 provide the shared vocabulary moved down from Part II; §1.3 supplies the finite-rank Hahn route to hyperreal domination; §3.2 chooses the spanning set independently of the value group. The line, cusp and lattice Checks and the expanded general supplier statements are additional material. Their ownership and the new inactive-axis counterexample were examined above.

Source independence: 20 passages compared with 1 source, OAI26lib, including the sampled definitions and statements and the semilinear and local p-basis additions; no copied nonmathematical passage established. Largest share OAI26lib, all external-source citations, 34 key occurrences including conventions and bibliography. Its module organization, rather than a book contents page, was compared: the dependency edges 3.3→5.3, 4.7→5.5, and 5.5→6.2→7.3 explain the principal order; no independent source-arrangement defect established.

Research link: OpenAI (2026), OAI26lib G/AffineResolution.lean, composes the anchored presentation, ample presentation and resolving-centre results in its graded affine resolution argument. The README connects this supplier chain to log resolution and the named arithmetic consumers; no independent proof of those arithmetic goals is claimed here.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematics collection carrying these definitions and composed headline. The subject is algebraic geometry; valuation rings, regular local rings and Frobenius provide contact with the pins. The decision covers the unrefereed formal collection's publication and importance tests.

## Not verifiable

- OAI26lib was read as text, not compiled or kernel-checked. Its source status does not establish compatibility with the pinned libraries.
- There is no Suggested.lean at the design stage. No claim is made about elaboration, headline statability, missing signatures or one-tactic padding in a future package.
- The supplied board-package index has no package entries. The base package was read at the explicit f12922e head identified by the repair; its latest head cannot be independently established from that empty index. The disputed section exists at the cited head, so absence from the local checkout is not evidence that it is missing.
- Library inspection was concentrated on the substantial dependencies listed above. This report does not certify every incidental backticked type name or every line of the external proofs.
- The arithmetic end-goal chain is retained as filed motivation; its distant arithmetic theorems were not re-reviewed.
- Automatic checks set aside as false positives: all six displayed UNRESOLVED lines say that the base roadmap has no name in the checker's searchable tree. The base package at f12922e has §3.1 and §3.3 with the required statements. This does not turn its proposed supplier additions into sections already on main.

## Source issues

- none

## For the human reviewers

- The source is the OpenAI formal collection, read as text. The manifest records Apache-2.0 provenance; this review did not independently audit the repository's licence history. No Lean source was copied into an acceptance file.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "52ae167642dad1fbe41f7b7ee322110ab17e5892", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
