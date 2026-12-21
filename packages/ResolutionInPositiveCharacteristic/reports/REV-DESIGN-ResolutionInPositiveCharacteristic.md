<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40803#issuecomment-7902392662 -->
Review (codex) of 0b8af91

Verdict: needs_changes

**Source independence:** 23 passage comparisons with 3 sources; no expressive copying found. OAI26lib has the largest share, appearing in 33 of 33 numbered-section locator blocks, with seven Stacks tags and one Jannsen definition cited additionally. The cited module hierarchy and import structure were compared with the layers: independent mathematical organization, with the forced dependency chains described above.

**Research link:** The targets concern resolution, principalisation and smooth projective models. Jannsen (2016), Definition 4.18 and Theorem 4.19 of arXiv v2, uses the two resolution clauses in the study of Kato homology and higher-dimensional Hasse principles. This connection is supported by the source, not merely the README's motivation.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection carrying the graded input, envelope and reduction. The field is algebraic geometry. Jannsen, Annals of Mathematics 183 (2016), verified at the publisher, supplies the downstream resolution hypotheses and research connection; pinned scheme and blow-up APIs supply the starting point.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The local lifting criterion must exclude the zero ideal.

   An implementer cannot prove 2.2(c) with its stated hypotheses. In `packages/ResolutionInPositiveCharacteristic/design/README.md`, line 168, take X = U = Spec k, T = k, the identity homomorphism, and I = 0. The extended ideal is principal, but the Rees algebra has only degree zero, so its Proj is empty and Spec k has no lift. The assertion at line 180 that injectivity makes the extended ideal nonzero is also false in this example. The additional hypotheses in bullet (b) are not stated for bullet (c).

   Require I(U) ≠ 0 in (c), or state explicitly that (c) retains the nonzero ideal and integral-scheme hypotheses of (b). Then injectivity makes I(U)T a nonzero principal ideal, exactly the effective Cartier condition used by `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` in `TauCeti/AlgebraicGeometry/Blowup/UniversalProperty.lean`, line 389. Retain the example I = 0 as a negative control and make the corresponding correction to target 2.2 in `design/plan.json`. All applications in 7.3 have nonzero markings and satisfy the repaired hypothesis.

2. **F02** (P2) The design assigns itself statements already supplied by Tau Ceti and LocalUniformization.

   These targets would schedule a second proof of existing objects, contrary to the single-owner contract. The following are exact overlaps, not just similar terminology:

   | proposed target | existing statement opened at the pin or on main |
   | --- | --- |
   | 2.1(b), README line 145, powers of stalk ideals | `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`, `TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.lean`, line 208; line 155 of the design itself identifies the equality with this theorem. |
   | 2.2(b), line 167, integrality, properness and the dense unchanged open | `isIntegral_blowup`, `TauCeti/AlgebraicGeometry/Blowup/Modification.lean`, line 105; `isProper_blowupToBase_of_isLocallyNoetherian`, `Blowup/IdealSheaf.lean`, line 224; `isIso_blowupToBase_restrict_compl_support`, `Blowup/Restriction.lean`, line 94. The same combined result is already part of LocalUniformization §3.2, `TauCetiRoadmap/LocalUniformization/README.md`, lines 588–606. |
   | 10.1(b), line 909, flat base change of scheme-theoretic images | `AlgebraicGeometry.Scheme.Hom.ker_eq_comap_of_isPullback_of_flat` and `imagePullbackIso`, `TauCeti/AlgebraicGeometry/SchemeTheoreticImage/FlatBaseChange.lean`, lines 40 and 63: arbitrary schemes, quasi-compact original morphism, flat base change. |
   | 10.1(c), line 910, integral scheme-theoretic image | `AlgebraicGeometry.Scheme.Hom.isIntegral_image`, `TauCeti/AlgebraicGeometry/SchemeTheoreticImage/Basic.lean`, line 95. This even omits the design's unnecessary quasi-compactness assumption. |

   Use these as imported facts in the supplier contracts and at their uses, rather than as new proof obligations in the README and plan. Keep the genuinely new Rees-form comparison and repaired local lifting statement, and the special image comparison where an additional argument is needed. The image theorem, for example, already applies verbatim to the cartesian square in 10.3; its hypotheses there are precisely quasi-compactness and flatness. This repair does not remove any Check or any record of completed work belonging to this roadmap: this is a new roadmap, absent from main.

3. **F03** (P2) The general additions must be assigned to their active suppliers on main.

   The declared ownership would make consumers depend on this resolution roadmap for general foundations that the design itself assigns elsewhere. README lines 1063–1071 and the nine records in `design/plan.json` assign the following subjects to supplier layers, but keep this roadmap as their supplier. All four suppliers are active roadmaps on main, not completed roadmaps or new folders existing only in open work. SchemeAndStackFoundations and StableReduction also have explicitly partial coverage in their own `STATUS.md` files. The exception permitting a local section instead of an addition therefore does not apply.

   | sections here | owner and layer | existing boundary checked |
   | --- | --- | --- |
   | 1.2–1.3 | SchemeAndStackFoundations, Layer 4 | §4.17, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 8487, supplies strict normal crossings, not the marked condition and its stalk criterion. |
   | 3.3 | LocalUniformization, Layer 2 | §2.1, `TauCetiRoadmap/LocalUniformization/README.md`, line 387, concerns local blow-ups along a valuation, not the general minimal local overrings in 3.3. |
   | 4.1 | IntegralClosureOfIdealsAndReductionsPartII, Layer 10 | Layer 10, `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md`, line 982, treats Krull domains; the fractional-module colon statement is additional. |
   | 4.2–4.3 | IntegralClosureOfIdealsAndReductionsPartII, Layer 6 | §§6.3 and 6.6, the same README, lines 320 and 434, concern integral closures of multi-Rees algebras and stability of the integral-closure filtration, not these two general statements. |
   | 7.1 | LocalUniformization, Layer 0 | §0.1, `TauCetiRoadmap/LocalUniformization/README.md`, line 134, supplies valuation domination, not the stated scheme-centre and realisation theorem. |
   | 7.2(a), and the new remainder of 10.1 | SchemeAndStackFoundations, Layer 0 | §0.28, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2399, supplies ideal sheaves and quotients. Use the existing Tau Ceti gluing and image results before adding anything. |
   | 9.1 | StableReduction, Layer 2 | §2.5, `TauCetiRoadmap/StableReduction/README.md`, line 477, supplies relative Proj and projectivity, not the distinction involving a uniform projective-space dimension. |

   Change the supplier assignments and replace their placeholder prerequisite references by citations to concrete additions at the ends of these layers. Supply the units in `packages/ResolutionInPositiveCharacteristic/additions/` and their records in `additions.json`, after removing the overlaps in R02. General prerequisite language needed by an addition must accompany it or have an earlier owner; it must not create an edge from the supplier back to this roadmap. The atlas-specific correspondence in 7.2(b) can remain here. These are additions to established suppliers, not requests for somebody else to supply missing theory later.

