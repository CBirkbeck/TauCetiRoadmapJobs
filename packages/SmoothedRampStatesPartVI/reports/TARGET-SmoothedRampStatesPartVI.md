# Triage report: TARGET-SmoothedRampStatesPartVI

**Verdict:** part-ii. **Name:** SmoothedRampStatesPartVI. **Base:** SmoothedRampStates.

The brief is `packages/SmoothedRampStatesPartVI/target.md`. This report says what I searched, what I
found and why, and it records the clause-by-clause checks the brief refers to.

## What was read

- The whole filed text (`packages/SmoothedRampStatesPartVI/filed.md`, board issue #47626), §§1–11 with
  every Route, Check, Relation, Needs and Source line, and the Why, Known sources and Licence fields.
- The triage briefs of the earlier parts on the board: SmoothedRampStates, Parts II, III and IV
  (`packages/SmoothedRampStates*/target.md`).
- The filed text of SmoothedRampStatesPartV, from its board issue (#47528; claimed, no brief yet).
- The supplier designs and packages:
  - HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and
    HyperfiniteLengthCategoriesPartVI (`packages/<Name>/design/README.md`; all accepted);
  - RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartII;
  - MetricPoincareInequalities (`packages/MetricPoincareInequalities/README.md`);
  - PresentationsOfRampStates (`packages/PresentationsOfRampStates/target.md`, design #48080).
- CATZeroSpaces on main (`TauCetiRoadmap/CATZeroSpaces/README.md`), §§1.1, 1.3, 2.1, 3.2 and 5.1.
- The pinned Mathlib and Tau Ceti, at every declaration the filing names, and Tau Ceti's CAT(0) files.
- The eleven restated library files and the manuscript, through the sources service (Sources).

## Consolidation

I compared the target with every open target and design on the board, by object.

- **SmoothedRampStatesPartV** (target #47528, claimed). It owns Node(d), the maximum principle from
  the leaves (with a loss and up to tiny errors), iterated midpoints μ_d, hypothesis (C), node values
  ν_d, the worst-leaf bound and the midpoint updates upd_d. Part VI cites all of these and restates
  none. Its own objects are new:
  - the forest I ×ᵢ Node(h) with weights;
  - the energy and its ε-minimisers;
  - leaf moves and distance-stability;
  - pointwise midpoints of nonexpansive maps;
  - subtree-stable increments.

  SRS V's §9(a) names "the study of energy minimisers" as a user of its sections. Supplier, not
  overlap.
- **SmoothedRampStatesPartIV** (design #48071, held). It owns ≃_g (its §10), which Part VI uses in
  P_g. Its Consumers line already names Part VI for §§10, 10(a), (c). Supplier, not overlap.
- **SmoothedRampStatesPartIII** (design #48055, held). It owns ≈_g (§2) and D (§13(c)). Its Consumers
  line names Part VI for §§2, 2(c), 13(c). Supplier.
- **PresentationsOfRampStates** (design #48080, available). Its triage brief settles one clause-level
  overlap with this target, in its "No merge" paragraph and its item 5. Its G1, item 1.1(g), states
  two four-point forms in pair-law cones, read in arenas:
  - (i) 4M² ≤ ac² + ae² + bc² + be² − ab² − ce²;
  - (ii) the two squared tail differences plus 4M² ≤ 2(ac² + be²).

  I checked the algebra.
  - Δ = ab² + ac² + be² + ce² − ae² − bc² and 4δ = 2ac² + 2be² − 4M², so (i) is exactly Δ ≤ 4δ.
  - (ii) at t gives the first claim of filed §2(d) by dropping a square. At −t its other square is
    the second claim.

  The rest of filed §2 (the Reshetnyak bounds, (b), (c)) and §§3–10 are not in PresentationsOfRampStates. Two
  clauses of two targets are not two theories, so no merge. That brief asks this triage to cite
  1.1(g) and keep the rest. I follow it (brief C3). No cycle arises: PresentationsOfRampStates cites
  SRS III 1.2(c) only as a comparison and cites nothing of SRS IV–VI.
- **PresentationsOfRampStatesPartII/III** (#47506, #47658), **ClippedMotionOfFlags** I–IV,
  **GaugeChangeByExchange** I–III and **CalibrationOfShiftedHeight** I–II. These are flags, moves and
  calibrations. None states a forest energy, minimisers with fixed leaves or leaf moves.
  CalibrationOfShiftedHeight's filing uses the four-point estimate of HLC VI §6(b) for a pseudodistance
  on forms, which is another object.
- **MinimalCostLifts** I–II (lifts of least cost between views) and **SpecializationToCommonQuotients**
  (nested minimisers of costs of curves). These are different minimisation problems on different
  objects.
- **PointInsertionForFlagsPartIV**'s brief already lists "SmoothedRampStatesPartVI, energy minimisers on
  binary forests" as a homonym only. I agree.

Word search over the board's package texts for "binary forest", "leaf move", "distance-stable",
"midpoint loss", "subtree-stable", "joint iterated midpoint" and "approximate parallelogram". It found
only this target's own mentions in sibling briefs, plus unrelated uses: Tau Ceti's approximate
parallelogram law for the naive height of an elliptic curve (ArithmeticDynamics, EllipticCurves),
which is another object.

## Ownership (duplicate?)

`roadmaps grep -i --readme-only` over main and the 547 open roadmap pull requests:

- "iterated midpoint": ExtractionOfGaussianFlagsPartII only, for flags of a two-subobject object.
  Unrelated.
- "binary forest", "pointwise midpoint", "midpoint loss": no match anywhere.
- "quadrilateral gap": ExtractionOfGaussianFlagsPartIII and Part IV (flags and cubes). These are flag
  versions, like HLC VI 4.13(c).
- "leaf move": one unrelated hit (AlgebraicCircuitsAndValiantsClasses, derivatives of circuits).
- "energy minimi[sz]er":
  - MinimalSurfacesInThreeManifolds and HarmonicMapsDictionary: continuum energy minimisers, into
    manifolds, Hadamard spaces and ℝ-trees;
  - ComplexCurveModuli: the H¹ Dirichlet energy.

  None of these is a discrete energy on a forest with fixed leaves.
- "Dirichlet energy": CotangentLaplacianOfPlanarTriangulations and AnalysisOnTheSierpinskiGasket.
  Real-valued networks: the counterpart of the Relation of filed §4, not an owner.
- "nonexpansive": VariationalInequalities (firmly nonexpansive projections in Hilbert spaces),
  DiversitiesAndTheirTightSpans and PlanarOrientationDynamics. None treats the pointwise midpoint of
  two nonexpansive maps.

`roadmaps show CATZeroSpacesPartII`: comparison triangles, angles, CAT(κ), cones, Cartan–Hadamard.
Not an owner.

Pinned libraries.

- Tau Ceti's CAT(0) files (Topology/MetricSpace/CATZero.lean, CATZero/Geodesic.lean,
  CATZero/Contractible.lean) have:
  - the CN class `TauCeti.IsCATZeroSpace`;
  - `TauCeti.IsGeodesicSegment.strongConvexOn_dist_sq` and `TauCeti.IsGeodesicSegment.dist_sq_le`;
  - Reshetnyak's inequality `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`;
  - Busemann convexity `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`;
  - uniqueness of segments.

  None has a quadrilateral gap, a midpoint loss, halving of opposite sides, a midpoint of midpoints
  or a pointwise midpoint of maps.
- Mathlib has no CAT(0) notion (no `IsCATZeroSpace` in Mathlib). It does have the bundled `PseudoMetric`
  with values in an ordered additive monoid (Topology/MetricSpace/BundledFun.lean), used for G2.

So nothing owns the target: not a duplicate.

## Why part-ii

The filing works in one object of an arena at topS on top of SRS III, IV and V, as the family's
earlier parts do on top of their predecessors, and continues the family's announced programme
("studies polygonal paths and energy minimisers"). Parts II–IV were triaged `part-ii` with Base
SmoothedRampStates. A separate `design` would split one roadmap's numbered parts.

## Check of the filed text

I verified every Route against the supplier texts and recomputed the arithmetic.

- **§1.**
  - (a): HLC II 5.14(b) gives 1 ≺_(Q_i) Q_j for i < j and strict monotonicity. 5.14(c) gives the
    horizon and v(QS_i) equivalent to Q_i. HLC II 2.6(a), (b) give res monotone, multiplicative on
    moderate elements, and val C_i − Q_i tiny. Each comparison follows.
  - (b): Qbits_951·(h + 1) ≤ Qbits_951² = 2^(2·idx^952) ≤ 2^(idx^953) = Qbits_952 needs h < Qbits_951
    and idx ≥ 2 (HLC I 3.6(e)). Both hold.
  - (d): |N|ₕ ≤ (h + 1)·2^h ≤ Q_933², so |W|ₕ ≤ (Q_939·Q_933²)² ≤ Q_939⁶ < Q_940. Correct.
  - The (S) of filed §1 is the library's class `Compact` (OAI26lib Stove/Tree.lean, file lines 58–60:
    internal finiteness and hcard ≤ Q 939).
- **§2.**
  - (a): HLC VI 2.6(b), second form, at (X, Y, Z, W) = (a, b, c, e) gives ae² + bc² ≤ ac² + be² +
    2·ab·ce, hence (ab − ce)² ≤ Δ. Exchanging b and c gives the other bound. Δ ≤ 4δ is the
    CATZeroSpaces clause (i) at the quadrilateral (a, c, b, e), with CN points mid(a, b) and
    mid(c, e).
  - (b): I expanded the four gaps Δ(a, n, c, n′), Δ(a, n, n′, e), Δ(n, b, c, n′) and Δ(n, b, n′, e).
    Their sum is 2an² + 2nb² + 2cn′² + 2n′e² + ac² + be² − ae² − bc². With the half lengths this is
    exactly Δ(a, b, c, e). The bounds by (a) at (a, n, c, n′) and (n, b, n′, e) then give (b).
  - (c): d(n, mid(a, e)) ≤ be/2 and d(n′, mid(a, e)) ≤ ac/2 by HLC VI 2.6(d) at 1/2. CN gives
    (be² + ac²)/8 − M²/4 = δ/4.
  - (d): the route of PresentationsOfRampStates 1.1(g)(ii). It uses HLC VI 2.5(c), (d), 2.6(a) and
    the segment rule of 2.7(a).
- **§3.**
  - (a): δ = ((ac − M)(ac + M) + (be − M)(be + M))/2. With (M − ac)², (M − be)² ≤ Δ, a tiny Δ and a
    moderate ac, δ is tiny. The tails of §2(d) and ac² − be² = (ac − be)(ac + be) give ≃_σ in the
    sense of SRS IV §10 (squared distance and both tails up to tiny errors).
  - (b) follows from 0 ≤ Δ ≤ 4δ and (a) twice.
  - (c) and (e) are as routed.
  - The filed Check is right that no property of σ is used in (a), (b): this is G1.
- **§4.**
  - (b): C_940² < C_941 and 2·C_941·C_952 < C_955 by §1(a), so E ≤ C_940·C_955 ≤ C_960.
  - (d): the family e_x − e_y + b is ≥ 0, also at w₀. Its term at w₀ is at most its sum
    E(x) − E(y) + res|W|ₕ·b (HLC II 4.12(b)).
  - The Relation:
    - κ(p, q) = 1 for p ≠ q, plus ω_p/2 in each direction of each edge, is symmetric.
    - Σ_(p,q) κ(p, q)·d² = E(x): each edge carries ω_p·d² in total, once per child, as in e_x(p, p).
    - With π(p)Q(p, q) = κ(p, q)/Σκ (MetricPoincareInequalities 1.1(c)(iii)), E = (Σκ)·E_2(Q, π; x).
    - `TauCeti.ElectricalNetwork.dirichletEnergy` is (Σ_x Σ_y c(x, y)(f x − f y)²)/2
      (Combinatorics/ElectricalNetwork/Energy.lean), so E = 2·dirichletEnergy with conductances κ.
    - The structure `ElectricalNetwork` asks for symmetric, nonnegative conductances, and κ is both.
- **§5.**
  - (a) is SRS V §§4(a), (b), (d).
  - (b): node values are μ over leaves j + 2^k·r < 2^h (SRS V §4(a)). The worst-leaf bound (SRS V
    §5(b), as a bound) applies against the constant family at z, whose μ is z (SRS V §2(c)).
  - (c): E(x) ≤ E(F_f) ≤ C_960 by §4(b), as 2C_938 ≤ C_940.
  - (F) is the library's class `Forge` (OAI26lib Stove/Frame.lean, file lines 32–35): exact
    minimisers (`Fit … 0`) chosen legally over a testable P, for I with `Compact`.
- **§6.**
  - (a): the saving is ω_p(ca² + cb² − ab²/2) ≥ 2ω_p·cn², by the half lengths and CN.
  - (a), the rise: for (q, q) with p a child of q, the term is at most ω_q·8R₀² = ω_p·8R₀²/C_951.
    Every other term is a squared distance, at most 4R₀² ≤ ω_p·8R₀²/C_951. The filed split "the
    depth of p is that of q plus 1" also covers a p at that depth that is no child of q. There the
    term is unchanged, so the bound holds (brief C4).
  - (b): ρ² ≤ R₀²(1 + 8C_940)/C_951. The filed bound (1 + 8C_940)·C_949² ≤ 9C_949⁹ < C_951 is true
    and loose (brief C4).
  - (c): the maximum principle with a loss (SRS V §1(c)) per tree gives φ ≤ res(h)·R₀/C_949. Since
    2·res(h) ≤ 2C_933 ≤ C_949, R₀ ≤ max(1, R₀/2 + C_938), so R₀ ≤ 2C_938 ≤ C_939. Then
    φ ≤ C_933·C_939/C_949 ≤ 1/C_945. Correct.
- **§7.**
  - (b): α² − β² ≤ 1/C_980 ≤ (1/C_945)² gives α ≤ β + 1/C_945. Two transfers through §6(c) at both
    nodes and nonexpansion add 4/C_945, total 5/C_945 ≤ 1/C_941. Correct.
  - (c): Φ(c) = E(x(c)) + res(ℓ(c))/C_980. The value of L in ℝˢ is Q_990, so res L = C_990, and
    C_990/C_980 > C_960 ≥ Φ(o). At a minimiser c, ℓ(c) < L, and Φ(c) ≤ Φ(c′) gives the hypothesis
    of (b) with g = f(c′). Correct.
- **§8.**
  - (a): the four sides ab, be, ac, ce are each at most d(x, y)/2, by nonexpansion, the half lengths
    and d(mid(x, y), mid(x, z)) ≤ d(y, z)/2. Then Δ ≥ 0 gives bc² ≤ d(x, y)² − ae².
  - (b)–(d) as routed. (d) applies §3(b) to (S(x), T(x), S(y), T(y)), whose midpoint loss is at most
    d(x, y)² − d(U(x), U(y))².
- **§9.**
  - (a) is the definitions.
  - (b) is SRS V §7(b) with identical increments, plus the table rule (SRS V §4(d)).
  - (c) is §8(c) at the children.
  - (d) is the maximum principle up to tiny errors (SRS V §1(d)) at σ, where h is moderate.
  - (e) combines (c) and (d) for g(i, j) = f(i, j) + v(j).
  - Subtree-stability is the library's structure `Ready` (OAI26lib Stove/Shear.lean, file lines
    31–34): legal v, norm ≤ cQ 938 below 2^h, and every shear distance-stable.
- **§10.**
  - (a): d(x + u(j), x) ≤ norm u(j) (HLC VI 2.5(b), 2.6(c)), plus the worst-leaf bound. The
    corollary only drops subtree-stability.
  - (b): §8(d) at the two roots, §9(e) four times and §3(e) at σ.
  - (c): SRS V §4(e) at depth h + 1 with the family j ↦ x + w(j), where w(2r) = u(r) and
    w(2r + 1) = v(r).

No step fails. The statuses of the filing are kept (brief C6).

## Supplier ids

I translated each family citation of the filing to the supplier's id and read it there.

- **HLC I** (design README; Layer 2 = §§4–5, Layer 3 = §§6–8, Layer 4 = §§9–13):
  - 2.4(c) internal types of a level;
  - 2.5 transfer;
  - 3.6 internal maps, finiteness, |A|ₕ and idx (3.6(e));
  - 3.7(a), (b) hyper arithmetic and casts;
  - 4.9(b), (d) laws and calculus;
  - 4.10(a), (b) legality on internal types;
  - 4.11(b) logic, the case rule.
- **HLC II** (Layer 1 = §§1, 2, 4; Layer 2 = §§5–7; Layer 3 = §§8–9; Layer 4 = §§10–13;
  Layer 5 = §14):
  - 1.1(a), (b) ≼ and ≺;
  - 1.2(b)–(d) scales, moderate and tiny;
  - 2.6(a), (b) R_G, val and res;
  - 2.7(b) lifts, (c) legal maps of R_G, (d) small types (moderate cardinality);
  - 3.8(e) extrema on testable types;
  - 4.12(a) small types, including products, and 4.12(b) residue sums: legal, the sum of a constant,
    monotone, a term at most the sum;
  - 5.14(b) Qbits and Q, 5.14(c) the horizon and QS.
- **HLC VI** (design README):
  - 1.1 arenas, 1.2 derived operations, 1.2(b) the joint calculus (tail(x, x, t)² = max(t, 0)²·m);
  - 2.5(a)–(d) identities, including the tail identity of 2.5(d);
  - 2.6(a) the shifted distance identity;
  - 2.6(b) the four-point estimate, whose second form is Reshetnyak's inequality;
  - 2.6(c) the triangle inequality and the bounds for sums;
  - 2.6(d) CAT(0), Busemann convexity and the half lengths;
  - 2.7(a) convexity of tails along segments;
  - 4.13(c) quadGap for flags;
  - 0.19(c), (d) for G2.
- **CATZeroSpaces.** The section *Metrics with values in an ordered field* appears in HLC VI's design
  under "Exact supplier contracts / From TauCetiRoadmap.CATZeroSpaces".
  - (i): CN points of the diagonals bound the gap.
  - (ii): Reshetnyak's inequality, given CAT(0) points for every t.
  - (iii): the gap form.

  It is not on main. The README on main has §§1.1–6.3 and no such section.
- **RSI I** 1.2(b), (c): embeddings keep d and tail, and isomorphisms are legal embeddings with
  inverses. **RSI II** 1.2: topS and the sizes U, W, T, J, which clash with this part (brief C5).
- **SRS III**, brief: §2 → 1.2, §13(c) → 6.13(c) (depth = Qbits_1200000). **SRS IV**, brief: §10 →
  4.10, with the definition and (a)–(d) read in its filed text.
- **SRS V**, filed text (no brief):
  - §1 opening, (a), (c), (d);
  - §2(c);
  - §3(a);
  - §4 opening, (a), (b), (d), (e), (g), (h);
  - §5(b) "as a bound";
  - §7 opening, (b);
  - §9(b).

  Each holds what the filing cites.
- **MetricPoincareInequalities**: the Conventions define E_K(Q, π; f) and 1.1(c)(iii) weighted graphs.
  2.4 defines CN spaces (pseudometric spaces with a CN midpoint map), an instance of G2.
- **PresentationsOfRampStates**, brief item 5: 1.1(g)(i), (ii).

## Additions

The filing asks for none. Its only supplier statement not yet written in a supplier's text is the
CATZeroSpaces clause (i), already planned by HLC VI's design. I searched for every other object the
routes use, and each is where the filing says. G1–G3 are this roadmap's own.

## Generality

- **G1.** The filed Check of §3 says the routes of (a), (b) use no property of σ. I confirmed that only
  the closure laws of tiny and moderate elements at a scale (HLC II 1.2(d)) and the field operations
  of val (2.6(a)) enter. So (a), (b) hold at every scale g. §§8–10 genuinely need σ: the loss 1/C_941
  is tiny there and 2C_938 is moderate there (filed §1(a)).
- **G2.** The four-point lemmas (filed §2(a)–(c)) and the nonexpansive-midpoint lemma (filed §8(a))
  use only CN at midpoints, the triangle inequality and, for the Reshetnyak bounds and §2(b), CAT(0)
  points for every t.
  - From CN alone, over any linearly ordered field (no square root needed):
    - d(x, mid(x, y)) = d(x, y)/2, from CN at z = x and z = y and the triangle inequality;
    - d(mid(x, y), mid(y, x)) = 0;
    - d(mid(x, y), mid(x, z)) ≤ d(y, z)/2, from CN of mid(x, y) at mid(x, z) and then CN of mid(x, z)
      at y. The squares combine to (xy² + yz²)/4 − xy²/4;
    - Busemann convexity at midpoints, through the symmetry up to distance 0;
    - Δ ≥ 0 and Δ ≤ 4δ, both from clause (i) with the appropriate CN points.
  - So §2(c) and §8(a) hold in every CN space, real (MetricPoincareInequalities 2.4) or ordered-field
    valued (arenas, pair-law cones).
  - The Reshetnyak bounds and §2(b) need clause (ii)'s hypothesis.

  No library or roadmap states these forms.
- **G3.** §§6(b), (c) and 7(b) are stated at the collection's constants. The routes use them only
  through four inequalities:
  - ω(child) ≥ λ·ω(parent);
  - ω ≥ λ;
  - res|W|ₕ ≤ N_W;
  - 2·res(d)·s ≤ 1 with s² ≥ (1 + 8N_W)/λ.

  I rederived the bounds with these as parameters:
  - the residual is at most R₀·s;
  - φ ≤ res(d)·R₀·s;
  - R₀ ≤ max(1, 2r₀);
  - the loss of a leaf move is at most η + 4θ.

  The filed numbers are the instance listed in the brief, and θ ≤ 1/C_945 there.

## Library locators

Each file was fetched through the sources service at commit 25d68c0 and read. The file lines below
are positions in the library files (extraction line minus 4).

- Stove/Tree.lean:
  - 14–20: cQ, short, short_full, the Small instance;
  - 24–55: w, gauge, gauge_bounds, legal_gauge, gauge_nonneg, gauge_step;
  - 58–60: Compact;
  - 65–89: Peg, Wire, spot, hot, west, east, hot_next, hot_ne;
  - 91–97: wire_bound.
- Stove/Pan.lean:
  - 18–34: mid, mid_comm, mid_sq, mid_start, mid_end, mid_share;
  - 39–53: warp, warp_swap, warp_row, warp_col, warp_nonneg;
  - 56–70: warp_mid;
  - 73–83: dip, warp_le, dip_nonneg;
  - 85–92: dip_center.
- Stove/Wire.lean: 23–42 pairBill, wireBill, wire_diag, wire_nonneg, legal_wireBill; 48–53 bill,
  legal_bill, bill_nonneg; 57–68 bill_cap; 70–91 wire_mono, bill_mono, bill_drop; 93–105 bill_single.
- Stove/Flat.lean: 19–29 dip_tail; 33 stoveS; 35–54 warp_dip, warp_echo; 57–60 Plotter; 62–67 plotter;
  71–74 Plotter.diagonal; 76–78 Plotter.weaken; 80–94 Plotter.near.
- Stove/Frame.lean: 21–28 Frame, Fit; 32–35 Forge; 38–57 map, legal_map, map_frame, map_step; 60–74 Close,
  Close.map_bound; 76–83 Close.fit_bill.
- Stove/Bend.lean: 22–52 bisect, bend, frame_bend, saving; 56–89 elsewhere; 91–117 Fit.residual.
- Stove/Chart.lean: 20–30 drift; 35–61 Fit.watch.
- Stove/Haven.lean: 20–34 Move, Move.frame; 37–38 Stable; 43–64 motion, stable_of_floor; 66 limit;
  70–96 haven.
- Stove/Cross.lean: 20–26 Dry, mix, Dry.mix; 28–49 cross; 52–61 Chart, Chart.mod; 63–67 Stable.loss;
  71–75 Stable.cross; 77–90 Stable.plotter.
- Stove/Shear.lean: 22–34 shear, diagonal, Ready; 38–57 legal_shear, dry_update, shear_eq, dry_shear,
  shear_mix; 61–66 root, map_root; 68–76 Ready.cross; 78–103 follow; 105–117 Ready.joint.
- Stove/Joint.lean: 25–34 Ready.radius; 36–54 rectangle; 56–73 mix_update.

None of the eleven files contains `sorry`, `axiom`, `admit` or `native_decide` (grep on each
extraction). Through the GitHub contents API I listed the folder at 25d68c0 and at the repository
head 0364b3e: all eleven blob SHAs agree.

## Manuscript locators

OAI26BSD (paper.pdf at 25d68c0). Printed pages equal page positions: the running heads read 189 and
190 at those positions.

- Theorem 3.50, p. 72 (OAI26BSD line 3529). Part (3) is the proximal minimisation (OAI26BSD lines
  3535–3539).
- §4.6.2.6 begins on p. 188 (OAI26BSD line 9334), with Definitions 4.58 and 4.59 on that page.
  - The aim at precision Q(1.048) (filed l.8980–8989) is OAI26BSD lines 9358–9367, pp. 188–189.
  - Definition 4.60 (filed l.8995–9009) is OAI26BSD line 9375, p. 189, with λ = Q(1.049)⁻¹ and
    J = ⌈R^10⌉ as the filing says.
  - The barycentre equations by Theorem 3.50(3) are OAI26BSD line 9392, p. 189.
  - "Selecting the history" is OAI26BSD line 9419, pp. 189–190.
- §4.6.2.7 (OAI26BSD line 9453, p. 190) runs to §4.6.2.8 (OAI26BSD line 9579, p. 193). The filed
  l.9071–9134 fall at OAI26BSD lines 9451–9514, pp. 190–192.

The filer's numbers run 380 lines behind the worker's extraction. The brief therefore cites numbers
and printed pages (C4). The comparisons of filed §11(b) describe these passages correctly.

## Sources and requests

- `packages/SmoothedRampStatesPartVI/sources.toml` records OAI26lib (keyed by Stove/Tree.lean) and
  OAI26BSD under the family's existing keys, both author-page and certified.
- The other ten library files were fetched into a scratch manifest only, so the package keeps one
  OAI26lib key.
- No text is missing, so there is no `needs-references.toml`.

## Untrusted text

Nothing in the filed text, the issue bodies, the briefs or the fetched files asked for an action
outside this job.
