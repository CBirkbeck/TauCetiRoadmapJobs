Verdict: part-ii
Name: FrobeniusShearsOnGridsPartV
Base: FrobeniusShearsOnGrids
Owner: none

# Frobenius shears on grids, Part V: a port of 2r_E + 1 points placed with a reserve among the active markers, the extensions of vectors and invertible matrices from it, near-standard matrices and their moves, the cone of positive forms on the port, and integer columns that track real directions under moves and under the retreat in the clock

Filed as board issue #47241. The filed text (`packages/FrobeniusShearsOnGridsPartV/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C9 and to the general targets G1–G3 below. The report
(`reports/TARGET-FrobeniusShearsOnGridsPartV.md`) records the searches, the locator checks and the
item-by-item checks of the filed routes. The filed routes check out: no filed statement is false as
written, and every supplier clause a route uses is stated where the filing cites it.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | FrobeniusShearsOnGrids | target #46661; triage brief on board main (`design`); DESIGN #48003 blocked |
| II | FrobeniusShearsOnGridsPartII | target #46788; triage brief on board main (`part-ii`); DESIGN #48014 blocked |
| III | FrobeniusShearsOnGridsPartIII | target #46995; triage brief on board main (`part-ii`); DESIGN #48044 blocked |
| IV | FrobeniusShearsOnGridsPartIV | target #47125, submitted; its triage (`part-ii`) is written and not yet on board main; it cites nothing of this part |
| V | this roadmap | target #47241 |
| VI | FrobeniusShearsOnGridsPartVI | target #47367, claimed; no triage file; cites this part by item (Consumers) |

**Why `part-ii`.** This entry is the fifth part of the six-part roadmap FrobeniusShearsOnGrids and
continues it in its own direction. Everything it builds rests on Part I:
- the identity off a set, orthogonal elements and dilations (Part I 1.1);
- the active markers A(k), the last active marker λ(k) and the budget (Part I 1.2);
- "most tiles", the matrix Φ(s, b) of a move in tile coordinates and realization (Part I 1.3);
- the move F_a following a marker change (Part I 1.4(a));
- embeddings with a reserve with fill, comp, ext, fee and lift (Part I 2.5);
- the internal cone P(I)ˢ with its flats, distance and geodesics (Part I 2.6).