4. **F04** (P2) The cusp Check assumes principality before restricting to blow-up points.

   The explanation of the cusp in 3.4, README line 345, says that over a local R the ideal generated by t² and t³ is generated by one of them. Take R = k[t²,t³] localized at (t²,t³). Then t³ is not in t²R because t is not in R, and t² is not in t³R because t⁻¹ is not in R. Its maximal ideal needs two generators: its cotangent-space dimension is 2. Thus the sentence is false even though the claimed resolution of the cusp is correct.

   Write instead: “At a blow-up point R of a, the ideal R·a is principal and nonzero; since it is generated by t² and t³ and R is local, one of these generates it.” The two charts are then k[t] and k[t,t⁻¹], as claimed. This retains the Check and excludes exactly the singular local ring that refutes the original sentence.

5. **F05** (P2) A generator after extending scalars need not belong to the original module.

   The reverse inclusion in the proof of 4.2(b) uses a false membership assertion at README line 403. Let A = k[x], M = A, R = k[x] localized at (x), and g = 1/(1+x). Then RM = R = Rg, while g is not in M, so gt is not in Mt. All hypotheses of 4.2(b) hold.

   Replace “g_j t_j ∈ M_j·t_j” by “g_j ∈ R·M_j, so g_j t_j is an R-linear combination of the generators M_j·t_j.” Together with M_j ⊆ Rg_j this proves the required equality of algebras, also for the displayed counterexample: R[t] = R[gt]. No restriction on the chosen generators is needed.

6. **F06** (P2) The monomials of a power of (x²,y²) need not have even exponents.

   The non-normal-chart Check in 4.3 gives an incorrect reason for its correct nonmembership conclusion. At README line 438, x^(2d+1) belongs to (x²,y²)^d for every d ≥ 1 and has odd x-exponent; at d = 1 this is simply x³ = x·x².

   Replace the reason by the divisibility test: the ideal is generated by x^(2(d−j))y^(2j), for 0 ≤ j ≤ d. None divides x^(2d−1)y: j = 0 requires x-exponent at least 2d, and j ≥ 1 requires y-exponent at least 2. Its square is nevertheless in the 2d-th power, as the preceding line computes. Thus the example still proves that none of the positive powers is integrally closed.

7. **F07** (P2) The full GAR statement contains affine resolution, but an individual instance can be trivial.

   The last sentence of 5.2, README line 475, overstates what the preceding specialization establishes: it says that no instance of GAR_k is weaker than the affine resolution problem. For K = A = k, J empty and a = k, the instance is witnessed by I = k. There is one local k-algebra inside K, its cut ideal is the unit ideal, and it is formally smooth. This instance asks for no resolution of a singular algebra; it is also the unit case expressly recorded among the section's Checks.

   Replace that sentence by “The universally quantified statement GAR_k includes the affine resolution problem through the trivial grading.” This preserves the intended strength of the input and distinguishes the universal assertion from its unit and other special instances.

8. **F08** (P2) The common powering exponent in 6.6 must be positive.

   The proposed replacement can erase the centre instead of preserving it. In 6.6, README lines 668–669, take the one-chart atlas A = k[x] and the resolving marking I = a = xA. Every ideal power is integrally closed, so N = 0 is an allowed threshold in 4.3. The displayed choice d = max N_i then gives d = 0. Under the subspace convention at line 18, I⁰ = k, which is not A-stable; its extended ideal is A. In the local ring k[x]_(x), the original marking is a nonunit and the replacement is a unit. Thus both “still a marking” and the claimed support equivalence fail. The invocation of 3.3(c) also requires n ≥ 1.

   Take d = max(1, max_i N_i). Then d ≥ 1, each positive multiple dn exceeds every relevant threshold, and the marking, support and blow-up-point arguments apply. This agrees with the safeguard actually present in OAI26lib, `AlgebraicGeometry/Resolution/Atlas/NormalCenter.lean`, `exists_normal_center`, lines 97–105: that construction chooses one more than an upper bound. On the example the repaired exponent can be 1, so the centre remains xA and its support remains {0}.

9. **F09** (P2) The envelope is contained in the multi-Rees charts, rather than containing the affine charts.

   The architectural description in “Nearby objects,” README line 1085, reverses the containment that makes the construction work. It says that agreement comes from a graded algebra containing all charts, whereas 6.3, lines 564 and 586, requires B to be contained in every multi-Rees chart. For the standard atlas of ℙ¹, their degree-zero parts are k[x] and k[x⁻¹]. Therefore B ∩ K is contained in k[x] ∩ k[x⁻¹] = k, and B cannot contain x or x⁻¹, hence cannot contain either affine chart algebra.

   Write: “Agreement on overlaps comes from a graded algebra contained in every multi-Rees chart, which recovers each chart after inverting its distinguished variable.” This is exactly the direction and localization property of 6.3 and works for the projective-line example.

**Summary.** The conditional reduction is repairable, but the design needs changes: the local lifting criterion omits a nonzero hypothesis, the powering step permits exponent zero, and several explanatory sentences assert false mathematics. Some proposed work also duplicates pinned results or belongs in active suppliers on main. There are nine blocking findings, two small corrections and one format note; neither the unconditional graded resolution assertion nor an external Lean build has been certified by this review.

## C01 — The source's Available class quantifies over fields, rather than fixing k.

The source comparison at README lines 26 and 872 identifies `Available` with the fixed-field statement (R₀)_k. In OAI26lib, `AlgebraicGeometry/FunctionFieldBSD/Resolution/Spec.lean`, lines 26–31, the class has no field parameter: its `resolve` field quantifies over every perfect field of positive characteristic in universe 0. Say that it bundles the statements (R₀)_k over those fields. This is a correction to the source attribution; the roadmap's own fixed-field definition is clear.

## C02 — The closed-immersion cancellation theorem is in the separated-morphisms file.

The supplier pointer at README line 1105 names `Mathlib/AlgebraicGeometry/Morphisms/ClosedImmersion.lean`. The cited declaration `AlgebraicGeometry.IsClosedImmersion.of_comp` is in `Mathlib/AlgebraicGeometry/Morphisms/Separated.lean`, line 238, with the separatedness hypothesis required by 9.1(d). Change the file pointer; the declaration and its use are correct.

