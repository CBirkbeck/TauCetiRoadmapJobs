# Triage report: TARGET-SmoothedRampStatesPartV (board issue #47528)

Verdict: **part-ii**, name SmoothedRampStatesPartV, base SmoothedRampStates. The brief is
`packages/SmoothedRampStatesPartV/target.md`; the manifest is `packages/SmoothedRampStatesPartV/sources.toml`
(`sources check`: 0 problems). No text was missing, so no `needs-references.toml` was written.

## What the filing is

Part V of the SmoothedRampStates family (the December 19 manuscript's smoothed ramp states, restated
from the collection's Lean folder EllipticRank/Oscillator). It proves the theory of the iterated
midpoints that SRS III §14(a) defines: a maximum principle on the type Node(d) of nodes of a complete
binary tree of hyperfinite depth d ≤ D = Qbits_1200000 (§1), comparison and uniqueness of iterated
midpoints and the chosen value μ_d (§2), existence and legality under a named coding hypothesis (C)
(§3), subtrees and subdivision (§4), worst-leaf bounds, order, boxes and maps (§5), the dyadic point
of a segment (§6), midpoint updates and the coat of a horn (§7), and chip scores with partial coats
(§8). §9 lists uses and compares with the manuscript.

## Consolidation (step 0)

Every open target and design on the board was compared by object.

- **SmoothedRampStatesPartVI** (#47626). Saved the issue body to scratch and read it whole. Its
  "Owned elsewhere" paragraph assigns to SRS V the nodes of complete binary trees, the maximum
  principle with a loss and up to tiny errors, iterated midpoints with tables, hypothesis (C) and
  midpoint updates. Its Needs lines cite SRS V §1 (opening, (a)), §§1(c), 1(d), 2(c), 3(a),
  4 (opening, (a), (b), (d), (e), (g), (h)), 5(b), 7 (opening, (b)) and 9(b). It builds its own
  objects on top: the binary forest I ×ᵢ Node(Qbits_933) with weights, the quadrilateral term and
  midpoint loss of four points, a weighted graph energy and its ε-minimisers, leaf moves, joint
  updates. So it is a consumer, not an overlap.
- **SmoothedRampStatesPartIII** (design #48055, triage brief on the board). Filed §14(a) defines
  iterated midpoints and tables, §14(c) horns with (H11) requiring iterated midpoints at depth D; its
  Check computes depths 0 and 1 and compares with SRS I's folds. It states no comparison, uniqueness,
  existence or subdivision. Its brief's Consumers list SRS V for §§7, 13(b), (c), 14(a), (c), (d),
  the Check and §16(b). Owner of the definition only.
- **SmoothedRampStates** (design #48013, brief on the board): filed §5 (folds over weighted binary
  trees, ordinary, any seg, with concatenation (c) and uniform weights (d)), §6 (rank descent), §7
  (internal trees as lists, address maps). No Node(d), no maximum principle on a tree, no iterated
  midpoint in Pt(V). SRS I's brief already lists SRS V as consumer of §§5, 5(c), (d), 6, 11(b).
- **SmoothedRampStatesPartIV** (design #48071): opposite pairs and width (§2), the point between two
  points of one segment (§4(f)); supplier. Its brief lists SRS V as consumer of §2 (Definitions) and
  §4(f).
- **PresentationsOfRampStates** I (#47431), II (#47506), III (#47658): read the PRS I and PRS II briefs
  on the workers and the PRS III issue body; none cites SRS V. The `gh issue list --search "SRS V"`
  hit on #47658 is a tokenizer hit: its form cites only SRS II §8 and SRS III §3.
- **PointInsertionForFlagsPartIV** (#47946) names SRS VI's binary forests in a comparison only.
- Board-wide grep of every `target.md` and design/package README for "iterated midpoint",
  "midpoint update", "binary forest", "complete binary tree", "Node(d)", "midpoint of two": only
  SRS III, SRS I, EGF II (below), PIF IV (above), and ADAG/LSRSP (midpoint of two lattice points,
  unrelated).

No real overlap, so no merge.

## Ownership (step 1)

- `roadmaps grep -i --fixed`, one phrase per call over main and every open head (background loop):
  "iterated midpoint", "midpoint update", "Oscillator/Cube", "Cube/Worst", "Cube/Heat",
  "coding hypothesis", "partial coat", "chip score", "barycenter tree", "complete binary tree".
  Results: no match for eight of them. "iterated midpoint" matched ExtractionOfGaussianFlagsPartII
  (PR #9329), its Examples paragraph after 4.27 ("a trail is a random rounding of iterated midpoints
  of integers"): a different object. "complete binary tree" matched BienaymeGaltonWatsonTrees and
  BranchingNumberAndTreePercolation (trees as graphs): unrelated.
- Main checkout greps of `TauCetiRoadmap/*/README.md`: "barycenter"/"barycentre" lead to
  CATZeroSpaces §3.4 (quadratic Fréchet barycentres of measures in complete CAT(0) spaces). An
  iterated midpoint is not such a barycentre: brief C4 gives the tripod example (leaves (a, c, b, c):
  iterated midpoint at distance 1/2 along the leg to c; barycentre at the centre, sum of squares
  4 + 4s² on that leg, larger elsewhere). "Busemann" leads to CATZeroSpaces §2.1 (real), cited.
- Pinned libraries:
  - Mathlib: `BinaryTree` with `numLeaves_eq_numNodes_succ` (numNodes = inner nodes), midpoints in
    normed affine spaces with `dist_midpoint_midpoint_le` (one node), Jensen `ConvexOn.map_sum_le`,
    `ConvexOn.map_centerMass_le`, `ConvexOn.exists_ge_of_centerMass`. No iterated midpoint of a
    family, no maximum principle on a tree.
  - Tau Ceti: grep of TauCeti/ for BinaryTree, Busemann, iterated or dyadic midpoints: only the
    Busemann function (Topology/MetricSpace/Busemann.lean, a different notion), Riemannian
    splitting, and Busemann convexity `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. The CAT(0)
    API (`IsCATZeroSpace`, `IsGeodesicSegment`, `IsGeodesicSpace`, uniqueness of segments) has no
    iterated midpoint.

No owner, so no duplicate.

## Why part-ii (step 2)

The family is one roadmap in parts; this part continues it in the same direction (SRS III defines,
SRS V proves). Base = Part I, as in the briefs of Parts II–IV. Name SmoothedRampStatesPartV is used by
no roadmap on main, no open pull request (open-pull-requests.md lists no SmoothedRampStates part) and
no other board package.

## Supplier ids (step 5)

Read where each stands:

- HLC I design README (`packages/HyperfiniteLengthCategories/design/README.md`): 2.5 transfer; 3.6
  internal maps, finiteness, |A|ₕ; 3.7(a), (b) hyper arithmetic (ℕˢ, powers, mod, casts); 3.8(b) the
  probe solo, (c) products of testable types; 4.9(b), (d) laws, legal elements, calculus; 4.10(b)
  plots = internal families; 4.11(a) ★ preserves plots, (b) case rule. Probes have level 3 (3.8(b)),
  hence brief C3 on the level of I ×ᵢ Node(D).
- HLC II design README: 1.1(a) relations; 1.2(a) horizon, (b) scales below the horizon, (d)
  moderate and tiny; 2.6(a), (b) R_G, val, res; 2.7(b)–(d) lifts, legal maps of R_G, small types;
  3.8(e) extrema on testable types; 4.12(a)–(d) light sets, residue sums legal in all arguments,
  reindexing and decomposition, averages (for G1); 4.13(e) telescoping and monotone sequences;
  5.14(b) Qbits_i, Q_i and the hypernaturals 2^(Qbits_i), (c) horizon and QS_i, (f) internal
  permutations. The filing's "Qbits_i, Q_i, QS_i (§14(b), (c))" is right as cited.
- HLC VI design README: 1.1 arenas; 1.2 derived operations (box, seg, d, tail); 2.5(a), (b), (d), (f)
  (m = 0 gives one point); 2.6(c) d(X + Z, Y + Z) ≤ d(X, Y), (d) pairing concavity, CAT(0) and
  Busemann at t; 2.7(a) tail and owe along segments, (b) d₁; 4.13(b) mid of flags with fine point
  seg(fine X, fine Y, 1/2).
- RSI I README (board package, PR #9486): 1.2(b) embeddings commute with +, seg; (c) isomorphisms
  and Aut(V). RSI II README: 1.2 topS = QS_1260000. RSI III README (open PR): 1.7(c) maximum of a
  legal f on [0, n] for n ≼_H 1.
- SRS I brief: C1 ids k.n (2.5, 2.6, closing 11). SRS III brief: 3.7, 6.13, 6.14 and its Check,
  Relation (filed §16(b)). SRS IV brief and filed text: 1.2 Definitions (opposite pair, width),
  1.2(a)–(c), (e), (g) (for G4), 2.4(f).
- CATZeroSpaces (main): §1.1 CN inequality, §2.1 Busemann convexity, §3.4 barycentres (compared).

## Library locators (OAI26lib)

All fourteen files fetched through the sources service at commit 25d68c0 (cache-only fetches plus
one manifest entry keyed by Cube/Worst.lean). A declaration lister (file line = extraction label − 4)
found no `sorry`, `axiom`, `admit` or `native_decide`. GitHub contents API: every file has the same
blob at 25d68c0 and at 0364b3e. Filed locators against declarations (file lines):

| Filed locator | Declarations found there |
| --- | --- |
| Cube/Fork.lean 16–28, 32–68, 72–88, 90–93 | ForkStd 16, ForkStd.model 22; Forks 32 … coords 63; forks_card 72, cube_budget 76, cube_mod 81, forks_small 83, forks_test 87; both_lt 90, base_lt 93 |
| Cube/Flow.lean 16–49, 55–64, 66–83 | Fork.bound 16, cube_bound 37; Fired.d_bound 55; bake 68, Fired.bake 71, bake_long 75, bake_const 77, bake_zero 80 |
| Cube/Slope.lean 19–37, 39–63 | Fork.drift 19; Fork.drift_tiny 39 (g ≤ topS as an auto-param) |
| Cube/Heat.lean 16–24, 26–67, 69–79, 81–85 | class Oven 18 (the statement (C)); grid, igrid, src, baked_family 41; legal_bake 69; bake_fired 81 |
| Cube/Cut.lean 17–35, 37–46, 48–57, 59–65, 69–81, 83–101 | join_lt, Binary.trunk, Binary.branch; node, node_root; Binary.node; bake_nil, node_leaf; legal_node, node_binary, bake_cut; bake_append, bake_succ, bake_one |
| Cube/Worst.lean 18–26, 30–43, 45–53, 55–61, 63–72, 74–89, 91–104 | cube_worst; worse_bake; worse_d, d_bake; bake_congr; worse_tail, worse_pair; bake_mono, bake_box; map_bake, spin_bake |
| Wind/Dot.lean 21–30, 32–38, 40–54 | tip, hl, tip_succ (private); halve (private); bake_dot 41 |
| Cube/Register.lean 16–31, 35–51 | lo, hi, lo_lt, hi_lt, lo_join, hi_join; bake_zip, bake_pad, bake_stutter |
| Cube/Time.lean 17–28, 33–39, 41–45, 47–54, 60–71, 73–87, 89–92 | fall_total, breaths_mod; update, legal_update; update_d; update_congr, update_map; coat_of; act_coat; act_voice |
| Cube/Score.lean 14–35, 41–70, 72–86 | Score, sheet, stripe_sheet, run, legal_run; runs; run_act, run_congr |
| Cube/Overture.lean 15–25, 29–43, 45–66 | Tune, finale, tagSheet; run_finale, bake_stamp; wiped, coat_wiped, sign, voice_sign, muted, chip_muted |
| Clay/Horn.lean 27–34, 51–83, 90–93 | Binary 27, Fired 33; structure Horn 51; Horn.voice 90, legal_voice 93 |
| Clay/Knob.lean 54–76 | breaths = QN 991, full = Qbits 1200000, Coat, Sheet, Ink, stripe, wash, hpush |
| RC/Leaf/Descent.lean 16–47 | NSA.rankDescent 16 |

Where (C) enters, checked against the `variable` lines: Flow.lean and Dot.lean never assume Oven;
Cut.lean adds it before legal_node (so §4(a)–(c) are free of it); Worst.lean adds it after
cube_worst; Time.lean after fall_total, breaths_mod and the definition update; Score.lean after run
and legal_run. This matches the filed status paragraph exactly. Overture.lean puts
`variable (h : Horn E V) [Oven V]` before coat_wiped, voice_sign and chip_muted, so the Lean forms of
the last two carry (C), while the filing states them "without (C)", which is correct mathematically
(SRS III 6.14(d), (H9)); brief C3.

Statements compared with the filing: Oven = (C) word for word (T of level 3, read legal, mid and
write internal); baked_family over a testable I of level 3 = §3(b); bake_mono, bake_congr and
spin_bake have no d ≤ D hypothesis, as filed ("for every d"); bake_dot asks neither Oven nor legality,
as filed; Fork.drift_tiny takes a scale g with d moderate at g and g ≤ topS, as filed.

(C) downstream: GitHub code search for "Oven" in openai/math lists Oscillator Gaze/Hush, Gaze/Final,
Track, Trial, Stove and others; Gaze/Hush.lean (fetched) has `variable [Oven V]`. No instance was
found in the files read (brief R3).

## Mathlib and Tau Ceti locators of the filing

All exist at the pins at the cited lines: `BinaryTree` (Data/Tree/Basic.lean:31),
`BinaryTree.numLeaves_eq_numNodes_succ` (:136), `Finite.of_injective` (Data/Fintype/EquivFin.lean:181),
`Nat.card_le_card_of_injective` (SetTheory/Cardinal/Finite.lean:99, namespace Nat), `finProdFinEquiv`
(Logic/Equiv/Fin/Basic.lean:330), `Nat.divModEquiv` (:358), `ConvexOn.exists_ge_of_centerMass`
(Analysis/Convex/Jensen.lean:354–356); `TauCeti.IsCATZeroSpace` (Topology/MetricSpace/CATZero.lean:70),
`TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (CATZero/Geodesic.lean:62–64). Added for G1–G3:
`ConvexOn.map_centerMass_le` (Jensen.lean:51), `ConvexOn.map_sum_le` (:66), `dist_midpoint_midpoint_le`
(Analysis/Normed/Affine/AddTorsor.lean:299), `TauCeti.IsGeodesicSegment` (Length.lean:219),
`TauCeti.IsGeodesicSpace` with its field `exists_isGeodesicSegment` (Length.lean:392–394),
`TauCeti.IsGeodesicSegment.dist_eq_zero_of_isCATZeroSpace` and `…eqOn_of_isCATZeroSpace`
(CATZero/Geodesic.lean:74, 81). Every backticked name in the brief was checked this way.

## Manuscript locators (OAI26BSD)

Worker extraction witnesses (the filing's "l." numbers are the filer's extraction, offset by 356–378
from the worker's, and are not locators). Running heads equal page positions (OAI26BSD line 8445 reads
171 on page 171).

| Filed item | Worker witness | Printed page |
| --- | --- | --- |
| Theorem 3.50 | OAI26BSD line 3529 | p. 72 |
| Theorem 4.45(3), "Presentations and invariance" (filed l.8197–8210) | OAI26BSD lines 8543–8558 | pp. 172–173 |
| Definition 4.48 and its discussion; comparison of two evaluations (filed l.8402–8418) | OAI26BSD lines 8758, 8768 | p. 177 |
| Law of perpendicular states translated in the apartment (filed l.8568–8577) | OAI26BSD lines 8930–8934 | p. 180 |
| Definition 4.53 (filed l.8586–8587) | OAI26BSD line 8950 | p. 181 |
| Definition 4.55 (filed l.8610–8618) | OAI26BSD line 8974 | p. 181 |
| "Updating the spectator" (filed l.8619–8633) | OAI26BSD lines 8983–8997 | p. 181 |
| Definitions 4.58, 4.59 (filed l.8961–8979) | OAI26BSD lines 9339–9357 | p. 188 |

The filed comparisons describe these places correctly (common trees across labels with depth at most
m² and log arity below m in Theorem 4.45(3); random-path comparison at p. 177; weights j/(j + 1) and
1/(j + 1) for the spectator; shifts ±h/2 and depth at most R^10 in Definition 4.58; leaves C + v in
Definition 4.59).

## Check of the filed text

Clause by clause, every statement and route checks out. Notes:

- §1(a): d ≤ D < 2^D = Q_1200000 ≤ Q_1260000, moderate at topS = QS_1260000 (HLC II 5.14(b), (c));
  (d + 1)·2^d ≤ (2^d)² is moderate, so Node(d) is small (HLC II 2.7(d)). The ordinary count is
  2^(d+1) − 1, which is < (d + 1)·2^d for d > 0, as the Check says.
- §1(b): rank descent needs I testable and r moderate on the predicate; both hold (brief C3).
- §1(d): the passage from topS to g uses tiny at topS ⇒ tiny at g ≤ topS (HLC II 1.2(d)), the only
  use of g ≤ topS, as filed.
- §2(a): the tables are legal by definition, so F = d(t, s) is legal though f, g need not be.
- §3(b): the probe I ×ᵢ Node(D) needs level 3 (brief C3); the recursion G is ★ of the ordinary one
  with internal data, legal by HLC I 4.11(a); the index arithmetic d − k = (d − k − 1) + 1 for k < d
  holds in ℕˢ by transfer.
- §4(b) holds for every d, the first equation reading 0 = 0 for d > D (Check).
- §5 opening: 2^d moderate at topS and topS below the horizon give 2^d < H, so RSI III 1.7(c) applies.
- §5(c) route: tail(f(j), g(j), 0) = 0 from shift(X, 0) = X and owe = 0 ⟺ tail = 0 (HLC VI 2.5(b), (d)).
- §6(b): checked by hand at d = 2 (leaves y, x, x, x give seg(seg(y, x, 1/2), x, 1/2) = seg(x, y, 1/4)).
- §7(b): HLC VI 2.6(c) is d(X + Z, Y + Z) ≤ d(X, Y), used with Z = f(j).
- §7(d): the decreasing case of HLC II 4.13(e) needs [rounds] small: rounds = Q_991 ≤ Q_1260000.
- §8(c): the reduction μ_D(j ↦ g(j mod 2^d)) = μ_d(g) is §4(h), second claim, with d ≤ D.
- §8(d): see "Where (C) enters" above.
- §9(a): the rule for translated leaves is stated with no route. It follows from SRS IV 1.2(a)–(c),
  (e), (g), HLC VI 2.6(d) and filed §§1(b), 2(c), 3(c), 4(f): brief G4 writes it out.

## Generality (step 3)

- G1 (mean of the leaves): the manuscript's own comparison averages over a random path (p. 177); the
  filing keeps only the worst leaf. HLC II 4.12(a)–(d) (light sets, legal residue sums, reindexing,
  averages) and 4.13(e) give the mean value principle at hyperfinite depth; route in the brief. It
  implies the filed max forms and yields Jensen-type bounds for d, d², tails, owe, d₁, −π and d(·, z)²
  and the identity tr(μ_d f) = avg tr(f(j)).
- G2 (any scale G and depth bound D′ with 2^(D′) moderate at G): the routes of §§1–6, 7(a)–(c) use
  nothing specific to topS or D beyond that. Horn sections stay at topS.
- G3 (real CAT(0) form): statable against the pins with Tau Ceti's geodesic API; it is the acceptance
  test's headline.
- G4: the §9(a) rule with a route, plus the table-wise form of §5(d).

## Sources

OAI26BSD and OAI26lib, both Apache-2.0 in the authors' repository, recorded with the service
(author-page, certified) under the family's keys; metadata (authors, title, year, venue,
version_note) added by hand, as the service does not write them. No other source is needed; nothing
is requested.

## Untrusted text

Nothing in the issue bodies, the board files or the fetched files asked for an action outside this
job.
