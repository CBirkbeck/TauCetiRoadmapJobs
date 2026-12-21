<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41657#issuecomment-7920637090 -->
Review (codex) of 71e8898

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, OAI26lib; all external mathematical source citations refer to that work (34 occurrences of its key, including conventions and bibliography). Compared the sampled statements plus Weight, Compatible, Frobenius generation, regularity and semilinear finiteness with the source files and their section headings; no nonmathematical copied passage found. The library has no book-style contents: its module sequence is reorganized here into vocabulary, expansions, frame combinatorics, presentations, centre and regularity. Needs 3.3→5.3, 4.7→5.5, 5.5→6.2→7.3 force the principal order; no independent source-arrangement defect established.

**Research link:** OAI26lib (OpenAI, 2026), G/AffineResolution.lean, uses the anchored presentation, ample presentation and resolving-centre results consecutively in affine resolution. The README places this in the resolution chain toward divisor-class and function-field arithmetic statements. The connection is evidenced by the source composition and README motivation, not an independently verified arithmetic proof.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematics collection. Its Lean resolution modules carry the central notions and the composed headline. The field is algebraic geometry; valuation rings, hyperreals and regular local rings connect it to the pins. The decision supplies the published-mathematics and importance tests for this formal collection.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The resolving predicate is cited at a missing supplier section.

   The principal theorem cannot be followed through its stated supplier interface. In `packages/ResolutionInPositiveCharacteristicPartV/design/README.md`, lines 60, 146, 1061, 1172 and 1198, the reference is ResolutionInPositiveCharacteristic §3.3; its available design, `packages/ResolutionInPositiveCharacteristic/design/README.md`, instead goes from §3.2 at line 200 to §3.4 at line 224. Section 3.4 explicitly defines smoothness off a subspace and resolving, including both the support and smooth-monomial clauses. Section 3.3 is absent. This is actual numbering drift, independently of the section check's inability to find board designs.

   Replace the citations of that predicate by ResolutionInPositiveCharacteristic §3.4 throughout both README and plan. Keep §3.1 for spans and §3.2 for domination. This follows the same supplier's material rather than substituting another owner, and gives §7.4 precisely the two resolving clauses it needs.

2. **F02** (P2) A unit boundary need not contain a mark that is a unit of A.

   The API of §1.2, line 149, incorrectly turns a local-ring criterion into a global one. Take a perfect field k, A = k[t], K = k(t), the trivial weight, G = {1,t,1−t} and M = {t,1−t}. All marked-algebra conditions hold: the two marks are nonzero and homogeneous, and A is smooth. The boundary is (t,1−t) = A because t+(1−t)=1, while neither mark is a unit of k[t]. Thus the asserted equivalence has left side true and right side false.

   Keep the implication from a unit mark to a unit boundary. State the converse after extension to a local algebra R containing A: the extended boundary is the unit ideal exactly when some mark is a unit in R. At each localization of this example, t or 1−t is a unit, so the corrected criterion passes the same test. No locality restriction should be added to marked algebras themselves.

3. **F03** (P2) The final subdivision axiom must quantify only over old indices.

   The definition in §4.3, line 632, says that when the new axis ∗ is active, every index active for F′ was active for F. This includes ∗, which has no index in F, and prevents the intended subdivisions at zero radius. Take X a singleton, J empty, T a singleton, ρ=0, r=1 and q=1. The old axis is active and has positive remainder, so the preceding axiom forces ∗ active. The stated final axiom then asks that ∗ was active in the old frame. The intended new radii are (0,0), and both axes are active.

   Insert “old” before “index” in that last axiom and specify the inclusion J ⊔ T → J ⊔ (T ⊔ {∗}). OAI26lib, G/Cox/Ray.lean, Subdivision.active_of_star_mem_active (extraction lines 125–126), expressly restricts to indices in the image of embedIndex. The corrected definition admits the computed zero-radius subdivision. This also clarifies the corresponding wording carried from §3(a) of the filed text, board issue 40705.

