<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41400#issuecomment-7919630472 -->
Review (codex) of f12922e

Verdict: accepted

**Source independence:** 21 passages compared with 3 sources; no copied prose identified. Largest share OAI26lib, 41 of 46 parenthetical citation groups beginning with OAI26lib, after Jan16 or Stacks Project. Its module organization was compared instead of a separate contents page: §§5.2–5.6, §§6.1–6.3 and §§7.1–9.4 have explicit prerequisite chains; §8.2 is the cross-supplier comparison required by the target, not a source-chapter imitation.

**Research link:** OAI26lib (OpenAI, 2026) carries the reduction and function-field consequences. Jannsen Definition 4.18 and Theorem 4.19 connect these resolution hypotheses to Kato complexes and higher-dimensional Hasse principles. The filed motivation connects them to divisor classes and function-field arithmetic.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The missing relative very-ampleness clause is restored in §8.2, with the filed supplier and the specified pullback of O(1). The repaired statement and its examples are sound, and no new blocking finding was established. Elaboration and both dependency checks pass; one small correction remains for a supplier-section numbering collision, with no format notes.

## C01 — Two additions use SchemeAndStackFoundations §0.32.

The second to merge renumbers its addition and its citations. This package's `additions/flat-monomorphisms-local-rings.md`, line 1, assigns §0.32 to flat monomorphisms; pull request 4629 assigns it to G-rings under strict henselization in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2662–2669. I reopened that head: it states preservation of the G-ring property, not the flat-monomorphism statement. This is a numbering collision, not a dependency on that revision.

## Verified sound

### Previous remarks and the repair

| previous remark | repaired passage | result |
|---|---|---|
| F01 (also called R01 in the preceding report), omitted relative very ampleness | README §8.2, line 652: “Then the invertible sheaf i*O(1) on X is very ample relative to f”; the same paragraph identifies the sheaf in form (e) as g*O(1) | repaired |
| C02, missing end goals | README line 3: “line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1)” and “Ш is finite, with the rank and leading-coefficient formula” | repaired; explicitly attributed to the planned consumer and its named inputs |
| C01, competing §0.32 additions | addition remains §0.32, the next position on main | acknowledged and retained as C01 above; no blocking issue |

The placement in this roadmap is appropriate: AlgebraicModuliForArithmeticGeometry §§1.1 and 1.4 consume StableReduction Layer 2, so putting the reverse prerequisite in that layer would introduce a cycle. Section 8.2 cites the two earlier owners and proves their comparison. The Conventions, layer guide, Examples, Dependencies, ownership paragraph, supplier list and Stacks reference all agree with this placement. The source manifest records the additional locator under the existing Stacks key. The comparison neither identifies every projective morphism with an H-projective one nor assigns a unique line bundle to f without an embedding.

This is an incremental review. The previous report's computed adversarial rows for unchanged text are retained below under the brief's rule, with the sampled statements reconsidered and the changed text checked anew. No blanket “sound” assertion from that report is being substituted for a computed row. The package has 26 numbered sections, eight addition units and 35 Lean declarations. Metadata retains `core = true`. No computational procedure, sorry-bodied data, `set_option`, introduced gap or machine path was found in the mathematical package files. No maintainer notes were supplied.

### New adversarial computations

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.2, pullback sheaf | identity of ℙ¹ over k | i*O(1)=O(1); sections x₀,x₁ give [x₀:x₁]↦[x₀:x₁] | very ample, with the required immersion | previous F01 repaired |
| 8.2, excluding the trivial line | ℙ¹ over k, L=O | Γ(O)=k; a quotient V⊗O→O gives a constant map, not an immersion of ℙ¹ | properness alone does not specify the line | none |
| 8.2, embedding dependence and characteristic 2 | quadratic Veronese over 𝔽₂ | (s²)(t²)=(st)²; on s≠0 the ratio st/s²=t/s recovers the affine coordinate; i*O(1)=O(2) | closed immersion remains valid in characteristic 2 | none |
| 8.2, sign | identity embedding of ℙ¹ | dim Γ(O(1))=2; dim Γ(O(−1))=0 | quotient convention fixes the sign | none |
| 8.2, n=0 | arbitrary closed immersion X→S, including a square-zero closed subscheme | ℙ⁰_S=S, O(1)=O_S, i*O(1)=O_X | relative very ampleness needs no reducedness | none |
| 8.2(e), empty index | I=∅ | Proj ℤ=∅; X=∅; its sole sheaf is O_X=0 | empty immersion into ℙ⁰_S supplies the witness | none |
| 8.2(e), composite pullback | i=(f,g) | i*pr₂*O(1)=(pr₂∘i)*O(1)=g*O(1) | direction and target agree | none |
| 8.2, base-change identification | E=O_S^(n+1), arbitrary S | Sym(E)=O_S[x₀,…,xₙ]; relative Proj is S×Spec ℤ Proj ℤ[x₀,…,xₙ] | supplied comparison preserves O(1) | none |

