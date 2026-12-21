<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41657#issuecomment-7925449189 -->
Review (codex) of 3a71cdc

Verdict: accepted

**Source independence:** 20 passages compared with 1 source, OAI26lib: the fifteen sampled sections and five further passages in §§1.1, 2.1, 4.3, 5.5 and 7.3. No copied nonmathematical expression or reused source table was established. OAI26lib has all 31 source-locator groups, with 34 key occurrences including conventions, statuses and bibliography. Its module organization and section headings were compared: the valuation and character branches meet in presentations; §3.3→§5.3, §4.7→§5.5 and §5.5→§6.1→§6.2→§7.3 force the principal progression. No independent arrangement defect was established.

**Research link:** OpenAI (2026), OAI26lib G/AffineResolution.lean, composes anchored presentations, ample presentations and resolving centres in its graded affine resolution proof. This link is visible at lines 69–73. The more distant log-resolution and arithmetic goals are the README's filed motivation, not additional theorems certified by this review.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection carrying these notions and the composed headline. The field is algebraic geometry; valuation rings, regular local rings and Frobenius connect it to the pins. The decision covers the publication, personal-mathematics and importance tests for this unrefereed collection; no uncovered headline source was identified.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: the previous library-ownership finding is repaired, and this review establishes no further blocking finding. The fifteen sampled targets, the supplier statements, and all seven filed sections were checked against their sources and providers. There are no small corrections or format notes; Lean elaboration is unavailable in this design lane.

## Previous finding and repair

| Previous finding | Disposition | Repaired passage and evidence |
|---|---|---|
| F01, also called R01 in the preceding review: duplicate ownership of the prime centre | repaired | In `packages/ResolutionInPositiveCharacteristicPartV/design/README.md`, §1.3, line 177: “In the multiplicative carrier of the Conventions it is Tau Ceti `Valuation.centerIdeal` of x on A”; the same paragraph cites `Valuation.isPrime_centerIdeal`. The former primality API target is absent. The Needs line at 189, ownership at 1255, and supplier contract at 1273 record the import. Target 1.3 of `design/plan.json` likewise imports both declarations and retains only the depth criterion in its API. |

I opened `TauCeti/RingTheory/Valuation/Center.lean` at the pin: `Valuation.centerIdeal`, line 77, takes a valuation bounded by 1 on the image of R and has carrier `{r : w(r) < 1}`; `Valuation.mem_centerIdeal`, line 89, states precisely that membership test; `Valuation.isPrime_centerIdeal`, line 99, proves primality under the same bound. Neither nontriviality of the valuation nor finite transcendence degree is required. Taking R = A translates the bound to x ≤ 0 and membership to x < 0, including zero, whose log value is bottom.

The changed curve Check, the plan, and the added supplier prose agree. At x = −ε ord_t the two centre constructions both give (t); for the trivial valuation both give (0). The wrong strict sign gives the empty set, while using x ≤ 0 gives A. The pattern sweep included the remaining valuation API and the field and ring p-basis APIs: it found no further target rebuilding the prime-centre construction. Earlier repairs also remain present: the local unit-boundary converse, the nonzero-c orthogonality counterexample, J-only refinement of activity, old-index subdivision clauses, and old-frame admissibility in §5.5.

## Verified sound

Read the complete README, all 29 targets and 44 tests in the plan, the two full proposed supplier units, and the filed text. The mathematical checks below cover all fifteen sampled targets, the headlines, the repaired centre, and the other numbered sections. For unchanged material I also used the preceding review's rows with explicit computed values, not its general assertions of soundness. A computed example tests a convention or a failure mode; it is not presented as a proof of the universal theorem.

No restriction to selected primes, computational procedure, upward dependency, cycle, second plan of a roadmap on main, or unresolved mathematical obligation in place of either proposed supplier unit was established. No machine path, sorry'd data, or `set_option` occurs in the design. The four placement records in the plan contain two complete supplier statements and two assignments to this roadmap's own Layers 1–2.

### Sampled source locators

All fifteen sampled targets were readable in OAI26lib at commit 25d68c0. No additional locator marked unverified was found. These are formal-source locators, so the exact file and declaration replace printed theorem and page numbers. In this table, G means `AlgebraicGeometry/Resolution/Graded`, S means `AlgebraicGeometry/Resolution/Simultaneous`, and FR means `RingTheory/Frobenius`, under `lean/OAI`. Line numbers identify the corresponding cached extraction of that module.

