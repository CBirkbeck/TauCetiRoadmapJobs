<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41657#issuecomment-7923605251 -->
Review (codex) of 7c3eefa

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, OAI26lib: the fifteen sampled targets and five further passages from §§1.1, 4.3, 4.5, 5.5 and 7.3. No copied nonmathematical passage or reused table was established. OAI26lib accounts for all external-source citations, with 34 key occurrences including conventions and bibliography. Its module organization was compared with the layers: the dependencies 3.3→5.3, 4.7→5.5 and 5.5→6.2→7.3 force the principal order, while the valuation and character branches meet in presentations. No independent arrangement defect was established.

**Research link:** OpenAI (2026), OAI26lib G/AffineResolution.lean, uses the anchored presentation, ample presentation and resolving-centre results in its graded affine resolution argument. The README and filed motivation connect this supplier chain to log resolution and the named arithmetic consumers; this review does not independently establish those distant arithmetic conclusions.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection carrying these notions and composed headline. The field is algebraic geometry; valuation rings, regular local rings and Frobenius connect it to the pins. The decision covers publication, personal-mathematics and importance concerns arising from this unrefereed formal collection; no uncovered headline source was identified.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The prime-centre API duplicates a theorem already in Tau Ceti.

   An implementer following §1.3 would rebuild an existing library object and its primality theorem. In `packages/ResolutionInPositiveCharacteristicPartV/design/README.md`, the API at line 191 plans the ideal of elements with negative log value and its primality; `packages/ResolutionInPositiveCharacteristicPartV/design/plan.json`, line 52, repeats the primality target. At the pinned Tau Ceti, `TauCeti/RingTheory/Valuation/Center.lean`, lines 77–100, already defines `Valuation.centerIdeal`, characterizes it by `Valuation.mem_centerIdeal`, and proves `Valuation.isPrime_centerIdeal`. Its assumptions are a commutative ring R, an R-algebra K with a valuation, and the bound w(r) ≤ 1 on R. Set R = A and use the centred valuation's bound. The README's own multiplicative carrier convention turns x(f) < 0 into precisely w(f) < 1; neither infinitesimality nor finite transcendence degree is needed for this fact.

   Carry this API item as a citation of those declarations in the Tau Ceti supplier contract and scope, and make the plan record it as imported. Keep the new centred-valuation and domination targets. This changes no mathematics: for x = −ε ord_t on k(t), both constructions give (t) in k[t]; for the trivial valuation both give (0). The filed statements remain carried by the citation. The defect is duplicate ownership under the general-library principle, not a false primality assertion.

**Summary.** The previous finding and both small corrections are repaired. One library-ownership defect remains: the prime-centre API is already available in the pinned Tau Ceti and should be imported. The sampled source statements, repaired index restrictions and computed examples agree; there are no new small corrections or format notes.

## Previous findings and repairs

The immediately preceding review's finding was labelled F01. Each of its remarks was checked against both the README and the plan, and against the source rather than merely the repair report.

| Previous remark | Disposition | Repaired passage and verification |
|---|---|---|
| F01, inactive indices under refinement | repaired | §4.2, line 610: “every j ∈ J inactive at x for F′ is inactive for F”; it adds “Axes are not covered”. The definition at line 593 also restricts its weight inequality to J. For radii (1,0) → (0,1) and zero character, J has weight 0 on both sides while the active sets are {j,2} and {j,1}. The new Check at line 617 computes exactly this. |
| C01, subdivision locator | repaired | §4.3, line 637: “G/Cox/Ray.lean: Ray, remainder, height, Subdivision; G/Cox/Subdivision.lean: exists_subdivision, refinesComparisons”. `Subdivision` and its six fields occur in Ray.lean, OAI26lib extraction lines 118–126. The plan makes the same correction. |
| C02, local p-basis locator | repaired | The proposed DerivedDeRhamCohomology §0.27 locator now includes “isPBasis_of_isPSpanning_local”, in the README and the plan's full unit. FR/RegularLocalRing.lean, OAI26lib lines 169–173, has the local version; the declaration at 152–153 separately assumes a domain. |

