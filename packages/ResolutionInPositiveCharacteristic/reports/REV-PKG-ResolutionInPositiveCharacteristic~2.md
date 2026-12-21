<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41400#issuecomment-7917031494 -->
Review (codex) of 699dd32

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources: the 15 sampled targets, plus §2.3, §3.1, §5.5, §9.4(c), the RS definition and the H-projectivity addition. No copied prose identified. Largest share OAI26lib, 41 of 45 parenthetical citation groups beginning with OAI26lib, after Jan16, or Stacks Project. Its module arrangement was compared rather than a book contents page: §§5.2–5.6, §§6.1–6.3 and §§7.1–9.4 have explicit dependency chains; no freely chosen source-chapter sequence was established.

**Research link:** OpenAI's 2026 formal library carries the reduction and field-model consequences. Jannsen's Definition 4.18 and Theorem 4.19 in the 2009 preprint connect resolution hypotheses to Kato complexes and higher-dimensional Hasse principles. This connection was read in the source.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; the source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Arbitrary charts of the blow-up of (x, y) need not be polynomial rings.

   The last Check of `packages/ResolutionInPositiveCharacteristic/additions/stable-large-powers.md`, line 37, says that for `(x, y)` “the charts are polynomial rings”. Here clause (b), lines 7–9, defines a chart for every nonzero `g ∈ 𝔦`, so this overstates what the example establishes. Take `A = k[x,y]`, `𝔦 = (x,y)` and `g = x²`. Then `A[𝔦/g] = k[x,y,1/x,y/x²] = k[x,x⁻¹,y]`. Its units include the nonconstant element x, whereas the units of a polynomial k-algebra are just k×. It therefore is not a polynomial k-algebra. It is still normal, so this counterexample does not refute (b) or the assertion about integrally closed powers.

   Replace that sentence with: “For A = k[x,y] and 𝔦 = (x,y), the standard charts at x and y are the polynomial rings k[x,y/x] and k[x/y,y], and every power of 𝔦 is integrally closed.” This retains the intended Check and specifies precisely the charts for which the computation holds; the chart at x² remains an allowed normal chart.

**Summary.** The six earlier findings are repaired. One false sentence remains in a supplier addition's Check: arbitrary charts of the blow-up of the plane at the origin need not be polynomial rings. The Lean file elaborates and both dependency checks pass; there is one small correction, concerning an existing numbering collision, and no format notes.

## C01 — SchemeAndStackFoundations §0.32 has two independent additions.

The package's flat-monomorphism addition and pull request 4629's G-ring addition use the same id. At that head, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2662, is “0.32 G-rings under strict henselization”; its statement at lines 2664–2669 concerns strict henselization, not local rings of flat monomorphisms. The second to merge renumbers its addition and its citations. This preserves the previous correction; the package does not need the G-ring revision as a supplier.

## Verified sound

The previous findings were checked individually against the package, not treated as instructions. The following quotations are from the repaired package. Line references below are to `packages/ResolutionInPositiveCharacteristic/README.md` unless another file is named.

| previous finding | repaired passage | result |
|---|---|---|
| F01, curve model omitted | §9.2(c), line 691: “Y integral, smooth and geometrically connected over k with dim Y = 1 + dim X” and “p … H-projective, flat and surjective” | repaired; `exists_curve_model`, Suggested.lean lines 335–344, carries these clauses |
| F02, compactification assumed (R) instead of (R₀) | §9.4, lines 754–756: “Prove, given (R₀)_k” and “Compactification without a boundary condition” | repaired; `exists_smooth_compactification`, lines 390–396, has precisely that premise |
| F03, zero-module blow-up points | Suggested.lean line 233: “Submodule.span A M ≠ ⊥ ∧ IsLocalRing R” | repaired; both ∅ and {0} have zero span and fail the first conjunct |
| F04, exponent and quantifier order | §5.4, line 410: “for some n ≥ 0, which may depend on S” | repaired; the equation uses D_iⁿ, while the constructed centre separately has the uniform positive exponent |
| F05, relative ampleness of twists omitted | §8.1, line 643: “L ⊗ g*M^m is ample on Y for all large m” with the exact Tau Ceti citation | repaired by citation; the native theorem was opened |
| F06, downstream comparison omitted | Downstream consumers, line 792: “DivisorClassesOnSurfacesOverFiniteFields, a planned roadmap” followed by the support, blow-up, marked resolution, powers and (R₀) comparison | repaired; it is a consumer, not a supplier edge |

