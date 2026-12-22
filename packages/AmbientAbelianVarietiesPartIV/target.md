Verdict: part-ii
Name: AmbientAbelianVarietiesPartIV
Base: AmbientAbelianVarieties
Owner: none

# Ambient abelian varieties, Part IV: analytic functions at a world, infinitesimal points and formal arcs, the classes on smooth points and on discs, the torus and the torus classes

Filed as board issue #42680. The design reads the whole filed text in
`packages/AmbientAbelianVarietiesPartIV/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C7 and the general statements G1–G4 below. The report
(`reports/TARGET-AmbientAbelianVarietiesPartIV.md`) records the searches, the checks of the filed
statements against the formal library and the pinned libraries, and the consumer census.

The most important items:
- **G1 (new 2.7(d) and 2.7(e)).** The filed headline (§7) holds *given* the class on discs, whose
  instance is proved only in a later roadmap. The general statement is unconditional: every
  ambient abelian variety is a real torus of dimension 2g, with bi-Lipschitz comparison of the
  chordal and flat distances, uniformly over the conjugates of an algebraic one. Its route is the
  classical one: a bridge (2.7(d)) from an ambient abelian variety X to an abelian variety A_X over
  ℂ, then the complex uniformisation of AbelianSchemesAndArithmeticModuli A5.1 with the filed
  addition (A4). The tree records the collection's ambient model as "a second model of complex
  projective abelian varieties beside Tau Ceti's" (TateShafarevichFiniteness, Not planned here).
  2.7(d) is the converse of AmbientAbelianVarieties §10(d) and ties the two models together.
- **(A4).** The filed addition to AbelianSchemesAndArithmeticModuli A5.1. Searched by object: the
  analytic isomorphism and the passage to the Zariski topology are stated and are cited. The
  chordal comparison and its uniformity over conjugates are stated nowhere and are the addition.
- **Tau Ceti already has steps 4–6 of the filed route of §7(a)**, in general form: the exponential
  of a compact commutative group with one chart (`TauCeti.chartExp` and its lattice), and the
  identification of a lattice quotient with `UnitAddTorus` (`Module.Basis.quotientLatticeEquiv`).
  The design cites them (C7).
- **G2–G4** are smaller. §1 is stated for every index set, as in the Lean, because a consumer
  needs it. §5 is stated for (ℝ/ℤ)^d with any finite d. Augmented algebras are exactly the local
  ℂ-algebras with residue field ℂ (new 1.2(e)).

| Part | Roadmap | Board issue | State on the board |
| --- | --- | --- | --- |
| I | AmbientAbelianVarieties | #42677 | target, claimed; no triage file yet |
| II | AmbientAbelianVarietiesPartII | #42678 | target, claimed; no triage file yet |
| III | AmbientAbelianVarietiesPartIII | #42679 | target, claimed; no triage file yet |
| IV | this roadmap | #42680 | this triage |

**Why `part-ii`.** The filing describes a four-part roadmap whose Part I is AmbientAbelianVarieties.
- This part uses Part I's objects: projective sets, forms, lead, the Zariski topology, regular
  maps, closed images (§5(d)), ambient abelian varieties with conjugation and Algebraic (§6), and
  tangent spaces, the dimension g and linear parameters (§8).
- It uses Part II's "standard" (§4(b)–(c)) and Part III's slacks, sup_w, sizes, peaks, chord_w,
  aff_i, the polynomial bounds and MetricKit with its term (§§1–6).
- None of Parts I–III uses this part. Each names Part IV §7 only in the family's list of headlines.
- So this part continues the base in its own direction of supply. It is not a merge: each part has
  its own subject and headlines, and the filer split the material where the dependencies split.

**No merge, not a duplicate.** I compared the target, by object, with every open target and design
on the board, with main, with the open roadmap pull requests (index of 2026-12-22) and with the
pinned Mathlib and Tau Ceti. The report has the detail.
- *ArcsAndDiscsOnAmbientAbelianVarieties* I–III (#42717–#42719) and
  *SmallSectionsOnAmbientAbelianVarieties* I–II (#42739, #42740) cite this part's §§1–4 and 6–7 as
  owned here (SmallSections III cites only Parts I–III of the family). ArcsAndDiscs Part II §19 and Part III §14 restate the routes of the two instances that
  this part locates (§3(e), §4(f)). They are consumers.
- *EllipticCurveEnvironments* (design #43078) 1.1 states T² = (ℝ/ℤ)² with its grids G_n ≅ (ℤ/n)²
  and division by n. That is the case d = 2 of filed §5(a), (c). It is earlier in the order of
  supply (through LocalDifferentsThroughEmbeddings §10), and is a comparison here (C7), not a merge:
  the two targets plan different theories.
- *AbelianSchemesAndArithmeticModuli* A5.1 (main) is the classical uniformisation of an abelian
  variety over ℂ. It is a supplier and receives the addition (A4).
- *TateShafarevichFiniteness* (main) names the collection's ambient model as not planned there.
- Nothing in the tree, the open pull requests or the pinned libraries states augmented algebras with
  R-points of projective sets, analytic functions at a world in the collection's sense, the classes
  on smooth points and on discs, or the torus classes.

## Scope

**What this part owns.** Two layers as filed, the closing record and the general statements.

1. *Layer 1, the local classes* (filed §§1–4):
   - 1.1: polydiscs at a world, uniform polynomial approximability, analytic functions, sums at a
     world, sum_w, convergence, Gauss_w, representation, series_w and seriesAt_w (G2: any index
     set);
   - 1.2: augmented algebras, R-points of a projective set, aff, lifts, evaluation eval_ξ and
     form_(ξ,d), formal arcs; new 1.2(e) (G4);
   - 1.3: parameters (cited from Part I §8(b)), their existence and the regularity criteria,
     evalInf, formal arcs at a point, arc_p(x), the class SmoothKit and its consequences, and the
     location of its instance;
   - 1.4: the chart disc_(p,w), the predicate Disc(p, w, r) with its twenty-four clauses,
     discSlack, the class DiscKit with its three fields, the consequences of Disc, and the location
     of its instance.
2. *Layer 2, the torus* (filed §§5–7):
   - 2.5: the torus (ℝ/ℤ)^d with small roots, density of ℓ-power torsion and the n-torsion (G3);
   - 2.6: X[n], the classes TorusKit and ArchTorusKit, and the consequences of TorusKit;
   - 2.7: (a)–(c) as filed, BaseUniform, TorusKit and ArchTorusKit under DiscKit (the headline);
     (d) the bridge to abelian varieties over ℂ; (e) the three statements without class argument
     (G1).
3. *Relation to the manuscript* (filed §8), a closing record.

**Boundaries.**
- *Part I* owns projective sets, forms, lead, the Zariski topology, regular maps, closed images,
  ambient abelian varieties, conjugation, Stable, rational points, Algebraic, tangent spaces T(x, i),
  the dimension g, linear parameters with their values, regularity and fields of definition, and the
  projective model of an abelian variety (§10(d)) with its addition (A1) to SchemeAndStackFoundations
  §0.3. 1.3(a) cites §8(b) and does not restate it.
- *Part II* owns standard varieties and the term standard. *Part III* owns slacks, sup_w, size,
  peaks, chord_w, aff_i, the polynomial bounds (its §5, through the collection's Disc/Eval file) and
  MetricKit with its term.
- *LocalDifferentsThroughEmbeddings* owns AutC, alg, fixed fields and number fields in ℂ (its
  Notation and §§1–2), and worlds with |·|_w, finite worlds and loss_w (its §10, minor id 4.10).
  *EllipticCurveEnvironments* 4.11(a) owns the definition of a world.
- *AbelianSchemesAndArithmeticModuli* A5.1 owns the complex uniformisation. The addition (A4) goes
  there, written by a package lane, not by this design.
- *Not here:*
  - the proofs of the instances of SmoothKit and DiscKit. They are located in the collection
    (§3(e), §4(f)), and their routes are written by ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19
    and ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §14, which come later in the order of supply;
  - the calculus of power series at a world (ArcsAndDiscsOnAmbientAbelianVarieties, Part I), which
    consumes 1.1;
  - general complex Lie theory. The route uses Tau Ceti's chart exponential, which needs no Lie
    structure.

### Conventions (binding on the design)

- **C1, section ids.** Five open targets cite this part by filed numbers (Consumers). Keep them:
  - Layer 1 is 1.1–1.4 and Layer 2 is 2.5–2.7: the filed § number is the minor id, as in the
    suppliers' triages (LocalDifferentsThroughEmbeddings C1, EllipticCurveEnvironments C1). If a
    check refuses ids that are not contiguous, use 2.1–2.3 for Layer 2 and give a table.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n, and carry a table from every filed `§k(x)` to its place.
  - Filed §1 has no clause letters. Consumers cite it as "§1", so the design may letter it, but
    "§1" must still name the whole section.
  - The two fields of SmoothKit and the three of DiscKit keep their numbers (1), (2), (3). The
    twenty-four clauses of Disc keep the filed order: the fourteen unconditional ones first, then
    the ten for X Standard and Algebraic. Consumers cite "SmoothKit field (1)" and "§4(d)(1)".
  - New clauses take the next free letter of their section: 1.2(e) (G4), 2.7(d) (the bridge) and
    2.7(e) (G1).
  - Filed §8 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
- **C2, citations of the sources.**
  - The formal library is OAI26lib (commit 25d68c0). Cite it by path and declaration name, never
    by line. The filed "File.lean:a–b" ranges become names, for instance:
    - Analytic/Defs.lean: `OAI.NumberTheory.RankCircuits.EC.World.Analytic`, `.AnalyticAt`,
      `.HasSum`, `.Sums`, `.sum`, `.Converges`, `.Gauss`, `.HasSeries`, `.series`, `.seriesAt`.
    - Inf/Aug.lean: `SAV.Aug`, `SAV.Aug.isUnit_iff`, `SAV.Aug.apply_eq_res`,
      `SAV.Aug.isUnit_map_iff`, `SAV.Aug.map_inverse`.
    - Inf/Basic.lean: `SAV.PV.Inf`, `SAV.PV.Inf.aff`, `SAV.PV.Inf.map`, `SAV.PV.Inf.eval`,
      `SAV.PV.Inf.form`, `SAV.PV.lift`. Inf/Arc.lean: the instance on `MvPowerSeries σ ℂ`.
    - Smooth/ParamsLinear.lean: `SAV.AV.params_nonempty`, `SAV.AV.Params.reg_iff_injective`,
      `SAV.AV.Params.reg_iff_surjective`. Smooth/Arc.lean: `SAV.AV.Params.evalInf`,
      `SAV.AV.Params.IsArc`, `SAV.AV.Params.arc`, `SAV.SmoothKit`, `SAV.AV.Params.evalInf_arc`,
      `SAV.AV.Params.evalInf_arc_zero`.
    - Disc/Defs.lean: `SAV.AV.Params.disc`, `SAV.AV.Params.Disc`, `discSlack`, `SAV.DiscKit`.
      Disc/Basic.lean: `SAV.AV.Params.Disc.inj`, `.lip_zero`, `.antilip_zero`, `.disc_eval`,
      `.reg_of_lt`, `.chord_eq`, `.add_chord_eq`, `.shrink`.
    - Torus/Basic.lean: `SAV.Torus`, `SAV.Torus.small_root`, `SAV.Torus.dense_torsion`,
      `SAV.Torus.nsmul_surjective`, `SAV.Torus.pos_iff`, `SAV.Torus.torsionEquiv`.
    - Torus/API.lean: `SAV.TorusKit`, `SAV.AV.torsion`, `SAV.AV.nsmul_surjective`,
      `SAV.AV.g_pos_iff`, `SAV.AV.torsionEquiv`, `SAV.AV.torsion_card`, `SAV.AV.dense_torsion`,
      `SAV.AV.dense_torsion'`.
    - Torus/Arch.lean: `SAV.ArchTorusKit`, `SAV.AV.torConst`, `SAV.AV.torus`.
    - Torus/Transport.lean: `SAV.Torus.BaseUniform`, `BaseUniform.kit`. Torus/Uniform.lean:
      `SAV.Torus.uniform`. Torus/Instance.lean: `SAV.Torus.baseUniform` and the two instances.
    - Located only: Smooth/Discharge.lean, the instance `smoothKit`; Disc/Proof.lean, the instance
      of DiscKit.
  - M2 is OAI26TSF. It is a comparison only (§8), never a route input. Its counterpart for §§4 and
    7 is the paragraph "Bounding the different of the field of definition" in the proof of
    Lemma 2.13 "An origin of small height" (Lemma at p. 28, paragraph at p. 31). There the manuscript
    applies Cauchy's estimate on a uniformising polydisk at infinity and translates a formal disk at
    the identity at the places over S. The filed "no counterpart is claimed for §§3–4 or §§6–7"
    becomes this one comparison line. Cite printed numbers and pages, which the report checked.