## N01 — Describe the proposed continuation without “to be filed.”

In README line 1039 and the plan's consumer entry, “planned Part II” would preserve the intended continuation without the process phrase “to be filed.” This is wording only; it is not an objection to the split or a request to prove GAR here.

## Questions for the author

Which current text is meant by the DivisorClassesOnSurfacesOverFiniteFields consumer entry at README line 1040? No roadmap of that name was returned by the roadmap lookup or found in the supplied main, open-head, board-package and merge-order inventories. Other designs mention the name, but they do not supply the asserted provenance paragraph. Please identify the text so that this consumer claim can be checked.

## Verified sound

The review read all 33 numbered sections, their definitions, theorem clauses, proof routes and Checks, all ten layer dependency paragraphs, the full plan and all three source-manifest records. There was no previous review and no maintainer note to adjudicate. The actual dependency graph is acyclic; the defects above are mathematical and ownership defects that successful graph checks do not detect. No computational algorithm, route-specific prime restriction, copied nonmathematical passage, machine path, or second copy of this roadmap on main was found. The statement GAR_k remains an input: neither the overview nor 8.2 asserts unconditional resolution in positive characteristic.

The pins checked were Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Main was `a47988c64e2e`. The scope and style comparisons included LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII and StableReduction on main. No design file was changed.

### Source verification

All fifteen seeded targets were checked against the named declarations, not against repository descriptions. The OAI26lib files were read at full commit `25d68c071b4859f800ddbe07a3d51f37830104d2`; 42 relevant Lean modules were available as text. It is a formal repository with declaration locators, not a paginated article. The design has no additional locator explicitly marked unverified. Its explicit statement that 1.2(b) is not in that source was respected: that comparison was checked from the pinned SNC definitions and the proposed argument.

In this table, OAI module paths are relative to its `lean/OAI/` directory. RES abbreviates `AlgebraicGeometry/Resolution`, CF abbreviates `RingTheory/CommonField`, and FFR abbreviates `AlgebraicGeometry/FunctionFieldBSD/Resolution`. Line numbers in this table locate the source extractions; the declaration names are the public locators.

| seeded target | text opened and comparison |
| --- | --- |
| 1.2 | OAI26lib RES/Statement.lean, `SimpleNormalCrossingsWithMonomials`, lines 55–67: regular ambient scheme and components, distinct actual components through the point, common affine equations, nonzerodivisor product and all markings on that neighborhood. These agree. The additional comparison with Tau Ceti requires, and the design states, regular Noetherian Y. |
| 3.1 | OAI26lib CF/Span.lean, lines 38–57, `extendSpan`, `Stable`, `ringSpan`, `principalSpan`, `FinitelyGenerated`, `Principal`, `UnitSpan`; CF/Domination.lean, `UnitIn`. Zero is allowed in `Principal`. The local-generator, product and power assertions are checked from the written arguments; the named Span locators themselves primarily supply the definitions. |
| 3.2 | OAI26lib CF/Domination.lean, lines 29–48, `UnitIn`, `DominatedBy`, `LocalizationOf`, `PreservesLocalizations`. The direction of domination is the same. Locality is retained in the localization-at-a-prime assertion. |
| 3.3 | OAI26lib AlgebraicGeometry/Blowup/LocalRings.lean, `IsPoint`, lines 31–35; chart/localization statements at lines 139–195; powers and dominated points at lines 201–209. Nonzero M, nonzero chart denominator, and finite generation for essential finite type are retained. |
| 3.4 | OAI26lib RES/Graded/Basic.lean, `SmoothOff`, `Resolves`, lines 32–42; RingTheory/LocalAlgebra/RegularSmooth.lean, `regular_iff_formallySmooth`, lines 151–152. Perfectness and essential finite type are present in the regular/smooth comparison. The stated theorem is sound; R04 concerns its cusp explanation. |
| 4.2 | OAI26lib CF/RationalExtension.lean, `homogeneousPart`, `iSupIndep_homogeneousPart`, `iSup_homogeneousPart_adjoin`, lines 168, 184 and 217; RES/Atlas/CoxEnvelope.lean, coefficient and polynomial-chart argument, lines 269–328. The general fractional A-module version is justified by the design's coefficient argument, with the repair in R05. Products here are products of A-submodules, whose degree-zero coefficient module is A. |
| 5.2 | OAI26lib RES/Graded/AffineResolution.lean, `affine_resolution`, lines 28–34: perfect k of prime characteristic, finite J, finite-type A, fraction field K, grading and nonzero finite homogeneous a, smoothness off a. The roadmap correctly defines an input at arbitrary k rather than importing an unconditional all-characteristic theorem. R07 corrects the subsequent quantifier commentary. |
| 6.3 | OAI26lib RES/Atlas/CoxSystem.lean, `CoxEnvelope`, lines 49–64; RES/Atlas/CoxEnvelope.lean, `exists_coxEnvelope`, lines 405–410, with its gluing and clearing argument. Containment, distinguished variables, coefficient condition, fraction field, homogeneous nonzero marking and smoothness off it match. The design supplies its characteristic-free proof under perfectness. |
| 7.1 | OAI26lib RES/Atlas/FunctionField.lean, `Realization`, lines 40–56; `Center`, `Center.unique`, `exists_center`, `Center.dominatedBy`, lines 185–224; `Realization.exists_of_separated`, lines 295–298. Finite-type integral separated X and a finite nonempty affine cover are retained; arbitrary local subrings containing a chart receive their k-structure from it. |
| 7.2 | OAI26lib AlgebraicGeometry/IdealSheaf/Gluing.lean, `exists_of_stalks_agree`, lines 137–150; RES/Atlas/IdealSheaves.lean, `exists_marking` and `exists_idealSheaf`, lines 53–54 and 77–79. Agreement is at every point of each overlap. Uniqueness follows from the pinned stalk-order theorem. The nonzero/integral conditions for the marking correspondence are retained. |
| 8.2 | OAI26lib RES/Supported.lean, `supported_log_resolution`, lines 54–70, including `combine_marks` and `integrallyClosed_of_stalk`; RES/Principalization.lean, `exists_principalizing_blowup`, lines 131–141. The finite family of marks, support inclusions and positive powers are retained. The source has positive characteristic; the design's conditional route uses the pinned characteristic-free regularity results instead. |
| 9.2 | OAI26lib FFR/Spec.lean, `Available`, lines 26–31; FFR/Instance.lean, lines 19–48; FFR/Blowup.lean, `projective_of_blowup`, lines 19–21. Integral projective input, nonempty smooth open and dominant strongly projective modification agree. C01 distinguishes the source's universal class from its fixed-field specialization. |
| 10.1 | OAI26lib FFR/Image.lean, `integral_image`, lines 15–21; FFR/Projective.lean, `lift_restrict_iso` and `preserving`, lines 23–31 and 58–66. Also followed the imported stalk-map fact to AlgebraicGeometry/FunctionFieldBSD/CoherentSheaves/FlatMono.lean, `isIso_stalkMap_of_flat_mono`, lines 25–36. Stacks Tag 081I, Lemma 26.16, printed pp. 48–49, explicitly requires quasi-compactness and flat base change. The general image results already exist at the pin: R02. |
| 10.3 | OAI26lib FFR/Relative.lean, `projective_closure`, lines 24–27; `relative_modification`, lines 48–56; `relative_model`, lines 64–70; `smooth_model`, lines 75–81. Quasi-compact flat monomorphism, integral regular X and strong relative projectivity are retained. Smoothness is of Y over k; the design does not erroneously assert smoothness of Y over the arbitrary base B. |
| 10.4 | OAI26lib FFR/Field.lean, `compactify`, `projective_field_model`, `field_model`, lines 18, 34–36 and 52–54; FFR/Compactify.lean, `lift_valuation`, lines 62–64, with the valuation-domain context at line 37. Essential finite type for K and H-quasi-projectivity for X are retained. The image of Spec R, rather than all of X, is used to get an integral scheme. |