The repair's other changed passages were checked: §4.3's comparison argument now says “Indices of J inactive for F”, and §5.5 restricts both activity transfer and the admissibility argument to J. Subdivision itself still compares all **old** indices through their inclusion into the enlarged index set; its stronger old-axis property follows from nonnegative new radii, and is not the false general refinement assertion. The same index-domain pattern was searched for in the other active-set assertions, especially §§5.2, 7.1 and 7.3; their domains are fixed correctly.

The earlier repaired patterns also remain repaired: the unit-boundary converse is local, the orthogonality Check assumes c ≠ 0, the smallest nonzero Archimedean class dominates, the vector-bound argument uses the old frame's admissibility, and the supplier units are stated in full. Their separating examples are retained below. No previously settled finding is re-raised.

## Verified sound

Read the 29 numbered targets, their proof routes and Checks, the plan, and both proposed supplier units. Recomputed the changed passages and the fifteen sampled targets. For unchanged material, the preceding review's computed rows, rather than its unsupported summary assertions, supply the additional instance checks. The table below records the pertinent values. These tests are evidence against common wrong variants, not proofs of universal statements.

No restriction to selected primes, computational algorithm, cycle, copied prose passage, or second plan of a roadmap on main was established. The two supplier additions have full mathematical statements and prerequisites; their implementation belongs to the package stage. The design has no `Suggested.lean`, so there are no sorried signatures, data definitions, imports, backticked own declarations, padding probes or binder-retention checks to certify in this round. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No Lean process was launched.

The headline results are §4.7, ample refinement; §§5.4–5.5, anchored and ample presentations; §7.2, the bounded Frobenius generating family; §7.3, the smooth monomial centre; and §7.4, resolving centres from a finite cover. The package's acceptance file must assess these against the pins. This design review approves no stand-in signature and makes no claim that a missing carrier has been formalized.

### Source verification

OAI26lib was read at commit 25d68c0. All fifteen seeded targets and the two corrected locators were readable in the cached source files. These locators identify Lean files and declarations, not printed theorem numbers or pages. The README's abbreviations are used below: G = AlgebraicGeometry/Resolution/Graded, S = AlgebraicGeometry/Resolution/Simultaneous, FR = RingTheory/Frobenius, LV = RingTheory/LogValuation and LA = LinearAlgebra. Numbers below are extraction lines of OAI26lib, not proposed published-page citations. No additional locator marked unverified by the author was found.