| Sampled target | Source opened | Hypotheses and conclusion checked |
|---|---|---|
| 1.2 Marked algebras and resolving centres | G/MarkedAlgebra/Basic.lean, `MarkedAlgebra`, lines 39–54; `HasResolvingCenter`, 66–68 | Finite type, fraction field, homogeneous nonzero generators, nonempty marks, smoothness off the boundary, and a finite homogeneous nonzero resolving span. |
| 1.4 Tilts | G/MarkedAlgebra/Tilt.lean, `tilt`, 86–92; `tilt_le`, 115–119; `lt_tilt`, 121–125; generator comparison in the final section | The upper bound is on A; the strict comparison uses real weight gaps and infinitesimal corrections. The source also supplies the comparison from homogeneous generators cited as `le_weight`. |
| 2.3 Valuation families and finite covers | G/ValuationFamily/Basic.lean, 40–47, 100–177, `HasFiniteCover`, 226–232 | Both valuation inequalities, the depth-zero equality, the mark gap, common-maximum formulas, and a finite family of adapted Cartier frames are retained. The nonzero residual-value convention avoids subtracting bottom values. |
| 3.2 Uniform spanning sets | S/CartierFrame/Adaptation.lean, `exists_spanning_set_of_semilinear`, 31–89; `exists_adapted_spanning_set`, 98–137 | Finite dimension, a finite nonempty operator family, surjective field endomorphism with finite fixed field, and monotone recurrence maps. The pool and its bases at lines 40–49 are chosen without Γ, justifying the stated uniformity in the value group. |
| 3.3 Monomial expansions of bounded value | S/CartierFrame/Expansion.lean, `exists_monomial_expansion`, 93–140 | Nonzero denominator, finite generating space, orthogonality, prime characteristic and perfectness. The proof chooses q = p^l with l positive and q ≤ p(N+1); the finite coefficient set precedes the valuation. |
| 4.1 Frames, weights and active sets | G/Cox/Frame.lean, `Frame`, 39–43; `weight`, 52–53; `active`, 63–64; `Bounds`, 67–69; `Anchored`, 73–74 | Integer characters, nonnegative radii under bounds, coordinate value ≤ weight, and an active coordinate of character −m e_t for each axis. Axes have value 0. |
| 4.5 Ample frames | G/Cox/Frame.lean, `AmpleMonomial`, 94–104; G/Cox/Ampleness.lean, `Ample`, 67–68, `Anchored.ample`, 80–90, `Ample.subdivide`, 231–245, `Ample.hasAmpleDegree`, 335–342 | The absorption property, support of pivots and lifts, and the additional full-lattice hypothesis for an ample degree agree. Finite J gives finitely many active sets. |
| 4.6 The index of the active lattices | G/Cox/LatticeIndex.lean, `indexPair`, 50–63; `indexPair_lt`, 273–304; `FullRank.exists_ray_decreasing_indexPair`, 310–315 | Maximum finite index and number of maximizing active sets, not number of points. A proper active lattice is necessary. For empty X the pair is (0,0). |
| 4.7 The ample refinement | G/Cox/Refinement.lean, `Frame.exists_ample_refinement`, 100–119 | Finite axes, finite J and finite comparisons; ordered rational-vector-space values; bounds and anchoring; all four conclusions, including comparison preservation. |
| 5.1 Presentations and compatible frames | G/Presentation.lean, 38–48, 68–73, `Compatible.weight_mark`, 119–133, `Compatible.radius_eq_zero_iff`, 135–141 | The base and mark images, common nonpositive mark character, active mark, bounds and depth-zero condition match. The converse about vanishing radii uses nonempty marks. |
| 5.4 The anchored presentation | G/ValuationFamily/ScalarPresentation.lean, `exists_common_denominator`, 39–57; construction, 110–143; `exists_anchored_presentation`, 146–149 | The positive common denominator, signs of list radii, compatibility, scalar bounds and anchoring are all supplied. “Admits an anchored frame” includes scalar bounds by §5.2. |
| 6.1 Values of monomials | G/Center/AmplePresentation.lean, `value_monomial_pair`, 176–189; `value_monomial_le`, 191–195; `value_monomial_eq_iff`, 197–201; `dot_zero_iff`, 203–214 | Negative exponents are allowed only on active indices. Equality is exactly active support. Strictly negative ample character and nonnegative radii give the zero criterion. |
| 7.1 Cartier expansions with characters | G/Center/AmplePresentation.lean, `exists_cartierExpansion_of_degree_le`, 233–269; `exists_cartierExpansion`, 271–277 | P contains all axes, has cardinality at most n plus the number of axes, and axis exponents correct the character without changing the monomial. |
| 7.2 Frobenius generators at a saturated point | G/Center/FrobeniusGenerators.lean, `exists_frobenius_generators`, 240–253 | Locality, character lifts, saturation and the character-preserving Cartier expansion give new lifts and Q with P minus the active set contained in Q and card Q + card T ≤ card P. |
| 7.4 Resolving centres from a finite cover | G/AffineResolution.lean, `affine_resolution`, 64–73; G/Center/Resolution.lean, `resolves_boundary`, 168–177 | Lines 69–71 compose the anchored presentation, ample presentation and resolving-centre results. This is the claimed conditional composition, not a purported separately named theorem. The essential-finite-type input follows from the marked algebra. |