4. **F04** (P2) The t-adic valuation is an exception to the claimed failure of orthogonality.

   The negative-control Check of §3.2, line 516, says that the frame (t) is orthogonal for none of h_c = −ord_(t−c), with c ranging over all of k. For c=0 it is orthogonal: the terms C_e(f)^p t^e have orders in distinct residue classes modulo p, so their minimum cannot cancel. For example, h_0(1+t)=0=max(0,−1). For c=1, by contrast, h_1(t−1)=−1 while max(h_1(t),h_1(1))=0.

   Restrict the non-orthogonality sentence and the indexing of the counterexample family to c∈k×. Over the infinite field assumed there this still gives infinitely many distinct lines k(t−c), so the argument against a uniform finite spanning set remains valid.

5. **F05** (P2) Refinement contains the old active set, rather than lying in the old inactive set.

   The route of §5.5, line 988, says that the new active set lies in the old inactive set. Even the identity refinement of §4.1's anchored frame contradicts this: its old and new active sets are both {j₀,m}, and neither of those indices is old-inactive. This is the wrong set relation in the step transferring scalar expansions to vector expansions.

   Replace that clause by “the new inactive set is contained in the old inactive set.” State admissibility and the nonnegative weight comparison using the old frame: these follow directly from the original scalar expansion. The source does exactly this in OAI26lib, G/Center/AmplePresentation.lean, exists_of_anchored (extraction lines 89–97): it separately transfers nonnegativity by the contrapositive of preservation of activity and forms the comparison for F. On the identity refinement the corrected inclusion is equality.

6. **F06** (P2) The smallest Mathlib Archimedean class dominates the finite Hahn expansion.

   The finite-rank route of §1.3, line 196, says that the largest Archimedean class dominates, although the next line uses Mathlib's ordering and sends increasing classes to successively smaller powers of ε. At the pin, `Mathlib/Analysis/Real/Hyperreal.lean`, lines 229–257, defines ε and proves its positivity and `0 < ArchimedeanClass.mk ε`. The class of 1 is 0; in 1+ε the term 1 dominates ε, although its class is smaller. Equivalently ε−ε²>0 is controlled by the ε term, not the ε² term.

   Change “largest” to “smallest,” and refer to the finitely many classes of nonzero elements (excluding the zero class at infinity). Keep the increasing enumeration and the map to ε^i: these agree with the Hahn order in `Mathlib/RingTheory/HahnSeries/HahnEmbedding.lean`, theorem hahnEmbedding_isOrderedAddMonoid, line 58. The rank-two Check then continues to give −ε+mε²<0.

7. **F07** (P2) The plan still schedules prerequisites as gaps after assigning their owners.

   An implementer cannot schedule the supplier additions or the local vocabulary from the plan's actual prerequisite edges. `packages/ResolutionInPositiveCharacteristicPartV/design/plan.json`, lines 36–126, still uses gap:graded-marked-vocabulary and gap:valuation-family-vocabulary; lines 159 and 418 use gap:semilinear-systems and gap:p-bases-of-local-rings. The README states the vocabulary locally and writes the two proposed supplier statements under Exact supplier contracts, but there is no additions.json or addition unit in this package. The supplier READMEs on main stop at PurityForFlatCohomology §5.10 and DerivedDeRhamCohomology §0.26, so the proposed §5.11 and §0.27 are not existing supplier sections.

   Replace local gap edges by their actual earlier sections. Record the two external units as additions at the ends of the specified supplier layers, with their own prerequisite lines and concrete citations; use the existing full statements in the contracts as the starting text. Record the two vocabulary moves as this roadmap's own sections. This preserves the general statements already chosen, removes no theory, and leaves 3.2 consuming the semilinear chain theorem and 7.3 consuming the p-basis criterion through real section edges.