| Sampled target | Source opened | What the comparison establishes |
|---|---|---|
| 1.2 Marked algebras and resolving centres | G/MarkedAlgebra/Basic.lean, `MarkedAlgebra`, 39–54; `HasResolvingCenter`, 66–68 | Finite type, fraction field, nonzero homogeneous generators, nonempty marks, smooth-off premise and the finite homogeneous resolving span agree. The corrected global/local distinction is sound. |
| 1.3 Centred valuations and domination | G/MarkedAlgebra/Basic.lean, 79–82, 99, 133–138; LV/Center.lean, `exists_dominating`, 95–119 | Centre and depth agree. The README supplies a finite-rank Hahn argument for its hyperreal carrier; it does not silently assume every ordered group embeds in a single real scale. R01 concerns existing library ownership, not source support. |
| 2.1 Cartier frames | S/CartierFrame/Basic.lean, 29–63; Denominators.lean, 39–61; FR/PBasis.lean, 91–122 | The frame, coefficient maps, orthogonality and nonzero denominator agree. Frobenius coefficients are taken before raising back to p-th powers. |
| 3.2 Uniform spanning sets | S/CartierFrame/Adaptation.lean, 31–89 and 98–137 | The source constructs the finite pool before choosing valuations. Although Γ is fixed in the displayed theorem, the construction of the pool and bases is independent of Γ, supporting the README's uniform quantifier. |
| 3.3 Monomial expansions of bounded value | S/CartierFrame/Expansion.lean, `exists_monomial_expansion`, 93–140 | The finite coefficient set, q = p^l, exponent bound and q ≤ p(N+1) are consistent. The spanning set supplying uniformity is fixed before the valuation. |
| 4.1 Frames, weights and active sets | G/Cox/Frame.lean, 39–84 | Bounds compare values with character weights; axes have value zero. Anchoring imposes its strictly negative character and maximum condition. |
| 4.2 Refinement and comparisons | G/Cox/Frame.lean, 78–84 and 114–124 | Weight comparison is on J. The comparison's admissibility is tested in the specified old frame. The repaired API is the valid contrapositive. |
| 4.4 The conflict count | G/Cox/Subdivision.lean, `conflictCount`, 292–299; `exists_ray_of_degree_neg`, 368–385 | The count and descending subdivision argument use only nonzero-radius coordinates; the sign and comparison inequalities agree. |
| 4.6 The index of the active lattices | G/Cox/LatticeIndex.lean, `indexPair`, 50–63; 159–205 and 273–315 | The pair records the maximum index and the number of active sets attaining it; the nontrivial-index subdivision decreases it. The empty-point convention is explicitly (0,0). |
| 4.7 The ample refinement | G/Cox/Refinement.lean, `exists_ample_refinement`, 100–119 | Finite J, axes and comparison set, bounds and anchoring are present. The conclusion preserves bounds, refinement and comparisons while supplying ampleness. |
| 5.1 Presentations and compatible frames | G/Presentation.lean, 38–48, 68–101, 119–141 | The presentation, mark character, scalar/vector bounds and depth/radius-zero implications match. |
| 5.2 Cartier expansions and bounds | G/Presentation.lean, scalar/vector-bound definitions, 68–101; G/Center/CharacterLift.lean, `CartierExpansion`, 98–103 | Exponents lie on the stipulated coordinate set; admissibility and bounds use the same frame and valuation. Scalar bounds are not confused with coordinatewise character bounds. |
| 6.1 Values of monomials | G/Center/AmplePresentation.lean, `value_monomial_pair`, 176–201; `dot_zero_iff`, 203–214 | Equality requires active support. Strict negativity of the ample character and nonnegative radii give the zero criterion. Negative exponents require the stated support restriction. |
| 6.2 The centre and saturated blow-up points | G/Center/Blowup.lean, 51–83, 89–126, 159–196; `exists_saturated_blowup`, 229–256 | The generator is chosen among actual finite generators; support and saturation follow. Noetherianity provides a finite homogeneous span, and the blow-up point's essential finite type is supplied. |
| 7.1 Cartier expansions with characters | G/Center/AmplePresentation.lean, 233–277, including `exists_cartierExpansion` | P consists of Y and all axes. Axis exponents correct the character without changing the monomial, and the cardinal count includes the axes. |

The headline composition was also opened: G/Center/FrobeniusGenerators.lean, 240–253; G/Center/Resolution.lean, 131–177; and G/AffineResolution.lean, `affine_resolution`, 64–73. The last file composes the anchored presentation, ample presentation and resolving-centre results at lines 69–71; §7.4 correctly treats this as a composition, not a separately named source theorem. Additional comparisons included G/Weight/Basic.lean, G/Cox/Ray.lean, G/Cox/Ampleness.lean and G/Center/AmplePresentation.lean's `exists_of_anchored`, 56–98. In the last, the presentation is retained and the comparison is tested in the old frame, as the repaired §5.5 requires.

For the additions, LA/Semilinear.lean, 38–42, 93–96 and 190–207, supports the finite equivariant-map, saturated-subspace and chain assertions with finite fixed field. FR/PBasis.lean, 107–122, FR/Etale.lean, 115–123, and FR/RegularLocalRing.lean, 50–57, 81–115 and 152–173, support the strong p-basis, smoothness and local regularity assertions. The local version of the p-spanning theorem is now cited explicitly.

### Adversarial values

