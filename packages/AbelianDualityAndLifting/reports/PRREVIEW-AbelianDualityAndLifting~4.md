# Review of AbelianDualityAndLifting (pull request #9810 at 49522a4)
**Verdict:** accepted

**Summary.** Accepted: the missing tangent-module supplier has been replaced by existing owners, and the remaining naturality statements have explicit proof routes. The previous finding and provenance-path note are repaired; no new findings, small corrections or format notes remain. The two existing questions about attribution and the unread SGA7 reference remain for human reviewers.

## Previous findings

- R01 — repaired: README §1.1(g), lines 237–267, cites JetSchemesAndArcSpaces §§5.1–5.2 and FunctorOfPoints §5.1, states linearity, semilinearity and Cartesian invariance with routes, and removes every citation of SchemeAndStackFoundations §3.15.
- N01 — repaired: the provenance paragraph, lines 968–969, gives the full NumberTheory/Transcendence/PeriodRelations/PadicHeights paths for Gluing.lean and IntegralFrame.lean; both files exist at the cited source revision.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1(g): kernel and commutative group | Zero group; 𝔾_m; GL₂, testing the supplier's greater generality | Zero group: 0; 𝔾_m: (1+bε)(1+cε)=1+(b+c)ε; GL₂: (I+εM)(I+εN)=I+ε(M+N), symmetric in M,N | agrees with first jet kernel | repaired citation |
| 1.1(g): module action and cotangent identification | 𝔾_m over ℤ; b=2; a=0,−1 | Scalar action gives coefficients 0,−2; corresponding functionals on ω=ℤ give 0,−2 | same action under Hom identification | none |
| 1.1(g): linear differential | f=[2] on 𝔾_m/ℤ, b=3, a=5; f=[0] | Tan(f)(ab)=30=a·Tan(f)(b); Tan([0])(b)=0 | linear | explicit target and route |
| 1.1(g): composition of differentials | f=[2], f′=[3] on 𝔾_m/ℤ; b=3; identity | Tan([6])(3)=18=3·(2·3); Tan(id)(3)=3 | composition and identity agree | explicit route |
| 1.1(g): ring-map semilinearity | φ:ℤ→𝔽₃, a=b=2 | φ(ab)=1=φ(a)φ(b); 1+2ε maps to 1+2ε | semilinear over φ | explicit target and route |
| 1.1(g): composition of ring maps | ℤ→𝔽₃→𝔽₉; b=5; identity ring map | Composite and successive maps give coefficient 2; identity gives coefficient 5 | functorial | explicit route |
| 1.1(g): Cartesian invariance | G=𝔾_a over ℙ¹_k, T=𝔸¹_k, R=k[t]; vector t | Both kernels are R; projection and inverse send t to t | linear isomorphism, nonaffine base allowed | explicit target and route |
| 1.1(g): additivity in homomorphisms | [2]+[3] on 𝔾_m; b=2 over ℤ, b=1 over 𝔽₂ | ℤ: 10=4+6; 𝔽₂: 1=0+1 | holds also in characteristic 2 | none |
| 1.1(g): locality | 𝔾_m over ℤ/6; coefficients 3 and 0 | At (2): 1≠0; at (3): 0=0; both localisations together detect 3≠0 | no equality lost by all local tests | none |
| 1.1(g): functor-of-points addition | R=𝔽₂; v=w=1+ε; R[ε₁,ε₂]=R⊕R² | Product is 1+ε₁+ε₂; fold gives 1; original product (1+ε)²=1 | group law equals intrinsic addition | repaired route |
| 1.1(g): field and local-ring comparisons | μ₂/𝔽₂; 𝔾_m over k[δ]/δ² | μ₂ tangent and Lie space both 𝔽₂; 1+δε corresponds to functional dlog(t)↦δ on both sides | retains infinitesimal points | none |

The rows for untouched statements stand as in the previous review, of 323d26a.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | #8589, b7db0ce | yes | Lie space through dual numbers, linear differential, line classes |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | #8589, b7db0ce | yes | representing predicate and its consequences |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | #8015, a9f7fc6 | yes | projectivity and line packages |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | #8015, a9f7fc6 | yes | statement-file abelian varieties and duals |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.1 | main | yes | group objects, points, base change and field adapters |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | functions and rigidified Picard inputs |
| 1.1 | AbelianSchemesAndArithmeticModuli §A1.2 | main | yes | rigidity and commutativity |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | Poincaré class and dual homomorphism |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.10 | main | yes | algebraic triviality and the Mumford-map kernel |
| 1.1 | JacobianChallenge §E.2 | main | yes | projectivity of abelian varieties |
| 1.1 | JacobianChallenge §E.4 | main | yes | pullback duality and its identities |
| 1.1 | FunctorOfPoints §4.4 | main | yes | local representability of scheme points |
| 1.1 | FunctorOfPoints §5.1 | main | yes | intrinsic module and differential comparison |
| 1.1 | JetSchemesAndArcSpaces §5.1 | main | yes | jet points as groups, projection a homomorphism |
| 1.1 | JetSchemesAndArcSpaces §5.2 | main | yes | first truncation kernel is the vector group of ω_G |

