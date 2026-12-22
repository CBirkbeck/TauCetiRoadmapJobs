Verdict: part-ii
Name: HyperfiniteLengthCategoriesPartVI
Base: HyperfiniteLengthCategories
Owner: none

# Hyperfinite length categories, Part VI: cones with pairwise joint laws over a residue field, their metric, CAT(0), sorting and hinge geometry, the arena of views of a length category, and the geometry of flags

Filed as board issue #41557. The design reads the whole filed text in
`packages/HyperfiniteLengthCategoriesPartVI/filed.md`. This brief records the verdict and binds the
design to the items G1–G10 below. The most important:
- G1: thirteen other filed targets already cite this part by its filed numbers (`§2(a)`, `§6(d)`,
  `§13(e)`, `§14(a)`, `§16(c)`, …). The numbers stay readable.
- G2: Layer 2 (§§5–7, except §7(d), (f)) holds for every cone with pairwise joint laws over an
  ordered field with square roots. That general form is a new final target, and the arena at g is
  its instance. It is also what the acceptance test can state at the pins.
- G3: the filing asks CATZeroSpaces for an addition on metrics with values in an ordered field.
  Once it is there, §6(b), the gap form of §6(d) and §13(c) are its instances and are not proved
  a second time.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | HyperfiniteLengthCategories | design #42849; triage: design |
| II | HyperfiniteLengthCategoriesPartII | design #42868; triage: part-ii |
| III | HyperfiniteLengthCategoriesPartIII | target #41554, submitted; no triage file |
| IV | HyperfiniteLengthCategoriesPartIV | target #41555, submitted; no triage file |
| V | HyperfiniteLengthCategoriesPartV | target #41556, claimed; no triage file |
| VI | this roadmap | target #41557 |

**Why `part-ii`.** The target is the last filed part of a six-part family and continues it in the
same direction. Parts I–II build the universe, legality and the residue field R_g. Part III builds
length categories. Part IV builds flags, charts and the points of a chart, with the operations, the
pairing and the axioms (A), (S), (O), (B) on points (its §13). Part V builds rich families and rich
chart points (its §17). This part abstracts what those points satisfy into an *arena*, derives the
geometry every arena has, proves that the views of a length category form an arena (the family's
second headline, §9) and then develops the geometry of flags through it. By the board's
convention for the later parts of a family, Part I is the Base (as for
HyperfiniteLengthCategoriesPartII).

