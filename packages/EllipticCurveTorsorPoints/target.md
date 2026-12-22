Verdict: design
Name: EllipticCurveTorsorPoints
Base: none
Owner: none

# Elliptic curve torsor points, Part I: heights and twists on an elliptic curve over ℚ, the Tate–Shafarevich group inside classes of twists, and the finiteness of classes of bounded period

Filed as board issue #42643. The filed text (`packages/EllipticCurveTorsorPoints/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C8 and the general statements G1–G5 below. The report
(`reports/TARGET-EllipticCurveTorsorPoints.md`) records the searches, the checks of the filed
statements against the formal library, the manuscript and the pinned libraries, and the consumer
census.

The most important items:
- **New roadmap, Part I of a five-part family.** Parts II–V are their own board targets (#42644–
  #42647) and cite this part by filed number. Nothing on main or at an open head plans twists of
  an elliptic curve as cocycles on Aut(ℂ) with local centres, the collection's Green function and
  height on a metrized theta model, or the descent of §§14–17. TateShafarevichFiniteness (main)
  owns the reduction of finiteness to a period bound and says the manuscript's objects lie
  outside it; this part is one of those objects' homes.
- **G4.** The height of §4 is the Néron–Tate height: through a frame (§15), it equals Tau Ceti's
  `canonicalHeight` divided by 2[K : ℚ]. The route is short (Tau Ceti
  `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff`). The filing declines this comparison;
  this brief makes it a final target beside the filed laws.
- **G5.** The descent of §16 is an identification: λ_j maps Ш_loc(W/ℚ) onto the classes of twists,
  and (LE) gives the finiteness of Tau Ceti's `WeierstrassCurve.sha` over ℚ, the object of
  TateShafarevichFiniteness 3.1.
- **Three additions, re-scoped by search.** The Cauchy–Schwarz addition (A1) is new everywhere. Of
  the division-field addition (A2) and the period–orbit addition (A3), the pinned Tau Ceti and
  ExplicitNumberFields 0.7 already state part; only the rest is requested (C5).

## Scope

This is a new roadmap, Part I of a five-part family:

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | this roadmap | #42643 | parameters; heights on a metrized theta model; twists, their fields, hardness, division fields, the splitting field of a killed cocycle, the approximation property (definition); classes, frames, Ш inside classes of twists, bounded periods |
| II | EllipticCurveTorsorPointsPartII | #42644 | approximation and rounding in number fields, scaling to a budget, the root discriminant from a covered spanning family, covariant sections, Siegel's lemma with congruences |
| III | EllipticCurveTorsorPointsPartIII | #42645 | sections of theta bundles as functions on points, the total height of their zeros, small spanning sections, root discriminants from sections |
| IV | EllipticCurveTorsorPointsPartIV | #42646 | the approximation property of §13 holds (two prescribed reductions) |
| V | EllipticCurveTorsorPointsPartV | #42647 | one Galois field for all requests; the reduction of finite Ш over ℚ to seeds |

The family restates, exactly as the source collection's Lean has them, the objects of its
elliptic proof of the finiteness of Tate–Shafarevich groups over ℚ. Part I owns:

- **Layer 1, parameters** (filed §1). The parameter u, the filter of large u, the fixed constants
  and the derived sizes; edges, horiz and tag on Γ = (ℤ/D)².
- **Layer 2, heights on a metrized theta model** (filed §§2–5). Points over subfields of ℂ and
  algebraic points; the local Green function, the chord and the exact quasi-parallelogram law;
  rigidity of bounded quadratic functions; transport across automorphisms and worlds; the
  canonical height with its laws; Cauchy–Schwarz for nonnegative quadratic functions (A1);
  clearing the slack, a point of given depth, density.
- **Layer 3, twists and their fields** (filed §§6–13). Twists (cocycles on AutC with algebraic
  values, smooth, with centres at every pad and a real point), the twisted action, fields of
  definition and orbits, normal closures, hardness, division fields, inertia and ramification at
  primes of good reduction, the splitting field of a killed cocycle and its cost, and the
  approximation property as a definition.
- **Layer 4, classes and the Tate–Shafarevich group** (filed §§14–17). Boundaries, Class(E), the
  class and period of a twist, shift and scaling; frames of a Weierstrass curve over ℚ; the map
  from H¹(ℚ, W(ℚ̄)) into Class(E) and Ш_loc(W/ℚ) inside the classes of twists (headline); the
  finiteness of classes of bounded period (headline) and the reduction to unbounded periods
  (headline).
- A closing subsection (filed §18) on what the manuscript M2 states.

Boundaries:
- **Not here: the proof of the approximation property.** §13 defines it; Part IV proves it (the
  collection's `approx`, Seed/Approx.lean, located only). No statement of this part takes it as a
  hypothesis.
- **Not here: the reduction to seeds** (Part V §20(b)), nor anything of Parts II–V. Nothing here
  uses a later part.
- **Not here: the reduction of finiteness to a period bound for abelian varieties.**
  TateShafarevichFiniteness (main) owns it, with the native Ш, Selmer groups and the
  descent at prime powers. This part cites its 3.1 for comparison and in G5(g).
- **Not here: the supplier objects.** Theta models, metrized theta models, worlds, the disc
  function, quadratic functions, the slack, the metric datum: EllipticCurveEnvironments Parts I–III.
  Subfields of ℂ, AutC, pads, local differents, places, adelic sums: LocalDifferentsThroughEmbeddings
  Parts I–II. R_K and finite places: PressureLawsAndTaggedPackets (Part I) Conventions; Unram and
  diffLog: PressureLawsAndTaggedPacketsPartIII 3.6.
- **Not here: abelian varieties.** The collection's twists of ambient abelian varieties
  (SAV/Twist/Action.lean) are not restated by any part of this family;
  SmallSectionsOnAmbientAbelianVarietiesPartIII restates their action calculus in its Conventions
  (see G1).

**Consolidation.** Every open target and design on the board was compared by object (report). No
merge:
- *EllipticCurveTorsorPoints Parts II–V* (#42644–#42647) are this family's later parts; they cite
  Part I by filed number and plan disjoint layers.
- *EllipticCurveEnvironments I* (#43078, design) and Parts II–III (#42588, #42589) own the theta
  model, metrics, the disc function, quadratic functions and the slack, which this part cites. ECE's
  triage lists this part as a consumer.
- *LocalDifferentsThroughEmbeddings I* (#43302, design) and Part II (#42587) own subfields of ℂ,
  pads, localDiff, inertia, worlds and asum, and the class of laws of local differents. Their
  triage lists this part as a consumer.
- *AmbientAbelianVarietiesPartIII* (#42679) states canonical weights and heights on ambient abelian
  varieties, the analogue of §4 there; it cites this part's §§3(d), 4(c) and (A1): a consumer.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741) restates the general action calculus of
  SAV/Twist (fields of definition, orbits, the orbit–degree formula), of which §7 here is the case
  of the twisted action; it cites §13(c) here: a consumer (G1).
- *TateShafarevichFiniteness* (main, from the board's TorsorPointsAndPairingIncrements…
  package) is a supplier for comparison (C4).
- No other target or design plans twists over Aut(ℂ), Green functions of theta models or classes
  of twists.

### Conventions (binding on the design)

- **C1, section ids.** Parts II–V, AmbientAbelianVarietiesPartIII and
  SmallSectionsOnAmbientAbelianVarietiesPartIII cite this part by filed number and letter (report,
  census). Keep them:
  - Layer 1: 1.1; Layer 2: 2.2–2.5; Layer 3: 3.6–3.13; Layer 4: 4.14–4.17. If a check refuses ids
    that are not contiguous, use 1.1, 2.1–2.4, 3.1–3.8, 4.1–4.4 and give a table.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n.
  - New clauses take the next free letter of their section: G1 is 3.7(e) and 3.8(d), G2 is
    3.10(e), G4 is 4.15(c), G5 is 4.16(f)–(g). Filed §18 is a closing subsection, "Relation to the
    manuscript", not a `### k.n` target.
  - The notation names (twist, T(K), field_T, O_K, Stab, hull, ℚ(E[m]), split_T, Input, Fine,
    Often, Approx, Class, period, Ш_loc, (LE)) stay; consumers cite them.
- **C2, citations of the sources.**
  - M2 is OAI26TSF. Cite it by printed numbers and pages, checked against the PDF (report): §1.2
    with the sequence (1.1) and Definition 1.2 (p. 2); Definition 2.2 (p. 17); Proposition 2.4
    (p. 18).
  - The formal library is OAI26lib. Cite it by file path and declaration name, never by line. The
    filed ranges "File.lean:a–b" become names: for instance Twist/Defs.lean has `Twist`, `twist`,
    `Defined`, `Killed`, `Hard`, `field`; Green/Height.lean has `quadratic_cauchy`,
    `height_parallelogram`, `height_nonneg`, `sqrt_height_sum`, `height_sum_le`;
    Twist/Approx.lean has `Input`, `Fine`, `Often`, `Approx`; Descent/Class.lean has `boundary`,
    `Class`, `toClass`, `period`, `period_dvd_orbit`, `exists_killed`; Descent/Local.lean has
    `liftH_twist`, `reduceToTwists`; Descent/Bounded.lean has `finite_period`,
    `reduceToUnbounded`; Statement.lean has `cocycles`, `H1`, `res`, `localization`, `Sha`,
    `MainStatement`.
  - The manuscript is a comparison only (the closing subsection), never a route input.
- **C3, citations of the suppliers.** Where a filed citation names a roadmap section for a fact
  that the pinned Mathlib or Tau Ceti states, cite the declaration in the route and keep the
  section as the plan's owner. Corrections to filed citations:
  - **LocalDifferentsThroughEmbeddings §8(b), statements 7 and 8.** The filing derives them "without
    the class" from the §8 Remark. That design (its G1) proves the nine statements
    unconditionally as 3.8(g) and makes the Remark's inequality Σ_(p∈s) v_p(n)·log p ≤ log n its
    3.8(i). Cite "LocalDifferentsThroughEmbeddings 3.8(g), statements 7 and 8" and "3.8(i)" in
    §11(b)–(c).
  - **PressureLawsAndTaggedPacketsPartIII, Notation and conventions.** Its design states Unram and
    diffLog as definitions in 3.6 (filed §6, its T6). Cite "PressureLawsAndTaggedPacketsPartIII
    3.6 (Unram, diffLog)".
  - **PressureLawsAndTaggedPackets (Part I), Conventions** (open pull request #7656) has R_K and the
    finite places (p, ι : K → ℂ_p), as filed.
  - **§8(c).** Mathlib `Subgroup.exists_index_le_card_of_leftCoset_cover`, as filed.
  - **§17(a).** Mathlib `NumberField.finite_of_discr_bdd`, as filed.
  - **§4(c), §4(b).** Mathlib `discrim_le_zero`, `Rat.denseRange_cast`,
    `Finset.sum_mul_sq_le_sq_mul_sq`, as filed. The comparison `LinearMap.BilinForm.apply_sq_le_of_symm`
    needs values in the scalar ring and does not give (c) (checked).
  - **§10 Remark.** Tau Ceti `WeierstrassCurve.Affine.Point.reductionHom_map_of_mem_inertiaSubgroup`,
    `WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup`,
    `WeierstrassCurve.torsionGaloisAction_eq_one_of_mem_inertiaSubgroup` exist as filed.
  - **§9, §11.** Tau Ceti `WeierstrassCurve.divisionField` with `isGalois_divisionField` is the
    division field over a field inside a separable closure; the Remark of §9 compares ℚ(E[m])
    with it through a frame.
- **C4, direction of supply.**
  - Suppliers: EllipticCurveEnvironments I–III, LocalDifferentsThroughEmbeddings I–II,
    PressureLawsAndTaggedPackets I (#7656), PressureLawsAndTaggedPacketsPartIII, the roadmaps on main
    under Suppliers, Mathlib and Tau Ceti. All precede this roadmap in the merge order. None of the
    family's suppliers cites this part (checked: ECE and LDTE list it as a consumer only).
  - No Needs line names a consumer: never Parts II–V, AmbientAbelianVarieties or SmallSections.
  - Comparisons stay in Remark or Compare lines, not Needs: HeightsRationalPointsAndObstructions
    §§0.19–0.21, 0.24, 1.18; EllipticCurves §§4.2, 4.3, 7.1; SchemeAndStackFoundations §3.6;
    GlobalFields §0.2; TateShafarevichFiniteness 3.1 (except where G5(g) uses it as a route input).
  - The located files (Seed/Approx.lean, RankCircuits/Place/Wild.lean, Comparator.lean) are named,
    never restated, except Comparator.lean's injection `toSha`, whose mathematics G5(g) states in
    the roadmap's own words.
- **C5, the additions.** Each was searched for by object (report).
  - **(A1) to HeightsRationalPointsAndObstructions §0.21** (Cauchy–Schwarz for nonnegative quadratic
    functions on an abelian group, with √q(x + y) ≤ √q(x) + √q(y)): as filed. Neither Mathlib, Tau
    Ceti (its `canonicalHeightQuadratic` and `neronTatePairing` have no such inequality) nor any
    roadmap states it. §0.21 states semidefiniteness of the real extension and
    `neronTateHeight_sum_le`, not this. AmbientAbelianVarietiesPartIII also cites it.
    **Fallback:** state it in §4(c) with its route and record that; never twice.
  - **(A2) to EllipticCurves §4.3** (discriminants of division fields). Already stated, cite:
    - K(E[m]) is Galois over K: Tau Ceti `WeierstrassCurve.isGalois_divisionField`;
    - at a nonarchimedean local field, K(E[m]) is unramified iff inertia fixes E[m]
      (`WeierstrassCurve.isUnramified_divisionField_iff_forall_mem_inertiaSubgroup`), and at good
      reduction inertia fixes the torsion of order invertible in the residue field
      (`WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup`,
      `WeierstrassCurve.torsionGaloisAction_eq_one_of_mem_inertiaSubgroup`);
    - for a finite Galois K/ℚ of degree n ramified only at the primes of P:
      R_K ≤ Σ_(p∈P) log p + log n, ExplicitNumberFields 0.7 (Serre's bound) at base ℚ.
    The addition is the rest: for E/ℚ with good reduction outside S and m ≥ 1, ℚ(E[m]) is
    unramified at every p ∉ S with p ∤ m (the global form, from the local one at each p), its
    degree divides #GL₂(ℤ/m), and R_(ℚ(E[m])) ≤ Σ_(p∈S) log p + log m + log[ℚ(E[m]) : ℚ] ≤
    Σ_(p∈S) log p + 5 log m. Route through ExplicitNumberFields 0.7 rather than the filed route
    through RamificationOfCompleteDiscretelyValuedFields §3a.1 and its addition (A2) of
    LocalDifferentsThroughEmbeddingsPartII, which is longer and not needed.
    **Fallback:** §11(d) already states the collection's form; then the classical form stays a
    Remark there.
  - **(A3) to CohomologyOfGroups §7.1** (periods and finite orbits). Already stated, cite: a class
    of Hⁿ(G, A) whose restriction to a subgroup S vanishes is killed by [G : S] (Tau Ceti
    `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero`), and [G : Stab(x)] = #orbit
    (Mathlib `MulAction.index_stabilizer`). The addition is the rest: for a cocycle c and its
    twisted action g∗x = g·x + c(g), the restriction of c to the stabiliser of x is the coboundary
    of −x, so a finite ∗-orbit of size n kills [c] by n; and at cochain level n·c is the coboundary
    of minus the sum of the orbit. **Fallback:** argue it in the route of §14(b).
  - Note for the design: the Lean's Class(E) is all maps AutC → T² modulo boundaries, not cocycles
    modulo boundaries; the order of [c] is the same in both, since boundaries are cocycles. Say so
    where (A3) is applied.
- **C6, names.** The Conventions record each homonym once:
  - "twist": a torsor given by a cocycle on AutC here, against quadratic twists (Tau Ceti
    `WeierstrassCurve.quadraticTwist`) and the twists l of line bundles in SmallSectionsOnAmbientAbelianVarieties;
  - "height": height(P) = −asum(log green) here, against Tau Ceti's `canonicalHeight` (relative to
    the field, normalised by h(x)), HeightsRationalPointsAndObstructions' ĥ_L and LDTE's ht; G4
    states the relation;
  - "period": the additive order of class(T), against periods of lattices;
  - "frame": an equivariant bijection W(ℂ) → T² (§15), against the frame bicharacters of
    EllipticCurveEnvironments 2.5 and the frames of other roadmaps;
  - "centre": ctr(e) of a twist, against the centre 𝔭_v of LDTE 3.9 and M2's "center" s_v;
  - "hard", "Input", "Fine", "Often", "Box", "edge", "tag": the collection's names;
  - a, A, B, C, D, d, g, h, L, P, r, W, X of §1 against a, b of the curve, W a Weierstrass curve,
    g ∈ AutC, L a field, P a point: keep the §1 constants in a distinct face or with the
    parameter, as the filing does with u.
- **C7, statuses, as filed.**
  - §§1–12 and §§14–17 are T1. §13 is definitions. §16(e) and §17(d) are T1 implications whose
    hypotheses are statements, named where they occur.
  - The class of laws of local differents (LocalDifferentsThroughEmbeddingsPartII §1(a)) is taken
    by §§10–12 and §17 and proved there by a closed term (§1(b)); no statement is conditional on
    it. G2 keeps that.
  - New clauses: G1–G4 are T1; G5(f) is T1, argued here; G5(g) is T1 from TateShafarevichFiniteness
    3.1 and the located Comparator.lean argument.
- **C8, the acceptance test.**
  - `Suggested.lean` states with `sorry`:
    - §4(c) (A1, as stated there or in its fallback) and §3(d) (rigidity), on any abelian group;
    - G1: the orbit–degree formula for an action of the automorphisms of ℂ fixing a number field;
    - the headlines §16(d)–(e) and §17(c)–(d), and G4, G5(f)–(g);
    - (A3)'s cochain identity if it falls back here.
  - The headlines need twists. State them on Mathlib's points of an elliptic W over ℚ, transported
    by a frame (§15): W(ℂ) with Aut(ℂ) acting on coordinates, pads ℂ ≃+* `PadicComplex p`, the
    real point fixed by the automorphisms fixing ℝ pointwise. That avoids restating
    EllipticCurveEnvironments' theta structures. The README states both forms, and §15 makes them
    equivalent. If the design keeps E, its structures are plain structures with their laws as
    fields, no sorry'd data.
  - (LE) and the hypotheses of §16(e), §17(d) are `def … : Prop`, not theorems.
  - Statement hygiene rejects `.choose`/`.some` in definitions (G3).

## Final targets

Each target keeps its filed number and status (C1, C7). Locators are into OAI26lib by file and
declaration (C2); the whole statements are in `filed.md`.

**Layer 1: parameters.**
- **1.1(a)–(c)**: the parameter, large u, the constants and sizes with #Γ = D² and g = 200·B·h;
  positivity and the limits along large u; horiz, edges, tag. T1. (Base.lean.)

**Layer 2: heights on a metrized theta model.**
- **2.2(a)–(c)**: E(K), algebraic points, finite orbits, torsion is algebraic. T1.
  (Green/Base.lean `Defined`, `Algebraic`; Green/Defined.lean.)
- **2.3(a)–(e)**: green_w; chord with its independence of lifts, equivariance and field of
  definition; the exact quasi-parallelogram law; rigidity of bounded quadratic functions;
  transport and its consequences for green, δ and ρ. T1. (Green/Base.lean `green`;
  Green/Local.lean.)
- **2.4(a)–(c)**: height; field-finiteness of log green and log s; the laws (parallelogram,
  nonnegative, values at 0, −P, nP, invariance under AutC and under torsion translation, the
  triangle inequalities, the bound for sums); Cauchy–Schwarz for nonnegative quadratic functions
  (A1). T1. (Green/Height.lean.)
- **2.5(a)–(c)**: clearing the slack; a point of depth p^(−n) over padQ e; density of K in
  K ⊔ padQ e. T1. (Green/Clear.lean; Pad/Sample.lean `exists_depth`; Pad/Dense.lean `padApprox`.)

**Layer 3: twists and their fields.**
- **3.6(a)–(b)**: twists, the twisted action, T(K), killed, r-hard, field_T(K, P); their calculus.
  T1. (Twist/Defs.lean, Twist/Basic.lean.)
- **3.7(a)–(d)**: Stab(P), field_T(K, P) and its fixer, orbits with #O_K(P) and
  [field_T(K, P) : ℚ] = #O_K(P)·[K : ℚ]; hull K. T1. (Twist/Field.lean, Twist/Hull.lean.)
  **3.7(e)** (G1). T1.
- **3.8(a)–(c)**: hardness bounds and moving finite sets apart. T1. (Twist/Hard.lean.)
  **3.8(d)** (G1). T1.
- **3.9(a)–(b)**: the grid field ℚ(E[m]), Galois, degree dividing #GL₂(ℤ/m) ≤ m⁴. T1.
  (Twist/Grid.lean.)
- **3.10(a)–(d)**: inertia at good primes; ℚ(E[m]) unramified at good p ∤ m; twists. T1, class
  argument by closed term. (Twist/Inertia.lean.) **3.10(e)** (G2). T1.
- **3.11(a)–(d)**: degrees and ramification of ℚ(E[m^k]); root-discriminant bounds; (A2). T1.
  (Twist/GridBounds.lean; RankCircuits/Place/Wild.lean located.)
- **3.12(a)–(c)**: split_T(m); its degree, unramifiedness and root discriminant when T is killed
  by m; the cost bound adelicCost L ≤ P^210 for large u. T1. (Twist/Zero.lean,
  Twist/ZeroCost.lean `zero_cost`.)
- **3.13(a)–(d)**: Input, Fine, Often and the approximation property, as definitions.
  (Twist/Approx.lean.)

**Layer 4: classes and the Tate–Shafarevich group.**
- **4.14(a)–(e)**: boundaries, Class(E), class and period; the period divides a finite orbit,
  is ≥ 1, and bounds hardness; shift; a killed representative; scaling. T1, with (A3).
  (Descent/Class.lean.)
- **4.15(a)–(b)**: frames; every Weierstrass curve over ℚ with Δ ≠ 0 has a frame on some
  metrized theta model. T1. (Descent/Frame.lean `exists_frame`.) **4.15(c)** (G4). T1.
- **4.16(a)–(e)** (headlines (d), (e)): H¹(ℚ, W(ℚ̄)), the local restrictions, Ш_loc(W/ℚ) and (LE);
  ι_j, ρ_j, λ_j; λ_j is injective and λ_(j₀)(Ш_loc(W/ℚ)) lies in the classes of twists; if every
  metrized theta model has finitely many twist classes, (LE) holds. T1. (Statement.lean;
  Descent/Eval.lean, Lift.lean, Local.lean `liftH_twist`, `reduceToTwists`.)
  **4.16(f)–(g)** (G5). T1.
- **4.17(a)–(d)** (headlines (c), (d)): number fields of bounded degree and root discriminant are
  finitely many; finitely many classes of twists killed by m with 0 ∈ T(K); for every E and m,
  finitely many classes x with m·x = 0; if for every E there is N with no twist of period m ≥ N
  killed by m, then (LE). T1. (Descent/Bounded.lean `finite_period`, `reduceToUnbounded`.)

Headlines, as filed: §16(d)–(e), §17(c)–(d). With G4 and G5(f)–(g).

### General statements beside the filed ones (binding)

- **G1. The action calculus for any action of a fixer** (new 3.7(e), 3.8(d)).
  - Statement (3.7(e)). Let F ∈ Amb be a number field and let fixer F act on a set X. For
    F ⊆ L ∈ Amb, x is defined over L if every g ∈ fixer L fixes x; x is smooth if it is defined
    over some number field. For a smooth x and K ∈ Amb, field(K, x) is the intersection of the
    L ∈ Amb with F ⊆ L, K ⊆ L and x defined over L. Then x is defined over field(K, x); its fixer
    is fixer K ∩ Stab(x), Stab(x) ≤ fixer F; it is a number field when K is; the orbit
    O_K(x) = {g·x : g ∈ fixer F fixes K} is finite with #O_K(x) = [fixer K ∩ fixer F :
    fixer K ∩ Stab(x)]; and for a number field K ⊇ F, [field(K, x) : ℚ] = #O_K(x)·[K : ℚ].
  - Statement (3.8(d)), moving finite sets apart, for any group: if a group H acts on a set X and
    A, B ⊆ X are finite with #(H·x) > #A·#B for every x ∈ A (an infinite orbit allowed), some
    h ∈ H has h·x ∉ B for every x ∈ A. §8(c) is the case H = fixer K under the twisted action,
    with §8(b) giving #O_K(x) ≥ r/[K : ℚ] > #A·#B.
  - Route: as filed for §§7(a)–(c), 8(c), with the twisted action replaced by any action; the
    orbit map g ↦ g·x factors through the finitely many embeddings of a number field over which
    x is defined (LocalDifferentsThroughEmbeddings §2(c)–(d)); Mathlib
    `MulAction.index_stabilizer` and `Subgroup.exists_index_le_card_of_leftCoset_cover`.
  - The filed §§7(a)–(c), 8(c) are its instance at F = ℚ and the twisted action of a twist, and
    stay as filed.
  - SmallSectionsOnAmbientAbelianVarietiesPartIII states this calculus in its Conventions (i)–(iv),
    in the form of SAV/Twist/{Action, Basic, Field}.lean. It comes after this roadmap and may cite
    G1 instead of restating it; that is its triage's decision, not this one's.
- **G2. Inertia at every prime not dividing Δ** (new 3.10(e)).
  - Statement: §10(a)–(d) hold at every prime p ∤ Δ = −16(4a³ + 27b²), that is, p odd with
    p ∤ 4a³ + 27b². This adds p = 3 when 3 ∤ a (4a³ + 27b² ≡ a³ mod 3). Consequently §§11(d),
    12(b)–(c) hold with "every p ∉ S has p ∤ Δ" in place of "every p ∉ S is good".
  - Route: the filed route uses goodness only through |Δ|_e = 1 (EllipticCurveEnvironmentsPartII
    §7(c)–(d)); EllipticCurveEnvironmentsPartIII §1(e) has no good-prime hypothesis.
  - The filed good-prime statements stay as filed (good ⇒ p ∤ Δ).
  - The truly general form, good reduction at p for any model and any valuation, is Néron–Ogg–
    Shafarevich in the pinned Tau Ceti (C3, §10 Remark), on another model of points; it stays a
    comparison.
- **G3. Statements for every choice the library fixes.** The Lean defines the local embeddings
  j_Ω : ℚ̄ → Ω by global choice (`embedding := IsAlgClosed.lift`, Statement.lean) and fixes
  `base` (Descent/Local.lean). State §16 for every family of embeddings (j_ℝ̄, j_(ℚ̄_p)) and every
  ℝ-embedding ε : ℝ̄ → ℂ. Ш_loc(W/ℚ) does not depend on the family: two ℚ-embeddings of ℚ̄ into
  Ω have the same image, the algebraic closure of ℚ in Ω, so they differ by some τ ∈ Gal(ℚ̄/ℚ),
  and the two restrictions differ by conjugation by τ on H¹(ℚ, W(ℚ̄)), which is the identity.
  State this as a clause of §16 (T1). The Lean's choices are one instance. Metrized theta models carry the Hamel projection of EllipticCurveEnvironments as a
  datum (its G3); nothing here chooses one.
- **G4. The height is the Néron–Tate height** (new 4.15(c)).
  - Statement. Let W be an elliptic Weierstrass curve over ℚ, φ a frame of W on E, K ⊆ ℂ a number
    field and Q ∈ W(K). Then height(φ(Q)) = ĥ_(W_K)(Q)/(2[K : ℚ]), where ĥ_(W_K) is Tau Ceti's
    `WeierstrassCurve.Affine.Point.canonicalHeight` of the base change of W to K (Mathlib's
    `NumberField.instAdmissibleAbsValues`), normalised by the height of x.
  - Route. By §4(b), Q ↦ height(φ(Q)) is a ℤ-quadratic map on W(K). By §3(a),
    |−log green_w(P) − ½ log max(1, |x(P)|_w)| ≤ ½ log s_w at every world, so
    |height(P) − ½·asum(w ↦ log max(1, |x(P)|_w))| ≤ ½·asum(log s), a constant
    (LocalDifferentsThroughEmbeddings §12, field-finite functions). The adelic sum of
    log max(1, |x|_w) is the absolute height of x (LocalDifferentsThroughEmbeddings 3.6(c), its
    G3: ht = `NumberField.absLogHeight₁`), which is the relative height over K divided by [K : ℚ].
    x(φ(Q)) is x(Q) under a change of variables over ℚ (§15), so the heights differ by a bounded
    amount. Then Tau Ceti `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff` gives the
    equality.
  - With it, the laws of §4(b) are those of `canonicalHeightQuadratic` (Tau Ceti
    `canonicalHeight_parallelogram_law`, `canonicalHeight_nonneg`,
    `canonicalHeight_eq_zero_of_isOfFinAddOrder`, `canonicalHeight_zsmul`); the filed routes stay,
    as the Lean's, and the Remark of §4 records the identification instead of declining it.
- **G5. The descent is an identification** (new 4.16(f)–(g)).
  - (f) For every j, λ_j is an isomorphism of H¹(ℚ, W(ℚ̄)) onto the classes of cocycles with
    algebraic values that vanish on the fixer of a number field; and λ_(j₀) maps Ш_loc(W/ℚ) onto
    the set of classes of twists of E, which is therefore a subgroup. So (LE) for W holds iff E
    has finitely many twist classes. Route (argued here): a smooth algebraic cocycle c depends only
    on g|_(j(ℚ̄)) (it vanishes on the fixer of a number field K ⊆ j(ℚ̄)), so a(σ) = ι_j⁻¹(c(g))
    for any g with ρ_j(g) = σ is a locally constant cocycle (§16(a)–(b)); for a twist T, the
    centre at a pad e₀ with e₀∘j₀ = j_(ℚ̄_p) and the real point give the local coboundaries at p
    and at ∞, read back along e₀ and ε, as in the filed route of (d) run backwards.
  - (g) Under (LE), Tau Ceti's `WeierstrassCurve.sha` of every elliptic W over ℚ is finite. Route:
    the group of the collection's statement file is Ш(W/ℚ) (TateShafarevichFiniteness 3.1, its
    Check, through SelmerIwasawaCohomology §2.12a and `WeierstrassCurve.sha_eq_shafarevichTateGroup`);
    it maps injectively into Ш_loc(W/ℚ) by reading a continuous cocycle as a crossed homomorphism
    and its local vanishing at each completion (Comparator.lean `toSha`,
    `finite_tateShafarevich`, located; stated here in the roadmap's words).
  - (g) is what lets Part V's headline land on the tree's Ш. The filed (d)–(e) stay as filed.

## Suppliers

On main (read at the content checkout's main; each section opened and its content checked):
- **TateShafarevichFiniteness** 3.1 (Ш(W/K) of a Weierstrass curve, `WeierstrassCurve.sha`; its
  Check on the statement file): comparison in §16 and route input of G5(g).
- **HeightsRationalPointsAndObstructions** §§0.19–0.21, 0.24, 1.18: comparisons; §0.21 receives
  (A1).
- **EllipticCurves** §§4.2, 4.3, 7.1: comparisons; §4.3 receives (A2).
- **CohomologyOfGroups** §7.1: receives (A3).
- **ExplicitNumberFields** 0.7 (Serre's bound): route of (A2).
- **SchemeAndStackFoundations** §3.6 (period divides index of a Picard torsor), **GlobalFields**
  §0.2 (weak approximation), **RamificationOfCompleteDiscretelyValuedFields** §3a.1: comparisons.
- **SelmerIwasawaCohomology** §2.12a: through TateShafarevichFiniteness 3.1, for G5(g).

On the board, earlier in the merge order (all cited by filed number):
- **EllipticCurveEnvironments** (DESIGN #43078) §§1, 1(b), 5–6, 6(c), 9–11, 9(c)–(d), 10(a)–(d),
  11(c).
- **EllipticCurveEnvironmentsPartII** (#42588) §§7(a)–(d), 8(a), 11(b), 13, 14(c)–(d).
- **EllipticCurveEnvironmentsPartIII** (#42589) §§1(e), 9(d), 10, 11, 13(b)–(c), 17(a).
- **LocalDifferentsThroughEmbeddings** (DESIGN #43302) Notation, §§1(d)–(e), 2(a)–(d),
  3(a), 3(d)–(e), 4(a)–(b), 5, 8(a), 3.8(g) statements 7–8 and 3.8(i) (C3), §§10, 11(a),
  12(b)–(c), and 3.6(c) for G4.
- **LocalDifferentsThroughEmbeddingsPartII** (#42587) §1(a) (laws 2 and 9), §1(b), §1(c).
- **PressureLawsAndTaggedPackets** (Part I, open pull request #7656) Conventions: R_K, finite
  places.
- **PressureLawsAndTaggedPacketsPartIII** (DESIGN #42514) 3.6: Unram, diffLog (C3).

Mathlib (pinned): `IntermediateField`, `NumberField`, `normalClosure`, `IsGalois`,
`GeneralLinearGroup`, `addOrderOf`, `WeierstrassCurve` with its points and `VariableChange`,
`AlgebraicClosure`, `krullTopology`, `PadicComplex`, `NumberField.finite_of_discr_bdd`,
`Subgroup.exists_index_le_card_of_leftCoset_cover`, `MulAction.index_stabilizer`,
`discrim_le_zero`, `Rat.denseRange_cast`, `Finset.sum_mul_sq_le_sq_mul_sq`,
`NumberField.absLogHeight₁`, `NumberField.instAdmissibleAbsValues`.

Tau Ceti (pinned): the declarations of C3, C5, G4 and G5.

Additions requested: three (C5). (A1) whole, to HeightsRationalPointsAndObstructions §0.21;
(A2) and (A3) reduced to the clauses not already stated, to EllipticCurves §4.3 and
CohomologyOfGroups §7.1. Each has a fallback here.

## Consumers

Every consumer cites this part by filed number (C1); I read their issue texts (data):
- **EllipticCurveTorsorPointsPartII** (#42644): §5(c), §16(d)–(e).
- **EllipticCurveTorsorPointsPartIII** (#42645): §§2–7; §2, §3(b)–(e), §4(a)–(b), §5(a),
  §6(a)–(b), §7(b)–(c), §16(d)–(e).
- **EllipticCurveTorsorPointsPartIV** (#42646): §§1, 3–13; §4(b), §5(b), §6(b), §7(b), §8(c),
  §10(b)–(c), §11(b), §11(d), §12(c), §13(a), (c), (d), §16(d)–(e).
- **EllipticCurveTorsorPointsPartV** (#42647): §§1–4, 6–7, 9–11, 13–14, 16–17; §4(a)–(b),
  §6(a)–(b), §7(c)–(d), §9(b), §10(c), §11(b), §13(b)–(d), §14(b), §14(e), §16, §16(d)–(e),
  §17(d).
- **AmbientAbelianVarietiesPartIII** (#42679): §3(d), §4(c) with (A1).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): §13(c); G1 offers it a citation.

Through Part V, the end goal TateShafarevichFiniteness (its 3.1(b) for K = ℚ, given (LE) rather
than the period bound) consumes it; G5(g) is the link. That roadmap is earlier and names the
manuscript only.

**Not consumers:** EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings (suppliers);
RestrictionToSynchronizedIntervalsPartVI, GlobalAndLocalRegistersPartV, SimultaneousFeasibilityOfPrices
and ControlledPermutationNetworks name this family's later parts as neighbours or homonyms only.

## Sources

- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, `paper.pdf`. Apache-2.0,
    licence class author-page, certified in `sources.toml`. Same key and file as in the family's
    other manifests.
  - Locators, checked (C2): §1.2 with (1.1) and Definition 1.2 (p. 2); Definition 2.2 (p. 17);
    Proposition 2.4 (p. 18). The filed differences of §18 agree with these statements (report).
  - For the closing subsection only.
- **OAI26lib**: the formal library of the same repository, `lean/OAI/NumberTheory`, commit
  25d68c0. Apache-2.0, author-page, certified, keyed by ShaFiniteness/Twist/Defs.lean.
  - Every restated and located file of the filing was read at that commit through the sources
    service (28 files besides the key).
  - The declarations agree with the filed statements where the report checked them: `Twist` and
    its eight fields, `Hard`, `field`, `Class` (all maps modulo boundaries), `period`, `Input`,
    `Fine`, `Often`, `Approx`, `cocycles`, `H1`, `localization`, `Sha`, `MainStatement`,
    `reduceToTwists`, `reduceToUnbounded` (with the class `Pads` as instance argument),
    `quadratic_cauchy`, `approx` (located).
  - Cited by path and declaration (C2).
- No book or paper is cited, as filed. Classical inputs come from supplier roadmaps that carry
  their own sources. No text was missing, and no references request was written.

## Risks

- **Ordering.** Seven suppliers are not on main: EllipticCurveEnvironments I–III,
  LocalDifferentsThroughEmbeddings I–II, PressureLawsAndTaggedPackets I (#7656) and
  PressureLawsAndTaggedPacketsPartIII. This part and its four later parts wait for all of them.
  LocalDifferentsThroughEmbeddings itself waits for six suppliers (its Risks).
- **The additions.** (A1) must be accepted by HeightsRationalPointsAndObstructions, (A2) by
  EllipticCurves and (A3) by CohomologyOfGroups, or their fallbacks apply (C5).
  AmbientAbelianVarietiesPartIII cites (A1) by its home; if (A1) falls back, it cites §4(c).
- **G5 is argued here, not in the Lean.** (f) runs the Lean's route of §16(d) backwards and needs
  that every element of Gal(ℚ̄_p/ℚ_p) is the restriction of some g ∈ AutC fixing padQ e₀
  (LocalDifferentsThroughEmbeddings §§2(b), 3). (g) rests on a Check of TateShafarevichFiniteness
  3.1, not on a numbered statement; if that roadmap does not promote the identification, (g) must
  state it with its route here.
- **G4 normalisations.** Tau Ceti's canonical height is relative to the field and normalised by
  h(x); LDTE's ht is absolute. The factor 2[K : ℚ] must be checked on an example in the design
  (a point of y² = x³ − 2, as in HeightsRationalPointsAndObstructions §0.19).
- **Machine-written, unrefereed sources.** The Lean was read as text and not built; that its proofs
  close rests on the repository. Every filed route is written from Mathlib, Tau Ceti and the cited
  roadmaps, so the risk is confined to the faithfulness of the restatement.
- **Choices.** The local embeddings, `base`, the Hamel projection and the extension of embeddings
  to automorphisms are global choices in the Lean (G3). Statements quantify over them.
- **Id stability.** Six open targets cite filed numbers and letters, and the notation names
  (C1). Any renumbering breaks them.
