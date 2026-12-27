Verdict: part-ii
Name: SmoothedRampStatesPartVI
Base: SmoothedRampStates
Owner: none

# Smoothed ramp states, Part VI: energy minimisers on a binary forest, leaf moves and their selection, nonexpansive maps with a distance-stable midpoint, and midpoint updates along subtrees

## Scope

This is Part VI of SmoothedRampStates. The filed text (`packages/SmoothedRampStatesPartVI/filed.md`,
board issue #47626) is the specification. The report
(`reports/TARGET-SmoothedRampStatesPartVI.md`) records the searches and the clause-by-clause checks.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I (base) | SmoothedRampStates | design #48013, held by the operator; triage brief on the board |
| II | SmoothedRampStatesPartII | design #48015, held; triage brief on the board |
| III | SmoothedRampStatesPartIII | design #48055, held; triage brief on the board |
| IV | SmoothedRampStatesPartIV | design #48071, held; triage brief on the board |
| V | SmoothedRampStatesPartV | target #47528, claimed; no triage brief yet |
| VI | this roadmap | target #47626 |

**Why `part-ii`.** The filing continues the family in the direction Parts II–V take. It works in one
object V of an arena at topS, as SRS IV §10 and SRS V do. It takes these objects from earlier parts
and restates none of them:

- ≈_g and the depth D from SRS III (§§2, 13(c));
- the agreement (X, Y) ≃_g (X′, Y′) of pairs from SRS IV (§10);
- the nodes Node(d), the iterated midpoints μ_d, the node values ν_d, hypothesis (C) and the
  midpoint updates upd_d from SRS V (§§1–5, 7).

It then studies the next object in the family's plan, energy minimisers on a forest of complete
binary trees of hyperfinite depth. The family's later parts (simultaneous channel choices, per filed
§11(a)) will apply it. It uses nothing of SRS I directly. SRS I is the base because the family is one
roadmap in parts.

**Not a merge, not a duplicate** (report, "Consolidation" and "Ownership"):

- No open target or design states the binary forest with its weights, the weighted graph energy with
  fixed leaves, ε-minimisers, hypothesis (F), leaf moves, distance-stability, its selection by a
  length penalty, pointwise midpoints of nonexpansive maps, subtree-stable increments or the joint
  update. No roadmap on main or at an open head does either, and neither pinned library does. No
  other filing restates the eleven library files.