In the line examples, k is perfect of characteristic p, A = k[t], K = k(t), and δ > 0 is infinitesimal unless stated otherwise. The standard line presentation has coordinates (1,t,t), characters (0,0,−1), one axis τ of radius δ, mark m, and ample character −1.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weight | degree weight on 1+t; trivial weight | lead(1+t)=t, residual 1 has weight 0<1; trivial lead(1+t)=1+t | separates weights | none |
| 1.2 boundary | marks t,1−t globally and at (t) | (t,1−t)=A, neither global mark a unit; locally 1−t is a unit and the ideal is R | local converse holds; global converse fails | earlier repair retained |
| 1.3 domination | rank two on k(s,t); trivial valuation | x(s)=−ε, x(t)=−ε², x(s/t^m)=−ε+mε²<0; trivial depth=0 | two scales and sign correct | none |
| 1.3 prime centre | −ε ord_t and trivial valuation | README ideal and `centerIdeal` both (t); for trivial valuation both (0) | identical existing object | R01: import it |
| 1.4 tilt | t and 1/t with degree weight | tilt(t)=1−δ≤1; tilt(1/t)=−1+δ>−1 | upper bound correctly restricted to A | none |
| 2.1 coefficients/denominator | p=2, basis t; cusp at p=3 | C₀(t²)=t, C₁(t²)=0, reconstruction=t²; cusp C₀(t³)=t∉A but t²C₀(t³)=t³∈A | exponent convention and denominator tested | none |
| 2.2 common maximum | equal parameters 2, multiplied by −1/2 | (2,2) becomes (−1,−1), with the same maximizing set | scalar-multiple formulation retained | none |
| 2.3 valuation family | line, t³; depth zero | g(t³)=−3δ=tilt(t³)≤0; at δ=0 both sides 0 | passes stated comparison | none |
| 2.4 ideal values | line, t³ | N=1, b={t³}, b′={1}; max b−max b′=−3δ=r(t³) | subtraction direction correct | none |
| 3.1 filtration | p=2, denominator 1 | C₀(t⁴)=t²; degree changes 4→2 | Frobenius contraction | none |
| 3.2 uniform spanning | h₁=−ord_(t−1), h₀=−ord_t; U=0 | h₁(t−1)=−1<max(0,0)=0; h₀(1+t)=0=max(0,−1); empty span=0 | c≠0 distinguishes the orthogonality Check | none |
| 3.3 exponent bound | N=0,1,2 at p=2 and p=3 | p=2: q=2,2,4≤2,4,6; p=3: q=3,3,3≤3,6,9; allowed exponents reach N in each case | boundary cases satisfy q>N and upper bound | none |
| 4.1 bounds/active set | one-axis frame | coordinate weights 0,0,−δ versus values 0,−δ,−δ; axis weight δ versus value 0; active={j₀,m} | correct active-set convention | none |
| 4.2 repaired definition and Check | zero character, radii (1,0)→(0,1) | J weights 0=0 and values 0; active sets {j,2}→{j,1}; axis 2 weight 0→1 | J implication true; axis extension false | F01 repaired |
| 4.2 inactive implication | v(j)=−2, deg_j=−1, both radii 1 | both weights −1; −2<−1 on both sides | nonvacuous J-only test passes | none |
| 4.2 refinement direction | deg=(−1,−1), halve radii (1,1) | weight −2→−1; required −1≤−2 is false | rejects wrong refinement | none |
| 4.3 subdivision | characters (−1,−1),(1,−1), ray (1,1), q=2 | radii (1,1)→(0,0,2); characters gain last coordinates −1,0; weights −2,0 unchanged; both old axes become active | distinguishes old and new indices | none |
| 4.3 zero-radius case | old radius 0, q=1 | new radii (0,0), old axis active before and after; new star active | old-index restriction required | earlier repair retained |
| 4.4 conflicts | δ_character=(−1,2), radii (1,1), ray (2,1) | dot=1; s=1/2; new radii (0,1/2,1/2); new character coordinate 0; conflict count 1→0 | decreasing count | none |
| 4.5 ampleness | active characters (−1,−1),(1,−1) | determinant=2; e₁ not in their lattice, so its lift set is empty | full-lattice condition is necessary | none |
| 4.6 index pair | same index-two frame; empty X | active index 2→1 and pair (2,1)→(1,1); empty pair (0,0) | strict decrease and empty convention agree | none |
| 4.6 cone comparison | basis change M=((1,1),(1,0)) | det M=−1; (2,−1)↦(1,2), (0,1)↦(1,0), box point (1,0)↦(1,1); index remains 2 | unimodular comparison preserves multiplicity | none |
| 4.7 ample refinement | anchored one-axis frame, D empty; zero axes | θ=−1, active character −1 generates ℤ; same frame is ample; with zero axes the lattice index is 1 and all weights 0 | no nonempty-axis requirement silently used | none |
| 5.1 compatibility | standard line presentation | mark value=weight=−δ; maximum mark value=−δ=−depth; radius zero iff depth zero | equality and zero criterion | none |
| 5.2 bounds | Y={m}, exponents 0,e_m | expansion weights 0,−δ,−δ≤coordinate weights 0,0,−δ; character bound −1≤0 or −1 | both scalar and vector bounds checked | none |
| 5.3 scalar bounds | line Cartier frame, d=1 | coefficients on {1,t} have values 0,−δ; exponents {0,e_m} finite | provides the bounds used in 5.4 | none |
| 5.4 anchored presentation | ideal value with N=1, b={t}, b′={1} | radii δ,0; (e_b′−e_b)·ρ=−δ=r(t) | sign of ideal value correct | none |
| 5.5 repaired comparison route | identity refinement, a=e_m | inactive J={j₁} on both sides; a_(j₁)=0; (e_j₁−e_m)·w₀=δ≥0; axis character difference=1≥0 | old-frame admissibility suffices | none |
| 6.1 equality and inverses | exponents e_j₁+e_m, e_m and −e_m | value of t²=−2δ<weight −δ; pivot value=weight=−δ; inverse pivot value=weight=δ on active support | strict versus equal cases separated | none |
| 6.2 centre and saturation | line at origin; generators t+t²,t | C=(t); (t+t²)/t=1+t is a unit; normalized coordinates t,1,t; saturated monomials t^n, n≥0, are units exactly when n=0 | generator and unit criteria agree | none |
| 6.2 unit locus | line localized at (t−1) | t is a unit, so boundary=R and C·R=R | converse tested locally | none |
| 7.1 characters | P={m,τ} | size P=2=1+1; z^(e_m+e_τ)=t; character −1+1=0; exponent off P=0 | character correction and divisibility agree | none |
| 7.2 Frobenius generators | B={m}, Q={τ} | size Q+size T=1+1=2=size P; u′_τ=t; R=R^p[t] | cardinal bound and generation | none |
| 7.2 localization | unit y | y⁻¹=(y⁻¹)^p y^(p−1), exponents −p+p−1=−1 | p-spanning survives inverses of units | none |
| 7.3 regularity/boundary | perfect k, line; imperfect k=F_p(s) | p-basis {t}, embdim=1=trdeg, boundary (t); for imperfect k, s∉F_p(s^p)(t), so t alone does not p-span | perfectness has content | none |
| 7.4 finite-cover conclusion | marked line; marks {1} | C=(t)≠0, boundary generated by one parameter at origin; marks {1} give depth 0 and unit boundary/centre | expected resolving centres | none |
| local p-basis addition | cusp; dual numbers; line | cusp derivation dimension 2>1=trdeg; in k[ε]/ε², ε^p=0 and R^p=k≠R; line dimension=1=trdeg | excludes singular and nilpotent wrong models | corrected locator valid |
| semilinear addition | coordinate Frobenius on F̄_p², p=2,3; σ=id on infinite k | p+1 lines plus 0,E give 5 and 6 subspaces; identity makes every line saturated, infinitely many | finite fixed field essential | none |