The same patterns were checked in the consumers of the changed definitions. §5.5 step 4 now uses the exponent belonging to S; §5.6 still chooses a positive power. `Resolves` uses the corrected blow-up-point predicate, and GAR still requires a nonzero centre. The stronger SNC compactification remains beside the restored weaker-premise compactification. The curve-model proof supplies flatness, surjectivity, connectedness and dimension separately.

Read the package's 25 numbered sections, 35 Lean declarations (23 definitions and 12 theorems), eight additions, metadata, source manifest, and filed specification. For unchanged mathematical passages covered by computed rows in the previous review, this review retains that evidence and tests the sampled targets again below. No maintainer notes were supplied. `core = true` is appropriate. The reviewed source files and manifest were not changed.

Elaboration of Suggested.lean from the pinned content checkout exited 0 with twelve warnings, all `declaration uses sorry`. No targeted build was necessary. A separate copy with `#check @name` for every one of its 35 declarations also exited 0: no required binder was lost. In particular the curve model retains both geometric-connectedness hypotheses, dimension one, Flat and Mono, and the compactification retains the weaker resolution premise. On another copy every theorem was probed with closing `rfl`, `simp`, `infer_instance`, and `assumption`; all twelve remained open. Reading the native projectivity, blow-up and compactification interfaces did not identify a single library theorem proving one of these headline signatures. No padding correction is established.

The headline inventory is: Rees-chart comparison (§2.2(a)); GAR ⇒ (R) (§7.2); (R) ⇒ (R₀) (§8.1); resolution over regular points and through flat monomorphisms (§9.1(a,b)); relative and curve models (§9.2(a,c)); field models and valuation lifts (§9.3(a,b)); SNC compactification, Jannsen's hypothesis, and boundary-free compactification (§9.4(a,b,c)). All twelve have signatures. No headline is replaced by a free predicate or sorry-bodied datum. The definitions supporting them have real bodies on native carriers.

The prescribed checks returned:

```text
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward dependency, cycle, introduced supplier gap, computational algorithm, sorry-bodied data, `set_option`, or machine path was identified in the package text.

### Computed adversarial witnesses

These are instance computations, not proofs of the universal theorems. Unchanged rows also retain the previous round's computed evidence.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 retraction descent | k[x,y]_(x,y) → k[x]_(x), y↦0; cusp inclusion | (x²) extends and retracts to (x²); cusp m extends to (t²), but dim m/m²=2 | retraction distinguishes the claims | none |
| 2.1 closure | I=(x²,y²) | (xy)²=x²y²∈I², xy∉I | closure is larger | none |
| 2.2 Rees charts | I=1 and I=0 on Spec k | Proj k[t]=Spec k; Proj k=∅; 0 principal but no lift of Spec k | nonzero lift hypothesis needed | none |
| 2.3 log resolution | smooth X, a=1, B=∅ | V(a)=∅, f=id, boundary=∅, Iⁿ=1 | identity satisfies all clauses | none |
| 3.1 spans | M=0; span{x,x²+1}⊂k[x] | first span=0≠R; second R-span=R since (x²+1)−x·x=1 | principal differs from unit | none |
| 3.2 domination/localization | k[x]_(x)⊂k(x); cusp normalization | contraction of maximal ideal 0 differs from (x); t∈k[t]_(t), t∉k[t²,t³]_(t²,t³) | inclusion alone supplies neither condition | none |
| 3.3 corrected blow-up points | M=∅, {0}; M=(x,y) | first two A-spans=0, predicate false; x-chart has R·M=xR≠0 | zero counterexample removed | none |
| 3.3 resolving | cusp, a=(t²,t³); I=a or (t²) | first chart=k[t], aR=(t²); principal-centre chart=A singular | equal supports do not imply resolution | none |
| 4.1 grading | J=∅; ideal (x+y²) | P₀=A; x+y² belongs but its degree-one component x does not | homogeneous condition nonvacuous | none |
| 4.2 GAR | a=A; plane origin | I=A gives unit ideal; x-chart of (x,y) gives (x) | both boundary cases consistent | none |
| 5.1 atlas/marking | k[x],k[x⁻¹] | join=k[x,x⁻¹]; (x) and 1 extend to 1; (x⁻¹−1) remains proper at x=1 | compatibility distinguishes markings | none |
| 5.2 colons | V=span{1,x⁻¹} over k[x] | D=xk[x], F=x⁻¹k[x], DF=k[x] | directions agree | none |
| 5.3 envelope | one chart, a=(x) | B=k[x,xt_*,t₀,t₀′]; b=xt₀′B; bS=xS after t₀′ inversion | recovered marking agrees | none |
| 5.4 corrected centre | same B, H=xB | I′=xA gives xS=x⁰·xS; constructed I=x²A gives x²S=x·xS | exponent 0 allowed; construction positive | none |
| 5.5 lift | u=xt_*,v=t₀,w=t₀′ sent to 1 | residues u=v=w=1; intersection with k(x)=k[x]_(x); sending v to 0 makes v nonunit | unit convention correct | none |
| 5.6 powers | I=(x), d=0 or 1 | A·I⁰=A, support empty; I¹=xA, support {0} | d≥1 essential | none |
| 6.1 centres | doubled line | same ring k[x]_(x), two centres | separatedness needed | none |
| 6.2 markings | 0 and {0,∞} on ℙ¹ | (xA₀,A₁) and (xA₀,x⁻¹A₁); both restrict to unit ideals on overlap | gluing and supports agree | none |
| 6.3 blow-up stalks | plane origin, x-chart | A[(x,y)/x]=k[x,y/x], ideal at (x,y/x)=(x) | stalk is a blow-up point | none |
| 7.1 principalisation | cusp | normalization k[t], pulled-back maximal ideal (t²); powers have semigroup exponents ≥2n | claimed example agrees | none |
| 7.2 combine marks | a=(x,y), b=(x,y²) or (x) | V(ab)={0} in first case, V(ab)=V(x) in second | support containment needed | none |
| 8.1 modification | smooth projective X, U=X | a=I(∅)=1, Y=X, f=id | projective modification exists | none |
| 8.1 ampleness citation | g=id on ℙ¹, L=O(−1), M=O(1) | twist=O(m−1), ample for m≥2 | eventual quantifier correct | none |
| 9.1 flat mono | open inclusion versus closed origin | first stalk map identity; second k[x]_(x)→k has kernel (x) | flatness separates examples | none |
| 9.2(a) relative model | g=id_B, X smooth over k | Y=X and Y×_B B=X | square orientation correct | none |
| 9.2(c) curve model | B=ℙ¹, K=k(t), X=ℙ¹_K; X=Spec K | Y=ℙ¹×ℙ¹, dim=2=1+1; Y=B, dim=1=1+0 | restored conclusions hold | none |
| 9.2(c) dimension hypothesis | B=Spec k | flat mono Spec K→Spec k is iso, so Y=X and dim Y=dim X, not 1+dim X | curve hypothesis necessary | none |
| 9.2(c) geometric connectedness | X=Spec 𝔽_(p²)(t), B=ℙ¹_𝔽p | constants after base extension include 𝔽_(p²)×𝔽_(p²), idempotent (1,0)≠0,1 | excluded input fails connectedness | none |
| 9.2(c) global functions | Y=ℙ¹×ℙ¹, V=𝔸¹ | Γ(p⁻¹V)=k[t]; 1/t∉O_B,0 and cannot be regular above 0 | step 8 agrees | none |
| 9.3(a) field model | K=k | X=Spec k=ℙ⁰, j=id, structural composite=id | agrees | none |
| 9.3(b) valuation lift | cusp, k[[t]] | x↦t²,y↦t³; normalization coordinate↦t; both composites equal | lift retains given point | none |
| 9.4(a,c) compactification | 𝔸¹, 𝔾_m, ℙ¹, Spec k | closures ℙ¹,ℙ¹,ℙ¹,Spec k; boundaries {∞},{0,∞},∅,∅ | stronger and weaker conclusions distinguished | none |
| 9.4(b) RS | smooth proper X; affine line | RS1 uses id; RS2 boundary one point, codimension 1 | agrees with Jannsen | none |
| SNC addition | xy; xy(x−y) in dimension 2 | two independent factors; three factors cannot be independent in m/m² of dimension 2 | positive/negative controls agree | none |
| fractional colons addition | M=A+A(x/y), A=k[x,y] | colon=yA, double colon=y⁻¹A, product=A | agrees | none |
| multi-Rees addition | M=(x,y), degree 2 | part=(x²,xy,y²)t²; over x-chart, (x²)t² | graded piece agrees | none |
| stable powers addition | dual numbers, i=(ε), d≥2 | (i^(d+1):i)=(ε)≠0=i^d | regular-element hypothesis necessary | none |
| stable powers final Check | A=k[x,y], i=(x,y), g=x² | chart=k[x,x⁻¹,y], units k×x^ℤ; polynomial ring units k× | false as stated | R01 |
| H-projectivity addition | disjoint union of ℙⁿ over disjoint points | fibre ranks n+1 unbounded; fixed projective target rank N+1 cannot contain fibres n>N | projective need not be H-projective | none |

### Source verification

All fifteen seeded targets were compared with the cached text at commit 25d68c0. No source entry is flagged unverified. These formal locators have module/declaration numbers rather than printed pages. The positive-characteristic source theorems are distinguished from the roadmap's conditional perfect-field extensions; the latter use the written routes and native factoriality, not an attribution of a stronger theorem to the source.

| sampled target | OAI26lib locator read | hypotheses and comparison |
|---|---|---|
| 2.2 | AG/Blowup.lean, IsBlowup, UniqueLiftWhen, LocalLiftCriterion, lines 38–63 | cartesian affine charts; local domain and injectivity; roadmap correctly excludes zero in lifting |
| 3.2 | CF/Domination.lean, LocalizationOf, DominatedBy, PreservesLocalizations, lines 29–48 | inclusion plus reflected units, not inclusion alone |
| 3.3 | RES/Graded/Basic.lean, SmoothOff and Resolves, lines 32–42; LA/RegularSmooth.lean, regular_iff_formallySmooth, lines 151–152 | localizations versus all overrings distinguished; perfectness and essential finite type retained |
| 4.1 | RES/Graded/Basic.lean, IsGrading and FiniteHomogeneousSpan, lines 47–57 | direct sum, multiplicativity, finite homogeneous generators |
| 5.1 | RES/Atlas/Basic.lean, IsBirational, Compatible, IsMarking, lines 30–46 | finite type, fraction field, localization preservation, nonzero ideals |
| 5.2 | RES/Atlas/CoxSystem.lean, CoxSystem, lines 33–44; PolarIdeals.lean, exists_coxSystem, lines 209–225 | each data clause matches; generality through native factoriality |
| 5.3 | RES/Atlas/CoxSystem.lean, CoxEnvelope, lines 49–64; CoxEnvelope.lean, exists_coxEnvelope, lines 405–421 | finite nonempty atlas, finite generation, fraction field, all six envelope requirements |
| 5.4 | RES/Atlas/CoxSystem.lean, CoxCenter.extension_eq, lines 75–78; HomogeneousCenter.lean, exists_coxCenter, lines 85–101 | ∀S ∃n; uniform positive exponent is a construction property |
| 5.6 | RES/Atlas/ResolvingCenter.lean, exists_resolving_center, lines 25–40; NormalCenter.lean, exists_normal_center, lines 81–97 | source uses affine_resolution; roadmap makes this GAR premise explicit; positive powers retained |
| 6.2 | RES/Atlas/IdealSheaves.lean, exists_marking and exists_idealSheaf, lines 53–93 | existence both ways; uniqueness follows from native ideal-sheaf gluing and stalk extensionality |
| 6.3 | RES/Atlas/BlowupStalk.lean, Realization.exists_stalkEquiv_of_blowup, lines 116–122 | nonzero marking and germ compatibility; converse supplied by the roadmap's lifting route |
| 7.2 | RES/Supported.lean, combine_marks and supported_log_resolution, lines 39–70 | finite marks, support containment, positive characteristic in source; conditional reduction in roadmap |
| 9.1 | FFR/Projective.lean, projective and preserving, lines 37–67 | integral projective target, flat mono, regular source stalks, Available premise |
| 9.2 | FFR/Relative.lean, relative_model and smooth_model, lines 64–82; FFR/Curve.lean, curve_model, lines 22–43 | quasi-compactness for general base change; curve dimension, connectedness, flatness, surjectivity and dimension formula restored |
| 9.3 | FFR/Field.lean, projective_field_model and field_model, lines 32–61; FFR/Compactify.lean, lift_valuation, lines 37–77 | essential finite type, valuation domain, unchanged structural composite |

Also reopened FFR/Compactify.lean, smooth_compactify, lines 19–35, for the restored §9.4(c); the source assumes Available and has no boundary clause. Jan16 Definition 4.18, printed pp. 39–40, has both RS clauses; Theorem 4.19 uses this hypothesis for a Kato-complex conclusion. Stacks Definitions 01VW(2), 01W8(2) and Lemmas 01W9, 01WC, 01WE and 01WF support the supplier's projectivity definitions, properness, composition and base change. The latter four occur on printed pp. 102–103. No missing reference request was needed.

### Supplier and ownership audit

The changed sections' citations and all supplier additions are resolved below. “Addition” means the unit supplied in this package, read together with its proof route, not a promise of future material.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | SchemeAndStackFoundations Layer 4 / §4.26 | addition | yes | monomial predicate |
| 3.3 | LocalUniformization Layer 2 / §2.6 | addition | yes | nonzero blow-up points |
| 5.5 | LocalUniformization Layer 2 / §2.6 | addition | yes | minimality, charts, essential finite type |
| 8.1 | StableReduction Layer 2 / §2.9 | addition | yes | projectivity comparison and graph argument |
| 9.2 | SchemeAndStackFoundations §0.8 | main, line 699 | yes | reduced source with dominating components over Dedekind base |
| 9.2 | SchemeAndStackFoundations §4.9 | main, lines 7744–7749 | yes | proper Noetherian morphism, f_*O=O, geometrically connected fibres |
| 9.2 | SchemeAndStackFoundations Layer 0 / §0.32 | addition | yes | local-ring isomorphisms of flat monos |
| 9.2 | StableReduction Layer 2 / §2.9 | addition | yes | composition, properness, affine-base comparison |
| 9.4 | SchemeAndStackFoundations Layer 4 / §4.26 | addition | yes | SNC support comparison |
| 9.4 | StableReduction Layer 2 / §2.9 | addition | yes | projective compactification |
| 1.1 | SchemeAndStackFoundations Layer 4 / §4.26 | addition | yes | monomial predicate and (a), pairwise non-associate parameter primes in the regular local ring used by the retraction argument |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, lines 68–72 | yes | ideal integral closure and membership by an integral equation; applies to affine section rings and stalks |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, lines 171–183 | yes | localization of integral closure and detection at every prime or maximal ideal |
| 2.3 | SchemeAndStackFoundations Layer 4 / §4.26 | addition | yes | SNC with marked monomial ideals; (d) compares it with transverse native SNC data on regular Noetherian schemes |
| 2.3 | IntegralClosureOfIdealsAndReductions §1.1 | main, lines 68–72 | yes | integral closedness in the resolution predicate, through §2.1 and the exact supplier contract |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII Layer 10 / §10.4 | addition | yes | (a) localizes finite fractional colons; (b) makes the double-colon product the unit module over the factorial local rings in route step 5 |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 / §6.8 | addition | yes | (a) supplies homogeneous parts; (b) supplies polynomial charts after each nonzero fractional module becomes principal |
| 5.6 | LocalUniformization Layer 2 / §2.6 | addition | yes | (b) identifies chart localizations, (c) preserves blow-up points under positive powers, and (d) gives essential finite type |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 / §6.9 | addition | yes | (b) gives integrally closed large powers for nonzero ideals of Noetherian domains with normal charts; its final Check is R01 |
| 5.6 | IntegralClosureOfIdealsAndReductions §1.1 | main, lines 68–72 | yes | integral closedness of the powers, as specified by the exact supplier contract and §6.9(b) |
| 6.1 | LocalUniformization Layer 0 / §0.5 | addition | yes | (a) gives centres on affine charts, (b) uniqueness for separated X, and (c) identifies stalks with localizations |
| 6.2 | LocalUniformization Layer 0 / §0.5 | addition | yes | (c) identifies the local rings on chart intersections for the compatibility and gluing argument |
| 6.3 | LocalUniformization Layer 0 / §0.5 | addition | yes | (b) gives uniqueness of the centre on the separated blow-up |
| 6.3 | LocalUniformization Layer 2 / §2.6 | addition | yes | nonzero-module blow-up-point predicate and chart characterization match the stalk correspondence |
| 7.1 | SchemeAndStackFoundations Layer 4 / §4.26 | addition | yes | monomial stalk predicate used in the principalisation conclusion |
| 7.1 | LocalUniformization Layer 0 / §0.5 | addition | yes | (c) realizes each local localization of an affine chart as a stalk of X |
| 7.1 | LocalUniformization Layer 2 / §2.6 | addition | yes | (d) gives essential finite type of the blow-up points, needed for regularity from formal smoothness |
| 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, lines 171–183 | yes | localization preserves integral closedness of the chart ideals and their powers |
| 7.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, lines 68–72 | yes | integral closedness in the stalk-power conclusion, as specified by the exact supplier contract |
| 7.2 | SchemeAndStackFoundations Layer 4 / §4.26 | addition | yes | (c) turns monomial stalks of the combined marking and stalkwise divisibility of the finite marks into marked SNC |
| 9.1 | SchemeAndStackFoundations Layer 0 / §0.32 | addition | yes | identifies source and target local rings along the flat monomorphism, so its image lies in the regular locus |
| 9.1 | StableReduction Layer 2 / §2.9 | addition | yes | H-projective predicate and affine-base comparison used with the modification of §8.1 |
| 9.3 | StableReduction Layer 2 / §2.9 | addition | yes | (a) properness for the valuation lift, (b) composition and base change, and (c) projectivity over the field |
| SNC addition | SchemeAndStackFoundations §4.17 | main, line 8487 | yes | SNC data; new monomial comparison is proved in addition |
| centres addition | LocalUniformization §0.1 | main, line 134 | yes | domination vocabulary; general local subrings use native LocalSubring |
| blow-up-points addition | LocalUniformization §2.1 | main, line 387 | yes | valuation-local charts; generalization proved in addition |
| multi-Rees addition | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main, line 320 | yes | ideal multi-Rees context; fractional version proved in addition |
| 6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main, lines 68–72 | yes | stable-powers addition: integral closure of an ideal in a commutative ring; applied to 𝔦^d in its Noetherian domain A |
| H-projective addition | StableReduction §2.5 | main, line 477 | yes | relative Proj and projective morphisms |

The other two additions use only native library inputs. The unchanged needs continue to use IntegralClosureOfIdealsAndReductionsPartII §5.2 (localization and local detection of integral closure), and additions §6.8, §6.9, §10.4; LocalUniformization §0.5 and §2.6; SchemeAndStackFoundations §4.26 and §0.32; StableReduction §2.9. Their subjects and the statements used remain the ones in the previous supplier table. No addition is a second plan for the supplier's old section.

Pinned declarations opened for the new route include `TauCeti/AlgebraicGeometry/Geometrically/GlobalSections.lean`, line 169, `Scheme.appTop_bijective_of_geometricallyReduced_of_geometricallyConnected` (with the surrounding universally-closed hypothesis); `TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`, line 293, `LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow`. The latter concludes eventual ampleness from relative ampleness and ampleness, exactly the restored filed statement. The dimension declarations were opened in `TauCeti/AlgebraicGeometry/Scheme/LocalDimension.lean`, lines 128 and 448. Native projective closure alone does not provide a smooth compactification, and native blow-ups alone do not provide GAR's resolving centre; object searches found no replacement for the twelve headline signatures.

Overlap check: read NormalizedLinksAndModelFunctions (4796), MinimalModelProgramDictionary (6482), AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations (main and the §0.32 passage in 4629), LocalUniformization, NashBlowups, WeightedBlowUps; ordinary blow-ups are supplied by Tau Ceti/StableReduction, SNC by SchemeAndStackFoundations/Tau Ceti, valuation-local blow-ups by LocalUniformization, Nash modifications by NashBlowups, weighted stack blow-ups by WeightedBlowUps, alterations by AdicCoefficientsAndComparisonsPartII. NormalizedLinksAndModelFunctions owns seminorm spaces; MinimalModelProgramDictionary's class-group-graded Cox sheaves are different from these atlas envelopes. No second copy of this roadmap on main was identified. The shared new id is C01.

Downstream use: GAR ⇒ (R), 7 clauses: finite-type integral separated X → §2.3/native schemes; regular complement → §3.3 and §7.1; finite marks → §7.2 step 1; prescribed support → §7.1; one blow-up → §2.2; smooth marked SNC → §7.2 and supplier §4.26; all positive powers closed → §2.1 and §5.6. Each occurs in the Lean predicates.

Downstream use: curve model under (R₀), 8 clauses: smooth projective connected base of dimension one → §9.2(c)/native signatures; flat generic-point mono → §9.2 step 5 and supplier §0.32; smooth projective connected generic fibre → §9.2(c); cartesian model → §9.2(a); flatness → SchemeAndStackFoundations §0.8; surjectivity → §9.2 step 7; geometric connectedness → §9.2 steps 8–9, native global-functions theorem and SchemeAndStackFoundations §4.9; dimension → §9.2 step 10 and native transcendence-degree formula. All occur in `exists_curve_model`.

Downstream use: smooth compactification under (R₀), 5 clauses: integral smooth H-quasi-projective input → §9.4(c); projective closure → §9.4 step 1/native image; smooth integral resolution preserving X → §9.1(b); dense open immersion → §9.4 step 8; projectivity over k → StableReduction §2.9(b,c). All occur in `exists_smooth_compactification`. The SNC boundary is separately supplied under (R) by §9.4(a).

Filed text: 13 sections compared; departures: none.

| filed section, board issue 40622 | package location | comparison |
|---|---|---|
| 1 | §§2.1–2.3, SNC addition, §7.2 | reworded; closed-term provenance retained at line 841 |
| 2 | Conventions, H-projective addition | moved; native projectivity comparison |
| 3 | §8.1, native twist theorem | cited; ampleness assumptions imply filed compactness hypotheses |
| 4 | §§9.1–9.4 | all eight consequences now carried, including (e) and (g) |
| 5 | Layer 3, §4.1, blow-up-points addition | reworded; nonzero condition restored |
| 6 | §4.2, source comparison | named input retained, formal-source status retained |
| 7 | §§5.1–5.5, Layer 1 | moved; centre quantifier and exponent restored |
| 8 | §5.6, stable-powers addition | moved; uniform large powers supply the generator criterion |
| 9 | Layer 6, §2.2, supplier additions | moved; native gluing cited |
| 10 | §7.1 | reworded |
| 11 | §7.2, §2.1, SNC addition | moved |
| 12 | Scope and ownership | conditional all-characteristic route and positive-characteristic source distinguished |
| 13 | Downstream consumers | moved; planned consumer comparison restored |

### Beyond the filed text

The package adds the explicit native blow-up comparison signature, conditional all-perfect-field presentation, SNC compactification and both Jannsen clauses, comparison with native transverse SNC data, and negative controls. The repair adds the curve-model proof through global functions and connectedness and the restored compactification's proof through a flat monomorphism. These do not replace the filed weaker-premise conclusions.

Source independence: 21 passages compared with 3 sources: the 15 sampled targets, plus §2.3, §3.1, §5.5, §9.4(c), the RS definition and the H-projectivity addition. No copied prose identified. Largest share OAI26lib, 41 of 45 parenthetical citation groups beginning with OAI26lib, after Jan16, or Stacks Project. Its module arrangement was compared rather than a book contents page: §§5.2–5.6, §§6.1–6.3 and §§7.1–9.4 have explicit dependency chains; no freely chosen source-chapter sequence was established.

Research link: OpenAI's 2026 formal library carries the reduction and field-model consequences. Jannsen's Definition 4.18 and Theorem 4.19 in the 2009 preprint connect resolution hypotheses to Kato complexes and higher-dimensional Hasse principles. This connection was read in the source.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; the source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces.

## Not verifiable

- OAI26lib was read as text, not built or audited transitively for axioms. The sampled declarations and displayed terms are not a certification of their complete import closures.
- The full consumer text of DivisorClassesOnSurfacesOverFiniteFields was not supplied. Its restored comparison was checked against the filed text and this package, not against an independently available consumer README.
- No separate table of contents for OAI26lib was available; arrangement was assessed against its modules and the roadmap's dependencies.
- Object and name searches cannot exclude differently formulated duplicates everywhere in the libraries. The negative search result is limited to the inspected interfaces and the supplied nearby roadmaps.

Automatic checks set aside as false positives: the absent addition ids are supplied by this package. The claim that the flat-monomorphism citation depends on revision 4629 is incorrect: that revision supplies G-rings instead, producing only the numbering collision C01.

## Source issues

- none

## For the human reviewers

- The package adapts mathematical predicates from openai/math under its recorded Apache-2.0 provenance. Check attribution and licence requirements for formal-source reuse before publication.
- OAI26lib is the dominant source; no separate contents document was available. Its module organization and the package's dependency order were compared instead.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "699dd32c932121743905f0217414451ec25abb1c", "job": "REV-PKG-ResolutionInPositiveCharacteristic~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