The two supplier statements were also checked: `LinearAlgebra/Semilinear.lean`, lines 38–42, 93–96 and 190–207, supplies finite equivariant maps, saturated subspaces and finite pools of chains; FR/PBasis.lean, lines 91–122, supplies the strong injective/surjective coefficient-map definitions; FR/Etale.lean, lines 115–123, supplies formal smoothness over a perfect base; FR/RegularLocalRing.lean, lines 50–57, 81–115 and 152–173, supplies partial parameters, the dimension criterion, and both domain and local versions of the small p-spanning theorem. The proposed unit explicitly cites the local version. Finite monomials are read with the finite-support convention of the README.

### Adversarial values

Unless specified otherwise, k is perfect of characteristic p, A = k[t], K = k(t), and δ > 0 is infinitesimal. The line presentation is z = (1,t,t), with indices j₀,j₁,m, characters (0,0,−1), one axis τ of radius δ, and ample character −1. Its active set at the origin is {j₀,m}; the axis coordinate is 1. Arithmetic in the exponent, subdivision and determinant rows was recomputed directly, including p = 2 and 3.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weight and leading part | degree and trivial weights on 1+t | Degree: lead = t, W(1+t)=1, W(1+t−t)=0<1. Trivial: lead = 1+t and residual is 0. | Distinguishes the gradings. | none |
| 1.2 boundary and local converse | marks t,1−t globally and at (t) | (t,1−t)=A although neither is a global unit; at (t), 1−t is a unit and the extended ideal is R. | Correct local hypothesis. | none |
| 1.3 imported centre | −ε ord_t; trivial valuation; rank two | Centres are respectively (t), (0), (s,t), for x(s)=−ε and x(t)=−ε². Both log and multiplicative definitions give these sets; wrong-sign set is empty. | Repair matches the pin. | F01 repaired |
| 1.3 domination | s/t^m in the lexicographic valuation ring | x(s/t^m)=−ε+mε²<0 for every integer m≥0; units have value 0 and invert in R. | Two scales are necessary. | none |
| 1.4 tilt | t and 1/t with degree weight | tilt(t)=1−δ≤1; tilt(1/t)=−1+δ>−1. For 1 versus t, 0<1−δ. | Upper bound correctly restricted to A. | none |
| 2.1 Cartier coefficients | p=2 line; p=3 cusp | C₀(t²)=t, C₁(t²)=0, reconstruction=t². For basis t² in the cusp, C₀(t³)=t outside A, but t²C₀(t³)=t³ in A. | Denominator and root-coefficient convention tested. | none |
| 2.2 common maximum | parameter depth=δ, multiplier −2; empty Y | (δ,δ) becomes (−2δ,−2δ). On empty Y the weakening inequalities have no instances. | Correct coincident-pair negation; empty restriction is intentional. | none |
| 2.3 family and finite cover | t³; valuation at t=1 | g(t³)=−3δ=tilt(t³)≤0. At t=1, depth=0, g(t−1)=0 while x(t−1)<0. | Family meets the depth-zero clause; g=x would fail. | none |
| 2.4 ideal values | f=t³, b={t³}, b′={1}, N=1 | N r(f)=−3δ=b(x)−b′(x)=−3δ−0. | Subtraction sign agrees. | none |
| 3.1 Cartier filtration | p=2, d=1, t⁴; cusp s={t}, d=t² | C₀(t⁴)=t²: degree 4 becomes 2. In cusp d²t=t⁵ and d³t=t⁷ are in A while t is not. | Stable space need not lie in A. | none |
| 3.2 uniform spanning | U=span{1,t}; h_c=−ord_(t−c); U=0 | For c≠0, h_c(t−c)=−1<max(0,0)=0. For c=0, h₀(1+t)=0=max(0,−1). For U=0, t-set empty and span=0. | Orthogonality excludes the varying missing lines. | none |
| 3.3 bounded exponents | N=0,1,2 at p=2 and p=3 | p=2: q=2,2,4 and upper bounds 2,4,6. p=3: q=3,3,3 and upper bounds 3,6,9. In every case q>N, p divides q and exponents through N are available. | Boundary values agree. | none |
| 4.1 bounds and activity | line frame | Values (0,−δ,−δ;0), weights (0,0,−δ;δ), active set {j₀,m}. | Axes are inactive at positive radius. | none |
| 4.2 refinement | zero character, radii (1,0) to (0,1) | J-weight 0=0 on both sides; active sets {j,2} and {j,1}. With character (−1,−1), halving (1,1) changes weight −2 to −1, violating −1≤−2. | J-only activity and refinement direction both tested. | none |
| 4.3 subdivision | characters a=(−1,−1), b=(1,−1), radii (1,1), ray (1,1), q=2 | Coordinate remainders 0,0; s=1; new radii (0,0,2); new characters (−1,−1,−1),(1,−1,0); weights remain −2,0. Both old axes become active. | Old and new indices distinguished. | none |
| 4.4 conflict count | δ-character=(−1,2), radii (1,1), ray (2,1) | Dot=1; s=1/2; new radii (0,1/2,1/2); new character entry 0; conflict count 1 to 0. | Strict decrease. | none |
| 4.5 ample versus ample degree | index-two lattice generated by a,b above | det(a,b)=2, e₁ not in lattice. For E={0,e₁,e₂}, θ=(−2,−6), N=2, the absorbed vectors are 4a+2b, 5a+b, 5a+3b. No lift of e₁ exists. | Absorption does not replace full lattice generation. | none |
| 4.6 lattice index pair | index-two subdivision; empty X | Before (2,1). Afterwards e₁,e₂ and (−1,−1,−1) generate ℤ³, so (1,1). Empty X gives (0,0). | Index and count conventions agree. | none |
| 4.6 cone comparison | dual basis (1/2,1/2),(0,1) | e₁=(2,−1), e₂=(0,1); determinant magnitude 2. Matrix ((1,1),(1,0)) sends these to (1,2),(1,0), and box point to (1,1); replacement index=(1/2)·2=1. | Same convention as supplier. | none |
| 4.7 ample refinement | line, D empty; zero axes | Line: θ=−1, pivot e_m, lift −e_m; same frame works. Zero axes: lattice ℤ⁰ has index 1, all weights 0, empty character and pivot 0 satisfy the shifted inequalities e_i≥0. | No hidden positive-rank assumption. | none |
| 5.1 compatibility | line; depth 0 | Mark value and weight both −δ. At depth 0 both are 0 and radius is 0. | Both directions of radius criterion. | none |
| 5.2 scalar/vector bounds | Y={m}, D={0,e_m} | Expansion weights 0,−δ,−δ are ≤ 0,0,−δ. Character inequalities are −1≤0 and −1≤−1. | Scalar and coordinatewise bounds agree. | none |
| 5.3 scalar-bound construction | line frame, d=1 | Denominator value 0=tilt(1)=g(1); coefficient list {1,t} has residual values 0,−δ and finite exponents 0,e_m. | Active denominator and finite bounds present. | none |
| 5.4 anchored presentation | N=1, b_t={t}, b′_t={1} | Their radii are δ,0; character e_b′−e_b has weight 0−δ=−δ=r(t). The M-axis has radius δ and an active mark. | Signs and anchoring agree. | none |
| 5.5 vector-bound refinement | identity refinement of line frame, a=e_m | Inactive J={j₁}; a_j₁=0. (e_j₁−e_m)·w₀=δ≥0; degree difference 1≥0. | Admissibility uses F₀ as repaired. | none |
| 6.1 equality and inverses | e_j₁+e_m, e_m, −e_m | Values −2δ<−δ, −δ=−δ, and δ=δ respectively. The inverse exponent is supported on active indices. | Equality iff active support. | none |
| 6.2 centre and saturation | line at origin | Character −1 means a_m=a_τ+1, so generators have t-exponent at least 1 and include t: C=(t). Normalized coordinates are 1,t,1,t; t⁻¹ is outside k[t]_(t), while 1⁻¹=1 is inside. | Nonzero centre, support and inverse condition. | none |
| 7.1 character correction | line, P={m,τ} | card P=2=n+card T; t=z^(e_m+e_τ), with character −1+1=0. | Axis correction preserves value and fixes character. | none |
| 7.2 Frobenius generators | B={m}, Q={τ}; p=2,3 | card Q+card T=1+1=2=card P; u′_τ=t. For y=1+t, (y⁻¹)^p y^(p−1)=y⁻¹ for both primes. | Generator count and inverse closure agree. | none |
| 7.3 smooth monomial point | line; imperfect base 𝔽_p(s) | Perfect base: dim Der(R,k)=1=trdeg R, boundary=(t). Imperfect base: s is outside 𝔽_p(s^p)(t), an extension of degree p, so t does not p-span. | Perfectness has a concrete role. | none |
| 7.4 composition | line with marks t; A=K=k, marks 1 | Line gives S={t}, C=(t). Dimension zero gives n=0, T=P=Q empty, C=A, R^p=R=k and empty boundary parameter list. | Both genuine and boundary cases fit. | none |
| Semilinear supplier unit | Frobenius on algebraic closure, rank 2; empty operator family | Stable lines number p+1, hence p+3 subspaces: 5 for p=2, 6 for p=3. With no operators, the fixed-preimage equation requires W=E, giving one subspace. | Finite fixed field and degenerate cases consistent. | none |
| Local p-basis supplier unit | smooth line, cusp, dual numbers | Derivation dimensions are 1,2,1; transcendence degrees 1,1,0. In k[η]/η² at p=2,3, η^p=0, so the coefficient map has nonzero kernel; the one-element spanning family has size 1>0. | Singular and nonreduced cases do not meet the small-basis criterion. | none |