### Supplier citations and library ownership

The base package was opened at f12922e, in `packages/ResolutionInPositiveCharacteristic/README.md`. Its §§3.1, 3.2 and 3.3 begin at lines 169, 202 and 227. Its supplier contracts at lines 927 and 934 state the proposed SchemeAndStackFoundations and LocalUniformization additions in full. They are proposed additions owned by that package, not statements already in those suppliers on main. The table uses “base package” for this file. For main roadmaps, a line refers to `TauCetiRoadmap/<roadmap>/README.md`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ResolutionInPositiveCharacteristic §3.1 | base package:169 | yes | spans, units and principal spans |
| Conventions | ResolutionInPositiveCharacteristic §3.2 | base package:202 | yes | localizations and domination |
| Conventions | ResolutionInPositiveCharacteristic §3.3 | base package:227 | yes | smooth-off and resolving definitions |
| Conventions | LocalUniformization §2.6 | base package:934 | yes, proposed unit | blow-up points, charts and minimality |
| Conventions | SchemeAndStackFoundations §4.26 | base package:927 | yes, proposed unit | monomial ideals and independent parameter classes |
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | base package:169 | yes | local principal-span argument applies to the actual marks |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | base package:227 | yes | both clauses of resolving |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main:1285 | yes | arbitrary-rank Abhyankar inequality allows trivial base valuation |
| 2.1 | DerivedDeRhamCohomology §0.23 | main:296 | yes | field p-bases and differentials |
| 3.2 | PurityForFlatCohomology Layer 5, proposed §5.11 | full unit in README contracts and plan | yes | finite fixed field and finite-dimensional spaces; finite operator family in the chain assertion |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.1 | main:450 | yes | lattice multiplicity and box points; comparison retains primitive-ray hypothesis |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.2 | main:486 | yes | replacement-generator index formula; not a prerequisite |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | base package:169 | yes | principal span at a local point |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | base package:227 | yes | blow-up terminology and resolving support |
| 6.2 | LocalUniformization Layer 2, proposed §2.6 | base package:934 | yes | chart description and minimality supply saturation |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | base package:227 | yes | smoothness and monomiality are the resolving clauses |
| 7.3 | LocalUniformization Layer 2, proposed §2.6 | base package:934 | yes | essential finite type of blow-up points |
| 7.3 | SchemeAndStackFoundations Layer 4, proposed §4.26 | base package:927 | yes | monomial ideal criterion and partial parameter systems |
| 7.3 | DerivedDeRhamCohomology Layer 0, proposed §0.27 | full unit in README contracts and plan | yes | small p-spanning family, regularity and formal smoothness |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | base package:227 | yes | resolving-centre conclusion |
| proposed DerivedDeRhamCohomology §0.27 | DerivedDeRhamCohomology §0.23 | main:296 | yes | field p-basis input for the residue field; the local-ring extension is new work |

