<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41400#issuecomment-7914663038 -->
Review (codex) of 905c27a

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources, with no copied prose identified. OAI26lib has the largest share: 40 parenthetical source-citation groups, versus 2 locator-bearing mentions for Jan16 and 3 parenthetical groups for the Stacks Project (counting each group once, not each declaration inside it). OAI26lib is a module library rather than a book with chapters. Its named modules were compared with the layers: monomial descent is moved before the statement, atlas construction before geometric realization, and consequences after the reduction. Needs in §§5.2–5.6, §§6.1–6.3 and §§7.1–8.1 force these runs; no unsupported source-chapter ordering was established.

**Research link:** The reduction and field-model consequences are carried by OpenAI's 2026 formal library. Jannsen's 2009 preprint, Definition 4.18 and Theorem 4.19, connects the resolution hypotheses to Kato complexes and higher-dimensional Hasse principles. This connection was read in the source, not inferred from the package title.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; the source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces. No additional scope exemption is assumed.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The filed model-over-a-curve theorem is omitted.

   A consumer cannot obtain the flat, surjective, geometrically connected model of the prescribed dimension promised in the filed text, §4(e), board issue 40622. In `packages/ResolutionInPositiveCharacteristic/README.md`, §9.2, lines 684–685, the relative-model statement supplies an integral smooth total space but none of those three additional conclusions; line 805 explicitly places models over a curve outside this roadmap. The source really contains the missing result: OAI26lib, `AlgebraicGeometry/FunctionFieldBSD/Resolution/Curve.lean`, `curve_model`, lines 22–32 of its extraction, assumes a smooth projective geometrically connected base of dimension one and a smooth projective geometrically connected generic fibre, and concludes flatness, surjectivity, geometric connectedness and `dim Y = 1 + dim X`.

   Restore that consequence with its filed hypotheses and status, alongside §9.2, and remove only the sentence excluding it. Carry its statable headline signature into `Suggested.lean`. This preserves the existing relative-model theorem. For the test case B = ℙ¹_k, K = k(t), X = ℙ¹_K, the required witness is Y = ℙ¹_k × ℙ¹_k: its projection is flat and surjective, Y is geometrically connected, and its dimension is 2 = 1 + 1.

2. **F02** (P1) Compactification from (R₀) has been replaced by compactification from the stronger hypothesis (R).

   The filed text, §4(g), board issue 40622, promises a smooth projective compactification of a smooth integral quasi-projective scheme given only (R₀), with no boundary assertion. In `packages/ResolutionInPositiveCharacteristic/README.md`, §9.4, lines 735–738, the compactification instead assumes (R) and adds an SNC boundary; `Suggested.lean`, lines 352–358, states only that version. A result under the stronger premise does not carry the filed implication. OAI26lib, `AlgebraicGeometry/FunctionFieldBSD/Resolution/Compactify.lean`, `smooth_compactify`, lines 27–35, constructs the boundary-free compactification under the `Available` hypothesis.

   Keep the SNC theorem and add the filed boundary-free theorem under (R₀), with its signature and source status. Its route is projective closure followed by §9.1(b) for the open immersion, as in the source. On X = 𝔸¹_k the witness is ℙ¹_k with its usual dense open immersion; the filed conclusion asks only for the immersion and smooth projectivity, not for boundary control.

3. **F03** (P2) The Lean blow-up-point predicate lacks the nonzero-module condition.

   `packages/ResolutionInPositiveCharacteristic/Suggested.lean`, lines 229–232, calls a local algebra a blow-up point even for the empty generating set. This disagrees with the nonzero module in `additions/blowup-points-of-submodules.md`, line 3, the filed text §5(b), board issue 40622, and OAI26lib, `AlgebraicGeometry/Blowup/LocalRings.lean`, `IsPoint.ne_zero`, extraction line 33. For any local A, the present predicate gives `IsBlowupPoint A ∅ A`: the span is zero and principal, and minimality is just the assumed inclusion A ⊆ S. For A = k the geometric blow-up of zero is Proj k, which is empty and has no points.

   Require `Submodule.span A M ≠ ⊥` in the predicate and its docstring. This is the appropriate condition for its set-valued input; merely requiring M nonempty would still admit `{0}`. The following counterexample to the intended identification elaborated against the package unchanged:

   ```lean
   open TauCetiRoadmap.ResolutionInPositiveCharacteristic
   example {k K : Type u} [Field k] [Field K] [Algebra k K]
       (A : Subalgebra k K) [IsLocalRing A] : IsBlowupPoint A (∅ : Set K) A := by
     refine ⟨inferInstance, le_rfl, ⟨0, ?_⟩, ?_⟩
     · simp
     · intro S hS hAS hprincipal hdom
       exact hAS
   ```

   With the added condition this example is excluded, while GAR's nonzero centres remain admissible.