Stacks Tags 01VW, 01W8, 01W9, 01WE and 01WF were also read in Definitions 41.1 and 44.1 and Lemmas 44.3, 44.7 and 44.8. They distinguish H-projectivity from projectivity, and give the stated composition and base-change properties. Tag 056B is Lemma 6.7 on the reduced scheme-theoretic image. Jannsen's Definition 4.18 was read in arXiv:0910.2803v2, printed pp. 39–40 (Jan16 lines 1889–1897), including both RS clauses; its nearby Theorem 4.19 uses that resolution hypothesis. The design cites this version's numbering, not an assumed numbering in the published article.

### Computed adversarial pass

Each row records actual values or membership computations. The review also read the general proof routes; these examples test conventions and hypotheses, not a claim that examples prove the general theorems. Unless otherwise specified, k can be either 𝔽₂ or 𝔽₃. All fields are nontrivial, so the zero ring is excluded from field-subring statements; the nilpotent-ring test below is deliberately applied to the general ring statement 4.3.

| statement | instances tried | computed values on the two sides | result | change |
| --- | --- | --- | --- | --- |
| 1.1 monomial ideals and retraction | k[x,y]_(x,y); cusp inclusion into k[t]_(t) | For (x²y³), minimal primes are (x),(y), radical (xy), and factor (xy²) has exponents (1,2). For (xy(x+y)), prime-factor count is 3 but parameter-space dimension is 2. For the cusp, mR=(t²), while dim m/m²=2 downstairs. | Definitions distinguish unit, zero, three branches and nonsplit normalization. | None. |
| 1.2 SNC with markings | D=V(xy), J=(x²y); D=V(xy(x−y)); D=∅ | The first has two components, independent germs (x,y), product xy and marking exponents (2,1). The second has three components but cotangent dimension 2. Empty D gives product 1 and only unit markings. | Both directions of the empty-boundary statement and the component convention survive. | None. |
| 1.3 stalk criterion | I=(x²y³), J=(xy²); wrong J=(x,y) with I=(x) | J·(xy)=I in the first case; support is V(xy). In the second, J needs two generators and cannot divide the principal nonzero ideal (x) in the local domain. | The divisor hypothesis excludes the wrong marked object. | None. |
| 2.1 integral closure and stalk powers | I=(x²,y²); I=(x,y)^n, n=0,1,2 | xy∉I but (xy)²=x²y²∈I². At the origin, the order cutoffs for the second family are 0,1,2; localization of I² and the square of the localized ideal both have generators x⁴,x²y²,y⁴. | Mathematics correct; stalk-power identity already supplied. | R02. |
| 2.2 Rees form and lifting | I=0 and I=(1) on Spec k; I=(x,y) on the plane | Proj Rees(0)=∅ although 0 is principal. Proj Rees((1))=Spec k. In k[x,y]_(x,y), μ(I)=2; in k[x,y/x]_(x,y/x), IT=(x), μ(IT)=1. | The zero-ideal case refutes (c); nonzero examples agree with Cartier lifting. | R01, R02. |
| 2.3 log resolution proposition | cusp; imperfect k=𝔽_p(s), p=3, curve y²=x^p−s | Cusp blow-up is Spec k[t], pulled-back maximal ideal (t²), and m^n consists of orders ≥2n. In the imperfect case the local ring has dimension and embedding dimension 1, but after adjoining s^(1/p) the singular local ring has dimension 1 and embedding dimension 2. | The perfectness and unchanged-open clauses matter. | None. |
| 3.1 spans and principality | M=0; R=k[x], M=span{x,x²+1}; local DVR | R·0=0≠R. x·(−x)+(x²+1)=1, but ax+b(x²+1) is constant only when a=b=0. In k[t]_(t), (t²)^n=(t^(2n)); principality agrees for n=1,2. | Locality, nonzero product and positive exponent safeguards are effective. | None. |
| 3.2 localization and domination | k[x]_(x)⊂k(x); cusp normalization | Contracted maximal ideals are (0) versus (x), so inclusion is not domination. t∉k[t²,t³]_(t²,t³), while t∈k[t]_(t); thus the latter is not localization of the cusp algebra. | Direction agrees with `LocalSubring` order. | None. |
| 3.3 blow-up points | origin of plane, M=span{x,y}; order valuation | A[M/x]=k[x,y/x], and M·R=xR. The chart at x² for M² is again k[x,y/x]. The order valuation has dimension 1 and dominates the chart's dimension-2 local ring, so it fails minimality. | Charts, powers and minimality give different answers for the intended and wrong models. | None. |
| 3.4 resolving | cusp maximal ideal versus (t²) | Charts for a are k[t] and k[t,t⁻¹]; origin ideal becomes (t²). The sole chart for (t²) is the original cusp, with embedding dimension 2>1. At the original local cusp, neither (t²) nor (t³) equals aR. | Resolution claim works; the unqualified local-ring sentence fails. | R04. |
| 4.1 fractional colons | A=k[x,y], M=A+A(x/y); quadric cone | (A:M)=yA and (A:yA)=y⁻¹A, product A. On xz=y², the corresponding colon is (y,z): y(x/y)=x and z(x/y)=y; its local minimal-generator count at the vertex is 2. | Factorial and nonfactorial cases separate. | None. |
| 4.2 multi-Rees grading and generators | M=(x,y), degree 2; M=A=k[x], R=A_(x), g=(1+x)⁻¹ | Degree 2 is (x²,xy,y²)t². In the second example RM=Rg=R, yet g∉M; R[Mt]=R[t]=R[gt]. For empty J the algebra and degree-zero part are A. | Algebra identity correct, membership in the proof false. | R05. |
| 4.3 stable powers and normal charts | (ε)⊂k[ε]/ε²; (x²,y²); (x,y) | For d≥2, (I^(d+1):I)=(ε)≠0=I^d. For (x²,y²), y/x is missing from its chart although its square is present; x^(2d−1)y is missing from I^d although its square is in I^(2d). Also x^(2d+1)∈I^d. | Hypotheses work; the even-exponents explanation fails. | R06. |
| 5.1 gradings | J=∅; (x+y²) in total-degree grading | ℕ^∅ has one degree and P₀=A. In the second case x+y² belongs to the ideal, while its homogeneous component x does not (substitute x=−y²). | Homogeneous generation excludes the wrong ideal, including in characteristics 2 and 3. | None. |
| 5.2 GAR input | K=A=k, a=k, J=∅; plane origin | In the field case I=k gives unit support and cut ideal (1), with zero parameters. At the plane origin I=(x,y) has regular charts k[x,y/x] and k[x/y,y], with pulled-back ideals (x),(y). | Particular instances can be elementary; the universal input is not asserted. | R07. |
| 6.1 atlas and compatibility | ℙ¹ atlas; cusp/normalization pair | k[x]∨k[x⁻¹]=k[x,x⁻¹]; xk[x] and k[x⁻¹] both extend to this ring. At x=1, x is a unit but x⁻¹−1 is not. For the cusp pair the localization lacks t on one side. | Atlas and marking conditions exclude the wrong families. | None. |
| 6.2 total-coordinate system | ℙ¹ with V₀=span{1,x}, V₁=span{1,x⁻¹} | D₀₁=xk[x], F₀₁=x⁻¹k[x], product k[x]; D₀₀=F₀₀=k[x]. Both polar ideals extend to the unit ideal on the overlap. | Colon direction and distinguished indices agree. | None. |
| 6.3 envelope | one chart A=k[x], a=(x); clearing with b′=(x²), d=x | B=A[xt_*][t₀,t₀′], b=(xt₀′)B; after inverting t₀′, b extends to (x). For x^n·1∈(x²), the least n is 2, while after inverting x the extended ideal is the whole ring. | Localization and clearing conditions have the required direction. | R09 concerns the later summary of this object. |
| 6.4 centre formula | same one-chart system, H=B·xt_*, n=1 | D=(x), degree of xt_* is (1,0,0), so the formula gives I=(x²). When xt_* is a unit, H extends to S, and both sides of S·I=S·D²·H are x²S. For H=B, n=0 gives I=D. | The extra factor D and exponent n+1 are necessary and agree. | None. |
| 6.5 lift and descent | R=k[x]_(x), z=xt_*; evaluation at 1 versus 0 | At the prime defined by x=0 and z=t₀=t₀′=1, z,t₀,t₀′ are units and the coefficient intersection is R. At evaluation 0, t₀′ lies in the maximal ideal and is not a unit. The retraction fixes x. | The lift is distinguished from the plausible wrong evaluation. | None. |
| 6.6 integrally closed powers | A=k[x], I=a=xA, threshold N=0 | At d=0 the subspace power is k and A·k=A≠k; the induced ideal is A, whose support is ∅ rather than {0}. At d=max(1,N)=1 the subspace is xA and (xA)^n has ideal (x^n), integrally closed for n≥1. | The stated exponent choice fails; the positive choice works. | R08. |
| 7.1 centres | ℙ¹ and doubled affine line | k[x]_(x) has one centre 0 on ℙ¹. On the doubled line it has two centres, although each chart algebra is k[x]. The fraction field k(x) has the generic centre. | Separatedness excludes the two-centre model. | None. |
| 7.2 gluing and markings | point and two-point divisors on ℙ¹ | Ideals (x) and (1) glue to support {0}; (x) and (x⁻¹) glue to {0,∞}. The pair (x),(x⁻¹−1) has stalks R and m_R at x=1, hence cannot glue. | Stalk agreement is substantive and products match. | R03 concerns placement of the general gluing input. |
| 7.3 blow-up stalk correspondence | plane origin, chart v=y/x | The stalk at x=v=0 is k[x,v]_(x,v), with y=xv and I·R=xR; off x=0 its local ring is the original stalk. The chart fraction field is k(x,y). | Local-ring and scheme descriptions agree; I≠0 is already present here. | Uses R01's repaired criterion. |
| 8.1 principalisation | cusp, I=a=m | Pullback of m is (t²); local ring at t=0 is a DVR; m^n has orders ≥2n, and remains integrally closed after localization. Both centre supports are the cusp point. | All three output clauses are visible. | Depends on repaired 6.6. |
| 8.2 reduction | a=(x,y), b=(x,y²); wrong b=(x) | First product is (x²,xy²,xy,y³) with vanishing set {0}; second is (x²,xy) with vanishing set V(x). In the first product both a and b are factors; in the second the required support inclusion fails. | Combining markings preserves exactly the permitted boundary. | Depends on R01 and R08, no additional defect. |
| 9.1 H-projectivity | identity, empty coordinate set, unbounded disjoint union | Identity factors through ℙ⁰; Proj ℤ with only degree zero is empty. The disjoint union of ℙ^n over disjoint base points is projective in the sheaf sense, but an immersion in one ℙ^N would require n≤N for every n. | H-projectivity is a genuine distinction; it is not Tau Ceti's weaker morphism predicate. | R03 concerns its owner. |
| 9.2 projective modification | smooth X; projective cusp y²z=x³ | For smooth X and U=X, I=O_X and f=id. For the cusp, normalization is ℙ¹, the complement of the cusp is unchanged and the exceptional inverse image is one point. Function fields are k(t) on both sides. | Projectivity, dominance and the specified unchanged open are compatible. | C01 concerns only source attribution. |
| 10.1 flat mono and images | squaring; G_m→A¹; nilpotent thickening | On local rings squaring sends x to t², so t is not in its image despite flatness. Image(G_m→A¹)=A¹, whose fiber at 0 is a point, but the original map's base change is empty. For Spec k[ε]/ε²→itself the identity flat mono gives identical rings, including ε. | Monomorphism and flat base-change hypotheses are essential; reducedness is not silently imposed on (a). | R02 removes existing generic image targets. |
| 10.2 regular locus | cusp normalization and smooth projective X | Cusp regular locus is the complement of its singular point; normalization is an isomorphism there. For smooth X the regular locus is X and the identity supplies the whole cartesian square. | No claim to preserve a singular point. | None. |
| 10.3 relative models | B=ℙ¹_k, S=Spec k(t), X=ℙ¹_{k(t)} | Take Y=ℙ¹_k×ℙ¹_k over the second factor. Y×_B S=ℙ¹_{k(t)}, Y is smooth of dimension 2 over k, and its generic fiber has dimension 1. | The cartesian and smooth-total-space clauses agree without claiming relative smoothness in general. | None. |
| 10.4 field models and valuation lifts | K=k and k(t); cusp; nonreduced X | Models are Spec k and ℙ¹ with generic stalk k(t). The cusp map t↦(t²,t³) lifts through A¹ by t↦t. For X=Spec k[ε]/ε² and a valuation-domain point, ε maps to 0; the lift factors through the smooth closed subscheme Spec k. | Essential finite type and the integral image route fit the full stated scope. | None. |
| 10.5 compactification and RS | A¹, G_m and disconnected smooth affine input | Boundaries in ℙ¹ are respectively {∞} and {0,∞}, with local equations s and x (one parameter at each boundary point). For a finite disjoint union, dimensions and boundary equations are computed componentwise; for empty input the union is empty. | Both RS clauses and the boundary condition remain present. | None. |
| envelope description in scope | ℙ¹ atlas | Degree-zero intersection of its two multi-Rees charts is k[x]∩k[x⁻¹]=k. Thus x∉B and x⁻¹∉B, whereas both are recovered in the relevant distinguished localizations. | “Containing all charts” has the wrong direction. | R09. |