The field assumptions exclude the zero ring from the marked-algebra construction. Finite lists and nonempty marks ensure that all maxima used for depths and ideal values exist. Denominators in §§2.1 and 3.3 are nonzero, and the common integer denominator of §5.4 is positive. General Γ is retained in §§3.2–3.3; rational scalar multiplication is required in Layer 4; no Archimedean assumption is inserted there.

### Suppliers and existing library objects

The content head is 784cd2cc8ac9. The pins agree with the plan: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. For the base roadmap I reopened the supplied package snapshot f12922e, including its additions manifest and both consumed addition files. This is a package snapshot, not an assertion that those additions are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | `packages/ResolutionInPositiveCharacteristic/README.md`:169 at f12922e | yes | Principal-span argument over a local algebra; applied to the specified generators. |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | same README:227 | yes | Smoothness off and the two resolving clauses. |
| 1.3 | LocalFieldsRamificationPartII §5.3 | `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`:1285 | yes | Rational-rank bound for an extension of valued fields; trivial base valuation is allowed. |
| 1.3 | Tau Ceti centre declarations | `TauCeti/RingTheory/Valuation/Center.lean`:77,89,99 | yes | Bound ≤1 and prime ideal of values <1; the repaired citation. |
| 2.1 | DerivedDeRhamCohomology §0.23 | `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`:296 | yes | Field p-bases, finite and infinite, and differentials. |
| 3.2 | PurityForFlatCohomology Layer 5, proposed §5.11 | full unit in design contracts:1324 and plan | yes | Finite fixed field; finite dimension; finite operator family in the chain clause. |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.1 | `TauCetiRoadmap/ConeComplexesAndSubdivisions/README.md`:450 | yes | Multiplicity uses primitive generators; box-point comparison only. |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.2 | same README:486 | yes | Index formula, distinguished from multiplicity when the replacement is not primitive. |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | base package README:169 | yes | Local principal spans. |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | base package README:227 | yes | Blow-up points and resolving support. |
| 6.2 | LocalUniformization Layer 2, proposed §2.6 | base package `additions/blowup-points-of-submodules.md`:1 | yes | Chart description and minimality of local blow-up points. |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | base package README:227 | yes | Smoothness and monomiality are the required clauses. |
| 7.3 | LocalUniformization Layer 2, proposed §2.6 | base package `additions/blowup-points-of-submodules.md`:13 | yes | Clause (d): finite type of charts and essential finite type of localizations. |
| 7.3 | SchemeAndStackFoundations Layer 4, proposed §4.26 | base package `additions/snc-monomial-stalks.md`:1 | yes | Independence in m/m² and monomial ideals, including the empty parameter family. |
| 7.3 | DerivedDeRhamCohomology Layer 0, proposed §0.27 | full unit in design contracts:1296 and plan | yes | Small p-spanning family, regularity, partial parameters, and formal smoothness. |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | base package README:227 | yes | The exact resolving conclusion. |
| Conventions/contracts | ResolutionInPositiveCharacteristic §3.2 | base package README:202 | yes | Localization and domination, including the maximal-ideal criterion. |
| Proposed DerivedDeRhamCohomology §0.27 | DerivedDeRhamCohomology §0.23 | supplier README:296 | yes | Field p-basis input for the residue field. |