- Sources: OAI26lib LieAlgebras/Tan.lean, Tan, Tan.pt_smul, tanMap, tanMap_id, tanMap_tanMap, Hom.tanPt, comp_tan, add_tan, Cart.tanPt, Tan.ext_local and lieTan opened; the two corrected provenance files also opened at revision 25d68c0.
- Pinned declarations: TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean:61, InfinitesimallyLinear.lean:391 and BaseChange.lean:112; TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean:685. The linear maps require infinitesimal linearity, supplied for locally representable functors by FunctorOfPoints §5.1.
- Cross-roadmap citations: 15 section citations of the changed §1.1 resolved above; new supplier contracts and Layer 1 Dependencies agree with them. The retained SchemeAndStackFoundations Frobenius dependency is still disclosed in the pull-request description.
- Automatic checks: all worker checks passed, including the targeted build, dependency, section and supplier-gap checks; no false positives set aside. Independent dependency and section reruns returned the output below.
- Lean: targeted build and direct elaboration both exit 0, with only the eight expected sorry warnings. All 13 declarations elaborated with #check @name; explicit hypotheses remain present. Suggested.lean is unchanged; no new padding or headline statement was introduced.
- Filed text: one paragraph compared (§1(g), board issue 45396), with its Addition 8 ownership clauses; departures: none in the changed passages. The module identification is cited from its existing owner; the ring, group and Cartesian maps retain the filed statements.
- Metadata and scope of edits: core = true; no changes outside the four authorized roadmap folders and fingerprint record; no fingerprint transition of this folder requires classification. No layer or headline was added, removed or reordered by this repair.
- Pull-request text: the description now names JetSchemesAndArcSpaces, the three naturality clauses and the FunctorOfPoints comparison; its supplier-addition list agrees with the head.

Dependency-check output:

```text
depcheck: 167 roadmaps, 1147 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, NeronModelsAndHeights, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, FunctionFieldLeadingTermsPartIV, AbelianSchemesAndArithmeticModuli, TateShafarevichFiniteness and ModularCurves. For the changed tangent material, FunctorOfPoints owns intrinsic tangent spaces, JetSchemesAndArcSpaces owns the jet kernel, and this roadmap owns their group-over-base comparison; the field specialisation is cited from DivisorClassesOnSurfacesOverFiniteFieldsPartII. The other family roadmaps consume this interface; no new competing owner found. AbelianSchemesAndArithmeticModuli §A2.12 also occurs in #9836: the second to merge renumbers its addition and its citations, as the description's order requires.

Source independence: changed passages only; six tangent passages compared with OAI26lib LieAlgebras/Tan.lean and the pinned Tau Ceti tangent APIs, with no copied expression beyond mathematical notation and standard terminology. The two corrected provenance paths resolve. Largest source share remains OAI26lib, 69 of 84 external locators; no layer added, removed or reordered, so arrangement was not compared again. SGA7VII remains unread.

Research link: §§2.4, 3.5 and 3.6 are the duality, Frobenius–Verschiebung and biextension inputs of the route to the function-field Birch–Swinnerton-Dyer formula in OpenAI (2026), OAI26lib; OAI26TCD, Proposition 13.2 and the proof of Lemma 13.7, uses polarisations and the Poincaré biextension. Rests on the README's Summary and on source files read here.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the published-mathematics, personal and fit tests: OAI26lib (unrefereed) carries the filed headlines (DualTheory, AVUpper/AVLower, FVAdjunction, VerschDegree, ExtensionCriteria, PairSpreadTheory, files read). Field: algebraic geometry. Authors: OpenAI, Grothendieck–Dieudonné; none match the pull request's author. Lowest rung: Tau Ceti's `AbelianScheme`, `LineBundleClass`.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII): recorded as uncertified, no legal text read; its unchanged citation is for AbelianSchemesAndArithmeticModuli §A2.12.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is Apache-2.0 (filed licence section). §§2.3 and 2.4 list their clauses in the field order of its classes `IsogenyTheory` and `DualTheory` (IsogenySpec.lean, DualSpec.lean), as filed; the References entry is the only attribution.
- SGA7VII could not be read legally; the definition of a biextension in AbelianSchemesAndArithmeticModuli §A2.12, which cites it, was not compared with its text.