### Retained computed witnesses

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
| 8.2 relative very ampleness | X=ℙ¹_k, identity embedding; L=O(1) | sections span {x₀,x₁}, induced map [x₀:x₁]↦[x₀:x₁]; O has only constant sections and does not embed ℙ¹ | projectivity does not specify the promised line bundle | repaired in 8.2 |



### Lean acceptance test and downstream use

`lake env lean` on `packages/ResolutionInPositiveCharacteristic/Suggested.lean`, from the pinned content checkout, exited 0 with twelve warnings, all `declaration uses sorry`. No targeted build was necessary. A separate copy with `#check @name` for every one of the 35 declarations also exited 0: the perfectness, finite-type, field-extension, regularity, flatness, monomorphism and geometric-connectedness binders agree with the README. All 35 own qualified names in the README occur in the Lean file.

Every admitted theorem was tested on a copy with closing `rfl`, `simp`, `infer_instance` and `assumption` alternatives. All twelve remained open. The blow-up chart and effective-Cartier universal-property declarations opened at the pin supply parts of the comparison, not a one-lemma proof of the complete equivalence. No padding deletion was established. The initial probe invocation from the board directory lacked a configured toolchain; rerunning from the prescribed content checkout produced the results just described.

The twelve headline signatures are the Rees-chart comparison (§2.2(a)), GAR ⇒ (R) (§7.2), (R) ⇒ (R₀) (§8.1), regular-locus resolution and preservation of flat monomorphisms (§9.1(a,b)), relative and curve models (§9.2(a,c)), field models and valuation lifts (§9.3(a,b)), SNC compactification, Jannsen's hypothesis and compactification under (R₀) (§9.4(a,b,c)). All are present. Section 8.2 is a supplier comparison, not an additional headline. The auxiliary predicates have real bodies on native carriers; no free condition stands in for missing mathematics.

Downstream use: GAR ⇒ (R), 7 clauses: finite-type integral separated X → §2.3/native schemes; regular complement → §3.3/§7.1; finite marks → §7.2 step 1; prescribed support → §7.1; one blow-up → §2.2; smooth marked SNC → §7.2 and SchemeAndStackFoundations §4.26; closed positive powers → §2.1/§5.6. These clauses occur in the Lean predicates.

Downstream use: curve model under (R₀), 8 clauses: smooth projective connected curve → §9.2(c); generic-point flat mono → SchemeAndStackFoundations §0.32 and §9.2 step 5; smooth projective connected generic fibre → §9.2(c); cartesian model → §9.2(a); flatness → SchemeAndStackFoundations §0.8; surjectivity → §9.2 step 7; geometric connectedness → §9.2 steps 8–9 and SchemeAndStackFoundations §4.9; dimension → §9.2 step 10. All occur in `exists_curve_model`.

Downstream use: compactification under (R₀), 5 clauses: integral smooth H-quasi-projective input → §9.4(c); projective closure → §9.4 step 1; smooth integral resolution preserving X → §9.1(b); dense open immersion → §9.4 step 8; projectivity → StableReduction §2.9(b,c). All occur in `exists_smooth_compactification`.

### Seeded source sample

The fifteen requested targets were compared with the cached text at the following locators. OAI26lib has module/declaration locators, not printed pages. Its declarations assume prime characteristic where indicated; the package's all-characteristic conditional extension uses its written routes and native factoriality rather than claiming that broader source theorem. No manifest entry was flagged unverified. All three works already have manifest entries; no source fetch or manifest edit was needed.