DerivedDeRhamCohomology §0.26 at line 362 and PurityForFlatCohomology §5.10 at line 2073 are the respective last units of the designated layers on main. The proposed §0.27 and §5.11 do not replace them. PurityForFlatCohomology §5.6, line 1958, concerns a bijective Frobenius-semilinear operator over an algebraically closed field; it does not already state the finite-system theorem for an arbitrary automorphism with finite fixed field.

The substantial native declarations opened, beyond the centre declarations, were:

- `LocalSubring.exists_le_valuationSubring`, `Mathlib/RingTheory/Valuation/LocalSubring.lean`:115, supplies domination, not a prescribed real value group. `ValuationSubring.valuation`, `Mathlib/RingTheory/Valuation/ValuationSubring.lean`:164, supplies its valuation.
- `hahnEmbedding_isOrderedAddMonoid`, `Mathlib/RingTheory/HahnSeries/HahnEmbedding.lean`:58, supplies an injective ordered additive map into lexicographic real Hahn series. Finite rank is a separate input. `Hyperreal`, `epsilon`, and `archimedeanClassMk_epsilon_pos`, `Mathlib/Analysis/Real/Hyperreal.lean`:45,229,256, supply the chosen ultrapower and infinitesimal.
- `Algebra.trdeg`, `Mathlib/RingTheory/AlgebraicIndependent/Basic.lean`:48, is cardinal-valued; the design explicitly reads it as natural under finiteness. `Algebra.FiniteType.isNoetherianRing`, `Mathlib/RingTheory/FiniteType.lean`:182, and `Algebra.EssFiniteType`, `Mathlib/RingTheory/EssentialFiniteness.lean`:40, supply the finiteness language.
- `frobeniusEquiv`, `Mathlib/FieldTheory/Perfect.lean`:120; `Polynomial.card_roots'`, `Mathlib/Algebra/Polynomial/Roots.lean`:77; `Module.finBasis`, `Mathlib/LinearAlgebra/Dimension/Free.lean`:343; and `Submodule.pow_succ`, `Mathlib/Algebra/Algebra/Operations.lean`:324, supply the elementary inputs used in the Cartier route.
- `AddCommGroup.equiv_directSum_zmod_of_finite'`, `Mathlib/GroupTheory/FiniteAbelian/Basic.lean`:154, supplies the finite-group character step. `IsOrderedModule`, `Mathlib/Algebra/Order/Module/Defs.lean`:232, records order-compatible scalar multiplication.
- `Algebra.FormallySmooth`, `Mathlib/RingTheory/Smooth/Basic.lean`:69, includes projectivity of differentials and vanishing H1 cotangent; `IsRegularLocalRing`, `Mathlib/RingTheory/RegularLocalRing/Defs.lean`:52, includes locality and Noetherianity. `Ideal.toCotangent`, `Mathlib/RingTheory/Ideal/Cotangent.lean`:56, is the quotient map used for parameter classes.
- `TauCeti.formallySmooth_of_isRegularLocalRing`, `TauCeti/RingTheory/RegularLocalRing/Smooth.lean`:118, requires essential finite type and formally smooth residue field. `TauCeti.IsRegularLocalRing.of_formallySmooth`, `TauCeti/RingTheory/Smooth/Regular.lean`:121, requires regular base, locality and essential finite type. These are met in the cited perfect-field application.
- `TauCeti.IsPIndependent` and `TauCeti.IsPBasis`, `TauCeti/FieldTheory/Frobenius/PIndependent.lean`:184 and `PBasis.lean`:97, are field notions, imported through DerivedDeRhamCohomology §0.23. `TauCeti.sum_pow_mul_pMonomial_bijective`, `TauCeti/RingTheory/Frobenius/PMonomial.lean`:143, uses an integrally closed domain and dual derivations; it does not duplicate the proposed local-ring criterion from a small p-spanning family.