### Pinned interfaces and duplication audit

The following native definitions and declarations were opened, in addition to the precise duplicate witnesses in R02. The distinctions in the last column are material to the mathematical claims.

| interface | pinned file and line | what the opened declaration supplies |
| --- | --- | --- |
| Schemes and ideal sheaves | `Mathlib/AlgebraicGeometry/Scheme.lean`:39; `Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean`:65 | `Scheme` and quasi-coherent `Scheme.IdealSheafData`; neither includes regularity or integrality. These are separate hypotheses in the design. |
| Function field and uniqueness | `Mathlib/AlgebraicGeometry/FunctionField.lean`:41; `Mathlib/AlgebraicGeometry/Morphisms/Separated.lean`:289 | `Scheme.functionField`; `ext_of_isDominant_of_isSeparated` uses a reduced source and separated target. Spec T is integral in 7.1. |
| Local subrings | `Mathlib/RingTheory/LocalRing/LocalSubring.lean`:38,70,77 | The order requires a local inclusion, not just inclusion of carriers. This is precisely domination in 3.2. |
| Formal smoothness | `Mathlib/RingTheory/Smooth/Basic.lean`:69,336,406,481; `Mathlib/RingTheory/Smooth/Field.lean`:54 | `Algebra.FormallySmooth`, `of_split`, `comp`, `of_isLocalization`, `of_perfectField`. The last has an essential-finite-type hypothesis, satisfied by the residue-field uses in 3.4. The split theorem uses a lift to the quotient by the square of the kernel; a genuine algebra retraction supplies that lift. |
| Regularity comparison | `TauCeti/RingTheory/RegularLocalRing/Smooth.lean`:118; `TauCeti/RingTheory/Smooth/Regular.lean`:121 | `TauCeti.formallySmooth_of_isRegularLocalRing` and `TauCeti.IsRegularLocalRing.of_formallySmooth`; essential finite type and residue-field formal smoothness are checked, rather than inferred merely from regularity over an arbitrary base field. |
| Scheme smoothness | `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`:63,98,118; `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`:299 | Regular stalks of smooth schemes, `mem_smoothLocus_of_isRegularLocalRing_stalk`, `smooth_of_isRegularLocalRing_stalk`, and `smoothLocus`. The finite-type and perfect-field hypotheses needed in Layers 8–10 are present. |
| Parameters and SNC | `TauCeti/RingTheory/RegularLocalRing/Basic.lean`:183,226; `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`:74,245; `TauCeti/AlgebraicGeometry/NormalCrossings/Support.lean`:62 | Quotient by a parameter, primality of that parameter, `Scheme.SNCData`, its stalk equations, and `IsSNCSupport`. The empty support alone does not force the ambient scheme regular; 1.2(b) explicitly assumes regular Y. |
| Rees and Artin–Rees | `Mathlib/RingTheory/ReesAlgebra.lean`:38 and `reesAlgebra.fg`; `Mathlib/RingTheory/Filtration.lean`:387 | The Rees subalgebra, its finite-type/Noetherian instances over a Noetherian ring, and `Ideal.exists_pow_inf_eq_pow_smul`. This supplies the finiteness input of 4.3 for general Noetherian rings, including rings with zero divisors. |
| Stalks and gluing | `TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.lean`:94,99,186,208,258,281,400; `TauCeti/AlgebraicGeometry/IdealSheaf/Gluing.lean`:228,248,259 | `stalkIdeal`, affine identification, products, powers, stalk-order test, integral-scheme zero test, comap; `glue`, its restriction and uniqueness. Use this existing gluing machinery for the remaining stalk-to-overlap bridge in 7.2(a). |
| Blow-up universal property | `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`:125,129,187; `Blowup/EffectiveCartier.lean`:90; `Blowup/UniversalProperty.lean`:389 | The native blow-up, Rees-chart pullback, effective Cartier inverse image and unique lift under the effective Cartier hypothesis. Principal zero ideals do not satisfy that hypothesis. |
| Strong projectivity over a ring | `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean`:76,84,89,161; `ProjectiveOver/Coproduct.lean`:41 | `Scheme.IsProjectiveOver`, projective space, closed subschemes, a finite-coordinate closed immersion, and finite disjoint unions. This is distinct from `TauCeti.AlgebraicGeometry.IsProjective` in `AlgebraicGeometry/Morphisms/Projective.lean`:37. |
| Relative constructions | `TauCeti/AlgebraicGeometry/RelativeProj/BaseChange/Basic.lean`:305; `ProjectiveSpectrum/BaseChange.lean`:156; `ProjectiveSpectrum/Segre.lean`:535; `Blowup/Ample.lean`:80 | Relative Proj and Proj base change, closed Segre immersion, and projectivity of the blow-up over a ring in the proper/projective situation used in 9.2. |
| Flat mono and properness | `Mathlib/AlgebraicGeometry/Morphisms/FlatMono.lean`:28; `Mathlib/AlgebraicGeometry/ValuativeCriterion.lean`:331 | `Flat.isIso_of_surjective_of_mono` includes quasi-compactness, supplied for the affine stalk comparison; `IsProper.eq_valuativeCriterion` supplies the valuation-ring extension in 10.4. |

