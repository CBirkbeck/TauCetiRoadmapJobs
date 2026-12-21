<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41400#issuecomment-7918058911 -->
Review (codex) of 6db56a8

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources; no copied prose identified. Largest share OAI26lib, 41 of 45 parenthetical citation groups beginning with OAI26lib, after Jan16 or Stacks Project. Its module organization, rather than a separate contents page, was compared: the dependency chains in §§5.2–5.6, §§6.1–6.3 and §§7.1–9.4 force their order. No unforced source-chapter sequence was established.

**Research link:** OAI26lib's 2026 formal development supplies the reduction and function-field consequences. Jan16 Definition 4.18 and Theorem 4.19 connect resolution hypotheses to Kato complexes and higher-dimensional Hasse principles; that connection was read in the source. The filed motivation also connects these interfaces to the planned divisor-class and function-field arithmetic consumer.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The projectivity comparison omits the filed relative very ampleness conclusion.

   The package loses part of the promised comparison between strong projectivity and the existing line-bundle theory. In the filed text, board issue 40622, §2(i), an embedding of X into S × ℙⁿ_ℤ supplies both properness and an f-very ample invertible sheaf, namely the pullback of O(1). In `packages/ResolutionInPositiveCharacteristic/additions/h-projective-morphisms.md`, lines 6–12, clauses (a)–(e) retain properness, composition, base change, affine-base comparison and the graph description, but omit the line-bundle clause. The README's projectivity convention (line 22) and supplier entry for StableReduction §2.9 likewise omit it. The twist paragraph in §8.1, line 643, concerns eventual ampleness; it does not carry this relative very ampleness statement. No earlier correction of this filed clause was recorded.

   Carry the missing clause in the H-projectivity comparison by citing its existing owner, AlgebraicModuliForArithmeticGeometry §1.4: for the specified closed immersion i over S, i*O(1) is f-very ample. That supplier's `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md`, lines 518 and 524–526, defines relative very ampleness by such an immersion and pullback isomorphism. Retain the filed supplier citation and add it to the relevant needs and supplier contract. No new construction or headline signature is needed. On ℙ¹_k with its identity embedding, this restores O(1) and the identity classifying map; properness alone says nothing about that particular invertible sheaf. This is a fidelity finding, not a claim that the remaining projectivity statements are false.

**Summary.** The previous chart finding is repaired, including the newly added intersection formula. One filed clause remains absent: relative very ampleness of the line bundle supplied by the projective embedding. Elaboration and both dependency checks pass; there are two small corrections and no format notes.

## C01 — SchemeAndStackFoundations §0.32 has two independent additions.

The package's flat-monomorphism addition and pull request 4629 use the same id. At that head, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2662, starts “0.32 G-rings under strict henselization”; lines 2664–2669 concern G-rings, not flat monomorphisms. The second to merge renumbers its addition and its citations. This package does not depend on that revision's G-ring statement.

## C02 — The opening omits the filed end goals and their consumer.

The Summary in `packages/ResolutionInPositiveCharacteristic/README.md`, line 3, starts with log resolution. The filed “Why it matters for the library” in board issue 40622 identifies the downstream goals: Frobenius-fixed divisor classes in ℓ-adic H²(1) for smooth projective schemes of dimension at most two over finite fields, and the rank, leading-coefficient and finiteness statements for abelian varieties over global function fields. Add a short opening sentence naming these conditional goals through the planned DivisorClassesOnSurfacesOverFiniteFields roadmap, retaining its planned status from the Downstream consumers paragraph at line 792. This corrects the missing motivation without asserting those goals here.

## Verified sound

### Previous finding and changed text

| previous finding | repaired passage | result |
|---|---|---|
| F01, arbitrary charts called polynomial | `additions/stable-large-powers.md`, lines 37–42: “the charts at x and y are the polynomial rings”; “It is integrally closed but need not be a polynomial ring”; the chart at x² is k[x,x⁻¹,y] | repaired |

The new intersection assertion was checked as well: D₊(gt) is covered by its intersections with D₊(xt) and D₊(yt), whose rings are k[x,y/x][x/g] and k[x/y,y][y/g]. Their intersection in k(x,y) is its ring of sections. Both are normal localizations, so their intersection is normal. The concrete computations below include x², xy and x+y. The other polynomial-chart statements in §5.3 and the multi-Rees addition require nonzero principal generators; the cusp Check in §3.3 correctly retains a Laurent chart. The repaired pattern does not recur there.