Object searches across the pinned libraries, main, available open roadmaps and board checkout used Cartier frames and operators, p-spanning, semilinear systems, active lattices, ample degrees, saturated points and resolving centres. No further competing owner was established. The overlaps contain no dropped cited id, conflicting revision, or second-copy case, and Part V has no existing roadmap folder on main. The additional open scopes inspected in this round include MetricUltraproductsOfNormedRings and RankGapsOnThickCrosses; their ultraproducts and flag tilts are different constructions.

Overlap check: read MetricUltraproductsOfNormedRings (pull request 7675, scope line 1503), NormalizedLinksAndModelFunctions (4796, line 1516), RankGapsOnThickCrosses (7685, line 1646), AdicCoefficientsAndComparisonsPartII (main and revision 7211, scope), LocalUniformization (main, line 1292), ToroidalEmbeddings (main, line 1537), and ToroidalSemistableReduction (main, line 1381). Hyperreals are imported from Mathlib; field p-bases belong to DerivedDeRhamCohomology §0.23; local blow-up points belong to LocalUniformization; monomial local ideals belong to SchemeAndStackFoundations; cone multiplicities and star-subdivision indices belong to ConeComplexesAndSubdivisions. The normalized real valuation links, prime-controlled alterations, toroidal modifications and semistable alterations remain in their named roadmaps. Arbitrary-point Cox frames, their Cartier bounds and saturated ample centres are owned here; no shared object was assigned two owners.