The by-object search distinguished ordinary ideal integral closure from scheme-level gluing, and the total-coordinate envelope from Cox rings of divisor class groups. The fractional colon statement is more general than `IsLocalization.map_colon` in `TauCeti/RingTheory/Localization/Colon.lean`, line 24, which concerns ordinary ideals and a finitely generated denominator ideal. This was not counted as an exact duplicate. Likewise, the weighted blow-up and Nash modification roadmaps do not own the conditional GAR-to-resolution reduction.

The open-head comparisons read NormalizedLinksAndModelFunctions, pull request #4796, `TauCetiRoadmap/NormalizedLinksAndModelFunctions/README.md`, scope lines 1324–1364, and MinimalModelProgramDictionary, pull request #6482, `TauCetiRoadmap/MinimalModelProgramDictionary/README.md`, scope lines 2235–2284. The former owns normalized links, seminorms and model functions; the latter owns birational divisor theory and its class-group Cox constructions, not this atlas envelope. The SchemeAndStackFoundations revisions in #5447, #6898 and #7182 were also compared; supplier citations here were resolved on main, not against an unmerged revision. The scope sections of main's WeightedBlowUps (lines 1564–1612), NashBlowups (lines 1455–1492), and LocalUniformization (from line 1292) were read. No dropped cited id, conflicting change to this roadmap, or dependency on an id existing only in a revision was found.