The unchanged computed rows of round 2 are retained below under the incremental-review rule. The sampled targets were also compared anew with the cached source declarations. The package's 25 numbered sections, eight supplier additions, 35 Lean declarations, metadata and source manifest were read. No maintainer notes were supplied. `core = true` fits algebraic geometry. No computational algorithm, sorry-bodied data, `set_option`, introduced supplier gap or machine path was found in the reviewed package text. The mathematical files and source manifest were left unchanged.

### Lean verification and headline inventory

`lake env lean` on the package's Suggested.lean, from the pinned content checkout, exited 0 with twelve warnings, all `declaration uses sorry`. No targeted build was needed. A separate copy with `#check @name` for all 35 declarations also elaborated; the elaborated types retain the needed field, perfectness, finite-type, regularity, flatness, monomorphism and geometric-connectedness hypotheses. No declaration changed.

Every one of the twelve admitted theorems was probed with closing `rfl`, `simp`, `infer_instance` and `assumption`; all twelve remained open. The native blow-up chart and universal-property theorems supply ingredients of the Rees comparison, rather than its complete equivalence. No padding deletion is established by these probes.

The twelve headline signatures are: Rees-chart comparison (§2.2(a)); GAR ⇒ (R) (§7.2); (R) ⇒ (R₀) (§8.1); regular-locus resolution and preservation of flat monomorphisms (§9.1(a,b)); relative and curve models (§9.2(a,c)); field models and valuation lifts (§9.3(a,b)); SNC compactification, Jannsen's hypothesis and compactification under (R₀) (§9.4(a,b,c)). Each is present. Supporting definitions have real bodies on native carriers; no headline is represented by an arbitrary Prop field. The relative very ampleness omission in R01 is a missing filed clause, not a missing headline.

The prescribed dependency checks returned:

```text
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Computed adversarial witnesses

Rows unchanged from round 2 retain that round's computed evidence, rather than claiming new proofs of universal assertions. The repaired chart rows and the filed line-bundle clause were computed in this round. The sampled instances were reconsidered against the current statements.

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
| H-projectivity addition | disjoint union of ℙⁿ over disjoint points | fibre ranks n+1 unbounded; fixed projective target rank N+1 cannot contain fibres n>N | projective need not be H-projective | none |

| repaired stable-powers Check, g=x² | A=k[x,y], I=(x,y) | A[I/x²]=k[x,x⁻¹,y]; standard localized rings k[x,x⁻¹,y] and k[x,x⁻¹,y,y⁻¹]; intersection k[x,x⁻¹,y] | normal, not polynomial | previous F01 repaired |
| repaired stable-powers Check, g=xy | same | both localized standard charts and A[I/xy] equal k[x,x⁻¹,y,y⁻¹] | equality holds | none |
| repaired stable-powers Check, g=x+y | s=x+y, a=x/s | chart=k[s,a]; standard localizations invert a and 1−a; intersection=k[s,a] since (a,1−a)=1 | equality holds | none |
| filed relative very ampleness | X=ℙ¹_k, identity embedding; L=O(1) | sections span {x₀,x₁}, induced map [x₀:x₁]↦[x₀:x₁]; O has only constant sections and does not embed ℙ¹ | projectivity does not specify the promised line bundle | R01 |


### Seeded source sample

All fifteen requested targets were read against OAI26lib at commit 25d68c0 in the source cache. The locators are module/declaration locators, with no printed pagination. The source's prime-characteristic assumptions are recorded separately from this package's conditional extension over perfect fields. No manifest entry is marked unverified.

| target | source locator opened | comparison |
|---|---|---|
| 1.1 | LA/MonomialIdeal.lean, IsMonomial.of_retract, lines 105–107 | split maps and regular target; package supplies a separate exponent-count route |
| 2.1 | RES/Statement.lean, IntegrallyClosed, lines 88–91; RES/Supported.lean, integrallyClosed_of_stalk, lines 23–37; IC, localization, lines 113–115 | affine ideals and stalks; the all-ring generalization is supplied by IntegralClosureOfIdealsAndReductionsPartII §5.2 |
| 2.2 | AG/Blowup.lean, IsBlowup and LocalLiftCriterion, lines 38–63 | cartesian charts and injective maps to local domains; package explicitly excludes the zero ideal for lifting |
| 3.1 | CF/Span.lean, extendSpan, Stable, Principal, UnitSpan, ideal, lines 39–57 and 232–236 | zero permitted for principal spans; unit span is the coefficient ring |
| 3.2 | CF/Domination.lean, DominatedBy, LocalizationOf, PreservesLocalizations, lines 35–48 | reflected units and denominators retained |
| 4.1 | RES/Graded/Basic.lean, IsGrading and FiniteHomogeneousSpan, lines 47–57 | directness, full sum, multiplication and finite homogeneous generators retained |
| 4.2 | RES/Graded/AffineResolution.lean, affine_resolution, lines 28–34 | perfect, prime characteristic, finite grading type, finite-type domain with the stated fraction field; GAR remains a named premise here |
| 5.1 | RES/Atlas/Basic.lean, IsBirational, Compatible and IsMarking, lines 30–46 | fraction field, localization preservation and nonzero ideals retained |
| 5.2 | RES/Atlas/CoxSystem.lean, CoxSystem, lines 33–44; PolarIdeals.lean, exists_coxSystem, lines 209–225 | all data clauses retained; all-characteristic factoriality comes from Tau Ceti |
| 5.3 | RES/Atlas/CoxSystem.lean, CoxEnvelope, lines 49–64; CoxEnvelope.lean, exists_coxEnvelope, lines 405–421 | finite nonempty atlas, chart recovery, fraction field, homogeneous boundary and smooth complement retained |
| 5.4 | RES/Atlas/CoxSystem.lean, CoxCenter, lines 68–78; HomogeneousCenter.lean, exists_coxCenter, lines 85–101 | exponent may depend on S and may be zero; construction gives uniform positive exponent |
| 5.5 | RES/Atlas/CenterDescent.lean, CenterComparison, principal_iff and CoxCenter.resolves, lines 53–96 and 155–170 | comparison requires unit variable multiples; the lift evaluates variables at 1; descent uses the local retraction |
| 6.1 | RES/Atlas/FunctionField.lean, Realization, lines 40–52, exists_of_separated, lines 295–298 | finite nonempty affine cover and germ compatibility; separated finite-type integral input |
| 6.2 | RES/Atlas/IdealSheaves.lean, exists_marking and exists_idealSheaf, lines 53–101 | existence in both directions; uniqueness comes from cited native gluing and stalk extensionality |
| 9.1 | FFR/Projective.lean, projective and preserving, lines 37–67 | Available, perfectness, projective integral target, flat mono and regular stalks retained as the package's conditional statement |

Further source comparisons included RES/Statement.lean's log-resolution definition, RES/Atlas/ResolvingCenter.lean and NormalCenter.lean, FFR/Curve.lean's curve_model, FFR/Compactify.lean's smooth_compactify, Jan16 Definition 4.18 (printed pp. 39–40), and the H-projectivity addition against Stacks Tags 01VW, 01W8, 01W9, 01WC, 01WE and 01WF. The latter four were read on printed pp. 102–103. All cited works have manifest entries; no source request was needed.

### Suppliers and ownership

The following citation ledger retains the section-to-contract mapping of round 2. The main supplier passages were reopened: IntegralClosureOfIdealsAndReductions §1.1 (lines 68–76); IntegralClosureOfIdealsAndReductionsPartII §5.2 (lines 171–183) and §6.3 (lines 320–347); SchemeAndStackFoundations §0.8 (lines 699–705), §4.9 (lines 7722–7749), §4.17 (lines 8487–8503); LocalUniformization §0.1 (lines 134–155), §2.1 (lines 387–411); StableReduction §2.5 (lines 477–505). All eight addition units were read as part of this package, not treated as absent supplier sections.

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
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 / §6.9 | addition | yes | (b) gives integrally closed large powers for nonzero ideals of Noetherian domains with normal charts; its final Check is repaired |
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


The flat-monomorphism and fractional-colon additions additionally cite native library inputs. The amended stable-powers section still cites IntegralClosureOfIdealsAndReductions §1.1 for integral equations and closed ideals; the new chart computation introduces no new cross-roadmap prerequisite. The line-bundle supplier newly needed to restore R01 is already on main: AlgebraicModuliForArithmeticGeometry §1.4, lines 516–541.

Native interfaces reopened include `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart` (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`, line 187), `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` (`TauCeti/AlgebraicGeometry/Blowup/UniversalProperty.lean`, line 389), `IsLocalization.map_colon` (`TauCeti/RingTheory/Localization/Colon.lean`, line 24), and `LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow` (`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`, line 293). The last has relative ampleness and ampleness as hypotheses and concludes eventual ampleness, not the omitted very ampleness clause. The native colon theorem treats ideals; the addition also treats fractional modules.

Object searches across main and open roadmap heads for total-coordinate envelopes, the new stable-power statement and the new flat-monomorphism statement identified no competing owner. The supplied package index was read. The nearby scopes distinguish Nash modifications, weighted stack blow-ups, centered seminorm spaces and class-group Cox sheaves from the atlas-envelope construction here. The numbering collision is C01; no dropped cited id or conflicting revision of this roadmap was identified.