### Mechanical checks

Dependency check output:

```text
candidate: ResolutionInPositiveCharacteristicPartV is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 256 edges, 0 problem(s)
```

Section check output:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1066: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1066: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1177: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1203: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
sections: 6 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The base package sections were independently opened, as recorded in the supplier table. Thus these messages do not establish absent statements. Every Needs line and layer dependency paragraph was read. The JSON parses and its target and supplier records agree with the README.

### Headlines and downstream use

The headlines are ample refinement (§4.7), anchored and ample presentations (§§5.4–5.5), the bounded Frobenius generating family (§7.2), the smooth monomial centre (§7.3), and resolving centres from a finite cover (§7.4). This is a design, with no `Suggested.lean`. Consequently there are no sorried signatures, retained-binder checks, import checks or one-tactic padding probes to run on an acceptance file. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No Lean process was started, and this verdict makes no claim that these headline signatures have elaborated at the pins.

Downstream use: ample refinement (§4.7), 4 clauses: finite axes and coordinate bounds → §4.1; anchoring → §4.1; finite comparisons and preservation → §§4.2–4.4; ample degree → §§4.5–4.6.

Downstream use: smooth monomial blow-up points (§7.3), 5 clauses: saturated point → §6.2; character-preserving expansions → §7.1; at most n Frobenius generators → §7.2; p-basis, regularity and smoothness → proposed DerivedDeRhamCohomology §0.27; boundary factorization and monomial ideal → §7.3 and proposed SchemeAndStackFoundations §4.26 in the base package.

Downstream use: resolving centre from finite cover (§7.4), 6 clauses: perfect prime-characteristic base → Conventions; marked algebra → §1.2; finite cover → §2.3; anchored then ample presentation → §§5.4–5.5; finite nonzero homogeneous centre → §6.2; support, smoothness and monomiality → §7.3 and ResolutionInPositiveCharacteristic §3.3.

### Filed text

Compared the seven numbered sections of the filed text, board issue 40705, including hypotheses, statuses, quantifier order, constants, routes and citations. The supplied ownership assignment places the shared Part II vocabulary in this roadmap; it is not a new reassignment made by this review. The Part I citation follows its supplied package numbering, §§3.1–3.3. The supplier additions retain their designated owners and use fresh end-of-layer numbers.

