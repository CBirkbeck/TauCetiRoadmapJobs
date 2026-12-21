Verdict: part-ii
Name: ResolutionInPositiveCharacteristicPartVI
Base: ResolutionInPositiveCharacteristic
Owner: none

# Resolution in positive characteristic, Part VI: frame ratios under pairs of embeddings, additive substitutions and the factorisation of transported frames, and the frame ratio criterion

This target was filed as board issue #40830. It is one part of a seven-part family filed from one formal development, the Lean library of the openai/math repository (OAI26lib, recorded in `sources.toml`). The other parts:

- **ResolutionInPositiveCharacteristic** (Part I). Accepted; open content pull request #7690 (draft); merge order 461. Its preamble fixes the status words (T1, T2, "given").
- **ResolutionInPositiveCharacteristicPartII** (design submitted, #41611). It owns the family's shared vocabulary and four supplier additions. Two of them are used here: *p-bases of rings*, DerivedDeRhamCohomology §0.27, clauses (d) (lifting along a p-basis) and (f) (p-rank in algebraic extensions). The filing calls these "Part II's addition to DerivedDeRhamCohomology §0.23 (d), (f)".
- **ResolutionInPositiveCharacteristicPartIII** (design submitted, #41610). Not used here.
- **ResolutionInPositiveCharacteristicPartIV** (triaged `part-ii`; design #41817 open, not yet written). Its setting is used throughout: frames and their norm, bounded series and motions, p-bases with distortion, defect fields and coordinate bases, the strict bound, frame actions and wound reduction, the norm gap, Plücker data and Cartier data. Its §14 lists five statements whose routes pass through this part.
- **ResolutionInPositiveCharacteristicPartV** (accepted; merge order 494). Not used here.
- **ResolutionInPositiveCharacteristicPartVII** (#40831, open target, not triaged). It proves Part IV's two named statements and Part III's named input. It takes this part's five owed statements as given, citing them as (VI.1) = §15, (VI.2) = §16, (VI.3) = §12, (VI.4) = §7(ii), (iii) and (VI.5) = §5.

**Why `part-ii`.** The seven targets are one development, cut into parts with named-statement interfaces. This part continues Part IV in the same direction: it supplies five statements that the routes of Part IV §14 need, and Part VII uses them. As for Parts II–V, the base is Part I, the family's first part.

**Not planned elsewhere.** Nothing on main, in the open roadmap pull requests, in the board's packages or in either pinned library states any of the following:

- branch distances or separated branches of a frame;
- perturbation bounds;
- frame gaps excluding descending chains of subfields;
- confinement;
- algebraic frames with integral ratio;
- additive substitutions with their twisted maps, coordinates, polynomial rings and Tate rings;
- polynomial translation ratios, formal additive homomorphisms of U_n, decimation splittings or jet cancellation;
- approximate additive relations and sparse rescalings;
- the factorisation of a transported frame;
- steps, Tate subrings at p, formal squares and the Newton step;
- moving ratios, the wound reduction of Cartier data, or the frame ratio criterion.

The report lists the searches. The general ingredients the routes take from known mathematics are not new and are not planned here. They are imported where they live (Suppliers) or written as five general additions to their homes (G6).

**No merge.**

- *Part IV* (DESIGN-ResolutionInPositiveCharacteristicPartIV, #41817). Its triage excludes exactly this material: "frame ratios under pairs of embeddings, branch distances, additive substitution and decimation … are not here". This part defines none of Part IV's objects and cites them as "Part IV §n". The two plan different theories joined by an interface of five statements.
- *Part VII* (TARGET-ResolutionInPositiveCharacteristicPartVII, #40831). It consumes §§5, 7, 12, 15, 16 and restates none of them. Its own objects (marked embeddings, levels, fixed fields, traces, averaging, Frobenius towers, oscillation, rigid bases, Gauss cylinders, potent extensions of function fields) are not here. Merging would give one roadmap of 35 sections with two independent strands; the filed split is the supply order.
- *One statement is shared in substance with Part VII* (G7): perturbing a ring map along a p-basis of small distortion. Part VII files it as its §1(a); this part's routes use it in §4(ii) and §13(ii). G7 gives it a single owner. This is not a reason to merge.
- *Other open targets and designs.* None concerns normed fields of characteristic p, unitriangular frames over normed rings, ultrametric tensor products, Berkovich spectra, or additive polynomials:
  - NonstandardExtensionsAndTransfer (#41519) and the HyperfiniteLengthCategories parts (#41552–#41557) treat ultrapowers without norms on fields;
  - ValuationsOfOrderedFields (#41518) treats ordered fields;
  - the dictionaries (#41462–#41469) are unrelated.

## Scope

### What this roadmap owns

Final targets T1–T16 correspond one to one to filed §§1–16, so that Part VII's citations translate (G10). The layering is the filing's. Every section's needs point to earlier sections (the dependency table is in G10), so the order is forced as filed.

1. **Ratios of frames under pairs of embeddings** (Layer 1, filed §§1–7).
   - Superdiagonal approximation of frames by frames over subrings [§1].
   - The ultrametric tensor, pushout and spectrum facts the routes need [§2]. This section holds the one new statement, (iv) second clause: completion creates no idempotents in characteristic p. The rest of §2 is cited from its homes and from the additions of G6.
   - Branch distances: finiteness and descent of branches, a continuous branch distance on the spectrum, separable tests [§3].
   - Perturbation bounds and frame ratios under pairs of embeddings agreeing on a subfield [§4].
   - **Owed**: a frame gap excludes strictly decreasing chains of subfields [§5].
   - Confinement and additive roots [§6].
   - **Owed**: algebraic frames with integral ratio [§7].
   - Possibly the perturbation lemma along p-bases of small distortion, as an own section placed before §4 (G7).
2. **Additive substitutions and the factorisation of transported frames** (Layer 2, filed §§8–12).
   - Additive substitutions with their twisted maps, coordinates, polynomial rings and Tate rings, and reduction [§8].
   - Decimation and jet cancellation for frames over k[[T]] with polynomial translation ratio [§9].
   - Polynomial factors [§10].
   - Approximate additive relations and polynomial reduction [§11].
   - **Owed**: the factorisation of a transported frame [§12].
3. **Moving ratios and the frame ratio criterion** (Layer 3, filed §§13–16).
   - Steps, Tate subrings at p, formal squares and the Newton step [§13].
   - Moving ratios of a Cartier frame and their two closure statements [§14].
   - **Owed**: the data of a Cartier frame have wound reduction [§15].
   - **Owed**: the frame ratio criterion [§16].
4. **Five general additions to suppliers** (G6), at the ends of supplier layers:
   - A-PCII: superdiagonal quotients over a multiplicatively closed subgroup;
   - A-ASII: the cross norm and isometric tensor products over any nonarchimedean field;
   - A-TBA: nonarchimedean contractive pushouts;
   - A-SSF: idempotents of S ⊗_K T and geometric connectedness;
   - A-DVF: henselianity of relatively separably closed subfields and of their closures.

### Not in this roadmap

- The named statements of Part IV §14 and their routes. Those routes are Part VII's. Nothing here asserts Part IV §14(a), (b) or Part III's named input.
- Everything Part IV owns: frames and the frame norm, reduction of frames, bounded series B(R), constants C, Tate series, motions and trivial reduction, p-bases with distortion and orthonormal p-bases, defect fields and coordinate bases, the strict bound (Part IV §6), frame actions, wound stabilisers and wound reduction, the norm gap and integral ratios, Plücker data, and the Cartier data of a coordinate basis.
- What the suppliers own:
  - the product seminorm (AdicSpacesPartII §R0.5; Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm`);
  - Berkovich spectra, compactness, spectral points, amalgamation, ℓ¹ pushouts and idempotents of clopen sets (TropicalAndBerkovichArithmetic §§0.1–0.25);
  - completed algebraic closures (PadicDifferentialEquationsAndRigidCohomology §RD.0.33);
  - metric ultraproducts (MetricUltraproductsOfNormedRings);
  - additive polynomials and Russell's ring k[[F]] (AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 1.5, 1.6);
  - coefficient decimation of Laurent series (ClassicalArithmeticCompletion §2.10, G8);
  - p-bases of rings (Part II's addition at DerivedDeRhamCohomology §0.27).
- The files of the collection's Arcs folder outside filed §§1–16 and Part IV, and the lemmas the filed routes take "by statement". Each of these is either a cited statement (named in the route) or Part VII's.

### Decisions

- **G1. Not a merge.** See "No merge" above.

- **G2. Not a duplicate.** No roadmap or library declaration owns the objects listed under "Not planned elsewhere"; the report lists the searches. The closest neighbours are comparisons:
  - ClassicalArithmeticCompletion §2.10 (the Cartier operator Λ_r on Laurent series is coefficient decimation; dec_t in §9 is Λ_0 with q = p^t, entrywise);
  - GroupSchemesOverABase §4.7 (the largest étale subalgebra and π₀ for schemes of finite type, the finite-type case of A-SSF);
  - Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm_tmul` (the cross norm over a complete, nontrivially normed field, the case of A-ASII the library already has);
  - Tau Ceti `TauCeti.UpperUnitriangularGroup.adjacentHom` and `superdiagonalSubgroup` (the case S = 0 of A-PCII).

- **G3. Supply direction and placement.**
  - This part needs:
    - Part I (461), for its conventions;
    - Part II, for DerivedDeRhamCohomology §0.27 (d), (f);
    - Part IV, throughout;
    - MetricUltraproductsOfNormedRings (510; open content pull request #7675, draft);
    - the suppliers listed below, all earlier or on main.
  - Part VII needs this part.
  - So the merge order must place this part after Parts II and IV and after MUNR, and before Part VII. Parts II, III, IV and VII are not yet in ORDER.txt.
  - This part does not need Part III or Part V.

- **G4. Translating the filed citations.** The filing cites three bodies of work by numberings that are not their final ids. The design translates them before checking sections.
  - *Part IV.* The filing cites filed ids such as §1(b), §2, §3(i), §5, §6, §9(ii), (iv), (b), (d), §10(i)–(iii), §11, §13(ii). Part IV's triage (its G11) fixes the translation once its design is written. Its default keeps the filed order:

    | filed Part IV | default id |
    |---|---|
    | §§1–6 | 1.1–1.6 |
    | §§7–10 | 2.1–2.4 |
    | §§11–13 | 3.1–3.3 |
    | §14(a), (b) | 4.1, 4.2 |

    Part IV may split its Layer 1. The design reads Part IV's accepted design (or, if it is not accepted, its submitted one) and uses those ids. Part IV renames filed "Cartier frame" (its §13) because Part II owns that name (Part IV G8); this part follows the renaming everywhere (§§13–16).
  - *Part II's addition.* "DerivedDeRhamCohomology §0.23 (d)" and "(f)" are clauses (d) and (f) of *p-bases of rings*, which Part II's design adds as DerivedDeRhamCohomology §0.27.
  - *MetricUltraproductsOfNormedRings.* The filing's §4(i) route cites MUNR by the numbering of MUNR's filing. These map to MUNR's design ids, read from its package:

    | filed MUNR | MUNR id | content |
    |---|---|---|
    | §3(a) | 3.1, with 1.5 | norms and distances as limits along U; maps induced by uniform families |
    | §3(b) | 2.4 | contractive homomorphisms into ultraproducts; the diagonal |
    | §4(a) | 2.5 | properties along every filter (‖1‖ ≤ 1, ultrametric inequality) |
    | §4(d) | 3.4 | ultraproducts of normed fields; characteristic |
    | §8(a) | 5.5(a) | completeness along countably incomplete filters |

    The first row and the last agree with Part IV's G4 table.
  - *PadicFunctionalAnalysis §1.3 "with the statements of its pinned library".* §1.3 is the discretely valued case. As Part IV G6 decided, the spherically complete statements are cited as Tau Ceti declarations: `TauCeti.sphericallyCompleteSpace_of_finiteDimensional` and `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, through Part IV §3.

- **G5. Names.** This part follows Part IV G8:
  - "frame" is a unitriangular matrix;
  - Part IV's Cartier data replace filed "Cartier frame";
  - "motion" is Part IV's normed motion (named distinctly from Part II's formal motions, or related to them once, as Part IV decides).

  The filing's new names are kept unless the design finds a collision in Parts I–VII: branch, separated branches, perturbation bound, confined, common p-basis, additive substitution (twist, cover, twisted map α_A, coordinate y_A, polynomial ring P_A, Tate ring T_A), polynomial translation ratio, formal additive homomorphism, decimation dec_t, jet count J, degree bound Λ, approximate additive relation, sparse rescalings, step, Tate subring at p, formal square, moving ratio. "Moving ratio" is the filing's name for the Lean's `Motion` structure; that renaming avoids a clash with Part IV's motions.

- **G6. Five general additions to suppliers.** Each is general and active on main, so at the design stage it is a planned supplier section with the full unit text in the plan's gaps. *Needs:* lines name "<Supplier> Layer k (<title>, the section this roadmap adds at the end of that layer)", and other places use the exact id. Ids were checked on main and at the heads of open pull requests on 2026-12-21; the design rechecks them, counting bold-labelled sections too.
  - **A-PCII** → ProfiniteCohomologyPartII §1.7 (end of Layer 1; Layer 1 ends at §1.6 and no open pull request changes it). It generalises §1.3 from S = 0. Content as filed: for an additive subgroup S ⊆ R closed under multiplication, the frames with entries in S at distances 1, …, d − 1 form a subgroup G_d(S). On it, g ↦ (g_(i,i+d) mod S)_i is a surjective homomorphism onto (R/S)^(n+1−d) with kernel G_(d+1)(S). Filed §1(i) is its unital case.
  - **A-ASII** → AdicSpacesPartII §R0.24 (end of Layer R0: main ends at §R0.22, and open pull request #4629 adds §R0.23). It generalises the cross-norm statement of §R0.18 (*banach-completed-tensor-field-exactness* (a)), which asks for a complete, nontrivially valued K and complete spaces. Content: over every nonarchimedean normed field K (not necessarily complete, trivially valued allowed), the product seminorm on V ⊗_K W of ultrametric seminormed K-spaces is a cross norm, and f ⊗ g is isometric for isometric injections f, g. If K is complete and V, W are normed, it is a norm. The route is the filing's projection lemma. TropicalAndBerkovichArithmetic §0.17a already cites §R0.18 for this range.
  - **A-TBA** → TropicalAndBerkovichArithmetic §0.33 (end of Layer 0; main ends at §0.32). It is the nonarchimedean counterpart of §0.16. Content:
    - among complete ultrametric normed commutative rings with |1| ≤ 1 and contractive maps, the separated completion of B ⊗_A C for the product seminorm is the pushout;
    - a cocone is a pushout exactly when the map from B ⊗_A C is isometric with dense image;
    - its spectrum equals that of the ℓ¹ completion, so §0.16's surjectivity onto the fibre product of spectra holds for it.
  - **A-SSF** (filed "SchemeAndStackFoundations §0.7"). Content: for a field K and commutative K-algebras S, T, the elements S_s of S separable over K form a subalgebra, and every idempotent of S ⊗_K T lies in S_s ⊗_K T. So if S ≠ 0 and K is separably closed in S, every idempotent is 1 ⊗ t, and Spec S is geometrically connected.
    - Default home: the end of SchemeAndStackFoundations Layer 0. Main ends at §0.31. Open pull requests #4629, #7685 and #7690 each add a §0.32, and #7685 also adds §§0.33–0.34; whichever merges second renumbers. So the id is the first free one after those, at least §0.35.
    - Alternative: GroupSchemesOverABase Layer 4 after §4.7 (§4.11, since #7673 adds §4.10), whose π₀ is the finite-type case. The design asks the maintainers if the default is refused.
    - Comparison: Stacks Lemmas 10.48.2 and 10.48.6 (geometric connectedness tested on finite separable extensions; a geometrically connected algebra induces a bijection on idempotents).
    - The Lean's characteristic-p statement (§2(iv), first clause) is its special case.
  - **A-DVF** → DefectOfValuedFields §4.2 (end of Layer 4; Layer 4 has only §4.1). Content: in a henselian valued field (M, W) of any height, a subfield K that is separably closed in M is henselian, and so is its closure K̄ in M; and K̄ is separably closed in M. §4.1's fourth bullet (K henselian ⇒ K̂ henselian and K separably closed in K̂) is the case M = K̂. Part VII cites this addition for comparison.

  If the maintainers prefer, any addition may be stated here as an own section that "belongs in <Supplier> Layer k". The package section check cannot resolve an id of an addition that has not been applied, so either form shows UNRESOLVED lines until the suppliers take the units.

- **G7. One owner for the perturbation lemma.** The filing takes "the estimate of FR/NormedLift.lean" by statement in §4(ii) and §13(ii). That file holds:
  - perturbation along a finite p-basis of distortion ≤ a: for a complete ultrametric target and a²r < 1, a contractive map moved by relative error ≤ r on the basis extends to a contractive map at distance ≤ a·r;
  - uniqueness of near maps agreeing on the basis;
  - the bounded-series lift for a p-basis of distortion 1.

  Part VII files the first two as its §1(a)(i)–(ii). Part IV's §6 route uses the same file through NA/BoundedSeries/Perturbation.lean (Part IV G12).
  - Owner: the earliest part that states it. That is Part IV, if its design states it for T6's route; otherwise this part, as an own section placed before §4 (id 1.3a, which keeps the filed table intact).
  - It is general: it belongs with MUNR §6.5 (distortion) and Part IV §3, and the section says so.
  - Part VII's triage then cites it rather than restating §1(a)(i)–(ii).

- **G8. Library carriers and imported facts.** The design states none of these again.
  - Part IV's carriers (its G4): U_n(R) as Tau Ceti `TauCeti.upperUnitriangularGroup`; B(R) as `PowerSeries.HasGaussNorm.subring R 1`; Tate series as Mathlib `PowerSeries.IsRestricted`; unit balls; p-bases as `TauCeti.IsPBasis`.
  - The product seminorm and its cross norm in the complete, nontrivially normed case: Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm`, `productSeminorm_tmul`, `productSeminorm_eq_zero_iff`.
  - The idempotent clause of §2(iii): TropicalAndBerkovichArithmetic §0.25 gives more, with no hypothesis p = 0. For a complete separated commutative Banach ring with ‖1‖ ≤ 1, every clopen U is {x : x(e) = 1} for one idempotent e, so x(e − 1_U(x)) = 0. It is cited, and the Lean's characteristic-p route is not given a second time.
  - Uniqueness of the extension of a complete norm to an algebraic extension: Mathlib `spectralNorm_unique`. Completed algebraic closures: PadicDifferentialEquationsAndRigidCohomology §RD.0.33.
  - Coefficient decimation: ClassicalArithmeticCompletion §2.10 (Λ_0 with q = p^t on power series).
  - Lucas' theorem: Mathlib `Choose.choose_modEq_prod_range_choose`. Artin–Rees: Mathlib `Ideal.exists_pow_inf_eq_pow_smul`. Smoothing seminorms: Mathlib `smoothingSeminorm`. Openness of Spec(S ⊗_K R) → Spec R: Mathlib `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`.

- **G9. Generality.**
  - The filed statements already have the generality of the Lean: every prime p, every n, arbitrary index types and ultrametric normed rings where the Lean allows them. Where the Lean has a special case, the filing states the general fact as an addition (G6), and the addition is a final target beside the filed form:
    - A-SSF is the general form, in every characteristic, of the first clause of §2(iv);
    - A-ASII is the general form of the cross norm (no completeness, trivial norm allowed);
    - A-PCII is the general form of §1(i) (S need not contain 1).
  - Kept as the Lean has them:
    - §2(iv), second clause, is in characteristic p, because the route uses Frobenius powers of bounded rank. Whether completion creates no idempotents in characteristic 0 as well is not settled by the source, and the design does not claim it.
    - The hypotheses "infinite residue field" and "all radii" (§§4, 5, 7, 12) are what the routes use.
    - Universes: where the Lean quantifies over all ultrametric fields (§3 separated branches, §4 perturbation bounds), it does so in the universe of the given fields. The design keeps this and says so (as Part IV G10(d)); it is not a restriction of the mathematics.

- **G10. Ids, layers and the translation table.**
  - Layers 1–3 are filed §§1–7, 8–12 and 13–16, numbered as follows:

    | filed | id |
    |---|---|
    | §§1–7 | 1.1–1.7 |
    | §§8–12 | 2.1–2.5 |
    | §§13–16 | 3.1–3.4 |
    | G7's own section, if this part owns it | 1.3a |

    The README gives this table, because Part VII cites filed ids (§5, §7(ii), (iii), §12, §15, §16) and "§7's addition to DVF §4.1" (= A-DVF, DefectOfValuedFields §4.2).
  - Layer names are mathematical, as in the headings above; no layer is named after a source.
  - Dependencies, from the filed Needs:

    | section | needs (this part) | needs (other parts and suppliers) |
    |---|---|---|
    | §1 | — | Part IV §1; A-PCII |
    | §2 | — | TBA §§0.1–0.25; ASII §R0.5; A-ASII; A-TBA; A-SSF; PDERC §RD.0.33 |
    | §3 | §2 | Part IV §1; RPS §§0.1, 1.1 |
    | §4 | §§2, 3 (G7) | Part IV §§3, 10; MUNR; DDR §0.27(d) |
    | §5 | §§3, 4 | — |
    | §6 | — | Part IV §§3, 9(d); PFA (G4); DVF §2.3 |
    | §7 | §§2, 4, 6 | Part IV §§3, 10(iii); DDR §0.27(f); DVF §4.1; A-DVF |
    | §8 | — | Part IV §2; APW §§1.1, 1.5 |
    | §9 | §8 | Part IV §9(ii); APW §1.6; CAC §2.10 |
    | §10 | §§8, 9 | Part IV §9(ii) |
    | §11 | §§8, 10 | Part IV §§2, 3 |
    | §12 | §§1, 7, 8, 9, 11 | Part IV §§2, 3, 9, 10(i) |
    | §13 | §8 (G7) | Part IV §§2, 5, 11, 13; DDR §0.27(d) |
    | §14 | §§8, 13 | Part IV §§2, 5, 6, 9, 11, 13 |
    | §15 | §14 | Part IV §§9, 11, 13 |
    | §16 | §§8, 9, 10, 14 | Part IV §§3, 5, 13 |

  - Two strands meet only in §12. Strand one is §§1–7 (normed algebra, branch distances, algebraic frames). Strand two is §§8–11 and 13–16 (additive substitutions, decimation, the Newton step, moving ratios). §12 uses both. The filed order is consistent with every edge.

- **G11. Status and form.**
  - Status words as Part I's preamble: T1 is a complete route; T2 is an exact statement with an outlined route; "T1 given X" is complete from the statements X.
  - "Source form" marks objects with no home in the tree, stated as the Lean has them. The design writes every outline as mathematics in its own words, with Checks wherever it can.
  - The five owed statements rest on T2 statements: §5 on §4; §7 on §4(ii), §6 and Part IV §10(iii); §12 on §§7, 11; §§15–16 on §14 and §13(ii). Their status is T2 overall. The source records them as proved in the collection's Lean development; that is a fact about the source, not a status here.

## Final targets

Conventions:
- p is a prime and "of characteristic p" is Mathlib's `CharP`. Normed rings, ultrametric, O_R, κ_R, x̄, integral, contractive and isometric maps, dist(f, g), all radii, frames U_n(R), ‖g‖, g/h = gh⁻¹, B(R), C, Tate series, red, motions and trivial reduction, p-bases, distortion and orthonormal p-bases, defect fields, coordinate bases, frame actions, wound reduction, Cartier data and the Plücker action are Part IV's (G4, G5).
- f(g) is the entrywise image of a frame g under a ring map f.
- R{X_σ} is the Tate algebra of radius one with its Gauss norm.
- Locators are files of OAI26lib at commit 25d68c0, with the filing's abbreviations:
  - AR = AlgebraicGeometry/Resolution/Arcs;
  - NA = Analysis/Nonarchimedean;
  - FR = RingTheory/Frobenius;
  - RT = RingTheory;
  - AS = RT/AdditiveSubstitution;
  - UT = LinearAlgebra/Unitriangular.

  "Checked" means the declaration was read at that line through the sources service for this triage.

### The five owed statements

**T5. A frame gap excludes strictly decreasing chains of subfields** (filed §5; owed by Part IV §14; source form).
- Setting:
  - Z is a complete, ultrametric, algebraically closed field of characteristic p.
  - H ⊆ C_i ⊆ D (i ∈ ℕ) are complete subfields of Z. D has all radii and an infinite residue field, and is finite-dimensional and separable over every C_i.
  - z is a finite orthonormal p-basis of D.
  - b is a finite family in H that p-spans H such that, for every a > 1 and all large i, b is a p-basis of C_i of distortion ≤ a.
  - U is a frame action of U_n on ι-tuples, ι finite; y ∈ D^ι has all entries in H; g ∈ U_n(D) and g·y has wound reduction.
  - Δ > 1, and g has separated branches with gap Δ over every C_i (T3).
- Conclusion: the sequence (C_i) is not strictly decreasing.
- Locator, checked: AR/FrameRatios.lean:585 (`not_strictAnti_of_frame_gap`); the route's steps, as filed, at :461–553.
- Status: T2 (given T3, T4).

**T7. Algebraic frames with integral ratio** (filed §7; owed; source form).
- (i) Hypotheses:
  - M is ultrametric of characteristic p, and K ⊆ M is a subfield with a common p-basis (a finite family in K that is an orthonormal p-basis of M and a p-basis of K).
  - g ∈ U_n(M) satisfies ‖f(g)/f′(g)‖ ≤ 1 for every ultrametric field N and all contractive f, f′ : M → N agreeing on K.

  Conclusion: for every ε > 1 some frame a over K has ‖a/g‖ ≤ ε.
- (ii) Hypotheses:
  - D is spherically complete, ultrametric, with all radii and an infinite residue field;
  - M is complete, ultrametric, of characteristic p, and f : D → M is contractive;
  - b is a finite family p-spanning D; x is a finite orthonormal p-basis of M containing every f(b_k);
  - H is the subfield generated by f(D) and x;
  - U is a frame action on ι-tuples (ι finite), y ∈ M^ι has entries in H, and g ∈ U_n(M) with g·y of wound reduction.

  Conclusion: some g′ ∈ U_n(M) has ‖g′/g‖ ≤ 1 and every entry algebraic over H.
- (iii) The conclusion of (ii) also holds when M is complete, ultrametric, algebraically closed, of characteristic p, and H ⊆ M is any subfield with all radii.
- Locators, checked: AR/AlgebraicFrames.lean:151 (the approximation of (i)), :331 (`exists_algebraic_frame`), :364 (`exists_algebraic_frame_of_isAlgClosed`).
- Status: (i) T1 given T2; (ii), (iii) T1 given T4(ii), T6, Part IV §10(iii) (T2 there) and A-DVF.

**T12. The factorisation of a transported frame** (filed §12; owed; source form).
- Setting:
  - D is ultrametric of characteristic p, spherically complete, with all radii and an infinite residue field, and x is a finite orthonormal p-basis of D.
  - τ is a motion of D in D with trivial reduction such that every r > 0 is |c| for some c with τ(c) = C(c).
  - X is a finite family p-spanning D such that, for each i, some c ∈ D has τ(c) = C(c) and τ(X_i) = C(X_i) + C(c)·T.
  - U is a frame action on ι-tuples (ι finite); l ∈ D^ι has every τ(l_i) a polynomial; g ∈ U_n(D) and g·l has wound reduction.
- Conclusion: there are an integral additive substitution A (T8) and f ∈ U_n(B(D)) such that:
  - f has constant term g and all entries in P_A;
  - ‖τ(g)/f‖ ≤ 1;
  - the frame obtained by applying α_Ā to the entries of red(τ(g)/f) has polynomial translation ratio (T9).
- Locator, checked: AR/FrameFactorization.lean:424 (`exists_frame_factorization`).
- Status: T2 (top-level steps read in full by the filer; T7, T11 as stated).

**T15. The data of Cartier data have wound reduction** (filed §15; owed; source form).
- Setting:
  - Z is a complete, algebraically closed, ultrametric field of characteristic p.
  - There is a defect field of p-degree n in Z, a finite family X and a subfield D with (X; D) a complete coordinate basis (Part IV §5).
  - P is Cartier data of (X; D) (Part IV §13, renamed per G5).
- Conclusion: the data w of P have wound reduction for the Plücker frame action (Part IV §§9, 11).
- Locator, checked: AR/FrameRatioCriterion.lean:461 (`CartierFrame.woundReduction`).
- Status: T1 given T14 (T2).

**T16. The frame ratio criterion** (filed §16; owed; source form).
- Setting:
  - Z, the defect field, (X; D) and P are as in T15, with basis change g ∈ U_m(D) and data w with residues w̄.
  - τ is a motion of D in D with trivial reduction and every τ(X_i) Tate.
  - A is an integral additive substitution over D.
  - f ∈ U_m(B(D)) has constant term g, all entries in T_A, and ‖τ(g)/f‖ ≤ 1.
  - v = red(τ(g)/f) ∈ U_m(κ_D[[T]]) and w′ = v⁻¹·(C∘w̄) (Plücker action).
- Conclusion:
  - (a) every entry of w′ lies in P_Ā;
  - (b) if applying α_Ā to the entries of v gives a frame with polynomial translation ratio, then dist(τ, C) < 1, and some integral additive substitution B has τ(D) ⊆ T_B and every entry of v in P_B̄;
  - (c) in (b), for every d ≥ 0: if A is the identity, v is a formal additive homomorphism and every entry of w′ has degree ≤ d, then deg c_B ≤ Λ(p, U, κ_D, d), where U is the Plücker action of P (T9).
- Locator, checked: AR/FrameRatioCriterion.lean:494 (`CartierFrame.dist_lt_one_and_exists_tate_substitution`).
- Status: T1 given T10, T14 (T2).

### The other sections

Statements are as filed, rewritten by the design in its own words. Hypotheses are listed where they decide the generality.

**T1. Superdiagonal approximation** (filed §1).
- (i) Frames with entries in a subring S through distance d are closed under products and inverses, and (gh)_ij − g_ij − h_ij ∈ S for j − i ≤ d. This is the unital case of A-PCII.
- (ii) Hypotheses: R is ultrametric normed with |1| ≤ 1; (S_a) is a family of subrings; and every entry of a ratio g/h that is integral below its distance can be approximated to within 1 in a larger member of the family. Conclusion: ‖g/h‖ ≤ 1 for some frame h over some S_a.
- Locator as filed, NOT read: UT/Superdiagonal.lean:157 (`exists_integral_ratio_of_entries`); the service refused the file.
- Status: (i) T1; (ii) T1 as filed (read in full by the filer), source form.

**T2. Ultrametric tensor products, pushouts and spectra** (filed §2).
- (i)–(iii) are cited: AdicSpacesPartII §R0.5 with A-ASII; TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.13–0.15a, 0.16 with A-TBA, 0.25 (G8); PDERC §RD.0.33.
- (iv), first clause, is A-SSF.
- (iv), second clause (source form). Hypotheses: K is a complete ultrametric field of characteristic p; S, T are complete ultrametric normed K-algebras; and S ⊗_K T, with the product seminorm, maps isometrically with dense image into a normed commutative ring P. Conclusion: every idempotent of P is the image of an idempotent of S ⊗_K T.
- Locators, checked: NA/Tensor/Idempotent.lean:33 (the separable decomposition), :137 (`idempotent_descends`); as filed: NA/Tensor/{Seminorm, Pushout, Rank}.lean, NA/BerkovichSpectrum.
- Status: cited parts as their homes; (iv) second clause T2, given NA/Tensor/Rank.lean:342 (limits of bounded rank), which the design states as a lemma or cites as the filing does.

**T3. Branch distances** (filed §3, source form).
- Setting: C is a complete ultrametric field and D/C is finite separable. Branches over β, μ(g; β, z) and separated branches are as filed.
- (i) Branches are finitely many, exist into algebraically closed targets, and descend from an algebraic, algebraically closed extension N ⊇ M when μ < Δ.
- (ii) A continuous branch distance d on M(R), for R ultrametric with |1| ≤ 1 and α, β into R{X_σ}.
- (iii) Separable tests. For a pushout R of C and D over a complete H of characteristic p, a continuous d never equal to δ and < δ on the diagonal is < δ wherever finitely many separable t_k ∈ C agree.
- Locators, checked: AR/BranchDistance.lean:190 (`SeparatedBranches`), :532 (`exists_continuous_minRatioNorm`), :570 (`exists_separable_tests`).
- Status: (i), (iii) T1 given T2; (ii) T2.

**T4. Frame ratios under pairs of embeddings** (filed §4, source form).
- (i) Existence of perturbation bounds. Hypotheses: D is complete, ultrametric, of characteristic p, with all radii and an infinite residue field; z is an orthonormal p-basis; w ∈ D^ι has wound reduction. Conclusion: for every Δ > 1 there are t, a > 1 and δ with a²|t| < 1 and 1 < δ < Δ forming a perturbation bound.
- (ii) Hypotheses: M is complete of characteristic p, with all radii and an infinite residue field; H ⊆ M is complete and contains every element of M separable over H; x is a finite family in H that p-spans H and is an orthonormal p-basis of M; g·y has wound reduction with y over H. Conclusion: ‖f(g)/f′(g)‖ ≤ 1 for all contractive f, f′ into a complete algebraically closed field that agree on H.
- Locators, checked: AR/FrameRatios.lean:63 (`PerturbationBound`), :281 (`exists_perturbationBound`), :561 (`norm_frame_ratio_le_one`).
- Status: T2.

**T6. Confinement and additive roots** (filed §6, source form).
- (i) Algebraically closed fields are confined.
- (ii) Confinement over a spherically complete D through a finite p-spanning family.
- (iii) A confined subfield with all radii and a common p-basis is closed under additive roots modulo the unit ball (Part IV §9(d)).
- Locators as filed: FR/Confinement.lean:29–60, 256–265; FR/AdditiveApproximation.lean:43 (`CommonPBasis`), :247 (`approx_of_additive`).
- Status: (i) T1; (ii), (iii) T2.

**T8. Additive substitutions** (filed §8, source form, with known parts).
- Setting, as filed:
  - A = (e, c), with c ∈ K[X] a separable additive polynomial (APW §§1.1, 1.5);
  - the twisted map α_A, the coordinate y_A and the polynomial ring P_A;
  - composites A·B; integral substitutions and the Tate ring T_A.
- (i) Reduction is compatible with α_A, y_A, composites and P_A. For integral f, g ∈ T_A: red f = red g exactly when |f − g| < 1.
- (ii) Every substitution over κ_K lifts to an integral one, and P_Ā lifts into P_A.
- Locators as filed: AS/Basic.lean, AS/FormalSeries.lean, AS/Integral.lean, AS/Reduction.lean.
- Status: (i) T1; (ii) T2.

**T9. Decimation and jet cancellation** (filed §9, source form).
- Setting: k is a field of characteristic p and v ∈ U_n(k[[T]]).
- (i) A formal additive homomorphism has v(0) = 1 and polynomial translation ratio.
- (ii) Polynomial translation ratio gives coefficient gaps below multiples of p^t. If v(0) = 1, then v = dec_t(v)(T^(p^t))·H, with dec_t(v) a formal additive homomorphism and the entries of H of degree ≤ p^t. dec_t is ClassicalArithmeticCompletion §2.10's Λ_0 at q = p^t, entrywise.
- (iii) Jet cancellation over k with a finite p-basis, with the twist bounded by the jet count J(p, n, k, m). The degree bound Λ(p, U, k, d) = p^(J(p, n, k, N(d+1))) is defined here.
- Locators as filed: AR/Decimation.lean:182, 212, 248, 279; AR/JetCancellation.lean:327.
- Status: (i), (ii) T1; (iii) T2. For n = 2, (i) is compared with APW §1.6 (Russell's ring k[[F]]).

**T10. Polynomial factors** (filed §10, source form).
- (i) The stabiliser factor e and the substitution B, with deg c_B ≤ Λ(p, U, k, d) in the case A = identity.
- (ii) Two criteria for a series with polynomial translation difference to be a polynomial, or to lie in some P_A.
- Locators as filed: AR/PolynomialFactors.lean:317 (`exists_stabilizer_factor`), :392, :499.
- Status: T2.

**T11. Additive relations and polynomial reduction** (filed §11, source form).
- (i) Embedding B(K) into a complete field, and approximate relations from algebraic approximants.
- (ii) Approximation by P_B for some integral B ⊇ A.
- (iii) A coefficient lemma in R[[X]] over a domain of characteristic p, by Artin–Rees.
- Locators as filed: NA/BoundedSeries/FractionField.lean; AR/AdditiveRelations.lean:578; RT/PowerSeries/PolynomialReduction.lean.
- Status: T2.

**T13. Two filtrations and the Newton step** (filed §13, source form).
- Steps, Tate subrings at p, scale-preserving maps and improvement are as filed.
- (i) The Newton step.
- (ii) Formal squares of Cartier data, and improvement along P at r.
- (iii) Return from L to D.
- Locators as filed: NA/BoundedSeries/Filtration.lean:428; NA/BoundedSeries/Extension.lean:69, 160–181; AR/Newton.lean:288 (`FormalSquare`).
- Status: (i), (ii) T2; (iii) T1 given (i)'s tube induction and the two facts on extensions (by statement).

**T14. Moving ratios** (filed §14, source form).
- Z is complete and algebraically closed. A moving ratio (A, τ, v) of Cartier data fixes the reduction or is reparametrised, as filed.
- (i) If both hold, then red(v) = 1, dist(τ, C) < 1 and τ(D) ⊆ T_A.
- (ii) The change of substitution to A′.
- Locators, checked: AR/FrameRatioCriterion.lean:50 (the structure), :109 (`FixesReduction`), :333 (`HasReparametrizedReduction`), :393 (`reducedRatio_eq_one_of_fixesReduction`), :405 (`changeRatio`).
- Status: T2 (read in full by the filer; T13(ii) and Part IV §6 are T2).

**P. Perturbation along p-bases of small distortion** (G7; own section 1.3a only if Part IV does not state it).
- Setting: E is a normed field of characteristic p with a finite p-basis x of distortion ≤ a, and A is a complete ultrametric normed commutative ring.
- Existence: let f : E → A be contractive, r ≥ 0 with a²r < 1, and Y_i ∈ A with |Y_i − f(x_i)| ≤ r|x_i|. Then a contractive g has g(x_i) = Y_i and dist(g, f) ≤ a·r. The same holds over any contractive e : A → A′ with e(Y_i) = e(f(x_i)), and then e∘g = e∘f.
- Uniqueness: two contractive maps with a·dist < 1 that agree on x are equal.
- Bounded-series lift: for distortion 1 and Y_i ∈ B(A) with constant term f(x_i) and ‖Y_i‖ ≤ |x_i|, there is a contractive g : E → B(A) with constant term f and g(x_i) = Y_i.
- Locators, checked: FR/NormedLift.lean:61, :81 (existence), :51 (uniqueness), :132 (the bounded-series lift).
- Status: T1 from DerivedDeRhamCohomology §0.27(d) and the definition of distortion (MUNR §6.5).

### The supplier additions (final targets in their homes; G6)

- **A-PCII** at ProfiniteCohomologyPartII §1.7. Status T1.
- **A-ASII** at AdicSpacesPartII §R0.24. Status T1, by the filed projection lemma.
- **A-TBA** at TropicalAndBerkovichArithmetic §0.33. Status T1 from §§0.15a, 0.16.
- **A-SSF** at SchemeAndStackFoundations Layer 0 (default §0.35; alternative GroupSchemesOverABase §4.11). Status T1, by the filed Galois-descent route, the Jacobson argument and Mathlib's openness of Spec(S ⊗_K R) → Spec R; comparison with Stacks Lemmas 10.48.2 and 10.48.6.
- **A-DVF** at DefectOfValuedFields §4.2. Status T1, by continuity of roots and Krasner's lemma over K̄ (§4.1).

### Suggested.lean

It holds only the headlines:
- T5;
- T7(ii), (iii);
- T12;
- T15;
- T16;
- T2(iv), second clause;
- T4(ii);
- T14(i).

It holds only the definitions these need: separated branches, additive substitutions with P_A and T_A, polynomial translation ratio, formal additive homomorphisms, the degree bound Λ, and moving ratios. Each is stated against Part IV's definitions (frames, B(R), motions, defect fields, coordinate bases, Cartier data, frame actions, wound reduction), imported from Part IV's Suggested.lean.

## Suppliers

"On main" without a number means the roadmap is on main and not listed in ORDER.txt.

- **ResolutionInPositiveCharacteristicPartIV** (not yet placed; design open). Used: filed §§1–3, 5, 6, 9–11, 13 (G4 table), its carriers (G8) and its renaming (G5).
- **ResolutionInPositiveCharacteristicPartII** (not yet placed; design submitted): DerivedDeRhamCohomology §0.27 (*p-bases of rings*), clauses (d), (f).
- **ResolutionInPositiveCharacteristic** (Part I, 461; content pull request #7690): conventions and status words.
- **MetricUltraproductsOfNormedRings** (510; open content pull request #7675, draft): §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5(a) (G4); §6.5 for distortion (G7).
- **TropicalAndBerkovichArithmetic** (271): §§0.1, 0.7, 0.8, 0.13, 0.14, 0.15, 0.15a, 0.16, 0.17a, 0.25; A-TBA as §0.33.
- **AdicSpacesPartII** (on main): §R0.5 (product seminorm), §R0.18 (*banach-completed-tensor-field-exactness*); A-ASII as §R0.24.
- **ProfiniteCohomologyPartII** (450): §§1.1–1.3; A-PCII as §1.7.
- **SchemeAndStackFoundations** (on main): Layer 0, A-SSF (§0.7 is beside it, for comparison). Alternative home: **GroupSchemesOverABase** §4.7 (on main).
- **DefectOfValuedFields** (454): §§2.3, 4.1; A-DVF as §4.2.
- **PadicDifferentialEquationsAndRigidCohomology** (142): §RD.0.33.
- **RestrictedPowerSeries** (on main): §§0.1, 1.1.
- **AdditivePolynomialsAndWoundUnipotentGroups** (206): §§1.1, 1.5, 1.6 (comparisons).
- **ClassicalArithmeticCompletion** (on main): §2.10 (coefficient decimation).
- **PadicFunctionalAnalysis** (on main): through the Tau Ceti declarations of G4.
- **DerivedDeRhamCohomology** (33): §0.23 (p-bases of fields).
- **Tau Ceti** (found at the pin):
  - `TauCeti.upperUnitriangularGroup`, `TauCeti.UpperUnitriangularGroup.map`, `TauCeti.UpperUnitriangularGroup.adjacentHom`, `TauCeti.UpperUnitriangularGroup.superdiagonalSubgroup`;
  - `PowerSeries.HasGaussNorm.subring`;
  - `TauCeti.Huber.BanachModule.productSeminorm`, `productSeminorm_tmul`, `productSeminorm_eq_zero_iff`;
  - `TauCeti.SphericallyCompleteSpace`, `TauCeti.sphericallyCompleteSpace_of_finiteDimensional`;
  - `TauCeti.IsPBasis`, `TauCeti.IsPIndependent`.
- **Mathlib:**
  - `TensorProduct`, `IsIdempotentElem`, `IsSeparable`, `Algebra.IsSeparable`, `algebraicClosure` (the relative algebraic closure of a subfield);
  - `spectralNorm`, `spectralNorm_unique`, `IsAlgClosed`, `smoothingSeminorm`;
  - `PowerSeries`, `Polynomial`, `Choose.choose_modEq_prod_range_choose` (Lucas), `Ideal.exists_pow_inf_eq_pow_smul` (Artin–Rees);
  - `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`;
  - `Filter.hyperfilter`, `CharP`, `frobenius`.

## Consumers

- **ResolutionInPositiveCharacteristicPartVII** (#40831): T5, T7(ii)–(iii), T12, T15, T16 (its (VI.5), (VI.4), (VI.3), (VI.1), (VI.2)); the degree bound Λ of T9; A-DVF (comparison); P (G7), in place of its §1(a)(i)–(ii).
- **ResolutionInPositiveCharacteristicPartIV**: its §14 "Routes" paragraph points here in prose, with no edge (Part IV G3).
- Parts III, II and I, indirectly: the route of Part III's named input passes through Part VII.
- Reusable general statements, none cited elsewhere yet: the five additions; T1(ii); P; T8; T9(i)–(ii).

## Sources

- **OAI26lib.** The formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0 (the update of December 19, 2026, which adds family 386).
  - Apache-2.0, on the publisher's own repository (author-page), certified. Recorded in `sources.toml` under the key Parts I–V use.
  - It is machine-written and not refereed. It was read as text through the sources service; nothing was built or run.
  - Read for this triage:
    - Arcs/{FrameRatioCriterion, FrameRatios, AlgebraicFrames, FrameFactorization, BranchDistance};
    - Nonarchimedean/{Tensor/Idempotent, BoundedSeries/Perturbation};
    - Frobenius/{NormedLift, Perturbation}.

    Every declaration line checked in these files agrees with the filing.
  - LinearAlgebra/Unitriangular/Superdiagonal.lean was refused by the service as an unrecognised file, as some files were in Parts II–IV's triages. T1's locators stand as filed and unverified.
  - No manuscript of the collection states this material; the filing says it is described only in docstrings.
- **Stacks.** The Stacks Project, Section 10.48 (tag 05DV), Lemmas 10.48.2 (037S) and 10.48.6 (037W). Open repository, certified. Used for A-SSF (comparison and route).
- **Texts the suppliers already record** (not fetched here; the additions cite them through their homes):
  - for A-ASII: Kedlaya–Liu, *Relative p-adic Hodge theory: foundations*, Definition 2.1.10 and Lemma 2.2.9 (AdicSpacesPartII's KL15, arXiv 1301.0792);
  - for A-TBA: Scholze, *Berkovich Motives*, Propositions 2.4 and 3.2 (TropicalAndBerkovichArithmetic, author page);
  - for A-DVF: Kuhlmann–Naseem (KN), Lemma 2.4, and Warner, *Topological fields* (1989), Theorems 32.19–32.20 (DefectOfValuedFields).

  The design checks their manifest status when it writes the units.
- No book or paper is cited in the filing. The general additions are written by the filer; their routes are complete in the filing.

No source is paywalled or missing, and no references request is filed.

## Risks

- **The source.**
  - The only source for §§1–16 is an unrefereed, machine-written Lean library that was not built here.
  - The route it serves is a step of a claimed proof of resolution of singularities in positive characteristic in all dimensions, which is not known in the published literature. No route can be checked against a paper.
  - Almost every section is in source form. Most statements are T2 with outline routes: T3(ii), T4, T6(ii)–(iii), T8(ii), T9(iii), T10, T11, T12, T13(i)–(ii), T14. The deepest are T4(i) (an ultraproduct argument along the hyperfilter), T11(ii) and T13(ii). The design must write these outlines as mathematics in its own words, with Checks.
- **Part IV is not designed yet.** Every Part IV citation is a filed id; the translation (G4) waits for Part IV's design. Statements here rest on Part IV's heaviest definitions: defect fields, complete coordinate bases, Cartier data, frame actions and wound reduction. Suggested.lean cannot elaborate before Part IV's Suggested.lean exists at the pin. If Part IV's design renames or splits sections, the G4 table moves.
- **Planned suppliers.**
  - MUNR is an open draft pull request (#7675).
  - Part II's DerivedDeRhamCohomology §0.27 is planned, not delivered.
  - The five additions of G6 are planned.
  - The package section check reports their ids as UNRESOLVED until they merge. Earlier parts of this family looped in review on undelivered additions; the design should expect to dispute "deliver the addition" findings, as Part II did.
- **Id collisions.** Open pull requests already take SchemeAndStackFoundations §§0.32–0.34 (§0.32 three times: #4629, #7685, #7690), GroupSchemesOverABase §4.10 and AdicSpacesPartII §R0.23. SchemeAndStackFoundations has seven open pull requests. Recheck every addition id at design time.
- **Ownership of the perturbation lemma (G7).** If Part IV and Part VII both state it, there are two owners. This part's design must check Part IV's design and record the decision; Part VII's triage must cite the owner.
- **Statability.**
  - Separated branches and perturbation bounds quantify over all ultrametric fields in one universe.
  - Branch distances live on Berkovich spectra (TropicalAndBerkovichArithmetic's carriers).
  - Additive substitutions act on B(K) with Tate rings defined by the twisted map.

  All are statable at the pin, but Suggested.lean should hold only the headlines listed above.
- **Size.** Sixteen dense sections, five supplier additions and possibly one own section. The design may split Layer 1, for example separating the normed-algebra facts (§§1–2, mostly citations) from §§3–7, as long as layers stay named by their mathematics and the translation table is kept.