The two additions belonging to this design fit their designated supplier layers. DerivedDeRhamCohomology §0.26 is the last unit of Layer 0 at main line 362, leaving §0.27 free. PurityForFlatCohomology §5.10 is the last unit of Layer 5 at line 2073, leaving §5.11 free. Its §5.6 at line 1958 is the algebraically closed Frobenius fixed-basis result, not the general finite-fixed-field system theorem proposed here. The plan's two vocabulary records instead point to this roadmap's own Layers 1–2. No unspecified supplier obligation is accepted in place of these full units.

The pins inspected were Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Substantial native declarations opened include:

- `LocalSubring.exists_le_valuationSubring`, `Mathlib/RingTheory/Valuation/LocalSubring.lean`, line 115: a valuation subring dominating the local subring, rather than a claim about a fixed real value group.
- `hahnEmbedding_isOrderedAddMonoid`, `Mathlib/RingTheory/HahnSeries/HahnEmbedding.lean`, line 58: the ordered additive embedding into lexicographic Hahn series. Finite Archimedean rank is supplied separately by the Abhyankar argument.
- `Hyperreal.archimedeanClassMk_epsilon_pos`, `Mathlib/Analysis/Real/Hyperreal.lean`, line 256, and `AddCommGroup.equiv_directSum_zmod_of_finite'`, `Mathlib/GroupTheory/FiniteAbelian/Basic.lean`, line 154: the infinitesimal convention and finite-group character input.
- `Algebra.trdeg`, `Mathlib/RingTheory/AlgebraicIndependent/Basic.lean`, line 48: the native cardinal-valued dimension, explicitly read as a natural number under the README's finiteness convention.
- `TauCeti.formallySmooth_of_isRegularLocalRing`, `TauCeti/RingTheory/RegularLocalRing/Smooth.lean`, line 118: essential finite type and formally smooth residue field are required. The perfect-field setting supplies the residue-field condition.
- `TauCeti.IsRegularLocalRing.of_formallySmooth`, `TauCeti/RingTheory/Smooth/Regular.lean`, line 121: regular base, locality and essential finite type are required, as supplied here.
- The field p-basis API in `TauCeti/FieldTheory/Frobenius/PBasis.lean`, lines 97, 195, 362 and 374: this supplies field notions and bases, not the new local-ring smoothness theorem. DerivedDeRhamCohomology §0.23 remains the cited owner of that field input.
- `Valuation.centerIdeal`, `Valuation.mem_centerIdeal` and `Valuation.isPrime_centerIdeal`, `TauCeti/RingTheory/Valuation/Center.lean`, lines 77, 89 and 99: the duplicate identified in R01. The carrier is exactly the elements of value below one; no hidden nontriviality or nonzero-centre hypothesis is required for primality.