Overlap check: read NormalizedLinksAndModelFunctions (#4796), MinimalModelProgramDictionary (#6482), SchemeAndStackFoundations (main and #5447/#6898/#7182), LocalUniformization, WeightedBlowUps and NashBlowups; ordinary blow-ups and stalk/image operations belong to Tau Ceti, the combined modification fact to LocalUniformization §3.2, strict normal crossings foundations to SchemeAndStackFoundations/Tau Ceti, and ideal integral closure to IntegralClosureOfIdealsAndReductions and its Part II. R03 assigns the remaining general additions; the atlas envelope and conditional reduction are specific to this roadmap. The results-and-headings closest list contained no additional roadmap.

### Supplier citations and order

Every cross-roadmap item in a numbered section's Needs line is represented below. The ownership comparisons recorded in the plan are included separately in the same table so that an existing section is not mistaken for a contract supplying an addition it does not yet state.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | Yes, main README:68 | Yes | Integral elements over an ideal form the integral-closure ideal, over a commutative ring; covers the affine rings here. |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | Yes, main README:171 | Yes | Localization and both prime/maximal local criteria, with no domain restriction. |
| 4.3 | IntegralClosureOfIdealsAndReductions §1.1 | Yes, main README:68 | Yes | Integral equation definition used for elements over powers. |
| 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | Yes, main README:171 | Yes | Localizes the integrally closed powers to every stalk. |
| 1.2–1.3, plan ownership comparison | SchemeAndStackFoundations §4.17 | Yes, main README:8487 | Existing SNC theory only | Does not supply marked monomials; the design correctly acknowledges the distinction, but placement needs R03. |
| 3.3, plan ownership comparison | LocalUniformization §2.1 | Yes, main README:387 | Valuation-centred local blow-ups only | General submodule blow-up points are the proposed addition. |
| 4.1, plan ownership comparison | IntegralClosureOfIdealsAndReductionsPartII Layer 10 | Yes, main README:982 | Krull-domain background only | No exact fractional-module colon theorem was claimed to exist there. |
| 4.2, plan ownership comparison | IntegralClosureOfIdealsAndReductionsPartII §6.3 | Yes, main README:320 | Integral-closure multi-Rees theorem only | Generic grading and principal-chart form require the additional unit. |
| 4.3, plan ownership comparison | IntegralClosureOfIdealsAndReductionsPartII §6.6 | Yes, main README:434 | Integral-closure filtration stability only | Different from eventual colon equality for ordinary powers. |
| 7.1, plan ownership comparison | LocalUniformization §0.1 | Yes, main README:134 | Domination for valuations only | Local-subring centres and the atlas realisation are additional. |
| 7.2, plan ownership comparison | SchemeAndStackFoundations §0.28 | Yes, main README:2399 | Ideal sheaves and closed quotients | The remaining stalk-gluing bridge must use the existing Tau Ceti gluing API. |
| 9.1, plan ownership comparison | StableReduction §2.5 | Yes, main README:477 | Relative Proj/projectivity, not the H comparison | R03; no reliance on a later roadmap is needed. |
| 10.1, plan ownership comparison | SchemeAndStackFoundations Layer 0 | Yes, main | Foundations, not all claimed additions | Generic image assertions are already Tau Ceti; see R02. |
| Scope comparison | ResolutionOfSingularitiesCharacteristicZero §§6.1, 6.2 | Yes, main README:854,866 | Yes, for characteristic-zero comparison | Projective closure and SNC compactification; not an input used to prove the positive-characteristic implication. |
| Scope comparison | AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 | Yes, main README:298,318 | Yes | Surface resolution and separated threefold resolution in the proper sense; the design does not claim these remove its unrestricted-dimensional input. |
| Scope comparison | LogicAndDefinabilityInNumberTheoryPartII §1.3b | Yes, main README:475 | Yes | Projective resolution of threefolds in its stated positive-characteristic setting. |
| Scope comparison | SchemeAndStackFoundations §4.19 | Yes, main README:8813 | Yes | Alterations, not a birational resolution theorem. |
| Downstream consumer | LogicAndDefinabilityInNumberTheoryPartII, Conventions | Yes, main README:26 | Yes | RS(𝔽₂) is exactly the conjunction of the two Jannsen clauses supplied conditionally by 10.5. |

The two actual roadmap suppliers are on main. The author-assigned general foundations and their unresolved prerequisite placeholders are the ownership defect in R03, despite the absence of a section-graph error. None of the Needs lines introduces an upward or cyclic citation, ambiguous singular-opener list, or prohibited supplier. There are 33 Needs lines for 33 sections. Their layer summaries match the stated graph. The R03 additions will require corresponding supplier citations and another order check once their ownership is corrected.

Dependency-check output:

```text
candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 187 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headline and downstream-use check

The three headline groups come from the opening summary, README lines 7–9: the conditional reduction; the projective-modification consequence; and the regular-locus/model/lifting/compactification consequences. The latter is expanded into 10.2–10.5 rather than left as a colloquial promise. All remain implications with their geometric input visible. The design explicitly plans the propositions and implications at lines 27–32. There is no acceptance-signature file at this design stage, so there are no sorried declarations to probe for padding, no binder-elaboration claim, no imports to reject and no data definition with `sorry` or `set_option` to review. A package-stage signature check is still required; none was simulated by treating plan names as Lean declarations.

Downstream use: GAR_k ⇒ (R)_k, 10 clauses: perfect base and arbitrary common universe → Conventions and 8.2; integral separated finite-type X → 2.3; nonzero a and regularity off its support → 2.3/8.1; finite B and support inclusions → 2.3 and the product in 8.2; GAR input with homogeneous nonzero centre → 5.2/6.3/6.4; compatible descent → 6.5/7.2; centre with the same support → 6.6/8.1; single native blow-up, integral proper source and unchanged dense open → 2.2/7.3 and the pinned blow-up declarations; smooth source and marked SNC boundary → 3.4/1.3/8.2; all positive powers integrally closed → 4.3/6.6/2.1. R01 and R08 repair provider statements; no additional unowned conclusion clause was found.

Downstream use: (R)_k ⇒ (R₀)_k, 7 clauses: perfect k → 9.2; integral projective X and specified nonempty smooth open U → 9.2; centre a=I(X∖U) with a≠0 → Mathlib vanishing ideals and integrality of X; smooth integral Y and isomorphism over U → 2.3; projectivity over k → `Scheme.IdealSheafData.isProjectiveOver_blowup`; H-projectivity of Y→X → graph argument 9.1(d) with X separated; dominance → the nonempty unchanged dense open in 2.2. C01 changes no clause of this implication.

Downstream use: geometric consequences, 10 clauses: regular-locus preservation → 10.1(a)/10.2 and the pinned smooth-locus criterion; projective base B → 10.3; flat quasi-compact monomorphism S→B → 10.3/10.1(b); integral regular H-projective X/S → 10.3; smooth integral total model with the specified cartesian fiber → 10.2/10.3; essentially-finite-type field model and generic flat monomorphism → 10.4(a)/10.1; H-quasi-projective target and valuation-domain point → 10.4(b); smooth H-projective lift → 10.4(b), integral scheme-theoretic image and `IsProper.eq_valuativeCriterion`; SNC compactification under (R)_k → 10.5(a)/1.2/2.3/9.1; Jannsen RS1 for integral proper input and RS2 for arbitrary smooth affine finite-type input → 10.5(b), including finite disjoint unions via `Scheme.IsProjectiveOver.sigma`. The precise RS(𝔽₂) consumer was checked at LogicAndDefinabilityInNumberTheoryPartII, Conventions, line 26.

### Source independence and scope

For wording, the fifteen sampled sections were compared at their locators, together with 1.1, 1.3, 6.2, 6.4 and 6.6; separate comparisons covered 9.1 and 10.1 against Stacks and 10.5 against Jan16. Matching formulas, type signatures and unavoidable lists of hypotheses were distinguished from expressive prose. No passage requiring a copying finding was identified, and there is no copied figure, exercise list or numerical table. No external Lean declaration is reproduced in a `Suggested.lean` file in this design. The OAI26lib repository's LICENSE at the cited commit says Apache License, Version 2.0; this is a read of the licence notice, not an adjudication of future code reuse.

Every one of the 33 numbered sections has an OAI26lib locator block. The additional sources are seven distinct Stacks tags and Jannsen Definition 4.18. For arrangement, the formal source has modules rather than a book table of contents: Layer 1 combines local algebra and scheme normal crossings; Layer 2 combines Statement, Blowup and Supported; Layer 4 combines PolarIdeals, RationalExtension, IdealClosure and NormalCenter; Layers 6–8 separate the envelope, scheme interpretation and reduction. Layer 10 adds the Jannsen boundary consequence absent from `smooth_compactify`. This is not a one-to-one run of source sections. In particular 6.2→6.3→6.4→6.5→6.6→8.1→8.2 and 7.1→7.2→7.3 are explicit mathematical dependency chains, not an unexplained chapter ordering.

Source independence: 23 passage comparisons with 3 sources; no expressive copying found. OAI26lib has the largest share, appearing in 33 of 33 numbered-section locator blocks, with seven Stacks tags and one Jannsen definition cited additionally. The cited module hierarchy and import structure were compared with the layers: independent mathematical organization, with the forced dependency chains described above.

Research link: The targets concern resolution, principalisation and smooth projective models. Jannsen (2016), Definition 4.18 and Theorem 4.19 of arXiv v2, uses the two resolution clauses in the study of Kato homology and higher-dimensional Hasse principles. This connection is supported by the source, not merely the README's motivation.

The publication venue for Jan16 was verified from the publisher's page: [Annals of Mathematics 183 (2016), issue 1, pp. 1–71](https://annals.math.princeton.edu/2016/183-1/p01). That article records the resolution hypotheses; it does not prove the unrestricted-dimensional resolution assertion. The envelope and graded reduction are carried by the unrefereed OpenAI formal collection, which is expressly covered by the maintainers' first scope decision. The subject is algebraic geometry; native scheme, ideal-sheaf, blow-up and regular-local-ring APIs put its lowest layer directly above existing formal mathematics. The brief does not identify the design author's personal name, so no claimed authorship match with OpenAI or Jannsen was inferred.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection carrying the graded input, envelope and reduction. The field is algebraic geometry. Jannsen, Annals of Mathematics 183 (2016), verified at the publisher, supplies the downstream resolution hypotheses and research connection; pinned scheme and blow-up APIs supply the starting point.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; say so in the report). No `Suggested.lean` is part of the design under review, and no Lean command or one-tactic execution was run. Consequently there is no claim of a passing build or of “sorry as the only warning.”
- The external OAI26lib development was read as source text, not built or audited transitively for axioms. The review verifies the stated interfaces and the design's conditional routes, not an unconditional theorem of positive-characteristic resolution.
- The asserted DivisorClassesOnSurfacesOverFiniteFields provenance paragraph could not be opened from any supplied roadmap location; see the question above. It is not used as a supplier in the proof graph.
- The design author's identity was not supplied, preventing a personal-authorship comparison with source authors. No missing legal source text remains: every source requested for this review was obtained through the sources service, and the author's manifest entries were preserved.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- The design author's personal identity is not supplied. The cited source authors are OpenAI, Uwe Jannsen and the Stacks Project authors; any personal-authorship relationship cannot be checked from the available attribution.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0b8af91b68bed1952756d9a3fcd700305bfe3c12", "job": "REV-DESIGN-ResolutionInPositiveCharacteristic", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