Overlap check: read NormalizedLinksAndModelFunctions (4796), MinimalModelProgramDictionary (6482), AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations (main and 4629), LocalUniformization, NashBlowups and WeightedBlowUps; ordinary blow-ups belong to Tau Ceti/StableReduction, SNC to SchemeAndStackFoundations/Tau Ceti, valuation-local blow-ups to LocalUniformization, alterations to AdicCoefficientsAndComparisonsPartII, Nash modifications to NashBlowups, weighted stack blow-ups to WeightedBlowUps, seminorm spaces to NormalizedLinksAndModelFunctions, and class-group Cox sheaves to MinimalModelProgramDictionary. The latter are different from the fractional-module atlas envelopes owned here.

Downstream use: GAR ⇒ (R), 7 clauses: finite-type integral separated X → §2.3/native schemes; regular complement → §3.3/§7.1; finite marks → §7.2 step 1; prescribed support → §7.1; one blow-up → §2.2; smooth marked SNC → §7.2 and supplier §4.26; closed positive powers → §2.1/§5.6. These clauses occur in the Lean predicates.

Downstream use: curve model under (R₀), 8 clauses: smooth projective connected curve → §9.2(c); generic-point flat mono → supplier §0.32 and §9.2 step 5; smooth projective connected generic fibre → §9.2(c); cartesian model → §9.2(a); flatness → SchemeAndStackFoundations §0.8; surjectivity → §9.2 step 7; geometric connectedness → §9.2 steps 8–9 and SchemeAndStackFoundations §4.9; dimension → §9.2 step 10. All occur in `exists_curve_model`.

Downstream use: compactification under (R₀), 5 clauses: integral smooth H-quasi-projective input → §9.4(c); projective closure → §9.4 step 1; smooth integral resolution preserving X → §9.1(b); dense open immersion → §9.4 step 8; projectivity → StableReduction §2.9(b,c). All occur in `exists_smooth_compactification`; the stronger boundary result uses (R) separately.

### Filed comparison

Filed text: 13 sections compared; departures: R01.

| filed section, board issue 40622 | package location | comparison |
|---|---|---|
| 1 | §§2.1–2.3, SNC addition, §7.2 | reworded; closed-term provenance retained at line 841 |
| 2 | Conventions, H-projective addition | moved except (i), relative very ampleness of the pulled-back O(1): NOT CARRIED, R01 |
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

The package adds the explicit native blow-up comparison signature, conditional presentation over all perfect fields, SNC compactification and both Jannsen clauses, comparison with native transverse SNC data, and negative controls. This repair adds the intersection computation for arbitrary charts of the blow-up of the plane at its origin.

Source independence: 21 passages compared with 3 sources; no copied prose identified. Largest share OAI26lib, 41 of 45 parenthetical citation groups beginning with OAI26lib, after Jan16 or Stacks Project. Its module organization, rather than a separate contents page, was compared: the dependency chains in §§5.2–5.6, §§6.1–6.3 and §§7.1–9.4 force their order. No unforced source-chapter sequence was established.

Research link: OAI26lib's 2026 formal development supplies the reduction and function-field consequences. Jan16 Definition 4.18 and Theorem 4.19 connect resolution hypotheses to Kato complexes and higher-dimensional Hasse principles; that connection was read in the source. The filed motivation also connects these interfaces to the planned divisor-class and function-field arithmetic consumer.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces.

## Not verifiable

- OAI26lib was read as text; its full import closures were not built or audited for axioms. Source-statement agreement does not certify those external proofs.
- The full planned DivisorClassesOnSurfacesOverFiniteFields consumer text was not supplied; its requested interface was compared with the filed specification and the package.
- OAI26lib has no separate table of contents in the supplied text. Its module arrangement was compared instead.
- Negative object searches are limited to the inspected library interfaces and available roadmap heads; they cannot exclude every differently formulated duplicate. The external semantic near-match service had failures, so its missing results were not treated as evidence of absence.

Automatic checks set aside as false positives: the four unresolved supplier ids are furnished by this package's additions. SchemeAndStackFoundations §0.32 does not require the G-ring revision 4629; that head introduces a numbering collision, recorded in C01.

## Source issues

- none

## For the human reviewers

- The package adapts mathematical predicates from openai/math under its recorded Apache-2.0 provenance. Check attribution and licence requirements for formal-source reuse before publication.
- OAI26lib is the dominant source; no separate contents document was available. Its module organization and the package's dependency order were compared instead.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6db56a827438a0052066c0dfebf299577d01abf9", "job": "REV-PKG-ResolutionInPositiveCharacteristic~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
