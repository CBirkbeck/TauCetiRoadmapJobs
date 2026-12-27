Verdict: part-ii
Name: SmoothedRampStatesPartV
Base: SmoothedRampStates
Owner: none

# Smoothed ramp states, Part V: iterated midpoints along complete binary trees of hyperfinite depth, with the maximum principle on the nodes, uniqueness, existence under a coding hypothesis, subdivision, bounds by the worst leaf, the dyadic point of a segment, midpoint updates and partial coats

## Scope

This is Part V of SmoothedRampStates. The filed text (`packages/SmoothedRampStatesPartV/filed.md`,
board issue #47528) is the specification. The report
(`reports/TARGET-SmoothedRampStatesPartV.md`) records the searches and the clause-by-clause checks.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I (base) | SmoothedRampStates | design #48013, held by the operator; triage brief on the board |
| II | SmoothedRampStatesPartII | design #48015, held; triage brief on the board |
| III | SmoothedRampStatesPartIII | design #48055, held; triage brief on the board |
| IV | SmoothedRampStatesPartIV | design #48071, available; triage brief on the board |
| V | this roadmap | target #47528 |
| VI | SmoothedRampStatesPartVI | target #47626, available |

**Why `part-ii`.** The filing continues the family in the same direction. SRS III (filed §14(a))
defines iterated midpoints and their tables, and the horns whose coats are built from them, but
proves nothing about them. This part proves their theory. It uses SRS I's rank descent (§6) and
folds (§5), SRS III's ears, chips, coats, sheets and horns (§§7, 13, 14), and SRS IV's point
between two points of one segment (§4(f)) and opposite pairs (§2). It restates none of them.
SRS VI cites it by name and filed section (Consumers). As in the family's other parts, the base
is Part I.

**Not a merge, not a duplicate** (report, "Consolidation" and "Ownership"):

- **SmoothedRampStatesPartVI** (target #47626) is the one open target that names these objects.
  It is a consumer: its "Owned elsewhere" paragraph assigns the nodes of complete binary trees, the
  maximum principle with a loss and up to tiny errors, iterated midpoints with their tables,
  hypothesis (C) and midpoint updates to SRS V, and it cites filed §§1, 2(c), 3(a), 4, 5(b), 7 and
  9(b). Its binary forest I ×ᵢ Node(h) with a weighted energy is its own object.
- **SmoothedRampStatesPartIII** §14(a) (design #48055) owns the definition of an iterated midpoint
  at depth d and of a table. Its brief lists SRS V as the consumer of exactly these items (§§7,
  13(b), (c), 14(a), (c), (d), the Check of §14, §16(b)). No section of SRS III states comparison,
  uniqueness, existence or subdivision.
- **SmoothedRampStates** §§5–7 (design #48013): folds over weighted binary trees at ordinary depth
  for any combining map (§5), rank descent (§6), and internal trees as lists with address maps
  (§7). Points of an arena are not internal data, so the folds of §5 do not transfer to Pt(V) at
  hyperfinite depth; this is why filed §3 needs hypothesis (C). SRS I has no type of nodes, no
  maximum principle on a tree and no iterated midpoint in Pt(V). Its §5(c) concatenation is the
  ordinary counterpart of filed §4(e), as the filing's Check says.
- **CATZeroSpaces** §3.4 (on main) has quadratic Fréchet barycentres of measures in complete CAT(0)
  spaces. An iterated midpoint is not one (C4, tripod example). ExtractionOfGaussianFlagsPartII
  (open PR #9329) mentions iterated midpoints of integers only in an Example on random rounding.
- PresentationsOfRampStates I–III and PointInsertionForFlagsPartIV cite nothing of SRS V. PRS I §1
  has midpoint inequalities for two points, which are different statements.
- The roadmap greps over main and the open pull requests found no owner (report, ten phrases).
  The pinned libraries have no iterated midpoint, no maximum principle on a binary tree and no
  midpoint update; they have the ordinary pieces named under Suppliers.

**What this roadmap owns** (filed §§1–8; §9 has no status):

- §1: Node(d), the type of pairs (k, j) with k ≤ d and j < 2^k, its root, leaves, inner nodes and
  the two child maps; its size and smallness for d ≤ D (a); the bound from the leaves (b), with a
  loss at each inner node (c), and up to tiny errors at a scale g ≤ topS (d).
- §2: comparison of two iterated midpoints by their leaves (a), uniqueness (b), and the chosen
  value μ_d(f) with its conventions (c).
- §3: hypothesis (C) on V, named and stated (a); existence in families (b), existence (c) and
  legality of μ_d in (d, f) (d), all under (C).
- §4: the subtree value ν_d(f; k, j); restriction of tables (a); its root and leaves (b); tables
  agree with ν (c); under (C), ν is a legal table and μ splits at every depth (d), subdivision
  (e), equal leaves (f), the division equivalences (g) and grouping of digits (h).
- §5: the maximum of a legal function on the leaf indices; under (C), joint quasiconvexity at
  midpoints (a), its instances for distances, tails and pairings (b), order and boxes (c), maps
  that commute with midpoints and automorphisms (d).
- §6: the dyadic parameter τ_k and the point seg(x, y, τ_d) as an iterated midpoint (a), (b).
- §7: the midpoint update upd_d(f, x), the two bounds on the rounds, and under (C): legality (a),
  nonexpansion (b), equal leaves and automorphisms (c), the coat of a horn from its rounds (d), the
  action of permutations of ears on coats (e) and on voices (f).
- §8: chip scores, chip tunes, sheet(s, n), partial coats coat_n(s), the altered score s[n; d, t];
  the recursion (a), automorphisms (b), a last round of smaller depth (c), and the blank sheet,
  the voice of a pair and the blank chip (d).

**What it does not own.** Everything in the filed paragraph "Owned elsewhere", cited at the ids of
the Suppliers table:

- HLC I owns the universe, transfer, internal types, probes and legality; HLC II owns scales,
  moderate and tiny, R_G with val and res, small types, extrema, telescoping, the Q_i and internal
  permutations; HLC VI owns arenas with +, seg, d, tail, π, boxes and their inequalities.
- RSI I §2 owns isomorphisms and Aut(V); RSI II §2 owns topS; RSI III §7(c) owns maxima of legal
  functions on [0, n].
- SRS I owns folds (§5) and rank descent (§6); SRS III owns Ear(E), chips, coats, sheets,
  stripes, the push, rounds, D, iterated midpoints, horns and the voice; SRS IV owns opposite
  pairs and width (§2) and the point between two points of one segment (§4(f)).
- CATZeroSpaces §§1.1, 2.1 and Tau Ceti own the real CN inequality and Busemann convexity; Mathlib
  owns binary trees, injections, division with remainder and Jensen's inequality.

No instance of (C) is constructed here; (C) is a named hypothesis, as filed.

**Notes for the design** (each checked; report, "Check of the filed text"):

- **C1, ids.** SRS VI (#47626) cites this part by filed §N(x): §1 (its opening, (a), (c), (d)),
  §2(c), §3(a), §4 (its opening, (a), (b), (d), (e), (g), (h)), §5(b), §7 (its opening, (b)) and
  §9(b). So section N has minor id N, and every clause letter is kept, with the Definitions, the
  Relations and the Checks. Each filed section needs only earlier ones:
  - §1 needs only suppliers; §2 needs §1; §3 needs §§1(a), 2; §4 needs §§2–3;
  - §5 needs §§1–4; §6 needs §2; §7 needs §§2–5; §8 needs §§2, 4 and 7.

  A layering by the mathematics that keeps the ids:
  - Layer 1, *the maximum principle on a complete binary tree*: 1.1.
  - Layer 2, *iterated midpoints: comparison, uniqueness, existence under a coding hypothesis,
    subtrees and subdivision*: 2.2–2.4.
  - Layer 3, *bounds by the leaves, maps that commute with midpoints, and the dyadic point of a
    segment*: 3.5–3.6. §6 needs only §2, but the ids force it after §5.
  - Layer 4, *midpoint updates, the coat of a horn and partial coats*: 4.7–4.8.
  - Layer 0 (optional, for G3), *iterated midpoints in a real CAT(0) space*: 0.10, before Layer 1,
    as SmoothedRampStatesPartIV 0.12–0.13 and HyperfiniteLengthCategoriesPartVI 0.17–0.20 do.
    Fallback if the design keeps no Layer 0: G3 becomes 2.2(d).

  Filed §9(a) becomes "Downstream uses" and §9(b) "Relation to the manuscript", after Layer 4.
  SRS VI cites "§9(b)", so say there that it is filed §9(b). The Conventions carry the table
  "filed §N(x) ↦ L.N(x)" once. New clauses take the next free letter of their section: G1 is
  1.1(e) and 3.5(e); G4 is 3.5(f) and 4.7(g). G2 is one Conventions clause with one sentence in
  each section it covers.
- **C2, supplier ids.** The filing cites its suppliers in the family's §N numbering. Translate each
  citation once, to the ids in the Suppliers table. Every translated id was read where it stands
  and holds what the filing cites. SRS I, III and IV have fixed ids only in their briefs (minor id =
  filed number); write "SmoothedRampStatesPartIII plans" and the like until their designs are
  written.
- **C3, checks of the filed text.** Every statement checks out as written (report). Points to carry:
  - *§3(b), the probe I ×ᵢ Node(D).* HLC I 3.8(c) makes the product testable. A probe also has the
    fixed level 3 (HLC I 3.8(b)); the collection forms the product of a level-3 probe with the
    level-0 type of nodes as a type of level 3. The design says how HLC I reaches that level (the
    level of ×ᵢ, or a lift to level 3, as HLC I's Checks of 3.8 do for [horizonN]).
  - *§8(d), "without (C)".* The voice of a pair is coat + chip by SRS III 6.14(d), and the blank chip
    field has chip 0 by (H9); neither uses (C), as filed. In the collection the two declarations
    (voice_sign, chip_muted) follow a `variable` line that adds (C) as an instance argument; the
    roadmap states them without it.
  - *§9(a), the rule for translated leaves.* The filing states it among the uses with no route and
    no section, although later parts apply it. Give it a section with a route (G4).
  - *§1(b), route.* Rank descent (SRS I 2.6) needs a testable type and a rank moderate on the
    predicate: Node(d) is testable by (a), and r(u) = −k is moderate since k ≤ d ≤ D.
  - *§5, opening.* RSI III 1.7(c) asks n ≼_H 1. Here n = 2^d − 1 is moderate at topS, and topS is
    below the horizon (HLC II 5.14(c)), so 2^d < H.
- **C4, comparisons the filing omits.** Add these to the Relations and Checks; none is a supplier.
  - *Not a Fréchet barycentre.* In the tripod (a metric tree with legs of length 1 to a, b, c from a
    centre o, a CAT(0) space), the leaves (a, c, b, c) at depth 2 give the nodes mid(a, b) = o and
    mid(c, c) = c, so the iterated midpoint is the point of the leg to c at distance 1/2 from o. The
    sum of squared distances to the four leaves is 4 + 4s² at distance s along that leg, and larger
    on the other legs, so the quadratic barycentre (CATZeroSpaces §3.4) is o. In a real inner
    product space the two agree: both are the mean of the leaves.
  - *One node in a normed space.* Mathlib `dist_midpoint_midpoint_le` is the inequality of §5(b) for
    distances at one node, with the mean. G1 keeps the mean at every depth.
  - *Jensen.* G1(b) is the counterpart of Mathlib `ConvexOn.map_sum_le` and
    `ConvexOn.map_centerMass_le` at equal weights, for midpoint-convex functions of pairs. The filing
    compares §5(a) with `ConvexOn.exists_ge_of_centerMass`; keep that comparison.
  - *Leaf count.* The filing's Check of §1 uses `BinaryTree.numLeaves_eq_numNodes_succ`, where
    numNodes counts the inner nodes; with 2^d leaves there are 2^d − 1 inner nodes, as filed.
- **C5, words that clash.** Rename each once in the Conventions, mention the filed word, and keep
  the words consumers cite (Node(d), iterated midpoint, table, μ_d, ν_d, midpoint update).
  - *μ, ν*: μ_d(f) and ν_d(f; k, j) against the internal measures μ of HLC II 4.10–4.11 and their
    averages in 4.12(d), which G1 uses. Write the measure in G1 as "the uniform average".
  - *D*: the depth Qbits_1200000 against D(x, y) of SRS IV §2. *c*: the function of §5(a) against
    the constants c of an arena (the filing flags this). *s*: the loss of §1(c), the chip score
    of §8 and a scale.
  - *node, leaf*: Node(d) against Mathlib's `BinaryTree` with its node constructor.
  - *table*: the tables of SRS III 6.14(a) against tables in TorsionGridTransferMatrices (padding
    and tables).
  - *update*: the midpoint update against the vertical update of the manuscript (Definition 4.59)
    and the stable updates of RestrictionToSynchronizedIntervals 0.22.
  - *coding hypothesis*: (C) against the code readings of SRS III and RSI II.
  - *score, tune*: chip scores against the scores of PresentationsOfRampStatesPartII.
  - *maximum principle*: the discrete statement of §1 against the analytic ones elsewhere (the
    filing compares Mathlib's maximum principle for convex functions).
- **C6, statuses.** Keep the filed statuses.
  - Every deduction through §8 is T1. Node(d), μ_d, ν_d, upd_d, chip scores, chip tunes, sheet(s, n)
    and coat_n are definitions. (C) is a named hypothesis; it carries no proof status.
  - Exactly the clauses the filing lists assume (C): §§3(b)–(d), 4(d)–(f), (h), 5(a)–(d),
    7(a)–(f), 8(a)–(c) and the first claim of §8(d). Checked against the collection: the maximum on
    leaf indices (§5), the bounds on the rounds (§7), the update itself and the legality of partial
    coats come before (C) enters.
  - No route uses a T2 input of a supplier. §7(f) uses the voice by its definition only, not its
    legality, which SRS III 6.14 has relative to packing of plots (HLC I 4.12(b)).
  - "Written here": the routes, the wording of (C), the names midpoint update, chip score, chip
    tune and partial coat, the Relations, the Checks and §9.
  - The manuscript's statements have no status and are compared only.
- **C7, `Suggested.lean`.** The internal headlines are transfers along HLC I's ultrapower, which the
  pins lack: all of §§1–8. What can be stated against the pins:
  - G3(i), the mean bound for tables of geodesic midpoints in a `TauCeti.IsCATZeroSpace`;
  - the ordinary model of §1(a): the pairs (k, j) of naturals with k ≤ d and j < 2^k form a finite
    type with at most (d + 1)·2^d elements (`Finite.of_injective`, `Nat.card_le_card_of_injective`);
  - the ordinary form of §1(c): for F : ℕ → ℕ → K, K a linearly ordered additive commutative group,
    leaf bound b and node bound max(children) + s with s ≥ 0, F(k, j) ≤ b + (d − k)•s.

  No sorry'd data and no `set_option`.

## Final targets

The ids are those of C1. Each filed headline stays a final target as filed; definitions are those
of the filed sections. Library locators: Osc = lean/OAI/NumberTheory/EllipticRank/Oscillator,
RC = lean/OAI/NumberTheory/RankCircuits. Throughout, V is an object of an arena at topS and
D = Qbits_1200000.

1. **The maximum principle on a complete binary tree** (filed §1(a)–(d); 1.1; Osc/Cube/Fork.lean:
   ForkStd, ForkStd.model, Forks, Fork, pack, left, right, proj, eta, coords, forks_card,
   cube_budget, cube_mod, forks_small, forks_test, both_lt, base_lt; Osc/Cube/Flow.lean: Fork.bound,
   cube_bound; Osc/Cube/Slope.lean: Fork.drift, Fork.drift_tiny; RC/Leaf/Descent.lean:
   NSA.rankDescent, used).
   - Definition: Node(d) = ★ of the pairs (k, j) with k ≤ d and j < 2^k; root (0, 0); leaves at
     depth d; the children (k + 1, j) and (k + 1, j + 2^k) of an inner node; the internal maps from
     pairs to nodes and the child maps, which return the root on a leaf.
   - (a) Node(d) is nonempty and internally finite with |Node(d)|ₕ ≤ (d + 1)·2^d. For d ≤ D: d is
     moderate at topS, 2^d ≤ Q_1200000, and Node(d) is small at topS, hence testable.
   - Headline (b). For d ≤ D, a legal f : Node(d) → R_topS with f ≤ b on leaves and
     f(u) ≤ max(f(u′), f(u″)) at inner nodes has f ≤ b everywhere; likewise for legal families
     F : ℕˢ → ℕˢ → R_topS indexed by pairs.
   - (c) With a loss s ≥ 0 at each inner node: f(u) ≤ b + res(d)·s.
   - (d) Let g ≤ topS be a scale and d ≤ D moderate at g. If val f ≤ₐ 0 at g on leaves and
     val f(u) ≤ₐ val max(f(u′), f(u″)) at g at inner nodes, then val f ≤ₐ 0 at g everywhere.
2. **Comparison, uniqueness and the chosen value** (filed §2(a)–(c); 2.2; Osc/Clay/Horn.lean:
   Binary, Fired, used; Osc/Cube/Flow.lean: Fired.d_bound, bake, Fired.bake, bake_long, bake_const,
   bake_zero; Osc/Cube/Cut.lean: bake_nil).
   - Headline (a). For d ≤ D, iterated midpoints x of f and y of g at depth d (no legality of f, g)
     with d(f(j), g(j)) ≤ b for j < 2^d have d(x, y) ≤ b.
   - Headline (b). For d ≤ D every f has at most one iterated midpoint at depth d.
   - (c) μ_d(f) is the iterated midpoint when d ≤ D and one exists, and 0 otherwise; the five
     conventions as filed (μ_d = 0 for d > D, constants for d ≤ D, the zero family at every d,
     μ_0(f) = f(0)).
3. **The coding hypothesis; existence and legality** (filed §3(a)–(d); 2.3; Osc/Cube/Heat.lean:
   Oven, baked_family, legal_bake, bake_fired).
   - (a) Hypothesis (C) on V, as filed: for every probe I and legal f : I → Pt(V), an internal type
     T of the probes' level, a legal ρ : T → Pt(V) and internal β : T →ᵢ T →ᵢ T and ι : I →ᵢ T with
     ρ(β(x, y)) = seg(ρ(x), ρ(y), 1/2) and ρ∘ι = f.
   - Headline (b). Under (C), every legal f : I → ℕˢ → Pt(V) over a probe has a legal
     z : I → ℕˢ → Pt(V) with z(i, d) an iterated midpoint of f(i) at depth d for all i and d ≤ D.
   - Headline (c), (d). Under (C), for d ≤ D and legal f, μ_d(f) is the iterated midpoint, and μ_d(f)
     is legal in (d, f).
4. **Subtrees and subdivision** (filed §4(a)–(h); 2.4; Osc/Cube/Cut.lean: join_lt, Binary.trunk,
   Binary.branch, node, node_root, Binary.node, node_leaf, legal_node, node_binary, bake_cut,
   bake_append, bake_succ, bake_one; Osc/Cube/Worst.lean: bake_congr; Osc/Cube/Register.lean: lo,
   hi, lo_lt, hi_lt, lo_join, hi_join, bake_zip, bake_pad, bake_stutter).
   - ν_d(f; k, j) = μ_(d−k)(i ↦ f(j + 2^k·i)); (a)–(c) as filed, with no (C).
   - (d) Under (C), d ≤ D and f legal: ν_d(f; ·, ·) is a table of depth d, μ_d(f) =
     μ_k(j ↦ ν_d(f; k, j)) for k ≤ d, and ν is legal in (d, f, k, j).
   - Headline (e), subdivision. Under (C) and f legal: μ_(m+n)(f) = μ_m(j ↦ μ_n(i ↦ f(j + 2^m·i)))
     for m + n ≤ D; μ_(d+1)(f) = seg(μ_d(i ↦ f(2i)), μ_d(i ↦ f(2i + 1)), 1/2) for d + 1 ≤ D;
     μ_1(f) = seg(f(0), f(1), 1/2).
   - (f) Under (C), legal f, g that agree below 2^d have μ_d(f) = μ_d(g), for every d.
   - (g) The division equivalences, and (h) grouping of digits, as filed.
5. **The bound by the worst leaf; order, boxes and maps** (filed §5 opening, (a)–(d); 3.5;
   Osc/Cube/Worst.lean: cube_worst, worse_bake, worse_d, d_bake, worse_tail, worse_pair, bake_mono,
   bake_box, map_bake, spin_bake).
   - Opening, with no (C): for d ≤ D every legal h : ℕˢ → R_topS has a maximum on j < 2^d.
   - Headline (a). Under (C), for d ≤ D, legal f, g and legal c : Pt(V) × Pt(V) → R_topS with
     c(seg(x, y, 1/2), seg(z, w, 1/2)) ≤ max(c(x, z), c(y, w)), some j < 2^d has
     c(μ_d(f), μ_d(g)) ≤ c(f(j), g(j)).
   - (b) The instances for d, tail(·, ·, z) and −π(·, z), and the bound by b, as filed.
   - (c) Order for every d; boxes for d ≤ D. (d) Maps that commute with midpoints for d ≤ D;
     automorphisms for every d.
6. **The dyadic point of a segment** (filed §6(a), (b); 3.6; Osc/Wind/Dot.lean: bake_dot, with the
   private tip, hl, tip_succ, halve).
   - (a) τ_k = res((2^k)⁻¹) and seg(x, y, τ_k/2) = seg(seg(x, y, τ_k), x, 1/2).
   - Headline (b). For d ≤ D and f with f(0) = y and f(j) = x for 0 < j < 2^d, μ_d(f) =
     seg(x, y, τ_d). Neither (C) nor legality of f is asked.
7. **Midpoint updates and the coat of a horn** (filed §7 opening, (a)–(f); 4.7; Osc/Cube/Time.lean:
   fall_total, breaths_mod, update, legal_update, update_d, update_congr, update_map, coat_of,
   act_coat, act_voice; Osc/Clay/Horn.lean and Osc/Clay/Knob.lean for the horn, used).
   - upd_d(f, x) = μ_d(j ↦ x + f(j)); the two bounds on the rounds, with no (C).
   - Under (C): (a) legality in (d, f, x); headline (b), nonexpansion
     d(upd_d(f, x), upd_d(g, y)) ≤ d(x, y) for d ≤ D and legal f, g that agree below 2^d; (c) equal
     leaves and automorphisms.
   - Headline (d). For a horn and a sheet s, a legal t with t(0) = 0 and
     t(i + 1) = upd_D(j ↦ chip(stripe(s, i, j)), t(i)) for i < rounds has coat(s) = t(rounds).
   - (e) act(p)(coat(s)) = coat(p_*s); (f) act(p)(voice(f)) = voice(p_*f), for p ∈ Perm(Ear(E)).
8. **Chip scores and partial coats** (filed §8, definitions and (a)–(d); 4.8; Osc/Cube/Score.lean:
   Score, sheet, stripe_sheet, run, legal_run, runs, run_act, run_congr; Osc/Cube/Overture.lean:
   Tune, finale, tagSheet, run_finale, bake_stamp, wiped, coat_wiped, sign, voice_sign, muted,
   chip_muted).
   - Headline (a). Under (C), coat_0(s) = 0 and coat_(i+1)(s) = upd_D(j ↦ chip(s(i, j)), coat_i(s))
     for i < rounds.
   - (b) Under (C), automorphisms carry partial coats along chip scores whose chips correspond for
     i < n ≤ rounds and j < 2^D.
   - Headline (c). Under (C), for n < rounds and d ≤ D: coat_(n+1)(s[n; d, t]) =
     upd_d(j ↦ chip(t(j)), coat_n(s)), and the form with a legal f agreeing with the chips below 2^d.
   - (d) The blank sheet has coat 0 under (C); without (C), the voice of a pair and the blank chip.

**General final targets** (written here, beside the filed ones):

- **G1, the mean of the leaves** (general form of filed §§1(b), 2(a) and 5(a), (b); new clauses
  1.1(e) and 3.5(e)). The filing bounds by the worst leaf; the manuscript's comparison of two
  evaluations (Definition 4.48 and its discussion, p. 177) averages over a random path. Both
  forms hold, and the mean form is the stronger.
  - (a) *Mean value principle on the tree.* Let d ≤ D and F : ℕˢ → ℕˢ → R_topS be legal with
    F(k, j) ≤ (F(k + 1, j) + F(k + 1, j + 2^k))/2 for k < d and j < 2^k. Then
    F(0, 0) ≤ avg_(j<2^d) F(d, j), the uniform residue average over [2^d]
    (HyperfiniteLengthCategoriesPartII 4.12(d)). With equality at every inner node, equality holds.
    With a loss s ≥ 0 at each inner node, F(0, 0) ≤ avg_(j<2^d) F(d, j) + res(d)·s.
  - (b) *Jensen for iterated midpoints.* Under the hypotheses of filed §5(a) with
    c(seg(x, y, 1/2), seg(z, w, 1/2)) ≤ (c(x, z) + c(y, w))/2 in place of the max:
    c(μ_d(f), μ_d(g)) ≤ avg_(j<2^d) c(f(j), g(j)). Instances, from the inequalities of
    HyperfiniteLengthCategoriesPartVI 2.6(d), 2.7(a), (b) at t = 1/2: d, d², tail(·, ·, z),
    owe(·, ·, z) and d₁ of the pair; −π(·, z) and d(·, z)² of one family; and the identity
    tr(μ_d(f)) = avg_(j<2^d) tr(f(j)) (2.5(c), with (a) for tr and −tr).
  - Route for (a): with k′ = min(k, d), A(k) = avg_(j<2^k′) F(k′, j) is legal in k (min is internal,
    [2^k′] is a light set as 2^k′ ≤ 2^d is moderate, and sums over light sets are legal in all
    arguments, 4.12(a), (b)). For k < d, splitting [2^(k+1)] into [2^k] and its shift by 2^k
    (4.12(c)) gives A(k + 1) = avg_(j<2^k) (F(k + 1, j) + F(k + 1, j + 2^k))/2 ≥ A(k). As d is
    moderate (§1(a)), 4.13(e) gives A(0) ≤ A(d). Since an average is at most the largest value, (a) implies the
    bound of filed §1(b) at the root.
- **G2, any scale and any depth bound** (general form of filed §§1–6 and 7(a)–(c); one Conventions
  clause). Let G be any scale and D′ ∈ ℕˢ with 2^(D′) moderate at G. For an object V of an arena at
  G, read SRS III 6.14(a), hypothesis (C) and the definitions of §§1–7 at G, with D′ in place of
  D and g ≤ G in §1(d). Then the filed statements of §§1–6 and 7(a)–(c) hold as stated, with the
  same routes. The routes use only that (D′ + 1)·2^(D′) is moderate at G, that G is below the
  horizon (HLC II 1.2(b)), and the suppliers at a general scale (HLC VI 2.5–2.7, RSI III 1.7(c),
  SRS IV 2.4(f)). The filed forms are G = topS and D′ = D. §§7(d)–(f) and 8 stay at topS, D and
  rounds, because horns are SRS III's objects at those sizes.
- **G3, iterated midpoints in a real CAT(0) space** (real counterpart of filed §§2(a), (b) and of
  G1; section 0.10, fallback 2.2(d)). Let X be a pseudometric space with `TauCeti.IsCATZeroSpace X`
  and d ∈ ℕ. A table of depth d for f : ℕ → X is t : ℕ → ℕ → X with t(d, j) = f(j) for j < 2^d
  and, for k < d and j < 2^k, t(k, j) = γ(1/2) for some γ with
  `TauCeti.IsGeodesicSegment` γ (t(k + 1, j)) (t(k + 1, j + 2^k)).
  - (i) For tables t of f and s of g: dist(t(0, 0), s(0, 0)) ≤ 2^(−d)·Σ_(j<2^d) dist(f(j), g(j)).
  - (ii) Hence two tables for one f have roots at distance 0, and equal roots if X is a metric space.
  - (iii) Every f has a table (`TauCeti.IsGeodesicSpace.exists_isGeodesicSegment`, recursion).
  - Route: Busemann convexity `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` at t = 1/2 at
    every node, and the same splitting of finite sums as G1. No such statement is in the libraries
    or the roadmaps (report).
- **G4, translated leaves and maps along one table** (the rule filed in §9(a), given a section;
  new clauses 3.5(f) and 4.7(g)).
  - (o) If t is a table for f at depth d and p : Pt(V) → Pt(V) is legal and commutes with seg(·, ·, 1/2)
    at the two children of every inner node of t, then p∘t is a table for p∘f, with root p(t(0, 0)).
    Filed §5(d) is the case where p commutes with every midpoint.
  - (a) Let (u, v) be an opposite pair of points of V (SmoothedRampStatesPartIV 1.2), d ≤ D, and t a
    table for f at depth d with every f(j), j < 2^d, of width 0. Then every entry of t has width 0,
    and (k, j) ↦ t(k, j) + u is a table for j ↦ f(j) + u.
  - (b) Under (C), for legal f with leaves of width 0: μ_d(j ↦ f(j) + u) = μ_d(f) + u, and
    upd_d(f, x + u) = upd_d(f, x) + u for every x of width 0.
  - Route: the width W(z) = −π(z, u) − π(z, v) is ≥ 0 (SRS IV 1.2(a)) and satisfies
    W(seg(a, b, 1/2)) ≤ (W(a) + W(b))/2 (HLC VI 2.6(d)); filed §1(b) for (k, j) ↦ W(t(k, j)) gives
    width 0 at every node. Then seg(a + u, b + u, 1/2) = seg(a, b, 1/2) + u for a, b of width 0
    (SRS IV 1.2(b), (g)), so (o) applies; §§2(c), 3(c) give (b), with
    (x + u) + f(j) = (x + f(j)) + u (SRS IV 1.2(c), (e)) and filed §4(f) for the update.

## Suppliers

None of the family suppliers is on main. Each id was read where it stands (report, "Supplier ids").

| Supplier | Status | Filed citation → id |
| --- | --- | --- |
| HyperfiniteLengthCategories (HLC I) | accepted board design; ORDER 530 | §5 → 2.5; §6 → 3.6; §7(a), (b) → 3.7(a), (b); §8, 8(b), (c) → 3.8, 3.8(b), (c); §9(b), (d) → 4.9(b), (d); §10(b) → 4.10(b); §11(a), (b) → 4.11(a), (b) |
| HyperfiniteLengthCategoriesPartII (HLC II) | accepted board design; ORDER 528 | §1(a) → 1.1(a); §2(a), (b), (d) → 1.2(a), (b), (d); §6(a), (b) → 2.6(a), (b); §7(b)–(d) → 2.7(b)–(d); §8(e) → 3.8(e); §13(e) → 4.13(e); §14(b), (c), (f) → 5.14(b), (c), (f); for G1, 4.12(b)–(d) |
| HyperfiniteLengthCategoriesPartVI (HLC VI) | accepted board design; ORDER 534 | §1 → 1.1; §2 → 1.2; §5(a), (b), (d), (f) → 2.5(a), (b), (d), (f); §6(c), (d) → 2.6(c), (d); §7(a) → 2.7(a); §13(b) → 4.13(b); for G1, 2.5(c), 2.7(b) |
| RestrictionToSynchronizedIntervals (RSI I) | board package, open PR #9486; ORDER 644 | §2(b), (c) → 1.2(b), (c) |
| RestrictionToSynchronizedIntervalsPartII (RSI II) | board package; ORDER 656 | §2 → 1.2 (topS = QS_1260000) |
| RestrictionToSynchronizedIntervalsPartIII (RSI III) | board package, open PR; ORDER 658 | §7(c) → 1.7(c) |
| SmoothedRampStates (SRS I, base) | design #48013 held; triage brief; not in ORDER | §5, 5(c), (d) → 2.5, 2.5(c), (d); §6 → 2.6; §11(b) → the closing section 11 |
| SmoothedRampStatesPartIII (SRS III) | design #48055 held; triage brief; not in ORDER | §7 → 3.7 (Ear(E)); §13(b), (c) → 6.13(b), (c); §14(a), (c), (d) and its Check → 6.14(a), (c), (d) and its Check; §16(b) → its Relation to the manuscript |
| SmoothedRampStatesPartIV (SRS IV) | design #48071 available; triage brief; not in ORDER | §2 (Definitions) → 1.2 (Definitions); §4(f) → 2.4(f); for G4, 1.2(a)–(c), (e), (g) |
| CATZeroSpaces | on main | §§1.1, 2.1 (CN inequality, Busemann convexity), compared; §3.4 compared (C4) |

The filing's Mathlib and Tau Ceti declarations exist at the pins, at the files and lines it gives
(report, table):

- **Mathlib:** `BinaryTree` and `BinaryTree.numLeaves_eq_numNodes_succ` (Data/Tree/Basic.lean),
  `Finite.of_injective` (Data/Fintype/EquivFin.lean), `Nat.card_le_card_of_injective`
  (SetTheory/Cardinal/Finite.lean), `finProdFinEquiv` and `Nat.divModEquiv`
  (Logic/Equiv/Fin/Basic.lean), `ConvexOn.exists_ge_of_centerMass` (Analysis/Convex/Jensen.lean).
- **Tau Ceti:** `TauCeti.IsCATZeroSpace` (Topology/MetricSpace/CATZero.lean),
  `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (Topology/MetricSpace/CATZero/Geodesic.lean).
- **For G1–G3 and C4:** Mathlib `ConvexOn.map_sum_le`, `ConvexOn.map_centerMass_le`,
  `dist_midpoint_midpoint_le`; Tau Ceti `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`,
  `TauCeti.IsGeodesicSpace.exists_isGeodesicSegment`,
  `TauCeti.IsGeodesicSegment.dist_eq_zero_of_isCATZeroSpace`,
  `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`.

**Additions.** The filing asks no supplier for an addition. Every object it lists as owned elsewhere
was found where it says, with the content it cites (report). G1–G4 are stated here, not as
additions.

## Consumers

- **SmoothedRampStatesPartVI** (#47626): §1 (its opening, (a), (c), (d)), §2(c), §3(a), §4 (its
  opening, (a), (b), (d), (e), (g), (h)), §5(b), §7 (its opening, (b)) and §9(b), for its binary
  forest on Node(Qbits_933), the distance from an ε-minimiser to the table of iterated midpoints,
  and joint midpoint updates.
- **Later parts, per filed §9(a)** (no filed target yet):
  - smoothing on a fixed schedule: §§2(c), 3(d), 4(e), (f), 6(b);
  - entropy and rays: §§2(c), 4, 5(a), (b), 7, 8(a), and the rule for translated leaves (G4);
  - the construction of a horn (the collection's Osc/Gaze files, a future consumer of SRS III
    6.14–6.15 too): §2(c), to identify roots of tables with the same leaves when verifying (H11);
  - the simultaneous choice of channels: §§7, 8, with §§7(c), 8(a), (b) under (C).
- End goals, through the family: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, stated given
  named inputs.
- Possible general consumers: G1 and G3, for barycentric constructions on dyadic trees in CAT(0)
  spaces and in pair-law cones.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math, commit 25d68c0,
  file paper.pdf. Apache-2.0, author-page, certified; recorded in `sources.toml`. Printed pages
  equal page positions (running heads read). Compared only (filed §9(b)):
  - Theorem 3.50, p. 72 (named inside the first comparison);
  - Theorem 4.45, part 3 "Presentations and invariance", pp. 172–173;
  - Definition 4.48 and the comparison of two evaluations along a random path, p. 177;
  - the paragraph on a law of perpendicular states translated in the apartment, p. 180;
  - Definitions 4.53 and 4.55 and the paragraph "Updating the spectator", p. 181;
  - Definitions 4.58 and 4.59, p. 188.
- **OAI26lib.** The formal library in the same repository, folder lean/OAI/NumberTheory, commit
  25d68c0. Apache-2.0, author-page, certified; keyed by EllipticRank/Oscillator/Cube/Worst.lean.
  - Restated files (Oscillator): Cube/Fork, Cube/Flow, Cube/Slope, Cube/Heat, Cube/Cut,
    Cube/Worst, Wind/Dot, Cube/Register, Cube/Time, Cube/Score, Cube/Overture.
  - Used: Oscillator Clay/Horn, Clay/Knob; RankCircuits Leaf/Descent.
  - All fourteen were read through the sources service. None contains `sorry`, `axiom`, `admit` or
    `native_decide`. Each has the same blob at 25d68c0 and at the repository's head 0364b3e (the
    December 25 update). The filing's line locators agree with the declarations (report). Cite
    them by path and declaration name.
- No other paper or book is needed. Every text is readable, so no reference is requested.

## Risks

- **R1, the operator's hold on the family.** The designs of SRS I (#48013), SRS II (#48015) and
  SRS III (#48055) are held while the family is re-planned onto the collection's December 25 proof
  for abelian varieties over number fields. This part follows the December 19 manuscript. Its
  library files are unchanged at the December 25 head, but its design job will likely be held in
  the same way. The ids of the held suppliers are those of their triage briefs only.
- **R2, board-only suppliers.** HLC I, II and VI are accepted board designs; RSI I–III are board
  packages (RSI I and III with open pull requests); SRS I, III and IV are triage briefs or designs.
  Only CATZeroSpaces is on main. Cite the board-only suppliers by their design ids, unsigned on
  Needs lines until they have content pull requests, as the family does.
- **R3, hypothesis (C).** Existence (§3), the rules of §§4(d)–(h), 5 and the coat sections need
  (C). The filing proves (C) only in the degenerate case m(V) = 0 (Check of §3). The collection
  carries (C) downstream as an instance argument (for example in Oscillator/Gaze/Hush.lean); this
  triage found no instance of it in the files read. The design states (C) as a hypothesis and does
  not try to prove it; whoever later proves it for the arenas of the construction will discharge
  every conditional clause here.
- **R4, `Suggested.lean`.** The internal headlines are not statable at the pins (C7). The
  acceptance test covers G3(i) and the ordinary forms of §1(a), (c) only.
- **R5, vocabulary.** μ, ν, D, c, s, node, table, update and score collide inside this part and with
  other roadmaps (C5).
- **R6, sources.** The manuscript and the library are machine-written and unrefereed. Every
  statement is restated and checked here (report). The manuscript's statements have no status.
- No foundation lies far above the library. The ordinary content needs finite sums, binary
  digits and the CAT(0) API of Tau Ceti. The internal content is transfer along the family's
  framework.