| Filed section, board issue 40705 | Design location | Disposition |
|---|---|---|
| §1, presentations and Cox frames | §§4.1–4.2, 4.5, 5.1–5.2 | reworded; all seven clauses, including covering a list and admission of scalar bounds, retained |
| §2, anchored presentation | §§3.1–3.3, 5.3–5.4 and semilinear supplier unit | reworded; uniform spanning, p(N+1), scalar bounds and anchored presentation retained with filed statuses |
| §3, subdivisions and lattice descent | §§4.3–4.6 | carried; corrected: earlier F03, subdivision converse restricted to old indices; the cone comparison remains a comparison |
| §4, ample refinement and presentation | §§4.7, 5.5 | carried; corrected: earlier F05, admissibility and scalar inequality are in the old frame; T1 with named inputs retained |
| §5, centre and blow-up points | §§6.1–6.2 | reworded; equality criterion, nonzero finite span, support and saturation retained; essential finite type follows from §1.2(b) |
| §6, regularity | §§7.1–7.3 and local p-basis supplier unit | reworded; exact character, cardinal bound, generator assertion, smoothness and monomiality retained with T1 status |
| §7, resolving centre from finite cover | §7.4 | reworded; same marked-algebra and finite-cover hypothesis, resolving conclusion, and T1 composition with named inputs |

The more uniform value-group formulation of §3.2 retains the filed fixed-group consequence, and the filing itself identifies independence of the construction from that group. The opening preserves both filed arithmetic end goals and their stated chain. The previous centre repair changes added API ownership, not a filed statement.

Filed text: 7 sections compared; departures: none.

## Beyond the filed text

Layers 1–2 make the assigned shared vocabulary explicit. The finite-rank Hahn route to hyperreal domination, general semilinear recurrence formulation, line and cusp Checks, inactive-axis counterexample, and explicit full supplier units were reviewed as additional mathematics. This round verifies the added library-centre citation and its separating Check; it adds no roadmap target.

Source independence: 20 passages compared with 1 source, OAI26lib: the fifteen sampled sections and five further passages in §§1.1, 2.1, 4.3, 5.5 and 7.3. No copied nonmathematical expression or reused source table was established. OAI26lib has all 31 source-locator groups, with 34 key occurrences including conventions, statuses and bibliography. Its module organization and section headings were compared: the valuation and character branches meet in presentations; §3.3→§5.3, §4.7→§5.5 and §5.5→§6.1→§6.2→§7.3 force the principal progression. No independent arrangement defect was established.

Research link: OpenAI (2026), OAI26lib G/AffineResolution.lean, composes anchored presentations, ample presentations and resolving centres in its graded affine resolution proof. This link is visible at lines 69–73. The more distant log-resolution and arithmetic goals are the README's filed motivation, not additional theorems certified by this review.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection carrying these notions and the composed headline. The field is algebraic geometry; valuation rings, regular local rings and Frobenius connect it to the pins. The decision covers the publication, personal-mathematics and importance tests for this unrefereed collection; no uncovered headline source was identified.

## Not verifiable

- OAI26lib was read as formal source text, not compiled or kernel-checked. All sampled modules were readable, but textual inspection does not certify their build or compatibility with this project's pins.
- No `Suggested.lean` exists in this design. Elaboration, one-tactic probes, headline statability and actual retained declaration binders were not tested. No substitute Lean statement is approved here.
- The supplied board-package index has no package entries. The base package and its consumed additions were reopened at the supplied f12922e snapshot; the index cannot certify that this is its latest head. No newer conflicting text was supplied.
- The distant arithmetic consumers were not re-reviewed. Their names and conditional motivation were checked against the filed text; this report certifies no arithmetic consequence beyond this roadmap's supply.

Automatic checks set aside as false positives: the six displayed UNRESOLVED lines for ResolutionInPositiveCharacteristic §§3.1 and 3.3. Both sections and the required statements occur in the independently opened base package. Its additions are proposed supplier units, not sections claimed already on main.

## Source issues

- none

## For the human reviewers

- OAI26lib is an unrefereed formal collection. The manifest records Apache-2.0 provenance; its licence history was not independently audited. This design contains no Lean acceptance file to compare for code reuse.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3a71cdc531b1d353e9f7e9eb593a31b908828518", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartV~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
