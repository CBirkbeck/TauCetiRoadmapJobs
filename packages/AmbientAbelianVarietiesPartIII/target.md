Verdict: part-ii
Name: AmbientAbelianVarietiesPartIII
Base: AmbientAbelianVarieties
Owner: none

# Ambient abelian varieties, Part III: slack functions and the chordal calculus at every world, canonical weights with the metric class and its closed term, the height, and the shift law

Filed as board issue #42679. The design reads the whole filed text in
`packages/AmbientAbelianVarietiesPartIII/filed.md`. This brief records the verdict. It binds the
design to the conventions C1–C7 and the general statements G1–G4 below. The report
(`reports/TARGET-AmbientAbelianVarietiesPartIII.md`) records the searches, the checks of the filed
statements against the formal library, the manuscript and the pinned libraries, and the consumer
census.

The most important items:
- **G1, new 2.6a.** The canonical weight is unique. Two functions that satisfy the laws (2), (4),
  (5) and (6) of the filed §6(a) at one world agree, whatever their constants. So the weight does
  not depend on the choice the Lean makes. The definitions can be honest (C5).
- **G2, new 2.10a.** The filed height is the library's height. Its naive part is Tau Ceti's
  absolute projective height. For an abelian variety A over a number field, embedded so that its
  ambient abelian variety is standard, the height is the Néron–Tate height of
  HeightsRationalPointsAndObstructions §0.19. The route is Tate-limit uniqueness, which Tau Ceti
  proves (`TauCeti.tateLimit_unique`). The filing records that the Lean has no such identification.
- **G3, new 2.9a and 3.11a.** The class arguments are closed. Pads holds
  (LocalDifferentsThroughEmbeddingsPartII 1.3), so filed §9 holds outright. MetricKit holds
  (2.6(e)), so the shift law holds outright.
- **C3, two of the three unwritten steps of the headline route have library homes.** The descent
  of the Nullstellensatz coefficients is Tau Ceti `TauCeti.exists_homogeneous_coordinate_certificate`.
  The completeness of the closed chordal ball comes from Mathlib (ℂ_[p] is a completion;
  `ContractingWith.exists_fixedPoint`). The headline 2.6(e) stays T2.
- **Additions A1–A3, re-scoped by search** (Suppliers). Clauses that are already stated are cited.
  The [n]-on-the-residue-disc clause of A1 moves from §0.23 to §1.18 with A3. Without that move,
  §0.23 (Layer 0) would cite the formal chart of §1.15b (Layer 1). The text of the additions in HeightsRationalPointsAndObstructions
  must not name ArakelovGeometryAndAbelianHeightsPartII or ArithmeticDynamics. Both are later than
  HeightsRationalPointsAndObstructions in the order. Their comparisons stay in this README.

| Part | Roadmap | Board issue | State on the board |
| --- | --- | --- | --- |
| I | AmbientAbelianVarieties | #42677 | target, claimed; no triage file yet |
| II | AmbientAbelianVarietiesPartII | #42678 | target, claimed; no triage file yet |
| III | this roadmap | #42679 | this triage |
| IV | AmbientAbelianVarietiesPartIV | #42680 | target, available |

**Why `part-ii`.** The filing describes a four-part roadmap whose Part I is AmbientAbelianVarieties.
This part uses the objects of Part I:
- projective sets with normalised coordinates, forms and lead (Notation);
- regular maps (§2(b)) and the Segre product (§3(a));
- the minor test (§5(b));
- ambient abelian varieties, act_g, Stable, "defined over", rational points and Algebraic (§6(a)–(b));
- the group of regular maps (§6(d)).

It also uses the objects of Part II: lines, units and sections (§1(b)); O(1), pullback and fullness
(§2(a)–(c)); law data and Standard (§4(b)–(c)). Neither Part I nor Part II uses this part. Both name
it only in the family's list of parts and headlines; I read both issue texts in full. Part IV, the
ArcsAndDiscs family and SmallSectionsOnAmbientAbelianVarietiesPartIII consume it. So this part
continues the base in its own direction of supply. It is not a merge: each part has its own
subject and headline, and the filer split the material where the dependencies split it.