Ownership searches used the objects—Cartier frames and operators, semilinear systems, strong p-bases of local rings, Cox frames, saturated blow-up points and ample presentations—across main, the available open roadmap heads, board packages and the pinned libraries. Homonymous Cartier-frame terminology in differential-equation material does not supply these simultaneous valuation frames. Saturated log modifications likewise do not supply the saturated coordinate rings used here. Apart from R01, no competing owner of the arbitrary-point Cox-frame construction was established. The main tree has no ResolutionInPositiveCharacteristicPartV folder; no dropped cited id, conflicting revision or second-copy case was found in the supplied overlap material. The empty board-package index limits the base-package head certification as recorded below.

Overlap check: read NormalizedLinksAndModelFunctions (open pull request 4796, scope in its README), AdicCoefficientsAndComparisonsPartII (main, scope at line 1629), LocalUniformization (main, line 1292), ToroidalEmbeddings (main, line 1537), ToroidalSemistableReduction (main, line 1381). Normalized real valuation links belong to NormalizedLinksAndModelFunctions; prime-controlled alterations and valuative spaces to AdicCoefficientsAndComparisonsPartII; local blow-ups to LocalUniformization; toroidal monoids and modifications to ToroidalEmbeddings; semistable alterations to ToroidalSemistableReduction. The character frames over arbitrary point sets, Cartier bounds and saturated ample centres are owned here. Cone multiplicities in the comparison belong to ConeComplexesAndSubdivisions.

### Mechanical dependency checks

The dependency check returned:

```text
candidate: ResolutionInPositiveCharacteristicPartV is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 245 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The section check returned:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1065: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1065: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1176: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1202: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
sections: 6 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These six lookup failures do not establish missing sections: the base package inspected above contains the cited statements. The distinction between that package and main is retained throughout this report. All prerequisite lines were read; no additional forward cycle or unowned prerequisite was established.

### Downstream use and fidelity

The downstream probes use the ample-refinement result, the smooth monomial centre, and the final finite-cover implication named in the Summary and filed goal. Each is tested against its actual providers, not against an unnamed “standard” theorem.

Downstream use: ample refinement (§4.7), 4 clauses: finite axes and bounds → §4.1; anchoring → §4.1; finite comparisons and their preservation → §§4.2–4.4; ample character → §§4.5–4.6.

Downstream use: smooth monomial blow-up points (§7.3), 5 clauses: saturated point → §6.2; character expansion → §7.1; at most n Frobenius generators → §7.2; p-basis and smoothness → proposed DerivedDeRhamCohomology §0.27; boundary factorization and monomiality → §7.3 and the base package's proposed SchemeAndStackFoundations §4.26.

Downstream use: resolving centre from finite cover (§7.4), 6 clauses: perfect prime-characteristic base → Conventions; marked algebra → §1.2; finite cover → §2.3; anchored then ample presentation → §§5.4–5.5; finite nonzero homogeneous centre → §6.2; support and smooth-monomial clauses → §7.3 and ResolutionInPositiveCharacteristic §3.3.

The filed text, board issue 40705, was compared section by section. The following records the mathematical content, including the statuses and named conditional inputs, rather than requiring identical prose.

| Filed section | Design sections | Disposition |
|---|---|---|
| §1, presentations and frames | 4.1–4.2, 4.5, 5.1–5.2 | reworded and distributed; the J-only refinement reading agrees with the filed definition of w(x,j) |
| §2, Cartier bounds and anchored presentations | 3.1–3.3, 5.3–5.4 | carried; T2 routes and stated conditional inputs retained; semilinear addition is specified in full |
| §3, subdivisions and lattice descent | 4.3–4.6 | carried with the earlier correction: F03, restricting the subdivision converse to old indices; comparison remains unused |
| §4, ample refinement and presentation | 4.7, 5.5 | carried with the earlier correction: F05, using old-frame admissibility; the latest repair makes J explicit |
| §5, centre and saturated points | 6.1–6.2 | carried, including generator, support and saturation conditions |
| §6, generators and regularity | 7.1–7.3 | carried with p-basis supplier and T1 status; essential finite type follows from the named blow-up-point input |
| §7, resolving centre from finite cover | 7.4 | carried with the same finite-cover hypothesis and conditional composition status |

The shared Part II vocabulary is owned in Layers 1–2 under the supplied ownership assignment, not re-planned as a second independent copy. The two general supplier statements remain in their designated suppliers' layers, with fresh end-of-layer section ids. Source extraction-line references in the filing are replaced by the source's file/declaration locators. The opening still names both filed arithmetic end goals and their stated chain; they are not replaced by the immediate consumer. R01 concerns an added API item and does not ask to drop a filed statement.

Filed text: 7 sections compared; departures: none.

## Beyond the filed text

Layers 1–2 make the shared vocabulary explicit; §1.3 gives the finite-rank Hahn route to hyperreal domination; §3.2 makes value-group independence explicit. The additional line, cusp and lattice Checks, including the new inactive-axis counterexample, and the expanded supplier units were reviewed as additional mathematics. R01 identifies duplicate ownership within that added API.

Source independence: 20 passages compared with 1 source, OAI26lib: the fifteen sampled targets and five further passages from §§1.1, 4.3, 4.5, 5.5 and 7.3. No copied nonmathematical passage or reused table was established. OAI26lib accounts for all external-source citations, with 34 key occurrences including conventions and bibliography. Its module organization was compared with the layers: the dependencies 3.3→5.3, 4.7→5.5 and 5.5→6.2→7.3 force the principal order, while the valuation and character branches meet in presentations. No independent arrangement defect was established.

Research link: OpenAI (2026), OAI26lib G/AffineResolution.lean, uses the anchored presentation, ample presentation and resolving-centre results in its graded affine resolution argument. The README and filed motivation connect this supplier chain to log resolution and the named arithmetic consumers; this review does not independently establish those distant arithmetic conclusions.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection carrying these notions and composed headline. The field is algebraic geometry; valuation rings, regular local rings and Frobenius connect it to the pins. The decision covers publication, personal-mathematics and importance concerns arising from this unrefereed formal collection; no uncovered headline source was identified.

## Not verifiable

- OAI26lib was read as text, not compiled or kernel-checked. Its source status does not establish compatibility with the pinned libraries. No source text needed for the sampled checks was inaccessible.
- This design contains no `Suggested.lean`. Headline statability, missing signatures, one-tactic padding, imports and retained binders must be checked on the actual package file; they were not tested by elaboration here.
- The supplied board-package index contains no package entries. The base package was independently read at f12922e, the explicit head identified in the earlier repair, but its latest head cannot be certified from that index. Its actual §§3.1–3.3 and proposed supplier units were read, so absence from the local content tree is not evidence that these statements do not exist.
- The library inspection establishes the substantial dependencies and duplicate listed above; it is not an exhaustive audit of every incidental type identifier or every proof in the external formal collection.
- The distant arithmetic end goals are retained as filed motivation. Their own roadmaps' theorems were not re-reviewed here.

Automatic checks set aside as false positives: the six displayed UNRESOLVED lines concerning ResolutionInPositiveCharacteristic §§3.1 and 3.3. The inspected base package contains both sections and the required statements. This resolution does not describe that package's proposed additions as already present on main.

## Source issues

- none

## For the human reviewers

- OAI26lib is an unrefereed formal collection read as text. The manifest records Apache-2.0 provenance; its licence history was not independently audited. No Lean acceptance file exists here to compare for code reuse.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "7c3eefa2603a3390524acc99c60cce28267cdc8d", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartV~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