- **C3, statuses.**
  - Keep the filed status words: T1, T2, definitions.
  - §3(e) and §4(f) state that an instance exists and is proved in the collection, without a route.
    Their status is T3 here ("route in a later roadmap"). Name ArcsAndDiscsOnAmbientAbelianVarieties
    Part II §19 and Part III §14 in prose ("later parts of the family"), never on a Needs line (C4).
  - §7(a) stays T2, the Lean's steps. Steps 4–6 cite Tau Ceti (C7). If the design writes steps 1–3
    and 7 completely, it may raise §7(a) to T1.
  - 2.7(d) is T1. 2.7(e) is T1 given the addition (A4). Until (A4) is written, 2.7(e) says
    "T1 given AbelianSchemesAndArithmeticModuli A5.1 (the addition of AmbientAbelianVarietiesPartIV)".
- **C4, direction of supply.**
  - Suppliers, all earlier in the order: AmbientAbelianVarieties I–III; LocalDifferentsThroughEmbeddings
    (Part I only); through it EllipticCurveEnvironments 4.11(a); and on main
    AbelianSchemesAndArithmeticModuli, ReductiveGroups, ComplexComparisonPartII and
    SchemeAndStackFoundations (through Part I's (A1)).
  - No Needs line names a consumer: neither ArcsAndDiscs nor SmallSections.
  - The filed Needs line of §7 lists (A4). The Lean's route does not use it, so it moves to the
    Needs line of 2.7(e). The Lean's `uniform` takes the existence of parameters and closed ranges as
    arguments, so §7's Needs line gains §3(b) beside Part I §5(d).
- **C5, names.** Record each homonym once, at first use:
  - "disc": the polydisc disc_w(r) of §1, the chart disc_(p,w)(t) of §4(a), the predicate
    Disc(p, w, r) of §4(b) and the class DiscKit. Give each its own symbol.
  - g: the dimension (Part I §8(b)) and, in the filed clause "act" of §4(b) and in §7(c), an
    automorphism of ℂ. Write σ for the automorphism.
  - tangent(x, i) is Part I's T(x, i). Use Part I's symbol.
  - "parameters" are Part I's linear parameters. "lift" (§2(b)) is the constant R-point, not the
    lift of a coordinate to [0, 1) in the route of §5(a).
  - "arc" is a formal arc (§2(d)), not a path. "series" is a power series in Mathlib's
    `MvPowerSeries`.
  - chord_1 is chord_w at the world of the identity of ℂ. "World" is a place of ℂ
    (EllipticCurveEnvironments 4.11(a)), not a place of a number field.
  - "Torus(g)" is Mathlib's `UnitAddTorus (Fin (2 * g))`, with the sup of the distances to ℤ as its
    norm (G3).
- **C6, the acceptance test.**
  - Suggested.lean states, with `sorry`:
    - the headline 2.7(a)–(c) under DiscKit;
    - the general forms 2.7(d) and 2.7(e) (G1), 2.5 for `UnitAddTorus d` (G3) and 1.2(e) (G4);
    - samples of 2.6(b) (#X[n] = n^(2g), density, forms vanishing at torsion) under TorusKit;
    - a sample of 1.4(e) (shrinking).
  - Neither the objects of Parts I–III nor those of §§1–4 are in Mathlib or Tau Ceti. The file
    restates the ones these statements need as simple definitions and structures, with their laws
    as fields and no sorry'd data: projective sets, forms, the Zariski topology, regular maps,
    ambient abelian varieties, Algebraic, T(x, i), g, linear parameters, worlds with |·|_w, sup_w,
    chord_w, Standard, the definitions of §§1–4, Disc, DiscKit, TorusKit and ArchTorusKit. It follows
    the Suggested.lean files of the suppliers' designs where they exist, so that the definitions
    agree.
  - 2.7(e) needs only Parts I and III's objects and chord at archimedean worlds. State it first, as
    the light headline.
  - 2.7(d) uses Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety ℂ` and Mathlib's `Proj`.
  - Add Checks the filing lacks:
    - X = ℙ⁰ (one point): g = 0, Torus(0) is a point, and every clause of 2.7 is trivial;
    - for 2.5, d = 1 and n = 2: the kernel of 2 is {0, 1/2};
    - for 1.2(e), R = ℂ[ε]/(ε²): augmented by ε ↦ 0, local with maximal ideal (ε).
- **C7, routes and library citations.**
  - §7(a), steps 4–6: cite Tau Ceti `TauCeti.chartExp`, `TauCeti.tendsto_nsmul_chartExp`,
    `TauCeti.continuous_chartExp`, `TauCeti.isBigO_φ_chartExp_sub`, `TauCeti.isOpenMap_chartExp`,
    `TauCeti.range_chartExp`, `TauCeti.finiteIndex_range_chartExp`,
    `TauCeti.discreteTopology_ker_chartExp`, `TauCeti.isZLattice_chartExpLattice`, and
    `Module.Basis.quotientLatticeEquiv` (V/Λ ≅ `UnitAddTorus`).
    - The chart is φ = eval_p, ψ = disc_(p,1) at the radius of DiscKit field (1) at the identity
      world. ψ∘φ = id near 0 is 1.4(e) (`disc_eval`), and ψ is continuous at 0 by the clause "lip".
    - Tau Ceti asks for the bound ‖φ(ψp + ψq) − p − q‖ ≤ C‖p‖‖q‖ near 0. It follows from the
      analyticity of addition in the chart (steps 2–3: regular maps analytic in affine coordinates,
      and the clause "analytic" of Disc), since that map restricts to the identity on each axis.
      This is stronger than the filed step 3 (o(|y|)), and the design states it so.
    - Step 5 keeps the filed argument (Tau Ceti's `range_chartExp` gives the identity component,
      of finite index; irreducibility and Part I §5(d) give surjectivity). The image is divisible,
      so it lies in N·X; the design says so.
  - §5: Mathlib `AddCircle.eq_coe_Ico` (a), `AddCircle.nsmul_eq_zero_iff` and `ZMod.toAddCircle`
    with `ZMod.toAddCircle_injective` (c), and the instance `DivisibleBy (AddCircle p) ℤ`.
  - §2(a): Mathlib `MvPowerSeries.isUnit_iff_constantCoeff` for the augmentation of ℂ⟦σ⟧. State
    the map clause as "f(a) is a unit iff a is" (`SAV.Aug.isUnit_map_iff`), which the filed route
    proves.
  - §1, a Check: at the archimedean world of σ ∈ AutC, "(f_d) has sum y at w" iff Mathlib's
    `HasSum (σ ∘ f) (σ y)` in ℂ; at a finite world given by e : ℂ ≅ ℂ_p, iff `HasSum (e ∘ f) (e y)`
    in ℂ_p. Both hold because σ and e are additive and |·|_w is |σ(·)| or ‖e(·)‖.
  - §5, a Compare line: EllipticCurveEnvironments 1.1 (grids G_n ≅ (ℤ/n)², division by n) is
    the case d = 2.

### General statements (binding)

- **G1. The torus without class argument (new 2.7(d), 2.7(e)).**
  - **2.7(d), the abelian variety of an ambient abelian variety (T1).** Let X be an ambient
    abelian variety on ι. Let A_X ⊆ ℙ^ι_ℂ be the closed subscheme Proj(ℂ[x_i]/I(X)), with I(X) the
    homogeneous ideal of Part I (Notation). Then:
    - (i) I(X) is prime and A_X is integral. The map sending x to the ℂ-point with coordinates
      coord(x) is a bijection X → A_X(ℂ), a homeomorphism from the Zariski topology of X onto the
      closed points of A_X;
    - (ii) the group law of X is induced by morphisms A_X ×_ℂ A_X → A_X and A_X → A_X, which make
      A_X a `TauCeti.AlgebraicGeometry.AbelianVariety ℂ`, and the bijection of (i) is a group
      isomorphism;
    - (iii) T(0, den) is the Zariski tangent space of A_X at 0 read in the chart x_den ≠ 0, so
      g(X) = dim A_X;
    - (iv) if X is defined over F ⊆ ℂ, so is A_X (Part I §7(c)), and for σ ∈ AutC the conjugate
      A_X^σ is A_(X^σ), where X^σ has the coordinates σ∘coord.
    - Route:
      - (i) Part I's cut condition and (A1)(ii)–(iii) of Part I, applied to A_X.
      - (ii) A presentation of a regular map by forms (Part I §2(b)–(c)) defines a morphism on the
        corresponding open subscheme. On the Segre product this uses (A1)(iv) of Part I. The local
        morphisms agree on ℂ-points, which are dense in the reduced scheme A_X ×_ℂ A_X (Mathlib
        `closure_closedPoints`, `AlgebraicGeometry.pointEquivClosedPoint`), so they glue. The group
        axioms hold on ℂ-points and so hold as morphisms. A_X is proper (closed in ℙ^ι) and
        geometrically integral (integral over the algebraically closed ℂ).
      - (iii) The Jacobian description of the Zariski tangent space of the affine piece, whose ideal
        is the dehomogenisation of the prime I(X). A_X is smooth (`AbelianVariety.smooth`).
      - (iv) Part I §7(c).
    - Remark: (iii) at every point gives SmoothKit field (1) by the classical route. This is a
      comparison only; the instance stays located at §3(e).
    - Coordination: 2.7(d) is the converse of Part I §10(d). If Part I's design states it, 2.7(d)
      cites it instead. The report records the note.
  - **2.7(e), the torus classes hold (T1 given (A4)).** For every ambient abelian variety X:
    - the conclusion of BaseUniform (§7(a)) holds;
    - the conclusion of TorusKit (§6(a)) holds;
    - if X is Algebraic, the conclusion of ArchTorusKit (§6(c)) holds.
    - So the statements of §6(b) hold for every X, with no class argument.
    - Route:
      - Through 2.7(d), chord_1 on X is (A4)'s chordal distance on A_X(ℂ) ⊆ ℙ^ι(ℂ): the same
        coordinates, Part III §3 at the identity world.
      - (A4) gives t and C. The torus has 2·dim A_X = 2g(X) coordinates by 2.7(d)(iii).
      - Continuity of t⁻¹ into the Zariski topology comes from (A4) and 2.7(d)(i).
      - For Algebraic X defined over a number field F and σ ∈ AutC: chord_σ(x, y) is chord_1 on
        X^σ of σ∘coord(x) and σ∘coord(y). So t_σ = t_(A_X^σ) ∘ (x ↦ σ∘coord x) is additive, and
        (A4)'s uniform clause, with 2.7(d)(iv), gives one C for all σ.
    - Needs: 2.7(d); Part III §3; Part I §§6–7; AbelianSchemesAndArithmeticModuli A5.1 with (A4).
    - ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §14 reaches the same conclusions through the
      DiscKit instance and §7. That is a second route to one statement, which is owned here. The
      report records the note for that triage.
- **G2. §1 at every index set.** State the definitions of filed §1 for an arbitrary index set κ, as
  the Lean has them (`OAI.NumberTheory.RankCircuits.EC.World`, ι of any type). The filed finite κ is
  the case §§3–4 use. ArcsAndDiscsOnAmbientAbelianVarieties (Part I) reads §1 at every index set and
  needs this form. Say where finiteness is used: nowhere in the definitions.
- **G3. §5 for (ℝ/ℤ)^d.** State 2.5(a)–(c) for `UnitAddTorus d` with d any finite type, with
  Torus(g) the case d = Fin (2g). In (c), "g > 0" becomes "d is nonempty", and (ℤ/n)^(2g) becomes
  (ℤ/n)^d. The routes are unchanged.
- **G4. Augmented algebras are local (new 1.2(e), T1).** A commutative ℂ-algebra R is augmented in
  the sense of §2(a) iff R is a local ring and the composite ℂ → R → R/𝔪 is bijective. Then res is
  R → R/𝔪 ≅ ℂ and 𝔪 = ker res.
  - Route: under §2(a) the non-units are ker res, an ideal (Mathlib `IsLocalRing.of_nonunits_add`).
    Conversely res is the residue map (`IsLocalRing.residue`) followed by the inverse of ℂ ≅ R/𝔪,
    and a ∉ 𝔪 is a unit.
  - It places §2 in Mathlib's language for the consumers (ArcsAndDiscs Part II uses R as a local
    ring with residue field ℂ).

## Final targets

All as filed (whole statements in `filed.md`), at the declarations of OAI26lib named in C2, with
the ids of C1.

**Layer 1 (filed §§1–4).**

- **1.1** Analytic functions and series at a world: disc_w(r), cdisc_w(r), uniform polynomial
  approximability, analytic on disc_w(r) and at a point, sums at w, "F sums to y at t", sum_w,
  convergence, Gauss_w(r, F, B), representation, series_w, seriesAt_w. Definitions, at every index
  set (G2); the Check of C7.
- **1.2** (a) Augmented algebras: ℂ, ℂ⟦σ⟧; units are the elements with res ≠ 0; every ℂ-algebra map
  to ℂ is res; maps of augmented algebras commute with res, reflect and preserve units and commute
  with the inverse. (b) R-points with base, coordinates, ext, units, aff, functoriality, lift.
  (c) eval_ξ and form_(ξ,d). (d) Formal arcs. **(e)** (G4). Definitions; (a), (b), (e) T1.
- **1.3** (a) Parameters (Part I §8(b), cited). (b) Every X has parameters, and the regularity
  criteria (injective on T(x, den); onto ℂ^g when dim T(x, den) = g). T1. (c) evalInf, formal arcs
  at x for p, arc_p(x) with base x. (d) SmoothKit, with fields (1) and (2), and its consequences.
  (e) Its instance, located (T3 here, C3).
- **1.4** (a) disc_(p,w). (b) Disc(p, w, r), twenty-four clauses. (c) discSlack_p. (d) DiscKit,
  with fields (1)–(3). (e) The consequences of Disc, the case r = 1, shrinking, and disc(0) = 0
  under DiscKit. T1. (f) Its instance, located, with class arguments SmoothKit and MetricKit closed
  by §3(e) and Part III §6(e) (T3 here, C3).

**Layer 2 (filed §§5–7).**

- **2.5** The torus (ℝ/ℤ)^d (G3): (a) small roots, ny = x with ‖y‖ < 1/n; (b) density of ℓ-power
  torsion for ℓ > 1; (c) for A ≅ (ℝ/ℤ)^d: n· onto for n > 0, nontrivial iff d nonempty,
  A[n] ≅ (ℤ/n)^d. T1.
- **2.6** (a) X[n] and TorusKit. (b) Under TorusKit: n· onto, g > 0 iff X ≠ {0},
  X[n] ≅ (ℤ/n)^(2g), #X[n] = n^(2g), X[n] finite, a Zariski-closed set containing all ℓ-power
  torsion is X, and a form of degree d vanishing at every torsion point is the zero function on X.
  T1. (c) ArchTorusKit, with the chosen C and maps t_σ. Definitions.
- **2.7, headline.** Under DiscKit: (a) BaseUniform (T2, C7); (b) TorusKit (T1 from (a));
  (c) ArchTorusKit (T1 from (a) and (b)). The Lean's two instances take DiscKit as their only class
  argument. **(d)** The bridge (G1, T1). **(e)** BaseUniform, TorusKit and ArchTorusKit with no class
  argument (G1, T1 given (A4)).

**Relation to the manuscript** (filed §8), with the locator of C2.

The headline as filed is 2.7(a)–(c). The general form added beside it is 2.7(e), through 2.7(d).

## Suppliers

Earlier in the order of supply (board state in brackets):

- **AmbientAbelianVarieties** (Part I, base; #42677, claimed): Notation (projective sets, coord,
  lead, forms_d, I(X), the Zariski topology, regular maps); §1(d); §2(b)–(c); §3(a); §5(d) (closed
  images, §7); §6(a)–(b); §7(c) (equations over F, for 2.7(d)(iv)); §8(a)–(b) (T(x, i), den, g,
  linear parameters, regularity, Defined); (A1) of §10 (for 2.7(d)). Every cited id exists in its
  filed text.
- **AmbientAbelianVarietiesPartII** (#42678, claimed): §3 (CubeLaw, closing the argument of the term
  standard); §4(b)–(c) (standard, the term standard).
- **AmbientAbelianVarietiesPartIII** (#42679, claimed): §1 (slacks); §2 (sup_w); §3 (size, peaks,
  chord_w); §4 (aff_i); §5 (polynomial bounds); §6(c), (e) (MetricKit and its term).
- **LocalDifferentsThroughEmbeddings** (design #43302): Notation (AutC, alg); §1(d); §2(a); §10
  (worlds, |·|_w, finite worlds, loss_w; minor id 4.10). Through it, **EllipticCurveEnvironments**
  4.11(a) (design #43078) for the definition of a world, and 1.1 for the Compare line of §5.
- On main:
  - **AbelianSchemesAndArithmeticModuli** A5.1 (with (A4));
  - **ReductiveGroups** §3A.5c (the classical topology on X(ℂ): the points of a principal open are
    open, proper schemes have compact Hausdorff points; for (A4) and step 1 of §7(a));
  - **ComplexComparisonPartII** §C-1.1 (the underlying space of A^an is that classical topology,
    through A5.1);
  - **SchemeAndStackFoundations** §0.3 (through Part I's (A1)).
- **Mathlib** (pinned, each found): `UnitAddTorus`, `AddCircle.eq_coe_Ico`,
  `AddCircle.nsmul_eq_zero_iff`, `ZMod.toAddCircle`, `ZMod.toAddCircle_injective`, the instance
  `DivisibleBy (AddCircle p) ℤ`, `MvPowerSeries`, `MvPowerSeries.isUnit_iff_constantCoeff`,
  `IsLocalRing.of_nonunits_add`, `IsLocalRing.residue`, `HasSum`, `IsZLattice`,
  `closure_closedPoints`, `AlgebraicGeometry.pointEquivClosedPoint`, `AlgebraicGeometry.Proj`.
- **Tau Ceti** (pinned, each found):
  - `TauCeti.chartExp` and the lattice family of C7 (files Topology/Algebra/Group/ChartExponential
    and ChartExponential/Lattice; also `TauCeti.analyticAt_φ_chartExp` and
    `TauCeti.eq_chartExp_of_hasFDerivAt` for a remark on uniqueness);
  - `Module.Basis.quotientLatticeEquiv` (Algebra/Module/ZLattice/Quotient);
  - `TauCeti.AlgebraicGeometry.AbelianVariety` with `AbelianVariety.smooth` (2.7(d)).

**Addition requested** (searched by object in Mathlib, Tau Ceti, main and the open pull requests;
report). (A4) goes to AbelianSchemesAndArithmeticModuli, which is on main and earlier in the order.
A package lane writes it. Until then this README cites it as "AbelianSchemesAndArithmeticModuli
A5.1 (the addition of AmbientAbelianVarietiesPartIV)". Open pull requests #5447, #6719 and #7682
change that roadmap; none drops or renumbers A5.1.

| Clause of (A4) | Already stated (cite) | Recorded as addition |
| --- | --- | --- |
| t : A(ℂ) → (ℝ/ℤ)^(2g), a group isomorphism and a homeomorphism for the usual topologies | A5.1: the analytic isomorphism V/Λ ≅ A^an with Λ a full lattice of rank 2g; Tau Ceti `Module.Basis.quotientLatticeEquiv` (a lattice basis identifies the quotient with `UnitAddTorus`) | none: the composite of the two, written in one line |
| t⁻¹ continuous from the torus to the Zariski topology of A | ReductiveGroups §3A.5c (the points of a principal open form an open subspace of the classical topology); ComplexComparisonPartII §C-1.1 (the underlying space of A^an is that topology) | none |
| C⁻¹·dist(t x, t y) ≤ chord(x, y) ≤ C·dist(t x, t y) for all x, y, with chord the chordal distance of the embedding | nowhere (searched "chordal", "bi-Lipschitz", "projective distance" in every roadmap and both libraries) | whole clause, with its route as filed |
| for A defined over a number field F, one C for every conjugate σ(A), σ ∈ Aut(ℂ) | nowhere | whole clause, with its route as filed |

Coordination for the package lane. AmbientAbelianVarietiesPartIII's addition (A2) puts a chordal
distance chord_v into HeightsRationalPointsAndObstructions §0.14a, for points over the completions
of a number field. HeightsRationalPointsAndObstructions is later in the order than
AbelianSchemesAndArithmeticModuli. So (A4) defines its chordal distance on ℙ^N(ℂ) itself, and says
that at an archimedean place it is the chord_v of §0.14a. I checked the filed route of (A4) and
found no error (report).

## Consumers

- **ArcsAndDiscsOnAmbientAbelianVarieties** (#42717): §1 at every index set (G2).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#42718): §§1–4; §2(a), (c); §3(b), (d), (e);
  §4(b), (d), (f). Its §19 restates the route of the instance located at §3(e).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** (#42719): §§1–4, 6–7; §2(b); §3(d); §4(b), (c),
  (d), (f); §7. Its §14 restates the route of the instance located at §4(f). Its remark that the
  torus classes then hold without class argument is 2.7(e) by a second route (G1).
- **SmallSectionsOnAmbientAbelianVarieties** (#42739): §§2–3; §3(b)–(d).
- **SmallSectionsOnAmbientAbelianVarietiesPartII** (#42740): §§2–3; §3(d) (SmoothKit field (1)).
- *Not a consumer:* SmallSectionsOnAmbientAbelianVarietiesPartIII (#42741) cites Parts I–III of
  the family and not this part.
- **AmbientAbelianVarieties** I–III: name §7 in the family's list of headlines only (prose).
- Through these, **TateShafarevichFiniteness** (main), the end goal, which names the ambient model as
  not planned there.

## Sources

Recorded in `packages/AmbientAbelianVarietiesPartIV/sources.toml`. All are readable legally; no text
is missing and no references request was written.
- **OAI26lib.** The formal library of the repository openai/math, folder lean/OAI/NumberTheory,
  commit 25d68c0.
  - Apache-2.0, licence class author-page, certified. Keyed by ShaAV/Torus/Instance.lean.
  - Seventeen further files of the filed Source lines were read through the sources service at the
    same commit: Analytic/Defs, Inf/{Aug, Basic, Arc}, Smooth/{Basic, ParamsLinear, Arc, Discharge},
    Disc/{Defs, Basic, Proof, Eval} and Torus/{Basic, API, Arch, Transport, Uniform, Conj}.
  - Consulted as text, nothing built. Cited by path and declaration (C2).
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - From the authors' repository openai/math at commit 25d68c0, file paper.pdf. Class author-page,
    certified; the same key and file as the rest of the family.
  - Lemma 2.13 (p. 28) and the paragraph on p. 31 of its proof (C2). Printed pages equal page
    positions. For §8 only.
- No book or paper is cited for the routes, as filed. AbelianSchemesAndArithmeticModuli A5.1 and
  ReductiveGroups §3A.5c carry their own sources (the Stanford VIGRE notes on complex abelian
  varieties; SGA 1 Exposé XII; Serre's GAGA) for the facts (A4) and 2.7(d) cite.

## Risks

- **R1. The base parts are not designed yet.** Parts I–III are claimed, with no triage file. This
  part cites them by filed ids (Suppliers). If their designs renumber, this design follows their
  tables. If Part I's design states the converse of §10(d), 2.7(d) cites it (G1).
- **R2. G1 rests on an addition and on a bridge.**
  - 2.7(e) is T1 only once (A4) is written into AbelianSchemesAndArithmeticModuli A5.1 by a package
    lane. Until then its status line names the addition (C3).
  - 2.7(d) is real algebraic geometry: Proj of I(X), morphisms from presentations, glueing on dense
    ℂ-points, the Jacobian tangent space. Its ingredients are all stated (Part I (A1), Mathlib, Tau
    Ceti), but the route must be written with care. The design must not shorten it to "classical".
- **R3. The filed headline stays conditional here.** The instances of SmoothKit and DiscKit are
  proved only in later roadmaps (ArcsAndDiscs II §19, III §14), so §7(a)–(c) remain "under DiscKit"
  in this roadmap. The unconditional form is 2.7(e), by the classical route.
- **R4. Order.** AmbientAbelianVarieties I–III, LocalDifferentsThroughEmbeddings and
  EllipticCurveEnvironments are targets or designs and are not yet in the merge order. The order
  must place them before this roadmap, and this roadmap before ArcsAndDiscs I–III and SmallSections
  I–III.
- **R5. Sources.** The formal library and the manuscript are machine-written and unrefereed. Every
  statement here is checked against the declarations (report). No route depends on the manuscript.