4. **F04** (P2) The total-coordinate-centre definition changes both the exponent and its quantifier order.

   The definition in `packages/ResolutionInPositiveCharacteristic/README.md`, §5.4, line 409, requires one n valid for every comparison algebra S and uses D_i^(n+1). The filed text §7(c), board issue 40622, requires for each S some n and uses D_i^n. The latter is also precisely the order in OAI26lib, `AlgebraicGeometry/Resolution/Atlas/CoxSystem.lean`, `CoxCenter.extension_eq`, extraction lines 75–78. Thus this is a stronger definition, not merely a different spelling of the source's object.

   There is a separating example using the package's own one-chart envelope (§5.3, line 404). Set A = k[x], a = (x), D = (x), B = k[x, xt_*, t₀, t₀′], H = xB and I = (x). The marking and divisibility conditions hold, and for every eligible S the filed equation is xS = xS with n = 0. In the lift S = k[x,u,v,w] localized at (x,u−1,v−1,w−1), where u = xt_*, v = t₀, w = t₀′, the package's equation would be xS = x^(n+2)S. This fails for every n ≥ 0 because x is a nonunit. Restore the filed definition. The uniform positive exponent produced by the construction in lines 417–420 can remain as an additional property of that construction; it implies the restored condition.

5. **F05** (P2) The filed relative-ampleness addition is not carried.

   Changing the proof of projectivity does not carry the separate general theorem filed as an addition to StableReduction §2.5. The filed text §3, board issue 40622, states: for quasi-compact g : Y → X and quasi-compact X, L relatively ample for g and M ample on X, L ⊗ g*M^m is ample for all sufficiently large m. `packages/ResolutionInPositiveCharacteristic/README.md`, lines 821–822, explains the different projectivity route, but neither the eight records in `additions.json` nor `additions/h-projective-morphisms.md` states or cites this theorem. The latter's clauses (a)–(e) concern embeddings and projectivity, not ampleness of twists.

   Carry it by citing the pinned `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow`, in `TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`, line 293. Its conclusion is eventual ampleness of exactly this tensor product; its native ampleness predicates supply the compactness hypotheses. No supplier addition is needed for this already proved theorem. The current proof of §8.1 need not change. For g = id on ℙ¹, L = O(1), M = O(1), the asserted twists are O(m+1), ample for m ≥ 0; this is distinct from merely asserting that a morphism has a projective embedding.

6. **F06** (P2) The filed downstream comparison with DivisorClassesOnSurfacesOverFiniteFields is absent.

   The filed text §13, board issue 40622, identifies that roadmap's input (R) clause by clause with supported log resolution and identifies its (R₀) with the projective-modification consequence. `packages/ResolutionInPositiveCharacteristic/README.md`, Downstream consumers, lines 768–771, instead lists only a Part II and LogicAndDefinabilityInNumberTheoryPartII; the name DivisorClassesOnSurfacesOverFiniteFields occurs nowhere in this package's README. The Jannsen comparison is useful additional material, but is not the filed consumer comparison.

   Restore the downstream interface: prescribed support → §2.3; its Rees-chart blow-up → §2.2; its marked log resolution → §2.3; its integrally closed powers → §2.1 and §7.2; its (R₀) → §8.1. Preserve the filed consumer name and section references, describing it as planned if its text is not available. This is a downstream comparison, not permission to add an upward supplier edge.

**Summary.** Changes are needed: two filed consequences are not carried in their filed form, the blow-up-point predicate admits the zero module, and the total-coordinate-centre definition has been strengthened. Two further findings concern omitted filed material. The Lean file elaborates, and the dependency checks pass; there is one small correction and no format notes.

## C01 — SchemeAndStackFoundations §0.32 has two independent additions.