**Summary.** Changes are needed: the resolving predicate is cited at a section the supplier no longer has, and several definitions, Checks and explanatory claims need mathematical corrections. The sampled source declarations support the main construction, but the plan still contains unresolved prerequisite tokens. There are seven findings, two small corrections and one format note; no design file was changed.

## C01 — The q>1 example demonstrates unchanged coordinate weights.

The heading of the Check in §4.3, line 661, says “Weights move when q > 1,” but both computed J-coordinate weights remain −2 and 0, as its text correctly explains. Rename this Check to describe its actual example, such as “A rational subdivision with zero coordinate remainders.” The calculations and the axis-activation test should stay.

## C02 — The scalar multiples of parameters need not be constant functions.

The API in §2.2, line 330, calls a·q “Constants” while q is an arbitrary parameter function. For q=depth on the marked line, its values include 0 and ε, and multiplying by 1 preserves that difference. Replace “Constants of the form” by “Scalar multiples of parameters of the form.” The common-maximum assertion itself is correct.

## N01 — Specify the empty-point convention for the index pair.

In §4.6, “largest index” has no element to maximize when X=∅. It would help to state the source's natural-number supremum convention, giving index pair (0,0); the descent theorem already excludes this case by requiring a non-full active lattice.

## Verified sound

The 29 numbered targets were read, along with the two proposed supplier statements and all seven numbered sections of the filed text. No prior review of this design was supplied. There is no Suggested.lean in this design: package-only signature, padding, import and #check probes do not apply yet. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No Lean process was launched. No claim is made that the external formalization builds against these pins.

The source sample was checked against cached OAI26lib files at commit 25d68c0, using declaration locators rather than page numbers. These are plain Lean sources with no printed pagination. The following table records the declarations actually opened; generalizations beyond their signatures were checked against the displayed proof steps.

| Target | Source locator opened | Outcome |
|---|---|---|
| 2.2 | S/CommonMax.lean, TropicalBounds and CommonMax, extraction 19–38 | Constructors match; induction works over the stated ordered rational vector space. C02 concerns terminology only. |
| 3.1 | S/DegreeFiltration.lean, Generators and level; S/CartierFrame/Filtration.lean, IsDenominator.exists_filtration, 88–126 | Finite-dimensionality, nonzero denominator, finite s and d²s⊆A present; B=2C+D+E matches. |
| 3.2 | S/CartierFrame/Adaptation.lean, exists_spanning_set_of_semilinear, 31–89; exists_adapted_spanning_set, 98–107 | Source fixes Γ before t; its t is built from the semilinear pool and bases, independently of Γ. This supports the stated stronger uniform choice. R04 is a new Check error. |
| 3.3 | S/CartierFrame/Expansion.lean, exists_monomial_expansion, 93–102 | p divides q, q≤p(N+1), e_i<q and the valuation bound match. The Γ-independent pool from 3.2 supplies the strengthened choice. |
| 4.2 | G/Cox/Frame.lean, Refines, 78–84; RefinesComparisons, 121–124 | Both direction and admissibility match. |
| 4.3 | G/Cox/Ray.lean, Subdivision, 118–126; G/Cox/Subdivision.lean, exists_subdivision, 100–104, refinesComparisons, 275–283 | R03 corrects an omitted index restriction. Theorems have the advertised bounds and comparison hypotheses. |
| 4.4 | G/Cox/Subdivision.lean, exists_ray_of_degree_neg, 368–375 | Nonnegative weight, negative character, nonzero radius and bounds are present. |
| 4.5 | G/Cox/Frame.lean, AmpleMonomial, 94 onward; G/Cox/Ampleness.lean, Ample, 67; Ample.subdivide, 231–247; Ample.hasAmpleDegree, 335–342 | Absorption and full-lattice hypotheses match; graph-lift and reserve routes are supported. |
| 4.6 | G/Cox/LatticeIndex.lean, indexPair, 58–59; Frame.FullRank.exists_ray_decreasing_indexPair, 310–315 | Lexicographic descent matches; N01 records the empty-set convention. |
| 5.2 | G/Presentation.lean, CartierExpansion, ScalarBounds, VectorBounds, AdmitsAnchoredFrame, 81–101 | Quantifiers and off-Y divisibility match. |
| 5.3 | G/ValuationFamily/CartierExpansion.lean, admitsScalarBounds_of_frames, 120–129 | The source needs only the adapted-frame half of a finite cover; the filed finite-cover consequence follows. |
| 5.5 | G/Center/AmplePresentation.lean, exists_of_anchored, 56–98 | The statement hides equality of presentations, but the proof explicitly sets presentation := P at line 69. Same-presentation strengthening is supported. R05 corrects its prose route. |
| 6.2 | G/Center/Blowup.lean, exists_saturated_blowup, 229–256 | The source assumes EssFiniteType k K; 1.2 derives it here. Its proof selects S among the centre's generators, yielding the claimed equality. |
| 7.2 | G/Center/FrobeniusGenerators.lean, exists_frobenius_generators, 240–249 | Locality, character lifts, saturation and Cartier expansion match, as do Q and its cardinal bound. |
| 7.4 | G/AffineResolution.lean, affine_resolution, 64–73 | Lines 69–71 compose anchored presentation, ample presentation and resolves_boundary. No standalone declaration of 7.4 is claimed. |