**No merge, not a duplicate.** I compared the target by object with every open target and design
on the board, with main and the open roadmap pull requests (index of 2026-12-22), and with the
pinned Mathlib and Tau Ceti. The report has the detail.
- *AmbientAbelianVarieties* I–II (#42677, #42678) are suppliers. One fact is shared. Part II §4(c)
  builds π in its route as the unit of Q = H₂²/((x + y)*H·(x − y)*H) with value 1 at 0. The first
  step of the filed §11(e) route needs the same fact for the fixed law data. If Part II's design
  states it as a clause, 3.11(e) cites it (C4). This is one sentence of a route, not a second plan.
- *AmbientAbelianVarietiesPartIV* (#42680) owns arcs, discs, DiscKit and the torus classes. It cites
  this part's §§1–6. It is a consumer.
- *EllipticCurveTorsorPoints* (design #43338) owns the Green function, the chord of a metrized
  theta model, its canonical height, rigidity (§3(d)) and Cauchy–Schwarz (§4(c), its addition A1 to
  HeightsRationalPointsAndObstructions §0.21). Its chord is a scalar of the elliptic theta model.
  Its height lives on T², not on an ambient abelian variety in projective space. It supplies the two
  facts on abelian groups that 2.10 uses. Its triage already lists this part as a consumer.
- *EllipticCurveEnvironmentsPartII* (design #43332): its §8(a) (quadratic functions) is a supplier.
  Its chord identities (§7) are those of the Weierstrass group law. Its metric and slack s_w belong
  to a metrized theta model. These are other objects.
- *LocalDifferentsThroughEmbeddings* I–II (designs #43302, #43317) own worlds' absolute values,
  loss, Over, field-finite functions, asum, pads, inertia and Pads. Both are suppliers.
- *ArcsAndDiscsOnAmbientAbelianVarieties* I–III (#42717–#42719) state power series, Gauss norms and
  discs at every world. They cite §§1–8 and 10 here; they are consumers.
  *SmallSectionsOnAmbientAbelianVarieties* I–II (#42739, #42740) state forms of high degree and
  Hilbert data; there is no overlap, and "slack(X)" there is a natural number (C6). Its Part III
  (#42741) cites §§1–4, 6–7: a consumer.
- *Tree and libraries.* HeightsRationalPointsAndObstructions owns, in general form:
  - Weil heights (§§0.11, 0.16) and Tate's limit (§0.18);
  - Néron–Tate heights (§§0.19–0.21) and canonical point metrics (§§0.22–0.23);
  - the generator comparison (§0.14a), formal charts (§1.15b) and torsion specialisation (§1.18).

  ArithmeticDynamics has the chordal metric on ℙ¹ over one field (§§2.3, 2.34). Tau Ceti has
  Tate's limit, the absolute projective height, the height comparison for projective forms, the
  projective Nullstellensatz certificate and the elliptic inertia statements. Mathlib has
  `Height.logHeight` and local bounds for the values of homogeneous polynomials. Nothing in the
  tree, the open pull requests or the libraries states slack functions, sup norms and chordal
  distances on ℙ^N at all places with one family of constants, the metric laws, the shift law, or
  the identification G2. The name AmbientAbelianVarieties occurs nowhere on main or in an open pull
  request.

## Scope

**What this part owns.** Three layers as filed, with the comparison. X is a projective set in
Layer 1 and an ambient abelian variety from 2.6 on, as filed.

1. *Layer 1, the chordal calculus* (filed §§1–5):
   - §1: slacks (c ≥ 1, invariant under AutC, 1 over almost all primes), their order and monoid,
     arch(r), ofBounds, majorants;
   - §2: sup_w on ℂ^ι;
   - §3: size, peaks, wedge and the chordal distance chord_w;
   - §4: affine coordinates aff_i, alignment and Segre products;
   - §5: polynomial bounds at a world.
2. *Layer 2, canonical weights and the height* (filed §§6–10):
   - §6: MetricLaws (thirteen laws), slack_X, weight_w, height, the class MetricKit, its
     consequences, and the headline 2.6(e) (MetricKit holds);
   - §7: gap and the group operations;
   - §8: rational points and transport;
   - §9: inertia within a residue disc;
   - §10: the laws of the height.
3. *Layer 3, the shift law* (filed §11): the shift scalar, the ratio identities, the class
   ShiftLaw, its term under MetricKit and the unit property.
4. *Relation to the manuscript* (filed §12), one line per difference.
5. The general statements G1 (2.6a), G2 (2.10a) and G3 (2.9a, 3.11a).

**Boundaries.**
- *Part I* owns projective sets, forms, lead, regular maps, the Segre product, the minor test,
  ambient abelian varieties, conjugation, Stable, "defined over", rational points and Algebraic,
  and the projective model with its addition (A1) to SchemeAndStackFoundations §0.3 (used by G2).
- *Part II* owns lines, units, sections, Pic, O(1), pullback, fullness, the cube law, law data
  (ν_n, π, M_(n,i), A_(i,j)) with validity, Standard and its term. Its addition (A2) to
  HeightsRationalPointsAndObstructions §0.25 owns the classical form of the law data.
- *Part IV* owns arcs, discs, DiscKit and the torus classes.
- *LocalDifferentsThroughEmbeddings* owns:
  - Amb, AutC, alg, fixed fields and number fields (1.1–1.2);
  - pads, padAlg and inertia (2.3–2.4);
  - |·|_w and loss (4.10);
  - w·g, Over and field-finite functions (4.11);
  - asum with its laws and the product formula (4.12).

  Worlds themselves are EllipticCurveEnvironments 4.11(a). Pads and its theorem are
  LocalDifferentsThroughEmbeddingsPartII 1.1 and 1.3.
- *EllipticCurveEnvironmentsPartII* 2.8(a) owns quadratic functions on abelian groups.
  *EllipticCurveTorsorPoints* 2.3(d) owns rigidity and 2.4(c) owns Cauchy–Schwarz.
- *HeightsRationalPointsAndObstructions* owns Weil and Néron–Tate heights, canonical point metrics,
  the generator comparison and torsion specialisation. The additions A1–A3 go there. A package
  lane writes them, not this design.
- *Not here:* twists and periods, the reduction to simple principally polarized varieties, and
  descent. These are M2 §1.2's counterparts, located only in filed §12. The proof of the instance
  of the class Pads is not here either.

### Conventions (binding on the design)

- **C1, section ids.** Consumers cite filed ids. Part IV cites §§1–6, §3, §5, §6(c), (e).
  ArcsAndDiscs I cites §§1–3, 6(d), 6(e), 8, 10(b). ArcsAndDiscs II cites §§2–4 and loss2.
  ArcsAndDiscs III cites §1(b), (d), §3(c), §4(b)–(e), §5(a), §6(a) law (10), §6(b), (e), §7(b).
  SmallSections III cites §1(a), (d), §§3–4, §3(c), §6(b), (c), (e), §7(a)–(b). No filed id may move.
  - Use the filed § number as the minor id, as the family's triages do: Layer 1 is 1.1–1.5,
    Layer 2 is 2.6–2.10, Layer 3 is 3.11. Clause letters, the law numbers (1)–(13) of §6(a) and
    (1)–(6) of §11(c) stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n.
  - New targets take suffixed ids: 2.6a (G1), 2.9a and 3.11a (G3), 2.10a (G2).
  - Filed §12 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
  - If a check refuses ids that are not contiguous, use 1.1–1.5, 2.1–2.5, 3.1 and give a table.
  - Cite suppliers at the ids their triages fix:
    - LocalDifferentsThroughEmbeddings: §§1–4, 10–12 are 1.1–1.2, 2.3–2.4 and 4.10–4.12;
    - LocalDifferentsThroughEmbeddingsPartII: §1(a), (c) is 1.1 and §1(b) is 1.3;
    - EllipticCurveEnvironmentsPartII: §8 is 2.8;
    - EllipticCurveTorsorPoints: §§3, 4 are 2.3, 2.4.

    Parts I and II have no triage yet. Cite them by filed number and follow their tables when they
    have them.
- **C2, citations of the sources.**
  - M2 is OAI26TSF. Cite it by printed number and page, checked against the PDF: §1.2 and (1.1)
    (p. 2); Lemma 1.3 (p. 3); §2 (p. 16) with its projectively normal embeddings (p. 17);
    Definition 2.9 and the paragraph after it (p. 22); §30 (p. 599). The filed "l.84, 783,
    1001–1018, 28783" are lines neither of build/main.tex nor of the PDF text at commit 25d68c0
    (report). Drop them. M2 is a comparison only (§12, the Remarks of 2.6 and 2.10), never a route
    input.
  - The formal library is OAI26lib (key file ShaAV/Metric/API.lean). Cite it by path and
    declaration name, never by line. The filed "File.lean:a–b" ranges become names. Every filed
    range matches the file at 25d68c0 (report), for instance:
    - Metric/API.lean: `MetricLaws`, `slack`, `weight`, `height`, `MetricKit`;
    - Metric/Proof.lean: the instance `metricKit`;
    - Line/Shift.lean: `AV.shift` and `ShiftLaw`;
    - Line/ShiftProof.lean: `shift_unit` and `shiftLaw`;
    - Metric/Inertia.lean: `Rat.chord_inertia`;
    - ShaFiniteness/Green/Height.lean `quadratic_cauchy` and Green/Local.lean
      `nonpos_of_quadratic` (the two §10 lemmas).
- **C3, statuses.**
  - Keep the filed status words. Every theorem of §§1–11 restates a declaration proved in the
    collection's Lean development.
  - Statements "under MetricKit" are stated with the class, as in the Lean. The Conventions say
    once that 2.6(e) closes the class, so each of them holds outright. 3.11a writes this out for
    the shift law.
  - 2.6(e) stays T2 (the Lean's steps). Two of its three unwritten steps now have library homes;
    write them in:
    - step 1's descent of the coefficients to algebraic numbers: Tau Ceti
      `TauCeti.exists_homogeneous_coordinate_certificate`. It gives a certificate over the
      coefficient field (a number field over which X and the forms are defined), so the
      coefficients are algebraic;
    - step 5's completeness of the closed ball: ℂ_[p] is `UniformSpace.Completion` (Mathlib
      `PadicComplex`). The ball is closed through aff_i (OAI26lib Metric/Complete.lean). Mathlib
      `ContractingWith.exists_fixedPoint` gives the fixed point.

    The mixed-difference estimate of step 5 stays the Lean's (Metric/Mixed.lean,
    Metric/FirstOrder.lean).
  - The additions A1–A3 are not inputs of these routes. 2.6 and 2.9 name them on Compare lines,
    not on Needs lines. The filed "Needs: (A1), (A2)" of §6(e) and "(A3)" of §9 become Compare
    lines.
  - 2.9 is T1 under the class Pads. 2.9a is T1 by LocalDifferentsThroughEmbeddingsPartII 1.3. If
    that design does not state 1.3 as a theorem, 2.9a falls back to "given the class".
- **C4, direction of supply.**
  - Suppliers (Suppliers) are all earlier in the order. No Needs line names a consumer (Part IV,
    ArcsAndDiscs I–III, SmallSections III).
  - If Part II's design states "π is a unit of Q" for the fixed law data, the route of 3.11(e)
    cites it instead of re-deriving it.
  - The comparisons with ArakelovGeometryAndAbelianHeightsPartII §7.1 (good reduction gives the
    model metric up to a constant) and ArithmeticDynamics §§2.3, 2.34 (chordal Lipschitz bounds on
    ℙ¹) stay in this README. Both roadmaps cite HeightsRationalPointsAndObstructions, and it cites
    neither, so the additions' text there must not name them.
- **C5, data chosen by the Lean.**
  - slack_X and weight_w are `Classical.epsilon` choices in the Lean, and asum (supplier) is one
    too.
  - Keep the names slack_X, weight_w and height for the consumers. Never define data by `.choose`
    of a `sorry`'d existence.
  - Preferred: a predicate for the laws (MetricLaws itself). With G1, weight_w is the unique
    function satisfying MetricLaws(X, w, C, ·) for some C. Define slack_X as in the Lean (epsilon of
    the filed property), as LocalDifferentsThroughEmbeddings' triage allows for asum. If the gate
    refuses that, state every result for every slack c with ∀ w, ∃ wt, MetricLaws(X, w, c(w), wt).
    Consumers read "slack_X(w) ≤ C" as "for such a slack" (G1 makes MetricLaws monotone in C,
    below).
- **C6, names.** Record each homonym once, at first use:
  - "slack": the slack function c : World → ℝ of §1. EllipticCurveEnvironmentsPartII's s_w is the
    slack of a metrized theta model, and SmallSections' slack(X) is a natural number of Hilbert data.
  - "chord": chord_w of §3, not EllipticCurveTorsorPoints' chord(P, Q), a scalar of the theta
    model. chord_v of A2 is chord_w at a place (2.8(b)).
  - "height": §6(b)'s height, the Néron–Tate height ĥ of HeightsRationalPointsAndObstructions (G2),
    and EllipticCurveTorsorPoints' height of a theta model.
  - "weight": weight_w, not the weights wt(β) of SmallSections' jets.
  - π: the law data, not the number. "size": size_w(x), not a matrix size. "peak", "gap" and "lead"
    as filed.
- **C7, the acceptance test.**
  - Suggested.lean states, with `sorry`:
    - the headline 2.6(e) (MetricKit holds);
    - 3.11(d) and 3.11a (the shift law);
    - 2.10(c) (quadratic, nonnegative);
    - G1 (2.6a) and G2 (2.10a);
    - 2.7(c) (separation of torsion);
    - 2.9a;
    - a sample of 1.3(b) (the triangle inequality with loss2²).
  - None of the upstream objects is in Mathlib or Tau Ceti. The file restates them as simple
    definitions, with laws as fields and no sorry'd data: worlds with |·|_w and loss, Over,
    field-finite functions, asum, projective sets, ambient abelian varieties, act_g and Stable,
    law data with validity and Standard, slacks. Follow the suppliers' Suggested.lean files where
    they exist, so that the definitions agree. Import only the Mathlib and Tau Ceti modules used
    (Height.Basic, Padics.Complex, MvPolynomial, TauCeti.NumberTheory.Height.TateLimit and
    ProjectiveTuple). No `set_option`.
  - Add Checks the filing lacks, for instance:
    - X = ℙ⁰: size = 1, weight = 1, height = 0;
    - for 2.6a: wt and 2·wt cannot both satisfy (4)–(6), since r = 2 would need 2^(n²) bounded;
    - for 2.10a(i): x = [1 : 2] over ℚ gives asum log size = log 2, the absolute height of
      (1, 2);
    - for 3.11(b): the exponent identity m(x + y)² + (x − my)² = (m + 1)x² + m(m + 1)y² at m = 2.

### General statements (binding)

- **G1. Uniqueness of the canonical weight (new 2.6a, T1).** Let X be an ambient abelian variety
  with valid law data (Part II §4(b)), w a world, C, C′ ≥ 1, and wt, wt′ : X → ℝ positive
  functions. Suppose wt satisfies laws (4), (5), (6) of §6(a) with C, and wt′ satisfies them
  with C′. Then wt = wt′.
  - Consequences:
    - (i) MetricLaws(X, w, C, wt) and C ≤ C′ give MetricLaws(X, w, C′, wt), because (12)–(13) need
      C′ = 1, hence C = 1;
    - (ii) under MetricKit, weight_w is the only function satisfying MetricLaws(X, w, C, ·) for any
      C. So it depends neither on the choice of slack nor on the choice of function, and filed
      §8(c) is its two-world form.
  - Route: r = wt/wt′ is positive with r(nx) = r(x)^(n²), since ν_n has no zero (validity).
    By (4)–(5), r lies in [(CC′)⁻¹, CC′]. So every r(x)^(n²) is bounded and r = 1. This is the filed
    §8(c) route with w = w′.
  - Lean: OAI26lib Metric/Transport.lean `weight_eq_of` states it for the chosen weight. The general
    form is not stated there.
- **G2. The height is the library's height (new 2.10a, T1).**
  - (i) No class. For x rational over alg, asum(w ↦ log size_w(x)) is the logarithm of
    Tau Ceti's `TauCeti.absoluteProjectiveTupleHeight` of the coordinate vector of x.
    - Route: the coordinates lie in a number field K (2.8(a)), and w ↦ log size_w(x) is Over K
      and field-finite (2.10(a)). Then LocalDifferentsThroughEmbeddings 4.12(a) gives asum = psum.
      psum is Mathlib's weighted sum over places divided by [K : ℚ]: infinite places with their
      multiplicity, finite places with their local degree (LocalDifferentsThroughEmbeddings
      3.6(c)(i), the G3 of its triage). So it is `Height.logHeight` of the coordinate vector over
      [K : ℚ]. Tau Ceti `TauCeti.logHeight_eq_finrank_mul_log_absoluteProjectiveTupleHeight`
      finishes.
  - (ii) Let K ⊆ ℂ be a number field, A/K an abelian variety and i : A → ℙ^N_K a closed
    immersion. Let X, with e : A(ℂ) → X, be the ambient abelian variety that Part I's addition (A1)
    to SchemeAndStackFoundations §0.3 makes of i (the normalised coordinate vectors, with the
    transported group law). If X is Standard, then L = i*O(1) is symmetric, and
    height(e(x)) = ĥ_L(x) for every x ∈ A(ℚ̄). Here ℚ̄ = alg ⊆ ℂ and ĥ_L is
    HeightsRationalPointsAndObstructions §0.19's `neronTateHeight` in its absolute normalisation.
    MetricKit is closed by 2.6(e), so (ii) has no class.
    - Symmetry: the forms M_(2,i) present [2] in degree 4 (Part II §4(b)), so [2]*L ≅ L⁴
      (Part I (A1)(v)). AbelianSchemesAndArithmeticModuli A1.5 gives [2]*L ≅ L³ ⊗ [−1]*L, hence
      [−1]*L ≅ L.
    - Height: height∘e and ĥ_L both scale by 4 under [2] (2.10(c); §0.19). Both lie at bounded
      distance from the Weil height of L. For height∘e this is (i), 2.10(e) and
      HeightsRationalPointsAndObstructions §§0.11, 0.16; for ĥ_L it is §0.19 `mem_weilHeight`.
      Tate-limit uniqueness (§0.18; Tau Ceti `TauCeti.tateLimit_unique`) makes them equal.
    - Remark (Compare, not a target): M2 Definition 2.9 (p. 22) identifies the weighted sum of
      log norms with −ĥ for its canonical metric. With (ii), weight_w·|s|_w in the coordinate frame
      is the canonical point metric of §0.23 on L, up to the rigidification.
  - If Part I's design does not state its addition (A1) with (iv)–(v), (ii) takes as hypothesis
    that X is the set of normalised coordinate vectors of i(A(ℂ)) with the group law of A. Then it
    proves symmetry from that hypothesis directly.
- **G3. The classes are closed (new 2.9a and 3.11a).**
  - 2.9a (T1, C3): for a pad e at p, a point x rational over padAlg(e) and g ∈ inertia(e) with
    Stable(g), chord_e(gx, x) < 1, with no class argument. Route: 2.9 and
    LocalDifferentsThroughEmbeddingsPartII 1.3 (`pads`).
  - 3.11a: the class ShiftLaw holds, with no class argument. Route: 3.11(d) (OAI26lib
    Line/ShiftProof.lean `shiftLaw`) with 2.6(e) (`metricKit`). Its status is that of 2.6(e).
- **G4. Small generalisations, as the Lean has them.**
  - 1.1(a): a slack is Over every K ∈ Amb, not only every number field (Metric/Slack.lean
    `«over»` takes K : Amb).
  - 2.8(b): w ↦ size_w(x) and w ↦ chord_w(x, y) are Over every K ∈ Amb over which x, y are
    rational (`Rat.over_size`, `Rat.over_chord`).
  - These replace the filed special cases. They move no id.

## Final targets

All as filed (whole statements in `filed.md`), at the OAI26lib declarations named in C2, with the
ids of C1.

**Layer 1: the chordal calculus (filed §§1–5).**

- **1.1** Slacks:
  - (a) the definition, the two constancies, Over every K ∈ Amb (G4), log c field-finite, finite
    range, bound(c);
  - (b) the pointwise order, ordered commutative monoid with joins, φ-combinations, common upper
    bounds, arch(r) ≥ loss_w(r);
  - (c) ofBounds(a, b);
  - (d) majorants of bounded, of field-finite and of algebraic functions.

  T1.
- **1.2** sup_w on ℂ^ι: attainment, homogeneity, the loss2 and sum bounds, the ultrametric forms
  at finite w, the archimedean form. T1. The homogeneous bound for one absolute value is
  Mathlib's `AbsoluteValue.eval_mvPolynomial_le` and `IsNonarchimedean.eval_mvPolynomial_le`
  (Compare, for 1.5(a)).
- **1.3** size, peaks, wedge and chord_w:
  - (a) the wedge laws and the triangle wedge(u, t)·sup v ≤ loss2²·max(…);
  - (b) chord symmetric, 0 ≤ chord ≤ loss2, zero exactly on the diagonal, the loss2² triangle,
    ultrametric at finite w;
  - (c) the minor, alignment and peak bounds.

  T1.
- **1.4** aff_i:
  - (a)–(e): the sup identities, the difference bounds, the B²·chord and loss2·chord bounds, peaks
    near a peak;
  - (f): alignment, and the Segre product with size(x, y) = size x·size y and two-sided loss2
    bounds.

  T1.
- **1.5** Polynomial bounds: (a) values, (b) the product telescoping, (c) differences, with the
  homogeneous variants. T1.

**Layer 2: canonical weights and the height (filed §§6–10).**

- **2.6** (a)–(c): MetricLaws with its thirteen laws, slack_X, weight_w, height, and the class
  MetricKit (definitions; C5). (d): the consequences under MetricKit (T1).
  **(e) headline:** MetricKit holds, by a term with no class argument (T2, C3).
  **2.6a** (G1).
- **2.7** (a) gap and its laws. (b) The group operations are Lipschitz with constant slack_X(w)
  under MetricKit. (c) At slack 1: isometries, and at finite w with |n|_w = 1, n is a chordal
  isometry near 0, torsion is separated (distance 1), and division and torsion points are found
  within residue discs. T1.
- **2.8** (a) rational points and X(K). (b) Transport of size, chord, peaks and gap, Over K (G4).
  (c) Transport and field dependence of weight_w. T1.
- **2.9** Under the class Pads: inertia moves a point rational over padAlg(e) by chord_e < 1. T1.
  **2.9a** (G3).
- **2.10** (a)–(b): cofiniteness and field-finiteness of log size and log weight, and the log
  parallelogram identity. (c) The height is quadratic and nonnegative, with height(nx) =
  n²·height(x); it is invariant under Stable g and vanishes on torsion. (d) The bounds for sums
  and √height. (e) |height(x) − asum(log size_w(x))| ≤ asum(log slack_X). T1. **2.10a** (G2).

**Layer 3: the shift law (filed §11).**

- **3.11** (a) The shift scalar shift_m (definition). (b) The ratio identities in a commutative
  group (T1). (c) The class ShiftLaw with its laws (1)–(6) (definition; the laws are T1 as filed).
  (d) Under MetricKit, ShiftLaw holds. (e) The unit property, no class: z ↦ shift_m(x(z), y(z)) is
  a unit of ratio_m(x*H, y*H; (x + y)*H, (x − my)*H) (T1). **3.11a** (G3).

**Relation to the manuscript** (filed §12), with the locators of C2.

The headline of the filing is 2.6(e). The general forms beside it are 2.6a, 2.10a, 2.9a and 3.11a.
The general forms of the local statements at good places are the additions A1–A3 to
HeightsRationalPointsAndObstructions (Suppliers).

## Suppliers

Earlier in the order of supply (board state in brackets):

- **AmbientAbelianVarieties** (Part I, base; #42677, claimed):
  - Notation (projective sets, normalised coordinates, forms_d, lead);
  - §2(b) regular maps; §3(a) the Segre product; §5(b) the minor test;
  - §6(a)–(b) (ambient abelian varieties, act_g, Stable, defined over, rational, Algebraic) and
    §6(d);
  - §10 with its addition (A1) to SchemeAndStackFoundations §0.3, (i), (iv)–(v) (G2(ii)).

  Every cited id exists in its filed text.
- **AmbientAbelianVarietiesPartII** (#42678, claimed): §1(b) units; §2(a)–(c) (O(1), fullness,
  pullback, O(1) on X × X); §4(b) law data and validity; §4(c) the term standard. Its addition
  (A2) to HeightsRationalPointsAndObstructions §0.25 is coordinated with A1 below.
- **LocalDifferentsThroughEmbeddings** (design #43302):
  - 1.1(d) (fixed fields) and 1.2 (number fields in ℂ);
  - 2.3 (pads, padAlg) and 2.4(b) (inertia);
  - 4.10 (|·|_w, loss, sum bounds);
  - 4.11 (w·g, worlds over one place differ by some g, Over, field-finite functions);
  - 4.12 (asum; (b) invariance; (c) the product formula and log|x|_w field-finite);
  - 3.6(c)(i) (its triage's G3: psum against Mathlib's weighted sum over places, for 2.10a).
- **LocalDifferentsThroughEmbeddingsPartII** (design #43317): 1.1 (the class Pads, law 2: inertia
  acts trivially on residues) and 1.3 (`pads`), for 2.9 and 2.9a.
- **EllipticCurveEnvironments** (design #43078): 4.11(a), worlds (through LocalDifferentsThroughEmbeddings 4.10).
- **EllipticCurveEnvironmentsPartII** (design #43332): 2.8(a), quadratic functions on abelian
  groups.
- **EllipticCurveTorsorPoints** (design #43338): 2.3(d), rigidity (a quadratic function bounded
  above is nowhere positive); 2.4(c), Cauchy–Schwarz for nonnegative quadratic functions. 2.4(c)
  is either its addition A1 to HeightsRationalPointsAndObstructions §0.21 or its fallback in 2.4(c),
  never both; cite whichever its design writes.
- On main, unchanged at every open pull request head (#3027, #7685, #5447; report):
  - **HeightsRationalPointsAndObstructions**: §§0.11, 0.16, 0.18, 0.19 (G2); §§0.14a, 0.22–0.23,
    1.15b, 1.16, 1.18 (the additions and their Compare lines);
  - **AbelianSchemesAndArithmeticModuli**: A1.4–A1.5 (rigidified seesaw; θ_n and σ; G2(ii));
  - **NeronModelsAndSemistableAbelianVarieties**: §5.1 (prime-to-p torsion unramified at good
    reduction; A3);
  - **ArakelovGeometryAndAbelianHeightsPartII** §7.1 and **ArithmeticDynamics** §§2.3, 2.34:
    Compare only, in this README (C4).
- **Mathlib** (pinned, each found):
  - `Height.logHeight` (G2);
  - `AbsoluteValue.eval_mvPolynomial_le`, `IsNonarchimedean.eval_mvPolynomial_le` and
    `IsNonarchimedean.apply_sum_le` (1.2, 1.5);
  - `PadicComplex` with `UniformSpace.Completion.completeSpace`, and
    `ContractingWith.exists_fixedPoint` (2.6(e) step 5);
  - `discrim_le_zero` (through EllipticCurveTorsorPoints 2.4(c)).
- **Tau Ceti** (pinned, each found):
  - `TauCeti.tateLimit_unique`, `TauCeti.abs_tateLimit_sub_le` (G2(ii));
  - `TauCeti.absoluteProjectiveTupleHeight`,
    `TauCeti.logHeight_eq_finrank_mul_log_absoluteProjectiveTupleHeight` (G2(i));
  - `TauCeti.exists_homogeneous_coordinate_certificate` (2.6(e) step 1, C3);
  - `Height.exists_logHeight_eval_ge_of_zeroLocus` and `Height.exists_abs_logHeight_eval_sub_le`:
    the global height form of step 1 and of A2's two-sided bound (Compare);
  - `WeierstrassCurve.Affine.Point.reductionHom_map_of_mem_inertiaSubgroup` and
    `WeierstrassCurve.torsionGaloisAction_eq_one_of_mem_inertiaSubgroup`: the elliptic cases of
    A3(ii)–(iii), for a Weierstrass curve with good reduction (Compare).

**Additions requested.** Each was searched by object in Mathlib, Tau Ceti, main and the open pull
requests (report). All three go to HeightsRationalPointsAndObstructions, which is on main and
earlier in the order. A package lane writes them. Until then this README cites them as
"HeightsRationalPointsAndObstructions §0.23 (the addition of AmbientAbelianVarietiesPartIII)", and
likewise for §0.14a and §1.18. They are comparisons for 2.6 and 2.9, not route inputs (C3).
Fallback: if the lane declines one, state it here as a Remark with its filed route in 2.6 (A1, A2)
or 2.9 (A3). Never state it twice.

- **A1, to §0.23** (canonical metrics of a symmetric rigidified L on an abelian variety A over K
  with an absolute value v).
  - Already stated, cited:
    - §0.23: the canonical metric is the unique bounded metric making θ an isometry (`isometry`);
      `change_isomorphism` (θ ↦ αθ rescales the metric by abs(α)^(−1/(q−1)), which is the filed
      clause that an unrigidified cθ_n is no isometry); uniqueness with the tensor, dual and
      homomorphism-pullback laws (`abelian_tensor/sum`);
    - AbelianSchemesAndArithmeticModuli A1.4 (rigidified trivialisations are unique) and A1.5
      (θ_n and σ);
    - M2 Definition 2.9 with the paragraph after it (p. 22), which states (i) with the filed
      route.
  - Recorded as the addition:
    - (i) every θ_n (n ∈ ℤ) and σ is an isometry for the induced canonical metrics. This is a
      corollary of the laws above. It is not stated: §0.23 states the laws for its defining θ, not
      for the rigidified θ_n and σ;
    - (ii) at a finite v where A has an abelian-scheme model to which L and its rigidification
      extend, the canonical metric is the model metric;
    - (iii) if sections s_0, …, s_N of the extended bundle embed the model, then ‖s(x)‖ =
      abs(s(x̃))_v / max_i abs(x̃_i)_v.
  - Moved to A3: the filed clause that [n], p ∤ n, maps the open residue disc of 0 onto itself,
    isometrically for chord_v. It needs the formal chart of §1.15b (Layer 1), and §0.23 is in
    Layer 0 with Needs §§0.18–0.22.
  - Notation: Part II's addition to §0.25 writes φ_n : L^(n²) ≅ [n]*L and ψ, the inverses of θ_n
    and σ here. The lane writes one notation. A1(i)'s route cites A1.4–A1.5, not §0.25, which comes
    after §0.23.
- **A2, to §0.14a** (forms f of degree d with coefficients in a number field K and no common zero
  on a closed X ⊆ ℙ^N over K).
  - Already stated, cited:
    - the two-sided bound with constants equal to 1 at almost all v: `generatorComparison.bound`
      and `finiteSupport`, applied to (f_k) and the monomials of degree d, as filed;
    - its global form: Tau Ceti `Height.exists_abs_logHeight_eval_sub_le`;
    - the certificate: Tau Ceti `TauCeti.exists_homogeneous_coordinate_certificate`;
    - the local upper bound: Mathlib `AbsoluteValue.eval_mvPolynomial_le`,
      `IsNonarchimedean.eval_mvPolynomial_le`.
  - Recorded as the addition: the chordal distance chord_v on ℙ^N over C_v, and the Lipschitz
    bound chord_v(f(x), f(y)) ≤ c_v·chord_v(x, y) on X, with one family (c_v) equal to 1 at almost
    all v. The route is the filed one.
  - The ℙ¹ cases are ArithmeticDynamics §2.3 (Lipschitz bound) and §2.34 (constant 1 at good
    reduction). They are compared here only (C4).
- **A3, to §1.18** (K a number field, v finite over p, chord_v over C_v).
  - Already stated, cited:
    - §1.18 `reduction_injective_torsion` (reduction is injective on prime-to-p torsion at good
      reduction; its route inverts [n] on the formal kernel by integral successive
      approximation);
    - NeronModelsAndSemistableAbelianVarieties §5.1 (prime-to-p torsion is finite étale, hence
      unramified, at good reduction). This is the filed last clause of (iii), that inertia fixes
      the prime-to-p torsion; cite it, not an addition.
  - Recorded as the addition:
    - (i) chord_v ≤ 1 on ℙ^N(C_v), with equality exactly for distinct reductions;
    - (ii) inertia moves a point of a closed subvariety over K_v, with algebraic coordinates, by
      chord_v < 1;
    - (iii) for A embedded by an abelian-scheme model and p ∤ n: separation of torsion (distinct
      x, y with nx = ny have chord_v = 1) and division within the residue disc;
    - with A1's residue-disc clause moved here.

## Consumers

- **AmbientAbelianVarietiesPartIV** (#42680): §§1–6: slacks, sup_w, size, peaks and chord, aff_i,
  §5 (Disc/Eval.lean), §6(c), (e). Its DiscKit instance takes MetricKit, closed by 2.6(e).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (#42717): §§1–3, 6, 8, 10; §6(d), §6(e), §10(b).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#42718): §§2–4 and loss2.
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** (#42719): §§1–7. In detail: §1(b), (d);
  §3(c); §4(b)–(e); §5(a); §6(a) law (10); §6(b), (e); §7(b).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): §§1–4, 6–7. In detail: §1(a), (d);
  §3(c); §6(b), (c), (e); §7(a)–(b).
- No open target cites §9 or §11. Their consumers are files of the collection that are not filed
  yet (the import closure of the solution module, as filed). They stay as filed.
- The base and Part II name this part only in the family's list of parts and headlines (prose).

## Sources

Recorded in `packages/AmbientAbelianVarietiesPartIII/sources.toml`. Both sources can be read
legally; no text is missing, and no references request was written.
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, file paper.pdf. Class
    author-page, certified; the same key and file as the rest of the family.
  - Locators of C2. Printed pages equal page positions.
  - For §12 and the Remarks of 2.6 and 2.10 (comparison only).
- **OAI26lib**. The formal library in the same repository, at commit 25d68c0. Class author-page,
  certified. It was consulted as text and not built.
  - Keyed by ShaAV/Metric/API.lean. All 32 other files the filing names (restated, route and
    located-only) were read through the service at the same commit.
  - Cited by path and declaration name (C2).
- Roadmaps and pinned libraries are cited by section or declaration (Suppliers). No book or paper
  is needed: the routes are written in the filing, and the additions' routes too.

## Risks

- **R1. The base and Part II are not designed yet.** Both are claimed with no triage file. This part
  cites them by filed ids (Suppliers). If their designs renumber, this design follows their tables.
  G2(ii) needs Part I's addition (A1)(iv)–(v); if Part I's design drops it, G2(ii) takes the
  fallback hypothesis written in G2.
- **R2. Suppliers in flight.** LocalDifferentsThroughEmbeddings I–II, EllipticCurveEnvironments
  I–II and EllipticCurveTorsorPoints are open designs. The merge order must place them, and Parts
  I–II, before this roadmap. 2.9a depends on LocalDifferentsThroughEmbeddingsPartII stating 1.3 as
  a theorem; otherwise the fallback of C3 applies.
- **R3. The additions.** A1–A3 are written into HeightsRationalPointsAndObstructions by a package
  lane, with the re-scoping above: the residue-disc clause moves to §1.18, and the text there
  names neither ArakelovGeometryAndAbelianHeightsPartII nor ArithmeticDynamics. If the lane
  narrows A1(ii)–(iii) to complete K, the Compare lines say so. Nothing in this roadmap waits for
  the additions.
- **R4. The headline stays T2.** The filed route of 2.6(e) lists the Lean's steps. Two of the three
  steps the filing leaves unwritten have library homes (C3). The mixed-difference estimate of step
  5 is still the Lean's. The design must not mark 2.6(e) T1. With A1–A3 and G2, a classical route
  exists: canonical metrics, generator comparison and formal groups. It may be recorded as a
  Remark, not as the status.
- **R5. Data chosen by the Lean.** slack_X and weight_w are choices (C5). If the gate refuses
  `Classical.epsilon` in a definition, the predicate form of C5 applies. G1 keeps every consumer's
  reading true.
- **R6. The acceptance test is large.** No upstream object of the family exists in a library. So
  Suggested.lean restates worlds, asum, projective sets, ambient abelian varieties and law data as
  simple definitions (C7). It needs nothing above the library, but it should copy the suppliers'
  Suggested.lean definitions so that they agree, and keep to the headlines.
- **R7. Machine-written sources.** The manuscript and the Lean are machine-written and unrefereed.
  The Lean was read as text and not built. I recomputed the following and found no error (report):
  - the identities behind 1.3(a) (the three-term identity), 1.4(f) (the Segre identity) and
    1.5(b) (telescoping);
  - the 2.8(c) argument and the ratio identities of 3.11(b);
  - 3.11(c)(3) at m = 0, 1, and the exponent identity of 3.11(e).

  The README keeps "proved in the collection's Lean development" and adds no status that the
  reading does not support.