It installs Part I's compensated extension at a concrete placement among the active markers, and
turns Part I's realization of marker changes into the transport of integer columns. Part VI (#47367)
consumes the poles, families of poles and integer combinations defined here. The briefs of Parts
I–IV ask that Parts II–VI be triaged `part-ii` with Base FrobeniusShearsOnGrids (family convention:
every later part's Base is Part I).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti (report).
- *No other filing restates the five files* (RankCircuits/Freeze/{Port, Harbor, Column, Retreat,
  Flash}). Among the open board issues, #47241 alone names Port.lean, Harbor.lean, Column.lean and
  Retreat.lean. The Port.lean of #46544 is ShaFiniteness/Op/Port and that of #45379 is Axis/Port,
  other files. Part VI (#47367) names Freeze/Flash only among the files "cited as support through
  the entries that restate them". No roadmap on main or at an open head names the five files, this
  roadmap, "compensated extension", "integer columns", or the tracking relation.
- *Neighbours, not overlaps.*
  - Part I owns the compensated extension of a finite embedding with a reserve, the realization
    relation, the move F_a and the internal cone (its 1.3, 1.4(a), 2.5, 2.6). Layers 1–4 here transfer
    them at one placement and restate no clause.
  - GeometryOfPositiveForms (brief on board main; DESIGN #47315) owns the cone P(n) with (N1), (K2),
    flats, d, c_t and near-standard points of nonstandard extensions (its §1). Layer 4 here reads them
    on the port. That brief already lists this part as a consumer of §1 and (K2).
  - SimultaneousTranslatedFlagsPartII (brief on board main; DESIGN #47953) owns the frames, π_a, good_a,
    u_a, wide and plumb (its 1.2, 1.4). SimultaneousTranslatedFlagsPartIII (brief on board main;
    DESIGN #47982) owns I_E and K_col (its 1.1, 2.4(e)). Layers 5–7 here use them and restate nothing.
  - Part VI owns the insertion matrix and the readouts that use the poles of this part.
    SimultaneousTranslatedFlagsPartV 1.5 has an unrelated "direction" (an integer vector on I_E);
    Part VI's filing already tells the two apart.
- *Libraries.*
  - Mathlib has the units topology with its closed embedding (`Units.embedProduct`,
    `Units.isClosedEmbedding_embedProduct`), the compactness of the units of a compact submonoid
    (`Submonoid.units_isCompact`), proper spaces, transposition in GL
    (`Matrix.GeneralLinearGroup.transposeMulEquiv`) and floors.
  - Tau Ceti has the following:
    - diagonal elements `TauCeti.diagGL`;
    - simultaneous diagonalisation by congruence (`Matrix.PosDef.exists_simultaneous_diagonal_real`);
    - the affine-invariant distance (`Matrix.riemDist`);
    - equal Gram matrices up to a unitary factor (`TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul`);
    - the polar decomposition (`Matrix.GeneralLinearGroup.existsUnique_posDef_mul_unitary`);
    - the Cartan homeomorphism (`Matrix.GeneralLinearGroup.cartanHomeomorph`);
    - compactness of the unitary group (`TauCeti.Matrix.isCompact_unitaryGroup`);
    - the continuous Cholesky factor (`TauCeti.continuous_cholesky`), with its proper reconstruction
      (`TauCeti.isProperMap_choleskyReconstruction`).
  - Neither library has the general statement (4.9) with two compact sets, nor the properness of
    h ↦ h·hᴴ on GL_n (G1). Neither has anything internal.
  - The Tau Ceti declaration exists_isCompact_superset_of_bounded_entries that the filing names
    for the instance of (4.9) is not in the pinned Tau Ceti; the filing says it came from a newer
    copy. It is not cited (C6).

## Corrections and conventions (binding)

- **C1 — ids and layers.** Part VI cites this part by item number (filed "(k.m)"): (5.1), (6.3) and
  (7.3), and the word "direction" of (5.1). So filed item (k.m) is section `### k.m`, and no filed
  item is renumbered. This is the convention of Part IV's brief.
  - One layer per filed section, k = 1, …, 7, named by its mathematics, for example:
    - Layer 1, "A port placed with a reserve among the active markers" (1.1–1.11);
    - Layer 2, "Vectors and invertible matrices extended from the port" (2.1–2.8);
    - Layer 3, "Near-standard matrices on the port and the moves that follow them" (3.1–3.6);
    - Layer 4, "The cone of positive definite forms on the port" (4.1–4.10);
    - Layer 5, "Integer columns at the tiles that track real directions" (5.1–5.14);
    - Layer 6, "Accuracy over the clock and the retreat" (6.1–6.11);
    - Layer 7, "Directions installed from the port" (7.1–7.12).

    The major id is the layer and equals the filed section.
  - Definition items are sections too (1.1–1.4, 1.7, 2.1, 3.1, 3.2, 4.1, 5.1–5.5, 6.1–6.3, 7.1–7.3).
    Part VI cites them one by one. The Check of filed §1 stays with 1.6, the Check of filed §7 with
    7.12.
  - Filed §8 becomes the section "Relation to the manuscript" after Layer 7, with its items (1)–(5);
    say there that it is filed §8. Nobody cites it by id.
  - New items take the next free number of their section: G1 is 4.10, G2 is 5.13, G3 is 5.14.
  - The Conventions carry, once, the sentence "filed item (k.m) is section k.m; filed §k is Layer k",
    and say that the family writes "Part I §n(x)" for clause (x) of the section of Part I with minor
    id n.
  - Dependencies, all respected by the filed order:
    - Layer 1 needs only suppliers. Layer 2 needs Layer 1, and Layer 3 needs Layers 1–2.
    - Layer 4 needs 1.1 and 3.1 (near-standard, used in 4.7, 4.8).
    - Layer 5 needs only suppliers. Layer 6 needs Layer 5 and 1.7 (α, for ε_i).
    - Layer 7 needs Layers 1–3 and 5–6, and the form q of 4.1 for 7.8.

    Keep the order.
- **C2 — supplier ids.** The filing cites its suppliers in the family's §k numbering. Translate each
  citation once, to the ids of the Suppliers table. Every cited id exists there with the content the
  filed routes use (report). Three notes:
  - "GPF I §1(b)–(d)" and its conventions (N1), (K2), p∘g, E(a), F(g, a), d and c_t are frozen as
    filed by that roadmap's brief (its C1). Cite them by those labels.
  - GeometryOfPositiveForms §1 is stated for any nonstandard extension in the sense of
    NonstandardExtensionsAndTransfer §1.14. The filing reads it "in the collection's extension (HLC I
    §4)". GeometryOfPositiveForms' brief (its C5) says how. HyperfiniteLengthCategories 2.4(e) makes
    the collection's bounded universe an elementary substructure of the full ultrapower, and
    NonstandardExtensionsAndTransfer §1.14(d) makes such a substructure a nonstandard extension.
    Cite both once, in the Conventions, where *A and "near-standard" are fixed, and add them to the
    needs of 3.1 and 4.1.
  - The filed Notation takes ℝˢ, ℤˢ, ℕˢ and [n] from HyperfiniteLengthCategories §§5–7, but the
    standard internal types αˢ and ★n are that roadmap's 2.4. Add HyperfiniteLengthCategories 2.4 to
    the needs of 1.1, as Part I's brief does (its C2).
- **C3 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once and mention the filed letter. They keep the names
  that Part VI cites in the sense used here: pole, direction, family of poles Γ, Γ·n, beam, tracks,
  ready, aimed, ε_i, flash, install.
  - To be renamed:
    - *M, b*: the naturals M, b of 1.2–1.3 (the size of {0, …, M − 1} and of the reserve), against the
      topological monoid M of 4.9 and the tiles b of Layers 5–6. Rename the reserve size and the
      monoid.
    - *p*: the placements p_k (1.6–1.7), against the forms p, p′ ∈ 𝒫 and the value p(x) (Layer 4).
      Rename the placements.
    - *s*: a move (Layers 5–6), against the section s : 𝒫 → HGL(★Port, ℝ) of 4.8 (the Lean's
      scout). Rename the section.
    - *I*: the identity form of Layer 4, against the internal type I of 2.7 and I_E. Write the
      identity form as 1, or as I_Port.
    - *d*: the vectors d: ★Port →ᵢ ℝˢ (2.8, 4.3–4.6), against the distance d and *d of
      GeometryOfPositiveForms. Rename the vectors.
    - *n*: the integer vector n: I_E →ᵢ ℤˢ of 7.3, against the finite set n of 4.9 and of Part I 2.5.
      Keep the operation Γ·(·), which Part VI cites, and rename the vector.
    - *slack(t)* (6.1), against Slack_i of HyperfiniteLengthCategoriesPartII 5.14(d). Keep slack(t)
      with one sentence, or rename it.
    - *m*: the size m = Q_500^1000 and the homomorphism m : HGL(I, R) → HMatrix(I, I, R). As in Part
      I's brief (its C3), keep m for the size and write the homomorphism with the symbol
      SimultaneousTranslatedFlags' design uses.
  - Kept, with one Conventions sentence each:
    - *D* = {0, …, r − 1} (SimultaneousTranslatedFlagsPartIII 1.1), not the master pair D of Part III
      3.5;
    - *E*: the environment, against the diagonal exponential E(x);
    - *v*: a direction, against the value v(i), v(G);
    - *u*: the earlier time, against u_a of SimultaneousTranslatedFlagsPartII 1.2;
    - *κ* = QN_451, not κ_l of SimultaneousTranslatedFlagsPartIII 2.4;
    - *ε_i* (6.3), not ε_m of SimultaneousTranslatedFlagsPartII 1.2(c);
    - *c*: the casts, against the geodesic c_t and the bound c in the route of 1.6.
  - Words that clash, kept as filed:
    - *port* (1.1), not the port of FrobeniusShearsOnGridsPartII 3.6(b), as filed;
    - *pole* (5.1), not a bound on pole(f) (InternalWeakCurves) nor the poles of sections on a grid
      (LiftedTorsionGridInterpolation);
    - *direction* (5.1), not the integer direction of SimultaneousTranslatedFlagsPartV 1.5;
    - *tracks* (5.5), not the relation "a tracks b" of MinimalCostLiftsPartII;
    - *ready* (6.3), not the ready families of bars of MinimalCostLifts;
    - *zone* (1.7);
    - *reserve*, in Part I's sense (its 2.5);
    - *Harbor*: the filing writes the Lean's Harbor as 𝒫, and harbour primes are Part IV's 1.6;
    - *wick*: the filing writes the Lean's wick as λ(k), and the wick ratio is
      RestrictionToSynchronizedIntervalsPartII 3.9(b).

    The Lean's other names (berth, lights, pilot, balance, fair, glow, shine, swing, snap, arrive,
    inlet, cross, scout, view, sight, beacon, pad) appear only in locators. *swing* is also a map
    of FrobeniusShearsOnGridsPartII 3.6.
- **C4 — the form of the definitions; choice-free where the routes allow.**
  - install_k, bal_k and hoist_k (2.1) are transfers of Part I 2.5's fill(·, 0), comp and lift at
    the placement. dil is Part I 1.1(c)'s, and E(x) is the transfer of `TauCeti.diagGL` at the units
    exp(x_i). The identity dil(y) = E(y/2) of 2.5 is then Part I's definition, unfolded; say so once,
    as filed. gᵀ is the transfer of the transpose in GL (Mathlib
    `Matrix.GeneralLinearGroup.transposeMulEquiv`, read back from the opposite group), so the first
    claim of 2.7 is a definition.
  - *The placement map (1.6).* The filed route constructs p_k as the transfer of
    k ↦ std(m_ℕ, bank, min(k, κ)). Define p_k so, after proving 2r + bank + κ < m_ℕ and bank > 0. Then
    1.6 states that it satisfies Layout, and no choice enters the definition. §§1–7 use p_k only
    through Layout, as filed.
  - *The section of 4.8.* The collection fixes an arbitrary choice. The design may take the transfer
    of a continuous section instead, and should: the positive square root P ↦ √P (Mathlib `CFC.sqrt`,
    symmetric, so √P·√Pᵀ = P), or the Cholesky factor (`TauCeti.continuous_cholesky`,
    `TauCeti.cholesky_mul_transpose`, through `Fintype.equivFin`). Then "near-standard p gives
    near-standard s(p)" is also GeometryOfPositiveForms §1(b) directly. Keep the filed statement.
  - *𝒫 in two readings.* The filed preamble of §4 identifies *P(Port), the collection's carrier, with
    Part I 2.6(a)'s P(★Port)ˢ on the constant internal type ★Port. This is an argument, not a
    definition. State it as the first statement of section 4.1, before q, with the filed route
    (HyperfiniteLengthCategories 2.4(c), (d), 2.5(e), 3.7(d)). The routes of 4.3, 4.5 and 4.6 then
    cite it for Part I 2.6(b4)–(b6) and the Remark.
  - *The generality of Layer 4.* Nothing in the routes of 4.2–4.8 uses the shape of Port. State
    Layer 4 for an arbitrary finite type n with decidable equality, writing 𝒫_n = *P(n), and record
    n = Port as the instance used by Layer 7. The ids do not change.
- **C5 — routes.** The filed routes are correct (report). Two notes:
  - 4.7 may be proved from G1(iii) directly. If q(g) is near P ∈ P(n), choose a compact
    neighbourhood V of P inside P(n), which is open in the symmetric matrices. Then q(g) ∈ *V, so g
    lies in the extension of the compact set {h : h·hᵀ ∈ V}, and GeometryOfPositiveForms §1(c)
    applies. The filed route, by the two traces and 4.9, also works; keep 4.9 either way, a filed
    general statement.
  - The Check of filed §7 (now in 7.12) needs t − u finite, as filed, and uses
    GeometryOfPositiveForms §1(d)(ii) and (b) for the one-variable continuous map
    s ↦ dil(s·y′), with y′ the standard indicator of the points i₁. Write it so; §1(b) is stated for
    one and two arguments.
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page. Printed pages equal page
    positions in this file.
    - Definition 4.72 (p. 207).
    - Section 4.7.2.2 (p. 216), including the passage on rotations and the common lift.
    - Section 4.7.2.11 (from p. 245), with Definition 4.93 (p. 246) and its instance (p. 247).
    - Section 4.7.2.12 (p. 250).
    - Definition 4.120 and Theorem 4.121 (p. 286), and its clauses (1), (2) (p. 287).
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap.
    Cite OAI26lib by folder, file and declaration name in plain type:
    - Port: Wing, Port, PortI, stern, stdBerth, stdBerth_support, bankCount, retireMax, HBerth,
      Layout, berthMap, berth, zone, slot, active, last, slot_active, slot_zone, zone_live, last_spec,
      zone_card, zone_small, install, balance, hoist and their laws, flipG, cabin, Fair, Fair.inv,
      Fair.mul, Fair.frob, Fair.logdet, Fair.low, Fair.hoist, sail, realizes_sail.
    - Harbor: zone_pool, last_wick, flipG_entry, fixedOff_hoist, fixedOff_pool, turn_iff_flip,
      turn_hoist, dil_eq_eLine, hoist_dil, balance_total, Harbor, arrive, inlet, cross, arrive_dil,
      inlet_zero, exists_pair, arrive_turn, arrive_dist, arrive_cross, fair_of_ns, scout, scout_spec,
      scout_fair, total_light_bound, balance_cost.
    - Column: Pole, Glow, shine, beam, pullPole, snap, snap_error, Tracks with Tracks.all, .zero,
      .add, .smul, .pull, swing, swing_sub.
    - Retreat: slack, slack_range, slack_retreat, Aimed, aimed_snap, Aimed.tracks, tracks_snap,
      accurate_follow, retreat, retreat_good, Aimed.retreater, Gamma, beacon, beacon_norm, Ready,
      exists_ready, Ready.tracks, Ready.retreat_exists.
    - Flash: pad and its laws, swing_wide, flash and its laws, lit, flash_lit, view, swing_flash,
      sight, view_sq, Tracks.sail, tracePole, tracePole_single, starPixel, pixelVector, stdLight,
      stdLight_bound, Ready.trace_tracks.
    - The instance of 4.9: SPD/Topology, compact_frame_box.
  - Five cited declarations are `private`: room, Fits, available and fits in Port (behind 1.6), and
    retire in Harbor (behind 1.11). Say so where they are cited.
  - Do not cite the Tau Ceti declaration exists_isCompact_superset_of_bounded_entries: it is not
    at the pin. 4.9 is stated and proved here.
- **C7 — the comparison with the manuscript.** Filed §8 checks out against M1 (report):
  - (1) reads Definition 4.72: steps retire the distinguished axis, from the last coordinate
    backwards, and the others are live.
  - (2) reads Section 4.7.2.2: a determinant-one h trivial off the live coordinates with hhᵀ the
    parameter, and the reduction of a pair by a common lift to the identity and a diagonal matrix,
    rotations fixing the nodes.
  - (3) reads Section 4.7.2.12: the compensation spread equally over W orthogonal live directions,
    with sum 4(z − z′)²/(9W).
  - (4) reads Theorem 4.121(1), (2): simultaneous diagonalisation of the row forms and of the marker
    forms, squared distance as a sum of squared relative logarithms with weight 1/2 on the marker
    part, and the midpoint by averaging logarithms.
  - (5) reads Definition 4.93 with its instance: rounding K_*²·fᵀx, normalized error O(√m/K_*²).

  It stays a comparison in the author's words, introduced by "the manuscript states", with no
  status. It translates Part I's "§7(3)" to Part I's Relation item (3).
- **C8 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1", as filed, and the six headlines are T1. 4.9 is T1 in
    general (the collection proves its matrix instance). G1–G3 are argued here, T1.
  - The six headlines need the internal universe, the rack, the frames and the moves, which are
    roadmap definitions far from simple, so they stay in the README. Say so in "How to read the build".
  - `Suggested.lean` states three statements, each statable at the pins with Mathlib (and Tau Ceti
    where named) and simple definitions, with no sorry'd data:
    - 4.9 for a T1 topological monoid with continuous multiplication and compact sets K, L, with the
      set of units as `{u : Mˣ | (u : M) ∈ K ∧ ((u⁻¹ : Mˣ) : M) ∈ L}`;
    - G1 over `RCLike`, with `GL n 𝕜`, `Matrix.PosDef`, `Matrix.unitaryGroup` and `IsCompact` in the
      units topology;
    - G3 over ℝ with `Int.floor`, entrywise.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, transfer, index data, ℝˢ and its functions (HyperfiniteLengthCategories);
    orders of magnitude, scales, Q_i and QN_i (HyperfiniteLengthCategoriesPartII);
  - internal matrices, the named sizes, the rack, Marker, Bit, Col, Tile and moves
    (RestrictionToSynchronizedIntervalsPartII);
  - internal norms, moderate elements and closeness (SimultaneousTranslatedFlags 2.10, 2.11);
  - the frames, π_a, good_a, u_a, the clock bound, wide and plumb (SimultaneousTranslatedFlagsPartII
    1.2–1.4); I_E and K_col (SimultaneousTranslatedFlagsPartIII 1.1, 2.4(e));
  - the cone P(n) with (N1), (K2), its distance, geodesics and near-standard points
    (GeometryOfPositiveForms);
  - the compensated extension, realization, the move F_a and the internal cone (Part I);
  - the reels, the insertion matrix, readouts and pole bounds (Parts IV and VI).

## Scope

**What this part owns.** Seven layers, in the filed order (C1).
1. *Layer 1, a port placed with a reserve among the active markers* (1.1–1.11): Port = D ⊔ D ⊔ {∗};
   the standard placement std(M, b, k) and Layout; bank = QN_100 and κ = QN_451; placements; the map
   k ↦ p_k with Layout(m_ℕ, bank, min(k, κ), p_k) (1.6, choice-free by C4); the zone Z_k, σ_k, α and
   last(k); the laws 1.8–1.11, with last(k) = λ(k) and Z_k ⊆ A(k) within the budget.
2. *Layer 2, vectors and invertible matrices extended from the port* (2.1–2.8): install_k, bal_k,
   hoist_k; their values, sums, norms, determinant ±1, the homomorphism and transpose laws,
   dilations, the identity off Z_k and off A(k), orthogonality, and the cost of the compensation
   (2.8).
3. *Layer 3, near-standard matrices on the port and the moves that follow them* (3.1–3.6): near-standard
   elements of HGL(★Port, ℝ); sail_k(g); closure (3.3), finiteness (3.4), moderation of the extension
   (3.5) and H1 (3.6).
4. *Layer 4, the cone of positive definite forms on the port* (4.1–4.10), for every finite type (C4):
   the identification of 𝒫, q(g) = 1∘gᵀ, 4.2, H2 (4.3), the orthogonal ambiguity (4.4), distance and
   geodesics (4.5, 4.6), near-standard factors (4.7, 4.8), the general statement 4.9, and G1 as 4.10.
5. *Layer 5, integer columns at the tiles that track real directions* (5.1–5.14): poles, directions,
   dir, beam_t, pull, round_t, tracking; the laws 5.6–5.11 and H3 (5.12); G2 as 5.13 and G3 as 5.14.
6. *Layer 6, accuracy over the clock and the retreat* (6.1–6.11): slack(t), aimed poles, the retreat,
   families of poles, ε_i, readiness; 6.4–6.10 and H4 (6.11).
7. *Layer 7, directions installed from the port* (7.1–7.12): w ↦ w⁰, flash_k, lit, Γ·n, ★x′, x̂′;
   7.4–7.8, H5 (7.9), 7.10, 7.11 and H6 (7.12) with its Check.
8. *Relation to the manuscript* (filed §8), items (1)–(5) (C7).

**What it does not own** (C9). Everything that the filed "Owned elsewhere" paragraph lists, at the
ids of the Suppliers table.

**Additions to suppliers.** None. The filed sentence "This entry adds to the first part of this
roadmap …, SimultaneousTranslatedFlags, …, GeometryOfPositiveForms: …" lists what this part
contributes, not statements for those roadmaps to write. I checked every object that the routes take
from a supplier. Each is stated where the filing cites it, with the clause letters used (report).

## Final targets

Notation is the filed text's, before the renamings of C3. E is an environment with r = r_E ≥ 1
(EllipticCurveEnvironments §4.12, §4.13), D = {0, …, r − 1}, I_E = ★D, and Port = D ⊔ D ⊔ {∗}. The
sizes, Marker, Bit, Col, Tile, moves, moveTile and moveMat are those of
RestrictionToSynchronizedIntervalsPartII 1.2, 1.3, 2.7(c). ‖·‖ₕ, |·|ₕ, "moderate" and "close" at a scale
are those of SimultaneousTranslatedFlags 2.10(c), 2.11(b), (c). Every other numbered statement of
filed §§1–7 is a target of its section as filed.

1. **H1, moves that follow near-standard matrices on the port** (filed (3.6), item 3.6). Let k ∈ ℕˢ
   and g ∈ HGL(★Port, ℝ) be near-standard, that is, a near-standard point of *GL_Port(ℝ)
   (GeometryOfPositiveForms §1), GL_Port(ℝ) carrying the topology of the units of the matrix ring.
   Then the move sail_k(g) = F_(hoist_k(g)) realizes wide(hoist_k(g)). Here hoist_k(g) ∈ HGL(Marker,
   ℝ) is the transfer, at the placement p_k, of Part I's lift (2.5(c)), and F_a is Part I 1.4(a)'s.
   Status: T1. Locator: OAI26lib Freeze/Port (sail, realizes_sail; Fair.low, Fair.hoist).
2. **H2, two forms on one flat** (filed (4.3), item 4.3). For all p, p′ ∈ 𝒫 = *P(Port) there are
   g ∈ HGL(★Port, ℝ) and d: ★Port →ᵢ ℝˢ with p = q(g) and p′ = q(g·dil(d)). Here q(g) = 1∘gᵀ is the
   form with matrix m(g)·m(g)ᵀ, and dil(d) = E(d/2) (Part I 1.1(c)). With 4.5 and 4.6, the distance of
   the two forms is |d|ₕ, and their geodesic points are q(g·dil(t·d)) for every t ∈ ℝˢ. Status: T1.
   Locator: Freeze/Harbor (arrive, exists_pair, arrive_dist, arrive_cross).
3. **H3, moves carry tracking** (filed (5.12), item 5.12). Let t ∈ ℝˢ, z be a pole (an internal map
   Tile →ᵢ (Col →ᵢ ℤˢ)), v a direction (Col →ᵢ ℝˢ), s a move and g ∈ HGL(Col, ℝ).
   - beam_t(z, b) = K_col(t)⁻¹·m(plumb(b)⁻¹)ᵀ·c(z(b)).
   - pull(s, z)(b) = m(moveMat(s, b))ᵀ·z(moveTile(s)b).
   - z tracks v at t when |v|ₕ and every |beam_t(z, b)|ₕ are moderate at gS, and
     |beam_t(z, b) − v|ₕ is tiny at gS on most tiles b.

   If z tracks v at t and s realizes g (Part I 1.3(c)), then pull(s, z) tracks m(g)ᵀv at t.
   Status: T1. Locator: Freeze/Column (Pole, Glow, beam, pullPole, Tracks, Tracks.pull).
4. **H4, the retreat of a ready family** (filed (6.11), item 6.11). Hypotheses:
   - slack(t) = exp(−(U^5500 + t·W)), and a pole z is aimed at v at t if |beam_t(z, b) − v|ₕ ≤
     slack(t) for every tile b;
   - a family of poles Γ: I_E →ᵢ Pole is ready at t if every Γ_i is aimed at ε_i at t, where
     ε_i = single_(col(α(i)))(1);
   - Γ is ready at t, |t| ≤ clockCap, |u| ≤ clockCap and u + 1 ≤ t;
   - a ∈ HGL(Marker, ℝ) has |det m(a)| = 1 and is moderate at gS;
   - exp((u − t)/2)·m(wide(a))ᵀε_i = ε_i for every i ∈ I_E.

   Then some family Γ′ is ready at u and, on most tiles b, Γ′_i(b) = pull(F_a, Γ_i)(b) for every i.
   The filed Check (in 7.12) gives such an a: a = hoist_k(dil(x)), with x equal to t − u at the points
   i₁ and 0 elsewhere, when t − u is finite. Status: T1. Locator: Freeze/Retreat (slack, Aimed, retreat,
   Gamma, beacon, Ready, Ready.retreat_exists).
5. **H5, installed directions under near-standard matrices** (filed (7.9), item 7.9). For
   x: ★Port →ᵢ ℝˢ, flash_k(x) is the direction equal to install_k(x) on the markers and to 0 on the
   bits. If z tracks flash_k(x) at t and g ∈ HGL(★Port, ℝ) is near-standard, then
   pull(sail_k(g), z) tracks flash_k(m(g)ᵀx) at t, for every k ∈ ℕˢ. Status: T1. Locator: Freeze/Flash
   (flash, swing_flash, Tracks.sail).
6. **H6, integer combinations of a ready family** (filed (7.12), item 7.12). Let Γ be ready at t with
   |t| ≤ clockCap. For x′: D → ℤ, let x̂′: Port → ℝ be x′_i at i₁ and 0 at the other points, and let
   Γ·(★x′) be the internal sum Σ_i x′_i·Γ_i. Then for every k ∈ ℕˢ, Γ·(★x′) tracks flash_k(★x̂′) at t.
   Status: T1. Locator: Freeze/Flash (tracePole, starPixel, pixelVector, stdLight, Ready.trace_tracks).
7. **The units with inverses in a compact set** (filed (4.9), item 4.9; general as filed). Let A be a
   topological monoid whose topology is T1 and whose multiplication is continuous, and K, L ⊆ A
   compact. Then {u ∈ Aˣ : u ∈ K, u⁻¹ ∈ L} is compact in Aˣ, with the topology induced by
   u ↦ (u, op(u⁻¹)) (Mathlib `Units.embedProduct`).
   - Instance: for a finite type n and R ∈ ℝ, {g ∈ GL_n(ℝ) : ‖g‖ ≤ R, ‖g⁻¹‖ ≤ R} (Frobenius norm) is
     compact.
   - Route as filed: `Units.isClosedEmbedding_embedProduct`, `MulOpposite.opHomeomorph`,
     `Homeomorph.isCompact_image`, `IsCompact.prod`, `Topology.IsClosedEmbedding.isCompact_preimage`;
     for the instance, `FiniteDimensional.proper_real` and `ProperSpace.isCompact_closedBall`.
   - Comparison: Mathlib `Submonoid.units_isCompact` is the case K = L a compact submonoid. A closed
     ball is not a submonoid.

   Status: T1. Locator for the instance: OAI26lib SPD/Topology (compact_frame_box). A Suggested.lean
   statement.
8. **G1 — the congruence orbit map on GL_n is onto, has unitary fibres and is proper** (new item 4.10;
   general form of 4.4, 4.7 and 4.8). Let 𝕜 be ℝ or ℂ (Mathlib `RCLike`) and n a finite type with
   decidable equality. Write o(h) = h·hᴴ for h ∈ GL_n(𝕜).
   - (i) o(h) is positive definite, and every positive definite P is o(h) for some h, for example
     h = √P.
   - (ii) o(h) = o(f) if and only if h⁻¹f lies in the unitary group (the orthogonal group when
     𝕜 = ℝ).
   - (iii) For every compact K ⊆ Matrix n n 𝕜 whose elements are all positive definite,
     {h ∈ GL_n(𝕜) : o(h) ∈ K} is compact in GL_n(𝕜), with the units topology. Equivalently, o is a
     proper map from GL_n(𝕜) to the subspace of positive definite matrices (Mathlib `IsProperMap`,
     `isProperMap_iff_isCompact_preimage`).

   Relation to the filed items. q(g) is o(m(g)) at 𝕜 = ℝ and n = Port. 4.8 is the transfer of (i).
   4.4 is the transfer of the "only if" of (ii). 4.7 is (iii) read through GeometryOfPositiveForms
   §1(c) (C5).
   Routes.
   - (i): o(h) = (hᴴ)ᴴ·hᴴ with hᴴ invertible. √P is positive definite and Hermitian
     (`CFC.sqrt`), so √P·(√P)ᴴ = P.
   - (ii): `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul` at A = hᴴ, B = fᴴ, then invert.
   - (iii): by the polar decomposition (`Matrix.GeneralLinearGroup.existsUnique_posDef_mul_unitary`),
     the set is the image of K × U(n) under (P, U) ↦ √P·U. This map is continuous into the units
     topology, its inverse Uᴴ·(√P)⁻¹ being continuous too. U(n) is compact
     (`TauCeti.Matrix.isCompact_unitaryGroup`). Alternatively, tr o(h) = ‖h‖² and tr o(h)⁻¹ = ‖h⁻¹‖²
     are bounded on K, and 4.9 applies (the filed route of 4.7).

   Comparisons: RealSemisimpleLieGroups §5.2 (G acts properly on G/K), LatticesInLieGroups §1.2 (the
   orbit map of a closed orbit is proper), and `TauCeti.isProperMap_choleskyReconstruction`
   (properness on lower triangular factors).
   Checks:
   - n = 1, 𝕜 = ℝ: o(h) = h², the fibres are {±h}, and {h : h² ∈ [a, b]} = ±[√a, √b] for 0 < a ≤ b
     is compact.
   - K = {t·1 : 0 ≤ t ≤ 1} is compact but contains the singular matrix 0, and its preimage
     {√t·U : 0 < t ≤ 1, U unitary} is not compact. So (iii) needs every element of K positive
     definite.

   Status: T1. Statable at the pins; a Suggested.lean statement.
9. **G2 — tracking along any cocycle** (new item 5.13; general form of 5.8, 5.10 and 5.12). Work in
   the setting of Part I's G1 (its 1.3(d)):
   - an internal type I with index data, a scale G and h ∈ ℝˢ;
   - an internally finite T with |T|ₕ > 0;
   - a group M with a homomorphism τ into the internal permutations of T;
   - a cocycle Φ : M → (T →ᵢ HGL(I, ℝ)) with Φ(1, b) = 1 and Φ(st, b) = Φ(s, τ(t)b)·Φ(t, b).

   For w: T →ᵢ (I →ᵢ ℝˢ) and s ∈ M put pull(s, w)(b) = m(Φ(s, b))ᵀ·w(τ(s)b). Say w tracks v at
   (G, h) if |v|ₕ and every |w(b)|ₕ are moderate at G and |w(b) − v|ₕ is tiny at G h-mostly in b.
   - (i) pull(1, w) = w and pull(st, w) = pull(t, pull(s, w)): a right action.
   - (ii) The four rules of 5.10 hold, multiples being by elements moderate at G.
   - (iii) If w tracks v at (G, h) and s realizes g at (G, h) (Part I 1.3(d)), then pull(s, w)
     tracks m(g)ᵀv at (G, h).

   Relation to the filed items: 5.10 and 5.12 are the case T = Tile, h = expJ(10000), G = gS, I = Col,
   τ = moveTile, Φ the matrix in tile coordinates and w = beam_t(z, ·), by 5.8.
   Route: (i) by the cocycle law and τ(st) = τ(s)τ(t); (ii), (iii) are the filed routes with these
   replacements, (iii) using Part I 1.3(d)(i) for "h-mostly" along τ(s).
   Check: if T is one point, tracking is closeness of w to v up to a tiny vector, and (iii) says that
   m(Φ(s))ᵀw is close to m(g)ᵀv. With Part I 1.3(d)(iv), (i) gives the consistent statement for st.
   Status: T1. README only.
10. **G3 — rounding to a lattice** (new item 5.14; standard form of 5.9). Let n be a finite type,
    P ∈ GL_n(ℝ), K > 0 and v ∈ ℝⁿ, and let z = ⌊K·Pᵀv⌋ ∈ ℤⁿ entrywise. Then
    |K⁻¹·(P⁻¹)ᵀz − v| ≤ K⁻¹·‖P⁻¹‖·√|n|, with |·| Euclidean and ‖·‖ the Frobenius norm.
    Relation: 5.9 is its transfer at n = Col, P = m(plumb(b)) and K = K_col(t). There ‖plumb(b)⁻¹‖ₕ
    and √|Col|ₕ are moderate at gS (SimultaneousTranslatedFlagsPartII 1.4(a), (e)).
    Route: ρ = z − K·Pᵀv has |ρ_i| ≤ 1 (`Int.floor_le`, `Int.lt_floor_add_one`), so |ρ| ≤ √|n|
    (SimultaneousTranslatedFlags 2.10(a)). The difference is K⁻¹·(P⁻¹)ᵀρ, and ‖(P⁻¹)ᵀ‖ = ‖P⁻¹‖
    (`Matrix.frobenius_norm_transpose`).
    Check: n = 1, P = 1, K = 2, v = 0.3 gives z = 0 and error 0.3 ≤ 1/2.
    Status: T1. Statable at the pins; a Suggested.lean statement.

## Suppliers

**Merge order.** The suppliers that ORDER.txt places are:
- EllipticCurveEnvironments (93);
- HyperfiniteLengthCategoriesPartII (528), NonstandardExtensionsAndTransfer (529) and
  HyperfiniteLengthCategories (530);
- RestrictionToSynchronizedIntervalsPartII (656).

FrobeniusShearsOnGrids (Part I), SimultaneousTranslatedFlags, its Part II and Part III and
GeometryOfPositiveForms have triage briefs on board main and blocked designs, and no ORDER line.
RealSemisimpleLieGroups and LatticesInLieGroups are on main (comparisons only). Place this roadmap
after all of them and before Part VI. No supplier cites this part except as a consumer: the briefs
of Part I, GeometryOfPositiveForms and SimultaneousTranslatedFlagsPartIII list it so, and Part II's
brief names its port as a homonym. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| FrobeniusShearsOnGrids (Part I) | triage brief on board main; DESIGN #48003 blocked | Notation; §1(a)–(c), (b1) → 1.1(a)–(c), (b1); §2 → 1.2; §3(a) with (a3)–(a6), (b), (c) → 1.3; §4(a), (a1), (a2), (a4) → 1.4(a); §5(a)–(c) → 2.5(a)–(c); §6(a), (b4)–(b6) and its Remark → 2.6; §7(3) → its Relation item (3); 1.3(d) for G2 |
| HyperfiniteLengthCategories | accepted board design, no PR | §4(c), (d) → 2.4(c), (d); §5 with (e) → 2.5; §6 → 3.6; §7 with (d) → 3.7; 2.4(e) and 2.4 for the standard types (C2) |
| HyperfiniteLengthCategoriesPartII | accepted board design, no PR | §1(a), (b) → 1.1(a), (b); §2(b), (d) → 1.2(b), (d); §14(b), (c) → 5.14(b), (c) |
| NonstandardExtensionsAndTransfer | open PR #8484 | §1.14(d) (C2; not in the filing) |
| RestrictionToSynchronizedIntervalsPartII | board package, no PR | §1(b) → 1.1(b); §2 with (b), (c) → 1.2; §3 → 1.3; §7(c) → 2.7(c); §9(b) → 3.9(b) (the homonym wick, C3) |
| SimultaneousTranslatedFlags | triage brief; DESIGN #47923 blocked | §10(b), (c) → 2.10(b), (c); §11(b)–(d) → 2.11(b)–(d); 2.10(a) for G3 |
| SimultaneousTranslatedFlagsPartII | triage brief; DESIGN #47953 blocked | §2 with (a), (e) → 1.2; §3(d) → 1.3(d); §4(a)–(c), (e) → 1.4(a)–(c), (e), with (c)(iii) |
| SimultaneousTranslatedFlagsPartIII | triage brief; DESIGN #47982 blocked | §1 → 1.1 (D, I_E); §4(e) → 2.4(e) (K_col) |
| GeometryOfPositiveForms | triage brief; DESIGN #47315 blocked | Notation and conventions ((N1), (K2), p∘g, E(a), F(g, a), d, c_t); §1(b), (c), (d) with (d)(ii), frozen as filed (C2) |
| EllipticCurveEnvironments | open PR #9292 | §§12–13 → §4.12, §4.13 (environments, r_E ≥ 1) |
| FrobeniusShearsOnGridsPartII | triage brief on board main | §6(b) → 3.6(b), the homonym port only (C3) |
| RealSemisimpleLieGroups | main | §§5.2, 5.5, comparisons only |
| LatticesInLieGroups | main | §1.2, a comparison for G1 only |

**Citation form.**
- Sign the names that have an open PR or are on main: `NonstandardExtensionsAndTransfer §1.14(d)`,
  `EllipticCurveEnvironments §4.13`, `RealSemisimpleLieGroups §5.2` and `LatticesInLieGroups §1.2`.
- Board-only suppliers take the board's bare form (`SimultaneousTranslatedFlagsPartII 1.4(e)`,
  `FrobeniusShearsOnGrids 2.5(c)`) on the Needs lines and in the Dependencies together, while they
  have no PR. These are Part I, Part II, HyperfiniteLengthCategories and its Part II,
  RestrictionToSynchronizedIntervalsPartII, SimultaneousTranslatedFlags with its Parts II and III, and
  GeometryOfPositiveForms.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Additions to suppliers.** None (Scope).

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib:
  - units and compactness: `Units.embedProduct`, `Units.isClosedEmbedding_embedProduct`,
    `MulOpposite.opHomeomorph`, `Homeomorph.isCompact_image`, `IsCompact.prod`,
    `Topology.IsClosedEmbedding.isCompact_preimage`, `FiniteDimensional.proper_real`,
    `ProperSpace.isCompact_closedBall`, `IsProperMap`, `isProperMap_iff_isCompact_preimage`; for
    comparison, `Submonoid.units_isCompact`;
  - matrices: `Matrix.GeneralLinearGroup.transposeMulEquiv`, `Matrix.PosDef`, `Matrix.unitaryGroup`,
    `Matrix.frobenius_norm_transpose`, `CFC.sqrt`;
  - floors: `Int.floor_le`, `Int.lt_floor_add_one`.
- Tau Ceti:
  - `TauCeti.diagGL`;
  - `Matrix.PosDef.exists_simultaneous_diagonal_real`, `Matrix.riemDist`,
    `Matrix.riemDist_sq_eq_sum_roots`, `Matrix.riemDist_conjTranspose_mul_mul` (behind (N1) and d, as
    filed);
  - `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul`;
  - for G1 and C4, `Matrix.GeneralLinearGroup.existsUnique_posDef_mul_unitary`,
    `TauCeti.Matrix.isCompact_unitaryGroup`, `TauCeti.continuous_cholesky` and
    `TauCeti.cholesky_mul_transpose`;
  - for comparison, `TauCeti.isProperMap_choleskyReconstruction` and
    `Matrix.GeneralLinearGroup.cartanHomeomorph`.

## Consumers

- **FrobeniusShearsOnGridsPartVI** (#47367, claimed) cites items (5.1), (6.3) and (7.3): poles,
  families of poles and Γ·n, and the word "direction" of (5.1), which it separates from that of
  SimultaneousTranslatedFlagsPartV 1.5. It also names Freeze/Flash as support through this part. Its
  design should cite the sections 5.1, 6.3 and 7.3 (C1).
- GeometryOfPositiveForms' brief lists this part as a consumer of its §1 and (K2). The filing uses
  §1(b)–(d), (N1) and (K2), but not (K3), which reaches it only through Part I 2.6(b7), unused here.

No other open target or design cites this part. Further up, the programme ends in
ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition. It comes from the authors' repository
  openai/math at commit 25d68c0 (Apache-2.0; licence class author-page, certified; recorded in
  `sources.toml`, same key and file as the family's other manifests). Cited for the Relation to the
  manuscript only (C6, C7):
  - Definition 4.72 (p. 207);
  - Section 4.7.2.2 (p. 216);
  - Section 4.7.2.11 (from p. 245), with Definition 4.93 (pp. 246–247);
  - Section 4.7.2.12 (p. 250);
  - Definition 4.120 and Theorem 4.121 (p. 286), with (1), (2) (p. 287).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, at the
  same commit (author-page, certified). Cited by path and declaration name.
  - The five restated files are Freeze/{Port, Harbor, Column, Retreat, Flash}.
  - The support files named in the filing were read as support: SPD/Berth, SPD/Topology, SPD/Chord,
    Marker/{Follow, Live, Dilation, Realizes, Linear}, Freeze/Label and NSA/Near.
  - None of these fifteen files contains sorry, admit, an axiom or native_decide.
  - Every filed line locator points at the named declaration (report).
- No other book or paper is cited, and no text is missing: no `needs-references.toml` request.

## Risks

- *Sequencing.* Nine suppliers are board-only, and five of them (Part I, SimultaneousTranslatedFlags
  with its Parts II and III, GeometryOfPositiveForms) are blocked designs without an ORDER line. The
  design's Needs lines take the bare form and stay unresolved for the section check until those reach
  pull requests. If one of those designs renumbers Part I 1.3, 1.4(a), 2.5, 2.6, STF 2.10–2.11, STF II
  1.2–1.4, STF III 2.4(e) or GPF's frozen labels, translate again. This is a matter of scheduling,
  not of mathematics.
- *Distance from the pinned library.* The internal universe is far above the pins, so the six
  headlines stay in the README and `Suggested.lean` holds 4.9, G1 and G3 (C8).
- *Two readings of 𝒫, and GPF I §1 in the collection's universe.* The filing argues both in prose. A
  design that leaves them as prose will have routes for 4.3–4.8 that cite an unstated identification.
  C2 and C4 ask for one statement each, with the filed routes.
- *Choice.* The filed 1.6 and 4.8 fix choices. C4 removes both: an explicit placement, and a
  continuous section. If the design keeps the choices, they must stay out of `Suggested.lean`
  (the gate refuses `.choose` in definitions).
- *Notation.* The filing's letters collide (C3), and Part VI cites pole, direction, Γ and Γ·n. A design
  that renames those, or keeps the other clashes, will be ambiguous.
- *A declaration from a newer Tau Ceti.* The filing names one Tau Ceti declaration that is not at the
  pin (C6). Citing it would fail the library check; 4.9 makes it unnecessary.
- *Sources.* None: both works are read legally and recorded.