Additional source reading covered Weight, Presentation.Compatible, the semilinear finiteness statements, the local p-basis criteria, and G/Center/Resolution.lean, formallySmooth_and_isMonomial and resolves_boundary. In particular, FR/RegularLocalRing.lean distinguishes the domain theorem isPBasis_of_isPSpanning (152–153) and the local version isPBasis_of_isPSpanning_local (169–170). Thus the local formulation of the proposed addition is supported; it need not be narrowed to domains.

The adversarial computations below cover all seeded targets, the main end results and each mathematical finding. Passing examples are evidence for the stated cases, not a proof of every quantified assertion.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weight | k[t], f=1+t | lead f=t; f₁=t, f₀=1; W(f−lead f)=0<1 | passes | none |
| 1.2 boundary criterion | M={t,1−t}, trivial weight | (M)=A; IsUnit(t)=IsUnit(1−t)=false | fails | R02 |
| 1.3 domination/scales | lexicographic rank two | x(s/t^m)=−ε+mε²<0; smallest class controls ε−ε²>0 | construction passes; commentary fails | R06 |
| 1.4 tilt | degree weight, x(t)=−δ | tilt(t)=1−δ≤1; tilt(1/t)=−1+δ>−1 | correctly restricts bound to A | none |
| 2.1 Cartier denominator | p=3, A=k[t²,t³] | C₀(t³)=t∉A; t²C₀(t³)=t³∈A | passes | none |
| 2.2 common maxima | singleton X, parameter q=2 | negation gives (−2,−2); half-scaling gives (−1,−1), both equal-sided | passes | C02 terminology |
| 2.3–2.4 finite cover/ideal values | marked line, f=t³ | g(f)=−3δ; N=1, b={t³}, b′={1}; b−b′=−3δ | passes | none |
| 3.1 filtration | p=2, d=1, B=0, l=1 | S₂ has degree≤4; C₀(t⁴)=t²∈S₁, degree 2 | passes | none |
| 3.2 uniform span | U=span{1,t}, h₀ and h₁ | h₀(1+t)=0=max(0,−1); h₁(t−1)=−1<max(0,0)=0 | Check excludes a valid orthogonal case | R04 |
| 3.3 bounded monomials | p=2, N=0,1,2 | q=2,2,4; bounds q≤2,4,6; monomials 1; 1,t; 1,t,t² | passes | none |
| 4.1–4.2 frame/refinement | deg=(−1,−1), radii (1,1) then (½,½) | w=−2, w′=−1; −1≤−2 is false | negative control passes | none |
| 4.3 subdivision | J=∅, old radius 0, r=q=1 | old axis active; new radii (0,0); ∗ active but has no old preimage | definition overclaims | R03 |
| 4.3 q=2 example | deg a=(−1,−1), deg b=(1,−1), r=(1,1) | remainders 0,0; s=1; radii (0,0,2); weights −2,0 both unchanged | arithmetic passes | C01 heading |
| 4.4 conflicts | δ=(−1,2), ρ=(1,1), r=(2,1) | δ·ρ=1; s=½; new radii (0,½,½); δ′=(−1,2,0); counts 1→0 | passes | none |
| 4.5 ample/full lattice | active (−1,−1),(1,−1) | determinant 2; e₁ not in lattice; no lift of e₁ | necessity of full lattice passes | none |
| 4.5 ample witness | one axis, π=e_m, λ=−e_m | shifted exponents e_m+e_j₀, e_m, 2e_m+e_τ, all ≥0 | passes | none |
| 4.6 index descent | preceding index-2 frame, r=(1,1), q=2 | old index 2; new e₁,e₂ and (−1,−1,−1) have determinant −1; pairs (2,1)→(1,1) | passes | N01 for X=∅ |
| 4.7 refinement headline | one-axis anchored frame, D=∅ | θ=−1, active lattice ℤ, same weights | passes boundary case | none |
| 5.1–5.2 presentation/bounds | z=(1,t,t), Y={m} | characters (0,0,−1); expansions 1,t,t; weights 0,−δ,−δ≤0,0,−δ | passes | none |
| 5.3 scalar bounds | same marked line/frame t,d=1 | Z={1,t}; residual weights 0,−δ; D={0,e_m} finite | passes | none |
| 5.4 anchored headline | N=1, b={t}, b′={1} | ρ_b=δ, ρ_b′=0; (e_b′−e_b)·ρ=−δ=r_x(t) | passes | none |
| 5.5 active-set route | identity refinement of anchored frame | I_old=I_new={j₀,m}; old inactive set={τ}; asserted containment false | fails | R05 |
| 6.1 monomial value | z^(e_j₁+e_m)=t², δ>0 | value −2δ<−δ=character·radius; pivot t has value −δ | passes equality criterion | none |
| 6.2 saturated centre | line at origin | C=(t); u_j₁=t,u_m=1,u_τ=t; boundary and centre both nonunits | passes | none |
| 7.1–7.2 Frobenius generators | line at origin | P={m,τ}, B={m}, Q={τ}; 1+1=2; u′_τ=t | passes cardinal bound | none |
| 7.3–7.4 resolving headline | perfect k, k[t]_(t) | p-basis {t}; embedding dimension=trdeg=1; boundary (t); S={t}, C≠0 | passes | R01 supplier pointer |
| p-basis supplier criterion | cusp at origin | dim Der=2; embdim+trdeg κ=2+0; trdeg R=1; 2≤1 false | rejects singular cusp | none |
| semilinear supplier finiteness | coordinate Frobenius on F̄₂² | fixed lines=3, plus 0 and E: total 5=2+3 | passes | R07 ownership records |

