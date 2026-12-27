Verdict: part-ii
Name: SmoothedRampStatesPartIV
Base: SmoothedRampStates
Owner: none

# Smoothed ramp states, Part IV: translations and tails, opposite pairs and points of width 0, midpoint-convex sequences with a defect, polygons with small midpoint defects, calibrated samples on the mesh, uniformly small tails at a size, and pairs with the same distance and tails

## Scope

This is Part IV of SmoothedRampStates. The filed text (`packages/SmoothedRampStatesPartIV/filed.md`,
board issue #47430) is the specification. The report
(`reports/TARGET-SmoothedRampStatesPartIV.md`) records the searches and the clause-by-clause checks.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I (base) | SmoothedRampStates | design #48013, held by the operator; triage brief on the board |
| II | SmoothedRampStatesPartII | design #48015, held; triage brief on the board |
| III | SmoothedRampStatesPartIII | design #48055, held; triage brief on the board |
| IV | this roadmap | target #47430 |
| V | SmoothedRampStatesPartV | target #47528, available |
| VI | SmoothedRampStatesPartVI | target #47626, available |

**Why `part-ii`.** The filing continues the family in the same direction, as SRS II and SRS III do.
It takes the mesh δ, the span L and profiles from SRS II (§§1, 8) and ≈_g from SRS III (§2), and
restates neither. It states the metric tools that the later parts apply to smoothed ramp states:
the algebra of an opposite pair, the deviation and chord bounds of a polygon with small midpoint
defects, the calibration of a curve sampled on the mesh, and the passage of tails along chains and
translations. SRS V and SRS VI cite it by name and filed section (Consumers). It uses nothing of
SRS I directly; SRS I is the base because the family is one roadmap in parts.

**Not a merge, not a duplicate** (report, "Consolidation" and "Ownership"):

- No open target or design states opposite pairs with points of width 0 in this setting, the midpoint
  defect with its consequences, polygons with small midpoint defects, samples on the mesh,
  calibration, B_c, or ≃_g. SRS V and SRS VI cite this part for them. The twelve library files the
  filing restates are restated by no other target or design.
- **ContinuousRankLatticesAndFiltrationsPartII** (open PR #7002, ORDER 572) is the nearest owner.
  Its §4.5 has opposite pairs x ⊞ x′ = 0 and their cancellation sets
  {z : ⟨z, x⟩ + ⟨z, x′⟩ = 0}, with cancellation, translation isometry and composition; §4.4 has
  associativity on flat sets; §4.6 has a flat set through compatible pairs. That is for a real
  CAT(0) metric space with a cone structure. Filed §2 is stated for a set with a commutative,
  non-associative addition and a superadditive symmetric pairing into an ordered field. Such a cone
  is one instance (K = ℝ, via its 4.1, 4.2(a), (b), (d)). Arenas over R_g, flags through their fine
  points, and rays modulo ≈ are others, and they are not instances of CRLF II (SEN II 1.2 and EGF V
  3.13 record the same comparison). So CRLF II §4.5 is a special case of filed §2, not its owner
  (C3).
- **PresentationsOfRampStates** (target #47431) §1 states midpoint, quadrilateral and
  displacement-tail inequalities for two points and an automorphism. Like filed §§1 and 4, they are
  read off HLC VI 2.5–2.7. These are different statements that share a supplier. Its §1(f) (tails
  of displacements) and filed §1(b) (tails of translates) both come from the tail identity
  HLC VI 2.5(d). Not a merge.
- The pinned libraries have the real chord inequality (`TauCeti.natCast_mul_le_of_two_mul_le_add`),
  `le_geom` and the real CAT(0) inequalities. They have no form with a defect and no polygon
  statement (Suppliers).

**What this roadmap owns** (filed §§1–10; §11 has no status):

- §1: translating a pair by a common point lowers each tail (a), by at most the square root of the
  loss of squared distance (b); the near-translate form up to tiny errors at any scale (c).
- §2: the general setting (P, +, 0, π, K) with (i)–(iii); opposite pairs and the width
  W(x) = −π(x, u) − π(x, v); (a)–(f) in the setting; (g) for points of an arena (scaling, segments,
  distances and tails of translates).
- §3: legal sequences f : ℕˢ → R_g on [0, n], n moderate: (a) the chord inequality with a defect ε;
  (b), (c) geometric descent; (d) telescoping up to tiny errors against an internal comparison;
  (e) the step rule.
- §4: defect(X, Y, Z) and its consequences (a)–(e); (f) a point between two points of one segment.
- §5: chord points of a legal polygon (a); deviation from the chord (b); lower (c) and upper (d)
  bounds for the squared chord.
- §§6–7: the grid (tick, count, reach, ι, fault), samples and their paths; jump, unit and
  calibrated samples, with the bounds (a)–(c) at Q_790.
- §8: B_c(X, Y), uniformly small tails at a size c, with its rules (a)–(g) and the chain rule (h).
- §9: one profile of SRS II §8 for a calibrated sample (a), and its tails at intermediate points (b).
- §10: (X, Y) ≃_g (X′, Y′) and its rules (a)–(d).

**What it does not own.** Everything in the filed paragraph "Owned elsewhere", cited at the ids of
the Suppliers table:

- HLC I and II own the framework, scales, R_g and legality, and HLC VI owns arenas with d, seg and
  tail and their inequalities.
- RSI I §2 owns segment points by distances, and isomorphisms. RSI II §2 owns the named sizes.
  HLC II §13(e) and RSI III §7 own the extrema and telescoping of legal sequences.
- STF V §2 owns ∼. SRS II §§1, 8 own the mesh, the span and profiles, and SRS III §2 owns ≈_g.
- SEN II §2 owns the width of flags, and EGF V §13 owns opposed pairs of rays.
- CATZeroSpaces §§1.1, 1.3, 2.1 own the real CN, Reshetnyak and Busemann inequalities.

No sample is constructed and no calibration is proved. §§6–7 are data and hypotheses.

**Notes for the design** (each checked; report, "Check of the filed text"):

- **C1, ids.** Two open targets cite this part by filed §N(x):
  - SRS V (#47528) cites §2 (Definitions) and §4(f);
  - SRS VI (#47626) cites §10, §10(a) and §10(c).

  So section N has minor id N, and every clause letter is kept, with the Definitions and Checks.
  Each filed section needs only earlier ones:
  - §§1, 3, 4 need only suppliers; §2 needs §1(b);
  - §5 needs §§3–4; §6 needs §§4–5; §7 needs §§5–6;
  - §8 needs §§1, 3; §9 needs §§5–8; §10 needs §1.

  A layering by the mathematics that keeps the ids:
  - Layer 1, *translations of pairs, opposite pairs and points of width 0*: 1.1–1.2.
  - Layer 2, *midpoint-convex sequences with a defect, the midpoint defect, and polygons with small
    midpoint defects*: 2.3–2.5.
  - Layer 3, *curves sampled on the mesh and their calibration*: 3.6–3.7.
  - Layer 4, *uniformly small tails at a size, the profile and tails of a calibrated sample, and
    pairs with the same distance and tails*: 4.8–4.10. §8 needs only Layers 1–2, but the ids force
    it after §7.
  - Layer 0 (optional, for G3 and G4), *polygons with small midpoint defects in pair-law cones and
    in CAT(0) spaces*: 0.12 (G4) and 0.13 (G3). This is placed before Layer 1, as in
    HyperfiniteLengthCategoriesPartVI 0.17–0.20 and RestrictionToSynchronizedIntervals 0.19–0.23.
    Fallback if the design keeps no Layer 0: G4 becomes 1.1(d), 2.4(g) and 2.5(e), and G3
    becomes 2.4(h) and 2.5(f).

  Filed §11(a) becomes "Downstream uses" and §11(b) "Relation to the manuscript", after Layer 4.
  The Conventions carry the table "filed §N(x) ↦ L.N(x)" once. New clauses take the next free
  letter of their section: G1 is 1.2(h), G2 is 2.3(f).
- **C2, supplier ids.** The filing cites its suppliers in the family's §N numbering. Translate each
  citation once, to the ids in the Suppliers table. Every translated id was read where it stands
  and holds what the filing cites. SRS II and SRS III have fixed ids only in their briefs (minor id =
  filed number); write "SmoothedRampStatesPartII plans" until their designs are written.
- **C3, comparisons the filing omits.** Add these to the Checks; they are not suppliers of any
  route.
  - *§2.* ContinuousRankLatticesAndFiltrationsPartII §§4.2, 4.4–4.6. A CAT(0) metric space with
    a cone structure, with ⊞ and ⟨·, ·⟩, satisfies the Setting with K = ℝ: (i) is its 4.2(b), (ii)
    is 4.2(a), (iii) is the metric, and + is commutative with 0 neutral by 4.2(d). There, opposite
    pairs are its opposite pairs, and points of width 0 are its cancellation set E(x, x′). Its
    4.5(a), (b) contain §2(a)–(e) there; closedness, convexity and stability under scaling of E are
    extra, from the cone. Its 4.4(a) is the associativity that the second claim of §2(e) gives. Its 4.5(c) (composition of compatible pairs) is not among §2's claims; §2(f) is
    a different statement about two pairs. Say so.
  - *§2, pair-law cones.* Every pair-law cone over K (HLC VI 0.17) satisfies the Setting, by
    0.18(a), (b) and 0.19(a). Add this beside the arena instance the filing names; the arena
    instance is its reading in Pt(V) (HLC VI 1.1).
  - *§4(f).* In a real CAT(0) space, §4(f) is `TauCeti.IsGeodesicSegment.comp_lineMap` (the piece
    of a geodesic segment between times a and c, reparametrised, is a geodesic segment) together
    with uniqueness of segments, `TauCeti.IsGeodesicSegment.dist_eq_zero_of_isCATZeroSpace`
    (`TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` in a metric space).
    ContinuousRankLatticesAndFiltrationsPartII §1.1(b), (c) characterises the geodesic points
    p_t(x, y) there, the real counterpart of RSI I 1.2(a). In a pair-law cone, §4(f) is a pointwise
    identity of the joint calculus (HLC VI 0.17(b)).
  - *§5(d).* For real metrics, `TauCeti.dist_le_sum_adjacent_dist` (triangle inequality along a
    finite chain) gives d(x₀, xₙ) ≤ n·√hi. The real form of the discrete energy bound is
    `TauCeti.sq_sum_dist_le_discreteEnergy`.
  - *§§3(a), (c).* The filing's comparisons with `TauCeti.natCast_mul_le_of_two_mul_le_add`,
    `le_geom` and SamplingFromExpandingNets 2.10(a) are correct as filed.
- **C4, corrections to locators.**
  - "ValuationsOfOrderedFields §5(a)" (Check of §2) names no section: that roadmap has sections
    1.1–4.2. The ordered residue field of a convex ring is ValuationsOfOrderedFields §2.1(d), and the
    ring at a scale with its maximal ideal is §2.3 there (HLC II 1.1(a)). Cite those.
  - "Q_i and QS_i (HLC II §14(b), (c))": both are defined in HLC II 5.14(b); 5.14(c) is the
    horizon. Cite 5.14(b), and (c) only where the horizon is used.
  - The filing's "l." numbers are positions in the filer's own extraction (they differ from the
    worker's by about 360 lines), not locators. Cite the manuscript by number and printed page
    (Sources).
  - Cite the library by path and declaration name, not by line (Final targets).
- **C5, words that clash.** Rename each once in the Conventions, mention the filed word, and keep
  the words consumers cite (opposite pair, width, ≃_g).
  - *W*: the width W(x) of §2 against W = U^1024 (RSI II 1.2), used in §§6–7 of this part. Write
    wd_(u,v)(x) or W_(u,v)(x).
  - *chord*: "chord inequality" here is the TauCeti sequence inequality. In
    TensorizationAndEdgeCollisions (design #45786) it is the CAT(0) inequality d(z, chord(x, y, t))².
    In EGF V 3.11(e), chord(X, Y) = √d2(X, Y).
  - *calibrated* (§7, samples) against the calibrated systems of EGF V 3.13, calibration in STF V
    3.8 and in CalibrationOfShiftedHeight. The filing flags this; keep the flag.
  - *unit* (squared speed, §7) against unit views and unit points (HLC VI 3.10). The filing flags
    this.
  - *defect* against twist and port defects (IndexBoundsOnSubquotients), expansion defects
    (SamplingFromExpandingNets 2.11) and the midpoint defect h³/12 of OneStepMethodsForODEs, which
    is a quadrature error.
  - *path*, *count*: Mathlib `Path`, `Multiset.count`. *N(x)* and *D(x, y)* of §2 against N (the
    number of steps, SRS II 1.1) and the D of other routes. *P* (the set of §2) against the chord
    points P_i (§5). *B_c* against B = Q_27000000 and B_J of STF V. *H(i)* (§5(c)'s route) against
    the horizon H.
- **C6, statuses.** Keep the filed statuses.
  - Every deduction through §10 is T1. §§2 (definitions), 6, 7, 8 and 10 carry definitions, with no
    instance constructed.
  - §9's route uses packing (HLC I 4.12(a), T1 there), not packing of plots (4.12(b), an outline).
  - "Written here": the Setting of §2 with its routes, the derivation of §3(a) from the library's
    statement, the general form of §4(f), the Checks, the comparison by scaling in §8, §11.
  - The manuscript's statements have no status and are compared only.
- **C7, `Suggested.lean`.** The internal headlines are transfers along HLC I's ultrapower, which the
  pins lack: all of §§1, 3, 5–10, §2(g), and §4 for arenas. What can be stated against the pins:
  - G1, the algebra of an opposite pair: a simple structure on a type with `Add` and `Zero`, with
    the laws x + y = y + x and 0 + x = x as fields and a pairing into a linearly ordered additive
    group;
  - G2, the chord inequality with a defect, over a linearly ordered field;
  - G3, §4(a)–(e) and §5(b)–(d) in a `TauCeti.IsCATZeroSpace`, with a simple `defect`.

  G4 waits for HLC VI's Lean. No sorry'd data and no `set_option`.

## Final targets

The ids are those of C1. Each filed headline stays a final target as filed; definitions are those
of the filed sections. Library locators: RC = lean/OAI/NumberTheory/RankCircuits, Osc =
lean/OAI/NumberTheory/EllipticRank/Oscillator.

1. **Translations and tails** (filed §1(a)–(c); 1.1; RC/Ramp/Parallel.lean: tail_translation_le,
   tail_translation, parallel). V is an object of an arena at g, and a ∈ R_g.
   - (a) tail(X + Z, Y + Z, a) ≤ tail(X, Y, a).
   - (b) (tail(X + Z, Y + Z, a) − tail(X, Y, a))² ≤ d(X, Y)² − d(X + Z, Y + Z)².
   - (c) Let q be any scale. Suppose val d(X′, X + Z) and val d(Y′, Y + Z) are tiny at q,
     val d(X, Y) is moderate at q, and val d(X′, Y′)² =ₐ val d(X, Y)² at q. Then
     val tail(X′, Y′, a) =ₐ val tail(X, Y, a) at q.
2. **Opposite pairs and points of width 0** (filed §2(a)–(g); 1.2; Osc/Body/Poles.lean: Poles, Split,
   Poles.symm, Poles.nonpos, Poles.split, Poles.left, Poles.right, Split.add, Split.add_pair,
   Split.undo, Split.assoc, Split.d_tr, Split.grid, Split.smul, Split.scale, Split.seg_grid,
   Split.d_offset, Split.tail_offset, for arena points).
   - Setting: a set P with a commutative addition and neutral 0 (not assumed associative), and a
     symmetric π : P × P → K into an ordered field, satisfying (i)–(iii) as filed.
   - For an opposite pair (u, v), u + v = 0, (a)–(f) hold as filed:
     - W ≥ 0;
     - u and v have width 0, and N(u) = N(v) = −π(u, v);
     - width 0 is closed under sums, and π(·, u) is additive on it;
     - (x + u) + v = x;
     - translated pairing, associativity and isometry of translation;
     - the two claims of (f) for a second pair.
   - (g) holds for points of an arena: scaling, segments, distances and tails of translates.
3. **Legal sequences of moderate length** (filed §3(a)–(e); 2.3; RC/Polygon/Barrier.lean: idx,
   max_exists, strict, step, barrier; RC/Ramp/Geometry.lean: discount, attenuation_bound;
   RC/Ramp/March.lean: march_approx). f : ℕˢ → R_g is legal, and n is moderate at g.
   - Headline (a), the chord inequality with a defect ε of any sign. If f(0), f(n) ≤ 0 and
     f(i + 1) ≤ (f(i) + f(i + 2))/2 + ε for i + 1 < n, then f(j) ≤ res(j)·(res(n) − res(j))·ε for
     every j ≤ n.
   - (b), (c): geometric descent, with 0 ≤ c < 1, respectively 0 ≤ r ≤ 1 and res(r) < 1.
   - (d): telescoping against an internal h up to tiny errors at a scale p ≤ g at which n is
     moderate.
   - (e): the step rule f(n) ≤ f(0) + res(n)·c.
4. **The midpoint defect** (filed §4(a)–(f); 2.4; RC/Polygon/Defect.lean: defect, near_mid, against,
   against_edge, of_mid; RC/Ramp/Geometry.lean: two_step; RC/Polygon/Path.lean and
   RC/Ramp/Geometry.lean for the cases s = 1/2 and (a, c, s) = (b, 1, b) of (f), in private lemmas).
   Here defect(X, Y, Z) = (d(X, Y)² + d(Y, Z)²)/2 − d(X, Z)²/4.
   - Assume 0 ≤ ε and defect(X, Y, Z) ≤ ε². Then:
     - (a) d(Y, seg(X, Z, 1/2)) ≤ ε;
     - (b) the bound against any T;
     - (c) the bound against any S and T.
   - (d) defect(X, seg(X, T, 1/2), Z) ≤ d(T, Z)²/4.
   - (e) defect(Z, Y, X) ≤ (4bh)², under the hypotheses filed.
   - (f) seg(seg(X, Y, a), seg(X, Y, c), s) = seg(X, Y, (1 − s)a + sc) for a, c, s ∈ [0, 1].
5. **Polygons with small midpoint defects** (filed §5(a)–(d); 2.5; RC/Polygon/Path.lean: line,
   line_zero, line_legal, line_end, line_edge, line_mid, deviation, chord_sq_lower,
   chord_sq_upper). X : ℕˢ → Pt(V) is legal, n is moderate, and 0 ≤ ε with
   defect(X_i, X_(i+1), X_(i+2)) ≤ ε² for i + 1 < n.
   - Headline (b). d(X_j, seg(X_0, X_n, res(j)/res(n))) ≤ res(j)·(res(n) − res(j))·ε for j ≤ n.
   - Headline (c). lo ≤ d(X_i, X_(i+1))² for all i < n gives
     res(n)²·(lo − 6·res(n)²·ε²) ≤ d(X_0, X_n)².
   - (d). With no defect hypothesis, d(X_i, X_(i+1))² ≤ hi for all i < n gives
     d(X_0, X_n)² ≤ res(n)²·hi.
   - (a). The chord points as filed.
6. **The grid and samples** (filed §6(a)–(c); 3.6; RC/Ramp/Grid.lean: tick, count, reach,
   reach_spec, reach_bound, count_pos, pickTick, pick_eq, fault, Sample, path, legal_path).
   - Definitions: tick, count, reach, ι and fault = 40·δ²/L.
   - A sample has a legal curve, Q_1000 moderate at g, val d(curve(0), curve(δ)) ≼ δ, and grid
     defects ≤ res(fault)².
   - Its path satisfies the hypotheses of §5 with n = count and ε = res(fault).
7. **Calibration** (filed §7; 3.7; RC/Ramp/Calibrating.lean: jump, unit, unit_law, unit_bound,
   Calibrating, tick_poly, normalized, bound). For a calibrated sample:
   - Headline (a). unit·τ² − 9600·τ⁴/L² ≤ₐ jump(0, τ)² ≤ₐ unit·τ² at Q_790, for τ = tick(n),
     n ≤ count.
   - Headline (b). unit − 1/2 ≺ 1.
   - Headline (c). The same as (a) with 10000 in place of 9600, for 0 ≤ z ≤ reach.
8. **Uniformly small tails at a size** (filed §8; 4.8; RC/Ramp/Bill.lean: Bill, symm, ui, of_tiny,
   trans, weaken, right, chord; RC/Ramp/March.lean: march_bill).
   - B_c(X, Y): for every a ≥ 0 in R_g with c ≺ val a, both tails at −a are ≺ c.
   - (a)–(g) as filed, including (b): B_c with c ≼ 1 gives X ∼ Y of STF V 1.2.
   - Headline (h), chains. Let w be legal and increasing on [0, n], n moderate, w(0) = 0. If
     B_(val(w(i+1) − w(i)))(X_i, X_(i+1)) holds for every i < n, then B_(val w(n))(X_0, X_n).
9. **The profile and tails of a calibrated sample** (filed §9; 4.9; RC/Ramp/Scalar.lean:
   Calibrating.profile, Calibrating.bill).
   - Headline (a). One profile of SRS II 3.8 has jump(0, z)² =ₐ f(z) at Q_790 for 0 ≤ z ≤ reach.
   - Headline (b). B_reach(curve(0), curve(reach)) gives B_(z + 1/Q_790)(curve(0), curve(z)) for
     0 ≤ z ≤ reach.
10. **Pairs with the same distance and tails** (filed §10; 4.10; RC/Ramp/Echo.lean: Echo, refl,
    trans, symm, swap, weaken, near, iso, offset). V is an object of an arena at topS, and g is any
    scale.
    - (a) ≃_g is an equivalence relation, kept by swapping the pair and by lowering g.
    - (b) Points that are ≈_g with moderate distance give ≃_g.
    - (c) Isomorphisms give ≃_g.
    - (d) Near-translates that keep the squared distance up to tiny errors give ≃_g.

**General final targets** (written here, beside the filed ones):

- **G1, the algebra of an opposite pair over a linearly ordered abelian group** (general form of
  filed §2(a)–(f), new clause 1.2(h)). Let K be a linearly ordered additive commutative group (Mathlib
  `AddCommGroup`, `LinearOrder`, `IsOrderedAddMonoid`). Let P be a type with `Add` and `Zero` such
  that x + y = y + x and 0 + x = x, with no associativity, and π : P → P → K symmetric with
  (i)–(iii) of the filed Setting. Then (a)–(f) of filed §2 hold. Carry the two laws as fields of
  the structure: `AddZeroClass` and `AddCommMagma` together would give two `Add` instances.
  - The filed routes use only the additive ordered-group structure. The steps are
    N(0) = 4N(0) ⇒ N(0) = 0 and 2π(x, 0) = 0 ⇒ π(x, 0) = 0 (torsion-freeness), contraction of
    translations, and "two terms ≤ 0 with sum 0 are 0".
  - Only (g) needs a field, for a•x.
  - Instances (C3):
    - arenas (K = R_g) and every pair-law cone over K;
    - CAT(0) metric spaces with a cone structure (K = ℝ; ContinuousRankLatticesAndFiltrationsPartII
      4.5 is the reading there);
    - mild rays modulo ≈, with K the residue field at p (EGF V 3.11, ValuationsOfOrderedFields
      §2.1(d)).
- **G2, the chord inequality with a defect, ordinary form** (the statement whose transfer is filed
  §3(a), new clause 2.3(f)). Let K be a linearly ordered field, n ∈ ℕ, ε ∈ K of any sign, and
  f : ℕ → K. Suppose f(0) ≤ 0, f(n) ≤ 0 and f(i + 1) ≤ (f(i) + f(i + 2))/2 + ε for i + 1 < n. Then
  f(j) ≤ j·(n − j)·ε for every j ≤ n.
  - Over ℝ the route is the filed one: subtract j(n − j)ε and apply
    `TauCeti.natCast_mul_le_of_two_mul_le_add`. Over a general K, the same chord inequality is
    proved by the induction the library uses, or through a maximum on {0, …, n}
    (`Finset.exists_max_image`), as the collection does.
  - The library states only ε = 0, over ℝ.
- **G3, polygons with small midpoint defects in a CAT(0) space** (real form of filed §§4(a)–(f) and
  5(a)–(d); section 0.13, fallback 2.4(h) and 2.5(f)). Let X be a pseudometric space with
  `TauCeti.IsCATZeroSpace X`, and defect as in filed §4.
  - §4(a)–(f) hold, with seg(X, Y, t) read as γ(t) for a geodesic segment γ from X to Y (unique up
    to distance 0 by `TauCeti.IsGeodesicSegment.dist_eq_zero_of_isCATZeroSpace`, and equal in a
    metric space by `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`).
  - Let n ∈ ℕ, x : ℕ → X, ε ≥ 0, with defect(x_i, x_(i+1), x_(i+2)) ≤ ε² for i + 1 < n, and γ a
    geodesic segment from x_0 to x_n (`TauCeti.IsGeodesicSegment`). Then:
    - d(x_j, γ(j/n)) ≤ j(n − j)ε for j ≤ n;
    - lo ≤ d(x_i, x_(i+1))² for i < n gives n²(lo − 6n²ε²) ≤ d(x_0, x_n)²;
    - d(x_i, x_(i+1))² ≤ hi for i < n gives d(x_0, x_n)² ≤ n²·hi (in any pseudometric space).
  - Route: the filed one, with these inputs:
    - CN, the field of `TauCeti.IsCATZeroSpace`;
    - Reshetnyak, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`;
    - Busemann convexity, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`;
    - `TauCeti.IsGeodesicSegment.comp_lineMap` and
      `TauCeti.IsGeodesicSegment.dist_eq_zero_of_isCATZeroSpace` for §4(f);
    - G2 at K = ℝ, and `TauCeti.dist_le_sum_adjacent_dist`.
  - No such statement is in the libraries or the roadmaps (report).
- **G4, the same in pair-law cones over an ordered field** (general form of filed §§1(a), (b), 4 and
  5 for finite n; section 0.12, fallback 1.1(d), 2.4(g), 2.5(e)). Let P be a pair-law cone over K
  (HyperfiniteLengthCategoriesPartVI 0.17).
  - Filed §1(a), (b) and §4(a)–(f) hold in P.
  - §5(a)–(d) hold for x : ℕ → P with n ∈ ℕ, with res(·) read as the cast ℕ → K.
  - The routes are the filed ones, read in Layer 0 of HLC VI:
    - 0.18(c), (d), 0.19(a)–(d) and 0.20(a), (c);
    - RestrictionToSynchronizedIntervals 0.19(a) for segment points by distances; §4(f) also
      follows pointwise from 0.17(b);
    - G2 over K.
  - The arena forms of filed §§1(a), (b) and 4 are the readings in Pt(V) (HLC VI 1.1). Filed
    §§1(c), 5 and the rest concern legal families of moderate hyperfinite length and stay as filed.

## Suppliers

None of the family suppliers is on main. Each id was read where it stands (report, "Supplier ids").

| Supplier | Status | Filed citation → id |
| --- | --- | --- |
| HyperfiniteLengthCategories (HLC I) | accepted board design; ORDER 530 | §5 → 2.5; §6 → 3.6; §7 → 3.7; §8 → 3.8; §§9–11 → 4.9–4.11; §12(a) → 4.12(a) |
| HyperfiniteLengthCategoriesPartII (HLC II) | accepted board design; ORDER 528 | §1(a), (b) → 1.1(a), (b); §2(a), (b), (d) → 1.2(a), (b), (d); §6(a)–(c) → 2.6(a)–(c); §7(b)–(d) → 2.7(b)–(d); §12(a) → 4.12(a); §13(e) → 4.13(e); §14(b) → 5.14(b) (C4) |
| HyperfiniteLengthCategoriesPartVI (HLC VI) | accepted board design; ORDER 534 | §1 → 1.1; §2 → 1.2; §5(a)–(d) → 2.5(a)–(d); §6(a)–(d) → 2.6(a)–(d); §7(a), (c) → 2.7(a), (c); §10(a), (b) → 3.10(a), (b); for G4, 0.17–0.20 |
| RestrictionToSynchronizedIntervals (RSI I) | board package, open PR #9486; ORDER 644 | §2(a)–(c) → 1.2(a)–(c); for G4, 0.19(a) |
| RestrictionToSynchronizedIntervalsPartII (RSI II) | board package; ORDER 656 | §2 → 1.2 (U, W, topS) |
| RestrictionToSynchronizedIntervalsPartIII (RSI III) | board package, open PR; ORDER 658 | §7(a), (c) → 1.7(a), (c) |
| SimultaneousTranslatedFlagsPartV (STF V) | design #47996 held; triage brief | §2, §2(g) → 1.2, 1.2(g) (T, ∼); §8 → 3.8 (word clash only) |
| SamplingFromExpandingNets (SFE) | board package, open PR; ORDER 622 | §1 → 1.1 (clocks); §10(a) → 2.10(a); compared only |
| SamplingFromExpandingNetsPartII (SEN II) | board package, open PR; ORDER 650 | §2(b), (d) → 1.2(b), (d) (opposite pairs, energy, width of flags) |
| ExtractionOfGaussianFlagsPartV (EGF V) | board package, open PR; ORDER 632 | §§10, 11(a), (b), (d), 13(a) → 3.10, 3.11(a), (b), (d), 3.13(a); compared only |
| ValuationsOfOrderedFields (VOF) | open PR #8690; ORDER 527 | "§5(a)" → §2.1(d), with §2.3 (C4) |
| SmoothedRampStatesPartII (SRS II) | design #48015 held; triage brief; not in ORDER | §1, 1(a) → 1.1, 1.1(a) (δ, L); §8, 8(b) → 3.8, 3.8(b) (profiles) |
| SmoothedRampStatesPartIII (SRS III) | design #48055 held; triage brief; not in ORDER | §2, 2(c) → 1.2, 1.2(c) (≈_g) |
| CATZeroSpaces | on main | §§1.1, 1.3, 2.1 (CN, Reshetnyak, Busemann), compared only |
| ContinuousRankLatticesAndFiltrationsPartII | open PR #7002; ORDER 572 | §§1.1(b), (c), 4.2, 4.4–4.6, added to the Checks (C3); not cited by the filing |

The filing's Mathlib and Tau Ceti declarations exist at the pins, in the files it names:

- **Tau Ceti:**
  - `TauCeti.natCast_mul_le_of_two_mul_le_add` (Analysis/Convex/Sequence/Basic.lean);
  - `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` and
    `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Topology/MetricSpace/CATZero.lean);
  - `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (Topology/MetricSpace/CATZero/Geodesic.lean).
- **Mathlib:** `le_geom` (Analysis/SpecificLimits/Basic.lean), `Finset.exists_max_image`
  (Data/Finset/Max.lean), `Finset.abs_sum_le_sum_abs` and `Finset.prod_le_prod`
  (Algebra/Order/BigOperators/Group/Finset.lean), `Finset.prod_range_div`
  (Algebra/BigOperators/Group/Finset/Basic.lean).
- **For G1–G3:**
  - Mathlib `AddZeroClass`, `AddCommMagma`, `AddCommGroup`, `LinearOrder`, `IsOrderedAddMonoid`,
    `IsStrictOrderedRing`;
  - Tau Ceti `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSegment.comp_lineMap`,
    `TauCeti.IsGeodesicSegment.dist_eq_zero_of_isCATZeroSpace`,
    `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`, `TauCeti.dist_le_sum_adjacent_dist`,
    `TauCeti.sq_sum_dist_le_discreteEnergy`.

**Additions.** The filing asks no supplier for an addition. Every object it lists as owned elsewhere
was found where it says, with the content it cites (report). G1–G4 are stated here, not as
additions.

## Consumers

- **SmoothedRampStatesPartV** (#47528): §2 (Definitions), for translated leaves under an opposite
  pair; §4(f), for a point between two points of one segment.
- **SmoothedRampStatesPartVI** (#47626): §§10, 10(a), (c), for its approximate parallelogram law
  P_g and the transport of agreements by automorphisms.
- **Later parts, per filed §11(a)** (no filed target yet):
  - smoothing on a fixed schedule: §§3(c), 4, 6, 7, 9;
  - pairs translated along an opposite pair: §§2(e), 10(a), (b);
  - responses summed over markers: §§3(d), 8(b), (e), (h).
- End goals, through the family: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, stated given
  named inputs.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math, commit 25d68c0,
  file paper.pdf. Apache-2.0, author-page, certified; recorded in `sources.toml`. Printed pages
  equal page positions (running heads read). Compared only (filed §11(b)):
  - Theorem 4.45, part (2) from p. 171, its paragraph "Displacement" on p. 172;
  - §4.6.2.2 and Definition 4.51, p. 179;
  - Definition 4.52 and the paragraph on a common translation of perpendicular states, p. 180;
  - §4.6.2.8, pp. 193–197, with the estimate 0 ≤ c² − E(t) ≤ O(a²t²) on p. 196;
  - §4.6.2.9, p. 197.
- **OAI26lib.** The formal library in the same repository, folder lean/OAI/NumberTheory, commit
  25d68c0. Apache-2.0, author-page, certified; keyed by RankCircuits/Polygon/Path.lean.
  - Restated files:
    - RankCircuits: Ramp/Parallel, Polygon/Barrier, Polygon/Defect, Polygon/Path, Ramp/Geometry,
      Ramp/Grid, Ramp/Calibrating, Ramp/Bill, Ramp/March, Ramp/Scalar, Ramp/Echo;
    - EllipticRank/Oscillator: Body/Poles.
  - All twelve were read through the sources service. None contains `sorry`, `axiom`, `admit` or
    `native_decide`.
  - Each has the same blob at 25d68c0 and at the repository's head 0364b3e (the December 25
    update).
  - The filing's line locators agree with the declarations (report). Cite them by path and
    declaration name.
- No other paper or book is needed. Every text is readable, so no reference is requested.

## Risks

- **R1, the operator's hold on the family.** The designs of SRS I (#48013), SRS II (#48015),
  SRS III (#48055) and STF V (#47996) are held. The family is being re-planned to follow the
  collection's December 25 proof for abelian varieties over number fields. This part follows the
  December 19 manuscript. Its library files are unchanged at the December 25 head, but its design
  job will likely be held in the same way. The ids of the held suppliers are those of their triage
  briefs only.
- **R2, board-only suppliers.** HLC I, II and VI and RSI II are accepted board designs or packages.
  RSI I, RSI III, SFE, SEN II, EGF V, VOF and CRLF II are open pull requests. Only CATZeroSpaces is
  on main. Cite the board-only suppliers by their design ids, unsigned on Needs lines until they
  have content pull requests, as the family does.
- **R3, constants of the collection.** §§6, 7 and 9 are stated at the collection's sizes: U^800,
  Q_790, Q_840, Q_850, Q_1000, 9600 and 10000. The general content is §5 and G3–G4; these sections
  are its instance at named sizes, and they are kept as filed because later parts apply them.
- **R4, `Suggested.lean`.** The internal headlines are not statable at the pins (C7). The
  acceptance test covers G1–G3 only.
- **R5, vocabulary.** W (width and U^1024), chord, calibrated, unit and defect collide inside this
  part and with other roadmaps (C5).
- **R6, sources.** The manuscript and the library are machine-written and unrefereed. Every
  statement is restated and checked here (report). The manuscript's statements have no status.
- No foundation lies far above the library. The ordinary content needs ordered groups and fields,
  finite sequences and the CAT(0) API of Tau Ceti. The internal content is transfer along the
  family's framework.
