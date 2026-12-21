<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41974#issuecomment-7928194927 -->
Review (codex) of 0e005ad

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, including the 15 seeded targets and five further definition/proof/signature passages. No nonmathematical copied passage found. OAI26lib has all external source citations: 34 occurrences of its key, including conventions and bibliography. Its module headings were compared: §§3.3→5.3, 4.7→5.5, 5.5→6.2→7.3 force the main order; the roadmap combines the Graded, Simultaneous, Frobenius and Semilinear files into its own dependency layers. There is no book-style table of contents in these Lean modules.

**Research link:** OpenAI (2026), OAI26lib G/AffineResolution.lean, composes anchored presentation, ample presentation and boundary resolution in its affine-resolution argument. The README connects that argument through Parts II and I to conditional divisor-class and function-field arithmetic goals; this review verifies the local composition, not those external arithmetic proofs.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers OAI26lib's resolution modules and their supporting semilinear and Frobenius mathematics. It supplies the publication, personal-mathematics and importance tests for this formal collection. The subject is algebraic geometry; valuation rings, hyperreals, finite-dimensional modules and regular local rings connect its lowest layers to the pins.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The uniform spanning and expansion targets replace the filed quantifier forms rather than retain them beside the generalizations.

   A reader cannot find the two targets with the quantifier order specified in the filing. In the filed text, board issue 40705, §2(a′) fixes Γ before choosing t, and §2(a) fixes Γ before choosing Y_F. The parenthetical observation that the proof does not depend on Γ supports adding a stronger theorem, but does not erase the explicitly filed forms. In `packages/ResolutionInPositiveCharacteristicPartV/README.md`, §3.2, line 480, t is instead “chosen before any value group”; §3.3, line 505, chooses Y_F before Γ. `Suggested.lean`, lines 427–436, likewise chooses Y and the monomial sets before Γ. Neither README section separately retains the fixed-Γ target. No correction of these quantifiers is recorded against a mathematical finding in the repair reports.

   Keep the stronger statements and their Lean headlines. Add explicit corollary targets in §§3.2 and 3.3: for each fixed linearly ordered abelian value group Γ, there exists the finite spanning set t, respectively the finite Y_F and, for each N, the finite monomial set, with the filed hypotheses and bounds. Say that these filed forms follow by specialization of the uniform statements, retaining the filed T2 status and the existing locators. This adds no padding to `Suggested.lean`. On the line with V = span{1,t}, both quantifier forms have t = {1,t}; for the expansion theorem Y_F = {1} works for every Γ. Thus the repair preserves the verified mathematics while carrying the requested targets as targets, not merely as consequences a reader could infer.

**Summary.** One P2 finding requires the filed quantifier forms to remain explicit targets beside their stronger uniform versions. The stronger mathematics is supported by the source construction; this is a fidelity finding, not a counterexample to the headline theorem. The main Lean file and both supplier additions elaborate, with only `sorry` warnings. There are no small corrections or format notes.

## Verified sound

Read the 29 numbered README sections, all eight main Lean theorems and their supporting definitions, both supplier units and their five theorems, the metadata, manifest and addition records, and the seven numbered sections of the filed text. This is the first package review. Earlier design reports were consulted for the provenance of corrected filed clauses, not used as substitutes for the package checks.

The package keeps arbitrary prime characteristic, including 2 and 3. It does not impose a dimension restriction, a selected class of primes, or a computational resolution procedure. Its local regularity argument uses the general p-spanning criterion. The ample-refinement theorem remains over an arbitrary linearly ordered rational vector space. The defining Lean predicates have real bodies; there is no admitted data, option override, imported roadmap module, or free proposition standing for a missing geometric condition. The supplier predicates at the start of the file match their cited owners; they serve to state the acceptance tests on native carriers and do not claim new ownership.

Elaboration from the pinned content checkout:

- `lake env lean` on `packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`: exit 0, eight `declaration uses 'sorry'` warnings, no other diagnostics.
- The p-basis addition appended to a copy of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: exit 0, eleven `sorry` warnings, of which three are added theorems.
- The semilinear addition appended to a copy of `TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean`: exit 0, seventeen `sorry` warnings, of which two are added theorems.
- A fresh copy with `#check @name` for all 62 main declarations elaborated successfully. The checked types retain the finite-transcendence-degree assumption in §1.3, fraction-field assumption in §3.3, prime characteristic and perfectness in §§3.3, 5.4, 7.3 and 7.4, and ordered-group/rational-module structure in §4.7. No binder correction was necessary.
- The one-tactic probe on all eight main admitted theorems tried `simp`, `rfl` and `infer_instance`; none closed. Inspection of the pinned candidates found no one-library-lemma replacement. In particular domination by an arbitrary valuation subring does not already supply the finite-rank hyperreal embedding. No main theorem is a boundary computation or a definition restatement. The same three tactics failed on each of the five added supplier theorems; no padding was identified there either.

The four summary headlines are all present: resolving centres (§7.4), ample refinement (§4.7), regular centres (§7.3), and bounded Cartier expansions (§3.3). The four additional docstring headlines (§§1.3(c), 2.4(b), 5.4 and 5.5) are also present. The file claims no unstatable headline. Its carrier choices, multiplication in place of addition of log values, nonzero marks and coordinates, and zero-value convention agree with the prose. All own backticked names in the README resolve to the main file; the supplier-unit names resolve in their appended files.

The mechanical checks returned:

```text
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at dfe5efa)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Source sample

All sampled locators were read in the cached source files at commit 25d68c0. G, S, FR and LV have the expansions given in the README. These are Lean files, without printed page numbers or numbered paper theorems; file and declaration are the usable public locators. There is no author-flagged unverified locator in the package. Extraction line numbers below are only report witnesses.

| Target | OAI26lib locator opened | Hypotheses and result checked |
|---|---|---|
| 1.1 | G/Weight/Basic.lean, `Weight`, `Homogeneous`, `sub_lead`, lines 36–51, 62, 115 | Leading map, components, real weights, homogeneous products and strict decrease; zero handled separately. |
| 1.3 | G/MarkedAlgebra/Basic.lean, `CenteredValuation`, `depth`, `exists_dominating`, lines 79–82, 99, 133–139; LV/Center.lean, `exists_infinitesimal_of_subring`, lines 39–54 | Centredness and domination. The README's finite-trdeg route uses the resolved Abhyankar supplier and Mathlib Hahn embedding instead of importing the source's value field. |
| 1.4 | G/MarkedAlgebra/Tilt.lean, `tilt`, `lt_tilt`, `le_weight`, lines 86–95, 121–126, 174–176 | Tilt sign, infinitesimal perturbation, and the restriction of the upper bound to A. |
| 2.3 | G/ValuationFamily/Basic.lean, `ValuationFamily`, `lead_mem_span`, `HasFiniteCover`, lines 40–47, 158–161, 226–232 | Both halves of finite cover, perfect-field frame use, and residual bounds; excluding zero entries changes no common-maximum formula because their pair is (0,0). |
| 2.4 | G/ValuationFamily/Basic.lean, `HasSharedMaximum`, `HasIdealValues`, lines 187–210; G/ValuationFamily/IdealValues.lean, `hasIdealValues_of_commonMax`, lines 225–231 | Shared maxima and positive integer clearing factor. The zero-valuation normalization removes the real offset. |
| 3.1 | S/DegreeFiltration.lean, `Generators`, `exists_degree_bound_of_frobenius`, lines 27–32, 245–250; S/CartierFrame/Filtration.lean, `Filtration`, `IsDenominator.exists_filtration`, lines 75–91 | Finite generation, additive root-semilinearity, nonzero denominator, finite s and d²s ⊆ A. |
| 3.2 | S/CartierFrame/Adaptation.lean, `exists_spanning_set_of_semilinear`, `exists_adapted_spanning_set`, lines 31–89, 98–137 | Finite fixed field, finite nonempty operator family, recurrence and triviality on k. Lines 40–49 choose the pool and bases without Γ; the stronger uniform version is supported. R01 concerns retention of the filed form. |
| 4.5 | G/Cox/Frame.lean, `AmpleMonomial`, `HasAmpleDegree`, `activeLattice`, lines 94–108, 203–204; G/Cox/Ampleness.lean, `Ample`, `Anchored.ample`, `Ample.subdivide`, `Ample.hasAmpleDegree` | Negative ample degree, integral lifts, finite active sets, and full-lattice hypothesis are preserved. |
| 4.6 | G/Cox/LatticeIndex.lean, `indexPair`, `Frame.FullRank.exists_ray_decreasing_indexPair`, lines 310–315 for the theorem | Descent is lexicographic and quantifies over every subdivision; finite index and a non-full active lattice are required. |
| 4.7 | G/Cox/Refinement.lean, `Frame.exists_ample_refinement`, lines 100–106 | Arbitrary points and ordered rational values, finite indices/axes/comparisons, bounds and anchoring; all four conclusions match. |
| 5.1 | G/Presentation.lean, `Presentation`, `Compatible`, `Compatible.weight_mark`, `Compatible.radius_eq_zero_iff`, lines 38–48, 68–73, 119–136 | Generator and mark indices may be distinct even for equal coordinates; compatible radii vanish exactly at depth zero. |
| 5.4 | G/ValuationFamily/ScalarPresentation.lean, `exists_anchored_presentation_of_idealValues`, `exists_anchored_presentation`, lines 66–68, 146–149 | Ideal values plus scalar bounds give the presentation; perfectness and prime characteristic enter the finite-cover consequence. |
| 5.5 | G/Center/AmplePresentation.lean, `exists_of_anchored`, lines 56–98 | The proof constructs its ample presentation on the given P. Refinement of e_j−a yields the vector bound, with new inactive J-indices contained in the old inactive set. |
| 6.2 | G/Center/CharacterLift.lean, `Saturated`; G/Center/Blowup.lean, `exists_saturated_blowup`, lines 229–256 | Locality, three saturation clauses, nonzero homogeneous finite centre, support equality; essential finite type of K follows here from §1.2. |
| 7.2 | G/Center/FrobeniusGenerators.lean, `exists_frobenius_generators`, lines 240–249 | Character lifts, saturation and Cartier expansion; P minus the active set lies in Q, and cardinality drops by at least the number of axes. |

Additional source comparisons covered the monomial expansion theorem (S/CartierFrame/Expansion.lean, lines 93–140), the definition and theorem in G/Center/Resolution.lean, the composition inside G/AffineResolution.lean, and the supplier additions. LA/Semilinear.lean, lines 38–42, 93–96 and 190–195, has the three advertised finiteness statements. FR/RegularLocalRing.lean, lines 152–173, distinguishes the domain and local versions: the addition correctly uses the local version, not an unjustified domain assumption. FR/Etale.lean, `IsPBasis.formallySmooth`, lines 115–121, gives the finite-basis case; the addition's finitely supported square-zero lifting argument extends it to an arbitrary index set. No source was downloaded or executed as code.

### Adversarial computations

These are computations of test cases, not a claim that examples prove the universal statements. δ denotes a positive infinitesimal; for the line examples k is perfect, A = k[t], K = k(t), marks {t}, and the weight is trivial unless stated otherwise.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weights | Degree weight; f=1+t; product t(1+t) | lead f=t, f₁=t, f₀=1; W(f−lead f)=0<1; (t(1+t))₂=t²=t·f₁ | passes | none |
| 1.2 marked algebra | M={t,1−t}; M={1} | (t,1−t)=A, neither mark globally invertible; at either local centre one is invertible. For {1}, boundary=A | global/local distinction correct | none |
| 1.3 domination | t-adic; lexicographic s,t; trdeg=0 | x(t)=−ε; x(s/t^m)=−ε+mε²<0; rank=0 gives zero valuation and depth=0 | sign and finite-rank embedding agree | none |
| 1.4 tilt | Degree weight, f=t and t⁻¹ | tilt(t)=1−δ≤1; tilt(t⁻¹)=−1+δ>−1 | upper bound correctly restricted to A | none |
| 2.1 frame | p=2, x=t; cusp p=3, x=t² | C₀(t)=0, C₁(t)=1; cusp C₀(t³)=t outside A but dC₀(t³)=t³ inside A for d=t² | denominator and coefficients agree | none |
| 2.2 common maximum | Parameter depth, scalars −2,0,1/2 | output pairs (−2δ,−2δ), (0,0), (δ/2,δ/2); coincident-pair negation supplies negative scalars | passes | none |
| 2.3 finite cover | t-centre and t−1-centre | at t: g(t)=−δ, tilt(t)=−δ, W(t)=0; at t−1: depth=0, g(t−1)=0 while x(t−1)<0 | family differs from x at depth zero as required | none |
| 2.4 ideal values | f=t³, b={t³}, b′={1}, N=1 | N r_x(f)=−3δ=b(x)−b′(x); products add values and unions take their maximum | passes | none |
| 3.1 filtration | d=1, V=span{1,t}, p=2, B=0 | S₀=degree≤1, S₁=degree≤2; C₀(t²)=t∈S₀ and C₁(t²)=0∈S₀; d³S₀⊆A | degree bounds and nesting agree | none |
| 3.2 uniform span | U=span{1,t}; h=−ord_t and h₁=−ord_(t−1) | h(1+t)=0=max(0,−1); h₁(t−1)=−1<max(0,0)=0; sublevel at −1 is k(t−1) | orthogonality has a separating test | R01 retains fixed-Γ form |
| 3.3 expansions | N=0,1,2, p=2 and p=3 | q=(2,2,4)≤(2,4,6); q=(3,3,3)≤(3,6,9); Y={1}, t^m=1^q t^m, m<q | bounds work uniformly and for each fixed Γ | R01 retains fixed-Γ form |
| 4.1 frame | deg=(0,−1), ρ=δ, v=(0,−δ) | w=(0,−δ); active={j₀,m}, axis inactive; anchor integer=1 | passes | none |
| 4.2 refinement | zero character, radii (1,0)→(0,1) | J-weight 0→0; active sets {j,2}→{j,1}; axis 2 does not persist | J-only assertion correct | none |
| 4.3 subdivision | deg_a=(−1,−1), deg_b=(1,−1), r=(1,1), q=2 | remainders 0,0; s=1; radii (1,1)→(0,0,2); weights −2,0 unchanged; old axes become active | passes | none |
| 4.4 conflict count | δ_char=(−1,2), ρ=(1,1), r=(2,1), q=1 | dot=1; s=1/2; new radii (0,1/2,1/2); new character (−1,2,0); count 1→0 | passes | none |
| 4.5 ample frame | Active chars (−1,−1),(1,−1); E={0,(1,0)} | N=2, θ=(−2,−4); θ=3a+b and θ−2(1,0)=4a; lattice parity even, e₁ excluded | ample need not have ample degree | none |
| 4.5 ample monomial | One-axis line, θ=−1, π=e_m, λ=−e_m | shifted exponents e_m+e_j₀, e_m, 2e_m+e_τ, all ≥0; char π=−1 and char λ=1 | lifts and signs agree | none |
| 4.6 lattice index | Above index-two frame; X=∅ | old lattice u+v even, index 2; new active characters include e₁,e₂ and (−1,−1,−1), determinant ±1; pairs (2,1)→(1,1), empty pair (0,0) | passes | none |
| 4.7 ample refinement | T=∅; anchored one-axis frame, D=∅ | empty character θ=(), pivot 0, shifted exponents e_i≥0; one-axis θ=−1 works unchanged | no rank-zero obstruction | none |
| 5.1 compatibility | z=(1,t,t), deg=(0,0,−1), ρ=depth | weights (0,0,−δ), mark value −δ; ρ=0 iff δ=0 | repeated coordinate with distinct roles is necessary | none |
| 5.2 scalar/vector bounds | Y={m}, D={0,e_m} | z_j₁=z_m=t; scalar −δ≤0 and −δ≤−δ; character −1≤0 and −1≤−1 | passes | none |
| 5.3 scalar bounds | Frame t,d=1; list {1,t} | denominator values tilt(1)=g(1)=0; residual t=−δ; candidate exponents 0,e_m | active denominator and bounded expansions agree | none |
| 5.4 anchoring | N_f=1, b_t={t}, b′_t={1} | radii δ,0; degree e_b′−e_b has weight −δ=r_x(t); list anchors have character −e_b | signs and denominator agree | none |
| 5.5 ample presentation | Same line, d=e_j₁−e_m | dot(d,w)=δ≥0; deg_j₁−deg_m=1≥0; π=e_m and λ=−e_m | scalar-to-vector implication and same P agree | none |
| 6.1 monomial values | z^π=t; z^(e_j₁+e_m)=t² at depth δ>0 | −δ=θρ; −2δ<−δ; inactive exponent gives strict inequality | passes | none |
| 6.2 saturated centre | R=k[t]_(t), char equation a_m=a_τ+1 | C=(t); normalized coordinates (t,1,t) on j₁,m,τ; admissible invariant monomials t^r, r≥0; inverse in R iff r=0 | saturation matches units and centre | none |
| 7.1 character correction | P={m,τ} | cardinal 2=n+1; z_j₁=z^(e_m+e_τ)=t, character −1+1=0 | passes | none |
| 7.2 Frobenius generators | B={m}, Q={τ}; p=2,3 | card Q+card T=2=card P; u′_τ=t; (1+t)^(-p)(1+t)^(p−1)=(1+t)^(-1) | ring generation includes inverses | none |
| 7.3 resolving centre | Line at origin; imperfect-base negative control | boundary=(t), parameter class dimension 1, |Q|=trdeg=1; over F_p(s), R^p[t] omits s | perfectness supplies the missing constants | none |
| 7.4 finite-cover resolution | Line; A=K=k, M={1} | line centre=(t); field centre=k, P=Q=∅, cotangent dimension=0, boundary=unit ideal | support and smooth-monomial clauses agree | none |
| Semilinear addition | Frobenius on algebraic closure squared; no operators; zero target operators | p+1 fixed lines plus 0,E: 5 for p=2, 6 for p=3; empty family forces W=E; zero C,D permits all linear maps | finite fixed field and joint-kernel conditions are substantive | none |
| p-basis addition | k[t]_(t); cusp; square-zero ring | basis t gives cotangent dimension 1=trdeg; cusp tangent dimension 2>1; η≠0 but η^p=0, so p-monomial map not injective | regularity and injectivity tests agree | none |

### Suppliers and ownership

The supplier table resolves the cross-roadmap needs of the numbered sections and both additions. Main supplies DerivedDeRhamCohomology, PurityForFlatCohomology, LocalFieldsRamificationPartII and ConeComplexesAndSubdivisions. The head of pull request 7690 supplies the new ResolutionInPositiveCharacteristic and its two additions. Its LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 were opened explicitly at that head, rather than incorrectly declared absent after searching main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | PR 7690, README line 170 | yes | Principal nonzero span over a local algebra has a generator among the generating elements. |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | PR 7690, README line 228 | yes | Smooth off and both clauses of resolving. |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main, README line 1285 | yes | Rational rank plus residue transcendence degree bounded by field transcendence degree; trivial base is allowed. |
| 2.1 | DerivedDeRhamCohomology §0.23 | main, README line 296 | yes | p-bases and the differential-basis criterion. |
| 3.2 | PurityForFlatCohomology Layer 5, semilinear systems | package addition §5.11 | yes | Finite pool of subspaces containing every recursive chain; distinct from Katz fixed basis §5.6. |
| 4.6 comparison | ConeComplexesAndSubdivisions §§3.1–3.2 | main, multiplicity and index formula | yes | Primitive-generator qualification is preserved; comparison only. |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | PR 7690, README line 170 | yes | Local principal-span argument. |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | PR 7690, README line 228 | yes | Blow-up points through LocalUniformization. |
| 6.2 | LocalUniformization Layer 2, blow-up points | PR 7690, §2.6, README line 564 | yes | Minimality, chart localization, and finite-type clauses. |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | PR 7690, README line 228 | yes | The resolving predicate with support and smooth monomial boundary. |
| 7.3 | LocalUniformization Layer 2, blow-up points | PR 7690, §2.6(d), README line 576 | yes | Finite centre gives essentially finite type local points. |
| 7.3 | SchemeAndStackFoundations Layer 4, monomial ideals | PR 7690, §4.26, README line 9129 | yes | Cotangent-independent parameters and principal monomial ideal, unit ideal included. |
| 7.3 | DerivedDeRhamCohomology Layer 0, local p-bases | package addition §0.27 | yes | Small p-spanning family, regularity, formal smoothness and independent parameter classes. |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | PR 7690, README line 228 | yes | Full resolving conclusion. |
| addition 0.27 | DerivedDeRhamCohomology §0.23 | main, README line 296 | yes | Field p-bases and differentials; the unit's own lifting and tangent-space routes supply its extension to rings. |
| addition 5.11 | no roadmap citation | Mathlib semilinear maps and finite-dimensional submodules | yes | The finiteness arguments are in the unit itself. |

Both addition numbers are free at the ends of the specified layers on main: §0.26 and §5.10 are their preceding units. No supplier folder was edited. The two other addition families are the designated vocabulary sections of this roadmap itself. No upward edge or cyclic supply was found. The overlap references to the two sections introduced in PR 7690 are accounted for by the explicit ownership statement in Conventions and Exact supplier contracts and the package report's dependency on that head.

Object searches across the pins, main, open heads and the board were followed up by reading the relevant scopes. This roadmap is not a second copy of a folder on main. Tau Ceti's valuation centre is cited rather than rebuilt as a target. `TauCeti/LinearAlgebra/Submodule/FixedBySemilinear.lean`, lines 81–88 and 133–145, concerns saturated modules and spans of fixed vectors under retractions, not finiteness of saturated subspaces of a finite-dimensional semilinear system. No duplicate of the eight headline theorems was found. The local copies of supplier definitions in `Suggested.lean` have this roadmap's namespace and do not collide with supplier declarations.

Pinned declarations opened include `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal` in `TauCeti/RingTheory/Valuation/Center.lean`, lines 77, 89 and 99; `LocalSubring.exists_le_valuationSubring` in `Mathlib/RingTheory/Valuation/LocalSubring.lean`, line 115; `hahnEmbedding_isOrderedAddMonoid` in `Mathlib/RingTheory/HahnSeries/HahnEmbedding.lean`, line 58; `Hyperreal.archimedeanClassMk_epsilon_pos` in `Mathlib/Analysis/Real/Hyperreal.lean`, line 256; and `Algebra.FormallySmooth` in `Mathlib/RingTheory/Smooth/Basic.lean`, line 69. The valuation-centre hypothesis is a bound by 1, not nontriviality. Hahn embedding supplies ordered additive embedding, not by itself the infinitesimal image; the finite-rank argument supplies that additional step.

Overlap check: read ResolutionInPositiveCharacteristic, MetricUltraproductsOfNormedRings, NormalizedLinksAndModelFunctions, LocalUniformization (main and PR 7690), RankGapsOnThickCrosses, ToroidalEmbeddings and ToroidalSemistableReduction. Resolving vocabulary belongs to ResolutionInPositiveCharacteristic; blow-up points to LocalUniformization; hyperreals to Mathlib, not a new ultraproduct construction here; cone multiplicity and star subdivision to ConeComplexesAndSubdivisions. Normalized analytic links, thick-cross boards, toroidal charts and semistable alterations are different objects. No competing owner of the marked-algebra ample-refinement construction was found.

Downstream use: resolving centres from a finite cover, 6 clauses: perfect prime-characteristic fields → §7.4 binders; marked algebra and homogeneous boundary → §1.2; finite cover → §2.3; anchored then ample presentation → §§5.4–5.5; finite nonzero homogeneous centre and support → §6.2; smooth local points and monomial boundary → §7.3 plus DerivedDeRhamCohomology §0.27 and the resolved geometric suppliers. The Lean conclusion uses exactly the two resolving clauses.

Downstream use: ample refinement, 5 clauses: finite integer characters and ordered rational values → §4.1; bounds/anchor → §4.1; finite comparisons → §4.2; persistence and descent → §§4.3–4.6; ample degree with integral lifts → §§4.5 and 4.7. `Frame.exists_ample_refinement` retains all these hypotheses and conclusions.

Downstream use: bounded Cartier expansions, 5 clauses: perfect characteristic-p fields and fraction algebra → §§2.1, 3.3; nonzero denominator → §2.1; generating space → §3.1; finite coefficient pool and exponent bound → §§3.2–3.3; all orthogonal valuations trivial on k → §3.3. The Lean statement chooses its finite data before Γ. R01 requests the separately filed fixed-Γ corollary as well.

### Filed text and additions

| Filed section, board issue 40705 | Package location | Comparison |
|---|---|---|
| §1(a)–(g) | §§4.1–4.2, 4.5, 5.1–5.2 | Definitions and compatibility claim carried; arbitrary points/ordered rational values give the announced general frame theory. |
| §2(a′), (a) | §§3.1–3.3 | R01: uniform generalizations retained, but fixed-Γ forms not separately carried as targets. |
| §2(b), (c), A-PFC | §§5.3–5.4, addition §5.11 | Statements and conditional statuses carried; semilinear addition has the designated owner. |
| §3(a)–(g) | §§4.3–4.6 | Carried, including corrected: F03, old-index restriction of subdivisions; its zero-radius example still gives radii (0,0). |
| §4(a)–(c) | §§4.7, 5.5 | Carried, including corrected: F05, direction of inactive-set inclusion. Same-presentation conclusion is supported by the source construction. |
| §5(a), (b) | §§6.1–6.2 | Carried. Essential finite type of K is explicitly derived from the marked algebra; support, saturation and equality with C remain. |
| §6(a)–(c), A-DDR | §§7.1–7.3, addition §0.27 | Carried with the same local-ring and characteristic hypotheses; the designated local-p-basis owner supplies the three uses. |
| §7 | §7.4 | Headline, hypotheses, conclusion and T1-given status carried. |

The ownership assignment moving the shared Part II vocabulary into Layers 1–2 is the supplied maintainer decision. Part I's references follow the same material to ResolutionInPositiveCharacteristic §§3.1–3.3. This is not substitution of a different supplier. The summary retains the filed arithmetic end goals and intermediate resolution chain as conditional goals.

Filed text: 7 sections compared; departures: R01.

## Beyond the filed text

Layers 1–2 provide the assigned shared vocabulary; §3.1 makes the filtration a separate target; §§3.2–3.3 state uniform-in-Γ versions; §1.3 states domination under finite transcendence degree using pinned Hahn embedding. Additional negative controls distinguish local from global units, old from new indices, orthogonal from nonorthogonal valuations, and p-spanning from nonreduced examples. All eight Lean headlines and their native-carrier definitions are package additions; the five supplier signatures state their units.

Source independence: 20 passages compared with 1 source, including the 15 seeded targets and five further definition/proof/signature passages. No nonmathematical copied passage found. OAI26lib has all external source citations: 34 occurrences of its key, including conventions and bibliography. Its module headings were compared: §§3.3→5.3, 4.7→5.5, 5.5→6.2→7.3 force the main order; the roadmap combines the Graded, Simultaneous, Frobenius and Semilinear files into its own dependency layers. There is no book-style table of contents in these Lean modules.

Research link: OpenAI (2026), OAI26lib G/AffineResolution.lean, composes anchored presentation, ample presentation and boundary resolution in its affine-resolution argument. The README connects that argument through Parts II and I to conditional divisor-class and function-field arithmetic goals; this review verifies the local composition, not those external arithmetic proofs.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers OAI26lib's resolution modules and their supporting semilinear and Frobenius mathematics. It supplies the publication, personal-mathematics and importance tests for this formal collection. The subject is algebraic geometry; valuation rings, hyperreals, finite-dimensional modules and regular local rings connect its lowest layers to the pins.

## Not verifiable

The external OAI development was read as text, not built or kernel-checked in this review. A passing admitted signature file establishes elaboration only. The claims about the ultimate divisor-class and arithmetic goals were checked as the filed motivation, not independently proved.

The source has no printed pagination. Its declaration locators are verifiable; paper page numbers would not be appropriate. No sampled source text was inaccessible, and no new reference request is needed.

Automatic checks set aside as false positives: the two reported absent supplier sections are the actual additions §0.27 and §5.11; the reported absent own Lean names occur in `Suggested.lean` and were included in the fresh signature check. None of the dependency or section-check results was set aside.

## Source issues

- none

## For the human reviewers

- The supplier semilinear signatures adapt OAI26lib `LinearAlgebra/Semilinear.lean`. The [source repository](https://github.com/openai/math) advertises Apache-2.0; assess attribution requirements for those adapted declarations. No external proof code was copied into the package during this review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0e005adac8a74ac949b0dfc3dbacafe07fe94ae3", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