- **PresentationsOfRampStates** (design #48080, available) is the one clause-level overlap, and its
  triage settles it. Its G1, item 1.1(g), states two four-point forms in pair-law cones and reads them
  in arenas:
  - (i) 4·d(mid(a, b), mid(c, e))² ≤ ac² + ae² + bc² + be² − ab² − ce², which is Δ ≤ 4δ of filed
    §2(a);
  - (ii) the two squared tail differences plus 4·d(mid(a, b), mid(c, e))² are at most 2(ac² + be²),
    which gives both claims of filed §2(d).

  These are two clauses of two targets, not two theories. One owner: this part cites 1.1(g)(i), (ii)
  and keeps the rest of its §2 (C3). PresentationsOfRampStates cites nothing of the SmoothedRampStates
  family beyond SRS III 1.2 (a comparison), so no cycle arises.
- **MetricPoincareInequalities** (open PR #8467, ORDER 621) treats energies of kernels with values in
  pseudometric spaces and CN spaces, and Tau Ceti has the Dirichlet energy of an electrical network.
  Both are the ordinary counterparts of filed §4, compared in its Relation. They state no minimiser
  with fixed leaves and no distance to iterated midpoints.
- **CATZeroSpaces** (on main) §3.2 gives minimisers of midpoint strongly convex real functions on
  complete convex sets. Hypothesis (F) asks instead for minimisers chosen legally in families, in an
  arena over R_topS. HarmonicMapsDictionary (open PR #7289) treats continuum energy minimisers into
  Hadamard spaces and ℝ-trees. Neither is an owner.

**What this roadmap owns** (filed §§1–10; §11 has no status):

- §1: C_i, h, σ, L; the weight G(u) = res(2^(Qbits_951·(k + 1))); the size condition (S); the binary
  forest B = I ×ᵢ Node(h) with W = B ×ᵢ B; (a)–(d).
- §2: the quadrilateral gap Δ and the midpoint loss δ of four points. It owns:
  - the Reshetnyak bounds of (a);
  - halving two opposite sides (b);
  - the midpoint of the midpoints (c).

  Δ ≤ 4δ in (a) and the tails (d) are cited from PresentationsOfRampStates 1.1(g) (C3).
- §3: the approximate parallelogram law P_g(a, b, c, e) and its rules (a)–(e).
- §4: the weighted graph energy E on the forest, with (a)–(d).
- §5: K(f), ε-minimisers, the midpoint values F_f, "f lies within z", hypothesis (F); (a)–(c).
- §6: replacing one value (a); the residual at a node (b); the distance from an ε-minimiser to the
  midpoint values (c).
- §7: leaf moves, distance-stability; (a), (b) and the selection (c).
- §8: the pointwise midpoint U of two nonexpansive maps; (a)–(d).
- §9: S_(v,u), the joint iterated midpoint J(f, i, v), subtree-stable increments; (a)–(e).
- §10: the radius of an update (a) with its corollary; the joint parallelogram law (b); the
  interleaving identity (c).

**What it does not own.** Everything in the filed paragraph "Owned elsewhere", cited at the ids of
the Suppliers table:

- HLC I and II own the framework, scales, R_g, legality, small types, extrema and residue sums.
- HLC VI owns arenas with d, seg, tail and their inequalities.
- The CATZeroSpaces section *Metrics with values in an ordered field* owns the quadrilateral
  inequality with CN points. HLC VI's package adds that section.
- RSI I owns isomorphisms of arena objects, and RSI II owns topS.
- SRS III owns ≈_g and D, SRS IV owns ≃_g, and SRS V owns trees, μ_d, ν_d, (C) and upd_d.
- PresentationsOfRampStates 1.1(g) owns the four-point forms (i), (ii).

No minimiser is constructed: (F) is a hypothesis of V, like (C). No instance of (F) is given.

**Notes for the design** (each checked; report, "Check of the filed text"):

- **C1, ids.** No open target cites this part by filed number. SRS V §9(a) names "the study of
  energy minimisers" only as a user of its own sections. Keep section N at minor id N, keep every
  clause letter, and keep the Definitions, Relations and Checks. Each filed section needs only
  earlier ones:
  - §§1, 2 need only suppliers; §3 needs §2; §4 needs §1;
  - §5 needs §§1, 4; §6 needs §§1, 4, 5; §7 needs §§1, 4–6;
  - §8 needs §§1–3, 5, 7; §9 needs §§1, 5, 7, 8; §10 needs §§1, 3, 5, 8, 9.

  A layering by the mathematics that keeps the ids:
  - Layer 1, *the binary forest and its weights; four points: the quadrilateral gap, the midpoint
    loss and the approximate parallelogram law*: 1.1–1.3.
  - Layer 2, *the weighted energy on a binary forest, its minimisers with given leaves and their
    distance to the midpoint values*: 2.4–2.6.
  - Layer 3, *distance-stable maps: leaf moves and their selection; pointwise midpoints of
    nonexpansive maps*: 3.7–3.8.
  - Layer 4, *midpoint updates along subtrees and the joint update of two families of increments*:
    4.9–4.10.
  - Layer 0, *four points and nonexpansive maps for pseudometrics with values in an ordered field
    with a CN midpoint map*: 0.12 (G2). It comes before Layer 1, as in
    HyperfiniteLengthCategoriesPartVI 0.17–0.20 and SmoothedRampStatesPartIV 0.12–0.13. Fallback if
    the design keeps no Layer 0: G2(a)–(c), (e) become 1.2(e) and G2(d) becomes 3.8(e).

  Filed §11(a) becomes "Downstream uses" and §11(b) "Relation to the manuscript", after Layer 4. The
  Conventions carry the table "filed §N(x) ↦ L.N(x)" once. New clauses take the next free letter of
  their section: G1 is 1.3(f), and G3 is 2.6(d) and 3.7(d).
- **C2, supplier ids.** The filing cites its suppliers in the family's §N numbering. Translate each
  citation once, to the ids of the Suppliers table. I read every translated id where it stands, and
  each holds what the filing cites. Three translations need care:
  - "HLC VI §6, addition (i)" is clause (i) of the section that HyperfiniteLengthCategoriesPartVI's
    package adds at the end of CATZeroSpaces Layer 1, *Metrics with values in an ordered field*. Its
    design records it as the gap ordered-field-reshetnyak-quadrilateral. Clause (i) bounds the
    distance between CN points of the diagonals of a quadrilateral. It is not on main, and two open
    CATZeroSpaces PRs (#8409, #9380) each add a section 1.4, so cite it by roadmap, layer and title
    until it lands, as PresentationsOfRampStates does. In an arena seg(·, ·, 1/2) gives the CN
    points, by HLC VI 2.6(d) at t = 1/2.
  - SRS V has no triage brief yet. Write "SmoothedRampStatesPartV plans" with the filed §N until its
    design fixes ids. The family's convention (minor id = filed §N) is likely to hold.
  - MetricPoincareInequalities "(Conventions, §1(c)(iii))" is its Conventions (energies) and
    1.1(c)(iii) (weighted graphs).
- **C3, the shared clauses.** In filed §2:
  - (a): keep Δ(a, b, c, e) = Δ(a, c, b, e) and the two Reshetnyak bounds (HLC VI 2.6(b)). Cite
    Δ ≤ 4δ as PresentationsOfRampStates 1.1(g)(i), whose route is the CATZeroSpaces clause (i). Then
    δ ≥ 0 follows here.
  - (d): make it a recall of PresentationsOfRampStates 1.1(g)(ii), with status *Cited*. The first
    claim drops one square of (ii). The second is the other square of (ii) at −t.
  - (b), (c) and the definitions of Δ and δ stay here.

  If PresentationsOfRampStates' design drops 1.1(g), state the two clauses here with the filed routes
  and say so (Risks).
- **C4, corrections and completions of the filed text.**
  - **Manuscript locators.** The filing's "l." numbers are positions in the filer's own extraction.
    They run about 380 lines behind the worker's, so they are not locators. Cite the manuscript by
    number and printed page (Sources).
  - **Library locators.** Cite the library by path and declaration name (Final targets), not by line.
    Every filed line range points at the declarations named there (report).
  - **SRS V's list of uses.** SRS V §9(a) lists the SRS V sections that this part uses. The list
    omits §§3(a), 4 (opening, (a), (h)) and 7 (opening), which filed §§5, 9 and 10 also cite. This is
    a note for SRS V's triage, not a defect here.
  - **§6(b), the last comparison.** (1 + 8C_940)·C_949² ≤ 9C_949⁹ < C_951 is true but loose: 9C_949³
    suffices. Either is a deduction from §1(a).
  - **§6(a), the rise bound.** The case "the depth of p is that of q plus 1" covers p a child of q and
    p at that depth but not a child. In the second case the term is unchanged. Say so in the route.
  - **The Check of §2.** Δ(a, b, c, e) is HLC VI 4.13(c)'s quadGap(a, b, e, c), written for flags.
    That is a comparison of definitions, not an instance.
- **C5, words that clash.** Rename each once in the Conventions, mention the filed word, and keep the
  words that consumers will cite (binary forest, leaf move, distance-stable, subtree-stable, P_g):
  - *m*: the midpoint m(x, y) against the weight m(V), both in this part. Write mid(x, y), as HLC VI
    4.13(b) and PresentationsOfRampStates do.
  - *G*: the weight G(u), G_p against the scales G, g of HLC II. Write ω(u), ω_p.
  - *W*: the pair type B ×ᵢ B against W = U^1024 (RSI II 1.2) and the width W of SRS IV §2. Write B².
  - *L*: QN_990 against the span L of SRS II, the L of HLC II 5.14(c) and the manuscript's length L
    in §11(b). Write ℓ_max.
  - *K(f)*: the legal maps with leaves f against the field K (HLC VI 0.17) and K = 510000000
    (HLC II 5.14). Write Ext(f).
  - *F*: the midpoint values F_f against hypothesis (F). Rename the values, for example to M_f; keep
    (F).
  - *C_i*: against hypothesis (C) of SRS V. Rename C_i; keep (C), which SRS V owns.
  - *E*: the energy against the environment E of SRS III 6.14(c) and SRS V §7. Write ℰ(x).
  - *S, T, U, J*: the maps and the joint iterated midpoint against the size condition (S), U = Q_0,
    T = U^922 and J = Q_200 of RSI II 1.2.
  - *B*: the forest against B_c of SRS IV 4.8, and the B = Q_27000000 and B_J that SRS IV's brief
    lists (C5 there).
  - *N*: N = Node(h) against N(x) of SRS IV §2 and N = log Q_100 of PresentationsOfRampStates.
  - *P*: the testable type of §7(c) against P_g, a pair-law cone P (HLC VI 0.17) and the points P of
    SRS IV §2.
  - *σ*: QS_940 against the Hamming weight σ of PresentationsOfRampStates.
  - *δ*: the midpoint loss against the mesh δ of SRS II/IV. The filing flags this.
  - *nonexpansive*: the library calls such a map Dry. Keep the word nonexpansive.
- **C6, statuses.** Keep the filed statuses:
  - every section of §§1–10 is T1, and the definitions carry no proof claim;
  - (S), (C) and (F) are hypotheses, and §2(d) becomes *Cited* (C3);
  - "Written here": the size comparisons of §1(a), the sign in §8(b), the corollary in §10(a), the
    reduction of §2(a), the Checks, the Relations, and §11;
  - the manuscript's statements have no status and are compared only.
- **C7, `Suggested.lean`.** All filed headlines are internal: they are transfers along HLC I's
  ultrapower, and they need arenas, legality and R_topS, which the pins lack. What can be stated
  against the pins is G2, over a linearly ordered field K, with Mathlib's bundled `PseudoMetric X K`
  (Topology/MetricSpace/BundledFun.lean) and a simple predicate for a CN midpoint map:
  - G2(c), the midpoint of the midpoints;
  - G2(d), the pointwise midpoint of two nonexpansive maps;
  - G2(e) under the hypothesis of the CATZeroSpaces clause (ii), stated in the file.

  G1 and G3 are internal and stay in the README. No sorry'd data and no `set_option`.

## Final targets

The ids are those of C1. Each filed headline stays a final target as filed, and the definitions are
those of the filed sections. Library locators: Osc = lean/OAI/NumberTheory/EllipticRank/Oscillator.
A is an arena at topS, V an object, X = Pt(V) and R = R_topS. "Within z" means within res(Q_938) of
z.

1. **Sizes, the binary forest and its weights** (filed §1(a)–(d); 1.1; Osc/Stove/Tree.lean: cQ, short,
   short_full, w, gauge, gauge_bounds, legal_gauge, gauge_nonneg, gauge_step, Compact, Peg, Wire,
   spot, hot, west, east, hot_next, hot_ne, wire_bound; Stove/Flat.lean: stoveS; Stove/Haven.lean:
   limit).
   - (a) The size comparisons as filed. Among them: n·C_i^n < C_j for i < j ≤ 1260000 and standard
     n ≥ 1; h + 1 ≤ D; val C_i is moderate at σ for i ≤ 940, and val(1/C_i) is tiny at σ for
     i ≥ 941.
   - (b) C_951 ≤ G ≤ C_952, G is legal, and G multiplies by C_951 from parent to child.
   - (c) The children of an inner node have the next depth and differ from it.
   - (d) Under (S), I, B and W are small and res|W|ₕ ≤ C_940.
2. **The quadrilateral gap and the midpoint loss** (filed §2(a)–(d); 1.2; Osc/Stove/Pan.lean: mid,
   mid_comm, mid_sq, mid_start, mid_end, mid_share, warp, warp_swap, warp_row, warp_col, warp_nonneg,
   warp_mid, dip, warp_le, dip_nonneg, dip_center; Stove/Flat.lean: dip_tail). For a, b, c, e ∈ X:
   - (a) (ab − ce)² ≤ Δ and (ac − be)² ≤ Δ; Δ ≤ 4δ (cited, C3); so Δ, δ ≥ 0.
   - Headline (b): (M − ac)² + (M − be)² ≤ Δ(a, b, c, e), with M = d(mid(a, b), mid(c, e)).
   - Headline (c): d(mid(mid(a, b), mid(c, e)), mid(a, e))² ≤ δ(a, b, c, e)/4.
   - (d) The tails, cited from PresentationsOfRampStates 1.1(g)(ii) (C3).
3. **The approximate parallelogram law** (filed §3(a)–(e); 1.3; Osc/Stove/Flat.lean: warp_dip,
   warp_echo, Plotter, plotter, Plotter.diagonal, Plotter.weaken, Plotter.near). P_g(a, b, c, e)
   means (a, c) ≃_g (b, e), (a, b) ≃_g (c, e) and val Δ(a, b, c, e) is tiny at g.
   - (a) Tiny gap and moderate ac at σ give a tiny midpoint loss and (a, c) ≃_σ (b, e).
   - Headline (b): tiny midpoint loss with moderate ac, ab at σ gives P_σ(a, b, c, e).
   - Headline (c): P_g gives val ae² + val bc² =ₐ 2(val ab² + val ac²) at g.
   - (d) Lowering the scale; (e) stability under ≈_g with moderate ab, ac.
4. **The weighted graph energy** (filed §4(a)–(d); 2.4; Osc/Stove/Wire.lean: pairBill, wireBill,
   wire_diag, wire_nonneg, legal_wireBill, bill, legal_bill, bill_nonneg, bill_cap, wire_mono,
   bill_mono, bill_drop, bill_single). The terms e_x(w), and under (S) E(x) = Σ_W e_x.
   - (a) Legality and nonnegativity; (b) E(x) ≤ C_960 for legal x with all distances ≤ C_940.
   - (c) Monotonicity, with d(x(p), x(q))² − d(y(p), y(q))² ≤ E(x) − E(y) under (S).
   - (d) The one-term bound e_x(w₀) − e_y(w₀) ≤ E(x) − E(y) + C_940·b.
5. **Minimisers with given leaves and the midpoint values** (filed §5; 2.5; Osc/Stove/Frame.lean:
   Frame, Fit, Forge, map, legal_map, map_frame, map_step, Close, Close.map_bound, Close.fit_bill;
   Stove/Shear.lean: root, map_root).
   - Definitions: K(f), ε-minimisers, 0-minimisers (Mathlib `IsMinOn`), F_f(p) = ν_h(f(i); k, j),
     "f lies within z", and hypothesis (F).
   - (a) F_f(root(i)) = μ_h(f(i)). Under (C), F_f is legal in (f, p), and F_f ∈ K(f) obeys the
     midpoint rule at inner nodes for legal f.
   - (b) Under (C), for legal f within z, d(F_f(p), z) ≤ C_938.
   - (c) Under (S), (C), for legal f within z, a 0-minimiser has E ≤ C_960.
6. **ε-minimisers and the midpoint values** (filed §6(a)–(c); 2.6; Osc/Stove/Bend.lean: bisect, bend,
   frame_bend, saving, elsewhere, Fit.residual; Stove/Chart.lean: drift, Fit.watch).
   - (a) Replacing one value by the midpoint of its children: it stays in K(f), the saving at (p, p)
     is at least G_p·d(x(p), mid(x(p₀), x(p₁)))², and every other term rises by at most
     G_p·8R₀²/C_951.
   - Headline (b), under (S). An ε-minimiser with ε ≤ 1 and radius R₀ ≥ 1 about z has
     d(x(p), mid(x(p₀), x(p₁))) ≤ R₀/C_949 at every inner p.
   - Headline (c), under (S), (C), for legal f within z and ε ≤ 1: d(x(p), F_f(p)) ≤ 1/C_945 for every
     p ∈ B.
7. **Leaf moves, distance-stability and the selection** (filed §7(a)–(c); 3.7; Osc/Stove/Haven.lean:
   Move, Move.frame, Stable, stable_of_floor, limit, haven; Stove/Cross.lean: Dry).
   - (a) A leaf move from f to g carries K(f) into K(g).
   - Headline (b), under (S), (C). Let f be legal within z, x a 0-minimiser for f, g with
     E(x) ≤ E(y) + 1/C_980 on K(g), and T a leaf move from f to g. Then T is distance-stable on f,
     with loss 1/C_941.
   - Headline (c), the selection, under (S), (C), (F), as filed: some option c with ℓ(c) < L has
     every leaf move to an option of length ℓ(c) + 1 distance-stable.
8. **Two nonexpansive maps with a distance-stable pointwise midpoint** (filed §8(a)–(d); 3.8;
   Osc/Stove/Cross.lean: Dry, mix, Dry.mix, cross, Chart, Chart.mod, Stable.loss, Stable.cross,
   Stable.plotter). U(x) = mid(S(x), T(x)).
   - Headline (a), for arbitrary points: U is nonexpansive, and
     d(U(mid(x, y)), mid(S(x), T(y)))² ≤ d(x, y)² − d(U(x), U(y))².
   - (b) The squared loss of a distance-stable nonexpansive T is tiny at σ.
   - (c) U(mid(F_f(p), F_f(q))) ≈_σ mid(S(F_f(p)), T(F_f(q))).
   - Headline (d), as filed: P_σ(S(F_f(p)), T(F_f(p)), S(F_f(q)), T(F_f(q))) when
     val d(S(F_f(p)), T(F_f(p))) is moderate at σ.
9. **Midpoint updates along subtrees** (filed §9(a)–(e); 4.9; Osc/Stove/Shear.lean: shear, diagonal,
   Ready, legal_shear, dry_update, shear_eq, dry_shear, shear_mix, root, map_root, Ready.cross,
   follow, Ready.joint).
   - (a) S_(v,u) = upd_(h−k)(r ↦ v(j + 2^k·r), ·) for u = (k, j).
   - (b) Legality, nonexpansion, and the midpoint rule at inner nodes.
   - (c) The node rule up to ≈_σ for subtree-stable v.
   - (d) Near-midpoint maps with legal leaves g are ≈_σ to F_g.
   - Headline (e): upd_h(v, F_f(root(i))) ≈_σ J(f, i, v) for subtree-stable v.
10. **The joint update** (filed §10(a)–(c); 4.10; Osc/Stove/Joint.lean: Ready.radius, rectangle,
    mix_update). Assume (C).
    - (a) d(upd_h(u, x), x) ≤ C_938, with the corollary for every legal u with norm u(j) ≤ C_938.
    - Headline (b): for legal f within z, u and v subtree-stable on f and their pointwise midpoint
      update distance-stable on f, P_σ(J(f, i, u), J(f, i, v), J(f, k, u), J(f, k, v)) for all
      i, k ∈ I.
    - (c) mid(upd_h(u, x), upd_h(v, x)) = upd_(h+1)(w, x), with w interleaving u and v.

**General final targets** (written here, beside the filed ones):

- **G1, the four-point rules at every scale** (general form of filed §3(a), (b); new clause 1.3(f)).
  Filed §3(a) and (b) hold with σ replaced by any scale g. As the filed Check says, the routes use no
  property of σ: they use only that tiny elements at g are closed under sums, under products with
  moderate elements and under square roots (HLC II 1.2(d)), and that val preserves the field
  operations and the order (HLC II 2.6(a)). Filed §§8–10 stay at σ, where the loss 1/C_941 is tiny
  and the radii are moderate (filed §1(a)).
- **G2, four points and nonexpansive maps for an ordered-field-valued pseudometric with a CN
  midpoint map** (general form of filed §§2(a)–(c) and 8(a); section 0.12, fallback 1.2(e) and
  3.8(e)).
  - Setting. K is a linearly ordered field, d a pseudometric on a set Y with values in K (Mathlib
    `PseudoMetric Y K`), and mid : Y × Y → Y a CN midpoint map: for all x, y, z,
    d(z, mid(x, y))² ≤ (d(z, x)² + d(z, y)²)/2 − d(x, y)²/4. Δ and δ are as in filed §2.
  - (a) d(x, mid(x, y)) = d(mid(x, y), y) = d(x, y)/2, d(mid(x, y), mid(y, x)) = 0,
    d(mid(x, y), mid(x, z)) ≤ d(y, z)/2, and
    d(mid(x, y), mid(x′, y′)) ≤ (d(x, x′) + d(y, y′))/2.
  - (b) 0 ≤ Δ(a, b, c, e) ≤ 4δ(a, b, c, e). This is the CATZeroSpaces clause (i) twice, with the CN
    points of (a, e), (b, c), and then of (a, b), (c, e).
  - (c) Filed §2(c).
  - (d) Filed §8(a): for nonexpansive S, T : Y → Y, U = mid(S, T) is nonexpansive and
    d(U(mid(x, y)), mid(S(x), T(y)))² ≤ d(x, y)² − d(U(x), U(y))².
  - (e) Suppose moreover the hypothesis of the CATZeroSpaces clause (ii): for all x, y and t ∈ [0, 1]
    some p satisfies the CAT(0) inequality at t. Then the Reshetnyak bounds of filed §2(a) hold, and
    so does filed §2(b).
  - Routes: the filed ones. (a) uses CN at z = x, y, at the other midpoint, and the triangle
    inequality. No square root is needed: a² ≤ b² with a, b ≥ 0 gives a ≤ b in K.
  - Instances:
    - arenas (K = R_g, mid = seg(·, ·, 1/2), by HLC VI 2.6(c), (d)), where filed §§2(a)–(c), 8(a)
      are the readings;
    - pair-law cones over K (HLC VI 0.19(c), (d));
    - for (a)–(d), the CN spaces of MetricPoincareInequalities 2.4 (K = ℝ);
    - CAT(0) spaces in the sense of `TauCeti.IsCATZeroSpace`, with (e) from
      `TauCeti.IsGeodesicSegment.dist_sq_le`.

  No such statement is in the libraries or the roadmaps (report).
- **G3, the energy estimates at given sizes** (general form of filed §§6(b), (c) and 7(b); new
  clauses 2.6(d) and 3.7(d)).
  - Setting: filed §§4–5 with a depth d ≤ D in place of h, so B = I ×ᵢ Node(d). Any legal weight
    ω : Node(d) → R replaces G, with ω ≥ λ everywhere and ω(child) ≥ λ·ω(parent), for some λ ≥ 1 in
    R. In place of (S), W is small with res|W|ₕ ≤ N_W.
  - (i) An ε-minimiser x for f with ε ≤ 1, with d(x(q), z) ≤ R₀ for all q and R₀ ≥ 1, has
    d(x(p), mid(x(p₀), x(p₁)))² ≤ R₀²·(1 + 8N_W)/λ at every inner p.
  - (ii) Assume (C), f legal with d(f(i, j), z) ≤ r₀ for j < 2^d, ε ≤ 1, s ≥ 0 with
    s² ≥ (1 + 8N_W)/λ and 2·res(d)·s ≤ 1. Then d(x(p), F_f(p)) ≤ θ := res(d)·max(1, 2r₀)·s for every
    p.
  - (iii) With the hypotheses of (ii), let x be a 0-minimiser, T a leaf move from f to g, and η ≥ 0
    with E(x) ≤ E(y) + η² for every y ∈ K(g). Then
    d(F_f(p), F_f(q)) ≤ d(T(F_f(p)), T(F_f(q))) + η + 4θ.
  - Routes: the filed ones with the constants as parameters. Filed §§6(b), (c), 7(b) are the case
    d = h, ω = G, λ = C_951, N_W = C_940 (by (S)), s = 1/C_949, r₀ = C_938, η = 1/C_945, which gives
    θ ≤ 1/C_945.

## Suppliers

None of the family suppliers is on main. I read each id where it stands (report, "Supplier ids").

| Supplier | Status | Filed citation → id |
| --- | --- | --- |
| HyperfiniteLengthCategories (HLC I) | accepted board design; ORDER 530 | §4(c) → 2.4(c); §5 → 2.5; §6 → 3.6; §7(a), (b) → 3.7(a), (b); §§9(b), (d), 10(a), (b), 11(b) → 4.9(b), (d), 4.10(a), (b), 4.11(b) |
| HyperfiniteLengthCategoriesPartII (HLC II) | accepted board design; ORDER 528 | §1(a), (b) → 1.1(a), (b); §2(b)–(d) → 1.2(b)–(d); §6(a), (b) → 2.6(a), (b); §7(b)–(d) → 2.7(b)–(d); §8(e) → 3.8(e); §12(a), (b) → 4.12(a), (b); §14(b), (c) → 5.14(b), (c) |
| HyperfiniteLengthCategoriesPartVI (HLC VI) | accepted board design; ORDER 534 | §1 → 1.1; §2, 2(b) → 1.2, 1.2(b); §5(a)–(d) → 2.5(a)–(d); §6(a)–(d) → 2.6(a)–(d); §7(a) → 2.7(a); §13(c) → 4.13(c) (comparison); for G2, 0.19(c), (d) |
| CATZeroSpaces | on main; the section added by HLC VI's package is not | "HLC VI §6, addition (i)" → Layer 1, *Metrics with values in an ordered field*, (i); for G2(e), (ii) (C2). §§1.1, 1.3, 2.1, 3.2, 5.1 compared only |
| PresentationsOfRampStates (PoRS) | design #48080, available; triage brief; not in ORDER | 1.1(g)(i), (ii) for filed §2(a) (Δ ≤ 4δ) and §2(d) (C3); not cited by the filing |
| RestrictionToSynchronizedIntervals (RSI I) | open roadmap PR #9486; ORDER 644 | §2(b), (c) → 1.2(b), (c) (isomorphisms, in §11(a)) |
| RestrictionToSynchronizedIntervalsPartII (RSI II) | board package; ORDER 656 | §2 → 1.2 (topS) |
| SmoothedRampStatesPartIII (SRS III) | design #48055 held; triage brief; not in ORDER | §2, 2(c) → 1.2, 1.2(c) (≈_g); §13(c) → 6.13(c) (D) |
| SmoothedRampStatesPartIV (SRS IV) | design #48071 held; triage brief; not in ORDER | §10 (definition, (a)–(c)) → 4.10 |
| SmoothedRampStatesPartV (SRS V) | target #47528, claimed; no brief; not in ORDER | §1 (opening, (a), (c), (d)); §2(c); §3(a); §4 (opening, (a), (b), (d), (e), (g), (h)); §5(b); §7 (opening, (b)); §9(b) (comparison), at filed numbers (C2) |
| MetricPoincareInequalities (MPI) | open roadmap PR #8467; ORDER 621 | Conventions (energies); §1(c)(iii) → 1.1(c)(iii) (Relation of §4); for G2, 2.4 (CN spaces, an instance) |

The filing's Mathlib and Tau Ceti declarations exist at the pins, in the files it names:

- **Mathlib:**
  - `Nat.card_prod` (SetTheory/Cardinal/Finite.lean);
  - `LipschitzWith` (Topology/EMetricSpace/Lipschitz.lean) and `lipschitzWith_iff_dist_le_mul`
    (Topology/MetricSpace/Lipschitz.lean);
  - `parallelogram_law_with_norm` (Analysis/InnerProductSpace/Basic.lean);
  - `IsMinOn` and `isMinOn_iff` (Order/Filter/Extr.lean).
- **Tau Ceti:**
  - `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Topology/MetricSpace/CATZero.lean);
  - `TauCeti.ElectricalNetwork.dirichletEnergy` (Combinatorics/ElectricalNetwork/Energy.lean).
    It is half the double sum of conductance times squared difference, so the filed factor 2 is
    right.
- **For G2:**
  - Mathlib `PseudoMetric` (Topology/MetricSpace/BundledFun.lean), `LinearOrder`, `Field`,
    `IsStrictOrderedRing`;
  - Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`,
    `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`.

**Additions.** The filing asks no supplier for an addition. The one statement it uses that a supplier's
text does not yet carry, the CATZeroSpaces clause (i), is already planned by
HyperfiniteLengthCategoriesPartVI's design (C2). I checked every other object the routes take from a
supplier: each is stated where the filed text cites it, with the clause letters used (report). G1–G3
are stated here, not as additions.

## Consumers

- No filed target cites this part yet.
- **Later parts of SmoothedRampStates, per filed §11(a)** (no filed target yet):
  - simultaneous channel choices: §7(c) under (S), (C), (F); §9(a) and §10(c) for subtree-stability
    of restricted and interleaved increments; §10(b) for the four joint values;
  - transport of the joint values by a common automorphism: §§2(a), 3, with SRS IV 4.10(a), (c).
- **SmoothedRampStatesPartV** (#47528) names this part in its §9(a) as a user of its §§1, 2(c), 4, 5(b)
  and 7(b) (C4).
- End goals, through the family: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open PRs),
  stated given named inputs.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math, commit 25d68c0,
  file paper.pdf. Apache-2.0, author-page, certified; recorded in `sources.toml`. Printed pages equal
  page positions (running heads read on pp. 188–190). Compared only (filed §11(b)):
  - Theorem 3.50, part (3), p. 72;
  - §4.6.2.6, from p. 188: the aim at precision Q(1.048), pp. 188–189; Definition 4.60, p. 189; the
    barycentre equations solved by Theorem 3.50(3), p. 189; the paragraph "Selecting the history",
    pp. 189–190;
  - §4.6.2.7, pp. 190–193: the product array at a channel, the comparison at a midpoint node and the
    two vertical lengths on the mesh, pp. 190–192.
- **OAI26lib.** The formal library in the same repository, folder
  lean/OAI/NumberTheory/EllipticRank/Oscillator/Stove, commit 25d68c0. Apache-2.0, author-page,
  certified; keyed by Stove/Tree.lean.
  - Restated files: Stove/Tree, Pan, Wire, Flat, Frame, Bend, Chart, Haven, Cross, Shear, Joint.
  - All eleven were read through the sources service. None contains `sorry`, `axiom`, `admit` or
    `native_decide`.
  - Each has the same blob at 25d68c0 and at the repository's head 0364b3e (the December 25 update).
  - The filing's line locators agree with the declarations (report). Cite them by path and
    declaration name.
- No other paper or book is needed. Every text is readable, so no reference is requested.

## Risks

- **R1, the operator's hold on the family.** The designs of SRS I–IV (#48013, #48015, #48055,
  #48071) are held. The family is being re-planned to follow the collection's December 25 proof for
  abelian varieties over number fields. This part follows the December 19 manuscript. Its library
  files are unchanged at the December 25 head, but its design job will likely be held in the same
  way. The ids of the held suppliers are those of their triage briefs only. SRS V has no brief yet.
- **R2, board-only suppliers.** HLC I, II and VI are accepted board designs, RSI II is a board
  package, and RSI I and MPI are open pull requests. SRS III–V and PresentationsOfRampStates are
  designs or targets with no ORDER line. Only CATZeroSpaces is on main, and the section of it that
  §2(a) uses lands only with HLC VI's package, at an id that open CATZeroSpaces PRs may shift. Cite
  the board-only suppliers by their brief ids, unsigned on Needs lines until they have content pull
  requests, as the family does.
- **R3, the shared clauses.** If PresentationsOfRampStates' design does not keep 1.1(g)(i), (ii), this
  part must state Δ ≤ 4δ and the tails itself (C3). Two owners must not arise.
- **R4, hypothesis (F).** (F) asks for legal simultaneous selection of exact minimisers in an arena
  over R_topS. No instance is constructed here or elsewhere. §7(c) is conditional on it, as filed.
  CATZeroSpaces §3.2 gives existence only for real complete spaces, without legality.
- **R5, constants of the collection.** §§1, 4–7 and 10 are stated at the collection's sizes, from
  C_933 to C_990. G3 gives the parametrised form. The filed sections stay as filed because later
  parts apply them.
- **R6, `Suggested.lean`.** The internal headlines are not statable at the pins (C7). The acceptance
  test covers G2 only.
- **R7, vocabulary.** m, G, W, L, K, F, C_i, E, S, T, U, J, B, N, P, σ and δ collide inside this part
  or with suppliers (C5).
- **R8, sources.** The manuscript and the library are machine-written and unrefereed. Every statement
  and every route is restated and checked here (report). The manuscript's statements have no status.
- No foundation lies far above the library. The ordinary content (G2) needs ordered fields, Mathlib's
  bundled pseudometrics and the CAT(0) API of Tau Ceti. The internal content is transfer along the
  family's framework.