Supplier citations were resolved as follows. References to proposed additions are distinguished from sections already on main; the actual text of the base design was used where available.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ResolutionInPositiveCharacteristic §§3.1,3.2,3.3 | 3.1,3.2 only | first two yes; last at 3.4 | R01 |
| Conventions | LocalUniformization §2.6 | proposed in base design contracts | blow-up points, charts and minimality yes | not on main yet |
| Conventions | SchemeAndStackFoundations §4.26 | proposed in base design, line 887 | monomial ideals and cotangent-independent parameters yes | not on main yet |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | no | predicate is in 3.4 | R01 |
| 1.3 | LocalFieldsRamificationPartII §5.3 | yes, main | Abhyankar inequality for field extensions | covers trivial base valuation |
| 2.1 | DerivedDeRhamCohomology §0.23 | yes, main, line 296 | p-bases of fields | Cartier-frame denominator is local work |
| 3.2 | PurityForFlatCohomology Layer 5, semilinear systems | proposed §5.11 only | full required statement written here | R07 |
| 4.6 comparison | ConeComplexesAndSubdivisions §§3.1–3.2 | yes, main, lines 450 and 486 | multiplicity/index comparison | not a proof dependency |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | yes, base design, line 167 | local principal-span generator | finite-set argument also uses locality |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | no | at 3.4 | R01 |
| 6.2 route | LocalUniformization §2.6 | proposed base addition | minimality | not on main yet |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | no | at 3.4 | R01 |
| 7.3 | LocalUniformization Layer 2, blow-up points | proposed §2.6 | local points and essential finite type | supplier addition required before consumption |
| 7.3 | SchemeAndStackFoundations Layer 4, monomial ideals | proposed §4.26 | monomiality criterion | supplier addition required before consumption |
| 7.3 | DerivedDeRhamCohomology Layer 0, p-bases of local rings | proposed §0.27 only | statement written here | R07 |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | no | at 3.4 | R01 |