| target | locator read | hypotheses and comparison |
|---|---|---|
| 1.1 | OAI26lib LA/MonomialIdeal.lean, IsMonomial.of_retract, lines 105–107 | split injection into a regular local ring; the package's explicit local maps support its counting argument |
| 2.1 | OAI26lib RES/Statement.lean, IntegrallyClosed, lines 88–91; RES/Supported.lean, integrallyClosed_of_stalk, lines 23–37 | affine and stalk closedness; localization in arbitrary rings is supplied by IntegralClosureOfIdealsAndReductionsPartII §5.2 |
| 2.2 | OAI26lib AG/Blowup.lean, IsBlowup and LocalLiftCriterion, lines 38–63 | cartesian Rees charts and injective maps to local domains; package explicitly excludes the zero ideal in the lifting claim |
| 3.1 | OAI26lib CF/Span.lean, extendSpan, Principal, UnitSpan, lines 39–57 | principal permits zero, whereas a unit span equals the coefficient ring |
| 4.2 | OAI26lib RES/Graded/AffineResolution.lean, affine_resolution, lines 28–34 | perfect field of prime characteristic, finite grading type, finite-type domain with the stated fraction field, nonzero homogeneous marking; remains an input here |
| 5.3 | OAI26lib RES/Atlas/CoxSystem.lean, CoxEnvelope, lines 49–64; CoxEnvelope.lean, exists_coxEnvelope, lines 405–421 | chart containment and recovery, grading, fraction field and smooth complement retained |
| 5.4 | OAI26lib RES/Atlas/CoxSystem.lean, CoxCenter, lines 68–78; HomogeneousCenter.lean, exists_coxCenter, lines 85–101 | exponent may depend on the comparison algebra and may be zero; positive uniform construction is compatible |
| 5.6 | OAI26lib RES/Atlas/ResolvingCenter.lean, exists_resolving_center, lines 25–30; NormalCenter.lean, exists_normal_center, lines 81–87 | finite nonempty atlas, nonzero marking, smooth complement; uniform positive power retains resolution |
| 6.2 | OAI26lib RES/Atlas/IdealSheaves.lean, exists_marking and exists_idealSheaf, lines 53–79 | both directions for nonzero ideals; uniqueness and multiplication use native stalks and gluing |
| 7.1 | OAI26lib RES/Principalization.lean, exists_principalizing_blowup, lines 131–141 | integral separated finite-type input, support condition, closed positive powers and monomial pullback retained |
| 7.2 | OAI26lib RES/Supported.lean, combine_marks and supported_log_resolution, lines 39–66 | product combines finite marks with the same support; conditional reduction is explicit |
| 8.1 | OAI26lib FFR/Spec.lean, Available, lines 26–31; FFR/Blowup.lean, projective_of_blowup, lines 19–33 | nonempty smooth open and projective integral input; source universe 0 is distinguished from the native universe-polymorphic implication |
| 8.2 | Stacks Definition 39.1, Tag 01VM, printed p. 86, lines 3919–3922 | arbitrary base, quasi-coherent module and immersion; no hidden Noetherian or reducedness assumption |
| 9.1 | OAI26lib FFR/Projective.lean, projective and preserving, lines 37–67 | Available and perfect positive characteristic; flat mono and regular source stalks retained |
| 9.3 | OAI26lib FFR/Field.lean, field_model, lines 32–60; FFR/Compactify.lean, lift_valuation, lines 37–77 | essential finite type; valuation domain, quasi-projective target and the specified point retained |

Five further wording comparisons were made in §§3.2, 5.1, 5.2, 5.5 and 6.1 against CF/Domination.lean (DominatedBy and LocalizationOf), RES/Atlas/Basic.lean (IsBirational and IsMarking), CoxSystem.lean (CoxSystem), CenterDescent.lean (CenterComparison and principal_iff), and FunctionField.lean (Realization). Jannsen Definition 4.18, printed pp. 39–40, and Theorem 4.19 were also read. Mathematical formulas and standard terms agree; no copied prose passage was established.

### Suppliers and ownership

The prescribed checks returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The supplier passages reopened on main are IntegralClosureOfIdealsAndReductions §1.1 (lines 68–85); its Part II §§5.2 (171–183) and 6.3 (320–343); SchemeAndStackFoundations §§0.8 (699–705), 4.9 (7744–7749), 4.17 (8487–8503); LocalUniformization §§0.1 (134–155), 2.1 (387–410); StableReduction §2.5 (477–505); and AlgebraicModuliForArithmeticGeometry §§1.1 (123–181), 1.4 (516–549). The eight additions were read as supplier sections included in this package. The following ledger records their consumers and the new comparison.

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
| 8.2 | StableReduction §2.5 | main, lines 477–505 | yes | relative Proj over affine bases and base change preserving twists |
| 8.2 | StableReduction Layer 2 / §2.9 | addition, lines 1–37 | yes | H-projective embeddings and finite-index form (e) |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.1 | main, lines 123–181 | yes | quotient convention, projective bundles and twists under base change |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main, lines 516–539 | yes | specified immersion and pullback isomorphism witness relative very ampleness |