The new flat-monomorphism section uses §0.32, while pull request 4629 adds `G-rings under strict henselization` under that id in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2661 at its head. Those are different statements. The second to merge renumbers its addition and its citations. This package supplies its own flat-monomorphism theorem; it does not depend on the G-ring revision.

## Verified sound

Read the README's 25 numbered sections, the 33 declarations in `Suggested.lean`, all eight supplier additions, the metadata and manifest, and the thirteen numbered sections of the filed text. No previous review or maintainer notes were supplied. No package source file was edited. `core = true` is appropriate for algebraic geometry.

The package keeps the status of the external formal development: README line 819 explicitly records closed terms for GAR in positive characteristic and its consequences, while stating that they were read as text. I did not treat the conditional internal targets as a status downgrade. The all-characteristic conditional extension is already explained in filed §12(b).

Elaboration: `lake env lean` on the package's `Suggested.lean`, from the pinned content checkout, exited 0 with exactly ten warnings, all `declaration uses sorry`. No targeted build was needed. A second elaboration with `#check @name` for all 33 declarations succeeded; no required section binder disappeared. The separately proved zero-module example above also elaborated. There are ten theorem declarations and 23 definitions. On a copy, each of the ten theorem holes was tested with `rfl`, closing `simp`, `infer_instance`, and `assumption`; none closed. No padding was established. This does not certify the truth of a theorem admitted with `sorry`.

The missing curve-model conclusion is statable at the pins. Adding `Mathlib.AlgebraicGeometry.Geometrically.Connected` to the copy's import header made the following signature elaborate with only the expected `sorry` warning; the original header alone does not expose that class. It introduces no new carrier or standing hypothesis beyond the filed geometry:

```lean
open TauCetiRoadmap.ResolutionInPositiveCharacteristic
example (k K : Type) [Field k] [PerfectField k] [Field K]
    (h : ResolutionByProjectiveModifications k) {X B : Scheme.{0}}
    (s : B ⟶ Spec (.of k)) [Smooth s] (hs : IsHProjective s) [GeometricallyConnected s]
    (hd : Order.krullDim B = 1) (η : Spec (.of K) ⟶ B) [Flat η] [Mono η]
    (f : X ⟶ Spec (.of K)) [Smooth f] (hf : IsHProjective f) [GeometricallyConnected f] :
    ∃ (Y : Scheme.{0}) (p : Y ⟶ B) (i : X ⟶ Y),
      IsPullback i f p η ∧ IsHProjective p ∧ Flat p ∧ Surjective p ∧
      Smooth (p ≫ s) ∧ GeometricallyConnected (p ≫ s) ∧ IsIntegral Y ∧
      Order.krullDim Y = 1 + Order.krullDim X := by
  sorry
```

The README's headline implications and consequences are all represented in Lean: §7.2, §8.1, §9.1(a,b), §9.2(a), §9.3(a,b), §9.4(a,b), together with §2.2(a). The headline omission findings concern the filed specification, not a mismatch with that inventory. All named package definitions in the README occur in `Suggested.lean`.

The prescribed dependency checks returned:

```text
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward dependency, cycle, introduced gap token, sorry-bodied data, `set_option`, computational algorithm, or machine path was found in the reviewed package text. The definitions used for its headlines have actual bodies on native carriers.

### Computed adversarial witnesses

These are computations of test instances, not proofs of the universal statements. They cover the seeded sample, all headline families and the findings that change mathematics.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.1 retraction descent | k[x,y]_(x,y) → k[x]_(x), y ↦ 0, ideal (x²); cusp without retract | extended (x²), descended (x²); cusp m extends to (t²) but dim m/m² = 2 | positive case agrees; inclusion alone fails | none |
| 2.1 integral closure | (x²,y²) ⊂ k[x,y] | (xy)² = x²y² ∈ I², but xy ∉ I; closure contains xy | rejects nonclosed ideal | none |
| 2.1 powers | I = (x,y), n = 0,1,2 | degree thresholds 0,1,2; Iⁿ = polynomials of order ≥ n | agrees with closedness | none |
| 2.2 Rees charts and lifts | I = 1 and I = 0 on Spec k | Proj k[t] = Spec k; Proj k = ∅; zero ideal is principal but has no lift | nonzero hypothesis essential in lifting | none |
| 2.3 LR and (R) | smooth X, a = 1, B empty | V(a) = ∅; blow-up = X; boundary = ∅; Iⁿ = 1 | all clauses satisfied by identity | none |
| 3.1 principal/unit spans | zero; M = span{x,x²+1} over k[x] | span(0) = 0 ≠ R; span_R M = R but ax+b(x²+1) constant forces a=b=0 | tests zero and locality | none |
| 3.2 domination | k[x]_(x) ⊂ k(x) | x has inverse in larger ring and none in smaller; maximal-ideal contraction 0 ≠ (x) | inclusion is not domination | none |
| 3.3 resolution | cusp, a=(t²,t³), I=a versus I=(t²) | first chart k[t], a=(t²); principal-centre blow-up chart remains k[t²,t³] | same support does not suffice | none |
| 4.1–4.2 grading/GAR | J empty; (x+y²) in total grading | one degree, P₀=A; x+y² in ideal but x not in ideal | trivial grading includes affine resolution; nonhomogeneous ideal rejected | none |
| 5.1 atlas | k[x], k[x⁻¹] | join k[x,x⁻¹]; (x) and 1 both extend to 1; (x⁻¹−1) stays proper at x=1 | compatible/noncompatible separated | none |
| 5.2 colons | V=span{1,x⁻¹} over k[x] | D=xk[x], F=x⁻¹k[x], DF=k[x] | denominator direction correct | none |
| 5.3 envelope | one chart A=k[x], a=(x) | B=k[x,xt_*,t₀,t₀′]; b=x t₀′ B; after t₀′ inversion, bS=xS | chart and marking recovered | none |
| 5.4 centre | same envelope, H=xB, I=(x) | filed: xS=xS at n=0; package: xS≠x^(n+2)S in the lift | definitions differ | R04 |
| 5.5 lift | u=xt_*, v=t₀, w=t₀′ sent to 1 | residue values u=v=w=1; intersection with k(x) is k[x]_(x); evaluation at 0 instead makes v nonunit | localization and retraction directions correct | none |
| 5.6 normal powers | A=k[x], I=(x), d=0 versus d=1 | I⁰=k as k-subspace, A·I⁰=A; I¹=xA | d=0 loses support {0} | none |
| 6.1 centres | doubled affine line | k[x]_(x) has two centres versus one on separated ℙ¹ | separatedness used | none |
| 6.2 markings | ideals of 0 and {0,∞} on ℙ¹ | (xk[x],k[x⁻¹]) and (xk[x],x⁻¹k[x⁻¹]); both become unit on intersection | support and gluing agree | none |
| 6.3 blow-up stalks | plane at origin, x-chart | A[(x,y)/x]=k[x,y/x]; I at (x,y/x) becomes (x) | chart stalk is a blow-up point | none |
| Lean IsBlowupPoint | M=∅, A=R=k | Lean predicate true; Proj of zero Rees ideal empty | false geometric identification | R03 |
| 7.1 principalisation | cusp A=k[t²,t³], m=(t²,t³) | blow-up chart k[t]; m→(t²); mⁿ contains exactly semigroup exponents ≥2n | normal powers and monomial pullback agree | none |
| 7.2 combine marks | a=(x,y), b=(x,y²); then b=(x) | first V(ab)={0}; second ab=(x²,xy), V(ab)=V(x)≠{0} | support containment essential | none |
| 8.1 projective modification | smooth projective X, U=X | a=I(∅)=1; Y=X, f=id, H-projective through ℙ⁰_X | conclusion and hypothesis match | none |
| 9.1 regular locus/flat mono | open immersion; closed origin in 𝔸¹ | open stalk map identity; closed stalk k[x]_(x)→k has kernel (x) | flatness distinguishes the cases | none |
| 9.2 relative model | B=S=ℙ¹, X=ℙ¹×ℙ¹ | fibre product with id_B is X; choose Y=X | square has required orientation | none |
| filed 4(e) | B=ℙ¹, X=ℙ¹ over k(t) | Y=ℙ¹×ℙ¹, dim Y=2=1+1, projection onto B | additional clauses nonvacuous | R01 |
| 9.3 field model | K=k | X=Spec k=ℙ⁰_k; generic map identity | flat mono and structural composite correct | none |
| 9.3 valuation lift | cusp, R=k[[t]] | x↦t², y↦t³; normalization parameter maps to t; composites equal | lift retains the valuation point | none |
| filed 4(g), 9.4 compactification | 𝔸¹ and 𝔾_m | closures ℙ¹; boundaries {∞} and {0,∞}; open images dense | two conclusions valid; premises differ | R02 |
| 9.4 RS1/RS2 | proper smooth X; affine line | RS1 uses id_X; RS2 has one smooth boundary point of codimension 1 | agrees with Jannsen clauses | none |
| monomial/SNC addition | xy; xy(x−y); x²(x−1) | two independent factors; three factors in cotangent dimension 2; exponents (2,1) at {0,1} | transverse datum must allow separate components | none |
| multi-Rees addition | M=(x,y), degree 2 | (x²,xy,y²)t²; on x-chart equals (x²)t² | graded piece and polynomial chart agree | none |
| stable powers addition | dual numbers, i=(ε), d≥2 | (i^(d+1):i)=(ε), i^d=0 | regular element hypothesis essential | none |
| normal charts addition | i=(x²,y²) | (y/x)² belongs to x²-chart, y/x does not; x^(2d−1)y integral but outside i^d | normality hypothesis essential | none |
| fractional colons addition | M=A+A(x/y), A=k[x,y] | (A:M)=yA, double colon=y⁻¹A, product=A | inverses and direction correct | none |
| H-projectivity addition | disjoint union ℙⁿ over disjoint points | local ranks n+1 finite; fixed target rank N+1 fails when n>N | projective does not mean H-projective | none |
| filed twist theorem | g=id on ℙ¹, L=M=O(1) | L⊗M^m=O(m+1), positive degree for m≥0 | filed theorem is a separate assertion | R05 |

### Source sample

All fifteen sampled targets were compared with source declarations at the recorded commit, rather than a current repository head. Additional OAI modules were fetched through the source service using the existing OAI26lib key and add-only mode. The original manifest entry was preserved. These are formal source locators, so printed pages and theorem numbers do not apply; the module and declaration identify them. Jannsen's Definition 4.18 occupies printed pages 39–40 in the supplied arXiv v2 extraction. Stacks tags 01W9 and 01WC are on printed page 102; 01WE and 01WF are on page 103.

| target | source locator opened | comparison |
|---|---|---|
| 1.1 | LA/MonomialIdeal.lean, IsMonomial.of_retract; LA/Parameters.lean, PartialParameters | split injection and regular ambient local ring; source even omits the extra Noetherian assumption on retract |
| 2.1 | RES/Statement.lean, IntegrallyClosed; RES/Supported.lean, integrallyClosed_of_stalk | affine-section and stalk formulation; source proof checks membership at every stalk |
| 2.2 | AG/Blowup.lean, IsBlowup, UniqueLiftWhen, AffineLiftCriterion | cartesian affine Rees charts; injective map to local domain in lift criterion |
| 2.3 | RES/Statement.lean, LogResolutionWithMonomials, SupportedLogResolution | nonzero a, finite marks, support inclusion, positive powers; source quantifies positive characteristic |
| 3.1 | CF/Span.lean, extendSpan, Principal, UnitSpan, ideal | principal includes zero; unit means equality, not just containing 1 |
| 5.1 | RES/Atlas/Basic.lean, IsBirational, Compatible, IsMarking | finite type, fraction ring, localization preservation and nonzero stable ideals |
| 5.2 | RES/Atlas/CoxSystem.lean, CoxSystem; PolarIdeals.lean, exists_coxSystem | all data fields agree; source's prime-characteristic factoriality is replaced by the pinned theorem |
| 5.5 | RES/Atlas/CenterDescent.lean, CenterComparison, principal_iff, CoxCenter.resolves | direction of domination and principal-span comparison agree; R04 concerns its centre input |
| 6.2 | RES/Atlas/IdealSheaves.lean, exists_marking, exists_idealSheaf | nonzero sheaves and markings; uniqueness supplied by pinned gluing/extensionality |
| 6.3 | RES/Atlas/BlowupStalk.lean, Realization.exists_stalkEquiv_of_blowup | nonzero module, identification through function field; converse is developed in README route |
| 7.1 | RES/Principalization.lean, exists_principalizing_blowup | stalk powers, same support, regular stalks, monomial inverse image |
| 7.2 | RES/Supported.lean, supported_log_resolution, combine_marks | product of marks, support equality, stalkwise closed powers |
| 8.1 | FFR/Spec.lean, Available; Instance.lean; Blowup.lean, projective_of_blowup | source universe 0 and positive characteristic; conditional generalization explained in package |
| 9.1 | FFR/Projective.lean, projective, preserving | nonempty regular-locus open and pullback along flat mono |
| 9.3 | FFR/Field.lean, projective_field_model, field_model; Compactify.lean, lift_valuation | essential finite type; valuation domain; structural-map equality retained |

Here LA, RES, AG, CF and FFR have the meanings defined in the package's Conventions. No source was flagged unverified by the author's manifest. The source supports prime-characteristic versions; the package's conditional generalizations also require its written routes, not merely those locators.

### Supplier and ownership audit

The main-branch roadmaps LocalUniformization, WeightedBlowUps and WeakFactorizationOfBirationalMaps were read for scope and compared by object. The first owns valuation-local blow-ups, the second weighted stacky blow-ups, and the third characteristic-zero factorization; none is a second plan of GAR reduction. IntegralClosureOfIdealsAndReductionsPartII is on main. Its §5.2, lines 171–182, supplies precisely localization and local detection of integral closure; §6.3, lines 320–329, treats integral closure of multi-Rees algebras and does not already state the new fractional-module grading target. The eight additions attach to existing suppliers and do not replace their old units.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations Layer 4, §4.26 | addition | yes | monomial ideals |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | integral closure |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, line 171 | yes | localization/local criterion |
| 2.3 | SchemeAndStackFoundations Layer 4, §4.26 | addition | yes | marked SNC |
| 3.3 | SchemeAndStackFoundations Layer 4, §4.26 | addition | yes | monomial predicate |
| 3.3 | LocalUniformization Layer 2, §2.6 | addition | yes | nonzero blow-up points; R03 in Lean |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII Layer 10, §10.4 | addition | yes | finite fractional colons |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII Layer 6, §6.8 | addition | yes | multi-Rees grading |
| 5.5 | LocalUniformization Layer 2, §2.6 | addition | yes | minimality and charts |
| 5.6 | LocalUniformization Layer 2, §2.6 | addition | yes | powers have same points |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII Layer 6, §6.9 | addition | yes | stable normal powers |
| 6.1 | LocalUniformization Layer 0, §0.5 | addition | yes | centres and separatedness |
| 6.2 | LocalUniformization Layer 0, §0.5 | addition | yes | localizations at points |
| 6.3 | LocalUniformization Layer 0, §0.5 | addition | yes | uniqueness of centres |
| 6.3 | LocalUniformization Layer 2, §2.6 | addition | yes | chart points |
| 7.1 | SchemeAndStackFoundations Layer 4, §4.26 | addition | yes | monomial stalks |
| 7.1 | LocalUniformization Layer 0, §0.5 | addition | yes | local centres |
| 7.1 | LocalUniformization Layer 2, §2.6 | addition | yes | essential finite type |
| 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | powers localized |
| 7.2 | SchemeAndStackFoundations Layer 4, §4.26 | addition | yes | stalk-to-SNC criterion |
| 8.1 | StableReduction Layer 2, §2.9 | addition | yes | projectivity comparison and graph |
| 9.1 | SchemeAndStackFoundations Layer 0, §0.32 | addition | yes | local-ring isomorphisms; C01 |
| 9.1 | StableReduction Layer 2, §2.9 | addition | yes | H-projectivity |
| 9.2 | StableReduction Layer 2, §2.9 | addition | yes | composition/base change |
| 9.3 | StableReduction Layer 2, §2.9 | addition | yes | closed immersions/properness |
| 9.4 | SchemeAndStackFoundations Layer 4, §4.26 | addition | yes | SNC support comparison |
| 9.4 | StableReduction Layer 2, §2.9 | addition | yes | compactification projectivity |
| SNC addition | SchemeAndStackFoundations §4.17 | main, line 8487 | yes | transverse SNC data |
| centres addition | LocalUniformization §0.1 | main, line 134 | yes, with native LocalSubring | valuation-specific target extended to local subrings |
| blow-up-points addition | LocalUniformization §2.1 | main, line 387 | yes | compatibility with valuation-local charts |
| multi-Rees addition | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main, line 320 | yes | ideal multi-Rees algebra context |
| 6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | stable-powers addition; integral closure |
| H-projective addition | StableReduction §2.5 | main, line 477 | yes | relative Proj and projective bundles |

The other two additions (flat monomorphisms and fractional colons) cite only libraries. The table resolves the named additions in the layer citations using the explicit title-to-section mapping in Conventions. No missing-section finding is raised for an addition present in this package.

Opened library evidence includes `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean` lines 125, 129 and 187 (native blow-up, projection, chart square); `Blowup/UniversalProperty.lean` line 389 (unique effective-Cartier lift); `Blowup/Modification.lean` line 105 (integrality requiring non-total support); `IdealSheaf/Stalk.lean` lines 94, 99, 186, 208, 258, 281 and 400 (stalk definition, affine computation, multiplication, powers, extensionality, zero detection and inverse image); `IdealSheaf/Gluing.lean` line 259 (compatible open-cover gluing); `NormalCrossings/Strict.lean` lines 74, 147 and 245; `NormalCrossings/Support.lean` line 62; `Morphisms/Projective.lean` line 37 (projective-bundle embedding definition); and `ProjectiveSpectrum/ProjectiveOver/Basic.lean` lines 76 and 161. These are paths under the pinned Tau Ceti library, not proposed declarations.

For Mathlib, `Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean` lines 65, 487 and 566 provide ideal-sheaf data, its affine equivalence and vanishing ideals; `Mathlib/AlgebraicGeometry/Morphisms/FlatMono.lean` line 28 requires flatness, surjectivity, quasi-compactness and monomorphism; `Mathlib/RingTheory/Smooth/Basic.lean` line 336 supplies the split-square-kernel criterion. For the latter, compose the actual retraction section with the quotient by the square of the kernel. A literal application to the unquotiented section would have the wrong type, but the stated route follows immediately. These results do not prove any of the ten headline implications in one step.

Overlap check: read NormalizedLinksAndModelFunctions (4796), MinimalModelProgramDictionary (6482), AdicCoefficientsAndComparisonsPartII (7211), SchemeAndStackFoundations (main and revisions 4629, 5447), LocalUniformization, WeightedBlowUps, WeakFactorizationOfBirationalMaps; ordinary blow-ups are owned by StableReduction/Tau Ceti, SNC data by SchemeAndStackFoundations/Tau Ceti, valuation-local blow-ups by LocalUniformization, weighted blow-ups by WeightedBlowUps, alterations and low-dimensional resolution by AdicCoefficientsAndComparisonsPartII, characteristic-zero factorization by WeakFactorizationOfBirationalMaps. MinimalModelProgramDictionary's divisor-class-graded Cox sheaves are not the atlas envelope of §5; NormalizedLinksAndModelFunctions' seminorm spaces are not these atlases. No second copy on main was found. The only confirmed id collision is C01.

Downstream use: GAR ⇒ (R), 7 clauses: finite-type integral separated X → §2.3/native schemes; regular complement → §3.3 and §7.1; finite marks → §7.2 step 1; same support → §7.1; blow-up → §2.2; smooth marked SNC → §7.2 steps 3–5 and supplier §4.26; all positive powers closed → §2.1 and §5.6. All seven occur in the Lean predicates.

Downstream use: (R) ⇒ (R₀), 5 clauses: integral projective input → §8.1/native IsProjectiveOver; smooth nonempty U → §8.1; integral smooth output → §2.3; H-projective map → supplier StableReduction §2.9 and native projectivity of blow-ups; dominance and isomorphism over U → §8.1 steps 3–4. These occur in the Lean signature.

Downstream use: filed curve model and compactification consequences, 4 interfaces: relative fibre identification → §9.2; flatness/surjectivity/geometric connectedness/dimension of curve model → missing, R01; smooth compactification under (R₀) → missing, R02; SNC compactification under (R) → §9.4 and its Lean theorem. The final interface is an addition, not a replacement for the preceding one.

Filed text: 13 sections compared; departures: R01, R02, R03, R04, R05, R06.

### Filed-text comparison

All section numbers in this table refer to the filed text of board issue 40622.

| filed section | package location | status |
|---|---|---|
| 1 | §§2.1–2.3, supplier SNC addition, §7.2 | reworded; closed-term provenance retained at line 819 |
| 2 | Conventions, StableReduction §2.9 addition | moved; H-projectivity comparison retained |
| 3 | §8.1 | implication retained; separate ampleness addition NOT CARRIED, R05 |
| 4 | §§9.1–9.4 | (a–d,f,h) retained; (e) NOT CARRIED, R01; (g) replaced, R02 |
| 5 | Layer 3, §4.1, LocalUniformization §2.6 addition | reworded, except missing nonzero condition in Lean, R03 |
| 6 | §4.2 and source comparison | named input retained, closed-term provenance retained; route remains Part II |
| 7 | §§5.1–5.5, §5.6, Layer 1 | moved; centre definition strengthened, R04 |
| 8 | §5.6, stable-powers addition | moved |
| 9 | Layer 6, §2.2, supplier centres/blow-up-points additions | moved; gluing cited from Tau Ceti |
| 10 | §7.1 | reworded |
| 11 | §7.2, §2.1, SNC addition | moved |
| 12 | Scope and ownership, lines 809–817 | reworded characteristic explanation |
| 13 | no corresponding consumer comparison | NOT CARRIED, R06 |

### Beyond the filed text

The package adds an explicit native-blow-up comparison signature, an all-perfect-fields presentation of the conditional implications, an SNC compactification theorem and both Jannsen clauses, the comparison of marked SNC with native transverse SNC data, and further negative-control examples. Their principal interfaces and examples are included in the tables above. The new generality does not authorize removal of a filed consequence.

Source independence: 21 passages compared with 3 sources, with no copied prose identified. OAI26lib has the largest share: 40 parenthetical source-citation groups, versus 2 locator-bearing mentions for Jan16 and 3 parenthetical groups for the Stacks Project (counting each group once, not each declaration inside it). OAI26lib is a module library rather than a book with chapters. Its named modules were compared with the layers: monomial descent is moved before the statement, atlas construction before geometric realization, and consequences after the reduction. Needs in §§5.2–5.6, §§6.1–6.3 and §§7.1–8.1 force these runs; no unsupported source-chapter ordering was established.

Research link: The reduction and field-model consequences are carried by OpenAI's 2026 formal library. Jannsen's 2009 preprint, Definition 4.18 and Theorem 4.19, connects the resolution hypotheses to Kato complexes and higher-dimensional Hasse principles. This connection was read in the source, not inferred from the package title.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these targets. The subject is algebraic geometry; the source declarations and Jannsen Definition 4.18 connect it to resolution and arithmetic geometry. Native schemes, blow-ups, projectivity and SNC data supply its lowest interfaces. No additional scope exemption is assumed.

## Not verifiable

- The external OpenAI library was read as text, not built or audited transitively for axioms. The report verifies the sampled declarations and displayed proof terms, not the repository's claim of kernel verification of their complete import closures.
- The complete text of DivisorClassesOnSurfacesOverFiniteFields was not available among the named roadmaps inspected. R06 is a verified omission from the filed specification, not an assertion that the missing consumer's current text has been checked.
- Library search suggestions included failed LeanSearch requests. No finding relies on those failures, and the object search does not certify that no differently formulated duplicate exists anywhere in the libraries.
- A standalone table of contents for OAI26lib was not supplied; arrangement was assessed against the opened modules and their definitions. Its largest locator share belongs to that module collection.

Automatic checks set aside as false positives: the four unresolved addition ids are supplied by this package; the suggestion that SchemeAndStackFoundations §0.32 requires revision 4629 is incorrect for the flat-monomorphism statement, since that revision's §0.32 concerns G-rings. Its numbering collision is C01.

## Source issues

- none

## For the human reviewers

- OAI26lib is the dominant source and an unrefereed formal library. Its module organization was inspected; no standalone contents document was available for a separate contents comparison.
- The package adapts mathematical predicates from openai/math under its recorded Apache-2.0 provenance; the external library was not built here. Review any attribution/licence requirements for formal-source reuse before publication.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "905c27a020b126ee6aba6d5fd96a9ff98c496232", "job": "REV-PKG-ResolutionInPositiveCharacteristic", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
