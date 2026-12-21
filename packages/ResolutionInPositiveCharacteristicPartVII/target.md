Verdict: part-ii
Name: ResolutionInPositiveCharacteristicPartVII
Base: ResolutionInPositiveCharacteristic
Owner: none

# Resolution in positive characteristic, Part VII: marked embeddings into unramified levels, fixed fields and the order bound; the Frobenius-chain descent, with the emptiness of defect fields and the potent-arc theorem; potent extensions of function fields and the Abhyankar step

This target was filed as board issue #40831. It is the last part of a seven-part family filed from one formal development, the Lean library of the openai/math repository (OAI26lib, recorded in `sources.toml` under the key the other parts use). The other parts and where they stand on the board:

- **ResolutionInPositiveCharacteristic** (Part I). Package accepted and ported as the draft roadmap pull request #7690; merge order 461. It owns the log resolution statement (R)_k, the graded affine statement GAR_k (its 4.2), the reduction GAR_k ⇒ (R)_k (7.2) and (R₀)_k (8.1).
- **ResolutionInPositiveCharacteristicPartII** (design submitted, board #41611, design PR #41749). It proves SR_k ∧ RC_k ⇒ GAR_k (its 9.2) and plans the additions A-DDR (DerivedDeRhamCohomology §0.27), A-DVF (DefectOfValuedFields §2.7) and A-LFR (LocalFieldsRamificationPartII §5.7) that this filing cites by clause.
- **ResolutionInPositiveCharacteristicPartIII** (design submitted, board #41610, design PR #41702). It proves simultaneous refinement SR_k (its 5.4) given its named statement (AC)_k, "Abhyankar equality from the coarsening" (its 4.2; filed there as §12). This filing's §18 proves (AC)_k.
- **ResolutionInPositiveCharacteristicPartIV** (design available, board #41817). It owns the normed setting (frames, bounded series, motions, p-bases with distortion, potent arcs, diagonal data, defect fields, wound reduction, Cartier data of a coordinate basis) and two named statements, DE_p and PA_p (its T14(a), (b); filed there as §14(a), (b)). This filing's §§12, 13 prove them.
- **ResolutionInPositiveCharacteristicPartV** (design accepted, REV-DESIGN~4; merge order 494). It proves RC_k (its 7.4, the route of Part II's second input).
- **ResolutionInPositiveCharacteristicPartVI** (open target #40830, claimed for triage). It owes five statements that this part's routes use: filed Part VI §5 (no strictly decreasing chain of subfields under a frame gap), §7(ii)–(iii) (algebraic frames with integral ratio), §12 (factorisation of a transported frame), §15 (wound reduction of the data of a Cartier frame) and §16 (the frame ratio criterion). It also owns the decimation bound (filed Part VI §9, AR/Decimation.lean:41–71), which this part's order bound (filed §6) uses.

**Why `part-ii`.** The seven targets are one development cut into parts with named-input interfaces. This part starts where Parts III, IV and VI stop: Part IV defines defect fields and states DE_p and PA_p, Part III states (AC)_k, Part VI proves the frame statements; this part proves DE_p, then PA_p from it, then (AC)_k from PA_p. The base is Part I, as for Parts II–V.

**Not planned elsewhere.** The searches are listed in the report. No roadmap on main, no open roadmap pull request, no board package and neither pinned library states any of the following:

- perturbation of ring maps along a finite p-basis controlled by its distortion;
- levels (finite Galois extensions in which every non-identity automorphism moves some integral element by exactly 1), marked embeddings, close maps, rigidity, the groups A_Y(M), Galois-stable subgroups, reflection of closeness;
- fixed fields of finite Galois-stable groups of close automorphisms, or descending chains of admissible coordinate bases;
- unit-ball preservation and its trace and interpolation transfer;
- averagings, or an order bound for groups of marked embeddings uniform in the level;
- the intersection of the Frobenius chain K_j = K^(p^j)(y) of a p-independent family, or the p-basis of a directed intersection of subfields;
- residue witnesses, oscillations, the descent of full residue rank, a coordinate shift with nontrivial reduction, rigid admissible bases, the dropping of one coordinate;
- Gauss cylinders over a densely normed field in a metric ultrapower (in this sense), potent extensions of function fields, motions passing finite tests;
- Krasner's lemma in the form "every closed subfield containing a point close enough to x contains x".

"Potent" has no match in any README; "defect field" matches only DefectOfValuedFields Layer 7's *independent defect fields*, a different notion; "marked embedding", "Frobenius tower", "Gauss cylinder" and "oscillation" match only unrelated objects (G11).

**No merge.**

- *Part IV* (#41817, design available). It owns the objects this part uses and the two named statements as propositions, never asserted. This part proves them and defines none of Part IV's objects. Part IV's triage (its G1) reached the same conclusion from the other side.
- *Part VI* (#40830, claimed). Its objects (superdiagonal approximation, ultrametric tensor products, branch distances, frame ratios under pairs of embeddings, confinement, additive substitutions, decimation, polynomial factors, moving ratios) are not here, and this part restates none of its statements: it imports (VI.1)–(VI.5) and the decimation bound. Its filing names this part only as its consumer, so the direction is VI → VII.
- *Part III* (#41610, submitted). This part proves Part III's (AC)_k and uses Part III's log valuations, scales, formal and capped motions and log-volume bounds; it defines none of them.
- *Parts I, II, V.* Used only by the closing account (G10).
- *MetricUltraproductsOfNormedRings* (MUNR, open roadmap PR #7675, merge order 510). A supplier: its Downstream consumers already name this part (Layer 3, §2.5, §5.5, §§6.4–6.5).
- *ValuationsOfOrderedFields* (#41518), *NonstandardExtensionsAndTransfer* (#41519), *HyperfiniteLengthCategories* (#41552–#41557): ultrapowers and valuations of ordered fields, with no normed fields of characteristic p, no p-bases and no defect. Neighbours only.
- *DivisorClassesOnSurfacesOverFiniteFields* (design submitted, #40552): its triage keeps (R) as a record, not a hypothesis of any headline. No overlap.
- *Other open targets and designs*: none concerns normed fields of characteristic p, Galois groups of unramified extensions acting on frames, p-bases or valuations of function fields.

## Scope

### What this roadmap owns

The filed sections are in brackets. Final targets T1–T19 correspond to filed §§1–19.

1. **Galois-theoretic tools over a complete field** [§§1–6].
   - Perturbation of ring maps out of a field with a finite p-basis of small distortion: uniqueness, existence, and agreement on elements with all p-power roots [§1(a)] (one owner with Part IV, G7).
   - Levels over a subfield, with the comparison to unramified Galois extensions made a statement for complete D (G6) [§1(b)].
   - Close maps, marked embeddings, rigidity, the groups A_Y(M), Galois stability; extension of close maps to automorphisms, finiteness of finitely generated subgroups, Galois-stable finite closures with the frame bound [§2].
   - Fixed fields of finite Galois-stable groups; reflection of closeness over a finite separable subextension; diagonal stability of fixed fields of countably many close maps; descending chains of admissible coordinate bases [§3].
   - Unit-ball preservation, with its transfer by traces and by interpolation [§4].
   - Averagings and their existence [§5].
   - The order bound |H| ≤ B(Π), uniform in the level [§6].
2. **The descent and the two named statements of Part IV** [§§7–13].
   - Frobenius chains in a family of codimension one and residue witnesses; orthonormal p-bases from witnesses [§7].
   - Oscillations of contractive maps into bounded series and the residue witnesses they produce [§8].
   - Descent of full residue rank, and the absence of complete coordinate bases with no coordinates [§9].
   - The coordinate shift with nontrivial reduction [§10].
   - Rigid admissible bases [§11].
   - Dropping one coordinate of a rigid admissible basis; **DE_p holds** (Part IV T14(a)) [§12].
   - **PA_p holds** (Part IV T14(b)) [§13].
3. **Function fields and the Abhyankar step** [§§14–18].
   - Gauss cylinders over a densely normed field, perfect subfields with all radii containing the scales, dense p-bases, the residue p-rank bound, restriction of potent arcs (renamed, G9(c)) [§14].
   - Potent extensions of function fields whose graded transcendence degree falls short of the p-rank [§15].
   - Motions passing finite tests, from a potent extension [§16].
   - Motions at the first non-Abhyankar scale [§17].
   - **(AC)_k holds** (Part III 4.2) for every perfect k of prime characteristic [§18].
4. **Closing the family** [§19]: the filed record of which closed terms close what, and, beside it, the unconditional statements it records, stated as corollaries (G10).
5. Two general statements written into the filing's Needs, as supplier additions (G8):
   - *Intersections and the Frobenius chain of a p-independent family*, at the end of DerivedDeRhamCohomology Layer 0;
   - *Krasner's lemma, closed-subfield form*, at the end of DefectOfValuedFields Layer 4.

### Not in this roadmap

- Everything Part IV owns, at its T-numbers (filed "Part IV §n" is Part IV's Tn, its G11): frames and their norm (T1), bounded series and motions (T2), p-bases with distortion (T3), potent arcs, metric ultrapowers and diagonal data (T4), defect fields and their derived notions (T5), wound reduction and frame actions (T9), the norm gap (T10), Plücker data (T11), Cartier data of a coordinate basis (T13), and the two propositions DE_p, PA_p (T14).
- Part VI's statements (VI.1)–(VI.5) and the decimation bound, with their routes.
- Part III's objects and statements: log valuations and 𝕍, gr_v and Abhyankar valuations, the scales α_R and β_R, PL costs, Cartier frames of A, log volume, formal motions, shifts, capped motions and (AC)_k as a proposition.
- Part II's additions (p-bases of rings; valuation p-bases; graded rings of valuations and Gauss valuations), cited by clause.
- Distortion of finite p-bases and its transfer to ultrapowers (MUNR §6.5); specialisation of polynomial norms (MUNR §6.4); metric ultraproducts (MUNR Layers 1–3, 5).
- Unramified extensions and inertia (LocalFieldsRamificationPartII §§2.2–2.3); composed valuations (§5.1); the Abhyankar inequality (§5.3).
- The trace device of Ax–Sen type (PadicDifferentialEquationsAndRigidCohomology §RD.0.51), comparison only.
- Additive polynomials of finite Galois-stable groups (AdditivePolynomialsAndWoundUnipotentGroups §2.3).
- The fundamental inequality, inseparable defect, Krasner's lemma over a henselian field, function fields without transcendence defect (DefectOfValuedFields §§1.1, 2.5, 4.1, 8.1).
- The support files the filing reads by statement only (its "Not in this entry"), and NA/Ultraproduct, NA/Saturation beyond MUNR and Part IV T4.

### Decisions

- **G1. Not a merge.** See "No merge" above.
- **G2. Not a duplicate.** No roadmap or library declaration owns the objects listed under "Not planned elsewhere". The report lists the searches; the neighbours are under G6–G9 and Suppliers.
- **G3. Supply direction and merge order.**
  - This part needs Parts III, IV and VI (statements), Part II (additions, and for G10 its 9.2), Parts I and V (for G10 only), MUNR (510), DefectOfValuedFields (454), LocalFieldsRamificationPartII (452), AdditivePolynomialsAndWoundUnipotentGroups (206), PadicDifferentialEquationsAndRigidCohomology (142) and DerivedDeRhamCohomology (33).
  - It must come after all of them: it is the last part of the family. No part, and no other roadmap, consumes it today.
  - The two additions go to roadmaps on main that come long before every part of the family; neither cites a roadmap that needs the layer it ends (checked: DerivedDeRhamCohomology §0.23 and DefectOfValuedFields §4.1 only).
- **G4. Carriers and imported names.**
  - Part IV's carriers (its G4) are used unchanged: frames are Tau Ceti `TauCeti.upperUnitriangularGroup`; B(R) is `PowerSeries.HasGaussNorm.subring R 1`; Tate series are Mathlib `PowerSeries.IsRestricted`; p-bases are `TauCeti.IsPBasis`; spherical completeness is `TauCeti.SphericallyCompleteSpace`; specialisation of polynomial norms is MUNR §6.4; metric ultrapowers are MUNR's along `Filter.hyperfilter ℕ`.
  - Part IV's renamings (its G8) are followed: the filing's "Cartier frame of (X; D)" is Part IV's *Cartier data of a coordinate basis* under the name Part IV's design fixes, and the filing's "motion" (filed §§5, 8, 10) is Part IV's normed motion under its name. "Frame" alone is a unitriangular matrix. Part III's "Cartier frame" (of a finitely generated algebra) and "formal motion" keep Part III's meaning.
  - Galois theory and analysis are Mathlib's: `IsGalois`, `FixedPoints.finrank_eq_card`, `IsGalois.fixedField_fixingSubgroup` (Artin), `trace_eq_sum_embeddings`, `Field.exists_primitive_element`, `Lagrange.interpolate`, `ContractingWith` (the contraction principle), `Ultrafilter`, `Real.exists_nat_abs_mul_sub_round_le` (Dirichlet). The simultaneous form for finitely many reals, which §14(i) uses, was not found under these names; the design derives it by the box principle in §14(i)'s route or names the Mathlib declaration.
- **G5. Translating the filed citations.** The filing cites the other parts and its suppliers by their filed numbers. The design translates each through the owner's accepted design; the tables below are provisional, read from the submitted designs.
  - Part IV §n is Part IV's Tn (Part IV G11), at the ids its design fixes. "Part IV §3's addition to PadicDifferentialEquationsAndRigidCohomology §RD.0.48" (filed §2(v)) no longer exists: Part IV's G5 dropped it. It is MUNR §6.5(b) (finite distortion in complete fields) with Part IV T3(iv)–(v).
  - Part III, from its submitted design (#41702 at 7c2f26b):

    | filed Part III | design |
    |---|---|
    | §1 (log valuations, 𝕍) | 1.1, 1.3 |
    | §1(c) (gr_v, Abhyankar) | 1.2 |
    | §2 (scales α_R, β_R) | 1.4 |
    | §3(a) (costs under order maps) | 1.5, 4.1(o) |
    | §5(ii) (Abhyankar ⇔ orthogonal p-basis) | 2.3 |
    | §6(ii) (the Cartier loss) | 2.4(ii) |
    | §7(a), §7(i) (formal motions, shifts) | 3.1, 3.2 |
    | §7(ii), §7(iii) (contraction, volume bound) | 3.3(ii), 3.3(iii) |
    | §11(i), §11(ii) (capped motions) | 4.1(i), 4.1(ii) |
    | §12 (the named statement) | 4.2, (AC)_k |
    | §13(iii) | 4.3(iii) |
    | §14 (finite orthogonality test) | 4.4 |
    | §18 (simultaneous refinement) | 5.4 |

  - Part VI §§5, 7, 9, 12, 15, 16 are translated through Part VI's triage and design, not yet written.
  - MUNR's filed §§3, 4(a), 4(d), 8, 10(a) are, in MUNR's README at #7675: 2.4, 2.5 (ultrametric inequality and other norm properties), 1.4 (completeness), Layer 3 (3.1, 3.4, 3.6), 5.4–5.5 (spherical completeness) and 6.4(a) (specialisation). MUNR's own Downstream consumers list Layer 3, §2.5, §5.5 and §§6.4–6.5 for this part.
  - Part II's additions are at the ids its design fixes; its submitted design (#41749 at c1bd49c) has A-DDR = DerivedDeRhamCohomology §0.27 (clauses (a)–(g)), A-DVF = DefectOfValuedFields §2.7 (clauses (a)–(d)) and A-LFR = LocalFieldsRamificationPartII §5.7 (clauses (a)–(c)). The filing's "LFR-II §5.3 (A-LFR)" is that §5.7; §5.3 itself is the Abhyankar inequality.
- **G6. Levels are unramified Galois extensions (generality).** For D complete under an ultrametric absolute value of rank one, M ⊇ D finite Galois: M is a level over D exactly when the inertia group of M/D is trivial, that is, exactly when M/D is unramified in the sense of LocalFieldsRamificationPartII §2.3 (the inertia group consists of the γ with |γ(x) − x| < 1 for every integral x, by §2.2). The filing calls this a comparison; the design states it as a statement of §1(b) and derives from LocalFieldsRamificationPartII §§2.2–2.3 every fact of §1(b) it can (common levels are composita of unramified extensions; a separable polynomial whose integral roots are pairwise at distance 1 has separable reduction, so its splitting field is unramified; an unramified extension has an integral element of trace 1). The definition stays as filed, for arbitrary D, because marked embeddings refer to it.
- **G7. One owner for the perturbation along a p-basis (Part IV's G12).**
  - Filed §1(a) is a statement about ring maps from a normed field E of characteristic p with a finite p-basis of distortion ≤ a into an ultrametric normed ring A. Part IV's T6 perturbs motions along such a p-basis (NA/BoundedSeries/Perturbation.lean:30, 49), which is the case A = B(L) of §1(a)(ii).
  - Rule: if Part IV's accepted design states the general perturbation as a section, this part cites it and drops its own copy. Otherwise this part states §1(a) in the filed generality as T1, and Part IV's T6 keeps its outline step.
- **G8. The two supplier additions.** Both are filed as "general statement" additions and are kept as such (a filed addition is not withdrawn). Each is a new section at the end of the named layer of a roadmap on main. On *Needs:* lines the design cites each by the layer it ends, with its title; elsewhere by its id.
  - *Intersections and the Frobenius chain of a p-independent family* (filed in §3's Needs), at the end of DerivedDeRhamCohomology Layer 0. Its id is the next free one when the design is written: Part II's design plans §0.27 and Part III's design §0.28 there. Its route uses DerivedDeRhamCohomology §0.23 and A-DDR (f) only. Filed §7's "Frobenius tower" is the case |y| = p-rank − 1 of this chain; the design calls both the *Frobenius chain* (G11).
  - *Krasner's lemma, closed-subfield form* (filed in §14's Needs), at the end of DefectOfValuedFields Layer 4. Part VI's filing also adds a section there (the closure of a subfield separably closed in a henselian field); whichever lands first takes the next id, and this part cites Part VI's section as the comparison the filing names. The statement is kept as filed, for every nontrivially normed field, with the Newton route; for ultrametric norms the route through DefectOfValuedFields §4.1's Krasner lemma is the Check. If DefectOfValuedFields' maintainers decline the archimedean case, the ultrametric form is what §14(iii) uses.
- **G9. Generality.** The filed statements are general: every prime p, every p-degree n, any ultrametric Z where the Lean allows it, no dimension bound. Points for the design:
  - (a) §1(a)(iii) holds for any normed commutative ring A, as filed; §2(i)'s second clause needs no ultrametricity (the filing notes the Lean omits it).
  - (b) Levels: G6.
  - (c) Gauss cylinders. Orthogonality of the monomials τ(r, j) over K says that the K-algebra map K[ℝ × ℕ] → F is isometric for the Gauss norm of A-LFR (b) with weight (r, m) ↦ e^r (the filing's own comparison). The design defines a Gauss cylinder through that Gauss norm (an isometric K-algebra map of the monoid algebra with dense image and the specialisation clause), not through a new orthogonality notion. The name is taken on main: ProbabilisticAndMetricNumberTheory §4.4 calls the cylinder sets of the Gauss map "Gauss cylinders". The design renames the object (G11).
  - (d) PA_p is proved in Part IV's form, with the perfect subfield k with all radii and k(x) dense (Part IV G7). This part does not claim a k-free form.
  - (e) Universes: the Lean puts k and K in one universe in §§14(i), 15, 17, 18 and builds F in the universe of K; Part III's statements do the same. The design keeps this and says so.
  - (f) The named statements are proved as theorems, not as implications. "Given Part VI" in the filing is a status word: the routes use Part VI's theorems, which are theorems of the tree once Part VI is. In Suggested.lean, DE_p, PA_p and (AC)_k appear as theorems.
- **G10. Closing the family.** Filed §19 is a record of which closed terms of OAI26lib close what, up to Part I's theorem. No part of the family states the unconditional theorems it records, and only this part can, since it is the last. Part II's triage (its G12) and Part V's triage (Consumers) both name the missing assembly. So, beside the record, which stays:
  - T19(b): for every perfect field k of prime characteristic, Part III's 4.3(iii), 4.4 and 5.4 hold without the hypothesis (AC)_k;
  - T19(c): GAR_k holds for every such k (Part II 9.2, with Part III 5.4 and Part V 7.4);
  - T19(d): (R)_k and (R₀)_k hold for every such k (Part I 7.2 and 8.1).

  Each is T1 from the cited theorems; nothing new is proved. Risks says what this asserts.
- **G11. One name per object.**
  - "Frobenius tower" (filed §7) is used on main by AutomorphicBundles §10.2 for another object; the design says *Frobenius chain*, as the DerivedDeRhamCohomology addition does.
  - "Gauss cylinder" (filed §14) is renamed (G9(c)); for example *Gauss monomial extension*. The design checks the new name with `roadmaps grep`.
  - "Level" is renamed *unramified level* or kept with G6's equivalence stated at its definition; "close", "marked embedding", "rigid", "averaging", "oscillation", "residue witness" have no other meaning in the family.
  - "Motions for finite tests" (filed §16, ring maps K → K[[T]] tested by log|·|) is not Part III's capped-motion "finite test" (its 4.1); the design keeps the two names apart.
- **G12. Ids and layers.**
  - The design uses `### k.n` ids and gives a table from each filed § to its id. No roadmap cites this part's filed numbers except in prose ("Part VII §18", "§19" in the triages of Parts III–V).
  - Dependencies, from the filed Needs (own sections only):

    | filed | needs |
    |---|---|
    | §1 | — |
    | §2 | §1 |
    | §3 | §§1, 2 |
    | §4 | — |
    | §5 | §§1, 2 |
    | §6 | §5 |
    | §7 | — (the DerivedDeRhamCohomology addition) |
    | §8 | §7 |
    | §9 | — |
    | §10 | §1 |
    | §11 | §§2, 3, 4, 6 |
    | §12 | §§1–3, 7–11 |
    | §13 | §12 |
    | §14 | — (the DefectOfValuedFields addition) |
    | §15 | §§13, 14 |
    | §16 | — |
    | §17 | §§15, 16 |
    | §18 | §17 |
    | §19 | §§12, 13, 18 |

  - The filed layering (§§1–6, 7–13, 14–18, 19) respects these dependencies and is named by its mathematics. §§14 and 16 depend on no earlier own section, so the design may open Layer 3 with them. Layer 2 has seven sections and may split after §10 ("Frobenius chains, oscillation, rank descent and the shift"; "rigid bases and the descent").

## Final targets

Conventions: p is prime; "of characteristic p" is Mathlib `CharP`; ultrametric is `IsUltrametricDist`. (H) is as filed: Z an ultrametric normed field of characteristic p, algebraically closed and complete, and (k, F, Ω, t, μ) a defect field of p-degree n in Z (Part IV T5). Subfields of Z carry the restricted norm. Locators are files of OAI26lib at commit 25d68c0 with the filing's abbreviations (RES, AR = RES/Arcs, AP = RES/Approximation, S = RES/Simultaneous, NA, UR = NA/Unramified, GC = NA/GaussCylinder, FR = RingTheory/Frobenius). "Checked" means the declaration was read at that line through the sources service.

**T1. Perturbation along a p-basis; levels** (filed §1).
- (a) E a normed field of characteristic p, x a finite p-basis of distortion ≤ a, A an ultrametric normed commutative ring: (i) uniqueness of ring maps E → A agreeing on x and within d·|y| with a·d < 1 of a contractive one; (ii) for complete A, existence of a ring map with prescribed values Y_i within u·|x_i| of a contractive f (a²u < 1), within a·u·|y| of f, an isometric automorphism when A = E complete and f the identity; (iii) for any normed commutative A, maps within d < 1 agree on every element with all p-power roots, in particular on perfect subfields. One owner with Part IV (G7).
- (b) Levels as filed, their facts (D complete, Z ultrametric and algebraically closed), and G6's equivalence with unramified Galois extensions.
- Checked: FR/Perturbation.lean:157 (`IsPBasis.perturb_unique`), :167 (`eq_of_iterated_roots`); UR/Basic.lean:60 (`IsLevel`), :66 (`InLevel`); UR/Extension.lean:289 (`exists_level_split`).
- Status: (a)(i), (iii) T1; (a)(ii) T2; (b) definition source form, facts T2, G6's equivalence T1 from LocalFieldsRamificationPartII §§2.2–2.3.

**T2. Marked embeddings** (filed §2, source form). Definitions (close maps, marked embeddings for Y, rigidity, A_Y(M), Galois stability, reflection of closeness) and statements (i)–(v) as filed: close maps agreeing on a p-basis of distortion 1 are equal and fix perfect subfields; extension of a close map to a close automorphism of a complete M; restriction from a level; finiteness of finitely generated subgroups of A_Y(M) when Y contains a p-basis of finite distortion; a finite Galois-stable H ⊇ S with the frame bound |σ(g)/g| ≤ 1.
- Checked: AR/MarkedEmbedding.lean:315 (`automorphisms.finite_closure`), :379 (`automorphisms.exists_finite_galoisStable`).
- Status: (i), (iii) T1; (ii) T1 given T1(a)(ii); (iv), (v) T2.

**T3. Fixed fields and descending chains** (filed §3). Statements (o)–(vi) as filed, ending with: under (H), if (X; D) is admissible and no admissible (X; C) has C rigid for k[X], there is a strictly decreasing chain C_0 ⊋ C_1 ⊋ … of subfields of D with every (X; C_i) admissible, D/C_i finite separable and D reflecting closeness over C_i.
- Checked: AR/DefectField.lean:291 (`CoordinateBasis.iInf`), :387, :391; AR/FixedField.lean:436 (`AdmissibleBasis.exists_descending_chain`).
- Status: (o) T1 with the DerivedDeRhamCohomology addition (G8); (i) T1; (iv) T1 given T1(b), T2(ii), (v); (vi) T1 given (iv), (v); (ii), (iii), (v) T2.

**T4. Unit balls and traces** (filed §4, source form). Definition and statements (i)–(iv) as filed.
- Checked: AR/TraceBounds.lean:232 (`lift`), :299 (`of_frame`), :372 (`frame_of_conjugates`).
- Status: (i), (ii) T1; (iii), (iv) T2.

**T5. Averaging** (filed §5, source form). Definition as filed. Statement: under (H), for (X; D) complete, M a level over D, H ⊆ A_{k[X]}(M) finite and Galois stable over D, and a ∈ D moved by exactly 1 by every σ ≠ 1 in H, the pair (H, a) has an averaging.
- Checked: AR/Averaging.lean:224 (`Averaging`), :572 (`exists_averaging`).
- Status: T2.

**T6. The order bound** (filed §6). Under (H) and the hypotheses of T5 with a Cartier datum Π of (X; D), basis change g ∈ U_s(D) with |σ(g)/g| ≤ 1 on H and Plücker action of degree N: |H| ≤ B(Π) = p^J with J = q·s²·p^(q·r), q = N(N + 1), r the p-rank of κ_D (0 if infinite). The bound depends on Π only. B(Π) is Part VI's decimation bound (filed Part VI §9), imported.
- Checked: AR/EmbeddingBound.lean:386 (`card_le_degreeBound`), :338 (`card_le_of_interpolation`, private); AR/Decimation.lean:58 (`jetCount`), :63 (`degreeBound`).
- Status: T2 (route through Part VI §16).

**T7. Frobenius chains and residue witnesses** (filed §7). (i) A family of codimension one in D has a Frobenius chain starting at D, with the filed properties (case of the DerivedDeRhamCohomology addition). (ii) Under the witness and distortion hypotheses as filed, (z, g) is an orthonormal p-basis of A_m.
- Checked: AR/FrobeniusTower.lean:285 (`FrobeniusTower.orthonormalPBasis`).
- Status: (i) T1 with the addition; (ii) source form, T2.

**T8. Oscillation** (filed §8, source form). Definition and statements (i), (ii) as filed.
- Checked: AR/Oscillation.lean:286 (`exists_residueWitness`), :333 (`exists_oscillation`).
- Status: (i) T1; (ii) T2.

**T9. Full residue rank descends** (filed §9). Statements (i)–(iii) as filed; (iii): under (H), no complete coordinate basis has zero coordinates.
- Checked: AR/RankDescent.lean:105 (`CompleteCoordinateBasis.fullResidueRank_of_extension`), :152 (`not_completeCoordinateBasis_empty`).
- Status: (i) T1; (ii), (iii) T2 (routes through Part VI §§7, 15).

**T10. The nontrivial shift** (filed §10). (i) for a complete ultrametric F of characteristic p with a finite p-basis, as filed; (ii) under (H), for (X; D) complete with m + 1 coordinates and D rigid for k[X], some c ∈ k^× and a motion of D with X_0 ↦ X_0 + cT, X_j fixed (j > 0), whose reduction is not trivial.
- Checked: NA/ContractiveRadius.lean:272 (`exists_maximal_shift`); AR/NontrivialShift.lean:123 (`isTate_of_rigid`), :194 (`exists_shift_nontrivial_reduction`).
- Status: T2 (routes through Part VI §§12, 15, 16).

**T11. Rigid bases** (filed §11). Under (H): if (X; D) is admissible, a ∈ D, u ∈ k[t] with |u − a| ≤ 1, and every marked embedding σ ≠ inclusion of D for k[X] has |σ(a) − a| ≥ 1, then some C has (X; C) admissible and C rigid for k[X].
- Checked: AR/RigidBasis.lean:276 (`exists_with_trivial_compatible_embeddings`), :455 (`exists_rigid_basis`).
- Status: T2 (routes through Part VI §§5, 15).

**T12. Dropping a coordinate; DE_p** (filed §12).
- (i) Under (H): if (X_0, …, X_d; D) is admissible with D rigid for k[X], some B has (X_1, …, X_d; B) admissible with B rigid for k[X_1, …, X_d].
- (ii) **DE_p holds** for every prime p: no complete, algebraically closed, ultrametric normed field of characteristic p contains a defect field of any p-degree (Part IV T14(a)). Check as filed: for n = 0 the defect clause fails, so the statement reduces to the base of the induction.
- Checked: AR/BasisDescent.lean:317 (`exists_admissibleBasis_tail`), :398 (`DefectField.isEmpty`, whose proof is the induction of the filed route).
- Status: (i) T2; (ii) T1 given (i), T9(iii), T1(a)(i) and Part IV T3, T4, T5.

**T13. PA_p** (filed §13). **PA_p holds** for every prime p (Part IV T14(b)): a complete ultrametric normed field F of characteristic p with a perfect subfield k with all radii and a p-basis x ∈ F^n with k(x) dense, whose residue field has no n p-independent elements, carries a ring map F → F[[T]] that is a potent arc of radius 1.
- Checked: AR/RationalPotency.lean:67 (`exists_potent_arc_of_residue_rank_lt`, hypotheses as stated).
- Status: T1 given T12(ii), Part IV T4(ii) and the residue lift of Part IV T3(iii) (FR/ResidueBasis.lean:142–200).

**T14. Gauss cylinders** (filed §14, renamed, G9(c)). Definition through the Gauss norm of A-LFR (b). (i) over every ultrametric K with dense norm image, in the universe of K, there is a complete ultrametric F with such an extension; (ii)–(v) as filed (perfect subfield with all radii containing the scales; dense p-bases of length n + 1; no n + 1 p-independent residues when trdeg_k gr(K) < n; restriction of potent arcs constant on the scales).
- Checked: GC/Basic.lean:36 (`GaussCylinder`), :243 (`exists_of_denselyNormedField`); GC/PBasis.lean:136 (`mem_of_separable_of_close`, the closed-subfield Krasner lemma of G8), :199, :226; GC/Reduction.lean:161 (`not_isPIndependent_residue`), :231 (`isPotentArc_comp`).
- Status: definition source form; T2.

**T15. Potent extensions of function fields** (filed §15). k perfect of prime characteristic p; K an ultrametric normed field and k-algebra of characteristic p in the universe of k, essentially of finite type over k, with |c| = 1 on k^×; x ∈ K^n a p-basis of finite distortion with trdeg_k gr(K) < n for v = log|·|. Then K has a potent extension.
- Checked: AP/RankOne.lean:129 (`hasPotentExtension_of_graded_trdeg_lt`), :143 (its use of T13).
- Status: T1 given T13, T14 and Part IV T3(ii).

**T16. Motions passing finite tests** (filed §16, source form). An ultrametric normed field of characteristic p with a potent extension and a p-basis x of finite distortion has motions for finite tests on x (definition as filed).
- Checked: AP/Specialization.lean:224 (`hasMotionForFiniteTests_of_hasPotentExtension`).
- Status: T2.

**T17. Motions at the first non-Abhyankar scale** (filed §17). Statement as filed: for k perfect of prime characteristic, K essentially of finite type over k in one universe, v : K → 𝕍 a log valuation trivial on k, R > 0 with β_R fixing every value of v, v not Abhyankar and v∘α_R Abhyankar, some finite p-basis x of K orthogonal for v∘α_R admits, for every loss bound C·R, finite H, real N and J : ℕ → ℕ, a formal motion σ of K polynomial of degree ≤ d on x that does not contract v at some c and passes the tests on H up to order J(d), with margin N·R beyond d.
- Checked: AP/FiniteMotion.lean:255 (`exists_motion_of_not_isAbhyankar`, hypotheses as stated).
- Status: T2.

**T18. (AC)_k holds** (filed §18). For every perfect field k of prime characteristic, Part III's named statement (AC)_k (its 4.2) holds: with A ⊆ K finitely generated over k with fraction field K (k, K in one universe), M ⊆ K finite, v : K → 𝕍 a log valuation trivial on k contracted at its cost by every capped motion for M, and R > 0 with β_R fixing every value of v, if v∘α_R is Abhyankar then v is Abhyankar.
- Checked: S/CappedMotion/Abhyankar.lean:85 (`isAbhyankar_of_coarsening`; hypotheses as stated).
- Status: T1 given T17, Part III 4.1(i), (ii), 2.4(ii), 3.3(iii), 1.4, 1.5 and the rescaling of S/FormalMotion/Rescaling.lean:167 (taken by statement, as filed).

**T19. Closing the family** (filed §19 and G10).
- (a) The record, as filed: which closed term of OAI26lib proves DE_p, PA_p, (AC)_k and each statement up to Part I's (R)_k.
- (b) For every perfect field k of prime characteristic: the finite orthogonality test (Part III 4.4), "contracted by every capped motion implies Abhyankar" (Part III 4.3(iii)) and simultaneous refinement (Part III 5.4) hold without hypothesis.
- (c) GAR_k holds for every such k (Part II 9.2, given (b) and Part V 7.4).
- (d) (R)_k and (R₀)_k hold for every such k (Part I 7.2, 8.1, given (c)).
- Status: (a) record; (b)–(d) T1 from T18 and the cited theorems. Locators as filed in §19: S/CappedMotion/Orthogonality.lean:97, S/Extension.lean:282, RES/Graded/MarkedAlgebra/Orbit.lean:175, RES/Graded/AffineResolution.lean:24, RES/Supported.lean:50.

**Suggested.lean.** Headlines only: T12(ii) (DE_p, as Part IV's proposition, proved), T13 (PA_p), T18 ((AC)_k), T19(b)–(d), and the main steps T6, T11, T12(i), T14(i), T15 and T17, with the definitions they need that Parts III and IV do not supply (levels, close maps, marked embeddings, rigidity, the renamed Gauss cylinders). It imports the Suggested modules of MUNR and of Parts I–VI once they are on main, and none of the additions' statements (they live in their suppliers).

## Suppliers

Merge-order positions are those of board/merge-order/ORDER.txt; "not placed" means not yet in it.

- **ResolutionInPositiveCharacteristicPartIV** (not placed; design available): T1–T5, T9–T11, T13, T14 (G5).
- **ResolutionInPositiveCharacteristicPartVI** (not placed; target claimed): filed §§5, 7, 9, 12, 15, 16 (G5).
- **ResolutionInPositiveCharacteristicPartIII** (not placed; design submitted): 1.1–1.5, 2.3, 2.4, 3.1–3.3, 4.1, 4.2 ((AC)_k), and 4.3(iii), 4.4, 5.4 for T19 (G5 table).
- **ResolutionInPositiveCharacteristicPartII** (not placed; design submitted): its additions A-DDR (a), (d), (f), A-DVF (a), (b), (d), A-LFR (a), (b), at the ids its design fixes; 9.2 for T19(c).
- **ResolutionInPositiveCharacteristicPartV** (494; design accepted): 7.4 (RC_k), for T19(c).
- **ResolutionInPositiveCharacteristic** (Part I, 461; draft roadmap PR #7690): 4.2, 7.2, 8.1 for T19(d); its Conventions for status words.
- **MetricUltraproductsOfNormedRings** (510; open PR #7675): 1.4, 2.4, 2.5, Layer 3, 5.4, 5.5, 6.4, 6.5.
- **DefectOfValuedFields** (454): §§1.1, 2.5, 4.1, 8.1; the closed-subfield Krasner addition at the end of Layer 4 (G8).
- **LocalFieldsRamificationPartII** (452): §§2.2, 2.3 (G6), 5.1.
- **AdditivePolynomialsAndWoundUnipotentGroups** (206): §2.3 (additive polynomials of finite Galois-stable subgroups), for T5.
- **PadicDifferentialEquationsAndRigidCohomology** (142): §RD.0.51, comparison for T3(ii).
- **DerivedDeRhamCohomology** (33): §0.23; the Frobenius-chain addition at the end of Layer 0 (G8).
- **Tau Ceti** (found at the pin): `TauCeti.IsPBasis`, `TauCeti.IsPIndependent`, `TauCeti.upperUnitriangularGroup`, `PowerSeries.HasGaussNorm.subring`, `TauCeti.SphericallyCompleteSpace`.
- **Mathlib** (found at the pin): `IsGalois`, `IsGalois.fixedField_fixingSubgroup`, `FixedPoints.finrank_eq_card`, `trace_eq_sum_embeddings`, `Field.exists_primitive_element`, `Lagrange.interpolate`, `ContractingWith`, `Ultrafilter`, `Filter.hyperfilter`, `Real.exists_nat_abs_mul_sub_round_le`, `IsKrasner` (comparison for G8), `PowerSeries`, `PerfectRing`, `IsAlgClosed`, `DenselyNormedField`.

## Consumers

- None in the tree yet; this is the last part of the family.
- T19(d) is the unconditional form of what Part I's Downstream consumers name: LogicAndDefinabilityInNumberTheoryPartII takes RS(𝔽₂) as a hypothesis, which is Part I's (RS)_k at k = 𝔽₂; DivisorClassesOnSurfacesOverFiniteFields records (R) without using it. Either could cite T19 if placed after this part.
- General statements other roadmaps may reuse: T1(a), G6's equivalence, T2(iv), T3(i)–(ii), T4, and the two additions.

## Sources

- **OAI26lib.** The formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0 (the update of December 19, 2026, which adds family 386).
  - Apache-2.0 on the publisher's own repository (author-page), certified; recorded in `sources.toml` under the key Parts I and III–V use.
  - Machine-written and not refereed. Read as text through the sources service; nothing was built or run.
  - Every filed locator checked is listed under the final targets and in the manifest's version note; all agree with that commit.
  - No manuscript of the collection states this material; the filing says it is described only in docstrings.
- **Roadmaps of the tree and the board** (no texts needed): the designs of Parts II and III at their submitted heads, Part IV's and Part V's triage files, Part VI's filing (board issue #40830), Part I's package README, MUNR's README at #7675, and the supplier sections above, read on main.
- No book or paper is cited in the filing. Background facts are cited at their homes in the tree (LocalFieldsRamificationPartII, DefectOfValuedFields, AdditivePolynomialsAndWoundUnipotentGroups, PadicDifferentialEquationsAndRigidCohomology), which carry their own sources.

No source is paywalled or missing, and no references request is filed.

## Risks

- **What the family asserts.** T19(d) is resolution of singularities, in the log form (R)_k, for every perfect field of positive characteristic in every dimension. The published literature has it up to dimension three. The only source is an unrefereed, machine-written Lean library that was not built here. T12(ii), T13 and T18 already imply T19(d) through Parts I–III and V, so G10 adds visibility, not a new claim. The maintainers should know this before accepting the design.
- **Outline routes.** Many statements are T2 with outline routes taken from the Lean: T1(a)(ii), T1(b), T2(iv)–(v), T3(ii)–(iii), T3(v), T4(iii)–(iv), T5, T6, T7(ii), T8(ii), T9(ii)–(iii), T10, T11, T12(i), T14, T16, T17. The design must write them as mathematics in its own words. T5, T6, T10 and T11 are the deepest, and they rest on Part VI's statements, which are themselves mostly outlines.
- **Four siblings are not settled.** Part IV's design has not started; Part VI is not triaged; Parts II and III are submitted and unaccepted, and disagree with each other (both plan LocalFieldsRamificationPartII §5.7 and DefectOfValuedFields §8.5; Part II plans DerivedDeRhamCohomology §0.27, Part III §0.28). Every translation in G5 and the id of the Frobenius-chain addition (G8) wait on those designs. The design of this part should start after Parts IV and VI have accepted designs.
- **Additions to suppliers on main.** At the package stage the section check reads no additions, so the citations of the two additions (and of Part II's) stay unresolved until they are ported. The design cites them by layer on *Needs:* lines (G8).
- **MUNR is not on main** (open PR #7675, merge order 510). This part cannot be ported before it.
- **Statability.** Marked embeddings and A_Y(M) quantify over ring maps between subfields of Z; levels are subfields with a Galois condition; Gauss cylinders are maps out of ℝ × ℕ with a specialisation clause; T17 and T18 quantify over formal motions and functions ℕ → ℕ. All are statable at the pin with Mathlib `Subfield`, `RingHom`, `IntermediateField` and Part III's carriers. The simultaneous Dirichlet step of T14(i) may need a short proof (G4).
- **Size.** Nineteen sections, a closing layer and two additions. G12 allows Layer 2 to split.