The new library input is `AlgebraicGeometry.IsImmersion`; the closed-immersion instance is at `Mathlib/AlgebraicGeometry/Morphisms/Immersion.lean`, line 134. Its body supplies the locally closed image of a closed embedding. The native blow-up inputs were reopened at `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`, line 187 (`isPullback_blowupChart`), and `TauCeti/AlgebraicGeometry/Blowup/UniversalProperty.lean`, line 389 (`existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`): the latter requires the pulled-back ideal to be effective Cartier. Neither alone states the roadmap's equivalence. The native subalgebra and local-ring near-matches concern the carriers and their elementary properties, not GAR, log resolution or the model conclusions.

Object searches across available roadmap heads and main were made for total-coordinate envelopes, H-projectivity and colon stability. The nearby scopes separate class-group Cox sheaves from the fractional-module atlas envelopes here, and weighted or Nash modifications from ordinary blow-ups. The board package index was read. No second copy of this roadmap or competing owner of its conditional reduction was identified. The new comparison consumes very ampleness from its existing owner rather than developing it again.

Overlap check: read NormalizedLinksAndModelFunctions (4796), MinimalModelProgramDictionary (6482), AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations (main and 4629), LocalUniformization, NashBlowups and WeightedBlowUps; ordinary blow-ups belong to Tau Ceti/StableReduction, SNC to SchemeAndStackFoundations/Tau Ceti, valuation-local blow-ups to LocalUniformization, alterations to AdicCoefficientsAndComparisonsPartII, Nash modifications to NashBlowups, weighted stack blow-ups to WeightedBlowUps, seminorm spaces to NormalizedLinksAndModelFunctions, class-group Cox sheaves to MinimalModelProgramDictionary, and the fractional-module atlas envelopes to this roadmap.

### Filed comparison

Filed text: 13 sections compared; departures: none.

| filed section, board issue 40622 | package location | comparison |
|---|---|---|
| 1 | §§2.1–2.3, SNC addition, §7.2 | reworded; closed-term provenance retained at line 841 |
| 2 | Conventions, H-projective addition, §8.2 | moved; (i) restored in §8.2 through its filed owner AlgebraicModuliForArithmeticGeometry §1.4 |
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

The package adds the explicit native blow-up comparison signature, conditional presentation over all perfect fields, SNC compactification and both Jannsen clauses, comparison with native transverse SNC data and negative controls. Section 8.2 states the filed comparison for any specified closed immersion into ℙⁿ_S and adds the identity, conic and rank-one examples. Its proof uses the existing projective-bundle comparison and relative very-ampleness definition.

Source independence: 21 passages compared with 3 sources; no copied prose identified. Largest share OAI26lib, 41 of 46 parenthetical citation groups beginning with OAI26lib, after Jan16 or Stacks Project. Its module organization was compared instead of a separate contents page: §§5.2–5.6, §§6.1–6.3 and §§7.1–9.4 have explicit prerequisite chains; §8.2 is the cross-supplier comparison required by the target, not a source-chapter imitation.

Research link: OAI26lib (OpenAI, 2026) carries the reduction and function-field consequences. Jannsen Definition 4.18 and Theorem 4.19 connect these resolution hypotheses to Kato complexes and higher-dimensional Hasse principles. The filed motivation connects them to divisor classes and function-field arithmetic.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces.

## Not verifiable

- OAI26lib was read as text; its full import closures were not built or audited for axioms. Source-statement agreement does not certify external proofs.
- The full planned DivisorClassesOnSurfacesOverFiniteFields consumer was not supplied; its requested interface was compared with the filed specification and the package.
- No separate OAI26lib contents document was supplied. Module organization and explicit mathematical dependencies were compared instead.
- Negative object searches cannot exclude every differently formulated duplicate. The supplied semantic near-match results include timeouts and service errors; absence of those results was not treated as evidence of absence.

Automatic checks set aside as false positives: the unresolved supplier ids are furnished by this package's additions. SchemeAndStackFoundations §0.32 does not require the G-ring revision 4629; that head creates the numbering collision in C01.

## Source issues

- none

## For the human reviewers

- The package adapts mathematical predicates from openai/math under its recorded Apache-2.0 provenance. Check attribution and licence requirements for formal-source reuse before publication.
- OAI26lib is the dominant source; no separate contents document was available. Its module organization and the package's dependency order were compared instead.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f12922e75f6a69d85eea75b59d750e4fb21b46c2", "job": "REV-PKG-ResolutionInPositiveCharacteristic~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