**No merge, not a duplicate.** I compared the target, object by object, with every open target
and design on the board, with main and the open roadmap pull requests, and with the pinned
Mathlib and Tau Ceti. The objects compared: joint laws as abstract positive integrals,
lattice-ordered cones with a superadditive pairing, the four-point estimate, the CAT(0) and CN
inequalities, sorting inequalities, stop-loss (hinge) functionals, a mean value principle on an
ordered field, a.e. filters of residue integrals, covered families, receipts, views and charts,
hyperproducts of flags, integral flags, midpoints and quadrilateral gaps, sectors, gradings along
a chain and shifted meshes. The report has the detail.
- *HyperfiniteLengthCategories Parts IV and V* (#41555, #41556). Part IV §§12–13 own charts and
  their points, with (A), (S), (O), legality (T1) and the bound (B) (T2). Part V §17 owns rich
  chart points (T2). §9 here takes them. Neither restates a file restated here. Their mentions of
  "Part VI §9" and "Part VI §§6, 13" are classification lines, not Needs.
- *ContinuousRankLatticesAndFiltrations* I, II, IV (#6941, #7002, #7652). These are the
  real-valued home of the same geometry: the joint rank measure of two L² filtrations and the L²
  distance (I §§4.2, 5.1–5.3); the cone theorem and the superadditive cone pairing (II §§4.1, 7.2);
  geodesic points of real CAT(0) spaces (II §1.1); the sorting inequality of exponent 2 for 𝔉(L)
  (IV §§2.1–2.3). Here values lie in R_g, there is no completeness, and every operation is legal.
  None of their statements applies to R_g-valued distances, so they are comparisons (G8), not
  suppliers and not duplicates.
- *ContinuousRankLatticesAndFiltrationsPartIII* (#7443). It owns relative ranks and rank
  distances of isotone valuations (§§2.1–2.2). §7(b)–(c) at a = 0 are their instances for tr (G4).
- *CATZeroSpaces* (main) §§1.1, 1.3, 2.1; CATZeroSpacesPartII (#7160). Reshetnyak, the
  quadrilateral characterization and Busemann convexity are stated only for real pseudometrics.
  The ordered-field form is the addition of G3.
- *StochasticOrders* (main) §4.1 has the stop-loss form for probability laws with all thresholds.
  The half-line and window forms are the second addition (Suppliers); no route here uses it.
- *NonstandardExtensionsAndTransfer* (design #42755) §11(f): internal null sets at a convex
  subring of *ℝ, the counterpart of §4. It stays a comparison (G9); its triage records this part
  as a comparison consumer.
- *MetricPoincareInequalities* (design #42700) keeps its ordered-field remark as a remark and
  plans nothing over ordered fields.
- *Other filings.* No other open target or design restates a file restated here. Only
  SamplingFromExpandingNets (#41558) and ExtractionOfGaussianFlagsPartIII (#42165) name these
  files, and both under "Located", as what they take from this part.
- *Libraries.* Mathlib has no metric with values in an ordered field, no stop-loss transform and
  no cone with joint laws. Tau Ceti has CAT(0) spaces over ℝ (`TauCeti.IsCATZeroSpace`,
  `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, `TauCeti.IsGeodesicSegment.dist_sq_le`) and the
  layer-cake formula for the stop-loss transform
  (`MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`). It has none of
  the objects of this part.

## Scope

**What this part owns.** Four layers, as filed. The order is forced. Layer 2 needs the arena
axioms and the joint calculus. Layer 3 needs §4 (receipts are read through the a.e. filter) and
§5 (the Check of §9). Layer 4 needs the views of §10.

1. *Arenas, covered families, the a.e. filter* (filed §§1–4).
   - Joint laws and arenas at a scale (§1).
   - The derived operations and the joint calculus, with (B) on testable index types and a box
     for every point (§2).
   - Covered families with legal extrema, zeros and preimages over them (§3). No later section
     needs §3. It is kept for its citers (G6).
   - The G-a.e. filter of an internal measure of moderate mass, with Markov, strictness and change
     of scale (§4).
2. *The geometry of an arena* (filed §§5–7).
   - Identities and order (§5).
   - The metric, the four-point estimate, the CAT(0) inequality, Busemann convexity along
     segments and sorting (§6).
   - The hinge functionals owe and tail, the d₁ calculus, the mean value principle in R_g, and
     domination of tails and distances by owe (§7).
3. *The arena of views* (filed §§8–10).
   - Receipts: internal measures on the atoms of a frame that compute read; displays; joint laws
     of two chart points (§8).
   - The headline: the views of a length category at g form an arena, with projection (§9).
   - Volume views; the fine and unit points of a flag; the distances of flags (§10).
4. *The geometry of flags* (filed §§11–16).
   - Hyperproducts of flags and their additivity (§11).
   - Integral flags and floors (§12).
   - Midpoints, quadrilateral gaps, excess, rectangles and flatness; the vocabulary of packets
     and tapes (§13).
   - Sectors and induced flags, fat, gain and charge (§14).
   - Slicings, the graded flag, loss and its bounds (§15).
   - Shifted meshes, with the quadrature, moment and incidence estimates (§16).

**Headlines of this part:** the arena of views (§9), the family's second headline, together with
the geometry of every arena (§§5–7) and of flags (§§13–15), which the consumers take.

**Imported by name and section, never restated.** The ids are the filed ones of each supplier
until its design numbers them (G7).
- *Part I*: §5 (transfer, ★), §6(e) (idx), §§6–7, §8 (testable types, probes, retracts §8(d)),
  §§9–12 (spaces, laws, plots, legality, closure rules).
- *Part II*: §1 (=ₐ), §2 (scales, moderate, tiny), §6 (R_G, val, res, √), §7(b) (lifts),
  §8(a), (e), (f) (the tiny positive, extrema), §9(b), (c) (meshes, maxima on intervals),
  §§10–11 (finite-support measures, ∫, residue integrals, (d), (e)), §12 (residue sums, avg),
  §13(e) (telescoping), §14 (internal permutations).
- *Part III*: §§9, 14 (objects, Sub V, dim, D, hull, subquotients, the leakage inequalities
  §14(b)), §§15–17 (products, joins, D additive on products §17(c)).
- *Part IV*: §§2–13. That is grains, flags, cuts, cut maps, the cone operations, layer integrals,
  lift, tr, over, d₁, frames, codes, the joint frame, moment, pair, cone identities, charts and the
  points of a chart (§13; T1 for its opening and (a), (b), (d); T2 for (c)).
- *Part V*: §5(c) (two-way families), §11(a) (petit), §12(a) (rich spaces and laws), §14
  (wealth), §17 (rich chart points; (a)–(b) T2).
- *CATZeroSpaces* §1.3 with the addition of G3; *ContinuousRankLatticesAndFiltrationsPartIII*
  §§2.1–2.2, 3.1 under G4.
- *Mathlib*: `Filter` (§4), `Finset.card_biUnion_le` (transferred in §11), and Finset sums.

**Not in this part** (as filed): any step of the collection's top-level argument on ranks; the
tactics flat, stage, layer, trop, rtrop, cash and legal, which are described in words only and
are never targets; completion of the cone and standard parts (M2 §7.3.6 does those; the Lean
does not).

## Corrections and generality (binding on the design)

- **G1. Filed numbers stay readable.** The design numbers sections `### k.n` (the worker reads
  only these as targets), with k the filed section number. A Conventions table maps every filed
  `§k(x)` to its new place. That includes the clauses that become citations or instances under
  G3–G4, and §3(b), which is Part II §8(a). The citers and their ids are listed under Consumers.
  Every id they cite exists in the filed text (checked).
- **G2. Layer 2 in its general form.** The filed §§2(b)–(c), 5, 6, 7(a)–(c), (e) use only the
  laws of an ordered field with square roots, and the axioms (J), (A), (S), (O) at one object.
  Write K for a linearly ordered field with a map √ such that √x ≥ 0 and (√x)² = max(x, 0)
  (every real closed field; R_g by Part II §6(c)).
  - A *pair-law cone over K* is a lattice P with an addition and an action of K, an element
    m ∈ K, maps c : K → P and π : P × P → K, such that any two elements have a joint law
    (filed §1, with K in place of R_g) and (A), (S), (O) hold.
  - The design states the derived operations and those clauses for every pair-law cone, as final
    targets beside the filed forms. Each object of an arena at g is a pair-law cone over R_g, and
    the filed forms follow by instantiation. The legality clauses stay with the arena.
  - Not in the general form, because they need (B) on probes or legal maxima on R_g (Part II
    §9(c)): §2(a) and §7(d), (f). §7(d) fails for arbitrary functions on a non-archimedean K.
  - This is also what makes the acceptance test statable at the pins (Risks, R3).
- **G3. The addition to CATZeroSpaces §1.3 is imported, not proved twice.** The filing asks for
  an addition "Metrics with values in an ordered field", with clauses (i)–(iii) (Suppliers). Once
  it is in CATZeroSpaces:
  - §13(c) (the bound on d(mid(X, Z), mid(Y, W))² by quadGap/4) is (i) applied to the flag
    pseudometric, with the CN inequalities of §13(b). Its filed route is the route of (i).
  - §6(b) is (ii) applied to Pt(V). The hypothesis of (ii) is the CAT(0) inequality of §6(d), at
    p = seg(X, Y, t). (ii) needs a pseudometric, and the filed route takes the triangle inequality
    from (b) itself, so the order changes. First the first three clauses of §6(d), which use only
    (S), the joint law and §5(a). Then the triangle inequality: by that inequality,
    d(X, Y)² ≤ d(Z, X)²/t + d(Z, Y)²/(1 − t) for 0 < t < 1, and at
    t = d(Z, X)/(d(Z, X) + d(Z, Y)) this is (d(Z, X) + d(Z, Y))²; if either distance is 0 the
    points agree (§5(a)). This is field arithmetic, the argument of M2 §7.3.6, p. 140. Next the second form of (b), from (ii); the first form of (b)
    by polarization (§5(a)); then the rest of (c).
  - The gap form of §6(d) is (iii).
  - The filed cone-algebra route of (b) (the Lean's) is named in the Source line as the
    collection's route. It is not a second plan.
  - If the addition is not accepted into CATZeroSpaces, the filed routes stand, with the addition
    named in a Classification line only.
- **G4. §7(b)–(c) at a = 0 are rank-lattice instances.** By §5(c), (e), tr is modular and
  strictly increasing on the lattice Pt(V), with values in R_g. Moreover owe(X, Y, 0) is its
  relative rank and d₁ its rank distance.
  - So the triangle inequality, monotonicity and sorting of owe(·, ·, 0) and d₁, |tr X − tr Y| ≤
    d₁, owe(X, Y, 0) ≤ d₁ and d₁ = 0 ⇔ X = Y are ContinuousRankLatticesAndFiltrationsPartIII
    §§2.1(b), (d), (e), (h), 2.2(a), (b), (e), (f), 3.1 for val = tr. They hold with values in a
    linearly ordered abelian group once CRLF III carries the addition to its Conventions that
    Part III §8 asks for.
  - If that addition is accepted, the design cites these clauses there. Otherwise the filed
    routes stand.
  - The clauses at a ≠ 0, and those for +, seg and clip, are this part's own.
- **G5. One locator to correct.** §3(b) says that the Lean proves the tiny positive again "at
  F/MeanValue.lean:19–26". Those lines are `covered_Icc`, the interval clause of §3(a). The Lean's
  tiny positive is `exists_tiny_pos`, F/Covered.lean:79, with witness 1/v(G)^idx as filed. Every
  other Source range matches its declarations (report). F/Flat.lean (tooling) could not be read
  through the sources service. §2 describes flat in words and states no tactic, so nothing depends
  on it.
- **G6. Vocabulary sections.** §3 (covered families) and §13(e) (bits, packets, tapes, lanes,
  menus, sew, align, relay) are needed by no later section of this part. They stay because their
  citers take them from here: RestrictionToSynchronizedIntervals I takes §3, RTSI II and
  ExtractionOfGaussianFlags I take §13(e). The design states each in its own subsection, named by
  its mathematics. §3 needs only Parts I–II and §13(e) only Part I §§5–6 and Part II §14. Neither
  is presented as part of the arena axioms.
- **G7. Supplier ids.** The filing cites Parts I–V by their filed numbers. Their designs number
  sections `k.n` with a Conventions map (the Part I and Part II triages say so). This design cites
  those ids once the designs exist, and rechecks them if a design renumbers. This applies above all
  to the statuses §9 takes: Part IV §13 opening, (a), (b), (c), (d); Part V §17(a)–(b).
- **G8. Classification lines.** Beside the filed comparisons (M2, CATZeroSpaces §§1.1, 1.3, 2.1,
  CRLF III, StochasticOrders §4.1, RealFunctionsDerivativesAndVariation §2.2,
  ProbabilisticAndMetricNumberTheory §2.7, N §11(f)), name the real-valued home:
  - in §1, CRLF I §4.2 (the joint rank measure) and II §7.2 (the cone theorem);
  - in §6, CRLF II §1.1 (geodesic points);
  - in §6(e), CRLF IV §§2.1–2.3 (sorting of exponent 2 for 𝔉(L)).

  As an Example of G2, the design may give the L² filtrations of a continuous rank lattice with
  their joint rank measures as a pair-law cone over ℝ, but only if it checks that the
  sup-convolution and the dilations act pointwise in the pair law (M2 Lemma 3.9; CRLF I §7.1).
  Otherwise it omits the Example.
- **G9. NonstandardExtensionsAndTransfer stays a comparison** for §4, as in Part II's triage
  (G6 there). §4 is the collection's form at legal predicates and the residue integral, and the
  filed mapping of its clauses to N §11(f)(1)–(4) was checked.
- **G10. Direction of supply.** Parts I–V precede this part. None of their Needs lines cites
  Part VI (checked in all five issue texts). This part never puts a consumer on a Needs line. The
  StochasticOrders addition is written for the library, not used here: it goes on no Needs line.

## Final targets

Each filed section is a final target at the filed generality, with the changes of G2–G5. The
locator is the filed section with its Source line in the formal library (OAI26lib, commit 25d68c0,
paths under lean/OAI/NumberTheory; F = RankCircuits/Flags, X = EllipticRank/XTR, Gr = X/Grade;
the triage checked every range). Notation: V is an object (a chart, in Layer 3) of an arena at a
scale g; X, Y, Z, W are points of V or flags on V; m = m(V).

1. **Arenas** (filed §1, definition). Joint laws of (m, c, π, X, Y), with properties (i)–(iii).
   Arenas at g: objects and points with their laws, all legal, a lattice with addition and an
   R_g-action on each Pt(V), weight, constants and pairing, legal in all arguments, and the axioms
   (J), (A), (S), (O), (B), (R). Source: F/Arena.lean:16–96 (`Arena.Joint`, `Arena`).
2. **Derived operations and the joint calculus** (filed §2(a)–(c)). The definitions of 0, tr,
   box, shift, clip, seg, d, norm, owe, tail and d₁, all legal. (a) (B) on testable types, and a
   box for every point. (b) The representation and integral rules, including the integrals of
   tr, d², norm², owe, tail² and d₁. (c) Strictness. Source: F/Arena.lean:107–189;
   F/Joint.lean:13–111.
3. **Covered families** (filed §3(a), (c), (d); (b) cites Part II §8(a), G5). Covered and
   detectable families; legal sections; closure under pullback, images and products; testable
   index types; intervals; legal minima, maxima and zeros; legal preimages. Source:
   F/Covered.lean:17–156; F/MeanValue.lean:19–26.
4. **The a.e. filter of a residue integral** (filed §4(a)–(e)). For testable I and μ of G-moderate
   mass, the G-a.e. filter of μ:
   - (a) the bound by a value at a point where p holds;
   - (b) the three characterisations, and properness iff res(mass μ) > 0;
   - (c) Markov;
   - (d) ∫ᴿf = 0 iff f = 0 a.e., and equality from ≤ a.e. with reversed integrals;
   - (e) the change of scale g ≤ G.

   Source: F/AE.lean:14–139.
5. **Identities and order** (filed §5(a)–(f)). General form: every pair-law cone over K (G2). If
   m = 0 there is exactly one point. Source: F/Planes.lean:11–183.
6. **Metric, four-point estimate, CAT(0), sorting** (filed §6(a)–(e)). General form: every
   pair-law cone over K (G2).
   - (b): for all four points,
     |π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z)| ≤ d(X, Y)·d(Z, W).
   - (d), for 0 ≤ t ≤ 1:
     d(seg(X, Y, t), Z)² ≤ (1 − t)d(X, Z)² + t·d(Y, Z)² − t(1 − t)d(X, Y)².
   - (e): d(X ⊓ Y, Z ⊓ W)² + d(X ⊔ Y, Z ⊔ W)² ≤ d(X, Z)² + d(Y, W)².

   Routes under G3. Source: F/Curvature.lean:15–191.
7. **Hinge functionals; domination** (filed §7(a)–(f)). General form of (a)–(c), (e): every
   pair-law cone over K (G2). (d) is the mean value principle for legal f : R_g → R_g. (f) is
   domination across two arenas at g: owe(X, Y, t) ≤ owe(Z, W, t) and owe(Y, X, t) ≤ owe(W, Z, t)
   for all t ≤ 0 give d(X, Y) ≤ d(Z, W). The a = 0 clauses fall under G4. Source:
   F/Hinge.lean:14–261; F/MeanValue.lean:29–119.
8. **Receipts, displays, joint laws of chart points** (filed §8(a)–(d)). Every (V, F) has a
   receipt; displays respect the operations; pairing is the residue integral at g, and order is
   inequality g-a.e.; any two points of a chart have a joint law. Source: F/Receipt.lean:24–207.
9. **The arena of views** (filed §9, headline). For every length category C at G and every scale
   g, the charts of C at g with their points form an arena at g. Weight read(dim carrier), with
   the constants and pairing of Part IV §13. Projection X ↦ ⟨X⟩ with (a)–(d), and the fine and
   probability views. Status: T1 for (J) (§8) and for (a)–(d) from the cited sections, at their
   statuses. Part IV §13(c) (the bound (B)) and Part V §17(a)–(b) (the axiom (R)) are T2 there.
   Source: F/View.lean:17–208 (`views` :17).
10. **Volume views; fine and unit points** (filed §10(a)–(c)). The volume unit and the volume and
    unit views. The fine and unit points, with d, owe, tail and norm of flags and their
    normalised forms. Source: F/VolView.lean:19–42; RankCircuits/SQ/RawPts.lean:19–211.
11. **Hyperproducts of flags** (filed §11(a)–(b)). The gathered grain; pi(x); additivity of over,
    lift, tr, moment, pair, d² and tail² over a G-small product. Source: F/Pi.lean:24–137;
    Gr/Pack.lean:17–50.
12. **Integral flags** (filed §12(a)–(d)). ZSeg, step families, sums of integral flags with the
    join formula, floors, and the coded distance with its bounds. Source: X/Whole.lean:18–220;
    X/Metric.lean:15–19, 101–126.
13. **Midpoints, quadrilateral gaps, rectangles, tapes** (filed §13(a)–(e)). d on flags is a
    pseudometric and not a metric; mid; quadGap ≥ 0 (G3); excess; additivity over products;
    Rect; flatness at T against m; the packet and tape vocabulary (G6). Source:
    X/Metric.lean:25–95; X/Cube.lean:14–47; X/Tape.lean:11–51; Gr/Pack.lean:17–50.
14. **Sectors and induced flags** (filed §14(a)–(d)). up, down, through, see_s, fat, gain and
    charge, with the gain bound for r ≥ 0. Source: X/Sector.lean:14–190; Gr/See.lean:20–136;
    Gr/Square.lean:18–76.
15. **Gradings along a chain and their loss** (filed §15(a)–(d)). Slicings, the page, print and
    issue. Contraction of over, owe, excess and d². The loss identities. The bound on loss by
    16r·Σ fat plus charges. Source: Gr/Slices.lean:19–140; Gr/Loss.lean:20–79.
16. **Shifted meshes** (filed §16(a)–(d)). Bins, rows and shifts; trim; the quadrature; wiggle and
    the moment estimate; indicators and the incidence estimates. Source: Gr/Bins.lean:16–173;
    Gr/Tick.lean:23–105; Gr/Moment.lean:19–101; Gr/Incidence.lean:19–94.

Every route is filed. Every section is T1 or a definition, and §9 has the status in target 9. The
27 restated files that could be read contain no `sorry`, `axiom` or `native_decide` (triage grepped
them). The manuscript comparisons (M2 Proposition 3.7, Lemmas 3.9, 3.12, 3.13, Definitions 3.11
and 7.22, §7.3.6) are Classification lines, not targets.

## Suppliers

On main:
- **CATZeroSpaces** §1.3, with the addition below: targets 6 and 13 (G3). §§1.1 and 2.1 are
  comparisons.
- Mathlib, as under Scope.

On the board or in open pull requests. All must precede this roadmap; the HLC family is not yet in
`merge-order/ORDER.txt`.
- **HyperfiniteLengthCategories** Parts I–V (designs #42849 and #42868; targets #41554, #41555,
  #41556), as
  under Scope. Part I is the Base.
- **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, ORDER.txt line 7) §§2.1–2.2, 3.1, under
  G4. Part III already depends on it.
- Through Parts I–II: ValuationsOfOrderedFields (design #42657) and NonstandardExtensionsAndTransfer
  (design #42755). Neither is cited directly; N §11(f) is a comparison (G9).

**Additions to suppliers.** Each was searched for by mathematical object (report, "Searches").
Neither is stated anywhere, in any generality that applies.
1. *To CATZeroSpaces §1.3, "Metrics with values in an ordered field"* (the whole statement is the
   addition). Let K be an ordered field and d a pseudometric on a set with values in K.
   - (i) If m is a CN point of (w, y) and m′ a CN point of (x, z), then d(m, m′)² ≤ (d(w, x)² +
     d(x, y)² + d(y, z)² + d(z, w)² − d(w, y)² − d(x, z)²)/4. So the quadrilateral inequality holds
     wherever CN points exist.
   - (ii) Suppose that for all x, y and t ∈ [0, 1] some p has d(z, p)² ≤ (1 − t)d(z, x)² +
     t·d(z, y)² − t(1 − t)d(x, y)² for every z. Then Reshetnyak's inequality holds.
   - (iii) Such points p for (x, y) and q for (x′, y′) at one t satisfy d(p, q)² ≤
     (1 − t)d(x, x′)² + t·d(y, y′)² − t(1 − t)(d(x, y) − d(x′, y′))².

   The filed routes are checked: (i) adds three CN inequalities; (ii) is the route of §1.3 with
   η = d₁₂/(d₁₂ + d₃₄) and only the triangle inequality and field arithmetic; (iii) uses (ii)
   weighted by t(1 − t). Stated elsewhere are only real-valued special cases:
   `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (CATZeroSpaces §1.3, real CAT(0) spaces),
   Busemann convexity (§2.1, the unsquared form of (iii)), and geodesic points
   (ContinuousRankLatticesAndFiltrationsPartII §1.1).
2. *To StochasticOrders §4.1, "Stop-loss comparison on a half-line or a window"* (the whole
   statement is the addition). Let μ, ν be finite measures on ℝ of any masses with finite first
   moments, S_μ(t) = ∫max(x − t, 0)dμ, and t₀ ≤ t₁.
   - (i) If S_μ ≤ S_ν on [t₀, ∞), then ∫φ dμ ≤ ∫φ dν in [0, ∞] for every convex φ ≥ 0 vanishing on
     (−∞, t₀].
   - (ii) If S_μ ≤ S_ν on [t₀, t₁], the same holds for max(x − t₀, 0)² − max(x − t₁, 0)².

   The filed routes are checked: the Stieltjes measure of the right derivative and Tonelli; and
   2∫_(t₀)^(t₁) max(x − t, 0)dt. StochasticOrders §4.1 states only the all-thresholds form for
   probability laws (`increasingConvexOrderLE_iff_stopLoss`). Tau Ceti has the layer-cake formula
   for S_μ. No route of this part uses this addition: §7(f) is its R_g analogue, proved through
   §7(d) (G10).

## Consumers

Filed targets that cite this part by section (G1), with the ids each cites:
- **SamplingFromExpandingNets** I (#41558): §§10, 10(b), 12–13.
- **ExtractionOfGaussianFlags** I (#42163): §§1–2, 2(b), 5, 5(d), 7(a), 9, 9(d), 10, 10(a), 10(b),
  11, 11(b), 12, 12(d), 13, 13(d), 14.
- **ExtractionOfGaussianFlags** II (#42164): §§6(d), 12, 12(a)–(d), 13(a)–(c), 14, 14(a).
- **ExtractionOfGaussianFlags** III (#42165): §§11, 13, 13(a)–(e).
- **ExtractionOfGaussianFlags** IV (#42166): §§5(d), 7(a), 10, 10(a), 10(b), 11, 13(b)–(d), 14(a),
  14(c), 14(d), 15(a)–(d), 16, 16(a), 16(c).
- **VerticalFluxReduction** I–III (#42191–#42193): §§14, 14(a).
- **RestrictionToSynchronizedIntervals** I (#42327): §§1–3, 2(a), 2(b), 3(a), 3(c), 3(d), 5–7, 5(a),
  5(c)–(e), 6(a), 6(b), 6(d), 6(e), 7(a), 9, 9(a)–(c).
- **RestrictionToSynchronizedIntervals** II (#42328): §13(e).
- **RestrictionToSynchronizedIntervals** V, VII, VIII (#42331, #42333, #42334): §§14, 14(a).
- In prose only: Parts I–V of this family and NonstandardExtensionsAndTransfer's triage.

None of them asks this part for an addition. Through them, the family's end goals are the
collection's statements on zeros, ranks and Ш (filed "Why it matters").

## Sources

- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, paper.pdf in the preprint's folder.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`, under the same key
    as the sibling manifests. Machine-written, not refereed.
  - Locators checked in the PDF text (printed pages equal page positions):
    - Proposition 3.7 "Flag geometry", p. 44;
    - Lemma 3.9 "Joint calculations", p. 45;
    - Definition 3.11 and Lemmas 3.12 "Four-point estimate" (proved by the quadrilateral
      inequality and subdivision) and 3.13 "Interleaving" (sorting contracts d₁), p. 46;
    - §7.3.6, from p. 138, with "The triangle and four-point inequalities", p. 140;
    - the passage on rescaling, standard parts and completion, and Definition 7.22 with the
      commutation bound the filing says is not restated, p. 141.

    Every M2 claim in the filed Classification lines agrees.
- **OAI26lib.** The formal library in the same repository at 25d68c0. Apache-2.0; author-page;
  certified; keyed by RankCircuits/Flags/View.lean. The other 26 restated files were read through
  the sources service at the same commit. F/Flat.lean was refused as "not a document"; it is
  tooling only (G5).
- **The tree.** The roadmaps under Suppliers and the comparisons under G8, read at main or at
  their open heads, and the filed texts of Parts I–V (board issues #41552–#41556).
- No book or paper is needed. No references request was filed, since every text could be read.

## Risks

- **R1. Sequencing.** Parts III, IV and V have no triage file yet, and the family is not in the
  merge order. The design waits until Parts I–V are accepted and ordered, then maps G7's ids.
  Restating charts, points or rich families here is not an option.
- **R2. The headline's status.** §9 is T1 only relative to Part IV §13(c) and Part V §17(a)–(b),
  which are T2 outlines. The README states the headline with these statuses and does not call it
  T1 outright.
- **R3. The acceptance test.** R_g, legality, charts, flags and views are Parts I–V definitions
  and are in neither library. At the pins, Suggested.lean can state the general form of G2: a
  structure for pair-law cones over a linearly ordered field with a hypothesised √ (no choice, no
  sorry'd data), and targets 5, 6 and 7(a)–(c), (e) for it, in particular the four-point
  estimate, the CAT(0) inequality and sorting. The arena of views and Layers 3–4 are recorded as
  not statable until Parts I–V exist, as the sibling parts record theirs. No `set_option`.
- **R4. Additions.** Both additions go to roadmaps on main, through the board's additions
  mechanism. If CATZeroSpaces does not take its addition, the fallback of G3 applies and
  nothing is stated twice. The StochasticOrders addition blocks nothing here.
- **R5. Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and
  library, consulted as text; nothing was built. Triage checked by hand the mathematics of the
  statements and routes of §§1–7, the additions, §§9(d), 10, 13(a)–(c) and the key steps of
  §§14–15 (report, "Checks of the filed mathematics"). It found one locator error (G5) and no
  mathematical error. The design rechecks what it rewrites.
- **R6. Citers already use filed numbers** (G1). Renumbering without the Conventions table would
  leave thirteen targets citing ids that do not exist.
- **R7. Size.** Sixteen sections, several with long clause lists (§§5–7, 13–16). The design may
  split them into several `k.n` in their layer, keeping k.
- **R8. Homonyms.** "Arena" (CharacterTheory uses the word informally); "flat" (the tactic of §2,
  flatness at T in §13(d), and flat sets in CRLF II §4.4); "mesh" (Part II's mesh, and
  ArithmeticTensorProductFormulaPartV's meshes); "page", "issue", "receipt", "view", "excess",
  "loss", "gain", "charge", "wiggle", "owe", "tail". These are the collection's words, each
  defined at first use. CRLF's "rel" and "rd" are not this part's rel (Part IV's chart ratio).
- No foundation far above the library is needed. Every route uses ordered-field arithmetic,
  Mathlib filters and finite sums, Parts I–V, and the named supplier sections.
