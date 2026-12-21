Verdict: part-ii
Name: ResolutionInPositiveCharacteristicPartIV
Base: ResolutionInPositiveCharacteristic
Owner: none

# Resolution in positive characteristic, Part IV: unitriangular frames over normed rings, bounded series, p-bases with distortion, potent arcs and diagonal data on metric ultrapowers, defect fields, additive presentations and unipotent descent, wound reduction, and Cartier data, with the emptiness of defect fields and the potent-arc theorem as named statements

This target was filed as board issue #40713. It is one part of a seven-part family filed from one formal development, the Lean library of the openai/math repository (OAI26lib, recorded in `sources.toml`). The other parts:

- **ResolutionInPositiveCharacteristic** (Part I, #40622). Design accepted; package in review. Merge order 461. It owns (R)_k, GAR_k and the reduction GAR_k ⇒ (R)_k.
- **ResolutionInPositiveCharacteristicPartII** (#40703; design submitted, #41611). It derives GAR_k from two named statements and owns the family's shared vocabulary (log valuations, Cartier frames of an algebra, formal motions). Its triage plans four supplier additions, two of which this part uses: A-DDR at DerivedDeRhamCohomology §0.27 and A-DVF at DefectOfValuedFields §2.7.
- **ResolutionInPositiveCharacteristicPartIII** (#40707; design submitted, #41610). It proves Part II's first named statement given ONE named statement of its own, its T4 (filed there as §12). The filing here restates T4 as §14(c).
- **ResolutionInPositiveCharacteristicPartV** (#40705; design submitted, #41588). It holds the route of Part II's second named statement and shares nothing with this part.
- **ResolutionInPositiveCharacteristicPartVI** (#40830) and **ResolutionInPositiveCharacteristicPartVII** (#40831): open targets, not yet triaged. Part VII proves this part's two named statements and, from them, Part III's T4. Part VI supplies five statements to Part VII. Both cite this part by filed section and clause.

**Why `part-ii`.** The seven targets are one development cut into parts with named-input interfaces. This part begins the route of Part III's named statement. It states the setting and the lower layers of that route, and two named statements whose proofs are Part VII's. The base is Part I, the family's first part, as for Parts II, III and V.

**Not planned elsewhere.** The searches are listed in the report. Nothing on main, in the open roadmap pull requests, in the board's packages or in either pinned library states any of the following:

- the norm of a unitriangular matrix over a normed ring, or its reduction extended by zero;
- potent arcs, diagonal data or diagonal-stable subfields;
- defect fields, coordinate bases or full residue rank;
- the strict bound that the absence of potent arcs gives;
- anisotropic presentations of a polynomial law, retract subgroups of U_n, or splittings of their characters;
- triangular frame actions, wound stabilisers and wound reduction, descent diagrams, the norm gap or integral ratios;
- Plücker data on word values, monomial grids, or the Cartier data of a coordinate basis.

The library and the tree own several of the objects the filing calls "the collection's packaging" (G4), and these are not stated again.

**No merge.**

- *Parts VI and VII* (#40830, #40831) consume this part and prove its named statements. Their objects (frame ratios under pairs of embeddings, branch distances, additive substitution and decimation, marked embeddings, levels, fixed fields, averaging, rigid bases, the descent) are not here. This part plans none of them, and they restate none of this part's definitions: both filings cite "Part IV §n" for them.
- *Part III* (#40707): this part uses only Part III's T4, as the identification of filed §14(c) (G7). Nothing else is shared.
- *MetricUltraproductsOfNormedRings* (MUNR; package on the board, merge order 508): this part's §4 is built on it. MUNR's own triage left potent arcs, diagonal data and diagonal-stable subfields to this part, and MUNR's design owns the distortion of finite p-bases (G5).
- *NonstandardExtensionsAndTransfer* (#41519), *HyperfiniteLengthCategories* (#41552–#41557) and *PressureLawsAndTaggedPacketsPartV* (#40909): ultrapowers in model theory, nonstandard analysis or algebra, with no norms on fields, no potent arcs and no defect. Neighbours only.
- *Other open targets and designs*: none concerns normed fields of characteristic p, unitriangular groups over normed rings, or additive polynomials.

## Scope

### What this roadmap owns

Final targets T1–T14 correspond to filed §§1–14, so that Parts VI and VII, which cite "Part IV §n(clause)", can be translated (G11).

1. **The normed setting** [§§1–3].
   - Frames: the norm of a unitriangular matrix over a normed commutative ring, its calculus, and reduction to the residue ring [§1].
   - Bounded series with coefficientwise reduction; motions, which are contractive ring maps into bounded series, with their distance from the constants [§2].
   - p-bases with distortion for arbitrary finite families: residue p-bases of spherically complete fields with all radii, the extension theorem in complete fields of finite p-rank, and orthonormal p-bases inside a dense subring [§3].
   - One general orthogonalisation statement taken from the filing's Needs, the shear form (G6).
2. **Potent arcs, metric ultrapowers and diagonal data** [§4]: potent arcs; metric ultrapowers; diagonal data and diagonal-stable subfields; the embedding of a complete field into a metric ultrapower inside a complete algebraically closed field with a diagonal datum; norm approximation by ring maps.
3. **Defect fields** [§§5–6]: the definition and its derived notions (coordinate bases, full residue rank, complete and admissible bases); the comparison of the defect clause with inseparable defect; the one use of the absence of potent arcs, a strict bound for Frobenius-twisted motions [§6].
4. **Additive presentations and unipotent descent** [§§7–10]:
   - anisotropic presentations of polynomial laws by additive polynomials [§7];
   - retract subgroups of U_n and the splitting of their characters [§8];
   - triangular frame actions, wound stabilisers and wound reduction, and unipotent descent [§9];
   - the norm gap and integral ratios [§10].
5. **Cartier data** [§§11–13]: Plücker data on word values [§11]; monomial grids [§12]; the Cartier data of a coordinate basis (renamed, G8), with existence and integral coordinates [§13].
6. **Two named statements** [§14(a), (b)], defined and never asserted: the emptiness of defect fields, and the potent-arc theorem.

### Not in this roadmap

- Part III's named statement (filed §14(c)). It is Part III's T4, imported by name, never defined a second time (G7).
- The routes of the named statements: Part VII's, with Part VI's five statements. They are, as Part VI's filing numbers them, Part VI §5 (no strictly decreasing chain of subfields under a frame gap), §7 (algebraic frames with integral ratio), §12 (the factorisation of a transported frame), §15 (the wound reduction of the data of a Cartier frame) and §16 (the frame ratio criterion). The filed "Routes" paragraph of §14 becomes a prose pointer and creates no edge.
- Everything the filing excludes: the other 22 files of RES/Arcs, RES/Approximation, NA/Saturation/Subfield.lean, the extension theorems of NA/NormedSpace/HahnBanach.lean, and the Lean's facts on defect fields used only by the descent (AR/DefectField.lean:291, 364–467).
- The reduced product and metric ultraproduct themselves, with their norm conditions, saturation, spherical completeness, algebraic closedness, specialisation of polynomial norms, and the distortion of finite p-bases with its transfer. All of these are MUNR's (G4, G5).
- p-bases of rings (Part II's A-DDR, planned at DerivedDeRhamCohomology §0.27) and valuation p-bases (PadicDifferentialEquationsAndRigidCohomology §RD.0.48, with Part II's A-DVF, planned at DefectOfValuedFields §2.7).
- The unitriangular group with its base change (Tau Ceti, through ProfiniteCohomologyPartII §§1.1, 1.3), Tits' lemma and property (W) (AdditivePolynomialsAndWoundUnipotentGroups §§3.6, 5.1), and Hasse–Schmidt derivations (JetSchemesAndArcSpaces §0.2).

### Decisions

- **G1. Not a merge.** See "No merge" above.
- **G2. Not a duplicate.** No roadmap or library declaration owns the objects listed under "Not planned elsewhere". The report lists the searches. The neighbours are named in G4–G7 and under Suppliers.
- **G3. Supply direction.**
  - This part needs MUNR (508) and Part I (461). Through the additions it needs Part II: A-DDR clauses (d) and (f) (DerivedDeRhamCohomology §0.27 as planned) and A-DVF (DefectOfValuedFields §2.7 as planned, comparison only).
  - It needs Part III only for the identification in G7. Place it after Part III all the same, so that a citation of T4 points backwards.
  - Parts VI and VII come after it.
  - Part II's additions are cited by the ids Part II's design fixes. Its triage planned §0.27 and §2.7; check them against Part II's accepted design before citing.
- **G4. Library carriers replace the collection's packaging.** The design states none of these objects again.
  - U_n(R) and U_n(f) are Tau Ceti's `TauCeti.upperUnitriangularGroup` (Fin n) R and `TauCeti.UpperUnitriangularGroup.map`, as ProfiniteCohomologyPartII §§1.1, 1.3 use them. Frames over a subring are the range of the map induced by the inclusion. The collection's own structure (UT/Basic.lean:21) is not restated.
  - B(R) is Tau Ceti's `PowerSeries.HasGaussNorm.subring R 1`. For an ultrametric normed ring it is a normed, ultrametric ring, complete when R is, normed by the supremum of the coefficient norms. The collection's `BoundedSeries` (NA/BoundedSeries/Basic.lean:20) has exactly these hypotheses.
  - Tate series are Mathlib's `PowerSeries.IsRestricted` at radius 1 (RestrictedPowerSeries §0.1). Their isometric inclusion into B(R) is `TauCeti.PowerSeries.HasGaussNorm.isometry_inclusion_isRestrictedSubring`, which RestrictedPowerSeries §7.1 cites.
  - The coefficientwise reduction of integral bounded series into κ_R[[T]] is new; RestrictedPowerSeries §3.3 has only its Tate case, into κ[X].
  - O_R is Tau Ceti's `Subring.unitClosedBall R`, and its open-ball ideal is `TauCeti.unitBallIdeal R`. κ_R is the quotient, which is the residue field for a field.
  - p-independence and p-bases of fields are Tau Ceti's `TauCeti.IsPIndependent` and `TauCeti.IsPBasis` (DerivedDeRhamCohomology §0.23). Extension of p-independent sets is `TauCeti.exists_isPBasis_of_isPIndependent`. For a finite p-basis, [F : F^p] = p^n is `TauCeti.IsPBasis.finrank_fieldRange_frobenius`. The p-rank of a field is the cardinality of a p-basis.
  - Spherical completeness is Tau Ceti's `TauCeti.SphericallyCompleteSpace`. The filed form (§3(c)) is MUNR §5.4's "centre-nested complete for decreasing radii", equivalent to it in ultrametric spaces by MUNR §5.4.
  - "Specialises polynomial norms" (filed §4(a)) is MUNR §6.4's notion: closure for pointwise convergence means approximation on finitely many polynomials at a time. MUNR §6.4 is cited, not redefined; a normed algebra over a field is an isometric embedding.
  - Metric ultrapowers (filed §4(b)) are MUNR's ultrapowers along `Filter.hyperfilter ℕ` (MUNR Layer 3, with the diagonal of §2.4).
  - Potent arcs are infinite-order Hasse–Schmidt derivations over ℤ (JetSchemesAndArcSpaces §0.2) with norm conditions.
  - Filed MUNR numbers map to MUNR's design ids as follows (read from MUNR's design and package):

    | filed | MUNR |
    |---|---|
    | §3, §3(a) | §§2.4, 3.1, 3.4, 3.6 |
    | §6(b) | §5.1 |
    | §7 | §5.3 |
    | §8(a) | §5.5(a) |
    | §8(d) | §5.4 |
    | §9(a) | §6.1 |
    | §10(a) | §6.4(a) |
    | §10(b), (c) | §§6.4(b), 6.5(b), 6.5(d) |

- **G5. Distortion has one owner, MUNR §6.5.**
  - MUNR §6.5 defines the distortion of a finite p-basis. It proves that distortion 1 is the same as being a valuation p-basis (a), that distortion is finite in complete fields (b), and that p-bases transfer to ultraproducts and ultrapowers (c), (d).
  - The filing's addition to PadicDifferentialEquationsAndRigidCohomology §RD.0.48 would make a second owner of that definition. It is dropped.
  - What MUNR lacks is stated here, in §3, as own sections that belong with MUNR Layer 6:
    - the distortion of an arbitrary finite family, defined on its p-span; for a p-basis it is MUNR's, which is a Check;
    - a family of nonzero elements of finite distortion is p-independent; the one-element family (0) shows that "nonzero" is needed;
    - in a complete field every finite p-independent family has finite distortion, by MUNR §6.5(b)'s route applied to the p-span;
    - the extension clause, which is filed §3(ii) itself.
  - That distortion is preserved by a metric ultrapower (filed §4(iii)) is MUNR §6.4(b) (a closed condition on polynomial norms) and §6.5(d).
  - An orthonormal p-basis is a valuation p-basis (§RD.0.48) of elements of norm 1, that is, a p-basis of units with distortion 1 (MUNR §6.5(a)).
- **G6. The shear form of orthogonalisation.**
  - The filing writes it as an addition to PadicFunctionalAnalysis §1.3. That section is the discretely valued case. The spherically complete statements the filing calls "§1.3's pinned library" are Tau Ceti declarations, all present at the pin:
    - `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`;
    - `TauCeti.sphericallyCompleteSpace_of_finiteDimensional`;
    - `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`;
    - `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (the approximate Gram–Schmidt process, with the same initial spans);
    - `TauCeti.IsTOrthogonalFamily.finCons`.

    They are cited as such.
  - The shear form is general: for a complete ultrametric field K, an ultrametric seminormed K-space and C > 1, or C = 1 over a spherically complete K, with a kept initial segment. Its home is PadicFunctionalAnalysis Layer 1.
  - Default: state it as an own section at the end of the consuming layer, saying that it belongs with PadicFunctionalAnalysis Layer 1. The package section check cannot resolve an id of a supplier addition the package itself writes, so an own section is what passes at the package stage. If the maintainers ask for a supplier addition at the design stage, the design cites PadicFunctionalAnalysis's next free Layer 1 id and keeps the unit text in the plan's gaps.
  - Locator: NA/NormedSpace/Basis.lean:168 (the shear relation), 229–261 (the near-orthogonal shear).
- **G7. The named statements.**
  - (a) the emptiness of defect fields and (b) the potent-arc theorem are owned here as propositions, defined over a prime p (T14). They are never asserted; every later use says "given T14(a)" or "given T14(b)". Part VII proves them.
  - Filed §14(c) is Part III's T4, the named statement Part III owns (Part III's triage, G7). It is not defined again here. The README says, in prose, that Part VII derives Part III's T4 from (b).
  - (b) is stated as the Lean has it, with the perfect subfield k with all radii and k(x) dense. The source does not settle whether a form without k holds, for every complete field with value group ℝ_{>0}, finite p-degree and inseparable defect; the design does not claim it. Its relation with DefectOfValuedFields §2.5 (the hypothesis holds exactly when F is not inseparably defectless) is a remark with T5(ii)'s route.
- **G8. One name per object across the family.**
  - Part II owns "Cartier frame" (a p-basis with a denominator, Part II §3). Filed §13's object is something else, so it is renamed: for example "Cartier data of a coordinate basis". The design picks a name not used in Parts II–VII.
  - "Frame" alone means a unitriangular matrix; Parts VI and VII use it so.
  - Filed §2's "motion" is a contractive ring map into bounded series whose constant term is the inclusion. Part II's "formal motion" is a Hasse–Schmidt derivation preserving a model, with costs. Either the design names the normed one distinctly (for example "bounded motion"), or it states the relation once: both are infinite-order Hasse–Schmidt derivations in the sense of JetSchemesAndArcSpaces §0.2.
  - "Orthonormal p-basis" is the norm-one case of "valuation p-basis" (G5). It is not Part II's "orthogonal" (A-DVF, log convention).
  - "p-degree n" of a defect field is the length of its p-basis, which is the p-rank of F.
- **G9. Imported, not proved again.**
  - §3(i) is the case Γ = ℝ of results in DefectOfValuedFields:
    - a spherically complete field of rank one is maximal. Maximality is AxKochenErshov §2.3's criterion (every pseudo-Cauchy sequence has a pseudo-limit). In rank one the values of a pseudo-Cauchy sequence are a well-ordered set of reals, hence countable, so a countable cofinal subsequence gives nested balls with a common point. This short step is stated here; it is not in the tree;
    - maximal fields are defectless (§2.3);
    - for [F : F^p] finite, inseparable defectlessness is [F : F^p] = (Γ : pΓ)·[κ : κ^p] (§2.5).

    With the first step of the filed route (units with p-independent residues have distortion 1, which needs no completeness), this gives (i) for finite p-rank. The infinite case comes from the first step and the defectlessness of F/F^p, which needs no finiteness. The design routes (i) so; the Lean's best-approximation argument is for orientation only.
  - §7(iv) is AdditivePolynomialsAndWoundUnipotentGroups §3.6's descent of zeros of principal parts along every separable extension. A finite p-basis staying p-independent is separability, by A-DDR (f). The filed linear-forms argument is not given as a second route.
  - §1's group and base change are ProfiniteCohomologyPartII's, through Tau Ceti. §9(b) is property (W) of AdditivePolynomialsAndWoundUnipotentGroups §5.1, asked of a stabiliser functor without representability (comparison).
  - §11's minors and Cramer's rule are Mathlib `Matrix.det` and `Matrix.adjugate`. GroebnerGeometry §5.2 and AlgebraicModuliForArithmeticGeometry §1.3 are the comparison for Plücker coordinates.
- **G10. Generality.** The filed statements are already general: every prime p, every n, any ultrametric normed field or ring where the Lean allows it, no dimension bound. Points for the design:
  - (a) The hypothesis "k infinite" in §7(ii)–(iii), §8(ii), §9(v)–(vi) and "κ_K infinite" in §10 is what the routes use (polynomial laws are determined by values only over infinite fields). The design keeps it, and a Check shows where a finite field breaks the route.
  - (b) §4(ii) asks F complete. That is what Part VII uses, and the design keeps it. For a field that is not complete, MUNR §5.2 (dense subgroups) gives the same ultrapower as for its completion; this is a remark, not a target.
  - (c) §3(i) is the case Γ = ℝ of G9's general statement, so no new final target is added. The general statement, a valuation p-basis of a maximal field of finite p-degree made of residue lifts and value-group representatives, is DefectOfValuedFields §§2.3, 2.5 with A-DVF.
  - (d) Universes: where the Lean quantifies over all commutative rings or algebras, or over normed fields L, it does so in the universe of the given fields (§§4(a), 7, 8, 9, 10(ii)). A formal statement must fix a universe. The design keeps the Lean's choice and says so; this is not a restriction of the mathematics.
  - (e) §14(b): see G7.
- **G11. Ids and the translation table.**
  - The design uses `### k.n` ids. It must give a table from every filed § and clause to its id, because Parts VI and VII cite filed ids: "Part IV §9(ii)", "§10(iii)", "§13(i)", "§3(ii)", "§4(iii)", "§14(a)" and others.
  - The simplest choice keeps the filed order: Layer 1 = §§1–6 as 1.1–1.6, Layer 2 = §§7–10 as 2.1–2.4, Layer 3 = §§11–13 as 3.1–3.3, Layer 4 = §14(a), (b) as 4.1, 4.2. Own units go at the end of their consuming layer.
  - The filed layering is consistent with the dependencies (below) and is the filer's, not a source's. Layer 1 is large and mixes normed algebra, ultrapowers and defect fields, so the design may split it, for example into "the normed setting" (§§1–3), "metric ultrapowers and potent arcs" (§4) and "defect fields" (§§5–6). The layers are named by their mathematics, and §14 stays last.
  - Dependencies, from the filed Needs:

    | section | needs |
    |---|---|
    | §1 | — |
    | §2 | — |
    | §3 | — |
    | §4 | §3 |
    | §5 | §§3, 4 |
    | §6 | §§2–5 |
    | §7 | §3 |
    | §8 | §§1, 7 |
    | §9 | §§1, 2, 7, 8 |
    | §10 | §§1, 3, 7, 9 |
    | §11 | §§1, 9 |
    | §12 | §§1, 3 (and G6) |
    | §13 | §§3, 5, 11, 12 |
    | §14 | §§4, 5 |

- **G12. Shared steps with Part VII.**
  - Steps (4)–(5) of §6's route perturb motions along a p-basis of small distortion (NA/BoundedSeries/Perturbation.lean:30, 49).
  - Part VII's filed §1(a) perturbs ring maps along a p-basis of small distortion (FR/Perturbation.lean).
  - The statements differ: one has series values, the other ring values. If this design states its step as a section, Part VII's triage decides whether to cite it. Each statement has one owner.

## Final targets

Conventions:
- p is a prime and "of characteristic p" is Mathlib's `CharP`. A normed ring has `‖xy‖ ≤ ‖x‖‖y‖`; ultrametric is Mathlib's `IsUltrametricDist`.
- O_R, κ_R, x̄, integral, all radii, contractive maps and dist(f, g) are as in the filed Conventions, with the carriers of G4.
- Subfields lie in one ambient normed field Z with the restricted norm.
- U is `Filter.hyperfilter ℕ`.
- Locators are files of OAI26lib at commit 25d68c0, with the abbreviations of the filing: RES, AR, NA, FR, RT, UT. "Checked" means the declaration was read at that line through the sources service.

**T1. Frames and their norm** (filed §1).
- Setting: R is a commutative ring and n ≥ 0; U_n(R) and U_n(f) are as in G4. For R normed, ‖g‖ is the least r ≥ 1 with ‖g_ij‖ ≤ r^(j−i) for all i < j; it is attained, being a maximum of finitely many numbers and 1.
- Statements (as filed):
  - ‖g‖ ≥ 1 and ‖1‖ = 1;
  - ‖U_n(f)g‖ ≤ ‖g‖ for contractive f, with equality for isometric f;
  - ‖g‖ = 1 exactly when g is integral;
  - for ultrametric R: ‖gh‖ ≤ max(‖g‖, ‖h‖), ‖g⁻¹‖ = ‖g‖, and the ratio rules for g/h = gh⁻¹, so log‖g/h‖ is a right-invariant ultrametric pseudodistance;
  - reduction of frames (with non-integral entries sent to 0) is multiplicative on integral frames and onto U_n(κ_R). Its kernel is the frames whose entries above the diagonal have norm < 1. It is compatible with contractive maps, and (gv)‾ = ḡv̄;
  - the same for coefficientwise reduction over B(R).
- Check: over ℝ (not ultrametric), g = e₁₂(1) has ‖g‖ = 1 and ‖g²‖ = 2, so ultrametricity is needed for the product bound.
- Locators, checked: UT/Norm.lean:27 (the norm); UT/Basic.lean:21 (the collection's structure, replaced by Tau Ceti's group); UT/Character.lean:41 (frames over a subring).
- Status: T1.

**T2. Bounded series and motions** (filed §2).
- Definitions: B(R), C, the constant term and Tate series are as in G4. red(f) ∈ κ_R[[T]] is defined for ‖f‖ ≤ 1. A motion of a subfield D in a normed field M ⊇ D is a contractive ring map σ : D → B(M) whose constant term is the inclusion; its distance from the constants is dist(σ, C).
- Statement: dist(σ, C) < 1 implies trivial reduction, that is, red(σ(x)) = x̄ for integral x.
- Locators, checked: NA/BoundedSeries/Basic.lean:20 (the ring; same hypotheses as the Tau Ceti carrier); as filed: TateSubring.lean:89–96, 193–200; CoefficientReduction.lean:33, 394–406; NA/ContractiveHom.lean:24–28; NA/ContractiveHom/Metric.lean:20–44.
- Status: T1.

**T3. p-bases with distortion; spherically complete fields** (filed §3, with G5, G6, G9).
- Let F be an ultrametric normed field of characteristic p and x a finite family. x has distortion ≤ a if ‖c_e^p x^e‖ ≤ a·‖Σ_e′ c_e′^p x^e′‖ for all coefficient families c and all p-monomials x^e. For a p-basis this is MUNR §6.5's distortion.
- Statements:
  - (i) If F is spherically complete with all radii, units of F whose residues form a p-basis of κ_F form an orthonormal p-basis, and p-rank(κ_F) = p-rank(F) in ℕ ∪ {∞}.
  - (ii) If F is complete of finite p-rank, then for every a > b a p-independent family of distortion ≤ b extends to a p-basis of distortion ≤ a by elements of any prescribed dense subset. So F has p-bases of distortion arbitrarily close to 1.
  - (iii) Let F be the closure of the fraction field of a subring R ⊆ F with all radii. If F has a p-basis of length n and κ_F has n p-independent elements, then F has an orthonormal p-basis of length n inside R.
  - (iv) (G5) A finite family of nonzero elements of finite distortion is p-independent.
  - (v) (G5) In a complete F, every finite p-independent family has finite distortion.
  - (vi) (G6) The shear form of orthogonalisation, as an own section that belongs with PadicFunctionalAnalysis Layer 1.
- Checks:
  - in 𝔽_p((t)) with ‖t‖ = 1/2, x = 1 + t is a p-basis whose distortion is at least ‖t‖⁻¹ = 2: take c_0 = 1, c_1 = −1, which gives 1 − x = −t. The p-basis (t) has distortion 1, as (ii) predicts is possible;
  - (iv) fails for the family (0);
  - MUNR §6.5's Check (𝔽_p(t, s) with s ∈ 𝔽_p[[t]] transcendental, p-basis (t, s), infinite distortion) shows that completeness is needed in (v).
- Locators, checked: FR/ResidueBasis.lean:33 (best p-sums), :60 (`isOrthonormalPBasis_spherical`), :96 (`pRank_residue_eq`), :142, :176, :214 (`exists_isOrthonormalPBasis_dense`); FR/AlmostOrthogonal.lean:55 (the eigenvector estimate), :383 (the extension step); FR/Completion.lean:173 (finite distortion of p-independent families).
- Status: (i), (iv), (v) T1; (ii), (iii) T2 (outlines filed); (vi) T1 from the Tau Ceti declarations of G6.

**T4. Potent arcs, metric ultrapowers, diagonals** (filed §4).
- Definitions (source form, except as noted):
  - Potent arcs of radius r from E to an E-algebra Ω, as filed: r > 0; a_0 is the inclusion; ‖a_m(f)‖r^m ≤ ‖f‖; ‖a_m(f)‖r^m → 0; and the supremum of the relative displacement is 1.
  - "Specialises polynomial norms" is MUNR §6.4's notion (G4).
  - "Has a potent extension": some ultrametric normed E-algebra Ω in the universe of E that specialises the polynomial norms of E carries a potent arc from E.
  - Metric ultrapowers are MUNR's (G4).
  - Diagonal data on Z, and diagonal-stable subfields, as filed.
- Statements:
  - (i) Countable intersections of diagonal-stable subfields are diagonal-stable. A diagonal-stable subfield is spherically complete. If a closed ball meets every member of a decreasing sequence of diagonal-stable subfields, it meets their intersection.
  - (ii) For a complete, nontrivially normed, ultrametric F there are, in its universe, a complete, algebraically closed, ultrametric Z, subfields E ⊆ Ω of Z, a diagonal datum on Z and an isometric isomorphism F ≅ E, such that E ⊆ Ω is a metric ultrapower and Ω is diagonal-stable.
  - (iii) Norm approximation by ring maps for a metric ultrapower j : E → Ω, as filed. Hence j specialises polynomial norms (MUNR §6.4(a)) and preserves distortion bounds (MUNR §6.4(b)). For complete E of characteristic p, j carries finite p-bases to p-bases (MUNR §6.5(b), (d)).
- Locators, checked: NA/PotentArc.lean:26 (`SpecializesPolynomialNorms`), :33 (`IsPotentArc`), :44 (`HasPotentExtension`); NA/Saturation/Diagonal.lean:33 (the datum), :101 (`DiagonalStable`), :164–204 (the diagonal filter and its properness); NA/Saturation/Ultrapower.lean:88 (`IsMetricUltrapower`), :126 (`exists_metricUltrapower`), :156 (`HasNormApproximation`); NA/Saturation/PBasis.lean:33.
- Status: (i) T1; (ii) T2 (outline: Z = F̄^U, as in MUNR §6.3(b)); (iii) T1 from MUNR §§3.1, 6.4, 6.5.

**T5. Defect fields** (filed §5).
- Definition (source form, as filed). A defect field of p-degree n in an ultrametric normed field Z consists of:
  - subfields k ⊆ F ⊆ Ω;
  - coordinates t ∈ F^n;
  - a diagonal datum;
  - markers μ_1, …, μ_ρ ∈ O_F;

  subject to:
  - k is perfect with all radii;
  - F is the closure of k(t), and t is a p-basis of F;
  - (defect) κ_F has no n p-independent elements;
  - (no potent arc) F carries no potent arc of radius 1 into F[[T]];
  - F ⊆ Ω is a metric ultrapower and Ω is diagonal-stable;
  - the markers lie in k[t] and their residues form a p-basis of κ_F.

  Derived notions, as filed: k[X], D̂, powered coordinates, coordinate bases, full residue rank, complete and admissible bases.
- Statements:
  - (i) as filed (radii, inclusions, orthonormal p-bases of spherically complete D, t a p-basis of D̂);
  - (ii) for Z of characteristic p: [F : F^p] = p^n and (Γ : pΓ) = 1, and (defect) holds exactly when F, valued by −log‖·‖, is not inseparably defectless (DefectOfValuedFields §§1.1, 2.1, 2.5).
- Check (a candidate for the design to verify or replace):
  - let k be a complete perfect field with value group ℝ and residue field 𝔽_p that is not maximal, for example the completed perfect closure of 𝔽_p(t^r : r ∈ ℝ) with the t-adic norm;
  - let s, in a Hahn field over 𝔽_p, be a pseudo-limit of a pseudo-Cauchy sequence of k of transcendental type with no pseudo-limit in k, such as the partial sums of Σ_m t^(1−1/m);
  - then k(s) is immediate over k, and so is its closure F. So κ_F = 𝔽_p has no p-independent element, while [F : F^p] = p if s is a p-basis of F;
  - so (defect) holds with n = 1, matching DefectOfValuedFields §2.5's 𝔽_p(t, s) example.
- Locators, checked: AR/DefectField.lean:39–63 (`DefectField`), 77–119 (the derived notions); as filed: 180, 205–261, 301–341.
- Status: T1.

**T6. The strict bound from the absence of potent arcs** (filed §6).
- Hypotheses: Z complete, algebraically closed, ultrametric, of characteristic p; a defect field of p-degree n in Z; a complete L with F ⊆ L ⊆ Ω; an orthonormal p-basis b of L of length n; e ≥ 0; and a ring map σ : L → B(L) such that:
  - ‖σ(x)‖ ≤ ‖x‖^(p^e) and the constant term of σ(x) is x^(p^e);
  - σ(t_i) is Tate;
  - red(σ(μ_j)) is the constant (μ̄_j)^(p^e);
  - each red(σ(b_i)) is a Frobenius-twisted series over κ_L.
- Conclusion: every σ(x) is Tate, and some 0 < c < 1 has ‖σ(x) − C(x^(p^e))‖ ≤ c‖x‖^(p^e).
- Locators, checked: AR/StrictDisplacement.lean:611 (`exists_strict_bound_of_frobenius_twist`; hypotheses as filed), :369 (where the absence of potent arcs is used), :216, :320, :494.
- Status: T2, source form (the filed outline; G12 for its perturbation steps).

**T7. Additive polynomials and anisotropic presentations** (filed §7).
- Definitions and statements (i)–(iv) as filed. (iv) is derived from AdditivePolynomialsAndWoundUnipotentGroups §3.6 with A-DDR (f) (G9).
- Locators, checked: RT/AnisotropicPresentation.lean:43 (anisotropic leading terms), :93 (i), :154 (ii), :417 (`Presents`), :613 (`exists_anisotropicPresentation`), :685 (iv).
- Status: (i), (ii) T1; (iii) T2, source form; (iv) T1 from AdditivePolynomialsAndWoundUnipotentGroups §3.6.

**T8. Retract subgroups and characters** (filed §8, source form).
- Statements (i), (ii) as filed.
- Locators, checked: UT/Character.lean:61 (`RetractSubgroup`), :135 (splittings), :174 (kernels), :341 (`exists_splitting`).
- Status: (i) T1; (ii) T2.

**T9. Frame actions, wound reduction, unipotent descent** (filed §9).
- Definitions (a)–(d) and statements (i)–(vi) as filed. (b) is compared with property (W) (AdditivePolynomialsAndWoundUnipotentGroups §5.1).
- Locators, checked: AR/FrameAction.lean:39 (`FrameAction`), :92 (`WoundStabilizer`), :232 (the degree); AR/UnipotentDescent.lean:119 (`DescentDiagram`), :262 (`descendsModuloConstants`), :272 (vi), :319 (closure under additive roots).
- Status: definitions source form; (i)–(iv) T1; (v) T2; (vi) T1 from (v).

**T10. The norm gap and integral ratios** (filed §10).
- Statements (i)–(iii) as filed, for K ultrametric of characteristic p with infinite residue field.
- Locators, checked: AR/WoundReduction.lean:288 (`exists_norm_gap_of_residue_pBasis`), :340 (`exists_norm_gap`), :498 (`exists_integral_ratio`); AR/CoarseReduction.lean as filed.
- Status: (i) T1 from T7, T9; (ii), (iii) T2.

**T11. Plücker data** (filed §11, source form).
- Statements (i), (ii) as filed.
- Locators, checked: AR/Plucker.lean:36 (words), :404 (`exists_integral_coordinates`).
- Status: (i) T1; (ii) T2.

**T12. Monomial grids** (filed §12, source form).
- Statements (i)–(v) as filed.
- Locators, checked: AR/MonomialGrid.lean:48 (`MonomialGrid`), :343 (`exists_cartier_denominator`), :450 (iv), :576 (`exists_orthonormal_frame`).
- Status: (i)–(iv) T2; (v) T1 given T3(vi).

**T13. Cartier data of a coordinate basis** (filed §13, renamed, G8).
- Let Z be complete of characteristic p and (X; D) a complete coordinate basis of a defect field.
- Statements:
  - (i) for every finite T ⊆ k[t] there are Cartier data whose original vectors cover T;
  - (ii) in Cartier data, integral vectors of the span V have integral coordinates in the orthonormal basis Y.
- Locators as filed, NOT read: AR/CartierFrame.lean:45–82, 131–135, 153–318 (`exists_cover_of_finite` at :259). The sources service refused the file ("unrecognised file").
- Status: (i) T1 from T3(iii), T5(i), T11(ii), T12; (ii) T1.

**T14. The named statements** (filed §14(a), (b); owned here, never asserted).
- (a) DE_p: for every n and every complete, algebraically closed, ultrametric normed field Z of characteristic p, there is no defect field of p-degree n in Z. Locator, checked: AR/BasisDescent.lean:398 (`DefectField.isEmpty`).
- (b) PA_p. Let F be a complete ultrametric normed field of characteristic p, k ⊆ F a perfect subfield with all radii, and x ∈ F^n a p-basis with k(x) dense in F. If κ_F has no n p-independent elements, then some ring map F → F[[T]] is a potent arc of radius 1. Locator, checked: AR/RationalPotency.lean:67 (`exists_potent_arc_of_residue_rank_lt`; hypotheses as filed).
- (c) Not stated: it is Part III's T4 (G7).
- Status: named statements. Their routes are Part VII's (with Part VI), as the filing says. The source records them as proved in the collection's Lean development; that is a fact about the source, not a status here.

**Suggested.lean.** It holds the headlines only:
- T3(ii);
- T4(ii);
- T5(ii);
- T6;
- T7(iii);
- T9(v);
- T10(ii), (iii);
- T13(i);
- the two propositions of T14, as `Prop`-valued definitions with no theorem asserting them.

It uses the carriers of G4 and imports MUNR's Suggested.lean once MUNR is on main.

## Suppliers

Merge-order positions are those of board/merge-order/ORDER.txt. "On main" without a number means the roadmap is on main and not listed in ORDER.

- **MetricUltraproductsOfNormedRings** (508; package on the board, not yet on main or in an open roadmap pull request). It must precede this part. Used: §§2.4, 3.1, 3.4, 3.6, 5.1, 5.3, 5.4, 5.5, 6.1, 6.3, 6.4, 6.5 (G4 table, G5). Through it, LengthSpacesAndPointedLimitsDictionary §1.7 (open PR #6314, 506).
- **ResolutionInPositiveCharacteristic** (Part I, 461): its Conventions (status words, "given" for named statements).
- **ResolutionInPositiveCharacteristicPartII** (not yet placed): its additions A-DDR (clauses (d), (f)) and A-DVF, at the ids its design fixes (G3).
- **ResolutionInPositiveCharacteristicPartIII** (not yet placed): T4, for the identification of filed §14(c) (G7).
- **DefectOfValuedFields** (454): §§1.1, 2.1, 2.3, 2.5, and A-DVF, for T3(i) (G9) and T5(ii).
- **AxKochenErshov** (on main): §2.3 (maximal fields and pseudo-Cauchy sequences), for G9.
- **PadicDifferentialEquationsAndRigidCohomology** (142): §RD.0.48 (valuation p-bases).
- **DerivedDeRhamCohomology** (33): §0.23 (p-bases of fields), and A-DDR.
- **ProfiniteCohomologyPartII** (450): §§1.1, 1.3 (unitriangular group, base change).
- **RestrictedPowerSeries** (on main): §§0.1, 1.1, 3.3, 7.1 (Tate series, Gauss norms, reduction, the bounded-series algebra).
- **AdditivePolynomialsAndWoundUnipotentGroups** (206): §§1.1, 3.6 (Tits' lemma, descent of zeros), 5.1 (property (W)), 6.5, 9.1 (comparison for dominance of principal terms).
- **JetSchemesAndArcSpaces** (on main): §0.2 (Hasse–Schmidt derivations).
- **PadicFunctionalAnalysis** (on main): §1.3 (comparison) and Layer 1 as the home of the shear form (G6).
- **GroebnerGeometry** §5.2 (on main) and **AlgebraicModuliForArithmeticGeometry** §1.3 (45): comparison for Plücker coordinates.
- **Tau Ceti** (all found at the pin):
  - unitriangular groups: `TauCeti.upperUnitriangularGroup`, `TauCeti.UpperUnitriangularGroup.map`;
  - bounded and Tate series: `PowerSeries.HasGaussNorm.subring`, `TauCeti.PowerSeries.HasGaussNorm.isometry_inclusion_isRestrictedSubring`;
  - unit balls: `Subring.unitClosedBall`, `TauCeti.unitBallIdeal`;
  - p-bases: `TauCeti.IsPIndependent`, `TauCeti.IsPBasis`, `TauCeti.exists_isPBasis_of_isPIndependent`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius`;
  - spherical completeness: `TauCeti.SphericallyCompleteSpace`;
  - the orthogonalisation declarations of G6.
- **Mathlib:**
  - `PowerSeries`, `PowerSeries.IsRestricted`, `MvPolynomial`;
  - `Filter.hyperfilter`, `Ultrafilter`;
  - `spectralNorm.normedField`, `AlgebraicClosure`, `IsAlgClosed`;
  - `PerfectRing`, `CharP`, `frobenius`;
  - `Matrix.det`, `Matrix.adjugate`, `IsUltrametricDist`.

## Consumers

- **ResolutionInPositiveCharacteristicPartVI** (#40830). It cites filed §§1–3, 5, 6, 9–11, 13 and §14, by clause: §1(b), §2, §3(i), §9(ii), (iv), (b), (d), §10(i)–(iii), §13(ii) and others. Its frame ratio criterion uses T6. Its triage translates through the table of G11.
- **ResolutionInPositiveCharacteristicPartVII** (#40831). It cites filed §§1–6, 9–11, 13 and §14(a)–(c), and "§3's addition to PDERC §RD.0.48". That addition is MUNR §6.5 together with T3(iv)–(v) and T3(ii) after G5. Its §§12, 13 prove T14(a), (b), and its §18 proves Part III's T4 from T14(b).
- **ResolutionInPositiveCharacteristicPartIII**, **PartII** and **Part I**, indirectly: the route of Part III's T4 begins here.
- General statements other roadmaps may reuse: T1 (the frame norm calculus), T3(ii) and (iv)–(vi), T4(i)–(ii) and T7(i)–(iii). None is cited now.

## Sources

- **OAI26lib.** The formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0 (the update of December 19, 2026, which adds family 386).
  - Apache-2.0, on the publisher's own repository (author-page), certified. It is recorded in `sources.toml` under the key Parts I, III and V use.
  - It is machine-written and not refereed. It was read as text through the sources service; nothing was built or run.
  - Read at that commit:
    - Arcs/{DefectField, BasisDescent, RationalPotency, StrictDisplacement, FrameAction, UnipotentDescent, WoundReduction, Plucker, MonomialGrid};
    - NA/{PotentArc, Saturation/Diagonal, Saturation/Ultrapower, Saturation/PBasis, BoundedSeries/Basic, NormedSpace/Basis};
    - FR/{ResidueBasis, AlmostOrthogonal, Completion};
    - RT/AnisotropicPresentation;
    - UT/{Basic, Norm, Character}.

    Every declaration line checked in these files agrees with the filing.
  - Arcs/CartierFrame.lean was refused by the service as an unrecognised file, as two files were in Part III's triage. T13's locators stand as filed and unverified.
  - No manuscript of the collection states this material; the filing says it is described only in docstrings.
- **Roadmaps of the tree and the board** (no texts needed): MUNR's design and package, Parts I–III's triage and design files, Parts VI and VII's filings, and the supplier sections above, read on main for this triage.
- No book or paper is cited in the filing. Background facts are cited at their homes in the tree (DefectOfValuedFields, AxKochenErshov, AdditivePolynomialsAndWoundUnipotentGroups, PadicDifferentialEquationsAndRigidCohomology), which carry their own sources.

No source is paywalled or missing, and no references request is filed. If the design needs AR/CartierFrame.lean and the service still refuses it, the design files the request.

## Risks

- **The source.**
  - The only source is an unrefereed, machine-written Lean library that was not built here.
  - The route this part begins is a step of a claimed proof of resolution of singularities in positive characteristic in all dimensions, which is not known in the published literature. No route here can be checked against a paper.
  - Most definitions are in source form, with no literature: diagonal data, defect fields, retract subgroups, wound reduction, Plücker data on word values, monomial grids, Cartier data.
  - Many statements are T2 with outline routes only: T3(ii)–(iii), T4(ii), T6, T7(iii), T8(ii), T9(v), T10(ii)–(iii), T11(ii) and T12. The design must write the outlines as mathematics in its own words, with Checks wherever it can. T6 and T10(ii)–(iii) are the deepest.
- **MUNR is not on main.** Its package is done on the board (merge order 508). This part cannot be ported before it. If MUNR's port renumbers its sections, the G4 table moves.
- **Part II's additions are planned, not delivered.** A-DDR (d), (f) and A-DVF are cited at planned ids. The package section check reports such ids as unresolved until Part II is ported. Part I's design review rounds looped on undelivered additions. G6's own-section default avoids one more such loop for the shear form.
- **Naming across the family (G8).** "Cartier frame" and "motion" would each have two meanings if the design kept the filed words. Parts VI and VII use the filed words, so their triages must follow the renaming.
- **Statability in Suggested.lean.** Some objects are heavy to state:
  - frame actions and retract subgroups are families of maps natural in every commutative ring or algebra of one universe;
  - a defect field is a structure with many fields over subfields of Z;
  - diagonal data quantify over filters on ℕ → ℕ.

  All are statable at the pin, with Mathlib `CommRingCat` or explicit universe-quantified families. Suggested.lean should hold only the headlines listed above and the definitions they need.
- **Size.** Fourteen dense sections and two own units. Layer 1 alone has six sections. G11 allows a split.