Dependency-order output:

```text
candidate: ResolutionInPositiveCharacteristicPartV is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1061: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1061: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1172: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1198: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
sections: 5 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Library evidence opened at the pins: `Mathlib/RingTheory/Valuation/LocalSubring.lean:115` supplies domination by a valuation subring; `Mathlib/RingTheory/HahnSeries/HahnEmbedding.lean:58` supplies the ordered additive embedding; `Mathlib/Analysis/Real/Hyperreal.lean:229` and its following positivity theorems supply ε; `Mathlib/GroupTheory/FiniteAbelian/Basic.lean:154` supplies a direct sum of nontrivial cyclic groups. `TauCeti/RingTheory/RegularLocalRing/Smooth.lean:118` requires essential finite type and formally smooth residue field for regular ⇒ formally smooth. These conditions are supplied over perfect k in the base design's §3.4. The reverse implication is `TauCeti/RingTheory/Smooth/Regular.lean:121`, `TauCeti.IsRegularLocalRing.of_formallySmooth`, for an essentially finite-type formally smooth local algebra over a regular ring. No replacement proof of those existing results is needed here.

Object searches across the pinned libraries, main roadmaps and open heads found no competing owner of the marked-algebra Cox frames, common-maximum relation, their character-lattice descent or their saturated resolving centres. The unrelated occurrences of Cartier filtrations in crystalline/cohomological roadmaps concern different filtered objects. No second copy of this roadmap on main was found. The two supplier additions extend field p-bases and the existing Katz fixed-basis result; PurityForFlatCohomology §5.6 is not the semilinear chain theorem.

Overlap check: read NormalizedLinksAndModelFunctions, AdicCoefficientsAndComparisonsPartII, LocalUniformization, ToroidalEmbeddings, ToroidalSemistableReduction; normalized real valuation links belong to NormalizedLinksAndModelFunctions, alteration and pointed Riemann–Zariski theory to AdicCoefficientsAndComparisonsPartII, valuation-local blow-ups to LocalUniformization, toroidal monoids and modifications to ToroidalEmbeddings, and semistable alterations to ToroidalSemistableReduction. None owns the arbitrary-point Cox frames with auxiliary axes and the Cartier-bound construction here; those remain this roadmap's work. Shared background is cited rather than rebuilt.

Downstream use: resolving centre from a finite cover (Summary and 7.4), 6 clauses: perfect prime-characteristic base → Conventions; marked algebra and homogeneous finite generators → 1.2; valuation family and finite cover → 2.3; compatible anchored then ample presentation → 5.4–5.5; finite nonzero homogeneous centre and support → 6.2; smooth blow-up points and monomial boundary → 7.3, with resolving supplied by the base design's 3.4 (R01).

Downstream use: ample refinement (Summary step 2 and 4.7), 4 clauses: finite axes and bounded anchored frame → 4.1; finite comparisons → 4.2; refinement preserving bounds and comparisons → 4.3–4.4; ample degree → 4.5–4.6. R03 affects the subdivision definition in this chain.

Downstream use: Frobenius generators give regular monomial blow-up points (Summary step 3 and 7.3), 5 clauses: saturated local point → 6.2; character-corrected Cartier expansion → 7.1; Q with |Q|≤n → 7.2; p-basis and regularity → proposed DerivedDeRhamCohomology 0.27; boundary factorization and parameters → 7.3 and proposed SchemeAndStackFoundations 4.26. R07 records the still-unrealized supplier unit.

Filed text: 7 sections compared; departures: none. Section §1 is distributed across 4.1–4.2, 4.5 and 5.1–5.2; §2 across 3.1–3.3 and 5.3–5.4; §3 across 4.3–4.6; §4 across 4.7 and 5.5; §5 across 6.1–6.2; §6 across 7.1–7.3; §7 is 7.4. The finite-type premise omitted from 6.2 and 7.3 follows from 1.2 and remains explicit in 7.4. T1/T2 and named conditional inputs are retained. The borrowed vocabulary has been moved down from the unplaced Part II, as the supply rule permits; R01 repairs the translation of the original base citation, rather than changing its owner. R03 identifies an imprecision also present in filed §3(a), board issue 40705.

## Beyond the filed text

Layers 1–2 own the formerly imported vocabulary; 1.3 adds a finite-rank Hahn route to hyperreal domination; 3.1 isolates the Cartier filtration and 3.2 chooses its spanning set independently of the value group. New Checks carry the marked line, a cusp and the index-two lattice through the construction. The general semilinear and local p-basis supplier units are expanded from the filed inputs.

Source independence: 20 passages compared with 1 source, OAI26lib; all external mathematical source citations refer to that work (34 occurrences of its key, including conventions and bibliography). Compared the sampled statements plus Weight, Compatible, Frobenius generation, regularity and semilinear finiteness with the source files and their section headings; no nonmathematical copied passage found. The library has no book-style contents: its module sequence is reorganized here into vocabulary, expansions, frame combinatorics, presentations, centre and regularity. Needs 3.3→5.3, 4.7→5.5, 5.5→6.2→7.3 force the principal order; no independent source-arrangement defect established.

Research link: OAI26lib (OpenAI, 2026), G/AffineResolution.lean, uses the anchored presentation, ample presentation and resolving-centre results consecutively in affine resolution. The README places this in the resolution chain toward divisor-class and function-field arithmetic statements. The connection is evidenced by the source composition and README motivation, not an independently verified arithmetic proof.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematics collection. Its Lean resolution modules carry the central notions and the composed headline. The field is algebraic geometry; valuation rings, hyperreals and regular local rings connect it to the pins. The decision supplies the published-mathematics and importance tests for this formal collection.

## Not verifiable

- The external formal library was read as text, not compiled or kernel-checked. No build claim follows from this report.
- There is no package Suggested.lean yet. Statability of all proposed headline signatures and a one-tactic probe must be checked at the package stage; no stand-in or padding was approved here.
- Full verification of every advertised pinned declaration and every auxiliary proof step is not claimed. The library declarations actually opened and the computed cases are listed above; an acceptance review must finish any remaining checks.
- The complete arithmetic end-goal dependency chain was not independently reconstructed. The filed end goal is retained as motivation.
- Automatic checks set aside as false positives: the UNRESOLVED line at README:1061 for ResolutionInPositiveCharacteristic §3.1 says no roadmap has that name, but the board design has that section at line 167. The analogous “no roadmap” diagnostic does not establish global absence; the §3.3 citations nevertheless fail by the direct comparison in R01.

## Source issues

- none

## For the human reviewers

- The mathematical source is the OpenAI 2026 formal collection, read as text. No source code was copied into a Lean acceptance file. Its Apache-2.0 provenance is recorded in sources.toml; this review did not independently audit the repository licence history.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "71e88988c21cbea12f0d9a2fcf8bcd558aa0d7ba", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
